/// Contrato que exige `Repository<T>`: todo elemento tiene un identificador.
abstract interface class Identifiable {
  String get id;
}
