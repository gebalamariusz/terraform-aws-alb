# ------------------------------------------------------------------------------
# ALB OUTPUTS
# ------------------------------------------------------------------------------

output "alb_id" {
  description = "ID of the ALB"
  value       = aws_lb.this.id
}

output "alb_arn" {
  description = "ARN of the ALB"
  value       = aws_lb.this.arn
}

output "alb_dns_name" {
  description = "DNS name of the ALB"
  value       = aws_lb.this.dns_name
}

output "alb_zone_id" {
  description = "Zone ID of the ALB"
  value       = aws_lb.this.zone_id
}

output "alb_arn_suffix" {
  description = "ARN suffix of the ALB for use with CloudWatch Metrics"
  value       = aws_lb.this.arn_suffix
}

# ------------------------------------------------------------------------------
# ACM CERTIFICATE OUTPUTS
# ------------------------------------------------------------------------------

output "certificate_arn" {
  description = "ARN of the ACM certificate"
  value       = var.create_certificate ? aws_acm_certificate.this[0].arn : var.certificate_arn
}

output "certificate_domain_validation_options" {
  description = "Domain validation options for ACM certificate (for DNS validation)"
  value = var.create_certificate ? {
    for dvo in aws_acm_certificate.this[0].domain_validation_options : dvo.domain_name => {
      name  = dvo.resource_record_name
      type  = dvo.resource_record_type
      value = dvo.resource_record_value
    }
  } : {}
}

output "certificate_status" {
  description = "Status of the ACM certificate"
  value       = var.create_certificate ? aws_acm_certificate.this[0].status : null
}

# ------------------------------------------------------------------------------
# TARGET GROUP OUTPUTS
# ------------------------------------------------------------------------------

output "target_group_arns" {
  description = "Map of target group names to ARNs"
  value       = { for k, v in aws_lb_target_group.this : k => v.arn }
}

output "target_group_arn_suffixes" {
  description = "Map of target group names to ARN suffixes"
  value       = { for k, v in aws_lb_target_group.this : k => v.arn_suffix }
}

output "target_group_names" {
  description = "Map of target group keys to names"
  value       = { for k, v in aws_lb_target_group.this : k => v.name }
}

# ------------------------------------------------------------------------------
# LISTENER OUTPUTS
# ------------------------------------------------------------------------------

output "https_listener_arn" {
  description = "ARN of the HTTPS listener"
  value       = var.create_https_listener ? aws_lb_listener.https[0].arn : null
}

output "http_listener_arn" {
  description = "ARN of the HTTP redirect listener"
  value       = var.create_http_redirect ? aws_lb_listener.http_redirect[0].arn : null
}
