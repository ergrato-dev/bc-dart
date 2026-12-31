// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación y adapta los datos a tu dominio.
// No cambies los nombres ni los parámetros: los tests los usan.

/// Elemento de tu dominio.
class Item {
  /// Paso 1. Agrega un `assert` que exija `quantity >= 0`: es una invariante interna.
  ///
  /// La validación de datos externos va en `item_parser.dart`, porque el `assert` puede estar apagado.
  const Item({required this.id, required this.name, required this.quantity});

  final String id;
  final String name;
  final int quantity;
}
