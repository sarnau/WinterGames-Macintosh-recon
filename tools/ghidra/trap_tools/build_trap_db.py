#!/usr/bin/env python3
"""Build a JSON Macintosh trap database from Retro68's Multiversal YAML defs.

Usage: build_trap_db.py <defs_dir> <out.json>
"""
import json, sys, glob, os, yaml

defs_dir, out = sys.argv[1], sys.argv[2]
funcs, dispatchers, typedefs, structs, funptrs, enums = [], {}, {}, {}, {}, {}
for path in sorted(glob.glob(os.path.join(defs_dir, "*.yaml"))):
    with open(path) as fh:
        doc = yaml.safe_load(fh) or []
    mod = os.path.basename(path)[:-5]
    for item in doc:
        if not isinstance(item, dict):
            continue
        kind, body = next(iter(item.items()))
        if kind == "function":
            body["module"] = mod
            funcs.append(body)
        elif kind == "dispatcher":
            dispatchers[body["name"]] = body
        elif kind == "typedef":
            typedefs[body["name"]] = body.get("type")
        elif kind in ("struct", "union"):
            structs[body["name"]] = {"size": body.get("size"), "kind": kind,
                                     "members": body.get("members")}
        elif kind == "funptr":
            funptrs[body["name"]] = body
        elif kind == "enum":
            enums[body.get("name")] = body

def norm_trap(v):
    return int(v, 16) if isinstance(v, str) else v

entries = []
for f in funcs:
    trap = f.get("trap"); disp = f.get("dispatcher")
    if trap is None and disp is None:
        continue
    e = {"name": f["name"], "module": f["module"],
         "return": f.get("return", "void"), "returnreg": f.get("returnreg"),
         "args": [{"name": a.get("name"), "type": a.get("type"),
                   "register": a.get("register")} for a in (f.get("args") or [])],
         "variants": f.get("variants"), "old_name": f.get("old_name")}
    if disp is not None:
        d = dispatchers.get(disp)
        e["dispatcher"] = disp
        e["trap"] = norm_trap(d["trap"]) if d else None
        e["selector"] = norm_trap(f.get("selector"))
        e["selector_location"] = d.get("selector-location") if d else None
    else:
        e["trap"] = norm_trap(trap)
    entries.append(e)

json.dump({"functions": entries,
           "dispatchers": {k: {"trap": norm_trap(v["trap"]),
                               "selector_location": v.get("selector-location")}
                           for k, v in dispatchers.items()},
           "typedefs": typedefs, "structs": structs,
           "funptrs": sorted(funptrs), "enums": {k: v.get("values") and None for k, v in enums.items()}},
          open(out, "w"), indent=1, default=str)
print(f"functions={len(entries)} dispatchers={len(dispatchers)} typedefs={len(typedefs)} structs={len(structs)}")
