

variable "env" {
  description = "Environment name"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}


variable "key_name" {
  description = "Key pair name for EC2 instance"
  type        = string
}

variable "bucket_name" {
  description = "S3 bucket name for Terraform state"
  type        = string
}

variable "table_name" {
  description = "DynamoDB table name for Terraform state locking"
  type        = string
}

variable "hash_key" {
  description = "Hash key for DynamoDB table"
  type        = string
}


variable "instance_count" {
  description = "Number of EC2 instances to create"
  type        = number
}

variable "root_block_device_size" {
  description = "Size of the root block device in GB"
  type        = number
}

variable "sg" {
  description = "Security group name"
  type        = string
}
variable "public_key_path" {
  description = "Path to the SSH public key"
  type        = string
}

variable "ssh_cidr" {
  description = "CIDR allowed to SSH, or null for no SSH access"
  type        = string
}
