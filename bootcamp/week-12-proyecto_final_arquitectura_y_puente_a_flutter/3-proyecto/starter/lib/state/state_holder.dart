// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación.
// Puedes agregar campos, reglas y archivos; no cambies lo que ya está: los tests lo usan.

/// Guarda un estado y avisa cuando cambia. Es la idea de `Cubit`, sin Flutter.
abstract class StateHolder<S> {
  // ignore: avoid_unused_constructor_parameters
  StateHolder(S initialState);

  /// Paso 7. Estado actual.
  S get state => throw UnimplementedError('Paso 7');

  /// Paso 7. Estados nuevos, para varios oyentes. No repite el actual al empezar a escuchar.
  Stream<S> get stream => throw UnimplementedError('Paso 7');

  /// Paso 7.
  bool get isClosed => throw UnimplementedError('Paso 7');

  /// Paso 7. Cambia el estado y avisa. Si es igual al actual, no hace nada.
  ///
  /// Lanza [StateError] si ya se cerró. Solo la llaman las subclases.
  void emit(S state) => throw UnimplementedError('Paso 7');

  /// Paso 7. Cierra el stream. Llamarlo dos veces no falla.
  Future<void> close() => throw UnimplementedError('Paso 7');
}
