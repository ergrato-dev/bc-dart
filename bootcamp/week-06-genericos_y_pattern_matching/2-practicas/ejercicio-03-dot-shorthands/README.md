# Ejercicio 03 — Dot Shorthands

> Usarás el atajo `.miembro` con enums, constructores y métodos estáticos, y verás dónde no funciona.

## 🎯 Objetivos

- Usar el atajo en argumentos y variables con tipo
- Escribir un `switch` exhaustivo con atajos
- Llamar constructores con `.new` y `.nombre`
- Reconocer cuándo falta contexto

## 📋 Requisitos

- Dart SDK local o Docker configurado
- [1-teoria/](../../1-teoria/) leído completo

## 🚀 Cómo ejecutar

```bash
cd starter
dart run main.dart
```

---

## Paso 1: argumentos y variables

El parámetro y la variable declaran el tipo esperado.

```dart
const LoanStatus initial = .active;
print(initial.name);
printStatus(.overdue);
```

**Descomenta la sección `PASO 1` y el enum `LoanStatus` y la función `printStatus`, al final del archivo.**

✅ **Verifica**: `active` y `overdue`. Cambia `const LoanStatus` por `const` y lee el error. Restáuralo.

---

## Paso 2: switch exhaustivo

Cada rama usa el tipo del valor evaluado.

```dart
for (final status in LoanStatus.values) {
  print(messageFor(status));
}
```

**Descomenta la sección `PASO 2` y la función `messageFor`, al final del archivo.**

✅ **Verifica**: los tres mensajes. Borra una rama y `dart analyze` señala el caso que falta.

---

## Paso 3: constructores y estáticos

`.new` es el constructor sin nombre.

```dart
const Money fine = .new(500);
const Money none = .zero();
final Money paid = .parse('300');
print(fine.cents + none.cents + paid.cents);
```

**Descomenta la sección `PASO 3` y la clase `Money`, al final del archivo.**

✅ **Verifica**: 800.

---

## Paso 4: comparar con ==

El atajo va a la derecha.

```dart
final pending = LoanStatus.values.where((status) => status != .returned);
print(pending.map((status) => status.name).toList());
```

**Descomenta la sección `PASO 4`.**

✅ **Verifica**: los dos estados pendientes.

---

## ✅ Resultado final

Con los 4 pasos completos, `dart analyze` no muestra errores y `dart run main.dart` imprime:

```text
=== Ejercicio 03: Dot Shorthands ===
active
overdue
En préstamo
Devuelto
Vencido
800
[active, overdue]
```
