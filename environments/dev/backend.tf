terraform {
  backend "gcs" {
    bucket = "cloudops-tfstate-771552095212"
    prefix = "terraform/environments/dev"
  }
}
