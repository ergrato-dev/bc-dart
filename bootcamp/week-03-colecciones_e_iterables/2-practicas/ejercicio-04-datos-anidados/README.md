# Ejercicio 04 — Datos Anidados

> Leerás, transformarás y aplanarás datos con la forma que suelen tener las respuestas de una API.

## 🎯 Objetivos

- Leer niveles anidados con `?.` y `??`
- Aplanar con `expand`
- Construir una estructura nueva sin tocar la original

## 📋 Requisitos

- Dart SDK local o Docker configurado
- [1-teoria/](../../1-teoria/) leído completo

## 🚀 Cómo ejecutar

```bash
cd starter
dart run main.dart
```

---

## Paso 1: leer con seguridad

El segundo género no existe.

```dart
final library = <String, List<String>>{
  'Ficción': ['Dune', '1984'],
  'Técnico': ['Clean Code'],
};
print(library['Ficción']?.length ?? 0);
print(library['Poesía']?.length ?? 0);
```

**Descomenta la sección `PASO 1`.**

✅ **Verifica**: 2 y 0, sin excepción.

---

## Paso 2: aplanar

`expand` une las listas interiores en una sola.

```dart
final allTitles = library.values.expand((titles) => titles).toList();
print(allTitles);
```

**Descomenta la sección `PASO 2`.**

✅ **Verifica**: una lista de 3 títulos, no una lista de listas.

---

## Paso 3: transformar un Map

`map` sobre un `Map` devuelve otro `Map`, hecho con `MapEntry`.

```dart
final totals = library.map((genre, titles) => MapEntry(genre, titles.length));
print(totals);
```

**Descomenta la sección `PASO 3`.**

✅ **Verifica**: cada género con su cantidad.

---

## Paso 4: elementos null-aware

`?valor` dentro del literal agrega el elemento solo si no es `null`.

```dart
String? subtitle;
final header = ['Catálogo', ?subtitle, 'Biblioteca'];
print(header);
```

**Descomenta la sección `PASO 4`.**

✅ **Verifica**: dos elementos. Asigna un texto a `subtitle` y vuelve a correr: ahora son tres.

---

## Paso 5: copia superficial

El spread copia la lista exterior, no los mapas de dentro.

```dart
final shelf = [
  {'title': 'Dune'},
];
final safeCopy = [
  for (final book in shelf) {...book},
];
safeCopy.first['title'] = 'Cambiado';
print(shelf.first['title']);
```

**Descomenta la sección `PASO 5`.**

✅ **Verifica**: imprime `Dune`: aquí se copió también cada `Map`. Cambia `{...book}` por `book` y compara.

---

## ✅ Resultado final

Con los 5 pasos completos, `dart analyze` no muestra errores y `dart run main.dart` imprime:

```text
=== Ejercicio 04: Datos Anidados ===
2
0
[Dune, 1984, Clean Code]
{Ficción: 2, Técnico: 1}
[Catálogo, Biblioteca]
Dune
```
