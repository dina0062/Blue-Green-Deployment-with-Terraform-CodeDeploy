output "environment" {
  description = "Active Terraform workspace environment"
  value       = local.env
}

output "vpc_id" {
  description = "ID of the created VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets"
  value       = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  description = "IDs of the private subnets"
  value       = aws_subnet.private[*].id
}

output "alb_dns_name" {
  description = "Public DNS name of the Application Load Balancer"
  value       = aws_lb.app.dns_name
}

output "ecr_repository_url" {
  description = "ECR repository URL for pushing container images"
  value       = aws_ecr_repository.app.repository_url
}

output "ecs_cluster_name" {
  description = "ECS cluster name"
  value       = aws_ecs_cluster.main.name
}

output "ecs_service_name" {
  description = "ECS service name"
  value       = aws_ecs_service.app.name
}

output "ecs_execution_role_arn" {
  description = "IAM role ARN used by ECS to pull images and send logs"
  value       = aws_iam_role.ecs_task_execution.arn
}

output "ecs_task_role_arn" {
  description = "IAM role ARN assumed by containers inside the Fargate task"
  value       = aws_iam_role.ecs_task.arn
}

output "dynamodb_table_name" {
  description = "DynamoDB table name for the active environment"
  value       = aws_dynamodb_table.app.name
}

output "dynamodb_table_arn" {
  description = "DynamoDB table ARN for the active environment"
  value       = aws_dynamodb_table.app.arn
}

output "codedeploy_app_name" {
  description = "CodeDeploy ECS application name"
  value       = aws_codedeploy_app.ecs.name
}

output "codedeploy_deployment_group_name" {
  description = "CodeDeploy ECS deployment group name"
  value       = aws_codedeploy_deployment_group.ecs_bluegreen.deployment_group_name
}

output "cloudwatch_log_group_name" {
  description = "CloudWatch log group name for ECS container logs"
  value       = aws_cloudwatch_log_group.ecs.name
}
