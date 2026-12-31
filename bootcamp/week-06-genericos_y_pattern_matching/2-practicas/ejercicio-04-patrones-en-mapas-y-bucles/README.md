# Ejercicio 04 — Patrones en Mapas y Bucles

> Validarás mapas con un patrón, clasificarás rangos y recorrerás colecciones desestructurando.

## 🎯 Objetivos

- Validar la forma de un `Map` con `if-case`
- Convertir datos sin tipo en objetos, o en `null`
- Clasificar números con patrones relacionales
- Desestructurar dentro de un `for`

## 📋 Requisitos

- Dart SDK local o Docker configurado
- [1-teoria/](../../1-teoria/) leído completo

## 🚀 Cómo ejecutar

```bash
cd starter
dart run main.dart
```

---

## Paso 1: validar un mapa

El patrón exige las dos claves con su tipo.

```dart
final Map<String, Object?> raw = {'title': 'Dune', 'copies': 5};
if (raw case {'title': String title, 'copies': int copies}) {
  print('$title: $copies');
}
```

**Descomenta la sección `PASO 1`.**

✅ **Verifica**: `Dune: 5`. Cambia `5` por `'5'`: no imprime nada. Restáuralo.

---

## Paso 2: de mapa a objeto

`tryParse` devuelve `null` si la forma o las reglas no se cumplen.

```dart
final records = <Map<String, Object?>>[
  raw,
  {'title': '1984', 'copies': 2},
  {'title': '', 'copies': 1},
  {'title': 'Sin copias'},
];
final books = [for (final record in records) ?Book.tryParse(record)];
print(books.map((book) => book.title).toList());
```

**Descomenta la sección `PASO 2` y la clase `Book`, al final del archivo.**

✅ **Verifica**: solo los dos libros válidos.

---

## Paso 3: patrones relacionales

Las ramas se prueban en orden.

```dart
print([-1, 0, 4, 5].map(stockLevel).toList());
```

**Descomenta la sección `PASO 3` y la función `stockLevel`, al final del archivo.**

✅ **Verifica**: un nivel distinto para cada número.

---

## Paso 4: desestructurar en un for

`indexed` entrega un record con el índice y el elemento.

```dart
for (final (index, Book(:title, :copies)) in books.indexed) {
  print('${index + 1}. $title ($copies)');
}
```

**Descomenta la sección `PASO 4`.**

✅ **Verifica**: la lista numerada. El patrón de objeto va dentro del patrón de record.

---

## Paso 5: intercambiar

Sin `final` ni `var`, el patrón asigna a variables existentes.

```dart
var first = 'Dune';
var second = '1984';
(first, second) = (second, first);
print('$first, $second');
```

**Descomenta la sección `PASO 5`.**

✅ **Verifica**: los títulos en orden inverso.

---

## ✅ Resultado final

Con los 5 pasos completos, `dart analyze` no muestra errores y `dart run main.dart` imprime:

```text
=== Ejercicio 04: Patrones en Mapas y Bucles ===
Dune: 5
[Dune, 1984]
[Inválido, Agotado, Bajo, Normal]
1. Dune (5)
2. 1984 (2)
1984, Dune
```
