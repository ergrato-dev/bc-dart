# Ejercicio 03 — StreamController y Cancelación

> Construirás un emisor de avisos con varios oyentes y lo cerrarás sin dejar nada abierto.

## 🎯 Objetivos

- Exponer solo el stream de un controlador
- Reconocer los avisos perdidos en un broadcast
- Cancelar una suscripción
- Limpiar en el `finally` de un generador

## 📋 Requisitos

- Dart SDK local o Docker configurado
- [1-teoria/](../../1-teoria/) leído completo

## 🚀 Cómo ejecutar

```bash
cd starter
dart run main.dart
```

---

## Paso 1: emitir con validación

La única forma de emitir es `lend`. El controlador queda privado.

```dart
final desk = LoanDesk();
final history = desk.loans.toList();
desk.lend('Dune');
desk.lend('Momo');
await desk.close();
print(await history);
```

**Descomenta la sección `PASO 1` y el import de `dart:async` y la clase `LoanDesk`.**

✅ **Verifica**: `[Dune, Momo]`. Borra `await desk.close();`: el programa termina sin imprimir esa línea ni las siguientes, porque nadie completará `history`. Restáuralo.

---

## Paso 2: escuchar tarde

Un broadcast no guarda lo que emitió sin oyentes.

```dart
final late = LoanDesk()..lend('perdido');
final heard = late.loans.toList();
late.lend('escuchado');
await late.close();
print(await heard);
```

**Descomenta la sección `PASO 2`.**

✅ **Verifica**: solo `[escuchado]`.

---

## Paso 3: dos oyentes y una cancelación

El segundo oyente se retira después del primer aviso.

```dart
final shared = LoanDesk();
final screen = shared.loans.listen((title) => print('pantalla: $title'));
final printer = shared.loans.listen((title) => print('recibo: $title'));
shared.lend('Emma');
await Future<void>.delayed(Duration.zero);
await printer.cancel();
shared.lend('1984');
await Future<void>.delayed(Duration.zero);
await screen.cancel();
await shared.close();
```

**Descomenta la sección `PASO 3`.**

✅ **Verifica**: `Emma` llega a los dos y `1984` solo a la pantalla.

---

## Paso 4: limpiar al cancelar

`break` cancela el stream y el generador ejecuta su `finally`.

```dart
await for (final page in pages()) {
  print(page);
  if (page == 2) break;
}
```

**Descomenta la sección `PASO 4` y la función `pages`, al final del archivo.**

✅ **Verifica**: `archivo cerrado` aparece aunque quedaban páginas.

---

## ✅ Resultado final

Con los 4 pasos completos, `dart analyze` no muestra errores y `dart run main.dart` imprime:

```text
=== Ejercicio 03: StreamController y Cancelación ===
[Dune, Momo]
[escuchado]
pantalla: Emma
recibo: Emma
pantalla: 1984
1
2
archivo cerrado
```
