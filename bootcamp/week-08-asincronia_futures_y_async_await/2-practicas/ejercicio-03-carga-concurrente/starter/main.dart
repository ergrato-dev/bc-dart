// Ejercicio 03 — Carga Concurrente
// Qué: lanzar varias operaciones y esperarlas juntas.
// Para qué: tardar lo que la más lenta y no la suma de todas.
// Impacto: una pantalla con 5 consultas en fila tarda 5 veces más.

Future<void> main() async {
  print('=== Ejercicio 03: Carga Concurrente ===');

  // ============================================
  // PASO 1: en fila
  // Descomenta las siguientes líneas:
  // ============================================
  // final watch = Stopwatch()..start();
  // for (final branch in ['Norte', 'Sur', 'Centro']) {
  //   await booksIn(branch);
  // }
  // print('en fila: ${watch.elapsedMilliseconds >= 180}');

  // ============================================
  // PASO 2: a la vez
  // Descomenta las siguientes líneas:
  // ============================================
  // watch.reset();
  // final counts = await Future.wait(['Norte', 'Sur', 'Centro'].map(booksIn));
  // print('$counts en menos de 180 ms: ${watch.elapsedMilliseconds < 180}');

  // ============================================
  // PASO 3: tipos distintos
  // Descomenta las siguientes líneas:
  // ============================================
  // final (books, manager) = await (booksIn('Norte'), managerOf('Norte')).wait;
  // print('${manager.toUpperCase()} administra ${books + 1} títulos');

  // ============================================
  // PASO 4: que un fallo no borre lo demás
  // Descomenta las siguientes líneas:
  // ============================================
  // final lines = await Future.wait(['Norte', 'Isla', 'Sur'].map(describe));
  // lines.forEach(print);

  // ============================================
  // PASO 5: por lotes
  // Descomenta las siguientes líneas:
  // ============================================
  // final branches = ['Norte', 'Sur', 'Centro', 'Norte'];
  // for (var start = 0; start < branches.length; start += 2) {
  //   final batch = branches.skip(start).take(2);
  //   print('lote: ${await Future.wait(batch.map(booksIn))}');
  // }
}

// PASO 1: descomenta esta función.
// Future<int> booksIn(String branch) async {
//   await Future<void>.delayed(const Duration(milliseconds: 60));
//   if (branch == 'Isla') throw StateError('sin conexión');
//   return branch.length;
// }

// PASO 3: descomenta esta función.
// Future<String> managerOf(String branch) =>
//     Future.delayed(const Duration(milliseconds: 20), () => 'Ana');

// PASO 4: descomenta esta función.
// Future<String> describe(String branch) async {
//   try {
//     return '$branch: ${await booksIn(branch)}';
//   } on StateError catch (e) {
//     return '$branch: ${e.message}';
//   }
// }
