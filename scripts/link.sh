#!/usr/bin/env bash
# Leagă ~/.claude (WSL) la repo-ul claude-config. Idempotent.
# Importă în repo ce există deja în ~/.claude, face backup, pune symlink-uri.
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DST="$HOME/.claude"
TS="$(date +%Y%m%d-%H%M%S)"
mkdir -p "$DST"

info() { printf '  %s\n' "$*"; }
warn() { printf '  ⚠ %s\n' "$*"; }

link_dir() {
  local n="$1" s="$SRC/$1" d="$DST/$1"
  echo "[$n]"
  mkdir -p "$s"
  if [ -L "$d" ]; then
    [ "$(readlink -f "$d")" = "$(readlink -f "$s")" ] && { info "ok (deja legat)"; return; }
    rm "$d"
  elif [ -d "$d" ]; then
    # import fără suprascriere; semnalează conflictele
    while IFS= read -r -d '' f; do
      rel="${f#$d/}"
      if [ -e "$s/$rel" ] && ! cmp -s "$f" "$s/$rel"; then
        warn "conflict: $n/$rel diferă — păstrat cel din repo; vechiul e în backup"
      fi
    done < <(find "$d" -type f -print0)
    cp -rn "$d/." "$s/"
    mv "$d" "$d.bak.$TS"
    info "importat în repo, backup: $d.bak.$TS"
  fi
  ln -s "$s" "$d"
  info "legat → $s"
}

link_file() {
  local n="$1" s="$SRC/$1" d="$DST/$1"
  echo "[$n]"
  if [ -L "$d" ]; then
    [ "$(readlink -f "$d")" = "$(readlink -f "$s")" ] && { info "ok (deja legat)"; return; }
    rm "$d"
  elif [ -f "$d" ]; then
    if [ ! -e "$s" ]; then
      cp "$d" "$s"; info "importat în repo"
    elif ! cmp -s "$d" "$s"; then
      warn "diferă de versiunea din repo — compară: diff $d.bak.$TS $s"
    fi
    mv "$d" "$d.bak.$TS"
    info "backup: $d.bak.$TS"
  fi
  if [ -e "$s" ]; then ln -s "$s" "$d"; info "legat → $s"; else info "absent în repo și în ~/.claude — sărit"; fi
}

echo "Repo: $SRC"
echo "Țintă: $DST"
for x in agents skills commands; do link_dir "$x"; done
for x in CLAUDE.md settings.json; do link_file "$x"; done
echo
echo "Gata. Verifică: ls -la ~/.claude ; apoi în claude: /agents, /memory"
