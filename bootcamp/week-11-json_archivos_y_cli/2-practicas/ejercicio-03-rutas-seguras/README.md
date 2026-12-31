# Ejercicio 03 — Rutas Seguras

> Harás el papel de atacante contra una función insegura y después la corregirás.

## 🎯 Objetivos

- Armar rutas con el paquete `path`
- Reproducir un recorrido de directorios
- Resolver primero y comprobar después

## 📋 Requisitos

- Dart SDK local o Docker configurado
- [1-teoria/](../../1-teoria/) leído completo

## 🚀 Cómo ejecutar

```bash
cd starter
dart pub get
dart run main.dart
```

El starter ya declara `path: 1.9.1` en `pubspec.yaml`. Los pasos solo calculan rutas: no abren ningún archivo.

---

## Paso 1: armar y separar rutas

`path` usa el separador del sistema y conoce extensiones y nombres.

```dart
final report = p.join('datos', 'norte', 'libros.json');
print('${p.basename(report)} en ${p.dirname(report)}');
```

**Descomenta la sección `PASO 1` y el import de `path`.**

✅ **Verifica**: `libros.json en datos/norte` (en Windows, con `\`).

---

## Paso 2: el ataque

`unsafePath` une la carpeta con lo que recibe. Dos nombres distintos logran salir.

```dart
print(unsafePath('libros.json'));
print(unsafePath('../../etc/passwd'));
print(unsafePath('/etc/passwd'));
```

**Descomenta la sección `PASO 2` y la función `unsafePath`, al final del archivo.**

✅ **Verifica**: las dos últimas rutas están **fuera** de `/app/datos`.

---

## Paso 3: una defensa que no sirve

Quitar `../` del texto parece suficiente. Después de quitarlo, el nombre vuelve a contenerlo.

```dart
final cleaned = '....//....//etc/passwd'.replaceAll('../', '');
print(cleaned);
print(unsafePath(cleaned));
```

**Descomenta la sección `PASO 3`.**

✅ **Verifica**: el resultado sigue fuera de la carpeta.

---

## Paso 4: resolver y comprobar

Primero se calcula la ruta final y después se pregunta si quedó dentro.

```dart
print(resolveInside('/app/datos', 'norte/libros.json'));
for (final name in ['../../etc/passwd', '/etc/passwd', '../datos-viejos/x']) {
  try {
    resolveInside('/app/datos', name);
  } on ArgumentError {
    print('bloqueado: $name');
  }
}
```

**Descomenta la sección `PASO 4` y la función `resolveInside`, al final del archivo.**

✅ **Verifica**: tres bloqueos. Cambia `!p.isWithin(base, resolved)` por `!resolved.startsWith(base)`: el último pasa. Restáuralo.

---

## ✅ Resultado final

Con los 4 pasos completos, `dart analyze` no muestra errores y `dart run main.dart` imprime:

```text
=== Ejercicio 03: Rutas Seguras ===
libros.json en datos/norte
/app/datos/libros.json
/etc/passwd
/etc/passwd
../../etc/passwd
/etc/passwd
/app/datos/norte/libros.json
bloqueado: ../../etc/passwd
bloqueado: /etc/passwd
bloqueado: ../datos-viejos/x
```
