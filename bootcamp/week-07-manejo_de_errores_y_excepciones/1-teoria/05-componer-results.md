# Componer Results

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cómo encadenar pasos que pueden fallar sin anidar `switch`
- Qué diferencia hay entre transformar un valor y encadenar otro paso
- Cómo convertir una excepción en un `Result` en el borde del programa
- Cuándo detenerse en el primer error y cuándo reunirlos todos

## 📋 Conceptos Clave

### 1. El problema: un `switch` dentro de otro

Leer un número, comprobar su rango y calcular una multa son tres pasos, y dos pueden fallar. Con lo visto
hasta ahora, cada paso necesita su propio `switch` dentro del anterior. Dos métodos lo evitan.

### 2. `map` transforma, `then` encadena

```dart
sealed class Result<T> {
  const Result();

  /// Transforma el valor. El cálculo no puede fallar.
  Result<R> map<R>(R Function(T value) transform) => switch (this) {
    Ok(:final value) => Ok(transform(value)),
    Err(:final message) => Err(message),
  };

  /// Encadena otro paso que también puede fallar.
  Result<R> then<R>(Result<R> Function(T value) next) => switch (this) {
    Ok(:final value) => next(value),
    Err(:final message) => Err(message),
  };
}

class Ok<T> extends Result<T> {
  const Ok(this.value);
  final T value;
}

class Err<T> extends Result<T> {
  const Err(this.message);
  final String message;
}

Result<int> parseDays(String raw) => switch (int.tryParse(raw)) {
  final days? => Ok(days),
  null => Err('"$raw" no es un número'),
};

Result<int> checkRange(int days) =>
    days >= 1 && days <= 30 ? Ok(days) : Err('$days está fuera de rango');

String show(Result<int> result) => switch (result) {
  Ok(:final value) => 'Multa: $value',
  Err(:final message) => 'Error: $message',
};

void main() {
  for (final raw in ['3', '99', 'abc']) {
    print(show(parseDays(raw).then(checkRange).map((days) => days * 500)));
  }
  // Multa: 1500
  // Error: 99 está fuera de rango
  // Error: "abc" no es un número
}
```

En cuanto un paso devuelve `Err`, los siguientes no se ejecutan y el error llega intacto al final. El
`switch` queda en un solo lugar.

Elige según lo que devuelve tu función: si devuelve un valor, `map`; si devuelve otro `Result`, `then`. Con
`map` terminarías con un `Result<Result<int>>`.

> 💡 **Comparación con otros lenguajes**: `then` se llama `and_then` en Rust y `flatMap` en Kotlin o Scala.
> Dart no trae un `Result` propio: se escribe en pocas líneas, como aquí.

### 3. De excepción a `Result` en el borde

```dart
({int? value, String? error}) attemptParse(String raw) {
  try {
    return (value: int.parse(raw), error: null);
  } on FormatException catch (e) {
    return (value: null, error: 'Formato inválido: ${e.message}');
  }
}

void main() {
  print(attemptParse('12').value); // 12
  print(attemptParse('x').error != null); // true
}
```

El ejemplo usa un record para ser breve; con `Result` la forma es la misma: `return Ok(...)` dentro del `try`
y `return Err(...)` dentro del `on`.

Captura solo el tipo que esperas. Un `catch (e)` genérico también convertiría en `Err` un bug tuyo, y lo
ocultaría.

### 4. El primer error o todos

- **Detenerse en el primero**: cuando un paso necesita el resultado del anterior. No hay rango que revisar si
  el texto no es un número. Usa `then`
- **Reunirlos todos**: cuando las reglas son independientes. En un formulario conviene mostrar los tres campos
  mal llenados, no uno por intento

```dart
List<String> errorsIn({required String title, required int copies}) => [
  if (title.trim().isEmpty) 'El título está vacío',
  if (copies < 0) 'Las copias no pueden ser negativas',
  if (copies > 100) 'Máximo 100 copias',
];

void main() {
  print(errorsIn(title: '', copies: 200)); // [El título está vacío, Máximo 100 copias]
  print(errorsIn(title: 'Dune', copies: 3)); // []
}
```

Una lista vacía significa que todo es válido.

## ⚠️ Errores Comunes

- Usar `map` con una función que devuelve `Result`
- Convertir en `Err` cualquier excepción con `catch (e)`
- Devolver solo el primer error de un formulario
- Llevar `Result` a funciones que no pueden fallar

## 📚 Recursos Adicionales

- [dart.dev — Patterns](https://dart.dev/language/patterns)
- [docs.flutter.dev — Result pattern](https://docs.flutter.dev/app-architecture/design-patterns/result) —
  muestra el mismo patrón en una app real

## ✅ Checklist de Verificación

Antes de continuar a las prácticas, verifica que entiendes:

- [ ] Cuándo usar `map` y cuándo `then`
- [ ] Qué pasa con los pasos siguientes después de un `Err`
- [ ] Cuándo conviene reunir todos los errores
