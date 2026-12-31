
/*

We can use outuputs to get the values of the resources created and use them in other modules.
 For example, the public IP of the EC2 instance created can be used in other modules using outputs.


*/



output "my_terra_server_public_ip" {
  value       = module.ec2_instance.public_ip
  description = "Public IP of the EC2 instance (empty, because it is in a private subnet)."
}

output "my_terra_server_private_ip" {
  value       = module.ec2_instance.private_ip
  description = "The private IP address of the EC2 instance."
}

output "my_terra_server_id" {
  value       = module.ec2_instance.id
  description = "The ID of the EC2 instance."
}
