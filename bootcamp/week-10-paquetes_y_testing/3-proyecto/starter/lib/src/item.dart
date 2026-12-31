/// Elemento de tu dominio. Dos elementos con los mismos datos son iguales.
class Item {
  const Item({required this.id, required this.name, required this.quantity});

  final String id;
  final String name;
  final int quantity;

  Item withQuantity(int quantity) => Item(id: id, name: name, quantity: quantity);

  @override
  bool operator ==(Object other) =>
      other is Item && other.id == id && other.name == name && other.quantity == quantity;

  @override
  int get hashCode => Object.hash(id, name, quantity);

  @override
  String toString() => '$id: $name ($quantity)';
}
