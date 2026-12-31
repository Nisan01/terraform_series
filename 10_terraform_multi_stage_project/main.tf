module "dev-infra" {
  source                 = "./infra_app"
  env                    = "dev"
  table_name             = "my-dynamodb-table"
  bucket_name            = "my-tfstate-bucket"
  key_name               = "my-key-pair"
  instance_type          = "t3.micro"
  instance_count         = 2
  root_block_device_size = 8
  sg                     = "my-security-group"
  hash_key               = "LockID"
  public_key_path        = var.public_key_path
  ssh_cidr               = var.ssh_cidr

}

module "prod-infra" {
  source                 = "./infra_app"
  env                    = "prod"
  table_name             = "my-dynamodb-table"
  bucket_name            = "my-tfstate-bucket"
  key_name               = "my-key-pair"
  instance_type          = "t3.micro"
  instance_count         = 3
  root_block_device_size = 8
  sg                     = "my-security-group"
  hash_key               = "LockID"
  public_key_path        = var.public_key_path
  ssh_cidr               = var.ssh_cidr

}

module "staging-infra" {
  source                 = "./infra_app"
  env                    = "staging"
  table_name             = "my-dynamodb-table"
  bucket_name            = "my-tfstate-bucket"
  key_name               = "my-key-pair"
  instance_type          = "t3.micro"
  instance_count         = 1
  root_block_device_size = 8
  sg                     = "my-security-group"
  hash_key               = "LockID"
  public_key_path        = var.public_key_path
  ssh_cidr               = var.ssh_cidr

}
