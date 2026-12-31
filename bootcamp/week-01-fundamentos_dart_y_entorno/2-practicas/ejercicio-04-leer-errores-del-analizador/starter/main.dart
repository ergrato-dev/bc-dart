// Ejercicio 04 — Leer Errores del Analizador
// Qué: provocar errores típicos, leer el mensaje y corregirlos.
// Para qué: leer un diagnóstico ahorra más tiempo que memorizar sintaxis.
// Impacto: sin esto se cambian líneas al azar hasta que algo compila.

void main() {
  print('=== Ejercicio 04: Leer Errores del Analizador ===');

  // ============================================
  // PASO 1: tipo incorrecto
  // Descomenta la línea ✗, corre `dart analyze`, lee el mensaje y vuelve a comentarla.
  // ============================================
  // ✗ int copies = '3';

  // Descomenta la versión corregida:
  // final copies = int.tryParse('3') ?? 0;
  // print('Copias: $copies');

  // ============================================
  // PASO 2: nombre que no existe
  // Descomenta la línea ✗, corre `dart analyze`, lee el mensaje y vuelve a comentarla.
  // ============================================
  // ✗ print(Title);

  // Descomenta la versión corregida:
  // const title = 'Dune';
  // print('Título: $title');

  // ============================================
  // PASO 3: valor que puede ser null
  // Descomenta la línea ✗, corre `dart analyze`, lee el mensaje y vuelve a comentarla.
  // ============================================
  // ✗ print(int.tryParse('x').isEven);

  // Descomenta la versión corregida:
  // print('¿Par?: ${int.tryParse('x')?.isEven ?? 'sin dato'}');

  // ============================================
  // PASO 4: reasignar un final
  // Descomenta la línea ✗, corre `dart analyze`, lee el mensaje y vuelve a comentarla.
  // ============================================
  // ✗ final stock = 3; stock = 2;

  // Descomenta la versión corregida:
  // var stock = 3;
  // stock -= 1;
  // print('Stock: $stock');

  // ============================================
  // PASO 5: división que devuelve double
  // Descomenta la línea ✗, corre `dart analyze`, lee el mensaje y vuelve a comentarla.
  // ============================================
  // ✗ int half = 10 / 2;

  // Descomenta la versión corregida:
  // final half = 10 ~/ 2;
  // print('Mitad: $half');
}
