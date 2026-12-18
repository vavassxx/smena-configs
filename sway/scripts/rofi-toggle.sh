#!/usr/bin/env bash
# Toggle rofi per-shortcut. If the menu for this shortcut is open, close it.
# Otherwise close any other rofi instance and launch this one.
set -euo pipefail

name="${1:?usage: rofi-toggle.sh <name> <rofi args...>}"
shift

runtime_dir="${XDG_RUNTIME_DIR:-/tmp}"
pidfile="$runtime_dir/rofi-${name}.pid"

# If this specific menu is running -> close it (toggle off)
if [[ -f "$pidfile" ]]; then
  pid="$(cat "$pidfile" 2>/dev/null || true)"
  if [[ -n "$pid" ]] && kill -0 "$pid" 2>/dev/null; then
    kill "$pid" 2>/dev/null || true
    rm -f "$pidfile"
    exit 0
  fi
  rm -f "$pidfile"
fi

# Close any other rofi instance (avoid conflicts) but don't toggle-off our target
for other in "$runtime_dir"/rofi-*.pid; do
  [[ -f "$other" ]] || continue
  opid="$(cat "$other" 2>/dev/null || true)"
  if [[ -n "$opid" ]] && kill -0 "$opid" 2>/dev/null; then
    kill "$opid" 2>/dev/null || true
  fi
  rm -f "$other"
done

exec rofi -pid "$pidfile" "$@"
