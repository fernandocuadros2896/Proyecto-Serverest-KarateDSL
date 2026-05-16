# Reto de Automatización Back - ServeRest

## Descripción
Suite de pruebas automatizadas para la API de Usuarios de ServeRest usando Karate DSL.

## Tecnologías
- Java 17
- Maven
- Karate DSL 1.5.0
- JUnit 5
- IntelliJ IDEA
- Git/GitHub
## Endpoints cubiertos
- GET /usuarios
- POST /usuarios
- GET /usuarios/{_id}
- PUT /usuarios/{_id}
- DELETE /usuarios/{_id}

## Casos cubiertos
- Listado de usuarios
- Registro de usuario válido
- Registro con email duplicado
- Búsqueda por ID existente
- Búsqueda por ID inexistente
- Actualización de usuario existente
- Actualización de usuario inexistente
- Eliminación de usuario existente
- Eliminación de usuario con carrito

## Estrategia
La suite fue organizada por endpoint y operación CRUD.

Se implementaron escenarios positivos y negativos, validando:
- Status code
- Body response
- Tipos de datos
- Esquema JSON
- Reglas de negocio

También se utilizó un helper JavaScript para generar datos dinámicos y evitar colisiones de email.

## Ejecución
Se implementaron distintos runners para:

- Ejecución completa de la suite
- Ejecución por módulo
- Debug y ejecución por tags
- Ejecución paralela de escenarios
```bash
mvn clean test