function fish_greeting --description 'Zenit Linux: fastfetch przy starcie powłoki'
    status is-interactive; or return
    test "$ZENIT_FASTFETCH" = 0; and return
    type -q fastfetch; or return

    set -l dir $HOME/.config/fastfetch
    set -l cols 80
    set -q COLUMNS; and set cols $COLUMNS

    if test "$TERM" = linux; or test $cols -lt 100
        # konsola Linux (TTY) i wąskie okna: logo ASCII 34 kolumny, 16 kolorów
        if test $cols -lt 80
            fastfetch --logo none
        else if test -f $dir/compact.jsonc
            fastfetch --config $dir/compact.jsonc
        else
            fastfetch
        end
    else
        fastfetch
    end
end
