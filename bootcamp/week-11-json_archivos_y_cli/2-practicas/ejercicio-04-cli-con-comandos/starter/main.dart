// Ejercicio 04 — CLI con Comandos
// Qué: interpretar argumentos y responder con un código de salida.
// Para qué: que personas y scripts puedan usar tu programa.
// Impacto: un error que termina en código 0 pasa por éxito en un script.

// PASO 1: descomenta estos imports.
// import 'package:args/args.dart';
// import 'package:args/command_runner.dart';

Future<void> main() async {
  print('=== Ejercicio 04: CLI con Comandos ===');

  // ============================================
  // PASO 1: opciones y banderas
  // Descomenta las siguientes líneas:
  // ============================================
  // final parser = ArgParser()
  //   ..addOption('days', abbr: 'd', defaultsTo: '15')
  //   ..addFlag('urgent', negatable: false);
  // final options = parser.parse(['-d', '7', '--urgent', 'Dune']);
  // print('${options.rest.first}: ${options.option('days')} días, urgente: ${options.flag('urgent')}');

  // ============================================
  // PASO 2: un comando
  // Descomenta las siguientes líneas:
  // ============================================
  // final runner = CommandRunner<int>('biblioteca', 'Préstamos desde la terminal.')
  //   ..addCommand(LendCommand());
  // print('código ${await runner.run(['lend', 'Dune', '--days', '7'])}');

  // ============================================
  // PASO 3: uso incorrecto
  // Descomenta las siguientes líneas:
  // ============================================
  // for (final args in [
  //   ['lend', 'Dune', '--days', 'x'],
  //   ['lend'],
  //   ['prestar'],
  // ]) {
  //   print('código ${await runSafely(runner, args)}');
  // }

  // ============================================
  // PASO 4: la ayuda ya existe
  // Descomenta las siguientes líneas:
  // ============================================
  // print(runner.usage.contains('lend'));
  // print(runner.commands['lend']!.usage.contains('--days'));
}

// PASO 2: descomenta esta clase.
// class LendCommand extends Command<int> {
//   LendCommand() {
//     argParser.addOption('days', defaultsTo: '15', help: 'Duración del préstamo');
//   }
//
//   @override
//   String get name => 'lend';
//
//   @override
//   String get description => 'Presta un libro.';
//
//   @override
//   int run() {
//     final title = argResults!.rest.singleOrNull;
//     if (title == null) usageException('Indica un solo título.');
//     final days = int.tryParse(argResults!.option('days')!);
//     if (days == null || days < 1) usageException('--days debe ser un número positivo.');
//     print('$title por $days días');
//     return 0;
//   }
// }

// PASO 3: descomenta esta función.
// Future<int> runSafely(CommandRunner<int> runner, List<String> args) async {
//   try {
//     return await runner.run(args) ?? 0;
//   } on UsageException catch (e) {
//     print(e.message.split('\n').first);
//     return 64;
//   }
// }
