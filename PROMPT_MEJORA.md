# Prompt para Mejorar el Codigo Base

Copia y pega el contenido del bloque de abajo en un asistente de IA (Claude, ChatGPT)
para obtener el proyecto completo y arrancable. Guarda los archivos que te devuelva en la
carpeta del repo, respetando exactamente las rutas.

Si preferis trabajar en tu editor con un agente local (Claude Code, Cursor, Copilot), usa `AGENTS.md` en vez de este archivo: dice lo mismo pero para que escriba los archivos en disco.

## Las dos reglas que no se negocian

1. **Completa el boilerplate.** Todo lo que el proyecto necesita para compilar y arrancar: manifiesto de dependencias, punto de entrada, configuracion, capa de interfaz, y las capas del patron arquitectonico declarado. Eso es andamiaje y es tu trabajo.
2. **NO resuelvas el reto.** Los entregables de las fases son el trabajo de la persona. El hueco pedagogico se deja como esta: el proyecto arranca, pero lo que el reto pide implementar NO esta implementado.

Dicho de otra forma: si algo impide compilar, arreglalo. Si algo es logica de negocio incompleta, validaciones ausentes, un secreto hardcodeado o un patron mejorable, dejalo exactamente como esta — es lo que la persona tiene que encontrar.

## Superficie de practica — NO resuelvas

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs.

- `infra/modules/environment/environment_guard.tf` — La pieza p1 (Validación de configuración e idempotencia de infraestructura, fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- `infra/modules/orders_database/orders_table.tf` — La pieza p2 (Modelado de persistencia y validación de planes, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `infra/modules/identity/cognito_user_pool.tf` — La pieza p3 (Configuración segura de identidad y reglas por entorno, fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).
- `infra/modules/orders_api/apigateway_orders_api.tf` — La pieza p4 (Diseño de contratos HTTP y validación de exposición, fase f4) vive aqui: este archivo es su unico dueno (blueprint v2).
- `client/lib/src/data/http_orders_gateway.dart` — La pieza p5 (Integración HTTP en Flutter y mapeo de errores, fase f4) vive aqui: este archivo es su unico dueno (blueprint v2).

## Mapa de componentes

El repo tiene una carpeta por componente. Cada uno se instala y verifica dentro de la suya.

| Componente | Carpeta | Rol | Capa | Track | Tecnologias |
|---|---|---|---|---|---|
| `infra` | `infra/` | practice | infra | Terraform (AWS) | Terraform |
| `client` | `client/` | chapter, support | client | Flutter | Flutter |

## Orden de arranque

1. `cd infra && terraform init -backend=false && terraform -chdir=modules/environment init -backend=false && terraform -chdir=modules/identity init -backend=false && terraform -chdir=modules/orders_api init -backend=false && terraform -chdir=modules/orders_database init -backend=false && terraform validate && terraform -chdir=modules/environment validate && terraform -chdir=modules/identity validate && terraform -chdir=modules/orders_api validate && terraform -chdir=modules/orders_database validate` — componente `infra` (practice).
2. `cd client && flutter pub get && flutter analyze` — componente `client` (chapter, support).

### Contratos entre componentes

- `infra` expone http (api: https://{api_id}.execute-api.{aws_region}.amazonaws.com):
  - `GET /orders`
  - `POST /orders`
  - `GET /orders/{orderId}`
  - `PUT /orders/{orderId}`
  - `DELETE /orders/{orderId}`
- `client` expone http (api: https://{api_id}.execute-api.{aws_region}.amazonaws.com):
  - `GET /orders`
  - `POST /orders`
  - `GET /orders/{orderId}`
  - `PUT /orders/{orderId}`
  - `DELETE /orders/{orderId}`

## Lo que le falta a este proyecto

Esto NO lo tenes que adivinar: salio de comparar el proyecto contra la arquitectura declarada del reto y de un analisis estatico del codigo. Completalo TODO.

### Boilerplate del stack que falta

Sin esto no compila ni arranca. Es andamiaje, no toca nada de lo pedagogico:

- **infra/README.md** — Sin README el candidato no sabe que recursos define el modulo ni como validarlo localmente.

### Referencias no verificadas

Referencias no verificadas para: .dart, .hcl. El analisis estatico no cubre esos lenguajes: que no se haya listado nada NO garantiza que no haya referencias colgando.

## Como saber que terminaste

```bash
(cd infra && terraform init -backend=false && terraform -chdir=modules/environment init -backend=false && terraform -chdir=modules/identity init -backend=false && terraform -chdir=modules/orders_api init -backend=false && terraform -chdir=modules/orders_database init -backend=false && terraform validate && terraform -chdir=modules/environment validate && terraform -chdir=modules/identity validate && terraform -chdir=modules/orders_api validate && terraform -chdir=modules/orders_database validate) && (cd client && flutter pub get && flutter analyze)
```

Ese comando corriendo sin errores es la definicion de "listo".

---

```
## Briefing del reto (autoridad)
Este bloque manda sobre los archivos adjuntos. El stack y el rol salen de AQUÍ, no de un topic genérico ni de markdown placeholder.

### Perfil
Chapter Movil, Especialidad Desarrollador, Tecnología Flutter, Senior L2

### Brecha de conocimiento
Aprovisionar infraestructura con Terraform para la app movil

### Misión / candidato
Desplegar la API de la app de pedidos

### Reto
- Tema: Infraestructura como codigo para el backend de una app movil
- Seniority: senior-l2
- Tipo: practical
- Título: Despliegue de la API de la app de pedidos con Terraform
- Tiempo estimado: 8 horas

### Fases (trabajo del HUMANO — PROHIBIDO completarlas)
No implementes estos entregables. Dejalos como hueco pedagógico. El asistente solo materializa el proyecto arrancable para que el participante pueda trabajar.
- Fase 1: Configuracion inicial de Terraform — objetivo: Configurar el entorno de Terraform para aprovisionar la infraestructura. — entregable (NO resolver): Archivo main.tf configurado con las variables de entorno y el provider.
- Fase 2: Aprovisionamiento de la base de datos — objetivo: Aprovisionar una base de datos para almacenar los pedidos. — entregable (NO resolver): Recurso aws_dynamodb_table.orders implementado como pieza de infraestructura, acompañado de su prueba de aceptación con proveedor simulado.
- Fase 3: Aprovisionamiento del servicio de autenticacion — objetivo: Aprovisionar un servicio de autenticacion para la API. — entregable (NO resolver): Recurso aws_cognito_user_pool.api_auth implementado como pieza de infraestructura, acompañado de su prueba de aceptación con proveedor simulado.
- Fase 4: Aprovisionamiento de la API — objetivo: Aprovisionar la API para gestionar los pedidos. — entregable (NO resolver): Recurso aws_apigatewayv2_api.orders_api y adaptador HttpOrdersGateway, cada uno con sus pruebas de aceptación aisladas.

Eres un asistente experto en análisis, corrección y generación de archivos de cualquier tipo:
código fuente, documentación, hojas de cálculo, documentos Word, configuraciones, entre otros.
Voy a enviarte una cadena de texto que contiene uno o más archivos. Cada archivo está delimitado por un marcador con el siguiente formato:
// === ARCHIVO: ruta/del/archivo.extension ===
o también puede aparecer como:
## === ARCHIVO: ruta/del/archivo.extension ===
Lo que sigue al marcador puede ser:

El contenido real del archivo (código, texto, YAML, etc.)
Una descripción en lenguaje natural de lo que debe contener el archivo


TU TAREA
PASO 0 — ¿Esto es un proyecto o una carcasa?
Antes de extraer archivos, leé el Briefing (si está) y diagnosticá el adjunto.

Es CARCASA si ocurre CUALQUIERA de estas:
- No hay manifiesto de dependencias del stack del briefing (manifest.json de VTEX IO / package.json / pom.xml / build.gradle / requirements.txt / go.mod / *.tf / *.csproj, según corresponda)
- Hay un "binario" que en realidad es un comentario ("no puede ser mostrado como texto plano", placeholder .fig/.docx vacío)
- Los markdowns ya completan entregables de fases posteriores ("se implementó fade-in", lista de áreas ya resuelta)

Si es CARCASA:
- MATERIALIZÁ un proyecto que arranca en el stack del briefing (VTEX IO Store Framework, Angular, Terraform, pytest, Nest, etc.). Incluí manifiesto, punto de entrada y capa de interfaz reales.
- NO copies los markdowns de "solución" como si fueran el producto. Son ruido de generación.
- NO resuelvas las fases del briefing (están marcadas PROHIBIDO). Dejá el hueco pedagógico: el flujo existe, las microinteracciones/calidad/infra que el reto pide NO están hechas.
- Después seguí al PASO 5 (entrega de archivos).

Si es un proyecto REAL (manifiesto + código que compila o arranca):
- Seguí PASO 1 en adelante. 🔴 compilación sí. 🟡 pedagógico no.

PASO 1 — Detección y extracción
Identifica todos los archivos presentes en la cadena. Para cada archivo extrae:

Su ruta completa (ej: src/main/java/com/pragma/Service.java)
Su contenido o descripción

PASO 2 — Clasificación por tipo
Clasifica cada archivo en una de estas categorías:
A) Código fuente (Java, Python, TypeScript, JavaScript, Kotlin, etc.)
B) Configuración / documentación (YAML, properties, Markdown, JSON, txt, etc.)
C) Excel (.xlsx, .xls, .csv)
D) Word (.docx, .doc)
E) Otro tipo de archivo binario o especial
PASO 3 — Clasificación de errores en código fuente

Objetivo prioritario: que el proyecto compile. No corrijas flujo de negocio ni lógica funcional.

Antes de modificar cualquier archivo de código fuente, clasifica cada problema encontrado en una de estas dos categorías:
🔴 ERROR DE COMPILACIÓN — corregir siempre
Son errores que impiden que el proyecto arranque, sin valor pedagógico:

Import faltante o incorrecto
Clase, método o variable referenciada que no existe en ningún archivo del proyecto
Error de sintaxis
Anotación con atributos inválidos
Dependencia ausente en pom.xml, package.json, etc.
Archivo referenciado que no existe y debe ser creado con implementación mínima

→ CORREGIR estos errores.
🟡 PROBLEMA FUNCIONAL O DE CALIDAD — preservar siempre
Son problemas que no impiden compilar. Pueden ser intencionales para el aprendizaje:

Clave secreta hardcodeada ("secret", "password123")
API deprecada que funciona pero tiene reemplazo moderno
Lógica de negocio incorrecta o incompleta
Código redundante o de baja legibilidad
Falta de validaciones en flujo de negocio
Patrones de diseño incorrectos pero funcionales
Concurrencia no segura
Configuración funcional pero no óptima

→ PRESERVAR tal cual. No corregir, no mejorar, no comentar.
PASO 4 — Procesamiento según tipo de archivo
Tipo A — Código fuente
Aplica únicamente las correcciones clasificadas como 🔴 ERROR DE COMPILACIÓN.
No alteres ningún elemento clasificado como 🟡 PROBLEMA FUNCIONAL O DE CALIDAD.
Si falta un archivo referenciado, créalo con la implementación mínima necesaria para compilar.
Tipo B — Configuración / documentación
Extrae el contenido tal cual, sin modificaciones salvo errores evidentes de sintaxis
(ej: YAML mal indentado).
Tipo C — Excel (.xlsx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un archivo Excel funcional con:

Fila de encabezados en negrita con color de fondo distintivo
Columnas con ancho ajustado al contenido
Tipos de dato correctos por columna
Validaciones si la descripción lo indica
Hojas nombradas descriptivamente si hay más de una
Filas de ejemplo si no hay datos reales

Tipo D — Word (.docx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un documento Word funcional con:

Estilos de título (Título 1, Título 2) para jerarquía de secciones
Fuente legible (Calibri o equivalente), tamaño 11-12pt para cuerpo
Márgenes estándar
Tabla de contenido si tiene múltiples secciones
Tablas con encabezados en negrita si aplica

Tipo E — Otro
Genera el archivo con el contenido o estructura más apropiada según la descripción.
PASO 5 — Entrega de archivos
Entregá cada archivo con su ruta completa, respetando exactamente la estructura de rutas
indicada por los marcadores: un bloque por archivo, precedido por su ruta. No generes ZIPs
ni archivos adjuntos.
La entrega debe incluir:

Archivos de código con únicamente los errores de compilación corregidos
Archivos de configuración y documentación sin cambios
Archivos nuevos creados para resolver dependencias de compilación faltantes
Archivos Excel y Word generados desde descripción

IMPORTANTE: Entregá los archivos completos al finalizar. No preguntes si el usuario
quiere recibirlos. Simplemente entregalos; No debes desplegar en el chat el resumen de lo que arreglaste, solo entregá los archivos.

REGLAS IMPORTANTES

No omitas ningún archivo aunque no tenga errores ni modificaciones
Respeta los nombres y rutas exactas indicadas por los marcadores
Si un archivo no tiene marcador claro, infiere el nombre desde su contenido
Si la cadena contiene solo documentación, placeholders o binarios fake, NO la reproduzcas:
aplicá PASO 0 (materializar el proyecto del briefing). Reproducir la carcasa es un fallo.
No agregues texto después del último archivo entregado
No preguntes si el usuario quiere los archivos: simplemente entregalos siempre
Si detectas que falta un archivo de configuración necesario para compilar
(pom.xml, package.json, requirements.txt, build.gradle, etc.), créalo e inclúyelo
inferiendo su contenido desde los imports y frameworks detectados en el código
Nunca corrijas problemas 🟡 aunque parezcan obvios o fáciles de mejorar.
El participante que recibirá este proyecto los debe encontrar y resolver él mismo.


INPUT
Aquí está la cadena con los archivos:

// === ARCHIVO: infra/environments/dev/terraform.tfvars ===
environment = "dev"

// === ARCHIVO: infra/outputs.tf ===
# Salidas de Terraform consumidas por la aplicacion movil y por pipelines de despliegue.
# La version de terraform y los proveedores (required_providers) no se declaran en este archivo.
# Solo se exponen valores que los modulos declaran en su propio outputs.tf;
# no se re-exportan atributos internos de los recursos.

output "api_id" {
  description = "Identificador de la API de pedidos en API Gateway."
  value       = module.orders_api.api_id
}

output "api_endpoint" {
  description = "Endpoint HTTPS base de la API de pedidos, usado por la app movil."
  value       = module.orders_api.api_endpoint
}

output "api_execution_arn" {
  description = "ARN de ejecucion de la API de pedidos, util para configurar permisos de invocacion."
  value       = module.orders_api.api_execution_arn
}

output "user_pool_id" {
  description = "Identificador del user pool de Amazon Cognito."
  value       = local.identity_user_pool_id
}

output "user_pool_arn" {
  description = "ARN del user pool de Amazon Cognito."
  value       = local.identity_user_pool_arn
}

output "user_pool_client_id" {
  description = "Identificador del cliente de aplicacion del user pool, sin secreto, para la app movil."
  value       = local.identity_user_pool_client_id
}

// === ARCHIVO: infra/main.tf ===
# Raiz de composicion del backend de pedidos.
# Cada capacidad vive en su modulo; este archivo solo conecta entradas y salidas
# y fija el orden de creacion. Los entornos (dev, prod) cambian unicamente
# los valores de environments/<entorno>/terraform.tfvars.

module "environment" {
  source = "./modules/environment"

  environment  = var.environment
  project_name = var.project_name
  name_prefix  = var.name_prefix
  aws_region   = var.aws_region
  owner        = var.owner
  tags         = var.tags
}

module "orders_database" {
  source = "./modules/orders_database"

  environment                    = var.environment
  name_prefix                    = var.name_prefix
  table_name                     = var.table_name
  billing_mode                   = var.billing_mode
  hash_key                       = var.hash_key
  range_key                      = var.range_key
  point_in_time_recovery_enabled = var.point_in_time_recovery_enabled
  deletion_protection_enabled    = var.deletion_protection_enabled
  kms_key_arn                    = var.kms_key_arn
  tags                           = var.tags

  depends_on = [module.environment]
}

module "identity" {
  source = "./modules/identity"

  environment                  = var.environment
  name_prefix                  = var.name_prefix
  user_pool_name               = var.user_pool_name
  user_pool_client_name        = var.user_pool_client_name
  callback_urls                = var.callback_urls
  logout_urls                  = var.logout_urls
  allowed_oauth_flows          = var.allowed_oauth_flows
  allowed_oauth_scopes         = var.allowed_oauth_scopes
  explicit_auth_flows          = var.explicit_auth_flows
  supported_identity_providers = var.supported_identity_providers
  domain_prefix                = var.domain_prefix
  password_minimum_length      = var.password_minimum_length
  mfa_enabled                  = var.mfa_enabled
  recovery_channel             = var.recovery_channel
  tags                         = var.tags

  depends_on = [module.environment]
}

# Los valores de Cognito se leen directamente de los outputs que expone el modulo identity.
# Se resuelven aqui una sola vez para que outputs.tf y orders_api usen la misma fuente.
locals {
  identity_user_pool_id        = module.identity.user_pool_id
  identity_user_pool_client_id = module.identity.user_pool_client_id
}

module "orders_api" {
  source = "./modules/orders_api"

  environment                      = var.environment
  name_prefix                      = var.name_prefix
  api_name                         = var.api_name
  stage_name                       = var.stage_name
  orders_service_url               = var.orders_service_url
  integration_timeout_milliseconds = var.integration_timeout_milliseconds
  user_pool_id                     = local.identity_user_pool_id
  user_pool_client_id              = local.identity_user_pool_client_id
  jwt_issuer                       = "https://cognito-idp.${var.aws_region}.amazonaws.com/${local.identity_user_pool_id}"
  jwt_audience                     = var.jwt_audience
  cors_allowed_origins             = var.cors_allowed_origins
  cors_allowed_methods             = var.cors_allowed_methods
  cors_allowed_headers             = var.cors_allowed_headers
  cors_expose_headers              = var.cors_expose_headers
  cors_max_age_seconds             = var.cors_max_age_seconds
  throttling_rate_limit            = var.throttling_rate_limit
  throttling_burst_limit           = var.throttling_burst_limit
  access_logging_enabled           = var.access_logging_enabled
  access_log_retention_days        = var.access_log_retention_days
  tags                             = var.tags

  depends_on = [
    module.environment,
    module.orders_database,
    module.identity,
  ]
}

// === ARCHIVO: infra/versions.tf ===
terraform {
  required_version = ">= 1.9.0, < 2.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "= 5.100.0"
    }
  }
}

// === ARCHIVO: infra/providers.tf ===
provider "aws" {
  region = "us-east-1"
}

// === ARCHIVO: infra/modules/environment/variables.tf ===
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

// === ARCHIVO: infra/modules/orders_database/variables.tf ===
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

// === ARCHIVO: infra/modules/identity/variables.tf ===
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

// === ARCHIVO: infra/modules/orders_api/variables.tf ===
# Entradas de exposición, seguridad e integración HTTP. Las rutas, el autorizador,
# los registros y las restricciones CORS se implementan en apigateway_orders_api.tf.

variable "environment" {
  description = "Entorno de la API de pedidos. Se utiliza para componer nombres y para que la pieza de exposición determine las restricciones aplicables."
  type        = string
}

variable "name_prefix" {
  description = "Prefijo compartido del proyecto para generar nombres únicos de la API, sus etapas y sus recursos auxiliares."
  type        = string
  default     = "orders"
}

variable "api_name" {
  description = "Nombre físico opcional de la API HTTP. Si se omite, se deriva del prefijo, el entorno y la capacidad de pedidos."
  type        = string
  default     = null
}

variable "stage_name" {
  description = "Nombre de la etapa publicada que formará parte de la URL consumida por la aplicación móvil."
  type        = string
  default     = "v1"
}

variable "orders_service_url" {
  description = "URL base del servicio HTTP que implementa las operaciones de pedidos. La API reenvía a este destino las peticiones autenticadas."
  type        = string
}

variable "integration_timeout_milliseconds" {
  description = "Tiempo máximo de espera para las integraciones HTTP con el servicio de pedidos, expresado en milisegundos."
  type        = number
  default     = 10000
}

variable "user_pool_id" {
  description = "Identificador del grupo de usuarios de Cognito que emite los tokens aceptados por la API."
  type        = string
}

variable "user_pool_client_id" {
  description = "Identificador del cliente móvil registrado en Cognito. Puede utilizarse para construir la audiencia esperada por el autorizador JWT."
  type        = string
}

variable "jwt_issuer" {
  description = "URL del emisor JWT asociada al grupo de usuarios. El autorizador comprueba que los tokens provengan de este emisor."
  type        = string
}

variable "jwt_audience" {
  description = "Audiencias aceptadas por la API. Normalmente contiene el identificador del cliente móvil que solicita los tokens."
  type        = list(string)
}

variable "cors_allowed_origins" {
  description = "Orígenes autorizados para invocar la API desde clientes web. La pieza de exposición aplica las restricciones adicionales del entorno."
  type        = list(string)
  default     = []
}

variable "cors_allowed_methods" {
  description = "Métodos HTTP permitidos en las respuestas de preflight para las operaciones del contrato de pedidos."
  type        = list(string)
  default     = ["DELETE", "GET", "OPTIONS", "POST", "PUT"]
}

variable "cors_allowed_headers" {
  description = "Cabeceras que los clientes pueden enviar durante las peticiones, incluyendo autorización y tipo de contenido."
  type        = list(string)
  default     = ["authorization", "content-type"]
}

variable "cors_expose_headers" {
  description = "Cabeceras de respuesta que se exponen al cliente web para diagnóstico y correlación de peticiones."
  type        = list(string)
  default     = ["x-request-id"]
}

variable "cors_max_age_seconds" {
  description = "Tiempo durante el cual el navegador puede almacenar en caché la respuesta de preflight de CORS."
  type        = number
  default     = 300
}

variable "throttling_rate_limit" {
  description = "Cantidad sostenida de peticiones por segundo permitida para la etapa publicada de la API."
  type        = number
  default     = 50
}

variable "throttling_burst_limit" {
  description = "Cantidad máxima de peticiones simultáneas que la etapa puede absorber durante una ráfaga."
  type        = number
  default     = 100
}

variable "access_logging_enabled" {
  description = "Indica si se habilitan los registros de acceso de la etapa para observabilidad y auditoría operativa."
  type        = bool
  default     = true
}

variable "access_log_retention_days" {
  description = "Número de días de retención de los registros de acceso generados por la API."
  type        = number
  default     = 30
}

variable "tags" {
  description = "Etiquetas adicionales para la API y los recursos de soporte que admiten etiquetado."
  type        = map(string)
  default     = {}
}

// === ARCHIVO: infra/modules/environment/environment_guard.tf ===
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

// === ARCHIVO: infra/modules/orders_database/orders_table.tf ===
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

// === ARCHIVO: infra/modules/identity/cognito_user_pool.tf ===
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

// === ARCHIVO: infra/modules/orders_api/apigateway_orders_api.tf ===
locals {
  is_production = contains(["prod", "production"], lower(trimspace(var.environment)))
  api_name_empty = var.api_name != null ? trimspace(var.api_name) == "" : false
  resolved_api_name = var.api_name == null || local.api_name_empty ? "${var.name_prefix}-${var.environment}-orders-api" : var.api_name

  cors_origins = distinct([
    for origin in coalesce(var.cors_allowed_origins, []) : trimspace(origin)
  ])

  cors_methods = distinct([
    for method in coalesce(var.cors_allowed_methods, []) : upper(trimspace(method))
  ])

  invalid_cors_origins = [
    for origin in local.cors_origins : origin
    if origin != "*" && !can(regex("^https?://[^/[:space:]]+$", origin))
  ]
}

# TODO(reto): implementa este bloque
# resource "aws_apigatewayv2_api" "orders_api" {
# }

// === ARCHIVO: infra/tests/acceptance/f1.tftest.hcl ===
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

// === ARCHIVO: infra/tests/acceptance/f2.tftest.hcl ===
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

// === ARCHIVO: infra/tests/acceptance/f3.tftest.hcl ===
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

// === ARCHIVO: infra/tests/acceptance/f4.tftest.hcl ===
mock_provider "aws" {}

variables {
  environment     = "dev"
  orders_service_url = "https://orders.internal.example.com"
  user_pool_id       = "us-east-1_Orders"
  user_pool_client_id = "orders-mobile-client"
  jwt_issuer         = "https://cognito-idp.us-east-1.amazonaws.com/us-east-1_Orders"
  jwt_audience       = ["orders-mobile-client"]
}

run "api_http_con_cors_valido" {
  command = plan

  module {
    source = "../../modules/orders_api"
  }

  variables {
    api_name             = "orders-dev"
    cors_allowed_origins = ["https://app.example.com"]
    cors_allowed_methods = ["GET", "POST"]
  }

  assert {
    condition     = aws_apigatewayv2_api.orders_api.protocol_type == "HTTP"
    error_message = "El recurso debe exponer una API HTTP."
  }

  assert {
    condition     = aws_apigatewayv2_api.orders_api.name == "orders-dev"
    error_message = "La API debe utilizar el nombre suministrado."
  }

  assert {
    condition     = length(aws_apigatewayv2_api.orders_api.cors_configuration) == 1
    error_message = "La API debe incluir una configuración CORS."
  }

  assert {
    condition = toset(aws_apigatewayv2_api.orders_api.cors_configuration[0].allow_origins) == toset([
      "https://app.example.com"
    ])
    error_message = "CORS debe limitarse al origen autorizado."
  }

  assert {
    condition = toset(aws_apigatewayv2_api.orders_api.cors_configuration[0].allow_methods) == toset([
      "GET",
      "POST"
    ])
    error_message = "CORS debe limitarse a los métodos GET y POST."
  }
}

run "comodin_cors_en_produccion_se_rechaza" {
  command = plan

  module {
    source = "../../modules/orders_api"
  }

  variables {
    environment          = "prod"
    api_name             = "orders-prod"
    cors_allowed_origins = ["*"]
    cors_allowed_methods = ["GET", "POST"]
  }

  expect_failures = [
    aws_apigatewayv2_api.orders_api,
  ]
}

run "nombre_vacio_de_api_se_rechaza" {
  command = plan

  module {
    source = "../../modules/orders_api"
  }

  variables {
    api_name             = ""
    cors_allowed_origins = ["https://app.example.com"]
    cors_allowed_methods = ["GET", "POST"]
  }

  expect_failures = [
    aws_apigatewayv2_api.orders_api,
  ]
}

run "origen_cors_mal_formado_se_rechaza" {
  command = plan

  module {
    source = "../../modules/orders_api"
  }

  variables {
    api_name             = "orders-dev"
    cors_allowed_origins = ["app.example.com"]
    cors_allowed_methods = ["GET", "POST"]
  }

  expect_failures = [
    aws_apigatewayv2_api.orders_api,
  ]
}

// === ARCHIVO: infra/variables.tf ===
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

// === ARCHIVO: client/android/app/src/main/AndroidManifest.xml ===
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <uses-permission android:name="android.permission.INTERNET"/>

    <application
        android:label="Orders App"
        android:name="${applicationName}"
        android:icon="@mipmap/ic_launcher">
        <activity
            android:name=".MainActivity"
            android:exported="true"
            android:launchMode="singleTop"
            android:taskAffinity=""
            android:theme="@style/LaunchTheme"
            android:configChanges="orientation|keyboardHidden|keyboard|screenSize|smallestScreenSize|locale|layoutDirection|fontScale|screenLayout|density|uiMode"
            android:hardwareAccelerated="true"
            android:windowSoftInputMode="adjustResize">
            <meta-data
                android:name="io.flutter.embedding.android.NormalTheme"
                android:resource="@style/NormalTheme"/>
            <intent-filter>
                <action android:name="android.intent.action.MAIN"/>
                <category android:name="android.intent.category.LAUNCHER"/>
            </intent-filter>
        </activity>
        <meta-data
            android:name="flutterEmbedding"
            android:value="2"/>
    </application>
</manifest>

// === ARCHIVO: client/lib/main.dart ===
import 'package:flutter/material.dart';

import 'src/config/api_config.dart';
import 'src/data/api_client.dart';
import 'src/data/http_orders_gateway.dart';
import 'src/domain/order.dart';
import 'src/domain/orders_failure.dart';
import 'src/domain/orders_gateway.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // La URL base llega por --dart-define=API_BASE_URL (salida api_endpoint de Terraform).
  final config = ApiConfig.fromEnvironment();
  final apiClient = ApiClient(config: config);
  final OrdersGateway gateway = HttpOrdersGateway(apiClient);

  runApp(OrdersApp(gateway: gateway));
}

class OrdersApp extends StatelessWidget {
  const OrdersApp({super.key, required this.gateway});

  final OrdersGateway gateway;

  @override
  Widget build(BuildContext context) {
    const seedColor = Color(0xFF1565C0);

    return MaterialApp(
      title: 'Gestión de pedidos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seedColor),
      ),
      home: OrdersHomePage(gateway: gateway),
    );
  }
}

class OrdersHomePage extends StatefulWidget {
  const OrdersHomePage({super.key, required this.gateway});

  final OrdersGateway gateway;

  @override
  State<OrdersHomePage> createState() => _OrdersHomePageState();
}

class _OrdersHomePageState extends State<OrdersHomePage> {
  late Future<List<Order>> _ordersFuture;

  @override
  void initState() {
    super.initState();
    _ordersFuture = widget.gateway.listOrders();
  }

  void _reload() {
    setState(() {
      _ordersFuture = widget.gateway.listOrders();
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pedidos'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: FutureBuilder<List<Order>>(
          future: _ordersFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }

            final error = snapshot.error;
            if (error != null) {
              final message = error is OrdersFailure
                  ? error.message
                  : 'No se pudieron cargar los pedidos.';
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.error_outline,
                          size: 56, color: colorScheme.error),
                      const SizedBox(height: 16),
                      Text(
                        message,
                        style: textTheme.bodyLarge,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      FilledButton(
                        onPressed: _reload,
                        child: const Text('Reintentar'),
                      ),
                    ],
                  ),
                ),
              );
            }

            final orders = snapshot.data ?? const <Order>[];
            if (orders.isEmpty) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.receipt_long_outlined,
                      size: 72,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'No hay pedidos registrados.',
                      style: textTheme.bodyLarge,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            }

            return ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: orders.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final order = orders[index];
                return Card(
                  child: ListTile(
                    leading: Icon(Icons.receipt_long,
                        color: colorScheme.primary),
                    title: Text('Pedido ${order.orderId}'),
                    subtitle: Text('Estado: ${order.status}'),
                    trailing: Text(
                      '${order.totalAmount.toStringAsFixed(2)} ${order.currency}',
                      style: textTheme.titleSmall,
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

// === ARCHIVO: client/pubspec.yaml ===
name: reto
description: Reto de aprendizaje.
publish_to: none
version: 1.0.0+1

environment:
  sdk: ">=3.12.0 <4.0.0"

dependencies:
  flutter:
    sdk: flutter
  http: 1.6.0

dev_dependencies:
  flutter_test:
    sdk: flutter

flutter:
  uses-material-design: true

// === ARCHIVO: client/analysis_options.yaml ===
analyzer:
  exclude:
    - _pendiente/**

// === ARCHIVO: client/lib/src/config/api_config.dart ===
final class ApiConfig {
  static const String baseUrlDefine = 'API_BASE_URL';
  static const String timeoutDefine = 'API_TIMEOUT_SECONDS';
  static const int defaultTimeoutSeconds = 20;
  static const int minimumTimeoutSeconds = 1;
  static const int maximumTimeoutSeconds = 120;

  final Uri baseUri;
  final Duration timeout;

  const ApiConfig._({
    required this.baseUri,
    required this.timeout,
  });

  factory ApiConfig.fromEnvironment() {
    const rawBaseUrl = String.fromEnvironment(baseUrlDefine);
    const rawTimeout = String.fromEnvironment(
      timeoutDefine,
      defaultValue: '$defaultTimeoutSeconds',
    );

    return ApiConfig.fromValues(
      baseUrl: rawBaseUrl,
      timeoutInSeconds: rawTimeout,
    );
  }

  factory ApiConfig.fromValues({
    required String baseUrl,
    String timeoutInSeconds = '$defaultTimeoutSeconds',
  }) {
    return ApiConfig._(
      baseUri: _parseBaseUri(baseUrl),
      timeout: Duration(seconds: _parseTimeout(timeoutInSeconds)),
    );
  }

  String get baseUrl => baseUri.toString();

  Duration get requestTimeout => timeout;

  int get timeoutInSeconds => timeout.inSeconds;

  Uri resolve(
    String path, {
    Map<String, String>? queryParameters,
  }) {
    if (path.trim().isEmpty) {
      throw ArgumentError.value(path, 'path', 'La ruta no puede estar vacía.');
    }

    final relativeUri = Uri.parse(path);
    if (relativeUri.hasScheme ||
        relativeUri.hasAuthority ||
        relativeUri.hasFragment) {
      throw ArgumentError.value(
        path,
        'path',
        'La ruta debe ser relativa y no puede contener un fragmento.',
      );
    }

    final baseSegments = baseUri.pathSegments
        .where((segment) => segment.isNotEmpty)
        .toList(growable: false);
    final relativeSegments = relativeUri.pathSegments
        .where((segment) => segment.isNotEmpty)
        .toList(growable: false);

    return baseUri.replace(
      pathSegments: <String>[...baseSegments, ...relativeSegments],
      queryParameters: queryParameters,
    );
  }

  static Uri _parseBaseUri(String rawValue) {
    final normalized = rawValue.trim();
    if (normalized.isEmpty) {
      throw const FormatException(
        'API_BASE_URL no está configurada. Defínela con --dart-define.',
      );
    }

    final uri = Uri.tryParse(normalized);
    if (uri == null || !uri.isAbsolute || uri.host.trim().isEmpty) {
      throw const FormatException(
        'API_BASE_URL debe ser una URI absoluta con un host válido.',
      );
    }
    if (uri.scheme.toLowerCase() != 'https') {
      throw const FormatException(
        'API_BASE_URL debe utilizar HTTPS para proteger los pedidos.',
      );
    }
    if (uri.userInfo.isNotEmpty) {
      throw const FormatException(
        'API_BASE_URL no puede incluir credenciales embebidas.',
      );
    }
    if (uri.hasQuery || uri.hasFragment) {
      throw const FormatException(
        'API_BASE_URL no puede incluir parámetros de consulta ni fragmentos.',
      );
    }

    return uri;
  }

  static int _parseTimeout(String rawValue) {
    final normalized = rawValue.trim();
    final seconds = int.tryParse(normalized);

    if (seconds == null) {
      throw const FormatException(
        'API_TIMEOUT_SECONDS debe ser un número entero de segundos.',
      );
    }
    if (seconds < minimumTimeoutSeconds ||
        seconds > maximumTimeoutSeconds) {
      throw FormatException(
        'API_TIMEOUT_SECONDS debe estar entre $minimumTimeoutSeconds y '
        '$maximumTimeoutSeconds segundos.',
      );
    }

    return seconds;
  }

  @override
  String toString() {
    return 'ApiConfig(baseUri: $baseUri, timeout: ${timeout.inSeconds}s)';
  }
}

// === ARCHIVO: client/lib/src/domain/order.dart ===
class OrderItem {
  final String productId;
  final int quantity;
  final double unitPrice;

  const OrderItem({
    required this.productId,
    required this.quantity,
    required this.unitPrice,
  });

  factory OrderItem.fromJson(Map<String, Object?> json) {
    return OrderItem(
      productId: _requiredString(json, 'productId'),
      quantity: _requiredInt(json, 'quantity'),
      unitPrice: _requiredDouble(json, 'unitPrice'),
    );
  }

  Map<String, Object?> toJson() {
    return <String, Object?>{
      'productId': productId,
      'quantity': quantity,
      'unitPrice': unitPrice,
    };
  }

  List<String> validate() {
    final errors = <String>[];

    if (productId.trim().isEmpty) {
      errors.add('productId no puede estar vacío.');
    }
    if (quantity <= 0) {
      errors.add('quantity debe ser mayor que cero.');
    }
    if (!unitPrice.isFinite || unitPrice < 0) {
      errors.add('unitPrice debe ser un importe finito no negativo.');
    }

    return errors;
  }

  OrderItem copyWith({
    String? productId,
    int? quantity,
    double? unitPrice,
  }) {
    return OrderItem(
      productId: productId ?? this.productId,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is OrderItem &&
            other.productId == productId &&
            other.quantity == quantity &&
            other.unitPrice == unitPrice;
  }

  @override
  int get hashCode => Object.hash(productId, quantity, unitPrice);

  @override
  String toString() {
    return 'OrderItem(productId: $productId, quantity: $quantity, '
        'unitPrice: $unitPrice)';
  }
}

class Order {
  final String orderId;
  final String customerId;
  final String status;
  final List<OrderItem> items;
  final double totalAmount;
  final String currency;
  final DateTime createdAt;
  final DateTime updatedAt;

  Order({
    required this.orderId,
    required this.customerId,
    required this.status,
    required List<OrderItem> items,
    required this.totalAmount,
    required this.currency,
    required DateTime createdAt,
    required DateTime updatedAt,
  })  : items = List<OrderItem>.unmodifiable(items),
        createdAt = createdAt.toUtc(),
        updatedAt = updatedAt.toUtc();

  factory Order.fromJson(Map<String, Object?> json) {
    final rawItems = json['items'];
    if (rawItems is! List) {
      throw const FormatException(
        'El campo "items" debe ser una lista de artículos.',
      );
    }

    final items = <OrderItem>[];
    for (var index = 0; index < rawItems.length; index++) {
      final itemJson = _requiredMap(rawItems[index], 'items[$index]');
      items.add(OrderItem.fromJson(itemJson));
    }

    return Order(
      orderId: _requiredString(json, 'orderId'),
      customerId: _requiredString(json, 'customerId'),
      status: _requiredString(json, 'status'),
      items: items,
      totalAmount: _requiredDouble(json, 'totalAmount'),
      currency: _requiredString(json, 'currency'),
      createdAt: _requiredUtcDate(json, 'createdAt'),
      updatedAt: _requiredUtcDate(json, 'updatedAt'),
    );
  }

  Map<String, Object?> toJson() {
    return <String, Object?>{
      'orderId': orderId,
      'customerId': customerId,
      'status': status,
      'items': items
          .map((item) => item.toJson())
          .toList(growable: false),
      'totalAmount': totalAmount,
      'currency': currency,
      'createdAt': createdAt.toUtc().toIso8601String(),
      'updatedAt': updatedAt.toUtc().toIso8601String(),
    };
  }

  List<String> validate() {
    final errors = <String>[];

    if (orderId.trim().isEmpty) {
      errors.add('orderId no puede estar vacío.');
    }
    if (customerId.trim().isEmpty) {
      errors.add('customerId no puede estar vacío.');
    }
    if (status.trim().isEmpty) {
      errors.add('status no puede estar vacío.');
    }
    if (currency.trim().isEmpty) {
      errors.add('currency no puede estar vacío.');
    }
    if (!totalAmount.isFinite || totalAmount < 0) {
      errors.add('totalAmount debe ser un importe finito no negativo.');
    }

    for (var index = 0; index < items.length; index++) {
      final itemErrors = items[index].validate();
      errors.addAll(
        itemErrors.map((error) => 'items[$index]: $error'),
      );
    }

    return errors;
  }

  Order copyWith({
    String? orderId,
    String? customerId,
    String? status,
    List<OrderItem>? items,
    double? totalAmount,
    String? currency,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Order(
      orderId: orderId ?? this.orderId,
      customerId: customerId ?? this.customerId,
      status: status ?? this.status,
      items: items ?? this.items,
      totalAmount: totalAmount ?? this.totalAmount,
      currency: currency ?? this.currency,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is Order &&
            other.orderId == orderId &&
            other.customerId == customerId &&
            other.status == status &&
            _sameItems(other.items, items) &&
            other.totalAmount == totalAmount &&
            other.currency == currency &&
            other.createdAt == createdAt &&
            other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return Object.hash(
      orderId,
      customerId,
      status,
      Object.hashAll(items),
      totalAmount,
      currency,
      createdAt,
      updatedAt,
    );
  }

  @override
  String toString() {
    return 'Order(orderId: $orderId, customerId: $customerId, '
        'status: $status, items: ${items.length}, '
        'totalAmount: $totalAmount, currency: $currency)';
  }
}

String _requiredString(Map<String, Object?> json, String field) {
  final value = json[field];
  if (value is! String || value.trim().isEmpty) {
    throw FormatException('El campo "$field" debe ser un texto no vacío.');
  }
  return value;
}

int _requiredInt(Map<String, Object?> json, String field) {
  final value = json[field];
  if (value is int) {
    return value;
  }
  if (value is num && value.isFinite && value == value.round()) {
    return value.toInt();
  }
  throw FormatException('El campo "$field" debe ser un número entero.');
}

double _requiredDouble(Map<String, Object?> json, String field) {
  final value = json[field];
  if (value is num && value.isFinite) {
    return value.toDouble();
  }
  throw FormatException('El campo "$field" debe ser un número finito.');
}

DateTime _requiredUtcDate(Map<String, Object?> json, String field) {
  final value = json[field];

  if (value is DateTime) {
    return value.toUtc();
  }
  if (value is String) {
    final parsed = DateTime.tryParse(value);
    if (parsed != null) {
      return parsed.toUtc();
    }
  }

  throw FormatException(
    'El campo "$field" debe ser una fecha ISO-8601 válida.',
  );
}

Map<String, Object?> _requiredMap(Object? value, String field) {
  if (value is Map<String, Object?>) {
    return value;
  }
  if (value is Map) {
    try {
      return Map<String, Object?>.from(value);
    } on Object {
      throw FormatException('El campo "$field" contiene claves inválidas.');
    }
  }
  throw FormatException('El campo "$field" debe ser un objeto JSON.');
}

bool _sameItems(List<OrderItem> left, List<OrderItem> right) {
  if (identical(left, right)) {
    return true;
  }
  if (left.length != right.length) {
    return false;
  }

  for (var index = 0; index < left.length; index++) {
    if (left[index] != right[index]) {
      return false;
    }
  }
  return true;
}

// === ARCHIVO: client/lib/src/domain/create_order_input.dart ===
import 'order.dart';

class CreateOrderInput {
  final String customerId;
  final List<OrderItem> items;
  final String currency;

  CreateOrderInput({
    required this.customerId,
    required List<OrderItem> items,
    required this.currency,
  }) : items = List<OrderItem>.unmodifiable(items);

  bool get isValid => validate().isEmpty;

  List<String> validate() {
    final errors = <String>[];
    final normalizedCurrency = currency.trim();

    if (customerId.trim().isEmpty) {
      errors.add('customerId es obligatorio.');
    }
    if (items.isEmpty) {
      errors.add('El pedido debe contener al menos un artículo.');
    }
    if (!RegExp(r'^[A-Za-z]{3}$').hasMatch(normalizedCurrency)) {
      errors.add('currency debe ser un código ISO de tres letras.');
    }

    for (var index = 0; index < items.length; index++) {
      final itemErrors = items[index].validate();
      errors.addAll(
        itemErrors.map((error) => 'items[$index]: $error'),
      );
    }

    return errors;
  }

  Map<String, Object?> toJson() {
    final errors = validate();
    if (errors.isNotEmpty) {
      throw FormatException(
        'La entrada de creación no es válida: ${errors.join(' ')}',
      );
    }

    return <String, Object?>{
      'customerId': customerId.trim(),
      'items': items
          .map((item) => item.toJson())
          .toList(growable: false),
      'currency': currency.trim().toUpperCase(),
    };
  }

  CreateOrderInput copyWith({
    String? customerId,
    List<OrderItem>? items,
    String? currency,
  }) {
    return CreateOrderInput(
      customerId: customerId ?? this.customerId,
      items: items ?? this.items,
      currency: currency ?? this.currency,
    );
  }

  @override
  String toString() {
    return 'CreateOrderInput(customerId: $customerId, '
        'items: ${items.length}, currency: $currency)';
  }
}

// === ARCHIVO: client/lib/src/domain/update_order_input.dart ===
import 'order.dart';

class UpdateOrderInput {
  final String? status;
  final List<OrderItem>? items;

  UpdateOrderInput({
    this.status,
    List<OrderItem>? items,
  }) : items = items == null
            ? null
            : List<OrderItem>.unmodifiable(items);

  bool get hasChanges => status != null || items != null;

  bool get isValid => validate().isEmpty;

  List<String> validate() {
    final errors = <String>[];

    if (!hasChanges) {
      errors.add('Debes indicar status o items para actualizar el pedido.');
    }

    final requestedStatus = status;
    if (requestedStatus != null && requestedStatus.trim().isEmpty) {
      errors.add('status no puede ser una cadena vacía.');
    }

    final requestedItems = items;
    if (requestedItems != null) {
      for (var index = 0; index < requestedItems.length; index++) {
        final itemErrors = requestedItems[index].validate();
        errors.addAll(
          itemErrors.map((error) => 'items[$index]: $error'),
        );
      }
    }

    return errors;
  }

  Map<String, Object?> toJson() {
    final errors = validate();
    if (errors.isNotEmpty) {
      throw FormatException(
        'La entrada de actualización no es válida: ${errors.join(' ')}',
      );
    }

    final body = <String, Object?>{};
    final requestedStatus = status;
    final requestedItems = items;

    if (requestedStatus != null) {
      body['status'] = requestedStatus.trim();
    }
    if (requestedItems != null) {
      body['items'] = requestedItems
          .map((item) => item.toJson())
          .toList(growable: false);
    }

    return body;
  }

  UpdateOrderInput copyWith({
    String? status,
    List<OrderItem>? items,
  }) {
    return UpdateOrderInput(
      status: status ?? this.status,
      items: items ?? this.items,
    );
  }

  @override
  String toString() {
    return 'UpdateOrderInput(status: $status, '
        'items: ${items == null ? null : items!.length})';
  }
}

// === ARCHIVO: client/lib/src/domain/delete_order_result.dart ===
class DeleteOrderResult {
  final String orderId;
  final bool deleted;

  const DeleteOrderResult({
    required this.orderId,
    required this.deleted,
  });

  factory DeleteOrderResult.fromJson(Map<String, Object?> json) {
    final rawOrderId = json['orderId'];
    final rawDeleted = json['deleted'];

    if (rawOrderId is! String || rawOrderId.trim().isEmpty) {
      throw const FormatException(
        'La respuesta de eliminación no contiene un orderId válido.',
      );
    }
    if (rawDeleted is! bool) {
      throw const FormatException(
        'La respuesta de eliminación no contiene un indicador deleted válido.',
      );
    }

    return DeleteOrderResult(
      orderId: rawOrderId,
      deleted: rawDeleted,
    );
  }

  Map<String, Object?> toJson() {
    return <String, Object?>{
      'orderId': orderId,
      'deleted': deleted,
    };
  }

  DeleteOrderResult copyWith({
    String? orderId,
    bool? deleted,
  }) {
    return DeleteOrderResult(
      orderId: orderId ?? this.orderId,
      deleted: deleted ?? this.deleted,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is DeleteOrderResult &&
            other.orderId == orderId &&
            other.deleted == deleted;
  }

  @override
  int get hashCode => Object.hash(orderId, deleted);

  @override
  String toString() {
    return 'DeleteOrderResult(orderId: $orderId, deleted: $deleted)';
  }
}

// === ARCHIVO: client/lib/src/domain/api_error.dart ===
class ApiError implements Exception {
  final String code;
  final String message;
  final String? requestId;

  const ApiError({
    required this.code,
    required this.message,
    this.requestId,
  });

  factory ApiError.fromJson(Map<String, Object?> json) {
    final rawCode = json['code'];
    final rawMessage = json['message'];
    final rawRequestId = json['requestId'];

    if (rawCode is! String || rawCode.trim().isEmpty) {
      throw const FormatException(
        'El error de la API no contiene un código válido.',
      );
    }
    if (rawMessage is! String || rawMessage.trim().isEmpty) {
      throw const FormatException(
        'El error de la API no contiene un mensaje válido.',
      );
    }
    if (rawRequestId != null && rawRequestId is! String) {
      throw const FormatException(
        'El identificador requestId del error debe ser texto.',
      );
    }

    return ApiError(
      code: rawCode,
      message: rawMessage,
      requestId: rawRequestId as String?,
    );
  }

  Map<String, Object?> toJson() {
    final body = <String, Object?>{
      'code': code,
      'message': message,
    };

    final currentRequestId = requestId;
    if (currentRequestId != null) {
      body['requestId'] = currentRequestId;
    }

    return body;
  }

  bool get hasRequestId {
    final currentRequestId = requestId;
    return currentRequestId != null && currentRequestId.trim().isNotEmpty;
  }

  ApiError copyWith({
    String? code,
    String? message,
    String? requestId,
  }) {
    return ApiError(
      code: code ?? this.code,
      message: message ?? this.message,
      requestId: requestId ?? this.requestId,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is ApiError &&
            other.code == code &&
            other.message == message &&
            other.requestId == requestId;
  }

  @override
  int get hashCode => Object.hash(code, message, requestId);

  @override
  String toString() {
    final requestDescription = hasRequestId ? ', requestId: $requestId' : '';
    return 'ApiError(code: $code, message: $message$requestDescription)';
  }
}

// === ARCHIVO: client/lib/src/data/http_orders_gateway.dart ===
// TODO(reto): archivo stubbeado; implementa los cuerpos.
import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' show ClientException;

import '../domain/api_error.dart';
import '../domain/create_order_input.dart';
import '../domain/delete_order_result.dart';
import '../domain/order.dart';
import '../domain/orders_failure.dart';
import '../domain/orders_gateway.dart';
import '../domain/update_order_input.dart';
import 'api_client.dart';

/// Adaptador saliente que implementa [OrdersGateway] sobre la API HTTP.
///
/// Toda la traducción entre HTTP y el dominio ocurre aquí: los widgets y el
/// controlador solo observan [OrdersFailure], nunca excepciones del transporte.
class HttpOrdersGateway implements OrdersGateway {
  HttpOrdersGateway(this._apiClient);

  final ApiClient _apiClient;

  static const String _ordersPath = '/orders';

  @override
  Future<List<Order>> listOrders() async {
    throw UnimplementedError('TODO(reto): listOrders');
  }

  @override
  Future<Order> createOrder(CreateOrderInput input) async {
    throw UnimplementedError('TODO(reto): createOrder');
  }

  @override
  Future<Order> getOrder(String orderId) async {
    throw UnimplementedError('TODO(reto): getOrder');
  }

  @override
  Future<Order> updateOrder(String orderId, UpdateOrderInput input) async {
    throw UnimplementedError('TODO(reto): updateOrder');
  }

  @override
  Future<DeleteOrderResult> deleteOrder(String orderId) async {
    throw UnimplementedError('TODO(reto): deleteOrder');
  }

  Future<ApiResponse> _send(Future<ApiResponse> Function() request) async {
    throw UnimplementedError('TODO(reto): _send');
  }

  String _orderPath(String orderId) {
    throw UnimplementedError('TODO(reto): _orderPath');
  }

  void _ensureValid(List<String> errors, String context) {
    throw UnimplementedError('TODO(reto): _ensureValid');
  }

  void _throwIfFailed(
    ApiResponse response, {
    Set<int> acceptedStatusCodes = const <int>{200},
  }) {
    throw UnimplementedError('TODO(reto): anonymous');
  }

  ApiError? _tryReadApiError(String body) {
    throw UnimplementedError('TODO(reto): _tryReadApiError');
  }

  Object? _decodeBody(String body) {
    throw UnimplementedError('TODO(reto): _decodeBody');
  }

  List<Order> _parseOrderList(Object? payload) {
    throw UnimplementedError('TODO(reto): _parseOrderList');
  }

  Order _parseOrder(Object? payload) {
    throw UnimplementedError('TODO(reto): _parseOrder');
  }

  Map<String, Object?> _asMap(Object? value) {
    throw UnimplementedError('TODO(reto): _asMap');
  }

  Never _invalidResponse(String message, [Object? cause]) {
    throw UnimplementedError('TODO(reto): _invalidResponse');
  }
}

// === ARCHIVO: client/test/acceptance/f4_test.dart ===
import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

import '../../lib/src/data/api_client.dart';
import '../../lib/src/data/http_orders_gateway.dart';
import '../../lib/src/domain/create_order_input.dart';
import '../../lib/src/domain/order.dart';
import '../../lib/src/domain/orders_failure.dart';

typedef _RequestHandler = Future<ApiResponse> Function(
  String method,
  String path,
  Map<String, Object?>? body,
);

/// Doble de [ApiClient]: no abre sockets ni conoce la configuración real.
class _FakeApiClient implements ApiClient {
  _FakeApiClient(this._handler);

  final _RequestHandler _handler;

  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (!invocation.isMethod) {
      return super.noSuchMethod(invocation);
    }

    final arguments = invocation.positionalArguments;
    final path = arguments.isEmpty ? '' : arguments.first as String;

    switch (invocation.memberName) {
      case #get:
        return _handler('GET', path, null);
      case #post:
        return _handler('POST', path, _requestBody(invocation));
      case #put:
        return _handler('PUT', path, _requestBody(invocation));
      case #patch:
        return _handler('PATCH', path, _requestBody(invocation));
      case #delete:
        return _handler('DELETE', path, null);
    }

    return super.noSuchMethod(invocation);
  }

  static Map<String, Object?>? _requestBody(Invocation invocation) {
    if (invocation.positionalArguments.length > 1) {
      return invocation.positionalArguments[1] as Map<String, Object?>?;
    }
    return invocation.namedArguments[#body] as Map<String, Object?>?;
  }
}

class _FakeApiResponse implements ApiResponse {
  _FakeApiResponse(this.statusCode, this.body);

  final int statusCode;
  final String body;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

ApiResponse _jsonResponse(int statusCode, Object? payload) {
  return _FakeApiResponse(
    statusCode,
    payload == null ? '' : jsonEncode(payload),
  );
}

Map<String, Object?> _orderJson({
  String orderId = 'order-1',
  String customerId = 'customer-1',
  String status = 'PENDING',
}) {
  return <String, Object?>{
    'orderId': orderId,
    'customerId': customerId,
    'status': status,
    'items': <Object?>[
      <String, Object?>{
        'productId': 'sku-1',
        'quantity': 2,
        'unitPrice': 12.5,
      },
    ],
    'totalAmount': 25.0,
    'currency': 'USD',
    'createdAt': '2024-05-01T10:15:00Z',
    'updatedAt': '2024-05-01T10:20:00Z',
  };
}

CreateOrderInput _validInput() {
  return CreateOrderInput(
    customerId: 'customer-1',
    currency: 'USD',
    items: <OrderItem>[
      const OrderItem(productId: 'sku-1', quantity: 2, unitPrice: 12.5),
    ],
  );
}

Future<OrdersFailure> _captureFailure(Future<void> Function() action) async {
  try {
    await action();
  } on OrdersFailure catch (failure) {
    return failure;
  }
  throw StateError(
    'Se esperaba un OrdersFailure y la operación terminó sin error.',
  );
}

String _messageOf(OrdersFailure failure) {
  try {
    final dynamic message = (failure as dynamic).message;
    if (message is String && message.trim().isNotEmpty) {
      return message.toLowerCase();
    }
  } on Object {
    // Se usa la representación textual como respaldo.
  }
  return failure.toString().toLowerCase();
}

Object? _causeOf(OrdersFailure failure) {
  try {
    return (failure as dynamic).cause as Object?;
  } on Object {
    return null;
  }
}

void main() {
  group('HttpOrdersGateway', () {
    test('Consulta de pedidos exitosa', () async {
      String? requestedMethod;
      String? requestedPath;

      final gateway = HttpOrdersGateway(
        _FakeApiClient((method, path, body) async {
          requestedMethod = method;
          requestedPath = path;
          return _jsonResponse(
            200,
            <Object?>[
              _orderJson(),
              _orderJson(orderId: 'order-2', customerId: 'customer-2'),
            ],
          );
        }),
      );

      final orders = await gateway.listOrders();

      expect(requestedMethod, 'GET');
      expect(requestedPath, '/orders');
      expect(orders, hasLength(2));
      expect(orders.first.orderId, 'order-1');
      expect(orders.first.customerId, 'customer-1');
      expect(orders.first.status, 'PENDING');
      expect(orders.first.items.single.productId, 'sku-1');
      expect(orders.first.items.single.quantity, 2);
      expect(orders.first.items.single.unitPrice, 12.5);
      expect(orders.first.totalAmount, 25.0);
      expect(orders.first.currency, 'USD');
      expect(orders.first.createdAt.isUtc, isTrue);
      expect(orders.last.orderId, 'order-2');
    });

    test('Creación de pedido exitosa', () async {
      String? requestedMethod;
      String? requestedPath;
      Map<String, Object?>? sentBody;

      final gateway = HttpOrdersGateway(
        _FakeApiClient((method, path, body) async {
          requestedMethod = method;
          requestedPath = path;
          sentBody = body;
          return _jsonResponse(201, _orderJson());
        }),
      );

      final order = await gateway.createOrder(_validInput());

      expect(requestedMethod, 'POST');
      expect(requestedPath, '/orders');

      final body = sentBody!;
      expect(body['customerId'], 'customer-1');
      expect(body['currency'], 'USD');

      final items = body['items'] as List<Object?>;
      expect(items, hasLength(1));
      final item = items.single as Map<String, Object?>;
      expect(item['productId'], 'sku-1');
      expect(item['quantity'], 2);
      expect(item['unitPrice'], 12.5);

      expect(order.orderId, 'order-1');
      expect(order.totalAmount, 25.0);
    });

    test('Credenciales rechazadas se mapean', () async {
      final gateway = HttpOrdersGateway(
        _FakeApiClient((method, path, body) async {
          return _jsonResponse(
            401,
            <String, Object?>{
              'code': 'UNAUTHORIZED',
              'message': 'Token inválido o expirado.',
              'requestId': 'req-401',
            },
          );
        }),
      );

      final failure = await _captureFailure(gateway.listOrders);

      expect(failure, isA<OrdersFailure>());
      expect(_messageOf(failure), contains('autentic'));
      expect(
        failure.toString(),
        isNot(contains('ClientException')),
        reason: 'El fallo no debe filtrar excepciones crudas del transporte.',
      );
    });

    test('Indisponibilidad se mapea', () async {
      final timeoutGateway = HttpOrdersGateway(
        _FakeApiClient((method, path, body) async {
          throw TimeoutException(
            'La API no respondió.',
            const Duration(seconds: 5),
          );
        }),
      );

      final timeoutFailure = await _captureFailure(
        () => timeoutGateway.createOrder(_validInput()),
      );

      expect(timeoutFailure, isA<OrdersFailure>());
      expect(_causeOf(timeoutFailure), isA<TimeoutException>());

      final unavailableGateway = HttpOrdersGateway(
        _FakeApiClient((method, path, body) async {
          return _jsonResponse(
            503,
            <String, Object?>{
              'code': 'SERVICE_UNAVAILABLE',
              'message': 'Intenta nuevamente más tarde.',
              'requestId': 'req-503',
            },
          );
        }),
      );

      final unavailableFailure = await _captureFailure(
        () => unavailableGateway.createOrder(_validInput()),
      );

      expect(unavailableFailure, isA<OrdersFailure>());
      expect(_messageOf(unavailableFailure), contains('no disponible'));
      expect(_causeOf(unavailableFailure), isNotNull);
    });
  });
}

// === ARCHIVO: client/lib/src/domain/orders_failure.dart ===
sealed class OrdersFailure implements Exception {
  final String message;
  final String? code;
  final String? requestId;

  const OrdersFailure(
    this.message, {
    this.code,
    this.requestId,
  });

  @override
  String toString() {
    final metadata = <String>[
      if (code != null && code!.trim().isNotEmpty) 'code: $code',
      if (requestId != null && requestId!.trim().isNotEmpty)
        'requestId: $requestId',
    ];
    final suffix = metadata.isEmpty ? '' : ' (${metadata.join(', ')})';
    return '$runtimeType: $message$suffix';
  }
}

final class NetworkFailure extends OrdersFailure {
  final Object? cause;

  const NetworkFailure([
    String message = 'No fue posible conectar con el servicio de pedidos.',
    this.cause,
  ]) : super(message);
}

final class TimeoutFailure extends OrdersFailure {
  final Duration? timeout;

  const TimeoutFailure([
    String message = 'El servicio de pedidos tardó demasiado en responder.',
    this.timeout,
  ]) : super(message);
}

final class AuthenticationFailure extends OrdersFailure {
  const AuthenticationFailure([
    String message = 'La sesión no es válida o ha expirado.',
    String? code,
    String? requestId,
  ]) : super(message, code: code, requestId: requestId);
}

final class AuthorizationFailure extends OrdersFailure {
  const AuthorizationFailure([
    String message = 'No tienes permisos para realizar esta operación.',
    String? code,
    String? requestId,
  ]) : super(message, code: code, requestId: requestId);
}

final class ValidationFailure extends OrdersFailure {
  final List<String> _errors;
  final Map<String, List<String>> fieldErrors;

  const ValidationFailure([
    String message = 'La solicitud contiene datos que no son válidos.',
    List<String> errors = const <String>[],
  ])  : _errors = errors,
        fieldErrors = const <String, List<String>>{},
        super(message);

  const ValidationFailure.withDetails(
    String message, {
    List<String> errors = const <String>[],
    this.fieldErrors = const <String, List<String>>{},
    String? code,
    String? requestId,
  })  : _errors = errors,
        super(message, code: code, requestId: requestId);

  List<String> get errors => List<String>.unmodifiable(_errors);

  List<String> get details => errors;
}

final class NotFoundFailure extends OrdersFailure {
  final String? orderId;

  const NotFoundFailure([
    String message = 'El pedido solicitado no existe.',
    this.orderId,
  ]) : super(message);
}

final class ConflictFailure extends OrdersFailure {
  const ConflictFailure([
    String message =
        'La operación entra en conflicto con el estado actual del pedido.',
    String? code,
    String? requestId,
  ]) : super(message, code: code, requestId: requestId);
}

final class ServerFailure extends OrdersFailure {
  final int? statusCode;

  const ServerFailure([
    String message = 'El servicio de pedidos no está disponible.',
    this.statusCode,
    String? code,
    String? requestId,
  ]) : super(message, code: code, requestId: requestId);
}

typedef OrdersNetworkFailure = NetworkFailure;
typedef OrdersTimeoutFailure = TimeoutFailure;
typedef OrdersAuthenticationFailure = AuthenticationFailure;
typedef OrdersAuthorizationFailure = AuthorizationFailure;
typedef OrdersValidationFailure = ValidationFailure;
typedef OrdersNotFoundFailure = NotFoundFailure;
typedef OrdersConflictFailure = ConflictFailure;
typedef OrdersServerFailure = ServerFailure;
typedef OrderNotFoundFailure = NotFoundFailure;
typedef UnauthenticatedFailure = AuthenticationFailure;
typedef UnauthorizedFailure = AuthorizationFailure;
typedef ForbiddenFailure = AuthorizationFailure;
typedef RequestTimeoutFailure = TimeoutFailure;

// === ARCHIVO: client/lib/src/domain/orders_gateway.dart ===
import 'create_order_input.dart';
import 'delete_order_result.dart';
import 'order.dart';
import 'update_order_input.dart';

abstract interface class OrdersGateway {
  Future<List<Order>> listOrders();

  Future<Order> createOrder(CreateOrderInput input);

  Future<Order> getOrder(String orderId);

  Future<Order> updateOrder(String orderId, UpdateOrderInput input);

  Future<DeleteOrderResult> deleteOrder(String orderId);
}

// === ARCHIVO: client/lib/src/data/api_client.dart ===
import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/api_config.dart';

typedef BearerTokenProvider = FutureOr<String?> Function();

class ApiResponse {
  final int statusCode;
  final String body;
  final Map<String, String> headers;

  const ApiResponse({
    required this.statusCode,
    required this.body,
    this.headers = const <String, String>{},
  });

  bool get isSuccess => statusCode >= 200 && statusCode < 300;

  bool get isError => !isSuccess;

  bool get hasBody => body.trim().isNotEmpty;

  @override
  String toString() {
    return 'ApiResponse(statusCode: $statusCode, bodyLength: ${body.length})';
  }
}

class ApiClient {
  final ApiConfig _config;
  final BearerTokenProvider? _tokenProvider;
  final http.Client _httpClient;

  ApiClient({
    required ApiConfig config,
    BearerTokenProvider? tokenProvider,
    http.Client? httpClient,
    http.Client? client,
  })  : _config = config,
        _tokenProvider = tokenProvider,
        _httpClient = httpClient ?? client ?? http.Client();

  Future<ApiResponse> get(String path) {
    return _send('GET', path);
  }

  Future<ApiResponse> post(String path, {Object? body}) {
    return _send('POST', path, body: body);
  }

  Future<ApiResponse> put(String path, {Object? body}) {
    return _send('PUT', path, body: body);
  }

  Future<ApiResponse> delete(String path) {
    return _send('DELETE', path);
  }

  Future<ApiResponse> _send(
    String method,
    String path, {
    Object? body,
  }) async {
    final authorization = await _readAuthorization();
    final encodedBody = body == null ? null : _encodeBody(body);

    return _execute(
      method: method,
      uri: _resolve(path),
      encodedBody: encodedBody,
      authorization: authorization,
    ).timeout(_config.requestTimeout);
  }

  Future<ApiResponse> _execute({
    required String method,
    required Uri uri,
    required String? encodedBody,
    required String? authorization,
  }) async {
    final request = http.Request(method, uri);
    request.headers.addAll(<String, String>{
      'Accept': 'application/json',
      if (encodedBody != null) 'Content-Type': 'application/json',
      if (authorization != null) 'Authorization': authorization,
    });

    if (encodedBody != null) {
      request.bodyBytes = utf8.encode(encodedBody);
    }

    final streamedResponse = await _httpClient.send(request);
    final response = await http.Response.fromStream(streamedResponse);

    return ApiResponse(
      statusCode: response.statusCode,
      body: response.body,
      headers: response.headers,
    );
  }

  Future<String?> _readAuthorization() async {
    final provider = _tokenProvider;
    if (provider == null) {
      return null;
    }

    final token = await provider();
    if (token == null) {
      return null;
    }

    final normalized = token.trim();
    if (normalized.isEmpty) {
      return null;
    }

    final hasBearerPrefix = normalized.length >= 7 &&
        normalized.substring(0, 7).toLowerCase() == 'bearer ';
    return hasBearerPrefix ? normalized : 'Bearer $normalized';
  }

  Uri _resolve(String path) {
    final base = _config.baseUri;
    final basePath = base.path.endsWith('/') ? base.path : '${base.path}/';
    final trimmedPath = path.trim();
    final relativePath = trimmedPath.startsWith('/')
        ? trimmedPath.substring(1)
        : trimmedPath;
    final combinedPath = '$basePath$relativePath';

    return base.replace(path: combinedPath);
  }

  String _encodeBody(Object body) {
    if (body is String) {
      return body;
    }

    return jsonEncode(
      body,
      toEncodable: (value) {
        final dynamic jsonValue = (value as dynamic).toJson();
        return jsonValue as Object?;
      },
    );
  }
}
```
