# Ejercicio 04 — CLI con Comandos

> Construirás un programa de terminal con comandos, ayuda y códigos de salida.

## 🎯 Objetivos

- Leer opciones y banderas
- Crear un comando con `CommandRunner`
- Convertir cada fallo en un código de salida

## 📋 Requisitos

- Dart SDK local o Docker configurado
- [1-teoria/](../../1-teoria/) leído completo

## 🚀 Cómo ejecutar

```bash
cd starter
dart pub get
dart run main.dart
```

El starter ya declara `args: 2.7.0`. Los pasos simulan los argumentos con listas; al final los recibirás de la terminal.

---

## Paso 1: opciones y banderas

Una opción lleva valor; una bandera está o no está; lo demás queda en `rest`.

```dart
final parser = ArgParser()
  ..addOption('days', abbr: 'd', defaultsTo: '15')
  ..addFlag('urgent', negatable: false);
final options = parser.parse(['-d', '7', '--urgent', 'Dune']);
print('${options.rest.first}: ${options.option('days')} días, urgente: ${options.flag('urgent')}');
```

**Descomenta la sección `PASO 1` y los imports.**

✅ **Verifica**: `Dune: 7 días, urgente: true`. Quita `'-d', '7'`: usa 15. Restáuralo.

---

## Paso 2: un comando

Cada comando es una clase con nombre, descripción y `run`, que aquí devuelve el código de salida.

```dart
final runner = CommandRunner<int>('biblioteca', 'Préstamos desde la terminal.')
  ..addCommand(LendCommand());
print('código ${await runner.run(['lend', 'Dune', '--days', '7'])}');
```

**Descomenta la sección `PASO 2` y la clase `LendCommand`, al final del archivo.**

✅ **Verifica**: el préstamo y `código 0`.

---

## Paso 3: uso incorrecto

`usageException` y `args` lanzan `UsageException`. `runSafely` la convierte en 64.

```dart
for (final args in [
  ['lend', 'Dune', '--days', 'x'],
  ['lend'],
  ['prestar'],
]) {
  print('código ${await runSafely(runner, args)}');
}
```

**Descomenta la sección `PASO 3` y la función `runSafely`, al final del archivo.**

✅ **Verifica**: tres mensajes distintos y tres veces `código 64`.

---

## Paso 4: la ayuda ya existe

`args` la arma con tus nombres y descripciones.

```dart
print(runner.usage.contains('lend'));
print(runner.commands['lend']!.usage.contains('--days'));
```

**Descomenta la sección `PASO 4`.**

✅ **Verifica**: `true` dos veces. Agrega `await runner.run(['help', 'lend']);` para verla completa.

---

## ✅ Resultado final

Con los 4 pasos completos, `dart analyze` no muestra errores y `dart run main.dart` imprime:

```text
=== Ejercicio 04: CLI con Comandos ===
Dune: 7 días, urgente: true
Dune por 7 días
código 0
--days debe ser un número positivo.
código 64
Indica un solo título.
código 64
Could not find a command named "prestar".
código 64
true
true
```
