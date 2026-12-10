# LAB-017 - Compute Engine Provisioning

## Author

Moacir de Jesus Nascimento

## Objective

Provision a secure Compute Engine instance
using Terraform and automated bootstrap scripts.

## Technologies

- Terraform
- Google Cloud Platform
- Compute Engine
- Debian Linux
- Nginx
- Google Cloud Ops Agent
- Bash
- HTML and CSS

## Infrastructure

- e2-micro virtual machine
- 10 GB standard persistent disk
- Dedicated Service Account
- Custom VPC and regional subnet
- Ephemeral external IP

## Security

- Shielded VM
- Secure Boot
- Virtual TPM
- Integrity Monitoring
- OS Login
- IAP SSH access
- Least privilege IAM

## Automation

- Startup script
- Templatefile function
- Base64 application deployment
- Automated service installation
- Application health endpoint
- Infrastructure validation script

## Observability

Google Cloud Ops Agent is configured
to collect operating system telemetry.

Successful telemetry delivery must be
verified in Cloud Monitoring.

## Validation

See tests/results/017-compute-validation.txt.

## Limitations

This is a single-instance laboratory
without load balancing or high availability.

Public HTTP is used for demonstration only.
Production deployments require HTTPS.

## Cost Management

Compute instances, persistent disks,
network traffic and observability may
generate cloud charges.
