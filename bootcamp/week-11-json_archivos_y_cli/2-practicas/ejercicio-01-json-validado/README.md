# Ejercicio 01 — JSON Validado

> Convertirás texto en objetos de Dart sin confiar en lo que llega.

## 🎯 Objetivos

- Decodificar JSON y reconocer sus tipos
- Validar con un patrón de mapa
- Informar qué registro y qué campo fallaron

## 📋 Requisitos

- Dart SDK local o Docker configurado
- [1-teoria/](../../1-teoria/) leído completo

## 🚀 Cómo ejecutar

```bash
cd starter
dart run main.dart
```

---

## Paso 1: de texto a mapa

`Object?` te obliga a comprobar el tipo antes de usar el dato.

```dart
final Object? data = jsonDecode('{"title": "Dune", "copies": 3}');
if (data is Map<String, Object?>) print('${data['title']} tiene ${data.length} campos');
```

**Descomenta la sección `PASO 1` y el import de `dart:convert`.**

✅ **Verifica**: `Dune tiene 2 campos`.

---

## Paso 2: un modelo que valida

`Book.fromJson` acepta solo la forma correcta. Lo demás es `FormatException`.

```dart
final book = Book.fromJson({'title': 'Dune', 'copies': 3});
print(jsonEncode(book));
```

**Descomenta la sección `PASO 2` y la clase `Book`, al final del archivo.**

✅ **Verifica**: el JSON del libro. `jsonEncode` llamó a `toJson` por ti.

---

## Paso 3: datos que no sirven

Texto roto, tipo equivocado y valor imposible: el mismo `on` atiende los tres.

```dart
for (final raw in ['{roto', '{"title": 5, "copies": 3}', '{"title": "Dune", "copies": -1}']) {
  try {
    Book.fromJson(jsonDecode(raw) as Map<String, Object?>);
  } on FormatException catch (e) {
    print('rechazado: ${e.message.split('\n').first}');
  }
}
```

**Descomenta la sección `PASO 3`.**

✅ **Verifica**: tres rechazos. Quita `when copies >= 0` de `Book.fromJson`: el tercero pasa. Restáuralo.

---

## Paso 4: decir cuál falló

En una lista, el índice permite encontrar el registro dañado.

```dart
print(readBooks('[{"title": "Dune", "copies": 3}]').length);
try {
  readBooks('[{"title": "Dune", "copies": 3}, {"title": "Momo"}]');
} on FormatException catch (e) {
  print(e.message);
}
```

**Descomenta la sección `PASO 4` y la función `readBooks`, al final del archivo.**

✅ **Verifica**: `1` y el mensaje con el registro 1.

---

## Paso 5: ida y vuelta

Convertir a JSON y volver debe dar los mismos datos.

```dart
final copy = Book.fromJson(jsonDecode(jsonEncode(book)) as Map<String, Object?>);
print(copy.title == book.title && copy.copies == book.copies);
```

**Descomenta la sección `PASO 5`.**

✅ **Verifica**: `true`. Borra `copies` de `toJson`: la lectura falla. Restáuralo.

---

## ✅ Resultado final

Con los 5 pasos completos, `dart analyze` no muestra errores y `dart run main.dart` imprime:

```text
=== Ejercicio 01: JSON Validado ===
Dune tiene 2 campos
{"title":"Dune","copies":3}
rechazado: Unexpected character
rechazado: libro inválido: {title: 5, copies: 3}
rechazado: libro inválido: {title: Dune, copies: -1}
1
registro 1: falta "copies"
true
```
