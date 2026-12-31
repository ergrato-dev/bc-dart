# Proyecto Semana 12 — Capa de Negocio en Dart Puro

> El proyecto final: toda la lógica de una aplicación, sin una sola pantalla. En `bc-flutter` solo le faltará la
> interfaz.

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 🎯 Objetivo

Construir y **defender** un paquete con capas `domain/`, `data/` y `state/`. Al terminar puedes explicar por qué cada
archivo está donde está, cambiarlo en vivo y decir qué parte serviría sin cambios en una app de Flutter.

## 📋 Tu Dominio Asignado

**Dominio**: [El instructor te asignará tu dominio único al inicio del bootcamp]

> 📌 Recuerda: tu implementación debe ser coherente con tu dominio.
> No copies implementaciones de otros aprendices.

## 🏛️ La arquitectura

![Las dependencias apuntan al dominio](capas.svg)

| Capa | Responde a | Puede importar |
|---|---|---|
| `domain/` | ¿Qué reglas tiene el negocio? | nada de afuera |
| `data/` | ¿De dónde salen los datos? | `domain/` |
| `state/` | ¿Qué hay que mostrar ahora? | `domain/` |
| `bin/` | ¿Con qué piezas concretas se arma? | todo |

La **regla de dependencia**: los imports apuntan hacia `domain/`, nunca hacia afuera. El dominio declara el contrato
`ItemsRepository` y `data/` lo cumple. Así puedes cambiar el archivo JSON por una API sin tocar una regla de negocio.

`test/architecture_test.dart` lo comprueba leyendo tus imports.

## ✅ Requisitos Funcionales (Adaptables a tu dominio)

**`lib/domain/`** (`Item`, `Failure` y `ItemsRepository` vienen dados)

1. `GetItems`: consulta ordenada por nombre
2. `CreateItem`: valida todo, con al menos una **regla propia**, y rechaza repetidos
3. Un **caso de uso propio** de tu dominio, en un archivo nuevo

**`lib/data/`**

4. `ItemModel`: la forma en JSON, separada de la entidad
5. `JsonFileDataSource`: lee y guarda sin arriesgar los datos
6. `ItemsRepositoryImpl`: cumple el contrato y traduce los fallos técnicos a `StorageFailure`

**`lib/state/`** (`ItemsState` viene dado)

7. `StateHolder`: estado actual, stream de cambios y cierre
8. `ItemsNotifier`: carga y crea, y convierte cada resultado en un estado

**Unir y mostrar**

9. `lib/capstone.dart`: la puerta de entrada
10. `bin/main.dart`: crea todas las piezas por constructor, escucha los estados y los muestra con un `switch`
    **exhaustivo**

**Probar y defender**

11. Al menos 5 tests propios en `test/own/`, uno con `mocktail`. Cubren tu regla, tu caso de uso y un límite de cada uno
12. `DECISIONES.md`: completa las cinco secciones

> 🧪 `test/` trae los tests ya escritos: fallan al empezar y pasan cuando completas cada paso. No los modifiques:
> se evalúa con los originales, más los tuyos.

Si agregas campos a `Item`, dales un valor por defecto: los tests lo construyen solo con `id`, `name` y `quantity`.

## 🌉 El puente a Flutter

En la semana 10 de `bc-flutter` encontrarás estas mismas piezas:

| Aquí | En `bc-flutter` | Qué cambia |
|---|---|---|
| `domain/` completo | `domain/` | Nada |
| `ItemsRepositoryImpl` | el mismo nombre, en `data/repositories/` | Suma una fuente remota |
| `JsonFileDataSource` | fuentes local y remota | La remota usa una API con `dio` |
| `StateHolder<ItemsState>` | `Cubit<ItemsState>` | `Cubit` ya trae `state`, `stream`, `emit` y `close` |
| `ItemsNotifier` | `ItemsCubit` | Extiende `Cubit` |
| `listen` y `switch` en `main` | `BlocBuilder` con el mismo `switch` | Devuelve widgets en lugar de texto |
| Constructores en `bin/main.dart` | registro en `get_it` | El paquete guarda y entrega las piezas |

Escribir `StateHolder` a mano tiene un propósito: cuando uses `Cubit` sabrás qué hace por dentro. La guía oficial
[docs.flutter.dev — App architecture](https://docs.flutter.dev/app-architecture) muestra las mismas capas en una app real.

## 💡 Ejemplos de Adaptación por Dominio

| Dominio | Regla propia | Caso de uso propio |
|---|---|---|
| 📖 Biblioteca (ej.) | título de máximo 80 letras | `GetLowStock`: libros por reponer |
| 💊 Farmacia | máximo 500 unidades por medicamento | `SellItem`: descuenta una venta |
| 🏋️ Gimnasio | máximo 30 cupos por clase | `BookClass`: reserva un cupo |
| 🍽️ Restaurante | nombre sin números | `GetMenuOfTheDay`: platos con porciones |

Si tu caso de uso modifica elementos, agrega un método al contrato y a su implementación. Los tests dados usan clases
que implementan `ItemsRepository` con dos métodos: declara el método nuevo en **otra** interfaz, por ejemplo
`ItemUpdater`, y haz que `ItemsRepositoryImpl` cumpla las dos.

## 🚀 Cómo ejecutar

```bash
cd starter
dart pub get
dart run bin/main.dart
dart test
dart test --coverage-path=coverage/lcov.info
```

## 🐳 Validar con Docker

```bash
docker compose run --rm dart dart analyze
docker compose run --rm dart dart test
```

## 🎤 La defensa

Son 20 minutos: 10 de demostración y 10 de preguntas. Prepárate para:

1. Ejecutar el programa y explicar cada estado que aparece
2. Dañar el archivo de datos y mostrar qué ocurre
3. Hacer un cambio pequeño que te pidan en el momento, con su test
4. Romper una regla a propósito y mostrar qué test lo detecta
5. Explicar cualquier línea de tu entrega

Entrega solo lo que puedas explicar. Una solución más simple que dominas vale más que una completa que no.

## 🛠️ Entregables

1. `starter/lib/` y `starter/bin/main.dart` completos, ejecutables con `dart run bin/main.dart`
2. Tus tests en `starter/test/own/`
3. `starter/DECISIONES.md` completo
4. `dart analyze` sin errores y `dart test` en verde
5. README de este proyecto actualizado con una línea describiendo tu dominio

## 📊 Criterios de Evaluación

Ver [../rubrica-evaluacion.md](../rubrica-evaluacion.md)
