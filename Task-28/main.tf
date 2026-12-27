resource "aws_iam_policy" "iampolicy_james" {
  name = var.KKE_iampolicy
  path = "/"
  description = "IAM policy for user james"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
        {
            Action = [
                "ec2:Describe*",
            ]
            Effect = "Allow"
            Resource = "*"
        },
    ]
  })
}