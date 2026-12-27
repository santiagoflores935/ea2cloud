output "dynamodb_table_name" {
  value = aws_dynamodb_table.prestamos.name
}

output "lambda_function_name" {
  value = aws_lambda_function.prestamos.function_name
}

output "api_gateway_id" {
  value = aws_api_gateway_rest_api.api.id
}

output "api_base_url" {
  value = "http://127.0.0.1:4566/restapis/${aws_api_gateway_rest_api.api.id}/dev/_user_request_"
}