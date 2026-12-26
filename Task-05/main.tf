resource "aws_s3_bucket" "datacenter-s3-bucket" {
    bucket = "datacenter-s3-381781452"
}
resource "aws_s3_bucket_public_access_block" "datacenter-pub" {
    bucket = aws_s3_bucket.datacenter-s3-bucket.id
    block_public_acls       = false
    block_public_policy     = false
    ignore_public_acls      = false
    restrict_public_buckets = false
}
resource "aws_s3_bucket_acl" "datacenter-acl" {
    depends_on = [aws_s3_bucket_public_access_block.datacenter-pub]
    bucket     = aws_s3_bucket.datacenter-s3-bucket.id
    acl        = "public-read"
}