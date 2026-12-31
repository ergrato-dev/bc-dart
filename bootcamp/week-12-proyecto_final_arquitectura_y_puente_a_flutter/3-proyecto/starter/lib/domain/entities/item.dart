/// Elemento de tu dominio. No sabe de JSON, archivos ni pantallas.
class Item {
  const Item({required this.id, required this.name, required this.quantity});

  final String id;
  final String name;
  final int quantity;

  @override
  bool operator ==(Object other) =>
      other is Item && other.id == id && other.name == name && other.quantity == quantity;

  @override
  int get hashCode => Object.hash(id, name, quantity);

  @override
  String toString() => '$id: $name ($quantity)';
}
