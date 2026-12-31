# Errores Asíncronos

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cómo capturar el error de un `Future` con `try`/`catch`
- Por qué un `try` sin `await` no captura nada
- Qué ocurre con un error que nadie espera
- Cómo llevar un fallo asíncrono a `Result`

## 📋 Conceptos Clave

### 1. `await` convierte el error en excepción

Un futuro que falla no interrumpe nada por sí solo. Al hacer `await`, su error se lanza en ese punto, y sirve
todo lo de la semana 7:

```dart
Future<int> fetchCopies(String title) async {
  await Future<void>.delayed(const Duration(milliseconds: 10));
  if (title.isEmpty) throw const FormatException('título vacío');
  return 3;
}

Future<void> main() async {
  try {
    print(await fetchCopies(''));
  } on FormatException catch (e) {
    print('Error: ${e.message}'); // Error: título vacío
  } finally {
    print('consulta cerrada'); // consulta cerrada
  }
}
```

`on`, `catch`, `rethrow` y `finally` funcionan igual. `finally` también puede llevar `await`.

### 2. La trampa: `return` sin `await`

```dart
Future<int> fails() async => throw StateError('sin conexión');

Future<int> wrong() async {
  try {
    return fails(); // ✗ sale del try antes de que falle
  } on StateError {
    return 0;
  }
}

Future<int> right() async {
  try {
    return await fails();
  } on StateError {
    return 0;
  }
}

Future<void> main() async {
  print(await right()); // 0
  try {
    await wrong();
  } on StateError catch (e) {
    print('se escapó: ${e.message}'); // se escapó: sin conexión
  }
}
```

Dentro de un `try`, escribe siempre `return await`. Fuera de él, `return futuro` es suficiente.

### 3. El error que nadie espera

Si un futuro falla y nadie lo espera, el error llega al nivel más alto y **termina el programa** con código 255.
No importa que `main` tenga un `try`:

```dart
import 'dart:async';

Future<void> notify() async => throw StateError('correo caído');

Future<void> main() async {
  unawaited(notify().catchError((Object e) => print('aviso perdido: $e')));
  await Future<void>.delayed(const Duration(milliseconds: 10));
  print('el programa sigue');
}
// aviso perdido: Bad state: correo caído
// el programa sigue
```

- `unawaited` declara que no esperas ese futuro **a propósito**. No captura nada
- `catchError` atiende el fallo. Sin él, este programa moriría

### 4. De un `Future` que falla a un `Result`

El patrón de la semana 7 se combina con `Future`: la función nunca falla para los errores esperados, y quien la
llama está obligado a revisar el resultado:

```dart
sealed class Result<T> {
  const Result();
}

class Ok<T> extends Result<T> {
  const Ok(this.value);
  final T value;
}

class Err<T> extends Result<T> {
  const Err(this.message);
  final String message;
}

Future<Result<T>> attempt<T>(Future<T> Function() action) async {
  try {
    return Ok(await action());
  } on FormatException catch (e) {
    return Err(e.message);
  }
}

Future<void> main() async {
  final result = await attempt<int>(() async => throw const FormatException('línea rota'));
  print(switch (result) {
    Ok(:final value) => 'Valor: $value',
    Err(:final message) => 'Error: $message',
  }); // Error: línea rota
}
```

`attempt` recibe una **función**, no un futuro. Así la operación empieza dentro del `try`, y también se puede
repetir, como verás en los reintentos.

## ⚠️ Errores Comunes

- `return` sin `await` dentro de un `try`
- Poner `try` alrededor de una llamada sin `await`
- Usar `unawaited` creyendo que silencia los errores
- Capturar todo con `catch (e)` y ocultar un bug

## 📚 Recursos Adicionales

- [dart.dev — Futures and error handling](https://dart.dev/libraries/async/futures-error-handling)
- [API — unawaited](https://api.dart.dev/dart-async/unawaited.html)

## ✅ Checklist de Verificación

Antes de continuar, verifica que entiendes:

- [ ] Por qué `return await` importa dentro de un `try`
- [ ] Qué hace un programa con un error que nadie espera
- [ ] Por qué `attempt` recibe una función
