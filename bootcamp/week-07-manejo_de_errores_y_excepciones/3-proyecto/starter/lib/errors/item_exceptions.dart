// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación y adapta los datos a tu dominio.
// No cambies los nombres ni los parámetros: los tests los usan.

/// Se buscó un id que no existe.
class ItemNotFoundException implements Exception {
  const ItemNotFoundException(this.id);

  final String id;

  /// Paso 3. Mensaje legible que incluye [id].
  @override
  String toString() => throw UnimplementedError('Paso 3');
}

/// Una línea de texto no se pudo convertir en un elemento.
class ItemFormatException implements Exception {
  const ItemFormatException(this.line, this.cause);

  final String line;

  /// Excepción o descripción técnica del problema.
  final Object cause;

  /// Paso 3. Mensaje legible que incluye [line].
  @override
  String toString() => throw UnimplementedError('Paso 3');
}
