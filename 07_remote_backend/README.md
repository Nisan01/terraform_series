# Terraform Remote Backend

Terraform state is stored remotely instead of only on a developer's local machine. A remote backend keeps a single shared state file and provides state locking so multiple users do not modify infrastructure simultaneously.

The state file may contain sensitive values, so it must not be committed to Git.

## AWS Resources

The configuration in `remote_backend/` creates the AWS resources used for remote state:

- An S3 bucket named `my-tfstate-bucket-578`
- A DynamoDB table named `tfstate-lock-table`
- A `LockID` partition key on the DynamoDB table

AWS resources are created in `us-east-1`.

> The S3 bucket name must be globally unique. Replace `my-tfstate-bucket-578` with a unique bucket name before running this example.

## Create the Backend Resources

From the `remote_backend/` directory, initialize Terraform and create the S3 bucket and DynamoDB table:

```bash
cd remote_backend
terraform init
terraform plan
terraform apply
```

Do not configure the S3 remote backend until the bucket exists.

## Configure the Remote Backend

After creating the backend resources, add an `s3` backend block to the root `terraform.tf` file:

```hcl
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket         = "my-tfstate-bucket-578"
    key            = "terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "tfstate-lock-table"
    encrypt        = true
  }
}
```

Replace `my-tfstate-bucket-578` if you used a different S3 bucket name.

The backend fields have the following purposes:

| Field | Purpose |
| --- | --- |
| `bucket` | Stores the Terraform state file |
| `key` | State file path inside the bucket |
| `region` | AWS region containing the backend |
| `dynamodb_table` | DynamoDB table used for state locking |
| `encrypt` | Encrypts state in S3 |

Initialize the main configuration again to store it in the remote backend:

```bash
cd ..
terraform init
```

When Terraform asks whether to migrate existing local state, review and confirm the migration if you intend to move it.

## Deploy the Infrastructure

From the root of `07_remote_backend`, run:

```bash
terraform validate
terraform plan
terraform apply
```

Terraform acquires a DynamoDB lock before operations that modify state. This prevents concurrent runs from overwriting state.

## Clean Up

Destroy the infrastructure managed by the main configuration before removing the backend resources:

```bash
terraform destroy
cd remote_backend
terraform destroy
```
