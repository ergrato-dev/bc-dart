// Ejercicio 02 — Archivos
// Qué: trabajar con archivos de forma asíncrona.
// Para qué: conservar datos entre ejecuciones.
// Impacto: un guardado interrumpido puede borrar el único archivo de datos.

// PASO 1: descomenta estos imports.
// import 'dart:convert';
// import 'dart:io';

Future<void> main() async {
  print('=== Ejercicio 02: Archivos ===');

  // ============================================
  // PASO 1: escribir y leer
  // Descomenta las siguientes líneas:
  // ============================================
  // final folder = await Directory.systemTemp.createTemp('biblioteca_');
  // final file = File('${folder.path}/libros.txt');
  // await file.writeAsString('Dune\nMomo\n');
  // await file.writeAsString('Emma\n', mode: FileMode.append);
  // print(await file.readAsLines());

  // ============================================
  // PASO 2: un archivo que no existe
  // Descomenta las siguientes líneas:
  // ============================================
  // try {
  //   await File('${folder.path}/nada.txt').readAsString();
  // } on PathNotFoundException {
  //   print('todavía no hay datos');
  // }

  // ============================================
  // PASO 3: línea por línea
  // Descomenta las siguientes líneas:
  // ============================================
  // final lines = file.openRead().transform(utf8.decoder).transform(const LineSplitter());
  // print(await lines.where((line) => line.contains('m')).toList());

  // ============================================
  // PASO 4: guardar sin riesgo
  // Descomenta las siguientes líneas:
  // ============================================
  // await saveSafely(file, '1984\n');
  // print(await file.readAsLines());
  // print(await folder.list().length);

  // ============================================
  // PASO 5: dejar todo limpio
  // Descomenta las siguientes líneas:
  // ============================================
  // await folder.delete(recursive: true);
  // print(await folder.exists());
}

// PASO 4: descomenta esta función.
// Future<void> saveSafely(File target, String content) async {
//   final temporary = File('${target.path}.tmp');
//   await temporary.writeAsString(content, flush: true);
//   await temporary.rename(target.path);
// }
