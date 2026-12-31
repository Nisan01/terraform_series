resource "aws_s3_bucket" "tfstate_bucket" {
  bucket = "my-tfstate-bucket-578"

  tags = {
    Name        = "tfstate-bucket"
   
  }
}