# Tests Asíncronos y Aislados

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cómo probar un `Future` y sus errores
- Cómo probar un `Stream`
- Para qué sirven `setUp` y `tearDown`
- Cómo evitar tests que fallan a veces

## 📋 Conceptos Clave

### 1. Probar un `Future`

Marca el test `async` y usa `await`. Para los errores, `expectLater` devuelve un futuro que debes esperar:

```dart
import 'package:test/test.dart';

Future<int> copiesOf(String title) async {
  if (title != 'Dune') throw StateError('no existe');
  return 3;
}

void main() {
  test('devuelve las copias', () async {
    expect(await copiesOf('Dune'), 3);
  });

  test('falla si el título no existe', () async {
    await expectLater(copiesOf('Momo'), throwsStateError);
  });
}
```

Sin ese `await`, el resto del test corre antes de la comprobación, y lo que revises después puede encontrar un
estado a medias.

### 2. Probar un `Stream`

Describe la secuencia esperada:

```dart
import 'package:test/test.dart';

Stream<int> countdown(int from) async* {
  for (var n = from; n >= 0; n--) {
    yield n;
  }
}

void main() {
  test('cuenta hasta cero y se cierra', () async {
    await expectLater(countdown(2), emitsInOrder([2, 1, 0, emitsDone]));
  });
}
```

También sirven `emits(valor)`, `emitsThrough(valor)` y `emitsError(matcher)`. Con un stream broadcast, crea la
expectativa **antes** de emitir.

### 3. Cada test empieza de cero

`setUp` corre antes de **cada** test y `tearDown` después, aunque falle:

```dart
import 'dart:async';

import 'package:test/test.dart';

void main() {
  late List<String> shelf;
  late StreamController<String> events;

  setUp(() {
    shelf = ['Dune'];
    events = StreamController<String>.broadcast();
    addTearDown(events.close);
  });

  test('agrega', () => expect(shelf..add('Momo'), hasLength(2)));

  test('no ve lo que hizo el test anterior', () => expect(shelf, ['Dune']));
}
```

`addTearDown` registra la limpieza junto a la creación, y así no se olvida.

Una variable compartida que se crea una sola vez hace que un test dependa de otro. La opción
`--test-randomize-ordering-seed=random` de `dart test` cambia el orden y delata ese problema.

### 4. Tests que fallan a veces

Un test intermitente es peor que ninguno: el equipo aprende a ignorarlo. Las causas habituales:

| Causa | Solución |
|---|---|
| `DateTime.now()` dentro del código | Recibe el reloj: `DateTime Function() now` |
| `Random()` dentro del código | Recibe el `Random` y usa `Random(42)` en el test |
| Esperar un tiempo fijo «suficiente» | Espera el `Future` o el evento real |
| Red o archivos reales | Un doble de prueba (tema 5) o una carpeta temporal |

```dart
import 'package:test/test.dart';

class LoanDesk {
  LoanDesk({DateTime Function()? now}) : _now = now ?? DateTime.now;

  final DateTime Function() _now;

  DateTime dueDate() => _now().add(const Duration(days: 15));
}

void main() {
  test('el préstamo vence a los 15 días', () {
    final desk = LoanDesk(now: () => DateTime.utc(2026, 1, 20));
    expect(desk.dueDate(), DateTime.utc(2026, 2, 4));
  });
}
```

El programa usa el reloj real y el test uno fijo. Recibir lo que necesitas en lugar de crearlo se llama **inyección
de dependencias**, y es la base de la semana 12.

## ⚠️ Errores Comunes

- Olvidar `await` en `expectLater`
- Compartir estado entre tests
- Usar la hora real en una comprobación
- Arreglar un test intermitente con una espera más larga

## 📚 Recursos Adicionales

- [pub.dev — test](https://pub.dev/packages/test)
- [API — biblioteca expect](https://pub.dev/documentation/matcher/latest/expect/)

## ✅ Checklist de Verificación

Antes de continuar, verifica que entiendes:

- [ ] Qué pasa si falta el `await` en `expectLater`
- [ ] Cuándo corre `setUp`
- [ ] Cómo se prueba un código que usa la hora
