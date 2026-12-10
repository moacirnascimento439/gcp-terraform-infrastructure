provider "google" {
  project = local.project_id
  region  = local.region
  zone    = local.zone
}

provider "google" {
  alias   = "secondary"
  project = local.project_id
  region  = "us-east1"
  zone    = "us-east1-b"
}
