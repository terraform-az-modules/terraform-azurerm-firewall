mock_provider "azurerm" {
  mock_resource "azurerm_public_ip" {
    defaults = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-app-test/providers/Microsoft.Network/publicIPAddresses/pip-app-test-ingress"
    }
  }
  mock_resource "azurerm_public_ip_prefix" {
    defaults = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-app-test/providers/Microsoft.Network/publicIPPrefixes/public-ip-prefix-app-test"
    }
  }
  mock_resource "azurerm_user_assigned_identity" {
    defaults = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-app-test/providers/Microsoft.ManagedIdentity/userAssignedIdentities/fw-policy-mid-app-test"
    }
  }
  mock_resource "azurerm_firewall_policy" {
    defaults = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-app-test/providers/Microsoft.Network/firewallPolicies/firewall-policy-app-test"
    }
  }
  mock_resource "azurerm_firewall" {
    defaults = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-app-test/providers/Microsoft.Network/azureFirewalls/firewall-app-test"
    }
  }
}

variables {
  name                = "app"
  environment         = "test"
  location            = "centralus"
  resource_group_name = "rg-app-test"
  subnet_id           = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-app-test/providers/Microsoft.Network/virtualNetworks/vnet-app-test/subnets/AzureFirewallSubnet"
}

run "disabled_by_default" {
  command = apply

  assert {
    condition     = length(azurerm_firewall.firewall) == 0 && length(azurerm_firewall_policy.policy) == 0
    error_message = "No firewall or policy is created while firewall_enable is false."
  }

  assert {
    condition     = output.firewall_id == ""
    error_message = "firewall_id is empty when no firewall is created."
  }
}

run "basic_firewall" {
  command = apply

  variables {
    firewall_enable = true
    public_ip_names = ["ingress"]
  }

  assert {
    condition     = azurerm_firewall.firewall[0].name == "firewall-app-test-cus"
    error_message = "Firewall name is prefix + name-environment-short region."
  }

  assert {
    condition     = azurerm_firewall.firewall[0].ip_configuration[0].subnet_id == var.subnet_id
    error_message = "Primary ip_configuration uses the given subnet."
  }

  assert {
    condition     = azurerm_firewall.firewall[0].firewall_policy_id == azurerm_firewall_policy.policy[0].id
    error_message = "Firewall is attached to the module's policy."
  }

  assert {
    condition     = keys(output.public_ip_ids) == ["ingress"]
    error_message = "One public IP per name in public_ip_names."
  }

  assert {
    condition     = length(azurerm_monitor_diagnostic_setting.firewall_diagnostic) == 0
    error_message = "Diagnostics are off by default."
  }
}

run "diagnostics_with_metrics" {
  command = apply

  variables {
    firewall_enable            = true
    public_ip_names            = ["ingress"]
    enable_diagnostic          = true
    metric_enabled             = true
    log_analytics_workspace_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-app-test/providers/Microsoft.OperationalInsights/workspaces/log-app-test"
    logs = [
      { category = "AzureFirewallApplicationRule" },
      { category = "AzureFirewallNetworkRule" },
    ]
  }

  assert {
    condition     = length(azurerm_monitor_diagnostic_setting.firewall_diagnostic[0].enabled_metric) == 1
    error_message = "metric_enabled adds one enabled_metric block (azurerm >= 4.31.0)."
  }

  assert {
    condition     = length(azurerm_monitor_diagnostic_setting.firewall_diagnostic[0].enabled_log) == 2
    error_message = "One enabled_log block per entry in logs."
  }
}

run "multiple_public_ips_and_prefix" {
  command = apply

  variables {
    firewall_enable         = true
    public_ip_names         = ["ingress", "egress"]
    public_ip_prefix_enable = true
  }

  assert {
    condition     = length(azurerm_firewall.firewall[0].ip_configuration) == 2
    error_message = "One ip_configuration per public IP."
  }

  assert {
    condition     = length(azurerm_public_ip_prefix.pip_prefix) == 1
    error_message = "Public IP prefix is created when public_ip_prefix_enable is true."
  }
}
