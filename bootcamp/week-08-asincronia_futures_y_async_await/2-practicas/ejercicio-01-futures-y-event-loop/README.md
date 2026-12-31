# Ejercicio 01 — Futures y Event Loop

> Verás en qué orden se ejecuta tu código y qué cambia al esperar un `Future`.

## 🎯 Objetivos

- Reconocer un `Future` pendiente
- Predecir el orden de ejecución
- Obtener el valor con `then` y con `await`

## 📋 Requisitos

- Dart SDK local o Docker configurado
- [1-teoria/](../../1-teoria/) leído completo

## 🚀 Cómo ejecutar

```bash
cd starter
dart run main.dart
```

---

## Paso 1: un valor que todavía no está

`fetchTitle` tarda 30 ms. La llamada vuelve de inmediato con un `Future`, no con el título.

```dart
final pending = fetchTitle(1);
print(pending.runtimeType);
print(await pending);
```

**Descomenta la sección `PASO 1` y la función `fetchTitle`, al final del archivo.**

✅ **Verifica**: `Future<String>` y después `Dune`.

---

## Paso 2: predecir el orden

Antes de ejecutar, escribe en qué orden crees que saldrán las tres letras.

```dart
final done = Future(() => print('C: evento'));
print('A: antes');
print('B: después');
await done;
```

**Descomenta la sección `PASO 2`.**

✅ **Verifica**: A, B, C. Aunque el evento se programó primero, espera a que termine el código en curso.

---

## Paso 3: `then` frente a `await`

Los dos obtienen el mismo valor. `await` se lee de arriba hacia abajo.

```dart
await fetchTitle(2).then((title) => print('then: $title'));
final title = await fetchTitle(2);
print('await: $title');
```

**Descomenta la sección `PASO 3`.**

✅ **Verifica**: `then: 1984` y `await: 1984`. El dato es el mismo; cambia la forma de leerlo.

---

## Paso 4: el control vuelve a quien llamó

`report` corre hasta su primer `await`, cede el control y termina después.

```dart
final reporting = report();
print('main sigue');
await reporting;
```

**Descomenta la sección `PASO 4` y la función `report`, al final del archivo.**

✅ **Verifica**: `main sigue` aparece entre `reporte iniciado` y `reporte listo`.

---

## ✅ Resultado final

Con los 4 pasos completos, `dart analyze` no muestra errores y `dart run main.dart` imprime:

```text
=== Ejercicio 01: Futures y Event Loop ===
Future<String>
Dune
A: antes
B: después
C: evento
then: 1984
await: 1984
reporte iniciado
main sigue
reporte listo: Dune
```
