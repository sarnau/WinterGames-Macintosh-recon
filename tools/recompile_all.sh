#!/bin/bash
# Recompile every Pascal segment of Winter Games in LisaEm (Lisa Pascal V3.76, Workshop 3.9)
# and compare each object file with the game's code segment.
#
# Usage: tools/recompile_all.sh OUTDIR [UNIT ...]
#   OUTDIR receives UNIT.obj, UNIT.lst and UNIT.cmp (the compare_lisa_obj.py report);
#   with no UNIT names, all units are done, in the order below. The test sources are
#   rebuilt from docs/source first (tools/make_kernel_test.py, tools/make_unit_test.py).
#
# LisaEm must be running with the Workshop shell at its prompt and must read keystrokes
# from extracted/lisaem/paste.txt (see docs/architecture.md, "A compile in the real
# compiler"). Each compile takes one to two minutes.
set -u
cd "$(dirname "$0")/.."
OUT=$1; shift
mkdir -p "$OUT"
T=extracted/lisaem/test
DISK=extracted/lisaem/workshop-profile.dc42
P="$PWD/extracted/lisaem"

put() { python3 -I tools/lisa_slots.py put $DISK $1 $2 >/dev/null; }

key() {   # type $1 into the Lisa, then wait $2 seconds
  printf "$1" > "$P/paste.txt"
  while [ -e "$P/paste.txt" ]; do sleep 1; done
  sleep $2
}

compile() {   # compile SLOT FILE UNIT WAIT: the object file goes to $OUT/UNIT.obj
  local slot=$1 file=$2 unit=$3 wait=$4
  cp $DISK "$OUT/before.dc42"
  put $slot $file
  key 'P' 8; key "$slot\n" 4; key 'lst\n' 4; key '\n' $wait
  rm -rf "$OUT/files"; mkdir "$OUT/files"
  python3 -I tools/lisa_slots.py get $DISK "$OUT/before.dc42" "$OUT/files" >/dev/null
  local lst; lst=$(grep -l "Compiler V3.76" "$OUT"/files/*.txt | head -1)
  cp "$lst" "$OUT/$unit.lst"
  echo "  $unit: $(tail -1 "$lst")"
  local U; U=$(echo $unit | tr a-z A-Z | cut -c1-8)
  rm -f "$OUT/$unit.obj"
  # a unit's object file starts with a $92 block; a program's with a $F0 header block,
  # whose module block ($80) Lisa stores in a file of its own: join the two
  python3 -I - "$OUT/files" $U "$OUT/$unit.obj" <<'PY'
import sys, glob
files = {f: open(f, 'rb').read() for f in sorted(glob.glob(sys.argv[1] + '/*.bin'))}
name = sys.argv[2].encode()
pick = lambda tag: [d for d in files.values() if d[:1] == tag and name in d[:16]]
obj = pick(b'\x92') or [h + m for h in pick(b'\xf0') for m in pick(b'\x80')[:1]]
if obj:
    open(sys.argv[3], 'wb').write(obj[0])
PY
  rm -rf "$OUT/files" "$OUT/before.dc42"
}

cmp_seg() {   # cmp_seg UNIT UNITNAME CODE SOURCE [compare options]
  local unit=$1 name=$2 code=$3 src=$4; shift 4
  python3 -I tools/compare_lisa_obj.py "$@" "$OUT/$unit.obj" $name extracted/ghidra/CODE_$code.bin \
    docs/source/$src >> "$OUT/$unit.cmp" 2>&1
}

unit() {   # unit NAME SOURCE CODE WAIT [compare options]: a unit in one slot or split
  local name=$1 src=$2 code=$3 wait=$4; shift 4
  local u; u=$(echo $name | tr A-Z a-z)
  python3 -I tools/make_unit_test.py $name docs/source/$src > "$OUT/$u.gen"
  grep -q '{$I g1.text}' $T/$u.text && put g1 $T/${u}_1.text
  compile g4 $T/$u.text $u $wait
  : > "$OUT/$u.cmp"; cmp_seg $u $name $code $src $(aliases "$OUT/$u.gen") "$@"
}

aliases() {   # --alias NEW=OLD for every name make_unit_test.py renamed (others are skipped)
  sed -n 's/^renamed: //p' "$1" | tr ',' '\n' | sed -n 's/^ *\([a-z0-9_]*\)->\([a-z0-9_]*\)$/--alias \2=\1/p'
}

ALL="kernel overlay animation mousestick volumedialog wrscreen judges setupseg recfile
eventsel regist results wgutil wgmain opening hotdog skijump biathlon skating bobsled"
for u in ${@:-$ALL}; do
  echo "== $u"
  case $u in
    kernel)
      python3 -I tools/make_kernel_test.py >/dev/null
      for k in 1 2 3; do put g$k $T/kb$k.text; done
      compile g6 $T/kernel.text kernel 110
      : > "$OUT/kernel.cmp"; cmp_seg kernel Kernel 4 Kernel.pas ;;
    overlay)      unit Overlay Overlay.pas 5 60 --alias SPRITES1=SpriteSetHelper ;;
    animation)    unit Animation Animation.pas 6 70 ;;
    mousestick)   unit MouseStick MouseStick.pas 10 50 ;;
    volumedialog) unit VolumeDialog VolumeDialog.pas 13 50 ;;
    wrscreen)     unit WRScreen WorldRecords.pas 22 50 ;;
    judges)       unit Judges Judges.pas 9 50 --alias DRAWSTR1=DrawStringAt ;;
    setupseg)     unit SetupSeg Setup.pas 2 50 ;;
    recfile)      unit RecFile RecordsFile.pas 20 60 --alias DRAWSTR1=DrawStringInField ;;
    eventsel)     unit EventSel EventSelect.pas 12 60 ;;
    regist)       unit Regist Registration.pas 19 60 ;;
    results)      unit Results Results.pas 21 70 ;;
    opening)      unit Opening Opening.pas 18 70 ;;
    hotdog)       unit HotDog HotDog.pas 14 90 ;;
    biathlon)     unit Biathlon Biathlon.pas 15 90 ;;
    skijump)      unit SkiJump SkiJump.pas 17 90 ;;
    wgutil)
      python3 -I tools/make_unit_test.py WGUtil docs/source/Main.pas "IMPLEMENTATION" "END.  { WGUtil }" >/dev/null
      compile g4 $T/wgutil.text wgutil 50
      : > "$OUT/wgutil.cmp"; cmp_seg wgutil WGUtil 1 Main.pas ;;
    wgmain)
      python3 -I tools/make_unit_test.py --program WGMain docs/source/Main.pas \
        "USES MemTypes, QuickDraw, OSIntf, ToolIntf, WGUtil" >/dev/null
      compile g5 $T/wgglob.text wgglob 40
      compile g4 $T/wgmain.text wgmain 50
      : > "$OUT/wgmain.cmp"; cmp_seg wgmain WGMain 1 Main.pas --at WGMAIN=0x0 ;;
    skating)
      python3 -I tools/make_unit_test.py --names Skating docs/source/FigureSkating.pas >/dev/null
      put g1 $T/skating_1.text
      compile g4 $T/skating.text skating 90
      : > "$OUT/skating.cmp"; cmp_seg skating Skating 7 FigureSkating.pas ;;
    bobsled)
      python3 -I tools/make_unit_test.py Bobsled docs/source/Bobsled.pas >/dev/null
      put g1 $T/bobsled_1.text
      compile g4 $T/bobsled.text bobsled 90
      : > "$OUT/bobsled.cmp"
      cmp_seg bobsled Bobsled 16 Bobsled.pas
      cmp_seg bobsled Bobsled 8 Bobsled.pas --alias bobsled1=BobsledDrawHUD \
        --alias bobsle11=BobsledRun --alias bobsledd=BobsledDrawFrame \
        --alias bobsledr=BobsledReadInput ;;
    *) echo "unknown unit $u"; continue ;;
  esac
  grep "procedures identical" "$OUT/$u.cmp" | sed 's/^/  /'
done
