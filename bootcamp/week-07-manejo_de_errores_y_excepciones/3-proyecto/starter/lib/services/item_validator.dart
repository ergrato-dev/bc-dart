import '../models/item.dart';
import '../models/result.dart';

// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación y adapta los datos a tu dominio.
// No cambies los nombres ni los parámetros: los tests los usan.

/// Reglas de negocio de tu dominio.
class ItemValidator {
  const ItemValidator({this.maxQuantity = 1000});

  final int maxQuantity;

  /// Paso 5. Todos los mensajes de error de [item]. Vacía si es válido.
  ///
  /// Reglas dadas: `name` no puede quedar vacío ni tener solo espacios, y `quantity` no supera
  /// [maxQuantity]. Agrega al menos una regla propia de tu dominio, que acepte nombres como 'Alfa'.
  List<String> errorsIn(Item item) => throw UnimplementedError('Paso 5');

  /// Paso 6. [Ok] con el elemento, o [Err] con todos los mensajes unidos por '; '.
  Result<Item> validate(Item item) => throw UnimplementedError('Paso 6');
}
