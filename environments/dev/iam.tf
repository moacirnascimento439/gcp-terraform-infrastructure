resource "google_service_account" "vm" {
  project = var.project_id

  account_id = "${local.resource_prefix}-vm-sa"

  display_name = "CloudOps Terraform VM Service Account"

  description = "Dedicated identity for CloudOps compute instances"
}

resource "google_project_iam_member" "vm_roles" {
  for_each = var.service_account_roles

  project = var.project_id

  role = each.value

  member = "serviceAccount:${google_service_account.vm.email}"
}
