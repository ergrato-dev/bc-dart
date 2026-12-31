// Ejercicio 03 — StreamController y Cancelación
// Qué: emitir avisos desde métodos y dejar de escucharlos a tiempo.
// Para qué: separar quien produce un aviso de quienes lo usan.
// Impacto: una suscripción sin cancelar es una fuga de memoria.

// PASO 1: descomenta este import.
// import 'dart:async';

Future<void> main() async {
  print('=== Ejercicio 03: StreamController y Cancelación ===');

  // ============================================
  // PASO 1: emitir con validación
  // Descomenta las siguientes líneas:
  // ============================================
  // final desk = LoanDesk();
  // final history = desk.loans.toList();
  // desk.lend('Dune');
  // desk.lend('Momo');
  // await desk.close();
  // print(await history);

  // ============================================
  // PASO 2: escuchar tarde
  // Descomenta las siguientes líneas:
  // ============================================
  // final late = LoanDesk()..lend('perdido');
  // final heard = late.loans.toList();
  // late.lend('escuchado');
  // await late.close();
  // print(await heard);

  // ============================================
  // PASO 3: dos oyentes y una cancelación
  // Descomenta las siguientes líneas:
  // ============================================
  // final shared = LoanDesk();
  // final screen = shared.loans.listen((title) => print('pantalla: $title'));
  // final printer = shared.loans.listen((title) => print('recibo: $title'));
  // shared.lend('Emma');
  // await Future<void>.delayed(Duration.zero);
  // await printer.cancel();
  // shared.lend('1984');
  // await Future<void>.delayed(Duration.zero);
  // await screen.cancel();
  // await shared.close();

  // ============================================
  // PASO 4: limpiar al cancelar
  // Descomenta las siguientes líneas:
  // ============================================
  // await for (final page in pages()) {
  //   print(page);
  //   if (page == 2) break;
  // }
}

// PASO 1: descomenta esta clase.
// class LoanDesk {
//   final _loans = StreamController<String>.broadcast();
//
//   Stream<String> get loans => _loans.stream;
//
//   void lend(String title) {
//     if (title.trim().isEmpty) throw ArgumentError.value(title, 'title', 'vacío');
//     _loans.add(title);
//   }
//
//   Future<void> close() => _loans.close();
// }

// PASO 4: descomenta esta función.
// Stream<int> pages() async* {
//   try {
//     for (var page = 1; page <= 100; page++) {
//       yield page;
//     }
//   } finally {
//     print('archivo cerrado');
//   }
// }
