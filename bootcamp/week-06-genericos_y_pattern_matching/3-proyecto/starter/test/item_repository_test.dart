// Tests dados: ejecútalos con `dart test`. Aprenderás a escribirlos más adelante.
import 'package:repositorio_generico/models/identifiable.dart';
import 'package:repositorio_generico/models/operation_result.dart';
import 'package:repositorio_generico/repository/item_repository.dart';
import 'package:test/test.dart';

/// Tipo ajeno a tu dominio: comprueba que el repositorio es genérico de verdad.
class Tag implements Identifiable {
  const Tag(this.id, this.size);

  @override
  final String id;
  final int size;
}

Repository<Tag> buildSample() => Repository<Tag>()
  ..add(const Tag('a', 1))
  ..add(const Tag('b', 2))
  ..add(const Tag('c', 1));

void main() {
  test('Paso 4: agrega y rechaza ids repetidos', () {
    final repository = Repository<Tag>();
    const tag = Tag('a', 1);
    expect(repository.add(tag), isA<Success<Tag>>().having((r) => r.item, 'item', tag));
    expect(repository.add(const Tag('a', 9)), isA<Duplicate<Tag>>().having((r) => r.id, 'id', 'a'));
    expect(repository.stats((_) => true).total, 1);
  });

  test('Paso 5: encuentra o informa el id que falta', () {
    final repository = buildSample();
    expect(repository.findResult('b'), isA<Success<Tag>>().having((r) => r.item.size, 'size', 2));
    expect(repository.findResult('z'), isA<NotFound<Tag>>().having((r) => r.id, 'id', 'z'));
  });

  test('Paso 6: resume en un record', () {
    expect(buildSample().stats((tag) => tag.size == 1), (total: 3, low: 2));
    expect(Repository<Tag>().stats((_) => true), (total: 0, low: 0));
  });

  test('Paso 7: agrupa por cualquier clave', () {
    final groups = buildSample().groupBy((tag) => tag.size);
    expect(groups.map((size, tags) => MapEntry(size, tags.map((tag) => tag.id).toList())), {
      1: ['a', 'c'],
      2: ['b'],
    });
  });
}
