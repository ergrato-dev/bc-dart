# Semana 10 — Paquetes y Testing

> **Fase 4 — Herramientas y Proyecto Final** | Semana 10 de 12 | ⏱️ 10 horas

Hasta aquí ejecutaste tests que ya venían escritos. Esta semana los escribes tú. Organizas tu código como un paquete,
agregas dependencias con criterio, pruebas código asíncrono, reemplazas servicios externos y usas la cobertura para
encontrar lo que nadie probó.

## 🎯 Objetivos de aprendizaje

Al finalizar esta semana, el estudiante será capaz de:

- [ ] Organizar un paquete con una puerta de entrada y detalles internos en `lib/src/`
- [ ] Leer versiones y rangos, y explicar para qué sirve `pubspec.lock`
- [ ] Revisar un paquete externo antes de agregarlo
- [ ] Escribir tests con nombres claros que cubran los límites
- [ ] Probar código asíncrono sin esperas ni resultados al azar
- [ ] Reemplazar dependencias con un fake o con `mocktail`
- [ ] Medir la cobertura e interpretar lo que no dice

## 📚 Requisitos previos

- [Semana 09 — Streams e Isolates](../week-09-streams_e_isolates/README.md) completada (se prueban `Future`, `Stream` y excepciones)
- Dart SDK local (`dart --version` funcionando) y/o Docker

## 🗂️ Estructura de la semana

| Carpeta           | Contenido                    | Tiempo |
| ----------------- | ---------------------------- | ------ |
| `1-teoria/`       | Material teórico             | 3h     |
| `2-practicas/`    | Ejercicios guiados           | 4h     |
| `3-proyecto/`     | Proyecto integrador          | 3h     |

## 📝 Contenidos

### Teoría

1. [Estructura de un Paquete](1-teoria/01-estructura-de-un-paquete.md)
2. [Dependencias y Versiones](1-teoria/02-dependencias-y-versiones.md)
3. [Primeros Tests](1-teoria/03-primeros-tests.md)
4. [Tests Asíncronos y Aislados](1-teoria/04-tests-asincronos-y-aislados.md)
5. [Dobles de Prueba con mocktail](1-teoria/05-dobles-de-prueba-con-mocktail.md)
6. [Cobertura y Buenos Tests](1-teoria/06-cobertura-y-buenos-tests.md)

### Prácticas

1. [Ejercicio 01 — Estructura de un Paquete](2-practicas/ejercicio-01-estructura-de-un-paquete/README.md)
2. [Ejercicio 02 — Primeros Tests](2-practicas/ejercicio-02-primeros-tests/README.md)
3. [Ejercicio 03 — Tests Asíncronos](2-practicas/ejercicio-03-tests-asincronos/README.md)
4. [Ejercicio 04 — Dobles de Prueba](2-practicas/ejercicio-04-dobles-de-prueba/README.md)

### Proyecto

[Paquete de Inventario con Tests Propios](3-proyecto/README.md) — recibes un paquete documentado que
tiene 3 defectos. Tus tests los descubren, tú los corriges y agregas una regla de tu dominio.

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

[← Semana 09 — Streams e Isolates](../week-09-streams_e_isolates/README.md) | [Semana 11 — JSON, Archivos y CLI →](../week-11-json_archivos_y_cli/README.md)
