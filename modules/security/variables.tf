variable "project_id" {
  type = string
}

variable "resource_prefix" {
  type = string
}

variable "network_name" {
  type = string
}

variable "enable_public_http" {
  type = bool
}

variable "iap_source_ranges" {
  type = list(string)
}

variable "web_network_tags" {
  type = list(string)
}

variable "ssh_network_tags" {
  type = list(string)
}

variable "service_account_roles" {
  type = set(string)
}
