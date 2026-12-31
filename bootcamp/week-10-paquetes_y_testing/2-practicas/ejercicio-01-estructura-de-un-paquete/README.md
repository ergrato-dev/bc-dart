# Ejercicio 01 — Estructura de un Paquete

> Armarás la puerta de entrada de un paquete y decidirás qué ve quien lo usa.

## 🎯 Objetivos

- Importar un paquete por su nombre
- Publicar solo lo necesario con `export` y `show`
- Mantener un detalle interno en `lib/src/`

## 📋 Requisitos

- Dart SDK local o Docker configurado
- [1-teoria/](../../1-teoria/) leído completo

## 🚀 Cómo ejecutar

```bash
cd starter
dart pub get
dart run main.dart
```

El starter es un paquete llamado `catalogo`: mira `pubspec.yaml`, `lib/catalogo.dart` y `lib/src/` antes de empezar.

---

## Paso 1: la puerta de entrada

`main.dart` no conoce `lib/src/`: importa el paquete por su nombre. Hasta que `catalogo.dart` exporte `book.dart`, la clase `Book` no existe para él.

```dart
import 'package:catalogo/catalogo.dart';

final books = [Book('Dune', '978-0441-17271-9'), Book('Momo', '978-8420-46498-7')];
print(books.first.title);
```

**Descomenta la línea `PASO 1` de `lib/catalogo.dart`, y el import y la sección `PASO 1` de `main.dart`.**

✅ **Verifica**: `Dune`. Comenta el `export`: el analizador no encuentra `Book`. Restáuralo.

---

## Paso 2: exportar solo una función

`search.dart` tiene dos funciones, pero `show` publica una.

```dart
// lib/catalogo.dart
export 'src/search.dart' show searchByTitle;
```

**Descomenta la línea `PASO 2` de `lib/catalogo.dart` y la sección `PASO 2` de `main.dart`.**

✅ **Verifica**: `encontrado: Momo`. Escribe `matches('Dune', 'd');` en `main.dart`: el analizador dice que no existe. Bórralo.

---

## Paso 3: un detalle interno

`Book` usa `normalizeIsbn`, que no está exportada. Quien usa el paquete ve el resultado y no cómo se logró.

```dart
print(books.first.isbn);
```

**Descomenta la sección `PASO 3` de `main.dart`.**

✅ **Verifica**: el ISBN sin guiones. Podrías cambiar `isbn.dart` por completo sin tocar `main.dart`.

---

## ✅ Resultado final

Con los 3 pasos completos, `dart analyze` no muestra errores y `dart run main.dart` imprime:

```text
=== Ejercicio 01: Estructura de un Paquete ===
Dune
encontrado: Momo
9780441172719
```
