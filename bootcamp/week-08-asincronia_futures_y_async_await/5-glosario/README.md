# Glosario — Semana 08: Asincronía: Futures y async/await

Términos técnicos clave introducidos esta semana, ordenados alfabéticamente.

---

**`async`** — marca una función que puede usar `await`. Siempre devuelve un `Future`.

**`await`** — suspende la función actual hasta que un `Future` se completa. Entrega su valor o lanza su error.

**`Completer`** — objeto que crea un `Future` y permite completarlo a mano. Útil para envolver una API de callbacks.

**Concurrencia** — varias operaciones en curso durante el mismo periodo, aunque un solo hilo las atienda.

**Event loop** — ciclo que toma tareas pendientes y las ejecuta una por una, cada una completa.

**`Future.wait`** — reúne varios futuros en uno, con los resultados en el orden de la lista.

**`Future<T>`** — valor de tipo `T` que estará disponible después, o un error.

**Idempotente** — operación que deja el mismo resultado si se repite. Requisito para reintentar escrituras.

**Microtarea** — tarea que se ejecuta antes del siguiente evento, como la continuación de un futuro completado.

**`ParallelWaitError`** — error que lanza `.wait` sobre un record cuando falla algún futuro. Trae los valores y los errores.

**`TimeoutException`** — excepción que lanza `timeout` cuando se supera el límite. La operación original sigue corriendo.

**`unawaited`** — función de `dart:async` que declara que un futuro no se espera a propósito. No captura errores.

---

> 📚 Glosario global del bootcamp: [docs/plan-estudios.md](../../../docs/plan-estudios.md)
