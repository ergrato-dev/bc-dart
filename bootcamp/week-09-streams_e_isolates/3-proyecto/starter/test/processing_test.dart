// Tests dados: ejecútalos con `dart test`. Aprenderás a escribirlos en la semana 10.
import 'dart:convert';

import 'package:procesador_streams/models/item.dart';
import 'package:procesador_streams/models/process_event.dart';
import 'package:procesador_streams/services/item_processor.dart';
import 'package:procesador_streams/services/item_reader.dart';
import 'package:test/test.dart';

void main() {
  const alfa = Item(id: 'X1', name: 'Alfa', quantity: 1);

  test('Paso 1: une trozos cortados en cualquier byte y omite las líneas vacías', () async {
    final bytes = utf8.encode('X1;Año;1\n\n  X2;Alfa;2  \n');
    final chunks = Stream<List<int>>.fromIterable([
      for (final byte in bytes) [byte],
    ]);
    expect(await readLines(chunks).toList(), ['X1;Año;1', 'X2;Alfa;2']);
  });

  test('Paso 2: un evento por línea y el resumen al final', () async {
    final events = await processLines(
      Stream.fromIterable(['X1;Alfa;1', 'roto', 'X2;Alfa;2']),
    ).toList();
    expect(events, [
      isA<ItemProcessed>().having((e) => e.item.id, 'id', 'X1'),
      isA<ItemFailed>().having((e) => e.line, 'line', 'roto'),
      isA<ItemProcessed>().having((e) => e.item.id, 'id', 'X2'),
      isA<ProcessFinished>()
          .having((e) => e.processed, 'processed', 2)
          .having((e) => e.failed, 'failed', 1),
    ]);
  });

  test('Paso 2: emite a medida que llegan las líneas', () async {
    Stream<String> endless() async* {
      while (true) {
        yield 'X1;Alfa;1';
      }
    }

    expect(await processLines(endless()).first, isA<ItemProcessed>());
  });

  test('Paso 3: porcentajes sin repetidos seguidos', () async {
    final events = Stream<ProcessEvent>.fromIterable([
      const ItemProcessed(alfa),
      const ItemFailed('roto', 'causa'),
      const ItemProcessed(alfa),
      const ProcessFinished(processed: 2, failed: 1),
    ]);
    expect(await progress(events, total: 3).toList(), [33, 66, 100]);
    final many = Stream<ProcessEvent>.fromIterable(List.filled(400, const ItemProcessed(alfa)));
    expect(await progress(many, total: 400).length, 101);
  });

  test('Paso 4: deja de escuchar cuando tiene suficientes', () async {
    var produced = 0;
    var closed = false;
    Stream<ProcessEvent> endless() async* {
      try {
        while (true) {
          produced++;
          yield const ItemFailed('roto', 'causa');
          yield const ItemProcessed(alfa);
        }
      } finally {
        closed = true;
      }
    }

    expect(await firstItems(endless(), 2), hasLength(2));
    expect(produced, lessThanOrEqualTo(3));
    expect(closed, isTrue);
  });
}
