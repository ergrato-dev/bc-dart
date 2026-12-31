// Ejercicio 01 — JSON Validado
// Qué: leer y escribir JSON con validación.
// Para qué: que un dato externo malo no entre al resto del programa.
// Impacto: un cast directo falla lejos del origen y no dice qué dato era.

// PASO 1: descomenta este import.
// import 'dart:convert';

void main() {
  print('=== Ejercicio 01: JSON Validado ===');

  // ============================================
  // PASO 1: de texto a mapa
  // Descomenta las siguientes líneas:
  // ============================================
  // final Object? data = jsonDecode('{"title": "Dune", "copies": 3}');
  // if (data is Map<String, Object?>) print('${data['title']} tiene ${data.length} campos');

  // ============================================
  // PASO 2: un modelo que valida
  // Descomenta las siguientes líneas:
  // ============================================
  // final book = Book.fromJson({'title': 'Dune', 'copies': 3});
  // print(jsonEncode(book));

  // ============================================
  // PASO 3: datos que no sirven
  // Descomenta las siguientes líneas:
  // ============================================
  // for (final raw in ['{roto', '{"title": 5, "copies": 3}', '{"title": "Dune", "copies": -1}']) {
  //   try {
  //     Book.fromJson(jsonDecode(raw) as Map<String, Object?>);
  //   } on FormatException catch (e) {
  //     print('rechazado: ${e.message.split('\n').first}');
  //   }
  // }

  // ============================================
  // PASO 4: decir cuál falló
  // Descomenta las siguientes líneas:
  // ============================================
  // print(readBooks('[{"title": "Dune", "copies": 3}]').length);
  // try {
  //   readBooks('[{"title": "Dune", "copies": 3}, {"title": "Momo"}]');
  // } on FormatException catch (e) {
  //   print(e.message);
  // }

  // ============================================
  // PASO 5: ida y vuelta
  // Descomenta las siguientes líneas:
  // ============================================
  // final copy = Book.fromJson(jsonDecode(jsonEncode(book)) as Map<String, Object?>);
  // print(copy.title == book.title && copy.copies == book.copies);
}

// PASO 2: descomenta esta clase.
// class Book {
//   const Book({required this.title, required this.copies});
//
//   factory Book.fromJson(Map<String, Object?> json) => switch (json) {
//     {'title': final String title, 'copies': final int copies} when copies >= 0 => Book(
//       title: title,
//       copies: copies,
//     ),
//     _ => throw FormatException('libro inválido: $json'),
//   };
//
//   final String title;
//   final int copies;
//
//   Map<String, Object?> toJson() => {'title': title, 'copies': copies};
// }

// PASO 4: descomenta esta función.
// List<Book> readBooks(String raw) {
//   final Object? data = jsonDecode(raw);
//   if (data is! List<Object?>) throw const FormatException('se esperaba una lista');
//   return [
//     for (final (index, entry) in data.indexed)
//       if (entry is Map<String, Object?> && entry.containsKey('copies'))
//         Book.fromJson(entry)
//       else
//         throw FormatException('registro $index: falta "copies"'),
//   ];
// }
