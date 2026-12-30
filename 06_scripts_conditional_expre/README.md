# Scripts and Conditional Expressions

## Conditional Expressions

Terraform conditional expressions select one of two values based on a condition:

```hcl
condition ? true_value : false_value
```

This configuration uses the `env` variable to set the EC2 instance name:

```hcl
tags = {
  Name = var.env == "dev" ? "my-terraform-server-dev" : var.instance_name
}
```

- When `env` equals `dev`, the name is `my-terraform-server-dev`.
- For any other value, the name uses `var.instance_name`.

## Running Scripts

Terraform can run a script on an EC2 instance through the `user_data` argument.

The script is stored at:

```text
scripts/nginx_install_script.sh
```

Reference it in `main.tf` using a path relative to the Terraform module:

```hcl
user_data = file("${path.module}/scripts/nginx_install_script.sh")
```

The script installs Nginx on a Debian or Ubuntu-compatible EC2 instance. It then creates a basic HTML page, starts Nginx, and enables the service.
