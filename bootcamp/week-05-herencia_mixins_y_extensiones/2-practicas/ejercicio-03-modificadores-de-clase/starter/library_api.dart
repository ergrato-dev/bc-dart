// Clases dadas. Los modificadores se aplican a quien importa este archivo.

/// Contrato: se implementa, no se hereda.
abstract interface class Notifier {
  void send(String message);
}

/// Regla común: se hereda, no se implementa.
base class LoanPolicy {
  int get maxDays => 15;

  bool allows(int days) => days > 0 && days <= maxDays;
}

/// Dato cerrado: se usa, no se deriva.
final class Receipt {
  const Receipt(this.title, this.days);

  final String title;
  final int days;

  String get line => '$title — $days días';
}
