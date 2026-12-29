

/*
Every Terraform configuration must include a provider block. This block specifies
the provider that Terraform will use to manage your infrastructure.

Every Terraform configuration must also include a Terraform block, either in
the main file or in a separate file.
*/


terraform {
  # This block can be copied from the Terraform Registry.
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1" # Specify the region where resources will be created. We are using the us-east-1 region.
}


# Always use this structure for HCL blocks.

/*

block parameter {
  arguments = value
}

*/

resource "aws_instance" "my_first_ec2" {
  instance_type = "t2.micro" # Use a t2.micro instance for this resource.
}