# CloudOps FinOps Strategy

## Objective

Minimize unnecessary cloud expenditure
during development and experimentation.

## Resource Strategy

- Small Compute Engine machine type
- Standard persistent disk
- Regional Cloud Storage bucket
- State object lifecycle management
- No unnecessary production environments

## Operational Controls

- Stop compute instances when unused.
- Monitor Cloud Billing regularly.
- Review storage and network charges.
- Configure budget alerts.
- Investigate unexpected spending.
- Review infrastructure before provisioning.

## Budget Alerts

Budget alerts provide spending notifications.

They do not automatically impose a hard
limit on Google Cloud spending.

## Residual Costs

Stopping a VM does not necessarily
eliminate storage or other associated costs.

## Future Improvements

- Automated resource scheduling
- Cost allocation labels
- Budget monitoring dashboards
- Environment lifecycle automation
