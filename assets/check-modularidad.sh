#!/usr/bin/env bash
# check-modularidad.sh · arch-web
# Revisa tamaño de archivos, estilos en línea y texto escrito a mano en componentes.
# Uso: bash scripts/check-modularidad.sh [carpeta=src]   (sale con código 1 si hay ❌; úsalo en la CI)
# Para excluir una línea a propósito, añade el comentario: check-ignore
set -u
DIR="${1:-src}"
[ -d "$DIR" ] || { echo "No existe la carpeta $DIR"; exit 2; }
ERR=0; WARN=0

limite() { # $1 ruta → imprime "objetivo maximo tipo"
  case "$1" in
    *.css|*.scss) echo "200 300 CSS" ;;
    */app/*/page.*|*/app/page.*|*/app/*/layout.*|*/app/layout.*|*/pages/*|*/routes/*) echo "80 150 ruta" ;;
    *.tsx|*.jsx|*.vue|*.astro|*.svelte) echo "150 250 componente" ;;
    *) echo "120 200 lógica" ;;
  esac
}

ARCHIVOS=$(find "$DIR" -type f \( -name '*.ts' -o -name '*.tsx' -o -name '*.js' -o -name '*.jsx' -o -name '*.vue' \
  -o -name '*.astro' -o -name '*.svelte' -o -name '*.css' -o -name '*.scss' \) \
  -not -path '*/node_modules/*' -not -path '*/.next/*' -not -path '*/dist/*' -not -name '*.d.ts' \
  -not -name '*.test.*' -not -name '*.spec.*' | sort)

echo "== Tamaño de archivos =="
for f in $ARCHIVOS; do
  n=$(wc -l < "$f" | tr -d ' ')
  set -- $(limite "$f"); obj=$1; max=$2; tipo=$3
  if [ "$n" -gt "$max" ]; then echo "❌ $f — $n líneas ($tipo, máx. $max): divídelo"; ERR=$((ERR+1))
  elif [ "$n" -gt "$obj" ]; then echo "⚠️  $f — $n líneas ($tipo, objetivo $obj)"; WARN=$((WARN+1)); fi
done

UI=$(echo "$ARCHIVOS" | grep -E '\.(tsx|jsx|vue|astro|svelte)$' || true)

echo "== Estilos en línea estáticos =="
if [ -n "$UI" ]; then
  INLINE=$(grep -nE 'style=\{\{|style="' $UI 2>/dev/null | grep -vE "check-ignore|style=\{\{[[:space:]]*['\"]--" || true)
  if [ -n "$INLINE" ]; then echo "$INLINE" | sed 's/^/❌ /'; ERR=$((ERR+$(echo "$INLINE" | wc -l | tr -d ' '))); fi
fi

echo "== Texto escrito a mano (debe venir de content/) =="
if [ -n "$UI" ]; then
  TEXTO=$(grep -nE '>[[:space:]]*[[:alpha:]¿¡][^<>{}]*[[:space:]][[:alpha:]][^<>{}]*<|placeholder="[^"{]+"' $UI 2>/dev/null \
    | grep -v 'check-ignore' || true)
  if [ -n "$TEXTO" ]; then echo "$TEXTO" | sed 's/^/❌ /'; ERR=$((ERR+$(echo "$TEXTO" | wc -l | tr -d ' '))); fi
fi

echo "== Resultado: $ERR ❌ · $WARN ⚠️ =="
[ "$ERR" -eq 0 ]
