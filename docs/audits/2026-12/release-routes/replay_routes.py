"""Run with Python 3 and PyYAML beside release-routes.json. No network or workflow execution.
Limited oracle for these frozen event, branch, path, job and step predicates.
Eligible means only the tested gates admit the event. Prerequisites assumed successful.
Mutation cases isolate one predicate. Never use this as a live merge or publication gate.
"""
import json, hashlib, re, yaml
from pathlib import Path
data = json.loads(Path(__file__).with_name("release-routes.json").read_text())
sources = data["sources"]
for name, item in sources.items():
    raw = item["content"].encode()
    if "sha" in item:
        assert hashlib.sha1(b"blob %d\0" % len(raw) + raw).hexdigest() == item["sha"], name

def matches(pattern, path):
    pattern = re.escape(pattern).replace(r"\*\*", ".*").replace(r"\*", "[^/]*")
    return re.fullmatch(pattern, path)

def check(case):
    context = data["contexts"][case["context"]]
    ref = case.get("ref", context["destination"])
    paths = case.get("paths", context["paths"])
    name, event = case["source"], case["event"]
    item = sources[name]
    if "preview" in context:
        revision = context["base"] if name == "9/before" else context["preview"]
    else:
        revision = context["head"]
    assert item["url"].startswith("https://github.com/"+context["repository"]+"/blob/"+revision+"/")
    raw = item["content"]
    wf = yaml.load(raw, Loader=yaml.BaseLoader)
    if event not in wf["on"]: return "event"
    trigger = wf["on"][event] or {}
    if set(trigger) - {"branches","tags","paths","types","inputs"}: return "unverified"
    if "tags" in trigger and "branches" not in trigger: return "tag-only"
    branches = [ref] if case.get("filter_only") else trigger.get("branches",[ref])
    if ref not in branches: return "branch"
    if "paths" in trigger and not any(matches(p,f) for p in trigger["paths"] for f in paths):
        return "path"
    job = wf["jobs"].get(case["job"])
    if not job: return "unverified"
    guard = job.get("if")
    if name.startswith(("9/","10/","1/")):
        step = next(s for s in job["steps"] if "gh release" in s.get("run",""))
        guard = step["if"]
    if case.get("unknown_guard"): guard = "unknown()"
    if guard:
        known = {"github.event_name == 'push'":event=="push",
                 "github.event_name != 'pull_request'":event!="pull_request",
                 "github.event_name == 'workflow_dispatch'":event=="workflow_dispatch"}
        if guard not in known: return "unverified"
        if not known[guard]: return "guard"
    if case.get("validation","success") != "success": return "unverified"
    if name == "582e" and case["job"] == "publish":
        if job["needs"] != "verify" or "verify" not in wf["jobs"]: return "unverified"
    if not case.get("bypass_ref_and_fetch"):
        for expected in re.findall(r'test "\$GITHUB_REF" = "?refs/heads/([^"\s]+)', raw):
            if ref != expected.replace("$DEFAULT_BRANCH",context["destination"]): return "shell-ref"
    if name in ("c880","582e","12/apk-release"):
        policy = raw
        if name == "12/apk-release":
            assert "118e2be79b2d527c20887b47a466c73e05491ace" in raw
            policy = sources["gate"]["content"]
        else:
            assert context["historical_run"] in raw and context["base"] in raw
        required = re.search(r'\.head_branch == "([^"]+)"',policy)[1]
        if case.get("rewrite_history"): required = ref
        if required != case.get("run_branch", context.get("historical_branch")): return "source-branch"
    return "eligible"

failed = 0
for number, case in enumerate(data["cases"],1):
    result = check(case)
    if result != case["expected"]:
        print(number, case, result)
        failed += 1
print(len(data["cases"])-failed, "passed,", failed, "failed")
raise SystemExit(bool(failed))
