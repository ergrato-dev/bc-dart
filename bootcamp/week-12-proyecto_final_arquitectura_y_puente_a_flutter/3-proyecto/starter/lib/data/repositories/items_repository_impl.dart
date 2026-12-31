import '../../domain/entities/item.dart';
import '../../domain/repositories/items_repository.dart';
import '../datasources/items_local_data_source.dart';

// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación.
// Puedes agregar campos, reglas y archivos; no cambies lo que ya está: los tests lo usan.

/// Cumple el contrato del dominio con una fuente de datos.
///
/// Paso 6. Convierte entre modelo y entidad, y traduce [FormatException] y `FileSystemException` a
/// `StorageFailure`, con la excepción original en `cause`. Cualquier otro error se propaga.
class ItemsRepositoryImpl implements ItemsRepository {
  // ignore: avoid_unused_constructor_parameters
  const ItemsRepositoryImpl(ItemsLocalDataSource dataSource);

  @override
  Future<List<Item>> getItems() => throw UnimplementedError('Paso 6');

  @override
  Future<void> createItem(Item item) => throw UnimplementedError('Paso 6');
}
