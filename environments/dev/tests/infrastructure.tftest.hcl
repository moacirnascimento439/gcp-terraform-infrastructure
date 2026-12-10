mock_provider "google" {}

variables {
  project_id   = "cloudops-infrastructure-lab"
  project_name = "cloudops-tf"
  environment  = "dev"
  region       = "us-central1"
  zone         = "us-central1-a"
  network_cidr = "10.20.0.0/16"
}

run "validate_network" {
  command = plan

  assert {
    condition     = output.network_name == "cloudops-tf-dev-vpc"
    error_message = "Invalid VPC name."
  }

  assert {
    condition     = output.subnet_cidrs["web"] == "10.20.1.0/24"
    error_message = "Invalid web subnet."
  }

  assert {
    condition     = output.subnet_cidrs["private"] == "10.20.2.0/24"
    error_message = "Invalid private subnet."
  }
}

run "validate_security" {
  command = plan

  assert {
    condition = contains(
      output.service_account_roles,
      "roles/logging.logWriter"
    )

    error_message = "Missing logging role."
  }

  assert {
    condition = contains(
      output.service_account_roles,
      "roles/monitoring.metricWriter"
    )

    error_message = "Missing monitoring role."
  }

  assert {
    condition = contains(
      output.security_network_tags.ssh,
      "iap-ssh"
    )

    error_message = "Missing IAP network tag."
  }
}

run "validate_compute" {
  command = plan

  assert {
    condition     = output.vm_name == "cloudops-tf-dev-vm-web-01"
    error_message = "Invalid instance name."
  }

  assert {
    condition     = output.vm_machine_type == "e2-micro"
    error_message = "Invalid machine type."
  }
}
