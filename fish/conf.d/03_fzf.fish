# ════════════════════════════════════════════════════════════════════════════════
# fzf — размытный поиск и навигация (клавиши под fish)
# ════════════════════════════════════════════════════════════════════════════════

# FZF_DEFAULT_OPTS — пастельная тема
set -gx FZF_DEFAULT_OPTS \
    --height=40% \
    --layout=reverse \
    --border=rounded \
    --margin=1 \
    --padding=1 \
    --pointer="▸" \
    --marker="✓" \
    --prompt="󰍉  " \
    --header="↑↓ навигация  •  Enter выбор  •  Esc выход" \
    --color='bg+:#2a2f45,bg:#1a1b26,fg:#c0caf5,fg+:#c0caf5,hl:#7aa2f7,hl+:#bb9af7,header:#7dcfff,prompt:#7dcfff,pointer:#bb9af7,marker:#9ece6a,border:#7aa2f7,info:#565f89,spinner:#bb9af7'

# Ctrl+R — поиск в истории через fzf
function fish_user_key_bindings
    bind \cr 'fzf_history_search'
    bind \ct 'fzf_file_search'
    bind \ec 'fzf_cd_search'
end

function fzf_history_search
    set -l cmd (history | fzf --tac --no-sort | cut -d' ' -f4-)
    if test -n "$cmd"
        commandline -f repaint $cmd
    end
end

function fzf_file_search
    set -l file (fzf)
    if test -n "$file"
        commandline -f repaint (commandline -t)$file
    end
end

function fzf_cd_search
    set -l dir (find * -type d 2>/dev/null | fzf)
    if test -n "$dir"
        commandline -f repaint "cd $dir"
    end
end
