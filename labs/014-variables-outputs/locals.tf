locals {
  resource_prefix = "${var.project_name}-${var.environment}"

  common_labels = merge(
    var.labels,
    {
      project     = var.project_name
      environment = var.environment
    }
  )

  subnets = {
    web = {
      name = "${local.resource_prefix}-subnet-web"
      cidr = cidrsubnet(var.network_cidr, 8, 1)
    }

    private = {
      name = "${local.resource_prefix}-subnet-private"
      cidr = cidrsubnet(var.network_cidr, 8, 2)
    }
  }
}
