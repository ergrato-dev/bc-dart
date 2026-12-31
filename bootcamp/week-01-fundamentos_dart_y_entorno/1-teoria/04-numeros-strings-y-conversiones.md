# Números, Strings y Conversiones

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Qué división usar: `/`, `~/` o `%`
- Por qué un `double` no es exacto y qué hacer con el dinero
- Las operaciones de `String` que más usarás
- Cómo convertir texto en número sin que el programa se caiga

## 📋 Conceptos Clave

### 1. `int`, `double` y las tres divisiones

```dart
void main() {
  const books = 17;
  const shelves = 5;

  print(books / shelves); // 3.4 — siempre devuelve double
  print(books ~/ shelves); // 3 — división entera
  print(books % shelves); // 2 — resto
}
```

`/` devuelve `double` aunque el resultado sea exacto: `10 / 5` es `2.0`. Por eso
`int half = 10 / 5;` no compila. Si necesitas un entero, usa `~/`.

> 💡 **Comparación con Java y JavaScript**: en Java, `17 / 5` entre enteros da `3`. En JavaScript hay un
> solo tipo numérico. Dart separa las dos operaciones con dos símbolos.

### 2. Un `double` es una aproximación

```dart
void main() {
  print(0.1 + 0.2); // 0.30000000000000004
  print(0.1 + 0.2 == 0.3); // false

  const feeInCents = 1050; // $10.50 guardado como entero
  print((feeInCents / 100).toStringAsFixed(2)); // 10.50
}
```

Los decimales se guardan en binario y muchos no caben exactos. Dos reglas:

- No compares dos `double` calculados con `==`.
- Guarda el dinero como entero en la unidad mínima (centavos) y conviértelo solo al mostrarlo.

`toStringAsFixed(2)` devuelve un `String` redondeado. Sirve para mostrar, no para seguir calculando.

### 3. Trabajar con `String`

```dart
void main() {
  const raw = '  Clean Code  ';
  final title = raw.trim();

  print(title.length); // 10
  print(title.toUpperCase()); // CLEAN CODE
  print(title.contains('Code')); // true
  print(title.replaceAll(' ', '-')); // Clean-Code
  print('7'.padLeft(3, '0')); // 007
  print(raw.length); // 14: el original no cambió
}
```

Un `String` es **inmutable**: cada método devuelve uno nuevo. Llamar a `raw.trim()` sin guardar el
resultado no tiene efecto.

Para texto de varias líneas usa comillas triples, y para no interpretar `\` ni `$`, el prefijo `r`:

```dart
void main() {
  print('''
Biblioteca Central
Horario: 8 a 18''');
  print(r'Ruta: C:\libros\nuevos y $precio'); // se imprime literal
}
```

### 4. De texto a número: `parse` o `tryParse`

```dart
void main() {
  print(int.parse('42') + 1); // 43

  final copies = int.tryParse('tres'); // int?
  print(copies); // null
  print(int.tryParse('tres') ?? 0); // 0
  print(double.tryParse('4.5')); // 4.5
}
```

- `int.parse` lanza `FormatException` si el texto no es un número. Úsalo con datos que controlas.
- `int.tryParse` devuelve `null`. Úsalo con todo lo que venga de fuera: un usuario, un archivo o una API.

Aquí se junta con null safety: el tipo `int?` te obliga a decidir qué hacer cuando el dato no sirve.

## ⚠️ Errores Comunes

- Escribir `int average = total / count;` — `/` devuelve `double`; usa `~/` o declara `double`
- Usar `??` con un valor que esconde el problema: `0` ejemplares no es lo mismo que «dato inválido»
- Llamar a `title.trim()` y seguir usando `title` sin guardar el resultado
- Sumar dinero en `double` y encontrar diferencias de centavos

## 📚 Recursos Adicionales

- [dart.dev — Built-in types](https://dart.dev/language/built-in-types)
- [api.dart.dev — int.tryParse](https://api.dart.dev/dart-core/int/tryParse.html)
- [api.dart.dev — String](https://api.dart.dev/dart-core/String-class.html)

## ✅ Checklist de Verificación

Antes de continuar a las prácticas, verifica que entiendes:

- [ ] Qué devuelve cada una de `/`, `~/` y `%`
- [ ] Por qué el dinero se guarda en enteros
- [ ] Cuándo usar `parse` y cuándo `tryParse`
- [ ] Por qué los métodos de `String` no modifican el original
