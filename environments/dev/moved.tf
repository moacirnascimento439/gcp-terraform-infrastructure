moved {
  from = google_compute_network.vpc
  to   = module.network.google_compute_network.vpc
}

moved {
  from = google_compute_subnetwork.subnets
  to   = module.network.google_compute_subnetwork.subnets
}

moved {
  from = google_service_account.vm
  to   = module.security.google_service_account.vm
}

moved {
  from = google_project_iam_member.vm_roles
  to   = module.security.google_project_iam_member.vm_roles
}

moved {
  from = google_compute_firewall.allow_http
  to   = module.security.google_compute_firewall.allow_http
}

moved {
  from = google_compute_firewall.allow_iap_ssh
  to   = module.security.google_compute_firewall.allow_iap_ssh
}

moved {
  from = google_compute_instance.web
  to   = module.compute.google_compute_instance.web
}
