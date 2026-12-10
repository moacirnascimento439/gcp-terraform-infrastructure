output "network_name" {
  description = "VPC network name"
  value       = google_compute_network.vpc.name
}

output "network_id" {
  description = "VPC resource identifier"
  value       = google_compute_network.vpc.id
}

output "network_self_link" {
  description = "VPC resource URL"
  value       = google_compute_network.vpc.self_link
}

output "subnet_names" {
  description = "Subnet names"

  value = {
    for key, subnet in google_compute_subnetwork.subnets :
    key => subnet.name
  }
}

output "subnet_cidrs" {
  description = "Subnet CIDR ranges"

  value = {
    for key, subnet in google_compute_subnetwork.subnets :
    key => subnet.ip_cidr_range
  }
}

output "subnet_ids" {
  description = "Subnet identifiers"

  value = {
    for key, subnet in google_compute_subnetwork.subnets :
    key => subnet.id
  }
}

output "private_google_access" {
  description = "Private Google Access status"

  value = {
    for key, subnet in google_compute_subnetwork.subnets :
    key => subnet.private_ip_google_access
  }
}
