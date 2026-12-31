# Proyecto Semana 08 — Carga Concurrente con Manejo de Fallos

> Un cargador que consulta varias fuentes a la vez. Si una falla o no responde a tiempo, las demás llegan igual.

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 🎯 Objetivo

Aplicar la semana completa en un problema real: reunir datos de varios lugares poco confiables. Al terminar
puedes explicar cuánto tarda tu programa, por qué, y qué pasa con cada tipo de fallo.

## 📋 Tu Dominio Asignado

**Dominio**: [El instructor te asignará tu dominio único al inicio del bootcamp]

> 📌 Recuerda: tu implementación debe ser coherente con tu dominio.
> No copies implementaciones de otros aprendices.

## ✅ Requisitos Funcionales (Adaptables a tu dominio)

Los pasos 1 a 7 están en `lib/`, con su firma y su documentación. El 8 va en `bin/main.dart`. `Item` y `Result`
ya vienen dados: son los de la semana 7.

**`lib/data/item_source.dart`**

1. `MemorySource.fetch()`: simula una red, con espera y con fallos en las primeras llamadas

**`lib/services/item_loader.dart`**

2. `loadSequential(sources)`: una fuente después de otra
3. `loadConcurrent(sources)`: todas a la vez, en el mismo orden
4. `retry(action)`: reintenta solo `SourceException`, con pausa creciente y un máximo
5. `tryLoad(source, timeout:)`: convierte los fallos esperados en `Err`
6. `loadReport(sources, timeout:)`: carga concurrente que separa elementos y errores

**`lib/services/item_cache.dart`**

7. `ItemCache.get()`: una sola carga aunque coincidan varias llamadas, sin guardar un fallo

**`bin/main.dart`**

8. Un reporte con al menos 4 fuentes de tu dominio (una que siempre falle y otra más lenta que el límite), que
   compare los tiempos de los pasos 2 y 3, muestre elementos y errores, y recupere una fuente inestable

> 🧪 `test/` trae los tests ya escritos: fallan al empezar y pasan cuando completas cada paso. No los modifiques:
> se evalúa con los originales.

## 💡 Ejemplos de Adaptación por Dominio

| Dominio | Fuentes | Elemento | Fallo creíble |
|---|---|---|---|
| 📖 Biblioteca (ej.) | sedes Norte, Sur e Isla | libro con copias | la sede Isla no tiene conexión |
| 💊 Farmacia | proveedores | medicamento con unidades | un proveedor no responde a tiempo |
| 🏋️ Gimnasio | sucursales | clase con cupos | la sucursal está cerrada |
| 🍽️ Restaurante | cocinas | plato con porciones | la cocina no actualizó su inventario |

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
2. `starter/bin/main.dart` ejecutable con `dart run bin/main.dart` sin errores ni excepciones sin manejar
3. `dart analyze` sin errores y `dart test` en verde
4. README de este proyecto actualizado con una línea describiendo tu dominio y los tiempos que mediste

## 📊 Criterios de Evaluación

Ver [../rubrica-evaluacion.md](../rubrica-evaluacion.md)
