// Tests dados: ejecútalos con `dart test`. No los modifiques; escribe los tuyos en `test/own/`.
import 'dart:io';

import 'package:capstone_dominio/data/datasources/items_local_data_source.dart';
import 'package:capstone_dominio/data/models/item_model.dart';
import 'package:capstone_dominio/data/repositories/items_repository_impl.dart';
import 'package:capstone_dominio/domain/entities/item.dart';
import 'package:capstone_dominio/domain/failures.dart';
import 'package:test/test.dart';

class BrokenDataSource implements ItemsLocalDataSource {
  BrokenDataSource(this.error);

  final Object error;

  @override
  Future<List<ItemModel>> read() async => Error.throwWithStackTrace(error, StackTrace.current);

  @override
  Future<void> write(List<ItemModel> items) => read();
}

void main() {
  const alfa = Item(id: 'X1', name: 'Alfa', quantity: 3);
  const json = {'id': 'X1', 'name': 'Alfa', 'quantity': 3};
  late File file;

  setUp(() async {
    final folder = await Directory.systemTemp.createTemp('capstone_');
    addTearDown(() => folder.delete(recursive: true));
    file = File('${folder.path}/datos/items.json');
  });

  test('Paso 4: convierte entre JSON, modelo y entidad', () {
    expect(ItemModel.fromJson(json).toEntity(), alfa);
    expect(ItemModel.fromEntity(alfa).toJson(), json);
  });

  for (final field in json.keys) {
    test('Paso 4: rechaza "$field" ausente o de otro tipo', () {
      final fails = throwsA(
        isA<FormatException>().having((e) => e.message, 'message', contains(field)),
      );
      expect(() => ItemModel.fromJson({...json}..remove(field)), fails);
      expect(() => ItemModel.fromJson({...json, field: true}), fails);
    });
  }

  test('Paso 5: conserva los datos y no deja temporales', () async {
    final source = JsonFileDataSource(file);
    expect(await source.read(), isEmpty);
    await source.write([ItemModel.fromEntity(alfa)]);
    expect((await source.read()).map((model) => model.toEntity()), [alfa]);
    expect(await file.parent.list().length, 1);
  });

  test('Paso 5: rechaza contenido inválido', () async {
    await file.parent.create();
    for (final content in ['{roto', '{}', '[5]']) {
      await file.writeAsString(content);
      await expectLater(JsonFileDataSource(file).read(), throwsFormatException, reason: content);
    }
  });

  test('Paso 6: agrega sin perder lo anterior', () async {
    final repository = ItemsRepositoryImpl(JsonFileDataSource(file));
    const beta = Item(id: 'X2', name: 'Beta', quantity: 1);
    await repository.createItem(alfa);
    await repository.createItem(beta);
    expect(await repository.getItems(), [alfa, beta]);
  });

  test('Paso 6: traduce los fallos técnicos y conserva la causa', () async {
    for (final error in [const FormatException('roto'), const FileSystemException('disco lleno')]) {
      final repository = ItemsRepositoryImpl(BrokenDataSource(error));
      final isStorageFailure = throwsA(
        isA<StorageFailure>().having((f) => f.cause, 'cause', same(error)),
      );
      await expectLater(repository.getItems(), isStorageFailure);
      await expectLater(repository.createItem(alfa), isStorageFailure);
    }
  });

  test('Paso 6: no oculta un bug', () {
    final repository = ItemsRepositoryImpl(BrokenDataSource(StateError('bug')));
    expect(repository.getItems(), throwsStateError);
  });
}
