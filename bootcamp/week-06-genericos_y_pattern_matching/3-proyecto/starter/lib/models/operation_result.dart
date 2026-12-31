// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación y adapta los datos a tu dominio.
// No cambies los nombres ni los parámetros: los tests los usan.

/// Resultado de una operación del repositorio.
sealed class OperationResult<T> {
  const OperationResult();
}

/// La operación terminó bien y entrega [item].
class Success<T> extends OperationResult<T> {
  const Success(this.item);

  final T item;
}

/// No hay ningún elemento con ese [id].
class NotFound<T> extends OperationResult<T> {
  const NotFound(this.id);

  final String id;
}

/// Ya existía un elemento con ese [id].
class Duplicate<T> extends OperationResult<T> {
  const Duplicate(this.id);

  final String id;
}

/// Paso 3. Mensaje para mostrar en consola, distinto para cada caso.
///
/// Usa un `switch` exhaustivo, sin `_`. Si hay elemento, muéstralo con [label]. Si no, muestra el id.
String describeResult<T>(OperationResult<T> result, String Function(T item) label) =>
    throw UnimplementedError('Paso 3');
