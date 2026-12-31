# Proyecto Semana 04 — Catálogo de Objetos con Clases

> Un programa Dart que modela tu dominio con una clase `Item` (constructores, setter validado, igualdad por
> `id` y campo estático), un `enum` con datos y un `ItemRepository` que no acepta duplicados.

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 🎯 Objetivo

Diseñar tu primera clase de dominio: tres formas de construirla, un campo privado que nunca queda en un estado
inválido e igualdad por identificador. Un `enum` clasifica los elementos y un repositorio los gestiona.

## 📋 Tu Dominio Asignado

**Dominio**: [El instructor te asignará tu dominio único al inicio del bootcamp]

> 📌 Recuerda: tu implementación debe ser coherente con tu dominio.
> No copies implementaciones de otros aprendices.

## ✅ Requisitos Funcionales (Adaptables a tu dominio)

Los pasos 1 a 12 están en `lib/`, con su firma y su documentación. El 13 va en `bin/main.dart`.

**`lib/models/item_category.dart`**

1. `label`: texto visible de cada categoría. Reemplaza el getter por un campo con constructor `const`
2. `ItemCategory.parse(raw)`: texto a categoría, con `general` como valor por defecto

**`lib/models/item.dart`**

3. Constructor normal: guarda `stock` en un campo privado, rechaza negativos con `ArgumentError` y suma 1 a
   `totalCreated`
4. Constructor **nombrado** `Item.outOfStock(id, name)`: empieza en 0 y cuenta una sola vez
5. Constructor **factory** `Item.fromRecord(record)`: valida y convierte un `Map` como los de la semana 3
6. **Getter** y **setter** de `stock`: el setter rechaza negativos y conserva el valor anterior
7. `==` y `hashCode` por `id`
8. `toString()` con nombre, categoría y existencias

**`lib/repository/item_repository.dart`**

9. `add(item)`: devuelve `false` y no agrega si ya había un elemento igual
10. `availableItems()`: elementos con existencias, con `where`
11. `totalStock()`: suma con `fold`
12. `countByCategory()`: cantidad por categoría, también las que tienen 0

**`bin/main.dart`**

13. Un reporte con al menos 4 elementos creados con los tres constructores, un intento de duplicado, los
    disponibles, las existencias, el conteo por categoría y `Item.totalCreated`

> 🧪 `test/` trae los tests ya escritos: fallan al empezar y pasan cuando completas cada paso. Puedes leerlos
> para saber qué se espera. Escribirás los tuyos en la semana 10. No los modifiques: se evalúa con los
> originales.

## 💡 Ejemplos de Adaptación por Dominio

| Dominio             | `Item` representa | `stock` representa       | `featured` representa  |
| --------------------- | ------------------ | --------------------------- | -------------------------- |
| 📖 Biblioteca (ej.)   | Libro               | copias disponibles          | destacado del mes          |
| 💊 Farmacia           | Medicamento         | unidades en inventario      | requiere fórmula           |
| 🏋️ Gimnasio           | Plan de membresía   | cupos de este mes           | plan premium               |
| 🍽️ Restaurante        | Platillo            | porciones de hoy            | recomendado del chef       |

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

1. Los tres archivos de `starter/lib/` completos
2. `starter/bin/main.dart` ejecutable con `dart run bin/main.dart` sin errores ni excepciones
3. `dart analyze` sin errores y `dart test` en verde
4. README de este proyecto actualizado con una línea describiendo tu dominio

## 📊 Criterios de Evaluación

Ver [../rubrica-evaluacion.md](../rubrica-evaluacion.md)
