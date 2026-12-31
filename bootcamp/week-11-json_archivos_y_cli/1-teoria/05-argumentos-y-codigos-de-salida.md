# Argumentos y Códigos de Salida

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cómo leer opciones con el paquete `args`
- Cómo organizar un programa en comandos
- Qué significa el código de salida
- Qué va en `stdout` y qué en `stderr`

## 📋 Conceptos Clave

### 1. Opciones con `ArgParser`

`main` recibe los argumentos como `List<String>`. `args` los interpreta y genera la ayuda:

```dart
import 'package:args/args.dart';

void main() {
  final parser = ArgParser()
    ..addOption('file', abbr: 'f', defaultsTo: 'libros.json', help: 'Archivo de datos')
    ..addFlag('verbose', negatable: false, help: 'Muestra más detalle');

  final results = parser.parse(['--file=norte.json', '--verbose', 'Dune']);
  print(results.option('file')); // norte.json
  print(results.flag('verbose')); // true
  print(results.rest); // [Dune]

  try {
    parser.parse(['--color']);
  } on ArgParserException catch (e) {
    print(e.message); // Could not find an option named "--color".
  }
}
```

- **Opción**: lleva un valor (`--file x`, `-f x`)
- **Bandera** (*flag*): está o no está (`--verbose`)
- **Resto**: los argumentos sin nombre

### 2. Comandos

Un programa como `git` o `dart` agrupa acciones: `dart run`, `dart test`. `CommandRunner` hace lo mismo, con una clase
por comando:

```dart
import 'package:args/command_runner.dart';

class LendCommand extends Command<int> {
  LendCommand() {
    argParser.addOption('days', defaultsTo: '15', help: 'Duración del préstamo');
  }

  @override
  String get name => 'lend';

  @override
  String get description => 'Presta un libro.';

  @override
  int run() {
    final title = argResults!.rest.singleOrNull;
    if (title == null) usageException('Indica un solo título.');
    final days = int.tryParse(argResults!.option('days')!);
    if (days == null || days < 1) usageException('--days debe ser un número positivo.');
    print('$title por $days días');
    return 0;
  }
}

Future<void> main() async {
  final runner = CommandRunner<int>('biblioteca', 'Préstamos desde la terminal.')
    ..addCommand(LendCommand());

  print(await runner.run(['lend', 'Dune', '--days', '7']));
  try {
    await runner.run(['lend', 'Dune', '--days', 'x']);
  } on UsageException catch (e) {
    print(e.message);
  }
}
// Dune por 7 días
// 0
// --days debe ser un número positivo.
```

`--help` funciona sin escribir nada. `args` entrega siempre texto: convertir y validar es tu trabajo.

### 3. El código de salida

Al terminar, un programa devuelve un número. `0` es éxito; cualquier otro, fallo. Lo leen los scripts, la integración
continua y el operador `&&`:

```bash
dart run bin/main.dart lend Dune && echo "prestado"
echo $?   # código del último comando
```

| Código | Significado (convención de Unix) |
|---|---|
| `0` | correcto |
| `64` | uso incorrecto: argumentos inválidos |
| `65` | datos de entrada con formato inválido |
| `74` | error de lectura o escritura |

Un programa que imprime «Error» y termina en `0` engaña a quien lo automatiza.

### 4. `exitCode`, `stdout` y `stderr`

```dart
import 'dart:io';

Future<int> runApp(List<String> args) async {
  if (args.isEmpty) {
    stderr.writeln('Falta el título');
    return 64;
  }
  stdout.writeln('Prestado: ${args.first}'); // Prestado: Dune
  return 0;
}

Future<void> main() async => exitCode = await runApp(['Dune']);
```

- **`stdout`** lleva el resultado; **`stderr`**, los errores y avisos. Así `programa > libros.txt` guarda solo datos
- Asigna `exitCode` y deja terminar a `main`. `exit(64)` corta en seco: no ejecuta los `finally` ni espera las escrituras
  pendientes
- `runApp` devuelve el código en lugar de terminar el proceso, y por eso se puede probar con un test

## ⚠️ Errores Comunes

- Imprimir un error y terminar con código 0
- Mezclar errores con resultados en `stdout`
- Llamar a `exit` en medio del programa
- Usar una opción sin comprobar que sea un número
- Poner toda la lógica en `main` y no poder probarla

## 📚 Recursos Adicionales

- [pub.dev — args](https://pub.dev/packages/args)
- [dart.dev — Write command-line apps](https://dart.dev/tutorials/server/cmdline)
- [API — exitCode](https://api.dart.dev/dart-io/exitCode.html)

## ✅ Checklist de Verificación

Antes de continuar, verifica que entiendes:

- [ ] Qué diferencia hay entre opción, bandera y resto
- [ ] Qué significa un código distinto de 0
- [ ] Por qué se prefiere `exitCode` a `exit`
