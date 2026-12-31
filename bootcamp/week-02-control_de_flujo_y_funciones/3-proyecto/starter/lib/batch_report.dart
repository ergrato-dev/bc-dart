// Lógica del reporte. bin/main.dart y test/ importan este archivo.
//
// NOTA PARA EL APRENDIZ:
// Reemplaza cada UnimplementedError por tu implementación y adapta los textos a tu dominio.
// No cambies los nombres ni los parámetros: los tests los usan.

/// Paso 1. Nombre legible del evento en tu dominio: 1 = alta, 2 = renovación, 3 = baja.
///
/// Usa un `switch` expression con `_` para cualquier otro código.
String eventName(int code) => throw UnimplementedError('Paso 1');

/// Paso 2. Línea del reporte: incluye el nombre del evento y [detail].
///
/// Si [note] es null, muestra un texto por defecto con `??`.
String formatEvent({required int code, required String detail, String? note}) =>
    throw UnimplementedError('Paso 2');

/// Paso 3. Imprime [text] con un prefijo visual. Escríbela como arrow function.
void printLine(String text) => throw UnimplementedError('Paso 3');

/// Paso 4. Cuántos de los códigos 1, 2 y 3 cumplen [matches].
///
/// Es una función de orden superior: recibe la condición como argumento.
int countCodes(bool Function(int code) matches) => throw UnimplementedError('Paso 4');
