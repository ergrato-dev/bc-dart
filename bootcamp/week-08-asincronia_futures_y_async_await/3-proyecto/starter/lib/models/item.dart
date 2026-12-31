/// Elemento de tu dominio.
class Item {
  const Item({required this.id, required this.name, required this.quantity});

  final String id;
  final String name;
  final int quantity;

  @override
  String toString() => '$id: $name ($quantity)';
}
