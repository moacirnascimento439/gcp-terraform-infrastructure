# CloudOps Terraform Infrastructure

[![CloudOps Terraform CI](https://github.com/moacirnascimento439/gcp-terraform-infrastructure/actions/workflows/terraform-ci.yml/badge.svg)](https://github.com/moacirnascimento439/gcp-terraform-infrastructure/actions/workflows/terraform-ci.yml)

![Google Cloud](https://img.shields.io/badge/Google_Cloud-4285F4?logo=googlecloud&logoColor=white)
![Terraform](https://img.shields.io/badge/Terraform-844FBA?logo=terraform&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-2088FF?logo=githubactions&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-FCC624?logo=linux&logoColor=black)
![License](https://img.shields.io/badge/License-MIT-green)

## Overview

A hands-on Cloud Engineering project designed
to provision, secure, automate and validate
Google Cloud infrastructure using Terraform.

## Author

Moacir de Jesus Nascimento

## Architecture

```mermaid
flowchart TD
    Engineer --> Terraform
    Engineer --> GitHub
    GitHub --> CI[GitHub Actions]
    CI --> Tests[Terraform Test]
    CI --> TFLint
    CI --> Trivy
    Terraform --> GCS[Remote State]
    Terraform --> Network
    Terraform --> Security
    Terraform --> Compute
    Network --> VPC
    Security --> IAM
    Security --> Firewall
    VPC --> VM[Compute Engine]
    IAM --> VM
    Firewall --> VM
    VM --> Nginx
    VM --> OpsAgent
    OpsAgent --> Monitoring
    OpsAgent --> Logging
```

## Technologies

- Google Cloud Platform
- Terraform and HCL
- Compute Engine
- Cloud Storage
- Virtual Private Cloud
- IAM and Identity-Aware Proxy
- Cloud Monitoring and Cloud Logging
- Debian Linux
- Nginx
- Bash
- GitHub Actions
- TFLint
- Trivy

## Engineering Features

- Infrastructure as Code
- Reusable Terraform modules
- Secure remote state
- State locking and object versioning
- Dedicated service accounts
- Automated application bootstrap
- Shielded VM
- OS Login and IAP
- Native Terraform tests
- Continuous integration
- Infrastructure security scanning

## Terraform Modules

| Module | Responsibility |
|---|---|
| Network | VPC and regional subnets |
| Security | IAM and firewall rules |
| Compute | VM and application deployment |

## Repository Structure

    bootstrap/
    environments/dev/
    modules/network/
    modules/security/
    modules/compute/
    architecture/
    app/
    docs/
    labs/
    scripts/
    tests/
    .github/workflows/

## Getting Started

Review the Google Cloud project settings.

Provision an independent state bucket using
the bootstrap configuration.

Configure the GCS backend with your bucket.

Create terraform.tfvars using the example file
and review all required variables.

Initialize and validate:

    terraform -chdir=environments/dev init
    terraform -chdir=environments/dev validate

Review the infrastructure plan:

    terraform -chdir=environments/dev plan

Apply only reviewed and approved plans.

## Testing and Quality

- Terraform formatting and validation
- Mock provider tests
- TFLint static analysis
- Trivy infrastructure security scanning
- Bash infrastructure validation
- GitHub Actions continuous integration

## Documentation

- [Architecture](architecture/)
- [Architecture Decisions](docs/adr/)
- [Operational Runbooks](docs/runbooks/)
- [Laboratory Documentation](docs/)
- [Validation Evidence](tests/results/)

## Security

Never commit Terraform state files,
cloud credentials or saved execution plans.

The CI workflow does not require cloud
deployment credentials.

## Cost Management

Compute instances, persistent disks,
external IP addresses, Cloud Storage
and observability can generate charges.

Stop unused development instances and
monitor Google Cloud Billing.

## Limitations

This project is an educational laboratory.

The architecture uses a single virtual machine
and public HTTP for demonstration.

Production deployments require HTTPS,
high availability and additional security controls.

## License

MIT
