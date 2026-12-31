// Tests dados: ejecútalos con `dart test`. Aprenderás a escribirlos más adelante.
import 'package:catalogo_polimorfico/catalog.dart';
import 'package:catalogo_polimorfico/extensions/catalog_item_extensions.dart';
import 'package:catalogo_polimorfico/models/catalog_item.dart';
import 'package:test/test.dart';

/// Variante de prueba: comprueba la clase base sin depender de tus textos.
class _FakeItem extends CatalogItem {
  _FakeItem(super.id, super.name, super.stock);

  @override
  String describe() => 'variante-de-prueba';
}

void main() {
  test('Paso 1: summary usa el describe de cada variante', () {
    final summary = _FakeItem('X1', 'A', 42).summary;
    expect(summary, allOf(contains('A'), contains('variante-de-prueba'), contains('42')));
  });

  test('Paso 2: exporta a CSV y protege las comas', () {
    expect(_FakeItem('X1', 'A', 3).toCsv(), 'X1,A,3');
    expect(_FakeItem('X1', 'A, B', 3).toCsv(), 'X1,"A, B",3');
  });

  test('Paso 3: el registro acumula y es de solo lectura', () {
    final item = SpecialItem('X1', 'A', 1);
    expect(item.accessLog, isEmpty);
    item
      ..logAccess('Ana')
      ..logAccess('Luis');
    expect(item.accessLog, ['Ana consultó A', 'Luis consultó A']);
    expect(() => item.accessLog.add('x'), throwsUnsupportedError);
    expect(SpecialItem('X2', 'B', 1).accessLog, isEmpty);
  });

  test('Paso 4: cada variante se describe distinto', () {
    final standard = StandardItem('X1', 'A', 1).describe();
    final special = SpecialItem('X2', 'B', 1).describe();
    expect(standard, isNotEmpty);
    expect(special, isNotEmpty);
    expect(standard, isNot(special));
  });

  test('Paso 5: la variante especial amplía la línea CSV', () {
    expect(SpecialItem('X1', 'A', 3).toCsv(), 'X1,A,3,especial');
  });

  final sample = <CatalogItem>[
    StandardItem('X1', 'A', 3),
    SpecialItem('X2', 'B', 1),
    StandardItem('X3', 'C', 0),
  ];

  test('Paso 6: suma las existencias', () {
    expect(sample.totalStock, 4);
    expect(<CatalogItem>[].totalStock, 0);
  });

  test('Paso 7: filtra por umbral', () {
    expect(sample.lowStock().map((item) => item.id), ['X3']);
    expect(sample.lowStock(threshold: 1).map((item) => item.id), ['X2', 'X3']);
  });

  test('Paso 8: solo los especiales', () {
    expect(sample.specials.map((item) => item.id), ['X2']);
  });

  test('Paso 9: el catálogo mezcla tres variantes', () {
    final catalog = buildCatalog();
    expect(catalog.length, greaterThanOrEqualTo(5));
    expect(catalog.map((item) => item.runtimeType).toSet().length, greaterThanOrEqualTo(3));
    expect(catalog.map((item) => item.id).toSet(), hasLength(catalog.length));
  });
}
