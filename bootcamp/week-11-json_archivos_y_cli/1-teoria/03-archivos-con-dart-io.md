# Archivos con dart:io

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cómo leer y escribir un archivo
- Qué fallos son normales y cómo tratarlos
- Cómo procesar un archivo grande
- Cómo guardar sin arriesgar los datos anteriores

## 📋 Conceptos Clave

### 1. Leer y escribir

`File` representa una ruta, exista o no. Las operaciones devuelven un `Future`:

```dart
import 'dart:io';

Future<void> main() async {
  final folder = await Directory.systemTemp.createTemp('biblioteca_');
  try {
    final file = File('${folder.path}/libros.txt');
    await file.writeAsString('Dune\nMomo\n');
    await file.writeAsString('Emma\n', mode: FileMode.append);

    print(await file.exists()); // true
    print(await file.readAsLines()); // [Dune, Momo, Emma]
  } finally {
    await folder.delete(recursive: true);
  }
}
```

`writeAsString` **reemplaza** el contenido, salvo con `FileMode.append`. La codificación por defecto es UTF-8.

Existen versiones `Sync`, como `readAsStringSync`. Bloquean el event loop: sirven en un script corto, no en un
servidor ni en una app.

### 2. Los fallos normales

El archivo puede no existir, estar protegido o el disco lleno. Todo eso llega como `FileSystemException`:

```dart
import 'dart:io';

Future<String?> readIfExists(String path) async {
  try {
    return await File(path).readAsString();
  } on PathNotFoundException {
    return null; // normal la primera vez que se usa el programa
  }
}

Future<void> main() async {
  print(await readIfExists('no-existe.json')); // null
}
```

Captura solo lo que sabes resolver. `PathNotFoundException` es un caso particular de `FileSystemException`; un error
de permisos debe seguir subiendo.

Es mejor intentar y capturar que preguntar antes con `exists()`: entre la pregunta y la lectura, otro programa puede
borrar el archivo.

### 3. Archivos grandes

`readAsString` carga todo en memoria. `openRead` entrega un stream de bytes, y se procesa línea por línea con lo de la
semana 9:

```dart
import 'dart:convert';
import 'dart:io';

Future<void> main() async {
  final folder = await Directory.systemTemp.createTemp('biblioteca_');
  try {
    final file = File('${folder.path}/prestamos.log');
    await file.writeAsString(List.generate(1000, (n) => n.isEven ? 'ok' : 'tarde').join('\n'));

    final lines = file.openRead().transform(utf8.decoder).transform(const LineSplitter());
    print(await lines.where((line) => line == 'tarde').length); // 500
  } finally {
    await folder.delete(recursive: true);
  }
}
```

### 4. Guardar sin perder lo anterior

Si el programa se corta mientras escribe, el archivo queda a medias y los datos viejos ya no están. Escribe en un
archivo temporal **de la misma carpeta** y al final cámbiale el nombre:

![Escritura segura: temporal y cambio de nombre](../0-assets/01-escritura-atomica.svg)

```dart
import 'dart:io';

Future<void> saveSafely(File target, String content) async {
  await target.parent.create(recursive: true);
  final temporary = File('${target.path}.tmp');
  await temporary.writeAsString(content, flush: true);
  await temporary.rename(target.path);
}

Future<void> main() async {
  final folder = await Directory.systemTemp.createTemp('biblioteca_');
  try {
    final file = File('${folder.path}/datos/libros.json');
    await saveSafely(file, '["Dune"]');
    await saveSafely(file, '["Dune","Momo"]');
    print(await file.readAsString()); // ["Dune","Momo"]
    print(await file.parent.list().length); // 1: no quedó el temporal
  } finally {
    await folder.delete(recursive: true);
  }
}
```

En Linux y macOS el cambio de nombre dentro del mismo disco es **atómico**: quien lee ve el archivo viejo o el nuevo,
nunca uno a medias. `flush: true` pide escribir en el disco antes de seguir.

Esto no protege de dos programas que guardan a la vez: gana el último. Para eso existen las bases de datos.

## ⚠️ Errores Comunes

- Olvidar que `writeAsString` borra lo anterior
- Tratar cualquier `FileSystemException` como «no existe»
- Cargar completo un archivo enorme
- Escribir directo sobre el único archivo de datos
- Dejar archivos temporales después de un test

## 📚 Recursos Adicionales

- [dart.dev — dart:io](https://dart.dev/libraries/dart-io)
- [API — File](https://api.dart.dev/dart-io/File-class.html)
- [API — FileSystemException](https://api.dart.dev/dart-io/FileSystemException-class.html)

## ✅ Checklist de Verificación

Antes de continuar, verifica que entiendes:

- [ ] Qué hace `writeAsString` con un archivo que ya existe
- [ ] Por qué capturar en lugar de preguntar con `exists`
- [ ] Para qué sirve el archivo temporal
