/*
Outputs show values of the resources created. A root module can only read what a
child module exposes as an output (see infra_app/outputs.tf).
*/

output "public_ips" {
  description = "Public IP addresses for each environment."
  value = {
    dev     = module.dev-infra.public_ips
    staging = module.staging-infra.public_ips
    prod    = module.prod-infra.public_ips
  }
}

output "private_ips" {
  description = "Private IP addresses for each environment."
  value = {
    dev     = module.dev-infra.private_ips
    staging = module.staging-infra.private_ips
    prod    = module.prod-infra.private_ips
  }
}

output "instance_ids" {
  description = "Instance IDs for each environment."
  value = {
    dev     = module.dev-infra.instance_ids
    staging = module.staging-infra.instance_ids
    prod    = module.prod-infra.instance_ids
  }
}
