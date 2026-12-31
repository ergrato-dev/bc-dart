// Ejercicio 01 — Futures y Event Loop
// Qué: crear futuros y observar el orden en que corren.
// Para qué: predecir cuándo está disponible un dato.
// Impacto: olvidar un await hace trabajar con datos que aún no llegaron.

Future<void> main() async {
  print('=== Ejercicio 01: Futures y Event Loop ===');

  // ============================================
  // PASO 1: un valor que todavía no está
  // Descomenta las siguientes líneas:
  // ============================================
  // final pending = fetchTitle(1);
  // print(pending.runtimeType);
  // print(await pending);

  // ============================================
  // PASO 2: predecir el orden
  // Descomenta las siguientes líneas:
  // ============================================
  // final done = Future(() => print('C: evento'));
  // print('A: antes');
  // print('B: después');
  // await done;

  // ============================================
  // PASO 3: `then` frente a `await`
  // Descomenta las siguientes líneas:
  // ============================================
  // await fetchTitle(2).then((title) => print('then: $title'));
  // final title = await fetchTitle(2);
  // print('await: $title');

  // ============================================
  // PASO 4: el control vuelve a quien llamó
  // Descomenta las siguientes líneas:
  // ============================================
  // final reporting = report();
  // print('main sigue');
  // await reporting;
}

// PASO 1: descomenta esta función.
// Future<String> fetchTitle(int id) =>
//     Future.delayed(const Duration(milliseconds: 30), () => id == 1 ? 'Dune' : '1984');

// PASO 4: descomenta esta función.
// Future<void> report() async {
//   print('reporte iniciado');
//   final title = await fetchTitle(1);
//   print('reporte listo: $title');
// }
