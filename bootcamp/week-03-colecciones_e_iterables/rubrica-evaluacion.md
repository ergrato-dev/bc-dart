# Rúbrica de Evaluación — Semana 03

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
| Diferencia entre `List` (duplicados, acceso por índice) y `Set` (unicidad) | 15 |
| Por qué `map['clave']` siempre retorna un tipo nullable, y cómo recorrer `entries` | 15 |
| Collection-if, collection-for y spread (`...` vs `...?`) | 20 |
| `map`/`where` (perezosos) vs `fold`/`reduce`, y cuándo `fold` es más seguro | 25 |
| Evaluación perezosa y cómo ordenar sin modificar el original | 15 |
| Agrupación con `putIfAbsent` y copia superficial | 10 |

## 💪 Desempeño (40%)

| Ejercicio | Puntos | Criterio |
|---|---|---|
| Ejercicio 01 (listas, sets y maps) | 20 | Los 4 pasos descomentados, `dart run main.dart` imprime las 9 líneas esperadas sin error de `dart analyze` |
| Ejercicio 02 (collection-for/if y funcionales) | 30 | Los 4 pasos descomentados, `dart run main.dart` imprime las 5 líneas esperadas (incluyendo el catálogo con spread nulo del paso 2), sin ningún error de `dart analyze` |
| Ejercicio 03 (ordenar y agrupar) | 25 | Todos los pasos completos, imprime las 10 líneas esperadas sin error de `dart analyze` |
| Ejercicio 04 (datos anidados) | 25 | Todos los pasos completos, imprime las 7 líneas esperadas sin error de `dart analyze` |

## 📦 Producto (30%)

Proyecto **Catálogo de Elementos en Lista**, adaptado al dominio asignado:

| Criterio | Puntos |
|---|---|
| `buildCatalog` con al menos 4 elementos coherentes con el dominio | 15 |
| `availableNames` construido encadenando `.where` y `.map` | 15 |
| `summaryLines` con collection-for e inclusión condicional de `note` con collection-if | 15 |
| `extendCatalog` con spread (`...`) y `totalAvailable` | 20 |
| `sortedNames` sin modificar el original y `groupByStatus` | 20 |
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

- Repositorio del estudiante, carpeta `week-03/` con la misma estructura de `3-proyecto/starter/`
- Commit final con mensaje `feat(week-03): complete collection catalog console project`
- Fecha límite: fin de la semana 3, antes de iniciar semana 4
