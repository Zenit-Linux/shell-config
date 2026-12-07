function fish_prompt --description 'Zenit Linux: dwuliniowy prompt (ASCII na konsoli TTY)'
    set -l last_status $status # musi być pierwsze: inne polecenia nadpisałyby $status

    set -l c_accent (set_color $fish_color_user)
    set -l c_host (set_color $fish_color_host)
    set -l c_cwd (set_color $fish_color_cwd)
    set -l c_err (set_color $fish_color_status)
    set -l c_dim (set_color $fish_pager_color_description)
    set -l c_off (set_color normal)

    set -l user_color $c_accent
    set -l mark '$'
    if fish_is_root_user
        set user_color (set_color $fish_color_cwd_root)
        set c_cwd (set_color $fish_color_cwd_root)
        set mark '#'
    end
    if set -q SSH_CONNECTION
        set c_host (set_color $fish_color_host_remote)
    end

    set -l who $user_color$USER$c_off$c_dim@$c_off$c_host(prompt_hostname)$c_off
    set -l where $c_cwd(prompt_pwd)$c_off
    set -l git (fish_git_prompt ' (%s)' 2>/dev/null)

    set -l status_str ''
    if test $last_status -ne 0
        set status_str " $c_err"'['$last_status']'"$c_off"
    end

    if test "$TERM" = linux
        # konsola Linux: sama czysta ASCII, jedna linia
        echo -n -s $who ' ' $where $git $status_str $mark ' '
        return
    end

    set -l mark_color $c_accent
    if test $last_status -ne 0
        set mark_color $c_err
    end
    set -l glyph '❯'
    if fish_is_root_user
        set glyph '#'
    end

    echo -s $c_dim '╭─ ' $c_off $who ' ' $where $git $status_str
    echo -n -s $c_dim '╰─' $c_off $mark_color $glyph $c_off ' '
end
