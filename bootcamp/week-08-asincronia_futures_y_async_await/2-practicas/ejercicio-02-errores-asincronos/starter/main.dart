// Ejercicio 02 — Errores Asíncronos
// Qué: manejar los fallos de operaciones que terminan después.
// Para qué: responder al usuario aunque una consulta falle.
// Impacto: un error que nadie espera termina el programa.

// PASO 1: descomenta este import.
// import 'dart:async';

Future<void> main() async {
  print('=== Ejercicio 02: Errores Asíncronos ===');

  // ============================================
  // PASO 1: capturar con await
  // Descomenta las siguientes líneas:
  // ============================================
  // try {
  //   print(await copiesOf('Momo'));
  // } on NotFoundException catch (e) {
  //   print(e);
  // } finally {
  //   print('consulta cerrada');
  // }

  // ============================================
  // PASO 2: el error que se escapa
  // Descomenta las siguientes líneas:
  // ============================================
  // try {
  //   print(await unsafeCopies('Momo'));
  // } on NotFoundException {
  //   print('se escapó del try interno');
  // }

  // ============================================
  // PASO 3: no esperar, pero atender el fallo
  // Descomenta las siguientes líneas:
  // ============================================
  // unawaited(copiesOf('Emma').then(print).catchError((Object e) => print('aviso: $e')));
  // await Future<void>.delayed(const Duration(milliseconds: 50));
  // print('el programa sigue');

  // ============================================
  // PASO 4: de excepción a Result
  // Descomenta las siguientes líneas:
  // ============================================
  // for (final title in ['Dune', 'Momo']) {
  //   print(switch (await tryCopies(title)) {
  //     Ok(:final value) => '$title: $value copias',
  //     Err(:final message) => message,
  //   });
  // }
}

// PASO 1: descomenta esta clase y la función.
// class NotFoundException implements Exception {
//   const NotFoundException(this.title);
//
//   final String title;
//
//   @override
//   String toString() => 'No existe "$title"';
// }
//
// Future<int> copiesOf(String title) async {
//   await Future<void>.delayed(const Duration(milliseconds: 10));
//   if (title != 'Dune') throw NotFoundException(title);
//   return 3;
// }

// PASO 2: descomenta esta función.
// Future<int> unsafeCopies(String title) async {
//   try {
//     return copiesOf(title);
//   } on NotFoundException {
//     return 0;
//   }
// }

// PASO 4: descomenta estas clases y la función.
// sealed class Result<T> {
//   const Result();
// }
//
// class Ok<T> extends Result<T> {
//   const Ok(this.value);
//
//   final T value;
// }
//
// class Err<T> extends Result<T> {
//   const Err(this.message);
//
//   final String message;
// }
//
// Future<Result<int>> tryCopies(String title) async {
//   try {
//     return Ok(await copiesOf(title));
//   } on NotFoundException catch (e) {
//     return Err(e.toString());
//   }
// }
