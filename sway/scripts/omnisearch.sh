#!/usr/bin/env bash
# Universal quick search (Meta+S) — rofi-based (ready-made UI), with web/file fallback.
set -euo pipefail

HOME_DIR="$HOME"
ROFI_THEME="$HOME/.config/rofi/omnisearch.rasi"

# A small action menu via rofi; when user types something not in the list, we handle it.
# We combine: drun is handled separately by rofi modes; here we provide a unified "search" prompt
# that can launch apps (via rofi drun), search files, or fall back to web.
# Approach: show rofi in combi-like custom script mode + drun via modes.

# Use rofi's built-in modes for a polished experience, plus a custom script mode for files/web.
exec rofi -show combi \
  -modes "combi,drun,run,window,filebrowser" \
  -combi-modes "drun,window,filebrowser,run" \
  -theme "$ROFI_THEME" \
  -show-icons \
  -display-combi "  Search" \
  -display-drun "  Apps" \
  -display-run "  Run" \
  -display-window "  Windows" \
  -display-filebrowser "  Files" \
  -matching fuzzy \
  -i
