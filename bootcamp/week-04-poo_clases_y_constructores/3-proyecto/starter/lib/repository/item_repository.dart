import '../models/item.dart';
import '../models/item_category.dart';

// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación y adapta los datos a tu dominio.
// No cambies los nombres ni los parámetros: los tests los usan.

/// Colección de elementos sin ids repetidos. Declara tú la lista privada.
class ItemRepository {
  /// Paso 9. Agrega [item] y devuelve `true`, o `false` si ya había uno igual.
  bool add(Item item) => throw UnimplementedError('Paso 9');

  /// Paso 10. Elementos con existencias, en orden de llegada, con `where`.
  List<Item> availableItems() => throw UnimplementedError('Paso 10');

  /// Paso 11. Suma de las existencias de todos los elementos, con `fold`.
  int totalStock() => throw UnimplementedError('Paso 11');

  /// Paso 12. Cantidad de elementos por categoría. Incluye las que tienen 0.
  Map<ItemCategory, int> countByCategory() => throw UnimplementedError('Paso 12');
}
