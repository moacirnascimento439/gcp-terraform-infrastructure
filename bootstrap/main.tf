data "google_project" "current" {
  project_id = var.project_id
}

resource "google_storage_bucket" "terraform_state" {
  project = var.project_id

  name = "cloudops-tfstate-${data.google_project.current.number}"

  location      = var.region
  storage_class = "STANDARD"

  uniform_bucket_level_access = true

  public_access_prevention = "enforced"

  force_destroy = false

  versioning {
    enabled = true
  }

  lifecycle_rule {
    condition {
      days_since_noncurrent_time = 30
      num_newer_versions         = 5
      with_state                 = "ARCHIVED"
    }

    action {
      type = "Delete"
    }
  }

  labels = {
    project    = "cloudops"
    managed_by = "terraform"
    purpose    = "remote-state"
    owner      = "moacir"
  }

  lifecycle {
    prevent_destroy = true
  }
}
