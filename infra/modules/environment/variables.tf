# Entradas del módulo de entorno. La normalización de nombres y las reglas
# de validación se implementan en environment_guard.tf.

variable "environment" {
  description = "Nombre corto del entorno que se va a aprovisionar, por ejemplo dev, staging o prod. Debe ser suministrado por el archivo tfvars correspondiente."
  type        = string
}

variable "project_name" {
  description = "Nombre lógico del producto móvil. Se utiliza como parte de las etiquetas y como referencia para componer nombres consistentes entre módulos."
  type        = string
  default     = "orders-mobile"
}

variable "name_prefix" {
  description = "Prefijo estable para los recursos del proyecto. El módulo de entorno lo combina con el entorno para evitar colisiones entre despliegues."
  type        = string
  default     = "orders"
}

variable "aws_region" {
  description = "Región de AWS en la que se aprovisionan los recursos. Se declara como entrada para que la composición del entorno no dependa de valores escritos dentro de los módulos."
  type        = string
  default     = "us-east-1"
}

variable "owner" {
  description = "Equipo o unidad responsable del entorno. El valor se incorpora a las etiquetas comunes para facilitar la trazabilidad operativa."
  type        = string
  default     = "platform-team"
}

variable "tags" {
  description = "Etiquetas adicionales que se combinan con las etiquetas obligatorias del entorno. No debe contener secretos ni información personal."
  type        = map(string)
  default     = {}
}