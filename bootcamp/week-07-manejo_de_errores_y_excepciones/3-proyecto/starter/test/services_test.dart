// Tests dados: ejecútalos con `dart test`. Aprenderás a escribirlos más adelante.
import 'package:test/test.dart';
import 'package:validador_result_excepciones/errors/item_exceptions.dart';
import 'package:validador_result_excepciones/models/item.dart';
import 'package:validador_result_excepciones/models/result.dart';
import 'package:validador_result_excepciones/services/item_parser.dart';
import 'package:validador_result_excepciones/services/item_validator.dart';

void main() {
  const validator = ItemValidator(maxQuantity: 10);
  const valid = Item(id: 'X1', name: 'Alfa', quantity: 10);
  const invalid = Item(id: 'X2', name: '  ', quantity: 11);

  test('Paso 5: reúne todos los errores', () {
    expect(validator.errorsIn(valid), isEmpty);
    expect(validator.errorsIn(invalid).length, greaterThanOrEqualTo(2));
  });

  test('Paso 6: Ok con el elemento o Err con todos los mensajes', () {
    expect(validator.validate(valid), isA<Ok<Item>>().having((r) => r.value, 'value', same(valid)));
    expect(
      validator.validate(invalid),
      isA<Err<Item>>().having((r) => r.message, 'message', validator.errorsIn(invalid).join('; ')),
    );
  });

  test('Paso 7: convierte una línea válida', () {
    final item = parseLine('X1;Alfa;3');
    expect((item.id, item.name, item.quantity), ('X1', 'Alfa', 3));
  });

  test('Paso 7: traduce los fallos y conserva la causa', () {
    final isFormatError = isA<ItemFormatException>();
    expect(
      () => parseLine('X1;Alfa;x'),
      throwsA(
        isFormatError
            .having((e) => e.line, 'line', 'X1;Alfa;x')
            .having((e) => e.cause, 'cause', isFormatException),
      ),
    );
    expect(() => parseLine('X1;Alfa'), throwsA(isFormatError));
    expect(() => parseLine('X1;Alfa;-1'), throwsA(isFormatError));
  });

  test('Paso 7: conserva el stack trace original', () {
    try {
      parseLine('X1;Alfa;x');
      fail('debía lanzar ItemFormatException');
    } on ItemFormatException catch (_, stackTrace) {
      expect(stackTrace.toString(), contains('int.parse'));
    }
  });

  test('Paso 8: devuelve Err en lugar de lanzar', () {
    expect(tryParseLine('X1;Alfa;3'), isA<Ok<Item>>());
    expect(
      tryParseLine('roto'),
      isA<Err<Item>>().having((r) => r.message, 'message', contains('roto')),
    );
  });

  test('Paso 9: separa elementos y errores sin detenerse', () {
    final result = importLines([
      'X1;Alfa;3',
      'roto',
      'X2;Alfa;11',
      'X3;Alfa;1',
    ], validator: validator);
    expect(result.items.map((item) => item.id), ['X1', 'X3']);
    expect(result.errors, hasLength(2));
  });
}
