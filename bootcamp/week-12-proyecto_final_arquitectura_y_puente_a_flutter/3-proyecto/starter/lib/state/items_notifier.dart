import '../domain/entities/item.dart';
import '../domain/usecases/create_item.dart';
import '../domain/usecases/get_items.dart';
import 'items_state.dart';
import 'state_holder.dart';

// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación.
// Puedes agregar campos, reglas y archivos; no cambies lo que ya está: los tests lo usan.

/// Une los casos de uso con el estado. No sabe quién muestra el resultado.
class ItemsNotifier extends StateHolder<ItemsState> {
  // ignore: avoid_unused_constructor_parameters
  ItemsNotifier({required GetItems getItems, required CreateItem createItem})
    : super(const ItemsInitial());

  /// Paso 8. Emite [ItemsLoading] y después [ItemsLoaded] o [ItemsError].
  ///
  /// Solo un `Failure` se convierte en [ItemsError]: un bug se propaga. Si se cerró mientras
  /// cargaba, termina sin emitir ni fallar.
  Future<void> load() => throw UnimplementedError('Paso 8');

  /// Paso 8. Crea [item] y vuelve a cargar. Devuelve si se pudo; si no, emite [ItemsError].
  Future<bool> create(Item item) => throw UnimplementedError('Paso 8');
}
