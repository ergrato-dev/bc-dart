# Ejercicio 03 — Componer Results

> Encadenarás operaciones con `then` y `map`, y distinguirás entre detenerse en el primer error y reunirlos todos.

## 🎯 Objetivos

- Transformar un valor con `map`
- Encadenar pasos que devuelven `Result` con `then`
- Convertir una excepción esperada en `Err`
- Reunir varios errores independientes

## 📋 Requisitos

- Dart SDK local o Docker configurado
- [1-teoria/](../../1-teoria/) leído completo

## 🚀 Cómo ejecutar

```bash
cd starter
dart run main.dart
```

---

## Paso 1: transformar con map

El cálculo de la multa no puede fallar.

```dart
print(show(parseDays('3').map((days) => days * 500)));
print(show(parseDays('abc').map((days) => days * 500)));
```

**Descomenta la sección `PASO 1` y la jerarquía `Result` con las funciones `parseDays` y `show`, al final del archivo.**

✅ **Verifica**: `Ok: 1500` y el error de formato: `map` no se ejecutó en el segundo caso.

---

## Paso 2: encadenar con then

`checkRange` también devuelve un `Result`.

```dart
for (final raw in ['3', '99', 'abc']) {
  print(show(parseDays(raw).then(checkRange).map((days) => days * 500)));
}
```

**Descomenta la sección `PASO 2` y la función `checkRange`, al final del archivo.**

✅ **Verifica**: un resultado y dos errores distintos. Cambia `then` por `map` y lee el error del analizador. Restáuralo.

---

## Paso 3: de excepción a Result

`DateTime.parse` lanza `FormatException`. `parseDate` la convierte en `Err`.

```dart
print(show(parseDate('2027-01-15').map((date) => date.year)));
print(show(parseDate('mañana').map((date) => date.year)));
```

**Descomenta la sección `PASO 3` y la función `parseDate`, al final del archivo.**

✅ **Verifica**: `Ok: 2027` y un error, sin que el programa se detenga.

---

## Paso 4: reunir todos los errores

Las reglas son independientes: se revisan todas.

```dart
print(errorsIn(title: '', copies: 200));
print(errorsIn(title: 'Dune', copies: 3));
```

**Descomenta la sección `PASO 4` y la función `errorsIn`, al final del archivo.**

✅ **Verifica**: dos errores en la primera línea y una lista vacía en la segunda.

---

## ✅ Resultado final

Con los 4 pasos completos, `dart analyze` no muestra errores y `dart run main.dart` imprime:

```text
=== Ejercicio 03: Componer Results ===
Ok: 1500
Error: "abc" no es un número
Ok: 1500
Error: 99 está fuera de rango
Error: "abc" no es un número
Ok: 2027
Error: "mañana" no es una fecha
[El título está vacío, Máximo 100 copias]
[]
```
