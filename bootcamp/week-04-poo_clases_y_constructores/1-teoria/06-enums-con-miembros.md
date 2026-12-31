# Enums con Miembros

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Por qué un `enum` es más seguro que un `String` para un conjunto cerrado de valores
- Cómo agregar campos, constructor y métodos a un `enum`
- Cómo aprovechar que `switch` revisa todos los casos
- Cómo convertir un texto externo en un valor del `enum`

## 📋 Conceptos Clave

### 1. Un conjunto cerrado de valores

En la semana 3, `status` era un `String`: nada impedía escribir `'Disponble'`. Un `enum` convierte ese error
en un error de compilación.

```dart
enum LoanStatus { active, returned, overdue }

void main() {
  const status = LoanStatus.active;

  print(status); // LoanStatus.active
  print(status.name); // active
  print(status.index); // 0
  print(LoanStatus.values.length); // 3
}
```

Todo `enum` trae `values` (la lista completa, en orden de declaración), `name` e `index`. No guardes `index`
en archivos ni bases de datos: cambia si reordenas los valores. Guarda `name`.

### 2. Campos y constructor

```dart
enum MemberType {
  student('Estudiante', 15),
  teacher('Docente', 30),
  external('Externo', 7);

  const MemberType(this.label, this.loanDays);

  final String label;
  final int loanDays;
}

void main() {
  for (final type in MemberType.values) {
    print('${type.label}: ${type.loanDays} días');
  }
}
```

Cada valor llama al constructor con sus datos. Hay tres reglas:

- El último valor termina en `;` cuando siguen miembros
- El constructor es `const`
- Todos los campos son `final`

> 💡 **Comparación con otros lenguajes**: se parece al `enum` de Java. En TypeScript o C#, un `enum` solo
> asocia un número o un texto a cada nombre.

### 3. Métodos y getters

```dart
enum LoanStatus {
  active,
  returned,
  overdue;

  bool get needsAction => this == LoanStatus.overdue;

  int fineFor(int daysLate) => needsAction ? daysLate * 500 : 0;
}

void main() {
  print(LoanStatus.overdue.fineFor(3)); // 1500
  print(LoanStatus.active.fineFor(3)); // 0
}
```

La regla de negocio vive junto al valor y no se repite en cada lugar que lo usa.

### 4. `switch` revisa todos los casos

```dart
enum LoanStatus { active, returned, overdue }

String messageFor(LoanStatus status) => switch (status) {
  LoanStatus.active => 'En préstamo',
  LoanStatus.returned => 'Devuelto',
  LoanStatus.overdue => 'Vencido',
};

void main() {
  print(messageFor(LoanStatus.overdue)); // Vencido
}
```

No hace falta un caso `_`. Si mañana agregas `lost`, el analizador señala cada `switch` incompleto. Con `_`
perderías ese aviso.

### 5. De texto a `enum`

```dart
enum LoanStatus {
  active,
  returned,
  overdue;

  static LoanStatus parse(String? raw) =>
      LoanStatus.values.asNameMap()[raw] ?? LoanStatus.active;
}

void main() {
  print(LoanStatus.values.byName('returned')); // LoanStatus.returned
  print(LoanStatus.parse('overdue')); // LoanStatus.overdue
  print(LoanStatus.parse('???')); // LoanStatus.active
}
```

`byName` lanza `ArgumentError` si el nombre no existe. Úsalo cuando el dato es tuyo. Para datos externos,
`asNameMap()` devuelve `null` y tú decides qué hacer.

## ⚠️ Errores Comunes

- Olvidar el `;` después del último valor cuando hay campos o métodos
- Guardar `index` en lugar de `name`
- Agregar `_` a un `switch` sobre un `enum` propio y perder el aviso de casos faltantes
- Usar `byName` con texto que escribió un usuario

## 📚 Recursos Adicionales

- [dart.dev — Enums](https://dart.dev/language/enums)
- [api.dart.dev — Enum](https://api.dart.dev/dart-core/Enum-class.html)

## ✅ Checklist de Verificación

Antes de continuar a las prácticas, verifica que entiendes:

- [ ] Qué ventaja tiene un `enum` sobre un `String`
- [ ] Qué exige el constructor de un `enum`
- [ ] Cuándo usar `byName` y cuándo `asNameMap()`
