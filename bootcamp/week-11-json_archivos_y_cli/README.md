# Semana 11 — JSON, Archivos y CLI

> **Fase 4 — Herramientas y Proyecto Final** | Semana 11 de 12 | ⏱️ 10 horas

Tu programa sale al mundo real: recibe datos que no controlas, los guarda en disco y lo usan personas y otros
programas desde la terminal. La idea que une la semana es **validar en la frontera**: JSON, rutas y argumentos se
comprueban una vez, al entrar.

## 🎯 Objetivos de aprendizaje

Al finalizar esta semana, el estudiante será capaz de:

- [ ] Decodificar JSON y validar su forma, diciendo qué campo falló
- [ ] Escribir modelos con `fromJson` y `toJson`, y comprobar la ida y vuelta
- [ ] Leer y guardar archivos sin arriesgar los datos anteriores
- [ ] Impedir que una ruta recibida salga de su carpeta
- [ ] Construir una CLI con comandos, ayuda y códigos de salida
- [ ] Compilar un ejecutable y explicar dónde van la configuración y los secretos

## 📚 Requisitos previos

- [Semana 10 — Paquetes y Testing](../week-10-paquetes_y_testing/README.md) completada (el proyecto usa paquetes externos y trae tests)
- Dart SDK local (`dart --version` funcionando) y/o Docker

## 🗂️ Estructura de la semana

| Carpeta           | Contenido                    | Tiempo |
| ----------------- | ---------------------------- | ------ |
| `1-teoria/`       | Material teórico             | 3h     |
| `2-practicas/`    | Ejercicios guiados           | 4h     |
| `3-proyecto/`     | Proyecto integrador          | 3h     |

## 📝 Contenidos

### Teoría

1. [JSON: Decodificar y Validar](1-teoria/01-json-decodificar-y-validar.md)
2. [Modelos y JSON](1-teoria/02-modelos-y-json.md)
3. [Archivos con dart:io](1-teoria/03-archivos-con-dart-io.md)
4. [Rutas Seguras](1-teoria/04-rutas-seguras.md)
5. [Argumentos y Códigos de Salida](1-teoria/05-argumentos-y-codigos-de-salida.md)
6. [Compilar y Configurar](1-teoria/06-compilar-y-configurar.md)

### Prácticas

1. [Ejercicio 01 — JSON Validado](2-practicas/ejercicio-01-json-validado/README.md)
2. [Ejercicio 02 — Archivos](2-practicas/ejercicio-02-archivos/README.md)
3. [Ejercicio 03 — Rutas Seguras](2-practicas/ejercicio-03-rutas-seguras/README.md)
4. [Ejercicio 04 — CLI con Comandos](2-practicas/ejercicio-04-cli-con-comandos/README.md)

### Proyecto

[CLI con Persistencia JSON](3-proyecto/README.md) — un programa de terminal que agrega, lista y borra
elementos, los conserva en un archivo JSON y responde con códigos de salida.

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

[← Semana 10 — Paquetes y Testing](../week-10-paquetes_y_testing/README.md) | [Semana 12 — Proyecto Final: Arquitectura y Puente a Flutter →](../week-12-proyecto_final_arquitectura_y_puente_a_flutter/README.md)
