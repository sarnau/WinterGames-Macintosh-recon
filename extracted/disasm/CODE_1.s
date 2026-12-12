; CODE 1: 2390 bytes, header jt_offset=0 jt_count=39
; addresses are relative to the code start (resource offset 4)
   0:	4eba 03e2      	jsr %pc@(0x3e4)
   4:	4e56 0000      	linkw %fp,#0
   8:	2c5f           	moveal %sp@+,%fp
   a:	4e55 0000      	linkw %a5,#0
   e:	9fed 0010      	subal %a5@(16),%sp
  12:	4eba 03e4      	jsr %pc@(0x3f8)
  16:	4eba 0118      	jsr %pc@(0x130)
  1a:	41ed fc4e      	lea %a5@(-946),%a0
  1e:	2f08           	movel %a0,%sp@-
  20:	a86e           	_InitGraf
  22:	42a7           	clrl %sp@-
  24:	a975           	_TickCount
  26:	201f           	movel %sp@+,%d0
  28:	223c 1d87 2b41 	movel #495397697,%d1
  2e:	b380           	eorl %d1,%d0
  30:	2b40 fbd0      	movel %d0,%a5@(-1072)
  34:	a8fe           	_InitFonts
  36:	3f3c ffff      	movew #-1,%sp@-
  3a:	4267           	clrw %sp@-
  3c:	201f           	movel %sp@+,%d0
  3e:	a032           	_FlushEvents
  40:	a912           	_InitWindows
  42:	a930           	_InitMenus
  44:	42a7           	clrl %sp@-
  46:	a97b           	_InitDialogs
  48:	a9cc           	_TEInit
  4a:	3f3c ffc9      	movew #-55,%sp@-
  4e:	4eba 0642      	jsr %pc@(0x692)
  52:	4ead 015a      	jsr %a5@(346)  ; -> CODE 2 + 0x3e
  56:	41ed 015a      	lea %a5@(346),%a0  ; -> CODE 2 + 0x3e
  5a:	2f08           	movel %a0,%sp@-
  5c:	a9f1           	_UnloadSeg
  5e:	2b7c 0001 0000 	movel #65536,%a5@(-4)
  64:	fffc 
  66:	42a7           	clrl %sp@-
  68:	486d fffc      	pea %a5@(-4)
  6c:	4eba 0074      	jsr %pc@(0xe2)
  70:	2b5f fffc      	movel %sp@+,%a5@(-4)
  74:	3b7c 0080 fdfe 	movew #128,%a5@(-514)
  7a:	422d fe01      	clrb %a5@(-511)
  7e:	1f3c 0001      	moveb #1,%sp@-
  82:	4ead 01da      	jsr %a5@(474)  ; -> CODE 4 + 0xa46
  86:	4ead 01ba      	jsr %a5@(442)  ; -> CODE 4 + 0xc3a
  8a:	102d ffa7      	moveb %a5@(-89),%d0
  8e:	67f6           	beqs 0x86
  90:	4ead 0252      	jsr %a5@(594)  ; -> CODE 4 + 0x0
  94:	4ead 0182      	jsr %a5@(386)  ; -> CODE 3 + 0x18
  98:	4ead 016a      	jsr %a5@(362)  ; -> CODE 3 + 0x12c
  9c:	4ead 01fa      	jsr %a5@(506)  ; -> CODE 4 + 0x2a
  a0:	a850           	_InitCursor
  a2:	486d ffa8      	pea %a5@(-88)
  a6:	a851           	_SetCursor
  a8:	4267           	clrw %sp@-
  aa:	42a7           	clrl %sp@-
  ac:	4267           	clrw %sp@-
  ae:	4eba 018c      	jsr %pc@(0x23c)
  b2:	3b5f fe0a      	movew %sp@+,%a5@(-502)
  b6:	4eba 009c      	jsr %pc@(0x154)
  ba:	4eba 0348      	jsr %pc@(0x404)
  be:	4e5d           	unlk %a5
  c0:	4eba 0334      	jsr %pc@(0x3f6)
  c4:	4e75           	rts
  c6:	4e5e           	unlk %fp
  c8:	4e75           	rts
  ca:	225f           	moveal %sp@+,%a1
  cc:	201f           	movel %sp@+,%d0
  ce:	a04c           	_CompactMem
  d0:	2e80           	movel %d0,%sp@
  d2:	4e71           	nop
  d4:	7000           	moveq #0,%d0
  d6:	2f09           	movel %a1,%sp@-
  d8:	31c0 0220      	movew %d0,0x220
  dc:	4e75           	rts
  de:	7000           	moveq #0,%d0
  e0:	60f6           	bras 0xd8
  e2:	225f           	moveal %sp@+,%a1
  e4:	a11d           	_MaxMem
  e6:	2208           	movel %a0,%d1
  e8:	205f           	moveal %sp@+,%a0
  ea:	2081           	movel %d1,%a0@
  ec:	2e80           	movel %d0,%sp@
  ee:	4efa ffe4      	jmp %pc@(0xd4)
  f2:	225f           	moveal %sp@+,%a1
  f4:	201f           	movel %sp@+,%d0
  f6:	a122           	_NewHandle
  f8:	2e88           	movel %a0,%sp@
  fa:	4efa ffda      	jmp %pc@(0xd6)
  fe:	225f           	moveal %sp@+,%a1
 100:	205f           	moveal %sp@+,%a0
 102:	a023           	_DisposHandle
 104:	4efa ffd0      	jmp %pc@(0xd6)
 108:	225f           	moveal %sp@+,%a1
 10a:	205f           	moveal %sp@+,%a0
 10c:	a029           	_HLock
 10e:	4efa ffc6      	jmp %pc@(0xd6)
 112:	225f           	moveal %sp@+,%a1
 114:	205f           	moveal %sp@+,%a0
 116:	a02a           	_HUnlock
 118:	4efa ffbc      	jmp %pc@(0xd6)
 11c:	225f           	moveal %sp@+,%a1
 11e:	205f           	moveal %sp@+,%a0
 120:	a049           	_HPurge
 122:	4efa ffb2      	jmp %pc@(0xd6)
 126:	225f           	moveal %sp@+,%a1
 128:	205f           	moveal %sp@+,%a0
 12a:	a04a           	_HNoPurge
 12c:	4efa ffa8      	jmp %pc@(0xd6)
 130:	a036           	_MoreMasters
 132:	4efa ffa4      	jmp %pc@(0xd8)
 136:	221f           	movel %sp@+,%d1
 138:	201f           	movel %sp@+,%d0
 13a:	225f           	moveal %sp@+,%a1
 13c:	205f           	moveal %sp@+,%a0
 13e:	a02e           	_BlockMove
 140:	2241           	moveal %d1,%a1
 142:	4efa ff92      	jmp %pc@(0xd6)
 146:	201f           	movel %sp@+,%d0
 148:	225f           	moveal %sp@+,%a1
 14a:	205f           	moveal %sp@+,%a0
 14c:	2f00           	movel %d0,%sp@-
 14e:	a03b           	_Delay
 150:	2280           	movel %d0,%a1@
 152:	4e75           	rts
 154:	2078 02ae      	moveal 0x2ae,%a0
 158:	d0fc 000a      	addaw #10,%a0
 15c:	4ed0           	jmp %a0@
 15e:	4e56 ffce      	linkw %fp,#-50
 162:	41ee ffce      	lea %fp@(-50),%a0
 166:	216e 000e 0012 	movel %fp@(14),%a0@(18)
 16c:	316e 000c 0016 	movew %fp@(12),%a0@(22)
 172:	4228 001a      	clrb %a0@(26)
 176:	4228 001b      	clrb %a0@(27)
 17a:	42a8 001c      	clrl %a0@(28)
 17e:	a000           	_Open
 180:	226e 0008      	moveal %fp@(8),%a1
 184:	32a8 0018      	movew %a0@(24),%a1@
 188:	3d40 0012      	movew %d0,%fp@(18)
 18c:	4e5e           	unlk %fp
 18e:	205f           	moveal %sp@+,%a0
 190:	dffc 0000 000a 	addal #10,%sp
 196:	4ed0           	jmp %a0@
 198:	4e56 ffce      	linkw %fp,#-50
 19c:	41ee ffce      	lea %fp@(-50),%a0
 1a0:	316e 0008 0018 	movew %fp@(8),%a0@(24)
 1a6:	a001           	_Close
 1a8:	3d40 000a      	movew %d0,%fp@(10)
 1ac:	4e5e           	unlk %fp
 1ae:	205f           	moveal %sp@+,%a0
 1b0:	548f           	addql #2,%sp
 1b2:	4ed0           	jmp %a0@
 1b4:	51c1           	sf %d1
 1b6:	6002           	bras 0x1ba
 1b8:	50c1           	st %d1
 1ba:	4e56 ffce      	linkw %fp,#-50
 1be:	41ee ffce      	lea %fp@(-50),%a0
 1c2:	216e 0008 0020 	movel %fp@(8),%a0@(32)
 1c8:	316e 0010 0018 	movew %fp@(16),%a0@(24)
 1ce:	226e 000c      	moveal %fp@(12),%a1
 1d2:	2151 0024      	movel %a1@,%a0@(36)
 1d6:	4268 002c      	clrw %a0@(44)
 1da:	42a8 002e      	clrl %a0@(46)
 1de:	4a01           	tstb %d1
 1e0:	6604           	bnes 0x1e6
 1e2:	a002           	_Read
 1e4:	6002           	bras 0x1e8
 1e6:	a003           	_Write
 1e8:	3d40 0012      	movew %d0,%fp@(18)
 1ec:	226e 000c      	moveal %fp@(12),%a1
 1f0:	22a8 0028      	movel %a0@(40),%a1@
 1f4:	4e5e           	unlk %fp
 1f6:	225f           	moveal %sp@+,%a1
 1f8:	dffc 0000 000a 	addal #10,%sp
 1fe:	4ed1           	jmp %a1@
 200:	4e56 ffb0      	linkw %fp,#-80
 204:	41ee ffb0      	lea %fp@(-80),%a0
 208:	216e 000e 0012 	movel %fp@(14),%a0@(18)
 20e:	316e 000c 0016 	movew %fp@(12),%a0@(22)
 214:	4228 001a      	clrb %a0@(26)
 218:	4268 001c      	clrw %a0@(28)
 21c:	a00c           	_GetFileInfo
 21e:	3d40 0012      	movew %d0,%fp@(18)
 222:	41e8 0020      	lea %a0@(32),%a0
 226:	226e 0008      	moveal %fp@(8),%a1
 22a:	303c 0010      	movew #16,%d0
 22e:	a02e           	_BlockMove
 230:	4e5e           	unlk %fp
 232:	225f           	moveal %sp@+,%a1
 234:	dffc 0000 000a 	addal #10,%sp
 23a:	4ed1           	jmp %a1@
 23c:	4e56 ffc0      	linkw %fp,#-64
 240:	41ee ffc0      	lea %fp@(-64),%a0
 244:	316e 0008 0016 	movew %fp@(8),%a0@(22)
 24a:	216e 000a 0012 	movel %fp@(10),%a0@(18)
 250:	a017           	_Eject
 252:	3d40 000e      	movew %d0,%fp@(14)
 256:	4e5e           	unlk %fp
 258:	225f           	moveal %sp@+,%a1
 25a:	5c8f           	addql #6,%sp
 25c:	4ed1           	jmp %a1@
 25e:	4e56 ffc0      	linkw %fp,#-64
 262:	41ee ffc0      	lea %fp@(-64),%a0
 266:	316e 0008 0016 	movew %fp@(8),%a0@(22)
 26c:	216e 000a 0012 	movel %fp@(10),%a0@(18)
 272:	a013           	_FlushVol
 274:	3d40 000e      	movew %d0,%fp@(14)
 278:	4e5e           	unlk %fp
 27a:	225f           	moveal %sp@+,%a1
 27c:	5c8f           	addql #6,%sp
 27e:	4ed1           	jmp %a1@
 280:	4e56 ffb0      	linkw %fp,#-80
 284:	41ee ffb0      	lea %fp@(-80),%a0
 288:	216e 0012 0012 	movel %fp@(18),%a0@(18)
 28e:	316e 0010 0016 	movew %fp@(16),%a0@(22)
 294:	4228 001a      	clrb %a0@(26)
 298:	a008           	_Create
 29a:	4a40           	tstw %d0
 29c:	6616           	bnes 0x2b4
 29e:	4268 001c      	clrw %a0@(28)
 2a2:	a00c           	_GetFileInfo
 2a4:	2008           	movel %a0,%d0
 2a6:	43e8 0020      	lea %a0@(32),%a1
 2aa:	22ee 0008      	movel %fp@(8),%a1@+
 2ae:	22ae 000c      	movel %fp@(12),%a1@
 2b2:	a00d           	_SetFileInfo
 2b4:	3d40 0016      	movew %d0,%fp@(22)
 2b8:	4e5e           	unlk %fp
 2ba:	225f           	moveal %sp@+,%a1
 2bc:	dffc 0000 000e 	addal #14,%sp
 2c2:	4ed1           	jmp %a1@
 2c4:	4e56 ffce      	linkw %fp,#-50
 2c8:	41ee ffce      	lea %fp@(-50),%a0
 2cc:	216e 000a 0012 	movel %fp@(10),%a0@(18)
 2d2:	316e 0008 0016 	movew %fp@(8),%a0@(22)
 2d8:	4228 001a      	clrb %a0@(26)
 2dc:	a009           	_Delete
 2de:	3d40 000e      	movew %d0,%fp@(14)
 2e2:	4e5e           	unlk %fp
 2e4:	225f           	moveal %sp@+,%a1
 2e6:	5c8f           	addql #6,%sp
 2e8:	4ed1           	jmp %a1@
 2ea:	4e56 ffce      	linkw %fp,#-50
 2ee:	41ee ffce      	lea %fp@(-50),%a0
 2f2:	316e 000e 0018 	movew %fp@(14),%a0@(24)
 2f8:	316e 000c 002c 	movew %fp@(12),%a0@(44)
 2fe:	216e 0008 002e 	movel %fp@(8),%a0@(46)
 304:	a044           	_SetFPos
 306:	3d40 0010      	movew %d0,%fp@(16)
 30a:	4e5e           	unlk %fp
 30c:	225f           	moveal %sp@+,%a1
 30e:	508f           	addql #8,%sp
 310:	4ed1           	jmp %a1@
 312:	225f           	moveal %sp@+,%a1
 314:	205f           	moveal %sp@+,%a0
 316:	301f           	movew %sp@+,%d0
 318:	2f09           	movel %a1,%sp@-
 31a:	a030           	_OSEventAvail
 31c:	4a40           	tstw %d0
 31e:	6706           	beqs 0x326
 320:	422f 0004      	clrb %sp@(4)
 324:	6006           	bras 0x32c
 326:	1f7c 0001 0004 	moveb #1,%sp@(4)
 32c:	4e75           	rts
 32e:	225f           	moveal %sp@+,%a1
 330:	205f           	moveal %sp@+,%a0
 332:	301f           	movew %sp@+,%d0
 334:	2f09           	movel %a1,%sp@-
 336:	a031           	_GetOSEvent
 338:	4a40           	tstw %d0
 33a:	6706           	beqs 0x342
 33c:	422f 0004      	clrb %sp@(4)
 340:	6006           	bras 0x348
 342:	1f7c 0001 0004 	moveb #1,%sp@(4)
 348:	4e75           	rts
 34a:	4a38 028e      	tstb 0x28e
 34e:	6b24           	bmis 0x374
 350:	205f           	moveal %sp@+,%a0
 352:	301f           	movew %sp@+,%d0
 354:	2f08           	movel %a0,%sp@-
 356:	4e56 ffe0      	linkw %fp,#-32
 35a:	41ee ffe0      	lea %fp@(-32),%a0
 35e:	317c fffc 0018 	movew #-4,%a0@(24)
 364:	317c 0002 001a 	movew #2,%a0@(26)
 36a:	3140 001c      	movew %d0,%a0@(28)
 36e:	a204           	_Control
 370:	4e5e           	unlk %fp
 372:	4e75           	rts
 374:	205f           	moveal %sp@+,%a0
 376:	301f           	movew %sp@+,%d0
 378:	2f08           	movel %a0,%sp@-
 37a:	0c39 00ff 0040 	cmpib #-1,0x400009
 380:	0009 
 382:	6724           	beqs 0x3a8
 384:	40e7           	movew %sr,%sp@-
 386:	007c 0300      	oriw #768,%sr
 38a:	1239 00ef fffe 	moveb 0xeffffe,%d1
 390:	0241 00f8      	andiw #248,%d1
 394:	0240 0007      	andiw #7,%d0
 398:	11c0 0260      	moveb %d0,0x260
 39c:	8240           	orw %d0,%d1
 39e:	13c1 00ef fffe 	moveb %d1,0xeffffe
 3a4:	46df           	movew %sp@+,%sr
 3a6:	4e75           	rts
 3a8:	0240 0007      	andiw #7,%d0
 3ac:	11c0 0260      	moveb %d0,0x260
 3b0:	e348           	lslw #1,%d0
 3b2:	1239 00fc dd81 	moveb 0xfcdd81,%d1
 3b8:	0201 00f1      	andib #-15,%d1
 3bc:	8200           	orb %d0,%d1
 3be:	13c1 00fc dd81 	moveb %d1,0xfcdd81
 3c4:	4e75           	rts
 3c6:	205f           	moveal %sp@+,%a0
 3c8:	225f           	moveal %sp@+,%a1
 3ca:	4219           	clrb %a1@+
 3cc:	12b8 0260      	moveb 0x260,%a1@
 3d0:	4ed0           	jmp %a0@
 3d2:	206f 0004      	moveal %sp@(4),%a0
 3d6:	202f 0008      	movel %sp@(8),%d0
 3da:	4267           	clrw %sp@-
 3dc:	a9ee           	_DECSTR68K
 3de:	205f           	moveal %sp@+,%a0
 3e0:	504f           	addqw #8,%sp
 3e2:	4ed0           	jmp %a0@
 3e4:	42af 0010      	clrl %sp@(16)
 3e8:	41fa 0008      	lea %pc@(0x3f2),%a0
 3ec:	20af 0004      	movel %sp@(4),%a0@
 3f0:	4e75           	rts
 3f2:	0000 0000      	orib #0,%d0
 3f6:	4e75           	rts
 3f8:	205f           	moveal %sp@+,%a0
 3fa:	4e5d           	unlk %a5
 3fc:	2f08           	movel %a0,%sp@-
 3fe:	4eba 025a      	jsr %pc@(0x65a)
 402:	4e75           	rts
 404:	205f           	moveal %sp@+,%a0
 406:	4e55 0000      	linkw %a5,#0
 40a:	4ed0           	jmp %a0@
 40c:	4e56 0000      	linkw %fp,#0
 410:	2c5f           	moveal %sp@+,%fp
 412:	48e7 e0e0      	moveml %d0-%d2/%a0-%a2,%sp@-
 416:	302f 001c      	movew %sp@(28),%d0
 41a:	206f 001e      	moveal %sp@(30),%a0
 41e:	43ef 0022      	lea %sp@(34),%a1
 422:	3400           	movew %d0,%d2
 424:	e54a           	lslw #2,%d2
 426:	d2c2           	addaw %d2,%a1
 428:	4241           	clrw %d1
 42a:	5288           	addql #1,%a0
 42c:	6010           	bras 0x43e
 42e:	2461           	moveal %a1@-,%a2
 430:	4242           	clrw %d2
 432:	141a           	moveb %a2@+,%d2
 434:	d242           	addw %d2,%d1
 436:	6002           	bras 0x43a
 438:	10da           	moveb %a2@+,%a0@+
 43a:	51ca fffc      	dbf %d2,0x438
 43e:	51c8 ffee      	dbf %d0,0x42e
 442:	206f 001e      	moveal %sp@(30),%a0
 446:	1081           	moveb %d1,%a0@
 448:	43ef 0022      	lea %sp@(34),%a1
 44c:	302f 001c      	movew %sp@(28),%d0
 450:	e548           	lslw #2,%d0
 452:	d2c0           	addaw %d0,%a1
 454:	232f 0018      	movel %sp@(24),%a1@-
 458:	2f49 0018      	movel %a1,%sp@(24)
 45c:	4cdf 0707      	moveml %sp@+,%d0-%d2/%a0-%a2
 460:	2e5f           	moveal %sp@+,%sp
 462:	4e75           	rts
 464:	4e5e           	unlk %fp
 466:	4e75           	rts
 468:	255f 4341      	movel %sp@+,%a2@(17217)
 46c:	5420           	addqb #2,%a0@-
 46e:	2020           	movel %a0@-,%d0
 470:	4e56 0000      	linkw %fp,#0
 474:	2c5f           	moveal %sp@+,%fp
 476:	2f00           	movel %d0,%sp@-
 478:	2f01           	movel %d1,%sp@-
 47a:	302f 0010      	movew %sp@(16),%d0
 47e:	c1ef 000e      	mulsw %sp@(14),%d0
 482:	322f 000c      	movew %sp@(12),%d1
 486:	c3ef 0012      	mulsw %sp@(18),%d1
 48a:	d041           	addw %d1,%d0
 48c:	4840           	swap %d0
 48e:	4240           	clrw %d0
 490:	322f 0012      	movew %sp@(18),%d1
 494:	c2ef 000e      	muluw %sp@(14),%d1
 498:	d081           	addl %d1,%d0
 49a:	2f40 0010      	movel %d0,%sp@(16)
 49e:	221f           	movel %sp@+,%d1
 4a0:	201f           	movel %sp@+,%d0
 4a2:	2f57 0004      	movel %sp@,%sp@(4)
 4a6:	588f           	addql #4,%sp
 4a8:	4e75           	rts
 4aa:	4e5e           	unlk %fp
 4ac:	4e75           	rts
 4ae:	2549 5f4d      	movel %a1,%a2@(24397)
 4b2:	554c           	subqw #2,%a4
 4b4:	3420           	movew %a0@-,%d2
 4b6:	4e56 0000      	linkw %fp,#0
 4ba:	2f00           	movel %d0,%sp@-
 4bc:	2f01           	movel %d1,%sp@-
 4be:	202f 0014      	movel %sp@(20),%d0
 4c2:	222f 0010      	movel %sp@(16),%d1
 4c6:	4eba 0014      	jsr %pc@(0x4dc)
 4ca:	2f41 0014      	movel %d1,%sp@(20)
 4ce:	221f           	movel %sp@+,%d1
 4d0:	201f           	movel %sp@+,%d0
 4d2:	4e5e           	unlk %fp
 4d4:	2f57 0004      	movel %sp@,%sp@(4)
 4d8:	588f           	addql #4,%sp
 4da:	4e75           	rts
 4dc:	4e56 0000      	linkw %fp,#0
 4e0:	2c5f           	moveal %sp@+,%fp
 4e2:	48e7 3e00      	moveml %d2-%d6,%sp@-
 4e6:	2a00           	movel %d0,%d5
 4e8:	6a02           	bpls 0x4ec
 4ea:	4480           	negl %d0
 4ec:	2c01           	movel %d1,%d6
 4ee:	6a02           	bpls 0x4f2
 4f0:	4481           	negl %d1
 4f2:	2401           	movel %d1,%d2
 4f4:	4842           	swap %d2
 4f6:	4a42           	tstw %d2
 4f8:	661c           	bnes 0x516
 4fa:	3600           	movew %d0,%d3
 4fc:	4240           	clrw %d0
 4fe:	4840           	swap %d0
 500:	6704           	beqs 0x506
 502:	80c1           	divuw %d1,%d0
 504:	3400           	movew %d0,%d2
 506:	4842           	swap %d2
 508:	3003           	movew %d3,%d0
 50a:	80c1           	divuw %d1,%d0
 50c:	3400           	movew %d0,%d2
 50e:	2202           	movel %d2,%d1
 510:	4240           	clrw %d0
 512:	4840           	swap %d0
 514:	601c           	bras 0x532
 516:	2400           	movel %d0,%d2
 518:	2601           	movel %d1,%d3
 51a:	4280           	clrl %d0
 51c:	4281           	clrl %d1
 51e:	781f           	moveq #31,%d4
 520:	d482           	addl %d2,%d2
 522:	d180           	addxl %d0,%d0
 524:	d281           	addl %d1,%d1
 526:	b083           	cmpl %d3,%d0
 528:	6d04           	blts 0x52e
 52a:	9083           	subl %d3,%d0
 52c:	5201           	addqb #1,%d1
 52e:	51cc fff0      	dbf %d4,0x520
 532:	4a85           	tstl %d5
 534:	6a02           	bpls 0x538
 536:	4480           	negl %d0
 538:	bb86           	eorl %d5,%d6
 53a:	6a02           	bpls 0x53e
 53c:	4481           	negl %d1
 53e:	4cdf 007c      	moveml %sp@+,%d2-%d6
 542:	4e75           	rts
 544:	4e5e           	unlk %fp
 546:	4e75           	rts
 548:	4944           	.short 0x4944
 54a:	4956           	.short 0x4956
 54c:	4d4f           	.short 0x4d4f
 54e:	4420           	negb %a0@-
 550:	48e7 f8e0      	moveml %d0-%d4/%a0-%a2,%sp@-
 554:	41ef 0024      	lea %sp@(36),%a0
 558:	3010           	movew %a0@,%d0
 55a:	4250           	clrw %a0@
 55c:	3200           	movew %d0,%d1
 55e:	e849           	lsrw #4,%d1
 560:	3401           	movew %d1,%d2
 562:	5242           	addqw #1,%d2
 564:	3602           	movew %d2,%d3
 566:	e34b           	lslw #1,%d3
 568:	224f           	moveal %sp,%a1
 56a:	9ec3           	subaw %d3,%sp
 56c:	244f           	moveal %sp,%a2
 56e:	383c 0012      	movew #18,%d4
 572:	34d9           	movew %a1@+,%a2@+
 574:	5344           	subqw #1,%d4
 576:	66fa           	bnes 0x572
 578:	204a           	moveal %a2,%a0
 57a:	425a           	clrw %a2@+
 57c:	5342           	subqw #1,%d2
 57e:	66fa           	bnes 0x57a
 580:	30c3           	movew %d3,%a0@+
 582:	4242           	clrw %d2
 584:	0240 000f      	andiw #15,%d0
 588:	01c2           	bset %d0,%d2
 58a:	3082           	movew %d2,%a0@
 58c:	4cdf 071f      	moveml %sp@+,%d0-%d4/%a0-%a2
 590:	4e75           	rts
 592:	42a7           	clrl %sp@-
 594:	48e7 f0c0      	moveml %d0-%d3/%a0-%a1,%sp@-
 598:	41ef 0020      	lea %sp@(32),%a0
 59c:	3018           	movew %a0@+,%d0
 59e:	d0c0           	addaw %d0,%a0
 5a0:	2248           	moveal %a0,%a1
 5a2:	3219           	movew %a1@+,%d1
 5a4:	d2c1           	addaw %d1,%a1
 5a6:	3600           	movew %d0,%d3
 5a8:	b240           	cmpw %d0,%d1
 5aa:	6c02           	bges 0x5ae
 5ac:	3601           	movew %d1,%d3
 5ae:	e24b           	lsrw #1,%d3
 5b0:	6004           	bras 0x5b6
 5b2:	3420           	movew %a0@-,%d2
 5b4:	8561           	orw %d2,%a1@-
 5b6:	5343           	subqw #1,%d3
 5b8:	6af8           	bpls 0x5b2
 5ba:	9041           	subw %d1,%d0
 5bc:	6710           	beqs 0x5ce
 5be:	6d0c           	blts 0x5cc
 5c0:	d240           	addw %d0,%d1
 5c2:	e248           	lsrw #1,%d0
 5c4:	3320           	movew %a0@-,%a1@-
 5c6:	5340           	subqw #1,%d0
 5c8:	6efa           	bgts 0x5c4
 5ca:	6002           	bras 0x5ce
 5cc:	d2c0           	addaw %d0,%a1
 5ce:	3301           	movew %d1,%a1@-
 5d0:	206f 001c      	moveal %sp@(28),%a0
 5d4:	2308           	movel %a0,%a1@-
 5d6:	2f49 0018      	movel %a1,%sp@(24)
 5da:	4cdf 030f      	moveml %sp@+,%d0-%d3/%a0-%a1
 5de:	2e5f           	moveal %sp@+,%sp
 5e0:	4e75           	rts
 5e2:	42a7           	clrl %sp@-
 5e4:	48e7 f0c0      	moveml %d0-%d3/%a0-%a1,%sp@-
 5e8:	41ef 0020      	lea %sp@(32),%a0
 5ec:	3018           	movew %a0@+,%d0
 5ee:	d0c0           	addaw %d0,%a0
 5f0:	2248           	moveal %a0,%a1
 5f2:	3219           	movew %a1@+,%d1
 5f4:	d2c1           	addaw %d1,%a1
 5f6:	3600           	movew %d0,%d3
 5f8:	b240           	cmpw %d0,%d1
 5fa:	6c02           	bges 0x5fe
 5fc:	3601           	movew %d1,%d3
 5fe:	e24b           	lsrw #1,%d3
 600:	6006           	bras 0x608
 602:	3420           	movew %a0@-,%d2
 604:	4642           	notw %d2
 606:	c561           	andw %d2,%a1@-
 608:	5343           	subqw #1,%d3
 60a:	6af6           	bpls 0x602
 60c:	9041           	subw %d1,%d0
 60e:	6e02           	bgts 0x612
 610:	d2c0           	addaw %d0,%a1
 612:	3301           	movew %d1,%a1@-
 614:	206f 001c      	moveal %sp@(28),%a0
 618:	2308           	movel %a0,%a1@-
 61a:	2f49 0018      	movel %a1,%sp@(24)
 61e:	4cdf 030f      	moveml %sp@+,%d0-%d3/%a0-%a1
 622:	2e5f           	moveal %sp@+,%sp
 624:	4e75           	rts
 626:	9efc 0100      	subaw #256,%sp
 62a:	48e7 c0c0      	moveml %d0-%d1/%a0-%a1,%sp@-
 62e:	302f 0114      	movew %sp@(276),%d0
 632:	322f 0116      	movew %sp@(278),%d1
 636:	41ef 0118      	lea %sp@(280),%a0
 63a:	226f 0110      	moveal %sp@(272),%a1
 63e:	9240           	subw %d0,%d1
 640:	6c08           	bges 0x64a
 642:	4260           	clrw %a0@-
 644:	5441           	addqw #2,%d1
 646:	6bfa           	bmis 0x642
 648:	6002           	bras 0x64c
 64a:	d0c1           	addaw %d1,%a0
 64c:	2109           	movel %a1,%a0@-
 64e:	2f48 0010      	movel %a0,%sp@(16)
 652:	4cdf 0303      	moveml %sp@+,%d0-%d1/%a0-%a1
 656:	2e5f           	moveal %sp@+,%sp
 658:	4e75           	rts
 65a:	4e56 0000      	linkw %fp,#0
 65e:	42ad fb6a      	clrl %a5@(-1174)
 662:	422d fb64      	clrb %a5@(-1180)
 666:	422d fb65      	clrb %a5@(-1179)
 66a:	42ad fb5e      	clrl %a5@(-1186)
 66e:	42ad fb5a      	clrl %a5@(-1190)
 672:	42ad fb4e      	clrl %a5@(-1202)
 676:	4e5e           	unlk %fp
 678:	4e75           	rts
 67a:	a549           	_HPurge
 67c:	4e49           	trap #9
 67e:	5448           	addqw #2,%a0
 680:	4541           	.short 0x4541
 682:	0000 2038      	orib #56,%d0
 686:	0824 0840      	btst #64,%a4@-
 68a:	000f           	.short 0x000f
 68c:	2f40 0004      	movel %d0,%sp@(4)
 690:	4e75           	rts
 692:	302f 0004      	movew %sp@(4),%d0
 696:	b078 0936      	cmpw 0x936,%d0
 69a:	6602           	bnes 0x69e
 69c:	4e75           	rts
 69e:	3e00           	movew %d0,%d7
 6a0:	2478 0358      	moveal 0x358,%a2
 6a4:	9efc 0032      	subaw #50,%sp
 6a8:	204f           	moveal %sp,%a0
 6aa:	42a8 0012      	clrl %a0@(18)
 6ae:	316a 004e 0016 	movew %a2@(78),%a0@(22)
 6b4:	4a6a 0048      	tstw %a2@(72)
 6b8:	6602           	bnes 0x6bc
 6ba:	6002           	bras 0x6be
 6bc:	a013           	_FlushVol
 6be:	2452           	moveal %a2@,%a2
 6c0:	200a           	movel %a2,%d0
 6c2:	66ea           	bnes 0x6ae
 6c4:	08b8 0007 0261 	bclr #7,0x261
 6ca:	2078 0aec      	moveal 0xaec,%a0
 6ce:	7004           	moveq #4,%d0
 6d0:	a024           	_SetHandleSize
 6d2:	2050           	moveal %a0@,%a0
 6d4:	4290           	clrl %a0@
 6d6:	42b8 0000      	clrl 0x0
 6da:	41f8 0942      	lea 0x942,%a0
 6de:	4260           	clrw %a0@-
 6e0:	3107           	movew %d7,%a0@-
 6e2:	45f8 0910      	lea 0x910,%a2
 6e6:	210a           	movel %a2,%a0@-
 6e8:	a9f2           	_Launch
 6ea:	41fa 007e      	lea %pc@(0x76a),%a0
 6ee:	20ef 0008      	movel %sp@(8),%a0@+
 6f2:	6608           	bnes 0x6fc
 6f4:	41fa 0066      	lea %pc@(0x75c),%a0
 6f8:	a034           	_VRemove
 6fa:	6028           	bras 0x724
 6fc:	20ef 0004      	movel %sp@(4),%a0@+
 700:	41fa 005a      	lea %pc@(0x75c),%a0
 704:	43fa 0024      	lea %pc@(0x72a),%a1
 708:	2149 0006      	movel %a1,%a0@(6)
 70c:	40c0           	movew %sr,%d0
 70e:	0040 0700      	oriw #1792,%d0
 712:	46c0           	movew %d0,%sr
 714:	43f8 0162      	lea 0x162,%a1
 718:	2091           	movel %a1@,%a0@
 71a:	2288           	movel %a0,%a1@
 71c:	40c0           	movew %sr,%d0
 71e:	0240 f8ff      	andiw #-1793,%d0
 722:	46c0           	movew %d0,%sr
 724:	205f           	moveal %sp@+,%a0
 726:	504f           	addqw #8,%sp
 728:	4ed0           	jmp %a0@
 72a:	41fa 0030      	lea %pc@(0x75c),%a0
 72e:	317c 0001 000a 	movew #1,%a0@(10)
 734:	207a 0034      	moveal %pc@(0x76a),%a0
 738:	4a10           	tstb %a0@
 73a:	671e           	beqs 0x75a
 73c:	4210           	clrb %a0@
 73e:	2278 01d4      	moveal 0x1d4,%a1
 742:	207a 002a      	moveal %pc@(0x76e),%a0
 746:	0850 0000      	bchg #0,%a0@
 74a:	6708           	beqs 0x754
 74c:	08e9 0006 1e00 	bset #6,%a1@(7680)
 752:	4e75           	rts
 754:	08a9 0006 1e00 	bclr #6,%a1@(7680)
 75a:	4e75           	rts
 75c:	0000 0000      	orib #0,%d0
 760:	0001 0000      	orib #0,%d1
 764:	0000 0002      	orib #2,%d0
 768:	0001 0000      	orib #0,%d1
 76c:	0000 0000      	orib #0,%d0
 770:	0000 226f      	orib #111,%d0
 774:	0004 2e9f      	orib #-97,%d4
 778:	41f8 0a3c      	lea 0xa3c,%a0
 77c:	20d9           	movel %a1@+,%a0@+
 77e:	20d9           	movel %a1@+,%a0@+
 780:	4e75           	rts
 782:	2078 0a78      	moveal 0xa78,%a0
 786:	226f 0006      	moveal %sp@(6),%a1
 78a:	302f 0004      	movew %sp@(4),%d0
 78e:	48c0           	extl %d0
 790:	2408           	movel %a0,%d2
 792:	d480           	addl %d0,%d2
 794:	21c2 0a78      	movel %d2,0xa78
 798:	a02e           	_BlockMove
 79a:	2057           	moveal %sp@,%a0
 79c:	defc 000a      	addaw #10,%sp
 7a0:	4ed0           	jmp %a0@
 7a2:	4e56 fffa      	linkw %fp,#-6
 7a6:	42a7           	clrl %sp@-
 7a8:	a975           	_TickCount
 7aa:	302e 0008      	movew %fp@(8),%d0
 7ae:	48c0           	extl %d0
 7b0:	d09f           	addl %sp@+,%d0
 7b2:	2d40 fffa      	movel %d0,%fp@(-6)
 7b6:	42a7           	clrl %sp@-
 7b8:	a975           	_TickCount
 7ba:	202e fffa      	movel %fp@(-6),%d0
 7be:	b09f           	cmpl %sp@+,%d0
 7c0:	5dc0           	slt %d0
 7c2:	6c0c           	bges 0x7d0
 7c4:	4a6e 0008      	tstw %fp@(8)
 7c8:	56c1           	sne %d1
 7ca:	c001           	andb %d1,%d0
 7cc:	6702           	beqs 0x7d0
 7ce:	6018           	bras 0x7e8
 7d0:	4267           	clrw %sp@-
 7d2:	3f3c 000a      	movew #10,%sp@-
 7d6:	486d ffec      	pea %a5@(-20)
 7da:	4eba fb36      	jsr %pc@(0x312)
 7de:	1d5f ffff      	moveb %sp@+,%fp@(-1)
 7e2:	102e ffff      	moveb %fp@(-1),%d0
 7e6:	67ce           	beqs 0x7b6
 7e8:	102e 000a      	moveb %fp@(10),%d0
 7ec:	670a           	beqs 0x7f8
 7ee:	3f3c ffff      	movew #-1,%sp@-
 7f2:	4267           	clrw %sp@-
 7f4:	201f           	movel %sp@+,%d0
 7f6:	a032           	_FlushEvents
 7f8:	4e5e           	unlk %fp
 7fa:	2e9f           	movel %sp@+,%sp@
 7fc:	4e75           	rts
 7fe:	4e56 0000      	linkw %fp,#0
 802:	2f2d ff34      	movel %a5@(-204),%sp@-
 806:	2f2d fec8      	movel %a5@(-312),%sp@-
 80a:	7040           	moveq #64,%d0
 80c:	c1fc 0156      	mulsw #342,%d0
 810:	48c0           	extl %d0
 812:	2f00           	movel %d0,%sp@-
 814:	4eba f920      	jsr %pc@(0x136)
 818:	4e5e           	unlk %fp
 81a:	4e75           	rts
 81c:	4e56 febc      	linkw %fp,#-324
 820:	48e7 0118      	moveml %d7/%a3-%a4,%sp@-
 824:	206e 0008      	moveal %fp@(8),%a0
 828:	43ee ff00      	lea %fp@(-256),%a1
 82c:	7040           	moveq #64,%d0
 82e:	22d8           	movel %a0@+,%a1@+
 830:	5340           	subqw #1,%d0
 832:	6efa           	bgts 0x82e
 834:	4267           	clrw %sp@-
 836:	486e ff00      	pea %fp@(-256)
 83a:	4267           	clrw %sp@-
 83c:	486e fefc      	pea %fp@(-260)
 840:	4eba f91c      	jsr %pc@(0x15e)
 844:	4a5f           	tstw %sp@+
 846:	6600 00a8      	bnew 0x8f0
 84a:	4ead 018a      	jsr %a5@(394)  ; -> CODE 4 + 0x1e
 84e:	41ed ff32      	lea %a5@(-206),%a0
 852:	2f08           	movel %a0,%sp@-
 854:	a873           	_SetPort
 856:	486e fec4      	pea %fp@(-316)
 85a:	a8ea           	_SetStdProcs
 85c:	41fa ff24      	lea %pc@(0x782),%a0
 860:	2d48 fef0      	movel %a0,%fp@(-272)
 864:	700a           	moveq #10,%d0
 866:	2d40 fef8      	movel %d0,%fp@(-264)
 86a:	42a7           	clrl %sp@-
 86c:	2f2e fef8      	movel %fp@(-264),%sp@-
 870:	4eba f880      	jsr %pc@(0xf2)
 874:	285f           	moveal %sp@+,%a4
 876:	2f0c           	movel %a4,%sp@-
 878:	4eba f88e      	jsr %pc@(0x108)
 87c:	4267           	clrw %sp@-
 87e:	3f2e fefc      	movew %fp@(-260),%sp@-
 882:	486e fef8      	pea %fp@(-264)
 886:	2f14           	movel %a4@,%sp@-
 888:	4eba f92a      	jsr %pc@(0x1b4)
 88c:	3e1f           	movew %sp@+,%d7
 88e:	2f0c           	movel %a4,%sp@-
 890:	4eba f880      	jsr %pc@(0x112)
 894:	2054           	moveal %a4@,%a0
 896:	5488           	addql #2,%a0
 898:	43ed ff42      	lea %a5@(-190),%a1
 89c:	20d9           	movel %a1@+,%a0@+
 89e:	20d9           	movel %a1@+,%a0@+
 8a0:	267c 0000 0a78 	moveal #2680,%a3
 8a6:	26ad fec8      	movel %a5@(-312),%a3@
 8aa:	2d7c 0000 5580 	movel #21888,%fp@(-264)
 8b0:	fef8 
 8b2:	a852           	_HideCursor
 8b4:	4267           	clrw %sp@-
 8b6:	3f2e fefc      	movew %fp@(-260),%sp@-
 8ba:	486e fef8      	pea %fp@(-264)
 8be:	2f13           	movel %a3@,%sp@-
 8c0:	4eba f8f2      	jsr %pc@(0x1b4)
 8c4:	3e1f           	movew %sp@+,%d7
 8c6:	41ee fec4      	lea %fp@(-316),%a0
 8ca:	2b48 ff9a      	movel %a0,%a5@(-102)
 8ce:	2f0c           	movel %a4,%sp@-
 8d0:	486d ff42      	pea %a5@(-190)
 8d4:	a8f6           	_DrawPicture
 8d6:	42ad ff9a      	clrl %a5@(-102)
 8da:	2f0c           	movel %a4,%sp@-
 8dc:	4eba f820      	jsr %pc@(0xfe)
 8e0:	4267           	clrw %sp@-
 8e2:	3f2e fefc      	movew %fp@(-260),%sp@-
 8e6:	4eba f8b0      	jsr %pc@(0x198)
 8ea:	3e1f           	movew %sp@+,%d7
 8ec:	4eba ff10      	jsr %pc@(0x7fe)
 8f0:	4cdf 1880      	moveml %sp@+,%d7/%a3-%a4
 8f4:	4e5e           	unlk %fp
 8f6:	2e9f           	movel %sp@+,%sp@
 8f8:	4e75           	rts
 8fa:	4e56 fff8      	linkw %fp,#-8
 8fe:	206e 0008      	moveal %fp@(8),%a0
 902:	43ee fff8      	lea %fp@(-8),%a1
 906:	22d8           	movel %a0@+,%a1@+
 908:	22d8           	movel %a0@+,%a1@+
 90a:	41ed fec6      	lea %a5@(-314),%a0
 90e:	2f08           	movel %a0,%sp@-
 910:	a873           	_SetPort
 912:	486e fff8      	pea %fp@(-8)
 916:	a87c           	_BackPat
 918:	486d fed6      	pea %a5@(-298)
 91c:	a8a3           	_EraseRect
 91e:	41ed ff32      	lea %a5@(-206),%a0
 922:	2f08           	movel %a0,%sp@-
 924:	a873           	_SetPort
 926:	486e fff8      	pea %fp@(-8)
 92a:	a87c           	_BackPat
 92c:	486d ff42      	pea %a5@(-190)
 930:	a8a3           	_EraseRect
 932:	486e fff8      	pea %fp@(-8)
 936:	4eba fe3a      	jsr %pc@(0x772)
 93a:	4e5e           	unlk %fp
 93c:	2e9f           	movel %sp@+,%sp@
 93e:	4e75           	rts
 940:	226f 0004      	moveal %sp@(4),%a1
 944:	41f8 0834      	lea 0x834,%a0
 948:	22d8           	movel %a0@+,%a1@+
 94a:	22d8           	movel %a0@+,%a1@+
 94c:	4cdf 0300      	moveml %sp@+,%a0-%a1
 950:	4ed0           	jmp %a0@
