resource "aws_s3_bucket" "tfstate_bucket" {
  bucket = "my-tfstate-bucket-578"

  tags = {
    Name = "tfstate-bucket"

  }
}

resource "aws_s3_bucket_versioning" "tfstate_bucket" {
  bucket = aws_s3_bucket.tfstate_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}
