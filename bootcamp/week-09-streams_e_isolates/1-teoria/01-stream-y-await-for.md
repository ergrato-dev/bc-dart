# Stream y await for

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- En qué se diferencia un `Stream` de un `Future` y de un `Iterable`
- Cómo recorrerlo con `await for`
- Cómo resumirlo en un solo valor
- Por qué un stream normal solo se escucha una vez

## 📋 Conceptos Clave

### 1. Muchos valores a lo largo del tiempo

Un `Future` entrega un valor. Un `Stream` entrega cero, uno o muchos, cada uno cuando esté listo:

| | Un valor | Varios valores |
|---|---|---|
| **Ya disponible** | `T` | `Iterable<T>` |
| **Llega después** | `Future<T>` | `Stream<T>` |

Las líneas de un archivo grande, los mensajes de un chat o el avance de una descarga son streams.

![Eventos de un stream: datos, errores y cierre](../0-assets/01-eventos-de-un-stream.svg)

Un stream emite tres clases de evento: **datos**, **errores** y un único **cierre** (*done*).

### 2. Recorrerlo con `await for`

Es el `for` de los streams: espera cada valor y termina con el cierre. Exige una función `async`:

```dart
Future<void> main() async {
  final loans = Stream.fromIterable(['Dune', '1984', 'Momo']);
  var count = 0;
  await for (final title in loans) {
    count++;
    print('$count. $title');
  }
  print('fin');
}
// 1. Dune
// 2. 1984
// 3. Momo
// fin
```

`break` y `return` dentro del bucle dejan de escuchar y cancelan el stream.

> ⚠️ Si el stream nunca se cierra, como los clics de una interfaz, el `await for` no termina. Para esos casos usa
> `listen`, del tema 5.

### 3. Resumirlo en un valor

Un stream tiene casi los mismos métodos que un `Iterable`, pero los que producen un resultado devuelven un
`Future`:

```dart
Stream<int> copies() => Stream.fromIterable([3, 1, 4]);

Future<void> main() async {
  print(await copies().toList()); // [3, 1, 4]
  print(await copies().length); // 3
  print(await copies().first); // 3
  print(await copies().fold<int>(0, (sum, n) => sum + n)); // 8
}
```

`toList` guarda todo en memoria. Con un archivo de varios gigabytes pierdes la ventaja del stream: procesa cada
valor al llegar.

### 4. Una sola escucha

El ejemplo anterior llama a `copies()` cuatro veces a propósito: lo normal es que un stream sea de **suscripción
única**. Los que crearás con `async*` en el tema 2 lo son:

```dart
Stream<int> numbers() async* {
  yield 1;
  yield 2;
}

Future<void> main() async {
  final stream = numbers();
  print(await stream.toList()); // [1, 2]
  try {
    await stream.toList();
  } on StateError catch (e) {
    print(e.message); // Stream has already been listened to.
  }
}
```

En el tema 4 verás los streams *broadcast*, que admiten varios oyentes.

## ⚠️ Errores Comunes

- Escuchar dos veces el mismo stream de suscripción única
- Usar `await for` con un stream que nunca se cierra
- Llamar a `toList` sobre un stream enorme
- Olvidar que `first` o `length` devuelven un `Future`

## 📚 Recursos Adicionales

- [dart.dev — Using streams](https://dart.dev/libraries/async/using-streams)
- [API — Stream](https://api.dart.dev/dart-async/Stream-class.html)

## ✅ Checklist de Verificación

Antes de continuar, verifica que entiendes:

- [ ] Cuándo usar `Future` y cuándo `Stream`
- [ ] Las tres clases de evento
- [ ] Por qué falla la segunda escucha
