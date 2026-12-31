# Rúbrica de Evaluación — Semana 07

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Condición para evaluar:** la entrega incluye `USO-IA.md` completo, según la
> [política de uso de IA](../../docs/uso-de-ia.md). Si falta, se devuelve sin nota y se puede corregir una vez. Ocultar
> el uso de IA se trata como plagio. Declararlo no baja la nota.
<!-- uso-ia:fin -->

## Distribución de Puntaje

| Tipo de Evidencia    | Peso | Instrumento             |
| -------------------- | ---- | ------------------------ |
| Conocimiento 🧠      | 30%  | Cuestionario teórico     |
| Desempeño 💪         | 40%  | Ejercicios en clase      |
| Producto 📦          | 30%  | Proyecto entregable      |

**Mínimo aprobatorio**: 70% en cada tipo de evidencia.

## 🧠 Conocimiento (30%)

Cuestionario teórico sobre los 6 temas de `1-teoria/`:

| Criterio | Puntos |
|---|---|
| `on` específico antes de `catch` genérico, `finally` y `rethrow` | 15 |
| Diferencia entre `Exception` y `Error`, y por qué no capturar `Error` | 15 |
| Qué resuelve `Result<T>` frente a lanzar una excepción | 20 |
| Cuándo se ejecuta un `assert` y por qué no valida datos externos | 15 |
| Cuándo usar `map` y cuándo `then`, y cuándo reunir todos los errores | 15 |
| Cómo leer un stack trace y traducir una excepción sin perder la causa | 20 |

## 💪 Desempeño (40%)

| Ejercicio | Puntos | Criterio |
|---|---|---|
| Ejercicio 01 (try/catch y excepciones personalizadas) | 25 | Todos los pasos descomentados, `dart run main.dart` imprime las 9 líneas esperadas sin error de `dart analyze` |
| Ejercicio 02 (patrón Result y assert) | 25 | Los 4 pasos descomentados, `dart run --enable-asserts main.dart` imprime las 7 líneas esperadas sin error de `dart analyze` |
| Ejercicio 03 (componer results) | 25 | Todos los pasos completos, imprime las 10 líneas esperadas sin error de `dart analyze` |
| Ejercicio 04 (traducir excepciones) | 25 | Todos los pasos completos, imprime las 11 líneas esperadas sin error de `dart analyze` |

## 📦 Producto (30%)

Proyecto **Validador con Result y Excepciones Personalizadas**, adaptado al dominio asignado:

| Criterio | Puntos |
|---|---|
| `assert` en `Item` y excepciones con contexto y `toString()` legible | 15 |
| `Result.then` y `findById` | 15 |
| `ItemValidator` reúne todos los errores e incluye una regla propia del dominio | 20 |
| `parseLine` traduce los fallos con causa y stack trace, y `tryParseLine` los convierte en `Err` | 20 |
| `importLines` encadena con `then`, usa `switch` exhaustivo y no se detiene ante un dato malo | 15 |
| `dart analyze` sin errores y `dart test` en verde con los tests originales | 15 |

### Criterios transversales

- ✅ Implementación coherente con el dominio asignado
- ✅ Sin copia de implementaciones de otros aprendices
- ✅ `dart analyze` sin errores
- ✅ Ningún import de `package:flutter/...`

## Escala de Calificación

| Rango | Nivel |
|---|---|
| 90-100% | Sobresaliente |
| 80-89% | Notable |
| 70-79% | Aprobado |
| < 70% | No aprobado (requiere recuperación) |

## Formato de Entrega

- Repositorio del estudiante, carpeta `week-07/` con la misma estructura de `3-proyecto/starter/`
- Commit final con mensaje `feat(week-07): complete validator with result and custom exceptions`
- Fecha límite: fin de la semana 7, antes de iniciar semana 8
