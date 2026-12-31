// Ejercicio 03 — Dot Shorthands
// Qué: omitir el nombre del tipo cuando el contexto ya lo indica.
// Para qué: escribir switch y argumentos más cortos sin perder revisión de tipos.
// Impacto: sin esto, el código reciente de Dart y Flutter resulta difícil de leer.

void main() {
  print('=== Ejercicio 03: Dot Shorthands ===');

  // ============================================
  // PASO 1: argumentos y variables
  // Descomenta las siguientes líneas:
  // ============================================
  // const LoanStatus initial = .active;
  // print(initial.name);
  // printStatus(.overdue);

  // ============================================
  // PASO 2: switch exhaustivo
  // Descomenta las siguientes líneas:
  // ============================================
  // for (final status in LoanStatus.values) {
  //   print(messageFor(status));
  // }

  // ============================================
  // PASO 3: constructores y estáticos
  // Descomenta las siguientes líneas:
  // ============================================
  // const Money fine = .new(500);
  // const Money none = .zero();
  // final Money paid = .parse('300');
  // print(fine.cents + none.cents + paid.cents);

  // ============================================
  // PASO 4: comparar con ==
  // Descomenta las siguientes líneas:
  // ============================================
  // final pending = LoanStatus.values.where((status) => status != .returned);
  // print(pending.map((status) => status.name).toList());
}

// PASO 1: descomenta este enum y la función.
// enum LoanStatus { active, returned, overdue }
//
// void printStatus(LoanStatus status) => print(status.name);

// PASO 2: descomenta esta función.
// String messageFor(LoanStatus status) => switch (status) {
//   .active => 'En préstamo',
//   .returned => 'Devuelto',
//   .overdue => 'Vencido',
// };

// PASO 3: descomenta esta clase.
// class Money {
//   const Money(this.cents);
//   const Money.zero() : cents = 0;
//
//   final int cents;
//
//   static Money parse(String raw) => Money(int.parse(raw));
// }
