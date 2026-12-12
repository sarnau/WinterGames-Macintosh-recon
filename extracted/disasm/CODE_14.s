; CODE 14: 1930 bytes, header jt_offset=776 jt_count=2
; addresses are relative to the code start (resource offset 4)
   0:	4e56 0000      	linkw %fp,#0
   4:	3f3c 012c      	movew #300,%sp@-
   8:	1f3c 0001      	moveb #1,%sp@-
   c:	487a 0026      	pea %pc@(0x34)
  10:	4ead 027a      	jsr %a5@(634)  ; -> CODE 5 + 0x1a6
  14:	487a 0012      	pea %pc@(0x28)
  18:	4ead 0032      	jsr %a5@(50)  ; -> CODE 1 + 0x81c
  1c:	41ed 027a      	lea %a5@(634),%a0  ; -> CODE 5 + 0x1a6
  20:	2f08           	movel %a0,%sp@-
  22:	a9f1           	_UnloadSeg
  24:	4e5e           	unlk %fp
  26:	4e75           	rts
  28:	0a48           	.short 0x0a48
  2a:	6f74           	bles 0xa0
  2c:	446f 672e      	negw %sp@(26414)
  30:	7069           	moveq #105,%d0
  32:	6300 0648      	blsw 0x67c
  36:	6f74           	bles 0xac
  38:	446f 6700      	negw %sp@(26368)
  3c:	4e56 0000      	linkw %fp,#0
  40:	41ed 02e2      	lea %a5@(738),%a0  ; -> CODE 9 + 0x2c
  44:	2f08           	movel %a0,%sp@-
  46:	a9f1           	_UnloadSeg
  48:	3f3c 012c      	movew #300,%sp@-
  4c:	4ead 01b2      	jsr %a5@(434)  ; -> CODE 4 + 0xd34
  50:	4e5e           	unlk %fp
  52:	4e75           	rts
  54:	4e56 ffec      	linkw %fp,#-20
  58:	48e7 0318      	moveml %d6-%d7/%a3-%a4,%sp@-
  5c:	422e 000e      	clrb %fp@(14)
  60:	102d fb83      	moveb %a5@(-1149),%d0
  64:	6704           	beqs 0x6a
  66:	6000 01a0      	braw 0x208
  6a:	202e 000a      	movel %fp@(10),%d0
  6e:	b0ad feae      	cmpl %a5@(-338),%d0
  72:	6c04           	bges 0x78
  74:	6000 0192      	braw 0x208
  78:	202e 000a      	movel %fp@(10),%d0
  7c:	5280           	addql #1,%d0
  7e:	2b40 feae      	movel %d0,%a5@(-338)
  82:	486e fff8      	pea %fp@(-8)
  86:	a874           	_GetPort
  88:	102d fb82      	moveb %a5@(-1150),%d0
  8c:	6714           	beqs 0xa2
  8e:	41ed fec6      	lea %a5@(-314),%a0
  92:	2b48 ff9e      	movel %a0,%a5@(-98)
  96:	41ed ff32      	lea %a5@(-206),%a0
  9a:	2b48 ffa2      	movel %a0,%a5@(-94)
  9e:	4247           	clrw %d7
  a0:	6012           	bras 0xb4
  a2:	41ed ff32      	lea %a5@(-206),%a0
  a6:	2b48 ff9e      	movel %a0,%a5@(-98)
  aa:	41ed fec6      	lea %a5@(-314),%a0
  ae:	2b48 ffa2      	movel %a0,%a5@(-94)
  b2:	7e01           	moveq #1,%d7
  b4:	2f2d ff9e      	movel %a5@(-98),%sp@-
  b8:	a873           	_SetPort
  ba:	2007           	movel %d7,%d0
  bc:	41ed fe98      	lea %a5@(-360),%a0
  c0:	e540           	aslw #2,%d0
  c2:	2f30 0000      	movel %a0@(0,%d0:w),%sp@-
  c6:	4ead 021a      	jsr %a5@(538)  ; -> CODE 4 + 0x6aa
  ca:	47ed fe60      	lea %a5@(-416),%a3
  ce:	3f2b 002c      	movew %a3@(44),%sp@-
  d2:	3f2b 0010      	movew %a3@(16),%sp@-
  d6:	2007           	movel %d7,%d0
  d8:	41ed fe98      	lea %a5@(-360),%a0
  dc:	e540           	aslw #2,%d0
  de:	2f30 0000      	movel %a0@(0,%d0:w),%sp@-
  e2:	42a7           	clrl %sp@-
  e4:	486d fea0      	pea %a5@(-352)
  e8:	4ead 029a      	jsr %a5@(666)  ; -> CODE 6 + 0x1dc
  ec:	205f           	moveal %sp@+,%a0
  ee:	2f10           	movel %a0@,%sp@-
  f0:	206d ff9e      	moveal %a5@(-98),%a0
  f4:	4868 0002      	pea %a0@(2)
  f8:	4ead 0272      	jsr %a5@(626)  ; -> CODE 4 + 0x56e
  fc:	1b7c 0001 fb83 	moveb #1,%a5@(-1149)
 102:	2f2e fff8      	movel %fp@(-8),%sp@-
 106:	a873           	_SetPort
 108:	102e 0008      	moveb %fp@(8),%d0
 10c:	6700 00fa      	beqw 0x208
 110:	3d7c 0400 fffc 	movew #1024,%fp@(-4)
 116:	486d fe60      	pea %a5@(-416)
 11a:	486e fffc      	pea %fp@(-4)
 11e:	4ead 0262      	jsr %a5@(610)  ; -> CODE 4 + 0x886
 122:	4280           	clrl %d0
 124:	302e fffc      	movew %fp@(-4),%d0
 128:	c0bc 0000 0020 	andl #32,%d0
 12e:	4a80           	tstl %d0
 130:	6706           	beqs 0x138
 132:	1d7c 0001 000e 	moveb #1,%fp@(14)
 138:	47ed fc52      	lea %a5@(-942),%a3
 13c:	4267           	clrw %sp@-
 13e:	486d fe60      	pea %a5@(-416)
 142:	4ead 02b2      	jsr %a5@(690)  ; -> CODE 6 + 0x29e
 146:	101f           	moveb %sp@+,%d0
 148:	6728           	beqs 0x172
 14a:	0c2b 0004 0002 	cmpib #4,%a3@(2)
 150:	6c20           	bges 0x172
 152:	102b 0002      	moveb %a3@(2),%d0
 156:	4880           	extw %d0
 158:	5240           	addqw #1,%d0
 15a:	1740 0002      	moveb %d0,%a3@(2)
 15e:	0c2b 0003 0002 	cmpib #3,%a3@(2)
 164:	660c           	bnes 0x172
 166:	49ed fe80      	lea %a5@(-384),%a4
 16a:	426c 0002      	clrw %a4@(2)
 16e:	38bc fffb      	movew #-5,%a4@
 172:	3d7c 0800 fffc 	movew #2048,%fp@(-4)
 178:	486d fe60      	pea %a5@(-416)
 17c:	486e fffc      	pea %fp@(-4)
 180:	4ead 0262      	jsr %a5@(610)  ; -> CODE 4 + 0x886
 184:	0c2b 0004 0002 	cmpib #4,%a3@(2)
 18a:	57c0           	seq %d0
 18c:	667a           	bnes 0x208
 18e:	4281           	clrl %d1
 190:	322e fffc      	movew %fp@(-4),%d1
 194:	c2bc 0000 0002 	andl #2,%d1
 19a:	4a81           	tstl %d1
 19c:	56c1           	sne %d1
 19e:	c001           	andb %d1,%d0
 1a0:	6766           	beqs 0x208
 1a2:	49ed fea0      	lea %a5@(-352),%a4
 1a6:	206c 0004      	moveal %a4@(4),%a0
 1aa:	2050           	moveal %a0@,%a0
 1ac:	2d48 ffec      	movel %a0,%fp@(-20)
 1b0:	206e ffec      	moveal %fp@(-20),%a0
 1b4:	102c 0008      	moveb %a4@(8),%d0
 1b8:	0240 00ff      	andiw #255,%d0
 1bc:	4a30 0004      	tstb %a0@(4,%d0:w)
 1c0:	6612           	bnes 0x1d4
 1c2:	177c 0005 0002 	moveb #5,%a3@(2)
 1c8:	3f3c 0007      	movew #7,%sp@-
 1cc:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
 1d0:	7c0a           	moveq #10,%d6
 1d2:	601c           	bras 0x1f0
 1d4:	177c 0006 0002 	moveb #6,%a3@(2)
 1da:	3f3c 0009      	movew #9,%sp@-
 1de:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
 1e2:	0c2b 0007 0004 	cmpib #7,%a3@(4)
 1e8:	6d04           	blts 0x1ee
 1ea:	7c02           	moveq #2,%d6
 1ec:	6002           	bras 0x1f0
 1ee:	7c01           	moveq #1,%d6
 1f0:	422b 0006      	clrb %a3@(6)
 1f4:	486d fea0      	pea %a5@(-352)
 1f8:	4886           	extw %d6
 1fa:	3f06           	movew %d6,%sp@-
 1fc:	2f2d feb6      	movel %a5@(-330),%sp@-
 200:	2f2d feba      	movel %a5@(-326),%sp@-
 204:	4ead 02ba      	jsr %a5@(698)  ; -> CODE 6 + 0x3a
 208:	4cdf 18c0      	moveml %sp@+,%d6-%d7/%a3-%a4
 20c:	4e5e           	unlk %fp
 20e:	205f           	moveal %sp@+,%a0
 210:	5c4f           	addqw #6,%sp
 212:	4ed0           	jmp %a0@
 214:	4e56 fffa      	linkw %fp,#-6
 218:	2f07           	movel %d7,%sp@-
 21a:	0c2d 0004 fc54 	cmpib #4,%a5@(-940)
 220:	6704           	beqs 0x226
 222:	6000 0104      	braw 0x328
 226:	4267           	clrw %sp@-
 228:	3f3c 001a      	movew #26,%sp@-
 22c:	486d ffec      	pea %a5@(-20)
 230:	4ead 00b2      	jsr %a5@(178)  ; -> CODE 1 + 0x32e
 234:	101f           	moveb %sp@+,%d0
 236:	0a00 0001      	eorib #1,%d0
 23a:	6704           	beqs 0x240
 23c:	6000 00ea      	braw 0x328
 240:	4280           	clrl %d0
 242:	302d fffa      	movew %a5@(-6),%d0
 246:	c0bc 0000 0100 	andl #256,%d0
 24c:	4a80           	tstl %d0
 24e:	6718           	beqs 0x268
 250:	203c 0000 00ff 	movel #255,%d0
 256:	c0ad ffee      	andl %a5@(-18),%d0
 25a:	0c80 0000 002e 	cmpil #46,%d0
 260:	6606           	bnes 0x268
 262:	1b7c 0001 fe03 	moveb #1,%a5@(-509)
 268:	102d fe03      	moveb %a5@(-509),%d0
 26c:	6704           	beqs 0x272
 26e:	6000 00b8      	braw 0x328
 272:	705f           	moveq #95,%d0
 274:	c0ad ffee      	andl %a5@(-18),%d0
 278:	3e00           	movew %d0,%d7
 27a:	302d ffec      	movew %a5@(-20),%d0
 27e:	5740           	subqw #3,%d0
 280:	6750           	beqs 0x2d2
 282:	5340           	subqw #1,%d0
 284:	6704           	beqs 0x28a
 286:	6000 00a0      	braw 0x328
 28a:	3007           	movew %d7,%d0
 28c:	6b18           	bmis 0x2a6
 28e:	b07c 005f      	cmpw #95,%d0
 292:	6e12           	bgts 0x2a6
 294:	41fa 00a4      	lea %pc@(0x33a),%a0
 298:	3200           	movew %d0,%d1
 29a:	e649           	lsrw #3,%d1
 29c:	4441           	negw %d1
 29e:	0130 10ff      	btst %d0,%a0@(ffffffffffffffff,%d1:w)
 2a2:	0a3c 0004      	eorib #4,%ccr
 2a6:	6628           	bnes 0x2d0
 2a8:	4a2d fc58      	tstb %a5@(-936)
 2ac:	57c0           	seq %d0
 2ae:	660e           	bnes 0x2be
 2b0:	c02d fc55      	andb %a5@(-939),%d0
 2b4:	6708           	beqs 0x2be
 2b6:	1b7c 0002 fc58 	moveb #2,%a5@(-936)
 2bc:	606a           	bras 0x328
 2be:	1b7c 0001 fc58 	moveb #1,%a5@(-936)
 2c4:	302d fc52      	movew %a5@(-942),%d0
 2c8:	907c 000e      	subw #14,%d0
 2cc:	3b40 fc52      	movew %d0,%a5@(-942)
 2d0:	6056           	bras 0x328
 2d2:	3007           	movew %d7,%d0
 2d4:	0440 0041      	subiw #65,%d0
 2d8:	6722           	beqs 0x2fc
 2da:	5540           	subqw #2,%d0
 2dc:	673e           	beqs 0x31c
 2de:	5340           	subqw #1,%d0
 2e0:	6732           	beqs 0x314
 2e2:	5340           	subqw #1,%d0
 2e4:	6726           	beqs 0x30c
 2e6:	0440 000c      	subiw #12,%d0
 2ea:	6708           	beqs 0x2f4
 2ec:	0440 0009      	subiw #9,%d0
 2f0:	6712           	beqs 0x304
 2f2:	6030           	bras 0x324
 2f4:	1b7c 0003 fc57 	moveb #3,%a5@(-937)
 2fa:	602c           	bras 0x328
 2fc:	1b7c 0008 fc57 	moveb #8,%a5@(-937)
 302:	6024           	bras 0x328
 304:	1b7c 0004 fc57 	moveb #4,%a5@(-937)
 30a:	601c           	bras 0x328
 30c:	1b7c 0006 fc57 	moveb #6,%a5@(-937)
 312:	6014           	bras 0x328
 314:	1b7c 0007 fc57 	moveb #7,%a5@(-937)
 31a:	600c           	bras 0x328
 31c:	1b7c 0005 fc57 	moveb #5,%a5@(-937)
 322:	6004           	bras 0x328
 324:	422d fc57      	clrb %a5@(-937)
 328:	2e1f           	movel %sp@+,%d7
 32a:	4e5e           	unlk %fp
 32c:	4e75           	rts
 32e:	0402 003a      	subib #58,%d2
 33a:	4e56 fffe      	linkw %fp,#-2
 33e:	48e7 0318      	moveml %d6-%d7/%a3-%a4,%sp@-
 342:	2c2e 0008      	movel %fp@(8),%d6
 346:	49ed fea0      	lea %a5@(-352),%a4
 34a:	206c 0004      	moveal %a4@(4),%a0
 34e:	2650           	moveal %a0@,%a3
 350:	bc94           	cmpl %a4@,%d6
 352:	6c04           	bges 0x358
 354:	6000 01dc      	braw 0x532
 358:	4280           	clrl %d0
 35a:	122c 0009      	moveb %a4@(9),%d1
 35e:	0241 00ff      	andiw #255,%d1
 362:	3001           	movew %d1,%d0
 364:	c0bc 0000 0080 	andl #128,%d0
 36a:	4a80           	tstl %d0
 36c:	6704           	beqs 0x372
 36e:	7e02           	moveq #2,%d7
 370:	6002           	bras 0x374
 372:	7e01           	moveq #1,%d7
 374:	102c 0008      	moveb %a4@(8),%d0
 378:	0240 00ff      	andiw #255,%d0
 37c:	d047           	addw %d7,%d0
 37e:	1940 0008      	moveb %d0,%a4@(8)
 382:	102c 0008      	moveb %a4@(8),%d0
 386:	0240 00ff      	andiw #255,%d0
 38a:	b06b 0002      	cmpw %a3@(2),%d0
 38e:	6f00 00a2      	blew 0x432
 392:	0c2d 0004 fc54 	cmpib #4,%a5@(-940)
 398:	6600 0092      	bnew 0x42c
 39c:	1b6d fc57 fc56 	moveb %a5@(-937),%a5@(-938)
 3a2:	486d fea0      	pea %a5@(-352)
 3a6:	102d fc56      	moveb %a5@(-938),%d0
 3aa:	4880           	extw %d0
 3ac:	3f00           	movew %d0,%sp@-
 3ae:	2f2d feb6      	movel %a5@(-330),%sp@-
 3b2:	2f2d feba      	movel %a5@(-326),%sp@-
 3b6:	4ead 02ba      	jsr %a5@(698)  ; -> CODE 6 + 0x3a
 3ba:	102d fc56      	moveb %a5@(-938),%d0
 3be:	4880           	extw %d0
 3c0:	5740           	subqw #3,%d0
 3c2:	6b38           	bmis 0x3fc
 3c4:	0c40 0005      	cmpiw #5,%d0
 3c8:	6e32           	bgts 0x3fc
 3ca:	e348           	lslw #1,%d0
 3cc:	303b 0006      	movew %pc@(0x3d4,%d0:w),%d0
 3d0:	4efb 0000      	jmp %pc@(0x3d2,%d0:w)
 3d4:	000e           	.short 0x000e
 3d6:	0022 000e      	orib #14,%a2@-
 3da:	0022 0018      	orib #24,%a2@-
 3de:	0018 3f3c      	orib #60,%a0@+
 3e2:	0004 4ead      	orib #-83,%d4
 3e6:	017a           	.short 0x017a
 3e8:	6012           	bras 0x3fc
 3ea:	3f3c 0005      	movew #5,%sp@-
 3ee:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
 3f2:	6008           	bras 0x3fc
 3f4:	3f3c 0002      	movew #2,%sp@-
 3f8:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
 3fc:	422d fc55      	clrb %a5@(-939)
 400:	4a2d fc56      	tstb %a5@(-938)
 404:	6720           	beqs 0x426
 406:	102d fc56      	moveb %a5@(-938),%d0
 40a:	4880           	extw %d0
 40c:	41ed fc57      	lea %a5@(-937),%a0
 410:	1230 0000      	moveb %a0@(0,%d0:w),%d1
 414:	4881           	extw %d1
 416:	5241           	addqw #1,%d1
 418:	102d fc56      	moveb %a5@(-938),%d0
 41c:	4880           	extw %d0
 41e:	41ed fc57      	lea %a5@(-937),%a0
 422:	1181 0000      	moveb %d1,%a0@(0,%d0:w)
 426:	422d fc57      	clrb %a5@(-937)
 42a:	6006           	bras 0x432
 42c:	196b 0003 0008 	moveb %a3@(3),%a4@(8)
 432:	102d fc55      	moveb %a5@(-939),%d0
 436:	6700 0096      	beqw 0x4ce
 43a:	4a2d fc58      	tstb %a5@(-936)
 43e:	57c0           	seq %d0
 440:	670c           	beqs 0x44e
 442:	0c2d 0003 fc58 	cmpib #3,%a5@(-936)
 448:	57c1           	seq %d1
 44a:	8001           	orb %d1,%d0
 44c:	674e           	beqs 0x49c
 44e:	102c 0008      	moveb %a4@(8),%d0
 452:	0240 00ff      	andiw #255,%d0
 456:	122c 0008      	moveb %a4@(8),%d1
 45a:	0241 00ff      	andiw #255,%d1
 45e:	1433 1004      	moveb %a3@(4,%d1:w),%d2
 462:	4882           	extw %d2
 464:	d440           	addw %d0,%d2
 466:	1942 0008      	moveb %d2,%a4@(8)
 46a:	0c2d 0007 fc56 	cmpib #7,%a5@(-938)
 470:	6c08           	bges 0x47a
 472:	1b7c 0003 fc58 	moveb #3,%a5@(-936)
 478:	6054           	bras 0x4ce
 47a:	102d fc56      	moveb %a5@(-938),%d0
 47e:	4880           	extw %d0
 480:	41ed fc57      	lea %a5@(-937),%a0
 484:	1230 0000      	moveb %a0@(0,%d0:w),%d1
 488:	4881           	extw %d1
 48a:	5241           	addqw #1,%d1
 48c:	102d fc56      	moveb %a5@(-938),%d0
 490:	4880           	extw %d0
 492:	41ed fc57      	lea %a5@(-937),%a0
 496:	1181 0000      	moveb %d1,%a0@(0,%d0:w)
 49a:	6032           	bras 0x4ce
 49c:	102c 0008      	moveb %a4@(8),%d0
 4a0:	0240 00ff      	andiw #255,%d0
 4a4:	5240           	addqw #1,%d0
 4a6:	1940 0008      	moveb %d0,%a4@(8)
 4aa:	0c2d 0002 fc58 	cmpib #2,%a5@(-936)
 4b0:	6610           	bnes 0x4c2
 4b2:	102c 0008      	moveb %a4@(8),%d0
 4b6:	0240 00ff      	andiw #255,%d0
 4ba:	d047           	addw %d7,%d0
 4bc:	1940 0008      	moveb %d0,%a4@(8)
 4c0:	6008           	bras 0x4ca
 4c2:	3f3c 0003      	movew #3,%sp@-
 4c6:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
 4ca:	422d fc58      	clrb %a5@(-936)
 4ce:	422d fc55      	clrb %a5@(-939)
 4d2:	102c 0008      	moveb %a4@(8),%d0
 4d6:	0240 00ff      	andiw #255,%d0
 4da:	d047           	addw %d7,%d0
 4dc:	b06b 0002      	cmpw %a3@(2),%d0
 4e0:	6c16           	bges 0x4f8
 4e2:	102c 0008      	moveb %a4@(8),%d0
 4e6:	0240 00ff      	andiw #255,%d0
 4ea:	d047           	addw %d7,%d0
 4ec:	4a33 0004      	tstb %a3@(4,%d0:w)
 4f0:	6c06           	bges 0x4f8
 4f2:	1b7c 0001 fc55 	moveb #1,%a5@(-939)
 4f8:	0c47 0002      	cmpiw #2,%d7
 4fc:	6618           	bnes 0x516
 4fe:	102c 0008      	moveb %a4@(8),%d0
 502:	0240 00ff      	andiw #255,%d0
 506:	5240           	addqw #1,%d0
 508:	1233 0004      	moveb %a3@(4,%d0:w),%d1
 50c:	4881           	extw %d1
 50e:	48c1           	extl %d1
 510:	d286           	addl %d6,%d1
 512:	2881           	movel %d1,%a4@
 514:	601c           	bras 0x532
 516:	4280           	clrl %d0
 518:	206c 0004      	moveal %a4@(4),%a0
 51c:	2050           	moveal %a0@,%a0
 51e:	1228 0001      	moveb %a0@(1),%d1
 522:	0241 00ff      	andiw #255,%d1
 526:	3001           	movew %d1,%d0
 528:	c0bc 0000 00ff 	andl #255,%d0
 52e:	d086           	addl %d6,%d0
 530:	2880           	movel %d0,%a4@
 532:	4cdf 18c0      	moveml %sp@+,%d6-%d7/%a3-%a4
 536:	4e5e           	unlk %fp
 538:	2e9f           	movel %sp@+,%sp@
 53a:	4e75           	rts
 53c:	4e56 fffe      	linkw %fp,#-2
 540:	2f07           	movel %d7,%sp@-
 542:	2f2d fe9c      	movel %a5@(-356),%sp@-
 546:	4ead 021a      	jsr %a5@(538)  ; -> CODE 4 + 0x6aa
 54a:	2f2d fe98      	movel %a5@(-360),%sp@-
 54e:	4ead 021a      	jsr %a5@(538)  ; -> CODE 4 + 0x6aa
 552:	4ead 004a      	jsr %a5@(74)  ; -> CODE 1 + 0x7fe
 556:	3f3c 012c      	movew #300,%sp@-
 55a:	3f3c 012c      	movew #300,%sp@-
 55e:	3f3c 0009      	movew #9,%sp@-
 562:	4ead 01ca      	jsr %a5@(458)  ; -> CODE 4 + 0xdec
 566:	422d fc58      	clrb %a5@(-936)
 56a:	422d fc54      	clrb %a5@(-940)
 56e:	422d fc56      	clrb %a5@(-938)
 572:	422d fc57      	clrb %a5@(-937)
 576:	426d fc52      	clrw %a5@(-942)
 57a:	7e03           	moveq #3,%d7
 57c:	600c           	bras 0x58a
 57e:	4887           	extw %d7
 580:	41ed fc57      	lea %a5@(-937),%a0
 584:	4230 7000      	clrb %a0@(0,%d7:w)
 588:	5207           	addqb #1,%d7
 58a:	0c07 0008      	cmpib #8,%d7
 58e:	6fee           	bles 0x57e
 590:	3f3c ffff      	movew #-1,%sp@-
 594:	4267           	clrw %sp@-
 596:	201f           	movel %sp@+,%d0
 598:	a032           	_FlushEvents
 59a:	3f3c 001a      	movew #26,%sp@-
 59e:	31df 0144      	movew %sp@+,0x144
 5a2:	2e1f           	movel %sp@+,%d7
 5a4:	4e5e           	unlk %fp
 5a6:	4e75           	rts
 5a8:	4e56 fffa      	linkw %fp,#-6
 5ac:	48e7 0300      	moveml %d6-%d7,%sp@-
 5b0:	4247           	clrw %d7
 5b2:	1b7c 0001 fb82 	moveb #1,%a5@(-1150)
 5b8:	4267           	clrw %sp@-
 5ba:	2f06           	movel %d6,%sp@-
 5bc:	4a2d fc54      	tstb %a5@(-940)
 5c0:	56c0           	sne %d0
 5c2:	4400           	negb %d0
 5c4:	1f00           	moveb %d0,%sp@-
 5c6:	4eba fa8c      	jsr %pc@(0x54)
 5ca:	101f           	moveb %sp@+,%d0
 5cc:	6702           	beqs 0x5d0
 5ce:	5247           	addqw #1,%d7
 5d0:	4a2d fc54      	tstb %a5@(-940)
 5d4:	6612           	bnes 0x5e8
 5d6:	4ead 024a      	jsr %a5@(586)  ; -> CODE 4 + 0xfc6
 5da:	1b7c 0001 fc54 	moveb #1,%a5@(-940)
 5e0:	3f3c 0008      	movew #8,%sp@-
 5e4:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
 5e8:	4eba fc2a      	jsr %pc@(0x214)
 5ec:	42a7           	clrl %sp@-
 5ee:	a975           	_TickCount
 5f0:	2c1f           	movel %sp@+,%d6
 5f2:	2f06           	movel %d6,%sp@-
 5f4:	4eba fd44      	jsr %pc@(0x33a)
 5f8:	102d fe03      	moveb %a5@(-509),%d0
 5fc:	660e           	bnes 0x60c
 5fe:	0c47 0006      	cmpiw #6,%d7
 602:	5ec1           	sgt %d1
 604:	8001           	orb %d1,%d0
 606:	0240 0001      	andiw #1,%d0
 60a:	67ac           	beqs 0x5b8
 60c:	4cdf 00c0      	moveml %sp@+,%d6-%d7
 610:	4e5e           	unlk %fp
 612:	4e75           	rts
 614:	4e56 ffee      	linkw %fp,#-18
 618:	48e7 0f00      	moveml %d4-%d7,%sp@-
 61c:	102d fe03      	moveb %a5@(-509),%d0
 620:	6704           	beqs 0x626
 622:	6000 0130      	braw 0x754
 626:	0c2d 0006 fc54 	cmpib #6,%a5@(-940)
 62c:	6700 00e4      	beqw 0x712
 630:	3f3c 0006      	movew #6,%sp@-
 634:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
 638:	426e fff6      	clrw %fp@(-10)
 63c:	4246           	clrw %d6
 63e:	426e fffa      	clrw %fp@(-6)
 642:	4244           	clrw %d4
 644:	4247           	clrw %d7
 646:	7a03           	moveq #3,%d5
 648:	6042           	bras 0x68c
 64a:	4885           	extw %d5
 64c:	41ed fc57      	lea %a5@(-937),%a0
 650:	1030 5000      	moveb %a0@(0,%d5:w),%d0
 654:	4880           	extw %d0
 656:	3d40 fffe      	movew %d0,%fp@(-2)
 65a:	4a6e fffe      	tstw %fp@(-2)
 65e:	6f2a           	bles 0x68a
 660:	4a44           	tstw %d4
 662:	6f04           	bles 0x668
 664:	526e fffa      	addqw #1,%fp@(-6)
 668:	4885           	extw %d5
 66a:	41ed fc57      	lea %a5@(-937),%a0
 66e:	1030 5000      	moveb %a0@(0,%d5:w),%d0
 672:	4880           	extw %d0
 674:	d840           	addw %d0,%d4
 676:	0c05 0007      	cmpib #7,%d5
 67a:	6c0a           	bges 0x686
 67c:	302e fffe      	movew %fp@(-2),%d0
 680:	d16e fff6      	addw %d0,%fp@(-10)
 684:	6004           	bras 0x68a
 686:	dc6e fffe      	addw %fp@(-2),%d6
 68a:	5205           	addqb #1,%d5
 68c:	0c05 0008      	cmpib #8,%d5
 690:	6fb8           	bles 0x64a
 692:	0c44 0001      	cmpiw #1,%d4
 696:	660c           	bnes 0x6a4
 698:	4a46           	tstw %d6
 69a:	6604           	bnes 0x6a0
 69c:	7e3e           	moveq #62,%d7
 69e:	6042           	bras 0x6e2
 6a0:	7e48           	moveq #72,%d7
 6a2:	603e           	bras 0x6e2
 6a4:	0c44 0001      	cmpiw #1,%d4
 6a8:	6f36           	bles 0x6e0
 6aa:	4a6e fff6      	tstw %fp@(-10)
 6ae:	5ec0           	sgt %d0
 6b0:	6f0c           	bles 0x6be
 6b2:	4a46           	tstw %d6
 6b4:	5ec1           	sgt %d1
 6b6:	c001           	andb %d1,%d0
 6b8:	6704           	beqs 0x6be
 6ba:	7e64           	moveq #100,%d7
 6bc:	6024           	bras 0x6e2
 6be:	4a6e fffa      	tstw %fp@(-6)
 6c2:	6f0e           	bles 0x6d2
 6c4:	0c46 0002      	cmpiw #2,%d6
 6c8:	6d04           	blts 0x6ce
 6ca:	7e64           	moveq #100,%d7
 6cc:	6014           	bras 0x6e2
 6ce:	7e60           	moveq #96,%d7
 6d0:	6010           	bras 0x6e2
 6d2:	0c46 0002      	cmpiw #2,%d6
 6d6:	6d04           	blts 0x6dc
 6d8:	7e5c           	moveq #92,%d7
 6da:	6006           	bras 0x6e2
 6dc:	7e57           	moveq #87,%d7
 6de:	6002           	bras 0x6e2
 6e0:	4247           	clrw %d7
 6e2:	2007           	movel %d7,%d0
 6e4:	d06d fc52      	addw %a5@(-942),%d0
 6e8:	3b40 fc52      	movew %d0,%a5@(-942)
 6ec:	0c6d 0064 fc52 	cmpiw #100,%a5@(-942)
 6f2:	6f06           	bles 0x6fa
 6f4:	3b7c 0064 fc52 	movew #100,%a5@(-942)
 6fa:	4a6d fc52      	tstw %a5@(-942)
 6fe:	6c04           	bges 0x704
 700:	426d fc52      	clrw %a5@(-942)
 704:	702d           	moveq #45,%d0
 706:	2f00           	movel %d0,%sp@-
 708:	486e ffee      	pea %fp@(-18)
 70c:	4ead 005a      	jsr %a5@(90)  ; -> CODE 1 + 0x146
 710:	6004           	bras 0x716
 712:	426d fc52      	clrw %a5@(-942)
 716:	102d fdfc      	moveb %a5@(-516),%d0
 71a:	4880           	extw %d0
 71c:	41ed fcb6      	lea %a5@(-842),%a0
 720:	c1fc 0024      	mulsw #36,%d0
 724:	48e7 8080      	moveml %d0/%a0,%sp@-
 728:	4267           	clrw %sp@-
 72a:	3f2d fc52      	movew %a5@(-942),%sp@-
 72e:	3f3c 0014      	movew #20,%sp@-
 732:	3f3c 0064      	movew #100,%sp@-
 736:	4ead 02e2      	jsr %a5@(738)  ; -> CODE 9 + 0x2c
 73a:	321f           	movew %sp@+,%d1
 73c:	4cdf 0101      	moveml %sp@+,%d0/%a0
 740:	1181 0007      	moveb %d1,%a0@(7,%d0:w)
 744:	0c6d 005a fc52 	cmpiw #90,%a5@(-942)
 74a:	6d08           	blts 0x754
 74c:	3f3c 0006      	movew #6,%sp@-
 750:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
 754:	4cdf 00f0      	moveml %sp@+,%d4-%d7
 758:	4e5e           	unlk %fp
 75a:	4e75           	rts
 75c:	4e56 fffc      	linkw %fp,#-4
 760:	422d fe03      	clrb %a5@(-509)
 764:	4ead 01f2      	jsr %a5@(498)  ; -> CODE 4 + 0xe48
 768:	4eba fdd2      	jsr %pc@(0x53c)
 76c:	4eba fe3a      	jsr %pc@(0x5a8)
 770:	4eba fea2      	jsr %pc@(0x614)
 774:	4ead 01a2      	jsr %a5@(418)  ; -> CODE 4 + 0x956
 778:	102d fe03      	moveb %a5@(-509),%d0
 77c:	67e6           	beqs 0x764
 77e:	4eba f8bc      	jsr %pc@(0x3c)
 782:	4e5e           	unlk %fp
 784:	4e75           	rts
