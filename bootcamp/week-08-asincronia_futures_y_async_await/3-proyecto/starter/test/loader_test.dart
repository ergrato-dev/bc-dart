// Tests dados: ejecútalos con `dart test`. Aprenderás a escribirlos en la semana 10.
import 'package:carga_concurrente/data/item_source.dart';
import 'package:carga_concurrente/models/item.dart';
import 'package:carga_concurrente/models/result.dart';
import 'package:carga_concurrente/services/item_loader.dart';
import 'package:test/test.dart';

/// Fuente que registra cuántas cargas coinciden, sin depender del reloj.
class TrackedSource implements ItemSource {
  TrackedSource(this.name);

  static int running = 0;
  static int peak = 0;

  @override
  final String name;

  @override
  Future<List<Item>> fetch() async {
    running++;
    if (running > peak) peak = running;
    await Future<void>.delayed(const Duration(milliseconds: 10));
    running--;
    return [Item(id: name, name: 'Alfa', quantity: 1)];
  }
}

void main() {
  const alfa = Item(id: 'X1', name: 'Alfa', quantity: 1);
  List<String> ids(List<Item> items) => [for (final item in items) item.id];

  setUp(() {
    TrackedSource.running = 0;
    TrackedSource.peak = 0;
  });

  test('Paso 2: una fuente a la vez, en orden', () async {
    final items = await loadSequential([TrackedSource('A'), TrackedSource('B')]);
    expect(ids(items), ['A', 'B']);
    expect(TrackedSource.peak, 1);
  });

  test('Paso 3: todas a la vez, en orden', () async {
    final items = await loadConcurrent([TrackedSource('A'), TrackedSource('B')]);
    expect(ids(items), ['A', 'B']);
    expect(TrackedSource.peak, 2);
  });

  test('Paso 3: propaga el fallo', () {
    expect(
      loadConcurrent([
        MemorySource('A', [alfa]),
        MemorySource('B', [], failures: 1),
      ]),
      throwsA(isA<SourceException>()),
    );
  });

  test('Paso 4: reintenta hasta que responde', () async {
    final source = MemorySource('A', [alfa], failures: 2);
    expect(await retry(source.fetch), hasLength(1));
    expect(source.calls, 3);
  });

  test('Paso 4: relanza el último error al agotar los intentos', () async {
    final source = MemorySource('A', [alfa], failures: 9);
    await expectLater(retry(source.fetch, attempts: 2), throwsA(isA<SourceException>()));
    expect(source.calls, 2);
  });

  test('Paso 4: no reintenta un bug', () async {
    var calls = 0;
    Future<int> buggy() async {
      calls++;
      throw StateError('bug');
    }

    await expectLater(retry(buggy), throwsStateError);
    expect(calls, 1);
  });

  test('Paso 5: Ok con los elementos', () async {
    expect(
      await tryLoad(MemorySource('A', [alfa])),
      isA<Ok<List<Item>>>().having((r) => r.value, 'value', hasLength(1)),
    );
  });

  test('Paso 5: Err con el nombre de la fuente si falla o no responde a tiempo', () async {
    final isErr = isA<Err<List<Item>>>().having((r) => r.message, 'message', contains('Norte'));
    expect(await tryLoad(MemorySource('Norte', [], failures: 1)), isErr);
    expect(
      await tryLoad(
        MemorySource('Norte', [alfa], delay: const Duration(milliseconds: 200)),
        timeout: const Duration(milliseconds: 20),
      ),
      isErr,
    );
  });

  test('Paso 6: un fallo no afecta a las demás fuentes', () async {
    final report = await loadReport([
      TrackedSource('A'),
      MemorySource('Roto', [], failures: 1),
      TrackedSource('C'),
    ]);
    expect(ids(report.items), ['A', 'C']);
    expect(report.errors, [contains('Roto')]);
    expect(TrackedSource.peak, 2);
  });
}
