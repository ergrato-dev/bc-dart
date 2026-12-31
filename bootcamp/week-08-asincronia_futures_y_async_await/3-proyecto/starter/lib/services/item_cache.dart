import '../data/item_source.dart';
import '../models/item.dart';

// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación y adapta los datos a tu dominio.
// No cambies los nombres ni los parámetros: los tests los usan.

/// Evita cargar dos veces la misma fuente.
class ItemCache {
  ItemCache(this._source);

  // Borra este ignore cuando uses el campo.
  // ignore: unused_field
  final ItemSource _source;

  /// Paso 7. Devuelve los elementos de la fuente y la consulta una sola vez, aunque dos llamadas
  /// coincidan. Si la carga falla, la siguiente llamada vuelve a intentarlo.
  Future<List<Item>> get() => throw UnimplementedError('Paso 7');
}
