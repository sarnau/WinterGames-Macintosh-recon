; CODE 21: 1918 bytes, header jt_offset=888 jt_count=3
; addresses are relative to the code start (resource offset 4)
   0:	4e56 ff46      	linkw %fp,#-186
   4:	48e7 0f18      	moveml %d4-%d7/%a3-%a4,%sp@-
   8:	42a7           	clrl %sp@-
   a:	2f3a 01ac      	movel %pc@(0x1b8),%sp@-
   e:	3f3c 0064      	movew #100,%sp@-
  12:	a9a0           	_GetResource
  14:	2b5f feb2      	movel %sp@+,%a5@(-334)
  18:	2f2d feb2      	movel %a5@(-334),%sp@-
  1c:	4ead 0172      	jsr %a5@(370)  ; -> CODE 3 + 0x0
  20:	102d fe05      	moveb %a5@(-507),%d0
  24:	4880           	extw %d0
  26:	6b18           	bmis 0x40
  28:	b07c 000f      	cmpw #15,%d0
  2c:	6e12           	bgts 0x40
  2e:	41fa 0188      	lea %pc@(0x1b8),%a0
  32:	3200           	movew %d0,%d1
  34:	e649           	lsrw #3,%d1
  36:	4441           	negw %d1
  38:	0130 10ff      	btst %d0,%a0@(ffffffffffffffff,%d1:w)
  3c:	0a3c 0004      	eorib #4,%ccr
  40:	57c0           	seq %d0
  42:	4400           	negb %d0
  44:	1d40 ff48      	moveb %d0,%fp@(-184)
  48:	422d fe01      	clrb %a5@(-511)
  4c:	41ed fec6      	lea %a5@(-314),%a0
  50:	2f08           	movel %a0,%sp@-
  52:	a873           	_SetPort
  54:	41ee ff4a      	lea %fp@(-182),%a0
  58:	2f08           	movel %a0,%sp@-
  5a:	4ead 038a      	jsr %a5@(906)  ; -> CODE 20 + 0x62
  5e:	4246           	clrw %d6
  60:	102d fdfd      	moveb %a5@(-515),%d0
  64:	4880           	extw %d0
  66:	3d40 ff46      	movew %d0,%fp@(-186)
  6a:	7e01           	moveq #1,%d7
  6c:	6000 00a2      	braw 0x110
  70:	2007           	movel %d7,%d0
  72:	41ed fcb6      	lea %a5@(-842),%a0
  76:	c1fc 0024      	mulsw #36,%d0
  7a:	49f0 0000      	lea %a0@(0,%d0:w),%a4
  7e:	2014           	movel %a4@,%d0
  80:	b0ac 0004      	cmpl %a4@(4),%d0
  84:	5ec0           	sgt %d0
  86:	4400           	negb %d0
  88:	1a00           	moveb %d0,%d5
  8a:	ba2e ff48      	cmpb %fp@(-184),%d5
  8e:	6604           	bnes 0x94
  90:	2954 0004      	movel %a4@,%a4@(4)
  94:	102d fe05      	moveb %a5@(-507),%d0
  98:	4880           	extw %d0
  9a:	c1fc 001c      	mulsw #28,%d0
  9e:	222c 0004      	movel %a4@(4),%d1
  a2:	41ee fe6a      	lea %fp@(-406),%a0
  a6:	b2b0 0000      	cmpl %a0@(0,%d0:w),%d1
  aa:	5ec0           	sgt %d0
  ac:	4400           	negb %d0
  ae:	1a00           	moveb %d0,%d5
  b0:	ba2e ff48      	cmpb %fp@(-184),%d5
  b4:	6656           	bnes 0x10c
  b6:	3c07           	movew %d7,%d6
  b8:	2006           	movel %d6,%d0
  ba:	41ed fcb6      	lea %a5@(-842),%a0
  be:	c1fc 0024      	mulsw #36,%d0
  c2:	47f0 0000      	lea %a0@(0,%d0:w),%a3
  c6:	102d fe05      	moveb %a5@(-507),%d0
  ca:	4880           	extw %d0
  cc:	c1fc 001c      	mulsw #28,%d0
  d0:	41ee fe6a      	lea %fp@(-406),%a0
  d4:	21ab 0004 0000 	movel %a3@(4),%a0@(0,%d0:w)
  da:	102d fe05      	moveb %a5@(-507),%d0
  de:	4880           	extw %d0
  e0:	c1fc 001c      	mulsw #28,%d0
  e4:	43ee fe6e      	lea %fp@(-402),%a1
  e8:	41f1 0000      	lea %a1@(0,%d0:w),%a0
  ec:	224b           	moveal %a3,%a1
  ee:	5089           	addql #8,%a1
  f0:	7005           	moveq #5,%d0
  f2:	20d9           	movel %a1@+,%a0@+
  f4:	5340           	subqw #1,%d0
  f6:	6efa           	bgts 0xf2
  f8:	102d fe05      	moveb %a5@(-507),%d0
  fc:	4880           	extw %d0
  fe:	c1fc 001c      	mulsw #28,%d0
 102:	41ee fe82      	lea %fp@(-382),%a0
 106:	21ab 001c 0000 	movel %a3@(28),%a0@(0,%d0:w)
 10c:	5247           	addqw #1,%d7
 10e:	6908           	bvss 0x118
 110:	be6e ff46      	cmpw %fp@(-186),%d7
 114:	6f00 ff5a      	blew 0x70
 118:	4204           	clrb %d4
 11a:	4a46           	tstw %d6
 11c:	6756           	beqs 0x174
 11e:	7801           	moveq #1,%d4
 120:	3f3c 0012      	movew #18,%sp@-
 124:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
 128:	486e fff8      	pea %fp@(-8)
 12c:	3f3c 0028      	movew #40,%sp@-
 130:	3f3c 0046      	movew #70,%sp@-
 134:	3f3c 01d3      	movew #467,%sp@-
 138:	3f3c 00aa      	movew #170,%sp@-
 13c:	a8a7           	_SetRect
 13e:	486e fff8      	pea %fp@(-8)
 142:	486d fc46      	pea %a5@(-954)
 146:	a8a5           	_FillRect
 148:	486e fff8      	pea %fp@(-8)
 14c:	a8a1           	_FrameRect
 14e:	3f3c 00b4      	movew #180,%sp@-
 152:	3f3c 005a      	movew #90,%sp@-
 156:	a893           	_MoveTo
 158:	487a 004a      	pea %pc@(0x1a4)
 15c:	a884           	_DrawString
 15e:	3f3c 003c      	movew #60,%sp@-
 162:	3f3c 0082      	movew #130,%sp@-
 166:	a893           	_MoveTo
 168:	486e ff4a      	pea %fp@(-182)
 16c:	1f2d fe05      	moveb %a5@(-507),%sp@-
 170:	4ead 0392      	jsr %a5@(914)  ; -> CODE 20 + 0x172
 174:	1004           	moveb %d4,%d0
 176:	670c           	beqs 0x184
 178:	1f3c 0001      	moveb #1,%sp@-
 17c:	3f3c 0258      	movew #600,%sp@-
 180:	4ead 0042      	jsr %a5@(66)  ; -> CODE 1 + 0x7a2
 184:	4ead 0182      	jsr %a5@(386)  ; -> CODE 3 + 0x18
 188:	41ee ff4a      	lea %fp@(-182),%a0
 18c:	2f08           	movel %a0,%sp@-
 18e:	1f04           	moveb %d4,%sp@-
 190:	4ead 0382      	jsr %a5@(898)  ; -> CODE 20 + 0x0
 194:	41ed 0382      	lea %a5@(898),%a0  ; -> CODE 20 + 0x0
 198:	2f08           	movel %a0,%sp@-
 19a:	a9f1           	_UnloadSeg
 19c:	4cdf 18f0      	moveml %sp@+,%d4-%d7/%a3-%a4
 1a0:	4e5e           	unlk %fp
 1a2:	4e75           	rts
 1a4:	104e           	.short 0x104e
 1a6:	6577           	bcss 0x21f
 1a8:	2057           	moveal %sp@,%a0
 1aa:	6f72           	bles 0x21e
 1ac:	6c64           	bges 0x212
 1ae:	2052           	moveal %a2@,%a0
 1b0:	6563           	bcss 0x215
 1b2:	6f72           	bles 0x226
 1b4:	6400 1d00      	bccw 0x1eb6
 1b8:	536e 6454      	subqw #1,%fp@(25684)
 1bc:	4e56 fffc      	linkw %fp,#-4
 1c0:	48e7 1108      	moveml %d3/%d7/%a4,%sp@-
 1c4:	42a7           	clrl %sp@-
 1c6:	2f3a 00a0      	movel %pc@(0x268),%sp@-
 1ca:	3f3c 0064      	movew #100,%sp@-
 1ce:	a9a0           	_GetResource
 1d0:	2b5f feb2      	movel %sp@+,%a5@(-334)
 1d4:	2f2d feb2      	movel %a5@(-334),%sp@-
 1d8:	4ead 0172      	jsr %a5@(370)  ; -> CODE 3 + 0x0
 1dc:	1b7c 000e fe05 	moveb #14,%a5@(-507)
 1e2:	102d fdfd      	moveb %a5@(-515),%d0
 1e6:	4880           	extw %d0
 1e8:	3d40 fffc      	movew %d0,%fp@(-4)
 1ec:	7e01           	moveq #1,%d7
 1ee:	606a           	bras 0x25a
 1f0:	2007           	movel %d7,%d0
 1f2:	41ed fcb6      	lea %a5@(-842),%a0
 1f6:	c1fc 0024      	mulsw #36,%d0
 1fa:	49f0 0000      	lea %a0@(0,%d0:w),%a4
 1fe:	4294           	clrl %a4@
 200:	42ac 0004      	clrl %a4@(4)
 204:	7000           	moveq #0,%d0
 206:	1200           	moveb %d0,%d1
 208:	0241 0001      	andiw #1,%d1
 20c:	e240           	asrw #1,%d0
 20e:	e509           	lslb #2,%d1
 210:	1434 0022      	moveb %a4@(22,%d0:w),%d2
 214:	e22a           	lsrb %d1,%d2
 216:	0242 000f      	andiw #15,%d2
 21a:	c5fc 0005      	mulsw #5,%d2
 21e:	7001           	moveq #1,%d0
 220:	1200           	moveb %d0,%d1
 222:	0241 0001      	andiw #1,%d1
 226:	e240           	asrw #1,%d0
 228:	e509           	lslb #2,%d1
 22a:	1634 0022      	moveb %a4@(22,%d0:w),%d3
 22e:	e22b           	lsrb %d1,%d3
 230:	0243 000f      	andiw #15,%d3
 234:	c7fc 0003      	mulsw #3,%d3
 238:	d443           	addw %d3,%d2
 23a:	7002           	moveq #2,%d0
 23c:	1200           	moveb %d0,%d1
 23e:	0241 0001      	andiw #1,%d1
 242:	e240           	asrw #1,%d0
 244:	e509           	lslb #2,%d1
 246:	1634 0022      	moveb %a4@(22,%d0:w),%d3
 24a:	e22b           	lsrb %d1,%d3
 24c:	0243 000f      	andiw #15,%d3
 250:	d443           	addw %d3,%d2
 252:	1942 0007      	moveb %d2,%a4@(7)
 256:	5247           	addqw #1,%d7
 258:	6906           	bvss 0x260
 25a:	be6e fffc      	cmpw %fp@(-4),%d7
 25e:	6f90           	bles 0x1f0
 260:	4cdf 1088      	moveml %sp@+,%d3/%d7/%a4
 264:	4e5e           	unlk %fp
 266:	4e75           	rts
 268:	536e 6454      	subqw #1,%fp@(25684)
 26c:	4e56 f8a2      	linkw %fp,#-1886
 270:	48e7 1f08      	moveml %d3-%d7/%a4,%sp@-
 274:	4267           	clrw %sp@-
 276:	487a 04fc      	pea %pc@(0x774)
 27a:	a997           	_OpenResFile
 27c:	3b5f fe0c      	movew %sp@+,%a5@(-500)
 280:	3f3c ffff      	movew #-1,%sp@-
 284:	4267           	clrw %sp@-
 286:	201f           	movel %sp@+,%d0
 288:	a032           	_FlushEvents
 28a:	3f3c 0309      	movew #777,%sp@-
 28e:	1f3c 0001      	moveb #1,%sp@-
 292:	4ead 01d2      	jsr %a5@(466)  ; -> CODE 4 + 0x90e
 296:	102d fe05      	moveb %a5@(-507),%d0
 29a:	4880           	extw %d0
 29c:	6b18           	bmis 0x2b6
 29e:	b07c 000f      	cmpw #15,%d0
 2a2:	6e12           	bgts 0x2b6
 2a4:	41fa 04ce      	lea %pc@(0x774),%a0
 2a8:	3200           	movew %d0,%d1
 2aa:	e649           	lsrw #3,%d1
 2ac:	4441           	negw %d1
 2ae:	0130 10ff      	btst %d0,%a0@(ffffffffffffffff,%d1:w)
 2b2:	0a3c 0004      	eorib #4,%ccr
 2b6:	57c0           	seq %d0
 2b8:	4400           	negb %d0
 2ba:	1c00           	moveb %d0,%d6
 2bc:	42ae fca4      	clrl %fp@(-860)
 2c0:	0c2d 000e fe04 	cmpib #14,%a5@(-508)
 2c6:	6618           	bnes 0x2e0
 2c8:	3f3c 0015      	movew #21,%sp@-
 2cc:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
 2d0:	42a7           	clrl %sp@-
 2d2:	a975           	_TickCount
 2d4:	201f           	movel %sp@+,%d0
 2d6:	d0bc 0000 0258 	addl #600,%d0
 2dc:	2d40 fca4      	movel %d0,%fp@(-860)
 2e0:	3d7c 0001 ffca 	movew #1,%fp@(-54)
 2e6:	6026           	bras 0x30e
 2e8:	302e ffca      	movew %fp@(-54),%d0
 2ec:	c1fc 0006      	mulsw #6,%d0
 2f0:	49f6 00ca      	lea %fp@(ffffffffffffffca,%d0:w),%a4
 2f4:	302e ffca      	movew %fp@(-54),%d0
 2f8:	41ed fcb6      	lea %a5@(-842),%a0
 2fc:	c1fc 0024      	mulsw #36,%d0
 300:	2970 0004 0002 	movel %a0@(4,%d0:w),%a4@(2)
 306:	38ae ffca      	movew %fp@(-54),%a4@
 30a:	526e ffca      	addqw #1,%fp@(-54)
 30e:	0c6e 0008 ffca 	cmpiw #8,%fp@(-54)
 314:	6fd2           	bles 0x2e8
 316:	0c2d 0001 fdfd 	cmpib #1,%a5@(-515)
 31c:	6f00 00c8      	blew 0x3e6
 320:	102d fdfd      	moveb %a5@(-515),%d0
 324:	4880           	extw %d0
 326:	3d40 ffca      	movew %d0,%fp@(-54)
 32a:	6000 00b0      	braw 0x3dc
 32e:	302e ffca      	movew %fp@(-54),%d0
 332:	5340           	subqw #1,%d0
 334:	3d40 f9a2      	movew %d0,%fp@(-1630)
 338:	7e01           	moveq #1,%d7
 33a:	6000 0094      	braw 0x3d0
 33e:	302e ffca      	movew %fp@(-54),%d0
 342:	c1fc 0006      	mulsw #6,%d0
 346:	2d76 00cc ffc2 	movel %fp@(ffffffffffffffcc,%d0:w),%fp@(-62)
 34c:	2007           	movel %d7,%d0
 34e:	c1fc 0006      	mulsw #6,%d0
 352:	2d76 00cc ffc6 	movel %fp@(ffffffffffffffcc,%d0:w),%fp@(-58)
 358:	202e ffc2      	movel %fp@(-62),%d0
 35c:	b0ae ffc6      	cmpl %fp@(-58),%d0
 360:	5dc0           	slt %d0
 362:	4400           	negb %d0
 364:	1d40 ffbf      	moveb %d0,%fp@(-65)
 368:	202e ffc2      	movel %fp@(-62),%d0
 36c:	b0ae ffc6      	cmpl %fp@(-58),%d0
 370:	5ec0           	sgt %d0
 372:	4400           	negb %d0
 374:	1d40 ffc0      	moveb %d0,%fp@(-64)
 378:	2006           	movel %d6,%d0
 37a:	c02e ffc0      	andb %fp@(-64),%d0
 37e:	2206           	movel %d6,%d1
 380:	0a01 0001      	eorib #1,%d1
 384:	c22e ffbf      	andb %fp@(-65),%d1
 388:	8001           	orb %d1,%d0
 38a:	6740           	beqs 0x3cc
 38c:	302e ffca      	movew %fp@(-54),%d0
 390:	c1fc 0006      	mulsw #6,%d0
 394:	41ee ffb8      	lea %fp@(-72),%a0
 398:	43f6 00ca      	lea %fp@(ffffffffffffffca,%d0:w),%a1
 39c:	20d9           	movel %a1@+,%a0@+
 39e:	3091           	movew %a1@,%a0@
 3a0:	2007           	movel %d7,%d0
 3a2:	c1fc 0006      	mulsw #6,%d0
 3a6:	322e ffca      	movew %fp@(-54),%d1
 3aa:	c3fc 0006      	mulsw #6,%d1
 3ae:	41f6 10ca      	lea %fp@(ffffffffffffffca,%d1:w),%a0
 3b2:	43f6 00ca      	lea %fp@(ffffffffffffffca,%d0:w),%a1
 3b6:	20d9           	movel %a1@+,%a0@+
 3b8:	3091           	movew %a1@,%a0@
 3ba:	2007           	movel %d7,%d0
 3bc:	c1fc 0006      	mulsw #6,%d0
 3c0:	41f6 00ca      	lea %fp@(ffffffffffffffca,%d0:w),%a0
 3c4:	43ee ffb8      	lea %fp@(-72),%a1
 3c8:	20d9           	movel %a1@+,%a0@+
 3ca:	3091           	movew %a1@,%a0@
 3cc:	5247           	addqw #1,%d7
 3ce:	6908           	bvss 0x3d8
 3d0:	be6e f9a2      	cmpw %fp@(-1630),%d7
 3d4:	6f00 ff68      	blew 0x33e
 3d8:	536e ffca      	subqw #1,%fp@(-54)
 3dc:	0c6e 0002 ffca 	cmpiw #2,%fp@(-54)
 3e2:	6c00 ff4a      	bgew 0x32e
 3e6:	0c2d 000e fe04 	cmpib #14,%a5@(-508)
 3ec:	6760           	beqs 0x44e
 3ee:	4205           	clrb %d5
 3f0:	6056           	bras 0x448
 3f2:	4885           	extw %d5
 3f4:	2005           	movel %d5,%d0
 3f6:	5240           	addqw #1,%d0
 3f8:	c1fc 0006      	mulsw #6,%d0
 3fc:	3236 00ca      	movew %fp@(ffffffffffffffca,%d0:w),%d1
 400:	41ed fcb6      	lea %a5@(-842),%a0
 404:	c3fc 0024      	mulsw #36,%d1
 408:	49f0 1000      	lea %a0@(0,%d1:w),%a4
 40c:	4885           	extw %d5
 40e:	2005           	movel %d5,%d0
 410:	4885           	extw %d5
 412:	1205           	moveb %d5,%d1
 414:	0241 0001      	andiw #1,%d1
 418:	2405           	movel %d5,%d2
 41a:	e242           	asrw #1,%d2
 41c:	e509           	lslb #2,%d1
 41e:	1634 2022      	moveb %a4@(22,%d2:w),%d3
 422:	e22b           	lsrb %d1,%d3
 424:	0243 000f      	andiw #15,%d3
 428:	5243           	addqw #1,%d3
 42a:	0243 000f      	andiw #15,%d3
 42e:	3200           	movew %d0,%d1
 430:	0241 0001      	andiw #1,%d1
 434:	e549           	lslw #2,%d1
 436:	e248           	lsrw #1,%d0
 438:	41f4 0022      	lea %a4@(22,%d0:w),%a0
 43c:	70f0           	moveq #-16,%d0
 43e:	e338           	rolb %d1,%d0
 440:	e32b           	lslb %d1,%d3
 442:	c110           	andb %d0,%a0@
 444:	8710           	orb %d3,%a0@
 446:	5205           	addqb #1,%d5
 448:	0c05 0002      	cmpib #2,%d5
 44c:	6fa4           	bles 0x3f2
 44e:	3d7c 0001 ffca 	movew #1,%fp@(-54)
 454:	6000 0294      	braw 0x6ea
 458:	302e ffca      	movew %fp@(-54),%d0
 45c:	c1fc 0006      	mulsw #6,%d0
 460:	3236 00ca      	movew %fp@(ffffffffffffffca,%d0:w),%d1
 464:	41ed fcb6      	lea %a5@(-842),%a0
 468:	c3fc 0024      	mulsw #36,%d1
 46c:	49f0 1000      	lea %a0@(0,%d1:w),%a4
 470:	102d fdfd      	moveb %a5@(-515),%d0
 474:	4880           	extw %d0
 476:	b06e ffca      	cmpw %fp@(-54),%d0
 47a:	5cc0           	sge %d0
 47c:	4400           	negb %d0
 47e:	1c00           	moveb %d0,%d6
 480:	0c6e 0003 ffca 	cmpiw #3,%fp@(-54)
 486:	6e5a           	bgts 0x4e2
 488:	302e ffca      	movew %fp@(-54),%d0
 48c:	5a40           	addqw #5,%d0
 48e:	3800           	movew %d0,%d4
 490:	2f2d fe06      	movel %a5@(-506),%sp@-
 494:	3f04           	movew %d4,%sp@-
 496:	486e ffb0      	pea %fp@(-80)
 49a:	486e ffb2      	pea %fp@(-78)
 49e:	486e ffa8      	pea %fp@(-88)
 4a2:	a98d           	_GetDItem
 4a4:	1006           	moveb %d6,%d0
 4a6:	671a           	beqs 0x4c2
 4a8:	42a7           	clrl %sp@-
 4aa:	2f3a 02c2      	movel %pc@(0x76e),%sp@-
 4ae:	102c 0020      	moveb %a4@(32),%d0
 4b2:	4880           	extw %d0
 4b4:	d07c 012c      	addw #300,%d0
 4b8:	3f00           	movew %d0,%sp@-
 4ba:	a9a0           	_GetResource
 4bc:	2d5f ffb2      	movel %sp@+,%fp@(-78)
 4c0:	600c           	bras 0x4ce
 4c2:	486e ffa8      	pea %fp@(-88)
 4c6:	3f3c 03e8      	movew #1000,%sp@-
 4ca:	4267           	clrw %sp@-
 4cc:	a8a8           	_OffsetRect
 4ce:	2f2d fe06      	movel %a5@(-506),%sp@-
 4d2:	3f04           	movew %d4,%sp@-
 4d4:	3f2e ffb0      	movew %fp@(-80),%sp@-
 4d8:	2f2e ffb2      	movel %fp@(-78),%sp@-
 4dc:	486e ffa8      	pea %fp@(-88)
 4e0:	a98e           	_SetDItem
 4e2:	302e ffca      	movew %fp@(-54),%d0
 4e6:	e540           	aslw #2,%d0
 4e8:	5a40           	addqw #5,%d0
 4ea:	3d40 ffce      	movew %d0,%fp@(-50)
 4ee:	4247           	clrw %d7
 4f0:	6000 01ec      	braw 0x6de
 4f4:	302e ffce      	movew %fp@(-50),%d0
 4f8:	d047           	addw %d7,%d0
 4fa:	3800           	movew %d0,%d4
 4fc:	2f2d fe06      	movel %a5@(-506),%sp@-
 500:	3f04           	movew %d4,%sp@-
 502:	486e ffb0      	pea %fp@(-80)
 506:	486e ffb2      	pea %fp@(-78)
 50a:	486e ffa8      	pea %fp@(-88)
 50e:	a98d           	_GetDItem
 510:	2006           	movel %d6,%d0
 512:	0a00 0001      	eorib #1,%d0
 516:	6724           	beqs 0x53c
 518:	486e ffa8      	pea %fp@(-88)
 51c:	3f3c 03e8      	movew #1000,%sp@-
 520:	4267           	clrw %sp@-
 522:	a8a8           	_OffsetRect
 524:	2f2d fe06      	movel %a5@(-506),%sp@-
 528:	3f04           	movew %d4,%sp@-
 52a:	3f2e ffb0      	movew %fp@(-80),%sp@-
 52e:	2f2e ffb2      	movel %fp@(-78),%sp@-
 532:	486e ffa8      	pea %fp@(-88)
 536:	a98e           	_SetDItem
 538:	6000 01a2      	braw 0x6dc
 53c:	2f2e ffb2      	movel %fp@(-78),%sp@-
 540:	486e fca8      	pea %fp@(-856)
 544:	a990           	_GetIText
 546:	3007           	movew %d7,%d0
 548:	6710           	beqs 0x55a
 54a:	5340           	subqw #1,%d0
 54c:	672e           	beqs 0x57c
 54e:	5340           	subqw #1,%d0
 550:	673e           	beqs 0x590
 552:	5340           	subqw #1,%d0
 554:	6744           	beqs 0x59a
 556:	6000 017a      	braw 0x6d2
 55a:	486e f8a2      	pea %fp@(-1886)
 55e:	2f2c 0004      	movel %a4@(4),%sp@-
 562:	1f2d fe05      	moveb %a5@(-507),%sp@-
 566:	4ead 0222      	jsr %a5@(546)  ; -> CODE 4 + 0x3ee
 56a:	205f           	moveal %sp@+,%a0
 56c:	43ee fca8      	lea %fp@(-856),%a1
 570:	7040           	moveq #64,%d0
 572:	22d8           	movel %a0@+,%a1@+
 574:	5340           	subqw #1,%d0
 576:	6efa           	bgts 0x572
 578:	6000 0158      	braw 0x6d2
 57c:	41ee fca8      	lea %fp@(-856),%a0
 580:	224c           	moveal %a4,%a1
 582:	5089           	addql #8,%a1
 584:	7005           	moveq #5,%d0
 586:	20d9           	movel %a1@+,%a0@+
 588:	5340           	subqw #1,%d0
 58a:	6efa           	bgts 0x586
 58c:	6000 0144      	braw 0x6d2
 590:	2d6c 001c fca8 	movel %a4@(28),%fp@(-856)
 596:	6000 013a      	braw 0x6d2
 59a:	7000           	moveq #0,%d0
 59c:	1200           	moveb %d0,%d1
 59e:	0241 0001      	andiw #1,%d1
 5a2:	e240           	asrw #1,%d0
 5a4:	e509           	lslb #2,%d1
 5a6:	1434 0022      	moveb %a4@(22,%d0:w),%d2
 5aa:	e22a           	lsrb %d1,%d2
 5ac:	0242 000f      	andiw #15,%d2
 5b0:	48c2           	extl %d2
 5b2:	2f02           	movel %d2,%sp@-
 5b4:	486e fda8      	pea %fp@(-600)
 5b8:	4ead 00f2      	jsr %a5@(242)  ; -> CODE 1 + 0x3d2
 5bc:	7001           	moveq #1,%d0
 5be:	1200           	moveb %d0,%d1
 5c0:	0241 0001      	andiw #1,%d1
 5c4:	e240           	asrw #1,%d0
 5c6:	e509           	lslb #2,%d1
 5c8:	1434 0022      	moveb %a4@(22,%d0:w),%d2
 5cc:	e22a           	lsrb %d1,%d2
 5ce:	0242 000f      	andiw #15,%d2
 5d2:	48c2           	extl %d2
 5d4:	2f02           	movel %d2,%sp@-
 5d6:	486e fca8      	pea %fp@(-856)
 5da:	4ead 00f2      	jsr %a5@(242)  ; -> CODE 1 + 0x3d2
 5de:	486e fda8      	pea %fp@(-600)
 5e2:	487a 0180      	pea %pc@(0x764)
 5e6:	486e fca8      	pea %fp@(-856)
 5ea:	486e fba4      	pea %fp@(-1116)
 5ee:	3f3c 0003      	movew #3,%sp@-
 5f2:	4ead 013a      	jsr %a5@(314)  ; -> CODE 1 + 0x40c
 5f6:	41ee fea8      	lea %fp@(-344),%a0
 5fa:	43ee fba4      	lea %fp@(-1116),%a1
 5fe:	7040           	moveq #64,%d0
 600:	20d9           	movel %a1@+,%a0@+
 602:	5340           	subqw #1,%d0
 604:	6efa           	bgts 0x600
 606:	7002           	moveq #2,%d0
 608:	1200           	moveb %d0,%d1
 60a:	0241 0001      	andiw #1,%d1
 60e:	e240           	asrw #1,%d0
 610:	e509           	lslb #2,%d1
 612:	1434 0022      	moveb %a4@(22,%d0:w),%d2
 616:	e22a           	lsrb %d1,%d2
 618:	0242 000f      	andiw #15,%d2
 61c:	48c2           	extl %d2
 61e:	2f02           	movel %d2,%sp@-
 620:	486e fca8      	pea %fp@(-856)
 624:	4ead 00f2      	jsr %a5@(242)  ; -> CODE 1 + 0x3d2
 628:	486e fea8      	pea %fp@(-344)
 62c:	487a 0136      	pea %pc@(0x764)
 630:	486e fca8      	pea %fp@(-856)
 634:	486e faa4      	pea %fp@(-1372)
 638:	3f3c 0003      	movew #3,%sp@-
 63c:	4ead 013a      	jsr %a5@(314)  ; -> CODE 1 + 0x40c
 640:	41ee fda8      	lea %fp@(-600),%a0
 644:	43ee faa4      	lea %fp@(-1372),%a1
 648:	7040           	moveq #64,%d0
 64a:	20d9           	movel %a1@+,%a0@+
 64c:	5340           	subqw #1,%d0
 64e:	6efa           	bgts 0x64a
 650:	7000           	moveq #0,%d0
 652:	1200           	moveb %d0,%d1
 654:	0241 0001      	andiw #1,%d1
 658:	e240           	asrw #1,%d0
 65a:	e509           	lslb #2,%d1
 65c:	1434 0022      	moveb %a4@(22,%d0:w),%d2
 660:	e22a           	lsrb %d1,%d2
 662:	0242 000f      	andiw #15,%d2
 666:	c5fc 0005      	mulsw #5,%d2
 66a:	7001           	moveq #1,%d0
 66c:	1200           	moveb %d0,%d1
 66e:	0241 0001      	andiw #1,%d1
 672:	e240           	asrw #1,%d0
 674:	e509           	lslb #2,%d1
 676:	1634 0022      	moveb %a4@(22,%d0:w),%d3
 67a:	e22b           	lsrb %d1,%d3
 67c:	0243 000f      	andiw #15,%d3
 680:	c7fc 0003      	mulsw #3,%d3
 684:	d443           	addw %d3,%d2
 686:	7002           	moveq #2,%d0
 688:	1200           	moveb %d0,%d1
 68a:	0241 0001      	andiw #1,%d1
 68e:	e240           	asrw #1,%d0
 690:	e509           	lslb #2,%d1
 692:	1634 0022      	moveb %a4@(22,%d0:w),%d3
 696:	e22b           	lsrb %d1,%d3
 698:	0243 000f      	andiw #15,%d3
 69c:	d443           	addw %d3,%d2
 69e:	48c2           	extl %d2
 6a0:	2f02           	movel %d2,%sp@-
 6a2:	486e fea8      	pea %fp@(-344)
 6a6:	4ead 00f2      	jsr %a5@(242)  ; -> CODE 1 + 0x3d2
 6aa:	486e fda8      	pea %fp@(-600)
 6ae:	487a 00b4      	pea %pc@(0x764)
 6b2:	486e fea8      	pea %fp@(-344)
 6b6:	486e f9a4      	pea %fp@(-1628)
 6ba:	3f3c 0003      	movew #3,%sp@-
 6be:	4ead 013a      	jsr %a5@(314)  ; -> CODE 1 + 0x40c
 6c2:	41ee fca8      	lea %fp@(-856),%a0
 6c6:	43ee f9a4      	lea %fp@(-1628),%a1
 6ca:	7040           	moveq #64,%d0
 6cc:	20d9           	movel %a1@+,%a0@+
 6ce:	5340           	subqw #1,%d0
 6d0:	6efa           	bgts 0x6cc
 6d2:	2f2e ffb2      	movel %fp@(-78),%sp@-
 6d6:	486e fca8      	pea %fp@(-856)
 6da:	a98f           	_SetIText
 6dc:	5247           	addqw #1,%d7
 6de:	0c47 0003      	cmpiw #3,%d7
 6e2:	6f00 fe10      	blew 0x4f4
 6e6:	526e ffca      	addqw #1,%fp@(-54)
 6ea:	0c6e 0008 ffca 	cmpiw #8,%fp@(-54)
 6f0:	6f00 fd66      	blew 0x458
 6f4:	2f2d fe06      	movel %a5@(-506),%sp@-
 6f8:	a915           	_ShowWindow
 6fa:	42a7           	clrl %sp@-
 6fc:	a975           	_TickCount
 6fe:	202e fca4      	movel %fp@(-860),%d0
 702:	b09f           	cmpl %sp@+,%d0
 704:	6f0c           	bles 0x712
 706:	4267           	clrw %sp@-
 708:	a974           	_Button
 70a:	101f           	moveb %sp@+,%d0
 70c:	6702           	beqs 0x710
 70e:	6002           	bras 0x712
 710:	60e8           	bras 0x6fa
 712:	302e ffd0      	movew %fp@(-48),%d0
 716:	41ed fcb6      	lea %a5@(-842),%a0
 71a:	c1fc 0024      	mulsw #36,%d0
 71e:	1230 0020      	moveb %a0@(20,%d0:w),%d1
 722:	4881           	extw %d1
 724:	5341           	subqw #1,%d1
 726:	3f01           	movew %d1,%sp@-
 728:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
 72c:	42a7           	clrl %sp@-
 72e:	486e ffca      	pea %fp@(-54)
 732:	a991           	_ModalDialog
 734:	2f2d fe06      	movel %a5@(-506),%sp@-
 738:	a983           	_DisposDialog
 73a:	3f2d fe0c      	movew %a5@(-500),%sp@-
 73e:	a99a           	_CloseResFile
 740:	4ead 0182      	jsr %a5@(386)  ; -> CODE 3 + 0x18
 744:	2f2d feb2      	movel %a5@(-334),%sp@-
 748:	4ead 00da      	jsr %a5@(218)  ; -> CODE 1 + 0x112
 74c:	2f2d feb2      	movel %a5@(-334),%sp@-
 750:	4ead 00d2      	jsr %a5@(210)  ; -> CODE 1 + 0x11c
 754:	1f3c 0001      	moveb #1,%sp@-
 758:	4ead 01da      	jsr %a5@(474)  ; -> CODE 4 + 0xa46
 75c:	4cdf 10f8      	moveml %sp@+,%d3-%d7/%a4
 760:	4e5e           	unlk %fp
 762:	4e75           	rts
 764:	0820 2020      	btst #32,%a0@-
 768:	2020           	movel %a0@-,%d0
 76a:	2020           	movel %a0@-,%d0
 76c:	2000           	movel %d0,%d0
 76e:	5049           	addqw #8,%a1
 770:	4354           	.short 0x4354
 772:	5d00           	subqb #6,%d0
 774:	0546           	bchg %d2,%d6
 776:	6c61           	bges 0x7d9
 778:	6773           	beqs 0x7ed
