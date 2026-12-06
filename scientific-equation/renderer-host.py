#!/usr/bin/env python3
"""Independent bounded pixel acceptance, not media publication or Android proof."""
import argparse
import copy
import hashlib
import json
import math
import os
from pathlib import Path
import shlex
import subprocess

N = 65
BG = bytes((255, 19, 23, 29))
EXPR = "x^4 - x*y^3 - z^4 + z = 0"
MUTANT = "x^4 - x*y^3 + z^4 + z = 0"
SPARSE = "+1:4,0,0;-1:1,3,0;-1:0,0,4;+1:0,0,1"
OLD = "9113596d732f1c44db7d6e11ad8a12df3dc8d369"
CURRENT = "1cc2efd1ee6f0435d0622dd3b1864155eefb45a9"
IB = "e45d4cd328aab363b74160e0fe9878e4eb77c504"
HERE = Path(__file__).resolve().parent


def need(ok, message):
    if not ok:
        raise ValueError(message)


def refused(operation, label):
    try:
        operation()
    except ValueError as error:
        print(f"REFUSED {label}: {error}", flush=True)
    else:
        raise ValueError(f"negative control escaped: {label}")


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def run(args, **kw):
    return subprocess.run([str(a) for a in args], check=True, text=True, **kw)


def git(root, *args):
    return run(["git", "-C", root, *args], capture_output=True).stdout.strip()


def check_source(root, revision, path):
    need(git(root, "rev-parse", "HEAD") == revision, "wrong source revision")
    need(not git(root, "status", "--porcelain", "--untracked-files=all", "--", path),
         "modified source inputs")


def mask(x, y, sign=-1):
    # F=A+sign*z^4+z. A=x^4-x*y^3. Extrema on [-r,r] occur
    # at endpoints and the only critical point z=-sign*4^(-1/3).
    # The intermediate value theorem gives existence, without SURFER's solver.
    # Exclude near-silhouette and near-tangent points, not arbitrary failures.
    r2 = 1 - x*x - y*y
    if r2 < -0.005:
        return False
    if r2 < 0.005:
        return None
    r = math.sqrt(r2)
    a = 4**(-1/3)
    zs = [-r, r] + ([-sign*a] if r > a else [])
    values = [x**4 - x*y**3 + sign*z**4 + z for z in zs]
    lo, hi = min(values), max(values)
    if min(abs(lo), abs(hi)) < 0.005:
        return None
    return lo < 0 < hi


def grid(sign=-1, zoom=1.0):
    return [mask((2*i/(N-1)-1)/zoom, (2*j/(N-1)-1)/zoom, sign)
            for j in range(N) for i in range(N)]


def verify_pixels(data, sign=-1, zoom=1.0):
    need(len(data) == 4*N*N, "wrong byte count")
    expected = grid(sign, zoom)
    pixels = [data[i:i+4] for i in range(0, len(data), 4)]
    need(all(p[0] == 255 for p in pixels), "nonopaque or unwritten pixel")
    errors = [(i % N, i // N, h, p.hex()) for i, (h,p) in
              enumerate(zip(expected,pixels)) if h is not None and h != (p != BG)]
    need(not errors, f"{len(errors)} geometric mismatches; first {errors[:5]}")
    return {"definite_hits": expected.count(True), "definite_misses": expected.count(False),
            "excluded": expected.count(None)}


def reflected(data):
    row = 4*N
    return b"".join(data[i:i+row] for i in range((N-1)*row,-1,-row))


def synthetic(sign=-1, zoom=1.0):
    # Never saved as engine output. Only tests the verifier itself.
    return b"".join(bytes((255,200,100,50)) if h else BG for h in grid(sign, zoom))


def selftest():
    original = synthetic()
    counts = verify_pixels(original)
    need(counts == {"definite_hits":2843,"definite_misses":1334,"excluded":48},
         f"grid changed: {counts}")
    for label, mutant in [("blank",BG*N*N),("wrong-sign",synthetic(1)),
                          ("row-reflection",reflected(original)),
                          ("wrong-zoom",synthetic(zoom=1.5)),
                          ("truncation",original[:-4])]:
        refused(lambda: verify_pixels(mutant), "synthetic-"+label)
    print("PASS: analytical oracle self-test (synthetic only)",counts,flush=True)


def verify_receipt(receipt, expected, data):
    need(receipt == expected, "source/build/settings/receipt mismatch")
    need(receipt["argb_sha256"] == hashlib.sha256(data).hexdigest(), "pixel digest mismatch")
    return verify_pixels(data)


def qualify(root, revision, old, formula, binding, out):
    root = root.resolve()
    check_source(root,revision,"native")
    refused(lambda: check_source(root,CURRENT if old else OLD,"native"),
            "wrong renderer revision")
    out.mkdir()
    cc = shlex.split(os.environ.get("CC","cc"))
    compiler = run(cc+["--version"],capture_output=True).stdout.splitlines()[0]
    driver = HERE/"renderer-driver.c"
    sources = [driver, root/"native/android/formula.c", root/"native/surfer_raytracer.c"]
    if not old:
        sources.append(root/"native/surfer_vecmath.c")
    # Enumerate all tracked native files, including transitive headers/includes.
    files = git(root,"ls-files","native").splitlines()
    hashes = {p:sha(root/p) for p in files}
    binary = out/"renderer"
    command = cc + ["-std=c17","-Wall","-Wextra","-Werror","-pedantic","-O2",
                    "-fno-fast-math","-ffp-contract=off","-I",str(root/"native/android")]
    if old:
        command += ["-DOLD_API"]
    command += [str(p) for p in sources]+["-lm","-o",str(binary)]
    run(command)
    api = "legacy-single-sample" if old else "quality-OG_1X1"

    def render(name, expr, zoom, exact):
        path = out/(name+".argb")
        argv = [binary,expr,zoom,path,"exact" if exact else "control"]
        result = run(argv,capture_output=True)
        settings = [api,"65","65","2","0","0",zoom,"unit-sphere-clip",
                    "math-bottom-up","default-scene"]
        need(result.stdout.rstrip("\n").split("\t") == settings,"driver settings mismatch")
        data = path.read_bytes()
        receipt = {"kind":"HOST_ENGINE_PIXELS_NOT_RELEASE_MEDIA","renderer_sha":revision,
                   "native_source_sha256":hashes,"driver_sha256":sha(driver),
                   "oracle_sha256":sha(Path(__file__)), "compiler":compiler,
                   "compile_argv":command,"driver_argv":[str(a) for a in argv],
                   "binary_sha256":sha(binary),"fixture":binding,"formula":expr,
                   "settings":settings,"argb_sha256":sha(path)}
        (out/(name+".json")).write_text(json.dumps(receipt,indent=2,sort_keys=True)+"\n")
        return data, receipt

    data, expected = render("exact", formula, "1", True)
    observed = json.loads((out/"exact.json").read_text())
    need(verify_receipt(observed,expected,data)==
         {"definite_hits":2843,"definite_misses":1334,"excluded":48},"unexpected grid")
    # Actual renderer outputs for actual wrong equation and camera settings:
    wrong, _ = render("sign-change",MUTANT,"1",False)
    verify_pixels(wrong,sign=1)
    zoomed, _ = render("zoom-change",formula,"1.5",True)
    verify_pixels(zoomed,zoom=1.5)
    for label, mutant in [("engine-wrong-sign",wrong),("engine-wrong-zoom",zoomed),
                          ("blank",BG*N*N),("row-reflection",reflected(data))]:
        refused(lambda: verify_pixels(mutant),label)
    for label, field, value in [
            ("renderer-revision","renderer_sha",CURRENT if old else OLD),
            ("equation","formula",MUTANT),
            ("pixel-digest","argb_sha256","0"*64),
            ("camera-settings","settings",expected["settings"][:6]+["1.5"]+expected["settings"][7:])]:
        mutated=copy.deepcopy(expected)
        mutated[field]=value
        refused(lambda:verify_receipt(mutated,expected,data),label)
    mutated=copy.deepcopy(expected)
    mutated["fixture"]["document_sha256"]="0"*64
    refused(lambda:verify_receipt(mutated,expected,data),"document identity")
    for bad, mode, code in [(MUTANT,"exact",3),("x/0","control",2)]:
        path=out/"refused.argb"
        result=subprocess.run([str(binary),bad,"1",str(path),mode],capture_output=True,text=True)
        need(result.returncode==code and not path.exists(),"bad input published pixels")
        print("REFUSED before frame publication:",bad,flush=True)
    check_source(root,revision,"native")
    print("PASS: bounded host engine pixels",revision,api,flush=True)


def main():
    p=argparse.ArgumentParser()
    p.add_argument("--oracle-selftest",action="store_true")
    p.add_argument("inputs",nargs="*")
    args=p.parse_args()
    if args.oracle_selftest:
        need(not args.inputs,"unexpected arguments")
        selftest()
        return
    need(len(args.inputs)==4,"usage: renderer-host.py HARVEST_DIR IB_ROOT CURRENT_SURFER OUT")
    harvest, ib, current, out = map(lambda x:Path(x).resolve(),args.inputs)
    selftest()
    check_source(ib,IB,"native")
    # Existing independent receipt verifier, not a duplicate harvester.
    run(["sh",HERE/"verify.sh",harvest])
    rows=(harvest/"equations.tsv").read_text().splitlines()
    row=rows[1].split("\t")
    need(row[7]==EXPR and row[16]==SPARSE and row[8:10]==["real","W=1"],"wrong fixture")
    need(row[3]==sha(harvest/"document.html") and row[4]==sha(harvest/"source.tsv"),"source hash mismatch")
    binding={"paper":row[1],"url":row[2],"ordinal":row[0],
             "document_sha256":row[3],"source_receipt_sha256":row[4],
             "equations_sha256":sha(harvest/"equations.tsv"),"chart":row[9],
             "domain":row[8],"sparse":row[16],"ib_revision":IB}
    out.mkdir(parents=True,exist_ok=False)
    for name in ["document.html","source.tsv","equations.tsv"]:
        (out/name).write_bytes((harvest/name).read_bytes())
    qualify(ib/".tools/surfer",OLD,True,row[7],binding,out/"pinned-ib")
    qualify(current,CURRENT,False,row[7],binding,out/"current-native")
    print("PASS: independent bounded host pixel acceptance; no release promotion")
    print("NOT_RUN: finished media, Android exact-restore, physical C67")


if __name__=="__main__":
    main()
