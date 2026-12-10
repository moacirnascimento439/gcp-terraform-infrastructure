output "state_bucket_name" {
  description = "Terraform remote state bucket name"
  value       = google_storage_bucket.terraform_state.name
}

output "state_bucket_url" {
  description = "Terraform remote state bucket URL"
  value       = google_storage_bucket.terraform_state.url
}

output "state_bucket_location" {
  description = "Terraform state bucket location"
  value       = google_storage_bucket.terraform_state.location
}
