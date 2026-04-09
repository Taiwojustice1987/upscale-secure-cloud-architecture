#############################################
# API GATEWAY (HTTP API)
#############################################

resource "aws_apigatewayv2_api" "http_api" {
  name          = "${var.project_name}-api"
  protocol_type = "HTTP"

  tags = {
    Project = var.project_name
  }
}

#############################################
# INTEGRATION (API → LAMBDA)
#############################################

resource "aws_apigatewayv2_integration" "lambda_integration" {
  api_id                 = aws_apigatewayv2_api.http_api.id
  integration_type       = "AWS_PROXY"
  integration_uri        = aws_lambda_function.app_lambda.invoke_arn
  payload_format_version = "2.0"
}

#############################################
# ROUTE (ANY REQUEST → LAMBDA)
#############################################

# resource "aws_apigatewayv2_route" "default_route" {
#   api_id    = aws_apigatewayv2_api.http_api.id
#   route_key = "ANY /{proxy+}"
#
#   target = "integrations/${aws_apigatewayv2_integration.lambda_integration.id}"
# }

#############################################
# STAGE (DEPLOYMENT)
#############################################

resource "aws_apigatewayv2_stage" "default" {
  api_id      = aws_apigatewayv2_api.http_api.id
  name        = "$default"
  auto_deploy = true
}

#############################################
# PERMISSION (ALLOW API GATEWAY TO CALL LAMBDA)
#############################################

resource "aws_lambda_permission" "api_gw_permission" {
  statement_id  = "AllowAPIGatewayInvoke"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.app_lambda.function_name
  principal     = "apigateway.amazonaws.com"

  source_arn = "${aws_apigatewayv2_api.http_api.execution_arn}/*/*"
}

#############################################
# OUTPUT (YOUR PUBLIC URL)
#############################################

output "api_endpoint" {
  value = aws_apigatewayv2_api.http_api.api_endpoint
}