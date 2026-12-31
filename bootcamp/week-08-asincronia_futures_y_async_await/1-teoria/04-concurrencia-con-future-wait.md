# Concurrencia con Future.wait

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cómo esperar varios futuros a la vez
- En qué orden llegan los resultados
- Qué pasa cuando uno falla
- Cómo limitar cuántas operaciones corren juntas

## 📋 Conceptos Clave

### 1. Esperarlos todos

![Secuencial frente a concurrente](../0-assets/02-secuencial-vs-concurrente.svg)

`Future.wait` recibe una lista de futuros y devuelve uno solo, con la lista de resultados:

```dart
Future<String> fetch(String name, int ms) =>
    Future.delayed(Duration(milliseconds: ms), () => name);

Future<void> main() async {
  final watch = Stopwatch()..start();
  final names = await Future.wait([fetch('lenta', 120), fetch('rápida', 20)]);
  print(names); // [lenta, rápida]
  print(watch.elapsedMilliseconds < 140); // true: tarda lo que la más lenta
}
```

Los resultados salen en el orden de la **lista**, no en el de llegada.

### 2. Tipos distintos: `.wait` sobre un record

Con `Future.wait` todos los elementos comparten tipo. Para mezclar tipos sin perderlos, usa un record y su
extensión `.wait`:

```dart
Future<String> fetchTitle() async => 'Dune';
Future<int> fetchCopies() async => 3;

Future<void> main() async {
  final (title, copies) = await (fetchTitle(), fetchCopies()).wait;
  print('$title: ${copies + 1}'); // Dune: 4
}
```

Si alguno falla, `.wait` espera a todos y lanza `ParallelWaitError`, que trae los valores y los errores.

### 3. Cuando uno falla

`Future.wait` se completa con el **primer** error. Las demás operaciones siguen corriendo, porque un `Future` no
se puede cancelar, pero sus resultados se pierden:

```dart
Future<int> load(int id) async {
  if (id == 2) throw StateError('sede $id sin conexión');
  return id * 10;
}

Future<void> main() async {
  try {
    await Future.wait([load(1), load(2), load(3)]);
  } on StateError catch (e) {
    print(e.message); // sede 2 sin conexión
  }

  // Cada operación atiende su propio error: no se pierde nada.
  final results = await Future.wait([
    for (final id in [1, 2, 3])
      load(id).then<int?>((value) => value).onError<StateError>((_, _) => null),
  ]);
  print(results); // [10, null, 30]
}
```

La idea útil es la segunda: **captura dentro de cada operación** y reúne después. Con `Result` queda más claro
que con `null`, porque conservas el motivo del fallo. Así lo harás en el proyecto.

### 4. No todo a la vez

Lanzar 500 consultas juntas puede saturar el servidor o que este te bloquee. Una forma simple de limitar es
trabajar por lotes:

```dart
Future<List<R>> inBatches<T, R>(
  List<T> items,
  int size,
  Future<R> Function(T item) action,
) async {
  final results = <R>[];
  for (var start = 0; start < items.length; start += size) {
    final batch = items.skip(start).take(size);
    results.addAll(await Future.wait(batch.map(action)));
  }
  return results;
}

Future<void> main() async {
  var running = 0;
  var peak = 0;
  final doubled = await inBatches([1, 2, 3, 4, 5], 2, (int n) async {
    running++;
    if (running > peak) peak = running;
    await Future<void>.delayed(const Duration(milliseconds: 10));
    running--;
    return n * 2;
  });
  print(doubled); // [2, 4, 6, 8, 10]
  print('máximo a la vez: $peak'); // máximo a la vez: 2
}
```

`batch.map(action)` es perezoso, como viste en la semana 3: las llamadas ocurren cuando `Future.wait` recorre
el iterable. Cada lote espera a su operación más lenta, un costo aceptable a cambio de simplicidad.

## ⚠️ Errores Comunes

- Un `await` dentro de un `for` cuando las operaciones son independientes
- Creer que `Future.wait` cancela las demás al fallar una
- Perder los resultados buenos por no capturar cada error
- Lanzar cientos de operaciones sin límite

## 📚 Recursos Adicionales

- [API — Future.wait](https://api.dart.dev/dart-async/Future/wait.html)
- [API — FutureRecord2 y su `.wait`](https://api.dart.dev/dart-async/FutureRecord2.html)

## ✅ Checklist de Verificación

Antes de continuar, verifica que entiendes:

- [ ] En qué orden llegan los resultados de `Future.wait`
- [ ] Qué pasa con las demás operaciones si una falla
- [ ] Cuándo conviene trabajar por lotes
