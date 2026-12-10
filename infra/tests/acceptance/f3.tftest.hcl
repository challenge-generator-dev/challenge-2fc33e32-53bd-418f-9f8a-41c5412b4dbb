mock_provider "aws" {}

run "grupo_de_identidades_valido" {
  command = plan

  module {
    source = "../../modules/identity"
  }

  variables {
    environment             = "dev"
    password_minimum_length = 12
    mfa_enabled             = false
    recovery_channel        = "verified_email"
  }

  assert {
    condition     = contains(aws_cognito_user_pool.api_auth.alias_attributes, "email")
    error_message = "El grupo de usuarios debe permitir el inicio de sesión mediante correo electrónico."
  }

  assert {
    condition     = aws_cognito_user_pool.api_auth.password_policy[0].minimum_length == 12
    error_message = "La política de contraseñas debe exigir una longitud mínima de 12 caracteres."
  }

  assert {
    condition     = aws_cognito_user_pool.api_auth.account_recovery_setting[0].recovery_mechanism[0].name == "verified_email"
    error_message = "La recuperación de cuenta debe utilizar el canal verificado de correo electrónico."
  }
}

run "password_demasiado_corta_se_rechaza" {
  command = plan

  module {
    source = "../../modules/identity"
  }

  variables {
    environment             = "dev"
    password_minimum_length = 6
    mfa_enabled             = false
    recovery_channel        = "verified_email"
  }

  expect_failures = [
    var.password_minimum_length,
  ]
}

run "produccion_sin_mfa_se_rechaza" {
  command = plan

  module {
    source = "../../modules/identity"
  }

  variables {
    environment             = "prod"
    password_minimum_length = 12
    mfa_enabled             = false
    recovery_channel        = "verified_email"
  }

  expect_failures = [
    aws_cognito_user_pool.api_auth,
  ]
}

run "recuperacion_sin_canal_verificado_se_rechaza" {
  command = plan

  module {
    source = "../../modules/identity"
  }

  variables {
    environment             = "dev"
    password_minimum_length = 12
    mfa_enabled             = false
    recovery_channel        = "unverified_email"
  }

  expect_failures = [
    aws_cognito_user_pool.api_auth,
  ]
}