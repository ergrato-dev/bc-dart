# Ejercicio 04 — Funciones de Orden Superior

> Pasarás funciones como argumento y construirás funciones que devuelven funciones.

## 🎯 Objetivos

- Escribir el tipo de una función que recibe otra
- Crear reglas configurables con closures
- Combinar funciones pequeñas

## 📋 Requisitos

- Dart SDK local o Docker configurado
- [1-teoria/](../../1-teoria/) leído completo

## 🚀 Cómo ejecutar

```bash
cd starter
dart run main.dart
```

---

## Paso 1: recibir una función

`repeat` no sabe qué hará en cada vuelta: lo decide quien la llama.

```dart
void repeat(int times, void Function(int) action) {
  for (var i = 1; i <= times; i++) {
    action(i);
  }
}

repeat(2, (i) => print('Aviso $i enviado'));
```

**Descomenta la sección `PASO 1`.**

✅ **Verifica**: dos avisos numerados.

---

## Paso 2: devolver una regla configurada

Cada llamada a `longerThan` crea una regla con su propio límite.

```dart
bool Function(int) longerThan(int limit) =>
    (days) => days > limit;

final isLate = longerThan(15);
final isVeryLate = longerThan(60);
print('20 días: tarde ${isLate(20)}, muy tarde ${isVeryLate(20)}');
```

**Descomenta la sección `PASO 2`.**

✅ **Verifica**: `true` y `false`: mismo dato, dos reglas.

---

## Paso 3: combinar reglas

`both` recibe dos reglas y devuelve otra. No sabe nada de días ni de libros.

```dart
bool Function(int) both(bool Function(int) a, bool Function(int) b) =>
    (n) => a(n) && b(n);

final needsCall = both(longerThan(15), (days) => days.isEven);
print('20 días: ${needsCall(20)}, 21 días: ${needsCall(21)}');
```

**Descomenta la sección `PASO 3`.**

✅ **Verifica**: `true` y `false`.

---

## Paso 4: un closure con estado

`total` vive entre llamadas, pero nadie de fuera puede alterarlo.

```dart
int Function(int) makeAccumulator() {
  var total = 0;
  return (amount) => total += amount;
}

final addFee = makeAccumulator();
addFee(500);
print('Total: ${addFee(1500)}');
```

**Descomenta la sección `PASO 4`.**

✅ **Verifica**: 2000. Crea otro acumulador: empieza en 0.

---

## ✅ Resultado final

Con los 4 pasos completos, `dart analyze` no muestra errores y `dart run main.dart` imprime:

```text
=== Ejercicio 04: Funciones de Orden Superior ===
Aviso 1 enviado
Aviso 2 enviado
20 días: tarde true, muy tarde false
20 días: true, 21 días: false
Total: 2000
```
