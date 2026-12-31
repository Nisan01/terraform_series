# Terraform Modules

This lesson demonstrates how to reuse infrastructure components from the
[Terraform Registry](https://registry.terraform.io/) instead of defining every
AWS resource directly in this configuration.

The example creates:

- A VPC with public and private subnets
- NAT and VPN gateways
- An EC2 key pair
- An EC2 security group
- An EC2 instance

Each component is supplied by a public Terraform module. Module inputs configure
the resources, and module outputs pass values between modules.

## Modules used

| Module | Source |
| --- | --- |
| VPC | `terraform-aws-modules/vpc/aws` |
| Key pair | `terraform-aws-modules/key-pair/aws` |
| Security group | `terraform-aws-modules/security-group/aws` |
| EC2 instance | `terraform-aws-modules/ec2-instance/aws` |

## Prerequisites

- Terraform installed
- An AWS account
- AWS credentials configured locally
- The AWS CLI or environment variables with permission to manage the resources

The AWS provider and the VPC availability zones both use `us-east-1`.

## Create the remote backend

> Lessons 07, 08 and 09 share one S3 bucket and DynamoDB table. If you already
> created them in an earlier lesson, skip the `remote_backend/` apply.

The main configuration uses an S3 backend and a DynamoDB lock table. Their names
must match in `terraform.tf` and the resources in `remote_backend/`.

Create the backend resources first:

```bash
cd remote_backend
terraform init
terraform apply
```

Return to this directory and initialize the backend:

```bash
cd ..
terraform init
```

The S3 bucket name must be globally unique. Replace
`my-tfstate-bucket-578` in both `terraform.tf` and `remote_backend/s3bucket.tf`
with an available bucket name.

## Deploy

From the `09_terraform_modules` directory, run:

```bash
terraform fmt
terraform validate
terraform plan
terraform apply
```

Approve the plan when prompted. Terraform downloads the provider and modules
during `terraform init`.

## Module configuration

- `vpc.tf` creates the network and private/public subnets.
- `sg.tf` creates the security group and allows HTTPS traffic from the VPC
  CIDR and full traffic between members of the security group.
- `ec2.tf` creates the key pair and EC2 instance. The instance is placed in the
  first private subnet and uses the module-created security group.
- `variables.tf` declares reusable input values. Module calls can be changed to
  reference these variables instead of hard-coded values.
- `outputs.tf` declares values that can be consumed after deployment.

## Clean up

Remove the resources managed by the main configuration:

```bash
terraform destroy
```

After the main resources are removed, optionally remove the backend resources:

```bash
cd remote_backend
terraform destroy
```
