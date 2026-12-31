import 'inventory_exceptions.dart';
import 'inventory_repository.dart';
import 'item.dart';
import 'stock_alert.dart';

// NOTA PARA EL APRENDIZ:
// Este archivo tiene 3 defectos: su comportamiento no coincide con la documentación.
// No los busques leyendo. Escribe un test por cada frase de la documentación y deja que fallen.

/// Reglas del inventario.
class InventoryService {
  InventoryService(this._repository, this._alert, {this.minStock = 5});

  final InventoryRepository _repository;
  final StockAlert _alert;

  /// Cantidad a partir de la cual un elemento tiene pocas existencias, **incluida**.
  final int minStock;

  /// Guarda un elemento nuevo.
  ///
  /// Lanza [ArgumentError] si el nombre está vacío o solo tiene espacios, o si la cantidad es
  /// negativa. Lanza [DuplicateItemException] si el id ya existe.
  Future<void> register(Item item) async {
    if (item.name.isEmpty) throw ArgumentError.value(item.name, 'name', 'está vacío');
    if (item.quantity < 0) throw ArgumentError.value(item.quantity, 'quantity', 'es negativa');
    if (await _repository.findById(item.id) != null) throw DuplicateItemException(item.id);
    await _repository.save(item);
  }

  /// Retira [amount] unidades, guarda el cambio y devuelve el elemento actualizado.
  ///
  /// Se pueden retirar todas las existencias. Avisa con [StockAlert] si quedan [minStock] o menos.
  /// Lanza [ArgumentError] si [amount] no es positivo, [ItemNotFoundException] si el id no existe
  /// e [InsufficientStockException] si no alcanza. Cuando lanza, no guarda ni avisa.
  Future<Item> withdraw(String id, int amount) async {
    if (amount <= 0) throw ArgumentError.value(amount, 'amount', 'debe ser positivo');
    final item = await _repository.findById(id);
    if (item == null) throw ItemNotFoundException(id);
    if (amount >= item.quantity) {
      throw InsufficientStockException(id, available: item.quantity, requested: amount);
    }
    final updated = item.withQuantity(item.quantity - amount);
    await _repository.save(updated);
    if (updated.quantity < minStock) await _alert.lowStock(updated);
    return updated;
  }

  /// Elementos con [minStock] unidades o menos, del más escaso al menos escaso.
  Future<List<Item>> lowStock() async {
    final items = [
      for (final item in await _repository.all())
        if (item.quantity <= minStock) item,
    ];
    return items..sort((a, b) => a.quantity.compareTo(b.quantity));
  }
}
