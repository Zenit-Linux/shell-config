# shell-config

Konfiguracja **fish** i **fastfetch** dla Zenit Linux, razem z instalatorem napisanym w Z#.
Logo w fastfetch pochodzi z `website/images/icon.png` (księżyc nad górami), kolory z palety strony.

## Instalacja

```sh
git clone https://github.com/Zenit-Linux/shell-config
cd shell-config
zsi install.zsharp            # dla bieżącego użytkownika
```

Uruchamiaj jako zwykły użytkownik; `sudo` jest wywoływane tylko tam, gdzie trzeba (pakiety, `/etc/skel`, `/etc/shells`).
Przy `sudo zsi install.zsharp` konfiguracja trafia do katalogu domowego użytkownika z `$SUDO_USER`, z jego właścicielem plików.

| Opcja | Działanie |
|---|---|
| `-n`, `--dry-run` | tylko pokaż, co zostałoby zrobione |
| `-s`, `--system` | dodatkowo zainstaluj w `/etc/skel` (konfigurację dostają nowi użytkownicy) |
| `--skip-packages` | nie instaluj pakietów `fish` i `fastfetch` |
| `--set-shell` / `--skip-shell` | ustaw fish jako powłokę logowania bez pytania / nie pytaj |
| `-y`, `--yes` | odpowiadaj „tak” na pytania |

Co robi instalator:

1. Instaluje `fish` i `fastfetch` przez zypper. W wariancie atomowym (`/etc/zenit/atomic`) używa
   `zenit-atomic install`, a pakiety pojawią się po restarcie. Pakiet niedostępny w repozytoriach jest pomijany z ostrzeżeniem.
2. Kopiuje `fish/` i `fastfetch/` do `~/.config`. Plik identyczny jest pomijany; różniący się trafia najpierw do kopii
   `nazwa.zenit-bak-RRRRMMDD-GGMMSS`. Ponowne uruchomienie niczego nie psuje.
3. Opcjonalnie wykonuje `chsh -s $(which fish)`.

Poza Zenit Linux / openSUSE instalator pomija pakiety (wypisuje, co zainstalować ręcznie) i kopiuje samą konfigurację.

## fish

| Plik | Zawartość |
|---|---|
| `config.fish` | PATH (`~/.local/bin`, `~/bin`, `~/.cargo/bin`), `EDITOR`/`VISUAL`, `LESS` |
| `conf.d/10-zenit-theme.fish` | kolory składni, menu uzupełnień i git w promptcie; na konsoli TTY nazwy kolorów zamiast RGB |
| `conf.d/20-zenit-abbr.fish` | skróty (`abbr`): nawigacja, git, `ff`; `zin`/`zrm`/`zdup` dla zypper albo `zenit-atomic` |
| `functions/fish_greeting.fish` | fastfetch przy starcie (duże logo ≥100 kolumn, kompaktowe ≥80, bez logo poniżej) |
| `functions/fish_prompt.fish` | dwuliniowy prompt z git i kodem błędu; jednoliniowy ASCII na konsoli TTY |
| `functions/fish_right_prompt.fish` | czas trwania poleceń ≥3 s i godzina |
| `functions/mkcd.fish` | `mkcd katalog` tworzy katalog i wchodzi do niego |

Własne ustawienia dopisuj w `~/.config/fish/conf.d/99-local.fish` (instalator go nie rusza). Przełączniki:
`set -gx ZENIT_FASTFETCH 0` wyłącza fastfetch przy starcie, `set -gx ZENIT_THEME 0` zostawia Twoje kolory.

## fastfetch

* `config.jsonc` – pełna wersja z logo 48×20 w kolorze 24-bitowym i wierszem „Wariant” (atomowy/klasyczny),
* `compact.jsonc` – mniejsze logo 34×14 i nazwane kolory ANSI (wąskie okna, konsola TTY),
* `logo/zenit.ansi`, `logo/zenit-small.ansi` – logo z półbloków `▀▄`; `logo/zenit.png` – dla terminali z obrazkami
  (kitty, WezTerm, foot; zob. komentarz na początku `config.jsonc`).

Zmiana ikony: `python3 tools/gen-logo.py ścieżka/do/icon.png` (wymaga Pillow) odtwarza wszystkie pliki w `fastfetch/logo/`.

## Testy

Instalator i konfiguracja zostały sprawdzone z `zsi` 0.3.0, fish 3.7.0 i fastfetch 2.72.0: instalacja zwykła i przez `sudo`,
ponowne uruchomienie, kopie zapasowe, `--system`, `--dry-run`, `chsh`, wariant atomowy oraz ścieżka zypper (z atrapą `zypper`),
a powitanie w prawdziwej sesji interaktywnej dla trzech szerokości okna. Nie testowano na rzeczywistym openSUSE ani na sprzęcie.

## Licencja

MIT – patrz `LICENSE`.
