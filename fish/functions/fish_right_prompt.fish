function fish_right_prompt --description 'Zenit Linux: czas trwania ostatniego polecenia i godzina'
    test "$TERM" = linux; and return

    set -l parts
    set -l ms $CMD_DURATION
    if test -n "$ms"; and test "$ms" -ge 3000
        set -l s (math --scale=0 "$ms / 1000")
        if test $s -ge 3600
            set -a parts (math --scale=0 "$s / 3600")"h "(math --scale=0 "($s % 3600) / 60")"m"
        else if test $s -ge 60
            set -a parts (math --scale=0 "$s / 60")"m "(math --scale=0 "$s % 60")"s"
        else
            set -a parts {$s}s
        end
    end
    set -a parts (date +%H:%M)

    set_color $fish_pager_color_description
    echo -n -s (string join '  ' $parts)
    set_color normal
end
