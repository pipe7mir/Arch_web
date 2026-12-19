#!/usr/bin/env bash
# Instala arch-web y su compañera vibe-ui-designer como skills globales.
# Uso: ./install.sh [claude|antigravity|all]   (por defecto: all)
set -euo pipefail

REPO="$(cd "$(dirname "$0")" && pwd)"
TARGET="${1:-all}"

link() {
  local dest_dir="$1"
  mkdir -p "$dest_dir"
  ln -sfn "$REPO" "$dest_dir/arch-web"
  ln -sfn "$REPO/companions/vibe-ui-designer" "$dest_dir/vibe-ui-designer"
  echo "✔ $dest_dir/{arch-web,vibe-ui-designer}"
}

case "$TARGET" in
  claude)      link "$HOME/.claude/skills" ;;
  antigravity) link "$HOME/.gemini/config/skills" ;;
  all)         link "$HOME/.claude/skills"; link "$HOME/.gemini/config/skills" ;;
  *) echo "Uso: $0 [claude|antigravity|all]"; exit 1 ;;
esac

echo "Abre una sesión nueva para que el asistente cargue las skills."
