# Ejercicio 03 — Ordenar y Agrupar

> Ordenarás sin dañar los datos originales y agruparás elementos por categoría.

## 🎯 Objetivos

- Ordenar una copia
- Escribir un comparador de dos criterios
- Agrupar y contar con `putIfAbsent` y `update`

## 📋 Requisitos

- Dart SDK local o Docker configurado
- [1-teoria/](../../1-teoria/) leído completo

## 🚀 Cómo ejecutar

```bash
cd starter
dart run main.dart
```

---

## Paso 1: comprobar que where es perezoso

Fíjate en qué momento aparece cada «reviso».

```dart
final stock = [2, 0];
final inStock = stock.where((n) {
  print('reviso $n');
  return n > 0;
});
print('todavía no he revisado');
print(inStock.toList());
```

**Descomenta la sección `PASO 1`.**

✅ **Verifica**: «todavía no he revisado» sale antes que los «reviso».

---

## Paso 2: ordenar una copia

`sort` modifica la lista que lo llama; por eso se ordena una copia.

```dart
final titles = ['Dune', '1984', 'Clean Code'];
final sortedTitles = [...titles]..sort();
print(sortedTitles);
print(titles);
```

**Descomenta la sección `PASO 2`.**

✅ **Verifica**: la segunda línea conserva el orden original.

---

## Paso 3: dos criterios

Primero más copias; si empatan, por título.

```dart
final books = [
  {'title': 'Rayuela', 'copies': '2'},
  {'title': 'Dune', 'copies': '5'},
  {'title': '1984', 'copies': '2'},
];
int copiesOf(Map<String, String> book) => int.tryParse(book['copies'] ?? '') ?? 0;
books.sort((a, b) {
  final byCopies = copiesOf(b).compareTo(copiesOf(a));
  return byCopies != 0 ? byCopies : (a['title'] ?? '').compareTo(b['title'] ?? '');
});
print(books.map((b) => b['title']).toList());
```

**Descomenta la sección `PASO 3`.**

✅ **Verifica**: Dune primero; 1984 y Rayuela empatan en copias y quedan por título.

---

## Paso 4: agrupar y contar

Una clave que no existe se crea al vuelo.

```dart
final loans = [('Ana', 'Dune'), ('Luis', '1984'), ('Ana', 'Rayuela')];
final byReader = <String, List<String>>{};
final counts = <String, int>{};
for (final (reader, title) in loans) {
  byReader.putIfAbsent(reader, () => []).add(title);
  counts.update(reader, (n) => n + 1, ifAbsent: () => 1);
}
print(byReader);
print(counts);
```

**Descomenta la sección `PASO 4`.**

✅ **Verifica**: Ana tiene dos títulos y un conteo de 2.

---

## ✅ Resultado final

Con los 4 pasos completos, `dart analyze` no muestra errores y `dart run main.dart` imprime:

```text
=== Ejercicio 03: Ordenar y Agrupar ===
todavía no he revisado
reviso 2
reviso 0
[2]
[1984, Clean Code, Dune]
[Dune, 1984, Clean Code]
[Dune, 1984, Rayuela]
{Ana: [Dune, Rayuela], Luis: [1984]}
{Ana: 2, Luis: 1}
```
