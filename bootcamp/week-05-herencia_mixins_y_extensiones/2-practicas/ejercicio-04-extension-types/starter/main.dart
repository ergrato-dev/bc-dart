// Ejercicio 04 — Extension Types
// Qué: dar un tipo propio a valores primitivos sin crear objetos nuevos.
// Para qué: que el compilador distinga un ISBN de un código de socio.
// Impacto: sin esto, dos String intercambiados pasan inadvertidos.

void main() {
  print('=== Ejercicio 04: Extension Types ===');

  // ============================================
  // PASO 1: un tipo propio
  // Descomenta las siguientes líneas:
  // ============================================
  // const isbn = Isbn('978-0-441-17271-9');
  // const member = MemberId('S-01');
  // print(describeLoan(isbn, member));

  // ============================================
  // PASO 2: miembros propios
  // Descomenta las siguientes líneas:
  // ============================================
  // print(isbn.digits);

  // ============================================
  // PASO 3: operadores
  // Descomenta las siguientes líneas:
  // ============================================
  // const loan = Days(15);
  // final total = loan + const Days(7);
  // print(total.label);

  // ============================================
  // PASO 4: en runtime no existe
  // Descomenta las siguientes líneas:
  // ============================================
  // final Object? raw = total;
  // print(raw is int);
  // print(raw);

  // ============================================
  // PASO 5: extensión sobre un tipo nullable
  // Descomenta las siguientes líneas:
  // ============================================
  // String? author;
  // print(author.orUnknown);
  // author = 'Frank Herbert';
  // print(author.orUnknown);
}

// PASO 1 y 2: descomenta estos tipos y la función.
// extension type const Isbn(String value) {
//   String get digits => value.replaceAll('-', '');
// }
//
// extension type const MemberId(String value) {}
//
// String describeLoan(Isbn isbn, MemberId member) => '${isbn.value} para ${member.value}';

// PASO 3: descomenta este tipo.
// extension type const Days(int value) {
//   Days operator +(Days other) => Days(value + other.value);
//
//   String get label => '$value días';
// }

// PASO 5: descomenta esta extensión.
// extension OptionalText on String? {
//   String get orUnknown => this ?? 'Desconocido';
// }
