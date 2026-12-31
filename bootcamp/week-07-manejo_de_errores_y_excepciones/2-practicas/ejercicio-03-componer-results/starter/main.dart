// Ejercicio 03 — Componer Results
// Qué: encadenar pasos que pueden fallar.
// Para qué: escribir el camino feliz una vez y tratar el error en un solo lugar.
// Impacto: sin esto, cada paso agrega un switch dentro de otro.

void main() {
  print('=== Ejercicio 03: Componer Results ===');

  // ============================================
  // PASO 1: transformar con map
  // Descomenta las siguientes líneas:
  // ============================================
  // print(show(parseDays('3').map((days) => days * 500)));
  // print(show(parseDays('abc').map((days) => days * 500)));

  // ============================================
  // PASO 2: encadenar con then
  // Descomenta las siguientes líneas:
  // ============================================
  // for (final raw in ['3', '99', 'abc']) {
  //   print(show(parseDays(raw).then(checkRange).map((days) => days * 500)));
  // }

  // ============================================
  // PASO 3: de excepción a Result
  // Descomenta las siguientes líneas:
  // ============================================
  // print(show(parseDate('2027-01-15').map((date) => date.year)));
  // print(show(parseDate('mañana').map((date) => date.year)));

  // ============================================
  // PASO 4: reunir todos los errores
  // Descomenta las siguientes líneas:
  // ============================================
  // print(errorsIn(title: '', copies: 200));
  // print(errorsIn(title: 'Dune', copies: 3));
}

// PASO 1: descomenta esta jerarquía y las funciones.
// sealed class Result<T> {
//   const Result();
//
//   Result<R> map<R>(R Function(T value) transform) => switch (this) {
//     Ok(:final value) => Ok(transform(value)),
//     Err(:final message) => Err(message),
//   };
//
//   Result<R> then<R>(Result<R> Function(T value) next) => switch (this) {
//     Ok(:final value) => next(value),
//     Err(:final message) => Err(message),
//   };
// }
//
// class Ok<T> extends Result<T> {
//   const Ok(this.value);
//
//   final T value;
// }
//
// class Err<T> extends Result<T> {
//   const Err(this.message);
//
//   final String message;
// }
//
// Result<int> parseDays(String raw) => switch (int.tryParse(raw)) {
//   final days? => Ok(days),
//   null => Err('"$raw" no es un número'),
// };
//
// String show(Result<int> result) => switch (result) {
//   Ok(:final value) => 'Ok: $value',
//   Err(:final message) => 'Error: $message',
// };

// PASO 2: descomenta esta función.
// Result<int> checkRange(int days) =>
//     days >= 1 && days <= 30 ? Ok(days) : Err('$days está fuera de rango');

// PASO 3: descomenta esta función.
// Result<DateTime> parseDate(String raw) {
//   try {
//     return Ok(DateTime.parse(raw));
//   } on FormatException {
//     return Err('"$raw" no es una fecha');
//   }
// }

// PASO 4: descomenta esta función.
// List<String> errorsIn({required String title, required int copies}) => [
//   if (title.trim().isEmpty) 'El título está vacío',
//   if (copies < 0) 'Las copias no pueden ser negativas',
//   if (copies > 100) 'Máximo 100 copias',
// ];
