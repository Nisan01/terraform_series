# Terraform Variables and Outputs

This lesson provisions AWS infrastructure while using Terraform variables to keep configuration values reusable and Terraform outputs to expose resource information.

## Prerequisites

- Terraform installed
- An AWS account
- AWS credentials configured locally
- An SSH public key at `~/.ssh/id_ed25519.pub`

AWS credentials can be configured through environment variables or the AWS CLI.

> **Important:** The public key is read only from `~/.ssh/id_ed25519.pub`. Keep the matching private key (`~/.ssh/id_ed25519`) secure and never commit it to version control.

## Variables

The input variables are declared in `variables.tf`.

| Variable | Type | Default | Purpose |
| --- | --- | --- | --- |
| `instance_type` | `string` | `t2.micro` | EC2 instance type |
| `root_block_device_size` | `number` | `8` | Root volume size in GB |
| `instance_name` | `string` | `my-terraform-server` | EC2 instance name |
| `public_key_path` | `string` | `~/.ssh/id_ed25519.pub` | SSH public key to upload |

Declare a variable with a description, type, and default value:

```hcl
variable "instance_type" {
  description = "The type of instance to create"
  type        = string
  default     = "t2.micro"
}
```

Reference variables inside resources with `var.<variable_name>`:

```hcl
instance_type = var.instance_type
```

Override a default value from the command line:

```bash
terraform apply -var="instance_type=t3.micro"
```

Or use a variable values file:

```bash
terraform apply -var-file="example.tfvars"
```

## Resources

`main.tf` creates:

- An SSH key pair using the public key file
- The AWS account's default VPC
- A security group
- HTTP, HTTPS, and outbound traffic rules
- An EC2 instance

The EC2 instance uses the declared variables:

```hcl
instance_type = var.instance_type

root_block_device {
  volume_size = var.root_block_device_size
  volume_type = "gp2"
}

tags = {
  Name = var.instance_name
}
```

## Outputs

The output values are declared in `outputs.tf`. Outputs display resource values after `terraform apply` and make them available to users or other Terraform configurations.

This lesson exposes:

- Public IP address
- Private IP address
- EC2 instance ID

`outputs.tf` also has commented-out examples for resources created with `count` or `for_each`.

Example:

```hcl
output "my_terra_server_public_ip" {
  description = "The public IP address of the EC2 instance."
  value       = aws_instance.my_terra_server.public_ip
}
```

View outputs after deployment:

```bash
terraform output
terraform output my_terra_server_public_ip
```

### Multiple-resource expressions

Use splat syntax (`[*]`) to collect values from resources created with `count`:

```hcl
value = aws_instance.my_terra_server[*].public_ip
```

Use a `for` expression to create a map of values from resources created with `for_each`:

```hcl
value = { for k, v in aws_instance.my_terra_server : k => v.public_ip }
```

## Deploy

Run the following commands from this directory:

```bash
terraform fmt
terraform init
terraform validate
terraform plan
terraform apply
```

Enter `yes` when prompted to confirm the changes. After the apply completes, Terraform prints the declared output values.

## Remove the infrastructure

```bash
terraform destroy
```

Review the destruction plan before confirming it.