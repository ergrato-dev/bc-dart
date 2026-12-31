# Ejercicio 03 — Igualdad y Copias

> Definirás la igualdad de una clase y verás su efecto en `Set`, `Map` y `copyWith`.

## 🎯 Objetivos

- Distinguir identidad de igualdad por valor
- Sobrescribir `==` y `hashCode` juntos
- Usar objetos propios en un `Set` y como clave de un `Map`
- Modificar un objeto inmutable con `copyWith`

## 📋 Requisitos

- Dart SDK local o Docker configurado
- [1-teoria/](../../1-teoria/) leído completo

## 🚀 Cómo ejecutar

```bash
cd starter
dart run main.dart
```

---

## Paso 1: identidad por defecto

`Shelf` no define `==`.

```dart
final shelfA = Shelf('A1');
final shelfB = Shelf('A1');
print(shelfA == shelfB);
```

**Descomenta la sección `PASO 1` y la clase `Shelf`, al final del archivo.**

✅ **Verifica**: `false`, aunque el código sea el mismo.

---

## Paso 2: igualdad por valor

`Isbn` sí define `==` y `hashCode`.

```dart
final first = Isbn('978-1');
final second = Isbn('978-1');
print(first == second);
print(identical(first, second));
```

**Descomenta la sección `PASO 2` y la clase `Isbn`, al final del archivo.**

✅ **Verifica**: `true` y luego `false`: son iguales, pero no son el mismo objeto.

---

## Paso 3: Set y Map

El `Set` descarta el duplicado y el `Map` encuentra la clave con otro objeto igual.

```dart
final codes = [first, second, Isbn('978-2')];
print(codes.toSet().length);

final copies = {first: 3};
print(copies[Isbn('978-1')]);
```

**Descomenta la sección `PASO 3`.**

✅ **Verifica**: 2 y 3. Comenta `hashCode` en `Isbn` y vuelve a correr: los resultados dejan de ser fiables. Restáuralo.

---

## Paso 4: copyWith

El préstamo original no cambia.

```dart
const loan = Loan('Dune', 15);
final extended = loan.copyWith(days: 30);
print('${loan.title}: ${loan.days}');
print('${extended.title}: ${extended.days}');
```

**Descomenta la sección `PASO 4` y la clase `Loan`, al final del archivo.**

✅ **Verifica**: el original conserva 15 días y la copia tiene 30.

---

## ✅ Resultado final

Con los 4 pasos completos, `dart analyze` no muestra errores y `dart run main.dart` imprime:

```text
=== Ejercicio 03: Igualdad y Copias ===
false
true
false
2
3
Dune: 15
Dune: 30
```
