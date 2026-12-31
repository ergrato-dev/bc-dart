# Ejercicio 02 — Archivos

> Leerás y guardarás datos sin perder los anteriores si algo sale mal.

## 🎯 Objetivos

- Leer y escribir archivos de texto
- Tratar un archivo que no existe
- Procesar línea por línea
- Guardar con un archivo temporal

## 📋 Requisitos

- Dart SDK local o Docker configurado
- [1-teoria/](../../1-teoria/) leído completo

## 🚀 Cómo ejecutar

```bash
cd starter
dart run main.dart
```

Todo ocurre en una carpeta temporal que el programa borra al final: no toca tus archivos.

---

## Paso 1: escribir y leer

`writeAsString` reemplaza el contenido; con `FileMode.append`, agrega.

```dart
final folder = await Directory.systemTemp.createTemp('biblioteca_');
final file = File('${folder.path}/libros.txt');
await file.writeAsString('Dune\nMomo\n');
await file.writeAsString('Emma\n', mode: FileMode.append);
print(await file.readAsLines());
```

**Descomenta la sección `PASO 1` y los imports.**

✅ **Verifica**: los tres títulos. Quita `mode`: queda solo `Emma`. Restáuralo.

---

## Paso 2: un archivo que no existe

La primera vez que se usa el programa, es normal que falte.

```dart
try {
  await File('${folder.path}/nada.txt').readAsString();
} on PathNotFoundException {
  print('todavía no hay datos');
}
```

**Descomenta la sección `PASO 2`.**

✅ **Verifica**: el mensaje, sin que el programa se detenga.

---

## Paso 3: línea por línea

`openRead` entrega bytes a medida que lee. Sirve para archivos que no caben en memoria.

```dart
final lines = file.openRead().transform(utf8.decoder).transform(const LineSplitter());
print(await lines.where((line) => line.contains('m')).toList());
```

**Descomenta la sección `PASO 3`.**

✅ **Verifica**: solo `Momo` y `Emma`.

---

## Paso 4: guardar sin riesgo

Se escribe aparte y al final se cambia el nombre. El archivo anterior existe hasta el último momento.

```dart
await saveSafely(file, '1984\n');
print(await file.readAsLines());
print(await folder.list().length);
```

**Descomenta la sección `PASO 4` y la función `saveSafely`, al final del archivo.**

✅ **Verifica**: `[1984]` y `1`: no quedó ningún `.tmp`.

---

## Paso 5: dejar todo limpio

`recursive: true` borra la carpeta con su contenido. Revisa siempre qué ruta le das.

```dart
await folder.delete(recursive: true);
print(await folder.exists());
```

**Descomenta la sección `PASO 5`.**

✅ **Verifica**: `false`.

---

## ✅ Resultado final

Con los 5 pasos completos, `dart analyze` no muestra errores y `dart run main.dart` imprime:

```text
=== Ejercicio 02: Archivos ===
[Dune, Momo, Emma]
todavía no hay datos
[Momo, Emma]
[1984]
1
false
```
