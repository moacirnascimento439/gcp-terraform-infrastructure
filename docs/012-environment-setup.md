# LAB-012 - Google Cloud Environment Setup

## Author

Moacir de Jesus Nascimento

## Objective

Configure Terraform integration with
Google Cloud Platform.

## Technologies

- Terraform CLI
- Google Cloud Provider
- Google Cloud CLI
- Application Default Credentials
- HCL

## Authentication Strategy

Use Google Cloud Shell credentials
without embedding static credentials
in the Terraform configuration.

## Environment

- Project: cloudops-infrastructure-lab
- Region: us-central1
- Zone: us-central1-a

## Infrastructure Strategy

Use independent resource names and
Terraform state to preserve the
previous Bash-managed infrastructure.

## Practical Activities

- Google Cloud authentication validation
- Google Cloud API inventory
- Provider configuration
- Dependency initialization
- Data source configuration
- Project information retrieval

## Cost Management

This laboratory only reads project
information and does not provision
cloud infrastructure.
