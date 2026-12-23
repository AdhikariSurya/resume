#!/usr/bin/env bash
# Auto-recompile latex.tex whenever it changes.
set -euo pipefail
cd "$(dirname "$0")"

compile() {
  echo "[$(date +%H:%M:%S)] Compiling…"
  if tectonic latex.tex; then
    echo "[$(date +%H:%M:%S)] Done → latex.pdf"
  else
    echo "[$(date +%H:%M:%S)] Compile failed"
  fi
}

compile
echo "Watching latex.tex — save to refresh preview"
fswatch -o latex.tex | while read -r _; do
  compile
done
