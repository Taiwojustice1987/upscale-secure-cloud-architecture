resource "aws_lambda_function" "app_lambda" {
  function_name = "${var.project_name}-lambda"

  role = aws_iam_role.lambda_role.arn

  handler = "index.handler"
  runtime = "nodejs18.x"

  filename         = "lambda.zip"
  source_code_hash = filebase64sha256("lambda.zip")

  environment {
    variables = {
      BUCKET_NAME = aws_s3_bucket.secure_bucket.bucket
    }
  }

  tags = {
    Project = var.project_name
  }
}