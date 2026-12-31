# Rúbrica de Evaluación — Semana 09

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
| Diferencia entre `Future`, `Iterable` y `Stream`, y los tres eventos | 15 |
| Cuándo corre un generador `async*` y qué hace `yield*` | 15 |
| Por qué se decodifican los bytes con `utf8.decoder` y no trozo por trozo | 15 |
| Suscripción única frente a broadcast, y qué pasa con lo emitido sin oyentes | 20 |
| Quién cancela una suscripción y qué ocurre si nadie lo hace | 15 |
| Qué comparte un isolate, qué se le puede enviar y cuándo usarlo | 20 |

## 💪 Desempeño (40%)

| Ejercicio | Puntos | Criterio |
|---|---|---|
| Ejercicio 01 (Streams y Generadores) | 25 | Todos los pasos completos, imprime las 11 líneas esperadas y sin error de `dart analyze` |
| Ejercicio 02 (Transformar y Tolerar Errores) | 25 | Todos los pasos completos, imprime las 8 líneas esperadas y sin error de `dart analyze` |
| Ejercicio 03 (StreamController y Cancelación) | 25 | Todos los pasos completos, imprime las 9 líneas esperadas y sin error de `dart analyze` |
| Ejercicio 04 (Isolates) | 25 | Todos los pasos completos, imprime las 5 líneas esperadas y sin error de `dart analyze` |

## 📦 Producto (30%)

Proyecto **Procesador con Progreso por Stream**, adaptado al dominio asignado:

| Criterio | Puntos |
|---|---|
| `readLines` y `processLines` emiten a medida que llegan los datos | 25 |
| `progress` y `firstItems`, con cancelación | 15 |
| `EventHub` oculta su controlador y se cierra | 15 |
| `ProcessedCounter` cancela su suscripción | 15 |
| `scoreAll` usa un solo isolate y el aprendiz explica por qué | 15 |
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

- Repositorio del estudiante, carpeta `week-09/` con la misma estructura de `3-proyecto/starter/`
- Commit final con mensaje `feat(week-09): complete stream processor with progress events`
- Fecha límite: fin de la semana 9, antes de iniciar semana 10
