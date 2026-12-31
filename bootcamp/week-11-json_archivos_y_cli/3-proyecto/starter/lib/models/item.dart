// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación y adapta los datos a tu dominio.
// No cambies los nombres ni los parámetros: los tests los usan.

/// Elemento de tu dominio.
class Item {
  const Item({required this.id, required this.name, required this.quantity});

  /// Paso 1. Crea un elemento desde JSON o lanza [FormatException] con el nombre del campo que falla.
  ///
  /// `id` y `name` son textos con algo más que espacios. `quantity` es un entero de 0 en adelante.
  factory Item.fromJson(Map<String, Object?> json) => throw UnimplementedError('Paso 1');

  final String id;
  final String name;
  final int quantity;

  /// Paso 1. Lo contrario de [Item.fromJson].
  Map<String, Object?> toJson() => throw UnimplementedError('Paso 1');

  @override
  String toString() => '$id: $name ($quantity)';
}
