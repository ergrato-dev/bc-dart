/// Resultado de una operación que puede fallar de forma esperada. Es el de la semana 7.
sealed class Result<T> {
  const Result();
}

class Ok<T> extends Result<T> {
  const Ok(this.value);

  final T value;
}

class Err<T> extends Result<T> {
  const Err(this.message);

  final String message;
}
