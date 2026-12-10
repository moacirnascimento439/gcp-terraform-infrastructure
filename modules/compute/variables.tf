variable "project_id" {
  type = string
}

variable "resource_prefix" {
  type = string
}

variable "zone" {
  type = string
}

variable "machine_type" {
  type = string
}

variable "boot_disk_size" {
  type = number
}

variable "boot_disk_type" {
  type = string
}

variable "boot_image" {
  type = string
}

variable "subnetwork_id" {
  type = string
}

variable "service_account_email" {
  type = string
}

variable "network_tags" {
  type = list(string)
}

variable "labels" {
  type = map(string)
}

variable "enable_external_ip" {
  type = bool
}

variable "enable_os_login" {
  type = bool
}

variable "html_base64" {
  type = string
}
