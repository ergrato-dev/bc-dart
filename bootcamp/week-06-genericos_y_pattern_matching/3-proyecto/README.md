# Proyecto Semana 06 — Repositorio Genérico con Resultados Sellados

> Un `Repository<T>` que sirve para cualquier tipo con `id`, operaciones que devuelven un resultado sellado en
> lugar de `null`, y datos de entrada validados con patrones.

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 🎯 Objetivo

Integrar la semana en un solo flujo: un patrón de mapa convierte datos sin tipo en objetos, una clase genérica
acotada los guarda, una jerarquía `sealed` informa qué pasó y un record resume el catálogo.

## 📋 Tu Dominio Asignado

**Dominio**: [El instructor te asignará tu dominio único al inicio del bootcamp]

> 📌 Recuerda: tu implementación debe ser coherente con tu dominio.
> No copies implementaciones de otros aprendices.

## ✅ Requisitos Funcionales (Adaptables a tu dominio)

Los pasos 1 a 7 están en `lib/`, con su firma y su documentación. El 8 va en `bin/main.dart`.

**`lib/models/item.dart`**

1. `Item.tryParse(raw)`: valida un `Map<String, Object?>` con un **patrón de mapa** y una guarda `when`
2. `level`: clasifica la cantidad con **patrones relacionales** y dot shorthands

**`lib/models/operation_result.dart`**

3. `describeResult(result, label)`: un `switch` **exhaustivo** (sin `_`) sobre los tres casos

**`lib/repository/item_repository.dart`**

4. `add(item)`: devuelve `Success`, o `Duplicate` si el id ya existe
5. `findResult(id)`: devuelve `Success` o `NotFound`
6. `stats(isLow)`: **record** con campos nombrados `total` y `low`
7. `groupBy(keyOf)`: **método genérico** que agrupa por cualquier clave

**`bin/main.dart`**

8. Un reporte que convierta al menos 4 mapas (uno inválido), intente un id repetido, busque un id que existe y
   otro que no, desestructure `stats` con `:campo` y recorra un `groupBy`

> 🧪 `test/` trae los tests ya escritos: fallan al empezar y pasan cuando completas cada paso. Puedes leerlos
> para saber qué se espera. Escribirás los tuyos en la semana 10. No los modifiques: se evalúa con los
> originales.

## 💡 Ejemplos de Adaptación por Dominio

| Dominio             | `Item` representa | `category`            | `quantity`              |
| --------------------- | ------------------ | ------------------------ | --------------------------- |
| 📖 Biblioteca (ej.)   | Libro               | género                   | copias disponibles          |
| 💊 Farmacia           | Medicamento         | tipo de fórmula          | unidades en inventario      |
| 🏋️ Gimnasio           | Miembro             | plan                     | sesiones restantes          |
| 🍽️ Restaurante        | Platillo            | entrada, fuerte, postre  | porciones de hoy            |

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
2. `starter/bin/main.dart` ejecutable con `dart run bin/main.dart` sin errores ni excepciones
3. `dart analyze` sin errores y `dart test` en verde
4. README de este proyecto actualizado con una línea describiendo tu dominio

## 📊 Criterios de Evaluación

Ver [../rubrica-evaluacion.md](../rubrica-evaluacion.md)
