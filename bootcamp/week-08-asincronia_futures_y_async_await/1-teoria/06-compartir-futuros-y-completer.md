# Compartir Futuros y Completer

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cómo evitar que dos llamadas repitan la misma carga
- Por qué conviene guardar el `Future` y no el valor
- Cómo envolver una API de callbacks con `Completer`
- Cuándo no usar `Completer`

## 📋 Conceptos Clave

### 1. La carga duplicada

Dos partes del programa piden el mismo dato casi a la vez. Si guardas solo el valor, la segunda llega antes de
que exista y carga de nuevo. Guarda el **futuro**:

```dart
class CatalogCache {
  CatalogCache(this._load);

  final Future<List<String>> Function() _load;
  Future<List<String>>? _pending;

  Future<List<String>> get() => _pending ??= _load();
}

Future<void> main() async {
  var loads = 0;
  final cache = CatalogCache(() async {
    loads++;
    await Future<void>.delayed(const Duration(milliseconds: 20));
    return ['Dune', '1984'];
  });

  final results = await Future.wait([cache.get(), cache.get()]);
  print('${results.length} respuestas, $loads carga'); // 2 respuestas, 1 carga
}
```

Un futuro completado se puede esperar cuantas veces quieras: entrega siempre el mismo valor.

### 2. No guardes un fallo para siempre

Con el código anterior, si la primera carga falla, todas las siguientes reciben ese error. Olvida el futuro
cuando falle:

```dart
class Cache<T> {
  Cache(this._load);

  final Future<T> Function() _load;
  Future<T>? _pending;

  Future<T> get() => _pending ??= _loadOrForget();

  Future<T> _loadOrForget() async {
    try {
      return await _load();
    } catch (_) {
      _pending = null;
      rethrow;
    }
  }
}

Future<void> main() async {
  var calls = 0;
  final cache = Cache(() async {
    calls++;
    await Future<void>.delayed(const Duration(milliseconds: 5));
    if (calls == 1) throw StateError('primer intento');
    return 'catálogo';
  });

  try {
    await cache.get();
  } on StateError catch (e) {
    print(e.message); // primer intento
  }
  print(await cache.get()); // catálogo
}
```

Aquí `catch (_)` es correcto: no oculta el error, limpia y lo relanza.

### 3. `Completer`: un futuro que completas tú

Algunas API avisan con una función en lugar de devolver un `Future`. `Completer` hace de puente:

```dart
import 'dart:async';

// API antigua: avisa con callbacks.
void scanBarcode(String code, {required void Function(String) onRead, required void Function() onFail}) {
  Timer(const Duration(milliseconds: 10), () => code.isEmpty ? onFail() : onRead(code));
}

Future<String> scan(String code) {
  final completer = Completer<String>();
  scanBarcode(
    code,
    onRead: completer.complete,
    onFail: () => completer.completeError(const FormatException('código ilegible')),
  );
  return completer.future;
}

Future<void> main() async {
  print(await scan('978-0441')); // 978-0441
  try {
    await scan('');
  } on FormatException catch (e) {
    print(e.message); // código ilegible
  }
}
```

Se completa **una** vez: una segunda llamada a `complete` lanza `StateError`. Y si ningún camino lo completa,
quien espera se queda ahí para siempre.

### 4. Cuándo no usarlo

Si ya tienes un `Future`, no lo envuelvas. `async`/`await` hace lo mismo y propaga los errores solo:

| Situación | Usa |
|---|---|
| La API ya devuelve `Future` | `async` / `await` |
| La API avisa con callbacks | `Completer` |
| Valor inmediato donde se pide un `Future` | `Future.value(x)` |
| Muchos avisos en el tiempo, no uno | `Stream` (semana 9) |

## ⚠️ Errores Comunes

- Guardar el valor y no el futuro, y cargar dos veces
- Dejar en caché un futuro que falló
- Envolver con `Completer` algo que ya devuelve `Future`
- Olvidar `completeError` y dejar la espera colgada

## 📚 Recursos Adicionales

- [API — Completer](https://api.dart.dev/dart-async/Completer-class.html)
- [dart.dev — Effective Dart: asynchrony](https://dart.dev/effective-dart/usage#asynchrony)

## ✅ Checklist de Verificación

Antes de continuar, verifica que entiendes:

- [ ] Por qué guardar el futuro evita la carga doble
- [ ] Qué hacer con un futuro que falló
- [ ] Cuándo hace falta un `Completer`
