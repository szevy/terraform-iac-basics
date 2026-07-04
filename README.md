# Terraform IaC Basics

A hands-on Infrastructure-as-Code project demonstrating core Terraform concepts: providers, variables, resource iteration, dependencies, templating, and outputs. Uses the `local` and `random` providers so it runs entirely offline with zero cloud cost.

## Overview

This project provisions a set of local resources (configuration and node files) parameterised by input variables, generating a unique deployment ID and rendering a config file from a template. It demonstrates the same Terraform patterns used to provision real cloud infrastructure, but with free local providers.

## Concepts Demonstrated

- **Providers** - declaring and using multiple providers (`local`, `random`)
- **Variables** - typed input variables with defaults and validation
- **Variable files** - separating values (`terraform.tfvars`) from definitions (`variables.tf`)
- **Resource iteration** - `count` to provision multiple resources from a single block
- **Dependencies** - implicit ordering via resource references (Terraform builds the dependency graph automatically)
- **Templating** - `templatefile` to render a config from a template and variables
- **Outputs** - exposing useful values after apply
- **State management** - understanding `terraform.tfstate` (excluded from version control)

## Project Structure

```
.
├── main.tf                  # Resources (random_id, config file, node files)
├── variables.tf             # Input variable definitions (with validation)
├── outputs.tf               # Output values
├── terraform.tfvars         # Variable values
├── templates/
│   └── config.tftpl         # Template rendered into the config file
└── .gitignore               # Excludes state files and provider downloads
```

## Prerequisites

- Terraform (v1.x)

## How to Run

1. **Initialise** (downloads the providers)
   ```bash
   terraform init
   ```

2. **Plan** (preview the changes without applying)
   ```bash
   terraform plan
   ```

3. **Apply** (create the resources)
   ```bash
   terraform apply
   ```
   Type `yes` when prompted. Terraform creates the resources and displays the outputs.

4. **Inspect the results**
   ```bash
   ls output/
   cat output/config.txt
   ```

5. **Destroy** (tear everything down)
   ```bash
   terraform destroy
   ```
   Type `yes` when prompted.

## Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `project_name` | Name of the project | `ml-platform` |
| `environment` | Deployment environment | `dev` |
| `instance_count` | Number of node files to create (1-10) | `3` |

## Outputs

| Output | Description |
|--------|-------------|
| `deployment_id` | Randomly generated deployment ID |
| `config_file_path` | Path to the generated config file |
| `node_count` | Number of node files created |
| `node_files` | List of created node file paths |

## Notes

This project uses the `local` and `random` providers for a zero-cost, offline demonstration. The same patterns - variables, `count`, dependencies, templating, and outputs - apply directly to cloud providers (AWS, GCP, Azure). For example, the `count`-based file creation mirrors provisioning multiple cloud instances, and the same approach manages cloud IAM (service accounts, role bindings), storage, and networking as code.
