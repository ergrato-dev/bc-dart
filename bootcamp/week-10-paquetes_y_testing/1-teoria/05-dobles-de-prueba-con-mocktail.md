# Dobles de Prueba con mocktail

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cuándo reemplazar una dependencia en un test
- Qué diferencia hay entre un fake y un mock
- Cómo definir respuestas con `when` y comprobar llamadas con `verify`
- Cuándo no usar un mock

## 📋 Conceptos Clave

### 1. Aislar lo que pruebas

Un servicio que envía correos no debe enviarlos en cada test. Si recibe su dependencia como **interfaz**, en el test
le entregas un doble:

```dart
import 'package:test/test.dart';

abstract interface class Mailer {
  Future<void> send(String to, String text);
}

class LoanService {
  LoanService(this._mailer);
  final Mailer _mailer;

  Future<void> remind(String member, int daysLate) async {
    if (daysLate > 0) await _mailer.send(member, '$daysLate días de retraso');
  }
}

/// Fake: una implementación sencilla, escrita a mano.
class FakeMailer implements Mailer {
  final sent = <String>[];

  @override
  Future<void> send(String to, String text) async => sent.add('$to: $text');
}

void main() {
  test('avisa al socio atrasado', () async {
    final mailer = FakeMailer();
    await LoanService(mailer).remind('Ana', 3);
    expect(mailer.sent, ['Ana: 3 días de retraso']);
  });
}
```

No hizo falta ningún paquete.

### 2. El mismo papel con `mocktail`

Un **mock** no tiene implementación: tú defines cada respuesta y después preguntas qué llamadas recibió.

```dart
import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';

abstract interface class BookApi {
  Future<int> copiesOf(String title);
}

class MockBookApi extends Mock implements BookApi {}

Future<String> describe(BookApi api, String title) async {
  if (title.isEmpty) return 'sin título';
  try {
    return '$title: ${await api.copiesOf(title)}';
  } on StateError {
    return '$title: sin datos';
  }
}

void main() {
  late MockBookApi api;
  setUp(() => api = MockBookApi());

  test('muestra las copias', () async {
    when(() => api.copiesOf('Dune')).thenAnswer((_) async => 3);
    expect(await describe(api, 'Dune'), 'Dune: 3');
    verify(() => api.copiesOf('Dune')).called(1);
  });

  test('tolera un fallo de la API', () async {
    when(() => api.copiesOf(any())).thenThrow(StateError('caída'));
    expect(await describe(api, 'Dune'), 'Dune: sin datos');
  });

  test('no consulta sin título', () async {
    await describe(api, '');
    verifyNever(() => api.copiesOf(any()));
  });
}
```

- `thenReturn` para valores; `thenAnswer((_) async => ...)` para `Future` y `Stream`
- `any()` acepta cualquier argumento
- Una llamada sin `when` devuelve `null`, y falla si el tipo no lo admite

Para usar `any()` con un tipo propio, registra antes un valor de ejemplo en `setUpAll`:
`registerFallbackValue(const Book('x'))`.

### 3. Cuál elegir

| Situación | Doble |
|---|---|
| Un repositorio en memoria basta | Fake |
| Quieres comprobar que algo **se llamó**, o que no | Mock |
| Necesitas simular un fallo difícil de provocar | Mock |
| Es una clase de datos (`Book`) | Ninguno: usa la real |

Prefiere el fake si es corto. Un test lleno de `when` y `verify` repite la implementación paso a paso, y se rompe
con cada cambio interno aunque el resultado siga bien.

Si te cuesta reemplazar una dependencia, el problema suele estar en el diseño: la clase la crea por dentro en lugar
de recibirla.

## ⚠️ Errores Comunes

- Usar `thenReturn` con un `Future`: `mocktail` lo rechaza
- Olvidar la función en `when(() => ...)`
- Verificar cada llamada interna
- Crear mocks de clases de datos
- Probar el mock y no tu código

## 📚 Recursos Adicionales

- [pub.dev — mocktail](https://pub.dev/packages/mocktail)
- [docs.flutter.dev — Mock dependencies](https://docs.flutter.dev/cookbook/testing/unit/mocking)

## ✅ Checklist de Verificación

Antes de continuar, verifica que entiendes:

- [ ] Qué diferencia hay entre fake y mock
- [ ] Cuándo usar `thenAnswer`
- [ ] Por qué la dependencia se recibe y no se crea
