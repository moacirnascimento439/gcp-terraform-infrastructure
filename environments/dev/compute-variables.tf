variable "machine_type" {
  description = "Compute Engine machine type"
  type        = string
  default     = "e2-micro"
}

variable "boot_disk_size" {
  description = "Boot disk size in GB"
  type        = number
  default     = 10

  validation {
    condition     = var.boot_disk_size >= 10
    error_message = "Boot disk must be at least 10 GB."
  }
}

variable "boot_disk_type" {
  description = "Persistent disk type"
  type        = string
  default     = "pd-standard"
}

variable "boot_image" {
  description = "Compute Engine operating system image"
  type        = string
  default     = "debian-cloud/debian-12"
}

variable "enable_external_ip" {
  description = "Enable an ephemeral external IP"
  type        = bool
  default     = true
}

variable "enable_os_login" {
  description = "Enable IAM-based SSH access"
  type        = bool
  default     = true
}
