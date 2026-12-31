# Proyecto Semana 03 — Catálogo de Elementos en Lista

> Un programa Dart que gestiona un catálogo de al menos 4 elementos de tu dominio con
> `List<Map<String, String>>`, y lo procesa con `where`, `map`, `fold`, collection-if/for y
> spread.

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 🎯 Objetivo

Modelar tu catálogo como una `List<Map<String, String>>` (sin clases todavía — eso llega en la
semana 4) y usar operadores funcionales para filtrar, transformar y resumir su contenido.

> 📌 A propósito, este proyecto **no usa clases** — cada elemento del catálogo es un
> `Map<String, String>` con claves fijas. Modelar con clases propias llega en la semana 4.

## 📋 Tu Dominio Asignado

**Dominio**: [El instructor te asignará tu dominio único al inicio del bootcamp]

> 📌 Recuerda: tu implementación debe ser coherente con tu dominio.
> No copies implementaciones de otros aprendices.

## ✅ Requisitos Funcionales (Adaptables a tu dominio)

Los requisitos 1 a 7 son funciones de `lib/catalog.dart`; el 8 va en `bin/main.dart`, que importa ese archivo.

1. `buildCatalog()`: `List<Map<String, String>>` con al menos 4 elementos de tu dominio, cada uno con las
   claves `name`, `status` (dos valores posibles, ej. `'Disponible'`/`'Agotado'`) y `note` (cadena vacía
   `''` si no aplica)
2. `availableNames(catalog)`: nombres disponibles, encadenando `.where` y `.map`
3. `summaryLines(catalog)`: una línea por elemento con **collection-for**, seguida de otra con la `note` solo
   si no está vacía (**collection-if**)
4. `extendCatalog(catalog, extra)`: lista nueva con el elemento adicional, usando **spread** (`...`)
5. `totalAvailable(catalog)`: conteo de disponibles con `.where(...).length` o `.fold`
6. `sortedNames(catalog)`: todos los nombres en orden alfabético, sin modificar el catálogo
7. `groupByStatus(catalog)`: nombres agrupados por `status` en un `Map<String, List<String>>`
8. Un reporte en consola que muestre el resumen, los nombres disponibles, los grupos y el total del catálogo
   extendido

> 🧪 `test/` trae los tests ya escritos: fallan al empezar y pasan cuando completas cada paso. Puedes leerlos
> para saber qué se espera. Escribirás los tuyos en la semana 10. No los modifiques: se evalúa con los
> originales.

## 💡 Ejemplos de Adaptación por Dominio

| Dominio             | `name`        | `status` (2 valores)         | `note` (ejemplo)              |
| --------------------- | -------------- | ------------------------------ | -------------------------------- |
| 📖 Biblioteca (ej.)   | Título del libro | `Disponible` / `Agotado`      | `'reservado por otro usuario'`   |
| 💊 Farmacia           | Medicamento     | `En stock` / `Agotado`         | `'vence en 30 días'`             |
| 🏋️ Gimnasio           | Miembro         | `Activo` / `Inactivo`          | `'pago pendiente'`               |
| 🍽️ Restaurante        | Platillo        | `Disponible` / `Agotado`       | `'ingrediente por confirmar'`    |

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

1. `starter/lib/catalog.dart` y `starter/bin/main.dart` completos, adaptados a tu dominio
2. Programa ejecutable con `dart run bin/main.dart` sin errores ni excepciones
3. `dart analyze` sin errores y `dart test` en verde
4. README de este proyecto actualizado con una línea describiendo tu dominio

## 📊 Criterios de Evaluación

Ver [../rubrica-evaluacion.md](../rubrica-evaluacion.md)
