# IAM Roles and Policies

# S3 Bucket Policy for CloudFront
data "aws_iam_policy_document" "s3_bucket_policy" {
  statement {
    actions   = ["s3:GetObject"]
    resources = ["${var.s3_bucket_arn}/*"]

    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    
     condition {
      test     = "StringEquals"
      variable = "AWS:SourceArn"
      values   = [var.cloudfront_distribution_arn]
    }
  }

}

resource "aws_s3_bucket_policy" "static_website_policy" {
  bucket = var.s3_bucket_id
  policy = data.aws_iam_policy_document.s3_bucket_policy.json
}