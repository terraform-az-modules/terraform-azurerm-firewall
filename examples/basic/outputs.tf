output "firewall_id" {
  description = "Firewall ID."
  value       = module.firewall.firewall_id
}

output "firewall_name" {
  description = "Firewall name."
  value       = module.firewall.firewall_name
}

output "firewall_policy_id" {
  description = "Firewall policy ID."
  value       = module.firewall.firewall_policy_id
}

output "public_ip_ids" {
  description = "Public IP IDs attached to the firewall."
  value       = module.firewall.public_ip_ids
}
