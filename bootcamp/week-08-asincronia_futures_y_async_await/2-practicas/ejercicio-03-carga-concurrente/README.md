# Ejercicio 03 — Carga Concurrente

> Medirás la diferencia entre esperar en fila y esperar a la vez, y evitarás perder datos cuando algo falla.

## 🎯 Objetivos

- Comparar carga secuencial y concurrente
- Combinar tipos distintos con `.wait`
- Conservar los resultados buenos cuando uno falla
- Limitar cuántas operaciones corren juntas

## 📋 Requisitos

- Dart SDK local o Docker configurado
- [1-teoria/](../../1-teoria/) leído completo

## 🚀 Cómo ejecutar

```bash
cd starter
dart run main.dart
```

---

## Paso 1: en fila

Cada vuelta espera a la anterior. Son 3 sedes de 60 ms.

```dart
final watch = Stopwatch()..start();
for (final branch in ['Norte', 'Sur', 'Centro']) {
  await booksIn(branch);
}
print('en fila: ${watch.elapsedMilliseconds >= 180}');
```

**Descomenta la sección `PASO 1` y la función `booksIn`, al final del archivo.**

✅ **Verifica**: `true`: tardó al menos 180 ms.

---

## Paso 2: a la vez

Las tres llamadas empiezan juntas y los resultados conservan el orden de la lista.

```dart
watch.reset();
final counts = await Future.wait(['Norte', 'Sur', 'Centro'].map(booksIn));
print('$counts en menos de 180 ms: ${watch.elapsedMilliseconds < 180}');
```

**Descomenta la sección `PASO 2`.**

✅ **Verifica**: `[5, 3, 6]` y `true`.

---

## Paso 3: tipos distintos

Un record conserva el tipo de cada resultado.

```dart
final (books, manager) = await (booksIn('Norte'), managerOf('Norte')).wait;
print('${manager.toUpperCase()} administra ${books + 1} títulos');
```

**Descomenta la sección `PASO 3` y la función `managerOf`, al final del archivo.**

✅ **Verifica**: usas `toUpperCase()` y `+ 1` sin conversiones.

---

## Paso 4: que un fallo no borre lo demás

Cada operación atiende su propio error. `Future.wait` ya no falla.

```dart
final lines = await Future.wait(['Norte', 'Isla', 'Sur'].map(describe));
lines.forEach(print);
```

**Descomenta la sección `PASO 4` y la función `describe`, al final del archivo.**

✅ **Verifica**: tres líneas, una con el fallo. En `describe`, cambia `on StateError` por `on FormatException`: se pierden las tres. Restáuralo.

---

## Paso 5: por lotes

De dos en dos: cada lote espera a que termine el anterior.

```dart
final branches = ['Norte', 'Sur', 'Centro', 'Norte'];
for (var start = 0; start < branches.length; start += 2) {
  final batch = branches.skip(start).take(2);
  print('lote: ${await Future.wait(batch.map(booksIn))}');
}
```

**Descomenta la sección `PASO 5`.**

✅ **Verifica**: dos lotes de dos resultados.

---

## ✅ Resultado final

Con los 5 pasos completos, `dart analyze` no muestra errores y `dart run main.dart` imprime:

```text
=== Ejercicio 03: Carga Concurrente ===
en fila: true
[5, 3, 6] en menos de 180 ms: true
ANA administra 6 títulos
Norte: 5
Isla: sin conexión
Sur: 3
lote: [5, 3]
lote: [6, 5]
```
