# Ejercicio 02 — Transformar y Tolerar Errores

> Convertirás bytes en datos útiles y evitarás que una línea dañada detenga todo.

## 🎯 Objetivos

- Encadenar transformaciones
- Decodificar bytes cortados en cualquier punto
- Tratar los errores sin perder el resto

## 📋 Requisitos

- Dart SDK local o Docker configurado
- [1-teoria/](../../1-teoria/) leído completo

## 🚀 Cómo ejecutar

```bash
cd starter
dart run main.dart
```

---

## Paso 1: de bytes a líneas

El primer trozo termina en medio de la `ñ`. `utf8.decoder` recuerda el byte pendiente.

```dart
print(await lines().toList());
```

**Descomenta la sección `PASO 1` y el import de `dart:convert` y la función `lines`.**

✅ **Verifica**: `Año` se lee completo.

---

## Paso 2: encadenar

Primero se quitan las líneas vacías y después se separa cada una.

```dart
final titles = lines().where((line) => line.isNotEmpty).map((line) => line.split(';').first);
print(await titles.toList());
```

**Descomenta la sección `PASO 2`.**

✅ **Verifica**: solo los títulos, sin la línea vacía.

---

## Paso 3: un error corta el bucle

`copiesOf` falla con `Momo;x`. El `await for` recibe el error y se detiene.

```dart
try {
  await for (final copies in lines().where((line) => line.isNotEmpty).map(copiesOf)) {
    print('copias: $copies');
  }
} on FormatException {
  print('se detuvo');
}
```

**Descomenta la sección `PASO 3` y la función `copiesOf`, al final del archivo.**

✅ **Verifica**: una cantidad y `se detuvo`: `Dune` no se procesó.

---

## Paso 4: tolerar y seguir

`handleError` atiende solo los `FormatException`.

```dart
final valid = lines()
    .where((line) => line.isNotEmpty)
    .map(copiesOf)
    .handleError((Object _) => print('línea omitida'), test: (e) => e is FormatException);
print(await valid.toList());
```

**Descomenta la sección `PASO 4`.**

✅ **Verifica**: `línea omitida` y las dos cantidades válidas.

---

## Paso 5: esperar en cada paso y no repetir

`asyncMap` espera cada consulta y conserva el orden. `distinct` descarta el valor igual al anterior.

```dart
final levels = Stream.fromIterable([1, 2, 2, 9]).asyncMap(levelOf).distinct();
print(await levels.toList());
```

**Descomenta la sección `PASO 5` y la función `levelOf`, al final del archivo.**

✅ **Verifica**: `[bajo, alto]`: tres `bajo` seguidos cuentan como uno.

---

## ✅ Resultado final

Con los 5 pasos completos, `dart analyze` no muestra errores y `dart run main.dart` imprime:

```text
=== Ejercicio 02: Transformar y Tolerar Errores ===
[Año;4, , Momo;x, Dune;3]
[Año, Momo, Dune]
copias: 4
se detuvo
línea omitida
[4, 3]
[bajo, alto]
```
