// Ejercicio 04 — Enums con Miembros
// Qué: modelar un conjunto cerrado de valores con datos y comportamiento.
// Para qué: reemplazar textos sueltos por valores que revisa el compilador.
// Impacto: sin esto, un error de tipeo en un estado llega a producción.

void main() {
  print('=== Ejercicio 04: Enums con Miembros ===');

  // ============================================
  // PASO 1: enum simple
  // Descomenta las siguientes líneas:
  // ============================================
  // print(LoanStatus.values.map((status) => status.name).toList());
  // print(LoanStatus.overdue.index);

  // ============================================
  // PASO 2: campos y constructor
  // Descomenta las siguientes líneas:
  // ============================================
  // for (final type in MemberType.values) {
  //   print('${type.label}: ${type.loanDays} días');
  // }

  // ============================================
  // PASO 3: switch exhaustivo
  // Descomenta las siguientes líneas:
  // ============================================
  // print(messageFor(LoanStatus.active));
  // print(messageFor(LoanStatus.overdue));

  // ============================================
  // PASO 4: de texto a enum
  // Descomenta las siguientes líneas:
  // ============================================
  // print(MemberType.parse('teacher').label);
  // print(MemberType.parse('desconocido').label);
}

// PASO 1: descomenta este enum.
// enum LoanStatus { active, returned, overdue }

// PASO 2 y 4: descomenta este enum.
// enum MemberType {
//   student('Estudiante', 15),
//   teacher('Docente', 30),
//   external('Externo', 7);
//
//   const MemberType(this.label, this.loanDays);
//
//   final String label;
//   final int loanDays;
//
//   static MemberType parse(String? raw) => values.asNameMap()[raw] ?? external;
// }

// PASO 3: descomenta esta función.
// String messageFor(LoanStatus status) => switch (status) {
//   LoanStatus.active => 'En préstamo',
//   LoanStatus.returned => 'Devuelto',
//   LoanStatus.overdue => 'Vencido',
// };
