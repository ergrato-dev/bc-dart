# Dot Shorthands

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cómo omitir el nombre del tipo cuando el contexto ya lo dice
- Con qué miembros funciona: valores de `enum`, estáticos y constructores
- Por qué a veces el compilador no puede resolver el atajo
- Cuándo conviene escribir el nombre completo

## 📋 Conceptos Clave

### 1. El contexto ya sabe el tipo

```dart
enum LoanStatus { active, returned, overdue }

void printStatus(LoanStatus status) => print(status.name);

void main() {
  printStatus(LoanStatus.overdue); // forma completa
  printStatus(.overdue); // atajo: el parámetro es LoanStatus

  const LoanStatus initial = .active; // atajo: la variable declara su tipo
  print(initial.name); // active
}
```

`.overdue` significa "el miembro `overdue` del tipo que se espera aquí". Existe desde Dart 3.10. Es solo una
forma más corta de escribir: el programa resultante es el mismo.

> 💡 **Comparación con otros lenguajes**: Swift tiene la misma sintaxis. En Java solo existe dentro de los
> `case` de un `switch` sobre un `enum`.

### 2. En `switch`, donde más se nota

```dart
enum LoanStatus { active, returned, overdue }

String messageFor(LoanStatus status) => switch (status) {
  .active => 'En préstamo',
  .returned => 'Devuelto',
  .overdue => 'Vencido',
};

void main() {
  print(messageFor(.returned)); // Devuelto
}
```

El tipo esperado es el del valor que evalúa el `switch`. La exhaustividad se revisa igual que siempre.

### 3. Constructores y miembros estáticos

```dart
class Money {
  const Money(this.cents);
  const Money.zero() : cents = 0;

  final int cents;

  static Money parse(String raw) => Money(int.parse(raw));
}

void main() {
  const Money fine = .new(500); // constructor sin nombre
  const Money none = .zero(); // constructor nombrado
  final Money paid = .parse('300'); // método estático

  print(fine.cents + none.cents + paid.cents); // 800
}
```

El constructor sin nombre se escribe `.new(...)`. También funciona con tipos del SDK:
`final int copies = .parse('3');`.

### 4. Comparar con `==`

```dart
enum LoanStatus { active, returned, overdue }

void main() {
  const status = LoanStatus.overdue;

  print(status == .overdue); // true
  // print(.overdue == status); // ❌ a la izquierda no hay contexto
}
```

El atajo va a la **derecha** de `==` o `!=`: toma el tipo del valor de la izquierda.

### 5. Cuándo no funciona

- `final status = .active;` — nadie dice qué tipo se espera
- `final Object status = .active;` — se busca `active` en `Object`, que no lo tiene
- Un parámetro genérico `T` sin tipo conocido

En esos casos escribe el nombre completo o declara el tipo.

### 6. Cuándo usarlo

- **Sí**: `switch` sobre `enum`, argumentos cuyo nombre ya explica el valor (`status: .active`)
- **No**: cuando quien lee tiene que buscar la firma para saber de qué tipo se trata. `add(.new(3))` ahorra
  letras y pierde claridad

## ⚠️ Errores Comunes

- Usar el atajo con una variable sin tipo declarado
- Escribirlo a la izquierda de `==`
- Esperar que busque en las subclases: solo mira el tipo esperado. Con `OperationResult` como contexto,
  `.new` no encuentra el constructor de `Success`
- Usarlo en un paquete con `sdk` anterior a 3.10

## 📚 Recursos Adicionales

- [dart.dev — Dot shorthands](https://dart.dev/language/dot-shorthands)

## ✅ Checklist de Verificación

Antes de continuar a las prácticas, verifica que entiendes:

- [ ] De dónde sale el tipo que se omite
- [ ] Cómo se escribe el atajo del constructor sin nombre
- [ ] Dos casos en los que el compilador no puede resolverlo
