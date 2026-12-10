output "network_name" {
  value = google_compute_network.vpc.name
}

output "network_id" {
  value = google_compute_network.vpc.id
}

output "network_self_link" {
  value = google_compute_network.vpc.self_link
}

output "subnet_names" {
  value = {
    for key, subnet in google_compute_subnetwork.subnets :
    key => subnet.name
  }
}

output "subnet_ids" {
  value = {
    for key, subnet in google_compute_subnetwork.subnets :
    key => subnet.id
  }
}

output "subnet_cidrs" {
  value = {
    for key, subnet in google_compute_subnetwork.subnets :
    key => subnet.ip_cidr_range
  }
}

output "private_google_access" {
  value = {
    for key, subnet in google_compute_subnetwork.subnets :
    key => subnet.private_ip_google_access
  }
}
