output "vm_name" {
  value = google_compute_instance.web.name
}

output "vm_zone" {
  value = google_compute_instance.web.zone
}

output "vm_machine_type" {
  value = google_compute_instance.web.machine_type
}

output "vm_internal_ip" {
  value = google_compute_instance.web.network_interface[0].network_ip
}

output "vm_external_ip" {
  value = try(
    google_compute_instance.web.network_interface[0].access_config[0].nat_ip,
    null
  )
}

output "application_url" {
  value = var.enable_external_ip ? format(
    "http://%s",
    google_compute_instance.web.network_interface[0].access_config[0].nat_ip
  ) : null
}

output "ssh_command" {
  value = join(" ", [
    "gcloud compute ssh",
    google_compute_instance.web.name,
    "--project=${var.project_id}",
    "--zone=${var.zone}",
    "--tunnel-through-iap"
  ])
}
