# Ejercicio 03 — Números, Strings y Conversiones

> Practicarás las tres divisiones, la limpieza de texto y la conversión segura de texto a número.

## 🎯 Objetivos

- Elegir la división correcta
- Limpiar y formatear texto
- Convertir texto en número con un valor por defecto razonado

## 📋 Requisitos

- Dart SDK local o Docker configurado
- [1-teoria/](../../1-teoria/) leído completo

## 🚀 Cómo ejecutar

```bash
cd starter
dart run main.dart
```

---

## Paso 1: las tres divisiones

La biblioteca reparte 17 libros en estantes de 5.

```dart
const books = 17;
const perShelf = 5;
print('Promedio: ${books / perShelf}');
print('Estantes llenos: ${books ~/ perShelf}');
print('Libros sueltos: ${books % perShelf}');
```

**Descomenta la sección `PASO 1`.**

✅ **Verifica**: 3.4, 3 y 2. ¿Cuál usarías para saber cuántos estantes necesitas en total?

---

## Paso 2: limpiar un texto

Un título llega con espacios de más. `trim` no cambia el original: devuelve otro `String`.

```dart
const rawTitle = '  clean code ';
final cleanTitle = rawTitle.trim().toUpperCase();
print('[$cleanTitle]');
print('Original: ${rawTitle.length} caracteres, limpio: ${cleanTitle.length}');
```

**Descomenta la sección `PASO 2`.**

✅ **Verifica**: los corchetes quedan pegados al texto, y el original conserva sus 13 caracteres.

---

## Paso 3: dinero en centavos

Compara el error de los decimales con guardar el dinero como entero.

```dart
print(0.1 + 0.2);
const feeInCents = 1050;
const days = 3;
final totalInCents = feeInCents * days;
print('Multa: \$${(totalInCents / 100).toStringAsFixed(2)}');
```

**Descomenta la sección `PASO 3`.**

✅ **Verifica**: la primera línea no es 0.3; la multa es exactamente $31.50.

---

## Paso 4: convertir sin caerse

`tryParse` devuelve `null` si el texto no es un número. Un mensaje claro es mejor que un 0 falso.

```dart
final validCopies = int.tryParse('12');
final invalidCopies = int.tryParse('doce');
print('Ejemplares: ${validCopies ?? 'dato inválido'}');
print('Ejemplares: ${invalidCopies ?? 'dato inválido'}');
```

**Descomenta la sección `PASO 4`.**

✅ **Verifica**: 12 en la primera línea y «dato inválido» en la segunda. Cambia `'12'` por `' 12 '`: ¿qué pasa?

---

## Paso 5: armar una línea alineada

`padRight` y `padLeft` completan el texto hasta un ancho fijo.

```dart
print('${'Título'.padRight(12)}|${'Copias'.padLeft(8)}');
print('${'Dune'.padRight(12)}|${'5'.padLeft(8)}');
```

**Descomenta la sección `PASO 5`.**

✅ **Verifica**: la barra `|` queda en la misma columna en las dos líneas.

---

## ✅ Resultado final

Con los 5 pasos completos, `dart analyze` no muestra errores y `dart run main.dart` imprime:

```text
=== Ejercicio 03: Números, Strings y Conversiones ===
Promedio: 3.4
Estantes llenos: 3
Libros sueltos: 2
[CLEAN CODE]
Original: 13 caracteres, limpio: 10
0.30000000000000004
Multa: $31.50
Ejemplares: 12
Ejemplares: dato inválido
Título      |  Copias
Dune        |       5
```
