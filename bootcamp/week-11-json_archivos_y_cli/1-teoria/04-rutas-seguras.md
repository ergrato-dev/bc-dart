# Rutas Seguras

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cómo armar rutas que sirvan en cualquier sistema
- Qué es un recorrido de directorios (*path traversal*)
- Cómo comprobar que una ruta queda dentro de una carpeta
- Por qué no basta con quitar `..`

## 📋 Conceptos Clave

### 1. Rutas que sirven en todas partes

Windows usa `\` y Linux `/`. El paquete `path`, del equipo de Dart, arma y separa rutas según el sistema:

```dart
import 'package:path/path.dart' as p;

void main() {
  final file = p.join('datos', 'sede-norte', 'libros.json');
  print(p.basename(file)); // libros.json
  print(p.basenameWithoutExtension(file)); // libros
  print(p.extension(file)); // .json
  print(p.normalize('datos/./sede/../libros.json')); // datos/libros.json
}
```

Trabaja con texto: no toca el disco ni comprueba que el archivo exista. Se importa `as p` por costumbre, porque
nombres como `join` y `split` son muy comunes.

### 2. El ataque

Un programa guarda los archivos de cada usuario en `datos/` y recibe el nombre desde afuera:

```dart
import 'package:path/path.dart' as p;

void main() {
  String unsafe(String name) => p.normalize(p.join('/app/datos', name)); // ✗
  print(unsafe('libros.json')); // /app/datos/libros.json
  print(unsafe('../../etc/passwd')); // /etc/passwd
  print(unsafe('/etc/passwd')); // /etc/passwd
}
```

Con `..` se sale de la carpeta, y una ruta absoluta reemplaza todo lo anterior. Quien controle el nombre puede leer o
sobrescribir archivos ajenos. Este fallo se llama **recorrido de directorios**.

### 3. La comprobación correcta

![Resolver primero y comprobar después](../0-assets/02-ruta-segura.svg)

Resuelve la ruta completa y **después** comprueba que quedó dentro:

```dart
import 'package:path/path.dart' as p;

class UnsafePathException implements Exception {
  const UnsafePathException(this.path);
  final String path;

  @override
  String toString() => 'Ruta no permitida: $path';
}

/// Ruta de [name] dentro de [root], o [UnsafePathException] si se sale.
String resolveInside(String root, String name) {
  final base = p.normalize(p.absolute(root));
  final resolved = p.normalize(p.join(base, name));
  if (!p.isWithin(base, resolved)) throw UnsafePathException(name);
  return resolved;
}

void main() {
  print(resolveInside('/app/datos', 'norte/../libros.json')); // /app/datos/libros.json
  for (final name in ['../secreto', '/etc/passwd', '../datos-viejos/x', '.']) {
    try {
      resolveInside('/app/datos', name);
    } on UnsafePathException catch (e) {
      print(e);
    }
  }
}
// Ruta no permitida: ../secreto
// Ruta no permitida: /etc/passwd
// Ruta no permitida: ../datos-viejos/x
// Ruta no permitida: .
```

`isWithin` compara por partes de la ruta. `resolved.startsWith(base)` aceptaría `/app/datos-viejos`, porque también
empieza por `/app/datos`.

### 4. Lo que no funciona, y lo que falta

- **Borrar `../` del texto**: de `....//` queda `../` después de borrar
- **Lista de nombres prohibidos**: siempre falta alguno
- **Lista permitida**: si el nombre tiene una forma conocida, exige solo esa: `RegExp(r'^[a-z0-9_-]+$')`. Es la opción más
  fuerte y se combina con `resolveInside`

Falta un caso: un **enlace simbólico** dentro de `datos/` puede apuntar afuera, y `path` no lo ve porque no lee el disco.
Si otras personas pueden crear archivos en esa carpeta, comprueba también el resultado de `resolveSymbolicLinks()`.

## ⚠️ Errores Comunes

- Unir rutas con `+` y `/`
- Buscar `..` en el texto en lugar de resolver la ruta
- Comprobar con `startsWith`
- Olvidar que una ruta absoluta reemplaza la base
- Validar la ruta y después abrir otra distinta

## 📚 Recursos Adicionales

- [pub.dev — path](https://pub.dev/packages/path)
- [OWASP — Path Traversal](https://owasp.org/www-community/attacks/Path_Traversal)
- [API — FileSystemEntity.resolveSymbolicLinks](https://api.dart.dev/dart-io/FileSystemEntity/resolveSymbolicLinks.html)

## ✅ Checklist de Verificación

Antes de continuar, verifica que entiendes:

- [ ] Qué hace `join` con una ruta absoluta
- [ ] Por qué `isWithin` y no `startsWith`
- [ ] Qué caso no cubre el paquete `path`
