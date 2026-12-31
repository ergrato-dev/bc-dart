// Ejercicio 04 — Patrones en Mapas y Bucles
// Qué: validar y extraer datos sin tipo con patrones.
// Para qué: convertir un Map externo en un objeto confiable.
// Impacto: sin esto, cada lectura necesita su is, su as y su if.

void main() {
  print('=== Ejercicio 04: Patrones en Mapas y Bucles ===');

  // ============================================
  // PASO 1: validar un mapa
  // Descomenta las siguientes líneas:
  // ============================================
  // final Map<String, Object?> raw = {'title': 'Dune', 'copies': 5};
  // if (raw case {'title': String title, 'copies': int copies}) {
  //   print('$title: $copies');
  // }

  // ============================================
  // PASO 2: de mapa a objeto
  // Descomenta las siguientes líneas:
  // ============================================
  // final records = <Map<String, Object?>>[
  //   raw,
  //   {'title': '1984', 'copies': 2},
  //   {'title': '', 'copies': 1},
  //   {'title': 'Sin copias'},
  // ];
  // final books = [for (final record in records) ?Book.tryParse(record)];
  // print(books.map((book) => book.title).toList());

  // ============================================
  // PASO 3: patrones relacionales
  // Descomenta las siguientes líneas:
  // ============================================
  // print([-1, 0, 4, 5].map(stockLevel).toList());

  // ============================================
  // PASO 4: desestructurar en un for
  // Descomenta las siguientes líneas:
  // ============================================
  // for (final (index, Book(:title, :copies)) in books.indexed) {
  //   print('${index + 1}. $title ($copies)');
  // }

  // ============================================
  // PASO 5: intercambiar
  // Descomenta las siguientes líneas:
  // ============================================
  // var first = 'Dune';
  // var second = '1984';
  // (first, second) = (second, first);
  // print('$first, $second');
}

// PASO 2: descomenta esta clase.
// class Book {
//   const Book(this.title, this.copies);
//
//   final String title;
//   final int copies;
//
//   static Book? tryParse(Map<String, Object?> raw) => switch (raw) {
//     {'title': String title, 'copies': int copies} when title.isNotEmpty && copies >= 0 => Book(
//       title,
//       copies,
//     ),
//     _ => null,
//   };
// }

// PASO 3: descomenta esta función.
// String stockLevel(int copies) => switch (copies) {
//   < 0 => 'Inválido',
//   0 => 'Agotado',
//   >= 1 && <= 4 => 'Bajo',
//   _ => 'Normal',
// };
