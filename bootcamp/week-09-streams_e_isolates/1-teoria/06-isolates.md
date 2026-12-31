# Isolates

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Qué es un isolate y qué no comparte
- Cómo mover un cálculo pesado con `Isolate.run`
- Qué datos se pueden enviar
- Cuándo no vale la pena

## 📋 Conceptos Clave

### 1. Paralelismo de verdad

En la semana 8 viste que un cálculo largo detiene el event loop. Un **isolate** es otro hilo de ejecución con su
propia memoria y su propio event loop. Puede usar otro núcleo del procesador.

![Un isolate calcula mientras el principal sigue atendiendo](../0-assets/02-isolate-run.svg)

`Isolate.run` crea uno, ejecuta la función, devuelve el resultado y lo cierra:

```dart
import 'dart:isolate';

int countPrimes(int max) {
  var count = 0;
  for (var n = 2; n <= max; n++) {
    var isPrime = true;
    for (var d = 2; d * d <= n; d++) {
      if (n % d == 0) {
        isPrime = false;
        break;
      }
    }
    if (isPrime) count++;
  }
  return count;
}

Future<void> main() async {
  print(await Isolate.run(() => countPrimes(10000))); // 1229
}
```

Los errores viajan de vuelta: si la función lanza, el `await` lanza.

### 2. La memoria no se comparte

El isolate recibe una **copia**. Lo que cambie allá no se ve aquí:

```dart
import 'dart:isolate';

Future<void> main() async {
  final titles = ['Dune'];
  final length = await Isolate.run(() {
    titles.add('Momo'); // modifica la copia
    return titles.length;
  });
  print(length); // 2
  print(titles); // [Dune]
}
```

Por eso en Dart no hay bloqueos ni condiciones de carrera entre hilos. Comunica datos por parámetros y por el valor
devuelto, nunca por variables compartidas.

### 3. Qué se puede enviar

Se envían números, textos, listas, mapas, records y objetos de tus clases. No se envían recursos ligados al
isolate, como un `ReceivePort` o un socket. El riesgo está en lo que la función captura sin querer:

```dart
import 'dart:isolate';

class Report {
  final port = ReceivePort(); // no se puede enviar
  final numbers = [1, 2, 3];

  Future<int> wrong() => Isolate.run(() => numbers.length); // captura this

  Future<int> right() {
    final data = numbers;
    return _count(data);
  }

  static Future<int> _count(List<int> data) => Isolate.run(() => data.length);
}

Future<void> main() async {
  final report = Report();
  try {
    await report.wrong();
  } on ArgumentError {
    print('no se puede enviar'); // no se puede enviar
  }
  print(await report.right()); // 3
  report.port.close();
}
```

`numbers` es en realidad `this.numbers`, y `this` arrastra el puerto. Usa una función estática o de nivel superior
que reciba solo los datos.

### 4. Cuándo no

Crear el isolate y copiar los datos cuesta. Úsalo para **cálculo** que bloquee de forma perceptible: procesar
imágenes, analizar un JSON de varios megabytes, comprimir.

| Tarea | Herramienta |
|---|---|
| Esperar red o archivos | `async` / `await` |
| Cálculo de pocos milisegundos | código normal |
| Cálculo largo y puntual | `Isolate.run` |
| Muchos cálculos durante toda la vida del programa | `Isolate.spawn` con puertos |

En Flutter, el límite práctico es muy corto: una pantalla a 60 cuadros por segundo dispone de unos 16 ms por
cuadro. `compute`, de Flutter, hace lo mismo que `Isolate.run`.

> ⚠️ En la web los isolates no existen: `dart:isolate` no está disponible al compilar a JavaScript.

## ⚠️ Errores Comunes

- Usar un isolate para esperar una respuesta de red
- Modificar una variable externa desde el isolate y esperar verla cambiada
- Capturar `this` sin darse cuenta
- Crear un isolate por cada elemento de una lista

## 📚 Recursos Adicionales

- [dart.dev — Isolates](https://dart.dev/language/isolates)
- [API — Isolate.run](https://api.dart.dev/dart-isolate/Isolate/run.html)

## ✅ Checklist de Verificación

Antes de continuar, verifica que entiendes:

- [ ] Qué comparte un isolate con el principal
- [ ] Por qué una función puede capturar algo que no se envía
- [ ] Cuándo basta con `async`
