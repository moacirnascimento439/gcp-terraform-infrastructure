# INC-013 - Invalid Google Cloud Data Source

## Author

Moacir de Jesus Nascimento

## Symptoms

Terraform validation failed with:

Error: Invalid data source

The Google Cloud provider did not support
google_compute_region.

## Root Cause

The configuration referenced an unsupported
data source in the installed Google provider.

## Resolution

- Replaced google_compute_region with
  google_compute_regions.
- Updated the output references.
- Used the contains() function to validate
  regional availability.
- Repeated configuration validation.
- Generated and applied a new execution plan.

## Lessons Learned

- Validate provider compatibility.
- Inspect provider schemas.
- Consult official documentation.
- Validate configurations before provisioning.
- Avoid unsupported resource references.

## Status

Resolved.
