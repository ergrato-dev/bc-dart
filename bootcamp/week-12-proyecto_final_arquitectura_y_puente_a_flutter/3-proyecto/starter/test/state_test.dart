// Tests dados: ejecútalos con `dart test`. No los modifiques; escribe los tuyos en `test/own/`.
import 'dart:async';

import 'package:capstone_dominio/domain/entities/item.dart';
import 'package:capstone_dominio/domain/failures.dart';
import 'package:capstone_dominio/domain/repositories/items_repository.dart';
import 'package:capstone_dominio/domain/usecases/create_item.dart';
import 'package:capstone_dominio/domain/usecases/get_items.dart';
import 'package:capstone_dominio/state/items_notifier.dart';
import 'package:capstone_dominio/state/items_state.dart';
import 'package:capstone_dominio/state/state_holder.dart';
import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';

class CounterHolder extends StateHolder<int> {
  CounterHolder() : super(0);
}

class MockRepository extends Mock implements ItemsRepository {}

void main() {
  const alfa = Item(id: 'X1', name: 'Alfa', quantity: 3);

  group('Paso 7:', () {
    late CounterHolder holder;

    setUp(() {
      holder = CounterHolder();
      addTearDown(holder.close);
    });

    test('guarda el estado y avisa a todos los oyentes', () async {
      final first = holder.stream.toList();
      final second = holder.stream.toList();
      holder
        ..emit(1)
        ..emit(1)
        ..emit(2);
      expect(holder.state, 2);
      await holder.close();
      expect(await first, [1, 2]);
      expect(await second, [1, 2]);
    });

    test('después de cerrar no acepta estados', () async {
      expect(holder.isClosed, isFalse);
      await holder.close();
      await holder.close();
      expect(holder.isClosed, isTrue);
      expect(() => holder.emit(1), throwsStateError);
    });
  });

  group('Paso 8:', () {
    late MockRepository repository;
    late ItemsNotifier notifier;

    setUpAll(() => registerFallbackValue(alfa));

    setUp(() {
      repository = MockRepository();
      notifier = ItemsNotifier(getItems: GetItems(repository), createItem: CreateItem(repository));
      addTearDown(notifier.close);
    });

    test('empieza en ItemsInitial y carga', () async {
      when(() => repository.getItems()).thenAnswer((_) async => [alfa]);
      expect(notifier.state, isA<ItemsInitial>());
      final states = expectLater(
        notifier.stream,
        emitsInOrder([
          isA<ItemsLoading>(),
          isA<ItemsLoaded>().having((s) => s.items, 'items', [alfa]),
        ]),
      );
      await notifier.load();
      await states;
    });

    test('muestra el mensaje de un Failure', () async {
      when(() => repository.getItems()).thenThrow(const StorageFailure('sin disco'));
      await notifier.load();
      expect(notifier.state, isA<ItemsError>().having((s) => s.message, 'message', 'sin disco'));
    });

    test('no oculta un bug', () async {
      when(() => repository.getItems()).thenThrow(StateError('bug'));
      await expectLater(notifier.load(), throwsStateError);
    });

    test('cerrar durante la carga no falla', () async {
      final pending = Completer<List<Item>>();
      when(() => repository.getItems()).thenAnswer((_) => pending.future);
      final loading = notifier.load();
      await notifier.close();
      pending.complete([alfa]);
      await expectLater(loading, completes);
    });

    test('crea y vuelve a cargar', () async {
      var items = <Item>[];
      when(() => repository.getItems()).thenAnswer((_) async => items);
      when(() => repository.createItem(any())).thenAnswer((_) async => items = [alfa]);
      expect(await notifier.create(alfa), isTrue);
      expect(notifier.state, isA<ItemsLoaded>().having((s) => s.items, 'items', [alfa]));
    });

    test('un elemento inválido no llega al repositorio', () async {
      when(() => repository.getItems()).thenAnswer((_) async => []);
      expect(await notifier.create(const Item(id: 'X1', name: '', quantity: 1)), isFalse);
      expect(notifier.state, isA<ItemsError>());
      verifyNever(() => repository.createItem(any()));
    });
  });
}
