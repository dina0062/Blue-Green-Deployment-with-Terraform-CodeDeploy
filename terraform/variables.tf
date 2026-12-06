variable "aws_region" {
  description = "AWS region to deploy resources into"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Base prefix used for naming resources"
  type        = string
  default     = "bluegreen-ecs"
}

variable "vpc_cidr" {
  description = "Optional override CIDR block for the VPC (defaults per workspace in locals.tf)"
  type        = string
  default     = null
}

variable "container_image" {
  description = "Container image URI used for the initial ECS task definition"
  type        = string
  default     = "public.ecr.aws/nginx/nginx:alpine"
}

variable "task_cpu" {
  description = "Optional override Fargate CPU units (defaults per workspace in locals.tf)"
  type        = string
  default     = null
}

variable "task_memory" {
  description = "Optional override Fargate memory in MiB (defaults per workspace in locals.tf)"
  type        = string
  default     = null
}

variable "desired_count" {
  description = "Optional override desired number of Fargate tasks (defaults per workspace in locals.tf)"
  type        = number
  default     = null
}

variable "termination_wait_time_minutes" {
  description = "Optional override minutes CodeDeploy waits before terminating Blue tasks (defaults per workspace in locals.tf)"
  type        = number
  default     = null
}
