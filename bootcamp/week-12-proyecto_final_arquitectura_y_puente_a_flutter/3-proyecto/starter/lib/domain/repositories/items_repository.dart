import '../entities/item.dart';

/// Contrato que el dominio necesita. Quién lo cumple, y cómo, se decide en `data/`.
///
/// Cualquier fallo esperado llega como un `Failure`.
abstract interface class ItemsRepository {
  Future<List<Item>> getItems();

  Future<void> createItem(Item item);
}
