# Rúbrica de Evaluación — Semana 05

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

Cuestionario teórico sobre los 5 temas de `1-teoria/`:

| Criterio | Puntos |
|---|---|
| `extends`/`super` y por qué una clase abstracta no se puede instanciar | 20 |
| Diferencia entre `extends` (hereda implementación) e `implements` (solo contrato) | 20 |
| Mixins: para qué sirven, cómo se aplican con `with`, y el orden de composición | 20 |
| Extension methods vs extension types, y qué queda de un extension type en runtime | 20 |
| Qué permiten `interface`, `base` y `final` desde otro archivo | 20 |

## 💪 Desempeño (40%)

| Ejercicio | Puntos | Criterio |
|---|---|---|
| Ejercicio 01 (herencia, abstractas e implements) | 25 | Los 4 pasos descomentados, `dart run main.dart` imprime las 6 líneas esperadas sin error de `dart analyze` |
| Ejercicio 02 (mixins y extension methods) | 25 | Los 4 pasos descomentados, `dart run main.dart` imprime las 5 líneas esperadas (incluyendo la resolución correcta del `status()` compuesto), sin ningún error de `dart analyze` |
| Ejercicio 03 (modificadores de clase) | 25 | Todos los pasos completos, imprime las 8 líneas esperadas sin error de `dart analyze` |
| Ejercicio 04 (extension types) | 25 | Todos los pasos completos, imprime las 8 líneas esperadas sin error de `dart analyze` |

## 📦 Producto (30%)

Proyecto **Catálogo Polimórfico**, adaptado al dominio asignado:

| Criterio | Puntos |
|---|---|
| `summary` y `describe`: cada variante responde por el tipo base | 15 |
| `toCsv` en la clase base y ampliado con `super` en `SpecialItem` | 15 |
| Mixin `Trackable` con registro propio de cada objeto y de solo lectura | 15 |
| `CatalogListX`: `totalStock`, `lowStock` y `specials` | 20 |
| Tercera variante propia, coherente con el dominio y con un campo que aparece en `describe` | 20 |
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

- Repositorio del estudiante, carpeta `week-05/` con la misma estructura de `3-proyecto/starter/`
- Commit final con mensaje `feat(week-05): complete polymorphic catalog console project`
- Fecha límite: fin de la semana 5, antes de iniciar semana 6
