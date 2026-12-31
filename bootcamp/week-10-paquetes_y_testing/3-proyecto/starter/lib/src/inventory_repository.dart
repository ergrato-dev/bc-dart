import 'item.dart';

/// Dónde se guardan los elementos.
abstract interface class InventoryRepository {
  Future<Item?> findById(String id);

  /// Agrega [item] o reemplaza el que tenga el mismo id.
  Future<void> save(Item item);

  Future<List<Item>> all();
}

/// Repositorio en memoria. Sirve como fake en los tests.
class MemoryInventoryRepository implements InventoryRepository {
  final _items = <String, Item>{};

  @override
  Future<Item?> findById(String id) async => _items[id];

  @override
  Future<void> save(Item item) async => _items[item.id] = item;

  @override
  Future<List<Item>> all() async => _items.values.toList();
}
