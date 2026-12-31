# El Event Loop y Future

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Qué es un `Future` y qué estados tiene
- Por qué Dart atiende muchas esperas con un solo hilo
- En qué orden se ejecuta el código síncrono, las microtareas y los eventos
- Por qué un cálculo largo detiene todo lo demás

## 📋 Conceptos Clave

### 1. Un valor que todavía no está

Leer un archivo o consultar una API tarda. En lugar de detener el programa, Dart devuelve de inmediato un
`Future<T>`: la promesa de un valor `T` que llegará después. Está en uno de tres estados:

- **Pendiente**: la operación sigue en curso
- **Completado con valor**: ya hay un `T`
- **Completado con error**: la operación falló

Un `Future` se completa una sola vez y nunca cambia después.

### 2. Un hilo y una fila de tareas

![Event loop: código síncrono, microtareas y eventos](../0-assets/01-event-loop.svg)

Tu código corre en un solo hilo. El **event loop** toma una tarea, la ejecuta completa y pasa a la siguiente:

1. Primero termina el código síncrono que está en curso
2. Después vacía la cola de **microtareas**: las continuaciones de futuros ya completados
3. Después toma **un** evento (temporizador, archivo, red) y vuelve al paso 2

```dart
import 'dart:async';

void main() {
  print('1. inicio');
  Future(() => print('4. evento'));
  scheduleMicrotask(() => print('3. microtarea'));
  print('2. fin de main');
}
// 1. inicio
// 2. fin de main
// 3. microtarea
// 4. evento
```

El evento se programó primero y aun así sale de último: ninguna tarea en espera interrumpe el código en curso.
`scheduleMicrotask` sirve aquí para ver el orden; en tu código casi nunca la necesitas.

### 3. Crear futuros

```dart
Future<String> fetchTitle() => Future.delayed(const Duration(milliseconds: 50), () => 'Dune');

void main() {
  final ready = Future.value('ya disponible');
  final later = fetchTitle();

  print(later.runtimeType); // Future<String>
  ready.then(print); // ya disponible
  later.then((title) => print('Llegó: $title')); // Llegó: Dune
  print('main terminó'); // sale antes que los dos anteriores
}
```

`Future.delayed` simula una operación lenta. Lo usarás toda la semana en lugar de una red real.

`then` registra qué hacer cuando llegue el valor. El programa no termina mientras queden eventos pendientes,
aunque `main` haya terminado.

### 4. Asíncrono no significa paralelo

Esperar no ocupa el hilo; calcular sí. Mientras un bucle largo trabaja, ningún temporizador ni respuesta de red
se atiende:

```dart
void main() {
  final watch = Stopwatch()..start();
  Future.delayed(const Duration(milliseconds: 10), () {
    print(watch.elapsedMilliseconds >= 200); // true: pidió 10 ms y esperó más de 200
  });

  while (watch.elapsedMilliseconds < 200) {} // cálculo largo
  print('cálculo terminado');
}
```

En una app con interfaz, eso es una pantalla congelada. La solución para cálculos pesados son los *isolates*, en
la semana 9.

> 💡 **Comparación con otros lenguajes**: es el mismo modelo de JavaScript, donde `Future` se llama `Promise`.
> En Java o C# lo habitual es repartir el trabajo entre varios hilos que comparten memoria.

## ⚠️ Errores Comunes

- Creer que `async` mueve un cálculo a otro hilo
- Suponer que un `Future.delayed` de 10 ms se ejecuta exactamente a los 10 ms: ese es el mínimo
- Usar el resultado de una función asíncrona como si ya fuera el valor

## 📚 Recursos Adicionales

- [dart.dev — Concurrency in Dart](https://dart.dev/language/concurrency)
- [API — Future](https://api.dart.dev/dart-async/Future-class.html)

## ✅ Checklist de Verificación

Antes de continuar, verifica que entiendes:

- [ ] Los tres estados de un `Future`
- [ ] El orden entre código síncrono, microtareas y eventos
- [ ] Por qué un bucle largo retrasa los temporizadores
