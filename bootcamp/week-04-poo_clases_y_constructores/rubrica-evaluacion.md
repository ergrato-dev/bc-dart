# Rúbrica de Evaluación — Semana 04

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
| Sintaxis `this.campo` en el constructor y por qué sobrescribir `toString()` | 10 |
| Diferencia entre constructor normal, nombrado, const y factory, y cuándo usar cada uno | 20 |
| Privacidad `_` a nivel de archivo, y cuándo un getter/setter aporta frente a un campo público | 15 |
| Miembros estáticos: cuándo un dato pertenece a la clase y no a la instancia | 15 |
| Identidad frente a igualdad por valor, y por qué `==` y `hashCode` van juntos | 20 |
| Enums con campos, `switch` sin `_` y conversión segura desde texto | 20 |

## 💪 Desempeño (40%)

| Ejercicio | Puntos | Criterio |
|---|---|---|
| Ejercicio 01 (clases y constructores) | 20 | Los 4 pasos descomentados, `dart run main.dart` imprime las 6 líneas esperadas sin error de `dart analyze` |
| Ejercicio 02 (getters, setters y estáticos) | 30 | Los 4 pasos descomentados, `dart run main.dart` imprime las 8 líneas esperadas (incluyendo la excepción capturada del paso 2), sin ningún error de `dart analyze` |
| Ejercicio 03 (igualdad y copias) | 25 | Todos los pasos completos, imprime las 8 líneas esperadas sin error de `dart analyze` |
| Ejercicio 04 (enums con miembros) | 25 | Todos los pasos completos, imprime las 10 líneas esperadas sin error de `dart analyze` |

## 📦 Producto (30%)

Proyecto **Catálogo de Objetos con Clases**, adaptado al dominio asignado:

| Criterio | Puntos |
|---|---|
| `ItemCategory` con campo `label` y `parse` seguro | 15 |
| Los tres constructores de `Item`, con validación y `totalCreated` correcto | 25 |
| Getter y setter de `stock` que nunca dejan un valor negativo | 10 |
| `==` y `hashCode` por `id`, y `toString` legible | 15 |
| `ItemRepository`: `add` sin duplicados, `availableItems`, `totalStock` y `countByCategory` | 20 |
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

- Repositorio del estudiante, carpeta `week-04/` con la misma estructura de `3-proyecto/starter/`
- Commit final con mensaje `feat(week-04): complete class-based catalog console project`
- Fecha límite: fin de la semana 4, antes de iniciar semana 5
