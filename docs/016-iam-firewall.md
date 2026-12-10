# LAB-016 - IAM and Firewall

## Author

Moacir de Jesus Nascimento

## Objective

Implement declarative cloud security using
Terraform and Google Cloud.

## Infrastructure Components

- Dedicated Service Account
- IAM role assignments
- HTTP firewall rule
- Restricted IAP SSH firewall rule
- Network tags

## Terraform Resources

- google_service_account
- google_project_iam_member
- google_compute_firewall

## IAM Roles

- roles/logging.logWriter
- roles/monitoring.metricWriter

## Security Principles

- Least privilege
- Dedicated application identity
- Restricted administrative connectivity
- No static service account keys
- Non-authoritative IAM member management
- Network segmentation

## Firewall Configuration

HTTP:
- TCP 80
- Public access
- web-server tag

SSH:
- TCP 22
- IAP source range: 35.235.240.0/20
- iap-ssh tag

## Validation

- Terraform validate
- Terraform plan
- Terraform state inspection
- Google Cloud CLI verification
- Idempotency testing

## Limitations

No virtual machine is deployed in this lab.
Effective connectivity tests will be
performed during LAB-017.

## Cost Management

No compute instances or persistent disks
are created during this laboratory.
