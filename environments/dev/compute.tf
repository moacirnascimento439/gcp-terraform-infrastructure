resource "google_compute_instance" "web" {
  project = var.project_id

  name = "${local.resource_prefix}-vm-web-01"

  machine_type = var.machine_type

  zone = var.zone

  description = "CloudOps Terraform web server"

  tags = distinct(
    concat(
      var.web_network_tags,
      var.ssh_network_tags
    )
  )

  labels = local.common_labels

  boot_disk {
    auto_delete = true

    initialize_params {
      image = var.boot_image
      size  = var.boot_disk_size
      type  = var.boot_disk_type
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.subnets["web"].id

    dynamic "access_config" {
      for_each = var.enable_external_ip ? [1] : []

      content {}
    }
  }

  service_account {
    email = google_service_account.vm.email

    scopes = [
      "https://www.googleapis.com/auth/cloud-platform"
    ]
  }

  metadata = {
    enable-oslogin         = var.enable_os_login ? "TRUE" : "FALSE"
    block-project-ssh-keys = "TRUE"

    startup-script = templatefile(
      "${path.module}/startup/bootstrap.sh.tftpl",
      {
        html_base64 = filebase64(
          "${path.module}/../../app/index.html"
        )
      }
    )
  }

  shielded_instance_config {
    enable_secure_boot          = true
    enable_vtpm                 = true
    enable_integrity_monitoring = true
  }

  scheduling {
    automatic_restart   = true
    on_host_maintenance = "MIGRATE"
    provisioning_model  = "STANDARD"
  }

  deletion_protection = false

  depends_on = [
    google_project_iam_member.vm_roles,
    google_compute_firewall.allow_http,
    google_compute_firewall.allow_iap_ssh
  ]
}
