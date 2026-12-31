// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación y adapta los datos a tu dominio.
// No cambies los nombres ni los parámetros: los tests los usan.

/// La ruta pedida sale de la carpeta de datos.
class UnsafePathException implements Exception {
  const UnsafePathException(this.path);

  final String path;

  @override
  String toString() => 'Ruta no permitida: $path';
}

/// Paso 2. Ruta absoluta y normalizada de [name] dentro de [root].
///
/// Lanza [UnsafePathException] si [name] sale de [root], es absoluta o apunta a [root] mismo.
/// Usa el paquete `path`: primero resuelve la ruta y después comprueba.
String resolveInside(String root, String name) => throw UnimplementedError('Paso 2');
