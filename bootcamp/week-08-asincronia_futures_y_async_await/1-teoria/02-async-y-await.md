# async y await

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Qué devuelve una función marcada con `async`
- Qué hace exactamente `await`
- Cuándo usar `Future<void>` y no `void`
- Por qué el orden de los `await` cambia la duración

## 📋 Conceptos Clave

### 1. Leer de arriba hacia abajo

Encadenar `then` funciona, pero se vuelve difícil de leer. `await` suspende la función hasta que el futuro se
completa y entrega su valor:

```dart
Future<int> fetchCopies(String title) async {
  await Future<void>.delayed(const Duration(milliseconds: 20));
  return title.length;
}

Future<void> main() async {
  final copies = await fetchCopies('Dune');
  print('Copias: $copies'); // Copias: 4
}
```

Dos reglas:

- `await` solo se puede usar dentro de una función `async`
- Una función `async` siempre devuelve un `Future`. Escribes `return 4` y quien llama recibe un `Future<int>`

### 2. Qué pasa mientras espera

`await` suspende **esa función**, no el programa. El control vuelve a quien la llamó y el event loop atiende
otras tareas:

```dart
Future<void> save(String title) async {
  print('guardando $title');
  await Future<void>.delayed(const Duration(milliseconds: 20));
  print('guardado $title');
}

Future<void> main() async {
  final saving = save('Dune');
  print('main sigue trabajando');
  await saving;
  print('fin');
}
// guardando Dune
// main sigue trabajando
// guardado Dune
// fin
```

El cuerpo de `save` se ejecuta de inmediato hasta el primer `await`. Desde ahí, continúa más tarde.

### 3. `Future<void>`, no `void`

Una función asíncrona sin resultado devuelve `Future<void>`. Si la declaras `void`, nadie puede esperarla ni
enterarse de que falló:

```dart
Future<void> register(List<String> log) async {
  await Future<void>.delayed(const Duration(milliseconds: 10));
  log.add('registrado');
}

Future<void> main() async {
  final log = <String>[];
  register(log); // ✗ sin await: sigue sin esperar
  print(log); // []
  await register(log);
  print(log.length); // 2
}
```

El analizador puede avisarte: la regla `unawaited_futures` marca los futuros que nadie espera dentro de una
función `async`. No viene en `package:lints/recommended.yaml`; se activa aparte en `analysis_options.yaml`.

### 4. El orden decide la duración

```dart
Future<String> fetch(String name) =>
    Future.delayed(const Duration(milliseconds: 100), () => name);

Future<void> main() async {
  final watch = Stopwatch()..start();
  await fetch('libros');
  await fetch('socios');
  print(watch.elapsedMilliseconds >= 200); // true: una después de la otra

  watch.reset();
  final books = fetch('libros'); // ya empezó
  final members = fetch('socios'); // también
  print('${await books} y ${await members}'); // libros y socios
  print(watch.elapsedMilliseconds < 200); // true: esperaron a la vez
}
```

La operación empieza cuando **llamas** a la función, no cuando escribes `await`. Si la segunda no necesita el
resultado de la primera, inícialas juntas. En el tema 4 verás la forma segura de hacerlo: así como está, un
error en `members` mientras esperas `books` quedaría sin capturar.

## ⚠️ Errores Comunes

- Olvidar `await` y seguir con un dato que aún no está
- Declarar `void` una función `async`
- Esperar en fila operaciones que no dependen entre sí
- Marcar `async` una función que no espera nada

## 📚 Recursos Adicionales

- [dart.dev — Asynchronous programming](https://dart.dev/language/async)
- [dart.dev — Tutorial: futures, async y await](https://dart.dev/libraries/async/async-await)
- [dart.dev — unawaited_futures](https://dart.dev/tools/linter-rules/unawaited_futures)

## ✅ Checklist de Verificación

Antes de continuar, verifica que entiendes:

- [ ] Qué tipo devuelve una función `async` con `return 4`
- [ ] Qué código corre antes del primer `await`
- [ ] Cuándo empieza realmente una operación asíncrona
