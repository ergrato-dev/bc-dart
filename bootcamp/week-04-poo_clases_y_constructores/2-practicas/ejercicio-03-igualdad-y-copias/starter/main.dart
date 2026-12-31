// Ejercicio 03 — Igualdad y Copias
// Qué: definir cuándo dos objetos son iguales y copiarlos con cambios.
// Para qué: buscar, eliminar duplicados y usar objetos como clave de un Map.
// Impacto: sin esto, un Set acepta el mismo libro dos veces.

void main() {
  print('=== Ejercicio 03: Igualdad y Copias ===');

  // ============================================
  // PASO 1: identidad por defecto
  // Descomenta las siguientes líneas:
  // ============================================
  // final shelfA = Shelf('A1');
  // final shelfB = Shelf('A1');
  // print(shelfA == shelfB);

  // ============================================
  // PASO 2: igualdad por valor
  // Descomenta las siguientes líneas:
  // ============================================
  // final first = Isbn('978-1');
  // final second = Isbn('978-1');
  // print(first == second);
  // print(identical(first, second));

  // ============================================
  // PASO 3: Set y Map
  // Descomenta las siguientes líneas:
  // ============================================
  // final codes = [first, second, Isbn('978-2')];
  // print(codes.toSet().length);
  //
  // final copies = {first: 3};
  // print(copies[Isbn('978-1')]);

  // ============================================
  // PASO 4: copyWith
  // Descomenta las siguientes líneas:
  // ============================================
  // const loan = Loan('Dune', 15);
  // final extended = loan.copyWith(days: 30);
  // print('${loan.title}: ${loan.days}');
  // print('${extended.title}: ${extended.days}');
}

// PASO 1: descomenta esta clase.
// class Shelf {
//   Shelf(this.code);
//
//   final String code;
// }

// PASO 2: descomenta esta clase.
// class Isbn {
//   const Isbn(this.value);
//
//   final String value;
//
//   @override
//   bool operator ==(Object other) => other is Isbn && other.value == value;
//
//   @override
//   int get hashCode => value.hashCode;
// }

// PASO 4: descomenta esta clase.
// class Loan {
//   const Loan(this.title, this.days);
//
//   final String title;
//   final int days;
//
//   Loan copyWith({String? title, int? days}) => Loan(title ?? this.title, days ?? this.days);
// }
