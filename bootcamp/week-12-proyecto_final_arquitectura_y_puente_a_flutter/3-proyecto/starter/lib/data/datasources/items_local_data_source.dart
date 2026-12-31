import 'dart:io';

import '../models/item_model.dart';

// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación.
// Puedes agregar campos, reglas y archivos; no cambies lo que ya está: los tests lo usan.

/// De dónde salen los datos. Habla de modelos y lanza excepciones técnicas.
abstract interface class ItemsLocalDataSource {
  Future<List<ItemModel>> read();

  Future<void> write(List<ItemModel> items);
}

/// Datos en un archivo JSON.
class JsonFileDataSource implements ItemsLocalDataSource {
  const JsonFileDataSource(this.file);

  final File file;

  /// Paso 5. Lista vacía si el archivo no existe. [FormatException] si el contenido es inválido.
  @override
  Future<List<ItemModel>> read() => throw UnimplementedError('Paso 5');

  /// Paso 5. Guarda con un archivo temporal, como en la semana 11. Crea la carpeta si falta.
  @override
  Future<void> write(List<ItemModel> items) => throw UnimplementedError('Paso 5');
}
