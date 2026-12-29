
/* 

Suppose your team lead ask you to create 5 servers 2 db 4 key pairs and 3 security groups.
Doing or copying the code manually eats up your entire time . thats where meta arguments come in 

Meta arguments
-count
-for_each  


-depends_on , has different role.


*/

resource "aws_key_pair" "my_key_pair" {
  key_name   = "my-key-pair"
  public_key = file("~/.ssh/id_rsa.pub") # Specify the path to your public key file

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


resource "aws_instance" "my_terra_server" {
   
    #for each is used for creating multiple servers using key value pairs dynamically
    for_each = tomap ({

      "aws_server_micro" = "t2.micro"
      "aws_server_medium" = "t2.medium"


    })

    ami = "ami-0c55b159cbfafe1f0"
    instance_type = each.value
    security_groups = [aws_security_group.my_security_group.name] 
    vpc_security_group_ids = [aws_security_group.my_security_group.id] # Associate the security group with the EC2 instance.
    
    root_block_device {
        volume_size = 8 
        volume_type = "gp2" 

    }
    tags = {
        Name = each.key # Specify a name for the EC2 instance.
    }
}