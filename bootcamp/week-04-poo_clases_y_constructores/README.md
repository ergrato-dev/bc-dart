# Semana 04 — POO: Clases y Constructores

> **Fase 2 — POO y Tipos Avanzados** | Semana 4 de 12 | ⏱️ 10 horas

Primera semana de programación orientada a objetos: cómo modelar datos con clases propias,
los cuatro tipos de constructor, y cómo encapsular estado con getters/setters y miembros
estáticos — la base de todo lo que viene en las semanas 5 y 6.

## 🎯 Objetivos de aprendizaje

Al finalizar esta semana, el estudiante será capaz de:

- [ ] Declarar una clase con campos, constructor y métodos, y sobrescribir `toString()`
- [ ] Elegir entre constructor normal, nombrado, const y factory según el caso de uso
- [ ] Encapsular campos privados detrás de getters y setters con validación
- [ ] Usar miembros estáticos (campos, métodos, `static const`) cuando el dato pertenece a la
      clase y no a una instancia
- [ ] Definir igualdad por valor con `==` y `hashCode`, y copiar objetos con `copyWith`
- [ ] Modelar un conjunto cerrado de valores con un `enum` que tenga campos y métodos

## 📚 Requisitos previos

- [Semana 03 — Colecciones e Iterables](../week-03-colecciones_e_iterables/README.md)
  completada
- Dart SDK local (`dart --version` funcionando) y/o Docker

## 🗂️ Estructura de la semana

| Carpeta           | Contenido                    | Tiempo |
| ----------------- | ---------------------------- | ------ |
| `1-teoria/`       | Material teórico             | 3h     |
| `2-practicas/`    | Ejercicios guiados           | 4h     |
| `3-proyecto/`     | Proyecto integrador          | 3h     |

## 📝 Contenidos

### Teoría

1. [Clases y Objetos](1-teoria/01-clases-y-objetos.md)
2. [Constructores: Nombrados, Const y Factory](1-teoria/02-constructores-nombrados-const-y-factory.md)
3. [Getters y Setters](1-teoria/03-getters-y-setters.md)
4. [Miembros Estáticos](1-teoria/04-miembros-estaticos.md)
5. [Igualdad y hashCode](1-teoria/05-igualdad-y-hashcode.md)
6. [Enums con Miembros](1-teoria/06-enums-con-miembros.md)

### Prácticas

1. [Ejercicio 01 — Clases y Constructores](2-practicas/ejercicio-01-clases-y-constructores/README.md)
2. [Ejercicio 02 — Getters, Setters y Estáticos](2-practicas/ejercicio-02-getters-setters-y-estaticos/README.md)
3. [Ejercicio 03 — Igualdad y Copias](2-practicas/ejercicio-03-igualdad-y-copias/README.md)
4. [Ejercicio 04 — Enums con Miembros](2-practicas/ejercicio-04-enums-con-miembros/README.md)

### Proyecto

[Catálogo de Objetos con Clases](3-proyecto/README.md) — integra constructores, igualdad, un `enum` y un
repositorio (`where`/`fold` de la semana 3) sobre el dominio único asignado.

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
- [ ] `dart test` en verde con los tests dados

## 🔗 Navegación

[← Semana 03 — Colecciones e Iterables](../week-03-colecciones_e_iterables/README.md) | [Semana 05 — Herencia, Mixins y Extensiones →](../week-05-herencia_mixins_y_extensiones/README.md)
