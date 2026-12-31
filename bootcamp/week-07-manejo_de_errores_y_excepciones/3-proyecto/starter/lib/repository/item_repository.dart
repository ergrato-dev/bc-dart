import '../errors/item_exceptions.dart';
import '../models/item.dart';

// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación y adapta los datos a tu dominio.
// No cambies los nombres ni los parámetros: los tests los usan.

/// Colección de elementos. Declara tú la estructura privada.
class ItemRepository {
  /// Paso 4. Agrega [item].
  void add(Item item) => throw UnimplementedError('Paso 4');

  /// Paso 4. Devuelve el elemento o lanza [ItemNotFoundException].
  Item findById(String id) => throw UnimplementedError('Paso 4');
}
