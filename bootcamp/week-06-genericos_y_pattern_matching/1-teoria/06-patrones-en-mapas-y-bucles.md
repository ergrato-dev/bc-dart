# Patrones en Mapas y Bucles

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cómo validar la forma de un `Map` con un solo patrón
- Cómo desestructurar en un `for`
- Cómo usar patrones relacionales para rangos
- Cómo pasar de un dato sin tipo a un objeto confiable

## 📋 Conceptos Clave

### 1. Patrón de mapa: validar y extraer a la vez

```dart
void main() {
  final Map<String, Object?> raw = {'title': 'Dune', 'copies': 5};

  if (raw case {'title': String title, 'copies': int copies}) {
    print('$title: $copies'); // Dune: 5
  } else {
    print('Datos inválidos');
  }
}
```

El patrón exige que existan las dos claves **y** que cada valor tenga su tipo. Si falta una o el tipo no
coincide, no entra. Sin el patrón harían falta dos lecturas, dos `is` y dos conversiones.

Un patrón de mapa ignora las claves que no nombras: `{'title': 'Dune', 'copies': 5, 'extra': 1}` también
coincide.

### 2. De dato sin tipo a objeto

```dart
class Book {
  const Book(this.title, this.copies);

  final String title;
  final int copies;

  static Book? tryParse(Map<String, Object?> raw) => switch (raw) {
    {'title': String title, 'copies': int copies} when title.isNotEmpty && copies >= 0 =>
      Book(title, copies),
    _ => null,
  };
}

void main() {
  print(Book.tryParse({'title': 'Dune', 'copies': 5})?.title); // Dune
  print(Book.tryParse({'title': 'Dune', 'copies': '5'})); // null: copies es String
  print(Book.tryParse({'title': '', 'copies': 5})); // null: no pasa la guarda
}
```

El patrón revisa la **forma** y `when` revisa las **reglas**. Pasado este punto, el resto del programa trabaja
con un `Book` válido. En la semana 11 usarás la misma técnica con JSON.

### 3. Desestructurar en un `for`

```dart
void main() {
  final copies = {'Dune': 5, '1984': 0};
  for (final MapEntry(:key, :value) in copies.entries) {
    print('$key: $value');
  }

  final loans = [('Ana', 3), ('Luis', 1)];
  for (final (name, total) in loans) {
    print('$name tiene $total');
  }

  for (final (index, title) in copies.keys.indexed) {
    print('$index. $title');
  }
}
```

`indexed` entrega un record `(índice, elemento)` por vuelta. Evita llevar un contador a mano.

### 4. Patrones relacionales

```dart
String stockLevel(int copies) => switch (copies) {
  < 0 => 'Inválido',
  0 => 'Agotado',
  >= 1 && <= 4 => 'Bajo',
  _ => 'Normal',
};

void main() {
  print([-1, 0, 4, 5].map(stockLevel).toList()); // [Inválido, Agotado, Bajo, Normal]
}
```

Las ramas se prueban en orden y gana la primera que coincide. Con `int` siempre hace falta `_`: el analizador
no comprueba que los rangos cubran todos los números.

### 5. Intercambiar variables

```dart
void main() {
  var first = 'Dune';
  var second = '1984';
  (first, second) = (second, first);
  print('$first, $second'); // 1984, Dune
}
```

Sin `final` ni `var` delante, el patrón **asigna** a variables que ya existen.

## ⚠️ Errores Comunes

- Escribir `{'title': title}` sin tipo ni `final`: ahí `title` no declara una variable nueva
- Suponer que un patrón de mapa falla si sobran claves
- Poner la rama general antes que la específica: la segunda nunca se alcanza
- Usar `!` y `as` sobre datos externos cuando un patrón ya valida

## 📚 Recursos Adicionales

- [dart.dev — Pattern types](https://dart.dev/language/pattern-types)
- [dart.dev — Patterns: Validating incoming JSON](https://dart.dev/language/patterns#validating-incoming-json)

## ✅ Checklist de Verificación

Antes de continuar a las prácticas, verifica que entiendes:

- [ ] Qué comprueba un patrón de mapa y qué ignora
- [ ] Cómo recorrer `entries` sin escribir `entry.key`
- [ ] Qué parte valida el patrón y qué parte valida `when`
