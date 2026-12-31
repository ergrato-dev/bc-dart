# Estructura de un Paquete

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Qué convierte una carpeta en un paquete
- Qué va en `lib/`, `lib/src/`, `bin/` y `test/`
- Cómo decidir qué es público con `export`
- Cuándo usar un import relativo y cuándo uno `package:`

## 📋 Conceptos Clave

### 1. Un paquete es una carpeta con `pubspec.yaml`

Llevas semanas usando paquetes: cada proyecto lo es. El `pubspec.yaml` declara su nombre, el SDK que necesita y
sus dependencias:

```yaml
name: catalogo
description: Catálogo de una biblioteca.
publish_to: 'none' # evita publicarlo por accidente en pub.dev
version: 1.0.0

environment:
  sdk: ^3.12.0

dev_dependencies:
  lints: 6.1.0
  test: 1.34.0
```

El nombre va en minúsculas con guiones bajos, y es el que aparece en los imports: `package:catalogo/...`.

### 2. Cada carpeta tiene un propósito

![Estructura de un paquete: público, privado, ejecutables y tests](../0-assets/01-estructura-paquete.svg)

| Ruta | Contenido |
|---|---|
| `lib/catalogo.dart` | Puerta de entrada: solo `export` |
| `lib/src/` | Implementación. Privada por convención |
| `bin/` | Programas que se ejecutan con `dart run` |
| `test/` | Tests, en archivos terminados en `_test.dart` |
| `pubspec.lock` | Versiones exactas resueltas |
| `.dart_tool/` | Archivos generados. No se versiona |

### 3. La puerta de entrada

Quien usa tu paquete importa **un** archivo. Ese archivo decide qué se ve:

```dart
/// Catálogo de una biblioteca.
library;

export 'dart:convert' show LineSplitter;
export 'dart:math' hide Random;
```

En tu paquete, las rutas serán `export 'src/book.dart';`. `show` publica solo lo que nombras y `hide` publica todo
menos lo que nombras.

Lo que no exportas queda como detalle interno: puedes cambiarlo sin romper a nadie. El analizador avisa si alguien
importa `package:otro/src/...` (regla `implementation_imports`).

Hay dos niveles de privacidad, y no son lo mismo:

- `_nombre`: privado de su **archivo**. Lo garantiza el lenguaje
- `lib/src/`: privado del **paquete**. Es una convención

### 4. Qué import usar

| Desde | Hacia | Import |
|---|---|---|
| `lib/src/a.dart` | `lib/src/b.dart` | relativo: `'b.dart'` |
| `bin/` o `test/` | `lib/` | `'package:catalogo/catalogo.dart'` |
| cualquiera | otro paquete | `'package:otro/otro.dart'` |

Un test también puede importar `package:catalogo/src/isbn.dart` si necesita probar una pieza interna: es su propio
paquete.

`dart create -t package nombre` genera esta estructura completa.

## ⚠️ Errores Comunes

- Poner la lógica en `bin/` y no poder probarla
- Exportar todo, incluidos los detalles internos
- Importar `src/` de un paquete ajeno
- Nombrar un test sin `_test.dart`: `dart test` no lo encuentra

## 📚 Recursos Adicionales

- [dart.dev — Package layout conventions](https://dart.dev/tools/pub/package-layout)
- [dart.dev — Creating packages](https://dart.dev/tools/pub/create-packages)
- [dart.dev — The pubspec file](https://dart.dev/tools/pub/pubspec)

## ✅ Checklist de Verificación

Antes de continuar, verifica que entiendes:

- [ ] Qué va en `lib/src/`
- [ ] Qué hace `export ... show`
- [ ] Qué diferencia hay entre `_nombre` y `lib/src/`
