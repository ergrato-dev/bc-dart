import '../models/identifiable.dart';
import '../models/operation_result.dart';

// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación y adapta los datos a tu dominio.
// No cambies los nombres ni los parámetros: los tests los usan.

/// Colección de elementos con id único. Declara tú la estructura privada.
class Repository<T extends Identifiable> {
  /// Paso 4. Agrega [item] y devuelve [Success], o [Duplicate] si el id ya existe.
  OperationResult<T> add(T item) => throw UnimplementedError('Paso 4');

  /// Paso 5. Devuelve [Success] con el elemento, o [NotFound].
  OperationResult<T> findResult(String id) => throw UnimplementedError('Paso 5');

  /// Paso 6. Record con la cantidad de elementos y cuántos cumplen [isLow].
  ({int total, int low}) stats(bool Function(T item) isLow) => throw UnimplementedError('Paso 6');

  /// Paso 7. Agrupa los elementos por la clave que calcula [keyOf], en orden de llegada.
  Map<K, List<T>> groupBy<K>(K Function(T item) keyOf) => throw UnimplementedError('Paso 7');
}
