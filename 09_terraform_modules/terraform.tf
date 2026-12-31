
terraform {
    # This block can be copied from the Terraform Registry.
    required_providers {
        aws = {
        source  = "hashicorp/aws"
        version = "~> 6.0"
        }
    }

    backend "s3" {
        bucket         = "my-tfstate-bucket-578"
        key            = "09_terraform_modules/terraform.tfstate"
        region         = "us-east-1"
        dynamodb_table = "tfstate-lock-table"
        encrypt        = true
    }
}