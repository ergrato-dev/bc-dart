/// Códigos de salida del programa, según la convención de Unix.
abstract final class ExitCodes {
  static const ok = 0;

  /// Argumentos inválidos, ruta no permitida o id que no se puede usar.
  static const usage = 64;

  /// El archivo de datos tiene un formato inválido.
  static const data = 65;

  /// No se pudo leer o escribir.
  static const io = 74;
}
