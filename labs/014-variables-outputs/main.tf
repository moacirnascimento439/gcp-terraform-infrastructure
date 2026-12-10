data "google_project" "current" {
  project_id = var.project_id
}

resource "terraform_data" "network" {
  input = {
    name        = "${local.resource_prefix}-vpc"
    base_cidr   = var.network_cidr
    environment = var.environment
  }
}

resource "terraform_data" "subnets" {
  for_each = local.subnets

  input = {
    name    = each.value.name
    cidr    = each.value.cidr
    network = terraform_data.network.output.name
    region  = var.region
  }
}

resource "terraform_data" "compute" {
  count = var.instance_count

  input = {
    name = format(
      "%s-vm-web-%02d",
      local.resource_prefix,
      count.index + 1
    )

    machine_type = var.machine_type
    disk_size    = var.disk_size
    zone         = var.zone
    subnet       = terraform_data.subnets["web"].output.name
    monitoring   = var.enable_monitoring
    tags         = var.network_tags
    labels       = local.common_labels
  }
}
