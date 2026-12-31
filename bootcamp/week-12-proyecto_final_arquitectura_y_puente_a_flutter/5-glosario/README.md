# Glosario — Semana 12: Proyecto Final: Arquitectura y Puente a Flutter

Términos técnicos clave introducidos esta semana, ordenados alfabéticamente.

---

**Capa** — grupo de archivos con una misma responsabilidad y reglas sobre qué puede importar.

**Caso de uso** — clase con una sola acción del negocio, como `CreateItem`. Se invoca con `call()`.

**Composición (*composition root*)** — único lugar donde se crean las piezas concretas y se conectan. Aquí es `bin/main.dart`.

**Contrato** — interfaz que dice qué se necesita sin decir cómo se cumple.

**`Cubit`** — clase del paquete `bloc` que guarda un estado y avisa sus cambios. `StateHolder` es su versión mínima.

**Dominio** — reglas y conceptos del negocio, independientes de la tecnología.

**Entidad** — objeto del dominio, como `Item`. No sabe cómo se guarda ni cómo se muestra.

**Estado** — todo lo que una pantalla necesita para dibujarse en un momento dado.

**Fuente de datos (*data source*)** — clase que habla con un archivo, una API o una base de datos.

**Inyección por constructor** — recibir las dependencias como parámetros del constructor.

**Modelo (DTO)** — forma que toman los datos al entrar o salir del programa. Se convierte en entidad.

**Regla de dependencia** — los imports apuntan hacia el dominio, nunca desde él hacia afuera.

**Repositorio** — intermediario entre el dominio y las fuentes de datos.

---

> 📚 Glosario global del bootcamp: [docs/plan-estudios.md](../../../docs/plan-estudios.md)
