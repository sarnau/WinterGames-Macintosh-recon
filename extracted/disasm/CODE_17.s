; CODE 17: 2934 bytes, header jt_offset=816 jt_count=2
; addresses are relative to the code start (resource offset 4)
   0:	4e56 fffe      	linkw %fp,#-2
   4:	2f07           	movel %d7,%sp@-
   6:	486d fc46      	pea %a5@(-954)
   a:	4ead 0102      	jsr %a5@(258)  ; -> CODE 1 + 0x772
   e:	3f3c 02bc      	movew #700,%sp@-
  12:	1f3c 0001      	moveb #1,%sp@-
  16:	487a 0038      	pea %pc@(0x50)
  1a:	4ead 027a      	jsr %a5@(634)  ; -> CODE 5 + 0x1a6
  1e:	4247           	clrw %d7
  20:	6022           	bras 0x44
  22:	2007           	movel %d7,%d0
  24:	41ed fe4a      	lea %a5@(-438),%a0
  28:	e540           	aslw #2,%d0
  2a:	48e7 8080      	moveml %d0/%a0,%sp@-
  2e:	42a7           	clrl %sp@-
  30:	720a           	moveq #10,%d1
  32:	2f01           	movel %d1,%sp@-
  34:	4ead 020a      	jsr %a5@(522)  ; -> CODE 4 + 0xa8
  38:	221f           	movel %sp@+,%d1
  3a:	4cdf 0101      	moveml %sp@+,%d0/%a0
  3e:	2181 0000      	movel %d1,%a0@(0,%d0:w)
  42:	5247           	addqw #1,%d7
  44:	0c47 0001      	cmpiw #1,%d7
  48:	6fd8           	bles 0x22
  4a:	2e1f           	movel %sp@+,%d7
  4c:	4e5e           	unlk %fp
  4e:	4e75           	rts
  50:	0753           	bchg %d3,%a3@
  52:	6b69           	bmis 0xbd
  54:	4a75 6d70 4e56 	tstw %a5@(4e56fffe)
  5a:	fffe 
  5c:	2f07           	movel %d7,%sp@-
  5e:	3f3c 02bc      	movew #700,%sp@-
  62:	4ead 01b2      	jsr %a5@(434)  ; -> CODE 4 + 0xd34
  66:	4247           	clrw %d7
  68:	6012           	bras 0x7c
  6a:	2007           	movel %d7,%d0
  6c:	41ed fe4a      	lea %a5@(-438),%a0
  70:	e540           	aslw #2,%d0
  72:	2f30 0000      	movel %a0@(0,%d0:w),%sp@-
  76:	4ead 019a      	jsr %a5@(410)  ; -> CODE 4 + 0x100
  7a:	5247           	addqw #1,%d7
  7c:	0c47 0001      	cmpiw #1,%d7
  80:	6fe8           	bles 0x6a
  82:	2e1f           	movel %sp@+,%d7
  84:	4e5e           	unlk %fp
  86:	4e75           	rts
  88:	4e56 fff4      	linkw %fp,#-12
  8c:	48e7 0708      	moveml %d5-%d7/%a4,%sp@-
  90:	422e 0008      	clrb %fp@(8)
  94:	102d fb83      	moveb %a5@(-1149),%d0
  98:	6702           	beqs 0x9c
  9a:	60f8           	bras 0x94
  9c:	486e fff4      	pea %fp@(-12)
  a0:	a874           	_GetPort
  a2:	102d fb82      	moveb %a5@(-1150),%d0
  a6:	6714           	beqs 0xbc
  a8:	41ed fec6      	lea %a5@(-314),%a0
  ac:	2b48 ff9e      	movel %a0,%a5@(-98)
  b0:	41ed ff32      	lea %a5@(-206),%a0
  b4:	2b48 ffa2      	movel %a0,%a5@(-94)
  b8:	4247           	clrw %d7
  ba:	6012           	bras 0xce
  bc:	41ed ff32      	lea %a5@(-206),%a0
  c0:	2b48 ff9e      	movel %a0,%a5@(-98)
  c4:	41ed fec6      	lea %a5@(-314),%a0
  c8:	2b48 ffa2      	movel %a0,%a5@(-94)
  cc:	7e01           	moveq #1,%d7
  ce:	2f2d ff9e      	movel %a5@(-98),%sp@-
  d2:	a873           	_SetPort
  d4:	4246           	clrw %d6
  d6:	4245           	clrw %d5
  d8:	0c2d 0003 fc61 	cmpib #3,%a5@(-927)
  de:	6604           	bnes 0xe4
  e0:	7c07           	moveq #7,%d6
  e2:	7a01           	moveq #1,%d5
  e4:	2007           	movel %d7,%d0
  e6:	41ed fe98      	lea %a5@(-360),%a0
  ea:	e540           	aslw #2,%d0
  ec:	2f30 0000      	movel %a0@(0,%d0:w),%sp@-
  f0:	4ead 021a      	jsr %a5@(538)  ; -> CODE 4 + 0x6aa
  f4:	49ed fe60      	lea %a5@(-416),%a4
  f8:	302c 002c      	movew %a4@(44),%d0
  fc:	9046           	subw %d6,%d0
  fe:	3f00           	movew %d0,%sp@-
 100:	2005           	movel %d5,%d0
 102:	d06c 0010      	addw %a4@(16),%d0
 106:	3f00           	movew %d0,%sp@-
 108:	2007           	movel %d7,%d0
 10a:	41ed fe98      	lea %a5@(-360),%a0
 10e:	e540           	aslw #2,%d0
 110:	2f30 0000      	movel %a0@(0,%d0:w),%sp@-
 114:	42a7           	clrl %sp@-
 116:	486d fea0      	pea %a5@(-352)
 11a:	4ead 029a      	jsr %a5@(666)  ; -> CODE 6 + 0x1dc
 11e:	205f           	moveal %sp@+,%a0
 120:	2f10           	movel %a0@,%sp@-
 122:	206d ff9e      	moveal %a5@(-98),%a0
 126:	4868 0002      	pea %a0@(2)
 12a:	4ead 0272      	jsr %a5@(626)  ; -> CODE 4 + 0x56e
 12e:	0c2d 0001 fc60 	cmpib #1,%a5@(-928)
 134:	6600 00b2      	bnew 0x1e8
 138:	3f3c 0100      	movew #256,%sp@-
 13c:	3f3c 0160      	movew #352,%sp@-
 140:	41ed fc6e      	lea %a5@(-914),%a0
 144:	2f08           	movel %a0,%sp@-
 146:	42a7           	clrl %sp@-
 148:	2f2d feba      	movel %a5@(-326),%sp@-
 14c:	3f3c 0030      	movew #48,%sp@-
 150:	4ead 0242      	jsr %a5@(578)  ; -> CODE 4 + 0x206
 154:	205f           	moveal %sp@+,%a0
 156:	2f10           	movel %a0@,%sp@-
 158:	206d ff9e      	moveal %a5@(-98),%a0
 15c:	4868 0002      	pea %a0@(2)
 160:	4ead 0272      	jsr %a5@(626)  ; -> CODE 4 + 0x56e
 164:	41ed fc6c      	lea %a5@(-916),%a0
 168:	1030 7000      	moveb %a0@(0,%d7:w),%d0
 16c:	6746           	beqs 0x1b4
 16e:	41ed fc6c      	lea %a5@(-916),%a0
 172:	4230 7000      	clrb %a0@(0,%d7:w)
 176:	2007           	movel %d7,%d0
 178:	41ed fe4a      	lea %a5@(-438),%a0
 17c:	e540           	aslw #2,%d0
 17e:	2f30 0000      	movel %a0@(0,%d0:w),%sp@-
 182:	4ead 01aa      	jsr %a5@(426)  ; -> CODE 4 + 0x810
 186:	3f3c 0026      	movew #38,%sp@-
 18a:	3f3c 0180      	movew #384,%sp@-
 18e:	2007           	movel %d7,%d0
 190:	41ed fe4a      	lea %a5@(-438),%a0
 194:	e540           	aslw #2,%d0
 196:	2f30 0000      	movel %a0@(0,%d0:w),%sp@-
 19a:	42a7           	clrl %sp@-
 19c:	486d fe52      	pea %a5@(-430)
 1a0:	4ead 029a      	jsr %a5@(666)  ; -> CODE 6 + 0x1dc
 1a4:	205f           	moveal %sp@+,%a0
 1a6:	2f10           	movel %a0@,%sp@-
 1a8:	206d ff9e      	moveal %a5@(-98),%a0
 1ac:	4868 0002      	pea %a0@(2)
 1b0:	4ead 026a      	jsr %a5@(618)  ; -> CODE 4 + 0x6de
 1b4:	3f3c 0079      	movew #121,%sp@-
 1b8:	3f3c 0180      	movew #384,%sp@-
 1bc:	41ed fc6e      	lea %a5@(-914),%a0
 1c0:	2f08           	movel %a0,%sp@-
 1c2:	42a7           	clrl %sp@-
 1c4:	2f2d feba      	movel %a5@(-326),%sp@-
 1c8:	102d fc68      	moveb %a5@(-920),%d0
 1cc:	4880           	extw %d0
 1ce:	d07c 0031      	addw #49,%d0
 1d2:	3f00           	movew %d0,%sp@-
 1d4:	4ead 0242      	jsr %a5@(578)  ; -> CODE 4 + 0x206
 1d8:	205f           	moveal %sp@+,%a0
 1da:	2f10           	movel %a0@,%sp@-
 1dc:	206d ff9e      	moveal %a5@(-98),%a0
 1e0:	4868 0002      	pea %a0@(2)
 1e4:	4ead 026a      	jsr %a5@(618)  ; -> CODE 4 + 0x6de
 1e8:	1b7c 0001 fb83 	moveb #1,%a5@(-1149)
 1ee:	2f2e fff4      	movel %fp@(-12),%sp@-
 1f2:	a873           	_SetPort
 1f4:	0c2d 0003 fc61 	cmpib #3,%a5@(-927)
 1fa:	56c0           	sne %d0
 1fc:	6614           	bnes 0x212
 1fe:	2f00           	movel %d0,%sp@-
 200:	42a7           	clrl %sp@-
 202:	a975           	_TickCount
 204:	221f           	movel %sp@+,%d1
 206:	201f           	movel %sp@+,%d0
 208:	b2ad fc56      	cmpl %a5@(-938),%d1
 20c:	5ec1           	sgt %d1
 20e:	8001           	orb %d1,%d0
 210:	674e           	beqs 0x260
 212:	3d7c 0400 fffa 	movew #1024,%fp@(-6)
 218:	486d fe60      	pea %a5@(-416)
 21c:	486e fffa      	pea %fp@(-6)
 220:	4ead 0262      	jsr %a5@(610)  ; -> CODE 4 + 0x886
 224:	4280           	clrl %d0
 226:	302e fffa      	movew %fp@(-6),%d0
 22a:	c0bc 0000 0020 	andl #32,%d0
 230:	4a80           	tstl %d0
 232:	6706           	beqs 0x23a
 234:	1d7c 0001 0008 	moveb #1,%fp@(8)
 23a:	4267           	clrw %sp@-
 23c:	486d fe60      	pea %a5@(-416)
 240:	4ead 02b2      	jsr %a5@(690)  ; -> CODE 6 + 0x29e
 244:	101f           	moveb %sp@+,%d0
 246:	6706           	beqs 0x24e
 248:	1b7c 0001 fc69 	moveb #1,%a5@(-919)
 24e:	3d7c 0800 fffa 	movew #2048,%fp@(-6)
 254:	486d fe60      	pea %a5@(-416)
 258:	486e fffa      	pea %fp@(-6)
 25c:	4ead 0262      	jsr %a5@(610)  ; -> CODE 4 + 0x886
 260:	4280           	clrl %d0
 262:	302e fffa      	movew %fp@(-6),%d0
 266:	c0bc 0000 0002 	andl #2,%d0
 26c:	4a80           	tstl %d0
 26e:	56c0           	sne %d0
 270:	4400           	negb %d0
 272:	1b40 fc6a      	moveb %d0,%a5@(-918)
 276:	4cdf 10e0      	moveml %sp@+,%d5-%d7/%a4
 27a:	4e5e           	unlk %fp
 27c:	4e75           	rts
 27e:	4e56 0000      	linkw %fp,#0
 282:	2f2d fe9c      	movel %a5@(-356),%sp@-
 286:	4ead 021a      	jsr %a5@(538)  ; -> CODE 4 + 0x6aa
 28a:	2f2d fe98      	movel %a5@(-360),%sp@-
 28e:	4ead 021a      	jsr %a5@(538)  ; -> CODE 4 + 0x6aa
 292:	4e5e           	unlk %fp
 294:	4e75           	rts
 296:	4e56 fffe      	linkw %fp,#-2
 29a:	2f07           	movel %d7,%sp@-
 29c:	487a 0064      	pea %pc@(0x302)
 2a0:	4ead 0032      	jsr %a5@(50)  ; -> CODE 1 + 0x81c
 2a4:	4247           	clrw %d7
 2a6:	6012           	bras 0x2ba
 2a8:	2007           	movel %d7,%d0
 2aa:	41ed fe4a      	lea %a5@(-438),%a0
 2ae:	e540           	aslw #2,%d0
 2b0:	2070 0000      	moveal %a0@(0,%d0:w),%a0
 2b4:	10bc ffff      	moveb #-1,%a0@
 2b8:	5247           	addqw #1,%d7
 2ba:	0c47 0001      	cmpiw #1,%d7
 2be:	6fe8           	bles 0x2a8
 2c0:	3f3c 02bc      	movew #700,%sp@-
 2c4:	3f3c 02bc      	movew #700,%sp@-
 2c8:	4267           	clrw %sp@-
 2ca:	4ead 01ca      	jsr %a5@(458)  ; -> CODE 4 + 0xdec
 2ce:	422d fc60      	clrb %a5@(-928)
 2d2:	422d fc61      	clrb %a5@(-927)
 2d6:	42ad fc5a      	clrl %a5@(-934)
 2da:	1b7c 003c fc5e 	moveb #60,%a5@(-930)
 2e0:	422d fc5f      	clrb %a5@(-929)
 2e4:	1b7c 0004 fc62 	moveb #4,%a5@(-926)
 2ea:	422d fc64      	clrb %a5@(-924)
 2ee:	422d fc65      	clrb %a5@(-923)
 2f2:	1b7c 0014 fc66 	moveb #20,%a5@(-922)
 2f8:	422d fc69      	clrb %a5@(-919)
 2fc:	2e1f           	movel %sp@+,%d7
 2fe:	4e5e           	unlk %fp
 300:	4e75           	rts
 302:	0b53           	bchg %d5,%a3@
 304:	6b69           	bmis 0x36f
 306:	4a75 6d70 2e70 	tstw %a5@(2e706963)
 30c:	6963 
 30e:	4e56 fffe      	linkw %fp,#-2
 312:	2f07           	movel %d7,%sp@-
 314:	4eba ff68      	jsr %pc@(0x27e)
 318:	487a 0092      	pea %pc@(0x3ac)
 31c:	4ead 0032      	jsr %a5@(50)  ; -> CODE 1 + 0x81c
 320:	3f3c 02bd      	movew #701,%sp@-
 324:	3f3c 02bd      	movew #701,%sp@-
 328:	3f3c 0001      	movew #1,%sp@-
 32c:	4ead 01ca      	jsr %a5@(458)  ; -> CODE 4 + 0xdec
 330:	4247           	clrw %d7
 332:	601c           	bras 0x350
 334:	2007           	movel %d7,%d0
 336:	41ed fe4a      	lea %a5@(-438),%a0
 33a:	e540           	aslw #2,%d0
 33c:	2070 0000      	moveal %a0@(0,%d0:w),%a0
 340:	10bc ffff      	moveb #-1,%a0@
 344:	41ed fc6c      	lea %a5@(-916),%a0
 348:	11bc 0001 7000 	moveb #1,%a0@(0,%d7:w)
 34e:	5247           	addqw #1,%d7
 350:	0c47 0001      	cmpiw #1,%d7
 354:	6fde           	bles 0x334
 356:	486d fe52      	pea %a5@(-430)
 35a:	3f3c 0002      	movew #2,%sp@-
 35e:	2f2d feb6      	movel %a5@(-330),%sp@-
 362:	2f2d feba      	movel %a5@(-326),%sp@-
 366:	4ead 02ba      	jsr %a5@(698)  ; -> CODE 6 + 0x3a
 36a:	1b7c 0001 fc60 	moveb #1,%a5@(-928)
 370:	1b7c 0003 fc61 	moveb #3,%a5@(-927)
 376:	42a7           	clrl %sp@-
 378:	a975           	_TickCount
 37a:	201f           	movel %sp@+,%d0
 37c:	d0bc 0000 00b4 	addl #180,%d0
 382:	2b40 fcd4      	movel %d0,%a5@(-812)
 386:	202d fcd4      	movel %a5@(-812),%d0
 38a:	720a           	moveq #10,%d1
 38c:	9081           	subl %d1,%d0
 38e:	2b40 fc56      	movel %d0,%a5@(-938)
 392:	42ad fc52      	clrl %a5@(-942)
 396:	422d fcd9      	clrb %a5@(-807)
 39a:	422d fc69      	clrb %a5@(-919)
 39e:	422d fc68      	clrb %a5@(-920)
 3a2:	4ead 02ea      	jsr %a5@(746)  ; -> CODE 10 + 0x40
 3a6:	2e1f           	movel %sp@+,%d7
 3a8:	4e5e           	unlk %fp
 3aa:	4e75           	rts
 3ac:	0c53 6b69      	cmpiw #27497,%a3@
 3b0:	4a75 6d70 322e 	tstw %a5@(322e7069)
 3b6:	7069 
 3b8:	6300 4e56      	blsw 0x5210
 3bc:	0000 2f0c      	orib #12,%d0
 3c0:	102d fc69      	moveb %a5@(-919),%d0
 3c4:	670e           	beqs 0x3d4
 3c6:	486d fea0      	pea %a5@(-352)
 3ca:	2f3c 7fff ffff 	movel #2147483647,%sp@-
 3d0:	4ead 0292      	jsr %a5@(658)  ; -> CODE 6 + 0x84
 3d4:	422d fc69      	clrb %a5@(-919)
 3d8:	49ed fe60      	lea %a5@(-416),%a4
 3dc:	0c6c 017a 0010 	cmpiw #378,%a4@(16)
 3e2:	6f3c           	bles 0x420
 3e4:	0c6c 01a9 0010 	cmpiw #425,%a4@(16)
 3ea:	6f0e           	bles 0x3fa
 3ec:	1b7c 0001 fc61 	moveb #1,%a5@(-927)
 3f2:	28bc ffff e000 	movel #-8192,%a4@
 3f8:	6026           	bras 0x420
 3fa:	4267           	clrw %sp@-
 3fc:	a974           	_Button
 3fe:	101f           	moveb %sp@+,%d0
 400:	671e           	beqs 0x420
 402:	1b7c 0002 fc61 	moveb #2,%a5@(-927)
 408:	3f3c 0002      	movew #2,%sp@-
 40c:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
 410:	297c 0000 1e00 	movel #7680,%a4@(28)
 416:	001c 
 418:	297c fffe 4000 	movel #-114688,%a4@(32)
 41e:	0020 
 420:	285f           	moveal %sp@+,%a4
 422:	4e5e           	unlk %fp
 424:	4e75           	rts
 426:	4e56 0000      	linkw %fp,#0
 42a:	4a6d fe80      	tstw %a5@(-384)
 42e:	6d14           	blts 0x444
 430:	486d fea0      	pea %a5@(-352)
 434:	3f3c 0001      	movew #1,%sp@-
 438:	2f2d feb6      	movel %a5@(-330),%sp@-
 43c:	2f2d feba      	movel %a5@(-326),%sp@-
 440:	4ead 02ba      	jsr %a5@(698)  ; -> CODE 6 + 0x3a
 444:	4e5e           	unlk %fp
 446:	4e75           	rts
 448:	4e56 0000      	linkw %fp,#0
 44c:	102d fc6a      	moveb %a5@(-918),%d0
 450:	670e           	beqs 0x460
 452:	1b7c 0001 fc63 	moveb #1,%a5@(-925)
 458:	3f3c 0005      	movew #5,%sp@-
 45c:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
 460:	4e5e           	unlk %fp
 462:	4e75           	rts
 464:	4e56 fffc      	linkw %fp,#-4
 468:	4a2d fc67      	tstb %a5@(-921)
 46c:	6602           	bnes 0x470
 46e:	604c           	bras 0x4bc
 470:	4a2d fc68      	tstb %a5@(-920)
 474:	6608           	bnes 0x47e
 476:	1b6d fc67 fc68 	moveb %a5@(-921),%a5@(-920)
 47c:	603e           	bras 0x4bc
 47e:	102d fc68      	moveb %a5@(-920),%d0
 482:	4880           	extw %d0
 484:	5340           	subqw #1,%d0
 486:	3d40 fffc      	movew %d0,%fp@(-4)
 48a:	102d fc67      	moveb %a5@(-921),%d0
 48e:	4880           	extw %d0
 490:	5340           	subqw #1,%d0
 492:	3d40 fffe      	movew %d0,%fp@(-2)
 496:	4280           	clrl %d0
 498:	302e fffc      	movew %fp@(-4),%d0
 49c:	4281           	clrl %d1
 49e:	322e fffe      	movew %fp@(-2),%d1
 4a2:	b380           	eorl %d1,%d0
 4a4:	0c80 0000 0001 	cmpil #1,%d0
 4aa:	660a           	bnes 0x4b6
 4ac:	422d fc68      	clrb %a5@(-920)
 4b0:	4ead 02ea      	jsr %a5@(746)  ; -> CODE 10 + 0x40
 4b4:	6006           	bras 0x4bc
 4b6:	1b6d fc67 fc68 	moveb %a5@(-921),%a5@(-920)
 4bc:	4e5e           	unlk %fp
 4be:	4e75           	rts
 4c0:	4e56 fffc      	linkw %fp,#-4
 4c4:	48e7 0300      	moveml %d6-%d7,%sp@-
 4c8:	4eba ff9a      	jsr %pc@(0x464)
 4cc:	0c2d 0004 fc62 	cmpib #4,%a5@(-926)
 4d2:	57c0           	seq %d0
 4d4:	670a           	beqs 0x4e0
 4d6:	4a2d fc68      	tstb %a5@(-920)
 4da:	57c1           	seq %d1
 4dc:	8001           	orb %d1,%d0
 4de:	6702           	beqs 0x4e2
 4e0:	605c           	bras 0x53e
 4e2:	102d fc68      	moveb %a5@(-920),%d0
 4e6:	4880           	extw %d0
 4e8:	5340           	subqw #1,%d0
 4ea:	3e00           	movew %d0,%d7
 4ec:	102d fc62      	moveb %a5@(-926),%d0
 4f0:	4880           	extw %d0
 4f2:	3c00           	movew %d0,%d6
 4f4:	4280           	clrl %d0
 4f6:	3007           	movew %d7,%d0
 4f8:	4281           	clrl %d1
 4fa:	3206           	movew %d6,%d1
 4fc:	b380           	eorl %d1,%d0
 4fe:	3c00           	movew %d0,%d6
 500:	3006           	movew %d6,%d0
 502:	6706           	beqs 0x50a
 504:	5340           	subqw #1,%d0
 506:	6706           	beqs 0x50e
 508:	6008           	bras 0x512
 50a:	7e02           	moveq #2,%d7
 50c:	6006           	bras 0x514
 50e:	7efd           	moveq #-3,%d7
 510:	6002           	bras 0x514
 512:	4247           	clrw %d7
 514:	102d fc64      	moveb %a5@(-924),%d0
 518:	4880           	extw %d0
 51a:	d047           	addw %d7,%d0
 51c:	1b40 fc64      	moveb %d0,%a5@(-924)
 520:	4a2d fc64      	tstb %a5@(-924)
 524:	6c0a           	bges 0x530
 526:	422d fc64      	clrb %a5@(-924)
 52a:	1b7c 0004 fc62 	moveb #4,%a5@(-926)
 530:	0c2d 007b fc64 	cmpib #123,%a5@(-924)
 536:	6f06           	bles 0x53e
 538:	1b7c 0078 fc64 	moveb #120,%a5@(-924)
 53e:	4cdf 00c0      	moveml %sp@+,%d6-%d7
 542:	4e5e           	unlk %fp
 544:	4e75           	rts
 546:	4e56 0000      	linkw %fp,#0
 54a:	1b7c 0001 fc6c 	moveb #1,%a5@(-916)
 550:	1b7c 0001 fc6d 	moveb #1,%a5@(-915)
 556:	4e5e           	unlk %fp
 558:	4e75           	rts
 55a:	4e56 fffc      	linkw %fp,#-4
 55e:	48e7 0300      	moveml %d6-%d7,%sp@-
 562:	422d fcd9      	clrb %a5@(-807)
 566:	0c2d 000f fc64 	cmpib #15,%a5@(-924)
 56c:	6d16           	blts 0x584
 56e:	102d fc64      	moveb %a5@(-924),%d0
 572:	4880           	extw %d0
 574:	907c 000f      	subw #15,%d0
 578:	48c0           	extl %d0
 57a:	81fc 001c      	divsw #28,%d0
 57e:	5240           	addqw #1,%d0
 580:	1b40 fcd9      	moveb %d0,%a5@(-807)
 584:	4a2d fcd9      	tstb %a5@(-807)
 588:	6732           	beqs 0x5bc
 58a:	102d fc62      	moveb %a5@(-926),%d0
 58e:	4880           	extw %d0
 590:	670e           	beqs 0x5a0
 592:	5340           	subqw #1,%d0
 594:	670e           	beqs 0x5a4
 596:	5340           	subqw #1,%d0
 598:	670e           	beqs 0x5a8
 59a:	5340           	subqw #1,%d0
 59c:	670e           	beqs 0x5ac
 59e:	6010           	bras 0x5b0
 5a0:	4247           	clrw %d7
 5a2:	600e           	bras 0x5b2
 5a4:	7e08           	moveq #8,%d7
 5a6:	600a           	bras 0x5b2
 5a8:	7e04           	moveq #4,%d7
 5aa:	6006           	bras 0x5b2
 5ac:	7e0c           	moveq #12,%d7
 5ae:	6002           	bras 0x5b2
 5b0:	4247           	clrw %d7
 5b2:	102d fcd9      	moveb %a5@(-807),%d0
 5b6:	4880           	extw %d0
 5b8:	de40           	addw %d0,%d7
 5ba:	6002           	bras 0x5be
 5bc:	4247           	clrw %d7
 5be:	102d fea8      	moveb %a5@(-344),%d0
 5c2:	0240 00ff      	andiw #255,%d0
 5c6:	3c00           	movew %d0,%d6
 5c8:	1b47 fea8      	moveb %d7,%a5@(-344)
 5cc:	1b47 fe5a      	moveb %d7,%a5@(-422)
 5d0:	bc47           	cmpw %d7,%d6
 5d2:	6704           	beqs 0x5d8
 5d4:	4eba ff70      	jsr %pc@(0x546)
 5d8:	4cdf 00c0      	moveml %sp@+,%d6-%d7
 5dc:	4e5e           	unlk %fp
 5de:	4e75           	rts
 5e0:	4e56 fff2      	linkw %fp,#-14
 5e4:	48e7 0708      	moveml %d5-%d7/%a4,%sp@-
 5e8:	0c2d 001c fc5e 	cmpib #28,%a5@(-930)
 5ee:	6f7a           	bles 0x66a
 5f0:	302d fc5e      	movew %a5@(-930),%d0
 5f4:	48c0           	extl %d0
 5f6:	d0ad fc5a      	addl %a5@(-934),%d0
 5fa:	2b40 fc5a      	movel %d0,%a5@(-934)
 5fe:	102d fcd9      	moveb %a5@(-807),%d0
 602:	4880           	extw %d0
 604:	5340           	subqw #1,%d0
 606:	3e00           	movew %d0,%d7
 608:	4a47           	tstw %d7
 60a:	6c34           	bges 0x640
 60c:	4247           	clrw %d7
 60e:	4a2d fc65      	tstb %a5@(-923)
 612:	6f2a           	bles 0x63e
 614:	102d fc66      	moveb %a5@(-922),%d0
 618:	4880           	extw %d0
 61a:	122d fc65      	moveb %a5@(-923),%d1
 61e:	4881           	extw %d1
 620:	9041           	subw %d1,%d0
 622:	1b40 fc66      	moveb %d0,%a5@(-922)
 626:	4a2d fc66      	tstb %a5@(-922)
 62a:	6c04           	bges 0x630
 62c:	422d fc66      	clrb %a5@(-922)
 630:	422d fc65      	clrb %a5@(-923)
 634:	1b7c 0004 fc62 	moveb #4,%a5@(-926)
 63a:	422d fc64      	clrb %a5@(-924)
 63e:	600e           	bras 0x64e
 640:	102d fc65      	moveb %a5@(-923),%d0
 644:	4880           	extw %d0
 646:	be40           	cmpw %d0,%d7
 648:	6f04           	bles 0x64e
 64a:	1b47 fc65      	moveb %d7,%a5@(-923)
 64e:	7c0e           	moveq #14,%d6
 650:	4a2d fcd9      	tstb %a5@(-807)
 654:	6f0a           	bles 0x660
 656:	2007           	movel %d7,%d0
 658:	e340           	aslw #1,%d0
 65a:	d07c 000f      	addw #15,%d0
 65e:	3c00           	movew %d0,%d6
 660:	302d fc5e      	movew %a5@(-930),%d0
 664:	9046           	subw %d6,%d0
 666:	3b40 fc5e      	movew %d0,%a5@(-930)
 66a:	42a7           	clrl %sp@-
 66c:	a975           	_TickCount
 66e:	202d fc52      	movel %a5@(-942),%d0
 672:	b09f           	cmpl %sp@+,%d0
 674:	6c00 00a4      	bgew 0x71a
 678:	42a7           	clrl %sp@-
 67a:	a975           	_TickCount
 67c:	201f           	movel %sp@+,%d0
 67e:	720a           	moveq #10,%d1
 680:	d081           	addl %d1,%d0
 682:	2b40 fc52      	movel %d0,%a5@(-942)
 686:	202d fc5a      	movel %a5@(-934),%d0
 68a:	e088           	lsrl #8,%d0
 68c:	3a00           	movew %d0,%d5
 68e:	2005           	movel %d5,%d0
 690:	48c0           	extl %d0
 692:	81fc 001a      	divsw #26,%d0
 696:	122d fdfc      	moveb %a5@(-516),%d1
 69a:	4881           	extw %d1
 69c:	41ed fcb6      	lea %a5@(-842),%a0
 6a0:	c3fc 0024      	mulsw #36,%d1
 6a4:	3180 1006      	movew %d0,%a0@(6,%d1:w)
 6a8:	2f2d ff9e      	movel %a5@(-98),%sp@-
 6ac:	a873           	_SetPort
 6ae:	486e fff4      	pea %fp@(-12)
 6b2:	3f3c 01a8      	movew #424,%sp@-
 6b6:	3f3c 007f      	movew #127,%sp@-
 6ba:	3f3c 01e8      	movew #488,%sp@-
 6be:	3f3c 0088      	movew #136,%sp@-
 6c2:	a8a7           	_SetRect
 6c4:	486e fff4      	pea %fp@(-12)
 6c8:	486d fc3e      	pea %a5@(-962)
 6cc:	a8a5           	_FillRect
 6ce:	3f3c 000b      	movew #11,%sp@-
 6d2:	a889           	_TextMode
 6d4:	102d fdfc      	moveb %a5@(-516),%d0
 6d8:	4880           	extw %d0
 6da:	41ed fcb6      	lea %a5@(-842),%a0
 6de:	c1fc 0024      	mulsw #36,%d0
 6e2:	2f30 0004      	movel %a0@(4,%d0:w),%sp@-
 6e6:	1f3c 000b      	moveb #11,%sp@-
 6ea:	3f3c 01a8      	movew #424,%sp@-
 6ee:	3f3c 0088      	movew #136,%sp@-
 6f2:	4ead 023a      	jsr %a5@(570)  ; -> CODE 4 + 0x532
 6f6:	286d ff9e      	moveal %a5@(-98),%a4
 6fa:	486c 0002      	pea %a4@(2)
 6fe:	206d ffa2      	moveal %a5@(-94),%a0
 702:	4868 0002      	pea %a0@(2)
 706:	486e fff4      	pea %fp@(-12)
 70a:	486e fff4      	pea %fp@(-12)
 70e:	4267           	clrw %sp@-
 710:	42a7           	clrl %sp@-
 712:	a8ec           	_CopyBits
 714:	3f3c 0009      	movew #9,%sp@-
 718:	a889           	_TextMode
 71a:	4cdf 10e0      	moveml %sp@+,%d5-%d7/%a4
 71e:	4e5e           	unlk %fp
 720:	4e75           	rts
 722:	4e56 0000      	linkw %fp,#0
 726:	0c2d 002c fc5e 	cmpib #44,%a5@(-930)
 72c:	6e02           	bgts 0x730
 72e:	6028           	bras 0x758
 730:	0c2d 0004 fc62 	cmpib #4,%a5@(-926)
 736:	660c           	bnes 0x744
 738:	42a7           	clrl %sp@-
 73a:	a975           	_TickCount
 73c:	7003           	moveq #3,%d0
 73e:	c09f           	andl %sp@+,%d0
 740:	1b40 fc62      	moveb %d0,%a5@(-926)
 744:	0c2d 007c fc64 	cmpib #124,%a5@(-924)
 74a:	6c0c           	bges 0x758
 74c:	102d fc64      	moveb %a5@(-924),%d0
 750:	4880           	extw %d0
 752:	5240           	addqw #1,%d0
 754:	1b40 fc64      	moveb %d0,%a5@(-924)
 758:	4e5e           	unlk %fp
 75a:	4e75           	rts
 75c:	4e56 0000      	linkw %fp,#0
 760:	42a7           	clrl %sp@-
 762:	a975           	_TickCount
 764:	202d fcd4      	movel %a5@(-812),%d0
 768:	b09f           	cmpl %sp@+,%d0
 76a:	6e00 00b8      	bgtw 0x824
 76e:	0c2d 0028 fc5e 	cmpib #40,%a5@(-930)
 774:	6e00 00ae      	bgtw 0x824
 778:	102d fea8      	moveb %a5@(-344),%d0
 77c:	0240 00ff      	andiw #255,%d0
 780:	4a40           	tstw %d0
 782:	6648           	bnes 0x7cc
 784:	1b7c 0004 fc61 	moveb #4,%a5@(-927)
 78a:	486d fea0      	pea %a5@(-352)
 78e:	3f3c 0005      	movew #5,%sp@-
 792:	2f2d feb6      	movel %a5@(-330),%sp@-
 796:	2f2d feba      	movel %a5@(-326),%sp@-
 79a:	4ead 02ba      	jsr %a5@(698)  ; -> CODE 6 + 0x3a
 79e:	486d fe52      	pea %a5@(-430)
 7a2:	3f3c 0006      	movew #6,%sp@-
 7a6:	2f2d feb6      	movel %a5@(-330),%sp@-
 7aa:	2f2d feba      	movel %a5@(-326),%sp@-
 7ae:	4ead 02ba      	jsr %a5@(698)  ; -> CODE 6 + 0x3a
 7b2:	3f3c 0003      	movew #3,%sp@-
 7b6:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
 7ba:	2b7c 0000 2000 	movel #8192,%a5@(-416)
 7c0:	fe60 
 7c2:	2b7c 0002 0000 	movel #131072,%a5@(-404)
 7c8:	fe6c 
 7ca:	6068           	bras 0x834
 7cc:	1b7c 0006 fc61 	moveb #6,%a5@(-927)
 7d2:	486d fea0      	pea %a5@(-352)
 7d6:	3f3c 0003      	movew #3,%sp@-
 7da:	2f2d feb6      	movel %a5@(-330),%sp@-
 7de:	2f2d feba      	movel %a5@(-326),%sp@-
 7e2:	4ead 02ba      	jsr %a5@(698)  ; -> CODE 6 + 0x3a
 7e6:	486d fe52      	pea %a5@(-430)
 7ea:	3f3c 0004      	movew #4,%sp@-
 7ee:	2f2d feb6      	movel %a5@(-330),%sp@-
 7f2:	2f2d feba      	movel %a5@(-326),%sp@-
 7f6:	4ead 02ba      	jsr %a5@(698)  ; -> CODE 6 + 0x3a
 7fa:	3f3c 0004      	movew #4,%sp@-
 7fe:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
 802:	102d fc66      	moveb %a5@(-922),%d0
 806:	4880           	extw %d0
 808:	907c 0012      	subw #18,%d0
 80c:	1b40 fc66      	moveb %d0,%a5@(-922)
 810:	4a2d fc66      	tstb %a5@(-922)
 814:	6c04           	bges 0x81a
 816:	422d fc66      	clrb %a5@(-922)
 81a:	2b7c ffff fd80 	movel #-640,%a5@(-416)
 820:	fe60 
 822:	6010           	bras 0x834
 824:	4eba fc9a      	jsr %pc@(0x4c0)
 828:	4eba fd30      	jsr %pc@(0x55a)
 82c:	4eba fdb2      	jsr %pc@(0x5e0)
 830:	4eba fef0      	jsr %pc@(0x722)
 834:	4e5e           	unlk %fp
 836:	4e75           	rts
 838:	4e56 fffa      	linkw %fp,#-6
 83c:	48e7 0308      	moveml %d6-%d7/%a4,%sp@-
 840:	42a7           	clrl %sp@-
 842:	a975           	_TickCount
 844:	2e1f           	movel %sp@+,%d7
 846:	486d fea0      	pea %a5@(-352)
 84a:	2f07           	movel %d7,%sp@-
 84c:	4ead 0292      	jsr %a5@(658)  ; -> CODE 6 + 0x84
 850:	206d fea4      	moveal %a5@(-348),%a0
 854:	2850           	moveal %a0@,%a4
 856:	102d fc69      	moveb %a5@(-919),%d0
 85a:	6706           	beqs 0x862
 85c:	1b6c 0003 fea8 	moveb %a4@(3),%a5@(-344)
 862:	49ed fe52      	lea %a5@(-430),%a4
 866:	102c 0008      	moveb %a4@(8),%d0
 86a:	0240 00ff      	andiw #255,%d0
 86e:	3c00           	movew %d0,%d6
 870:	486d fe52      	pea %a5@(-430)
 874:	2f07           	movel %d7,%sp@-
 876:	4ead 0292      	jsr %a5@(658)  ; -> CODE 6 + 0x84
 87a:	102c 0008      	moveb %a4@(8),%d0
 87e:	0240 00ff      	andiw #255,%d0
 882:	b046           	cmpw %d6,%d0
 884:	6704           	beqs 0x88a
 886:	4eba fcbe      	jsr %pc@(0x546)
 88a:	0c2d 0006 fc61 	cmpib #6,%a5@(-927)
 890:	660c           	bnes 0x89e
 892:	4aad fe64      	tstl %a5@(-412)
 896:	6606           	bnes 0x89e
 898:	1b7c 0001 fc63 	moveb #1,%a5@(-925)
 89e:	4cdf 10c0      	moveml %sp@+,%d6-%d7/%a4
 8a2:	4e5e           	unlk %fp
 8a4:	4e75           	rts
 8a6:	4e56 0000      	linkw %fp,#0
 8aa:	4267           	clrw %sp@-
 8ac:	4ead 02f2      	jsr %a5@(754)  ; -> CODE 10 + 0x64
 8b0:	1b5f fc67      	moveb %sp@+,%a5@(-921)
 8b4:	102d fc61      	moveb %a5@(-927),%d0
 8b8:	4880           	extw %d0
 8ba:	6b3a           	bmis 0x8f6
 8bc:	0c40 0006      	cmpiw #6,%d0
 8c0:	6e34           	bgts 0x8f6
 8c2:	e348           	lslw #1,%d0
 8c4:	303b 0006      	movew %pc@(0x8cc,%d0:w),%d0
 8c8:	4efb 0000      	jmp %pc@(0x8ca,%d0:w)
 8cc:	0010 0016      	orib #22,%a0@
 8d0:	001c 0022      	orib #34,%a4@+
 8d4:	0028 002c 0028 	orib #44,%a0@(40)
 8da:	4eba fade      	jsr %pc@(0x3ba)
 8de:	6016           	bras 0x8f6
 8e0:	4eba fb66      	jsr %pc@(0x448)
 8e4:	6010           	bras 0x8f6
 8e6:	4eba fb3e      	jsr %pc@(0x426)
 8ea:	600a           	bras 0x8f6
 8ec:	4eba fe6e      	jsr %pc@(0x75c)
 8f0:	6004           	bras 0x8f6
 8f2:	4eba ff44      	jsr %pc@(0x838)
 8f6:	4e5e           	unlk %fp
 8f8:	4e75           	rts
 8fa:	4e56 0000      	linkw %fp,#0
 8fe:	3f3c 0001      	movew #1,%sp@-
 902:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
 906:	1b6d fe03 fc63 	moveb %a5@(-509),%a5@(-925)
 90c:	4eba ff98      	jsr %pc@(0x8a6)
 910:	4267           	clrw %sp@-
 912:	4eba f774      	jsr %pc@(0x88)
 916:	101f           	moveb %sp@+,%d0
 918:	6712           	beqs 0x92c
 91a:	4a2d fc60      	tstb %a5@(-928)
 91e:	6606           	bnes 0x926
 920:	4eba f9ec      	jsr %pc@(0x30e)
 924:	6006           	bras 0x92c
 926:	1b7c 0001 fc63 	moveb #1,%a5@(-925)
 92c:	102d fc63      	moveb %a5@(-925),%d0
 930:	67d4           	beqs 0x906
 932:	4e5e           	unlk %fp
 934:	4e75           	rts
 936:	4e56 fef0      	linkw %fp,#-272
 93a:	2f07           	movel %d7,%sp@-
 93c:	102d fe03      	moveb %a5@(-509),%d0
 940:	6610           	bnes 0x952
 942:	0c2d 0001 fc61 	cmpib #1,%a5@(-927)
 948:	57c1           	seq %d1
 94a:	8001           	orb %d1,%d0
 94c:	0240 0001      	andiw #1,%d0
 950:	6704           	beqs 0x956
 952:	6000 0180      	braw 0xad4
 956:	42ad fc52      	clrl %a5@(-942)
 95a:	4eba fc84      	jsr %pc@(0x5e0)
 95e:	422d fb83      	clrb %a5@(-1149)
 962:	4ead 01fa      	jsr %a5@(506)  ; -> CODE 4 + 0x2a
 966:	41ed fec6      	lea %a5@(-314),%a0
 96a:	2f08           	movel %a0,%sp@-
 96c:	a873           	_SetPort
 96e:	486e fff0      	pea %fp@(-16)
 972:	3f3c 0024      	movew #36,%sp@-
 976:	3f3c 0032      	movew #50,%sp@-
 97a:	3f3c 00e6      	movew #230,%sp@-
 97e:	3f3c 00af      	movew #175,%sp@-
 982:	a8a7           	_SetRect
 984:	486e fff0      	pea %fp@(-16)
 988:	3f3c fffc      	movew #-4,%sp@-
 98c:	3f3c fffc      	movew #-4,%sp@-
 990:	a8a9           	_InsetRect
 992:	486e fff0      	pea %fp@(-16)
 996:	486d fc46      	pea %a5@(-954)
 99a:	a8a5           	_FillRect
 99c:	486e fff0      	pea %fp@(-16)
 9a0:	a8a1           	_FrameRect
 9a2:	486e fff0      	pea %fp@(-16)
 9a6:	3f3c 0002      	movew #2,%sp@-
 9aa:	3f3c 0002      	movew #2,%sp@-
 9ae:	a8a9           	_InsetRect
 9b0:	3f3c 0002      	movew #2,%sp@-
 9b4:	3f3c 0002      	movew #2,%sp@-
 9b8:	a89b           	_PenSize
 9ba:	486e fff0      	pea %fp@(-16)
 9be:	a8a1           	_FrameRect
 9c0:	3f3c 0001      	movew #1,%sp@-
 9c4:	3f3c 0001      	movew #1,%sp@-
 9c8:	a89b           	_PenSize
 9ca:	42ae fff8      	clrl %fp@(-8)
 9ce:	202d fc5a      	movel %a5@(-934),%d0
 9d2:	e088           	lsrl #8,%d0
 9d4:	3e00           	movew %d0,%d7
 9d6:	2007           	movel %d7,%d0
 9d8:	48c0           	extl %d0
 9da:	81fc 001a      	divsw #26,%d0
 9de:	3e00           	movew %d0,%d7
 9e0:	0c47 0267      	cmpiw #615,%d7
 9e4:	6f0a           	bles 0x9f0
 9e6:	3f3c 0007      	movew #7,%sp@-
 9ea:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
 9ee:	6008           	bras 0x9f8
 9f0:	3f3c 0006      	movew #6,%sp@-
 9f4:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
 9f8:	3f3c 004b      	movew #75,%sp@-
 9fc:	3f3c 0049      	movew #73,%sp@-
 a00:	a893           	_MoveTo
 a02:	487a 0118      	pea %pc@(0xb1c)
 a06:	a884           	_DrawString
 a08:	3d47 fffa      	movew %d7,%fp@(-6)
 a0c:	3f3c 002e      	movew #46,%sp@-
 a10:	3f3c 0062      	movew #98,%sp@-
 a14:	a893           	_MoveTo
 a16:	487a 00f8      	pea %pc@(0xb10)
 a1a:	a884           	_DrawString
 a1c:	486e fef0      	pea %fp@(-272)
 a20:	2f2e fff8      	movel %fp@(-8),%sp@-
 a24:	1f3c 000b      	moveb #11,%sp@-
 a28:	4ead 0222      	jsr %a5@(546)  ; -> CODE 4 + 0x3ee
 a2c:	a884           	_DrawString
 a2e:	487a 00d8      	pea %pc@(0xb08)
 a32:	a884           	_DrawString
 a34:	2007           	movel %d7,%d0
 a36:	c1fc 0003      	mulsw #3,%d0
 a3a:	3d40 fffa      	movew %d0,%fp@(-6)
 a3e:	3f3c 002e      	movew #46,%sp@-
 a42:	3f3c 0076      	movew #118,%sp@-
 a46:	a893           	_MoveTo
 a48:	486e fef0      	pea %fp@(-272)
 a4c:	2f2e fff8      	movel %fp@(-8),%sp@-
 a50:	1f3c 000b      	moveb #11,%sp@-
 a54:	4ead 0222      	jsr %a5@(546)  ; -> CODE 4 + 0x3ee
 a58:	a884           	_DrawString
 a5a:	487a 009a      	pea %pc@(0xaf6)
 a5e:	a884           	_DrawString
 a60:	3f3c 0032      	movew #50,%sp@-
 a64:	3f3c 008a      	movew #138,%sp@-
 a68:	a893           	_MoveTo
 a6a:	102d fc66      	moveb %a5@(-922),%d0
 a6e:	4880           	extw %d0
 a70:	c1fc 000a      	mulsw #10,%d0
 a74:	3d40 fffa      	movew %d0,%fp@(-6)
 a78:	486e fef0      	pea %fp@(-272)
 a7c:	2f2e fff8      	movel %fp@(-8),%sp@-
 a80:	1f3c 000b      	moveb #11,%sp@-
 a84:	4ead 0222      	jsr %a5@(546)  ; -> CODE 4 + 0x3ee
 a88:	a884           	_DrawString
 a8a:	487a 005c      	pea %pc@(0xae8)
 a8e:	a884           	_DrawString
 a90:	3f3c 002e      	movew #46,%sp@-
 a94:	3f3c 009e      	movew #158,%sp@-
 a98:	a893           	_MoveTo
 a9a:	2007           	movel %d7,%d0
 a9c:	c1fc 0003      	mulsw #3,%d0
 aa0:	d06e fffa      	addw %fp@(-6),%d0
 aa4:	3d40 fffa      	movew %d0,%fp@(-6)
 aa8:	486e fef0      	pea %fp@(-272)
 aac:	2f2e fff8      	movel %fp@(-8),%sp@-
 ab0:	1f3c 000b      	moveb #11,%sp@-
 ab4:	4ead 0222      	jsr %a5@(546)  ; -> CODE 4 + 0x3ee
 ab8:	a884           	_DrawString
 aba:	487a 001e      	pea %pc@(0xada)
 abe:	a884           	_DrawString
 ac0:	102d fdfc      	moveb %a5@(-516),%d0
 ac4:	4880           	extw %d0
 ac6:	41ed fcb6      	lea %a5@(-842),%a0
 aca:	c1fc 0024      	mulsw #36,%d0
 ace:	21ae fff8 0004 	movel %fp@(-8),%a0@(4,%d0:w)
 ad4:	2e1f           	movel %sp@+,%d7
 ad6:	4e5e           	unlk %fp
 ad8:	4e75           	rts
 ada:	0d20           	btst %d6,%a0@-
 adc:	546f 7461      	addqw #2,%sp@(29793)
 ae0:	6c20           	bges 0xb02
 ae2:	506f 696e      	addqw #8,%sp@(26990)
 ae6:	7473           	moveq #115,%d2
 ae8:	0d20           	btst %d6,%a0@-
 aea:	5374 796c 6520 	subqw #1,%a4@(6520)@(0)
 af0:	506f 696e      	addqw #8,%sp@(26990)
 af4:	7473           	moveq #115,%d2
 af6:	1020           	moveb %a0@-,%d0
 af8:	4469 7374      	negw %a1@(29556)
 afc:	616e           	bsrs 0xb6c
 afe:	6365           	blss 0xb65
 b00:	2050           	moveal %a0@,%a0
 b02:	6f69           	bles 0xb6d
 b04:	6e74           	bgts 0xb7a
 b06:	7300           	.short 0x7300
 b08:	0720           	btst %d3,%a0@-
 b0a:	6d65           	blts 0xb71
 b0c:	7465           	moveq #101,%d2
 b0e:	7273           	moveq #115,%d1
 b10:	0b44           	bchg %d5,%d4
 b12:	6973           	bvss 0xb87
 b14:	7461           	moveq #97,%d2
 b16:	6e63           	bgts 0xb7b
 b18:	6520           	bcss 0xb3a
 b1a:	2d20           	movel %a0@-,%fp@-
 b1c:	0e53           	.short 0x0e53
 b1e:	6b69           	bmis 0xb89
 b20:	204a           	moveal %a2,%a0
 b22:	756d           	.short 0x756d
 b24:	7020           	moveq #32,%d0
 b26:	5363           	subqw #1,%a3@-
 b28:	6f72           	bles 0xb9c
 b2a:	6500 4e56      	bcsw 0x5982
 b2e:	0000 422d      	orib #45,%d0
 b32:	fe03           	.short 0xfe03
 b34:	4ead 01f2      	jsr %a5@(498)  ; -> CODE 4 + 0xe48
 b38:	4eba f75c      	jsr %pc@(0x296)
 b3c:	3f3c ffff      	movew #-1,%sp@-
 b40:	4267           	clrw %sp@-
 b42:	201f           	movel %sp@+,%d0
 b44:	a032           	_FlushEvents
 b46:	4267           	clrw %sp@-
 b48:	4eba f53e      	jsr %pc@(0x88)
 b4c:	1b5f fe03      	moveb %sp@+,%a5@(-509)
 b50:	4ead 024a      	jsr %a5@(586)  ; -> CODE 4 + 0xfc6
 b54:	4eba fda4      	jsr %pc@(0x8fa)
 b58:	4eba fddc      	jsr %pc@(0x936)
 b5c:	4ead 01a2      	jsr %a5@(418)  ; -> CODE 4 + 0x956
 b60:	4ead 004a      	jsr %a5@(74)  ; -> CODE 1 + 0x7fe
 b64:	102d fe03      	moveb %a5@(-509),%d0
 b68:	67ca           	beqs 0xb34
 b6a:	4eba f4ec      	jsr %pc@(0x58)
 b6e:	4e5e           	unlk %fp
 b70:	4e75           	rts
