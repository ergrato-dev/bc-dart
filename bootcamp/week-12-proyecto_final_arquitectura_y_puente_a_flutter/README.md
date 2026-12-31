# Semana 12 — Proyecto Final: Arquitectura y Puente a Flutter

> **Fase 4 — Herramientas y Proyecto Final** | Semana 12 de 12 | ⏱️ 10 horas

Esta semana no trae teoría ni ejercicios nuevos. Reúnes lo que ya sabes en un paquete Dart puro con capas `domain/`,
`data/` y `state/`, y lo defiendes. Ese paquete es la capa de negocio que llevarás a `bc-flutter`.

## 🎯 Objetivos de aprendizaje

Al finalizar esta semana, el estudiante será capaz de:

- [ ] Separar un programa en capas y explicar hacia dónde apuntan sus dependencias
- [ ] Definir un contrato en el dominio y cumplirlo desde la capa de datos
- [ ] Traducir los fallos técnicos a fallos del dominio sin ocultar los bugs
- [ ] Publicar cambios de estado con un notificador propio, sin interfaz gráfica
- [ ] Armar todas las dependencias por constructor en un solo lugar
- [ ] Defender en vivo sus decisiones y modificar su código ante una pregunta

## 📚 Requisitos previos

- [Semana 11 — JSON, Archivos y CLI](../week-11-json_archivos_y_cli/README.md) completada
- Semanas 1 a 10 completadas: el proyecto usa contenido de todas

## 🗂️ Estructura de la semana

| Carpeta | Contenido | Tiempo |
|---|---|---|
| `3-proyecto/` | Proyecto final | 10h |
| `5-glosario/` | Términos de arquitectura | consulta |

## ⏱️ Distribución del tiempo (10 horas)

| Bloque | Tiempo | Qué queda listo |
|---|---|---|
| Diseño | 1h | Dominio, regla propia y caso de uso propio definidos en `DECISIONES.md` |
| Dominio | 2h | Pasos 1 a 3 |
| Datos | 2h | Pasos 4 a 6 |
| Estado y composición | 2h | Pasos 7 a 10 |
| Tests propios | 1h 30min | Paso 11 y cobertura |
| Decisiones y ensayo | 1h 30min | Paso 12 y ensayo de la defensa con reloj |

## 🔁 De dónde sale cada pieza

| Semana | Se usa en |
|---|---|
| 04 y 05 — Clases e interfaces | Entidad, contrato del repositorio y `StateHolder` abstracto |
| 06 y 07 — `sealed`, patrones y errores | `ItemsState`, `Failure` y la traducción de fallos |
| 08 y 09 — `Future` y `Stream` | Casos de uso y notificador |
| 10 — Paquetes y tests | Puerta de entrada, `mocktail` y cobertura |
| 11 — JSON y archivos | Modelo y fuente de datos |

## 📌 Entregables

- [ ] Paquete Dart puro con capas `domain/`, `data/` y `state/`
- [ ] `dart analyze` y `dart test` sin errores (verificable con Docker)
- [ ] `DECISIONES.md` completo
- [ ] Demostración en vivo y defensa oral

## 🔗 Navegación

[← Semana 11 — JSON, Archivos y CLI](../week-11-json_archivos_y_cli/README.md) | [Índice del bootcamp](../README.md)
