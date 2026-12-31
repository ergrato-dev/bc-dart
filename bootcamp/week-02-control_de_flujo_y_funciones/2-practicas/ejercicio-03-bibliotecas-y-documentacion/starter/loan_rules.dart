/// Reglas de préstamo de la biblioteca.
library;

const _dailyRate = 500; // privado: solo visible en este archivo

/// Calcula la multa por devolver un libro tarde, en pesos.
///
/// Devuelve 0 si [daysOverdue] es 0 o negativo.
int lateFee(int daysOverdue) => daysOverdue <= 0 ? 0 : daysOverdue * _dailyRate;

/// Describe la tarifa diaria para mostrarla al usuario.
String describeRate() => 'Tarifa diaria: \$$_dailyRate';
