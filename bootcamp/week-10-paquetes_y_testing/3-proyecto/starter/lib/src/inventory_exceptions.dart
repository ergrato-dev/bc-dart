/// El id ya está registrado.
class DuplicateItemException implements Exception {
  const DuplicateItemException(this.id);

  final String id;

  @override
  String toString() => 'Ya existe un elemento con id $id';
}

/// El id no existe.
class ItemNotFoundException implements Exception {
  const ItemNotFoundException(this.id);

  final String id;

  @override
  String toString() => 'No existe un elemento con id $id';
}

/// No hay unidades suficientes.
class InsufficientStockException implements Exception {
  const InsufficientStockException(this.id, {required this.available, required this.requested});

  final String id;
  final int available;
  final int requested;

  @override
  String toString() => '$id tiene $available unidades y se pidieron $requested';
}
