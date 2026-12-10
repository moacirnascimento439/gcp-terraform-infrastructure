locals {
  resource_prefix = "${var.project_name}-${var.environment}"

  subnet_config = {
    web = {
      cidr                  = cidrsubnet(var.network_cidr, 8, 1)
      private_google_access = false
    }

    private = {
      cidr                  = cidrsubnet(var.network_cidr, 8, 2)
      private_google_access = true
    }
  }

  common_labels = {
    project     = var.project_name
    environment = var.environment
    managed_by  = "terraform"
    owner       = "moacir"
  }
}
