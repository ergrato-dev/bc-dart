# Suscripciones y Cancelación

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Qué devuelve `listen` y qué permite hacer
- Cómo cancelar y por qué es necesario
- Cómo se pausa un stream
- Dónde limpiar los recursos de un generador

## 📋 Conceptos Clave

### 1. `listen` no espera

`await for` detiene la función hasta el cierre. `listen` registra funciones y vuelve de inmediato:

```dart
import 'dart:async';

Future<void> main() async {
  final finished = Completer<void>();
  Stream.fromIterable([1, 2]).listen(
    (n) => print('dato $n'),
    onError: (Object e) => print('error $e'),
    onDone: finished.complete,
  );
  print('listen ya volvió');
  await finished.future;
  print('cerrado');
}
// listen ya volvió
// dato 1
// dato 2
// cerrado
```

Si omites `onError` y llega un error, nadie lo atiende y el programa termina, igual que con un `Future` sin
esperar.

### 2. Cancelar

`listen` devuelve una `StreamSubscription`. Mientras exista, el stream sigue trabajando y mantiene en memoria todo
lo que usan sus funciones:

```dart
import 'dart:async';

Future<void> main() async {
  final ticks = Stream<int>.periodic(const Duration(milliseconds: 10), (n) => n);
  final received = <int>[];
  final subscription = ticks.listen(received.add);

  await Future<void>.delayed(const Duration(milliseconds: 100));
  await subscription.cancel();
  final count = received.length;

  await Future<void>.delayed(const Duration(milliseconds: 50));
  print(received.length == count); // true: no llegó nada más
}
```

Sin `cancel`, este programa no terminaría nunca. En una app, una pantalla cerrada seguiría recibiendo datos: es una
**fuga de memoria**.

La regla es simple: quien llama a `listen` guarda la suscripción y la cancela.

### 3. `finally` en el generador

Al cancelar, un generador `async*` se detiene en su `yield` y ejecuta sus `finally`. Es el lugar para cerrar
archivos o conexiones:

```dart
Stream<int> readPages() async* {
  print('abre');
  try {
    for (var page = 1; page <= 100; page++) {
      yield page;
    }
  } finally {
    print('cierra');
  }
}

Future<void> main() async {
  await for (final page in readPages()) {
    if (page == 2) break;
  }
  print('terminado');
}
// abre
// cierra
// terminado
```

`break` canceló la suscripción por ti. `take` y `first` también cancelan.

### 4. Pausar

Si el oyente no da abasto, puede pausar. Con `await for` ocurre solo: no se pide el siguiente valor hasta terminar
el cuerpo del bucle. Con `listen` se hace a mano:

```dart
import 'dart:async';

Future<void> main() async {
  final received = <int>[];
  final subscription = Stream.fromIterable([1, 2, 3]).listen(received.add);

  subscription.pause();
  await Future<void>.delayed(const Duration(milliseconds: 20));
  print(received); // []

  subscription.resume();
  await subscription.asFuture<void>();
  print(received); // [1, 2, 3]
}
```

> ⚠️ `listen((x) async { ... })` **no** espera a tu función: los valores se atienden todos a la vez y sus errores se
> escapan. Si el tratamiento es asíncrono, usa `await for` o `asyncMap`.

## ⚠️ Errores Comunes

- Llamar a `listen` y perder la suscripción
- Omitir `onError`
- Pasar una función `async` a `listen` creyendo que la espera
- Dejar un recurso abierto por no usar `finally` en el generador

## 📚 Recursos Adicionales

- [API — StreamSubscription](https://api.dart.dev/dart-async/StreamSubscription-class.html)
- [dart.dev — cancel_subscriptions](https://dart.dev/tools/linter-rules/cancel_subscriptions)

## ✅ Checklist de Verificación

Antes de continuar, verifica que entiendes:

- [ ] Quién debe cancelar una suscripción
- [ ] Qué se ejecuta en un generador al cancelarlo
- [ ] Por qué `listen` con función `async` es peligroso
