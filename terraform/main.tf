terraform {
  required_version = ">= 1.0"
  
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# SNS Topic for CPU Alerts
resource "aws_sns_topic" "cpu_alarm_topic" {
  name         = "EC2-CPU-Alert-Topic"
  display_name = "EC2 CPU Alert"

  tags = {
    Name    = "EC2-CPU-Alert-Topic"
    Purpose = "CloudWatch CPU Alarm Notification"
  }
}

# SNS Email Subscription
resource "aws_sns_topic_subscription" "cpu_alarm_email" {
  topic_arn = aws_sns_topic.cpu_alarm_topic.arn
  protocol  = "email"
  endpoint  = var.email_address
}

# CloudWatch Alarm for High CPU
resource "aws_cloudwatch_metric_alarm" "high_cpu_alarm" {
  alarm_name          = "EC2-High-CPU-Alert"
  alarm_description   = "Alert when CPU exceeds ${var.cpu_threshold}% for ${var.alarm_period} seconds"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = var.evaluation_periods
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = var.alarm_period
  statistic           = "Average"
  threshold           = var.cpu_threshold
  treat_missing_data  = "missing"

  dimensions = {
    InstanceId = var.instance_id
  }

  alarm_actions = [aws_sns_topic.cpu_alarm_topic.arn]
  ok_actions    = [aws_sns_topic.cpu_alarm_topic.arn]

  tags = {
    Name    = "EC2-High-CPU-Alert"
    Purpose = "Monitor EC2 CPU Usage"
  }
}
