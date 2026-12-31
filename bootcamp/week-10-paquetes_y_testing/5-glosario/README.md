# Glosario — Semana 10: Paquetes y Testing

Términos técnicos clave introducidos esta semana, ordenados alfabéticamente.

---

**Cobertura** — porcentaje de líneas ejecutadas durante los tests. No mide si se comprobó algo.

**Dependencia** — paquete externo que usa el tuyo. En `dev_dependencies` van las que solo sirven para desarrollar.

**Doble de prueba** — objeto que reemplaza una dependencia real en un test.

**`expect`** — función que compara un valor con el esperado.

**`expectLater`** — como `expect`, pero devuelve un `Future` que se espera. Útil para errores asíncronos y streams.

**`export`** — hace visible desde una biblioteca lo que declara otra.

**Fake** — doble con una implementación sencilla que funciona, como un repositorio en memoria.

**Inyección de dependencias** — recibir lo que se necesita, en general por el constructor, en lugar de crearlo.

**Matcher** — objeto que describe lo que se espera de un valor, como `isEmpty` o `throwsStateError`.

**Mock** — doble sin implementación: se definen sus respuestas y se comprueba qué llamadas recibió.

**`pubspec.lock`** — archivo con las versiones exactas resueltas de todas las dependencias.

**`setUp`** — función que corre antes de cada test.

**TDD** — práctica de escribir el test antes que el código: rojo, verde y ordenar.

**Versión semántica** — número `MAYOR.MENOR.PARCHE` que indica cuánto puede romper un cambio.

---

> 📚 Glosario global del bootcamp: [docs/plan-estudios.md](../../../docs/plan-estudios.md)
