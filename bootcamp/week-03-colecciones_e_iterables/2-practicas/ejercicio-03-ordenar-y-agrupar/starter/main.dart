// Ejercicio 03 — Ordenar y Agrupar
// Qué: practicar sort sobre una copia, comparadores y agrupación.
// Para qué: ordenar y agrupar está en casi todo listado o reporte.
// Impacto: sin esto se modifica la lista original sin querer.

void main() {
  print('=== Ejercicio 03: Ordenar y Agrupar ===');

  // ============================================
  // PASO 1: comprobar que where es perezoso
  // Descomenta las siguientes líneas:
  // ============================================
  // final stock = [2, 0];
  // final inStock = stock.where((n) {
  //   print('reviso $n');
  //   return n > 0;
  // });
  // print('todavía no he revisado');
  // print(inStock.toList());

  // ============================================
  // PASO 2: ordenar una copia
  // Descomenta las siguientes líneas:
  // ============================================
  // final titles = ['Dune', '1984', 'Clean Code'];
  // final sortedTitles = [...titles]..sort();
  // print(sortedTitles);
  // print(titles);

  // ============================================
  // PASO 3: dos criterios
  // Descomenta las siguientes líneas:
  // ============================================
  // final books = [
  //   {'title': 'Rayuela', 'copies': '2'},
  //   {'title': 'Dune', 'copies': '5'},
  //   {'title': '1984', 'copies': '2'},
  // ];
  // int copiesOf(Map<String, String> book) => int.tryParse(book['copies'] ?? '') ?? 0;
  // books.sort((a, b) {
  //   final byCopies = copiesOf(b).compareTo(copiesOf(a));
  //   return byCopies != 0 ? byCopies : (a['title'] ?? '').compareTo(b['title'] ?? '');
  // });
  // print(books.map((b) => b['title']).toList());

  // ============================================
  // PASO 4: agrupar y contar
  // Descomenta las siguientes líneas:
  // ============================================
  // final loans = [('Ana', 'Dune'), ('Luis', '1984'), ('Ana', 'Rayuela')];
  // final byReader = <String, List<String>>{};
  // final counts = <String, int>{};
  // for (final (reader, title) in loans) {
  //   byReader.putIfAbsent(reader, () => []).add(title);
  //   counts.update(reader, (n) => n + 1, ifAbsent: () => 1);
  // }
  // print(byReader);
  // print(counts);
}
