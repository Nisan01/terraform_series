
/* 


In terraform we can run scripts using user_data argument in aws_instance resource.
We can also use conditional expressions to run scripts based on certain conditions.


Conditional expressions in terraform are used to evaluate a condition and return one of two values 
based on the result of that evaluation. The syntax for a conditional expression is as follows:

argument = condition ? true_value : false_value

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
   
    
    count=4
    ami = "ami-0c55b159cbfafe1f0"
    instance_type = var.instance_type
    security_groups = [aws_security_group.my_security_group.name] 
    vpc_security_group_ids = [aws_security_group.my_security_group.id]
    user_data =file("/scripts/user_data.sh") # Specify the path to your user data script file.
     # Associate the security group with the EC2 instance.
    
    root_block_device {
        volume_size = var.root_block_device_size 
        volume_type = "gp2" 

    }
    tags = {
        Name = var.env == "stg"? "my-terraform-server-stg" : var.instance_name
    }
}