locals {
  project_id   = "cloudops-infrastructure-lab"
  project_name = "cloudops-tf"
  environment  = "dev"

  region = "us-central1"
  zone   = "us-central1-a"

  resource_prefix = "${local.project_name}-${local.environment}"

  common_labels = {
    project     = "cloudops"
    environment = local.environment
    managed_by  = "terraform"
    owner       = "moacir"
  }

  network_cidr = "10.20.0.0/16"

  subnet_names = [
    "web",
    "private"
  ]

  machine_config = {
    machine_type = "e2-micro"
    disk_size    = 10
    monitoring   = true
  }

  subnet_config = {
    web = {
      cidr = cidrsubnet(local.network_cidr, 8, 1)
    }

    private = {
      cidr = cidrsubnet(local.network_cidr, 8, 2)
    }
  }
}
