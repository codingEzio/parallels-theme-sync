default:
    @just --list

# Z-Platform manages launchd and the per-project staging directory.
zp_root := env("ZP_ROOT", "../Z-Platform")

dev:
    zp status parallels-theme-sync

test:
    python3 -B "{{zp_root}}/recipe.py" test parallels_theme_sync.nim windows-theme.ps1

lint:
    nim c --compileOnly --hints:off parallels_theme_sync.nim

build:
    mkdir -p build
    nim c -d:release --hints:off --out:build/parallels-theme-sync parallels_theme_sync.nim
    python3 -B "{{zp_root}}/recipe.py" stage

install:
    python3 -B "{{zp_root}}/recipe.py" tool parallels-theme-sync build/parallels-theme-sync
    python3 -B "{{zp_root}}/recipe.py" install

clean:
    python3 -B "{{zp_root}}/recipe.py" clean

# The test recipe runs this target in a disposable checkout.
_zp-test:
    test -n "$ZP_TEST_HOME" && test "$HOME" = "$ZP_TEST_HOME"
    nim c --hints:off --out:./sync parallels_theme_sync.nim
    ./sync --help | grep -q -- --sync
    ./sync --bad-option >/dev/null 2>&1 && exit 1 || test "$?" -eq 2
