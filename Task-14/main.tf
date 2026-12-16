resource "aws_cloudwatch_log_group" "devops-log-group" {
  name = "devops-log-group"
}
resource "aws_cloudwatch_log_stream" "evops-log-stream" {
  name = "evops-log-stream"
  log_group_name = aws_cloudwatch_log_group.devops-log-group.name
}