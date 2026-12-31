import 'item.dart';

/// Lo que ocurre durante un proceso. Viene dado: úsalo con un `switch` exhaustivo.
sealed class ProcessEvent {
  const ProcessEvent();
}

/// Una línea se convirtió en [item].
class ItemProcessed extends ProcessEvent {
  const ItemProcessed(this.item);

  final Item item;
}

/// Una línea no se pudo convertir.
class ItemFailed extends ProcessEvent {
  const ItemFailed(this.line, this.reason);

  final String line;
  final String reason;
}

/// El proceso terminó. Siempre es el último evento.
class ProcessFinished extends ProcessEvent {
  const ProcessFinished({required this.processed, required this.failed});

  final int processed;
  final int failed;
}
