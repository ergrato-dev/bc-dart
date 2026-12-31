// Ejercicio 04 — Timeout, Reintentos y Caché
// Qué: proteger las operaciones externas.
// Para qué: responder a tiempo y no repetir trabajo.
// Impacto: sin límite, una consulta colgada deja el programa esperando para siempre.

// PASO 1: descomenta este import.
// import 'dart:async';

Future<void> main() async {
  print('=== Ejercicio 04: Timeout, Reintentos y Caché ===');

  // ============================================
  // PASO 1: un límite
  // Descomenta las siguientes líneas:
  // ============================================
  // try {
  //   await slowCatalog().timeout(const Duration(milliseconds: 40));
  // } on TimeoutException {
  //   print('el catálogo no respondió');
  // }

  // ============================================
  // PASO 2: un valor de respaldo
  // Descomenta las siguientes líneas:
  // ============================================
  // final catalog = await slowCatalog().timeout(
  //   const Duration(milliseconds: 40),
  //   onTimeout: () => ['copia local'],
  // );
  // print(catalog);

  // ============================================
  // PASO 3: reintentar
  // Descomenta las siguientes líneas:
  // ============================================
  // var calls = 0;
  // final answer = await retry(() async {
  //   calls++;
  //   if (calls < 3) throw TimeoutException('intento $calls');
  //   return 'conectado';
  // });
  // print('$answer en $calls intentos');

  // ============================================
  // PASO 4: compartir la carga
  // Descomenta las siguientes líneas:
  // ============================================
  // var loads = 0;
  // Future<List<String>>? pending;
  // Future<List<String>> load() async {
  //   loads++;
  //   return slowCatalog();
  // }
  //
  // Future<List<String>> cached() => pending ??= load();
  // await Future.wait([cached(), cached(), cached()]);
  // print('3 pedidos, $loads carga');
}

// PASO 1: descomenta esta función.
// Future<List<String>> slowCatalog() =>
//     Future.delayed(const Duration(milliseconds: 200), () => ['Dune', '1984']);

// PASO 3: descomenta esta función.
// Future<T> retry<T>(Future<T> Function() action, {int attempts = 3}) async {
//   for (var attempt = 1; ; attempt++) {
//     try {
//       return await action();
//     } on TimeoutException {
//       if (attempt >= attempts) rethrow;
//       await Future<void>.delayed(Duration(milliseconds: 10 * attempt));
//     }
//   }
// }
