# Ejercicio 02 — Errores Asíncronos

> Capturarás fallos de operaciones asíncronas y verás cuál es el error que se escapa.

## 🎯 Objetivos

- Capturar con `try`/`on` el error de un `Future`
- Reconocer el `return` sin `await` que deja escapar el error
- Convertir un fallo esperado en `Result`

## 📋 Requisitos

- Dart SDK local o Docker configurado
- [1-teoria/](../../1-teoria/) leído completo

## 🚀 Cómo ejecutar

```bash
cd starter
dart run main.dart
```

---

## Paso 1: capturar con await

El error se lanza en el `await`, dentro del `try`.

```dart
try {
  print(await copiesOf('Momo'));
} on NotFoundException catch (e) {
  print(e);
} finally {
  print('consulta cerrada');
}
```

**Descomenta la sección `PASO 1` y la clase `NotFoundException` y la función `copiesOf`, al final del archivo.**

✅ **Verifica**: el mensaje con `Momo` y `consulta cerrada`.

---

## Paso 2: el error que se escapa

`unsafeCopies` tiene un `try`, pero devuelve el futuro sin esperarlo.

```dart
try {
  print(await unsafeCopies('Momo'));
} on NotFoundException {
  print('se escapó del try interno');
}
```

**Descomenta la sección `PASO 2` y la función `unsafeCopies`, al final del archivo.**

✅ **Verifica**: el error se escapa. En `unsafeCopies`, cambia `return copiesOf(title);` por `return await copiesOf(title);`: ahora imprime `0`. Restáuralo.

---

## Paso 3: no esperar, pero atender el fallo

`unawaited` declara que no esperas a propósito; `catchError` evita que el fallo termine el programa.

```dart
unawaited(copiesOf('Emma').then(print).catchError((Object e) => print('aviso: $e')));
await Future<void>.delayed(const Duration(milliseconds: 50));
print('el programa sigue');
```

**Descomenta la sección `PASO 3` y el import de `dart:async`, al inicio del archivo.**

✅ **Verifica**: el aviso y `el programa sigue`.

---

## Paso 4: de excepción a Result

`tryCopies` nunca lanza `NotFoundException`: el `switch` te obliga a mirar los dos casos.

```dart
for (final title in ['Dune', 'Momo']) {
  print(switch (await tryCopies(title)) {
    Ok(:final value) => '$title: $value copias',
    Err(:final message) => message,
  });
}
```

**Descomenta la sección `PASO 4` y las clases `Result`, `Ok` y `Err` y la función `tryCopies`, al final del archivo.**

✅ **Verifica**: una línea con copias y otra con el error.

---

## ✅ Resultado final

Con los 4 pasos completos, `dart analyze` no muestra errores y `dart run main.dart` imprime:

```text
=== Ejercicio 02: Errores Asíncronos ===
No existe "Momo"
consulta cerrada
se escapó del try interno
aviso: No existe "Emma"
el programa sigue
Dune: 3 copias
No existe "Momo"
```
