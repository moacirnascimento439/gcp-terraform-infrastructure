output "service_account_email" {
  description = "Dedicated VM service account email"
  value       = google_service_account.vm.email
}

output "service_account_roles" {
  description = "IAM roles assigned to the VM identity"
  value       = sort(tolist(var.service_account_roles))
}

output "http_firewall_name" {
  description = "Public HTTP firewall rule name"
  value       = try(google_compute_firewall.allow_http[0].name, null)
}

output "iap_ssh_firewall_name" {
  description = "IAP SSH firewall rule name"
  value       = google_compute_firewall.allow_iap_ssh.name
}

output "security_network_tags" {
  description = "Network tags required by future instances"

  value = {
    web = var.web_network_tags
    ssh = var.ssh_network_tags
  }
}
