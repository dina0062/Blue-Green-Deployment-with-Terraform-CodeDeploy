variable "aws_region" {
  description = "AWS region to deploy resources into"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Prefix used for naming resources"
  type        = string
  default     = "bluegreen-web"
}

variable "vpc_id" {
  description = "Target VPC ID"
  type        = string
}

variable "subnet_ids" {
  description = "List of subnet IDs across at least two Availability Zones"
  type        = list(string)
}

variable "security_group_ids" {
  description = "Security group IDs attached to the ALB and EC2 instances"
  type        = list(string)
}

variable "instance_type" {
  description = "EC2 instance type for Blue/Green Auto Scaling Groups"
  type        = string
  default     = "t3.micro"
}

variable "desired_capacity" {
  description = "Desired number of EC2 instances in the initial Blue Auto Scaling Group"
  type        = number
  default     = 2
}

variable "termination_wait_time_minutes" {
  description = "Minutes CodeDeploy waits after traffic shift before terminating Blue instances"
  type        = number
  default     = 5
}
