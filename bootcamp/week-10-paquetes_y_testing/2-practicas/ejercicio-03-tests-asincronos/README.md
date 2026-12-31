# Ejercicio 03 — Tests Asíncronos

> Probarás futuros, streams y código que depende de la hora, sin esperas ni resultados al azar.

## 🎯 Objetivos

- Preparar cada test con `setUp`
- Comprobar errores con `expectLater`
- Probar un stream con `emitsInOrder`
- Fijar el reloj

## 📋 Requisitos

- Dart SDK local o Docker configurado
- [1-teoria/](../../1-teoria/) leído completo

## 🚀 Cómo ejecutar

```bash
cd starter
dart pub get
dart test
```

El código que vas a probar está en `lib/loan_desk.dart`. Léelo primero: recibe el reloj en su constructor.

---

## Paso 1: preparar cada test

`setUp` crea una mesa nueva con la fecha fija en el 20 de enero de 2026. `addTearDown` la cierra al terminar.

```dart
setUp(() {
  desk = LoanDesk(now: () => DateTime.utc(2026, 1, 20));
  addTearDown(desk.close);
});
```

**Descomenta los imports y la sección `PASO 1` de `test/loan_desk_test.dart`.**

✅ **Verifica**: el test pasa hoy y pasará dentro de un año. Quita `now: ...`: falla, porque usa la hora real. Restáuralo.

---

## Paso 2: errores asíncronos

El fallo llega dentro del `Future`. `expectLater` lo espera y `having` revisa el mensaje.

```dart
await expectLater(
  desk.lend('Dune'),
  throwsA(isA<StateError>().having((e) => e.message, 'message', contains('Dune'))),
);
```

**Descomenta la sección `PASO 2`.**

✅ **Verifica**: dos tests en verde.

---

## Paso 3: cada test empieza de cero

El test anterior prestó `Dune`. Este también, y no falla: recibió otra mesa.

```dart
await expectLater(desk.lend('Dune'), completes);
```

**Descomenta la sección `PASO 3`.**

✅ **Verifica**: tres en verde. Corre `dart test --test-randomize-ordering-seed=random`: el orden no importa.

---

## Paso 4: la secuencia de un stream

El stream es broadcast: la expectativa se crea **antes** de emitir y se espera al final.

```dart
final expectation = expectLater(
  desk.events,
  emitsInOrder(['prestado: Dune', 'prestado: Momo', emitsDone]),
);
```

**Descomenta la sección `PASO 4`.**

✅ **Verifica**: cuatro en verde.

---

## ✅ Resultado final

Con los 4 pasos completos, `dart analyze` no muestra errores y `dart test` termina con los 4 tests en verde (`All tests passed!`).
