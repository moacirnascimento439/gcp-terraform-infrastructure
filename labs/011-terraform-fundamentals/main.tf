terraform {
  required_version = ">= 1.4.0"
}

resource "terraform_data" "cloudops" {
  input = {
    project     = "CloudOps Terraform Infrastructure"
    author      = "Moacir de Jesus Nascimento"
    environment = "staging"
    cloud       = "Google Cloud Platform"
    managed_by  = "Terraform"
  }
}

output "project_information" {
  description = "CloudOps project information"
  value       = terraform_data.cloudops.output
}
