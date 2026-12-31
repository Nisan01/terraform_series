
/* 

Instead of adding fixed values for the arguments we can use variables and use them wherever necessary.
we can also use outputs to get the values of the resources created and use them in other modules 
like the public ip of the ec2 instance created can be used in other modules using outputs.
  
}


*/

resource "aws_key_pair" "my_key_pair" {
  key_name   = "my-key-pair"
  public_key = file(var.public_key_path) # Specify the path to your public key file

}


resource "aws_default_vpc" "my_default_vpc" {
  tags = {
    Name = "my-default-vpc" # Specify a name for the default VPC.
  }
}


resource "aws_security_group" "my_security_group" {

   name        = "my-security-group" # Specify a name for the security group.
   description = "Allow SSH and HTTP traffic" # Provide a description for the security group.
   vpc_id      = aws_default_vpc.my_default_vpc.id # Associate the security group with the default VPC.
    tags = {
      Name = "my-security-group" # Specify a name for the security group.
    }

}


resource "aws_vpc_security_group_ingress_rule" "allow_http" {

  from_port = 80
  to_port = 80
  security_group_id = aws_security_group.my_security_group.id
  ip_protocol = "tcp"
  cidr_ipv4 = "0.0.0.0/0"
  
}
resource "aws_vpc_security_group_ingress_rule" "allow_https" {

  from_port = 443
  to_port = 443
  security_group_id = aws_security_group.my_security_group.id
  ip_protocol = "tcp"
  cidr_ipv4 = "0.0.0.0/0"
  
}

resource "aws_vpc_security_group_egress_rule" "allow_all_ipv4" {
  security_group_id = aws_security_group.my_security_group.id
  cidr_ipv4 = "0.0.0.0/0"
  ip_protocol = "-1"
}


# Look up the latest Ubuntu 24.04 AMI for the provider's region.
# AMI IDs differ per region, so a hardcoded ID easily breaks.
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }
}

resource "aws_instance" "my_terra_server" {
   
    

    ami = data.aws_ami.ubuntu.id
    instance_type = var.instance_type
    key_name = aws_key_pair.my_key_pair.key_name
    vpc_security_group_ids = [aws_security_group.my_security_group.id] # Associate the security group with the EC2 instance.
    
    root_block_device {
        volume_size = var.root_block_device_size 
        volume_type = "gp2" 

    }
    tags = {
        Name = var.instance_name # Specify a name for the EC2 instance.
    }
}