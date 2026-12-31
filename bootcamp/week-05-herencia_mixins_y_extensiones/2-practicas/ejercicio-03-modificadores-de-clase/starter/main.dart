// Ejercicio 03 — Modificadores de Clase
// Qué: usar clases con modificadores declaradas en otro archivo.
// Para qué: saber qué usos permite el autor de una clase.
// Impacto: sin esto, los errores de extends e implements parecen arbitrarios.

import 'library_api.dart';

void main() {
  print('=== Ejercicio 03: Modificadores de Clase ===');
  print(const Receipt('Muestra', 7).line);

  // ============================================
  // PASO 1: implementar un contrato
  // Descomenta las siguientes líneas:
  // ============================================
  // final Notifier notifier = ConsoleNotifier();
  // notifier.send('Tu libro vence mañana');

  // ============================================
  // PASO 2: heredar de una clase base
  // Descomenta las siguientes líneas:
  // ============================================
  // print(LoanPolicy().allows(20));
  // print(TeacherPolicy().allows(20));

  // ============================================
  // PASO 3: usar una clase final
  // Descomenta las siguientes líneas:
  // ============================================
  // final signed = SignedReceipt(Receipt('Dune', 15), 'Ana');
  // print(signed.line);

  // ============================================
  // PASO 4: depender del contrato
  // Descomenta las siguientes líneas:
  // ============================================
  // remindAll(notifier, ['Dune', '1984']);
}

// PASO 1: descomenta esta clase.
// class ConsoleNotifier implements Notifier {
//   @override
//   void send(String message) => print('Aviso: $message');
// }

// PASO 2: descomenta esta clase.
// final class TeacherPolicy extends LoanPolicy {
//   @override
//   int get maxDays => 30;
// }

// PASO 3: descomenta esta clase.
// class SignedReceipt {
//   SignedReceipt(this.receipt, this.signedBy);
//
//   final Receipt receipt;
//   final String signedBy;
//
//   String get line => '${receipt.line} (firma: $signedBy)';
// }

// PASO 4: descomenta esta función.
// void remindAll(Notifier target, List<String> titles) {
//   for (final title in titles) {
//     target.send('Devuelve $title');
//   }
// }
