#!/usr/bin/env python3
# Copied from the Spaceward Ho 3.0.1 analysis (trap_tools); Winter Games adds manual stubs for A019/A030/A031.
"""Generate Line-A trap stub definitions and call-site bindings for Ghidra.

Inputs : trap_db.json   (from build_trap_db.py, Retro68 Multiversal defs)
         trap_sites.tsv (exported from Ghidra: addr, trapword, function, previous insns)
         dtm_types.tsv  (exported from Ghidra: existing data types)
Output : trap_stubs.json consumed by ApplyMacTrapStubs.java

Stack model (verified against the decompiler): a CALLOTHER_OVERRIDE_CALL turns the
A-line word into a CALL that pushes *no* return address, so the callee's Stack[0]
is the caller's SP at the trap.  extrapop = purge + 4 (cspec stackshift), hence
purge = popped_bytes - 4 (OS register traps: -4).
"""
import collections, json, re, sys

db = json.load(open(sys.argv[1]))
sites = [l.rstrip("\n").split("\t") for l in open(sys.argv[2]) if l.strip()]
existing = {}
for l in open(sys.argv[3]):
    p = l.rstrip("\n").split("\t")
    if p[0].startswith("/Macintosh/") and p[0].count("/") == 2:
        existing[p[0].split("/")[-1]] = int(p[1])
out_path = sys.argv[4]

TYPEDEFS, STRUCTS = db["typedefs"], db["structs"]
FUNPTRS = set(db["funptrs"])

# --------------------------------------------------------------------------- types
PRIM = {
    "void": ("prim:void", 0), "INTEGER": ("prim:short", 2), "int16_t": ("prim:short", 2),
    "short": ("prim:short", 2), "LONGINT": ("prim:long", 4), "int32_t": ("prim:long", 4),
    "long": ("prim:long", 4), "ULONGINT": ("prim:ulong", 4), "uint32_t": ("prim:ulong", 4),
    "unsigned long": ("prim:ulong", 4), "uint16_t": ("prim:ushort", 2),
    "unsigned short": ("prim:ushort", 2), "int8_t": ("prim:char", 1), "char": ("prim:char", 1),
    "uint8_t": ("prim:uchar", 1), "unsigned char": ("prim:uchar", 1), "Byte": ("prim:uchar", 1),
    "SignedByte": ("prim:char", 1), "bool": ("dt:/Macintosh/Boolean", 1),
    "BOOLEAN": ("dt:/Macintosh/Boolean", 1), "Boolean": ("dt:/Macintosh/Boolean", 1),
    "extended80": ("prim:float10", 10), "x80_t": ("prim:float10", 10),
    "double": ("prim:double", 8), "float": ("prim:float", 4), "int64_t": ("prim:longlong", 8),
    "void*": ("ptr:prim:void", 4),
}
defs = collections.OrderedDict()   # path -> definition
resolving = set()

def tpath(name):
    return "/Macintosh/Toolbox/" + name

def resolve(t, depth=0):
    """Return (expr, size) for a Multiversal type string."""
    t = t.strip()
    if t.startswith("const "):
        t = t[6:].strip()
    if t.endswith("*"):
        inner = t[:-1].strip()
        if inner in ("void", "const void"):
            return ("ptr:prim:void", 4)
        e, _ = resolve(inner, depth + 1)
        return ("ptr:" + e, 4)
    m = re.match(r"^(.*)\[(\d+)\]$", t)
    if m:
        e, s = resolve(m.group(1), depth + 1)
        return ("arr:%s:%s" % (m.group(2), e), s * int(m.group(2)))
    if t in PRIM:
        return PRIM[t]
    if t in existing:
        return ("dt:/Macintosh/" + t, existing[t])
    if t.endswith("UPP") or t in FUNPTRS or t.endswith("ProcPtr"):
        if t not in defs and t not in existing:
            defs[tpath(t)] = {"kind": "typedef", "base": "ptr:prim:void"}
        return ("dt:" + tpath(t), 4)
    if t in TYPEDEFS and TYPEDEFS[t]:
        p = tpath(t)
        if p in defs:
            return ("dt:" + p, defs[p]["size"])
        if t in resolving:
            return ("ptr:prim:void", 4)
        resolving.add(t)
        e, s = resolve(TYPEDEFS[t], depth + 1)
        resolving.discard(t)
        defs[p] = {"kind": "typedef", "base": e, "size": s}
        return ("dt:" + p, s)
    if t in STRUCTS:
        p = tpath(t)
        if p in defs:
            return ("dt:" + p, defs[p]["size"])
        st = STRUCTS[t]
        size = st.get("size")
        defs[p] = {"kind": "struct", "size": size or 0, "members": []}
        members, off, ok = [], 0, depth < 3 and st.get("kind") == "struct"
        for mbr in (st.get("members") or []) if ok else []:
            if not isinstance(mbr, dict) or "type" not in mbr or "bits" in mbr:
                ok = False; break
            try:
                e, s = resolve(mbr["type"], depth + 1)
            except Exception:
                ok = False; break
            if s == 0:
                ok = False; break
            if s > 1 and off % 2:
                off += 1
            members.append([mbr.get("name") or "field_%x" % off, e, off])
            off += s
        if off % 2:
            off += 1
        if ok and members and (size is None or size == off):
            defs[p] = {"kind": "struct", "size": off, "members": members}
        else:
            defs[p] = {"kind": "struct", "size": size or 0, "members": []}
        return ("dt:" + p, defs[p]["size"])
    # Unknown name: opaque placeholder
    p = tpath(t)
    if p not in defs:
        defs[p] = {"kind": "struct", "size": 0, "members": []}
    return ("dt:" + p, 0)

def pascal_arg(t):
    """Pascal value parameter: records/arrays larger than 4 bytes go by address."""
    e, s = resolve(t)
    if s > 4 or s == 0 and not e.startswith("ptr:"):
        return ("ptr:" + e, 4, 4)
    slot = 2 if s <= 2 else 4
    return (e, s, slot)

REGSZ = {1: "b", 2: "w", 4: ""}

def reg_storage(reg, size):
    reg = reg.upper()
    base = reg[:2]
    return "reg:%s%s" % (base, REGSZ.get(size, ""))

# --------------------------------------------------------------------------- stubs
stubs = collections.OrderedDict()

def add_stub(key, name, addr_hint, params, ret, popped, comment):
    if key not in stubs:
        stubs[key] = {"name": name, "addr": addr_hint, "params": params, "ret": ret,
                      "purge": popped - 4, "comment": comment}
    return key

def layout_pascal(args, ret_type, prefix_bytes, selector_bytes=0):
    """args: list of (name, type).  Returns (params, ret, popped)."""
    items = [(n or "arg%d" % i, *pascal_arg(t)) for i, (n, t) in enumerate(args)]
    off = selector_bytes
    params = [None] * len(items)
    for idx in range(len(items) - 1, -1, -1):      # last arg is lowest on stack
        n, e, s, slot = items[idx]
        params[idx] = {"name": n, "type": e, "storage": "stack:0x%x:%d" % (off, s)}
        off += slot
    popped = off
    ret = None
    if ret_type and ret_type != "void":
        e, s = resolve(ret_type)
        ret = {"type": e, "storage": "stack:0x%x:%d" % (off, s)}
    return params, ret, popped

def is_register_fn(f):
    return any(a["register"] and not str(a["register"]).startswith(("TrapBit", "Out<"))
               for a in f["args"])

def build_from_db(f, trapword, selector=None, selector_loc=None):
    trapbits = {}
    for a in f["args"]:
        r = str(a["register"] or "")
        m = re.match(r"TrapBit<(.*)>", r)
        if m:
            v = {"SYSBIT": 0x400, "CLRBIT": 0x200}.get(m.group(1)) or int(m.group(1), 16)
            trapbits[a["name"]] = v
    name = f["name"]
    if f.get("variants") and trapbits:
        names = list(trapbits)
        idx = 0
        for i, n in enumerate(names):
            if trapword & trapbits[n]:
                idx |= 1 << (len(names) - 1 - i)
        if idx < len(f["variants"]):
            name = f["variants"][idx]
    elif f.get("variants") and not trapbits:
        name = f["variants"][0]
    sel_stack = {"StackW": 2, "StackL": 4}.get(selector_loc, 0)
    outs = [a["name"] for a in f["args"] if str(a["register"] or "").startswith("Out<")]
    note = []
    if outs:
        note.append("register outputs not modelled: " + ", ".join(
            "%s(%s)" % (a["name"], a["register"]) for a in f["args"] if str(a["register"] or "").startswith("Out<")))
    if is_register_fn(f) or not (trapword & 0x800):
        params = []
        for a in f["args"]:
            r = str(a["register"] or "")
            if not r or r.startswith(("TrapBit", "Out<")):
                if not r:   # OS trap arg without a register: should not happen
                    note.append("arg %s has no register in defs" % a["name"])
                continue
            e, s = resolve(a["type"])
            params.append({"name": a["name"] or "arg", "type": e, "storage": reg_storage(r, s if s in (1, 2, 4) else 4)})
        ret = None
        if f["return"] and f["return"] != "void":
            e, s = resolve(f["return"])
            rr = f.get("returnreg") or "D0"
            ret = {"type": e, "storage": reg_storage(rr, s if s in (1, 2, 4) else 4)}
        elif len(outs) == 1:
            o = next(a for a in f["args"] if a["name"] == outs[0])
            e, s = resolve(o["type"].rstrip("*").strip())
            rr = re.match(r"Out<(.*)>", o["register"]).group(1)
            ret = {"type": e, "storage": reg_storage(rr, s if s in (1, 2, 4) else 4)}
            note[:] = ["register output %s(%s) is modelled as the return value" % (o["name"], rr)]
        popped = sel_stack
        abi = "register-based %s trap" % ("OS" if not trapword & 0x800 else "Toolbox")
    else:
        params, ret, popped = layout_pascal([(a["name"], a["type"]) for a in f["args"]],
                                            f["return"], 0, sel_stack)
        abi = "Pascal stack-based Toolbox trap (args pushed left-to-right, result slot reserved by caller, trap pops args)"
    sel_txt = (" selector %s=0x%X" % (selector_loc, selector)) if selector is not None else ""
    comment = "Line-A trap $%04X%s: %s %s. Source: Retro68 Multiversal %s.yaml.%s" % (
        trapword, sel_txt, name, abi, f["module"], (" " + "; ".join(note)) if note else "")
    return name, params, ret, popped, comment

# --------------------------------------------------------------------------- SANE
FMT = {0: ("X", "extended80"), 1: ("D", "double"), 2: ("S", "float"), 4: ("I", "int16_t"),
       5: ("L", "int32_t"), 6: ("C", "int64_t")}
SANE_OPS = {
    0x00: ("FADD", 2), 0x02: ("FSUB", 2), 0x04: ("FMUL", 2), 0x06: ("FDIV", 2),
    0x08: ("FCMP", 2), 0x0A: ("FCPX", 2), 0x0C: ("FREM", 2), 0x0E: ("Z2X", 2),
    0x10: ("X2Z", 2), 0x12: ("FSQRTX", 1), 0x14: ("FRINTX", 1), 0x16: ("FTINTX", 1),
    0x18: ("FSCALBX", 2), 0x1A: ("FLOGBX", 1), 0x1C: ("FCLASS", 2), 0x01: ("FSETENV", 1),
    0x03: ("FGETENV", 1), 0x05: ("FSETHV", 1), 0x07: ("FGETHV", 1), 0x09: ("FDEC2", 2),
    0x0B: ("F2DEC", 3), 0x0D: ("FNEGX", 1), 0x0F: ("FABSX", 1), 0x11: ("FCPYSGNX", 2),
    0x13: ("FNEXT", 2), 0x15: ("FSETXCP", 1), 0x17: ("FPROCENTRY", 1), 0x19: ("FPROCEXIT", 1),
    0x1B: ("FTESTXCP", 1),
}

def sane_fp68k(opword):
    op, fmt = opword & 0xFF, (opword >> 11) & 7
    if op not in SANE_OPS or fmt not in FMT:
        return None
    base, n = SANE_OPS[op]
    fc, ft = FMT[fmt]
    if base in ("FADD", "FSUB", "FMUL", "FDIV", "FCMP", "FCPX", "FREM"):
        name, args = base + fc, [("src", ft + "*"), ("dst", "extended80*")]
    elif base == "Z2X":
        name, args = "F%s2X" % fc, [("src", ft + "*"), ("dst", "extended80*")]
    elif base == "X2Z":
        name, args = "FX2%s" % fc, [("src", "extended80*"), ("dst", ft + "*")]
    elif base == "FSCALBX":
        name, args = base, [("n", "int16_t*"), ("dst", "extended80*")]
    elif base == "FCLASS":
        name, args = "FCLASS" + fc, [("src", ft + "*"), ("dst", "int16_t*")]
    elif base == "FDEC2":
        name, args = "FDEC2" + fc, [("src", "Decimal*"), ("dst", ft + "*")]
    elif base == "F2DEC":
        name, args = "F%s2DEC" % fc, [("decform", "DecForm*"), ("src", ft + "*"), ("dst", "Decimal*")]
    elif base == "FNEXT":
        name, args = "FNEXT" + fc, [("src", ft + "*"), ("dst", ft + "*")]
    elif base == "FCPYSGNX":
        name, args = base, [("src", "extended80*"), ("dst", "extended80*")]
    elif base in ("FSETENV", "FGETENV", "FSETHV", "FGETHV", "FSETXCP", "FPROCENTRY",
                  "FPROCEXIT", "FTESTXCP"):
        name, args = base, [("p", "int16_t*")]
    else:
        name, args = base, [("x", "extended80*")]
    params, _, popped = layout_pascal(args, "void", 0, 2)
    cmt = ("Line-A trap $A9EB _FP68K (Pack4 SANE) opword $%04X: %s. Addresses pushed "
           "left-to-right then the opword; FP68K pops opword and addresses." % (opword, name))
    if base in ("FCMP", "FCPX"):
        cmt += " Comparison result is returned in the CCR (not modelled)."
    return name, params, None, popped, cmt

ELEMS = {0x00: "FLNX", 0x02: "FLOG2X", 0x04: "FLN1X", 0x06: "FLOG21X", 0x08: "FEXPX",
         0x0A: "FEXP2X", 0x0C: "FEXP1X", 0x0E: "FEXP21X", 0x8010: "FXPWRI", 0x8012: "FXPWRY",
         0xC014: "FCOMPOUND", 0xC016: "FANNUITY", 0x18: "FSINX", 0x1A: "FCOSX", 0x1C: "FTANX",
         0x1E: "FATANX", 0x20: "FRANDX"}

def sane_elems(opword):
    if opword not in ELEMS:
        return None
    name = ELEMS[opword]
    if opword == 0x8010:
        args = [("n", "int16_t*"), ("x", "extended80*")]
    elif opword == 0x8012:
        args = [("y", "extended80*"), ("x", "extended80*")]
    elif opword & 0xC000 == 0xC000:
        args = [("a", "extended80*"), ("b", "extended80*"), ("x", "extended80*")]
    else:
        args = [("x", "extended80*")]
    params, _, popped = layout_pascal(args, "void", 0, 2)
    return name, params, None, popped, ("Line-A trap $A9EC _Elems68K (Pack5 SANE elementary "
                                        "functions) opword $%04X: %s." % (opword, name))

# --------------------------------------------------------------------------- manual
def manual(trapword):
    if trapword == 0xA032:
        return ("FlushEvents", [
            {"name": "whichMask", "type": "prim:short", "storage": "reg:D0w"},
            {"name": "stopMask", "type": "prim:short", "storage": "reg:D0u"}], None, 0,
            "Line-A trap $A032 _FlushEvents: register-based OS trap, D0.L = (stopMask<<16)|whichMask.")
    if trapword & ~0x600 == 0xA03C:
        nm = "CmpString" + ("Marks" if trapword & 0x200 else "") + ("Case" if trapword & 0x400 else "")
        return (nm, [
            {"name": "aPtr", "type": "ptr:prim:uchar", "storage": "reg:A0"},
            {"name": "bPtr", "type": "ptr:prim:uchar", "storage": "reg:A1"},
            {"name": "aLen", "type": "prim:short", "storage": "reg:D0u"},
            {"name": "bLen", "type": "prim:short", "storage": "reg:D0w"}],
            {"type": "prim:long", "storage": "reg:D0"}, 0,
            "Line-A trap $%04X _CmpString%s: register-based OS trap; A0/A1 text pointers, "
            "D0.L=(aLen<<16)|bLen; D0.L result 0=equal, 1=different. MARKS bit $200 ignores "
            "diacriticals, CASE bit $400 is case-sensitive." % (
                trapword, (",MARKS" if trapword & 0x200 else "") + (",CASE" if trapword & 0x400 else "")))
    if trapword == 0xADE9:
        # _Pack2,AUTOPOP in the MPW GODI glue: stack at the trap is
        # [return address][selector.W][evtMessage.L][where.L][result.W]; the trap pops the
        # return address, selector and arguments, then returns to that address (tail call).
        return ("Pack2_DIBadMount_AutoPop", [
            {"name": "selector", "type": "prim:short", "storage": "stack:0x4:2"},
            {"name": "evtMessage", "type": "prim:long", "storage": "stack:0x6:4"},
            {"name": "where", "type": "dt:/Macintosh/Point", "storage": "stack:0xa:4"}],
            {"type": "prim:short", "storage": "stack:0xe:2"}, 14,
            "Line-A trap $ADE9 _Pack2 (Disk Initialization Package) with the Toolbox AUTOPOP bit: the trap "
            "discards the return address on top of the stack and returns to it after the package call, i.e. "
            "a tail call. Modelled for selector 0 diBadMount (the only use, via GODI); the Mac68K extension "
            "decodes the site as trap + return (FixAutoPopTraps.java).")
    if trapword == 0xA285:
        return ("IdleUpdate", [], {"type": "prim:long", "storage": "reg:D0"}, 0,
                "Line-A trap $A285 _IdleUpdate (Power Manager): register-based OS trap, no inputs; "
                "D0.L returns the previous last-activity tick count.")
    # Winter Games additions (Inside Macintosh II, Event Manager OS / Memory Manager)
    if trapword in (0xA030, 0xA031):
        nm = "OSEventAvail" if trapword == 0xA030 else "GetOSEvent"
        return (nm, [
            {"name": "mask", "type": "prim:short", "storage": "reg:D0w"},
            {"name": "theEvent", "type": "ptr:prim:void", "storage": "reg:A0"}],
            {"type": "prim:short", "storage": "reg:D0w"}, 0,
            "Line-A trap $%04X _%s: register-based OS trap; D0.W event mask, A0 = EventRecord*; "
            "D0.W result 0 = event returned, -1 = null event." % (trapword, nm))
    if trapword == 0xA019:
        return ("InitZone", [{"name": "pb", "type": "ptr:prim:void", "storage": "reg:A0"}],
                {"type": "prim:short", "storage": "reg:D0w"}, 0,
                "Line-A trap $A019 _InitZone: register-based OS trap; A0 = parameter block "
                "(startPtr, limitPtr, cMoreMasters, pGrowZone); D0.W result code.")
    if trapword == 0xA9C9:
        return ("SysError", [{"name": "errorCode", "type": "prim:short", "storage": "reg:D0w"}],
                None, 0, "Line-A trap $A9C9 _SysError: error code in D0.W (does not normally return).")
    return None

# --------------------------------------------------------------------------- matching
by_trap = collections.defaultdict(list)
for f in db["functions"]:
    if f.get("trap") is not None:
        by_trap[f["trap"]].append(f)
disp_by_trap = {v["trap"]: (k, v["selector_location"]) for k, v in db["dispatchers"].items()}

IMM = r"#?(-?0x[0-9a-fA-F]+|-?\d+)"

def parse_int(s):
    v = int(s, 16) if "0x" in s.lower() else int(s)
    return v

def find_selector(prev, loc):
    """prev: list of 'addr=insn' nearest first."""
    for p in prev:
        insn = p.split("=", 1)[1]
        if ";FLOW" in insn:
            return None
        if loc in ("StackW", "StackL"):
            if "-(SP)" in insn:
                m = re.match(r"(?:move\.[wl]|moveq)\s+" + IMM + r",-\(SP\)", insn)
                if m:
                    return parse_int(m.group(1)) & (0xFFFF if loc == "StackW" else 0xFFFFFFFF)
                if re.match(r"clr\.[wl]\s+-\(SP\)", insn):
                    return 0
                return None
        else:
            # D0 selectors: nearest instruction whose destination is D0
            m = re.match(r"(moveq|move\.[bwl])\s+" + IMM + r",D0[wb]?$", insn)
            if m:
                return parse_int(m.group(2)) & 0xFFFFFFFF
            if re.search(r",D0[wbu]?$", insn) or re.match(r"(clr|ext|swap|not|neg)\S*\s+D0", insn):
                return None
    return None

bindings, unresolved = [], []
for addr, tw, fn, prevs in (s + [""] * (4 - len(s)) for s in sites):
    w = int(tw, 16)
    prev = [p.strip() for p in prevs.split(" || ") if p.strip()]
    res = manual(w)
    key = None
    if res:
        key = "%04X" % w
        add_stub(key, res[0], 0xF00000 + (w - 0xA000) * 0x10, res[1], res[2], res[3], res[4])
    elif w & 0x800 and w & 0x400:
        unresolved.append((addr, tw, fn, "autopop Toolbox trap (tail-jump semantics)"))
        continue
    else:
        cands = [w] if w & 0x800 else [w, w & ~0x400, w & ~0x200, w & ~0x600, (w & ~0x600) | 0x100, w & ~0x700, w & ~0x100]
        hit = next((c for c in cands if c in by_trap), None)
        if hit is None:
            unresolved.append((addr, tw, fn, "no definition"))
            continue
        if hit in disp_by_trap:
            dname, loc = disp_by_trap[hit]
            if hit == 0xA9EB or hit == 0xA9EC:
                sel = find_selector(prev, "StackW")
                r = None if sel is None else (sane_fp68k(sel) if hit == 0xA9EB else sane_elems(sel))
                if r is None:
                    unresolved.append((addr, tw, fn, "%s selector unresolved (%s)" % (dname, sel)))
                    continue
                key = "%04X:%04X" % (w, sel)
                add_stub(key, r[0], None, r[1], r[2], r[3], r[4])
            else:
                if loc == "TrapBits":
                    sel = w & 0x600
                else:
                    sel = find_selector(prev, loc)
                fs = [f for f in by_trap[hit] if f.get("selector") is not None]
                f = None
                if sel is not None:
                    f = next((x for x in fs if x["selector"] == sel), None)
                    if f is None and loc and loc.startswith("D0<"):
                        f = next((x for x in fs if x["selector"] & 0xFF == sel & 0xFF), None)
                if f is None:
                    unresolved.append((addr, tw, fn, "%s selector %s unresolved" % (dname, sel)))
                    continue
                key = "%04X:%X" % (w, f["selector"])
                r = build_from_db(f, w, f["selector"], loc)
                add_stub(key, r[0], None, r[1], r[2], r[3], r[4])
        else:
            f = by_trap[hit][0]
            key = "%04X" % w
            r = build_from_db(f, w)
            add_stub(key, r[0], 0xF00000 + (w - 0xA000) * 0x10, r[1], r[2], r[3], r[4])
    bindings.append({"site": addr, "stub": key})

# selector stubs get sequential addresses in the second half of the block
nxt = 0xF10000
for k, s in stubs.items():
    if s["addr"] is None:
        s["addr"] = nxt
        nxt += 0x10

# unique names (same routine through different trap words keeps distinct names)
seen = collections.Counter(s["name"] for s in stubs.values())
for k, s in stubs.items():
    if seen[s["name"]] > 1:
        s["name"] = "%s_%s" % (s["name"], k.replace(":", "_"))

json.dump({"types": defs, "stubs": stubs, "bindings": bindings, "unresolved": unresolved},
          open(out_path, "w"), indent=1)
print("stubs=%d bindings=%d unresolved=%d types=%d" % (len(stubs), len(bindings), len(unresolved), len(defs)))
for u in unresolved:
    print("UNRESOLVED", *u)
