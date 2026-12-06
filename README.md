# Blue-Green-Deployment-with-Terraform-CodeDeploy
 Zero-Downtime Blue/Green Deployments

 # AWS Blue/Green Deployment with Terraform & CodeDeploy

Provisions an AWS Blue/Green deployment pipeline using **Terraform** and **AWS CodeDeploy** on **Amazon EC2 Auto Scaling** behind an **Application Load Balancer (ALB)** with two target groups (`blue` and `green`).

## Architecture Overview

1. **Application Load Balancer (ALB)** routes traffic to the active target group (`blue` initially).
2. **AWS CodeDeploy** creates a replacement **Green Auto Scaling Group** from the launch template when a deployment starts.
3. CodeDeploy installs the revision via `appspec.yml` and lifecycle hooks (`BeforeBlockTraffic`, `AfterBlockTraffic`, etc.).
4. Traffic shifts from Blue to Green once health checks pass, and the Blue Auto Scaling Group terminates after the configured termination wait time.

## Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/install) (>= 1.6)
- [AWS CLI](https://aws.amazon.com/cli/) configured with appropriate credentials
- An existing VPC with at least **two subnets** in different Availability Zones and a default or application **Security Group** allowing HTTP (port 80) and SSH (port 22)

## Usage

### 1. Provision Infrastructure

```bash
cd terraform
terraform init
terraform apply \
  -var="vpc_id=vpc-xxxxxxxxx" \
  -var="subnet_ids=[\"subnet-aaaaaaa\",\"subnet-bbbbbbb\"]" \
  -var="security_group_ids=[\"sg-xxxxxxxxx\"]"
