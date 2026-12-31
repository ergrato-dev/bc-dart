# Generadores async*

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cómo crear un stream con `async*` y `yield`
- Cuándo se ejecuta el cuerpo del generador
- Cómo delegar en otro stream con `yield*`
- Qué diferencia hay con `sync*`

## 📋 Conceptos Clave

### 1. Emitir con `yield`

`async*` marca una función que produce un `Stream`. Cada `yield` emite un valor y la función continúa:

```dart
Stream<int> countdown(int from) async* {
  for (var n = from; n > 0; n--) {
    await Future<void>.delayed(const Duration(milliseconds: 10));
    yield n;
  }
}

Future<void> main() async {
  await for (final n in countdown(3)) {
    print(n);
  }
  print('listo');
}
// 3
// 2
// 1
// listo
```

Cuando la función termina, el stream se cierra. Si lanza una excepción, el stream emite ese error y se cierra.

### 2. Es perezoso

El cuerpo no corre al llamar a la función, sino cuando alguien escucha. Y se detiene en cada `yield` si nadie
necesita más valores:

```dart
Stream<int> numbers() async* {
  for (var n = 1; ; n++) {
    print('produce $n');
    yield n;
  }
}

Future<void> main() async {
  final stream = numbers();
  print('todavía nada');
  print(await stream.take(2).toList());
}
// todavía nada
// produce 1
// produce 2
// [1, 2]
```

El bucle es infinito y el programa termina: `take(2)` cancela después del segundo valor.

### 3. Delegar con `yield*`

`yield*` emite todos los valores de otro stream, sin escribir un bucle:

```dart
Stream<String> shelf(String name, List<String> titles) async* {
  yield '== $name ==';
  yield* Stream.fromIterable(titles);
}

Stream<String> catalog() async* {
  yield* shelf('Ficción', ['Dune']);
  yield* shelf('Ensayo', ['Sapiens']);
}

Future<void> main() async => print(await catalog().join(', '));
// == Ficción ==, Dune, == Ensayo ==, Sapiens
```

`yield*` con un stream que falla deja pasar el error y **continúa**. Con `await for`, el error detiene la
función. Elige según lo que quieras que ocurra.

### 4. `sync*`, el hermano síncrono

Si los valores no requieren esperar, `sync*` devuelve un `Iterable` perezoso:

```dart
Iterable<int> evens(int max) sync* {
  for (var n = 2; n <= max; n += 2) {
    yield n;
  }
}

void main() => print(evens(8).toList()); // [2, 4, 6, 8]
```

| Marca | Devuelve | Se recorre con |
|---|---|---|
| `async` | `Future<T>` | `await` |
| `sync*` | `Iterable<T>` | `for` |
| `async*` | `Stream<T>` | `await for` |

> 💡 **Comparación con otros lenguajes**: es el `async function*` de JavaScript y el generador asíncrono de Python.

## ⚠️ Errores Comunes

- Esperar que el generador trabaje sin que nadie lo escuche
- Usar `return valor` en lugar de `yield valor`
- Escribir `yield otroStream` cuando querías `yield* otroStream`
- Usar `async*` para valores que ya están en memoria

## 📚 Recursos Adicionales

- [dart.dev — Generators](https://dart.dev/language/functions#generators)
- [dart.dev — Creating streams](https://dart.dev/libraries/async/creating-streams)

## ✅ Checklist de Verificación

Antes de continuar, verifica que entiendes:

- [ ] Cuándo empieza a correr un generador
- [ ] Qué hace `yield*`
- [ ] Qué devuelve cada una de las tres marcas
