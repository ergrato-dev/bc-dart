# Rúbrica de Evaluación — Semana 12

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Condición para evaluar:** la entrega incluye `USO-IA.md` completo, según la
> [política de uso de IA](../../docs/uso-de-ia.md). Si falta, se devuelve sin nota y se puede corregir una vez. Ocultar
> el uso de IA se trata como plagio. Declararlo no baja la nota.
<!-- uso-ia:fin -->

## Distribución de Puntaje

| Tipo de Evidencia    | Peso | Instrumento             |
| -------------------- | ---- | ------------------------ |
| Conocimiento 🧠      | 30%  | Defensa oral             |
| Desempeño 💪         | 40%  | Demostración y cambio en vivo |
| Producto 📦          | 30%  | Proyecto entregable      |

**Mínimo aprobatorio**: 70% en cada tipo de evidencia.

## 🧠 Conocimiento (30%)

Defensa oral de 10 minutos, con el código a la vista:

| Criterio | Puntos |
|---|---|
| Explica la regla de dependencia y muestra en qué import se ve | 20 |
| Explica por qué el contrato vive en `domain/` y su implementación en `data/` | 20 |
| Recorre un fallo desde el archivo dañado hasta el mensaje en pantalla | 20 |
| Defiende sus tres decisiones y dice qué pierde con cada una | 20 |
| Dice qué llevaría a Flutter sin cambios, qué reemplazaría y por qué | 20 |

## 💪 Desempeño (40%)

En su equipo y con su código:

| Criterio | Puntos |
|---|---|
| Ejecuta el programa y explica cada estado que aparece | 20 |
| Daña el archivo de datos y muestra que el programa responde sin borrarlo | 20 |
| Hace un cambio pequeño pedido en el momento, con su test | 40 |
| Rompe una regla a propósito y muestra qué test la detecta | 20 |

El cambio en vivo es del tamaño de una regla de validación o un caso de uso corto. Se califica el razonamiento, no la
velocidad. Se puede consultar la documentación oficial y el propio código.

## 📦 Producto (30%)

Proyecto **Capa de Negocio en Dart Puro**, adaptado al dominio asignado:

| Criterio | Puntos |
|---|---|
| Dominio: casos de uso con todas las reglas, una regla propia y un caso de uso propio | 20 |
| Datos: modelo separado de la entidad, guardado seguro y fallos traducidos con su causa | 20 |
| Estado: `StateHolder` e `ItemsNotifier` emiten lo correcto y se cierran | 15 |
| Composición por constructor en `bin/main.dart` y puerta de entrada sin detalles de más | 10 |
| Al menos 5 tests propios que fallan si se rompe la regla que protegen, y cobertura de 90 % o más | 15 |
| `DECISIONES.md` concreto, con ejemplos de su código | 10 |
| `dart analyze` sin errores y `dart test` en verde con los tests originales | 10 |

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

- Repositorio del estudiante, carpeta `week-12/` con la misma estructura de `3-proyecto/starter/`
- Commit final con mensaje `feat(week-12): complete domain package capstone`
- Fecha límite: antes de la defensa, al cierre de la semana 12
