# Lambda Function

resource "aws_lambda_function" "api_function" {
  function_name = "my-api-dev"
  role          = var.lambda_execution_role_arn
  handler       = "index.handler"
  runtime       = "nodejs18.x"

  filename         = "${path.module}/lambda-function.zip"
  source_code_hash = filebase64sha256("${path.module}/lambda-function.zip")
}

# CloudWatch Log Group
resource "aws_cloudwatch_log_group" "lambda_logs" {
  name              = "/aws/lambda/${aws_lambda_function.api_function.function_name}"
  retention_in_days = var.log_retention_days

  tags = var.tags
}
