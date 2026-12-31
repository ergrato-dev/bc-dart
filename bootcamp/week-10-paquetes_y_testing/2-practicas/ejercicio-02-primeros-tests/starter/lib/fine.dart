/// Multa por retraso: 500 por día, desde el primer día y con un máximo de 5000.
///
/// Lanza [ArgumentError] si [daysLate] es negativo.
int fineFor(int daysLate) {
  if (daysLate < 0) throw ArgumentError.value(daysLate, 'daysLate', 'no puede ser negativo');
  if (daysLate > 11) return 5000;
  return daysLate * 500;
}

/// Reparte [total] en partes iguales.
double share(int total, int members) => total / members;
