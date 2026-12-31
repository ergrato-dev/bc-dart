// Tests dados: ejecútalos con `dart test`. Agrega los de tu comando propio en otro archivo.
import 'dart:convert';
import 'dart:io';

import 'package:cli_items/models/item.dart';
import 'package:cli_items/storage/item_store.dart';
import 'package:cli_items/storage/safe_path.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

void main() {
  const alfa = Item(id: 'X1', name: 'Alfa', quantity: 3);
  const json = {'id': 'X1', 'name': 'Alfa', 'quantity': 3};
  Matcher failsWith(String text) =>
      throwsA(isA<FormatException>().having((e) => e.message, 'message', contains(text)));

  group('Paso 1:', () {
    test('ida y vuelta', () {
      expect(alfa.toJson(), json);
      expect(Item.fromJson(json).toJson(), json);
    });

    final invalid = <String, List<Object?>>{
      'id': [null, 5, '  '],
      'name': [null, true, ''],
      'quantity': [null, '3', 1.5, -1],
    };
    for (final MapEntry(key: field, value: values) in invalid.entries) {
      for (final value in values) {
        test('rechaza $field = ${jsonEncode(value)}', () {
          expect(() => Item.fromJson({...json, field: value}), failsWith(field));
        });
      }
    }
  });

  group('Paso 2:', () {
    final root = p.join(p.current, 'data');

    test('acepta rutas que quedan dentro', () {
      expect(resolveInside('data', 'items.json'), p.join(root, 'items.json'));
      expect(resolveInside('data', 'a/../b/items.json'), p.join(root, 'b', 'items.json'));
    });

    for (final name in [
      '../x.json',
      'a/../../x.json',
      '../data-vieja/x.json',
      '/etc/passwd',
      '.',
    ]) {
      test('rechaza "$name"', () {
        expect(() => resolveInside('data', name), throwsA(isA<UnsafePathException>()));
      });
    }
  });

  group('Pasos 3 y 4:', () {
    late Directory folder;
    late ItemStore store;

    setUp(() async {
      folder = await Directory.systemTemp.createTemp('cli_items_');
      addTearDown(() => folder.delete(recursive: true));
      store = ItemStore(File(p.join(folder.path, 'nueva', 'items.json')));
    });

    test('sin archivo, lista vacía', () async => expect(await store.load(), isEmpty));

    test('guarda, reemplaza y vuelve a leer', () async {
      await store.save([alfa, alfa]);
      await store.save([alfa]);
      expect((await store.load()).map((item) => item.toJson()), [json]);
      expect(await store.file.readAsString(), contains('\n  {'));
      expect(await store.file.parent.list().length, 1);
    });

    test('rechaza contenido inválido y dice cuál elemento falla', () async {
      await store.file.parent.create();
      for (final content in ['{roto', '{}', '[5]']) {
        await store.file.writeAsString(content);
        await expectLater(store.load(), throwsFormatException, reason: content);
      }
      await store.file.writeAsString(jsonEncode([json, <String, Object?>{}]));
      await expectLater(store.load(), failsWith('1'));
    });
  });
}
