import '../models/item.dart';

// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación y adapta los datos a tu dominio.
// No cambies los nombres ni los parámetros: los tests los usan.

/// La fuente no respondió como se esperaba.
class SourceException implements Exception {
  const SourceException(this.source, this.reason);

  final String source;
  final String reason;

  @override
  String toString() => '$source: $reason';
}

/// Lugar del que se cargan elementos: una sede, un proveedor, un archivo.
abstract interface class ItemSource {
  String get name;

  Future<List<Item>> fetch();
}

/// Fuente en memoria que simula la espera de una red.
class MemorySource implements ItemSource {
  MemorySource(this.name, this._items, {this.delay = Duration.zero, this.failures = 0});

  @override
  final String name;

  // Borra este ignore cuando uses el campo.
  // ignore: unused_field
  final List<Item> _items;
  final Duration delay;

  /// Cuántas llamadas fallan antes de la primera que responde bien.
  final int failures;

  /// Cuántas veces se ha llamado a [fetch].
  int calls = 0;

  /// Paso 1. Suma 1 a [calls], espera [delay] y devuelve una lista nueva con los elementos.
  ///
  /// Si [calls] no supera [failures], lanza [SourceException] después de esperar.
  @override
  Future<List<Item>> fetch() => throw UnimplementedError('Paso 1');
}
