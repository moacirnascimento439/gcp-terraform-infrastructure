variable "project_id" {
  description = "Google Cloud project ID"
  type        = string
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
    error_message = "Invalid environment."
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

variable "network_cidr" {
  description = "Base CIDR for subnet calculations"
  type        = string
  default     = "10.20.0.0/16"

  validation {
    condition = (
      can(cidrnetmask(var.network_cidr)) &&
      endswith(var.network_cidr, "/16")
    )
    error_message = "A valid IPv4 /16 CIDR is required."
  }
}
