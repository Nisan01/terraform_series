# AWS EC2 Provisioning

This lesson provisions AWS infrastructure with Terraform:

- A key pair
- The AWS account's default VPC
- A security group
- An EC2 instance

## Prerequisites

- Terraform installed
- An AWS account
- AWS credentials configured locally
- An SSH public key at `~/.ssh/id_ed25519.pub`

AWS credentials can be configured using environment variables or the AWS CLI.

## SSH key pair

Terraform reads the public SSH key from the local file system using the `file()` function:

```hcl
public_key = file("~/.ssh/id_ed25519.pub")
```

Terraform uses this public key to create the AWS key pair. The matching private key remains on your local machine and can be used to connect to the EC2 instance.

> **Important:** Generate the key pair before running Terraform. Keep the private key (`~/.ssh/id_ed25519`) secure and never commit it to the repository.

## Configuration

The provider is configured in `providers.tf` and uses the `us-east-1` region.

The AWS provider version is declared in `terraform.tf`:

```hcl
required_providers {
  aws = {
    source  = "hashicorp/aws"
    version = "~> 5.0"
  }
}
```

`main.tf` creates:

- `aws_key_pair.my_key_pair` using the SSH public key
- `aws_default_vpc.my_default_vpc` for the default VPC
- `aws_security_group.my_security_group` for network access
- `aws_instance.my_terra_server` for the EC2 instance

## Security group rules

The configuration allows:

- HTTP traffic on port `80`
- HTTPS traffic on port `443`
- All outbound IPv4 traffic

### Inline rules vs. separate rules

Security group rules can be defined inside the `aws_security_group` resource using inline `ingress` and `egress` blocks:

```hcl
resource "aws_security_group" "example" {
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
```

Rules can also be managed separately with resources such as `aws_vpc_security_group_ingress_rule` and `aws_vpc_security_group_egress_rule`. This lesson uses separate rule resources:

```hcl
resource "aws_vpc_security_group_ingress_rule" "allow_http" {
  security_group_id = aws_security_group.my_security_group.id
  from_port         = 80
  to_port           = 80
  ip_protocol       = "tcp"
  cidr_ipv4         = "0.0.0.0/0"
}
```

Use one approach for a security group rather than mixing inline and separate rules. Mixing both styles can cause Terraform to interpret rule ownership differently and may remove rules outside the same configuration.

Before applying the configuration, review the security rules and restrict the CIDR ranges if public access is not required.

## Deploy

Run the following commands from this directory:

```bash
terraform fmt
terraform init
terraform validate
terraform plan
terraform apply
```

Enter `yes` when prompted to confirm the changes.

## Remove the infrastructure

```bash
terraform destroy
```

Review the destruction plan before confirming it. This will remove resources managed by this Terraform configuration.