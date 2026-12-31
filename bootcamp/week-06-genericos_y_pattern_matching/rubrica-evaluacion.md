# Rúbrica de Evaluación — Semana 06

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
| Qué resuelve un genérico frente a `dynamic`, y cuándo hace falta un bound (`T extends X`) | 20 |
| Record posicional frente a record con nombres, y por qué se comparan por valor | 15 |
| `switch` statement frente a `switch` expression, guardas `when` y exhaustividad | 20 |
| Qué garantiza `sealed` y en qué se diferencia de un `enum` | 20 |
| De dónde toma el tipo un dot shorthand y cuándo no se puede usar | 10 |
| Qué valida un patrón de mapa y qué valida la guarda | 15 |

## 💪 Desempeño (40%)

| Ejercicio | Puntos | Criterio |
|---|---|---|
| Ejercicio 01 (genéricos y records) | 25 | Los 4 pasos descomentados, `dart run main.dart` imprime las 5 líneas esperadas sin error de `dart analyze` |
| Ejercicio 02 (pattern matching y sealed classes) | 25 | Los 4 pasos descomentados, `dart run main.dart` imprime las 10 líneas esperadas. Explica por qué el `switch` sobre la jerarquía `sealed` no necesita rama `_` |
| Ejercicio 03 (dot shorthands) | 25 | Todos los pasos completos, imprime las 8 líneas esperadas sin error de `dart analyze` |
| Ejercicio 04 (patrones en mapas y bucles) | 25 | Todos los pasos completos, imprime las 7 líneas esperadas sin error de `dart analyze` |

## 📦 Producto (30%)

Proyecto **Repositorio Genérico con Resultados Sellados**, adaptado al dominio asignado:

| Criterio | Puntos |
|---|---|
| `Item.tryParse` con patrón de mapa y guarda, sin `as` ni `!` | 20 |
| `level` con patrones relacionales | 10 |
| `describeResult` con `switch` exhaustivo, sin `_` | 15 |
| `add` y `findResult` devuelven el caso correcto | 20 |
| `stats` con record nombrado y `groupBy` genérico | 20 |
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

- Repositorio del estudiante, carpeta `week-06/` con la misma estructura de `3-proyecto/starter/`
- Commit final con mensaje `feat(week-06): complete generic repository with sealed results`
- Fecha límite: fin de la semana 6, antes de iniciar semana 7
