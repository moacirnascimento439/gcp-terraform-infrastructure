variable "enable_public_http" {
  description = "Allow public HTTP access to web instances"
  type        = bool
  default     = true
}

variable "iap_source_ranges" {
  description = "Google Cloud IAP TCP forwarding source ranges"
  type        = list(string)
  default     = ["35.235.240.0/20"]
}

variable "web_network_tags" {
  description = "Network tags for web instances"
  type        = list(string)
  default     = ["web-server"]
}

variable "ssh_network_tags" {
  description = "Network tags for administrative SSH access"
  type        = list(string)
  default     = ["iap-ssh"]
}

variable "service_account_roles" {
  description = "IAM roles required by the VM service account"
  type        = set(string)

  default = [
    "roles/logging.logWriter",
    "roles/monitoring.metricWriter"
  ]
}
