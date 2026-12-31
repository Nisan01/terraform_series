
module "key_pair" {
  source = "terraform-aws-modules/key-pair/aws"

  key_name           = "mykey"
  create_private_key = true
}




module "ec2_instance" {
  source  = "terraform-aws-modules/ec2-instance/aws"

  name = "terra_instance"

  instance_type = "t3.micro"
  key_name      = module.key_pair.key_name
  monitoring    = true
  subnet_id     = module.vpc.private_subnets[0]
  
  create_security_group = false
  vpc_security_group_ids = [module.security_group.id]

  tags = {
    Terraform   = "true"
    Environment = "dev"
  }
}
