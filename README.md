# AWS Application Load Balancer Terraform Module

[![Terraform Registry](https://img.shields.io/badge/Terraform%20Registry-gebalamariusz%2Falb%2Faws-blue?logo=terraform)](https://registry.terraform.io/modules/gebalamariusz/alb/aws)
[![CI](https://github.com/gebalamariusz/terraform-aws-alb/actions/workflows/ci.yml/badge.svg)](https://github.com/gebalamariusz/terraform-aws-alb/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/gebalamariusz/terraform-aws-alb?display_name=tag&sort=semver)](https://github.com/gebalamariusz/terraform-aws-alb/releases)
[![License](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.7-purple.svg)](https://www.terraform.io/)

Terraform module for creating Application Load Balancer with ACM certificate and target groups.

This module is designed to work seamlessly with [terraform-aws-vpc](https://github.com/gebalamariusz/terraform-aws-vpc) and [terraform-aws-subnets](https://github.com/gebalamariusz/terraform-aws-subnets) modules.

## Features

- Application Load Balancer (internal or internet-facing)
- ACM certificate with DNS validation (optional - can use existing certificate)
- Multiple target groups support
- HTTPS listener with configurable SSL policy
- HTTP to HTTPS redirect
- Access logs to S3 (optional)
- Consistent naming and tagging conventions

## Usage

### Basic usage with new certificate

\`\`\`hcl
module "alb" {
  source  = "gebalamariusz/alb/aws"
  version = "~> 1.0"

  name               = "my-app"
  environment        = "prod"
  vpc_id             = module.vpc.vpc_id
  subnet_ids         = module.subnets.subnet_ids_by_tier["public"]
  security_group_ids = [module.security_groups.security_group_ids["alb"]]

  # ACM Certificate
  create_certificate = true
  domain_name        = "app.example.com"

  # Target Groups
  target_groups = {
    "app" = {
      port        = 8080
      target_type = "instance"
      health_check = {
        path    = "/health"
        matcher = "200"
      }
    }
  }

  default_target_group_key = "app"

  tags = {
    Project = "my-project"
  }
}
\`\`\`

### Using existing certificate

\`\`\`hcl
module "alb" {
  source  = "gebalamariusz/alb/aws"
  version = "~> 1.0"

  name               = "my-app"
  vpc_id             = module.vpc.vpc_id
  subnet_ids         = module.subnets.subnet_ids_by_tier["public"]
  security_group_ids = [module.security_groups.security_group_ids["alb"]]

  # Use existing certificate
  create_certificate = false
  certificate_arn    = "arn:aws:acm:eu-central-1:123456789012:certificate/xxx"

  target_groups = {
    "app" = {
      port = 8080
    }
  }

  default_target_group_key = "app"
}
\`\`\`

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| name | Name for the ALB and related resources | \`string\` | n/a | yes |
| vpc_id | VPC ID where ALB will be deployed | \`string\` | n/a | yes |
| subnet_ids | List of subnet IDs for ALB | \`list(string)\` | n/a | yes |
| security_group_ids | List of security group IDs for ALB | \`list(string)\` | n/a | yes |
| internal | Whether the ALB is internal | \`bool\` | \`false\` | no |
| create_certificate | Whether to create an ACM certificate | \`bool\` | \`true\` | no |
| certificate_arn | ARN of existing ACM certificate | \`string\` | \`null\` | no |
| domain_name | Domain name for ACM certificate | \`string\` | \`null\` | no |
| target_groups | Map of target group configurations | \`map(object)\` | \`{}\` | no |
| default_target_group_key | Key of default target group for HTTPS listener | \`string\` | \`null\` | no |
| environment | Environment name | \`string\` | \`""\` | no |
| tags | Additional tags for all resources | \`map(string)\` | \`{}\` | no |

## Outputs

| Name | Description |
|------|-------------|
| alb_id | ID of the ALB |
| alb_arn | ARN of the ALB |
| alb_dns_name | DNS name of the ALB |
| alb_zone_id | Zone ID of the ALB |
| certificate_arn | ARN of the ACM certificate |
| certificate_domain_validation_options | DNS validation records for ACM certificate |
| target_group_arns | Map of target group names to ARNs |
| https_listener_arn | ARN of the HTTPS listener |

## DNS Validation (GoDaddy/External DNS)

After applying, get the DNS validation records:

\`\`\`bash
terraform output -json certificate_domain_validation_options
\`\`\`

Add the CNAME record in your DNS provider, then wait for validation.

## License

MIT
