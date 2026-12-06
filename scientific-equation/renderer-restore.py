#!/usr/bin/env python3
"""Future independent installed-observer evidence consumer; no device execution here.

The case files MUST be emitted by the separately installed Instrumentation
observer after real framework launches/actions, not by the candidate or this
script. Passing this verifier alone does not prove execution. The proposed
intent wire contract is not present at the currently pinned Android revision.
"""
import argparse
import copy
import hashlib
import json
from pathlib import Path
# Hyphenated sibling is a command-line script; use runpy without its main.
import runpy
oracle = runpy.run_path(str(Path(__file__).with_name("renderer-host.py")))
need = oracle["need"]
verify_pixels = oracle["verify_pixels"]
EXPR = oracle["EXPR"]
MUTANT = oracle["MUTANT"]
SPARSE = oracle["SPARSE"]


POSITIVE = ("cold", "warm", "recreated")
NEGATIVE = ("wrong-sign", "wrong-exponent", "wrong-source", "wrong-chart",
            "wrong-domain", "wrong-settings", "bad-version", "malformed", "stale")
ACTION = "org.algebraicvarietyexplorer.action.RESTORE_EXACT_SURFACE"
COMPONENT = "org.algebraicvarietyexplorer.AVEActivity"
SETTINGS = {"width":65,"height":65,"height_world":2,"yaw":0,"pitch":0,
            "zoom":1,"aa":"OG_1X1","clip":"unit-sphere","scene":"default",
            "order":"math-bottom-up"}


def sha(data):
    return hashlib.sha256(data).hexdigest()


def verify(root, host, apk, observer):
    host_receipt=json.loads(host.read_text())
    need(host_receipt["kind"]=="HOST_ENGINE_PIXELS_NOT_RELEASE_MEDIA" and
         host_receipt["renderer_sha"]==oracle["CURRENT"] and host_receipt["formula"]==EXPR,
         "wrong pinned host receipt")
    binding=host_receipt["fixture"]
    need(binding["sparse"] == SPARSE and binding["chart"] == "W=1" and
         binding["domain"] == "real","wrong host fixture binding")
    expected_payload = {"version":1,"formula":EXPR,"fixture":binding,"settings":SETTINGS}
    digests = {"apk_sha256":sha(apk.read_bytes()),"observer_sha256":sha(observer.read_bytes())}
    seen = set()
    # The observer exports actual ImageView data, flipped from Android top-down
    # to mathematical bottom-up once, without resampling or synthetic pixels.
    def read(case):
        r=json.loads((root/(case+".json")).read_text())
        need(r["case"] == case and r["action"] == ACTION and
             r["component"] == COMPONENT,"wrong case or component")
        need(all(r[k] == v for k,v in digests.items()),"wrong APK/observer identity")
        need(r["host_receipt_sha256"]==sha(host.read_bytes()),"wrong host receipt identity")
        need(r["frame_source"] == "actual-displayed-ImageView" and
             r["settings_observed"] == SETTINGS,"wrong observed frame/settings")
        need(r["observation_id"] not in seen and bool(r["observation_id"]),"duplicate observation")
        seen.add(r["observation_id"])
        pixels=(root/(case+".argb")).read_bytes()
        need(r["frame_sha256"] == sha(pixels),"bad observed frame hash")
        return r,pixels
    prior = None
    positive = {}
    for case in POSITIVE:
        r,pixels=read(case)
        need(r["received_payload"] == expected_payload and r["committed_payload"] == expected_payload,
             "wrong delivered or committed binding")
        need(r["editor_text"] == EXPR and r["committed_sparse"] == SPARSE and
             r["result"] == "accepted","wrong restored equation")
        need(r["framework_observation"] == {"cold":"fresh-activity",
             "warm":"existing-activity-new-intent","recreated":"new-activity-saved-state"}[case],
             "wrong lifecycle path")
        need(r["frame_generation"] != r["previous_generation"],"stale frame")
        if case == "warm":
            need(r["prior_editor_text"] != EXPR and r["prior_frame_sha256"] != sha(pixels),
                 "warm baseline did not differ")
        if case == "recreated":
            need(r["old_activity_destroyed"] is True and r["activity_identity"] !=
                 positive["warm"]["activity_identity"],"not real recreation")
        verify_pixels(pixels)
        if prior is not None:
            need(pixels==prior,"deterministic frame mismatch at fixed settings")
        prior=pixels
        positive[case]=r
    # Each negative starts with the committed exact frame. Retaining it is
    # allowed only with explicit refusal and unchanged committed state.
    for case in NEGATIVE:
        r,pixels=read(case)
        mutant=copy.deepcopy(expected_payload)
        if case=="wrong-sign":
            mutant["formula"]=MUTANT
        elif case=="wrong-exponent":
            mutant["formula"]="x^4 - x*y^2 - z^4 + z = 0"
        elif case=="wrong-source":
            mutant["fixture"]["document_sha256"]="0"*64
        elif case=="wrong-chart":
            mutant["fixture"]["chart"]="W=0"
        elif case=="wrong-domain":
            mutant["fixture"]["domain"]="complex"
        elif case=="wrong-settings":
            mutant["settings"]["zoom"]=1.5
        elif case=="bad-version":
            mutant["version"]=2
        elif case=="malformed":
            mutant="{not valid JSON"
        elif case=="stale":
            need(r["framework_observation"]=="superseded-render-completion-observed" and
                 r["superseded_generation"] != r["frame_generation"],
                 "stale completion not actually observed")
        need(r["received_payload"]==mutant,"wrong applied control payload")
        need(r["applied_control"] == case and r["result"] == "refused" and
             bool(r["refusal_reason"]),"missing specific applied refusal")
        need(r["committed_payload"] == expected_payload and r["editor_text"] == EXPR and
             r["committed_sparse"] == SPARSE,"refusal altered committed equation")
        need(r["frame_generation"] == r["previous_generation"] and pixels == prior,
             "refusal replaced last good frame")
    print("PASS: installed-observer evidence contents; execution provenance still required")


def main():
    p=argparse.ArgumentParser()
    p.add_argument("evidence",type=Path)
    p.add_argument("host_exact_receipt",type=Path)
    p.add_argument("installed_apk",type=Path)
    p.add_argument("observer_apk",type=Path)
    a=p.parse_args()
    verify(a.evidence,a.host_exact_receipt,a.installed_apk,a.observer_apk)


if __name__=="__main__":
    main()
