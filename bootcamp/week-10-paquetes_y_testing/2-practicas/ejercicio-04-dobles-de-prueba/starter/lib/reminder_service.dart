/// Préstamo de un socio.
class Loan {
  const Loan(this.member, this.daysLate);

  final String member;
  final int daysLate;
}

abstract interface class LoanRepository {
  Future<List<Loan>> all();
}

abstract interface class Mailer {
  Future<void> send(Loan loan);
}

/// Avisa a los socios con retraso.
class ReminderService {
  const ReminderService(this._loans, this._mailer);

  final LoanRepository _loans;
  final Mailer _mailer;

  /// Envía un aviso por cada préstamo atrasado y devuelve cuántos salieron bien.
  Future<int> remindLate() async {
    var sent = 0;
    for (final loan in await _loans.all()) {
      if (loan.daysLate <= 0) continue;
      try {
        await _mailer.send(loan);
        sent++;
      } on StateError {
        continue; // un correo caído no detiene los demás
      }
    }
    return sent;
  }
}
