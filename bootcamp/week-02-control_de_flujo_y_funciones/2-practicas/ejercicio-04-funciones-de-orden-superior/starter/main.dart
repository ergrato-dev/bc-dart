// Ejercicio 04 — Funciones de Orden Superior
// Qué: recibir y devolver funciones, y usar closures con estado.
// Para qué: where, map y los callbacks de Flutter funcionan así.
// Impacto: sin esto, la semana 3 parece magia.

void main() {
  print('=== Ejercicio 04: Funciones de Orden Superior ===');

  // ============================================
  // PASO 1: recibir una función
  // Descomenta las siguientes líneas:
  // ============================================
  // repeat(2, (i) => print('Aviso $i enviado'));

  // ============================================
  // PASO 2: devolver una regla configurada
  // Descomenta las siguientes líneas:
  // ============================================
  // final isLate = longerThan(15);
  // final isVeryLate = longerThan(60);
  // print('20 días: tarde ${isLate(20)}, muy tarde ${isVeryLate(20)}');

  // ============================================
  // PASO 3: combinar reglas
  // Descomenta las siguientes líneas:
  // ============================================
  // final needsCall = both(longerThan(15), (days) => days.isEven);
  // print('20 días: ${needsCall(20)}, 21 días: ${needsCall(21)}');

  // ============================================
  // PASO 4: un closure con estado
  // Descomenta las siguientes líneas:
  // ============================================
  // final addFee = makeAccumulator();
  // addFee(500);
  // print('Total: ${addFee(1500)}');
}

// PASO 1: descomenta esta declaración junto con las líneas de arriba.
// void repeat(int times, void Function(int) action) {
//   for (var i = 1; i <= times; i++) {
//     action(i);
//   }
// }

// PASO 2: descomenta esta declaración junto con las líneas de arriba.
// bool Function(int) longerThan(int limit) =>
//     (days) => days > limit;

// PASO 3: descomenta esta declaración junto con las líneas de arriba.
// bool Function(int) both(bool Function(int) a, bool Function(int) b) =>
//     (n) => a(n) && b(n);

// PASO 4: descomenta esta declaración junto con las líneas de arriba.
// int Function(int) makeAccumulator() {
//   var total = 0;
//   return (amount) => total += amount;
// }
