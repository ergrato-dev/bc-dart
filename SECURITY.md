# 🔒 Política de Seguridad

## Versiones Soportadas

| Versión | Soportada |
| ------- | --------- |
| main    | ✅        |

## Reportar una Vulnerabilidad

La seguridad de este proyecto es importante para nosotros. Si descubres una vulnerabilidad de seguridad, te pedimos que la reportes de manera responsable.

### ⚠️ NO hacer público el reporte

Por favor, **NO** abras un issue público para reportar vulnerabilidades de seguridad.

### 📧 Cómo Reportar

1. **Abre un Security Advisory privado** en GitHub:
   - Ve a la pestaña "Security" del repositorio
   - Haz clic en "Report a vulnerability"
   - Completa el formulario con los detalles

2. **Incluye en tu reporte**:
   - Descripción detallada de la vulnerabilidad
   - Pasos para reproducir el problema
   - Impacto potencial
   - Sugerencias de solución (si las tienes)

### ⏱️ Tiempo de Respuesta

- **Confirmación inicial**: 48 horas
- **Evaluación**: 7 días
- **Resolución**: Dependiendo de la severidad

### 🎁 Reconocimiento

Agradecemos a todos los investigadores de seguridad que reportan vulnerabilidades de manera responsable. Tu nombre será incluido en nuestros agradecimientos (si lo deseas).

## Mejores Prácticas de Seguridad

Este bootcamp enseña las siguientes prácticas de seguridad, aplicables a programas de consola en Dart:

### Validación de Datos de Entrada

```dart
// ✅ Validar argumentos/entrada explícitamente antes de usarlos
String? validateEmail(String? value) {
  if (value == null || value.isEmpty) return 'El email es requerido';
  final regex = RegExp(r'^[\w.+-]+@[\w-]+\.[a-zA-Z]{2,}$');
  if (!regex.hasMatch(value)) return 'Email inválido';
  return null;
}
```

### Variables de Entorno y Secretos

```dart
import 'dart:io';

// ✅ Leer el secreto en ejecución y fallar si no está
String readApiKey() =>
    Platform.environment['API_KEY'] ?? (throw StateError('Falta la variable API_KEY'));

// ❌ NUNCA: final apiKey = 'sk-live-abc123...';
// ❌ NUNCA para secretos: String.fromEnvironment('API_KEY')
```

`String.fromEnvironment` se resuelve al **compilar**: el valor queda escrito dentro del binario y cualquiera
puede extraerlo. Úsalo solo para configuración pública.

### Manejo Seguro de Archivos (`dart:io`)

```dart
import 'dart:io';

import 'package:path/path.dart' as p;

// ✅ Resolver la ruta y comprobar que sigue dentro de la carpeta permitida
Future<String> readUserFile(String fileName) async {
  final root = Directory('data').resolveSymbolicLinksSync();
  final target = p.canonicalize(p.join(root, fileName));
  if (!p.isWithin(root, target)) throw ArgumentError('Ruta no permitida');

  final file = File(target);
  if (!file.existsSync()) throw FileSystemException('Archivo no encontrado', fileName);
  // Un enlace simbólico dentro de data/ podría apuntar fuera: se comprueba el destino real.
  if (!p.isWithin(root, file.resolveSymbolicLinksSync())) throw ArgumentError('Ruta no permitida');
  return file.readAsString();
}

// ❌ NUNCA usar directamente una ruta provista por el usuario
// ❌ Insuficiente: quedarse con lo que sigue al último separador; '..' pasa igual
```

### Ejecución de Procesos (`Process.run`)

```dart
// ✅ Pasar argumentos como lista — evita inyección de comandos de shell
await Process.run('git', ['status', '--short']);

// ❌ NUNCA interpolar entrada de usuario en un string de shell
// await Process.run('sh', ['-c', 'git log $userInput']);
```

### Deserialización de JSON

```dart
// ✅ Validar tipos explícitamente al parsear JSON externo, nunca confiar en el shape
final data = jsonDecode(raw) as Map<String, dynamic>;
final name = data['name'];
if (name is! String) throw const FormatException('campo "name" inválido');
```

## Dependencias

Mantenemos las dependencias actualizadas para evitar vulnerabilidades conocidas. Usamos:

- Versiones exactas en `pubspec.yaml`, con 7 días o más de publicadas, y `pubspec.lock` versionado
- Imagen Docker fijada por versión y digest; GitHub Actions fijadas por SHA
- `dart pub outdated`, los avisos de seguridad de `dart pub get` y las alertas de Dependabot
- Auditorías regulares de seguridad

---

Gracias por ayudar a mantener este proyecto seguro. 🛡️
