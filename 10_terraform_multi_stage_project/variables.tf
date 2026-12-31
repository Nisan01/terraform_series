variable "public_key_path" {
  description = "Path to the SSH public key used for the EC2 instances"
  type        = string
  default     = "~/.ssh/id_ed25519.pub"
}

variable "ssh_cidr" {
  description = "Your public IP in CIDR form (x.x.x.x/32) to allow SSH. Null keeps port 22 closed."
  type        = string
  default     = null
}
