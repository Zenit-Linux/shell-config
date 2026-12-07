function mkcd --description 'Utwórz katalog (z rodzicami) i wejdź do niego'
    if test (count $argv) -ne 1
        echo "użycie: mkcd KATALOG" >&2
        return 2
    end
    mkdir -p -- $argv[1]; and cd -- $argv[1]
end
