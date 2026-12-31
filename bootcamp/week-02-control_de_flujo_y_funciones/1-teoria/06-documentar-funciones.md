# Documentar Funciones con ///

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- La diferencia entre `//` y `///`
- Cómo escribir una buena primera frase
- Qué documentar y qué no
- Cómo generar la documentación con `dart doc`

## 📋 Conceptos Clave

### 1. `//` es una nota, `///` es documentación

```dart
/// Calcula la multa por devolver un libro tarde.
///
/// Devuelve 0 si [daysOverdue] es 0 o negativo.
int lateFee(int daysOverdue, {int dailyRate = 500}) {
  // Sin días de retraso no hay multa.
  if (daysOverdue <= 0) return 0;
  return daysOverdue * dailyRate;
}

void main() {
  print(lateFee(3)); // 1500
  print(lateFee(-1)); // 0
}
```

- `///` va justo encima de la declaración. El editor lo muestra al pasar el cursor.
- `[daysOverdue]` enlaza con el parámetro, función o clase de ese nombre.
- `//` es para quien lee el cuerpo de la función.

### 2. La primera frase

Una sola frase, terminada en punto, que diga qué hace la función vista desde fuera:

| ❌ | ✅ |
|---|---|
| `/// Función lateFee.` | `/// Calcula la multa por devolver un libro tarde.` |
| `/// Usa un if y multiplica.` | `/// Devuelve 0 si [daysOverdue] es 0 o negativo.` |

Si necesitas más, deja una línea `///` vacía y sigue en otro párrafo.

### 3. Documenta lo que la firma no dice

La firma ya muestra nombres y tipos. Escribe lo que falta:

- **Unidades**: ¿días, pesos, centavos?
- **Casos límite**: ¿qué devuelve con 0, con vacío, con un código desconocido?
- **Fallos**: ¿qué excepción lanza y cuándo?
- **Efectos**: ¿imprime, modifica la lista que recibe?

Si para explicar una función necesitas «y además», probablemente son dos funciones.

### 4. Generar el sitio

```bash
dart doc            # crea doc/api/ a partir de lib/
```

`dart doc` documenta lo público de `lib/`. Los nombres con `_` y lo que vive en `bin/` no aparecen. La
carpeta `doc/api/` se genera, así que no se sube a git.

## ⚠️ Errores Comunes

- Repetir la firma: `/// Recibe un int y devuelve un int.`
- Usar `//` donde querías `///` — el editor y `dart doc` lo ignoran
- Dejar el comentario viejo tras cambiar la función — un comentario falso es peor que ninguno

## 📚 Recursos Adicionales

- [dart.dev — Effective Dart: Documentation](https://dart.dev/effective-dart/documentation)
- [dart.dev — dart doc](https://dart.dev/tools/dart-doc)

## ✅ Checklist de Verificación

Antes de continuar a las prácticas, verifica que entiendes:

- [ ] Qué diferencia hay entre `//` y `///`
- [ ] Qué cuatro cosas no dice la firma y sí la documentación
- [ ] Para qué sirven los corchetes `[nombre]`
