#!/bin/sh
# Keep the four-argument entry point. CI verifies the source archive before replay.
set -eu
LC_ALL=C; export LC_ALL
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
test "$#" -eq 4 || { echo 'usage: renderer-restore.sh EVIDENCE HOST_EXACT_RECEIPT INSTALLED_APK OBSERVER_APK' >&2; exit 2; }
root=$(realpath "$1"); host=$(realpath "$2"); apk=$(realpath "$3"); observer=$(realpath "$4")
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT HUP INT TERM
"${GREASE:-grease}" "$here/renderer-restore.grease" "$here" "$tmp" "$root" "$host" "$apk" "$observer"
