# Zenit Linux — skróty (abbr). Rozwijają się po spacji/Enter, więc w historii zostaje pełne polecenie.
# Lista: `abbr --show`. Własne dopisuj w 99-local.fish.

if status is-interactive
    # nawigacja
    abbr --add -- .. 'cd ..'
    abbr --add -- ... 'cd ../..'
    abbr --add -- .... 'cd ../../..'
    abbr --add ll 'ls -lAh --group-directories-first'
    abbr --add la 'ls -A'

    # git
    abbr --add g git
    abbr --add gs 'git status -sb'
    abbr --add ga 'git add'
    abbr --add gc 'git commit'
    abbr --add gd 'git diff'
    abbr --add gl 'git log --oneline --graph --decorate -20'
    abbr --add gp 'git push'
    abbr --add gpl 'git pull --ff-only'

    # fastfetch
    abbr --add ff fastfetch

    # pakiety: wariant atomowy (zenit-atomic) albo klasyczny (zypper)
    if test -e /etc/zenit/atomic
        abbr --add zin 'sudo zenit-atomic install'
        abbr --add zrm 'sudo zenit-atomic remove'
        abbr --add zdup 'sudo zenit-atomic update'
        abbr --add zstat 'sudo zenit-atomic status'
        abbr --add zroll 'sudo zenit-atomic rollback'
        abbr --add zboot 'sudo zenit-atomic reboot'
    else
        abbr --add zin 'sudo zypper install'
        abbr --add zrm 'sudo zypper remove'
        abbr --add zdup 'sudo zypper dup'
        abbr --add zref 'sudo zypper refresh'
    end
    abbr --add zse 'zypper search'
    abbr --add zinfo 'zypper info'
end
