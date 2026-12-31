# Versión exacta y digest fijos (ver docs/stack-versions.md): nunca una etiqueta móvil.
FROM dart:3.14.3@sha256:31b42c0bb0560957418577584c6f4d58f18dd418732a44e44e37b87799e67222

WORKDIR /app
COPY pubspec.* ./
RUN dart pub get

COPY . .

CMD ["dart", "run", "bin/main.dart"]
