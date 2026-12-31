# Dependencias y Versiones

## 🎯 Objetivos

Al finalizar este archivo, comprenderás:

- Cómo leer un número de versión y un rango `^`
- Para qué sirve `pubspec.lock`
- Cómo revisar un paquete antes de agregarlo
- Cómo actualizar sin sorpresas

## 📋 Conceptos Clave

### 1. Dos clases de dependencia

- `dependencies`: las necesita tu programa para funcionar
- `dev_dependencies`: solo tu trabajo diario (`test`, `lints`). No llegan a quien usa tu paquete

### 2. Versiones y rangos

`MAYOR.MENOR.PARCHE`, por ejemplo `2.7.0`: el parche corrige, la menor agrega sin romper y la mayor puede romper.

| Escribes | Acepta |
|---|---|
| `2.7.0` | solo esa |
| `^2.7.0` | desde 2.7.0 y menor que 3.0.0 |
| `^0.3.1` | desde 0.3.1 y menor que 0.4.0 |
| `any` | cualquiera: no lo uses |

En este bootcamp las aplicaciones fijan la versión **exacta**: todos ven lo mismo, y una versión nueva entra
cuando alguien la revisa, no sola.

Un paquete publicado para otros sí usa rangos. Si dos paquetes exigen versiones exactas distintas de un tercero, no
se pueden usar juntos.

### 3. El `pubspec.lock`

El `pubspec.yaml` dice lo que pides; el `pubspec.lock`, lo que se resolvió, incluidas las dependencias de tus
dependencias y el hash de cada una.

- En una aplicación, súbelo a git
- `dart pub get` lo respeta mientras cumpla el `pubspec.yaml`
- `dart pub get --enforce-lockfile` falla si no coincide. Es el que se usa en integración continua

### 4. Antes de agregar un paquete

Instalar un paquete es ejecutar código de otra persona con tus permisos. Hay ataques que publican una versión
maliciosa de un paquete conocido, o uno con un nombre casi igual. Revisa:

1. **¿Lo necesitas?** Tal vez son diez líneas o ya está en el SDK
2. **Nombre exacto y publicador verificado** en `pub.dev`
3. **Fecha de la versión**: espera al menos 7 días. Las versiones maliciosas suelen detectarse y retirarse antes
4. **Mantenimiento**: última publicación, incidencias abiertas
5. **Licencia** compatible con tu proyecto

Después agrégalo con versión exacta:

```bash
dart pub add args:2.7.0
dart pub add dev:mocktail:1.0.5
```

### 5. Mantener

```bash
dart pub deps       # árbol completo, con las indirectas
dart pub outdated   # qué tiene versión más nueva
dart pub get        # también avisa si una versión tiene un aviso de seguridad
```

`dart pub outdated` muestra cuatro columnas: *Current*, la instalada; *Upgradable*, la máxima que permite tu
`pubspec.yaml`; *Resolvable*, la máxima compatible con lo demás; y *Latest*, la última publicada.

Actualiza de a un paquete: cambia la versión, lee su *changelog*, corre `dart analyze` y `dart test`, y súbelo en un
commit propio. Si algo se rompe, sabes qué fue.

## ⚠️ Errores Comunes

- Usar `any` o un rango abierto en una aplicación
- No subir el `pubspec.lock` de una aplicación
- Poner `test` en `dependencies`
- Actualizar todo a la vez y no saber qué se rompió
- Agregar un paquete para algo que el SDK ya hace

## 📚 Recursos Adicionales

- [dart.dev — Package dependencies](https://dart.dev/tools/pub/dependencies)
- [dart.dev — dart pub outdated](https://dart.dev/tools/pub/cmd/pub-outdated)
- [dart.dev — Security advisories](https://dart.dev/tools/pub/security-advisories)

## ✅ Checklist de Verificación

Antes de continuar, verifica que entiendes:

- [ ] Qué acepta `^0.3.1`
- [ ] Qué garantiza `--enforce-lockfile`
- [ ] Las cinco revisiones antes de agregar un paquete
