# AGENTS.md

Instrucciones para el agente de IA que abra este repositorio (Claude Code, Cursor, Codex, Copilot, Gemini). Se cargan solas: no hay que pegar nada en ningun chat.

## Que es este repositorio

Es el codigo base de un reto de aprendizaje de Pragma: **Despliegue de la API de la app de pedidos con Terraform**.

| | |
|---|---|
| Tema | Infraestructura como codigo para el backend de una app movil |
| Nivel | senior-l2 |
| Chapter | Móvil |
| Especialidad | Terraform (AWS) |
| Stack | HCL / Terraform con AWS Provider 5.x |
| Patron arquitectonico | Módulos Terraform por capacidad, composición por entorno, estado remoto y validaciones de plan sin despliegue |
| Tiempo estimado | 8 horas |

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

## Receta del stack

Esqueleto obligatorio:

- `main.tf con los recursos`
- `variables.tf con las variables (sin default)`
- `outputs.tf con los valores expuestos`
- `versions.tf con required_version y required_providers`
- `environments/dev/terraform.tfvars con los valores`
- `README.md con la topologia y como validar (init -backend=false, validate)`

Trampas conocidas:

- NUNCA incluyas `apply`, `destroy` ni `deploy` (terraform apply/destroy, cdk deploy/destroy, sam deploy, aws cloudformation deploy) en README, scripts ni instrucciones: el reto se valida y se revisa, no se despliega.
- Cero credenciales hardcodeadas: nada de claves `AKIA...`, `aws_secret_access_key` ni `secret_key` literales. La autenticacion la resuelve el entorno del candidato (perfil o variables de entorno), nunca el codigo.
- Sin backend remoto real: nada de `backend "s3"` con un bucket concreto. Usa estado local (`backend "local"`) o no declares backend; la verificacion corre con `init -backend=false`.
- `versions.tf` declara `required_version` como RANGO (`>= 1.5`) y `required_providers` con `source = "hashicorp/aws"` y `version = "~> 5.0"` (una version que exista); nunca versiones exactas.
- Las variables de `variables.tf` NO llevan `default`: todos los valores van en `environments/dev/terraform.tfvars`.
- Para leer recursos que ya existen usa data sources (`aws_kms_key`, `aws_iam_role`, `aws_dynamodb_table`...) por nombre o alias, nunca `terraform_remote_state`.
- El codigo tiene que pasar `terraform fmt -check`: indentacion de 2 espacios y `=` alineados dentro de cada bloque.

## Tu tarea

Dejar este proyecto en estado **verificable**: que el comando de verificacion corra sin errores. Escribi los archivos en disco, en este repositorio. No generes ZIPs ni archivos adjuntos.

En orden:

1. Segui el orden de arranque del mapa de componentes (infraestructura local primero) y corre `(cd infra && terraform init -backend=false && terraform -chdir=modules/environment init -backend=false && terraform -chdir=modules/identity init -backend=false && terraform -chdir=modules/orders_api init -backend=false && terraform -chdir=modules/orders_database init -backend=false && terraform validate && terraform -chdir=modules/environment validate && terraform -chdir=modules/identity validate && terraform -chdir=modules/orders_api validate && terraform -chdir=modules/orders_database validate) && (cd client && flutter pub get && flutter analyze)` desde la raiz: mira que falla.
2. Completa lo que falte de la lista de abajo: manifiesto de dependencias, punto de entrada, capa de interfaz y las capas del patron declarado.
3. Arregla SOLO los errores que impiden compilar o arrancar.
4. Volve a correr `(cd infra && terraform init -backend=false && terraform -chdir=modules/environment init -backend=false && terraform -chdir=modules/identity init -backend=false && terraform -chdir=modules/orders_api init -backend=false && terraform -chdir=modules/orders_database init -backend=false && terraform validate && terraform -chdir=modules/environment validate && terraform -chdir=modules/identity validate && terraform -chdir=modules/orders_api validate && terraform -chdir=modules/orders_database validate) && (cd client && flutter pub get && flutter analyze)` hasta que pase.
5. Pará ahí.

## Regla dura: las fases son trabajo del humano

**PROHIBIDO implementar los entregables de las fases.** El valor del reto esta en que la persona los resuelva. Tu trabajo es que tenga un proyecto que arranca; el hueco pedagogico se queda como esta.

No resuelvas nada de esto:

- **Fase 1 — Configuracion inicial de Terraform**: Archivo main.tf configurado con las variables de entorno y el provider.
- **Fase 2 — Aprovisionamiento de la base de datos**: Recurso aws_dynamodb_table.orders implementado como pieza de infraestructura, acompañado de su prueba de aceptación con proveedor simulado.
- **Fase 3 — Aprovisionamiento del servicio de autenticacion**: Recurso aws_cognito_user_pool.api_auth implementado como pieza de infraestructura, acompañado de su prueba de aceptación con proveedor simulado.
- **Fase 4 — Aprovisionamiento de la API**: Recurso aws_apigatewayv2_api.orders_api y adaptador HttpOrdersGateway, cada uno con sus pruebas de aceptación aisladas.

Distincion operativa:

- **Arreglar** (si): import faltante, tipo que no existe, dependencia sin declarar, error de sintaxis, archivo referenciado que no existe.
- **No tocar** (no): logica de negocio incompleta, validaciones ausentes, secretos hardcodeados, APIs deprecadas que funcionan, concurrencia insegura, patrones mejorables. Eso es lo que la persona tiene que encontrar.

## Superficie de practica (NO completes)

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs. No toques la logica que el reto pide completar.

- [ ] `infra/modules/environment/environment_guard.tf` — La pieza p1 (Validación de configuración e idempotencia de infraestructura, fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `infra/modules/orders_database/orders_table.tf` — La pieza p2 (Modelado de persistencia y validación de planes, fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `infra/modules/identity/cognito_user_pool.tf` — La pieza p3 (Configuración segura de identidad y reglas por entorno, fase f3) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `infra/modules/orders_api/apigateway_orders_api.tf` — La pieza p4 (Diseño de contratos HTTP y validación de exposición, fase f4) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `client/lib/src/data/http_orders_gateway.dart` — La pieza p5 (Integración HTTP en Flutter y mapeo de errores, fase f4) vive aqui: este archivo es su unico dueno (blueprint v2).

## Mapa de fases

La **Fase 0** es clonar el repositorio, instalar dependencias y correr las pruebas de aceptacion: todas fallan porque la logica de cada pieza esta pendiente.

| Fase | Pieza (skill) | Archivo:simbolo | Criterios | Prueba | Comando |
|------|---------------|-----------------|-----------|--------|---------|
| f1 — Configuracion inicial de Terraform | Validación de configuración e idempotencia de infraestructura | `infra/modules/environment/environment_guard.tf:terraform_data.environment_guard` | El archivo main.tf declara la versión de Terraform, el provider y las variables de entorno sin credenciales embebidas, y la configuración supera la validación estática.; Un entorno y una región válidos producen el marcador de entorno verificado.; Un entorno vacío o una región no admitida impiden generar el plan y muestran un error de validación. | `infra/tests/acceptance/f1.tftest.hcl` | `cd infra && terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f1.tftest.hcl` |
| f2 — Aprovisionamiento de la base de datos | Modelado de persistencia y validación de planes | `infra/modules/orders_database/orders_table.tf:aws_dynamodb_table.orders` | El plan contiene una tabla de pedidos bajo demanda con clave de partición order_id, cifrado y recuperación a un punto en el tiempo.; Los nombres vacíos o con caracteres inválidos se rechazan antes del aprovisionamiento.; En producción no se puede desactivar la protección contra borrado. | `infra/tests/acceptance/f2.tftest.hcl` | `cd infra && terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f3 — Aprovisionamiento del servicio de autenticacion | Configuración segura de identidad y reglas por entorno | `infra/modules/identity/cognito_user_pool.tf:aws_cognito_user_pool.api_auth` | El plan define un grupo de usuarios con inicio de sesión por correo y una política de contraseñas segura.; Las políticas de contraseña y recuperación inválidas se rechazan antes del aprovisionamiento.; Una configuración de producción sin MFA no supera la validación. | `infra/tests/acceptance/f3.tftest.hcl` | `cd infra && terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f3.tftest.hcl` |
| f4 — Aprovisionamiento de la API | Diseño de contratos HTTP y validación de exposición | `infra/modules/orders_api/apigateway_orders_api.tf:aws_apigatewayv2_api.orders_api` | El plan define una API HTTP con CORS limitado a los orígenes, métodos y cabeceras configurados.; Los nombres vacíos, orígenes mal formados y el comodín CORS en producción se rechazan.; El adaptador Flutter construye las peticiones de consulta y creación y deserializa respuestas exitosas.; Las respuestas 401 y los timeouts o errores 5xx se exponen como fallos de dominio diferenciados, sin filtrar excepciones de transporte. | `infra/tests/acceptance/f4.tftest.hcl` | `cd infra && terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f4.tftest.hcl` |
| f4 — Aprovisionamiento de la API | Integración HTTP en Flutter y mapeo de errores | `client/lib/src/data/http_orders_gateway.dart:HttpOrdersGateway` | El plan define una API HTTP con CORS limitado a los orígenes, métodos y cabeceras configurados.; Los nombres vacíos, orígenes mal formados y el comodín CORS en producción se rechazan.; El adaptador Flutter construye las peticiones de consulta y creación y deserializa respuestas exitosas.; Las respuestas 401 y los timeouts o errores 5xx se exponen como fallos de dominio diferenciados, sin filtrar excepciones de transporte. | `client/test/acceptance/f4_test.dart` | `cd client && flutter test test/acceptance/f4_test.dart` |

## Pruebas de aceptacion y ubicacion de la logica

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

La logica de cada pieza va en su archivo; no la muevas a otro.

## Lo que falta y tenes que completar

Referencias no verificadas para: .dart, .hcl. El analisis estatico no cubre esos lenguajes: que no se haya listado nada NO garantiza que no haya referencias colgando. Corre el comando de verificacion para encontrarlas.

### 1. Boilerplate del stack (1)

Sin esto el proyecto no compila ni arranca. **Es tu trabajo crearlo**, y no toca nada de lo pedagogico: es andamiaje del stack.

- [ ] **infra/README.md** — Sin README el candidato no sabe que recursos define el modulo ni como validarlo localmente.

### Presentes (33)

- `infra/environments/dev/terraform.tfvars`
- `infra/outputs.tf`
- `infra/main.tf`
- `infra/versions.tf`
- `infra/providers.tf`
- `infra/modules/environment/variables.tf`
- `infra/modules/orders_database/variables.tf`
- `infra/modules/identity/variables.tf`
- `infra/modules/orders_api/variables.tf`
- `infra/modules/environment/environment_guard.tf`
- `infra/modules/orders_database/orders_table.tf`
- `infra/modules/identity/cognito_user_pool.tf`
- `infra/modules/orders_api/apigateway_orders_api.tf`
- `infra/tests/acceptance/f1.tftest.hcl`
- `infra/tests/acceptance/f2.tftest.hcl`
- `infra/tests/acceptance/f3.tftest.hcl`
- `infra/tests/acceptance/f4.tftest.hcl`
- `infra/variables.tf`
- `client/android/app/src/main/AndroidManifest.xml`
- `client/lib/main.dart`
- `client/pubspec.yaml`
- `client/analysis_options.yaml`
- `client/lib/src/config/api_config.dart`
- `client/lib/src/domain/order.dart`
- `client/lib/src/domain/create_order_input.dart`
- `client/lib/src/domain/update_order_input.dart`
- `client/lib/src/domain/delete_order_result.dart`
- `client/lib/src/domain/api_error.dart`
- `client/lib/src/data/http_orders_gateway.dart`
- `client/test/acceptance/f4_test.dart`
- `client/lib/src/domain/orders_failure.dart`
- `client/lib/src/domain/orders_gateway.dart`
- `client/lib/src/data/api_client.dart`

### Capas del patron declarado

Son las capas que la propuesta arquitectonica plantea, marcadas segun existan hoy en el repo. Orientan donde poner el codigo nuevo; no son una condicion para compilar.

- `infra` (presente)
- `infra/modules/environment` (presente)
- `infra/modules/orders_database` (presente)
- `infra/modules/identity` (presente)
- `infra/modules/orders_api` (presente)
- `infra/environments` (presente)
- `client` (presente)
- `client/lib/src/config` (presente)
- `client/lib/src/domain` (presente)
- `client/lib/src/data` (presente)
- `client/lib/src/application` (ausente)
- `client/lib/src/presentation` (ausente)

## Verificacion

```bash
(cd infra && terraform init -backend=false && terraform -chdir=modules/environment init -backend=false && terraform -chdir=modules/identity init -backend=false && terraform -chdir=modules/orders_api init -backend=false && terraform -chdir=modules/orders_database init -backend=false && terraform validate && terraform -chdir=modules/environment validate && terraform -chdir=modules/identity validate && terraform -chdir=modules/orders_api validate && terraform -chdir=modules/orders_database validate) && (cd client && flutter pub get && flutter analyze)
```

El comando tiene que pasar SIN implementar los archivos de la superficie de practica: solo andamiaje.

Ese comando pasando es la definicion de "terminado" para vos.

## Convenciones que tenes que respetar

- Un solo ecosistema: no declares librerias de otro lenguaje ni mezcles gestores de paquetes.
- Toda libreria que uses tiene que estar declarada en el manifiesto de dependencias.
- Todo import declarado tiene que usarse; todo tipo usado tiene que existir o venir de una dependencia declarada.
- Cada componente vive en su carpeta: instala y compila dentro de ella, y no muevas archivos entre componentes.
- Respeta los contratos entre componentes (endpoints, topics) tal como estan declarados en el mapa de componentes.
- El patron es **Módulos Terraform por capacidad, composición por entorno, estado remoto y validaciones de plan sin despliegue**: los contratos (interfaces, puertos) los define la capa interna y los implementa la externa, nunca al revés.
- Los archivos que crees llevan implementacion real, no stubs: sin `TODO`, sin cuerpos vacios, sin `// getters y setters`.

## Contexto del candidato

Sirve para calibrar el nivel del codigo, no para resolver las fases.

- Perfil: Chapter Movil, Especialidad Desarrollador, Tecnología Flutter, Senior L2
- Brecha que el reto ataca: Aprovisionar infraestructura con Terraform para la app movil
- Mision: Desplegar la API de la app de pedidos

---

*Generado por Challenge Generator — Pragma. `README.md` tiene el enunciado completo del reto para la persona. `PROMPT_MEJORA.md` es la variante para pegar en un chat, si se prefiere ese flujo.*
