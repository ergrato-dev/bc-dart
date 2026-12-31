import '../data/item_source.dart';
import '../models/item.dart';
import '../models/result.dart';

// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación y adapta los datos a tu dominio.
// No cambies los nombres ni los parámetros: los tests los usan.

/// Paso 2. Carga las fuentes una después de otra y reúne sus elementos en el mismo orden.
Future<List<Item>> loadSequential(List<ItemSource> sources) => throw UnimplementedError('Paso 2');

/// Paso 3. Igual que [loadSequential], pero espera todas las fuentes a la vez.
///
/// Si una falla, el error llega a quien llamó.
Future<List<Item>> loadConcurrent(List<ItemSource> sources) => throw UnimplementedError('Paso 3');

/// Paso 4. Ejecuta [action] hasta [attempts] veces mientras lance [SourceException].
///
/// Espera [delay] por el número de intento entre uno y otro, y relanza el último error. Cualquier
/// otro tipo de error se propaga sin reintentar.
Future<T> retry<T>(
  Future<T> Function() action, {
  int attempts = 3,
  Duration delay = const Duration(milliseconds: 10),
}) => throw UnimplementedError('Paso 4');

/// Paso 5. Carga una fuente sin lanzar: [Ok] con sus elementos o [Err] con un mensaje que incluye
/// el nombre de la fuente.
///
/// Son fallos esperados [SourceException] y no responder antes de [timeout].
Future<Result<List<Item>>> tryLoad(
  ItemSource source, {
  Duration timeout = const Duration(seconds: 1),
}) => throw UnimplementedError('Paso 5');

/// Paso 6. Carga todas las fuentes a la vez con [tryLoad] y separa elementos y errores.
///
/// Una fuente que falla no afecta a las demás. Se respeta el orden de [sources].
Future<({List<Item> items, List<String> errors})> loadReport(
  List<ItemSource> sources, {
  Duration timeout = const Duration(seconds: 1),
}) => throw UnimplementedError('Paso 6');
