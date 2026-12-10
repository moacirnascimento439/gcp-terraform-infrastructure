# LAB-013 - HCL and Providers

## Author

Moacir de Jesus Nascimento

## Objective

Develop practical knowledge of HCL expressions,
provider aliases and resource dependencies.

## Technologies

- Terraform CLI
- HashiCorp Configuration Language
- Google Cloud Provider
- Graphviz
- Google Cloud Shell
- Git

## Concepts

- Local values
- Maps and objects
- Provider aliases
- Data sources
- Resource references
- for_each
- CIDR calculations
- Implicit dependencies
- Dependency graphs
- Terraform console
- Idempotency

## Architecture Simulation

The laboratory models a network,
two subnets and a compute instance
using terraform_data resources.

## Dependency Graph

![Terraform Dependency Graph](../labs/013-hcl-providers/dependency-graph.svg)

## Troubleshooting

See incidents/INC-013-invalid-data-source.md.

## Cost Management

No external cloud infrastructure
is provisioned in this laboratory.

## Validation

See the laboratory results directory
for idempotency test evidence.
