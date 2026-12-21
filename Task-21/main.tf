resource "aws_s3_bucket" "s3_ran_bucket" {
  bucket = "nautilus-s3-771865260"
  acl    = "private"

  tags = {
    Name        = "nautilus-s3-771865260"
  }
}
resource "aws_s3_bucket_versioning" "nautilus-s3" {
  bucket = aws_s3_bucket.s3_ran_bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}