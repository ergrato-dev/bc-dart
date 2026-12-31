import 'dart:io';

import '../models/item.dart';

// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación y adapta los datos a tu dominio.
// No cambies los nombres ni los parámetros: los tests los usan.

/// Guarda elementos en un archivo JSON.
class ItemStore {
  const ItemStore(this.file);

  final File file;

  /// Paso 3. Elementos guardados. Si el archivo no existe, una lista vacía.
  ///
  /// Lanza [FormatException] si el contenido no es una lista de elementos válidos, e incluye en el
  /// mensaje el índice del que falla. Otros errores de archivo se propagan.
  Future<List<Item>> load() => throw UnimplementedError('Paso 3');

  /// Paso 4. Reemplaza el contenido por [items], sin riesgo de dejar el archivo a medias.
  ///
  /// Crea la carpeta si falta y no deja archivos temporales. El JSON queda con sangría de 2 espacios.
  Future<void> save(List<Item> items) => throw UnimplementedError('Paso 4');
}
