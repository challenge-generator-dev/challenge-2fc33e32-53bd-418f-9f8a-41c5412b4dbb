# Salidas de Terraform consumidas por la aplicacion movil y por pipelines de despliegue.
# La version de terraform y los proveedores (required_providers) no se declaran en este archivo.
# Solo se exponen valores que los modulos declaran en su propio outputs.tf;
# no se re-exportan atributos internos de los recursos.

output "api_id" {
  description = "Identificador de la API de pedidos en API Gateway."
  value       = module.orders_api.api_id
}

output "api_endpoint" {
  description = "Endpoint HTTPS base de la API de pedidos, usado por la app movil."
  value       = module.orders_api.api_endpoint
}

output "api_execution_arn" {
  description = "ARN de ejecucion de la API de pedidos, util para configurar permisos de invocacion."
  value       = module.orders_api.api_execution_arn
}

output "user_pool_id" {
  description = "Identificador del user pool de Amazon Cognito."
  value       = local.identity_user_pool_id
}

output "user_pool_arn" {
  description = "ARN del user pool de Amazon Cognito."
  value       = local.identity_user_pool_arn
}

output "user_pool_client_id" {
  description = "Identificador del cliente de aplicacion del user pool, sin secreto, para la app movil."
  value       = local.identity_user_pool_client_id
}