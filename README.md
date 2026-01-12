# LarvaeDetectionInfra Terraform layout

This repository has been restructured into a modular Terraform layout.

- Modules: `modules/`
- Environments: `envs/<env>` (example: `envs/dev`)

To work with the example dev environment:

1. cd envs/dev
2. Copy `terraform.tfvars.example` to `terraform.tfvars` and update values.
3. terraform init
4. terraform plan
