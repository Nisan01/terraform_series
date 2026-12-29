
# Terraform Lifecycle

The Terraform lifecycle includes the following common commands:

## Format and validate

```bash
terraform fmt
terraform validate
```

- `terraform fmt` formats Terraform configuration files.
- `terraform validate` checks whether the configuration is syntactically valid and internally consistent.

## Initialize

```bash
terraform init
```

`terraform init` initializes the working directory and downloads the required providers and modules.

## Plan

```bash
terraform plan
```

`terraform plan` previews the changes Terraform will make to the infrastructure.

## Apply

```bash
terraform apply
```

`terraform apply` creates or updates infrastructure according to the configuration.