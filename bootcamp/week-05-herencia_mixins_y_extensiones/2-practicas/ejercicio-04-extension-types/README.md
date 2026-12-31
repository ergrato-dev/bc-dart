# Ejercicio 04 — Extension Types

> Envolverás valores primitivos en tipos propios y comprobarás qué queda de ellos en ejecución.

## 🎯 Objetivos

- Declarar un `extension type` con miembros propios
- Impedir que se mezclen valores con distinto significado
- Reconocer que el tipo no existe en runtime
- Extender un tipo nullable con una `extension`

## 📋 Requisitos

- Dart SDK local o Docker configurado
- [1-teoria/](../../1-teoria/) leído completo

## 🚀 Cómo ejecutar

```bash
cd starter
dart run main.dart
```

---

## Paso 1: un tipo propio

`Isbn` y `MemberId` envuelven un `String`, pero no son intercambiables.

```dart
const isbn = Isbn('978-0-441-17271-9');
const member = MemberId('S-01');
print(describeLoan(isbn, member));
```

**Descomenta la sección `PASO 1` y los tipos `Isbn` y `MemberId` y la función `describeLoan`, al final del archivo.**

✅ **Verifica**: el préstamo. Intercambia los argumentos y lee el error del analizador. Restáuralos.

---

## Paso 2: miembros propios

Solo están disponibles los miembros que declaras, no los de `String`.

```dart
print(isbn.digits);
```

**Descomenta la sección `PASO 2`.**

✅ **Verifica**: el ISBN sin guiones. Escribe `isbn.length` y verás que no existe.

---

## Paso 3: operadores

`Days` solo se suma con `Days`.

```dart
const loan = Days(15);
final total = loan + const Days(7);
print(total.label);
```

**Descomenta la sección `PASO 3` y el tipo `Days`, al final del archivo.**

✅ **Verifica**: `22 días`. `loan + 7` no compila.

---

## Paso 4: en runtime no existe

El valor sigue siendo el `int` original.

```dart
final Object? raw = total;
print(raw is int);
print(raw);
```

**Descomenta la sección `PASO 4`.**

✅ **Verifica**: `true` y `22`: `print` recibe un `int`.

---

## Paso 5: extensión sobre un tipo nullable

Una `extension` sobre `String?` puede atender el caso `null`.

```dart
String? author;
print(author.orUnknown);
author = 'Frank Herbert';
print(author.orUnknown);
```

**Descomenta la sección `PASO 5` y la extensión `OptionalText`, al final del archivo.**

✅ **Verifica**: `Desconocido` y luego el autor, sin usar `?.`.

---

## ✅ Resultado final

Con los 5 pasos completos, `dart analyze` no muestra errores y `dart run main.dart` imprime:

```text
=== Ejercicio 04: Extension Types ===
978-0-441-17271-9 para S-01
9780441172719
22 días
true
22
Desconocido
Frank Herbert
```
