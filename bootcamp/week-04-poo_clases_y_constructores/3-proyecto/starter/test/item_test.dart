// Tests dados: ejecútalos con `dart test`. Aprenderás a escribirlos más adelante.
import 'package:catalogo_de_objetos/models/item.dart';
import 'package:catalogo_de_objetos/models/item_category.dart';
import 'package:test/test.dart';

void main() {
  test('Paso 1: cada categoría tiene un texto propio', () {
    final labels = ItemCategory.values.map((category) => category.label);
    expect(labels, everyElement(isNotEmpty));
    expect(labels.toSet(), hasLength(ItemCategory.values.length));
  });

  test('Paso 2: convierte texto en categoría', () {
    for (final category in ItemCategory.values) {
      expect(ItemCategory.parse(category.name), category);
    }
    expect(ItemCategory.parse('no-existe'), ItemCategory.general);
    expect(ItemCategory.parse(null), ItemCategory.general);
  });

  test('Paso 3: el constructor guarda, valida y cuenta', () {
    final before = Item.totalCreated;
    final item = Item('X1', 'A', 3, category: ItemCategory.featured);
    expect((item.id, item.name, item.stock), ('X1', 'A', 3));
    expect(item.category, ItemCategory.featured);
    expect(Item.totalCreated, before + 1);
    expect(() => Item('X2', 'B', -1), throwsArgumentError);
  });

  test('Paso 4: outOfStock empieza en 0 y cuenta una vez', () {
    final before = Item.totalCreated;
    expect(Item.outOfStock('X1', 'A').stock, 0);
    expect(Item.totalCreated, before + 1);
  });

  test('Paso 5: construye desde un Map', () {
    final full = Item.fromRecord({'id': 'X1', 'name': 'A', 'stock': '5', 'category': 'featured'});
    expect((full.name, full.stock, full.category), ('A', 5, ItemCategory.featured));

    final partial = Item.fromRecord({'id': 'X2', 'stock': 'abc'});
    expect((partial.name, partial.stock), ('Sin nombre', 0));

    expect(() => Item.fromRecord({'name': 'A'}), throwsArgumentError);
    expect(() => Item.fromRecord({'id': ''}), throwsArgumentError);
  });

  test('Paso 6: el setter rechaza negativos y conserva el valor', () {
    final item = Item('X1', 'A', 3);
    item.stock = 7;
    expect(item.stock, 7);
    expect(() => item.stock = -1, throwsArgumentError);
    expect(item.stock, 7);
  });

  test('Paso 7: igualdad por id', () {
    final item = Item('X1', 'A', 3);
    final sameId = Item('X1', 'Otro', 9);
    expect(item, sameId);
    expect(item.hashCode, sameId.hashCode);
    expect(item == Item('X2', 'A', 3), isFalse);
    expect({item, sameId}, hasLength(1));
  });

  test('Paso 8: toString muestra nombre, categoría y existencias', () {
    final text = Item('X1', 'Nombre', 42).toString();
    expect(text, allOf(contains('Nombre'), contains(ItemCategory.general.label), contains('42')));
  });
}
