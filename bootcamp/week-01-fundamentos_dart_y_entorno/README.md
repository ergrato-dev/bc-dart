# Semana 01 — Fundamentos de Dart y Entorno

> **Fase 1 — Fundamentos del Lenguaje** | Semana 1 de 12 | ⏱️ 10 horas

Primera semana del bootcamp: entorno, tooling y las bases del lenguaje — variables, tipos y
null safety. Todo lo que sigue se apoya en esto.

## 🎯 Objetivos de aprendizaje

Al finalizar esta semana, el estudiante será capaz de:

- [ ] Configurar y validar su entorno de trabajo (SDK local y/o Docker)
- [ ] Usar `dart run`, `dart format`, `dart analyze` y `dart doc` con criterio
- [ ] Declarar variables con `var`/`final`/`const` y justificar cuál usar en cada caso
- [ ] Reconocer cuándo Dart infiere un tipo y por qué evitar `dynamic` salvo caso justificado
- [ ] Aplicar null safety (`?`, `?.`, `??`, `??=`, `!`, `late`) sin recurrir a `!` por defecto
- [ ] Convertir texto en número con `tryParse` y operar sin perder precisión
- [ ] Leer un diagnóstico del analizador y corregir su causa

## 📚 Requisitos previos

- Programación básica (variables, tipos, condicionales) en cualquier otro lenguaje — no
  requiere Dart previo
- Dart SDK local (`dart --version` funcionando) y/o Docker — ver
  [docs/setup/README.md](../../docs/setup/README.md)

## 🗂️ Estructura de la semana

| Carpeta           | Contenido                    | Tiempo |
| ----------------- | ---------------------------- | ------ |
| `1-teoria/`       | Material teórico             | 3h     |
| `2-practicas/`    | Ejercicios guiados           | 4h     |
| `3-proyecto/`     | Proyecto integrador          | 3h     |

## 📝 Contenidos

### Teoría

1. [Introducción a Dart y al Entorno de Trabajo](1-teoria/01-introduccion-dart-y-entorno.md)
2. [Variables, Tipos y Modificadores](1-teoria/02-variables-y-tipos.md)
3. [Null Safety](1-teoria/03-null-safety.md)
4. [Números, Strings y Conversiones](1-teoria/04-numeros-strings-y-conversiones.md)
5. [Leer los Errores del Analizador](1-teoria/05-leer-errores-del-analizador.md)

### Prácticas

1. [Ejercicio 01 — Variables y Tipos](2-practicas/ejercicio-01-variables-y-tipos/README.md)
2. [Ejercicio 02 — Null Safety](2-practicas/ejercicio-02-null-safety/README.md)
3. [Ejercicio 03 — Números, Strings y Conversiones](2-practicas/ejercicio-03-numeros-strings-y-conversiones/README.md)
4. [Ejercicio 04 — Leer Errores del Analizador](2-practicas/ejercicio-04-leer-errores-del-analizador/README.md)

### Proyecto

[Ficha de Dominio en Consola](3-proyecto/README.md) — integra variables, tipos y null safety
sobre el dominio único asignado.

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
- [ ] Programa ejecutándose por consola con `dart run bin/main.dart`

## 🔗 Navegación

← (primera semana) | [Semana 02 — Control de Flujo y Funciones →](../week-02-control_de_flujo_y_funciones/README.md)
