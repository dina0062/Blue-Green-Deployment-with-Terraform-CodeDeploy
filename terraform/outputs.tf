output "alb_dns_name" {
  description = "Public DNS name of the Application Load Balancer"
  value       = aws_lb.app.dns_name
}

output "s3_artifact_bucket" {
  description = "S3 bucket name for uploading application deployment bundles"
  value       = aws_s3_bucket.artifacts.id
}

output "codedeploy_app_name" {
  description = "AWS CodeDeploy application name"
  value       = aws_codedeploy_app.app.name
}

output "codedeploy_deployment_group_name" {
  description = "AWS CodeDeploy deployment group name"
  value       = aws_codedeploy_deployment_group.bluegreen.deployment_group_name
}
