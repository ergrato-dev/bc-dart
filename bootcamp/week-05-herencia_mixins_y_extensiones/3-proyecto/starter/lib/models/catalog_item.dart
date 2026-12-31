// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación y adapta los datos a tu dominio.
// No cambies los nombres ni los parámetros: los tests los usan.

/// Contrato de todo lo que se puede exportar a CSV.
abstract interface class Exportable {
  String toCsv();
}

/// Base común de las variantes de tu dominio.
abstract class CatalogItem implements Exportable {
  CatalogItem(this.id, this.name, this.stock);

  final String id;
  final String name;
  int stock;

  /// Texto que distingue a cada variante. Cada subclase da el suyo.
  String describe();

  /// Paso 1. Una línea con nombre, [describe] y existencias.
  String get summary => throw UnimplementedError('Paso 1');

  /// Paso 2. `id,name,stock`, sin espacios.
  ///
  /// Si [name] contiene una coma, va entre comillas dobles: `X1,"A, B",3`.
  @override
  String toCsv() => throw UnimplementedError('Paso 2');
}

/// Registra quién consulta un elemento. Declara tú la lista privada.
mixin Trackable on CatalogItem {
  /// Paso 3. Agrega '[user] consultó [name]' al registro.
  void logAccess(String user) => throw UnimplementedError('Paso 3');

  /// Paso 3. Registro de solo lectura: quien lo recibe no puede modificarlo.
  List<String> get accessLog => throw UnimplementedError('Paso 3');
}

/// Variante común.
class StandardItem extends CatalogItem {
  StandardItem(super.id, super.name, super.stock);

  /// Paso 4. Describe la variante común de tu dominio.
  @override
  String describe() => throw UnimplementedError('Paso 4');
}

/// Variante especial, con registro de accesos.
class SpecialItem extends CatalogItem with Trackable {
  SpecialItem(super.id, super.name, super.stock);

  /// Paso 4. Describe la variante especial de tu dominio.
  @override
  String describe() => throw UnimplementedError('Paso 4');

  /// Paso 5. La línea de la clase base más `,especial`. Usa `super`.
  @override
  String toCsv() => throw UnimplementedError('Paso 5');
}
