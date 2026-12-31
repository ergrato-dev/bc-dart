# Semana 03 — Colecciones e Iterables

> **Fase 2 — POO y Tipos Avanzados** | Semana 3 de 12 | ⏱️ 10 horas

Primera semana de la Fase 2: cómo agrupar y procesar datos con `List`, `Set` y `Map`, y el
estilo funcional (`where`/`map`/`fold`) que reemplaza bucles imperativos verbosos — la base para
modelar colecciones de objetos cuando lleguen las clases en la semana 4.

## 🎯 Objetivos de aprendizaje

Al finalizar esta semana, el estudiante será capaz de:

- [ ] Crear, mutar y recorrer `List` y `Set`, y explicar cuándo usar cada uno
- [ ] Crear un `Map`, acceder por clave con seguridad y recorrer `keys`/`values`/`entries`
- [ ] Construir colecciones con collection-if, collection-for y spread (`...`, `...?`)
- [ ] Encadenar `where`, `map`, `fold` y `reduce` para procesar colecciones sin bucles manuales
- [ ] Ordenar sin modificar el original y agrupar por una clave
- [ ] Leer datos anidados sin recurrir a `!`

## 📚 Requisitos previos

- [Semana 02 — Control de Flujo y Funciones](../week-02-control_de_flujo_y_funciones/README.md)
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

1. [Listas y Sets](1-teoria/01-listas-y-sets.md)
2. [Maps](1-teoria/02-maps.md)
3. [Collection-if, Collection-for y Spread](1-teoria/03-collection-if-for-y-spread.md)
4. [Operadores Funcionales: map, where, fold, reduce](1-teoria/04-operadores-funcionales.md)
5. [Iterables Perezosos y Ordenamiento](1-teoria/05-iterables-perezosos-y-ordenamiento.md)
6. [Datos Anidados y Agrupación](1-teoria/06-datos-anidados-y-agrupacion.md)

### Prácticas

1. [Ejercicio 01 — Listas, Sets y Maps](2-practicas/ejercicio-01-listas-sets-y-maps/README.md)
2. [Ejercicio 02 — Collection-for/if y Funcionales](2-practicas/ejercicio-02-collection-for-if-y-funcionales/README.md)
3. [Ejercicio 03 — Ordenar y Agrupar](2-practicas/ejercicio-03-ordenar-y-agrupar/README.md)
4. [Ejercicio 04 — Datos Anidados](2-practicas/ejercicio-04-datos-anidados/README.md)

### Proyecto

[Catálogo de Elementos en Lista](3-proyecto/README.md) — integra `List`/`Map` y operadores
funcionales sobre el dominio único asignado.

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

[← Semana 02 — Control de Flujo y Funciones](../week-02-control_de_flujo_y_funciones/README.md) | [Semana 04 — POO: Clases y Constructores →](../week-04-poo_clases_y_constructores/README.md)
