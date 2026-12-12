#!/usr/bin/env python3
"""Dump the Figure/Free Skating move graph embedded in CODE 7 (0x24..0x59d).
Usage: python3 -I tools/skate_moves.py extracted/resources/WinterGames/CODE/7.bin
Record fields: see docs/events.md section 3 (b4 = VEIN 600+n jump arc)."""
import sys
d=open(sys.argv[1],'rb').read()[4:]
B=0x24
def w(a):return int.from_bytes(d[a:a+2],'big')
def sb(x):return x-256 if x>127 else x
seen=set();todo=[0]
recs={}
while todo:
    o=todo.pop()
    if o in seen or o>=0x59e-B: continue
    seen.add(o);a=B+o
    fr=w(a);tr=w(a+2)
    r=dict(frames_off=fr,trans_off=tr,sound=d[a+4],speed=d[a+5],cat=d[a+6],pen=d[a+7],act=sb(d[a+8]),req=sb(d[a+9]),next=w(a+10),nextframe=sb(d[a+12]),b13=d[a+13])
    f=[];p=B+fr
    while d[p]!=0xff: f.append((d[p],d[p+1]));p+=2
    r['f']=f
    t=[];p=B+tr
    while d[p]!=0xff:
        t.append((d[p],d[p+1],d[p+2],sb(d[p+3]),w(p+4),sb(d[p+6]),d[p+7]));todo.append(w(p+4));p+=8
    r['t']=t
    todo.append(r['next'])
    recs[o]=r
for o in sorted(recs):
    r=recs[o]
    print(f"REC {o:#05x} (abs {o+B:#05x}) snd={r['sound']} spd={r['speed']} cat={r['cat']} pen={r['pen']} act={r['act']} req={r['req']} next={r['next']:#05x}@{r['nextframe']} b13={r['b13']}")
    print("   frames:", ' '.join(f"{s:02x}/{t}" for s,t in r['f']))
    for t in r['t']:
        print(f"   in={t[0]:2d} frames[{t[1]},{t[2]}) q={t[3]} -> {t[4]:#05x}@{t[5]} b7={t[6]}")
print("---- extra")
for ab in [0x3ea,0x4ae,0x524,0x536,0x54a,0x578,0x586]:
    a=ab;fr=w(a);tr=w(a+2)
    f=[];p=B+fr
    while d[p]!=0xff: f.append((d[p],d[p+1]));p+=2
    t=[];p=B+tr
    while d[p]!=0xff: t.append((d[p],d[p+1],d[p+2],sb(d[p+3]),w(p+4),sb(d[p+6])));p+=8
    print(f"ABS {ab:#05x} snd={d[a+4]} spd={d[a+5]} cat={d[a+6]} pen={d[a+7]} act={sb(d[a+8])} req={sb(d[a+9])} next={w(a+10):#05x}@{sb(d[a+12])}", ' '.join(f"{s:02x}/{t}" for s,t in f), t)
