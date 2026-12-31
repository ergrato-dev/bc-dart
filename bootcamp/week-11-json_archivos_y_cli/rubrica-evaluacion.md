# Rúbrica de Evaluación — Semana 11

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
| Qué devuelve `jsonDecode` y por qué no se usa `as` con datos externos | 20 |
| Cómo se guardan fechas y enums en JSON, y qué detecta la ida y vuelta | 10 |
| Por qué se guarda con un temporal y qué protege | 15 |
| Qué es un recorrido de directorios y por qué se resuelve antes de comprobar | 20 |
| Códigos de salida, `stdout` frente a `stderr`, y `exitCode` frente a `exit` | 20 |
| Dónde va la configuración y por qué un secreto no va en `String.fromEnvironment` | 15 |

## 💪 Desempeño (40%)

| Ejercicio | Puntos | Criterio |
|---|---|---|
| Ejercicio 01 (JSON Validado) | 25 | Todos los pasos completos, imprime las 9 líneas esperadas y sin error de `dart analyze` |
| Ejercicio 02 (Archivos) | 25 | Todos los pasos completos, imprime las 7 líneas esperadas y sin error de `dart analyze` |
| Ejercicio 03 (Rutas Seguras) | 25 | Todos los pasos completos, imprime las 11 líneas esperadas y sin error de `dart analyze` |
| Ejercicio 04 (CLI con Comandos) | 25 | Todos los pasos completos, imprime las 12 líneas esperadas y sin error de `dart analyze` |

## 📦 Producto (30%)

Proyecto **CLI con Persistencia JSON**, adaptado al dominio asignado:

| Criterio | Puntos |
|---|---|
| `fromJson` valida cada campo y dice cuál falló | 15 |
| `resolveInside` bloquea rutas relativas, absolutas y carpetas de nombre parecido | 15 |
| `load` y `save` toleran la falta de archivo y no arriesgan los datos | 20 |
| `add`, `list` y `remove` funcionan, y `list --json` sirve a otro programa | 15 |
| Cada fallo tiene su código de salida y su mensaje en `err` | 10 |
| Comando propio con su test, y ejecutable compilado | 10 |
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

- Repositorio del estudiante, carpeta `week-11/` con la misma estructura de `3-proyecto/starter/`
- Commit final con mensaje `feat(week-11): complete cli with json persistence`
- Fecha límite: fin de la semana 11, antes de iniciar semana 12
