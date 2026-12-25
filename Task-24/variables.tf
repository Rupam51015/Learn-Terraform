variable "aws_region" {
  description = "aws region for SG"
  type = string
  default = "us-east-1"
}
variable "KKE_sg" {
  description = "Security group name"
  type = string
  default = "nautilus-sg"
}