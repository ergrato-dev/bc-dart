import '../../domain/entities/item.dart';

// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación.
// Puedes agregar campos, reglas y archivos; no cambies lo que ya está: los tests lo usan.

/// Forma de un elemento en JSON. Si el formato cambia, solo cambia este archivo.
class ItemModel {
  const ItemModel({required this.id, required this.name, required this.quantity});

  /// Paso 4. Lanza [FormatException] con el nombre del campo que falta o tiene otro tipo.
  factory ItemModel.fromJson(Map<String, Object?> json) => throw UnimplementedError('Paso 4');

  /// Paso 4.
  factory ItemModel.fromEntity(Item item) => throw UnimplementedError('Paso 4');

  final String id;
  final String name;
  final int quantity;

  /// Paso 4.
  Map<String, Object?> toJson() => throw UnimplementedError('Paso 4');

  /// Paso 4.
  Item toEntity() => throw UnimplementedError('Paso 4');
}
