import 'identifiable.dart';

// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación y adapta los datos a tu dominio.
// No cambies los nombres ni los parámetros: los tests los usan.

/// Nivel de existencias de un elemento.
enum StockLevel { empty, low, normal }

/// Elemento de tu dominio.
class Item implements Identifiable {
  const Item({
    required this.id,
    required this.name,
    required this.category,
    required this.quantity,
  });

  @override
  final String id;

  final String name;
  final String category;
  final int quantity;

  /// Paso 1. Valida [raw] con un patrón de mapa y construye el elemento.
  ///
  /// Exige 'id', 'name' y 'category' de tipo String y 'quantity' de tipo int.
  /// Devuelve `null` si falta una clave, un tipo no coincide, [id] está vacío o la cantidad es negativa.
  static Item? tryParse(Map<String, Object?> raw) => throw UnimplementedError('Paso 1');

  /// Paso 2. `empty` con 0, `low` de 1 a 4 y `normal` desde 5.
  ///
  /// Usa un `switch` con patrones relacionales y dot shorthands.
  StockLevel get level => throw UnimplementedError('Paso 2');
}
