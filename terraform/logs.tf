locals {
  log_retention_days = local.env == "prod" ? 30 : 7
}

resource "aws_cloudwatch_log_group" "ecs" {
  name              = "/ecs/${local.name_prefix}"
  retention_in_days = local.log_retention_days

  tags = merge(local.common_tags, {
    Name = "/ecs/${local.name_prefix}"
  })
}
