# Terraform Series

Terraform is an infrastructure as code (IaC) tool that uses a declarative configuration language to define, provision, and manage infrastructure across public clouds and on-premises platforms.

## Why use Terraform?

- **Infrastructure as code:** Store and review infrastructure changes in version control.
- **Consistent environments:** Reuse configuration to create predictable development, testing, and production environments.
- **Automation:** Reduce manual work and speed up deployments.
- **Fewer human errors:** Replace repetitive manual provisioning with repeatable workflows.
- **Better resource management:** Plan changes before applying them and track infrastructure state.
- **Multi-cloud support:** Manage resources from many providers with one workflow.

## Terraform and Ansible

| Terraform | Ansible |
| --- | --- |
| Primarily manages infrastructure lifecycle and resources | Primarily configures systems and applications |
| Declarative and state-aware | Procedural and agentless |
| Tracks the desired infrastructure state | Executes tasks to reach the desired configuration |

The tools can complement each other: Terraform may provision servers and networks, while Ansible configures software and services on those servers.

## Core workflow

```text
Write configuration -> Initialize -> Plan -> Apply -> Maintain
```

1. **Write:** Declare infrastructure in `.tf` files.
2. **Initialize:** Download providers and modules with `terraform init`.
3. **Plan:** Preview changes with `terraform plan`.
4. **Apply:** Create or update resources with `terraform apply`.
5. **Maintain:** Repeat the workflow as infrastructure requirements change.

## Lessons

- [01 - Terraform Basics](./01_terraform_basics/README.md): Learn core IaC concepts, provider blocks, and resource blocks.
- [02 - Your First Terraform Automation](./02_first_terraform_automation/): Create a local file with Terraform using the `local` provider.
- [03 - Terraform Lifecycle](./03_terraform_lifecycle/README.md): Format, validate, initialize, plan, and apply a Terraform configuration.
- [04 - AWS EC2 Provisioning](./04_aws_ec2_provisioning/): Configure AWS and provision EC2 infrastructure.

## Getting started

Install Terraform and configure access to the provider you will use. From a lesson directory, run:

```bash
terraform init
terraform validate
terraform plan
terraform apply
```

Use `terraform destroy` when you want Terraform to remove the resources managed by that configuration.
