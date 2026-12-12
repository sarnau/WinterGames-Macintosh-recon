; CODE 17886: 2148 bytes, header jt_offset=20218 jt_count=804
; addresses are relative to the code start (resource offset 4)
   0:	4a01           	tstb %d1
   2:	6704           	beqs 0x8
   4:	0042 0400      	oriw #1024,%d2
   8:	41fa 0006      	lea %pc@(0x10),%a0
   c:	3082           	movew %d2,%a0@
   e:	2040           	moveal %d0,%a0
  10:	0000 4e75      	orib #117,%d0
  14:	4e56 ffe8      	linkw %fp,#-24
  18:	204f           	moveal %sp,%a0
  1a:	42a8 0012      	clrl %a0@(18)
  1e:	a014           	_GetVol
  20:	3028 0016      	movew %a0@(22),%d0
  24:	4e5e           	unlk %fp
  26:	4e75           	rts
  28:	42a7           	clrl %sp@-
  2a:	4e56 fff2      	linkw %fp,#-14
  2e:	48ee 0003 fff4 	moveml %d0-%d1,%fp@(-12)
  34:	3d7c 00ff fff2 	movew #255,%fp@(-14)
  3a:	206e fff8      	moveal %fp@(-8),%a0
  3e:	93c9           	subal %a1,%a1
  40:	2149 000c      	movel %a1,%a0@(12)
  44:	206e fff8      	moveal %fp@(-8),%a0
  48:	93c9           	subal %a1,%a1
  4a:	2149 0012      	movel %a1,%a0@(18)
  4e:	206e fff8      	moveal %fp@(-8),%a0
  52:	316e fff6 0016 	movew %fp@(-10),%a0@(22)
  58:	206e fff8      	moveal %fp@(-8),%a0
  5c:	4268 001c      	clrw %a0@(28)
  60:	202e fff8      	movel %fp@(-8),%d0
  64:	223c 0000 0001 	movel #1,%d1
  6a:	243c 0000 a007 	movel #40967,%d2
  70:	4eba ff8e      	jsr %pc@(0x0)
  74:	4a40           	tstw %d0
  76:	6600 002e      	bnew 0xa6
  7a:	206e fff8      	moveal %fp@(-8),%a0
  7e:	93c9           	subal %a1,%a1
  80:	2149 000c      	movel %a1,%a0@(12)
  84:	206e fff8      	moveal %fp@(-8),%a0
  88:	93c9           	subal %a1,%a1
  8a:	2149 0012      	movel %a1,%a0@(18)
  8e:	202e fff8      	movel %fp@(-8),%d0
  92:	223c 0000 0001 	movel #1,%d1
  98:	243c 0000 a015 	movel #40981,%d2
  9e:	4eba ff60      	jsr %pc@(0x0)
  a2:	3d40 fff2      	movew %d0,%fp@(-14)
  a6:	302e fff2      	movew %fp@(-14),%d0
  aa:	4e5e           	unlk %fp
  ac:	588f           	addql #4,%sp
  ae:	4e75           	rts
  b0:	42a7           	clrl %sp@-
  b2:	4e56 ffde      	linkw %fp,#-34
  b6:	48ee 007f ffe0 	moveml %d0-%d6,%fp@(-32)
  bc:	3d7c 00ff ffde 	movew #255,%fp@(-34)
  c2:	206e ffe8      	moveal %fp@(-24),%a0
  c6:	93c9           	subal %a1,%a1
  c8:	2149 000c      	movel %a1,%a0@(12)
  cc:	206e ffe8      	moveal %fp@(-24),%a0
  d0:	216e ffe0 0012 	movel %fp@(-32),%a0@(18)
  d6:	206e ffe8      	moveal %fp@(-24),%a0
  da:	316e ffe6 0016 	movew %fp@(-26),%a0@(22)
  e0:	206e ffe8      	moveal %fp@(-24),%a0
  e4:	4228 001a      	clrb %a0@(26)
  e8:	206e ffe8      	moveal %fp@(-24),%a0
  ec:	117c 0001 001b 	moveb #1,%a0@(27)
  f2:	206e ffe8      	moveal %fp@(-24),%a0
  f6:	93c9           	subal %a1,%a1
  f8:	2149 001c      	movel %a1,%a0@(28)
  fc:	202e ffe8      	movel %fp@(-24),%d0
 100:	223c 0000 0001 	movel #1,%d1
 106:	243c 0000 a000 	movel #40960,%d2
 10c:	4eba fef2      	jsr %pc@(0x0)
 110:	4a40           	tstw %d0
 112:	6600 0066      	bnew 0x17a
 116:	322e fffa      	movew %fp@(-6),%d1
 11a:	0281 0000 ffff 	andil #65535,%d1
 120:	302e fff6      	movew %fp@(-10),%d0
 124:	0280 0000 ffff 	andil #65535,%d0
 12a:	4eba 01e2      	jsr %pc@(0x30e)
 12e:	206e ffe8      	moveal %fp@(-24),%a0
 132:	93c9           	subal %a1,%a1
 134:	2149 000c      	movel %a1,%a0@(12)
 138:	206e ffe8      	moveal %fp@(-24),%a0
 13c:	216e ffec 0020 	movel %fp@(-20),%a0@(32)
 142:	206e ffe8      	moveal %fp@(-24),%a0
 146:	302e fff2      	movew %fp@(-14),%d0
 14a:	48c0           	extl %d0
 14c:	2140 0024      	movel %d0,%a0@(36)
 150:	206e ffe8      	moveal %fp@(-24),%a0
 154:	317c 0001 002c 	movew #1,%a0@(44)
 15a:	206e ffe8      	moveal %fp@(-24),%a0
 15e:	42a8 002e      	clrl %a0@(46)
 162:	202e ffe8      	movel %fp@(-24),%d0
 166:	223c 0000 0001 	movel #1,%d1
 16c:	243c 0000 a002 	movel #40962,%d2
 172:	4eba fe8c      	jsr %pc@(0x0)
 176:	3d40 ffde      	movew %d0,%fp@(-34)
 17a:	302e ffde      	movew %fp@(-34),%d0
 17e:	4e5e           	unlk %fp
 180:	588f           	addql #4,%sp
 182:	4e75           	rts
 184:	42a7           	clrl %sp@-
 186:	4e56 ff74      	linkw %fp,#-140
 18a:	48ee 001f ffe8 	moveml %d0-%d4,%fp@(-24)
 190:	422e ff74      	clrb %fp@(-140)
 194:	302e ffea      	movew %fp@(-22),%d0
 198:	48c0           	extl %d0
 19a:	41ee ffa8      	lea %fp@(-88),%a0
 19e:	2208           	movel %a0,%d1
 1a0:	4eba fe86      	jsr %pc@(0x28)
 1a4:	4a40           	tstw %d0
 1a6:	6600 0040      	bnew 0x1e8
 1aa:	3c2e fffa      	movew %fp@(-6),%d6
 1ae:	0286 0000 ffff 	andil #65535,%d6
 1b4:	3a2e fff6      	movew %fp@(-10),%d5
 1b8:	0285 0000 ffff 	andil #65535,%d5
 1be:	322e ffbe      	movew %fp@(-66),%d1
 1c2:	48c1           	extl %d1
 1c4:	202e ffec      	movel %fp@(-20),%d0
 1c8:	41ee ff76      	lea %fp@(-138),%a0
 1cc:	2408           	movel %a0,%d2
 1ce:	262e fff0      	movel %fp@(-16),%d3
 1d2:	283c 0000 0200 	movel #512,%d4
 1d8:	4eba fed6      	jsr %pc@(0xb0)
 1dc:	4a40           	tstw %d0
 1de:	6600 0008      	bnew 0x1e8
 1e2:	1d7c 00ff ff74 	moveb #-1,%fp@(-140)
 1e8:	102e ff74      	moveb %fp@(-140),%d0
 1ec:	4e5e           	unlk %fp
 1ee:	588f           	addql #4,%sp
 1f0:	4e75           	rts
 1f2:	48e7 7ffe      	moveml %d1-%fp,%sp@-
 1f6:	2040           	moveal %d0,%a0
 1f8:	4280           	clrl %d0
 1fa:	1018           	moveb %a0@+,%d0
 1fc:	e188           	lsll #8,%d0
 1fe:	d010           	addb %a0@,%d0
 200:	4840           	swap %d0
 202:	4281           	clrl %d1
 204:	243c 0000 0007 	movel #7,%d2
 20a:	e388           	lsll #1,%d0
 20c:	e388           	lsll #1,%d0
 20e:	e391           	roxll #1,%d1
 210:	51ca fff8      	dbf %d2,0x20a
 214:	4280           	clrl %d0
 216:	1001           	moveb %d1,%d0
 218:	4cdf 7ffe      	moveml %sp@+,%d1-%fp
 21c:	4e75           	rts
 21e:	42a7           	clrl %sp@-
 220:	4e56 ffe2      	linkw %fp,#-30
 224:	48ee 003f ffe4 	moveml %d0-%d5,%fp@(-28)
 22a:	422e ffe2      	clrb %fp@(-30)
 22e:	defc fdf6      	addaw #-522,%sp
 232:	382e fff2      	movew %fp@(-14),%d4
 236:	0284 0000 ffff 	andil #65535,%d4
 23c:	362e ffee      	movew %fp@(-18),%d3
 240:	0283 0000 ffff 	andil #65535,%d3
 246:	302e ffe6      	movew %fp@(-26),%d0
 24a:	48c0           	extl %d0
 24c:	222e ffe8      	movel %fp@(-24),%d1
 250:	41ee fdd8      	lea %fp@(-552),%a0
 254:	2408           	movel %a0,%d2
 256:	4eba ff2c      	jsr %pc@(0x184)
 25a:	4a00           	tstb %d0
 25c:	6700 001e      	beqw 0x27c
 260:	4eba 042c      	jsr %pc@(0x68e)
 264:	1d7c 00ff ffe2 	moveb #-1,%fp@(-30)
 26a:	41ee fdd8      	lea %fp@(-552),%a0
 26e:	2008           	movel %a0,%d0
 270:	222e fff4      	movel %fp@(-12),%d1
 274:	242e fff8      	movel %fp@(-8),%d2
 278:	4eba 043e      	jsr %pc@(0x6b8)
 27c:	102e ffe2      	moveb %fp@(-30),%d0
 280:	4e5e           	unlk %fp
 282:	588f           	addql #4,%sp
 284:	4e75           	rts
 286:	2240           	moveal %d0,%a1
 288:	41fa 0484      	lea %pc@(0x70e),%a0
 28c:	2091           	movel %a1@,%a0@
 28e:	42a7           	clrl %sp@-
 290:	2f3c 434f 4445 	movel #1129268293,%sp@-
 296:	3f3a 058e      	movew %pc@(0x826),%sp@-
 29a:	a9a0           	_GetResource
 29c:	205f           	moveal %sp@+,%a0
 29e:	b1fc 0000 0000 	cmpal #0,%a0
 2a4:	660e           	bnes 0x2b4
 2a6:	203c 0000 001a 	movel #26,%d0
 2ac:	a9c9           	_SysError
 2ae:	4ef9 0040 000a 	jmp 0x40000a
 2b4:	a025           	_GetHandleSize
 2b6:	2f00           	movel %d0,%sp@-
 2b8:	2848           	moveal %a0,%a4
 2ba:	a029           	_HLock
 2bc:	2f10           	movel %a0@,%sp@-
 2be:	4217           	clrb %sp@
 2c0:	205f           	moveal %sp@+,%a0
 2c2:	2017           	movel %sp@,%d0
 2c4:	0800 0000      	btst #0,%d0
 2c8:	670e           	beqs 0x2d8
 2ca:	5b80           	subql #5,%d0
 2cc:	2248           	moveal %a0,%a1
 2ce:	d3fc 0000 0008 	addal #8,%a1
 2d4:	588f           	addql #4,%sp
 2d6:	2f11           	movel %a1@,%sp@-
 2d8:	224d           	moveal %a5,%a1
 2da:	d2f8 0934      	addaw 0x934,%a1
 2de:	a02e           	_BlockMove
 2e0:	2049           	moveal %a1,%a0
 2e2:	223c 99ed 6a4b 	movel #-1712494005,%d1
 2e8:	201f           	movel %sp@+,%d0
 2ea:	4eba 053e      	jsr %pc@(0x82a)
 2ee:	2248           	moveal %a0,%a1
 2f0:	204c           	moveal %a4,%a0
 2f2:	a02a           	_HUnlock
 2f4:	2f08           	movel %a0,%sp@-
 2f6:	a9a3           	_ReleaseResource
 2f8:	d3fc 0000 0002 	addal #2,%a1
 2fe:	2009           	movel %a1,%d0
 300:	4e75           	rts
 302:	b9cd           	cmpal %a5,%a4
 304:	0000 0000      	orib #0,%d0
 308:	ab99           	.short 0xab99  ; A-trap (unnamed)
 30a:	01e2           	bset %d0,%a2@-
 30c:	4e75           	rts
 30e:	41f9 00fc c0e3 	lea 0xfcc0e3,%a0
 314:	1080           	moveb %d0,%a0@
 316:	e048           	lsrw #8,%d0
 318:	41f9 00fc c0e1 	lea 0xfcc0e1,%a0
 31e:	1080           	moveb %d0,%a0@
 320:	4e75           	rts
 322:	303a ffe6      	movew %pc@(0x30a),%d0
 326:	41fa ffda      	lea %pc@(0x302),%a0
 32a:	2208           	movel %a0,%d1
 32c:	41fa ffda      	lea %pc@(0x308),%a0
 330:	2408           	movel %a0,%d2
 332:	263c 0000 02cd 	movel #717,%d3
 338:	383a 03d8      	movew %pc@(0x712),%d4
 33c:	41fa 0468      	lea %pc@(0x7a6),%a0
 340:	2c08           	movel %a0,%d6
 342:	42a7           	clrl %sp@-
 344:	4e56 ffd6      	linkw %fp,#-42
 348:	48ee 007f ffe0 	moveml %d0-%d6,%fp@(-32)
 34e:	3d7c 000f ffd6 	movew #15,%fp@(-42)
 354:	defc fff8      	addaw #-8,%sp
 358:	3d7c 0001 ffce 	movew #1,%fp@(-50)
 35e:	defc ff90      	addaw #-112,%sp
 362:	1d7c 00ff ff5e 	moveb #-1,%fp@(-162)
 368:	defc ffba      	addaw #-70,%sp
 36c:	302e ffee      	movew %fp@(-18),%d0
 370:	48c0           	extl %d0
 372:	a122           	_NewHandle
 374:	2d48 ff5a      	movel %a0,%fp@(-166)
 378:	0c6e 0005 fff6 	cmpiw #5,%fp@(-10)
 37e:	6600 005a      	bnew 0x3da
 382:	4eba fc90      	jsr %pc@(0x14)
 386:	3d40 ff58      	movew %d0,%fp@(-168)
 38a:	302e ffce      	movew %fp@(-50),%d0
 38e:	48c0           	extl %d0
 390:	222e fff8      	movel %fp@(-8),%d1
 394:	243c 0000 abcd 	movel #43981,%d2
 39a:	263c 0000 efbb 	movel #61371,%d3
 3a0:	41ee ff6c      	lea %fp@(-148),%a0
 3a4:	2808           	movel %a0,%d4
 3a6:	41ee ffda      	lea %fp@(-38),%a0
 3aa:	2a08           	movel %a0,%d5
 3ac:	4eba fe70      	jsr %pc@(0x21e)
 3b0:	4a00           	tstb %d0
 3b2:	6700 0012      	beqw 0x3c6
 3b6:	302e ffda      	movew %fp@(-38),%d0
 3ba:	b06e fff2      	cmpw %fp@(-14),%d0
 3be:	6600 0006      	bnew 0x3c6
 3c2:	422e ff5e      	clrb %fp@(-162)
 3c6:	302e ff58      	movew %fp@(-168),%d0
 3ca:	48c0           	extl %d0
 3cc:	41ee ff18      	lea %fp@(-232),%a0
 3d0:	2208           	movel %a0,%d1
 3d2:	4eba fc54      	jsr %pc@(0x28)
 3d6:	4efa 028a      	jmp %pc@(0x662)
 3da:	426e ffd8      	clrw %fp@(-40)
 3de:	0c6e 0055 ffd8 	cmpiw #85,%fp@(-40)
 3e4:	6c00 001c      	bgew 0x402
 3e8:	4efa 000a      	jmp %pc@(0x3f4)
 3ec:	526e ffd8      	addqw #1,%fp@(-40)
 3f0:	4efa ffec      	jmp %pc@(0x3de)
 3f4:	41ee ff70      	lea %fp@(-144),%a0
 3f8:	d0ee ffd8      	addaw %fp@(-40),%a0
 3fc:	4210           	clrb %a0@
 3fe:	4efa ffec      	jmp %pc@(0x3ec)
 402:	426e ffd4      	clrw %fp@(-44)
 406:	362e ffee      	movew %fp@(-18),%d3
 40a:	48c3           	extl %d3
 40c:	342e ffce      	movew %fp@(-50),%d2
 410:	48c2           	extl %d2
 412:	322e ffe2      	movew %fp@(-30),%d1
 416:	48c1           	extl %d1
 418:	202e ff5a      	movel %fp@(-166),%d0
 41c:	4eba 02c0      	jsr %pc@(0x6de)
 420:	206e ff5a      	moveal %fp@(-166),%a0
 424:	a029           	_HLock
 426:	206e ff5a      	moveal %fp@(-166),%a0
 42a:	2d50 ffca      	movel %a0@,%fp@(-54)
 42e:	206e ffca      	moveal %fp@(-54),%a0
 432:	d1fc 0000 0032 	addal #50,%a0
 438:	2d48 ffc6      	movel %a0,%fp@(-58)
 43c:	206e ffca      	moveal %fp@(-54),%a0
 440:	b1ee ffc6      	cmpal %fp@(-58),%a0
 444:	6400 0204      	bccw 0x64a
 448:	206e ffca      	moveal %fp@(-54),%a0
 44c:	0c10 00ab      	cmpib #-85,%a0@
 450:	660a           	bnes 0x45c
 452:	206e ffca      	moveal %fp@(-54),%a0
 456:	0c28 00cd 0001 	cmpib #-51,%a0@(1)
 45c:	660a           	bnes 0x468
 45e:	206e ffca      	moveal %fp@(-54),%a0
 462:	0c28 00ef 0002 	cmpib #-17,%a0@(2)
 468:	660a           	bnes 0x474
 46a:	206e ffca      	moveal %fp@(-54),%a0
 46e:	0c28 00ef 0003 	cmpib #-17,%a0@(3)
 474:	6600 01cc      	bnew 0x642
 478:	58ae ffca      	addql #4,%fp@(-54)
 47c:	206e ffca      	moveal %fp@(-54),%a0
 480:	5488           	addql #2,%a0
 482:	2008           	movel %a0,%d0
 484:	4eba fd6c      	jsr %pc@(0x1f2)
 488:	0240 00ff      	andiw #255,%d0
 48c:	3d40 ffda      	movew %d0,%fp@(-38)
 490:	302e ffda      	movew %fp@(-38),%d0
 494:	e148           	lslw #8,%d0
 496:	3d40 ffda      	movew %d0,%fp@(-38)
 49a:	202e ffca      	movel %fp@(-54),%d0
 49e:	4eba fd52      	jsr %pc@(0x1f2)
 4a2:	0240 00ff      	andiw #255,%d0
 4a6:	d16e ffda      	addw %d0,%fp@(-38)
 4aa:	302e ffda      	movew %fp@(-38),%d0
 4ae:	b06e fff2      	cmpw %fp@(-14),%d0
 4b2:	6600 018a      	bnew 0x63e
 4b6:	58ae ffca      	addql #4,%fp@(-54)
 4ba:	202e ffca      	movel %fp@(-54),%d0
 4be:	4eba fd32      	jsr %pc@(0x1f2)
 4c2:	1d40 ff6f      	moveb %d0,%fp@(-145)
 4c6:	206e ffca      	moveal %fp@(-54),%a0
 4ca:	5488           	addql #2,%a0
 4cc:	2008           	movel %a0,%d0
 4ce:	4eba fd22      	jsr %pc@(0x1f2)
 4d2:	1d40 ff6e      	moveb %d0,%fp@(-146)
 4d6:	206e ffca      	moveal %fp@(-54),%a0
 4da:	5888           	addql #4,%a0
 4dc:	2008           	movel %a0,%d0
 4de:	4eba fd12      	jsr %pc@(0x1f2)
 4e2:	1d40 ff6d      	moveb %d0,%fp@(-147)
 4e6:	206e ffca      	moveal %fp@(-54),%a0
 4ea:	5c88           	addql #6,%a0
 4ec:	2008           	movel %a0,%d0
 4ee:	4eba fd02      	jsr %pc@(0x1f2)
 4f2:	1d40 ff6c      	moveb %d0,%fp@(-148)
 4f6:	3d7c 0001 ffd0 	movew #1,%fp@(-48)
 4fc:	302e ffd0      	movew %fp@(-48),%d0
 500:	b06e ffd6      	cmpw %fp@(-42),%d0
 504:	6e00 00f8      	bgtw 0x5fe
 508:	4efa 000a      	jmp %pc@(0x514)
 50c:	526e ffd0      	addqw #1,%fp@(-48)
 510:	4efa ffea      	jmp %pc@(0x4fc)
 514:	362e ffee      	movew %fp@(-18),%d3
 518:	48c3           	extl %d3
 51a:	342e ffce      	movew %fp@(-50),%d2
 51e:	48c2           	extl %d2
 520:	322e ffe2      	movew %fp@(-30),%d1
 524:	48c1           	extl %d1
 526:	202e ff5a      	movel %fp@(-166),%d0
 52a:	4eba 01b2      	jsr %pc@(0x6de)
 52e:	206e ff5a      	moveal %fp@(-166),%a0
 532:	a029           	_HLock
 534:	206e ff5a      	moveal %fp@(-166),%a0
 538:	2d50 ffca      	movel %a0@,%fp@(-54)
 53c:	206e ffca      	moveal %fp@(-54),%a0
 540:	d0ee ffee      	addaw %fp@(-18),%a0
 544:	2d48 ffc6      	movel %a0,%fp@(-58)
 548:	206e ffca      	moveal %fp@(-54),%a0
 54c:	b1ee ffc6      	cmpal %fp@(-58),%a0
 550:	6400 00a2      	bccw 0x5f4
 554:	206e ffca      	moveal %fp@(-54),%a0
 558:	226e ffe4      	moveal %fp@(-28),%a1
 55c:	1010           	moveb %a0@,%d0
 55e:	b011           	cmpb %a1@,%d0
 560:	6610           	bnes 0x572
 562:	206e ffca      	moveal %fp@(-54),%a0
 566:	226e ffe4      	moveal %fp@(-28),%a1
 56a:	1028 0001      	moveb %a0@(1),%d0
 56e:	b029 0001      	cmpb %a1@(1),%d0
 572:	660e           	bnes 0x582
 574:	206e ffca      	moveal %fp@(-54),%a0
 578:	226e ffe8      	moveal %fp@(-24),%a1
 57c:	1028 0004      	moveb %a0@(4),%d0
 580:	b011           	cmpb %a1@,%d0
 582:	6610           	bnes 0x594
 584:	206e ffca      	moveal %fp@(-54),%a0
 588:	226e ffe8      	moveal %fp@(-24),%a1
 58c:	1028 0005      	moveb %a0@(5),%d0
 590:	b029 0001      	cmpb %a1@(1),%d0
 594:	6600 0056      	bnew 0x5ec
 598:	206e ffca      	moveal %fp@(-54),%a0
 59c:	5488           	addql #2,%a0
 59e:	2008           	movel %a0,%d0
 5a0:	4eba fc50      	jsr %pc@(0x1f2)
 5a4:	1d40 ff6a      	moveb %d0,%fp@(-150)
 5a8:	4a2e ff6a      	tstb %fp@(-150)
 5ac:	6d0e           	blts 0x5bc
 5ae:	0c2e 0054 ff6a 	cmpib #84,%fp@(-150)
 5b4:	6e06           	bgts 0x5bc
 5b6:	103c 0001      	moveb #1,%d0
 5ba:	6002           	bras 0x5be
 5bc:	4200           	clrb %d0
 5be:	4a00           	tstb %d0
 5c0:	6700 0022      	beqw 0x5e4
 5c4:	102e ff6a      	moveb %fp@(-150),%d0
 5c8:	0240 00ff      	andiw #255,%d0
 5cc:	41ee ff70      	lea %fp@(-144),%a0
 5d0:	0280 0000 ffff 	andil #65535,%d0
 5d6:	d1c0           	addal %d0,%a0
 5d8:	10bc 00ff      	moveb #-1,%a0@
 5dc:	5cae ffca      	addql #6,%fp@(-54)
 5e0:	4efa 0006      	jmp %pc@(0x5e8)
 5e4:	52ae ffca      	addql #1,%fp@(-54)
 5e8:	4efa 0006      	jmp %pc@(0x5f0)
 5ec:	52ae ffca      	addql #1,%fp@(-54)
 5f0:	4efa ff56      	jmp %pc@(0x548)
 5f4:	206e ff5a      	moveal %fp@(-166),%a0
 5f8:	a02a           	_HUnlock
 5fa:	4efa ff10      	jmp %pc@(0x50c)
 5fe:	426e ffd8      	clrw %fp@(-40)
 602:	0c6e 0055 ffd8 	cmpiw #85,%fp@(-40)
 608:	6c00 0026      	bgew 0x630
 60c:	4efa 000a      	jmp %pc@(0x618)
 610:	526e ffd8      	addqw #1,%fp@(-40)
 614:	4efa ffec      	jmp %pc@(0x602)
 618:	41ee ff70      	lea %fp@(-144),%a0
 61c:	d0ee ffd8      	addaw %fp@(-40),%a0
 620:	0c10 00ff      	cmpib #-1,%a0@
 624:	6600 0006      	bnew 0x62c
 628:	526e ffd4      	addqw #1,%fp@(-44)
 62c:	4efa ffe2      	jmp %pc@(0x610)
 630:	0c6e 003c ffd4 	cmpiw #60,%fp@(-44)
 636:	6d00 0006      	bltw 0x63e
 63a:	422e ff5e      	clrb %fp@(-162)
 63e:	4efa 0006      	jmp %pc@(0x646)
 642:	52ae ffca      	addql #1,%fp@(-54)
 646:	4efa fdf4      	jmp %pc@(0x43c)
 64a:	526e ffce      	addqw #1,%fp@(-50)
 64e:	0c6e 0002 ffce 	cmpiw #2,%fp@(-50)
 654:	5fc0           	sle %d0
 656:	122e ff5e      	moveb %fp@(-162),%d1
 65a:	c200           	andb %d0,%d1
 65c:	4a01           	tstb %d1
 65e:	6600 0002      	bnew 0x662
 662:	4a2e ff5e      	tstb %fp@(-162)
 666:	6000 000a      	braw 0x672
 66a:	4280           	clrl %d0
 66c:	4e5e           	unlk %fp
 66e:	588f           	addql #4,%sp
 670:	4e75           	rts
 672:	206e ff5a      	moveal %fp@(-166),%a0
 676:	a02a           	_HUnlock
 678:	206e ff5a      	moveal %fp@(-166),%a0
 67c:	a023           	_DisposHandle
 67e:	41ee ff6c      	lea %fp@(-148),%a0
 682:	2008           	movel %a0,%d0
 684:	4eba fc00      	jsr %pc@(0x286)
 688:	4e5e           	unlk %fp
 68a:	588f           	addql #4,%sp
 68c:	4e75           	rts
 68e:	41f9 00fc c0e1 	lea 0xfcc0e1,%a0
 694:	10bc 00d5      	moveb #-43,%a0@
 698:	41f9 00fc c0e3 	lea 0xfcc0e3,%a0
 69e:	10bc 00aa      	moveb #-86,%a0@
 6a2:	41f9 00fc c0e7 	lea 0xfcc0e7,%a0
 6a8:	10bc 00de      	moveb #-34,%a0@
 6ac:	41f9 00fc c0e9 	lea 0xfcc0e9,%a0
 6b2:	10bc 00aa      	moveb #-86,%a0@
 6b6:	4e75           	rts
 6b8:	2040           	moveal %d0,%a0
 6ba:	2f08           	movel %a0,%sp@-
 6bc:	2241           	moveal %d1,%a1
 6be:	d1fc 0000 01fa 	addal #506,%a0
 6c4:	4280           	clrl %d0
 6c6:	103c 0004      	moveb #4,%d0
 6ca:	a02e           	_BlockMove
 6cc:	2242           	moveal %d2,%a1
 6ce:	205f           	moveal %sp@+,%a0
 6d0:	d1fc 0000 01f6 	addal #502,%a0
 6d6:	103c 0002      	moveb #2,%d0
 6da:	a02e           	_BlockMove
 6dc:	4e75           	rts
 6de:	205f           	moveal %sp@+,%a0
 6e0:	48e7 fffe      	moveml %d0-%fp,%sp@-
 6e4:	41fa 0016      	lea %pc@(0x6fc),%a0
 6e8:	2080           	movel %d0,%a0@
 6ea:	41fa 0018      	lea %pc@(0x704),%a0
 6ee:	2083           	movel %d3,%a0@
 6f0:	6122           	bsrs 0x714
 6f2:	613c           	bsrs 0x730
 6f4:	6132           	bsrs 0x728
 6f6:	4cdf 7fff      	moveml %sp@+,%d0-%fp
 6fa:	4ed0           	jmp %a0@
 708:	d5aa adde      	addl %d2,%a2@(-21026)
 70c:	aaff           	.short 0xaaff  ; A-trap (unnamed)
 70e:	0000 0000      	orib #0,%d0
 712:	6a97           	bpls 0x6ab
 714:	207a ffe6      	moveal %pc@(0x6fc),%a0
 718:	a029           	_HLock
 71a:	2f10           	movel %a0@,%sp@-
 71c:	4217           	clrb %sp@
 71e:	205f           	moveal %sp@+,%a0
 720:	43fa ffde      	lea %pc@(0x700),%a1
 724:	2288           	movel %a0,%a1@
 726:	4e75           	rts
 728:	207a ffd2      	moveal %pc@(0x6fc),%a0
 72c:	a02a           	_HUnlock
 72e:	4e75           	rts
 730:	41fa 00a4      	lea %pc@(0x7d6),%a0
 734:	317c fffb 0018 	movew #-5,%a0@(24)
 73a:	317c 0008 001a 	movew #8,%a0@(26)
 740:	43fa 00d4      	lea %pc@(0x816),%a1
 744:	2149 001c      	movel %a1,%a0@(28)
 748:	a004           	_Control
 74a:	227a ffb4      	moveal %pc@(0x700),%a1
 74e:	2149 0020      	movel %a1,%a0@(32)
 752:	217c 0000 0200 	movel #512,%a0@(36)
 758:	0024 
 75a:	3142 0016      	movew %d2,%a0@(22)
 75e:	317c 0001 002c 	movew #1,%a0@(44)
 764:	e381           	asll #1,%d1
 766:	e181           	asll #8,%d1
 768:	2141 002e      	movel %d1,%a0@(46)
 76c:	42a8 0028      	clrl %a0@(40)
 770:	45fa 00b0      	lea %pc@(0x822),%a2
 774:	43fa 0024      	lea %pc@(0x79a),%a1
 778:	24b8 022e      	movel 0x22e,%a2@
 77c:	21c9 022e      	movel %a1,0x22e
 780:	a002           	_Read
 782:	21fa 009e 022e 	movel %pc@(0x822),0x22e
 788:	2f00           	movel %d0,%sp@-
 78a:	317c 0008 001a 	movew #8,%a0@(26)
 790:	42a8 001c      	clrl %a0@(28)
 794:	a004           	_Control
 796:	201f           	movel %sp@+,%d0
 798:	4e75           	rts
 79a:	43fa 0010      	lea %pc@(0x7ac),%a1
 79e:	2f09           	movel %a1,%sp@-
 7a0:	43fa ff66      	lea %pc@(0x708),%a1
 7a4:	4e75           	rts
 7a6:	0466 6553      	subiw #25939,%fp@-
 7aa:	5200           	addqb #1,%d0
 7ac:	21df 0124      	movel %sp@+,0x124
 7b0:	263a ff52      	movel %pc@(0x704),%d3
 7b4:	5383           	subql #1,%d3
 7b6:	267a ff48      	moveal %pc@(0x700),%a3
 7ba:	4285           	clrl %d5
 7bc:	4a15           	tstb %a5@
 7be:	6b02           	bmis 0x7c2
 7c0:	1f16           	moveb %fp@,%sp@-
 7c2:	1a14           	moveb %a4@,%d5
 7c4:	6af6           	bpls 0x7bc
 7c6:	16c5           	moveb %d5,%a3@+
 7c8:	51cb fff2      	dbf %d3,0x7bc
 7cc:	2f38 0124      	movel 0x124,%sp@-
 7d0:	4280           	clrl %d0
 7d2:	4a40           	tstw %d0
 7d4:	4e75           	rts
 7d6:	acac           	_Pt2Rect
 7d8:	acac           	_Pt2Rect
 7da:	acac           	_Pt2Rect
 7dc:	acac           	_Pt2Rect
 7de:	acac           	_Pt2Rect
 7e0:	acac           	_Pt2Rect
 7e2:	acac           	_Pt2Rect
 7e4:	acac           	_Pt2Rect
 7e6:	acac           	_Pt2Rect
 7e8:	acac           	_Pt2Rect
 7ea:	acac           	_Pt2Rect
 7ec:	acac           	_Pt2Rect
 7ee:	acac           	_Pt2Rect
 7f0:	acac           	_Pt2Rect
 7f2:	acac           	_Pt2Rect
 7f4:	acac           	_Pt2Rect
 7f6:	acac           	_Pt2Rect
 7f8:	acac           	_Pt2Rect
 7fa:	acac           	_Pt2Rect
 7fc:	acac           	_Pt2Rect
 7fe:	acac           	_Pt2Rect
 800:	acac           	_Pt2Rect
 802:	acac           	_Pt2Rect
 804:	acac           	_Pt2Rect
 806:	acac           	_Pt2Rect
 808:	acac           	_Pt2Rect
 80a:	acac           	_Pt2Rect
 80c:	acac           	_Pt2Rect
 80e:	acac           	_Pt2Rect
 810:	acac           	_Pt2Rect
 812:	acac           	_Pt2Rect
 814:	acac           	_Pt2Rect
 816:	cccc           	.short 0xcccc
 818:	cccc           	.short 0xcccc
 81a:	cccc           	.short 0xcccc
 81c:	cccc           	.short 0xcccc
 81e:	cccc           	.short 0xcccc
 820:	cccc           	.short 0xcccc
 822:	0000 0000      	orib #0,%d0
 826:	5aaa 4e75      	addql #5,%a2@(20085)
 82a:	48e7 fffe      	moveml %d0-%fp,%sp@-
 82e:	2448           	moveal %a0,%a2
 830:	d5c0           	addal %d0,%a2
 832:	2401           	movel %d1,%d2
 834:	2601           	movel %d1,%d3
 836:	4842           	swap %d2
 838:	d282           	addl %d2,%d1
 83a:	0281 0000 ffff 	andil #65535,%d1
 840:	4843           	swap %d3
 842:	0283 ffff 0000 	andil #-65536,%d3
 848:	d283           	addl %d3,%d1
 84a:	4841           	swap %d1
 84c:	0681 1a2b 3c4d 	addil #439041101,%d1
 852:	b390           	eorl %d1,%a0@
 854:	5888           	addql #4,%a0
 856:	b1ca           	cmpal %a2,%a0
 858:	6dd8           	blts 0x832
 85a:	4cdf 7fff      	moveml %sp@+,%d0-%fp
 85e:	4e75           	rts
