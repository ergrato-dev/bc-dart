// Tests de lib/loan_desk.dart. Ejecútalos con `dart test`.

// PASO 1: descomenta estos imports.
// import 'package:prestamos/loan_desk.dart';
// import 'package:test/test.dart';

void main() {
  // PASO 1: preparar cada test
  // late LoanDesk desk;
  //
  // setUp(() {
  //   desk = LoanDesk(now: () => DateTime.utc(2026, 1, 20));
  //   addTearDown(desk.close);
  // });
  //
  // test('el préstamo vence a los 15 días', () async {
  //   expect(await desk.lend('Dune'), DateTime.utc(2026, 2, 4));
  // });

  // PASO 2: errores asíncronos
  // test('no presta dos veces el mismo título', () async {
  //   await desk.lend('Dune');
  //   await expectLater(
  //     desk.lend('Dune'),
  //     throwsA(isA<StateError>().having((e) => e.message, 'message', contains('Dune'))),
  //   );
  // });

  // PASO 3: cada test empieza de cero
  // test('una mesa nueva puede prestar Dune', () async {
  //   await expectLater(desk.lend('Dune'), completes);
  // });

  // PASO 4: la secuencia de un stream
  // test('avisa cada préstamo y se cierra', () async {
  //   final expectation = expectLater(
  //     desk.events,
  //     emitsInOrder(['prestado: Dune', 'prestado: Momo', emitsDone]),
  //   );
  //   await desk.lend('Dune');
  //   await desk.lend('Momo');
  //   await desk.close();
  //   await expectation;
  // });
}
