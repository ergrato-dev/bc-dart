#!/usr/bin/env bash
# Comprueba la forma del repositorio: nombres de carpeta, enlaces relativos, índice, SVG y normas.
# Uso: ./scripts/verificar-enlaces.sh   (sale con 1 si hay algún problema)
set -euo pipefail
cd "$(dirname "$0")/.."
fail=0
bad() { echo "$1"; fail=1; }

echo "== 1. Nombres de carpeta =="
for d in bootcamp/week-*/; do
  [[ "$(basename "$d")" =~ ^week-[0-9]{2}-[a-z0-9_]+$ ]] || bad "NOMBRE INVÁLIDO: $d"
done

echo "== 2. Enlaces relativos =="
# ponytail: quita los bloques de código y busca "](...)"; no entiende URLs con paréntesis.
while IFS= read -r f; do
  while IFS= read -r link; do
    clean="${link%%#*}"; clean="${clean%% *}"
    [[ -z "$clean" || "$clean" =~ ^(https?:|mailto:|/) ]] && continue
    [[ -e "$(dirname "$f")/$clean" ]] || bad "ENLACE ROTO: $f -> $link"
  done < <(awk '/^```/{c=!c; next} !c' "$f" | sed -E 's/`[^`]*`//g' | { grep -oE '\]\([^)]+\)' || true; } | sed -E 's/^\]\(//;s/\)$//')
done < <(git ls-files --cached --others --exclude-standard '*.md' | grep -v '^\.github/prompts/')

echo "== 3. Semanas publicadas =="
# Publicada = enlazada en el índice. No puede quedar a medias.
while IFS= read -r week; do
  if grep -rlE 'Contenido en desarrollo' "bootcamp/$week" --include='*.md'; then bad "PUBLICADA A MEDIAS: $week"; fi
  for f in 3-proyecto/README.md rubrica-evaluacion.md; do
    grep -q 'uso-ia:inicio' "bootcamp/$week/$f" || bad "SIN AVISO uso-ia: $week/$f"
  done
done < <(grep -oE '\[[0-9]{2}\]\(week-[^/]+' bootcamp/README.md | sed 's/.*(//')

echo "== 4. SVG =="
while IFS= read -r svg; do
  python3 -I -c "import sys, xml.dom.minidom as m; m.parse(sys.argv[1])" "$svg" 2>/dev/null || bad "SVG MAL FORMADO: $svg"
  git grep -qF --untracked "$(basename "$svg")" -- '*.md' || bad "SVG SIN ENLAZAR: $svg"
done < <(find bootcamp assets -name '*.svg')

echo "== 5. Prohibidos =="
while IFS= read -r d; do bad "CARPETA PROHIBIDA: $d"; done < <(find bootcamp -type d -name solution)
[[ -e docs/dominios.md ]] && bad "PROHIBIDO: docs/dominios.md"
while IFS= read -r hit; do bad "ETIQUETA MÓVIL O SIN DIGEST: $hit"; done < <(grep -rnE '^FROM ' --include=Dockerfile . | grep -v '@sha256:' || true)
while IFS= read -r hit; do bad "RANGO EN pubspec: $hit"; done < <(grep -rnE '^  (test|lints|args|path|mocktail): *[\^>]' --include=pubspec.yaml . || true)
while IFS= read -r hit; do bad "IMPORT DE FLUTTER: $hit"; done < <(grep -rn "import 'package:flutter" --include='*.dart' bootcamp || true)

[[ "$fail" -eq 0 ]] && echo "OK: sin problemas."
exit "$fail"
