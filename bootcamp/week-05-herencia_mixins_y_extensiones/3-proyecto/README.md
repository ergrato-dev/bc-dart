# Proyecto Semana 05 — Catálogo Polimórfico

> Un programa Dart que modela tres variantes de tu dominio con una clase abstracta común, un contrato de
> exportación, un mixin que registra accesos y una extensión sobre `List` que resume el catálogo.

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 🎯 Objetivo

Diseñar una jerarquía donde cada mecanismo tiene un motivo: `extends` para lo común, `implements` para el
contrato, `with` para lo que solo usa una variante y `extension` para operar sobre la lista. La tercera variante
la diseñas tú.

## 📋 Tu Dominio Asignado

**Dominio**: [El instructor te asignará tu dominio único al inicio del bootcamp]

> 📌 Recuerda: tu implementación debe ser coherente con tu dominio.
> No copies implementaciones de otros aprendices.

## ✅ Requisitos Funcionales (Adaptables a tu dominio)

Los pasos 1 a 9 están en `lib/`, con su firma y su documentación. El 10 va en `bin/main.dart`.

**`lib/models/catalog_item.dart`**

1. `summary`: combina nombre, `describe()` y existencias. Sirve para cualquier variante (polimorfismo)
2. `toCsv()`: cumple el contrato `Exportable` y pone entre comillas los nombres con coma
3. `mixin Trackable`: `logAccess(user)` guarda el acceso y `accessLog` lo entrega en solo lectura
4. `describe()` en `StandardItem` y en `SpecialItem`
5. `toCsv()` de `SpecialItem`: amplía la línea de la clase base con `super`

**`lib/extensions/catalog_item_extensions.dart`**

6. `totalStock`, con `fold`
7. `lowStock(threshold: n)`, con `where`
8. `specials`, con `whereType`

**`lib/catalog.dart`**

9. `buildCatalog()`: al menos 5 elementos con las dos variantes dadas y **una tercera que declaras tú**, con un
   campo propio

**`bin/main.dart`**

10. Un reporte con los `summary`, los accesos de los especiales, las existencias, los elementos con pocas
    existencias y las líneas CSV

> 🧪 `test/` trae los tests ya escritos: fallan al empezar y pasan cuando completas cada paso. Puedes leerlos
> para saber qué se espera. Escribirás los tuyos en la semana 10. No los modifiques: se evalúa con los
> originales.

## 💡 Ejemplos de Adaptación por Dominio

| Dominio             | `StandardItem`   | `SpecialItem` (se rastrea) | Tercera variante (campo propio) |
| --------------------- | ------------------ | ------------------------------ | --------------------------------- |
| 📖 Biblioteca (ej.)   | Libro               | Edición rara                   | Revista (número)                  |
| 💊 Farmacia           | Medicamento         | Medicamento controlado         | Insumo (talla)                    |
| 🏋️ Gimnasio           | Plan regular        | Plan VIP                       | Clase suelta (duración)           |
| 🍽️ Restaurante        | Plato regular       | Especial del chef              | Bebida (mililitros)               |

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
