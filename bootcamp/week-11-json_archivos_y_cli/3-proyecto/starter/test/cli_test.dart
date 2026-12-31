// Tests dados: ejecútalos con `dart test`. Agrega los de tu comando propio en otro archivo.
import 'dart:convert';
import 'dart:io';

import 'package:cli_items/cli/exit_codes.dart';
import 'package:cli_items/cli/run_cli.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

void main() {
  late Directory root;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('cli_items_');
    addTearDown(() => root.delete(recursive: true));
  });

  Future<({int code, String out, String err})> run(List<String> args) async {
    final out = StringBuffer();
    final err = StringBuffer();
    final code = await runCli(args, root: root, out: out, err: err);
    return (code: code, out: '$out', err: '$err');
  }

  Future<int> add(String id, {String quantity = '3'}) async =>
      (await run(['add', '--id', id, '--name', 'Alfa', '--quantity', quantity])).code;

  test('Paso 5: agrega y conserva entre ejecuciones', () async {
    expect(await add('X1'), ExitCodes.ok);
    expect(await add('X2'), ExitCodes.ok);
    final listed = await run(['list']);
    expect(listed.code, ExitCodes.ok);
    expect(listed.out, allOf(contains('X1'), contains('X2')));
  });

  test('Paso 5: rechaza datos inválidos y repetidos sin guardarlos', () async {
    await add('X1');
    expect(await add('X1'), ExitCodes.usage);
    expect(await add('X2', quantity: 'x'), ExitCodes.usage);
    expect(await add('X3', quantity: '-1'), ExitCodes.usage);
    expect((await run(['add', '--id', 'X4'])).code, ExitCodes.usage);
    expect(jsonDecode((await run(['list', '--json'])).out), hasLength(1));
  });

  test('Paso 6: list --json entrega solo JSON', () async {
    await add('X1');
    expect(jsonDecode((await run(['list', '--json'])).out), [
      {'id': 'X1', 'name': 'Alfa', 'quantity': 3},
    ]);
  });

  test('Paso 6: remove borra por id', () async {
    await add('X1');
    expect((await run(['remove', 'X1'])).code, ExitCodes.ok);
    expect((await run(['remove', 'X1'])).code, ExitCodes.usage);
    expect(jsonDecode((await run(['list', '--json'])).out), isEmpty);
  });

  test('Paso 6: --file elige otro archivo', () async {
    await run(['--file', 'otro.json', 'add', '--id', 'X1', '--name', 'Alfa', '--quantity', '1']);
    expect(await File(p.join(root.path, 'otro.json')).exists(), isTrue);
    expect(jsonDecode((await run(['list', '--json'])).out), isEmpty);
  });

  test('Paso 7: sin argumentos muestra la ayuda', () async {
    final result = await run([]);
    expect(result.code, ExitCodes.ok);
    expect(result.out, allOf(contains('add'), contains('list'), contains('remove')));
  });

  test('Paso 7: los errores van a err, con su código', () async {
    final unknown = await run(['volar']);
    expect((unknown.code, unknown.out), (ExitCodes.usage, ''));
    expect(unknown.err, isNotEmpty);

    final unsafe = await run(['--file', '../fuera.json', 'list']);
    expect(unsafe.code, ExitCodes.usage);
    expect(unsafe.err, contains('../fuera.json'));

    await File(p.join(root.path, 'items.json')).writeAsString('{roto');
    final broken = await run(['list']);
    expect(broken.code, ExitCodes.data);
    expect(broken.err, isNotEmpty);
  });

  test('Paso 7: un fallo de archivo devuelve 74', () async {
    await Directory(p.join(root.path, 'items.json')).create();
    expect((await run(['list'])).code, ExitCodes.io);
  });
}
