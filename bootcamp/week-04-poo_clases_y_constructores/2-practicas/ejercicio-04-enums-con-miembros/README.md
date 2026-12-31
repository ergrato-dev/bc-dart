# Ejercicio 04 — Enums con Miembros

> Pasarás de un `enum` simple a uno con campos, métodos y conversión segura desde texto.

## 🎯 Objetivos

- Leer `values`, `name` e `index`
- Agregar campos y constructor `const` a un `enum`
- Cubrir todos los casos con `switch`
- Convertir texto externo en un valor del `enum`

## 📋 Requisitos

- Dart SDK local o Docker configurado
- [1-teoria/](../../1-teoria/) leído completo

## 🚀 Cómo ejecutar

```bash
cd starter
dart run main.dart
```

---

## Paso 1: enum simple

Todo `enum` trae `values`, `name` e `index`.

```dart
print(LoanStatus.values.map((status) => status.name).toList());
print(LoanStatus.overdue.index);
```

**Descomenta la sección `PASO 1` y el enum `LoanStatus`, al final del archivo.**

✅ **Verifica**: los tres nombres y el índice 2.

---

## Paso 2: campos y constructor

Cada tipo de socio lleva su etiqueta y sus días de préstamo.

```dart
for (final type in MemberType.values) {
  print('${type.label}: ${type.loanDays} días');
}
```

**Descomenta la sección `PASO 2` y el enum `MemberType`, al final del archivo.**

✅ **Verifica**: una línea por tipo de socio.

---

## Paso 3: switch exhaustivo

`messageFor` no necesita un caso `_`.

```dart
print(messageFor(LoanStatus.active));
print(messageFor(LoanStatus.overdue));
```

**Descomenta la sección `PASO 3` y la función `messageFor`, al final del archivo.**

✅ **Verifica**: `En préstamo` y `Vencido`. Agrega `lost` a `LoanStatus`, corre `dart analyze` y lee el error. Luego quítalo.

---

## Paso 4: de texto a enum

`parse` acepta texto desconocido sin lanzar una excepción.

```dart
print(MemberType.parse('teacher').label);
print(MemberType.parse('desconocido').label);
```

**Descomenta la sección `PASO 4`.**

✅ **Verifica**: `Docente` y `Externo`, el valor por defecto.

---

## ✅ Resultado final

Con los 4 pasos completos, `dart analyze` no muestra errores y `dart run main.dart` imprime:

```text
=== Ejercicio 04: Enums con Miembros ===
[active, returned, overdue]
2
Estudiante: 15 días
Docente: 30 días
Externo: 7 días
En préstamo
Vencido
Docente
Externo
```
