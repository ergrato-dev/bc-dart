# Ejercicio 04 — Leer Errores del Analizador

> Provocarás cinco errores a propósito para aprender a leerlos antes de que aparezcan por accidente.

## 🎯 Objetivos

- Ubicar línea, mensaje y código de un diagnóstico
- Corregir la causa y no el síntoma

## 📋 Requisitos

- Dart SDK local o Docker configurado
- [1-teoria/](../../1-teoria/) leído completo

## 🚀 Cómo ejecutar

```bash
cd starter
dart run main.dart
```

> 📝 En cada paso anota tres datos del mensaje: línea, código y qué significa con tus palabras. Los usarás en
> el cuestionario.

---

## Paso 1: tipo incorrecto

Un texto no se convierte solo en número.

Descomenta primero la línea marcada con `✗` y corre `dart analyze`:

```dart
int copies = '3';
```

Vuelve a comentarla y descomenta la versión corregida:

```dart
final copies = int.tryParse('3') ?? 0;
print('Copias: $copies');
```

✅ **Verifica**: el código del diagnóstico es `invalid_assignment`.

---

## Paso 2: nombre que no existe

Dart distingue mayúsculas y minúsculas.

Descomenta primero la línea marcada con `✗` y corre `dart analyze`:

```dart
print(Title);
```

Vuelve a comentarla y descomenta la versión corregida:

```dart
const title = 'Dune';
print('Título: $title');
```

✅ **Verifica**: el código es `undefined_identifier`.

---

## Paso 3: valor que puede ser null

El analizador te obliga a decidir qué hacer si no hay dato.

Descomenta primero la línea marcada con `✗` y corre `dart analyze`:

```dart
print(int.tryParse('x').isEven);
```

Vuelve a comentarla y descomenta la versión corregida:

```dart
print('¿Par?: ${int.tryParse('x')?.isEven ?? 'sin dato'}');
```

✅ **Verifica**: el código es `unchecked_use_of_nullable_value`. La corrección no usa `!`.

---

## Paso 4: reasignar un final

Si el valor cambia de verdad, la variable es `var`.

Descomenta primero la línea marcada con `✗` y corre `dart analyze`:

```dart
final stock = 3; stock = 2;
```

Vuelve a comentarla y descomenta la versión corregida:

```dart
var stock = 3;
stock -= 1;
print('Stock: $stock');
```

✅ **Verifica**: el código es `assignment_to_final_local`.

---

## Paso 5: división que devuelve double

`/` siempre devuelve `double`, aunque el resultado sea exacto.

Descomenta primero la línea marcada con `✗` y corre `dart analyze`:

```dart
int half = 10 / 2;
```

Vuelve a comentarla y descomenta la versión corregida:

```dart
final half = 10 ~/ 2;
print('Mitad: $half');
```

✅ **Verifica**: el mensaje es otro `invalid_assignment`: mismo código, distinta causa. Por eso se lee el texto completo.

---

## ✅ Resultado final

Con los 5 pasos completos, `dart analyze` no muestra errores y `dart run main.dart` imprime:

```text
=== Ejercicio 04: Leer Errores del Analizador ===
Copias: 3
Título: Dune
¿Par?: sin dato
Stock: 2
Mitad: 5
```
