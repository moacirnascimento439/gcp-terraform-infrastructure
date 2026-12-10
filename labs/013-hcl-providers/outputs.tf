output "google_cloud_project" {
  value = data.google_project.current.project_id
}

output "primary_region" {
  value = local.region
}

output "secondary_region" {
  value = "us-east1"
}

output "primary_region_available" {
  value = contains(
    data.google_compute_regions.primary.names,
    local.region
  )
}

output "secondary_region_available" {
  value = contains(
    data.google_compute_regions.secondary.names,
    "us-east1"
  )
}

output "resource_prefix" {
  value = local.resource_prefix
}

output "subnet_configuration" {
  value = local.subnet_config
}

output "compute_configuration" {
  value = terraform_data.compute.output
}

output "resource_count" {
  value = 2 + length(local.subnet_config)
}

output "common_labels" {
  value = local.common_labels
}
