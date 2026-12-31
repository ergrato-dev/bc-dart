import 'dart:io';

// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación y adapta los datos a tu dominio.
// No cambies los nombres ni los parámetros: los tests los usan.

/// Pasos 5 a 7. Ejecuta el programa y devuelve su código de salida, sin lanzar por fallos esperados.
///
/// - Los datos se guardan dentro de [root], en el archivo de la opción global `--file`
///   (por defecto `items.json`), comprobado con `resolveInside`
/// - Los resultados van a [out] y los errores a [err]
///
/// Paso 5. `add --id X1 --name Alfa --quantity 3`: guarda un elemento. Id repetido: código 64.
/// Paso 6. `list`: una línea por elemento. Con `--json`, solo el arreglo JSON.
///         `remove X1`: borra por id. Si no existe: código 64.
/// Paso 7. Traduce `UsageException` y `UnsafePathException` a 64, `FormatException` a 65 y
///         `FileSystemException` a 74. Sin argumentos, muestra la ayuda en [out] y devuelve 0.
///
/// Pista: `CommandRunner.printUsage` usa `print`. Redefínelo para escribir en [out].
Future<int> runCli(
  List<String> args, {
  required Directory root,
  required StringSink out,
  required StringSink err,
}) => throw UnimplementedError('Paso 5');
