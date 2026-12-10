# Entradas de exposición, seguridad e integración HTTP. Las rutas, el autorizador,
# los registros y las restricciones CORS se implementan en apigateway_orders_api.tf.

variable "environment" {
  description = "Entorno de la API de pedidos. Se utiliza para componer nombres y para que la pieza de exposición determine las restricciones aplicables."
  type        = string
}

variable "name_prefix" {
  description = "Prefijo compartido del proyecto para generar nombres únicos de la API, sus etapas y sus recursos auxiliares."
  type        = string
  default     = "orders"
}

variable "api_name" {
  description = "Nombre físico opcional de la API HTTP. Si se omite, se deriva del prefijo, el entorno y la capacidad de pedidos."
  type        = string
  default     = null
}

variable "stage_name" {
  description = "Nombre de la etapa publicada que formará parte de la URL consumida por la aplicación móvil."
  type        = string
  default     = "v1"
}

variable "orders_service_url" {
  description = "URL base del servicio HTTP que implementa las operaciones de pedidos. La API reenvía a este destino las peticiones autenticadas."
  type        = string
}

variable "integration_timeout_milliseconds" {
  description = "Tiempo máximo de espera para las integraciones HTTP con el servicio de pedidos, expresado en milisegundos."
  type        = number
  default     = 10000
}

variable "user_pool_id" {
  description = "Identificador del grupo de usuarios de Cognito que emite los tokens aceptados por la API."
  type        = string
}

variable "user_pool_client_id" {
  description = "Identificador del cliente móvil registrado en Cognito. Puede utilizarse para construir la audiencia esperada por el autorizador JWT."
  type        = string
}

variable "jwt_issuer" {
  description = "URL del emisor JWT asociada al grupo de usuarios. El autorizador comprueba que los tokens provengan de este emisor."
  type        = string
}

variable "jwt_audience" {
  description = "Audiencias aceptadas por la API. Normalmente contiene el identificador del cliente móvil que solicita los tokens."
  type        = list(string)
}

variable "cors_allowed_origins" {
  description = "Orígenes autorizados para invocar la API desde clientes web. La pieza de exposición aplica las restricciones adicionales del entorno."
  type        = list(string)
  default     = []
}

variable "cors_allowed_methods" {
  description = "Métodos HTTP permitidos en las respuestas de preflight para las operaciones del contrato de pedidos."
  type        = list(string)
  default     = ["DELETE", "GET", "OPTIONS", "POST", "PUT"]
}

variable "cors_allowed_headers" {
  description = "Cabeceras que los clientes pueden enviar durante las peticiones, incluyendo autorización y tipo de contenido."
  type        = list(string)
  default     = ["authorization", "content-type"]
}

variable "cors_expose_headers" {
  description = "Cabeceras de respuesta que se exponen al cliente web para diagnóstico y correlación de peticiones."
  type        = list(string)
  default     = ["x-request-id"]
}

variable "cors_max_age_seconds" {
  description = "Tiempo durante el cual el navegador puede almacenar en caché la respuesta de preflight de CORS."
  type        = number
  default     = 300
}

variable "throttling_rate_limit" {
  description = "Cantidad sostenida de peticiones por segundo permitida para la etapa publicada de la API."
  type        = number
  default     = 50
}

variable "throttling_burst_limit" {
  description = "Cantidad máxima de peticiones simultáneas que la etapa puede absorber durante una ráfaga."
  type        = number
  default     = 100
}

variable "access_logging_enabled" {
  description = "Indica si se habilitan los registros de acceso de la etapa para observabilidad y auditoría operativa."
  type        = bool
  default     = true
}

variable "access_log_retention_days" {
  description = "Número de días de retención de los registros de acceso generados por la API."
  type        = number
  default     = 30
}

variable "tags" {
  description = "Etiquetas adicionales para la API y los recursos de soporte que admiten etiquetado."
  type        = map(string)
  default     = {}
}