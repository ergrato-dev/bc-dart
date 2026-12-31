# Compilar y Configurar

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cómo crear un ejecutable con `dart compile exe`
- Cómo leer datos de otro programa por `stdin`
- Dónde va la configuración y dónde los secretos
- Qué cambia entre ejecutar y compilar

## 📋 Conceptos Clave

### 1. Un ejecutable

`dart run` necesita el SDK. `dart compile exe` produce un archivo que funciona sin Dart instalado:

```bash
mkdir -p build
dart compile exe bin/main.dart -o build/biblioteca
./build/biblioteca --help
```

| | `dart run` | `dart compile exe` |
|---|---|---|
| Necesita el SDK | sí | no |
| Arranque | compila primero | inmediato |
| `assert` | con `--enable-asserts` | con `--enable-asserts` al compilar |
| Úsalo para | desarrollar | entregar |

El ejecutable sirve para el sistema y la arquitectura en que se compiló. La carpeta `build/` no se versiona.

### 2. Leer de otro programa

En la terminal, `|` conecta la salida de un programa con la entrada de otro. En Dart esa entrada es `stdin`, un stream
de bytes:

```dart
import 'dart:convert';

/// Recibe el stream para poder probarla sin una terminal.
Future<int> countLines(Stream<List<int>> input) =>
    input.transform(utf8.decoder).transform(const LineSplitter()).length;

Future<void> main() async {
  // En el programa real: await countLines(stdin), con stdin de dart:io.
  final simulated = Stream<List<int>>.value(utf8.encode('Dune\nMomo\n'));
  print(await countLines(simulated)); // 2
}
```

```bash
cat titulos.txt | dart run bin/main.dart importar
```

Para preguntar algo a una persona usa `stdin.readLineSync()`. Devuelve `null` si la entrada se cerró: compruébalo.

### 3. Configuración

Lo que cambia entre equipos no va escrito en el código. Este orden es el habitual, de mayor a menor prioridad:

1. Argumento: `--file otro.json`
2. Variable de entorno: `BIBLIOTECA_FILE`
3. Valor por defecto

```dart
String dataFile({String? argument, Map<String, String> environment = const {}}) =>
    argument ?? environment['BIBLIOTECA_FILE'] ?? 'libros.json';

void main() {
  print(dataFile()); // libros.json
  print(dataFile(environment: {'BIBLIOTECA_FILE': 'norte.json'})); // norte.json
  print(dataFile(argument: 'sur.json', environment: {'BIBLIOTECA_FILE': 'norte.json'})); // sur.json
}
```

En el programa real se pasa `Platform.environment`, de `dart:io`.

### 4. Secretos

Una clave o un token:

- **No va en el código** ni en git. Borrarla en otro commit no sirve: sigue en el historial
- **No va como argumento**: queda en el historial de la terminal y se ve en la lista de procesos
- **No va con `String.fromEnvironment`**: se fija al compilar y queda dentro del ejecutable, donde cualquiera puede
  extraerla
- **Sí** en una variable de entorno leída con `Platform.environment` al ejecutar, o en un gestor de secretos
- **No se imprime**, tampoco en un mensaje de error

Si un secreto se filtró, cámbialo. Es lo único que lo arregla.

## ⚠️ Errores Comunes

- Entregar un programa que exige instalar el SDK
- Compilar en Linux y esperar que corra en Windows
- Usar `readLineSync()!`
- Poner un secreto en `String.fromEnvironment`
- Versionar la carpeta `build/`

## 📚 Recursos Adicionales

- [dart.dev — dart compile](https://dart.dev/tools/dart-compile)
- [API — Platform.environment](https://api.dart.dev/dart-io/Platform/environment.html)
- [API — stdin](https://api.dart.dev/dart-io/stdin.html)

## ✅ Checklist de Verificación

Antes de continuar, verifica que entiendes:

- [ ] Qué necesita el equipo que ejecuta un binario compilado
- [ ] En qué orden se resuelve la configuración
- [ ] Por qué `String.fromEnvironment` no sirve para secretos
