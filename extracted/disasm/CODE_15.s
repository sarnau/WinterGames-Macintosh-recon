; CODE 15: 3772 bytes, header jt_offset=792 jt_count=2
; addresses are relative to the code start (resource offset 4)
   0:	4e56 ff00      	linkw %fp,#-256
   4:	7001           	moveq #1,%d0
   6:	2f00           	movel %d0,%sp@-
   8:	486e ff00      	pea %fp@(-256)
   c:	4ead 00f2      	jsr %a5@(242)  ; -> CODE 1 + 0x3d2
  10:	3f3c 0190      	movew #400,%sp@-
  14:	1f3c 0001      	moveb #1,%sp@-
  18:	487a 0026      	pea %pc@(0x40)
  1c:	4ead 027a      	jsr %a5@(634)  ; -> CODE 5 + 0x1a6
  20:	42a7           	clrl %sp@-
  22:	2f3a 0018      	movel %pc@(0x3c),%sp@-
  26:	3f3c 0190      	movew #400,%sp@-
  2a:	a9a0           	_GetResource
  2c:	2b5f fc52      	movel %sp@+,%a5@(-942)
  30:	41ed 027a      	lea %a5@(634),%a0  ; -> CODE 5 + 0x1a6
  34:	2f08           	movel %a0,%sp@-
  36:	a9f1           	_UnloadSeg
  38:	4e5e           	unlk %fp
  3a:	4e75           	rts
  3c:	5365           	subqw #1,%a5@-
  3e:	6374           	blss 0xb4
  40:	0842 6961      	bchg #97,%d2
  44:	7468           	moveq #104,%d2
  46:	6c6f           	bges 0xb7
  48:	6e00 4e56      	bgtw 0x4ea0
  4c:	0000 2f2d      	orib #45,%d0
  50:	fc52           	.short 0xfc52
  52:	a9a3           	_ReleaseResource
  54:	3f3c 0190      	movew #400,%sp@-
  58:	4ead 01b2      	jsr %a5@(434)  ; -> CODE 4 + 0xd34
  5c:	4e5e           	unlk %fp
  5e:	4e75           	rts
  60:	4e56 fef0      	linkw %fp,#-272
  64:	206e 000c      	moveal %fp@(12),%a0
  68:	43ee ff00      	lea %fp@(-256),%a1
  6c:	7040           	moveq #64,%d0
  6e:	22d8           	movel %a0@+,%a1@+
  70:	5340           	subqw #1,%d0
  72:	6efa           	bgts 0x6e
  74:	2f2d ffa2      	movel %a5@(-94),%sp@-
  78:	a873           	_SetPort
  7a:	486e fef4      	pea %fp@(-268)
  7e:	3f2e 000a      	movew %fp@(10),%sp@-
  82:	302e 0008      	movew %fp@(8),%d0
  86:	907c 0009      	subw #9,%d0
  8a:	3f00           	movew %d0,%sp@-
  8c:	4267           	clrw %sp@-
  8e:	486e ff00      	pea %fp@(-256)
  92:	a88c           	_StringWidth
  94:	301f           	movew %sp@+,%d0
  96:	d06e 000a      	addw %fp@(10),%d0
  9a:	3f00           	movew %d0,%sp@-
  9c:	302e 0008      	movew %fp@(8),%d0
  a0:	5640           	addqw #3,%d0
  a2:	3f00           	movew %d0,%sp@-
  a4:	a8a7           	_SetRect
  a6:	3f2e 000a      	movew %fp@(10),%sp@-
  aa:	3f2e 0008      	movew %fp@(8),%sp@-
  ae:	a893           	_MoveTo
  b0:	486e ff00      	pea %fp@(-256)
  b4:	a884           	_DrawString
  b6:	206d ffa2      	moveal %a5@(-94),%a0
  ba:	2d48 fef0      	movel %a0,%fp@(-272)
  be:	206e fef0      	moveal %fp@(-272),%a0
  c2:	4868 0002      	pea %a0@(2)
  c6:	206d ff9e      	moveal %a5@(-98),%a0
  ca:	4868 0002      	pea %a0@(2)
  ce:	486e fef4      	pea %fp@(-268)
  d2:	486e fef4      	pea %fp@(-268)
  d6:	4267           	clrw %sp@-
  d8:	42a7           	clrl %sp@-
  da:	a8ec           	_CopyBits
  dc:	4e5e           	unlk %fp
  de:	205f           	moveal %sp@+,%a0
  e0:	504f           	addqw #8,%sp
  e2:	4ed0           	jmp %a0@
  e4:	4e56 fcf4      	linkw %fp,#-780
  e8:	48e7 0708      	moveml %d5-%d7/%a4,%sp@-
  ec:	3a2e 000a      	movew %fp@(10),%d5
  f0:	302e 000e      	movew %fp@(14),%d0
  f4:	48c0           	extl %d0
  f6:	2f00           	movel %d0,%sp@-
  f8:	486e ff00      	pea %fp@(-256)
  fc:	4ead 00f2      	jsr %a5@(242)  ; -> CODE 1 + 0x3d2
 100:	487a 0098      	pea %pc@(0x19a)
 104:	486e ff00      	pea %fp@(-256)
 108:	486e fcf4      	pea %fp@(-780)
 10c:	3f3c 0002      	movew #2,%sp@-
 110:	4ead 013a      	jsr %a5@(314)  ; -> CODE 1 + 0x40c
 114:	41ee fe00      	lea %fp@(-512),%a0
 118:	43ee fcf4      	lea %fp@(-780),%a1
 11c:	7040           	moveq #64,%d0
 11e:	20d9           	movel %a1@+,%a0@+
 120:	5340           	subqw #1,%d0
 122:	6efa           	bgts 0x11e
 124:	4267           	clrw %sp@-
 126:	486e fe00      	pea %fp@(-512)
 12a:	a88c           	_StringWidth
 12c:	3c2e 0008      	movew %fp@(8),%d6
 130:	9c5f           	subw %sp@+,%d6
 132:	2006           	movel %d6,%d0
 134:	d06e 000c      	addw %fp@(12),%d0
 138:	3e00           	movew %d0,%d7
 13a:	2f2d ffa2      	movel %a5@(-94),%sp@-
 13e:	a873           	_SetPort
 140:	486e fdf6      	pea %fp@(-522)
 144:	3f07           	movew %d7,%sp@-
 146:	2005           	movel %d5,%d0
 148:	907c 0009      	subw #9,%d0
 14c:	3f00           	movew %d0,%sp@-
 14e:	302e 0008      	movew %fp@(8),%d0
 152:	d047           	addw %d7,%d0
 154:	3f00           	movew %d0,%sp@-
 156:	3f05           	movew %d5,%sp@-
 158:	a8a7           	_SetRect
 15a:	486e fdf6      	pea %fp@(-522)
 15e:	486d fc46      	pea %a5@(-954)
 162:	a8a5           	_FillRect
 164:	3f07           	movew %d7,%sp@-
 166:	3f05           	movew %d5,%sp@-
 168:	a893           	_MoveTo
 16a:	486e fe00      	pea %fp@(-512)
 16e:	a884           	_DrawString
 170:	286d ffa2      	moveal %a5@(-94),%a4
 174:	486c 0002      	pea %a4@(2)
 178:	206d ff9e      	moveal %a5@(-98),%a0
 17c:	4868 0002      	pea %a0@(2)
 180:	486e fdf6      	pea %fp@(-522)
 184:	486e fdf6      	pea %fp@(-522)
 188:	4267           	clrw %sp@-
 18a:	42a7           	clrl %sp@-
 18c:	a8ec           	_CopyBits
 18e:	4cdf 10e0      	moveml %sp@+,%d5-%d7/%a4
 192:	4e5e           	unlk %fp
 194:	205f           	moveal %sp@+,%a0
 196:	504f           	addqw #8,%sp
 198:	4ed0           	jmp %a0@
 19a:	0220 2000      	andib #0,%a0@-
 19e:	4e56 0000      	linkw %fp,#0
 1a2:	3f2d fc82      	movew %a5@(-894),%sp@-
 1a6:	3f3c 0105      	movew #261,%sp@-
 1aa:	3f3c 013e      	movew #318,%sp@-
 1ae:	3f3c 0018      	movew #24,%sp@-
 1b2:	4eba ff30      	jsr %pc@(0xe4)
 1b6:	3f2d fc80      	movew %a5@(-896),%sp@-
 1ba:	3f3c 012c      	movew #300,%sp@-
 1be:	3f3c 013e      	movew #318,%sp@-
 1c2:	3f3c 0018      	movew #24,%sp@-
 1c6:	4eba ff1c      	jsr %pc@(0xe4)
 1ca:	3f2d fc7e      	movew %a5@(-898),%sp@-
 1ce:	3f3c 0154      	movew #340,%sp@-
 1d2:	3f3c 013e      	movew #318,%sp@-
 1d6:	3f3c 0018      	movew #24,%sp@-
 1da:	4eba ff08      	jsr %pc@(0xe4)
 1de:	4e5e           	unlk %fp
 1e0:	4e75           	rts
 1e2:	4e56 0000      	linkw %fp,#0
 1e6:	4280           	clrl %d0
 1e8:	302d fc84      	movew %a5@(-892),%d0
 1ec:	ea88           	lsrl #5,%d0
 1ee:	3f00           	movew %d0,%sp@-
 1f0:	3f3c 01a4      	movew #420,%sp@-
 1f4:	3f3c 013e      	movew #318,%sp@-
 1f8:	3f3c 0024      	movew #36,%sp@-
 1fc:	4eba fee6      	jsr %pc@(0xe4)
 200:	4e5e           	unlk %fp
 202:	4e75           	rts
 204:	4e56 fefc      	linkw %fp,#-260
 208:	48e7 0108      	moveml %d7/%a4,%sp@-
 20c:	2f2d ffa2      	movel %a5@(-94),%sp@-
 210:	a873           	_SetPort
 212:	2e2d fe64      	movel %a5@(-412),%d7
 216:	bead fe6c      	cmpl %a5@(-404),%d7
 21a:	6f04           	bles 0x220
 21c:	2e2d fe6c      	movel %a5@(-404),%d7
 220:	700c           	moveq #12,%d0
 222:	2207           	movel %d7,%d1
 224:	e0a9           	lsrl %d0,%d1
 226:	c2bc 0000 007f 	andl #127,%d1
 22c:	2e01           	movel %d1,%d7
 22e:	2007           	movel %d7,%d0
 230:	7220           	moveq #32,%d1
 232:	d081           	addl %d1,%d0
 234:	3b40 fc96      	movew %d0,%a5@(-874)
 238:	3b6d fc96 fc9a 	movew %a5@(-874),%a5@(-870)
 23e:	486d fc90      	pea %a5@(-880)
 242:	486d fc3e      	pea %a5@(-962)
 246:	a8a5           	_FillRect
 248:	486d fc98      	pea %a5@(-872)
 24c:	486d fc2e      	pea %a5@(-978)
 250:	a8a5           	_FillRect
 252:	3b6d fc9e fc96 	movew %a5@(-866),%a5@(-874)
 258:	41ed fc98      	lea %a5@(-872),%a0
 25c:	43ed fc90      	lea %a5@(-880),%a1
 260:	20d9           	movel %a1@+,%a0@+
 262:	20d9           	movel %a1@+,%a0@+
 264:	486d fc98      	pea %a5@(-872)
 268:	3f3c ffff      	movew #-1,%sp@-
 26c:	3f3c ffff      	movew #-1,%sp@-
 270:	a8a9           	_InsetRect
 272:	286d ffa2      	moveal %a5@(-94),%a4
 276:	486c 0002      	pea %a4@(2)
 27a:	206d ff9e      	moveal %a5@(-98),%a0
 27e:	4868 0002      	pea %a0@(2)
 282:	486d fc98      	pea %a5@(-872)
 286:	486d fc98      	pea %a5@(-872)
 28a:	4267           	clrw %sp@-
 28c:	42a7           	clrl %sp@-
 28e:	a8ec           	_CopyBits
 290:	41ed fc98      	lea %a5@(-872),%a0
 294:	43ed fc90      	lea %a5@(-880),%a1
 298:	20d9           	movel %a1@+,%a0@+
 29a:	20d9           	movel %a1@+,%a0@+
 29c:	4cdf 1080      	moveml %sp@+,%d7/%a4
 2a0:	4e5e           	unlk %fp
 2a2:	4e75           	rts
 2a4:	4e56 fff4      	linkw %fp,#-12
 2a8:	2f2d ff9e      	movel %a5@(-98),%sp@-
 2ac:	a873           	_SetPort
 2ae:	486e fff8      	pea %fp@(-8)
 2b2:	3f3c 00ae      	movew #174,%sp@-
 2b6:	3f3c 0135      	movew #309,%sp@-
 2ba:	3f3c 00ee      	movew #238,%sp@-
 2be:	3f3c 013e      	movew #318,%sp@-
 2c2:	a8a7           	_SetRect
 2c4:	486e fff8      	pea %fp@(-8)
 2c8:	486d fc46      	pea %a5@(-954)
 2cc:	a8a5           	_FillRect
 2ce:	102d fdfc      	moveb %a5@(-516),%d0
 2d2:	4880           	extw %d0
 2d4:	41ed fcb6      	lea %a5@(-842),%a0
 2d8:	c1fc 0024      	mulsw #36,%d0
 2dc:	2f30 0004      	movel %a0@(4,%d0:w),%sp@-
 2e0:	1f3c 0009      	moveb #9,%sp@-
 2e4:	3f3c 00ae      	movew #174,%sp@-
 2e8:	3f3c 013e      	movew #318,%sp@-
 2ec:	4ead 023a      	jsr %a5@(570)  ; -> CODE 4 + 0x532
 2f0:	206d ff9e      	moveal %a5@(-98),%a0
 2f4:	2d48 fff4      	movel %a0,%fp@(-12)
 2f8:	206e fff4      	moveal %fp@(-12),%a0
 2fc:	4868 0002      	pea %a0@(2)
 300:	206d ffa2      	moveal %a5@(-94),%a0
 304:	4868 0002      	pea %a0@(2)
 308:	486e fff8      	pea %fp@(-8)
 30c:	486e fff8      	pea %fp@(-8)
 310:	4267           	clrw %sp@-
 312:	42a7           	clrl %sp@-
 314:	a8ec           	_CopyBits
 316:	4e5e           	unlk %fp
 318:	4e75           	rts
 31a:	4e56 ff00      	linkw %fp,#-256
 31e:	41ee ff00      	lea %fp@(-256),%a0
 322:	43fa 00e0      	lea %pc@(0x404),%a1
 326:	20d9           	movel %a1@+,%a0@+
 328:	3091           	movew %a1@,%a0@
 32a:	486e ff00      	pea %fp@(-256)
 32e:	3f3c 003c      	movew #60,%sp@-
 332:	3f3c 0130      	movew #304,%sp@-
 336:	4eba fd28      	jsr %pc@(0x60)
 33a:	487a 00c2      	pea %pc@(0x3fe)
 33e:	3f3c 00b8      	movew #184,%sp@-
 342:	3f3c 0130      	movew #304,%sp@-
 346:	4eba fd18      	jsr %pc@(0x60)
 34a:	487a 00ae      	pea %pc@(0x3fa)
 34e:	3f3c 010c      	movew #268,%sp@-
 352:	3f3c 0130      	movew #304,%sp@-
 356:	4eba fd08      	jsr %pc@(0x60)
 35a:	487a 0098      	pea %pc@(0x3f4)
 35e:	3f3c 012c      	movew #300,%sp@-
 362:	3f3c 0130      	movew #304,%sp@-
 366:	4eba fcf8      	jsr %pc@(0x60)
 36a:	487a 0082      	pea %pc@(0x3ee)
 36e:	3f3c 0154      	movew #340,%sp@-
 372:	3f3c 0130      	movew #304,%sp@-
 376:	4eba fce8      	jsr %pc@(0x60)
 37a:	487a 006c      	pea %pc@(0x3e8)
 37e:	3f3c 01aa      	movew #426,%sp@-
 382:	3f3c 0130      	movew #304,%sp@-
 386:	4eba fcd8      	jsr %pc@(0x60)
 38a:	4eba fe12      	jsr %pc@(0x19e)
 38e:	4eba fe52      	jsr %pc@(0x1e2)
 392:	486d fc90      	pea %a5@(-880)
 396:	3f3c 0020      	movew #32,%sp@-
 39a:	3f3c 0135      	movew #309,%sp@-
 39e:	7010           	moveq #16,%d0
 3a0:	c1fc 0006      	mulsw #6,%d0
 3a4:	d07c 0020      	addw #32,%d0
 3a8:	3f00           	movew %d0,%sp@-
 3aa:	3f3c 013e      	movew #318,%sp@-
 3ae:	a8a7           	_SetRect
 3b0:	41ed fc98      	lea %a5@(-872),%a0
 3b4:	43ed fc90      	lea %a5@(-880),%a1
 3b8:	20d9           	movel %a1@+,%a0@+
 3ba:	20d9           	movel %a1@+,%a0@+
 3bc:	486d fc98      	pea %a5@(-872)
 3c0:	3f3c ffff      	movew #-1,%sp@-
 3c4:	3f3c ffff      	movew #-1,%sp@-
 3c8:	a8a9           	_InsetRect
 3ca:	486d fc98      	pea %a5@(-872)
 3ce:	a8a1           	_FrameRect
 3d0:	41ed fc98      	lea %a5@(-872),%a0
 3d4:	43ed fc90      	lea %a5@(-880),%a1
 3d8:	20d9           	movel %a1@+,%a0@+
 3da:	20d9           	movel %a1@+,%a0@+
 3dc:	4eba fe26      	jsr %pc@(0x204)
 3e0:	4eba fec2      	jsr %pc@(0x2a4)
 3e4:	4e5e           	unlk %fp
 3e6:	4e75           	rts
 3e8:	0550           	bchg %d2,%a0@
 3ea:	756c           	.short 0x756c
 3ec:	7365           	.short 0x7365
 3ee:	0553           	bchg %d2,%a3@
 3f0:	686f           	bvcs 0x461
 3f2:	7473           	moveq #115,%d2
 3f4:	044d           	.short 0x044d
 3f6:	6973           	bvss 0x46b
 3f8:	7300           	.short 0x7300
 3fa:	0348 6974      	movepl %a0@(26996),%d1
 3fe:	0454 696d      	subiw #26989,%a4@
 402:	6500 0553      	bcsw 0x957
 406:	7065           	moveq #101,%d0
 408:	6564           	bcss 0x46e
 40a:	4e56 fff6      	linkw %fp,#-10
 40e:	48e7 0108      	moveml %d7/%a4,%sp@-
 412:	422e 000c      	clrb %fp@(12)
 416:	486e fff8      	pea %fp@(-8)
 41a:	3f3c 00ce      	movew #206,%sp@-
 41e:	3f3c 0070      	movew #112,%sp@-
 422:	3f3c 00dd      	movew #221,%sp@-
 426:	3f3c 007f      	movew #127,%sp@-
 42a:	a8a7           	_SetRect
 42c:	49ed fca0      	lea %a5@(-864),%a4
 430:	0c54 0070      	cmpiw #112,%a4@
 434:	5ec0           	sgt %d0
 436:	6f00 00b6      	blew 0x4ee
 43a:	0c54 007f      	cmpiw #127,%a4@
 43e:	5dc1           	slt %d1
 440:	c001           	andb %d1,%d0
 442:	6700 00aa      	beqw 0x4ee
 446:	4247           	clrw %d7
 448:	6000 009c      	braw 0x4e6
 44c:	3007           	movew %d7,%d0
 44e:	e640           	asrw #3,%d0
 450:	41ed fca8      	lea %a5@(-856),%a0
 454:	0f30 0000      	btst %d7,%a0@(0,%d0:w)
 458:	677e           	beqs 0x4d8
 45a:	4267           	clrw %sp@-
 45c:	2f2d fca0      	movel %a5@(-864),%sp@-
 460:	486e fff8      	pea %fp@(-8)
 464:	a8ad           	_PtInRect
 466:	101f           	moveb %sp@+,%d0
 468:	676e           	beqs 0x4d8
 46a:	1d7c 0001 000c 	moveb #1,%fp@(12)
 470:	2007           	movel %d7,%d0
 472:	41ed fca8      	lea %a5@(-856),%a0
 476:	7200           	moveq #0,%d1
 478:	0241 0001      	andiw #1,%d1
 47c:	3400           	movew %d0,%d2
 47e:	0242 0007      	andiw #7,%d2
 482:	e648           	lsrw #3,%d0
 484:	41f0 0000      	lea %a0@(0,%d0:w),%a0
 488:	70fe           	moveq #-2,%d0
 48a:	e538           	rolb %d2,%d0
 48c:	e529           	lslb %d2,%d1
 48e:	c110           	andb %d0,%a0@
 490:	8310           	orb %d1,%a0@
 492:	2f2d fe9c      	movel %a5@(-356),%sp@-
 496:	4ead 021a      	jsr %a5@(538)  ; -> CODE 4 + 0x6aa
 49a:	2f2d fe98      	movel %a5@(-360),%sp@-
 49e:	4ead 021a      	jsr %a5@(538)  ; -> CODE 4 + 0x6aa
 4a2:	206d fe9c      	moveal %a5@(-356),%a0
 4a6:	10bc ffff      	moveb #-1,%a0@
 4aa:	206d fe98      	moveal %a5@(-360),%a0
 4ae:	10bc ffff      	moveb #-1,%a0@
 4b2:	41ed fec6      	lea %a5@(-314),%a0
 4b6:	2f08           	movel %a0,%sp@-
 4b8:	a873           	_SetPort
 4ba:	486e fff8      	pea %fp@(-8)
 4be:	486d fc3e      	pea %a5@(-962)
 4c2:	a8a5           	_FillRect
 4c4:	41ed ff32      	lea %a5@(-206),%a0
 4c8:	2f08           	movel %a0,%sp@-
 4ca:	a873           	_SetPort
 4cc:	486e fff8      	pea %fp@(-8)
 4d0:	486d fc3e      	pea %a5@(-962)
 4d4:	a8a5           	_FillRect
 4d6:	6016           	bras 0x4ee
 4d8:	486e fff8      	pea %fp@(-8)
 4dc:	3f3c 0011      	movew #17,%sp@-
 4e0:	4267           	clrw %sp@-
 4e2:	a8a8           	_OffsetRect
 4e4:	5247           	addqw #1,%d7
 4e6:	0c47 0004      	cmpiw #4,%d7
 4ea:	6f00 ff60      	blew 0x44c
 4ee:	4cdf 1080      	moveml %sp@+,%d7/%a4
 4f2:	4e5e           	unlk %fp
 4f4:	2e9f           	movel %sp@+,%sp@
 4f6:	4e75           	rts
 4f8:	4e56 fffc      	linkw %fp,#-4
 4fc:	3f3c 0004      	movew #4,%sp@-
 500:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
 504:	42a7           	clrl %sp@-
 506:	a975           	_TickCount
 508:	201f           	movel %sp@+,%d0
 50a:	723c           	moveq #60,%d1
 50c:	d081           	addl %d1,%d0
 50e:	2b40 fc86      	movel %d0,%a5@(-890)
 512:	302d fc7c      	movew %a5@(-900),%d0
 516:	5240           	addqw #1,%d0
 518:	3b40 fc7c      	movew %d0,%a5@(-900)
 51c:	302d fc7e      	movew %a5@(-898),%d0
 520:	5340           	subqw #1,%d0
 522:	3b40 fc7e      	movew %d0,%a5@(-898)
 526:	4267           	clrw %sp@-
 528:	2f0e           	movel %fp,%sp@-
 52a:	4eba fede      	jsr %pc@(0x40a)
 52e:	101f           	moveb %sp@+,%d0
 530:	670c           	beqs 0x53e
 532:	302d fc82      	movew %a5@(-894),%d0
 536:	5240           	addqw #1,%d0
 538:	3b40 fc82      	movew %d0,%a5@(-894)
 53c:	6020           	bras 0x55e
 53e:	102d fdfc      	moveb %a5@(-516),%d0
 542:	4880           	extw %d0
 544:	41ed fcb6      	lea %a5@(-842),%a0
 548:	c1fc 0024      	mulsw #36,%d0
 54c:	41f0 0004      	lea %a0@(4,%d0:w),%a0
 550:	2d48 fffc      	movel %a0,%fp@(-4)
 554:	302d fc80      	movew %a5@(-896),%d0
 558:	5240           	addqw #1,%d0
 55a:	3b40 fc80      	movew %d0,%a5@(-896)
 55e:	0c6d 0005 fc7c 	cmpiw #5,%a5@(-900)
 564:	5cc0           	sge %d0
 566:	4400           	negb %d0
 568:	1d40 0008      	moveb %d0,%fp@(8)
 56c:	4eba fc30      	jsr %pc@(0x19e)
 570:	4e5e           	unlk %fp
 572:	4e75           	rts
 574:	4e56 0000      	linkw %fp,#0
 578:	302e 0008      	movew %fp@(8),%d0
 57c:	670e           	beqs 0x58c
 57e:	5340           	subqw #1,%d0
 580:	6718           	beqs 0x59a
 582:	5340           	subqw #1,%d0
 584:	672a           	beqs 0x5b0
 586:	5340           	subqw #1,%d0
 588:	6734           	beqs 0x5be
 58a:	603a           	bras 0x5c6
 58c:	3b7c a100 fc8e 	movew #-24320,%a5@(-882)
 592:	3b7c 0c00 fc8c 	movew #3072,%a5@(-884)
 598:	602c           	bras 0x5c6
 59a:	3b7c a100 fc8e 	movew #-24320,%a5@(-882)
 5a0:	3b7c a000 fc8c 	movew #-24576,%a5@(-884)
 5a6:	2b7c ffff f000 	movel #-4096,%a5@(-416)
 5ac:	fe60 
 5ae:	6016           	bras 0x5c6
 5b0:	3b7c f100 fc8e 	movew #-3840,%a5@(-882)
 5b6:	3b7c 1f00 fc8c 	movew #7936,%a5@(-884)
 5bc:	6008           	bras 0x5c6
 5be:	426d fc8e      	clrw %a5@(-882)
 5c2:	426d fc8c      	clrw %a5@(-884)
 5c6:	426d fc8a      	clrw %a5@(-886)
 5ca:	4e5e           	unlk %fp
 5cc:	205f           	moveal %sp@+,%a0
 5ce:	544f           	addqw #2,%sp
 5d0:	4ed0           	jmp %a0@
 5d2:	4e56 ffec      	linkw %fp,#-20
 5d6:	48e7 0f18      	moveml %d4-%d7/%a3-%a4,%sp@-
 5da:	282e 0008      	movel %fp@(8),%d4
 5de:	422e 000c      	clrb %fp@(12)
 5e2:	102d fb83      	moveb %a5@(-1149),%d0
 5e6:	6704           	beqs 0x5ec
 5e8:	6000 022c      	braw 0x816
 5ec:	486e fff8      	pea %fp@(-8)
 5f0:	a874           	_GetPort
 5f2:	102d fb82      	moveb %a5@(-1150),%d0
 5f6:	6714           	beqs 0x60c
 5f8:	41ed fec6      	lea %a5@(-314),%a0
 5fc:	2b48 ff9e      	movel %a0,%a5@(-98)
 600:	41ed ff32      	lea %a5@(-206),%a0
 604:	2b48 ffa2      	movel %a0,%a5@(-94)
 608:	4247           	clrw %d7
 60a:	6012           	bras 0x61e
 60c:	41ed ff32      	lea %a5@(-206),%a0
 610:	2b48 ff9e      	movel %a0,%a5@(-98)
 614:	41ed fec6      	lea %a5@(-314),%a0
 618:	2b48 ffa2      	movel %a0,%a5@(-94)
 61c:	7e01           	moveq #1,%d7
 61e:	2f2d ff9e      	movel %a5@(-98),%sp@-
 622:	a873           	_SetPort
 624:	2007           	movel %d7,%d0
 626:	41ed fe98      	lea %a5@(-360),%a0
 62a:	e540           	aslw #2,%d0
 62c:	2f30 0000      	movel %a0@(0,%d0:w),%sp@-
 630:	4ead 021a      	jsr %a5@(538)  ; -> CODE 4 + 0x6aa
 634:	47ed fc56      	lea %a5@(-938),%a3
 638:	3f3c 0126      	movew #294,%sp@-
 63c:	3f3c 01ea      	movew #490,%sp@-
 640:	2007           	movel %d7,%d0
 642:	c1fc 000a      	mulsw #10,%d0
 646:	41f3 000e      	lea %a3@(e,%d0:w),%a0
 64a:	2f08           	movel %a0,%sp@-
 64c:	42a7           	clrl %sp@-
 64e:	2f0b           	movel %a3,%sp@-
 650:	4ead 029a      	jsr %a5@(666)  ; -> CODE 6 + 0x1dc
 654:	205f           	moveal %sp@+,%a0
 656:	2f10           	movel %a0@,%sp@-
 658:	206d ff9e      	moveal %a5@(-98),%a0
 65c:	4868 0002      	pea %a0@(2)
 660:	4ead 026a      	jsr %a5@(618)  ; -> CODE 4 + 0x6de
 664:	47ed fe60      	lea %a5@(-416),%a3
 668:	49d3           	lea %a3@,%a4
 66a:	0c6d 0003 fc78 	cmpiw #3,%a5@(-904)
 670:	6622           	bnes 0x694
 672:	486e fff2      	pea %fp@(-14)
 676:	a972           	_GetMouse
 678:	3d6e fff4 fffc 	movew %fp@(-12),%fp@(-4)
 67e:	302c 002c      	movew %a4@(44),%d0
 682:	d06e fff2      	addw %fp@(-14),%d0
 686:	3c00           	movew %d0,%d6
 688:	3b6e fffc fca2 	movew %fp@(-4),%a5@(-862)
 68e:	3b46 fca0      	movew %d6,%a5@(-864)
 692:	600a           	bras 0x69e
 694:	3d6c 0010 fffc 	movew %a4@(16),%fp@(-4)
 69a:	3c2c 002c      	movew %a4@(44),%d6
 69e:	3f06           	movew %d6,%sp@-
 6a0:	3f2e fffc      	movew %fp@(-4),%sp@-
 6a4:	2007           	movel %d7,%d0
 6a6:	e540           	aslw #2,%d0
 6a8:	2f33 0038      	movel %a3@(38,%d0:w),%sp@-
 6ac:	42a7           	clrl %sp@-
 6ae:	486b 0040      	pea %a3@(64)
 6b2:	4ead 029a      	jsr %a5@(666)  ; -> CODE 6 + 0x1dc
 6b6:	205f           	moveal %sp@+,%a0
 6b8:	2f10           	movel %a0@,%sp@-
 6ba:	206d ff9e      	moveal %a5@(-98),%a0
 6be:	4868 0002      	pea %a0@(2)
 6c2:	4ead 0272      	jsr %a5@(626)  ; -> CODE 4 + 0x56e
 6c6:	1b7c 0001 fb83 	moveb #1,%a5@(-1149)
 6cc:	47ed fe60      	lea %a5@(-416),%a3
 6d0:	3d7c 0400 fffc 	movew #1024,%fp@(-4)
 6d6:	2f0b           	movel %a3,%sp@-
 6d8:	486e fffc      	pea %fp@(-4)
 6dc:	4ead 0262      	jsr %a5@(610)  ; -> CODE 4 + 0x886
 6e0:	4280           	clrl %d0
 6e2:	302e fffc      	movew %fp@(-4),%d0
 6e6:	c0bc 0000 0020 	andl #32,%d0
 6ec:	4a80           	tstl %d0
 6ee:	6706           	beqs 0x6f6
 6f0:	1d7c 0001 000c 	moveb #1,%fp@(12)
 6f6:	0c6d 0003 fc78 	cmpiw #3,%a5@(-904)
 6fc:	6730           	beqs 0x72e
 6fe:	4267           	clrw %sp@-
 700:	2f0b           	movel %a3,%sp@-
 702:	4ead 02b2      	jsr %a5@(690)  ; -> CODE 6 + 0x29e
 706:	101f           	moveb %sp@+,%d0
 708:	6724           	beqs 0x72e
 70a:	0c6d 0001 fc78 	cmpiw #1,%a5@(-904)
 710:	661c           	bnes 0x72e
 712:	3f3c 0001      	movew #1,%sp@-
 716:	4eba fe5c      	jsr %pc@(0x574)
 71a:	486b 0040      	pea %a3@(64)
 71e:	3f3c 0001      	movew #1,%sp@-
 722:	2f2d feb6      	movel %a5@(-330),%sp@-
 726:	2f2d feba      	movel %a5@(-326),%sp@-
 72a:	4ead 02ba      	jsr %a5@(698)  ; -> CODE 6 + 0x3a
 72e:	3d7c 0800 fffc 	movew #2048,%fp@(-4)
 734:	2f0b           	movel %a3,%sp@-
 736:	486e fffc      	pea %fp@(-4)
 73a:	4ead 0262      	jsr %a5@(610)  ; -> CODE 4 + 0x886
 73e:	302d fc84      	movew %a5@(-892),%d0
 742:	5340           	subqw #1,%d0
 744:	3b40 fc84      	movew %d0,%a5@(-892)
 748:	0c6d 0780 fc84 	cmpiw #1920,%a5@(-892)
 74e:	6c06           	bges 0x756
 750:	3b7c 0780 fc84 	movew #1920,%a5@(-892)
 756:	b8ad fc86      	cmpl %a5@(-890),%d4
 75a:	6d40           	blts 0x79c
 75c:	2f3c 0001 c200 	movel #115200,%sp@-
 762:	302d fc84      	movew %a5@(-892),%d0
 766:	48c0           	extl %d0
 768:	2f00           	movel %d0,%sp@-
 76a:	4ead 0122      	jsr %a5@(290)  ; -> CODE 1 + 0x4b6
 76e:	201f           	movel %sp@+,%d0
 770:	d084           	addl %d4,%d0
 772:	2b40 fc86      	movel %d0,%a5@(-890)
 776:	47ed fc56      	lea %a5@(-938),%a3
 77a:	7000           	moveq #0,%d0
 77c:	1740 0008      	moveb %d0,%a3@(8)
 780:	2004           	movel %d4,%d0
 782:	720f           	moveq #15,%d1
 784:	d081           	addl %d1,%d0
 786:	2680           	movel %d0,%a3@
 788:	0c6d 0003 fc78 	cmpiw #3,%a5@(-904)
 78e:	660c           	bnes 0x79c
 790:	3f3c 0001      	movew #1,%sp@-
 794:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
 798:	42ad fe8c      	clrl %a5@(-372)
 79c:	0c6d 0003 fc78 	cmpiw #3,%a5@(-904)
 7a2:	6772           	beqs 0x816
 7a4:	47ed fe60      	lea %a5@(-416),%a3
 7a8:	49eb 0040      	lea %a3@(64),%a4
 7ac:	206c 0004      	moveal %a4@(4),%a0
 7b0:	2050           	moveal %a0@,%a0
 7b2:	2d48 ffec      	movel %a0,%fp@(-20)
 7b6:	4280           	clrl %d0
 7b8:	122c 0009      	moveb %a4@(9),%d1
 7bc:	0241 00ff      	andiw #255,%d1
 7c0:	3001           	movew %d1,%d0
 7c2:	c0bc 0000 0080 	andl #128,%d0
 7c8:	4a80           	tstl %d0
 7ca:	6704           	beqs 0x7d0
 7cc:	7a02           	moveq #2,%d5
 7ce:	6002           	bras 0x7d2
 7d0:	7a01           	moveq #1,%d5
 7d2:	102c 0008      	moveb %a4@(8),%d0
 7d6:	0240 00ff      	andiw #255,%d0
 7da:	d045           	addw %d5,%d0
 7dc:	206e ffec      	moveal %fp@(-20),%a0
 7e0:	b068 0002      	cmpw %a0@(2),%d0
 7e4:	6c30           	bges 0x816
 7e6:	206e ffec      	moveal %fp@(-20),%a0
 7ea:	102c 0008      	moveb %a4@(8),%d0
 7ee:	0240 00ff      	andiw #255,%d0
 7f2:	d045           	addw %d5,%d0
 7f4:	4a30 0004      	tstb %a0@(4,%d0:w)
 7f8:	6c1c           	bges 0x816
 7fa:	302d fc8c      	movew %a5@(-884),%d0
 7fe:	d06d fc8a      	addw %a5@(-886),%d0
 802:	3b40 fc8a      	movew %d0,%a5@(-886)
 806:	302d fc8a      	movew %a5@(-886),%d0
 80a:	b06d fc8e      	cmpw %a5@(-882),%d0
 80e:	6f06           	bles 0x816
 810:	3b6d fc8e fc8a 	movew %a5@(-882),%a5@(-886)
 816:	4cdf 18f0      	moveml %sp@+,%d4-%d7/%a3-%a4
 81a:	4e5e           	unlk %fp
 81c:	2e9f           	movel %sp@+,%sp@
 81e:	4e75           	rts
 820:	4e56 0000      	linkw %fp,#0
 824:	3b7c 0780 fc84 	movew #1920,%a5@(-892)
 82a:	42ad fc86      	clrl %a5@(-890)
 82e:	3b7c 0014 fc7e 	movew #20,%a5@(-898)
 834:	426d fc80      	clrw %a5@(-896)
 838:	426d fc82      	clrw %a5@(-894)
 83c:	4e5e           	unlk %fp
 83e:	4e75           	rts
 840:	4e56 feda      	linkw %fp,#-294
 844:	48e7 0300      	moveml %d6-%d7,%sp@-
 848:	4a6d fc7a      	tstw %a5@(-902)
 84c:	6606           	bnes 0x854
 84e:	4eba ffd0      	jsr %pc@(0x820)
 852:	6010           	bras 0x864
 854:	2f2d fe9c      	movel %a5@(-356),%sp@-
 858:	4ead 021a      	jsr %a5@(538)  ; -> CODE 4 + 0x6aa
 85c:	2f2d fe98      	movel %a5@(-360),%sp@-
 860:	4ead 021a      	jsr %a5@(538)  ; -> CODE 4 + 0x6aa
 864:	206d fc52      	moveal %a5@(-942),%a0
 868:	2050           	moveal %a0@,%a0
 86a:	302d fc7a      	movew %a5@(-902),%d0
 86e:	e340           	aslw #1,%d0
 870:	3b70 0002 fc78 	movew %a0@(2,%d0:w),%a5@(-904)
 876:	302d fc78      	movew %a5@(-904),%d0
 87a:	670e           	beqs 0x88a
 87c:	5340           	subqw #1,%d0
 87e:	671a           	beqs 0x89a
 880:	5340           	subqw #1,%d0
 882:	6724           	beqs 0x8a8
 884:	5340           	subqw #1,%d0
 886:	6730           	beqs 0x8b8
 888:	603c           	bras 0x8c6
 88a:	41ee ff00      	lea %fp@(-256),%a0
 88e:	43fa 01a0      	lea %pc@(0xa30),%a1
 892:	20d9           	movel %a1@+,%a0@+
 894:	20d9           	movel %a1@+,%a0@+
 896:	3091           	movew %a1@,%a0@
 898:	602c           	bras 0x8c6
 89a:	41ee ff00      	lea %fp@(-256),%a0
 89e:	43fa 0188      	lea %pc@(0xa28),%a1
 8a2:	20d9           	movel %a1@+,%a0@+
 8a4:	20d9           	movel %a1@+,%a0@+
 8a6:	601e           	bras 0x8c6
 8a8:	41ee ff00      	lea %fp@(-256),%a0
 8ac:	43fa 0170      	lea %pc@(0xa1e),%a1
 8b0:	20d9           	movel %a1@+,%a0@+
 8b2:	20d9           	movel %a1@+,%a0@+
 8b4:	3091           	movew %a1@,%a0@
 8b6:	600e           	bras 0x8c6
 8b8:	41ee ff00      	lea %fp@(-256),%a0
 8bc:	43fa 0154      	lea %pc@(0xa12),%a1
 8c0:	20d9           	movel %a1@+,%a0@+
 8c2:	20d9           	movel %a1@+,%a0@+
 8c4:	20d9           	movel %a1@+,%a0@+
 8c6:	486e ff00      	pea %fp@(-256)
 8ca:	4ead 0032      	jsr %a5@(50)  ; -> CODE 1 + 0x81c
 8ce:	206d fc52      	moveal %a5@(-942),%a0
 8d2:	2050           	moveal %a0@,%a0
 8d4:	302d fc7a      	movew %a5@(-902),%d0
 8d8:	b050           	cmpw %a0@,%d0
 8da:	6632           	bnes 0x90e
 8dc:	3f3c 00b7      	movew #183,%sp@-
 8e0:	3f3c 014d      	movew #333,%sp@-
 8e4:	2f2d fe9c      	movel %a5@(-356),%sp@-
 8e8:	42a7           	clrl %sp@-
 8ea:	2f2d feba      	movel %a5@(-326),%sp@-
 8ee:	3f3c 0017      	movew #23,%sp@-
 8f2:	4ead 0242      	jsr %a5@(578)  ; -> CODE 4 + 0x206
 8f6:	205f           	moveal %sp@+,%a0
 8f8:	2f10           	movel %a0@,%sp@-
 8fa:	486d ff34      	pea %a5@(-204)
 8fe:	4ead 0272      	jsr %a5@(626)  ; -> CODE 4 + 0x56e
 902:	206d fe9c      	moveal %a5@(-356),%a0
 906:	10bc ffff      	moveb #-1,%a0@
 90a:	4ead 004a      	jsr %a5@(74)  ; -> CODE 1 + 0x7fe
 90e:	2c2d fe64      	movel %a5@(-412),%d6
 912:	0c6d 0001 fc78 	cmpiw #1,%a5@(-904)
 918:	661c           	bnes 0x936
 91a:	3f3c 0191      	movew #401,%sp@-
 91e:	3f3c 0190      	movew #400,%sp@-
 922:	4267           	clrw %sp@-
 924:	4ead 01ca      	jsr %a5@(458)  ; -> CODE 4 + 0xdec
 928:	4267           	clrw %sp@-
 92a:	4eba fc48      	jsr %pc@(0x574)
 92e:	3b7c 00fe fe8c 	movew #254,%a5@(-372)
 934:	6024           	bras 0x95a
 936:	302d fc78      	movew %a5@(-904),%d0
 93a:	d07c 0190      	addw #400,%d0
 93e:	3f00           	movew %d0,%sp@-
 940:	302d fc78      	movew %a5@(-904),%d0
 944:	d07c 0190      	addw #400,%d0
 948:	3f00           	movew %d0,%sp@-
 94a:	3f2d fc78      	movew %a5@(-904),%sp@-
 94e:	4ead 01ca      	jsr %a5@(458)  ; -> CODE 4 + 0xdec
 952:	3f2d fc78      	movew %a5@(-904),%sp@-
 956:	4eba fc1c      	jsr %pc@(0x574)
 95a:	486d fc56      	pea %a5@(-938)
 95e:	3f3c 0004      	movew #4,%sp@-
 962:	2f2d feb6      	movel %a5@(-330),%sp@-
 966:	2f2d feba      	movel %a5@(-326),%sp@-
 96a:	4ead 02ba      	jsr %a5@(698)  ; -> CODE 6 + 0x3a
 96e:	4247           	clrw %d7
 970:	6012           	bras 0x984
 972:	2007           	movel %d7,%d0
 974:	41ed fc64      	lea %a5@(-924),%a0
 978:	c1fc 000a      	mulsw #10,%d0
 97c:	31bc ffff 0000 	movew #-1,%a0@(0,%d0:w)
 982:	5247           	addqw #1,%d7
 984:	0c47 0001      	cmpiw #1,%d7
 988:	6fe8           	bles 0x972
 98a:	4a6d fc7a      	tstw %a5@(-902)
 98e:	6704           	beqs 0x994
 990:	2b46 fe64      	movel %d6,%a5@(-412)
 994:	4eba f984      	jsr %pc@(0x31a)
 998:	3f3c ffff      	movew #-1,%sp@-
 99c:	4267           	clrw %sp@-
 99e:	201f           	movel %sp@+,%d0
 9a0:	a032           	_FlushEvents
 9a2:	4ead 02ea      	jsr %a5@(746)  ; -> CODE 10 + 0x40
 9a6:	0c6d 0003 fc78 	cmpiw #3,%a5@(-904)
 9ac:	6646           	bnes 0x9f4
 9ae:	426d fc7c      	clrw %a5@(-900)
 9b2:	4247           	clrw %d7
 9b4:	6024           	bras 0x9da
 9b6:	2007           	movel %d7,%d0
 9b8:	41ed fca8      	lea %a5@(-856),%a0
 9bc:	7201           	moveq #1,%d1
 9be:	0241 0001      	andiw #1,%d1
 9c2:	3400           	movew %d0,%d2
 9c4:	0242 0007      	andiw #7,%d2
 9c8:	e648           	lsrw #3,%d0
 9ca:	41f0 0000      	lea %a0@(0,%d0:w),%a0
 9ce:	70fe           	moveq #-2,%d0
 9d0:	e538           	rolb %d2,%d0
 9d2:	e529           	lslb %d2,%d1
 9d4:	c110           	andb %d0,%a0@
 9d6:	8310           	orb %d1,%a0@
 9d8:	5247           	addqw #1,%d7
 9da:	0c47 0004      	cmpiw #4,%d7
 9de:	6fd6           	bles 0x9b6
 9e0:	486d febe      	pea %a5@(-322)
 9e4:	4ead 0232      	jsr %a5@(562)  ; -> CODE 4 + 0x85a
 9e8:	3f3c 00f8      	movew #248,%sp@-
 9ec:	3f3c 0028      	movew #40,%sp@-
 9f0:	4ead 022a      	jsr %a5@(554)  ; -> CODE 4 + 0x86c
 9f4:	4a6d fc7a      	tstw %a5@(-902)
 9f8:	6610           	bnes 0xa0a
 9fa:	4267           	clrw %sp@-
 9fc:	42a7           	clrl %sp@-
 9fe:	a975           	_TickCount
 a00:	4eba fbd0      	jsr %pc@(0x5d2)
 a04:	101f           	moveb %sp@+,%d0
 a06:	4ead 024a      	jsr %a5@(586)  ; -> CODE 4 + 0xfc6
 a0a:	4cdf 00c0      	moveml %sp@+,%d6-%d7
 a0e:	4e5e           	unlk %fp
 a10:	4e75           	rts
 a12:	0a42 7368      	eoriw #29544,%d2
 a16:	6f6f           	bles 0xa87
 a18:	742e           	moveq #46,%d2
 a1a:	7069           	moveq #105,%d0
 a1c:	6300 0942      	blsw 0x1360
 a20:	646f           	bccs 0xa91
 a22:	776e           	.short 0x776e
 a24:	2e70 6963 0742 	moveal %a0@(742)@(75702e70),%sp
 a2a:	7570 2e70 
 a2e:	6963           	bvss 0xa93
 a30:	0942           	bchg %d4,%d2
 a32:	666c           	bnes 0xaa0
 a34:	6174           	bsrs 0xaaa
 a36:	2e70 6963 4e56 	moveal %a0@(4e56)@(fffffffffffa48e7),%sp
 a3c:	fffa 48e7 
 a40:	0318           	btst %d1,%a0@+
 a42:	302d fc84      	movew %a5@(-892),%d0
 a46:	48c0           	extl %d0
 a48:	4281           	clrl %d1
 a4a:	343c 1180      	movew #4480,%d2
 a4e:	946d fc84      	subw %a5@(-892),%d2
 a52:	3202           	movew %d2,%d1
 a54:	ea89           	lsrl #5,%d1
 a56:	d280           	addl %d0,%d1
 a58:	3b41 fc84      	movew %d1,%a5@(-892)
 a5c:	0c6d 0003 fc78 	cmpiw #3,%a5@(-904)
 a62:	6700 00a2      	beqw 0xb06
 a66:	49ed fea0      	lea %a5@(-352),%a4
 a6a:	206c 0004      	moveal %a4@(4),%a0
 a6e:	2650           	moveal %a0@,%a3
 a70:	4280           	clrl %d0
 a72:	122c 0009      	moveb %a4@(9),%d1
 a76:	0241 00ff      	andiw #255,%d1
 a7a:	3001           	movew %d1,%d0
 a7c:	c0bc 0000 0080 	andl #128,%d0
 a82:	4a80           	tstl %d0
 a84:	6704           	beqs 0xa8a
 a86:	7c02           	moveq #2,%d6
 a88:	6002           	bras 0xa8c
 a8a:	7c01           	moveq #1,%d6
 a8c:	102c 0008      	moveb %a4@(8),%d0
 a90:	0240 00ff      	andiw #255,%d0
 a94:	d046           	addw %d6,%d0
 a96:	1940 0008      	moveb %d0,%a4@(8)
 a9a:	102c 0008      	moveb %a4@(8),%d0
 a9e:	0240 00ff      	andiw #255,%d0
 aa2:	b06b 0002      	cmpw %a3@(2),%d0
 aa6:	6f06           	bles 0xaae
 aa8:	7000           	moveq #0,%d0
 aaa:	1940 0008      	moveb %d0,%a4@(8)
 aae:	102c 0008      	moveb %a4@(8),%d0
 ab2:	0240 00ff      	andiw #255,%d0
 ab6:	4a33 0004      	tstb %a3@(4,%d0:w)
 aba:	6c32           	bges 0xaee
 abc:	102c 0008      	moveb %a4@(8),%d0
 ac0:	0240 00ff      	andiw #255,%d0
 ac4:	5240           	addqw #1,%d0
 ac6:	1940 0008      	moveb %d0,%a4@(8)
 aca:	302d fc8a      	movew %a5@(-886),%d0
 ace:	48c0           	extl %d0
 ad0:	2e00           	movel %d0,%d7
 ad2:	2007           	movel %d7,%d0
 ad4:	c0bc 0000 ffff 	andl #65535,%d0
 ada:	2e00           	movel %d0,%d7
 adc:	2007           	movel %d7,%d0
 ade:	d0ad fe64      	addl %a5@(-412),%d0
 ae2:	2b40 fe64      	movel %d0,%a5@(-412)
 ae6:	3f3c 0005      	movew #5,%sp@-
 aea:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
 aee:	102c 0008      	moveb %a4@(8),%d0
 af2:	0240 00ff      	andiw #255,%d0
 af6:	b06b 0002      	cmpw %a3@(2),%d0
 afa:	6f06           	bles 0xb02
 afc:	7000           	moveq #0,%d0
 afe:	1940 0008      	moveb %d0,%a4@(8)
 b02:	426d fc8a      	clrw %a5@(-886)
 b06:	4cdf 18c0      	moveml %sp@+,%d6-%d7/%a3-%a4
 b0a:	4e5e           	unlk %fp
 b0c:	4e75           	rts
 b0e:	4e56 fff6      	linkw %fp,#-10
 b12:	48e7 0708      	moveml %d5-%d7/%a4,%sp@-
 b16:	4245           	clrw %d5
 b18:	42a7           	clrl %sp@-
 b1a:	a975           	_TickCount
 b1c:	2e1f           	movel %sp@+,%d7
 b1e:	1c2d fe03      	moveb %a5@(-509),%d6
 b22:	4267           	clrw %sp@-
 b24:	3f3c 0002      	movew #2,%sp@-
 b28:	486d ffec      	pea %a5@(-20)
 b2c:	4ead 00b2      	jsr %a5@(178)  ; -> CODE 1 + 0x32e
 b30:	101f           	moveb %sp@+,%d0
 b32:	6710           	beqs 0xb44
 b34:	0c6d 0003 fc78 	cmpiw #3,%a5@(-904)
 b3a:	6608           	bnes 0xb44
 b3c:	4267           	clrw %sp@-
 b3e:	4eba f9b8      	jsr %pc@(0x4f8)
 b42:	1c1f           	moveb %sp@+,%d6
 b44:	2006           	movel %d6,%d0
 b46:	0a00 0001      	eorib #1,%d0
 b4a:	6700 00bc      	beqw 0xc08
 b4e:	4267           	clrw %sp@-
 b50:	2f07           	movel %d7,%sp@-
 b52:	4eba fa7e      	jsr %pc@(0x5d2)
 b56:	1c1f           	moveb %sp@+,%d6
 b58:	49ed fe60      	lea %a5@(-416),%a4
 b5c:	486d fea0      	pea %a5@(-352)
 b60:	2f07           	movel %d7,%sp@-
 b62:	4ead 0292      	jsr %a5@(658)  ; -> CODE 6 + 0x84
 b66:	486d fc56      	pea %a5@(-938)
 b6a:	2f07           	movel %d7,%sp@-
 b6c:	4ead 0292      	jsr %a5@(658)  ; -> CODE 6 + 0x84
 b70:	0c6c 017c 0010 	cmpiw #380,%a4@(16)
 b76:	6f10           	bles 0xb88
 b78:	206d fc52      	moveal %a5@(-942),%a0
 b7c:	2050           	moveal %a0@,%a0
 b7e:	302d fc7a      	movew %a5@(-902),%d0
 b82:	b050           	cmpw %a0@,%d0
 b84:	6602           	bnes 0xb88
 b86:	7c01           	moveq #1,%d6
 b88:	bead feae      	cmpl %a5@(-338),%d7
 b8c:	6d7a           	blts 0xc08
 b8e:	102d fdfc      	moveb %a5@(-516),%d0
 b92:	4880           	extw %d0
 b94:	41ed fcb6      	lea %a5@(-842),%a0
 b98:	c1fc 0024      	mulsw #36,%d0
 b9c:	49f0 0004      	lea %a0@(4,%d0:w),%a4
 ba0:	5cad feae      	addql #6,%a5@(-338)
 ba4:	102c 0003      	moveb %a4@(3),%d0
 ba8:	4880           	extw %d0
 baa:	5240           	addqw #1,%d0
 bac:	1940 0003      	moveb %d0,%a4@(3)
 bb0:	0c2c 0009 0003 	cmpib #9,%a4@(3)
 bb6:	6f3e           	bles 0xbf6
 bb8:	422c 0003      	clrb %a4@(3)
 bbc:	102c 0002      	moveb %a4@(2),%d0
 bc0:	4880           	extw %d0
 bc2:	5240           	addqw #1,%d0
 bc4:	1940 0002      	moveb %d0,%a4@(2)
 bc8:	0c2c 003b 0002 	cmpib #59,%a4@(2)
 bce:	6f1a           	bles 0xbea
 bd0:	102c 0002      	moveb %a4@(2),%d0
 bd4:	4880           	extw %d0
 bd6:	907c 003c      	subw #60,%d0
 bda:	1940 0002      	moveb %d0,%a4@(2)
 bde:	102c 0001      	moveb %a4@(1),%d0
 be2:	4880           	extw %d0
 be4:	5240           	addqw #1,%d0
 be6:	1940 0001      	moveb %d0,%a4@(1)
 bea:	0c6d 0003 fc78 	cmpiw #3,%a5@(-904)
 bf0:	6704           	beqs 0xbf6
 bf2:	4eba f610      	jsr %pc@(0x204)
 bf6:	4eba f6ac      	jsr %pc@(0x2a4)
 bfa:	5245           	addqw #1,%d5
 bfc:	0c45 0008      	cmpiw #8,%d5
 c00:	6d06           	blts 0xc08
 c02:	4245           	clrw %d5
 c04:	4eba f5dc      	jsr %pc@(0x1e2)
 c08:	0c6d 0003 fc78 	cmpiw #3,%a5@(-904)
 c0e:	662e           	bnes 0xc3e
 c10:	302d fc84      	movew %a5@(-892),%d0
 c14:	48c0           	extl %d0
 c16:	322d fc84      	movew %a5@(-892),%d1
 c1a:	48c1           	extl %d1
 c1c:	2f00           	movel %d0,%sp@-
 c1e:	2f01           	movel %d1,%sp@-
 c20:	4ead 012a      	jsr %a5@(298)  ; -> CODE 1 + 0x470
 c24:	2e1f           	movel %sp@+,%d7
 c26:	2007           	movel %d7,%d0
 c28:	ee88           	lsrl #7,%d0
 c2a:	2207           	movel %d7,%d1
 c2c:	e089           	lsrl #8,%d1
 c2e:	d280           	addl %d0,%d1
 c30:	7009           	moveq #9,%d0
 c32:	2407           	movel %d7,%d2
 c34:	e0aa           	lsrl %d0,%d2
 c36:	d481           	addl %d1,%d2
 c38:	2b42 fe80      	movel %d2,%a5@(-384)
 c3c:	600e           	bras 0xc4c
 c3e:	4267           	clrw %sp@-
 c40:	4ead 02f2      	jsr %a5@(754)  ; -> CODE 10 + 0x64
 c44:	4a1f           	tstb %sp@+
 c46:	6704           	beqs 0xc4c
 c48:	4eba fdf0      	jsr %pc@(0xa3a)
 c4c:	102d fe03      	moveb %a5@(-509),%d0
 c50:	6606           	bnes 0xc58
 c52:	8006           	orb %d6,%d0
 c54:	6700 fec2      	beqw 0xb18
 c58:	4cdf 10e0      	moveml %sp@+,%d5-%d7/%a4
 c5c:	4e5e           	unlk %fp
 c5e:	4e75           	rts
 c60:	4e56 fef0      	linkw %fp,#-272
 c64:	48e7 0108      	moveml %d7/%a4,%sp@-
 c68:	422d fb83      	clrb %a5@(-1149)
 c6c:	4ead 01fa      	jsr %a5@(506)  ; -> CODE 4 + 0x2a
 c70:	102d fe03      	moveb %a5@(-509),%d0
 c74:	6704           	beqs 0xc7a
 c76:	6000 01a6      	braw 0xe1e
 c7a:	41ed fec6      	lea %a5@(-314),%a0
 c7e:	2f08           	movel %a0,%sp@-
 c80:	a873           	_SetPort
 c82:	486e fff0      	pea %fp@(-16)
 c86:	3f3c 0024      	movew #36,%sp@-
 c8a:	3f3c 0032      	movew #50,%sp@-
 c8e:	3f3c 00e6      	movew #230,%sp@-
 c92:	3f3c 0096      	movew #150,%sp@-
 c96:	a8a7           	_SetRect
 c98:	486e fff0      	pea %fp@(-16)
 c9c:	3f3c fffc      	movew #-4,%sp@-
 ca0:	3f3c fffc      	movew #-4,%sp@-
 ca4:	a8a9           	_InsetRect
 ca6:	486e fff0      	pea %fp@(-16)
 caa:	486d fc46      	pea %a5@(-954)
 cae:	a8a5           	_FillRect
 cb0:	486e fff0      	pea %fp@(-16)
 cb4:	a8a1           	_FrameRect
 cb6:	486e fff0      	pea %fp@(-16)
 cba:	3f3c 0002      	movew #2,%sp@-
 cbe:	3f3c 0002      	movew #2,%sp@-
 cc2:	a8a9           	_InsetRect
 cc4:	3f3c 0002      	movew #2,%sp@-
 cc8:	3f3c 0002      	movew #2,%sp@-
 ccc:	a89b           	_PenSize
 cce:	486e fff0      	pea %fp@(-16)
 cd2:	a8a1           	_FrameRect
 cd4:	3f3c 0001      	movew #1,%sp@-
 cd8:	3f3c 0001      	movew #1,%sp@-
 cdc:	a89b           	_PenSize
 cde:	42ae fff8      	clrl %fp@(-8)
 ce2:	3f3c 004b      	movew #75,%sp@-
 ce6:	3f3c 0049      	movew #73,%sp@-
 cea:	a893           	_MoveTo
 cec:	487a 0156      	pea %pc@(0xe44)
 cf0:	a884           	_DrawString
 cf2:	3d47 fffa      	movew %d7,%fp@(-6)
 cf6:	3f3c 002e      	movew #46,%sp@-
 cfa:	3f3c 0062      	movew #98,%sp@-
 cfe:	a893           	_MoveTo
 d00:	487a 0136      	pea %pc@(0xe38)
 d04:	a884           	_DrawString
 d06:	3f3c 00aa      	movew #170,%sp@-
 d0a:	3f3c 0062      	movew #98,%sp@-
 d0e:	a893           	_MoveTo
 d10:	486e fef0      	pea %fp@(-272)
 d14:	102d fdfc      	moveb %a5@(-516),%d0
 d18:	4880           	extw %d0
 d1a:	41ed fcb6      	lea %a5@(-842),%a0
 d1e:	c1fc 0024      	mulsw #36,%d0
 d22:	2f30 0004      	movel %a0@(4,%d0:w),%sp@-
 d26:	1f3c 0009      	moveb #9,%sp@-
 d2a:	4ead 0222      	jsr %a5@(546)  ; -> CODE 4 + 0x3ee
 d2e:	a884           	_DrawString
 d30:	1d6d fc81 fffb 	moveb %a5@(-895),%fp@(-5)
 d36:	3f3c 002e      	movew #46,%sp@-
 d3a:	3f3c 0076      	movew #118,%sp@-
 d3e:	a893           	_MoveTo
 d40:	486e fef0      	pea %fp@(-272)
 d44:	2f2e fff8      	movel %fp@(-8),%sp@-
 d48:	1f3c 000e      	moveb #14,%sp@-
 d4c:	4ead 0222      	jsr %a5@(546)  ; -> CODE 4 + 0x3ee
 d50:	a884           	_DrawString
 d52:	487a 00d8      	pea %pc@(0xe2c)
 d56:	a884           	_DrawString
 d58:	3f3c 00b6      	movew #182,%sp@-
 d5c:	3f3c 0076      	movew #118,%sp@-
 d60:	a893           	_MoveTo
 d62:	7032           	moveq #50,%d0
 d64:	c1ed fc80      	mulsw %a5@(-896),%d0
 d68:	3d40 fffa      	movew %d0,%fp@(-6)
 d6c:	486e fef0      	pea %fp@(-272)
 d70:	2f2e fff8      	movel %fp@(-8),%sp@-
 d74:	1f3c 000b      	moveb #11,%sp@-
 d78:	4ead 0222      	jsr %a5@(546)  ; -> CODE 4 + 0x3ee
 d7c:	a884           	_DrawString
 d7e:	3f3c 0096      	movew #150,%sp@-
 d82:	3f3c 007b      	movew #123,%sp@-
 d86:	a893           	_MoveTo
 d88:	3f3c 00dc      	movew #220,%sp@-
 d8c:	3f3c 007b      	movew #123,%sp@-
 d90:	a891           	_LineTo
 d92:	102d fdfc      	moveb %a5@(-516),%d0
 d96:	4880           	extw %d0
 d98:	41ed fcb6      	lea %a5@(-842),%a0
 d9c:	c1fc 0024      	mulsw #36,%d0
 da0:	49f0 0004      	lea %a0@(4,%d0:w),%a4
 da4:	4a6d fc80      	tstw %a5@(-896)
 da8:	6f3a           	bles 0xde4
 daa:	102c 0002      	moveb %a4@(2),%d0
 dae:	4880           	extw %d0
 db0:	5a40           	addqw #5,%d0
 db2:	1940 0002      	moveb %d0,%a4@(2)
 db6:	302d fc80      	movew %a5@(-896),%d0
 dba:	5340           	subqw #1,%d0
 dbc:	3b40 fc80      	movew %d0,%a5@(-896)
 dc0:	0c2c 003b 0002 	cmpib #59,%a4@(2)
 dc6:	6f1a           	bles 0xde2
 dc8:	102c 0002      	moveb %a4@(2),%d0
 dcc:	4880           	extw %d0
 dce:	907c 003c      	subw #60,%d0
 dd2:	1940 0002      	moveb %d0,%a4@(2)
 dd6:	102c 0001      	moveb %a4@(1),%d0
 dda:	4880           	extw %d0
 ddc:	5240           	addqw #1,%d0
 dde:	1940 0001      	moveb %d0,%a4@(1)
 de2:	60c0           	bras 0xda4
 de4:	3f3c 002e      	movew #46,%sp@-
 de8:	3f3c 008f      	movew #143,%sp@-
 dec:	a893           	_MoveTo
 dee:	487a 0036      	pea %pc@(0xe26)
 df2:	a884           	_DrawString
 df4:	3f3c 00aa      	movew #170,%sp@-
 df8:	3f3c 008f      	movew #143,%sp@-
 dfc:	a893           	_MoveTo
 dfe:	486e fef0      	pea %fp@(-272)
 e02:	102d fdfc      	moveb %a5@(-516),%d0
 e06:	4880           	extw %d0
 e08:	41ed fcb6      	lea %a5@(-842),%a0
 e0c:	c1fc 0024      	mulsw #36,%d0
 e10:	2f30 0004      	movel %a0@(4,%d0:w),%sp@-
 e14:	1f3c 0009      	moveb #9,%sp@-
 e18:	4ead 0222      	jsr %a5@(546)  ; -> CODE 4 + 0x3ee
 e1c:	a884           	_DrawString
 e1e:	4cdf 1080      	moveml %sp@+,%d7/%a4
 e22:	4e5e           	unlk %fp
 e24:	4e75           	rts
 e26:	0554           	bchg %d2,%a4@
 e28:	6f74           	bles 0xe9e
 e2a:	616c           	bsrs 0xe98
 e2c:	0b20           	btst %d5,%a0@-
 e2e:	4d69           	.short 0x4d69
 e30:	7373           	.short 0x7373
 e32:	6564           	bcss 0xe98
 e34:	2078 2035      	moveal 0x2035,%a0
 e38:	0b54           	bchg %d5,%a4@
 e3a:	6f74           	bles 0xeb0
 e3c:	616c           	bsrs 0xeaa
 e3e:	2054           	moveal %a4@,%a0
 e40:	696d           	bvss 0xeaf
 e42:	653a           	bcss 0xe7e
 e44:	0e42           	.short 0x0e42
 e46:	6961           	bvss 0xea9
 e48:	7468           	moveq #104,%d2
 e4a:	6c6f           	bges 0xebb
 e4c:	6e20           	bgts 0xe6e
 e4e:	5363           	subqw #1,%a3@-
 e50:	6f72           	bles 0xec4
 e52:	6500 4e56      	bcsw 0x5caa
 e56:	0000 422d      	orib #45,%d0
 e5a:	fe03           	.short 0xfe03
 e5c:	4ead 01f2      	jsr %a5@(498)  ; -> CODE 4 + 0xe48
 e60:	426d fc7a      	clrw %a5@(-902)
 e64:	4eba f9da      	jsr %pc@(0x840)
 e68:	42a7           	clrl %sp@-
 e6a:	a975           	_TickCount
 e6c:	201f           	movel %sp@+,%d0
 e6e:	5c80           	addql #6,%d0
 e70:	2b40 feae      	movel %d0,%a5@(-338)
 e74:	4eba fc98      	jsr %pc@(0xb0e)
 e78:	4ead 02c2      	jsr %a5@(706)  ; -> CODE 6 + 0x288
 e7c:	302d fc7a      	movew %a5@(-902),%d0
 e80:	5240           	addqw #1,%d0
 e82:	3b40 fc7a      	movew %d0,%a5@(-902)
 e86:	102d fe03      	moveb %a5@(-509),%d0
 e8a:	6616           	bnes 0xea2
 e8c:	206d fc52      	moveal %a5@(-942),%a0
 e90:	2050           	moveal %a0@,%a0
 e92:	322d fc7a      	movew %a5@(-902),%d1
 e96:	b250           	cmpw %a0@,%d1
 e98:	5ec1           	sgt %d1
 e9a:	8001           	orb %d1,%d0
 e9c:	0240 0001      	andiw #1,%d0
 ea0:	67c2           	beqs 0xe64
 ea2:	4eba fdbc      	jsr %pc@(0xc60)
 ea6:	4ead 01a2      	jsr %a5@(418)  ; -> CODE 4 + 0x956
 eaa:	102d fe03      	moveb %a5@(-509),%d0
 eae:	67ac           	beqs 0xe5c
 eb0:	4eba f198      	jsr %pc@(0x4a)
 eb4:	4e5e           	unlk %fp
 eb6:	4e75           	rts
