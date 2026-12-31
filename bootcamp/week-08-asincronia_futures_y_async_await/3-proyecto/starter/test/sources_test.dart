// Tests dados: ejecútalos con `dart test`. Aprenderás a escribirlos en la semana 10.
import 'package:carga_concurrente/data/item_source.dart';
import 'package:carga_concurrente/models/item.dart';
import 'package:carga_concurrente/services/item_cache.dart';
import 'package:test/test.dart';

void main() {
  const alfa = Item(id: 'X1', name: 'Alfa', quantity: 1);

  test('Paso 1: devuelve una copia de los elementos y cuenta las llamadas', () async {
    final source = MemorySource('A', [alfa]);
    final items = await source.fetch();
    expect(items, [same(alfa)]);
    items.clear();
    expect(await source.fetch(), hasLength(1));
    expect(source.calls, 2);
  });

  test('Paso 1: respeta la espera', () async {
    final watch = Stopwatch()..start();
    await MemorySource('A', [alfa], delay: const Duration(milliseconds: 50)).fetch();
    expect(watch.elapsedMilliseconds, greaterThanOrEqualTo(45));
  });

  test('Paso 1: falla las primeras veces', () async {
    final source = MemorySource('A', [alfa], failures: 1);
    await expectLater(source.fetch(), throwsA(isA<SourceException>()));
    expect(await source.fetch(), hasLength(1));
  });

  test('Paso 7: dos llamadas a la vez cargan una sola vez', () async {
    final source = MemorySource('A', [alfa], delay: const Duration(milliseconds: 10));
    final cache = ItemCache(source);
    await Future.wait([cache.get(), cache.get()]);
    await cache.get();
    expect(source.calls, 1);
  });

  test('Paso 7: no guarda un fallo', () async {
    final source = MemorySource('A', [alfa], failures: 1);
    final cache = ItemCache(source);
    await expectLater(cache.get(), throwsA(isA<SourceException>()));
    expect(await cache.get(), hasLength(1));
  });
}
