# ═══════════════════════════════════════════════════════════════════════════════════════════════
# fish — минималистичный пастельный конфиг (Moonlit-оттенки + Noctalia vibe)
# Промпт: Starship (удобная кастомизация, одна строка, ввод слева)
# ═══════════════════════════════════════════════════════════════════════════════════════════════

fish_add_path -p ~/.local/bin

# ── Настройка PATH ──────────────────────────────────────────────────────────────
set -gx PATH $HOME/.local/bin $HOME/.cargo/bin $HOME/go/bin $PATH

# ── История ─────────────────────────────────────────────────────────────────────
set -gx HISTFILE $HOME/.config/fish/fish_history
set -g fish_history_max_size 5000

# ── Цвета fish (пастель) ────────────────────────────────────────────────────────
set -g fish_color_normal        #c0caf5
set -g fish_color_command       #7aa2f7
set -g fish_color_comment       #565f89
set -g fish_color_keyword       #bb9af7
set -g fish_color_operator      #e0af68
set -g fish_color_escape        #9ece6a
set -g fish_color_quote         #7dcfff
set -g fish_color_param         #c0caf5
set -g fish_color_valid_path    #7aa2f7
set -g fish_color_cwd           #c0caf5
set -g fish_color_cwd_root      #f7768e
set -g fish_color_autosuggestion #565f89
set -g fish_color_selection     #2a2f45
set -g fish_color_match         #bb9af7
set -g fish_color_user          #c0caf5
set -g fish_color_host          #7aa2f7
set -g fish_color_cancel        #f7768e
set -g fish_color_error         #f7768e
set -g fish_color_end           #c0caf5
set -g fish_color_status        #c0caf5

# ── Опции поведения ─────────────────────────────────────────────────────────────
set -g fish_greeting ""                         # убираем стандартное приветствие
# ── Редактор по умолчанию ──────────────────────────────────────────────────────
set -gx EDITOR nvim
set -gx VISUAL nvim
set -g fish_editor "nvim"                        # редактор по умолчанию
set -g fish_complete_path yes                    # автодополнение путей
set -g fish_complete_cases lower                 # регистронезависимое дополнение
set -g fish_abbrev_expand_space yes
set -g fish_cursor_default block
set -g fish_cursor_insert vertical
set -g fish_cursor_replace one
set -g fish_cursor_visual hold

# ── Starship prompt (пастельный, минималистичный) ───────────────────────────────
starship init fish | source

# ── fastfetch приветствие (только в интерактивных сессиях) ─────────────────────
if status is-interactive
    fastfetch --config ~/.config/fastfetch/config.jsonc 2>/dev/null || true
end

# ── source conf.d ───────────────────────────────────────────────────────────────
for file in ~/.config/fish/conf.d/*.fish
    if test -f $file
        . $file
    end
end
