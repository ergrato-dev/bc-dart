// Tests dados: ejecútalos con `dart test`. Aprenderás a escribirlos más adelante.
import 'package:catalogo_de_objetos/models/item.dart';
import 'package:catalogo_de_objetos/models/item_category.dart';
import 'package:catalogo_de_objetos/repository/item_repository.dart';
import 'package:test/test.dart';

ItemRepository buildSample() => ItemRepository()
  ..add(Item('X1', 'A', 3))
  ..add(Item.outOfStock('X2', 'B'))
  ..add(Item('X3', 'C', 5));

void main() {
  test('Paso 9: rechaza un id repetido', () {
    final repository = ItemRepository();
    expect(repository.add(Item('X1', 'A', 3)), isTrue);
    expect(repository.add(Item('X1', 'Otro', 9)), isFalse);
    expect(repository.totalStock(), 3);
  });

  test('Paso 10: solo los disponibles, en orden', () {
    expect(buildSample().availableItems().map((item) => item.id), ['X1', 'X3']);
  });

  test('Paso 11: suma las existencias', () {
    expect(buildSample().totalStock(), 8);
    expect(ItemRepository().totalStock(), 0);
  });

  test('Paso 12: cuenta por categoría e incluye las vacías', () {
    expect(buildSample().countByCategory(), {ItemCategory.general: 3, ItemCategory.featured: 0});
  });
}
