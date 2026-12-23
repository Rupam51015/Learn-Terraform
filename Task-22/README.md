## Delete backup from S3 using terraform

A S3 bucket named xfusion-bck-376066049 already exists.

1) Copy the contents of xfusion-bck-376066049 S3 bucket to /opt/s3-backup/ directory on terraform-client host (the landing host once you load this lab).

2) Delete the S3 bucket xfusion-bck-376066049.

3) Use the AWS CLI through Terraform to accomplish this task—for example, by running AWS CLI commands within Terraform.