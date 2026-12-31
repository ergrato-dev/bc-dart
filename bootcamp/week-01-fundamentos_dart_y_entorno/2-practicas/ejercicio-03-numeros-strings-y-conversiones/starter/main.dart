// Ejercicio 03 — Números, Strings y Conversiones
// Qué: practicar /, ~/, %, métodos de String y tryParse.
// Para qué: casi todo dato que entra a un programa llega como texto.
// Impacto: sin esto, un dato mal escrito detiene el programa.

void main() {
  print('=== Ejercicio 03: Números, Strings y Conversiones ===');

  // ============================================
  // PASO 1: las tres divisiones
  // Descomenta las siguientes líneas:
  // ============================================
  // const books = 17;
  // const perShelf = 5;
  // print('Promedio: ${books / perShelf}');
  // print('Estantes llenos: ${books ~/ perShelf}');
  // print('Libros sueltos: ${books % perShelf}');

  // ============================================
  // PASO 2: limpiar un texto
  // Descomenta las siguientes líneas:
  // ============================================
  // const rawTitle = '  clean code ';
  // final cleanTitle = rawTitle.trim().toUpperCase();
  // print('[$cleanTitle]');
  // print('Original: ${rawTitle.length} caracteres, limpio: ${cleanTitle.length}');

  // ============================================
  // PASO 3: dinero en centavos
  // Descomenta las siguientes líneas:
  // ============================================
  // print(0.1 + 0.2);
  // const feeInCents = 1050;
  // const days = 3;
  // final totalInCents = feeInCents * days;
  // print('Multa: \$${(totalInCents / 100).toStringAsFixed(2)}');

  // ============================================
  // PASO 4: convertir sin caerse
  // Descomenta las siguientes líneas:
  // ============================================
  // final validCopies = int.tryParse('12');
  // final invalidCopies = int.tryParse('doce');
  // print('Ejemplares: ${validCopies ?? 'dato inválido'}');
  // print('Ejemplares: ${invalidCopies ?? 'dato inválido'}');

  // ============================================
  // PASO 5: armar una línea alineada
  // Descomenta las siguientes líneas:
  // ============================================
  // print('${'Título'.padRight(12)}|${'Copias'.padLeft(8)}');
  // print('${'Dune'.padRight(12)}|${'5'.padLeft(8)}');
}
