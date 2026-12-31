# Datos Anidados y Agrupación

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cómo leer listas dentro de mapas sin errores de `null`
- Cómo agrupar elementos por una clave
- Cómo contar por categoría con `update`
- Cómo entregar una colección que nadie pueda modificar

## 📋 Conceptos Clave

### 1. Colecciones dentro de colecciones

```dart
void main() {
  final booksByGenre = <String, List<String>>{
    'Ficción': ['Dune', '1984'],
    'Técnico': ['Clean Code'],
  };

  print(booksByGenre['Ficción']?.first); // Dune
  print(booksByGenre['Poesía']?.first); // null: no existe el género
  print(booksByGenre['Poesía'] ?? <String>[]); // []
}
```

Buscar en un `Map` siempre puede dar `null`. Con datos anidados, resuelve ese `null` en cada nivel con
`?.` o `??`.

### 2. Agrupar con `putIfAbsent`

```dart
void main() {
  final books = [
    {'title': 'Dune', 'genre': 'Ficción'},
    {'title': 'Clean Code', 'genre': 'Técnico'},
    {'title': '1984', 'genre': 'Ficción'},
  ];

  final byGenre = <String, List<String>>{};
  for (final book in books) {
    final genre = book['genre'] ?? 'Sin género';
    byGenre.putIfAbsent(genre, () => []).add(book['title'] ?? '');
  }

  print(byGenre); // {Ficción: [Dune, 1984], Técnico: [Clean Code]}
}
```

`putIfAbsent` devuelve la lista de esa clave. Si no existe, la crea con la función que recibe. Así te
ahorras el `if (!byGenre.containsKey(genre))`.

### 3. Contar con `update`

```dart
void main() {
  final genres = ['Ficción', 'Técnico', 'Ficción'];

  final counts = <String, int>{};
  for (final genre in genres) {
    counts.update(genre, (n) => n + 1, ifAbsent: () => 1);
  }

  print(counts); // {Ficción: 2, Técnico: 1}
}
```

Sin `ifAbsent`, `update` lanza un error cuando la clave no existe.

### 4. Aplanar con `expand`

```dart
void main() {
  final booksByGenre = <String, List<String>>{
    'Ficción': ['Dune', '1984'],
    'Técnico': ['Clean Code'],
  };

  final all = booksByGenre.values.expand((titles) => titles).toList();
  print(all); // [Dune, 1984, Clean Code]
}
```

`map` devolvería una lista de listas. `expand` las une en una sola.

### 5. Copiar no siempre separa

```dart
void main() {
  final original = [
    {'title': 'Dune'},
  ];
  final copy = [...original];

  copy.add({'title': '1984'});
  print(original.length); // 1: la lista exterior es otra

  copy.first['title'] = 'Cambiado';
  print(original.first['title']); // Cambiado: el Map interior es el mismo
}
```

El spread hace una copia **superficial**: la lista es nueva, sus elementos son los mismos objetos. Para
entregar una lista que nadie pueda alterar, usa `List.unmodifiable(original)`; tampoco protege los mapas
interiores.

## ⚠️ Errores Comunes

- Usar `!` para leer un nivel intermedio: `data['x']!['y']` falla al primer dato ausente
- Creer que `[...lista]` copia también los mapas de dentro
- Llamar a `update` sin `ifAbsent` en un contador
- Usar `map` donde hacía falta `expand` y terminar con `List<List<...>>`

## 📚 Recursos Adicionales

- [api.dart.dev — Map](https://api.dart.dev/dart-core/Map-class.html)
- [api.dart.dev — Iterable.expand](https://api.dart.dev/dart-core/Iterable/expand.html)

## ✅ Checklist de Verificación

Antes de continuar a las prácticas, verifica que entiendes:

- [ ] Qué devuelve `putIfAbsent` y cuándo ejecuta su función
- [ ] Qué diferencia hay entre `map` y `expand`
- [ ] Qué comparte una copia superficial con su original
