// Tests dados: ejecútalos con `dart test`. Aprenderás a escribirlos más adelante.
import 'package:test/test.dart';
import 'package:validador_result_excepciones/errors/item_exceptions.dart';
import 'package:validador_result_excepciones/models/item.dart';
import 'package:validador_result_excepciones/models/result.dart';
import 'package:validador_result_excepciones/repository/item_repository.dart';

void main() {
  test('Paso 1: el assert protege la invariante', () {
    Item build(int quantity) => Item(id: 'X1', name: 'Alfa', quantity: quantity);
    expect(build(0).quantity, 0);
    expect(() => build(-1), throwsA(isA<AssertionError>()));
  });

  test('Paso 2: then encadena y se detiene en el primer Err', () {
    var calls = 0;
    Result<String> next(int value) {
      calls++;
      return Ok('n$value');
    }

    expect(const Ok(3).then(next), isA<Ok<String>>().having((r) => r.value, 'value', 'n3'));
    expect(
      const Err<int>('falló').then(next),
      isA<Err<String>>().having((r) => r.message, 'message', 'falló'),
    );
    expect(calls, 1);
  });

  test('Paso 3: los mensajes incluyen el dato que falló', () {
    expect(const ItemNotFoundException('X9').toString(), contains('X9'));
    expect(const ItemFormatException('a;b', 'causa').toString(), contains('a;b'));
  });

  test('Paso 4: encuentra o lanza', () {
    const item = Item(id: 'X1', name: 'Alfa', quantity: 1);
    final repository = ItemRepository()..add(item);
    expect(repository.findById('X1'), same(item));
    expect(
      () => repository.findById('X9'),
      throwsA(isA<ItemNotFoundException>().having((e) => e.id, 'id', 'X9')),
    );
  });
}
