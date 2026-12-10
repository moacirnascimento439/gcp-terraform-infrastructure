output "project_information" {
  description = "Current Google Cloud project"

  value = {
    id   = data.google_project.current.project_id
    name = data.google_project.current.name
  }
}

output "environment" {
  description = "Current environment"
  value       = var.environment
}

output "network_name" {
  description = "Generated network name"
  value       = terraform_data.network.output.name
}

output "subnet_configuration" {
  description = "Generated subnet configuration"
  value       = local.subnets
}

output "instance_names" {
  description = "Generated compute instance names"

  value = [
    for instance in terraform_data.compute :
    instance.output.name
  ]
}

output "instance_configuration" {
  description = "Compute instance configuration"

  value = [
    for instance in terraform_data.compute :
    instance.output
  ]
}

output "resource_count" {
  description = "Total simulated managed resources"

  value = (
    1 +
    length(local.subnets) +
    var.instance_count
  )
}

output "common_labels" {
  description = "Resource labels"
  value       = local.common_labels
}
