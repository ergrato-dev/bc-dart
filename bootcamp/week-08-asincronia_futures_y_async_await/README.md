# Semana 08 — Asincronía: Futures y async/await

> **Fase 3 — Manejo de Errores y Asincronía** | Semana 8 de 12 | ⏱️ 10 horas

Un programa real espera: a un archivo, a una red, a una base de datos. Esta semana aprendes a hacerlo sin
detener el resto, a lanzar varias operaciones a la vez y a responder bien cuando una falla o no contesta.

## 🎯 Objetivos de aprendizaje

Al finalizar esta semana, el estudiante será capaz de:

- [ ] Explicar el orden en que el event loop ejecuta código síncrono, microtareas y eventos
- [ ] Escribir funciones `async` y obtener valores con `await`
- [ ] Capturar errores asíncronos y reconocer el `return` sin `await` que los deja escapar
- [ ] Lanzar operaciones concurrentes con `Future.wait` y conservar los resultados buenos si una falla
- [ ] Limitar una espera con `timeout` y reintentar solo los fallos pasajeros
- [ ] Compartir una misma carga entre varias llamadas guardando su `Future`

## 📚 Requisitos previos

- [Semana 07 — Manejo de Errores y Excepciones](../week-07-manejo_de_errores_y_excepciones/README.md) completada (`Result`, `try`/`on` y `rethrow` se usan toda la semana)
- Dart SDK local (`dart --version` funcionando) y/o Docker

## 🗂️ Estructura de la semana

| Carpeta           | Contenido                    | Tiempo |
| ----------------- | ---------------------------- | ------ |
| `1-teoria/`       | Material teórico             | 3h     |
| `2-practicas/`    | Ejercicios guiados           | 4h     |
| `3-proyecto/`     | Proyecto integrador          | 3h     |

## 📝 Contenidos

### Teoría

1. [El Event Loop y Future](1-teoria/01-event-loop-y-future.md)
2. [async y await](1-teoria/02-async-y-await.md)
3. [Errores Asíncronos](1-teoria/03-errores-asincronos.md)
4. [Concurrencia con Future.wait](1-teoria/04-concurrencia-con-future-wait.md)
5. [Timeout y Reintentos](1-teoria/05-timeout-y-reintentos.md)
6. [Compartir Futuros y Completer](1-teoria/06-compartir-futuros-y-completer.md)

### Prácticas

1. [Ejercicio 01 — Futures y Event Loop](2-practicas/ejercicio-01-futures-y-event-loop/README.md)
2. [Ejercicio 02 — Errores Asíncronos](2-practicas/ejercicio-02-errores-asincronos/README.md)
3. [Ejercicio 03 — Carga Concurrente](2-practicas/ejercicio-03-carga-concurrente/README.md)
4. [Ejercicio 04 — Timeout, Reintentos y Caché](2-practicas/ejercicio-04-timeout-reintentos-y-cache/README.md)

### Proyecto

[Carga Concurrente con Manejo de Fallos](3-proyecto/README.md) — un cargador que consulta varias fuentes a
la vez, tolera las que fallan o tardan y entrega un reporte completo.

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

[← Semana 07 — Manejo de Errores y Excepciones](../week-07-manejo_de_errores_y_excepciones/README.md) | [Semana 09 — Streams e Isolates →](../week-09-streams_e_isolates/README.md)
