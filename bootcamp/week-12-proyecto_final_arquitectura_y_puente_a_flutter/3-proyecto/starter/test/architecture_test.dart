// Test dado: comprueba la regla de dependencia leyendo los imports. No lo modifiques.
import 'dart:io';

import 'package:test/test.dart';

void main() {
  const forbidden = {
    'domain': ['data/', 'state/', 'dart:io', 'dart:convert', 'package:flutter'],
    'data': ['state/', 'package:flutter'],
    'state': ['data/', 'dart:io', 'package:flutter'],
  };

  for (final MapEntry(key: layer, value: banned) in forbidden.entries) {
    test('$layer/ no importa ${banned.join(', ')}', () {
      final files = Directory('lib/$layer').listSync(recursive: true).whereType<File>();
      for (final file in files.where((file) => file.path.endsWith('.dart'))) {
        final directives = file.readAsLinesSync().where(
          (line) => line.startsWith('import ') || line.startsWith('export '),
        );
        for (final directive in directives) {
          for (final name in banned) {
            expect(directive, isNot(contains(name)), reason: file.path);
          }
        }
      }
    });
  }
}
