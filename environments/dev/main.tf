module "network" {
  source = "../../modules/network"

  project_id      = var.project_id
  region          = var.region
  resource_prefix = local.resource_prefix
  subnet_config   = local.subnet_config
}

module "security" {
  source = "../../modules/security"

  project_id            = var.project_id
  resource_prefix       = local.resource_prefix
  network_name          = module.network.network_name
  enable_public_http    = var.enable_public_http
  iap_source_ranges     = var.iap_source_ranges
  web_network_tags      = var.web_network_tags
  ssh_network_tags      = var.ssh_network_tags
  service_account_roles = var.service_account_roles
}

module "compute" {
  source = "../../modules/compute"

  project_id      = var.project_id
  resource_prefix = local.resource_prefix
  zone            = var.zone

  machine_type   = var.machine_type
  boot_disk_size = var.boot_disk_size
  boot_disk_type = var.boot_disk_type
  boot_image     = var.boot_image

  subnetwork_id         = module.network.subnet_ids["web"]
  service_account_email = module.security.service_account_email

  network_tags = distinct(concat(
    var.web_network_tags,
    var.ssh_network_tags
  ))

  labels = local.common_labels

  enable_external_ip = var.enable_external_ip
  enable_os_login    = var.enable_os_login

  html_base64 = filebase64(
    "${path.module}/../../app/index.html"
  )

  depends_on = [
    module.security
  ]
}
