variable "password_minimum_length" {
  description = "Longitud mínima exigida para las contraseñas del grupo de usuarios."
  type        = number
  default     = 12

  validation {
    condition     = var.password_minimum_length >= 12
    error_message = "La longitud mínima de la contraseña debe ser de al menos 12 caracteres."
  }
}

variable "mfa_enabled" {
  description = "Indica si se exige MFA. Cuando es null, MFA se activa automáticamente en producción."
  type        = bool
  default     = null
}

variable "recovery_channel" {
  description = "Canal utilizado para recuperar la cuenta. Solo se admiten mecanismos verificados."
  type        = string
  default     = "verified_email"
}

locals {
  is_production                     = contains(["prod", "production"], lower(trimspace(var.environment)))
  effective_password_minimum_length = var.password_minimum_length
  effective_mfa_enabled             = var.mfa_enabled == null ? local.is_production : var.mfa_enabled
  resolved_user_pool_name           = var.user_pool_name != null ? var.user_pool_name : "${var.name_prefix}-${var.environment}-users"
  recovery_channel_is_verified      = contains(["verified_email", "verified_phone_number"], var.recovery_channel)
}

# TODO(reto): implementa este bloque
# resource "aws_cognito_user_pool" "api_auth" {
# }