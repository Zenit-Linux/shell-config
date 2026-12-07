# Zenit Linux — motyw fish. Kolory pochodzą z palety strony i logo (granat, błękit, biel).
# Używamy tonów średnich, które czytelnie wyglądają zarówno na ciemnym, jak i jasnym tle terminala.
# Zmienne są ustawiane jako globalne przy każdym starcie, więc niczego nie zapisujemy do ~/.config/fish/fish_variables.
# Wyłączenie: set -gx ZENIT_THEME 0

# Paleta: na konsoli Linux (TTY, 16 kolorów) fish zamieniłby RGB na szarości, więc tam używamy nazw kolorów.
set -l accent 4d8dff
set -l sky 5aa9e6
set -l ice 7fb2ff
set -l muted 7a8bb0
set -l ok 4fae82
set -l warn d19a1e
set -l danger e0707e
set -l sel 24396b
if test "$TERM" = linux
    set accent brblue
    set sky cyan
    set ice brcyan
    set muted brblack
    set ok green
    set warn yellow
    set danger red
    set sel blue
end

if test "$ZENIT_THEME" != 0
    # składnia
    set -g fish_color_normal normal
    set -g fish_color_command $accent --bold
    set -g fish_color_keyword $ice
    set -g fish_color_quote $ok
    set -g fish_color_redirection $sky
    set -g fish_color_end $ice
    set -g fish_color_error $danger
    set -g fish_color_param normal
    set -g fish_color_option $sky
    set -g fish_color_operator $sky
    set -g fish_color_escape $sky
    set -g fish_color_comment $muted
    set -g fish_color_autosuggestion $muted
    set -g fish_color_valid_path --underline
    set -g fish_color_selection --background=$sel
    set -g fish_color_search_match --background=$sel
    set -g fish_color_history_current --bold
    set -g fish_color_cancel -r

    # prompt
    set -g fish_color_cwd $accent
    set -g fish_color_cwd_root $danger
    set -g fish_color_user $accent
    set -g fish_color_host $ice
    set -g fish_color_host_remote $warn
    set -g fish_color_status $danger

    # menu uzupełnień
    set -g fish_pager_color_progress $muted
    set -g fish_pager_color_prefix $accent --bold --underline
    set -g fish_pager_color_completion normal
    set -g fish_pager_color_description $muted
    set -g fish_pager_color_selected_background --background=$sel
end

# Podpowiedzi git w promptcie (używa ich fish_prompt przez fish_git_prompt)
set -g __fish_git_prompt_showdirtystate 1
set -g __fish_git_prompt_showuntrackedfiles 1
set -g __fish_git_prompt_showupstream informative
set -g __fish_git_prompt_showstashstate 1
set -g __fish_git_prompt_color_branch $sky
set -g __fish_git_prompt_color_dirtystate $warn
set -g __fish_git_prompt_color_untrackedfiles $warn
set -g __fish_git_prompt_color_stagedstate $ok
set -g __fish_git_prompt_color_upstream $muted
