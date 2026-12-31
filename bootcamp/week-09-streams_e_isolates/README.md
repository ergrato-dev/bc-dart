# Semana 09 — Streams e Isolates

> **Fase 3 — Manejo de Errores y Asincronía** | Semana 9 de 12 | ⏱️ 10 horas

Cierre de la Fase 3. Un `Future` trae un valor; un `Stream` trae muchos, cada uno cuando está listo. Aprendes a
recorrerlos, crearlos, transformarlos y dejar de escucharlos a tiempo. Al final, mueves un cálculo pesado a otro
hilo con `Isolate.run`.

## 🎯 Objetivos de aprendizaje

Al finalizar esta semana, el estudiante será capaz de:

- [ ] Recorrer un stream con `await for` y resumirlo en un valor
- [ ] Crear streams con `async*`, `yield` y `yield*`
- [ ] Transformar un stream, de bytes a datos, sin cortarlo por una línea dañada
- [ ] Usar `StreamController` y elegir entre suscripción única y broadcast
- [ ] Cancelar suscripciones y liberar recursos con `finally`
- [ ] Mover un cálculo pesado a un isolate y explicar por qué la memoria no se comparte

## 📚 Requisitos previos

- [Semana 08 — Asincronía: Futures y async/await](../week-08-asincronia_futures_y_async_await/README.md) completada (un `Stream` se entiende como una serie de `Future`)
- Dart SDK local (`dart --version` funcionando) y/o Docker

## 🗂️ Estructura de la semana

| Carpeta           | Contenido                    | Tiempo |
| ----------------- | ---------------------------- | ------ |
| `1-teoria/`       | Material teórico             | 3h     |
| `2-practicas/`    | Ejercicios guiados           | 4h     |
| `3-proyecto/`     | Proyecto integrador          | 3h     |

## 📝 Contenidos

### Teoría

1. [Stream y await for](1-teoria/01-stream-y-await-for.md)
2. [Generadores async*](1-teoria/02-generadores-async.md)
3. [Transformar Streams](1-teoria/03-transformar-streams.md)
4. [StreamController](1-teoria/04-stream-controller.md)
5. [Suscripciones y Cancelación](1-teoria/05-suscripciones-y-cancelacion.md)
6. [Isolates](1-teoria/06-isolates.md)

### Prácticas

1. [Ejercicio 01 — Streams y Generadores](2-practicas/ejercicio-01-streams-y-generadores/README.md)
2. [Ejercicio 02 — Transformar y Tolerar Errores](2-practicas/ejercicio-02-transformar-y-tolerar-errores/README.md)
3. [Ejercicio 03 — StreamController y Cancelación](2-practicas/ejercicio-03-stream-controller-y-cancelacion/README.md)
4. [Ejercicio 04 — Isolates](2-practicas/ejercicio-04-isolates/README.md)

### Proyecto

[Procesador con Progreso por Stream](3-proyecto/README.md) — un procesador que lee bytes, avisa cada
paso a varios oyentes, muestra su avance y calcula puntajes en otro isolate.

## ⏱️ Distribución del tiempo (10 horas)

| Actividad  | Tiempo | Descripción                |
| ---------- | ------ | --------------------------- |
| Teoría     | 3h     | Lectura y ejemplos          |
| Prácticas  | 4h     | Ejercicios guiados          |
| Proyecto   | 3h     | Implementación propia       |

## 📌 Entregables

- [ ] Ejercicios completados (prácticas descomentadas y funcionando)
- [ ] Proyecto adaptado al dominio asignado
- [ ] `dart analyze` sin errores (verificable con Docker)
- [ ] `dart test` en verde
- [ ] Programa ejecutándose por consola con `dart run bin/main.dart`

## 🔗 Navegación

[← Semana 08 — Asincronía: Futures y async/await](../week-08-asincronia_futures_y_async_await/README.md) | [Semana 10 — Paquetes y Testing →](../week-10-paquetes_y_testing/README.md)
