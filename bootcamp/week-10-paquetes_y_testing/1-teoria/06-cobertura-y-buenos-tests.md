# Cobertura y Buenos Tests

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cómo medir la cobertura
- Qué dice y qué no dice ese número
- Cómo usar un test para corregir un bug
- Qué hace útil a un conjunto de tests

## 📋 Conceptos Clave

### 1. Medir

La **cobertura** indica qué líneas de `lib/` se ejecutaron durante los tests:

```bash
dart test --coverage-path=coverage/lcov.info
```

El archivo `lcov.info` lista cada archivo con sus líneas. `LF` es el total de líneas medibles y `LH` las que se
ejecutaron. Este comando calcula el porcentaje:

```bash
awk -F: '/^LF/{t+=$2} /^LH/{h+=$2} END{printf "%.1f %%\n", h*100/t}' coverage/lcov.info
```

Las líneas `DA:12,0` señalan que la línea 12 nunca se ejecutó. Hay extensiones de VS Code que las pintan a partir de
ese archivo. La carpeta `coverage/` no se versiona.

Un archivo de `lib/` que ningún test importa **no aparece** en el informe: el porcentaje puede ser alto y dejarlo por
fuera.

### 2. Lo que el número no dice

Estos tests dan 100 % de cobertura y no descubren el error:

```dart
import 'package:test/test.dart';

/// Se puede prestar si quedan copias.
bool canLend(int copies) => copies >= 0; // ✗ bug: debería ser > 0

void main() {
  test('se ejecuta y no comprueba nada', () {
    canLend(3);
  });

  test('comprueba un caso que no delata el error', () => expect(canLend(3), isTrue));
}
```

El límite, `canLend(0)`, es el que lo delata. Usa la cobertura al revés: no para presumir lo cubierto, sino para
encontrar **lo que nadie probó**.

Perseguir el 100 % lleva a escribir tests sin valor. Mejor un objetivo razonable en la lógica, como 90 %, y ninguno en
el código que solo imprime.

### 3. Un bug, un test

![Ciclo para corregir un bug con un test](../0-assets/02-ciclo-bug-test.svg)

1. Escribe un test que reproduzca el bug y míralo **fallar**
2. Corrige el código hasta que pase
3. Corre todos los tests: la corrección no debe romper otra cosa

El primer paso demuestra que entendiste el problema. El test se queda y el bug no vuelve sin que te enteres.

Escribir el test antes que el código nuevo se llama **TDD** y sigue el mismo ciclo: rojo, verde y ordenar.

### 4. Un buen conjunto de tests

- **Rápido**: si tarda minutos, nadie lo corre
- **Independiente**: cada test pasa solo y en cualquier orden
- **Determinista**: mismo código, mismo resultado
- **Claro**: el nombre y el fallo bastan para saber qué pasó
- **Sobre el comportamiento**: puedes reescribir por dentro sin tocar los tests

Y se ejecuta solo en cada cambio. En integración continua bastan estos pasos:

```bash
dart pub get --enforce-lockfile
dart format --output=none --set-exit-if-changed .
dart analyze
dart test
```

## ⚠️ Errores Comunes

- Tomar la cobertura como medida de calidad
- Corregir un bug sin escribir su test
- Escribir el test después y nunca verlo fallar
- Subir `coverage/` al repositorio

## 📚 Recursos Adicionales

- [dart.dev — dart test](https://dart.dev/tools/dart-test)
- [pub.dev — test](https://pub.dev/packages/test)

## ✅ Checklist de Verificación

Antes de continuar, verifica que entiendes:

- [ ] Qué son `LF` y `LH`
- [ ] Por qué el 100 % no garantiza nada
- [ ] Por qué el test se escribe antes de la corrección
