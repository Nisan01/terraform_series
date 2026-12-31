# Terraform Workspaces

Terraform workspaces allow one Terraform configuration to manage separate state files for environments such as development, staging, and production.

Every workspace uses the same configuration but has its own state. For example:

- `dev` manages development infrastructure
- `staging` manages staging infrastructure
- `prod` manages production infrastructure

Workspaces are not a replacement for variable files or separate environment configurations. Use variables and workspace-specific logic when resource names or settings must differ between environments.

## Using Git Branches with Workspaces

Use Git branches to manage configuration changes and Terraform workspaces to separate the state of each environment:

| Git branch | Terraform workspace | Typical use |
| --- | --- | --- |
| `dev` | `dev` | Development changes and testing |
| `staging` | `staging` | Pre-production validation |
| `main` | `prod` | Production configuration |

Create or switch to a branch, then select the matching workspace:

```bash
git switch dev
terraform workspace select dev
terraform plan
terraform apply
```

For staging:

```bash
git switch staging
terraform workspace select staging
terraform plan
terraform apply
```

For production:

```bash
git switch main
terraform workspace select prod
terraform plan
terraform apply
```

Keep code and state aligned by reviewing the selected branch and workspace together:

```bash
git branch --show-current
terraform workspace show
```

Merge changes through the normal Git workflow after validating them in the lower environments. Do not apply a `dev` branch to the `prod` workspace unless that change has been reviewed and intentionally promoted.

## Prerequisites

Before initializing this configuration:

- Configure AWS credentials
- Create the S3 bucket and DynamoDB table used by the backend
- Run the commands from the `08_terraform_workspace` directory

The backend is configured in `terraform.tf`.

> The S3 bucket name must be globally unique. Replace `my-tfstate-bucket-578` with an available bucket name in both `terraform.tf` and `remote_backend/s3bucket.tf`.

> The DynamoDB table name must match in `terraform.tf` and `remote_backend/dynamodb.tf`. The table should use `LockID` as its partition key.

## Create the Backend Resources

> Lessons 07, 08 and 09 share one S3 bucket and DynamoDB table. If you already
> created them in an earlier lesson, skip the `remote_backend/` apply.

Create the backend resources from the `remote_backend/` directory:

```bash
cd remote_backend
terraform init
terraform apply
```

Then return to the main configuration directory:

```bash
cd ..
```

Initialize the S3 backend:

```bash
terraform init
```

## Manage Workspaces

List existing workspaces:

```bash
terraform workspace list
```

The `default` workspace usually exists automatically.

Create and select a workspace:

```bash
terraform workspace new dev
terraform workspace new staging
terraform workspace new prod
```

Create a workspace and select it in one command, or switch between existing workspaces:

```bash
terraform workspace select dev
terraform workspace select staging
terraform workspace select prod
```

Display the currently selected workspace:

```bash
terraform workspace show
```

Delete a workspace that is no longer used:

```bash
terraform workspace select default
terraform workspace delete dev
```

Terraform cannot delete the workspace that is currently selected.

## Deploy an Environment

Select the target workspace and run the normal Terraform workflow:

```bash
terraform workspace select dev
terraform plan
terraform apply
```

Repeat the same commands after selecting `staging` or `prod`.

The configuration can reference the active workspace with `terraform.workspace`. For example:

```hcl
tags = {
  Environment = terraform.workspace
}
```

When an S3 backend is used, Terraform stores workspace state under a separate workspace key rather than overwriting the state from another workspace.

## Clean Up

Destroy resources in each workspace before deleting it:

```bash
terraform workspace select dev
terraform destroy

terraform workspace select staging
terraform destroy

terraform workspace select prod
terraform destroy
```

Remove the backend resources only after all workspace infrastructure is destroyed:

```bash
terraform workspace select default
cd remote_backend
terraform destroy
```
