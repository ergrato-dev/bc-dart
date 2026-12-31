import 'item_category.dart';

// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación y adapta los datos a tu dominio.
// No cambies los nombres ni los parámetros: los tests los usan.

/// Elemento de tu dominio. Dos elementos son iguales si tienen el mismo [id].
class Item {
  /// Paso 3. Guarda [initialStock] en un campo privado y suma 1 a [totalCreated].
  ///
  /// Lanza [ArgumentError] si [initialStock] es negativo.
  Item(this.id, this.name, int initialStock, {this.category = ItemCategory.general}) {
    throw UnimplementedError('Paso 3');
  }

  /// Paso 4. Elemento sin existencias. Debe contar una sola vez en [totalCreated].
  Item.outOfStock(this.id, this.name) : category = ItemCategory.general {
    throw UnimplementedError('Paso 4');
  }

  /// Paso 5. Construye desde un Map con las claves 'id', 'name', 'stock' y 'category'.
  ///
  /// Sin 'name' usa 'Sin nombre'. Si 'stock' falta o no es un entero, usa 0.
  /// Lanza [ArgumentError] si 'id' falta o está vacío.
  factory Item.fromRecord(Map<String, String> record) => throw UnimplementedError('Paso 5');

  final String id;
  final String name;
  final ItemCategory category;

  /// Instancias creadas con cualquiera de los constructores.
  static int totalCreated = 0;

  /// Paso 6. Existencias actuales.
  int get stock => throw UnimplementedError('Paso 6');

  /// Paso 6. Lanza [ArgumentError] si [value] es negativo y conserva el valor anterior.
  set stock(int value) => throw UnimplementedError('Paso 6');

  /// Paso 7. Igualdad por [id].
  @override
  bool operator ==(Object other) => throw UnimplementedError('Paso 7');

  /// Paso 7. Coherente con `==`.
  @override
  int get hashCode => throw UnimplementedError('Paso 7');

  /// Paso 8. Una línea legible con nombre, categoría y existencias.
  @override
  String toString() => throw UnimplementedError('Paso 8');
}
