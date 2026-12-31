import '../models/item.dart';
import '../models/process_event.dart';

// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación y adapta los datos a tu dominio.
// No cambies los nombres ni los parámetros: los tests los usan.

/// Paso 2. Emite un evento por cada línea, a medida que llega, y al final [ProcessFinished].
///
/// Una línea con formato inválido emite [ItemFailed] y el proceso continúa.
Stream<ProcessEvent> processLines(Stream<String> lines) => throw UnimplementedError('Paso 2');

/// Paso 3. Porcentaje de avance, de 0 a 100, después de cada elemento procesado o fallido.
///
/// Redondea hacia abajo y no repite un valor igual al anterior. Ignora [ProcessFinished].
Stream<int> progress(Stream<ProcessEvent> events, {required int total}) =>
    throw UnimplementedError('Paso 3');

/// Paso 4. Los primeros [max] elementos procesados. Deja de escuchar en cuanto los tiene.
Future<List<Item>> firstItems(Stream<ProcessEvent> events, int max) =>
    throw UnimplementedError('Paso 4');
