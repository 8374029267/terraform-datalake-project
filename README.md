# Terraform Data Lake (Practice Project)

Builds a small data lake with three S3 buckets (raw, clean, final) using one reusable Terraform module.
It runs on a local fake AWS (Moto), so no real cloud account or cost is needed.

## What it uses
- Provider setup and variables
- Locals and `for_each` on a module
- Input validation
- Outputs with a for expression

## How to run
1. Start Moto on port 4566
2. Run the commands:

terraform init
terraform plan
terraform apply
terraform destroy

## Notes
- The keys in `main.tf` are fake and only work with the local fake AWS
- State files are not committed (see `.gitignore`)
