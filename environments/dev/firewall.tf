resource "google_compute_firewall" "allow_http" {
  count = var.enable_public_http ? 1 : 0

  project = var.project_id

  name = "${local.resource_prefix}-allow-http"

  network = google_compute_network.vpc.name

  description = "Allow HTTP access to web instances"

  direction = "INGRESS"
  priority  = 1000

  source_ranges = ["0.0.0.0/0"]

  target_tags = var.web_network_tags

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }
}

resource "google_compute_firewall" "allow_iap_ssh" {
  project = var.project_id

  name = "${local.resource_prefix}-allow-iap-ssh"

  network = google_compute_network.vpc.name

  description = "Allow administrative SSH through Google Cloud IAP"

  direction = "INGRESS"
  priority  = 1000

  source_ranges = var.iap_source_ranges

  target_tags = var.ssh_network_tags

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
}
