// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación y adapta los datos a tu dominio.
// No cambies los nombres ni los parámetros: los tests los usan.

/// Categorías de un elemento. Adapta los textos de [label] a tu dominio.
enum ItemCategory {
  general,
  featured;

  /// Paso 1. Texto visible de la categoría, distinto para cada valor.
  ///
  /// Reemplaza este getter por un campo `final` que reciba un constructor `const`.
  String get label => throw UnimplementedError('Paso 1');

  /// Paso 2. Categoría cuyo `name` es [raw], o [general] si es `null` o no existe.
  static ItemCategory parse(String? raw) => throw UnimplementedError('Paso 2');
}
