output "project_id" {
  description = "Google Cloud project identifier"
  value       = data.google_project.current.project_id
}

output "project_name" {
  description = "Google Cloud project name"
  value       = data.google_project.current.name
}

output "project_number" {
  description = "Google Cloud project number"
  value       = data.google_project.current.number
}
