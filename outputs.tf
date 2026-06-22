output "sns_topic_arn" {
  description = "ARN of the SNS topic used for alarm notifications."
  value       = aws_sns_topic.alerts.arn
}

output "dashboard_name" {
  description = "Name of the CloudWatch dashboard."
  value       = aws_cloudwatch_dashboard.main.dashboard_name
}

output "dashboard_url" {
  description = "Console URL for the CloudWatch dashboard."
  value       = "https://${var.aws_region}.console.aws.amazon.com/cloudwatch/home?region=${var.aws_region}#dashboards:name=${aws_cloudwatch_dashboard.main.dashboard_name}"
}

output "alarm_names" {
  description = "Names of all CloudWatch metric alarms."
  value = [
    aws_cloudwatch_metric_alarm.ec2_cpu_high.alarm_name,
    aws_cloudwatch_metric_alarm.ec2_status_check_failed.alarm_name,
    aws_cloudwatch_metric_alarm.ecs_cpu_high.alarm_name,
    aws_cloudwatch_metric_alarm.ecs_memory_high.alarm_name,
  ]
}

output "alarm_arns" {
  description = "ARNs of all CloudWatch metric alarms."
  value = {
    ec2_cpu_high             = aws_cloudwatch_metric_alarm.ec2_cpu_high.arn
    ec2_status_check_failed  = aws_cloudwatch_metric_alarm.ec2_status_check_failed.arn
    ecs_cpu_high             = aws_cloudwatch_metric_alarm.ecs_cpu_high.arn
    ecs_memory_high          = aws_cloudwatch_metric_alarm.ecs_memory_high.arn
  }
}
