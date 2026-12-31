# Proyecto Semana 10 — Paquete de Inventario con Tests Propios

> Recibes un paquete que parece funcionar, pero tiene 3 defectos. Tus tests deben encontrarlos.

<!-- uso-ia:inicio -->
> [!IMPORTANT]
> **Declara el uso de IA.** Tu entrega incluye un archivo `USO-IA.md`, también si no usaste IA. Sin él
> no se evalúa. Copia la [plantilla](../../../docs/plantillas/USO-IA.md) y lee la [política de uso de IA](../../../docs/uso-de-ia.md).
<!-- uso-ia:fin -->

## 🎯 Objetivo

Escribir un conjunto de tests que proteja de verdad un paquete. Esta semana cambia el papel: el código viene dado y
los tests los escribes tú. Al terminar puedes mostrar qué test encontró cada defecto y por qué los demás no.

## 📋 Tu Dominio Asignado

**Dominio**: [El instructor te asignará tu dominio único al inicio del bootcamp]

> 📌 Recuerda: tu implementación debe ser coherente con tu dominio.
> No copies implementaciones de otros aprendices.

## ✅ Requisitos Funcionales (Adaptables a tu dominio)

**La puerta de entrada**

1. `lib/inventario_items.dart`: exporta lo que necesita quien usa el paquete

**Los tests, en `test/`**

Escribe uno por cada frase de la documentación de `InventoryService`. Los archivos traen casos de partida; faltan más.

2. `register`: guarda, valida y rechaza repetidos
3. `withdraw`: descuenta, respeta el límite y no cambia nada cuando falla
4. El aviso de pocas existencias, con `mocktail`: cuándo se llama y cuándo **no**
5. `lowStock`: orden y límite

**Los defectos**

6. Con cada test en rojo, llena una fila de `DEFECTOS.md` y después corrige `lib/src/inventory_service.dart`. Un
   commit por defecto, con su test
7. Una regla propia de tu dominio en `register`, con su test escrito **antes** que el código

**Cerrar**

8. `bin/main.dart`: usa tu paquete solo por su puerta de entrada
9. Mide la cobertura de `lib/`: 90 % o más, y anótala en `DEFECTOS.md`

> ⚠️ Si lees el código buscando los errores, pierdes el ejercicio: en un paquete real no sabes cuántos hay. Guíate por
> la documentación. Si un test falla, decide quién tiene la razón: la documentación manda.

> 🧪 Se evalúa corriendo **tus** tests contra el paquete original: deben fallar por los 3 defectos. Después, contra tu
> versión corregida: deben pasar todos.

## 💡 Ejemplos de Adaptación por Dominio

| Dominio | Elemento | Aviso | Regla propia (ejemplo) |
|---|---|---|---|
| 📖 Biblioteca (ej.) | libro con copias | reponer copias | el id es una letra mayúscula y números |
| 💊 Farmacia | medicamento con unidades | pedir al proveedor | nombre sin caracteres especiales |
| 🏋️ Gimnasio | clase con cupos | abrir otro horario | máximo 30 cupos por clase |
| 🍽️ Restaurante | plato con porciones | avisar a cocina | nombre de máximo 40 letras |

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

1. `starter/lib/` corregido, con su puerta de entrada y tu regla
2. `starter/test/` con tus tests, en verde
3. `starter/DEFECTOS.md` con los 3 defectos y la cobertura
4. `starter/bin/main.dart` ejecutable con `dart run bin/main.dart`
5. `dart analyze` sin errores
6. README de este proyecto actualizado con una línea describiendo tu dominio

## 📊 Criterios de Evaluación

Ver [../rubrica-evaluacion.md](../rubrica-evaluacion.md)
