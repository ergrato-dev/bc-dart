# Leer los Errores del Analizador

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Las partes de un mensaje de `dart analyze`
- La diferencia entre `error`, `warning` e `info`
- Los cuatro errores que más verás en las primeras semanas
- Cómo leer un error que ocurre al ejecutar

## 📋 Conceptos Clave

### 1. Anatomía de un mensaje

```text
  error - main.dart:2:16 - A value of type 'String' can't be assigned to a variable of type 'int'. Try changing the type of the variable, or casting the right-hand type to 'int'. - invalid_assignment
```

| Parte | Significado |
|---|---|
| `error` | Gravedad |
| `main.dart:2:16` | Archivo, línea y columna |
| `A value of type...` | Qué pasó, en palabras |
| `invalid_assignment` | Código del diagnóstico: búscalo en la documentación oficial |

Lee siempre en ese orden: dónde, qué, y solo entonces cómo arreglarlo. El editor muestra el mismo mensaje
al pasar el cursor sobre el subrayado.

### 2. Tres niveles de gravedad

| Nivel | Qué implica |
|---|---|
| `error` | El programa no compila |
| `warning` | Compila, pero casi seguro hay un fallo: código muerto, variable sin usar |
| `info` | Recomendación de estilo de los `lints` |

En este bootcamp las entregas van con cero mensajes de los tres niveles. Las reglas activas están en el
archivo `analysis_options.yaml` de cada proyecto.

### 3. Los cuatro que más verás

| Código | Qué dice | Qué revisar |
|---|---|---|
| `invalid_assignment` | Asignas un tipo a una variable de otro | ¿Falta convertir (`tryParse`) o está mal el tipo declarado? |
| `undefined_identifier` | Ese nombre no existe | Errores de escritura, mayúsculas, variable declarada en otro bloque |
| `unchecked_use_of_nullable_value` | Usas un valor que puede ser `null` | Usa `?.`, `??` o un `if (x != null)`, no `!` por reflejo |
| `assignment_to_final` y variantes | Reasignas algo que declaraste `final` | ¿De verdad cambia? Entonces es `var` |

Un error puede arrastrar a otros. Corrige **el primero**, vuelve a analizar y repite.

### 4. Cuando el error ocurre al ejecutar

El analizador no puede saber qué texto llegará en ejecución:

```dart
void main() {
  print(int.parse('tres'));
}
```

```text
Unhandled exception:
FormatException: Invalid radix-10 number (at character 1)
tres
^

#0      int._handleFormatError (dart:core-patch/integers_patch.dart:150:5)
...
#3      int.parse (dart:core-patch/integers_patch.dart:81:12)
#4      main (file:///.../main.dart:2:13)
...
```

La primera línea dice **qué** pasó. La lista `#0`, `#3`, `#4` (aquí recortada) es el *stack trace*: el camino de llamadas, de
la más reciente a la más antigua. Busca la primera línea que nombre **un archivo tuyo**; aquí,
`main.dart:2`. Las líneas `dart:core` son de la biblioteca estándar y casi nunca tienen la culpa.

### 5. Correcciones automáticas

```bash
dart fix --dry-run   # muestra qué cambiaría
dart fix --apply     # aplica los cambios
```

Mira primero la propuesta con `--dry-run`. Aplica solo lo que sepas explicar: en la sustentación
responderás por ese código.

## ⚠️ Errores Comunes

- Leer solo «hay un error» y cambiar cosas al azar hasta que desaparezca
- Añadir `!` para callar `unchecked_use_of_nullable_value` — mueve el fallo a la ejecución
- Empezar por el último error de la lista en vez del primero
- Ignorar los `warning` porque «igual corre»

## 📚 Recursos Adicionales

- [dart.dev — Diagnostic messages](https://dart.dev/tools/diagnostic-messages)
- [dart.dev — dart analyze](https://dart.dev/tools/dart-analyze)
- [dart.dev — dart fix](https://dart.dev/tools/dart-fix)

## ✅ Checklist de Verificación

Antes de continuar a las prácticas, verifica que entiendes:

- [ ] Dónde está la línea y el código de un diagnóstico
- [ ] Qué diferencia hay entre `error`, `warning` e `info`
- [ ] Qué línea de un stack trace mirar primero
