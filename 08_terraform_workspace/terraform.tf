
terraform {
    # This block can be copied from the Terraform Registry.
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
        dynamodb_table = "my-tfstate-lock-table"
    }
}