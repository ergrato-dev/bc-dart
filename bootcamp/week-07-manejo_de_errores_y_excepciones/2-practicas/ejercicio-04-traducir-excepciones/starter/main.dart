// Ejercicio 04 — Traducir Excepciones
// Qué: cambiar errores técnicos por errores de tu dominio sin perder información.
// Para qué: saber qué dato falló y dónde nació el problema.
// Impacto: sin esto, un FormatException no dice qué registro estaba mal.

void main() {
  print('=== Ejercicio 04: Traducir Excepciones ===');

  // ============================================
  // PASO 1: traducir con contexto
  // Descomenta las siguientes líneas:
  // ============================================
  // try {
  //   copiesFrom('Dune;x');
  // } on RecordFormatException catch (e) {
  //   print(e);
  //   print(e.cause is FormatException);
  // }

  // ============================================
  // PASO 2: comprobar en lugar de capturar
  // Descomenta las siguientes líneas:
  // ============================================
  // try {
  //   copiesFrom('Dune');
  // } on RecordFormatException catch (e) {
  //   print(e.cause);
  // }

  // ============================================
  // PASO 3: conservar el rastro
  // Descomenta las siguientes líneas:
  // ============================================
  // try {
  //   copiesFrom('Dune;x');
  // } on RecordFormatException catch (_, stackTrace) {
  //   print(stackTrace.toString().contains('int.parse'));
  // }

  // ============================================
  // PASO 4: limpiar siempre
  // Descomenta las siguientes líneas:
  // ============================================
  // print(withSession(() => copiesFrom('Dune;5')));
  // try {
  //   withSession(() => copiesFrom('Dune;x'));
  // } on RecordFormatException {
  //   print('No se pudo leer el registro');
  // }
}

// PASO 1 a 3: descomenta esta clase y la función.
// class RecordFormatException implements Exception {
//   const RecordFormatException(this.line, this.cause);
//
//   final String line;
//   final Object cause;
//
//   @override
//   String toString() => 'RecordFormatException: no se pudo leer "$line"';
// }
//
// int copiesFrom(String line) {
//   final parts = line.split(';');
//   if (parts.length != 2) {
//     throw RecordFormatException(line, 'se esperaban 2 partes y hay ${parts.length}');
//   }
//   try {
//     return int.parse(parts[1]);
//   } on FormatException catch (e, stackTrace) {
//     Error.throwWithStackTrace(RecordFormatException(line, e), stackTrace);
//   }
// }

// PASO 4: descomenta esta función.
// T withSession<T>(T Function() action) {
//   print('abierta');
//   try {
//     return action();
//   } finally {
//     print('cerrada');
//   }
// }
