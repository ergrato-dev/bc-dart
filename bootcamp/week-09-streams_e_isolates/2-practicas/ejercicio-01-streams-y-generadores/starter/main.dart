// Ejercicio 01 — Streams y Generadores
// Qué: crear y recorrer secuencias de valores que llegan con el tiempo.
// Para qué: procesar cada dato al llegar, sin esperar el último.
// Impacto: cargar todo antes de empezar agota la memoria con datos grandes.

Future<void> main() async {
  print('=== Ejercicio 01: Streams y Generadores ===');

  // ============================================
  // PASO 1: recorrer
  // Descomenta las siguientes líneas:
  // ============================================
  // await for (final title in arrivals(['Dune', 'Momo'])) {
  //   print('llegó $title');
  // }
  // print('no hay más');

  // ============================================
  // PASO 2: resumir en un valor
  // Descomenta las siguientes líneas:
  // ============================================
  // print(await arrivals(['Dune', 'Momo', 'Emma']).length);
  // print(await arrivals(['Dune', 'Momo', 'Emma']).join(' | '));

  // ============================================
  // PASO 3: es perezoso
  // Descomenta las siguientes líneas:
  // ============================================
  // final codes = codeGenerator();
  // print('sin empezar');
  // print(await codes.take(2).toList());

  // ============================================
  // PASO 4: delegar con yield*
  // Descomenta las siguientes líneas:
  // ============================================
  // print(await allBranches().toList());
}

// PASO 1: descomenta esta función.
// Stream<String> arrivals(List<String> titles) async* {
//   for (final title in titles) {
//     await Future<void>.delayed(const Duration(milliseconds: 10));
//     yield title;
//   }
// }

// PASO 3: descomenta esta función.
// Stream<String> codeGenerator() async* {
//   for (var n = 1; ; n++) {
//     print('creando B-$n');
//     yield 'B-$n';
//   }
// }

// PASO 4: descomenta esta función.
// Stream<String> allBranches() async* {
//   yield* arrivals(['Norte: Dune']);
//   yield* arrivals(['Sur: Momo', 'Sur: Emma']);
// }
