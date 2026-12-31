import 'book.dart';

/// Libros cuyo título contiene [query], sin distinguir mayúsculas.
List<Book> searchByTitle(List<Book> books, String query) => [
  for (final book in books)
    if (matches(book.title, query)) book,
];

/// Auxiliar para los archivos de `src/`.
bool matches(String text, String query) => text.toLowerCase().contains(query.toLowerCase());
