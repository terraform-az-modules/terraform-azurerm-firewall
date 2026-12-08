provider "azurerm" {
  features {}
}

##-----------------------------------------------------------------------------
## Minimum firewall call. Replace the placeholder resource group and subnet with
## your own; the subnet must be named AzureFirewallSubnet.
##-----------------------------------------------------------------------------
module "firewall" {
  source              = "../../"
  name                = "app"
  environment         = "test"
  location            = "centralus"
  resource_group_name = "rg-app-test"
  subnet_id           = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-app-test/providers/Microsoft.Network/virtualNetworks/vnet-app-test/subnets/AzureFirewallSubnet"
  firewall_enable     = true
  public_ip_names     = ["ingress"]
}
