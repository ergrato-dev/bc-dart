// Tests dados: ejecútalos con `dart test`. Aprenderás a escribirlos en la semana 10.
import 'package:procesador_streams/models/item.dart';
import 'package:procesador_streams/models/process_event.dart';
import 'package:procesador_streams/services/event_hub.dart';
import 'package:procesador_streams/services/item_scorer.dart';
import 'package:test/test.dart';

void main() {
  const alfa = Item(id: 'X1', name: 'Alfa', quantity: 1);
  const beta = Item(id: 'X2', name: 'Beta', quantity: 5);

  test('Paso 5: varios oyentes reciben lo mismo', () async {
    final hub = EventHub();
    final first = hub.events.toList();
    final second = hub.events.toList();
    hub.publish(const ItemProcessed(alfa));
    await hub.close();
    expect(await first, hasLength(1));
    expect(await second, hasLength(1));
  });

  test('Paso 5: cerrar dos veces no falla y publicar después sí', () async {
    final hub = EventHub();
    await hub.close();
    await hub.close();
    expect(() => hub.publish(const ItemProcessed(alfa)), throwsStateError);
  });

  test('Paso 6: cuenta solo mientras está activo', () async {
    final hub = EventHub();
    final counter = ProcessedCounter()..start(hub.events);
    hub
      ..publish(const ItemProcessed(alfa))
      ..publish(const ItemFailed('roto', 'causa'));
    await pumpEventQueue();
    expect(counter.count, 1);
    await counter.stop();
    hub.publish(const ItemProcessed(alfa));
    await pumpEventQueue();
    expect(counter.count, 1);
    await hub.close();
  });

  test('Paso 6: iniciar de nuevo no cuenta doble y detener sin iniciar no falla', () async {
    await ProcessedCounter().stop();
    final hub = EventHub();
    final counter = ProcessedCounter()
      ..start(hub.events)
      ..start(hub.events);
    hub.publish(const ItemProcessed(alfa));
    await pumpEventQueue();
    expect(counter.count, 1);
    await counter.stop();
    await hub.close();
  });

  test('Paso 7: el puntaje es puro y no negativo', () {
    expect(scoreOf(alfa), scoreOf(alfa));
    expect(scoreOf(beta), greaterThanOrEqualTo(0));
  });

  test('Paso 8: puntaje de cada elemento por id', () async {
    expect(await scoreAll([alfa, beta]), {'X1': scoreOf(alfa), 'X2': scoreOf(beta)});
    expect(await scoreAll([]), isEmpty);
  });
}
