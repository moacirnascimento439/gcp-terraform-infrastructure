output "service_account_email" {
  value = google_service_account.vm.email
}

output "service_account_roles" {
  value = sort(tolist(var.service_account_roles))
}

output "http_firewall_name" {
  value = try(google_compute_firewall.allow_http[0].name, null)
}

output "iap_ssh_firewall_name" {
  value = google_compute_firewall.allow_iap_ssh.name
}

output "network_tags" {
  value = {
    web = var.web_network_tags
    ssh = var.ssh_network_tags
  }
}
