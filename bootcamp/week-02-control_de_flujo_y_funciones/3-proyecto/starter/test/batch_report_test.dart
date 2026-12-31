// Tests dados: ejecútalos con `dart test`. Aprenderás a escribirlos más adelante.
import 'dart:async';

import 'package:reporte_de_lote/batch_report.dart';
import 'package:test/test.dart';

import '../bin/main.dart' as app;

/// Ejecuta [body] y devuelve las líneas que imprimió.
List<String> capture(void Function() body) {
  final lines = <String>[];
  runZoned(
    body,
    zoneSpecification: ZoneSpecification(print: (self, parent, zone, line) => lines.add(line)),
  );
  return lines;
}

void main() {
  test('Paso 1: cada código tiene un nombre distinto', () {
    final names = {eventName(1), eventName(2), eventName(3), eventName(99)};
    expect(names, hasLength(4));
    expect(names, everyElement(isNotEmpty));
  });

  test('Paso 2: la línea incluye el evento, el detalle y la nota', () {
    final line = formatEvent(code: 1, detail: 'detalle-x', note: 'nota-x');
    expect(line, allOf(contains(eventName(1)), contains('detalle-x'), contains('nota-x')));
  });

  test('Paso 2: sin nota muestra un texto por defecto, nunca "null"', () {
    final line = formatEvent(code: 2, detail: 'detalle-x');
    expect(line, contains('detalle-x'));
    expect(line, isNot(contains('null')));
  });

  test('Paso 3: imprime una línea con prefijo', () {
    final lines = capture(() => printLine('hola'));
    expect(lines, hasLength(1));
    expect(lines.single, endsWith('hola'));
    expect(lines.single.length, greaterThan('hola'.length));
  });

  test('Paso 4: cuenta los códigos que cumplen una condición', () {
    expect(countCodes((code) => code > 1), 2);
    expect(countCodes((code) => code > 9), 0);
    expect(countCodes((code) => true), 3);
  });

  test('Paso 5: el reporte tiene encabezado y 3 eventos', () {
    final lines = capture(app.main);
    expect(lines, hasLength(4));
    for (var code = 1; code <= 3; code++) {
      expect(lines[code], contains(eventName(code)));
    }
  });
}
