#!/usr/bin/env bash
# Comprueba las prácticas y el proyecto de una semana en una copia temporal:
#   1. Cada práctica analiza limpia tal cual, y descomentada además se ejecuta sin errores.
#   2. El starter del proyecto analiza limpio y sus tests FALLAN (el aprendiz tiene trabajo).
#   3. Con la solución de bc-instructor, si está clonado al lado, el proyecto corre y los tests PASAN.
# Uso: ./scripts/compilar-starters.sh week-02
set -euo pipefail

week="${1:?Uso: $0 week-NN}"
root="$(cd "$(dirname "$0")/.." && pwd)"
dir=$(find "$root/bootcamp" -maxdepth 1 -type d -name "${week}-*" | head -n1)
[[ -n "$dir" ]] || { echo "No existe bootcamp/${week}-*"; exit 1; }

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
fail=0

# Muestra la salida solo si el comando falla.
quiet() { local out; out=$("$@" 2>&1) || { printf '%s\n' "$out" | tail -n 5; return 1; }; }

for practice in "$dir"/2-practicas/*/starter; do
  [[ -d "$practice" ]] || continue
  name="$(basename "$(dirname "$practice")")"
  work="$tmp/$name"
  mkdir -p "$work"
  cp "$root"/{pubspec.yaml,pubspec.lock,analysis_options.yaml} "$work"/
  cp -r "$practice"/. "$work"/
  cd "$work"
  quiet dart pub get --enforce-lockfile
  quiet dart analyze || { echo "❌ $name: no analiza limpia tal cual"; fail=1; continue; }
  # Descomenta el código: deja solo separadores, títulos de paso e instrucciones.
  # La cabecera (hasta la primera línea vacía) no se toca.
  find . -name '*.dart' -not -path './.dart_tool/*' -exec \
    sed -i -E '1,/^$/!{/^ *\/\/ (=====|PASO|Descomenta|✗)/!s#^( *)// ?([^/]|$)#\1\2#}' {} +
  # Si la práctica trae un defecto que el aprendiz corrige, aplica aquí su corrección.
  [[ -f "$root/scripts/correcciones/$(basename "$dir")-$name.sed" ]] &&
    find lib -name '*.dart' -exec sed -i -E -f "$root/scripts/correcciones/$(basename "$dir")-$name.sed" {} +
  if quiet dart analyze --no-fatal-warnings &&
    { [[ ! -f main.dart ]] || quiet dart run --enable-asserts main.dart; } &&
    { [[ ! -d test ]] || quiet dart test; }; then
    echo "✅ $name"
  else
    echo "❌ $name: descomentada no funciona"; fail=1
  fi
done

work="$tmp/proyecto"
cp -r "$dir/3-proyecto/starter" "$work"
cd "$work"
quiet dart pub get --enforce-lockfile
quiet dart analyze || { echo "❌ proyecto: el starter no analiza limpio"; fail=1; }
if [[ -d test ]] && dart test >/dev/null 2>&1; then
  echo "❌ proyecto: los tests ya pasan sin resolver nada"; fail=1
fi

solution="$root/../bc-instructor/bc-dart/$(basename "$dir")/3-proyecto"
if [[ ! -d "$solution" ]]; then
  echo "⚠️  proyecto: starter revisado; sin solución del instructor en $solution"
else
  cp -r "$solution"/. "$work"/
  if quiet dart analyze && quiet dart run bin/main.dart && { [[ ! -d test ]] || quiet dart test; }; then
    echo "✅ proyecto"
  else
    echo "❌ proyecto: la solución del instructor no pasa"; fail=1
  fi
fi

exit "$fail"
