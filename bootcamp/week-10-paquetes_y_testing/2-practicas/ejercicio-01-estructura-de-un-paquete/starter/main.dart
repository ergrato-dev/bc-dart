// Ejercicio 01 — Estructura de un Paquete
// Qué: usar un paquete por su puerta de entrada.
// Para qué: separar lo público de los detalles que pueden cambiar.
// Impacto: si todo es público, cualquier cambio interno rompe a quien te usa.

// PASO 1: descomenta este import.
// import 'package:catalogo/catalogo.dart';

void main() {
  print('=== Ejercicio 01: Estructura de un Paquete ===');

  // ============================================
  // PASO 1: usar una clase exportada
  // Descomenta las siguientes líneas:
  // ============================================
  // final books = [Book('Dune', '978-0441-17271-9'), Book('Momo', '978-8420-46498-7')];
  // print(books.first.title);

  // ============================================
  // PASO 2: exportar solo una función
  // Descomenta las siguientes líneas:
  // ============================================
  // for (final book in searchByTitle(books, 'MO')) {
  //   print('encontrado: ${book.title}');
  // }

  // ============================================
  // PASO 3: un detalle interno que trabaja por dentro
  // Descomenta las siguientes líneas:
  // ============================================
  // print(books.first.isbn);
}
