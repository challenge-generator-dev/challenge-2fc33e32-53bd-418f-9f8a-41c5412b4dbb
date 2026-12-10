locals {
  normalized_environment = lower(trimspace(coalesce(var.environment, "")))
  normalized_region      = lower(trimspace(coalesce(var.aws_region, "")))

  supported_aws_regions = [
    "af-south-1",
    "ap-east-1",
    "ap-east-2",
    "ap-northeast-1",
    "ap-northeast-2",
    "ap-northeast-3",
    "ap-south-1",
    "ap-south-2",
    "ap-southeast-1",
    "ap-southeast-2",
    "ap-southeast-3",
    "ap-southeast-4",
    "ap-southeast-5",
    "ap-southeast-6",
    "ap-southeast-7",
    "ca-central-1",
    "ca-west-1",
    "eu-central-1",
    "eu-central-2",
    "eu-north-1",
    "eu-south-1",
    "eu-south-2",
    "eu-west-1",
    "eu-west-2",
    "eu-west-3",
    "il-central-1",
    "me-central-1",
    "me-south-1",
    "mx-central-1",
    "sa-east-1",
    "us-east-1",
    "us-east-2",
    "us-west-1",
    "us-west-2",
  ]
}

# Marcador sin dependencias remotas: actúa como puerta de validación para los
# módulos que se componen después y conserva las entradas ya normalizadas.
# TODO(reto): implementa este bloque
# resource "terraform_data" "environment_guard" {
# }

output "environment_guard_id" {
  description = "Identidad estable del marcador después de superar las validaciones del entorno."
  value = null # TODO(reto): terraform_data.environment_guard.id
}

output "environment_guard_input" {
  description = "Entradas normalizadas que quedan registradas en el marcador del entorno."
  value = null # TODO(reto): terraform_data.environment_guard.input
}