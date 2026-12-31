# Rúbrica de Evaluación — Semana 10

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
| Qué va en `lib/`, `lib/src/`, `bin/` y `test/`, y qué hace `export` | 15 |
| Qué acepta `^1.2.0`, para qué sirve `pubspec.lock` y qué revisar antes de agregar un paquete | 20 |
| Partes de un test, matchers y por qué se prueban los límites | 20 |
| Cómo se prueba un `Future`, un `Stream` y un código que usa la hora | 15 |
| Diferencia entre fake y mock, y cuándo no usar un mock | 15 |
| Qué dice y qué no dice la cobertura | 15 |

## 💪 Desempeño (40%)

| Ejercicio | Puntos | Criterio |
|---|---|---|
| Ejercicio 01 (Estructura de un Paquete) | 25 | Todos los pasos completos, imprime las 4 líneas esperadas y sin error de `dart analyze` |
| Ejercicio 02 (Primeros Tests) | 25 | Todos los pasos completos, `dart test` con 8 tests en verde y sin error de `dart analyze` |
| Ejercicio 03 (Tests Asíncronos) | 25 | Todos los pasos completos, `dart test` con 4 tests en verde y sin error de `dart analyze` |
| Ejercicio 04 (Dobles de Prueba) | 25 | Todos los pasos completos, `dart test` con 3 tests en verde y sin error de `dart analyze` |

## 📦 Producto (30%)

Proyecto **Paquete de Inventario con Tests Propios**, adaptado al dominio asignado:

| Criterio | Puntos |
|---|---|
| Los tests del aprendiz fallan contra el paquete original por los 3 defectos (10 por defecto) | 30 |
| `DEFECTOS.md` explica cada causa, y hay un commit por defecto con su test | 15 |
| Los tests cubren los límites, los errores y lo que **no** debe ocurrir | 20 |
| Uso correcto de `mocktail` para el aviso | 10 |
| Regla propia con su test, y puerta de entrada sin detalles internos | 10 |
| Cobertura de 90 % o más, `dart analyze` sin errores y `dart test` en verde | 15 |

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

- Repositorio del estudiante, carpeta `week-10/` con la misma estructura de `3-proyecto/starter/`
- Commit final con mensaje `feat(week-10): complete inventory package with own tests`
- Fecha límite: fin de la semana 10, antes de iniciar semana 11
