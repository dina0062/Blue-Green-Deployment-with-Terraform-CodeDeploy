variable "aws_region" {
  description = "AWS region to deploy resources into"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Prefix used for naming resources"
  type        = string
  default     = "bluegreen-ecs"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "container_image" {
  description = "Container image URI used for the initial ECS task definition"
  type        = string
  default     = "public.ecr.aws/nginx/nginx:alpine"
}

variable "task_cpu" {
  description = "Fargate CPU units (e.g., 256, 512, 1024)"
  type        = string
  default     = "256"
}

variable "task_memory" {
  description = "Fargate memory in MiB"
  type        = string
  default     = "512"
}

variable "desired_count" {
  description = "Desired number of Fargate tasks in the ECS service"
  type        = number
  default     = 2
}

variable "termination_wait_time_minutes" {
  description = "Minutes CodeDeploy waits after traffic shift before terminating Blue tasks"
  type        = number
  default     = 5
}
