# Transformar Streams

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cómo encadenar `map`, `where`, `take` y `asyncMap`
- Cómo convertir bytes en líneas de texto
- Cómo evitar valores repetidos seguidos
- Cómo tratar los errores sin cortar el flujo

## 📋 Conceptos Clave

### 1. Los métodos que ya conoces

`map`, `where`, `take`, `skip` y `expand` funcionan como en `Iterable`, pero devuelven otro `Stream`:

```dart
Future<void> main() async {
  final titles = Stream.fromIterable(['dune', '', 'momo', 'emma']);
  final result = titles
      .where((title) => title.isNotEmpty)
      .map((title) => title.toUpperCase())
      .take(2);
  print(await result.toList()); // [DUNE, MOMO]
}
```

Cada valor recorre la cadena completa antes de que pase el siguiente. No se crean listas intermedias.

### 2. `asyncMap`: transformar esperando

Si la transformación devuelve un `Future`, `asyncMap` lo espera antes de pasar al siguiente. Conserva el orden:

```dart
Future<int> fetchCopies(String title) async {
  await Future<void>.delayed(Duration(milliseconds: title.length * 5));
  return title.length;
}

Future<void> main() async {
  final stream = Stream.fromIterable(['Sapiens', 'Dune']);
  print(await stream.asyncMap(fetchCopies).toList()); // [7, 4]
}
```

Trabaja de uno en uno. Si necesitas varios a la vez, agrúpalos en lotes con `Future.wait`, como en la semana 8.

### 3. De bytes a líneas

Los archivos y la red entregan **trozos de bytes** cortados en cualquier punto, incluso en medio de una letra con
tilde. `transform` aplica un conversor que recuerda lo que quedó a medias:

```dart
import 'dart:convert';

Future<void> main() async {
  final bytes = utf8.encode('Año;3\nDune;5\n');
  // El corte cae en medio de la ñ, que ocupa dos bytes.
  final chunks = Stream<List<int>>.fromIterable([bytes.sublist(0, 2), bytes.sublist(2)]);

  final lines = chunks.transform(utf8.decoder).transform(const LineSplitter());
  print(await lines.toList()); // [Año;3, Dune;5]
}
```

Decodificar cada trozo por separado con `utf8.decode` lanzaría `FormatException`. La misma cadena sirve para
leer un archivo con `File.openRead()`, en la semana 11.

### 4. Repetidos seguidos

`distinct` descarta un valor igual al **anterior**. Es útil para no avisar dos veces lo mismo:

```dart
Future<void> main() async {
  final percents = Stream.fromIterable([0, 33, 33, 66, 66, 33, 100]);
  print(await percents.distinct().toList()); // [0, 33, 66, 33, 100]
}
```

El segundo `33` separado sí pasa. Para quitar todos los repetidos hace falta un `Set`.

### 5. Errores en el camino

Un error que llega por el stream se lanza en el `await for` y corta el bucle. `handleError` lo atiende antes:

```dart
import 'dart:async';

Stream<int> parseAll(List<String> raw) => Stream.fromIterable(raw).map(int.parse);

Future<void> main() async {
  try {
    await for (final n in parseAll(['1', 'x', '3'])) {
      print(n); // 1
    }
  } on FormatException {
    print('cortado'); // cortado
  }

  final tolerant = parseAll(['1', 'x', '3']).handleError(
    (Object e) => print('omitido'), // omitido
    test: (e) => e is FormatException,
  );
  print(await tolerant.toList()); // [1, 3]
}
```

`test` limita qué errores se atienden. Sin él, también ocultarías un bug.

Esto funciona porque el error nace en `map` y la fuente sigue. En un generador `async*`, una excepción sin
capturar **termina** el stream: ahí el `try` va dentro del bucle.

## ⚠️ Errores Comunes

- Decodificar cada trozo de bytes por separado
- Creer que `asyncMap` procesa varios a la vez
- Esperar que `distinct` elimine repetidos no consecutivos
- Usar `handleError` sin `test`

## 📚 Recursos Adicionales

- [dart.dev — Using streams: modify a stream](https://dart.dev/libraries/async/using-streams)
- [API — LineSplitter](https://api.dart.dev/dart-convert/LineSplitter-class.html)
- [API — Stream.handleError](https://api.dart.dev/dart-async/Stream/handleError.html)

## ✅ Checklist de Verificación

Antes de continuar, verifica que entiendes:

- [ ] Por qué `utf8.decoder` y no `utf8.decode` por trozo
- [ ] Cuándo usar `asyncMap`
- [ ] Qué diferencia hay entre un error en `map` y uno en `async*`
