# Modificadores de Clase

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Qué permite una clase sin modificadores y por qué a veces es demasiado
- Qué restringen `interface`, `base` y `final`
- Cómo declarar un contrato puro con `abstract interface class`
- Por qué las restricciones solo se notan desde otro archivo

## 📋 Conceptos Clave

### 1. Una clase normal lo permite todo

Cualquiera que importe una clase sin modificadores puede crear instancias, heredar de ella con `extends` e
implementarla con `implements`. Cada permiso es un compromiso: si alguien implementa tu clase y mañana le
agregas un método, su código deja de compilar.

Los modificadores declaran qué usos aceptas:

| Declaración | Instanciar | `extends` | `implements` |
|---|:--:|:--:|:--:|
| `class` | Sí | Sí | Sí |
| `abstract class` | No | Sí | Sí |
| `interface class` | Sí | No | Sí |
| `abstract interface class` | No | No | Sí |
| `base class` | Sí | Sí | No |
| `final class` | Sí | No | No |

La tabla vale **desde otra biblioteca**, es decir, desde otro archivo. Dentro del mismo archivo, `interface`,
`base` y `final` no impiden heredar ni implementar.

### 2. `abstract interface class`: un contrato puro

```dart
abstract interface class Notifier {
  void send(String message);
}

class ConsoleNotifier implements Notifier {
  @override
  void send(String message) => print('Aviso: $message');
}

void main() {
  final Notifier notifier = ConsoleNotifier();
  notifier.send('Tu libro vence mañana');
}
```

Dice "implementa esto, no heredes de esto". Es lo más parecido a la `interface` de Java o TypeScript.

### 3. `base`: heredar sí, implementar no

```dart
base class LoanPolicy {
  int get maxDays => 15;

  bool allows(int days) => days > 0 && days <= maxDays;
}

final class TeacherPolicy extends LoanPolicy {
  @override
  int get maxDays => 30;
}

void main() {
  print(LoanPolicy().allows(20)); // false
  print(TeacherPolicy().allows(20)); // true
}
```

`base` garantiza que todo `LoanPolicy` pasó por su constructor y conserva su implementación de `allows`, salvo
que una subclase la sobrescriba. Con `implements`, alguien podría reescribirlo todo y saltarse la regla.

La garantía se transmite: quien hereda de una clase `base` debe ser `base`, `final` o `sealed`.

### 4. `final`: usar sí, derivar no

```dart
final class Receipt {
  const Receipt(this.title, this.days);

  final String title;
  final int days;

  String get line => '$title — $days días';
}

void main() {
  print(const Receipt('Dune', 15).line);
}
```

Desde otro archivo nadie puede heredar de `Receipt` ni implementarla. Puedes agregarle miembros más adelante
sin romper código ajeno.

> 💡 **Comparación con otros lenguajes**: `final class` equivale a `final class` de Java o `sealed class` de C#.
> En Dart, `sealed` significa otra cosa: una familia cerrada de subtipos que `switch` puede revisar completa.
> Lo verás en la semana 6.

### 5. `mixin class`: clase y mixin a la vez

```dart
mixin class Loggable {
  void log(String text) => print('[log] $text');
}

class Catalog with Loggable {}

class Audit extends Loggable {}

void main() {
  Catalog().log('abierto');
  Audit().log('iniciada');
}
```

Una `class` normal no se puede usar con `with`. `mixin class` permite ambos usos. Es poco frecuente: prefiere
`mixin` si solo vas a mezclar.

### 6. Cuál elegir

- **Contrato** que otros cumplen: `abstract interface class`
- **Comportamiento** que otros amplían: `abstract class` o `base class`
- **Dato o servicio** que solo se usa: `final class`
- **Código de tu propio programa**, sin terceros: `class` basta. Los modificadores aportan más en paquetes
  compartidos

## ⚠️ Errores Comunes

- Probar el modificador en el mismo archivo y creer que no funciona
- Heredar de una clase `base` sin marcar la subclase como `base`, `final` o `sealed`
- Confundir `final class` con un campo `final`: la clase `final` puede tener campos mutables
- Poner modificadores a todo sin un motivo

## 📚 Recursos Adicionales

- [dart.dev — Class modifiers](https://dart.dev/language/class-modifiers)
- [dart.dev — Class modifiers for API maintainers](https://dart.dev/language/class-modifiers-for-apis)
- [dart.dev — Class modifiers reference](https://dart.dev/language/modifier-reference)

## ✅ Checklist de Verificación

Antes de continuar a las prácticas, verifica que entiendes:

- [ ] Qué permite y qué impide cada fila de la tabla
- [ ] Por qué las restricciones se aplican desde otro archivo
- [ ] Qué modificador usarías para un contrato y cuál para un dato
