# Igualdad y `hashCode`

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Qué compara `==` cuando no lo sobrescribes
- Cómo definir igualdad por valor con `==` y `hashCode`
- Por qué `Set` y `Map` dependen de los dos
- Cómo cambiar un objeto inmutable con `copyWith`

## 📋 Conceptos Clave

### 1. Por defecto se compara la identidad

```dart
class Book {
  Book(this.isbn, this.title);

  final String isbn;
  final String title;
}

void main() {
  final a = Book('978-1', 'Dune');
  final b = Book('978-1', 'Dune');
  final sameAsA = a;

  print(a == b); // false: son dos objetos distintos
  print(a == sameAsA); // true: es el mismo objeto
}
```

El `==` heredado de `Object` responde "¿es el mismo objeto?", igual que `identical(a, b)`. No mira los campos.

> 💡 **Comparación con otros lenguajes**: en Java comparas identidad con `==` y valor con `equals()`. En Dart
> usas `==` para el valor, si lo sobrescribes, e `identical()` para la identidad.

### 2. Definir igualdad por valor

```dart
class Book {
  const Book(this.isbn, this.title);

  final String isbn;
  final String title;

  @override
  bool operator ==(Object other) => other is Book && other.isbn == isbn && other.title == title;

  @override
  int get hashCode => Object.hash(isbn, title);
}

void main() {
  final a = Book('978-1', 'Dune');
  final b = Book('978-1', 'Dune');

  print(a == b); // true
  print(identical(a, b)); // false: siguen siendo dos objetos
}
```

El parámetro es `Object`, no `Book`, porque cualquier objeto se puede comparar con cualquier otro.
`other is Book` descarta los demás tipos y, a la vez, permite leer `other.isbn` sin conversión.

### 3. `==` y `hashCode` van juntos

`Set` y `Map` buscan primero por `hashCode` y solo después comparan con `==`. La regla es:

> Si `a == b`, entonces `a.hashCode == b.hashCode`.

Lo contrario no se exige: dos objetos distintos pueden compartir `hashCode`.

```dart
class Isbn {
  const Isbn(this.value);

  final String value;

  @override
  bool operator ==(Object other) => other is Isbn && other.value == value;

  @override
  int get hashCode => value.hashCode;
}

void main() {
  final seen = {Isbn('978-1'), Isbn('978-2')};
  final copies = {Isbn('978-1'): 3};

  print(seen.contains(Isbn('978-1'))); // true
  print(copies[Isbn('978-1')]); // 3
}
```

Si sobrescribes solo `==`, `contains` puede devolver `false` para un elemento que sí está. El analizador lo
avisa con la regla `hash_and_equals`.

### 4. Elegir qué campos definen la igualdad

- **Valor**: importan todos los campos. Un ISBN, una fecha o un precio son iguales si su contenido lo es.
- **Entidad**: importa el identificador. Un libro del catálogo sigue siendo el mismo aunque cambie su stock.

Usa solo campos `final` en `hashCode`. Si un campo cambia mientras el objeto está en un `Set`, el `Set` lo
busca en el lugar equivocado y no lo encuentra.

### 5. `copyWith`: cambiar sin mutar

```dart
class Loan {
  const Loan(this.title, this.days);

  final String title;
  final int days;

  Loan copyWith({String? title, int? days}) => Loan(title ?? this.title, days ?? this.days);
}

void main() {
  const loan = Loan('Dune', 15);
  final extended = loan.copyWith(days: 30);

  print(loan.days); // 15: el original no cambia
  print('${extended.title}: ${extended.days}'); // Dune: 30
}
```

`copyWith` devuelve un objeto nuevo con los campos que indiques y copia los demás. Con esta forma no se puede
volver a poner un campo en `null`: `null` significa "no lo cambies".

## ⚠️ Errores Comunes

- Sobrescribir `==` y olvidar `hashCode`
- Declarar `operator ==(Book other)`: no compila, el parámetro debe ser `Object`
- Incluir un campo mutable en `hashCode`
- Esperar que dos listas con el mismo contenido sean iguales: `[1] == [1]` es `false`

## 📚 Recursos Adicionales

- [dart.dev — Effective Dart: Equality](https://dart.dev/effective-dart/design#equality)
- [api.dart.dev — Object.hash](https://api.dart.dev/dart-core/Object/hash.html)
- [dart.dev — hash_and_equals](https://dart.dev/tools/linter-rules/hash_and_equals)

## ✅ Checklist de Verificación

Antes de continuar a las prácticas, verifica que entiendes:

- [ ] Qué compara `==` si no lo sobrescribes
- [ ] Por qué `==` y `hashCode` se escriben juntos
- [ ] Cuándo comparar todos los campos y cuándo solo el identificador
