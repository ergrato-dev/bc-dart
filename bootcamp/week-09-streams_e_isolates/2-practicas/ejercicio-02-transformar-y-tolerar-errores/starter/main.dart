// Ejercicio 02 — Transformar y Tolerar Errores
// Qué: transformar un stream paso a paso.
// Para qué: leer fuentes grandes o imperfectas.
// Impacto: una sola línea dañada no debe botar mil correctas.

// PASO 1: descomenta este import.
// import 'dart:convert';

Future<void> main() async {
  print('=== Ejercicio 02: Transformar y Tolerar Errores ===');

  // ============================================
  // PASO 1: de bytes a líneas
  // Descomenta las siguientes líneas:
  // ============================================
  // print(await lines().toList());

  // ============================================
  // PASO 2: encadenar
  // Descomenta las siguientes líneas:
  // ============================================
  // final titles = lines().where((line) => line.isNotEmpty).map((line) => line.split(';').first);
  // print(await titles.toList());

  // ============================================
  // PASO 3: un error corta el bucle
  // Descomenta las siguientes líneas:
  // ============================================
  // try {
  //   await for (final copies in lines().where((line) => line.isNotEmpty).map(copiesOf)) {
  //     print('copias: $copies');
  //   }
  // } on FormatException {
  //   print('se detuvo');
  // }

  // ============================================
  // PASO 4: tolerar y seguir
  // Descomenta las siguientes líneas:
  // ============================================
  // final valid = lines()
  //     .where((line) => line.isNotEmpty)
  //     .map(copiesOf)
  //     .handleError((Object _) => print('línea omitida'), test: (e) => e is FormatException);
  // print(await valid.toList());

  // ============================================
  // PASO 5: esperar en cada paso y no repetir
  // Descomenta las siguientes líneas:
  // ============================================
  // final levels = Stream.fromIterable([1, 2, 2, 9]).asyncMap(levelOf).distinct();
  // print(await levels.toList());
}

// PASO 1: descomenta esta función.
// Stream<String> lines() {
//   final bytes = utf8.encode('Año;4\n\nMomo;x\nDune;3\n');
//   final chunks = Stream<List<int>>.fromIterable([bytes.sublist(0, 2), bytes.sublist(2)]);
//   return chunks.transform(utf8.decoder).transform(const LineSplitter());
// }

// PASO 3: descomenta esta función.
// int copiesOf(String line) => int.parse(line.split(';').last);

// PASO 5: descomenta esta función.
// Future<String> levelOf(int copies) async {
//   await Future<void>.delayed(const Duration(milliseconds: 5));
//   return copies < 5 ? 'bajo' : 'alto';
// }
