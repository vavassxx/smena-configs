# ════════════════════════════════════════════════════════════════════════════════
# Aliases — пастельная продуктивность
# ════════════════════════════════════════════════════════════════════════════════

# ls → eza (красивый, с иконками, гит-статусом)
alias l='eza --icons --group-directories-first'
alias la='eza --icons --all --group-directories-first'
alias ll='eza --icons --all --long --header --group-directories-first --git'
alias lt='eza --icons --all --long --tree --level=2 --group-directories-first'
alias ls='eza --icons --group-directories-first'

# cat → bat (с подсветкой синтаксиса)
alias cat='bat --paging=never'
alias ccat='bat --style=plain --paging=never'

# grep с подсветкой
alias grep='grep --color=auto'

# Файловые операции с подтверждением
alias cp='cp -i'
alias mv='mv -i'
alias rm='rm -i'

# Пакеты (pacman)
alias pkgs='pacman -Qqe'
alias pks='pacman -Ss'
alias pki='pacman -S'
alias pkq='pacman -Q'
alias pku='pacman -Syu'

# Система
alias reboot='systemctl reboot'
alias poweroff='systemctl poweroff'
alias suspend='systemctl suspend'

# Git
alias g='git'
alias gs='git status'
alias gl='git log --oneline --graph --decorate'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gpl='git pull'

# Работа с буфером обмена (Wayland)
alias cb='wl-copy'
alias cbp='wl-paste'

# Короткие пути
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# Справка по快捷am
alias h='fc-list : family | grep -i nerd | head'

# ✦ быстрый запуск sway-перезагрузки
alias swr='swaymsg reload'
