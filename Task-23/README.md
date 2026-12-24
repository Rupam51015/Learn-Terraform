## VPC variable setup using Terraform

For this task, create an AWS VPC using Terraform with the following requirements:

1. The VPC name devops-vpc should be stored in a variable named KKE_vpc.

2. The VPC should have a CIDR block of 10.0.0.0/16.

Note:

1. The configuration values should be stored in a variables.tf file.

2. The Terraform script should be structured with a main.tf file referencing variables.tf.