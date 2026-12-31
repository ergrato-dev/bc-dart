// Tests de lib/reminder_service.dart. Ejecútalos con `dart test`.

// PASO 1: descomenta estos imports y estas clases.
// import 'package:mocktail/mocktail.dart';
// import 'package:recordatorios/reminder_service.dart';
// import 'package:test/test.dart';
//
// class FakeLoans implements LoanRepository {
//   FakeLoans(this.loans);
//
//   final List<Loan> loans;
//
//   @override
//   Future<List<Loan>> all() async => loans;
// }
//
// class MockMailer extends Mock implements Mailer {}

void main() {
  // PASO 1: preparar el fake y el mock
  // const late1 = Loan('Ana', 3);
  // const late2 = Loan('Luis', 1);
  // const onTime = Loan('Eva', 0);
  // late MockMailer mailer;
  //
  // setUpAll(() => registerFallbackValue(late1));
  // setUp(() => mailer = MockMailer());
  //
  // test('cuenta los avisos enviados', () async {
  //   when(() => mailer.send(any())).thenAnswer((_) async {});
  //   final service = ReminderService(FakeLoans([late1, onTime, late2]), mailer);
  //   expect(await service.remindLate(), 2);
  // });

  // PASO 2: comprobar a quién se avisó
  // test('avisa solo a los atrasados', () async {
  //   when(() => mailer.send(any())).thenAnswer((_) async {});
  //   await ReminderService(FakeLoans([late1, onTime]), mailer).remindLate();
  //   verify(() => mailer.send(late1)).called(1);
  //   verifyNever(() => mailer.send(onTime));
  // });

  // PASO 3: simular un fallo
  // test('un correo caído no detiene los demás', () async {
  //   when(() => mailer.send(late1)).thenThrow(StateError('correo caído'));
  //   when(() => mailer.send(late2)).thenAnswer((_) async {});
  //   expect(await ReminderService(FakeLoans([late1, late2]), mailer).remindLate(), 1);
  // });
}
