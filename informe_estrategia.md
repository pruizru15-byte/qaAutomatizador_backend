# Informe Breve de Estrategia de Automatización

## Objetivo
El objetivo de este proyecto es validar la funcionalidad del módulo de Gestión de Usuarios en la API de ServeRest, asegurando la integridad de las operaciones CRUD y el cumplimiento de los contratos (schemas).

## Patrones y Herramientas Utilizadas
1. **Karate DSL**: Elegido por su simplicidad para pruebas de API, permitiendo combinar assertions potentes con sintaxis Gherkin legible.
2. **Java Faker**: Utilizado como generador de datos dinámicos. Esto evita la dependencia de datos estáticos y previene fallos por colisión de IDs o emails en ejecuciones paralelas o repetitivas.
3. **Validación de Esquemas (Schema Validation)**: Se definieron esquemas JSON en el `Background` de los features para garantizar que la API cumpla con su contrato en cada respuesta, mejorando la detección de cambios destructivos en el backend.
4. **Clean Code en DSL**: Se organizaron los escenarios siguiendo el patrón BDD, separando claramente la preparación (`Given`), acción (`When`) y validación (`Then`).

## Cobertura de Pruebas
- **Listar Usuarios**: Validación de estructura de lista y tipo de campos.
- **Registrar Usuario**: Flujo exitoso y manejo de error por email duplicado.
- **Buscar por ID**: Flujo exitoso y manejo de error por ID inválido/inexistente.
- **Actualizar Usuario**: Modificación de datos y verificación de persistencia.
- **Eliminar Usuario**: Borrado físico y validación de desaparición del recurso.
