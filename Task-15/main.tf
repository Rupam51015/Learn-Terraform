resource "aws_cloudformation_stack" "nautilus_stack" {
  name = "nautilus-stack"

  template_body = jsonencode({
    AWSTemplateFormatVersion = "2010-09-09"
    Description              = "CloudFormation stack for nautilus-bucket-122461406 with versioning enabled"
    Resources = {
      NautilusBucket = {
        Type = "AWS::S3::Bucket"
        Properties = {
          BucketName = "nautilus-bucket-122461406"
          VersioningConfiguration = {
            Status = "Enabled"
          }
        }
      }
    }
  })
}