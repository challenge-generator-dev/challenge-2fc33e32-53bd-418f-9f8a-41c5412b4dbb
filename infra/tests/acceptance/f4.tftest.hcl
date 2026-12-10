mock_provider "aws" {}

variables {
  environment     = "dev"
  orders_service_url = "https://orders.internal.example.com"
  user_pool_id       = "us-east-1_Orders"
  user_pool_client_id = "orders-mobile-client"
  jwt_issuer         = "https://cognito-idp.us-east-1.amazonaws.com/us-east-1_Orders"
  jwt_audience       = ["orders-mobile-client"]
}

run "api_http_con_cors_valido" {
  command = plan

  module {
    source = "../../modules/orders_api"
  }

  variables {
    api_name             = "orders-dev"
    cors_allowed_origins = ["https://app.example.com"]
    cors_allowed_methods = ["GET", "POST"]
  }

  assert {
    condition     = aws_apigatewayv2_api.orders_api.protocol_type == "HTTP"
    error_message = "El recurso debe exponer una API HTTP."
  }

  assert {
    condition     = aws_apigatewayv2_api.orders_api.name == "orders-dev"
    error_message = "La API debe utilizar el nombre suministrado."
  }

  assert {
    condition     = length(aws_apigatewayv2_api.orders_api.cors_configuration) == 1
    error_message = "La API debe incluir una configuración CORS."
  }

  assert {
    condition = toset(aws_apigatewayv2_api.orders_api.cors_configuration[0].allow_origins) == toset([
      "https://app.example.com"
    ])
    error_message = "CORS debe limitarse al origen autorizado."
  }

  assert {
    condition = toset(aws_apigatewayv2_api.orders_api.cors_configuration[0].allow_methods) == toset([
      "GET",
      "POST"
    ])
    error_message = "CORS debe limitarse a los métodos GET y POST."
  }
}

run "comodin_cors_en_produccion_se_rechaza" {
  command = plan

  module {
    source = "../../modules/orders_api"
  }

  variables {
    environment          = "prod"
    api_name             = "orders-prod"
    cors_allowed_origins = ["*"]
    cors_allowed_methods = ["GET", "POST"]
  }

  expect_failures = [
    aws_apigatewayv2_api.orders_api,
  ]
}

run "nombre_vacio_de_api_se_rechaza" {
  command = plan

  module {
    source = "../../modules/orders_api"
  }

  variables {
    api_name             = ""
    cors_allowed_origins = ["https://app.example.com"]
    cors_allowed_methods = ["GET", "POST"]
  }

  expect_failures = [
    aws_apigatewayv2_api.orders_api,
  ]
}

run "origen_cors_mal_formado_se_rechaza" {
  command = plan

  module {
    source = "../../modules/orders_api"
  }

  variables {
    api_name             = "orders-dev"
    cors_allowed_origins = ["app.example.com"]
    cors_allowed_methods = ["GET", "POST"]
  }

  expect_failures = [
    aws_apigatewayv2_api.orders_api,
  ]
}