import '../models/process_event.dart';

// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación y adapta los datos a tu dominio.
// No cambies los nombres ni los parámetros: los tests los usan.

/// Reparte los eventos de un proceso entre varios oyentes. Declara tú el controlador privado.
class EventHub {
  /// Paso 5. Eventos para cualquier número de oyentes. No expongas el controlador.
  Stream<ProcessEvent> get events => throw UnimplementedError('Paso 5');

  /// Paso 5. Entrega [event] a los oyentes actuales. Lanza [StateError] si ya se cerró.
  void publish(ProcessEvent event) => throw UnimplementedError('Paso 5');

  /// Paso 5. Cierra el stream. Llamarlo dos veces no falla.
  Future<void> close() => throw UnimplementedError('Paso 5');
}

/// Cuenta los elementos procesados mientras esté activo.
class ProcessedCounter {
  int count = 0;

  /// Paso 6. Empieza a contar los [ItemProcessed] de [events].
  ///
  /// Guarda la suscripción. Si ya estaba contando, cancela la anterior primero.
  void start(Stream<ProcessEvent> events) => throw UnimplementedError('Paso 6');

  /// Paso 6. Deja de contar. No falla si no se había iniciado.
  Future<void> stop() => throw UnimplementedError('Paso 6');
}
