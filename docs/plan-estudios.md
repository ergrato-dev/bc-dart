# 🗓️ Plan de Estudios — Bootcamp Dart Zero to Hero

12 semanas · 120 horas · 10 h/semana (3 h teoría, 4 h prácticas, 3 h proyecto) · Evaluación 30/40/30 por semana (mínimo 70% c/u)

## Tabla de fases

| Fase | Semanas | Horas | Temas principales |
|---|---|---|---|
| 1. Fundamentos del Lenguaje | 1-2 | 20h | Entorno/tooling, variables, null safety, control de flujo, funciones |
| 2. POO y Tipos Avanzados | 3-6 | 40h | Colecciones/iterables, clases, herencia/mixins/extensiones, genéricos, records, pattern matching, sealed classes |
| 3. Manejo de Errores y Asincronía | 7-9 | 30h | Excepciones, patrón Result, Future/async/await, Streams, isolates |
| 4. Herramientas y Proyecto Final | 10-12 | 30h | Testing, paquetes/pub, JSON, CLI apps, proyecto puente a bc-flutter |
| **Total** | **12** | **120h** | |

## Temario semana a semana

| # | Carpeta | Tema | Conceptos clave |
|---|---|---|---|
| 01 | `week-01-fundamentos_dart_y_entorno` | Fundamentos de Dart y Entorno | SDK/tooling (`dart run/format/analyze/doc`), `var/final/const`, tipos, números y conversiones, lectura de diagnósticos, null safety (`?`,`??`,`??=`,`!`,`late`) |
| 02 | `week-02-control_de_flujo_y_funciones` | Control de Flujo y Funciones | if/switch (statement + expression), loops, funciones (posicionales/nombrados/opcionales), closures, arrow functions, bibliotecas e `import`, documentación `///` |
| 03 | `week-03-colecciones_e_iterables` | Colecciones e Iterables | `List/Set/Map`, collection-if/for, spread, elementos null-aware, funcionales (`map/where/fold/reduce`), ordenamiento, agrupación y datos anidados |
| 04 | `week-04-poo_clases_y_constructores` | POO: Clases y Constructores | Clases, constructores (nombrados/const/factory), getters/setters, miembros estáticos, igualdad (`==`/`hashCode`), `copyWith`, enums con miembros |
| 05 | `week-05-herencia_mixins_y_extensiones` | Herencia, Mixins y Extensiones | Herencia, clases abstractas, `implements`, mixins, extension methods/types, modificadores de clase (`interface`/`base`/`final`) |
| 06 | `week-06-genericos_y_pattern_matching` | Genéricos y Pattern Matching | Genéricos, records, pattern matching (`switch` + destructuring, mapas y bucles), sealed classes, dot shorthands |
| 07 | `week-07-manejo_de_errores_y_excepciones` | Manejo de Errores y Excepciones | try/catch/finally, excepciones custom, traducción con causa y stack trace, patrón Result y su composición, `assert` |
| 08 | `week-08-asincronia_futures_y_async_await` | Asincronía: Futures y async/await | `Future`, `async`/`await`, event loop, errores asíncronos, `Future.wait`, timeout |
| 09 | `week-09-streams_e_isolates` | Streams e Isolates | `Stream`, `async*`, `StreamController`, broadcast, cancelación, `Isolate.run` |
| 10 | `week-10-paquetes_y_testing` | Paquetes y Testing | pub, lockfile, auditoría de dependencias, `test`, `mocktail`, tests asíncronos, cobertura |
| 11 | `week-11-json_archivos_y_cli` | JSON, Archivos y CLI | JSON validado, `dart:io`, saneo de rutas, `args`, códigos de salida, `dart compile exe` |
| 12 | `week-12-proyecto_final_arquitectura_y_puente_a_flutter` | Proyecto Final: Arquitectura y Puente a Flutter | Capstone (solo `3-proyecto/`+`5-glosario/`): domain/data/state, repository pattern, inyección por constructor, notificador puro |

> Semana 12 no introduce teoría ni ejercicios nuevos: consolida un paquete Dart puro
> (`domain/` + `data/` + `state/` + tests) directamente reutilizable como capa de negocio bajo
> `bc-flutter/week-10-clean_architecture_y_bloc` — sin ningún import de Flutter.

## Origen del temario

Nace como bootcamp puente hacia `bc-flutter` (mismo patrón "lenguaje puente → framework" que
`bc-flutter` documenta para sí mismo respecto de otros bootcamps del catálogo, ej. TypeScript
antes de React). `bc-flutter/week-01-fundamentos_dart_y_entorno` ya cubre una introducción
autocontenida de 16h a Dart — este bootcamp no la reemplaza ni depende de ella: va mucho más
profundo (genéricos, records/pattern matching, sealed classes, isolates, testing, packaging) de
lo que esas 16h introductorias cubren, y ambos repos son completables de forma independiente.

Calibrado contra los bootcamps hermanos del catálogo: `bc-flutter` (21 semanas / 336h, framework
móvil completo, Dart ocupa solo 1 semana dentro de él) y `bc-fastapi` (16 semanas / 96h,
framework backend completo). Las 10 h semanales dan espacio a practicar el lenguaje a fondo, sin capa de
framework.

## Dominios anticopia

Este repo no define dominios: el instructor asigna el de cada aprendiz. El dominio canónico usado en
toda la teoría/ejemplos de este repo es **Biblioteca** (nunca asignado a un estudiante).
