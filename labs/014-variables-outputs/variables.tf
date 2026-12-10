variable "project_id" {
  description = "Google Cloud project ID"
  type        = string
  default     = "cloudops-infrastructure-lab"
}

variable "project_name" {
  description = "Infrastructure project name"
  type        = string
  default     = "cloudops-tf"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"

  validation {
    condition = contains(
      ["dev", "staging", "prod"],
      var.environment
    )
    error_message = "Environment must be dev, staging or prod."
  }
}

variable "region" {
  description = "Google Cloud region"
  type        = string
  default     = "us-central1"
}

variable "zone" {
  description = "Google Cloud zone"
  type        = string
  default     = "us-central1-a"
}

variable "machine_type" {
  description = "Compute Engine machine type"
  type        = string
  default     = "e2-micro"
}

variable "disk_size" {
  description = "Boot disk size in GB"
  type        = number
  default     = 10

  validation {
    condition     = var.disk_size >= 10
    error_message = "Disk size must be at least 10 GB."
  }
}

variable "instance_count" {
  description = "Number of compute instances"
  type        = number
  default     = 1

  validation {
    condition = (
      var.instance_count >= 1 &&
      var.instance_count <= 3 &&
      floor(var.instance_count) == var.instance_count
    )
    error_message = "Instance count must be an integer between 1 and 3."
  }
}

variable "network_cidr" {
  description = "Base CIDR used for subnet calculations"
  type        = string
  default     = "10.20.0.0/16"

  validation {
    condition = (
      can(cidrsubnet(var.network_cidr, 8, 2)) &&
      endswith(var.network_cidr, "/16")
    )
    error_message = "Network CIDR must be a valid IPv4 /16 CIDR."
  }
}

variable "enable_monitoring" {
  description = "Enable infrastructure monitoring"
  type        = bool
  default     = true
}

variable "network_tags" {
  description = "Network tags for compute instances"
  type        = list(string)
  default     = ["web-server", "iap-ssh"]
}

variable "labels" {
  description = "Additional resource labels"
  type        = map(string)

  default = {
    owner      = "moacir"
    managed_by = "terraform"
  }
}
