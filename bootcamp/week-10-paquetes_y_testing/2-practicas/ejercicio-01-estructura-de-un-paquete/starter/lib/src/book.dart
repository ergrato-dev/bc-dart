import 'isbn.dart';

/// Libro del catálogo.
class Book {
  Book(this.title, String isbn) : isbn = normalizeIsbn(isbn);

  final String title;
  final String isbn;
}
