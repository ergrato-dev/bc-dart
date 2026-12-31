import '../models/item.dart';

// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación y adapta los datos a tu dominio.
// No cambies los nombres ni los parámetros: los tests los usan.

/// Paso 7. Cálculo pesado y puro de tu dominio: mismo elemento, mismo puntaje, siempre 0 o más.
///
/// Haz al menos 100 000 operaciones por elemento, para que valga la pena moverlo a otro isolate.
int scoreOf(Item item) => throw UnimplementedError('Paso 7');

/// Paso 8. Puntaje de cada elemento por su id, calculado con `Isolate.run` en **un solo** isolate.
Future<Map<String, int>> scoreAll(List<Item> items) => throw UnimplementedError('Paso 8');
