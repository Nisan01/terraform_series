

variable "instance_type" {
  description = "The type of instance to create"
  type        = string
  default     = "t2.micro"
}


variable "root_block_device_size" {
  description = "The size of the root block device in GB"
  type        = number
  default     = 8
}

variable "instance_name" {
  description = "The name of the EC2 instance"
  type        = string
  default     = "my-terraform-server"
}


variable "env" {
  description = "The environment for the EC2 instance"
  type        = string
  default     = "dev"
}

variable "public_key_path" {
  description = "Path to your SSH public key"
  type        = string
  default     = "~/.ssh/id_ed25519.pub"
}
