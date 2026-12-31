import '../entities/item.dart';
import '../repositories/items_repository.dart';

// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación.
// Puedes agregar campos, reglas y archivos; no cambies lo que ya está: los tests lo usan.

/// Consulta los elementos.
class GetItems {
  // ignore: avoid_unused_constructor_parameters
  const GetItems(ItemsRepository repository);

  /// Paso 1. Todos los elementos, ordenados por nombre sin distinguir mayúsculas.
  ///
  /// Guarda el repositorio en un campo privado. No modifiques la lista que devuelve.
  Future<List<Item>> call() => throw UnimplementedError('Paso 1');
}
