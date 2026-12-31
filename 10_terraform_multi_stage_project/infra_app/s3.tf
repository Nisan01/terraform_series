# Bucket names are global across AWS, so the account ID is added to keep the name unique.
data "aws_caller_identity" "current" {}

resource "aws_s3_bucket" "tfstate_bucket" {
  bucket = "${var.bucket_name}-${var.env}-${data.aws_caller_identity.current.account_id}"

  tags = {
    Name        = "${var.bucket_name}-${var.env}"
    Environment = var.env
  }
}
