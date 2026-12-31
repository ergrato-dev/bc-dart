# Proyecto Semana 11 — CLI con Persistencia JSON

> Un programa de terminal que conserva sus datos entre ejecuciones y no confía en nada de lo que recibe.

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 🎯 Objetivo

Construir una herramienta que otra persona pueda usar sin leer tu código. Al terminar puedes demostrar en vivo qué
hace con un archivo dañado, una ruta maliciosa y un argumento inválido, y explicar en qué capa se detiene cada uno.

## 📋 Tu Dominio Asignado

**Dominio**: [El instructor te asignará tu dominio único al inicio del bootcamp]

> 📌 Recuerda: tu implementación debe ser coherente con tu dominio.
> No copies implementaciones de otros aprendices.

## ✅ Requisitos Funcionales (Adaptables a tu dominio)

Los pasos 1 a 7 están en `lib/`, con su firma y su documentación.

**`lib/models/item.dart`**

1. `fromJson` y `toJson`, con el nombre del campo en cada error

**`lib/storage/`**

2. `resolveInside(root, name)`: ninguna ruta sale de la carpeta de datos
3. `ItemStore.load()`: lista vacía si no hay archivo; error claro si está dañado
4. `ItemStore.save(items)`: guarda con un temporal y cambio de nombre

**`lib/cli/run_cli.dart`**

5. Comando `add`
6. Comandos `list` (con `--json`) y `remove`
7. Cada fallo esperado, traducido a su código de salida y a un mensaje en `err`

**`bin/main.dart`**

8. Una llamada a `runCli` que asigna `exitCode`

**Tu dominio**

9. Un comando propio, con su test en un archivo nuevo de `test/`
10. Un ejecutable con `dart compile exe`, y en tu README cómo se usa

> 🧪 `test/` trae los tests ya escritos: fallan al empezar y pasan cuando completas cada paso. No los modifiques:
> se evalúa con los originales, más el tuyo.

> 🔒 No subas a git `data/` ni `build/`: agrégalas a tu `.gitignore`.

## 💡 Ejemplos de Adaptación por Dominio

| Dominio | Elemento | Comando propio (ejemplo) |
|---|---|---|
| 📖 Biblioteca (ej.) | libro con copias | `low`: libros con pocas copias |
| 💊 Farmacia | medicamento con unidades | `sell M1 --amount 2`: descuenta una venta |
| 🏋️ Gimnasio | clase con cupos | `book C1`: reserva un cupo |
| 🍽️ Restaurante | plato con porciones | `import menu.json`: agrega varios a la vez |

Si tu comando recibe un archivo, usa `resolveInside` también ahí.

## 🚀 Cómo ejecutar

```bash
cd starter
dart pub get
dart run bin/main.dart add --id X1 --name Alfa --quantity 3
dart run bin/main.dart list
dart test
```

## 🐳 Validar con Docker

```bash
docker compose run --rm dart dart analyze
docker compose run --rm dart dart test
```

## 🛠️ Entregables

1. Los archivos de `starter/lib/` y `starter/bin/main.dart` completos
2. Tu comando propio, con su test
3. `dart analyze` sin errores y `dart test` en verde
4. README de este proyecto con una línea sobre tu dominio, los comandos y cómo compilar

## 📊 Criterios de Evaluación

Ver [../rubrica-evaluacion.md](../rubrica-evaluacion.md)
