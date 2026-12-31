# Ejercicio 03 — Modificadores de Clase

> Implementarás un contrato, heredarás de una clase `base` y usarás una clase `final`, todas declaradas en `library_api.dart`.

## 🎯 Objetivos

- Implementar una `abstract interface class`
- Heredar de una `base class` y marcar bien la subclase
- Usar una `final class` sin derivar de ella
- Leer los errores que produce cada restricción

## 📋 Requisitos

- Dart SDK local o Docker configurado
- [1-teoria/](../../1-teoria/) leído completo

## 🚀 Cómo ejecutar

```bash
cd starter
dart run main.dart
```

---

## Paso 1: implementar un contrato

`Notifier` es una `abstract interface class`: solo admite `implements`.

```dart
final Notifier notifier = ConsoleNotifier();
notifier.send('Tu libro vence mañana');
```

**Descomenta la sección `PASO 1` y la clase `ConsoleNotifier`, al final del archivo.**

✅ **Verifica**: el aviso. Cambia `implements` por `extends`, corre `dart analyze`, lee el error y restáuralo.

---

## Paso 2: heredar de una clase base

`TeacherPolicy` cambia los días y hereda la regla `allows`.

```dart
print(LoanPolicy().allows(20));
print(TeacherPolicy().allows(20));
```

**Descomenta la sección `PASO 2` y la clase `TeacherPolicy`, al final del archivo.**

✅ **Verifica**: `false` y `true`. Quita `final` de `TeacherPolicy` y lee qué exige el analizador. Restáuralo.

---

## Paso 3: usar una clase final

`Receipt` no admite subclases. Para agregarle algo, guárdala dentro de otra clase.

```dart
final signed = SignedReceipt(Receipt('Dune', 15), 'Ana');
print(signed.line);
```

**Descomenta la sección `PASO 3` y la clase `SignedReceipt`, al final del archivo.**

✅ **Verifica**: el recibo con la firma. Intenta `class X extends Receipt` y lee el error.

---

## Paso 4: depender del contrato

`remindAll` no sabe qué clase concreta recibe.

```dart
remindAll(notifier, ['Dune', '1984']);
```

**Descomenta la sección `PASO 4` y la función `remindAll`, al final del archivo.**

✅ **Verifica**: un aviso por cada título.

---

## ✅ Resultado final

Con los 4 pasos completos, `dart analyze` no muestra errores y `dart run main.dart` imprime:

```text
=== Ejercicio 03: Modificadores de Clase ===
Muestra — 7 días
Aviso: Tu libro vence mañana
false
true
Dune — 15 días (firma: Ana)
Aviso: Devuelve Dune
Aviso: Devuelve 1984
```
