# Ejercicio 04 — Traducir Excepciones

> Traducirás un error técnico, conservarás su causa y su rastro, y garantizarás la limpieza con `finally`.

## 🎯 Objetivos

- Traducir una excepción y guardar la causa
- Comprobar una condición en lugar de capturar un `Error`
- Conservar el rastro con `Error.throwWithStackTrace`
- Encapsular la limpieza con `finally`

## 📋 Requisitos

- Dart SDK local o Docker configurado
- [1-teoria/](../../1-teoria/) leído completo

## 🚀 Cómo ejecutar

```bash
cd starter
dart run main.dart
```

---

## Paso 1: traducir con contexto

La excepción nueva dice qué línea falló.

```dart
try {
  copiesFrom('Dune;x');
} on RecordFormatException catch (e) {
  print(e);
  print(e.cause is FormatException);
}
```

**Descomenta la sección `PASO 1` y la clase `RecordFormatException` y la función `copiesFrom`, al final del archivo.**

✅ **Verifica**: el mensaje con la línea y `true`.

---

## Paso 2: comprobar en lugar de capturar

Falta el `;`. `copiesFrom` revisa el número de partes antes de leer.

```dart
try {
  copiesFrom('Dune');
} on RecordFormatException catch (e) {
  print(e.cause);
}
```

**Descomenta la sección `PASO 2`.**

✅ **Verifica**: la causa explica que se esperaban 2 partes. Nunca se produce un `RangeError`.

---

## Paso 3: conservar el rastro

`Error.throwWithStackTrace` lanza la excepción nueva con el rastro de la original.

```dart
try {
  copiesFrom('Dune;x');
} on RecordFormatException catch (_, stackTrace) {
  print(stackTrace.toString().contains('int.parse'));
}
```

**Descomenta la sección `PASO 3`.**

✅ **Verifica**: `true`. En `copiesFrom`, cambia `Error.throwWithStackTrace(...)` por `throw RecordFormatException(line, e);`: ahora es `false`. Restáuralo.

---

## Paso 4: limpiar siempre

`withSession` abre, ejecuta y cierra, falle o no la acción.

```dart
print(withSession(() => copiesFrom('Dune;5')));
try {
  withSession(() => copiesFrom('Dune;x'));
} on RecordFormatException {
  print('No se pudo leer el registro');
}
```

**Descomenta la sección `PASO 4` y la función `withSession`, al final del archivo.**

✅ **Verifica**: `cerrada` aparece las dos veces.

---

## ✅ Resultado final

Con los 4 pasos completos, `dart analyze` no muestra errores y `dart run main.dart` imprime:

```text
=== Ejercicio 04: Traducir Excepciones ===
RecordFormatException: no se pudo leer "Dune;x"
true
se esperaban 2 partes y hay 1
true
abierta
cerrada
5
abierta
cerrada
No se pudo leer el registro
```
