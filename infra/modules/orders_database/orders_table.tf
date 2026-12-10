locals {
  normalized_environment = lower(trimspace(coalesce(var.environment, "")))
  normalized_prefix      = lower(trimspace(coalesce(var.name_prefix, "")))
  explicit_table_name    = var.table_name == null ? "" : trimspace(var.table_name)

  resolved_table_name = local.explicit_table_name != "" ? local.explicit_table_name : (
    local.normalized_prefix != ""
    ? "${local.normalized_prefix}-${local.normalized_environment}-orders"
    : ""
  )
}

# La clave principal resuelve operaciones por pedido y el índice permite listar
# el historial de un cliente ordenado por fecha sin crear otra tabla.
# TODO(reto): implementa este bloque
# resource "aws_dynamodb_table" "orders" {
# }