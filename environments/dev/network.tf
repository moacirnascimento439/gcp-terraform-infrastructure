resource "google_compute_network" "vpc" {
  project = var.project_id

  name = "${local.resource_prefix}-vpc"

  description = "CloudOps Terraform custom VPC"

  auto_create_subnetworks = false

  routing_mode = "REGIONAL"
}

resource "google_compute_subnetwork" "subnets" {
  for_each = local.subnet_config

  project = var.project_id

  name = "${local.resource_prefix}-subnet-${each.key}"

  region = var.region

  network = google_compute_network.vpc.id

  ip_cidr_range = each.value.cidr

  private_ip_google_access = each.value.private_google_access

  description = "CloudOps ${each.key} subnet"
}
