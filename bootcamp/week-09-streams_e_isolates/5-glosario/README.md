# Glosario — Semana 09: Streams e Isolates

Términos técnicos clave introducidos esta semana, ordenados alfabéticamente.

---

**`async*`** — marca una función generadora que devuelve un `Stream`.

**`await for`** — bucle que espera cada valor de un stream y termina con su cierre.

**Broadcast** — stream que admite varios oyentes. No guarda lo que emite cuando nadie escucha.

**`distinct`** — descarta un valor igual al inmediatamente anterior.

**Fuga de memoria** — memoria que no se libera porque algo aún la referencia, como una suscripción sin cancelar.

**Isolate** — hilo de ejecución con memoria y event loop propios.

**`Isolate.run`** — ejecuta una función en un isolate nuevo, devuelve su resultado y lo cierra.

**`Stream<T>`** — secuencia asíncrona de valores `T`, con posibles errores y un cierre.

**`StreamController`** — objeto que emite valores en un stream desde métodos o callbacks.

**`StreamSubscription`** — lo que devuelve `listen`. Permite pausar, reanudar y cancelar.

**Suscripción única** — stream que solo se puede escuchar una vez.

**`sync*`** — marca una función generadora que devuelve un `Iterable`.

**`yield`** — emite un valor desde un generador, que después continúa.

**`yield*`** — emite todos los valores de otro stream o iterable.

---

> 📚 Glosario global del bootcamp: [docs/plan-estudios.md](../../../docs/plan-estudios.md)
