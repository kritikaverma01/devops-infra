resource "aws_s3_bucket" "bucket" {
  bucket = "s3-bucket-kritika"

  tags = {
    Name        = "S3_kritika"
  }
}