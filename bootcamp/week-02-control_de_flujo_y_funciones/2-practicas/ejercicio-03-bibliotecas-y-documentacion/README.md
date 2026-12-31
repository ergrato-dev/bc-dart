# Ejercicio 03 — Bibliotecas y Documentación

> Usarás funciones que viven en otro archivo y completarás su documentación.

## 🎯 Objetivos

- Importar una biblioteca relativa y una estándar
- Comprobar el alcance de un nombre con `_`
- Escribir documentación que diga lo que la firma no dice

## 📋 Requisitos

- Dart SDK local o Docker configurado
- [1-teoria/](../../1-teoria/) leído completo

## 🚀 Cómo ejecutar

```bash
cd starter
dart run main.dart
```

---

## Paso 1: importar y llamar

Abre `starter/loan_rules.dart`: ya tiene dos funciones. Descomenta los `import` del inicio de `main.dart` y estas líneas:

```dart
print('Multa: ${lateFee(4)}');
print('Multa sin retraso: ${lateFee(-2)}');
```

**Descomenta la sección `PASO 1`.**

✅ **Verifica**: 2000 y 0. Pasa el cursor sobre `lateFee`: el editor muestra su `///`.

---

## Paso 2: un nombre privado

La tarifa `_dailyRate` está en el otro archivo, pero desde aquí no existe. Escribe `print(_dailyRate);`, mira el error y bórralo. Para mostrarla hace falta una función pública:

```dart
print(describeRate());
```

**Descomenta la sección `PASO 2`.**

✅ **Verifica**: se ve la tarifa sin exponer la constante.

---

## Paso 3: import con prefijo

`math.` deja claro de dónde sale cada función.

```dart
print('Mayor retraso: ${math.max(4, 9)} días');
```

**Descomenta la sección `PASO 3`.**

✅ **Verifica**: imprime 9.

---

## Paso 4: documentar

Descomenta la función y su `///`. Después mejora la segunda frase: ¿qué devuelve si `copies` es negativo?

```dart
/// Indica si un libro se puede prestar.
///
/// Devuelve `true` si [copies] es mayor que 0.
bool canLend(int copies) => copies > 0;

print('¿Se presta?: ${canLend(2)}');
```

**Descomenta la sección `PASO 4`.**

✅ **Verifica**: imprime `true`, y el editor muestra tu texto al pasar el cursor.

---

## ✅ Resultado final

Con los 4 pasos completos, `dart analyze` no muestra errores y `dart run main.dart` imprime:

```text
=== Ejercicio 03: Bibliotecas y Documentación ===
Multa: 2000
Multa sin retraso: 0
Tarifa diaria: $500
Mayor retraso: 9 días
¿Se presta?: true
```
