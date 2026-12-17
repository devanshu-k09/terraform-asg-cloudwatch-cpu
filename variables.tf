variable "aws_region" {
  description = "AWS region where the Auto Scaling Group and CloudWatch alarms are created"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Prefix used for naming AWS resources"
  type        = string

  validation {
    condition     = length(var.project_name) > 0
    error_message = "project_name must not be empty."
  }
}

variable "instance_type" {
  description = "EC2 instance type used in the Launch Template"
  type        = string

  validation {
    condition     = contains(["t2.micro", "t3.micro", "t3.small"], var.instance_type)
    error_message = "instance_type must be one of t2.micro, t3.micro, or t3.small."
  }
}

variable "min_size" {
  description = "Minimum number of instances in the Auto Scaling Group"
  type        = number
  default     = 1
}

variable "max_size" {
  description = "Maximum number of instances in the Auto Scaling Group"
  type        = number
  default     = 3
}

variable "desired_capacity" {
  description = "Desired number of instances at launch"
  type        = number
  default     = 1
}

variable "scale_out_cpu_threshold" {
  description = "CPU utilization percentage threshold to trigger scale-out"
  type        = number
  default     = 70
}

variable "scale_in_cpu_threshold" {
  description = "CPU utilization percentage threshold to trigger scale-in"
  type        = number
  default     = 30
}
