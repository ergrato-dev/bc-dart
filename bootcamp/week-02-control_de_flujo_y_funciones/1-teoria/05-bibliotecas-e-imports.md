# Bibliotecas e Imports

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Que cada archivo `.dart` es una biblioteca
- Las tres formas de `import`: `dart:`, `package:` y ruta relativa
- Cómo ocultar detalles con `_`
- Por qué separar `bin/` y `lib/`

## 📋 Conceptos Clave

### 1. Usar código de otro archivo

Cada archivo `.dart` es una **biblioteca**. Para usar lo que declara otro archivo, lo importas:

```dart
import 'dart:math'; // biblioteca estándar

void main() {
  print(max(3, 8)); // 8
  print(sqrt(16)); // 4.0
}
```

| Forma | Ejemplo | Cuándo |
|---|---|---|
| `dart:` | `import 'dart:math';` | Biblioteca estándar, ya incluida |
| `package:` | `import 'package:reporte_de_lote/batch_report.dart';` | Tu propio `lib/` o un paquete externo |
| Relativa | `import 'loan_rules.dart';` | Archivos vecinos dentro de la misma carpeta |

`dart:core` (`print`, `int`, `String`, `List`) se importa sola.

### 2. `package:` apunta a `lib/`

En `package:reporte_de_lote/batch_report.dart`:

- `reporte_de_lote` es el campo `name` de `pubspec.yaml`.
- `batch_report.dart` se busca dentro de `lib/`. La carpeta `lib` no se escribe.

Desde `bin/` y `test/` usa siempre la forma `package:` para llegar a `lib/`.

### 3. `_` hace privado un nombre

```dart
// loan_rules.dart
const _dailyRate = 500; // privado: solo visible en este archivo

int lateFee(int daysOverdue) => daysOverdue * _dailyRate;
```

Quien importe `loan_rules.dart` puede llamar a `lateFee`, pero no ve `_dailyRate`. Así puedes cambiar
la tarifa o el cálculo sin romper a nadie.

> 💡 **Comparación con Java y C#**: no hay `public` ni `private`. Todo es público salvo lo que empieza por
> `_`, y la frontera es el **archivo**, no la clase.

### 4. Evitar choques de nombres: `as` y `show`

```dart
import 'dart:math' as math; // todo queda detrás del prefijo
import 'dart:convert' show jsonEncode; // solo trae este nombre

void main() {
  print(math.min(3, 8)); // 3
  print(jsonEncode({'title': 'Dune'})); // {"title":"Dune"}
}
```

Usa `as` cuando dos bibliotecas declaran el mismo nombre, y `show` para dejar claro qué usas.

### 5. `bin/` delgado, `lib/` con la lógica

| Carpeta | Contiene |
|---|---|
| `bin/` | El programa: `main()`, entrada y salida |
| `lib/` | Funciones y clases reutilizables |
| `test/` | Pruebas que importan `lib/` |

Una función en `lib/` se puede probar y reutilizar. La misma lógica dentro de `main()` solo se puede
comprobar mirando la consola. Desde esta semana los proyectos siguen esta estructura.

## ⚠️ Errores Comunes

- Escribir `package:mi_app/lib/reglas.dart` — `lib/` no va en la ruta
- Importar `lib/` con rutas como `../lib/reglas.dart` desde `bin/` — usa `package:`
- Intentar usar un nombre con `_` desde otro archivo — no existe fuera del suyo
- Dejar un `import` que ya no se usa — `dart analyze` lo marca como `unused_import`

## 📚 Recursos Adicionales

- [dart.dev — Libraries & imports](https://dart.dev/language/libraries)
- [dart.dev — Package layout](https://dart.dev/tools/pub/package-layout)

## ✅ Checklist de Verificación

Antes de continuar a las prácticas, verifica que entiendes:

- [ ] Cuándo usar `dart:`, `package:` o una ruta relativa
- [ ] Qué alcance tiene un nombre que empieza por `_`
- [ ] Por qué la lógica va en `lib/` y no en `bin/`
