#!/bin/sh
# Bounded host acceptance only. The analytical C oracle is independent of
# both native SURFER revisions and its synthetic tests never publish a frame.
set -eu
LC_ALL=C; export LC_ALL
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
old=9113596d732f1c44db7d6e11ad8a12df3dc8d369
current=1cc2efd1ee6f0435d0622dd3b1864155eefb45a9
ibrev=e45d4cd328aab363b74160e0fe9878e4eb77c504
expr='x^4 - x*y^3 - z^4 + z = 0'
mutant='x^4 - x*y^3 + z^4 + z = 0'
sparse='+1:4,0,0;-1:1,3,0;-1:0,0,4;+1:0,0,1'
cc=${ICK:?set ICK to the qualified native compiler}
die() { printf '%s\n' "$*" >&2; exit 2; }
sha() { h=$(sha256sum < "$1") || return; printf '%s\n' "$h" | cut -d ' ' -f 1; }
check_source() {
    rev=$(git -C "$1" rev-parse HEAD) || return 2
    changes=$(git -C "$1" status --porcelain --untracked-files=all -- "$3") || return 2
    test "$rev" = "$2" && test -z "$changes"
}
refuse() {
    label=$1; shift
    if "$@"; then die "negative control escaped: $label"; else
        rc=$?; test "$rc" -eq 1 || die "control $label did not execute correctly (exit $rc)"
    fi
    printf 'REFUSED %s\n' "$label"
}
json_argv() { jq -nc '$ARGS.positional' --args -- "$@"; }
check_receipt() {
    digest=$(sha "$3") || return 2
    jq -es --arg digest "$digest" 'length == 2 and .[0] == .[1] and .[0].argb_sha256 == $digest' "$1" "$2" >/dev/null || {
        rc=$?; if test "$rc" -eq 1; then return 1; else return 2; fi
    }
    "$oracle" verify "$3" -1 1
}
# A single explicit compiler executable; do not shell-evaluate CC.
command -v "$cc" >/dev/null || die "missing C compiler: $cc"
command -v jq >/dev/null || die 'jq required'
if test "$#" -eq 1 && test "$1" = --oracle-selftest; then
    tmp=$(mktemp -d)
    trap 'rm -rf "$tmp"' EXIT HUP INT TERM
    "$cc" -fno-link-libatomic -std=c17 -Wall -Wextra -Werror -pedantic -O2 -fno-fast-math -ffp-contract=off "$here/renderer-oracle.c" -lm -o "$tmp/oracle"
    "$tmp/oracle" selftest
    exit
fi
test "$#" -eq 4 || die 'usage: renderer-host.sh HARVEST_DIR IB_ROOT CURRENT_SURFER OUT'
harvest=$(realpath "$1"); ib=$(realpath "$2"); curr=$(realpath "$3"); out=$(realpath -m "$4")
check_source "$ib" "$ibrev" native || die 'wrong IB source'
sh "$here/verify.sh" "$harvest"
binding=$(awk -F '\t' 'NR==2{ print; exit }' "$harvest/equations.tsv" |
    jq -Rce --arg expr "$expr" --arg sparse "$sparse" --arg ib "$ibrev" \
      --arg document "$(sha "$harvest/document.html")" --arg source "$(sha "$harvest/source.tsv")" \
      --arg equations "$(sha "$harvest/equations.tsv")" '
      split("\t") as $r | select(($r|length)==17 and $r[7]==$expr and $r[16]==$sparse
        and $r[8]=="real" and $r[9]=="W=1" and $r[3]==$document and $r[4]==$source) |
      {paper:$r[1],url:$r[2],ordinal:$r[0],document_sha256:$r[3],source_receipt_sha256:$r[4],
        equations_sha256:$equations,chart:$r[9],domain:$r[8],sparse:$r[16],ib_revision:$ib}')
mkdir "$out"
for file in document.html source.tsv equations.tsv; do cp "$harvest/$file" "$out/$file"; done
oracle="$out/renderer-oracle"
"$cc" -fno-link-libatomic -std=c17 -Wall -Wextra -Werror -pedantic -O2 -fno-fast-math -ffp-contract=off "$here/renderer-oracle.c" -lm -o "$oracle"
"$oracle" selftest
compiler=$("$cc" --version | sed -n '1p')
driver="$here/renderer-driver.c"
render() {
    name=$1; formula=$2; zoom=$3; mode=$4
    pixels="$dest/$name.argb"
    set -- "$binary" "$formula" "$zoom" "$pixels" "$mode"
    observed=$("$@")
    settings=$(json_argv "$api" 65 65 2 0 0 "$zoom" unit-sphere-clip math-bottom-up default-scene)
    want=$(printf '%s\t65\t65\t2\t0\t0\t%s\tunit-sphere-clip\tmath-bottom-up\tdefault-scene' "$api" "$zoom")
    test "$observed" = "$want" || die 'driver settings mismatch'
    jq -nS --arg revision "$revision" --argjson hashes "$hashes" --arg driver "$(sha "$driver")" \
      --arg oracle "$(sha "$here/renderer-oracle.c")" --arg orchestration "$(sha "$here/renderer-host.sh")" \
      --arg compiler "$compiler" --argjson compile "$compile_argv" --argjson argv "$(json_argv "$@")" \
      --arg binary "$(sha "$binary")" --argjson fixture "$binding" --arg formula "$formula" \
      --argjson settings "$settings" --arg pixels "$(sha "$pixels")" '
      {kind:"HOST_ENGINE_PIXELS_NOT_RELEASE_MEDIA",renderer_sha:$revision,native_source_sha256:$hashes,
       driver_sha256:$driver,oracle_sha256:$oracle,orchestration_sha256:$orchestration,
       compiler:$compiler,compile_argv:$compile,driver_argv:$argv,binary_sha256:$binary,fixture:$fixture,
       formula:$formula,settings:$settings,argb_sha256:$pixels}' > "$dest/$name.json"
}
qualify() {
    root=$1; revision=$2; other=$3; dest=$4; api=$5
    check_source "$root" "$revision" native || die 'wrong or dirty renderer source'
    refuse wrong-renderer-revision check_source "$root" "$other" native
    mkdir "$dest"
    git -C "$root" ls-files native > "$dest/native-files.txt"
    test -s "$dest/native-files.txt"
    while IFS= read -r file; do
        test -f "$root/$file" || die "missing native source: $file"
        jq -nc --arg key "$file" --arg value "$(sha "$root/$file")" '{key:$key,value:$value}'
    done < "$dest/native-files.txt" > "$dest/native-hashes.jsonl"
    hashes=$(jq -sc 'from_entries' "$dest/native-hashes.jsonl")
    binary="$dest/renderer"
    set -- "$cc" -fno-link-libatomic -std=c17 -Wall -Wextra -Werror -pedantic -O2 -fno-fast-math -ffp-contract=off -I "$root/native/android"
    if test "$revision" = "$old"; then set -- "$@" -DOLD_API; fi
    set -- "$@" "$driver" "$root/native/android/formula.c" "$root/native/surfer_raytracer.c"
    if test "$revision" = "$current"; then set -- "$@" "$root/native/surfer_vecmath.c"; fi
    set -- "$@" -lm -o "$binary"
    compile_argv=$(json_argv "$@"); "$@"
    render exact "$expr" 1 exact
    cp "$dest/exact.json" "$dest/expected.json"
    check_receipt "$dest/exact.json" "$dest/expected.json" "$dest/exact.argb"
    render sign-change "$mutant" 1 control
    "$oracle" verify "$dest/sign-change.argb" 1 1
    render zoom-change "$expr" 1.5 exact
    "$oracle" verify "$dest/zoom-change.argb" -1 1.5
    refuse engine-wrong-sign "$oracle" verify "$dest/sign-change.argb" -1 1
    refuse engine-wrong-zoom "$oracle" verify "$dest/zoom-change.argb" -1 1
    "$oracle" controls "$dest/exact.argb"
    head -c 16896 "$dest/exact.argb" > "$dest/truncated.argb"
    refuse truncated "$oracle" verify "$dest/truncated.argb" -1 1
    for control in renderer-revision equation pixel-digest camera-settings document-identity; do
        jq --arg control "$control" --arg other "$other" --arg formula "$mutant" '
          if $control=="renderer-revision" then .renderer_sha=$other
          elif $control=="equation" then .formula=$formula
          elif $control=="pixel-digest" then .argb_sha256=("0"*64)
          elif $control=="camera-settings" then .settings[6]="1.5"
          else .fixture.document_sha256=("0"*64) end' "$dest/expected.json" > "$dest/$control.json"
        refuse "$control" check_receipt "$dest/$control.json" "$dest/expected.json" "$dest/exact.argb"
    done
    for control in sign parser; do
        if test "$control" = sign; then bad=$mutant; mode=exact; expected=3
        else bad='x/0'; mode=control; expected=2; fi
        if "$binary" "$bad" 1 "$dest/refused.argb" "$mode"; then die 'bad input rendered'
        else rc=$?; test "$rc" -eq "$expected" || die 'incorrect parser refusal'; fi
        test ! -e "$dest/refused.argb" || die 'bad input published pixels'
        printf 'REFUSED before frame publication: %s\n' "$bad"
    done
    check_source "$root" "$revision" native || die 'source changed during qualification'
    printf 'PASS: bounded host engine pixels %s %s\n' "$revision" "$api"
}
qualify "$ib/.tools/surfer" "$old" "$current" "$out/pinned-ib" legacy-single-sample
qualify "$curr" "$current" "$old" "$out/current-native" quality-OG_1X1
check_source "$ib" "$ibrev" native || die 'IB source changed'
echo 'PASS: independent bounded host pixel acceptance; no release promotion'
echo 'NOT_RUN: finished media, Android exact-restore, physical C67'
