variable "aws_region" {
  description = "AWS region where CloudWatch resources are created."
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Project name used for tagging and resource naming."
  type        = string
  default     = "cloudwatch-monitoring"
}

variable "environment" {
  description = "Deployment environment (e.g. dev, staging, prod)."
  type        = string
  default     = "prod"
}

variable "alert_email" {
  description = "Email address that receives SNS alarm notifications. Required."
  type        = string

  validation {
    condition     = can(regex("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$", var.alert_email))
    error_message = "alert_email must be a valid email address."
  }
}

variable "ec2_instance_id" {
  description = "ID of the existing EC2 instance to monitor (e.g. i-0123456789abcdef0)."
  type        = string
}

variable "ecs_cluster_name" {
  description = "Name of the ECS cluster to monitor."
  type        = string
}

variable "ecs_service_name" {
  description = "Name of the ECS service to monitor."
  type        = string
}

variable "cpu_threshold" {
  description = "CPU utilization percentage threshold that triggers an alarm."
  type        = number
  default     = 80
}

variable "memory_threshold" {
  description = "Memory utilization percentage threshold that triggers an alarm."
  type        = number
  default     = 80
}
