// Tests dados: ejecútalos con `dart test`. Aprenderás a escribirlos más adelante.
import 'package:repositorio_generico/models/item.dart';
import 'package:repositorio_generico/models/operation_result.dart';
import 'package:test/test.dart';

Item itemWith(int quantity) => Item(id: 'X1', name: 'A', category: 'c', quantity: quantity);

void main() {
  const valid = <String, Object?>{'id': 'X1', 'name': 'A', 'category': 'c', 'quantity': 3};

  test('Paso 1: construye desde un mapa válido', () {
    final item = Item.tryParse(valid);
    expect((item?.id, item?.name, item?.category, item?.quantity), ('X1', 'A', 'c', 3));
    expect(Item.tryParse({...valid, 'extra': true}), isNotNull);
  });

  test('Paso 1: rechaza claves ausentes, tipos distintos y valores inválidos', () {
    expect(Item.tryParse({'id': 'X1'}), isNull);
    expect(Item.tryParse({...valid, 'quantity': '3'}), isNull);
    expect(Item.tryParse({...valid, 'quantity': -1}), isNull);
    expect(Item.tryParse({...valid, 'id': ''}), isNull);
  });

  test('Paso 2: clasifica las existencias', () {
    final levels = [0, 1, 4, 5].map((quantity) => itemWith(quantity).level);
    expect(levels, [StockLevel.empty, StockLevel.low, StockLevel.low, StockLevel.normal]);
  });

  test('Paso 3: un mensaje distinto por caso', () {
    String label(Item item) => 'etiqueta-${item.name}';
    final messages = [
      describeResult(Success(itemWith(1)), label),
      describeResult(const NotFound<Item>('X9'), label),
      describeResult(const Duplicate<Item>('X9'), label),
    ];
    expect(messages[0], contains('etiqueta-A'));
    expect(messages[1], contains('X9'));
    expect(messages[2], contains('X9'));
    expect(messages.toSet(), hasLength(3));
  });
}
