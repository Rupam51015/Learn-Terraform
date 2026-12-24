variable "aws_region" {
  description = "aws region for vpc"
  type = string
  default = "us-east-1"
}
variable "KKE_vpc" {
  description = "VPC name for devops"
  type = string
  default = "devops-vpc"
}