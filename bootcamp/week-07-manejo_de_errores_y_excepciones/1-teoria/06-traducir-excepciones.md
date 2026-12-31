# Traducir Excepciones y Leer su Rastro

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cómo leer un stack trace y encontrar tu línea
- Por qué conviene traducir una excepción técnica a una de tu dominio
- Cómo conservar la causa y el rastro original
- Qué información no debe salir en un mensaje de error

## 📋 Conceptos Clave

### 1. Leer un stack trace

```text
Unhandled exception:
FormatException: Invalid radix-10 number (at character 1)
x
^
#0      int._handleFormatError (dart:core-patch/integers_patch.dart)
#1      int.parse (dart:core-patch/integers_patch.dart)
#2      parseCopies (file:///app/lib/parser.dart:4:35)
#3      main (file:///app/bin/main.dart:8:9)
```

Se lee de arriba hacia abajo:

1. **Tipo y mensaje**: qué pasó
2. **#0**: dónde se lanzó. Suele ser código del SDK
3. **La primera línea con un archivo tuyo** (`#2`): por ahí empieza la búsqueda. `4:35` es línea y columna
4. **Las siguientes**: quién llamó a quién, hasta `main`

### 2. Traducir en la frontera

`FormatException` no dice qué línea del archivo estaba mal ni qué intentabas leer. Quien usa tu función
tampoco debería depender de que por dentro uses `int.parse`.

```dart
class RecordFormatException implements Exception {
  const RecordFormatException(this.line, this.cause);

  final String line;
  final Object cause;

  @override
  String toString() => 'RecordFormatException: no se pudo leer "$line"';
}

int copiesFrom(String line) {
  try {
    return int.parse(line.split(';')[1]);
  } on FormatException catch (e) {
    throw RecordFormatException(line, e);
  }
}

void main() {
  try {
    copiesFrom('Dune;x');
  } on RecordFormatException catch (e) {
    print(e); // RecordFormatException: no se pudo leer "Dune;x"
    print(e.cause is FormatException); // true
  }
}
```

La nueva excepción habla el idioma del problema y `cause` conserva el detalle técnico.

Este ejemplo todavía tiene un hueco: con `'Dune'`, sin `;`, `split(';')[1]` lanza `RangeError`, que es un
`Error`. No lo captures: comprueba antes cuántas partes hay.

### 3. Conservar el rastro original

Un `throw` dentro de un `catch` empieza un rastro nuevo, y se pierde la línea donde nació el problema.
`Error.throwWithStackTrace` lanza la excepción nueva con el rastro anterior:

```dart
class LoadException implements Exception {
  const LoadException(this.cause);

  final Object cause;
}

int readCopies(String raw) => int.parse(raw);

int load(String raw) {
  try {
    return readCopies(raw);
  } on FormatException catch (e, stackTrace) {
    Error.throwWithStackTrace(LoadException(e), stackTrace);
  }
}

void main() {
  try {
    load('x');
  } on LoadException catch (_, stackTrace) {
    print(stackTrace.toString().contains('readCopies')); // true
  }
}
```

| Quieres… | Usa |
|---|---|
| Dejar pasar la misma excepción | `rethrow` |
| Cambiarla por otra con contexto | `throw Nueva(..., e)` |
| Cambiarla y conservar el rastro | `Error.throwWithStackTrace(Nueva(..., e), stackTrace)` |

### 4. Limpiar pase lo que pase

```dart
class Session {
  void open() => print('abierta');
  void close() => print('cerrada');
}

T withSession<T>(T Function() action) {
  final session = Session()..open();
  try {
    return action();
  } finally {
    session.close();
  }
}

void main() {
  print(withSession(() => 42));
  try {
    withSession<int>(() => throw const FormatException('falló'));
  } on FormatException catch (e) {
    print(e.message);
  }
}
```

`cerrada` se imprime las dos veces. Al encerrar la apertura y el cierre en una función, nadie puede olvidar
el cierre. No pongas `return` dentro de `finally`: descarta la excepción en curso.

### 5. Qué no debe salir en un mensaje

El stack trace y la causa son para quien mantiene el programa, no para quien lo usa. Muestran rutas, nombres
internos y, a veces, datos. A la persona usuaria se le dice qué pasó y qué puede hacer. Nunca incluyas
contraseñas, tokens ni datos personales en una excepción: terminan en los registros.

## ⚠️ Errores Comunes

- Leer solo la línea `#0` y buscar el error en el SDK
- Traducir sin guardar la causa
- Capturar `RangeError` en lugar de comprobar el tamaño
- Imprimir `stackTrace` a la persona usuaria

## 📚 Recursos Adicionales

- [dart.dev — Error handling](https://dart.dev/language/error-handling)
- [api.dart.dev — Error.throwWithStackTrace](https://api.dart.dev/dart-core/Error/throwWithStackTrace.html)
- [dart.dev — use_rethrow_when_possible](https://dart.dev/tools/linter-rules/use_rethrow_when_possible)

## ✅ Checklist de Verificación

Antes de continuar a las prácticas, verifica que entiendes:

- [ ] Qué línea de un stack trace mirar primero
- [ ] Cuándo usar `rethrow` y cuándo traducir
- [ ] Por qué `finally` es el lugar para cerrar recursos
