// Lógica del catálogo. bin/main.dart y test/ importan este archivo.
//
// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación y adapta los datos a tu dominio.
// No cambies los nombres ni los parámetros: los tests los usan.
// Cada elemento es un Map con las claves 'name', 'status' y 'note' ('' si no aplica).

/// Valor de `status` que significa "disponible" en tu dominio. Adáptalo (ej. 'En stock').
const availableStatus = 'Disponible';

/// Paso 1. Catálogo con al menos 4 elementos de tu dominio, disponibles y no disponibles.
List<Map<String, String>> buildCatalog() => throw UnimplementedError('Paso 1');

/// Paso 2. Nombres de los elementos disponibles, encadenando `where` y `map`.
List<String> availableNames(List<Map<String, String>> catalog) =>
    throw UnimplementedError('Paso 2');

/// Paso 3. Una línea por elemento con nombre y estado (collection-for).
///
/// Si `note` no está vacía, agrega después otra línea con la nota (collection-if).
List<String> summaryLines(List<Map<String, String>> catalog) => throw UnimplementedError('Paso 3');

/// Paso 4. Lista nueva con los elementos de [catalog] y [extra] al final, usando spread.
List<Map<String, String>> extendCatalog(
  List<Map<String, String>> catalog,
  Map<String, String> extra,
) => throw UnimplementedError('Paso 4');

/// Paso 5. Cantidad de elementos disponibles, con `where(...).length` o `fold`.
int totalAvailable(List<Map<String, String>> catalog) => throw UnimplementedError('Paso 5');

/// Paso 6. Todos los nombres en orden alfabético, sin modificar [catalog].
List<String> sortedNames(List<Map<String, String>> catalog) => throw UnimplementedError('Paso 6');

/// Paso 7. Nombres agrupados por `status`, en el orden del catálogo.
Map<String, List<String>> groupByStatus(List<Map<String, String>> catalog) =>
    throw UnimplementedError('Paso 7');
