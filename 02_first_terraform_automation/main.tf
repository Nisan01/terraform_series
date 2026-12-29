

#here the local_file resource is used to create a file named "my_first_iac_file.txt" in the current module's directory. The content of the file is specified as "This is my first Infrastructure as Code file." The filename attribute uses the path

#this thing can be found using the docs provided by the hcl registry

terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}




resource "local_file" "my_first_iac_file" {
  content  = "This is my first Infrastructure as Code file."
  filename = "${path.module}/my_first_iac_file.txt" # Specify the path and filename for the output file.

}