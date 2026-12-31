


#Befor creating infra we should figure out what we want to create and what we need to create it.

# for aws ec2 instance we need these
/*

-aws key pair 
-aws vpc and security group
-aws ec2 instance 

*/



resource "aws_key_pair" "my_key_pair" {
  key_name   = "my-key-pair"


  #public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQC0v5Z9z8J6y5k" 
  #Don't hardcode your public key in the configuration file. Instead, use the file function to read the contents of your public key file.
  #This way, you can keep your public key separate from your Terraform configuration and avoid exposing it in version control.
  
  public_key = file(var.public_key_path) # Specify the path to your public key file

}


resource "aws_default_vpc" "my_default_vpc" {
  # This resource creates a default VPC in your AWS account.
  # You can customize the VPC settings as needed.

  tags = {
    Name = "my-default-vpc" # Specify a name for the default VPC.
  }
}


resource "aws_security_group" "my_security_group" {

   name        = "my-security-group" # Specify a name for the security group.
   description = "Allow SSH and HTTP traffic" # Provide a description for the security group.
   vpc_id      = aws_default_vpc.my_default_vpc.id # Associate the security group with the default VPC.

   #this is called interpolation syntax. we are using the id of the default vpc created above.

   #now for inbound rules we will allow ssh and http traffic
   
   /* either we can use ingress block or we can use aws_security_group_rule resource to create inbound rules. 
   we will use ingress block here.
   
    ingress {
      from_port   = 22 # Allow SSH traffic on port 22.
      to_port     = 22
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"] # Allow traffic from any IP address.

     }

    ingress {
      from_port   = 80 # Allow HTTP traffic on port 80.
      to_port     = 80
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"] # Allow traffic from any IP address.
    }

    egress {
      from_port   = 0 # Allow all outbound traffic.
      to_port     = 0
      protocol    = "-1" # -1 means all protocols.
      cidr_blocks = ["0.0.0.0/0"] # Allow traffic from any IP address.
    }

    */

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
    instance_type = "t2.micro" # Specify the instance type for the EC2 instance. This example uses a t2.micro instance.
    vpc_security_group_ids = [aws_security_group.my_security_group.id] # Associate the EC2 instance with the security group created above.
    key_name = aws_key_pair.my_key_pair.key_name # Associate the EC2 instance with the key pair created above.
    
    root_block_device {
        volume_size = 8 # Specify the size of the root volume in GB. This example uses an 8 GB volume.
        volume_type = "gp2" # Specify the type of the root volume. This example uses General Purpose SSD (gp2).
    }

    tags = {
        Name = "my-terraform-server" # Specify a name for the EC2 instance.
    }
}