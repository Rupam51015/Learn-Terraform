resource "aws_instance" "ec2" {
  ami           = "ami-0c101f26f147fa7fd"
  instance_type = "t2.micro"

  tags = {
    Name = "xfusion-ec2"
  }
}
resource "aws_cloudwatch_metric_alarm" "xfusion-alarm" {
    alarm_name                = "xfusion-alarm"
    comparison_operator       = "GreaterThanThreshold"
    evaluation_periods         = "1"
    metric_name               = "CPUUtilization"
    namespace                 = "AWS/EC2"
    period                    = "300"
    statistic                 = "Average"
    threshold                 = "80"
    alarm_description         = "This metric monitors ec2 cpu utilization"
    insufficient_data_actions = []
    dimensions = {
        InstanceId = aws_instance.web.id
    }
}