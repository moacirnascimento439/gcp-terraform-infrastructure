# LAB-015 - VPC Provisioning

## Author

Moacir de Jesus Nascimento

## Objective

Provision real Google Cloud networking
resources using Terraform.

## Infrastructure

- Custom-mode VPC
- Regional web subnet
- Regional private subnet
- Private Google Access
- Regional dynamic routing

## Network Configuration

| Resource | Configuration |
|---|---|
| VPC | cloudops-tf-dev-vpc |
| Region | us-central1 |
| Web subnet | 10.20.1.0/24 |
| Private subnet | 10.20.2.0/24 |

## Terraform Concepts

- Google Cloud Provider
- Declarative provisioning
- Input variables
- Local values
- For each
- Resource references
- Implicit dependencies
- Outputs
- State management
- Idempotency

## Validation

- Terraform validate
- Terraform plan
- Terraform state list
- Google Cloud CLI verification
- Infrastructure idempotency

## Cost Management

No virtual machines, public IP addresses
or persistent disks are provisioned
during this laboratory.

## Next Steps

Configure IAM and firewall rules before
provisioning Compute Engine instances.
