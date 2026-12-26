resource "aws_s3_bucket" "nautilus-s3" {
    bucket = "nautilus-s3-572083107"
}
resource "aws_s3_bucket_public_access_block" "private-s3" {
    bucket = aws_s3_bucket.nautilus-s3.id
    block_public_acls       = true
    block_public_policy     = true
    ignore_public_acls      = true
    restrict_public_buckets = true
}