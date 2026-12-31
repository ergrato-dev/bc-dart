# Modelos y JSON

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cómo escribir `fromJson` y `toJson`
- Cómo tratar listas y objetos anidados
- Qué hacer con fechas, enums y campos opcionales
- Cómo comprobar que nada se pierde en el camino

## 📋 Conceptos Clave

### 1. Un constructor que valida

`fromJson` convierte el mapa en un objeto o lanza. `toJson` hace lo contrario, y `jsonEncode` lo llama solo:

```dart
import 'dart:convert';

class Book {
  const Book({required this.title, required this.copies});

  factory Book.fromJson(Map<String, Object?> json) => switch (json) {
    {'title': final String title, 'copies': final int copies} when copies >= 0 => Book(
      title: title,
      copies: copies,
    ),
    _ => throw FormatException('libro inválido', json),
  };

  final String title;
  final int copies;

  Map<String, Object?> toJson() => {'title': title, 'copies': copies};
}

void main() {
  final book = Book.fromJson({'title': 'Dune', 'copies': 3});
  print(jsonEncode(book)); // {"title":"Dune","copies":3}
  print(jsonEncode([book])); // [{"title":"Dune","copies":3}]
}
```

A partir de `fromJson`, el resto del programa trabaja con `Book` y no vuelve a comprobar nada. Se valida **una vez, en
la frontera**.

### 2. Listas y anidados

Una lista llega como `List<dynamic>`. Comprueba cada elemento y di cuál falló:

```dart
import 'dart:convert';

List<String> readTitles(String raw) {
  final Object? data = jsonDecode(raw);
  if (data is! List<Object?>) throw const FormatException('se esperaba una lista');
  return [
    for (final (index, entry) in data.indexed)
      switch (entry) {
        {'title': final String title} => title,
        _ => throw FormatException('elemento $index sin título'),
      },
  ];
}

void main() {
  print(readTitles('[{"title": "Dune"}, {"title": "Momo"}]')); // [Dune, Momo]
  try {
    readTitles('[{"title": "Dune"}, {"name": "Momo"}]');
  } on FormatException catch (e) {
    print(e.message); // elemento 1 sin título
  }
}
```

### 3. Fechas, enums y opcionales

JSON no tiene fechas ni enums: se guardan como texto.

```dart
enum Status { available, loaned }

class Loan {
  const Loan({required this.due, required this.status, this.note});

  factory Loan.fromJson(Map<String, Object?> json) {
    final due = switch (json['due']) {
      final String text => DateTime.tryParse(text),
      _ => null,
    };
    final status = switch (json['status']) {
      final String name => Status.values.asNameMap()[name],
      _ => null,
    };
    final note = json['note'];
    if (due == null) throw const FormatException('"due" no es una fecha');
    if (status == null) throw const FormatException('"status" no es válido');
    if (note is! String?) throw const FormatException('"note" debe ser texto');
    return Loan(due: due, status: status, note: note);
  }

  final DateTime due;
  final Status status;
  final String? note;

  Map<String, Object?> toJson() => {
    'due': due.toUtc().toIso8601String(),
    'status': status.name,
    'note': ?note,
  };
}

void main() {
  final loan = Loan.fromJson({'due': '2026-02-04T00:00:00Z', 'status': 'loaned'});
  print(loan.status); // Status.loaned
  print(loan.toJson()); // {due: 2026-02-04T00:00:00.000Z, status: loaned}
}
```

- Guarda las fechas en UTC y formato ISO 8601. Una hora local sin zona significa otra cosa en otro equipo
- `Status.values.byName(texto)` lanza `ArgumentError`, que es un `Error`. `asNameMap()` devuelve `null`
- `'note': ?note` omite la clave si es nula (semana 3)

### 4. Ida y vuelta

La prueba más útil de un modelo: convertir a JSON y volver debe dar lo mismo. Detecta campos olvidados en `toJson`:

```dart
import 'dart:convert';

void main() {
  const original = {'title': 'Dune', 'copies': 3};
  final copy = jsonDecode(jsonEncode(original)) as Map<String, Object?>;
  print(copy['title'] == original['title'] && copy['copies'] == original['copies']); // true
}
```

> 💡 **Generar el código**: en proyectos con decenas de modelos se usa `json_serializable`, que escribe estos métodos
> por ti. Aprende primero a escribirlos: tendrás que entender lo que genera, y la validación de reglas sigue siendo tuya.

## ⚠️ Errores Comunes

- Guardar fechas en hora local
- Usar `byName` con datos externos
- Olvidar un campo nuevo en `toJson`
- Repetir validaciones por todo el programa
- Decir solo «lista inválida» sin el índice

## 📚 Recursos Adicionales

- [dart.dev — Using JSON](https://dart.dev/libraries/serialization/json)
- [API — DateTime.toIso8601String](https://api.dart.dev/dart-core/DateTime/toIso8601String.html)
- [pub.dev — json_serializable](https://pub.dev/packages/json_serializable)

## ✅ Checklist de Verificación

Antes de continuar, verifica que entiendes:

- [ ] Dónde se valida un dato externo
- [ ] Cómo se guarda un enum y cómo se lee sin riesgo
- [ ] Qué detecta una prueba de ida y vuelta
