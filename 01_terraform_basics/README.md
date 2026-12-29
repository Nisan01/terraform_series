# Terraform Basics

## What is Infrastructure as Code?

Infrastructure as code (IaC) means describing servers, networks, databases, and other infrastructure in files instead of creating them manually.

Terraform is an IaC tool that uses declarative configuration to define resources and manage their lifecycle.

## Benefits

- Repeatable and automated provisioning
- Version-controlled infrastructure
- Reduced manual configuration errors
- Consistent environments across stages
- Previewable infrastructure changes
- Efficient use and cleanup of cloud resources

## Terraform vs. Ansible

Terraform is primarily used to provision and manage infrastructure resources. Ansible is primarily used to configure systems and deploy applications.

Terraform is state-aware and declarative. Ansible is agentless and task-oriented. They are often used together:

1. Terraform creates infrastructure.
2. Ansible installs and configures software.

## Basic Terraform Workflow

```bash
terraform init
terraform plan
terraform apply
terraform destroy
```

- `terraform init` initializes the working directory and downloads providers.
- `terraform plan` shows what Terraform intends to change.
- `terraform apply` applies the planned changes.
- `terraform destroy` removes the managed infrastructure.

For the full course overview, return to the [Terraform Series](../README.md).
