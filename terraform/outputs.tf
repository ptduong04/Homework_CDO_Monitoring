output "sns_topic_arn" {
  description = "ARN of the SNS Topic"
  value       = aws_sns_topic.cpu_alarm_topic.arn
}

output "sns_topic_name" {
  description = "Name of the SNS Topic"
  value       = aws_sns_topic.cpu_alarm_topic.name
}

output "alarm_name" {
  description = "Name of the CloudWatch Alarm"
  value       = aws_cloudwatch_metric_alarm.high_cpu_alarm.alarm_name
}

output "alarm_arn" {
  description = "ARN of the CloudWatch Alarm"
  value       = aws_cloudwatch_metric_alarm.high_cpu_alarm.arn
}

output "subscription_email" {
  description = "Email address subscribed to receive notifications"
  value       = var.email_address
}

output "instructions" {
  description = "Next steps"
  value       = "⚠️  IMPORTANT: Check your email (${var.email_address}) and confirm the SNS subscription!"
}
