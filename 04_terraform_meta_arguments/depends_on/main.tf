
/*
Suppose that your team lead asks you to create five servers, two databases,
four key pairs, and three security groups. Writing or copying this
configuration manually can take considerable time. This is where meta-arguments
can help.

Meta-arguments:
- count
- for_each
- depends_on

Unlike count and for_each, depends_on does not create multiple resources.
It specifies an explicit dependency that Terraform must complete first.
*/

resource "aws_key_pair" "my_key_pair" {
  key_name   = "my-key-pair"
  public_key = file("~/.ssh/id_rsa.pub") # Read the public key from the local file.

}


resource "aws_default_vpc" "my_default_vpc" {
  tags = {
    Name = "my-default-vpc" # Specify a name for the default VPC.
  }
}


resource "aws_security_group" "my_security_group" {
  name        = "my-security-group" # Set a name for the security group.
  description = "Allow SSH and HTTP traffic" # Describe the security group's purpose.
  vpc_id      = aws_default_vpc.my_default_vpc.id # Associate it with the default VPC.

  tags = {
    Name = "my-security-group"
  }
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
  count = 5 # Create five EC2 instances.

  ami             = "ami-0c55b159cbfafe1f0"
  instance_type   = "t2.micro"
  security_groups = [aws_security_group.my_security_group.name]

  depends_on = [aws_security_group.my_security_group] # Create the security group first.

  root_block_device {
    volume_size = 8
    volume_type = "gp2"
  }

  tags = {
    Name = "my-terraform-server"
  }
}