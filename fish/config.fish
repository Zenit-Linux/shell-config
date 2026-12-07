# Zenit Linux — konfiguracja fish (repozytorium shell-config)
#
# Ten plik instaluje install.zsharp do ~/.config/fish/config.fish. Reszta ustawień leży w:
#   conf.d/10-zenit-theme.fish   kolory składni, menu uzupełnień i podpowiedzi git w promptcie
#   conf.d/20-zenit-abbr.fish    skróty (abbr) dla git, zypper i systemu atomowego
#   functions/                   fish_greeting (fastfetch), fish_prompt, fish_right_prompt, mkcd
#
# Własne zmiany dopisuj w ~/.config/fish/conf.d/99-local.fish – instalator tego pliku nie rusza.
#
# Przełączniki (ustaw w 99-local.fish albo w środowisku):
#   set -gx ZENIT_FASTFETCH 0   wyłącza fastfetch przy starcie powłoki
#   set -gx ZENIT_THEME 0       nie nadpisuje kolorów fish (zostają Twoje / z `fish_config`)

# ── PATH ────────────────────────────────────────────────────────────────
for dir in $HOME/.local/bin $HOME/bin $HOME/.cargo/bin
    if test -d $dir
        fish_add_path --global $dir
    end
end

# ── Edytor ──────────────────────────────────────────────────────────────
if not set -q EDITOR
    for candidate in nvim vim nano
        if type -q $candidate
            set -gx EDITOR $candidate
            break
        end
    end
end
if set -q EDITOR; and not set -q VISUAL
    set -gx VISUAL $EDITOR
end

# less: kolory ANSI w wyjściu poleceń (git, man itd.)
set -q LESS; or set -gx LESS -R

# ── Sesja interaktywna ──────────────────────────────────────────────────
if status is-interactive
    # Domyślnie skróty klawiszowe emacs. Dla trybu vi odkomentuj:
    # fish_vi_key_bindings
end
