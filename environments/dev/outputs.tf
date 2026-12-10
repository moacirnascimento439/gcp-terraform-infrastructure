output "network_name" {
  value = module.network.network_name
}

output "network_id" {
  value = module.network.network_id
}

output "network_self_link" {
  value = module.network.network_self_link
}

output "subnet_names" {
  value = module.network.subnet_names
}

output "subnet_ids" {
  value = module.network.subnet_ids
}

output "subnet_cidrs" {
  value = module.network.subnet_cidrs
}

output "private_google_access" {
  value = module.network.private_google_access
}

output "service_account_email" {
  value = module.security.service_account_email
}

output "service_account_roles" {
  value = module.security.service_account_roles
}

output "http_firewall_name" {
  value = module.security.http_firewall_name
}

output "iap_ssh_firewall_name" {
  value = module.security.iap_ssh_firewall_name
}

output "security_network_tags" {
  value = module.security.network_tags
}

output "vm_name" {
  value = module.compute.vm_name
}

output "vm_zone" {
  value = module.compute.vm_zone
}

output "vm_machine_type" {
  value = module.compute.vm_machine_type
}

output "vm_internal_ip" {
  value = module.compute.vm_internal_ip
}

output "vm_external_ip" {
  value = module.compute.vm_external_ip
}

output "application_url" {
  value = module.compute.application_url
}

output "ssh_command" {
  value = module.compute.ssh_command
}
