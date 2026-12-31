# 📦 Versiones del Stack — Bootcamp Dart

Versiones exactas, comprobadas el 2026-12-30. No se cambian a mitad de una cohorte.

## Core

| Tecnología | Versión | Publicada | Notas |
|---|---|---|---|
| Imagen Docker `dart` | 3.14.3, con digest | 2026-12-11 | Fijada en cada `Dockerfile` |
| Dart SDK local | 3.12 o superior, menor que 4 | 3.12.0: 2026-05-20 | `environment.sdk: ^3.12.0` |
| Docker | 27+ | — | |
| Docker Compose | 2.31+ | — | |

La imagen lleva versión **y** digest: una etiqueta se puede volver a publicar con otro contenido, el digest
no.

## Paquetes

| Paquete | Versión | Publicada | Desde | Rol |
|---|---|---|---|---|
| `lints` | 6.1.0 | 2026-01-30 | S01 | Reglas de `dart analyze` |
| `test` | 1.34.0 | 2026-12-08 | S02 | Tests dados; se escriben propios en S10 |
| `mocktail` | 1.0.5 | 2026-04-10 | S10 | Dobles de prueba |
| `args` | 2.7.0 | 2025-03-12 | S11 | Argumentos de CLI |
| `path` | 1.9.1 | 2024-10-17 | S11 | Rutas multiplataforma |

## Política

- **Versión exacta, nunca un rango ni una etiqueta móvil** (`stable`, `latest`, `any`).
- **Nunca una versión con menos de 7 días.** Los paquetes comprometidos suelen detectarse y retirarse en ese
  plazo.
- El `pubspec.lock` de cada starter se versiona: fija también las dependencias indirectas.
  `dart pub get --enforce-lockfile` falla si no coincide.
- Las GitHub Actions se fijan por SHA.

## Cómo actualizar

1. Consulta la fecha en `https://pub.dev/packages/<paquete>/versions` y descarta lo que tenga menos de 7 días.
2. Cambia la versión en los `pubspec.yaml` y corre `dart pub get`.
3. Revisa los avisos de seguridad que muestra `dart pub get` y la salida de `dart pub outdated`.
4. Corre `./scripts/compilar-starters.sh week-NN` en cada semana afectada.
5. Actualiza esta tabla.

Auditoría completa al inicio de cada cohorte.
