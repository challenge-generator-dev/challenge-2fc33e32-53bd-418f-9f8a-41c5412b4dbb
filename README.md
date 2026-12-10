# Despliegue de la API de la app de pedidos con Terraform

Aprovisiona con Terraform los recursos que consume la aplicacion movil. La aplicacion movil, construida con Flutter, requiere una API backend para gestionar pedidos. Los recursos incluyen una base de datos, un servicio de autenticacion y la API misma. El dominio es una aplicacion de pedidos movil donde los usuarios pueden crear, leer, actualizar y eliminar pedidos. Los recursos deben ser aprovisionados de manera que la aplicacion movil pueda operar sin interrupciones.

## Informacion General

| Campo | Valor |
|-------|-------|
| **Tema** | Infraestructura como codigo para el backend de una app movil |
| **Nivel** | senior-l2 |
| **Tipo** | practical |
| **Tiempo estimado** | 8 horas |

## Fases del Reto

### Fase 0: Configuración del Proyecto

**Objetivo:** Tener el proyecto base del reto funcionando en tu máquina: clonar el repositorio, instalar las herramientas y verificar que compila y arranca antes de empezar a practicar.

**Tiempo estimado:** 15-30 minutos

**Instrucciones:**

- Instala las herramientas para ejecutar el proyecto: Flutter/Dart SDK · Terraform 1.5+.
- Clona el repositorio del reto (el enlace viene en la entrega del reto y en la sección "Repositorio del Proyecto" del PDF) y ábrelo en tu IDE.
- Instala las dependencias y compila ejecutando `(cd infra && terraform init -backend=false && terraform -chdir=modules/environment init -backend=false && terraform -chdir=modules/identity init -backend=false && terraform -chdir=modules/orders_api init -backend=false && terraform -chdir=modules/orders_database init -backend=false && terraform validate && terraform -chdir=modules/environment validate && terraform -chdir=modules/identity validate && terraform -chdir=modules/orders_api validate && terraform -chdir=modules/orders_database validate) && (cd client && flutter pub get && flutter analyze)` en la raíz del repositorio.
- Confirma que el comando termina sin errores: el proyecto arranca y sus pruebas corren.
- Ubica los archivos de práctica: son los que contienen `TODO(reto)` (búscalos en el repositorio). Lee el README.md y el AGENTS.md antes de empezar.

**Entregable:** El proyecto compila/arranca sin errores con `(cd infra && terraform init -backend=false && terraform -chdir=modules/environment init -backend=false && terraform -chdir=modules/identity init -backend=false && terraform -chdir=modules/orders_api init -backend=false && terraform -chdir=modules/orders_database init -backend=false && terraform validate && terraform -chdir=modules/environment validate && terraform -chdir=modules/identity validate && terraform -chdir=modules/orders_api validate && terraform -chdir=modules/orders_database validate) && (cd client && flutter pub get && flutter analyze)`.

<details>
<summary>Pistas de conocimiento</summary>

- Los archivos con `TODO(reto)` son el ejercicio: el resto del repositorio ya está resuelto y no hace falta tocarlo.
- Si el comando de verificación falla, revisa la versión de las herramientas instaladas antes de modificar código.
- AGENTS.md describe el reto, el comando de verificación y las reglas del repositorio.

</details>

### Fase 1: Configuracion inicial de Terraform

**Objetivo:** Configurar el entorno de Terraform para aprovisionar la infraestructura.

**Tiempo estimado:** 2 horas

**Instrucciones:**

- Define las variables de entorno necesarias para Terraform.
- Configura el provider de Terraform para interactuar con el servicio en la nube.
- Crea un archivo main.tf que incluya la configuracion inicial.

**Entregable:** Archivo main.tf configurado con las variables de entorno y el provider.

<details>
<summary>Pistas de conocimiento</summary>

- Terraform utiliza providers para interactuar con servicios en la nube.
- Las variables de entorno en Terraform permiten parametrizar la configuracion.

</details>

### Fase 2: Aprovisionamiento de la base de datos

**Objetivo:** Aprovisionar una base de datos para almacenar los pedidos.

**Tiempo estimado:** 2 horas

**Instrucciones:**

- Reformula el aprovisionamiento como la implementación de la pieza p2: el recurso debe ser el único responsable del esquema, las claves, el cifrado y la protección de la tabla.
- La prueba de aceptación debe cubrir una tabla válida, un prefijo vacío, un nombre inválido y la protección obligatoria en producción.
- Ejecuta las comprobaciones sobre el plan con un proveedor simulado; la fase no exige crear ni modificar una base de datos real.

**Entregable:** Recurso aws_dynamodb_table.orders implementado como pieza de infraestructura, acompañado de su prueba de aceptación con proveedor simulado.

<details>
<summary>Pistas de conocimiento</summary>

- Terraform permite definir recursos de infraestructura como codigo.
- Las propiedades de la base de datos deben ser especificadas segun las necesidades de la aplicacion.

</details>

### Fase 3: Aprovisionamiento del servicio de autenticacion

**Objetivo:** Aprovisionar un servicio de autenticacion para la API.

**Tiempo estimado:** 2 horas

**Instrucciones:**

- Reformula el aprovisionamiento como la implementación de la pieza p3, manteniendo en este recurso la identidad, las contraseñas, MFA y la recuperación de cuenta.
- La prueba de aceptación debe cubrir una configuración válida y los rechazos por contraseña débil, MFA desactivado en producción y recuperación sin un canal verificado.
- Evalúa el plan con un proveedor simulado y entradas inválidas; no se requiere crear un servicio de autenticación real.

**Entregable:** Recurso aws_cognito_user_pool.api_auth implementado como pieza de infraestructura, acompañado de su prueba de aceptación con proveedor simulado.

<details>
<summary>Pistas de conocimiento</summary>

- Terraform permite definir servicios de autenticacion como codigo.
- Las propiedades del servicio de autenticacion deben ser especificadas segun las necesidades de la aplicacion.

</details>

### Fase 4: Aprovisionamiento de la API

**Objetivo:** Aprovisionar la API para gestionar los pedidos.

**Tiempo estimado:** 2 horas

**Instrucciones:**

- Reformula el aprovisionamiento como la implementación de la pieza p4: la API debe declarar su protocolo y las reglas CORS sin delegar esa responsabilidad a otro recurso.
- Integra la práctica del componente chapter mediante p5, un adaptador de salida Flutter que consuma los endpoints de pedidos y traduzca errores de transporte a fallos de dominio.
- Prueba el recurso con proveedor simulado y el adaptador con un doble de ApiClient; cubre respuestas exitosas, credenciales rechazadas, indisponibilidad y configuraciones CORS inválidas sin desplegar servicios reales.

**Entregable:** Recurso aws_apigatewayv2_api.orders_api y adaptador HttpOrdersGateway, cada uno con sus pruebas de aceptación aisladas.

<details>
<summary>Pistas de conocimiento</summary>

- Terraform permite definir APIs como codigo.
- Las propiedades de la API deben ser especificadas segun las necesidades de la aplicacion.

</details>

## Dimensiones Evaluadas

- **queEs**: ¿Qué es Terraform y cómo se utiliza para aprovisionar infraestructura?
- **paraQueSirve**: ¿Para qué sirve aprovisionar infraestructura con Terraform en el contexto de una aplicacion movil?
- **comoSeUsa**: ¿Cómo se usa Terraform para definir y aprovisionar recursos de infraestructura?
- **erroresComunes**: ¿Cuáles son los errores comunes al aprovisionar infraestructura con Terraform y cómo se pueden evitar?
- **queDecisionesImplica**: ¿Qué decisiones implica el aprovisionamiento de infraestructura con Terraform en el contexto de una aplicacion movil?

## Criterios de Evaluacion

- Configuracion inicial de Terraform.
- Aprovisionamiento de la base de datos.
- Aprovisionamiento del servicio de autenticacion.
- Aprovisionamiento de la API.

## Mapa de fases

La **Fase 0** es clonar el repositorio, instalar dependencias y correr las pruebas de aceptacion: todas fallan porque la logica de cada pieza esta pendiente.

| Fase | Pieza (skill) | Archivo:simbolo | Criterios | Prueba | Comando |
|------|---------------|-----------------|-----------|--------|---------|
| f1 — Configuracion inicial de Terraform | Validación de configuración e idempotencia de infraestructura | `infra/modules/environment/environment_guard.tf:terraform_data.environment_guard` | El archivo main.tf declara la versión de Terraform, el provider y las variables de entorno sin credenciales embebidas, y la configuración supera la validación estática.; Un entorno y una región válidos producen el marcador de entorno verificado.; Un entorno vacío o una región no admitida impiden generar el plan y muestran un error de validación. | `infra/tests/acceptance/f1.tftest.hcl` | `cd infra && terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f1.tftest.hcl` |
| f2 — Aprovisionamiento de la base de datos | Modelado de persistencia y validación de planes | `infra/modules/orders_database/orders_table.tf:aws_dynamodb_table.orders` | El plan contiene una tabla de pedidos bajo demanda con clave de partición order_id, cifrado y recuperación a un punto en el tiempo.; Los nombres vacíos o con caracteres inválidos se rechazan antes del aprovisionamiento.; En producción no se puede desactivar la protección contra borrado. | `infra/tests/acceptance/f2.tftest.hcl` | `cd infra && terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f2.tftest.hcl` |
| f3 — Aprovisionamiento del servicio de autenticacion | Configuración segura de identidad y reglas por entorno | `infra/modules/identity/cognito_user_pool.tf:aws_cognito_user_pool.api_auth` | El plan define un grupo de usuarios con inicio de sesión por correo y una política de contraseñas segura.; Las políticas de contraseña y recuperación inválidas se rechazan antes del aprovisionamiento.; Una configuración de producción sin MFA no supera la validación. | `infra/tests/acceptance/f3.tftest.hcl` | `cd infra && terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f3.tftest.hcl` |
| f4 — Aprovisionamiento de la API | Diseño de contratos HTTP y validación de exposición | `infra/modules/orders_api/apigateway_orders_api.tf:aws_apigatewayv2_api.orders_api` | El plan define una API HTTP con CORS limitado a los orígenes, métodos y cabeceras configurados.; Los nombres vacíos, orígenes mal formados y el comodín CORS en producción se rechazan.; El adaptador Flutter construye las peticiones de consulta y creación y deserializa respuestas exitosas.; Las respuestas 401 y los timeouts o errores 5xx se exponen como fallos de dominio diferenciados, sin filtrar excepciones de transporte. | `infra/tests/acceptance/f4.tftest.hcl` | `cd infra && terraform test -test-directory=tests/acceptance -filter=tests/acceptance/f4.tftest.hcl` |
| f4 — Aprovisionamiento de la API | Integración HTTP en Flutter y mapeo de errores | `client/lib/src/data/http_orders_gateway.dart:HttpOrdersGateway` | El plan define una API HTTP con CORS limitado a los orígenes, métodos y cabeceras configurados.; Los nombres vacíos, orígenes mal formados y el comodín CORS en producción se rechazan.; El adaptador Flutter construye las peticiones de consulta y creación y deserializa respuestas exitosas.; Las respuestas 401 y los timeouts o errores 5xx se exponen como fallos de dominio diferenciados, sin filtrar excepciones de transporte. | `client/test/acceptance/f4_test.dart` | `cd client && flutter test test/acceptance/f4_test.dart` |

## Pruebas de aceptacion

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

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

## Verificacion

El proyecto esta listo para trabajar cuando este comando corre sin errores:

```bash
(cd infra && terraform init -backend=false && terraform -chdir=modules/environment init -backend=false && terraform -chdir=modules/identity init -backend=false && terraform -chdir=modules/orders_api init -backend=false && terraform -chdir=modules/orders_database init -backend=false && terraform validate && terraform -chdir=modules/environment validate && terraform -chdir=modules/identity validate && terraform -chdir=modules/orders_api validate && terraform -chdir=modules/orders_database validate) && (cd client && flutter pub get && flutter analyze)
```

---

*Reto generado automaticamente por Challenge Generator - Pragma*
