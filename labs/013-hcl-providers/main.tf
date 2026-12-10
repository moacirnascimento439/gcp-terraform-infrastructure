data "google_project" "current" {
  project_id = local.project_id
}

data "google_compute_regions" "primary" {
  project = local.project_id
  status  = "UP"
}

data "google_compute_regions" "secondary" {
  provider = google.secondary
  project  = local.project_id
  status   = "UP"
}

resource "terraform_data" "network" {
  input = {
    name = "${local.resource_prefix}-vpc"
    cidr = local.network_cidr
  }
}

resource "terraform_data" "subnets" {
  for_each = local.subnet_config

  input = {
    name    = "${local.resource_prefix}-${each.key}"
    cidr    = each.value.cidr
    network = terraform_data.network.output.name
  }
}

resource "terraform_data" "compute" {
  input = {
    name         = "${local.resource_prefix}-vm"
    machine_type = local.machine_config.machine_type
    disk_size    = local.machine_config.disk_size
    subnet       = terraform_data.subnets["web"].output.name
    monitoring   = local.machine_config.monitoring
  }
}
