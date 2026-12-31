/// Fallo esperado, en términos del dominio. Las capas de afuera traducen a uno de estos.
sealed class Failure implements Exception {
  const Failure(this.message);

  /// Texto que se puede mostrar a una persona.
  final String message;

  @override
  String toString() => message;
}

/// Los datos no cumplen una o varias reglas.
class ValidationFailure extends Failure {
  ValidationFailure(this.errors) : super(errors.join('; '));

  final List<String> errors;
}

/// Ya existe un elemento con ese id.
class DuplicateFailure extends Failure {
  const DuplicateFailure(String id) : super('Ya existe un elemento con id $id');
}

/// No se pudieron leer o guardar los datos.
class StorageFailure extends Failure {
  const StorageFailure(super.message, {this.cause});

  /// Excepción técnica original, para diagnosticar. No se muestra a la persona.
  final Object? cause;
}
