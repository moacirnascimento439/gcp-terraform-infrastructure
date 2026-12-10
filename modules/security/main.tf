resource "google_service_account" "vm" {
  project = var.project_id

  account_id = "${var.resource_prefix}-vm-sa"

  display_name = "CloudOps Terraform VM Service Account"

  description = "Dedicated identity for CloudOps compute instances"
}

resource "google_project_iam_member" "vm_roles" {
  for_each = var.service_account_roles

  project = var.project_id
  role    = each.value
  member  = "serviceAccount:${google_service_account.vm.email}"
}

resource "google_compute_firewall" "allow_http" {
  count = var.enable_public_http ? 1 : 0

  project = var.project_id

  name = "${var.resource_prefix}-allow-http"

  network = var.network_name

  description = "Allow HTTP access to web instances"

  direction = "INGRESS"
  priority  = 1000

  source_ranges = ["0.0.0.0/0"]
  target_tags   = var.web_network_tags

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }
}

resource "google_compute_firewall" "allow_iap_ssh" {
  project = var.project_id

  name = "${var.resource_prefix}-allow-iap-ssh"

  network = var.network_name

  description = "Allow administrative SSH through Google Cloud IAP"

  direction = "INGRESS"
  priority  = 1000

  source_ranges = var.iap_source_ranges
  target_tags   = var.ssh_network_tags

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
}
