# Ejercicio 02 — Primeros Tests

> Escribirás tus primeros tests y encontrarás un error real con ellos.

## 🎯 Objetivos

- Escribir tests con nombres que describen comportamiento
- Elegir el matcher adecuado
- Probar los límites y corregir el bug que revelan

## 📋 Requisitos

- Dart SDK local o Docker configurado
- [1-teoria/](../../1-teoria/) leído completo

## 🚀 Cómo ejecutar

```bash
cd starter
dart pub get
dart test
```

El código que vas a probar está en `lib/fine.dart`. Tiene un error: no lo busques todavía, lo encontrará un test.

---

## Paso 1: el primer test

El nombre dice qué debe ocurrir. Preparar, actuar y comprobar caben aquí en una línea.

```dart
test('cobra 500 por cada día de retraso', () {
  expect(fineFor(3), 1500);
});
```

**Descomenta los imports y la sección `PASO 1` de `test/fine_test.dart`.**

✅ **Verifica**: `All tests passed!`. Cambia `1500` por `1000` y lee el fallo: *Expected* es tu test y *Actual*, el código. Restáuralo.

---

## Paso 2: matchers

Para comprobar que algo lanza, pasa una función. Para decimales, usa un margen.

```dart
expect(() => fineFor(-1), throwsArgumentError);
expect(share(1000, 3), closeTo(333.33, 0.01));
```

**Descomenta la sección `PASO 2`.**

✅ **Verifica**: tres tests en verde. Quita `() =>`: el test falla, porque la excepción ocurre antes de `expect`. Restáuralo.

---

## Paso 3: los límites encuentran el bug

El tope se alcanza a los 10 días. Se prueban 10, 11 y 12: justo donde el código cambia de rama.

```dart
const cases = [(0, 0), (1, 500), (10, 5000), (11, 5000), (12, 5000)];
for (final (daysLate, expected) in cases) {
  test('$daysLate días cuestan $expected', () => expect(fineFor(daysLate), expected));
}
```

**Descomenta la sección `PASO 3`.**

✅ **Verifica**: **un test falla**: `11 días cuestan 5000`, con *Actual* `5500`. Es lo esperado: encontraste el error.

---

## Paso 4: corregir

Ya tienes un test en rojo que describe el problema. Corrige el código, no el test.

```dart
// lib/fine.dart
if (daysLate > 10) return 5000;
```

**En `lib/fine.dart`, cambia `11` por `10`.**

✅ **Verifica**: los 8 tests en verde. Ese error no puede volver sin que te enteres.

---

## ✅ Resultado final

Con los 4 pasos completos, `dart analyze` no muestra errores y `dart test` termina con los 8 tests en verde (`All tests passed!`).
