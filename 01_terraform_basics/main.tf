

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

# Look up the latest Ubuntu 24.04 AMI for the provider's region.
# AMI IDs differ per region, so a hardcoded ID easily breaks.
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }
}

resource "aws_instance" "my_first_ec2" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t2.micro" # Use a t2.micro instance for this resource.
}