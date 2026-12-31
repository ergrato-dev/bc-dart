# Ejercicio 04 — Dobles de Prueba

> Probarás un servicio sin enviar correos ni consultar una base real.

## 🎯 Objetivos

- Escribir un fake a mano
- Definir respuestas y fallos con `mocktail`
- Comprobar que algo se llamó, o que no

## 📋 Requisitos

- Dart SDK local o Docker configurado
- [1-teoria/](../../1-teoria/) leído completo

## 🚀 Cómo ejecutar

```bash
cd starter
dart pub get
dart test
```

El código que vas a probar está en `lib/reminder_service.dart`. Recibe sus dos dependencias en el constructor.

---

## Paso 1: un fake y un mock

El repositorio es un fake: basta con devolver una lista. El correo es un mock, porque interesa saber si se usó. `registerFallbackValue` permite usar `any()` con `Loan`.

```dart
when(() => mailer.send(any())).thenAnswer((_) async {});
final service = ReminderService(FakeLoans([late1, onTime, late2]), mailer);
expect(await service.remindLate(), 2);
```

**Descomenta los imports, las clases y la sección `PASO 1` de `test/reminder_service_test.dart`.**

✅ **Verifica**: un test en verde. Borra la línea `when`: falla, porque el mock no sabe qué responder. Restáurala.

---

## Paso 2: comprobar a quién se avisó

`verify` confirma la llamada y `verifyNever`, que no existió.

```dart
verify(() => mailer.send(late1)).called(1);
verifyNever(() => mailer.send(onTime));
```

**Descomenta la sección `PASO 2`.**

✅ **Verifica**: dos en verde. En `lib/reminder_service.dart`, cambia `<= 0` por `< 0`: fallan los dos tests. Restáuralo.

---

## Paso 3: simular un fallo

Provocar un correo caído de verdad es difícil. Con un mock es una línea.

```dart
when(() => mailer.send(late1)).thenThrow(StateError('correo caído'));
```

**Descomenta la sección `PASO 3`.**

✅ **Verifica**: tres en verde: el segundo aviso salió aunque el primero falló.

---

## ✅ Resultado final

Con los 3 pasos completos, `dart analyze` no muestra errores y `dart test` termina con los 3 tests en verde (`All tests passed!`).
