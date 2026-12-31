
/*

We can use outuputs to get the values of the resources created and use them in other modules.
 For example, the public IP of the EC2 instance created can be used in other modules using outputs.


*/



output "my_terra_server_public_ip" {
  value = aws_instance.my_terra_server.public_ip
  description = "The public IP address of the EC2 instance."
}

output "my_terra_server_private_ip" {
  value = aws_instance.my_terra_server.private_ip
  description = "The private IP address of the EC2 instance."
}

output "my_terra_server_id" {
  value = aws_instance.my_terra_server.id
  description = "The ID of the EC2 instance."
}


# The two examples below only work when the resource uses count or for_each.
# This lesson creates a single instance, so they are commented out.
#
# With count, use [*]:
# output "my_terra_server_public_ip_count" {
#   value = aws_instance.my_terra_server[*].public_ip
# }
#
# With for_each, use a for expression:
# output "my_terra_server_public_ip_for_each" {
#   value = { for k, v in aws_instance.my_terra_server : k => v.public_ip }
# }
