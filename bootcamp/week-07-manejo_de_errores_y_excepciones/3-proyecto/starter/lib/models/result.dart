// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación y adapta los datos a tu dominio.
// No cambies los nombres ni los parámetros: los tests los usan.

/// Resultado de una operación que puede fallar de forma esperada.
sealed class Result<T> {
  const Result();

  /// Paso 2. Si es [Ok], ejecuta [next] con su valor. Si es [Err], devuelve el mismo mensaje.
  Result<R> then<R>(Result<R> Function(T value) next) => throw UnimplementedError('Paso 2');
}

class Ok<T> extends Result<T> {
  const Ok(this.value);

  final T value;
}

class Err<T> extends Result<T> {
  const Err(this.message);

  final String message;
}
