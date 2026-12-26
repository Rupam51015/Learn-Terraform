resource "aws_iam_policy" "iampolicy_anita" {
    name = "iampolicy_anita"
    path = "/"
    description = "iampolicy_anita"
    policy = jsonencode({
        Version = "2012-10-17"
        Statement = [
            {
                Sid    = "EC2ConsoleReadOnlyInstancesAMIsSnapshots"
                Effect = "Allow"
                Action = [
                    "ec2:DescribeInstances",
                    "ec2:DescribeInstanceAttribute",
                    "ec2:DescribeInstanceStatus",
                    "ec2:DescribeImages",
                    "ec2:DescribeImageAttribute",
                    "ec2:DescribeSnapshots",
                    "ec2:DescribeSnapshotAttribute",
                    "ec2:DescribeTags"
                ]
                Resource = "*"
            }
        ]
    })
}