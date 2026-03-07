output "distribution_id" {
  description = "CloudFront distribution ID"
  value       = aws_cloudfront_distribution.static_website.id
}

output "distribution_domain_name" {
  description = "CloudFront distribution domain name"
  value       = aws_cloudfront_distribution.static_website.domain_name
}

output "distribution_arn" {
  description = "CloudFront distribution ARN"
  value       = aws_cloudfront_distribution.static_website.arn
}
