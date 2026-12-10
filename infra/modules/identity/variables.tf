# Entradas de identidad para la aplicación móvil. Las políticas de contraseñas,
# MFA, verificación y protección del grupo se definen en cognito_user_pool.tf.

variable "environment" {
  description = "Entorno del servicio de identidad. Permite distinguir los grupos de usuarios y aplicar la configuración correspondiente a producción."
  type        = string
}

variable "name_prefix" {
  description = "Prefijo utilizado para componer los nombres del grupo de usuarios, el cliente móvil y los recursos asociados."
  type        = string
  default     = "orders"
}

variable "user_pool_name" {
  description = "Nombre físico opcional del grupo de usuarios. Cuando no se especifica, la pieza de identidad deriva uno a partir del prefijo y el entorno."
  type        = string
  default     = null
}

variable "user_pool_client_name" {
  description = "Nombre opcional del cliente que utiliza la aplicación Flutter para autenticarse contra el grupo de usuarios."
  type        = string
  default     = null
}

variable "callback_urls" {
  description = "URL de retorno autorizadas para el flujo de autorización del cliente móvil. Deben utilizar el esquema o enlace universal registrado por la aplicación."
  type        = list(string)
  default     = []
}

variable "logout_urls" {
  description = "URL a las que Cognito puede redirigir después de cerrar la sesión del usuario en la aplicación."
  type        = list(string)
  default     = []
}

variable "allowed_oauth_flows" {
  description = "Flujos OAuth habilitados para el cliente. El valor predeterminado utiliza el flujo de código, apropiado para clientes públicos móviles."
  type        = list(string)
  default     = ["code"]
}

variable "allowed_oauth_scopes" {
  description = "Alcances que la aplicación puede solicitar durante la autorización para obtener identidad y datos básicos del perfil."
  type        = list(string)
  default     = ["openid", "email", "profile"]
}

variable "explicit_auth_flows" {
  description = "Operaciones de autenticación directa permitidas para el cliente móvil, incluyendo el inicio seguro de sesión y la renovación de tokens."
  type        = list(string)
  default = [
    "ALLOW_REFRESH_TOKEN_AUTH",
    "ALLOW_USER_SRP_AUTH",
  ]
}

variable "supported_identity_providers" {
  description = "Proveedores de identidad disponibles para el cliente. Por defecto se utiliza únicamente el directorio administrado por Cognito."
  type        = list(string)
  default     = ["COGNITO"]
}

variable "domain_prefix" {
  description = "Prefijo opcional para el dominio administrado de Cognito. Solo se requiere cuando la aplicación utiliza la interfaz alojada del servicio."
  type        = string
  default     = null
}

variable "tags" {
  description = "Etiquetas adicionales aplicables a los recursos de identidad que admiten etiquetado."
  type        = map(string)
  default     = {}
}