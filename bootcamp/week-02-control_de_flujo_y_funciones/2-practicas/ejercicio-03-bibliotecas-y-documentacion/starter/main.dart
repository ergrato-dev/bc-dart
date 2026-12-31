// Ejercicio 03 — Bibliotecas y Documentación
// Qué: importar un archivo propio y uno estándar, y documentar con ///.
// Para qué: todo programa real se reparte en varios archivos.
// Impacto: sin esto, el código crece en un solo main() imposible de probar.

// PASO 1: descomenta también esta línea.
// import 'dart:math' as math;
//
// import 'loan_rules.dart';

void main() {
  print('=== Ejercicio 03: Bibliotecas y Documentación ===');

  // ============================================
  // PASO 1: importar y llamar
  // Descomenta las siguientes líneas:
  // ============================================
  // print('Multa: ${lateFee(4)}');
  // print('Multa sin retraso: ${lateFee(-2)}');

  // ============================================
  // PASO 2: un nombre privado
  // Descomenta las siguientes líneas:
  // ============================================
  // print(describeRate());

  // ============================================
  // PASO 3: import con prefijo
  // Descomenta las siguientes líneas:
  // ============================================
  // print('Mayor retraso: ${math.max(4, 9)} días');

  // ============================================
  // PASO 4: documentar
  // Descomenta las siguientes líneas:
  // ============================================
  // print('¿Se presta?: ${canLend(2)}');
}

// PASO 4: descomenta esta declaración junto con las líneas de arriba.
// /// Indica si un libro se puede prestar.
// ///
// /// Devuelve `true` si [copies] es mayor que 0.
// bool canLend(int copies) => copies > 0;
