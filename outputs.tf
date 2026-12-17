output "launch_template_id" {
  description = "ID of the created EC2 Launch Template"
  value       = aws_launch_template.app_lt.id
}

output "autoscaling_group_name" {
  description = "Name of the Auto Scaling Group"
  value       = aws_autoscaling_group.app_asg.name
}

output "scale_out_alarm_name" {
  description = "CloudWatch alarm name for CPU > 70% scale-out"
  value       = aws_cloudwatch_metric_alarm.cpu_high_scale_out.alarm_name
}

output "scale_in_alarm_name" {
  description = "CloudWatch alarm name for CPU < 30% scale-in"
  value       = aws_cloudwatch_metric_alarm.cpu_low_scale_in.alarm_name
}
