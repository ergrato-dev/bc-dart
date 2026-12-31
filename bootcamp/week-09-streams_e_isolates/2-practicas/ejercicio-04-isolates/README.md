# Ejercicio 04 — Isolates

> Moverás un cálculo pesado a otro hilo y comprobarás que el principal sigue atendiendo.

## 🎯 Objetivos

- Ver cómo un cálculo bloquea el event loop
- Usar `Isolate.run`
- Comprobar que la memoria no se comparte

## 📋 Requisitos

- Dart SDK local o Docker configurado
- [1-teoria/](../../1-teoria/) leído completo

## 🚀 Cómo ejecutar

```bash
cd starter
dart run main.dart
```

---

## Paso 1: el cálculo bloquea

Un temporizador debería sonar cada 5 ms. Mientras `busyWork` calcula, no suena ninguna vez.

```dart
var ticks = 0;
final timer = Timer.periodic(const Duration(milliseconds: 5), (_) => ticks++);
busyWork(150);
print('avisos durante el cálculo: $ticks');
```

**Descomenta la sección `PASO 1` y los imports y la función `busyWork`.**

✅ **Verifica**: `0` avisos.

---

## Paso 2: fuera del hilo principal

El mismo trabajo en un isolate. El temporizador sigue sonando.

```dart
ticks = 0;
await Isolate.run(() => busyWork(150));
print('hubo avisos: ${ticks > 0}');
timer.cancel();
```

**Descomenta la sección `PASO 2`.**

✅ **Verifica**: `true`. Si el programa no termina, revisa que hayas descomentado `timer.cancel()`.

---

## Paso 3: la memoria se copia

El isolate modifica su copia. Lo que necesites de vuelta, devuélvelo.

```dart
final titles = ['Dune'];
final remote = await addRemotely(titles);
print('aquí ${titles.length}, allá ${remote.length}');
```

**Descomenta la sección `PASO 3` y la función `addRemotely`, al final del archivo.**

✅ **Verifica**: `aquí 1, allá 2`.

---

## Paso 4: los errores vuelven

Un fallo dentro del isolate se lanza en el `await`.

```dart
try {
  await Isolate.run(() => int.parse('x'));
} on FormatException {
  print('falló en el isolate y se capturó aquí');
}
```

**Descomenta la sección `PASO 4`.**

✅ **Verifica**: el mensaje de captura.

---

## ✅ Resultado final

Con los 4 pasos completos, `dart analyze` no muestra errores y `dart run main.dart` imprime:

```text
=== Ejercicio 04: Isolates ===
avisos durante el cálculo: 0
hubo avisos: true
aquí 1, allá 2
falló en el isolate y se capturó aquí
```
