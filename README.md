# Automación de API ServeRest - Karate DSL

Este proyecto contiene una suite de pruebas automatizadas para la gestión de usuarios de la API [ServeRest](https://serverest.dev/).

## Requisitos
- **JDK 11** o superior.
- **Maven 3.6** o superior.

## Estructura del Proyecto
- `src/test/java/features`: Archivos `.feature` con los escenarios de prueba en Gherkin/Karate.
- `src/test/java/helpers`: Clases auxiliares en Java (Generación de datos con JavaFaker).
- `src/test/java/karate-config.js`: Configuración global de Karate (baseUrl).
- `src/test/java/TestRunner.java`: Clase Runner de JUnit 5 para ejecutar los tests.

## Configuración y Ejecución
1. Clonar el repositorio.
2. Abrir una terminal en la raíz del proyecto.
3. Ejecutar los tests con Maven:
   ```bash
   mvn test
   ```
4. Ver los reportes en:
   `target/karate-reports/karate-summary.html`

## Estrategia de Prueba
Se ha implementado una cobertura completa para el endpoint `/usuarios`:
- **Casos Positivos**: Registro, Listado, Búsqueda, Actualización y Eliminación.
- **Casos Negativos**: Email duplicado, campos obligatorios faltantes, IDs inexistentes.
- **Validación de Esquemas**: Se valida que cada respuesta JSON cumpla con la estructura esperada por la API.
- **Datos Aleatorios**: Se utiliza JavaFaker para asegurar que cada ejecución sea independiente y pruebe diferentes combinaciones de datos.
