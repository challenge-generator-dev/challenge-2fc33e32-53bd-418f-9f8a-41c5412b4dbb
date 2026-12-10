# Entradas de la composición raíz de infraestructura.
# Los valores concretos se suministran desde archivos tfvars por entorno.
# Ninguna variable de este archivo almacena credenciales, tokens ni secretos.

# -----------------------------------------------------------------------------
# Contexto general y convención de nombres
# -----------------------------------------------------------------------------

variable "aws_region" {
  description = "Región de AWS donde se aprovisionarán los recursos del backend de pedidos."
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Nombre del entorno de despliegue, por ejemplo dev, staging o prod. Su validación pertenece al módulo de entorno."
  type        = string
}

variable "project_name" {
  description = "Nombre lógico del producto móvil utilizado para documentación, etiquetado y trazabilidad de los recursos."
  type        = string
  default     = "orders-mobile"
}

variable "name_prefix" {
  description = "Prefijo común para componer los nombres físicos de los recursos y evitar colisiones entre despliegues."
  type        = string
  default     = "orders"
}

variable "owner" {
  description = "Equipo responsable de operar y mantener la infraestructura aprovisionada."
  type        = string
  default     = "platform-team"
}

variable "tags" {
  description = "Etiquetas adicionales que se combinan con las etiquetas obligatorias del entorno. No deben contener secretos ni datos personales."
  type        = map(string)
  default     = {}
}

# -----------------------------------------------------------------------------
# Persistencia de pedidos
# -----------------------------------------------------------------------------

variable "table_name" {
  description = "Nombre físico opcional de la tabla de pedidos. Si es null, el módulo de persistencia lo deriva del prefijo y el entorno."
  type        = string
  default     = null
}

variable "billing_mode" {
  description = "Modalidad de capacidad de DynamoDB para la tabla de pedidos."
  type        = string
  default     = "PAY_PER_REQUEST"
}

variable "hash_key" {
  description = "Atributo utilizado como clave de partición en el modelo de acceso de pedidos."
  type        = string
  default     = "PK"
}

variable "range_key" {
  description = "Atributo utilizado como clave de ordenación dentro de cada partición de pedidos."
  type        = string
  default     = "SK"
}

variable "point_in_time_recovery_enabled" {
  description = "Solicita la recuperación a un punto en el tiempo para proteger la información de pedidos ante escrituras o eliminaciones accidentales."
  type        = bool
  default     = true
}

variable "deletion_protection_enabled" {
  description = "Solicita protección contra borrado. El módulo de persistencia mantiene esta protección activa de forma obligatoria en producción."
  type        = bool
  default     = false
}

variable "kms_key_arn" {
  description = "ARN opcional de una clave KMS administrada por el cliente para cifrar la tabla. Si es null, se utiliza cifrado administrado por AWS."
  type        = string
  default     = null
}

# -----------------------------------------------------------------------------
# Identidad, autenticación y seguridad del cliente móvil
# -----------------------------------------------------------------------------

variable "user_pool_name" {
  description = "Nombre físico opcional del grupo de usuarios de Cognito. Si se omite, se compone a partir del prefijo y el entorno."
  type        = string
  default     = null
}

variable "user_pool_client_name" {
  description = "Nombre opcional del cliente público que utiliza la aplicación Flutter para autenticarse."
  type        = string
  default     = null
}

variable "callback_urls" {
  description = "URL de retorno autorizadas para el flujo OAuth del cliente móvil, usando el esquema o enlace universal registrado por la aplicación."
  type        = list(string)
  default     = []
}

variable "logout_urls" {
  description = "URL autorizadas a las que Cognito puede redirigir después de cerrar la sesión del usuario."
  type        = list(string)
  default     = []
}

variable "allowed_oauth_flows" {
  description = "Flujos OAuth habilitados para el cliente público. El flujo de código evita entregar credenciales de cliente a la aplicación móvil."
  type        = list(string)
  default     = ["code"]
}

variable "allowed_oauth_scopes" {
  description = "Alcances que la aplicación puede solicitar para autenticar al usuario y obtener los datos básicos autorizados."
  type        = list(string)
  default     = ["openid", "email", "profile"]
}

variable "explicit_auth_flows" {
  description = "Operaciones de autenticación directa permitidas para el cliente, incluyendo SRP y renovación segura de tokens."
  type        = list(string)
  default = [
    "ALLOW_REFRESH_TOKEN_AUTH",
    "ALLOW_USER_SRP_AUTH",
  ]
}

variable "supported_identity_providers" {
  description = "Proveedores de identidad disponibles para el cliente móvil. Por defecto se utiliza el directorio administrado por Cognito."
  type        = list(string)
  default     = ["COGNITO"]
}

variable "domain_prefix" {
  description = "Prefijo opcional para el dominio administrado de Cognito cuando la aplicación utiliza la interfaz alojada de autenticación."
  type        = string
  default     = null
}

variable "password_minimum_length" {
  description = "Longitud mínima solicitada para las contraseñas. La pieza de identidad aplica además la política definitiva según el entorno."
  type        = number
  default     = 12
}

variable "mfa_enabled" {
  description = "Indica si se solicita MFA. Con null, la pieza de identidad decide según la política del entorno y mantiene MFA obligatoria en producción."
  type        = bool
  default     = null
}

variable "recovery_channel" {
  description = "Canal permitido para recuperar cuentas. Debe representar un canal verificado, como verified_email."
  type        = string
  default     = "verified_email"
}

# -----------------------------------------------------------------------------
# Integración HTTP con el servicio de pedidos
# -----------------------------------------------------------------------------

variable "orders_service_url" {
  description = "URL base HTTPS del servicio que implementa las operaciones de pedidos. La API Gateway la utiliza como destino de sus integraciones HTTP."
  type        = string
}

variable "integration_timeout_milliseconds" {
  description = "Tiempo máximo de espera, en milisegundos, para las integraciones HTTP entre API Gateway y el servicio de pedidos."
  type        = number
  default     = 10000
}

# -----------------------------------------------------------------------------
# Exposición de la API y contrato HTTP
# -----------------------------------------------------------------------------

variable "api_name" {
  description = "Nombre físico opcional de la API HTTP. Si es null, se deriva del prefijo, el entorno y la capacidad de pedidos."
  type        = string
  default     = null
}

variable "stage_name" {
  description = "Nombre de la etapa publicada que formará parte de la URL consumida por la aplicación móvil."
  type        = string
  default     = "v1"
}

variable "jwt_audience" {
  description = "Audiencias JWT adicionales aceptadas por la API. La composición puede incorporar el identificador del cliente móvil generado por Cognito."
  type        = list(string)
  default     = []
}

# -----------------------------------------------------------------------------
# CORS para clientes web autorizados
# -----------------------------------------------------------------------------

variable "cors_allowed_origins" {
  description = "Orígenes autorizados para invocar la API desde clientes web. En producción no se permiten comodines ni exposiciones excesivas."
  type        = list(string)
  default     = []
}

variable "cors_allowed_methods" {
  description = "Métodos HTTP permitidos en las respuestas de preflight para el contrato de gestión de pedidos."
  type        = list(string)
  default     = ["DELETE", "GET", "OPTIONS", "POST", "PUT"]
}

variable "cors_allowed_headers" {
  description = "Cabeceras que los clientes autorizados pueden enviar, incluyendo autorización y tipo de contenido."
  type        = list(string)
  default     = ["authorization", "content-type"]
}

variable "cors_expose_headers" {
  description = "Cabeceras de respuesta expuestas al cliente para diagnóstico y correlación de peticiones."
  type        = list(string)
  default     = ["x-request-id"]
}

variable "cors_max_age_seconds" {
  description = "Tiempo durante el cual el navegador puede almacenar en caché una respuesta válida de preflight."
  type        = number
  default     = 300
}

# -----------------------------------------------------------------------------
# Protección operativa y observabilidad de la API
# -----------------------------------------------------------------------------

variable "throttling_rate_limit" {
  description = "Cantidad sostenida de peticiones por segundo permitida para la etapa publicada."
  type        = number
  default     = 50
}

variable "throttling_burst_limit" {
  description = "Cantidad máxima de peticiones simultáneas que la etapa puede absorber durante una ráfaga."
  type        = number
  default     = 100
}

variable "access_logging_enabled" {
  description = "Indica si la etapa publica registros de acceso para observabilidad, auditoría y diagnóstico operativo."
  type        = bool
  default     = true
}

variable "access_log_retention_days" {
  description = "Número de días durante los cuales se conservan los registros de acceso de la API."
  type        = number
  default     = 30
}