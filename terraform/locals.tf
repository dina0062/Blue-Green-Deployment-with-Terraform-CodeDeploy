locals {
  env = terraform.workspace

  env_configs = {
    dev = {
      desired_count                 = 1
      task_cpu                      = "256"
      task_memory                   = "512"
      termination_wait_time_minutes = 2
      vpc_cidr                      = "10.10.0.0/16"
    }
    prod = {
      desired_count                 = 2
      task_cpu                      = "512"
      task_memory                   = "1024"
      termination_wait_time_minutes = 15
      vpc_cidr                      = "10.20.0.0/16"
    }
  }

  active_env = lookup(local.env_configs, local.env, local.env_configs["dev"])

  name_prefix                   = "${var.project_name}-${local.env}"
  desired_count                 = coalesce(var.desired_count, local.active_env.desired_count)
  task_cpu                      = coalesce(var.task_cpu, local.active_env.task_cpu)
  task_memory                   = coalesce(var.task_memory, local.active_env.task_memory)
  termination_wait_time_minutes = coalesce(var.termination_wait_time_minutes, local.active_env.termination_wait_time_minutes)
  vpc_cidr                      = coalesce(var.vpc_cidr, local.active_env.vpc_cidr)

  common_tags = {
    Project     = var.project_name
    Environment = local.env
    ManagedBy   = "Terraform"
  }
}
