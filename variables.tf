# ------------------------------------------------------------------------------
# REQUIRED VARIABLES
# ------------------------------------------------------------------------------

variable "name" {
  description = "Name for the ALB and related resources"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where ALB will be deployed"
  type        = string
}

variable "subnet_ids" {
  description = "List of subnet IDs for ALB (typically public subnets)"
  type        = list(string)
}

variable "security_group_ids" {
  description = "List of security group IDs for ALB"
  type        = list(string)
}

# ------------------------------------------------------------------------------
# ALB CONFIGURATION
# ------------------------------------------------------------------------------

variable "internal" {
  description = "Whether the ALB is internal (true) or internet-facing (false)"
  type        = bool
  default     = false
}

variable "enable_deletion_protection" {
  description = "Enable deletion protection for ALB"
  type        = bool
  default     = false
}

variable "idle_timeout" {
  description = "Time in seconds that the connection is allowed to be idle"
  type        = number
  default     = 60
}

variable "enable_http2" {
  description = "Enable HTTP/2 on the ALB"
  type        = bool
  default     = true
}

variable "drop_invalid_header_fields" {
  description = "Whether HTTP headers with invalid header fields are removed by the load balancer"
  type        = bool
  default     = false
}

# ------------------------------------------------------------------------------
# ACM CERTIFICATE CONFIGURATION
# ------------------------------------------------------------------------------

variable "create_certificate" {
  description = "Whether to create an ACM certificate"
  type        = bool
  default     = true
}

variable "certificate_arn" {
  description = "ARN of existing ACM certificate (required if create_certificate is false)"
  type        = string
  default     = null
}

variable "domain_name" {
  description = "Domain name for ACM certificate (required if create_certificate is true)"
  type        = string
  default     = null
}

variable "subject_alternative_names" {
  description = "Subject alternative names for the certificate"
  type        = list(string)
  default     = []
}

# ------------------------------------------------------------------------------
# TARGET GROUP CONFIGURATION
# ------------------------------------------------------------------------------

variable "target_groups" {
  description = "Map of target group configurations"
  type = map(object({
    port                 = number
    protocol             = optional(string, "HTTP")
    target_type          = optional(string, "instance")
    deregistration_delay = optional(number, 300)
    slow_start           = optional(number, 0)
    health_check = optional(object({
      enabled             = optional(bool, true)
      path                = optional(string, "/")
      port                = optional(string, "traffic-port")
      protocol            = optional(string, "HTTP")
      healthy_threshold   = optional(number, 2)
      unhealthy_threshold = optional(number, 3)
      timeout             = optional(number, 5)
      interval            = optional(number, 30)
      matcher             = optional(string, "200")
    }), {})
  }))
  default = {}
}

# ------------------------------------------------------------------------------
# LISTENER CONFIGURATION
# ------------------------------------------------------------------------------

variable "create_https_listener" {
  description = "Whether to create HTTPS listener"
  type        = bool
  default     = true
}

variable "https_listener_port" {
  description = "Port for HTTPS listener"
  type        = number
  default     = 443
}

variable "https_listener_ssl_policy" {
  description = "SSL policy for HTTPS listener"
  type        = string
  default     = "ELBSecurityPolicy-TLS13-1-2-2021-06"
}

variable "default_target_group_key" {
  description = "Key of the default target group for HTTPS listener"
  type        = string
  default     = null
}

variable "create_http_redirect" {
  description = "Whether to create HTTP to HTTPS redirect listener"
  type        = bool
  default     = true
}

variable "http_listener_port" {
  description = "Port for HTTP listener (used for redirect)"
  type        = number
  default     = 80
}

# ------------------------------------------------------------------------------
# ACCESS LOGS
# ------------------------------------------------------------------------------

variable "enable_access_logs" {
  description = "Enable access logs for ALB"
  type        = bool
  default     = false
}

variable "access_logs_bucket" {
  description = "S3 bucket name for access logs"
  type        = string
  default     = null
}

variable "access_logs_prefix" {
  description = "S3 bucket prefix for access logs"
  type        = string
  default     = null
}

# ------------------------------------------------------------------------------
# TAGS
# ------------------------------------------------------------------------------

variable "environment" {
  description = "Environment name (e.g., dev, staging, prod)"
  type        = string
  default     = ""
}

variable "tags" {
  description = "Additional tags for all resources"
  type        = map(string)
  default     = {}
}
