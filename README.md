# Terraform Auto Scaling Group with CloudWatch CPU Alarms

## Overview
This Terraform configuration provisions an **EC2 Launch Template**, an **Auto Scaling Group (ASG)**, **scaling policies**, and **CloudWatch Metric Alarms** that scale out when average CPU utilization exceeds `70%` and scale in when average CPU utilization drops below `30%`.

## Implementation Steps Covered
1. **Launch Template (`main.tf` -> `aws_launch_template.app_lt`):** Uses SSM-resolved Amazon Linux 2023 AMI and `var.instance_type` with `UserData` logging to `/var/log/user-data.log` and installing `httpd` and `stress-ng`.
2. **Auto Scaling Group (`main.tf` -> `aws_autoscaling_group.app_asg`):** Configures `min_size`, `desired_capacity`, and `max_size` across VPC subnets.
3. **Scale-Out Alarm (`CPU > 70%`):** `aws_cloudwatch_metric_alarm.cpu_high_scale_out` triggers `aws_autoscaling_policy.scale_out` when average CPU exceeds `70%`.
4. **Scale-In Alarm (`CPU < 30%`):** `aws_cloudwatch_metric_alarm.cpu_low_scale_in` triggers `aws_autoscaling_policy.scale_in` when average CPU drops below `30%`.
5. **Apply & Simulate Load:** Apply the configuration, generate CPU load inside an instance using `stress-ng`, and observe scaling activities in ASG and CloudWatch.

## Apply & Clean Up Commands
```bash
terraform init
terraform plan -var="project_name=cpu-asg-demo" -var="instance_type=t3.micro"
terraform apply -auto-approve -var="project_name=cpu-asg-demo" -var="instance_type=t3.micro"
stress-ng --cpu 2 --timeout 300s
terraform destroy -auto-approve -var="project_name=cpu-asg-demo" -var="instance_type=t3.micro"
