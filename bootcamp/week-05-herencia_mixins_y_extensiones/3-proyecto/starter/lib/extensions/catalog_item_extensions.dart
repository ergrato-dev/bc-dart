import '../models/catalog_item.dart';

// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación y adapta los datos a tu dominio.
// No cambies los nombres ni los parámetros: los tests los usan.

/// Operaciones de resumen sobre una lista del catálogo.
extension CatalogListX on List<CatalogItem> {
  /// Paso 6. Suma de las existencias, con `fold`.
  int get totalStock => throw UnimplementedError('Paso 6');

  /// Paso 7. Elementos con existencias menores o iguales a [threshold].
  List<CatalogItem> lowStock({int threshold = 0}) => throw UnimplementedError('Paso 7');

  /// Paso 8. Solo los elementos especiales, con `whereType`.
  List<SpecialItem> get specials => throw UnimplementedError('Paso 8');
}
