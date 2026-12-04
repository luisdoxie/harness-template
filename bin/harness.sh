#!/bin/sh
# harness bootstrap|sync|audit <proyecto>   — POSIX sh (funciona con dash, bash y Git Bash)
set -eu
SEED="$(cd "$(dirname "$0")/.." && pwd)/seed"
cmd="${1:-}"; dest="${2:-}"
if [ -z "$cmd" ] || [ -z "$dest" ]; then echo "uso: harness.sh bootstrap|sync|audit <proyecto>"; exit 1; fi

gen_copy() {  # copia generada de las reglas en la raíz
  { echo "<!-- ARCHIVO GENERADO desde .agents/AGENTS.md por harness. NO EDITAR: se pisa. -->"; cat "$dest/.agents/AGENTS.md"; } > "$dest/AGENTS.md"
}

case "$cmd" in
  bootstrap)
    if [ -d "$dest" ] && [ -n "$(ls -A "$dest" 2>/dev/null)" ]; then echo "ERROR: $dest ya existe y no está vacío. Usá 'sync'."; exit 1; fi
    mkdir -p "$dest"; cp -R "$SEED"/. "$dest"/
    chmod +x "$dest"/.agents/hooks/*.sh "$dest"/.agents/tests/*.sh 2>/dev/null || true
    gen_copy; echo "Proyecto creado en $dest. Siguiente: sh bin/harness.sh audit $dest" ;;
  sync)
    [ -d "$dest" ] || { echo "ERROR: $dest no existe. Usá 'bootstrap'."; exit 1; }
    n=0
    for f in $(cd "$SEED" && find . -type f); do
      if [ ! -e "$dest/$f" ]; then mkdir -p "$dest/$(dirname "$f")"; cp "$SEED/$f" "$dest/$f"; echo "  + $f"; n=$((n+1)); fi
    done
    gen_copy; echo "Sync: $n archivo(s) nuevo(s); lo personalizado no se tocó." ;;
  audit)
    [ -d "$dest" ] || { echo "ERROR: $dest no existe."; exit 1; }
    echo "Auditoría de $dest — $(date '+%Y-%m-%d %H:%M')"
    miss=0
    for f in $(cd "$SEED" && find . -type f); do
      if [ ! -e "$dest/$f" ]; then echo "  FALTA   $f"; miss=$((miss+1)); fi
    done
    todo=0
    for f in $(cd "$dest" && find . -type f -name '*.md' -not -path './.git/*' -not -path './node_modules/*'); do
      c=$(grep -c 'TODO' "$dest/$f" 2>/dev/null || true)
      if [ "${c:-0}" -gt 0 ]; then echo "  TODO x$c  $f"; todo=$((todo+c)); fi
    done
    lec=$(grep -c '^- Cuando' "$dest/.agents/memory/LECCIONES.md" 2>/dev/null || true)
    log=0; [ -f "$dest/.agents/hooks.log" ] && log=$(wc -l < "$dest/.agents/hooks.log" | tr -d ' ')
    echo "Resumen: faltan=$miss  TODO=$todo  lecciones=${lec:-0}  lineas_hooks.log=$log"
    if [ "$miss" -eq 0 ] && [ "$todo" -eq 0 ]; then echo "ESTADO: completo"; else echo "ESTADO: incompleto"; fi ;;
  *) echo "comando desconocido: $cmd"; exit 1 ;;
esac
