// Ejercicio 04 — Datos Anidados
// Qué: recorrer mapas y listas anidados sin usar !.
// Para qué: los datos reales casi nunca llegan planos.
// Impacto: sin esto, el primer campo ausente detiene el programa.

void main() {
  print('=== Ejercicio 04: Datos Anidados ===');

  // ============================================
  // PASO 1: leer con seguridad
  // Descomenta las siguientes líneas:
  // ============================================
  // final library = <String, List<String>>{
  //   'Ficción': ['Dune', '1984'],
  //   'Técnico': ['Clean Code'],
  // };
  // print(library['Ficción']?.length ?? 0);
  // print(library['Poesía']?.length ?? 0);

  // ============================================
  // PASO 2: aplanar
  // Descomenta las siguientes líneas:
  // ============================================
  // final allTitles = library.values.expand((titles) => titles).toList();
  // print(allTitles);

  // ============================================
  // PASO 3: transformar un Map
  // Descomenta las siguientes líneas:
  // ============================================
  // final totals = library.map((genre, titles) => MapEntry(genre, titles.length));
  // print(totals);

  // ============================================
  // PASO 4: elementos null-aware
  // Descomenta las siguientes líneas:
  // ============================================
  // String? subtitle;
  // final header = ['Catálogo', ?subtitle, 'Biblioteca'];
  // print(header);

  // ============================================
  // PASO 5: copia superficial
  // Descomenta las siguientes líneas:
  // ============================================
  // final shelf = [
  //   {'title': 'Dune'},
  // ];
  // final safeCopy = [
  //   for (final book in shelf) {...book},
  // ];
  // safeCopy.first['title'] = 'Cambiado';
  // print(shelf.first['title']);
}
