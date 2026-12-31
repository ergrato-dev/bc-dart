# StreamController

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cuándo hace falta un `StreamController` y cuándo basta `async*`
- Qué partes conviene exponer y cuáles ocultar
- Qué diferencia hay entre suscripción única y broadcast
- Por qué hay que cerrarlo

## 📋 Conceptos Clave

### 1. Emitir desde fuera de una función

Con `async*` el generador decide cuándo emitir. Si los valores nacen en otro lugar, como un método que alguien
llama, necesitas un `StreamController`: una entrada para agregar y una salida para escuchar.

```dart
import 'dart:async';

Future<void> main() async {
  final controller = StreamController<String>();
  controller.add('Dune');
  controller.add('1984');
  unawaited(controller.close());
  print(await controller.stream.toList()); // [Dune, 1984]
}
```

El controlador guarda los valores hasta que alguien escucha. Con `close()` se emite el cierre; después, `add`
lanza `StateError`.

### 2. Expón el stream, oculta el controlador

Quien recibe el controlador puede emitir o cerrarlo. Entrega solo el stream:

```dart
import 'dart:async';

class LoanDesk {
  final _loans = StreamController<String>.broadcast();

  Stream<String> get loans => _loans.stream;

  void lend(String title) {
    if (title.trim().isEmpty) throw ArgumentError.value(title, 'title', 'vacío');
    _loans.add(title);
  }

  Future<void> close() => _loans.close();
}

Future<void> main() async {
  final desk = LoanDesk();
  final received = desk.loans.toList();
  desk
    ..lend('Dune')
    ..lend('Momo');
  await desk.close();
  print(await received); // [Dune, Momo]
}
```

La única forma de emitir es `lend`, que valida. Es la misma idea del campo privado con getter de la semana 4.

### 3. Broadcast: varios oyentes

| | `StreamController()` | `StreamController.broadcast()` |
|---|---|---|
| Oyentes | uno | varios a la vez |
| Sin oyentes | guarda los valores | **los descarta** |
| Uso típico | leer una fuente completa | avisar cambios |

```dart
import 'dart:async';

Future<void> main() async {
  final events = StreamController<String>.broadcast();
  events.add('nadie me oye');

  final screen = events.stream.toList();
  final log = events.stream.length;
  events.add('Dune prestado');
  await events.close();

  print(await screen); // [Dune prestado]
  print(await log); // 1
}
```

El primer aviso se perdió. Con un stream broadcast, **escucha antes de emitir**.

### 4. Cerrar y elegir

Un controlador sin cerrar deja esperando a quien usa `await for` o `toList`. La clase que lo crea es la
responsable de cerrarlo, en un método `close` o `dispose`. La regla `close_sinks` del analizador ayuda a
detectar olvidos.

Antes de usar un controlador, pregúntate si hace falta:

- ¿Los valores salen de un bucle o de otro stream? `async*`
- ¿Solo transformas un stream? `map`, `where`, `transform`
- ¿Los valores nacen en llamadas a métodos o callbacks? `StreamController`

## ⚠️ Errores Comunes

- Exponer el controlador en lugar de su stream
- Emitir en un broadcast antes de que alguien escuche
- Olvidar `close`
- Llamar a `add` después de cerrar
- Usar un controlador donde bastaba `async*`

## 📚 Recursos Adicionales

- [API — StreamController](https://api.dart.dev/dart-async/StreamController-class.html)
- [dart.dev — Creating streams](https://dart.dev/libraries/async/creating-streams)
- [dart.dev — close_sinks](https://dart.dev/tools/linter-rules/close_sinks)

## ✅ Checklist de Verificación

Antes de continuar, verifica que entiendes:

- [ ] Qué pasa con un valor emitido sin oyentes, en cada tipo
- [ ] Por qué se oculta el controlador
- [ ] Cuándo basta `async*`
