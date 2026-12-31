# Proyecto Semana 07 — Validador con Result y Excepciones Personalizadas

> Un importador que lee líneas de texto, separa las válidas de las que fallan y nunca se detiene por un dato
> malo. Combina `assert`, excepciones propias y `Result`, cada uno donde corresponde.

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 🎯 Objetivo

Aplicar los tres mecanismos de la semana en un mismo programa: `assert` para la invariante interna, excepciones
con contexto para lo excepcional y `Result` para los fallos esperados. Al terminar puedes explicar por qué cada
fallo usa el suyo.

## 📋 Tu Dominio Asignado

**Dominio**: [El instructor te asignará tu dominio único al inicio del bootcamp]

> 📌 Recuerda: tu implementación debe ser coherente con tu dominio.
> No copies implementaciones de otros aprendices.

## ✅ Requisitos Funcionales (Adaptables a tu dominio)

Los pasos 1 a 9 están en `lib/`, con su firma y su documentación. El 10 va en `bin/main.dart`.

**`lib/models/`**

1. `Item`: `assert` que protege `quantity >= 0` (invariante interna, no validación de datos externos)
2. `Result.then(next)`: encadena otro paso, o conserva el primer error

**`lib/errors/item_exceptions.dart`**

3. `toString()` de `ItemNotFoundException` y de `ItemFormatException`, con el dato que falló

**`lib/repository/item_repository.dart`**

4. `add(item)` y `findById(id)`, que **lanza** `ItemNotFoundException` si el id no existe

**`lib/services/item_validator.dart`**

5. `errorsIn(item)`: todos los errores de negocio, con las dos reglas dadas y al menos **una propia**
6. `validate(item)`: `Ok` con el elemento o `Err` con todos los mensajes

**`lib/services/item_parser.dart`**

7. `parseLine(line)`: traduce los fallos a `ItemFormatException`, con su causa y su stack trace
8. `tryParseLine(line)`: convierte la excepción en `Err`
9. `importLines(lines)`: encadena los pasos con `then` y separa elementos y errores con un `switch` **exhaustivo**

**`bin/main.dart`**

10. Un reporte que importe al menos 5 líneas (una con formato inválido y otra que incumpla una regla), muestre
    los errores y busque un id que existe y otro que no con `try`/`on`/`finally`

> 🧪 `test/` trae los tests ya escritos: fallan al empezar y pasan cuando completas cada paso. Puedes leerlos
> para saber qué se espera. Escribirás los tuyos en la semana 10. No los modifiques: se evalúa con los
> originales.

## 💡 Ejemplos de Adaptación por Dominio

| Dominio             | Línea de ejemplo        | `maxQuantity`           | Regla propia (ejemplo)              |
| --------------------- | ------------------------- | --------------------------- | ------------------------------------- |
| 📖 Biblioteca (ej.)   | `B1;Dune;3`             | copias por título           | título de máximo 80 caracteres        |
| 💊 Farmacia           | `M1;Ibuprofeno;40`      | unidades por estante        | el id empieza por `M`               |
| 🏋️ Gimnasio           | `S1;Ana;12`             | sesiones por mes            | sesiones en múltiplos de 4            |
| 🍽️ Restaurante        | `P1;Ajiaco;8`           | porciones por turno         | nombre sin números                    |

Los tests validan elementos llamados `Alfa` con id `X1` a `X3` y cantidades de 1 a 10. Si tu regla propia los
rechaza, ajústala o hazla configurable en el constructor, como `maxQuantity`.

## 🚀 Cómo ejecutar

```bash
cd starter
dart pub get
dart run bin/main.dart
dart test
```

## 🐳 Validar con Docker

```bash
docker compose run --rm dart dart analyze
docker compose run --rm dart dart test
```

## 🛠️ Entregables

1. Los archivos de `starter/lib/` completos
2. `starter/bin/main.dart` ejecutable con `dart run bin/main.dart` sin errores ni excepciones sin manejar
3. `dart analyze` sin errores y `dart test` en verde
4. README de este proyecto actualizado con una línea describiendo tu dominio

## 📊 Criterios de Evaluación

Ver [../rubrica-evaluacion.md](../rubrica-evaluacion.md)
