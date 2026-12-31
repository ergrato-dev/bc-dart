import '../errors/item_exceptions.dart';
import '../models/item.dart';
import '../models/result.dart';
import 'item_validator.dart';

// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación y adapta los datos a tu dominio.
// No cambies los nombres ni los parámetros: los tests los usan.

/// Paso 7. Convierte una línea `id;nombre;cantidad` en un elemento.
///
/// Lanza [ItemFormatException] si no hay 3 partes, si la cantidad no es un entero o si es negativa.
/// Cuando el origen es un `FormatException`, guárdalo en `cause` y conserva su stack trace.
Item parseLine(String line) => throw UnimplementedError('Paso 7');

/// Paso 8. Igual que [parseLine], pero devuelve [Err] en lugar de lanzar [ItemFormatException].
Result<Item> tryParseLine(String line) => throw UnimplementedError('Paso 8');

/// Paso 9. Convierte y valida cada línea, sin detenerse en las que fallan.
///
/// Encadena [tryParseLine] y `validator.validate` con `then`, y separa los casos con `switch`.
({List<Item> items, List<String> errors}) importLines(
  List<String> lines, {
  ItemValidator validator = const ItemValidator(),
}) => throw UnimplementedError('Paso 9');
