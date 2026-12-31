# Ejercicio 04 — Timeout, Reintentos y Caché

> Harás que una consulta lenta o inestable no detenga el programa ni se repita sin necesidad.

## 🎯 Objetivos

- Limitar una espera con `timeout`
- Reintentar un número fijo de veces
- Compartir una misma carga entre varias llamadas

## 📋 Requisitos

- Dart SDK local o Docker configurado
- [1-teoria/](../../1-teoria/) leído completo

## 🚀 Cómo ejecutar

```bash
cd starter
dart run main.dart
```

---

## Paso 1: un límite

El servidor tarda 200 ms y solo esperas 40.

```dart
try {
  await slowCatalog().timeout(const Duration(milliseconds: 40));
} on TimeoutException {
  print('el catálogo no respondió');
}
```

**Descomenta la sección `PASO 1` y el import de `dart:async` y la función `slowCatalog`.**

✅ **Verifica**: el mensaje de que no respondió.

---

## Paso 2: un valor de respaldo

`onTimeout` entrega un valor en lugar de fallar.

```dart
final catalog = await slowCatalog().timeout(
  const Duration(milliseconds: 40),
  onTimeout: () => ['copia local'],
);
print(catalog);
```

**Descomenta la sección `PASO 2`.**

✅ **Verifica**: `[copia local]`. Sube el límite a 400 ms: llega el catálogo real. Restáuralo.

---

## Paso 3: reintentar

`retry` recibe una función para poder llamarla otra vez. Las dos primeras fallan.

```dart
var calls = 0;
final answer = await retry(() async {
  calls++;
  if (calls < 3) throw TimeoutException('intento $calls');
  return 'conectado';
});
print('$answer en $calls intentos');
```

**Descomenta la sección `PASO 3` y la función `retry`, al final del archivo.**

✅ **Verifica**: `conectado en 3 intentos`. Con `calls < 9`, el programa termina con `TimeoutException`. Restáuralo.

---

## Paso 4: compartir la carga

Se guarda el futuro, no el valor: la segunda llamada encuentra la carga en curso.

```dart
var loads = 0;
Future<List<String>>? pending;
Future<List<String>> load() async {
  loads++;
  return slowCatalog();
}

Future<List<String>> cached() => pending ??= load();
await Future.wait([cached(), cached(), cached()]);
print('3 pedidos, $loads carga');
```

**Descomenta la sección `PASO 4`.**

✅ **Verifica**: una sola carga. Cambia `pending ??= load()` por `load()`: son 3. Restáuralo.

---

## ✅ Resultado final

Con los 4 pasos completos, `dart analyze` no muestra errores y `dart run main.dart` imprime:

```text
=== Ejercicio 04: Timeout, Reintentos y Caché ===
el catálogo no respondió
[copia local]
conectado en 3 intentos
3 pedidos, 1 carga
```
