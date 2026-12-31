# Timeout y Reintentos

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cómo poner un límite a una espera
- Qué sigue pasando después de un timeout
- Cómo reintentar una operación con espera creciente
- Qué fallos no se deben reintentar

## 📋 Conceptos Clave

### 1. Un límite para cada espera

Una operación externa puede no responder nunca. `timeout` devuelve un futuro que falla con `TimeoutException`
si se pasa del límite:

```dart
import 'dart:async';

Future<String> slow() => Future.delayed(const Duration(milliseconds: 200), () => 'tarde');

Future<void> main() async {
  try {
    await slow().timeout(const Duration(milliseconds: 50));
  } on TimeoutException catch (e) {
    print('Sin respuesta en ${e.duration?.inMilliseconds} ms'); // Sin respuesta en 50 ms
  }

  final value = await slow().timeout(
    const Duration(milliseconds: 50),
    onTimeout: () => 'valor guardado',
  );
  print(value); // valor guardado
}
```

`TimeoutException` está en `dart:async`. `Future` no necesita import, porque `dart:core` lo incluye.

### 2. El timeout no cancela

Dejas de **esperar**; la operación sigue. Si guardaba datos, puede terminar guardándolos después de que
informaste un fallo:

```dart
import 'dart:async';

Future<void> main() async {
  final saved = <String>[];
  Future<void> save() async {
    await Future<void>.delayed(const Duration(milliseconds: 60));
    saved.add('Dune');
  }

  try {
    await save().timeout(const Duration(milliseconds: 10));
  } on TimeoutException {
    print('falló, guardados: ${saved.length}'); // falló, guardados: 0
  }
  await Future<void>.delayed(const Duration(milliseconds: 100));
  print('después: ${saved.length}'); // después: 1
}
```

### 3. Reintentar con espera creciente

Un corte breve se resuelve intentando otra vez. Tres cuidados: un máximo de intentos, una pausa que crece y
relanzar el último error:

```dart
import 'dart:io';

Future<T> retry<T>(
  Future<T> Function() action, {
  int attempts = 3,
  Duration delay = const Duration(milliseconds: 10),
}) async {
  for (var attempt = 1; ; attempt++) {
    try {
      return await action();
    } on IOException {
      if (attempt >= attempts) rethrow;
      await Future<void>.delayed(delay * attempt);
    }
  }
}

Future<void> main() async {
  var calls = 0;
  final value = await retry(() async {
    calls++;
    if (calls < 3) throw const SocketException('red caída');
    return 'ok';
  });
  print('$value en $calls intentos'); // ok en 3 intentos
}
```

El parámetro es `Future<T> Function()`. Con un `Future<T>` ya creado, reintentar no tendría sentido: solo se
completa una vez.

### 4. Qué no reintentar

| Fallo | ¿Reintentar? | Por qué |
|---|---|---|
| Red caída, servidor ocupado, timeout de lectura | Sí | Puede ser pasajero |
| Dato con formato inválido, permiso denegado | No | Dará el mismo resultado |
| `StateError`, `TypeError` y demás `Error` | No | Es un bug: corrígelo |
| Timeout de una escritura (pago, préstamo) | Con cuidado | Pudo haberse completado: lo repetirías |

El último caso exige que la operación sea **idempotente**: repetirla deja el mismo resultado que hacerla una vez.
Suele lograrse con un identificador de operación que el servidor reconoce.

## ⚠️ Errores Comunes

- Esperar una operación externa sin límite
- Creer que el timeout detuvo la operación
- Reintentar un dato inválido
- Reintentar sin máximo o sin pausa
- Repetir una escritura que quizá ya se hizo

## 📚 Recursos Adicionales

- [API — Future.timeout](https://api.dart.dev/dart-async/Future/timeout.html)
- [API — TimeoutException](https://api.dart.dev/dart-async/TimeoutException-class.html)

## ✅ Checklist de Verificación

Antes de continuar, verifica que entiendes:

- [ ] Qué hace una operación después de su timeout
- [ ] Por qué `retry` recibe una función
- [ ] Qué significa que una operación sea idempotente
