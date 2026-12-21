#!/bin/sh
# Review-only binary construction because no smali JAR is available here.
# Do not install this writer in the compiler or production acceptance pipeline.
set -eu
root=$(CDPATH= cd -- "$(dirname "$0")/.." && pwd)
fixture=$root/android-NDK/dex/idric/tests/dex/readiness-font
out=${1:?absolute output directory}
mkdir -p "$out"
python3 "$fixture/generate.py" "$out"
python3 "$root/offline-dex/encode_fixture.py" "$out"
python3 "$fixture/inspect_fixture.py" "$out/font-oracle.dex" "$out/font.bin" > "$out/dex-inspection.tsv"
python3 - "$out" <<'PY'
import hashlib, pathlib, struct, sys, zlib
p=pathlib.Path(sys.argv[1]); b=bytearray((p/'font-oracle.dex').read_bytes()); font=(p/'font.bin').read_bytes()
pos=b.index(font); b[pos]^=1
b[12:32]=hashlib.sha1(b[32:]).digest(); struct.pack_into('<I',b,8,zlib.adler32(b[12:])&0xffffffff)
(p/'font-mutant.dex').write_bytes(b)
PY
if python3 "$fixture/inspect_fixture.py" "$out/font-mutant.dex" "$out/font.bin" > "$out/mutant.log" 2>&1; then echo 'mutation accepted' >&2; exit 1; fi
printf 'dex-payload-mutation\tREFUSED\n' > "$out/offline-status.tsv"
(cd "$out" && sha256sum font.bin font-oracle.dex font-mutant.dex > offline-sha256.txt)
