mock_provider "aws" {}

# Caso: Tabla de pedidos válida.
run "tabla_de_pedidos_valida" {
  command = plan

  module {
    source = "../../modules/orders_database"
  }

  variables {
    name_prefix = "orders-dev"
    environment = "dev"
  }

  assert {
    condition     = aws_dynamodb_table.orders.hash_key == "order_id"
    error_message = "La tabla debe utilizar order_id como clave de partición."
  }

  assert {
    condition     = aws_dynamodb_table.orders.billing_mode == "PAY_PER_REQUEST"
    error_message = "La tabla debe utilizar capacidad bajo demanda."
  }

  assert {
    condition     = aws_dynamodb_table.orders.server_side_encryption[0].enabled
    error_message = "La tabla debe tener cifrado en reposo habilitado."
  }

  assert {
    condition     = aws_dynamodb_table.orders.point_in_time_recovery[0].enabled
    error_message = "La tabla debe tener recuperación a un punto en el tiempo."
  }
}

# Caso: Prefijo de tabla vacío se rechaza.
run "prefijo_de_tabla_vacio_se_rechaza" {
  command = plan

  module {
    source = "../../modules/orders_database"
  }

  variables {
    name_prefix = ""
    environment = "dev"
  }

  expect_failures = [
    aws_dynamodb_table.orders,
  ]
}

# Caso: Nombre de tabla inválido se rechaza.
run "nombre_de_tabla_invalido_se_rechaza" {
  command = plan

  module {
    source = "../../modules/orders_database"
  }

  variables {
    name_prefix = "orders/dev"
    environment = "dev"
  }

  expect_failures = [
    aws_dynamodb_table.orders,
  ]
}

# Caso: Producción exige protección contra borrado.
run "produccion_exige_proteccion_contra_borrado" {
  command = plan

  module {
    source = "../../modules/orders_database"
  }

  variables {
    name_prefix                 = "orders"
    environment                 = "prod"
    deletion_protection_enabled = false
  }

  expect_failures = [
    aws_dynamodb_table.orders,
  ]
}