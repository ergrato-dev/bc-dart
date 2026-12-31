import '../entities/item.dart';
import '../repositories/items_repository.dart';

// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación.
// Puedes agregar campos, reglas y archivos; no cambies lo que ya está: los tests lo usan.

/// Crea un elemento que cumpla las reglas del dominio.
class CreateItem {
  // ignore: avoid_unused_constructor_parameters
  const CreateItem(ItemsRepository repository);

  /// Paso 2. Valida y guarda [item].
  ///
  /// Lanza `ValidationFailure` con **todos** los errores si el id o el nombre están vacíos o la
  /// cantidad es negativa, más al menos una regla propia que acepte el id 'X1' y el nombre 'Alfa'.
  /// Lanza `DuplicateFailure` si el id ya existe. En ambos casos no guarda nada.
  Future<void> call(Item item) => throw UnimplementedError('Paso 2');
}
