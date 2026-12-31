// Tests dados: ejecútalos con `dart test`. Aprenderás a escribirlos más adelante.
import 'package:catalogo_de_elementos/catalog.dart';
import 'package:test/test.dart';

void main() {
  final sample = <Map<String, String>>[
    {'name': 'A', 'status': availableStatus, 'note': ''},
    {'name': 'B', 'status': 'otro-estado', 'note': 'nota-b'},
    {'name': 'C', 'status': availableStatus, 'note': ''},
  ];

  test('Paso 1: el catálogo tiene 4 elementos o más, con sus 3 claves', () {
    final catalog = buildCatalog();
    expect(catalog.length, greaterThanOrEqualTo(4));
    for (final item in catalog) {
      expect(item.keys, containsAll(<String>['name', 'status', 'note']));
      expect(item['name'], isNotEmpty);
    }
    expect(catalog.map((item) => item['status']).toSet(), hasLength(2));
  });

  test('Paso 2: solo los nombres disponibles, en orden', () {
    expect(availableNames(sample), ['A', 'C']);
  });

  test('Paso 3: una línea por elemento y otra solo si hay nota', () {
    final lines = summaryLines(sample);
    expect(lines, hasLength(4));
    expect(lines[1], allOf(contains('B'), contains('otro-estado')));
    expect(lines[2], contains('nota-b'));
  });

  test('Paso 4: agrega el extra sin modificar el original', () {
    final extra = {'name': 'D', 'status': availableStatus, 'note': ''};
    expect(extendCatalog(sample, extra), [...sample, extra]);
    expect(sample, hasLength(3));
  });

  test('Paso 5: cuenta los disponibles', () {
    expect(totalAvailable(sample), 2);
    expect(totalAvailable([]), 0);
  });

  test('Paso 6: ordena los nombres sin tocar el catálogo', () {
    final unsorted = sample.reversed.toList();
    expect(sortedNames(unsorted), ['A', 'B', 'C']);
    expect(unsorted.first['name'], 'C');
  });

  test('Paso 7: agrupa los nombres por estado', () {
    expect(groupByStatus(sample), {
      availableStatus: ['A', 'C'],
      'otro-estado': ['B'],
    });
  });
}
