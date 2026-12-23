#!/bin/sh
# Evidence consumer only. The separately installed observer must actually
# launch the Activity and read the displayed ImageView. Not execution proof.
set -eu
LC_ALL=C; export LC_ALL
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
test "$#" -eq 4 || { echo 'usage: renderer-restore.sh EVIDENCE HOST_EXACT_RECEIPT INSTALLED_APK OBSERVER_APK' >&2; exit 2; }
root=$(realpath "$1"); host=$(realpath "$2"); apk=$(realpath "$3"); observer=$(realpath "$4")
cc=${CC:-cc}
sha() { h=$(sha256sum < "$1") || return; printf '%s\n' "$h" | cut -d ' ' -f 1; }
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT HUP INT TERM
"$cc" -std=c17 -Wall -Wextra -Werror -pedantic -O2 -fno-fast-math -ffp-contract=off "$here/renderer-oracle.c" -lm -o "$tmp/oracle"
"$tmp/oracle" selftest
# Explicitly enumerate all cases; no discovery or silent omission.
set -- cold warm recreated wrong-sign wrong-exponent wrong-source wrong-chart wrong-domain wrong-settings bad-version wrong-sparse malformed missing wrong-type oversized stale
for case_name do
    test -s "$root/$case_name.json" && test -s "$root/$case_name.argb"
    jq -es 'length==1 and (.[0]|type=="object")' "$root/$case_name.json" >/dev/null
    jq -c --arg actual "$(sha "$root/$case_name.argb")" '. + {_actual_frame_sha256:$actual}' "$root/$case_name.json" >> "$tmp/cases.jsonl"
done
jq -e -n --slurpfile host "$host" --slurpfile cases "$tmp/cases.jsonl" \
  --arg host_sha "$(sha "$host")" --arg apk "$(sha "$apk")" --arg observer "$(sha "$observer")" \
  -f "$here/renderer-restore.jq" >/dev/null
for case_name in cold warm recreated; do "$tmp/oracle" verify "$root/$case_name.argb" -1 1; done
for case_name do cmp "$root/cold.argb" "$root/$case_name.argb"; done
echo 'PASS: installed-observer evidence contents; execution provenance still required'
