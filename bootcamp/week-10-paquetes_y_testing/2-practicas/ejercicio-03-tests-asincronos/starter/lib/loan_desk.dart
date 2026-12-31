import 'dart:async';

/// Mesa de préstamos: cada título se presta una vez, por 15 días.
class LoanDesk {
  LoanDesk({DateTime Function()? now}) : _now = now ?? DateTime.now;

  final DateTime Function() _now;
  final _dueDates = <String, DateTime>{};
  final _events = StreamController<String>.broadcast();

  Stream<String> get events => _events.stream;

  /// Presta [title] y devuelve la fecha de vencimiento. Lanza [StateError] si ya está prestado.
  Future<DateTime> lend(String title) async {
    if (_dueDates.containsKey(title)) throw StateError('"$title" ya está prestado');
    final due = _dueDates[title] = _now().add(const Duration(days: 15));
    _events.add('prestado: $title');
    return due;
  }

  Future<void> close() => _events.close();
}
