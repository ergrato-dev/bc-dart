// Ejercicio 03 — Rutas Seguras
// Qué: comprobar que una ruta recibida quede dentro de una carpeta.
// Para qué: que un nombre de archivo no permita leer o borrar datos ajenos.
// Impacto: el recorrido de directorios es uno de los fallos de seguridad más comunes.

// PASO 1: descomenta este import.
// import 'package:path/path.dart' as p;

void main() {
  print('=== Ejercicio 03: Rutas Seguras ===');

  // ============================================
  // PASO 1: armar y separar rutas
  // Descomenta las siguientes líneas:
  // ============================================
  // final report = p.join('datos', 'norte', 'libros.json');
  // print('${p.basename(report)} en ${p.dirname(report)}');

  // ============================================
  // PASO 2: el ataque
  // Descomenta las siguientes líneas:
  // ============================================
  // print(unsafePath('libros.json'));
  // print(unsafePath('../../etc/passwd'));
  // print(unsafePath('/etc/passwd'));

  // ============================================
  // PASO 3: una defensa que no sirve
  // Descomenta las siguientes líneas:
  // ============================================
  // final cleaned = '....//....//etc/passwd'.replaceAll('../', '');
  // print(cleaned);
  // print(unsafePath(cleaned));

  // ============================================
  // PASO 4: resolver y comprobar
  // Descomenta las siguientes líneas:
  // ============================================
  // print(resolveInside('/app/datos', 'norte/libros.json'));
  // for (final name in ['../../etc/passwd', '/etc/passwd', '../datos-viejos/x']) {
  //   try {
  //     resolveInside('/app/datos', name);
  //   } on ArgumentError {
  //     print('bloqueado: $name');
  //   }
  // }
}

// PASO 2: descomenta esta función.
// String unsafePath(String name) => p.normalize(p.join('/app/datos', name));

// PASO 4: descomenta esta función.
// String resolveInside(String root, String name) {
//   final base = p.normalize(p.absolute(root));
//   final resolved = p.normalize(p.join(base, name));
//   if (!p.isWithin(base, resolved)) throw ArgumentError.value(name, 'name', 'sale de la carpeta');
//   return resolved;
// }
