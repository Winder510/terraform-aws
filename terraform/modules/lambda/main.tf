# Lambda Function

resource "aws_lambda_function" "api_function" {
  function_name = "my-api-dev"
  role          = aws_iam_role.lambda_role.arn
  handler       = "index.handler"
  runtime       = "nodejs18.x"

  filename = "dummy.zip"
}

# CloudWatch Log Group
resource "aws_cloudwatch_log_group" "lambda_logs" {
  name              = "/aws/lambda/${aws_lambda_function.api_function.function_name}"
  retention_in_days = var.log_retention_days

  tags = var.tags
}
