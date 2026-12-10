# Entradas de persistencia. Las claves definitivas, el cifrado, la recuperación
# y la protección de producción se materializan en orders_table.tf.

variable "environment" {
  description = "Entorno al que pertenece la tabla de pedidos. Se utiliza para componer su nombre y para que la pieza de tabla determine las protecciones aplicables."
  type        = string
}

variable "name_prefix" {
  description = "Prefijo compartido por los recursos del proyecto. Permite desplegar varias instancias de la infraestructura sin reutilizar nombres físicos."
  type        = string
  default     = "orders"
}

variable "table_name" {
  description = "Nombre físico opcional de la tabla. Cuando se omite, la pieza de persistencia deriva un nombre a partir del prefijo y del entorno."
  type        = string
  default     = null
}

variable "billing_mode" {
  description = "Modalidad de capacidad de DynamoDB. El valor predeterminado utiliza capacidad bajo demanda para acompañar la variabilidad de una aplicación móvil."
  type        = string
  default     = "PAY_PER_REQUEST"
}

variable "hash_key" {
  description = "Nombre del atributo que actúa como clave de partición para los pedidos y sus elementos relacionados."
  type        = string
  default     = "PK"
}

variable "range_key" {
  description = "Nombre del atributo que actúa como clave de ordenación dentro de cada partición de pedidos."
  type        = string
  default     = "SK"
}

variable "point_in_time_recovery_enabled" {
  description = "Indica si se solicita la recuperación a un punto en el tiempo. La pieza de tabla conserva la responsabilidad de aplicar la política del entorno."
  type        = bool
  default     = true
}

variable "deletion_protection_enabled" {
  description = "Solicita protección contra borrado para la tabla. En producción, la configuración propietaria debe mantener esta protección activa."
  type        = bool
  default     = false
}

variable "kms_key_arn" {
  description = "ARN opcional de una clave KMS administrada por el cliente. Si se omite, la tabla puede utilizar el cifrado administrado por AWS."
  type        = string
  default     = null
}

variable "tags" {
  description = "Etiquetas adicionales para la tabla y los recursos auxiliares de persistencia."
  type        = map(string)
  default     = {}
}