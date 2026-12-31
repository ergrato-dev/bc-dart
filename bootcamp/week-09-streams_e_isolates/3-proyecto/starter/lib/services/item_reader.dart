import '../models/item.dart';

// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación y adapta los datos a tu dominio.
// No cambies los nombres ni los parámetros: los tests los usan.

/// Paso 1. Convierte trozos de bytes en líneas de texto, sin espacios alrededor y sin líneas vacías.
///
/// Un trozo puede terminar en cualquier punto, incluso en medio de una letra con tilde.
Stream<String> readLines(Stream<List<int>> chunks) => throw UnimplementedError('Paso 1');

/// Convierte `id;nombre;cantidad` en un elemento, o lanza [FormatException]. Viene dada.
Item parseItem(String line) {
  final parts = line.split(';');
  if (parts.length != 3) throw FormatException('se esperaban 3 partes', line);
  final quantity = int.tryParse(parts[2]);
  if (quantity == null) throw FormatException('cantidad inválida', line);
  return Item(id: parts[0], name: parts[1], quantity: quantity);
}
