# Ejercicio 01 — Streams y Generadores

> Recorrerás un stream valor por valor y crearás los tuyos con `async*`.

## 🎯 Objetivos

- Recorrer un stream con `await for`
- Crear streams con `yield` y `yield*`
- Comprobar que un generador es perezoso

## 📋 Requisitos

- Dart SDK local o Docker configurado
- [1-teoria/](../../1-teoria/) leído completo

## 🚀 Cómo ejecutar

```bash
cd starter
dart run main.dart
```

---

## Paso 1: recorrer

`arrivals` emite un título cada 10 ms. El bucle termina cuando el stream se cierra.

```dart
await for (final title in arrivals(['Dune', 'Momo'])) {
  print('llegó $title');
}
print('no hay más');
```

**Descomenta la sección `PASO 1` y la función `arrivals`, al final del archivo.**

✅ **Verifica**: dos llegadas y `no hay más`.

---

## Paso 2: resumir en un valor

Los métodos que dan un resultado devuelven un `Future`. Se llama a `arrivals` cada vez: un stream normal se escucha una sola vez.

```dart
print(await arrivals(['Dune', 'Momo', 'Emma']).length);
print(await arrivals(['Dune', 'Momo', 'Emma']).join(' | '));
```

**Descomenta la sección `PASO 2`.**

✅ **Verifica**: `3` y los títulos unidos.

---

## Paso 3: es perezoso

El generador no tiene fin. `take` cancela cuando ya tiene suficiente.

```dart
final codes = codeGenerator();
print('sin empezar');
print(await codes.take(2).toList());
```

**Descomenta la sección `PASO 3` y la función `codeGenerator`, al final del archivo.**

✅ **Verifica**: `sin empezar` aparece antes que `creando B-1`. Nunca se crea `B-3`.

---

## Paso 4: delegar con yield*

`allBranches` emite lo que emite cada sede, sin otro bucle.

```dart
print(await allBranches().toList());
```

**Descomenta la sección `PASO 4` y la función `allBranches`, al final del archivo.**

✅ **Verifica**: una sola lista. Quita el `*` del primer `yield*`: el analizador lo rechaza, porque emitirías un stream y no un texto. Restáuralo.

---

## ✅ Resultado final

Con los 4 pasos completos, `dart analyze` no muestra errores y `dart run main.dart` imprime:

```text
=== Ejercicio 01: Streams y Generadores ===
llegó Dune
llegó Momo
no hay más
3
Dune | Momo | Emma
sin empezar
creando B-1
creando B-2
[B-1, B-2]
[Norte: Dune, Sur: Momo, Sur: Emma]
```
