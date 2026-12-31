# Primeros Tests

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cómo está hecho un test
- Qué matcher usar en cada caso
- Qué casos vale la pena probar
- Cómo leer un test que falla

## 📋 Conceptos Clave

### 1. Preparar, actuar, comprobar

Un test ejecuta tu código con datos conocidos y compara el resultado con el esperado:

```dart
import 'package:test/test.dart';

/// 500 por día de retraso, con un máximo de 5000.
int fineFor(int daysLate) => (daysLate * 500).clamp(0, 5000);

void main() {
  test('cobra 500 por cada día de retraso', () {
    const daysLate = 3; // preparar
    final fine = fineFor(daysLate); // actuar
    expect(fine, 1500); // comprobar
  });
}
```

El nombre describe el **comportamiento**, no la función: al fallar, debe decirte qué se rompió. «`fineFor` funciona»
no ayuda.

### 2. Matchers

El segundo argumento de `expect` es un valor o un *matcher*. Un buen matcher da un buen mensaje de error:

| Quieres comprobar | Escribe |
|---|---|
| Igualdad (también listas y mapas) | `expect(x, [1, 2])` |
| Decimales | `expect(x, closeTo(0.3, 0.001))` |
| Contenido | `contains('Dune')`, `isEmpty`, `hasLength(2)` |
| Tipo y propiedades | `isA<Book>().having((b) => b.title, 'title', 'Dune')` |
| Que lanza | `expect(() => f(), throwsArgumentError)` |

```dart
import 'package:test/test.dart';

void main() {
  test('matchers frecuentes', () {
    expect([1, 2].map((n) => n * 2), [2, 4]);
    expect(0.1 + 0.2, closeTo(0.3, 0.0001));
    expect('Dune (1965)', allOf(startsWith('Dune'), contains('1965')));
    expect(() => int.parse('x'), throwsFormatException);
  });
}
```

Con `throwsFormatException` pasas una **función**. Si escribes `expect(int.parse('x'), ...)`, la excepción ocurre
antes de que `expect` empiece.

### 3. Qué probar

Los errores se esconden en los **límites**. Para una multa con tope en 10 días, prueba 0, 1, 10 y 11. Un caso en el
medio aporta poco.

Agrupa con `group` y genera casos con un bucle:

```dart
import 'package:test/test.dart';

int fineFor(int daysLate) => (daysLate * 500).clamp(0, 5000);

void main() {
  group('fineFor', () {
    const cases = [(-1, 0), (0, 0), (1, 500), (10, 5000), (11, 5000)];
    for (final (daysLate, expected) in cases) {
      test('$daysLate días cuestan $expected', () => expect(fineFor(daysLate), expected));
    }
  });
}
```

Un test por caso: si falla uno, los demás se siguen ejecutando y el nombre dice cuál fue.

### 4. Leer un fallo

```text
Expected: <5000>
  Actual: <5500>
```

*Expected* es lo que escribiste en el test y *Actual* lo que devolvió tu código. Debajo aparece la línea del
`expect`. Antes de tocar nada, decide quién está equivocado: el código o el test.

```bash
dart test                         # todos
dart test test/fine_test.dart     # un archivo
dart test --name '11 días'        # los que contengan ese texto
```

> 💡 Haz fallar cada test a propósito una vez, cambiando el código. Un test que nunca has visto en rojo puede estar
> comprobando nada.

## ⚠️ Errores Comunes

- Nombrar el test con el nombre de la función
- Probar solo el caso feliz
- Ejecutar la función dentro de `expect` cuando esperas que lance
- Comparar decimales con igualdad exacta
- Copiar la fórmula del código en el resultado esperado

## 📚 Recursos Adicionales

- [dart.dev — Testing](https://dart.dev/tools/testing)
- [pub.dev — test](https://pub.dev/packages/test)
- [pub.dev — matcher](https://pub.dev/packages/matcher)

## ✅ Checklist de Verificación

Antes de continuar, verifica que entiendes:

- [ ] Las tres partes de un test
- [ ] Por qué se prueban los límites
- [ ] Qué significan Expected y Actual
