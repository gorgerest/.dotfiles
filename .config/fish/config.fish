if status is-interactive
    # Commands to run in interactive sessions can go here
end

# # Настройка wine (wineserver)
# set -Ux WINESERVER /usr/lib/x86_64-linux-gnu/wine/wineserver
# set -x WINEPREFIX $HOME/.wine-metascalp
# set -x WINEARCH win32

# Инициализация утилит и базовые настройки
zoxide init fish | source
set -g fish_greeting

# editor for self build option
set -gx EDITOR hx
set -gx VISUAL hx
# editor for package manager option
# set -gx EDITOR helix
# set -gx VISUAL helix

# Переменные для Git статуса (достаточно объявить один раз)
set -g __fish_git_prompt_show_informative_status 1
set -g __fish_git_prompt_showupstream informative
set -g __fish_git_prompt_showdirtystate yes
set -g __fish_git_prompt_color_branch brcyan

# Объединенный и безопасный prompt
function fish_prompt
    # 1. Проверка на существование директории
    if test -d (pwd)
        printf '%s%s\n' (set_color blue) (pwd)
        # printf '%s%s\n' (set_color blue) (prompt_pwd)
    else
        printf '%s[directory lost]' (set_color red)
    end

    # 2. Вывод Git статуса
    printf '%s' (__fish_git_prompt)

    # 3. Вывод финального символа и СБРОС ЦВЕТА (set_color normal)
    printf ' ❯ '
    set_color normal
end

alias ja "zellij attach"
alias js "zellij -s"
alias jam "zellij attach main"
alias e "emacsclient -nw"

# # node.js окружение
# fnm env --esu-on-cd | source

# Added by LM Studio CLI (lms)
set -gx PATH $PATH /home/gorgerest/.lmstudio/bin
# And all other rust utils
set -gx PATH $PATH /home/gorgerest/.cargo/bin/
# gf2 GDB Frontend
set -gx PATH $PATH /home/gorgerest/Applications/gf
set -gx PATH $PATH /home/gorgerest/Applications/helix
set -gx PATH $PATH /home/gorgerest/.config/emacs/bin
