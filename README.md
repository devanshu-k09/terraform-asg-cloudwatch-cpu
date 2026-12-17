# Terraform Auto Scaling Group with CloudWatch CPU Alarms

## Overview
This Terraform configuration provisions an **EC2 Launch Template**, an **Auto Scaling Group (ASG)**, **step/simple scaling policies**, and **CloudWatch Metric Alarms** that scale out when average CPU utilization exceeds `70%` and scale in when average CPU utilization drops below `30%`[cite: 23, 24].

## Implementation Steps Covered
1. **Launch Template (`main.tf` -> `aws_launch_template.app_lt`):** Uses SSM-resolved Amazon Linux 2023 AMI and `var.instance_type` (`t3.micro`) with `UserData` installing `httpd` and `stress-ng`[cite: 24].
2. **Auto Scaling Group (`main.tf` -> `aws_autoscaling_group.app_asg`):** Configures `min_size` (`1`), `desired_capacity` (`1`), and `max_size` (`3`) across VPC subnets[cite: 24].
3. **Scale-Out Alarm (`CPU > 70%`):** `aws_cloudwatch_metric_alarm.cpu_high_scale_out` monitors `AWS/EC2` `CPUUtilization` and triggers `aws_autoscaling_policy.scale_out` (`+1` instance) when above `70%`[cite: 24].
4. **Scale-In Alarm (`CPU < 30%`):** `aws_cloudwatch_metric_alarm.cpu_low_scale_in` monitors `AWS/EC2` `CPUUtilization` and triggers `aws_autoscaling_policy.scale_in` (`-1` instance) when below `30%`[cite: 24].
5. **Apply & Simulate Load:** Apply the configuration, generate CPU load on an instance (for example via `stress-ng --cpu 2 --timeout 300s`), and observe scaling activities in the ASG **Activity** history and CloudWatch alarm state.

## Apply & Clean Up Commands
```bash
terraform init
terraform plan
terraform apply -auto-approve
