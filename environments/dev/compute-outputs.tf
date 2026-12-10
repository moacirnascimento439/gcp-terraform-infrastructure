output "vm_name" {
  description = "Compute Engine instance name"
  value       = google_compute_instance.web.name
}

output "vm_zone" {
  description = "Compute Engine instance zone"
  value       = google_compute_instance.web.zone
}

output "vm_machine_type" {
  description = "Compute Engine machine type"
  value       = google_compute_instance.web.machine_type
}

output "vm_internal_ip" {
  description = "Instance internal IPv4 address"
  value       = google_compute_instance.web.network_interface[0].network_ip
}

output "vm_external_ip" {
  description = "Instance external IPv4 address"

  value = try(
    google_compute_instance.web.network_interface[0].access_config[0].nat_ip,
    null
  )
}

output "application_url" {
  description = "CloudOps application URL"

  value = var.enable_external_ip ? format(
    "http://%s",
    google_compute_instance.web.network_interface[0].access_config[0].nat_ip
  ) : null
}

output "ssh_command" {
  description = "Administrative SSH command using IAP"

  value = join(" ", [
    "gcloud compute ssh",
    google_compute_instance.web.name,
    "--project=${var.project_id}",
    "--zone=${var.zone}",
    "--tunnel-through-iap"
  ])
}
