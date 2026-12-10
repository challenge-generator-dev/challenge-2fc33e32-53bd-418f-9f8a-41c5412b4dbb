locals {
  is_production = contains(["prod", "production"], lower(trimspace(var.environment)))
  api_name_empty = var.api_name != null ? trimspace(var.api_name) == "" : false
  resolved_api_name = var.api_name == null || local.api_name_empty ? "${var.name_prefix}-${var.environment}-orders-api" : var.api_name

  cors_origins = distinct([
    for origin in coalesce(var.cors_allowed_origins, []) : trimspace(origin)
  ])

  cors_methods = distinct([
    for method in coalesce(var.cors_allowed_methods, []) : upper(trimspace(method))
  ])

  invalid_cors_origins = [
    for origin in local.cors_origins : origin
    if origin != "*" && !can(regex("^https?://[^/[:space:]]+$", origin))
  ]
}

# TODO(reto): implementa este bloque
# resource "aws_apigatewayv2_api" "orders_api" {
# }