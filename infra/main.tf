# Raiz de composicion del backend de pedidos.
# Cada capacidad vive en su modulo; este archivo solo conecta entradas y salidas
# y fija el orden de creacion. Los entornos (dev, prod) cambian unicamente
# los valores de environments/<entorno>/terraform.tfvars.

module "environment" {
  source = "./modules/environment"

  environment  = var.environment
  project_name = var.project_name
  name_prefix  = var.name_prefix
  aws_region   = var.aws_region
  owner        = var.owner
  tags         = var.tags
}

module "orders_database" {
  source = "./modules/orders_database"

  environment                    = var.environment
  name_prefix                    = var.name_prefix
  table_name                     = var.table_name
  billing_mode                   = var.billing_mode
  hash_key                       = var.hash_key
  range_key                      = var.range_key
  point_in_time_recovery_enabled = var.point_in_time_recovery_enabled
  deletion_protection_enabled    = var.deletion_protection_enabled
  kms_key_arn                    = var.kms_key_arn
  tags                           = var.tags

  depends_on = [module.environment]
}

module "identity" {
  source = "./modules/identity"

  environment                  = var.environment
  name_prefix                  = var.name_prefix
  user_pool_name               = var.user_pool_name
  user_pool_client_name        = var.user_pool_client_name
  callback_urls                = var.callback_urls
  logout_urls                  = var.logout_urls
  allowed_oauth_flows          = var.allowed_oauth_flows
  allowed_oauth_scopes         = var.allowed_oauth_scopes
  explicit_auth_flows          = var.explicit_auth_flows
  supported_identity_providers = var.supported_identity_providers
  domain_prefix                = var.domain_prefix
  password_minimum_length      = var.password_minimum_length
  mfa_enabled                  = var.mfa_enabled
  recovery_channel             = var.recovery_channel
  tags                         = var.tags

  depends_on = [module.environment]
}

# Los valores de Cognito se leen directamente de los outputs que expone el modulo identity.
# Se resuelven aqui una sola vez para que outputs.tf y orders_api usen la misma fuente.
locals {
  identity_user_pool_id        = module.identity.user_pool_id
  identity_user_pool_client_id = module.identity.user_pool_client_id
}

module "orders_api" {
  source = "./modules/orders_api"

  environment                      = var.environment
  name_prefix                      = var.name_prefix
  api_name                         = var.api_name
  stage_name                       = var.stage_name
  orders_service_url               = var.orders_service_url
  integration_timeout_milliseconds = var.integration_timeout_milliseconds
  user_pool_id                     = local.identity_user_pool_id
  user_pool_client_id              = local.identity_user_pool_client_id
  jwt_issuer                       = "https://cognito-idp.${var.aws_region}.amazonaws.com/${local.identity_user_pool_id}"
  jwt_audience                     = var.jwt_audience
  cors_allowed_origins             = var.cors_allowed_origins
  cors_allowed_methods             = var.cors_allowed_methods
  cors_allowed_headers             = var.cors_allowed_headers
  cors_expose_headers              = var.cors_expose_headers
  cors_max_age_seconds             = var.cors_max_age_seconds
  throttling_rate_limit            = var.throttling_rate_limit
  throttling_burst_limit           = var.throttling_burst_limit
  access_logging_enabled           = var.access_logging_enabled
  access_log_retention_days        = var.access_log_retention_days
  tags                             = var.tags

  depends_on = [
    module.environment,
    module.orders_database,
    module.identity,
  ]
}