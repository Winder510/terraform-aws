variable "project_name" {
  description = "Project name"
  type        = string
}

variable "environment" {
  description = "Environment (dev/prod)"
  type        = string
}

variable "s3_bucket_arn" {
  description = "S3 bucket ARN for static website"
  type        = string
}

variable "s3_bucket_id" {
  description = "S3 bucket ID for static website"
  type        = string
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
  default     = {}
}
  
# variable "cloudfront_distribution_arn" {
#   description = "CloudFront distribution ARN"
#   type        = string
  
# }