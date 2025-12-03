# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2025-11-28

### Added

- Initial release of AWS ALB Terraform module
- Application Load Balancer creation (internal or internet-facing)
- ACM certificate with DNS validation (optional)
- Support for existing ACM certificates
- Multiple target groups with configurable health checks
- HTTPS listener with configurable SSL policy
- HTTP to HTTPS redirect
- Access logging to S3 bucket
- Deletion protection option
- Consistent naming with name prefix and environment
- Consistent tagging with `ManagedBy` and `Module` tags
- CI pipeline with terraform fmt, validate, tflint, and tfsec
- MIT License

[1.0.0]: https://github.com/gebalamariusz/terraform-aws-alb/releases/tag/v1.0.0
