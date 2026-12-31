// Ejercicio 04 — Isolates
// Qué: ejecutar un cálculo pesado fuera del hilo principal.
// Para qué: que el programa siga respondiendo mientras calcula.
// Impacto: en una app, un cálculo largo congela la pantalla.

// PASO 1: descomenta estos imports.
// import 'dart:async';
// import 'dart:isolate';

Future<void> main() async {
  print('=== Ejercicio 04: Isolates ===');

  // ============================================
  // PASO 1: el cálculo bloquea
  // Descomenta las siguientes líneas:
  // ============================================
  // var ticks = 0;
  // final timer = Timer.periodic(const Duration(milliseconds: 5), (_) => ticks++);
  // busyWork(150);
  // print('avisos durante el cálculo: $ticks');

  // ============================================
  // PASO 2: fuera del hilo principal
  // Descomenta las siguientes líneas:
  // ============================================
  // ticks = 0;
  // await Isolate.run(() => busyWork(150));
  // print('hubo avisos: ${ticks > 0}');
  // timer.cancel();

  // ============================================
  // PASO 3: la memoria se copia
  // Descomenta las siguientes líneas:
  // ============================================
  // final titles = ['Dune'];
  // final remote = await addRemotely(titles);
  // print('aquí ${titles.length}, allá ${remote.length}');

  // ============================================
  // PASO 4: los errores vuelven
  // Descomenta las siguientes líneas:
  // ============================================
  // try {
  //   await Isolate.run(() => int.parse('x'));
  // } on FormatException {
  //   print('falló en el isolate y se capturó aquí');
  // }
}

// PASO 1: descomenta esta función.
// void busyWork(int milliseconds) {
//   final watch = Stopwatch()..start();
//   while (watch.elapsedMilliseconds < milliseconds) {}
// }

// PASO 3: descomenta esta función.
// Future<List<String>> addRemotely(List<String> titles) =>
//     Isolate.run(() => titles..add('Momo'));
