# Proyecto Semana 09 — Procesador con Progreso por Stream

> Un procesador que informa cada paso mientras trabaja. Varios oyentes siguen el avance y ninguno queda abierto.

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 🎯 Objetivo

Construir un flujo completo de datos: bytes, líneas, eventos, progreso y resultado. Al terminar puedes explicar
quién produce cada valor, quién lo escucha, cuándo se cierra y qué trabajo corre en otro isolate.

## 📋 Tu Dominio Asignado

**Dominio**: [El instructor te asignará tu dominio único al inicio del bootcamp]

> 📌 Recuerda: tu implementación debe ser coherente con tu dominio.
> No copies implementaciones de otros aprendices.

## ✅ Requisitos Funcionales (Adaptables a tu dominio)

Los pasos 1 a 8 están en `lib/`, con su firma y su documentación. El 9 va en `bin/main.dart`. `Item`,
`ProcessEvent` y `parseItem` vienen dados.

**`lib/services/item_reader.dart`**

1. `readLines(chunks)`: de trozos de bytes a líneas limpias

**`lib/services/item_processor.dart`**

2. `processLines(lines)`: un evento por línea y un resumen al final, sin detenerse por una línea inválida
3. `progress(events, total:)`: porcentaje de avance sin repetidos seguidos
4. `firstItems(events, max)`: los primeros elementos, y deja de escuchar

**`lib/services/event_hub.dart`**

5. `EventHub`: reparte eventos entre varios oyentes sin exponer su controlador
6. `ProcessedCounter`: cuenta mientras está activo, con `start` y `stop`

**`lib/services/item_scorer.dart`**

7. `scoreOf(item)`: un cálculo pesado y puro de tu dominio
8. `scoreAll(items)`: todos los puntajes en un solo isolate

**`bin/main.dart`**

9. Un proceso con al menos 5 líneas (una inválida) y dos oyentes, que describa cada evento con un `switch`
   **exhaustivo**, muestre los puntajes y cierre todo

> 🧪 `test/` trae los tests ya escritos: fallan al empezar y pasan cuando completas cada paso. No los modifiques:
> se evalúa con los originales.

## 💡 Ejemplos de Adaptación por Dominio

| Dominio | Línea de ejemplo | Quién escucha | Puntaje (ejemplo) |
|---|---|---|---|
| 📖 Biblioteca (ej.) | `B1;Dune;3` | pantalla de recepción e historial | demanda simulada del título |
| 💊 Farmacia | `M1;Ibuprofeno;40` | caja e inventario | rotación simulada en un año |
| 🏋️ Gimnasio | `C1;Spinning;12` | tablero y entrenador | ocupación simulada por mes |
| 🍽️ Restaurante | `P1;Ajiaco;8` | cocina y mesero | consumo simulado por turno |

El cálculo del paso 7 puede ser simulado, pero debes poder explicar qué representa cada operación.

## 🚀 Cómo ejecutar

```bash
cd starter
dart pub get
dart run bin/main.dart
dart test
```

## 🐳 Validar con Docker

```bash
docker compose run --rm dart dart analyze
docker compose run --rm dart dart test
```

## 🛠️ Entregables

1. Los archivos de `starter/lib/` completos
2. `starter/bin/main.dart` ejecutable con `dart run bin/main.dart`: termina solo, sin errores ni suscripciones abiertas
3. `dart analyze` sin errores y `dart test` en verde
4. README de este proyecto actualizado con una línea describiendo tu dominio y qué calcula tu puntaje

## 📊 Criterios de Evaluación

Ver [../rubrica-evaluacion.md](../rubrica-evaluacion.md)
