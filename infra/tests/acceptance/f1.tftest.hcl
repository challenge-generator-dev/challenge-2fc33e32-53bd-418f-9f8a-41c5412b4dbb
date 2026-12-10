# Caso: Entorno válido queda registrado.
run "entorno_valido_queda_registrado" {
  command = apply

  module {
    source = "../../modules/environment"
  }

  variables {
    environment = "dev"
    aws_region  = "us-east-1"
  }

  assert {
    condition = jsonencode(terraform_data.environment_guard.input) == jsonencode({
      environment = "dev"
      aws_region  = "us-east-1"
    })
    error_message = "El marcador debe registrar el entorno y la región normalizados."
  }

  assert {
    condition     = output.environment_guard_id != ""
    error_message = "El marcador válido debe materializarse con una identidad no vacía."
  }
}

# Caso: Entorno vacío se rechaza.
run "entorno_vacio_se_rechaza" {
  command = plan

  module {
    source = "../../modules/environment"
  }

  variables {
    environment = ""
    aws_region  = "us-east-1"
  }

  expect_failures = [
    terraform_data.environment_guard,
  ]
}

# Caso: Región no admitida se rechaza.
run "region_no_admitida_se_rechaza" {
  command = plan

  module {
    source = "../../modules/environment"
  }

  variables {
    environment = "dev"
    aws_region  = "moon-1"
  }

  expect_failures = [
    terraform_data.environment_guard,
  ]
}

# Caso: La repetición con las mismas entradas es idempotente.
run "la_repeticion_con_las_mismas_entradas_es_idempotente" {
  command = plan

  module {
    source = "../../modules/environment"
  }

  variables {
    environment = "dev"
    aws_region  = "us-east-1"
  }

  assert {
    condition     = output.environment_guard_id == run.entorno_valido_queda_registrado.environment_guard_id
    error_message = "Un plan repetido con las mismas entradas no debe reemplazar el marcador."
  }

  assert {
    condition = jsonencode(terraform_data.environment_guard.input) == jsonencode({
      environment = "dev"
      aws_region  = "us-east-1"
    })
    error_message = "La repetición no debe modificar las entradas registradas del entorno."
  }
}