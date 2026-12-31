# Rúbrica de Evaluación — Semana 08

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
| Orden entre código síncrono, microtareas y eventos | 15 |
| Qué devuelve una función `async` y qué hace `await` | 15 |
| Por qué `return await` importa dentro de un `try` | 20 |
| Orden de resultados y fallos en `Future.wait` | 20 |
| Qué ocurre después de un `timeout` y qué fallos se reintentan | 20 |
| Por qué guardar el `Future` evita la carga doble | 10 |

## 💪 Desempeño (40%)

| Ejercicio | Puntos | Criterio |
|---|---|---|
| Ejercicio 01 (Futures y Event Loop) | 25 | Todos los pasos completos, imprime las 11 líneas esperadas y sin error de `dart analyze` |
| Ejercicio 02 (Errores Asíncronos) | 25 | Todos los pasos completos, imprime las 8 líneas esperadas y sin error de `dart analyze` |
| Ejercicio 03 (Carga Concurrente) | 25 | Todos los pasos completos, imprime las 9 líneas esperadas y sin error de `dart analyze` |
| Ejercicio 04 (Timeout, Reintentos y Caché) | 25 | Todos los pasos completos, imprime las 5 líneas esperadas y sin error de `dart analyze` |

## 📦 Producto (30%)

Proyecto **Carga Concurrente con Manejo de Fallos**, adaptado al dominio asignado:

| Criterio | Puntos |
|---|---|
| `MemorySource.fetch` espera, falla y devuelve una copia | 10 |
| `loadSequential` y `loadConcurrent`, con la diferencia de tiempos explicada | 20 |
| `retry` reintenta solo lo pasajero y relanza el último error | 15 |
| `tryLoad` y `loadReport`: ningún fallo borra los demás resultados | 25 |
| `ItemCache` carga una vez y no guarda fallos | 15 |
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

- Repositorio del estudiante, carpeta `week-08/` con la misma estructura de `3-proyecto/starter/`
- Commit final con mensaje `feat(week-08): complete concurrent loader with failure handling`
- Fecha límite: fin de la semana 8, antes de iniciar semana 9
