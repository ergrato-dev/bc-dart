# JSON: Decodificar y Validar

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Qué tipos produce `jsonDecode`
- Por qué no se debe confiar en su forma
- Cómo validar con patrones de mapa
- Cómo dar un error que diga qué campo falló

## 📋 Conceptos Clave

### 1. De texto a objetos de Dart

JSON es el formato de texto más usado para intercambiar datos. `dart:convert` lo traduce en los dos sentidos:

```dart
import 'dart:convert';

void main() {
  final Object? data = jsonDecode('{"title": "Dune", "copies": 3, "tags": ["ficción"]}');
  print(data is Map<String, dynamic>); // true
  print(jsonEncode({'title': 'Dune', 'copies': 3})); // {"title":"Dune","copies":3}
}
```

| JSON | Dart |
|---|---|
| objeto `{}` | `Map<String, dynamic>` |
| arreglo `[]` | `List<dynamic>` |
| `3` y `3.0` | `int` y `double` |
| texto, `true`, `null` | `String`, `bool`, `null` |

`jsonDecode` devuelve `dynamic`: el analizador deja de ayudarte. Guárdalo en `Object?` y te obligará a comprobar
antes de usar.

### 2. Los datos externos mienten

Un archivo editado a mano o una API que cambió pueden traer cualquier cosa. Con un *cast* directo, el error no dice
qué pasó:

```dart
import 'dart:convert';

void main() {
  final Object? data = jsonDecode('{"title": "Dune", "copies": "tres"}');
  try {
    final copies = (data as Map<String, dynamic>)['copies'] as int; // ✗
    print(copies);
  } on TypeError {
    print('TypeError: no dice qué campo ni qué registro'); // TypeError: no dice qué campo ni qué registro
  }
}
```

Además, `TypeError` es un `Error`: indica un bug tuyo, no un dato ajeno mal formado. Un dato inválido es esperable y
le corresponde una `Exception`.

### 3. Validar con un patrón

El patrón de mapa de la semana 6 comprueba forma y tipos en un paso:

```dart
import 'dart:convert';

String describe(String raw) {
  final Object? data = jsonDecode(raw);
  return switch (data) {
    {'title': final String title, 'copies': final int copies} when copies >= 0 =>
      '$title: $copies',
    _ => 'registro inválido',
  };
}

void main() {
  print(describe('{"title": "Dune", "copies": 3, "extra": true}')); // Dune: 3
  print(describe('{"title": "Dune", "copies": -1}')); // registro inválido
  print(describe('[1, 2]')); // registro inválido
}
```

Los campos de más se ignoran, así que un productor puede agregar datos sin romperte.

### 4. Decir qué campo falló

«Registro inválido» no ayuda a corregir un archivo de mil líneas. Una función pequeña da mejores mensajes:

```dart
import 'dart:convert';

/// Lee el campo [key] como [T], o explica qué llegó.
T readField<T>(Map<String, Object?> json, String key) => switch (json[key]) {
  final T value => value,
  null => throw FormatException('falta "$key"'),
  final other => throw FormatException('"$key" debe ser $T y es ${other.runtimeType}'),
};

void main() {
  final json = jsonDecode('{"title": "Dune", "copies": "tres"}') as Map<String, Object?>;
  print(readField<String>(json, 'title')); // Dune
  for (final key in ['copies', 'year']) {
    try {
      readField<int>(json, key);
    } on FormatException catch (e) {
      print(e.message);
    }
  }
}
// "copies" debe ser int y es String
// falta "year"
```

`jsonDecode` también lanza `FormatException` si el texto no es JSON. Un solo `on FormatException` cubre los dos casos.

## ⚠️ Errores Comunes

- Usar `as` sobre datos externos
- Dejar el resultado de `jsonDecode` como `dynamic`
- Capturar `TypeError` para validar
- Un mensaje que no dice qué campo falló
- Aceptar un valor del tipo correcto pero imposible, como −1 copias

## 📚 Recursos Adicionales

- [dart.dev — Using JSON](https://dart.dev/libraries/serialization/json)
- [API — jsonDecode](https://api.dart.dev/dart-convert/jsonDecode.html)
- [dart.dev — Validating incoming JSON](https://dart.dev/language/patterns)

## ✅ Checklist de Verificación

Antes de continuar, verifica que entiendes:

- [ ] Qué tipo tiene un objeto JSON en Dart
- [ ] Por qué no sirve `as` para validar
- [ ] Qué lanza `jsonDecode` con un texto roto
