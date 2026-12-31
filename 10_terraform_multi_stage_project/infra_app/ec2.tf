/*
In terraform we can run scripts using user_data argument in aws_instance resource.
We can also use conditional expressions to run scripts based on certain conditions.

Conditional expressions in terraform are used to evaluate a condition and return one of two values
based on the result of that evaluation. The syntax for a conditional expression is as follows:

argument = condition ? true_value : false_value
*/

resource "aws_key_pair" "my_key_pair" {
  key_name   = "${var.key_name}-${var.env}" # Specify the name of the key pair.
  public_key = file(var.public_key_path)    # Specify the path to your public key file
}

# Read the existing default VPC. All environments share it, so none of them should manage it.
data "aws_vpc" "default" {
  default = true
}

# Latest Ubuntu 24.04 image from Canonical, for whichever region the provider uses.
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }
}

resource "aws_security_group" "my_security_group" {
  name        = "${var.sg}-${var.env}"       # Specify a name for the security group.
  description = "Allow SSH and HTTP traffic" # Provide a description for the security group.
  vpc_id      = data.aws_vpc.default.id      # Associate the security group with the default VPC.

  tags = {
    Name        = "${var.sg}-${var.env}"
    Environment = var.env
  }
}

# SSH is opened only when ssh_cidr is set.
resource "aws_vpc_security_group_ingress_rule" "allow_ssh" {
  count = var.ssh_cidr == null ? 0 : 1

  from_port         = 22
  to_port           = 22
  security_group_id = aws_security_group.my_security_group.id
  ip_protocol       = "tcp"
  cidr_ipv4         = var.ssh_cidr
}

resource "aws_vpc_security_group_ingress_rule" "allow_http" {
  from_port         = 80
  to_port           = 80
  security_group_id = aws_security_group.my_security_group.id
  ip_protocol       = "tcp"
  cidr_ipv4         = "0.0.0.0/0"
}

resource "aws_vpc_security_group_ingress_rule" "allow_https" {
  from_port         = 443
  to_port           = 443
  security_group_id = aws_security_group.my_security_group.id
  ip_protocol       = "tcp"
  cidr_ipv4         = "0.0.0.0/0"
}

resource "aws_vpc_security_group_egress_rule" "allow_all_ipv4" {
  security_group_id = aws_security_group.my_security_group.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

resource "aws_instance" "my_terra_server" {
  count = var.instance_count

  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  key_name               = aws_key_pair.my_key_pair.key_name
  vpc_security_group_ids = [aws_security_group.my_security_group.id] # Associate the security group with the EC2 instance.

  # replace() strips Windows line endings, which would break the script on Linux.
  user_data = replace(file("${path.root}/scripts/nginx_install_script.sh"), "\r\n", "\n")

  root_block_device {
    volume_size = var.root_block_device_size
    volume_type = "gp2"
  }

  tags = {
    Name        = "${var.env}_my_terra_server_${count.index + 1}"
    Environment = var.env
  }

  # Do not replace running servers just because Canonical released a newer image.
  lifecycle {
    ignore_changes = [ami]
  }
}
