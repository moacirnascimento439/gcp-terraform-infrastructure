variable "project_id" {
  description = "Google Cloud project ID"
  type        = string
  default     = "cloudops-infrastructure-lab"
}

variable "region" {
  description = "Terraform state bucket location"
  type        = string
  default     = "us-central1"
}
