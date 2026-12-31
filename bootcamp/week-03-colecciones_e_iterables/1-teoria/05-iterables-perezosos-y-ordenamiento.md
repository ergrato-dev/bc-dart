# Iterables Perezosos y Ordenamiento

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cuándo se ejecuta de verdad un `where` o un `map`
- Cómo ordenar sin modificar la lista original
- Cómo ordenar por más de un criterio
- Las búsquedas `any`, `every` y `firstWhere`

## 📋 Conceptos Clave

### 1. Un `Iterable` perezoso trabaja cuando lo recorres

```dart
void main() {
  final copies = [3, 0, 5];
  final available = copies.where((c) {
    print('reviso $c');
    return c > 0;
  });

  print('todavía nada');
  print(available.length); // aquí recorre: reviso 3, reviso 0, reviso 5, 2
  print(available.length); // y aquí vuelve a recorrer todo
}
```

`where` y `map` guardan la receta, no el resultado. Consecuencias:

- Cada recorrido **repite el trabajo**. Si lo usarás más de una vez, guarda `.toList()`.
- Si la lista de origen cambia, el siguiente recorrido ve el cambio.

### 2. `sort` modifica la lista

```dart
void main() {
  final titles = ['Dune', '1984', 'Clean Code'];

  final sorted = [...titles]..sort(); // copia y ordena la copia
  print(sorted); // [1984, Clean Code, Dune]
  print(titles); // [Dune, 1984, Clean Code]
}
```

`sort()` devuelve `void` y cambia la lista que lo llama. El operador cascada `..` ejecuta el método y
devuelve la lista, así que `[...titles]..sort()` ordena una copia en una línea.

### 3. Ordenar con tu propio criterio

```dart
void main() {
  final books = [
    {'title': 'Dune', 'genre': 'Ficción'},
    {'title': 'Clean Code', 'genre': 'Técnico'},
    {'title': '1984', 'genre': 'Ficción'},
  ];

  books.sort((a, b) {
    final byGenre = (a['genre'] ?? '').compareTo(b['genre'] ?? '');
    if (byGenre != 0) return byGenre;
    return (a['title'] ?? '').compareTo(b['title'] ?? '');
  });

  print(books.map((b) => b['title']).toList()); // [1984, Dune, Clean Code]
}
```

La función recibe dos elementos y devuelve un número: negativo si `a` va antes, positivo si va después y
`0` si empatan. `compareTo` ya lo calcula para `String`, `int` y `DateTime`. Para orden descendente,
intercambia: `b.compareTo(a)`.

> ⚠️ `compareTo` compara códigos de carácter: `'Z'` va antes que `'a'`, y `'Á'` después de `'z'`. Para no
> distinguir mayúsculas, compara `toLowerCase()` de ambos.

### 4. Preguntar sin recorrer a mano

```dart
void main() {
  final copies = [3, 0, 5];

  print(copies.any((c) => c == 0)); // true: al menos uno
  print(copies.every((c) => c >= 0)); // true: todos
  print(copies.firstWhere((c) => c > 9, orElse: () => -1)); // -1: ninguno cumple
  print(copies.take(2).toList()); // [3, 0]
}
```

`any` y `firstWhere` se detienen en cuanto encuentran respuesta. Sin `orElse`, `firstWhere` lanza
`StateError` si nadie cumple.

## ⚠️ Errores Comunes

- Escribir `final sorted = titles.sort();` — `sort` devuelve `void`
- Ordenar una lista `const` — lanza `UnsupportedError`
- Recorrer varias veces un `where` costoso sin `.toList()`
- Olvidar `orElse` en `firstWhere` cuando el elemento puede faltar

## 📚 Recursos Adicionales

- [dart.dev — Iterable collections](https://dart.dev/libraries/collections/iterables)
- [api.dart.dev — List.sort](https://api.dart.dev/dart-core/List/sort.html)

## ✅ Checklist de Verificación

Antes de continuar a las prácticas, verifica que entiendes:

- [ ] Cuándo se ejecuta la función que pasas a `where`
- [ ] Cómo ordenar una copia en una línea
- [ ] Qué debe devolver la función de comparación
