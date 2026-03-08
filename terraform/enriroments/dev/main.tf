terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.35.0"
    }
  }
}

provider "aws" {
  region = var.aws_region

}

locals {
  common_tags = {
    Environment = var.environment
    Project     = var.project_name
  }
}

module "s3_static" {
  source = "../../modules/s3_static"

  project_name = var.project_name
  environment  = var.environment
  tags         = local.common_tags
}


# CloudFront Module
module "cloudfront" {
  source = "../../modules/cloudfront"
  project_name                   = var.project_name
  environment                    = var.environment
  s3_bucket_id                   = module.s3_static.bucket_id
  s3_bucket_regional_domain_name = module.s3_static.bucket_regional_domain_name
}

module "iam" {
  source = "../../modules/iam"

  project_name  = var.project_name
  environment   = var.environment
  s3_bucket_arn = module.s3_static.bucket_arn
  s3_bucket_id  = module.s3_static.bucket_id
  tags          = local.common_tags
  cloudfront_distribution_arn = module.cloudfront.distribution_arn
}

module "lambda" {
  source = "../../modules/lambda"

  project_name  = var.project_name
  environment   = var.environment
  tags          = local.common_tags
  lambda_execution_role_arn = module.iam.lambda_execution_role_arn

  depends_on = [ module.iam ]
}

module "apigateway" {
  source = "../../modules/apigateway"

  project_name  = var.project_name
  environment   = var.environment
  tags          = local.common_tags
  lambda_invoke_arn = module.lambda.function_invoke_arn
  lambda_function_name = module.lambda.function_name
  depends_on = [ module.lambda ]
  
}