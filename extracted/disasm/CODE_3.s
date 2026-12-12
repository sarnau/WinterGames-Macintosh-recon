; CODE 3: 1528 bytes, header jt_offset=320 jt_count=5
; addresses are relative to the code start (resource offset 4)
   0:	206f 0004      	moveal %sp@(4),%a0
   4:	a029           	_HLock
   6:	206f 0004      	moveal %sp@(4),%a0
   a:	2050           	moveal %a0@,%a0
   c:	43fa 05b2      	lea %pc@(0x5c0),%a1
  10:	2288           	movel %a0,%a1@
  12:	205f           	moveal %sp@+,%a0
  14:	584f           	addqw #4,%sp
  16:	4ed0           	jmp %a0@
  18:	2f0a           	movel %a2,%sp@-
  1a:	45fa 05a4      	lea %pc@(0x5c0),%a2
  1e:	157c 00ff 0018 	moveb #-1,%a2@(24)
  24:	43fa 016c      	lea %pc@(0x192),%a1
  28:	4251           	clrw %a1@
  2a:	4238 027e      	clrb 0x27e
  2e:	422a 001c      	clrb %a2@(28)
  32:	43fa 039c      	lea %pc@(0x3d0),%a1
  36:	2549 0020      	movel %a1,%a2@(32)
  3a:	43fa 0010      	lea %pc@(0x4c),%a1
  3e:	2549 0014      	movel %a1,%a2@(20)
  42:	157c 0001 0018 	moveb #1,%a2@(24)
  48:	245f           	moveal %sp@+,%a2
  4a:	4e75           	rts
  4c:	ffff           	.short 0xffff
  4e:	1038 0260      	moveb 0x260,%d0
  52:	0240 0007      	andiw #7,%d0
  56:	676c           	beqs 0xc4
  58:	41fa 0566      	lea %pc@(0x5c0),%a0
  5c:	117c 00ff 0018 	moveb #-1,%a0@(24)
  62:	08b9 0007 00ef 	bclr #7,0xefe1fe
  68:	e1fe 
  6a:	43fa 03f4      	lea %pc@(0x460),%a1
  6e:	2149 0010      	movel %a1,%a0@(16)
  72:	43fa 035c      	lea %pc@(0x3d0),%a1
  76:	2149 0020      	movel %a1,%a0@(32)
  7a:	322f 0004      	movew %sp@(4),%d1
  7e:	0241 001f      	andiw #31,%d1
  82:	e349           	lslw #1,%d1
  84:	2250           	moveal %a0@,%a1
  86:	3031 1000      	movew %a1@(0,%d1:w),%d0
  8a:	6a14           	bpls 0xa0
  8c:	0880 000f      	bclr #15,%d0
  90:	117c 0001 001c 	moveb #1,%a0@(28)
  96:	2228 0024      	movel %a0@(36),%d1
  9a:	2141 0020      	movel %d1,%a0@(32)
  9e:	6018           	bras 0xb8
  a0:	117c 00ff 0019 	moveb #-1,%a0@(25)
  a6:	7200           	moveq #0,%d1
  a8:	2141 000c      	movel %d1,%a0@(12)
  ac:	1141 001a      	moveb %d1,%a0@(26)
  b0:	1141 001b      	moveb %d1,%a0@(27)
  b4:	1141 001c      	moveb %d1,%a0@(28)
  b8:	d2c0           	addaw %d0,%a1
  ba:	2149 0014      	movel %a1,%a0@(20)
  be:	117c 0001 0018 	moveb #1,%a0@(24)
  c4:	205f           	moveal %sp@+,%a0
  c6:	4a5f           	tstw %sp@+
  c8:	4ed0           	jmp %a0@
  ca:	41fa 0082      	lea %pc@(0x14e),%a0
  ce:	43fa 0188      	lea %pc@(0x258),%a1
  d2:	2149 0006      	movel %a1,%a0@(6)
  d6:	40c0           	movew %sr,%d0
  d8:	0040 0700      	oriw #1792,%d0
  dc:	46c0           	movew %d0,%sr
  de:	43f8 0162      	lea 0x162,%a1
  e2:	2091           	movel %a1@,%a0@
  e4:	2288           	movel %a0,%a1@
  e6:	40c0           	movew %sr,%d0
  e8:	0240 f8ff      	andiw #-1793,%d0
  ec:	46c0           	movew %d0,%sr
  ee:	41fa 00a2      	lea %pc@(0x192),%a0
  f2:	43fa 036c      	lea %pc@(0x460),%a1
  f6:	2149 0022      	movel %a1,%a0@(34)
  fa:	2149 0026      	movel %a1,%a0@(38)
  fe:	2149 002a      	movel %a1,%a0@(42)
 102:	2149 002e      	movel %a1,%a0@(46)
 106:	43fa 0084      	lea %pc@(0x18c),%a1
 10a:	2348 0002      	movel %a0,%a1@(2)
 10e:	41fa 004c      	lea %pc@(0x15c),%a0
 112:	2149 0020      	movel %a1,%a0@(32)
 116:	a003           	_Write
 118:	2038 0270      	movel 0x270,%d0
 11c:	41fa 04a2      	lea %pc@(0x5c0),%a0
 120:	2140 0024      	movel %d0,%a0@(36)
 124:	11fc 00ff 027e 	moveb #-1,0x27e
 12a:	4e75           	rts
 12c:	41fa 0020      	lea %pc@(0x14e),%a0
 130:	a034           	_VRemove
 132:	9ffc 0000 0032 	subal #50,%sp
 138:	42af 000c      	clrl %sp@(12)
 13c:	3f7c fffc 0018 	movew #-4,%sp@(24)
 142:	41d7           	lea %sp@,%a0
 144:	a006           	_KillIO
 146:	dffc 0000 0032 	addal #50,%sp
 14c:	4e75           	rts
 14e:	0000 0000      	orib #0,%d0
 152:	0001 0000      	orib #0,%d1
 156:	0000 0002      	orib #2,%d0
 15a:	0001 0000      	orib #0,%d1
 172:	0000 fffc      	orib #-4,%d0
 182:	0006 0000      	orib #0,%d6
 186:	0000 0000      	orib #0,%d0
 18a:	0000 0001      	orib #1,%d0
 1c2:	0000 532a      	orib #42,%d0
 1c6:	0018 6724      	orib #36,%a0@+
 1ca:	0c2a 0002 0018 	cmpib #2,%a2@(24)
 1d0:	6600 01f2      	bnew 0x3c4
 1d4:	7000           	moveq #0,%d0
 1d6:	41fa ffba      	lea %pc@(0x192),%a0
 1da:	2140 0002      	movel %d0,%a0@(2)
 1de:	2140 000a      	movel %d0,%a0@(10)
 1e2:	2140 0012      	movel %d0,%a0@(18)
 1e6:	2140 001a      	movel %d0,%a0@(26)
 1ea:	6000 01d8      	braw 0x3c4
 1ee:	206a 0014      	moveal %a2@(20),%a0
 1f2:	1018           	moveb %a0@+,%d0
 1f4:	0c00 00ff      	cmpib #-1,%d0
 1f8:	673e           	beqs 0x238
 1fa:	0c00 0085      	cmpib #-123,%d0
 1fe:	660c           	bnes 0x20c
 200:	4281           	clrl %d1
 202:	1210           	moveb %a0@,%d1
 204:	e349           	lslw #1,%d1
 206:	5348           	subqw #1,%a0
 208:	91c1           	subal %d1,%a0
 20a:	60e6           	bras 0x1f2
 20c:	6100 00ac      	bsrw 0x2ba
 210:	43fa ff80      	lea %pc@(0x192),%a1
 214:	2340 0002      	movel %d0,%a1@(2)
 218:	1018           	moveb %a0@+,%d0
 21a:	6100 009e      	bsrw 0x2ba
 21e:	2340 000a      	movel %d0,%a1@(10)
 222:	1018           	moveb %a0@+,%d0
 224:	6100 0094      	bsrw 0x2ba
 228:	2340 0012      	movel %d0,%a1@(18)
 22c:	2340 001a      	movel %d0,%a1@(26)
 230:	32bc ffff      	movew #-1,%a1@
 234:	6000 0078      	braw 0x2ae
 238:	41fa ff58      	lea %pc@(0x192),%a0
 23c:	4250           	clrw %a0@
 23e:	4238 027e      	clrb 0x27e
 242:	157c 00ff 0018 	moveb #-1,%a2@(24)
 248:	422a 001c      	clrb %a2@(28)
 24c:	43fa 0182      	lea %pc@(0x3d0),%a1
 250:	2549 0020      	movel %a1,%a2@(32)
 254:	6000 0174      	braw 0x3ca
 258:	48e7 fff8      	moveml %d0-%a4,%sp@-
 25c:	41fa fefa      	lea %pc@(0x158),%a0
 260:	30bc 0001      	movew #1,%a0@
 264:	45fa 035a      	lea %pc@(0x5c0),%a2
 268:	0c2a 00ff 0018 	cmpib #-1,%a2@(24)
 26e:	6700 015a      	beqw 0x3ca
 272:	0c2a 0001 001c 	cmpib #1,%a2@(28)
 278:	6700 ff4a      	beqw 0x1c4
 27c:	532a 0018      	subqb #1,%a2@(24)
 280:	6600 012a      	bnew 0x3ac
 284:	206a 0014      	moveal %a2@(20),%a0
 288:	7000           	moveq #0,%d0
 28a:	1018           	moveb %a0@+,%d0
 28c:	6a18           	bpls 0x2a6
 28e:	0c00 00ff      	cmpib #-1,%d0
 292:	6654           	bnes 0x2e8
 294:	157c 00ff 0018 	moveb #-1,%a2@(24)
 29a:	42aa 0008      	clrl %a2@(8)
 29e:	42aa 000c      	clrl %a2@(12)
 2a2:	6000 0108      	braw 0x3ac
 2a6:	6100 0012      	bsrw 0x2ba
 2aa:	2540 0008      	movel %d0,%a2@(8)
 2ae:	1558 0018      	moveb %a0@+,%a2@(24)
 2b2:	2548 0014      	movel %a0,%a2@(20)
 2b6:	6000 00f4      	braw 0x3ac
 2ba:	0240 00ff      	andiw #255,%d0
 2be:	2200           	movel %d0,%d1
 2c0:	0200 000f      	andib #15,%d0
 2c4:	0c00 000c      	cmpib #12,%d0
 2c8:	6604           	bnes 0x2ce
 2ca:	7000           	moveq #0,%d0
 2cc:	4e75           	rts
 2ce:	d02a 001b      	addb %a2@(27),%d0
 2d2:	e548           	lslw #2,%d0
 2d4:	e849           	lsrw #4,%d1
 2d6:	47fa 0288      	lea %pc@(0x560),%a3
 2da:	2033 0000      	movel %a3@(0,%d0:w),%d0
 2de:	7807           	moveq #7,%d4
 2e0:	9881           	subl %d1,%d4
 2e2:	6702           	beqs 0x2e6
 2e4:	e8a8           	lsrl %d4,%d0
 2e6:	4e75           	rts
 2e8:	2200           	movel %d0,%d1
 2ea:	0241 000f      	andiw #15,%d1
 2ee:	d241           	addw %d1,%d1
 2f0:	43fa 0008      	lea %pc@(0x2fa),%a1
 2f4:	d2f1 1000      	addaw %a1@(0,%d1:w),%a1
 2f8:	4ed1           	jmp %a1@
 2fa:	0042 009e      	oriw #158,%d2
 2fe:	0050 005a      	oriw #90,%a0@
 302:	0062 006a      	oriw #106,%a2@-
 306:	ff9a           	.short 0xff9a
 308:	0078 0028 003a 	oriw #40,0x3a
 30e:	0020 ff9a      	orib #-102,%a0@-
 312:	ff9a           	.short 0xff9a
 314:	ff9a           	.short 0xff9a
 316:	ff9a           	.short 0xff9a
 318:	ff9a           	.short 0xff9a
 31a:	1558 001b      	moveb %a0@+,%a2@(27)
 31e:	6000 ff68      	braw 0x288
 322:	5288           	addql #1,%a0
 324:	4280           	clrl %d0
 326:	3018           	movew %a0@+,%d0
 328:	2548 0028      	movel %a0,%a2@(40)
 32c:	d092           	addl %a2@,%d0
 32e:	2040           	moveal %d0,%a0
 330:	6000 ff56      	braw 0x288
 334:	206a 0028      	moveal %a2@(40),%a0
 338:	6000 ff4e      	braw 0x288
 33c:	5348           	subqw #1,%a0
 33e:	2558 000c      	movel %a0@+,%a2@(12)
 342:	422a 000c      	clrb %a2@(12)
 346:	6000 ff40      	braw 0x288
 34a:	42aa 000c      	clrl %a2@(12)
 34e:	5248           	addqw #1,%a0
 350:	6000 ff36      	braw 0x288
 354:	1558 0019      	moveb %a0@+,%a2@(25)
 358:	6000 ff2e      	braw 0x288
 35c:	1558 001a      	moveb %a0@+,%a2@(26)
 360:	6000 ff26      	braw 0x288
 364:	4281           	clrl %d1
 366:	1210           	moveb %a0@,%d1
 368:	e349           	lslw #1,%d1
 36a:	5348           	subqw #1,%a0
 36c:	91c1           	subal %d1,%a0
 36e:	6000 ff18      	braw 0x288
 372:	1018           	moveb %a0@+,%d0
 374:	8000           	orb %d0,%d0
 376:	6700 0014      	beqw 0x38c
 37a:	43fa 009e      	lea %pc@(0x41a),%a1
 37e:	2549 0020      	movel %a1,%a2@(32)
 382:	357c 57a8 0004 	movew #22440,%a2@(4)
 388:	6000 fefe      	braw 0x288
 38c:	43fa 0042      	lea %pc@(0x3d0),%a1
 390:	2549 0020      	movel %a1,%a2@(32)
 394:	6000 fef2      	braw 0x288
 398:	42aa 0008      	clrl %a2@(8)
 39c:	1558 000a      	moveb %a0@+,%a2@(10)
 3a0:	1558 000b      	moveb %a0@+,%a2@(11)
 3a4:	1558 0018      	moveb %a0@+,%a2@(24)
 3a8:	2548 0014      	movel %a0,%a2@(20)
 3ac:	222a 0008      	movel %a2@(8),%d1
 3b0:	d2aa 000c      	addl %a2@(12),%d1
 3b4:	2541 0008      	movel %d1,%a2@(8)
 3b8:	1c2a 0019      	moveb %a2@(25),%d6
 3bc:	dc2a 001a      	addb %a2@(26),%d6
 3c0:	1546 0019      	moveb %d6,%a2@(25)
 3c4:	206a 0020      	moveal %a2@(32),%a0
 3c8:	4e90           	jsr %a0@
 3ca:	4cdf 1fff      	moveml %sp@+,%d0-%a4
 3ce:	4e75           	rts
 3d0:	302a 0006      	movew %a2@(6),%d0
 3d4:	362a 0004      	movew %a2@(4),%d3
 3d8:	0243 00ff      	andiw #255,%d3
 3dc:	2401           	movel %d1,%d2
 3de:	4842           	swap %d2
 3e0:	206a 0010      	moveal %a2@(16),%a0
 3e4:	2278 0266      	moveal 0x266,%a1
 3e8:	d2fc 0050      	addaw #80,%a1
 3ec:	283c 0000 0149 	movel #329,%d4
 3f2:	7a01           	moveq #1,%d5
 3f4:	d041           	addw %d1,%d0
 3f6:	d702           	addxb %d2,%d3
 3f8:	1e30 3000      	moveb %a0@(0,%d3:w),%d7
 3fc:	ce06           	andb %d6,%d7
 3fe:	1287           	moveb %d7,%a1@
 400:	5449           	addqw #2,%a1
 402:	51cc fff0      	dbf %d4,0x3f4
 406:	2278 0266      	moveal 0x266,%a1
 40a:	7827           	moveq #39,%d4
 40c:	51cd ffe6      	dbf %d5,0x3f4
 410:	3540 0006      	movew %d0,%a2@(6)
 414:	3543 0004      	movew %d3,%a2@(4)
 418:	4e75           	rts
 41a:	362a 0004      	movew %a2@(4),%d3
 41e:	3e2a 0006      	movew %a2@(6),%d7
 422:	343c 1d87      	movew #7559,%d2
 426:	2278 0266      	moveal 0x266,%a1
 42a:	d2fc 0050      	addaw #80,%a1
 42e:	283c 0000 0149 	movel #329,%d4
 434:	7a01           	moveq #1,%d5
 436:	d041           	addw %d1,%d0
 438:	640a           	bccs 0x444
 43a:	d643           	addw %d3,%d3
 43c:	6402           	bccs 0x440
 43e:	b543           	eorw %d2,%d3
 440:	3e03           	movew %d3,%d7
 442:	ce06           	andb %d6,%d7
 444:	1287           	moveb %d7,%a1@
 446:	5449           	addqw #2,%a1
 448:	51cc ffec      	dbf %d4,0x436
 44c:	2278 0266      	moveal 0x266,%a1
 450:	7827           	moveq #39,%d4
 452:	51cd ffe2      	dbf %d5,0x436
 456:	3543 0004      	movew %d3,%a2@(4)
 45a:	3547 0006      	movew %d7,%a2@(6)
 45e:	4e75           	rts
 460:	7f86           	.short 0x7f86
 462:	8e95           	orl %a5@,%d7
 464:	9da4           	subl %d6,%a4@-
 466:	abb2           	.short 0xabb2  ; A-trap (unnamed)
 468:	b9bf           	.short 0xb9bf
 46a:	c5cb           	.short 0xc5cb
 46c:	d1d7           	addal %sp@,%a0
 46e:	dce1           	addaw %a1@-,%fp
 470:	e5e9 edf1      	roxlw %a1@(-4623)
 474:	f4f6           	.short 0xf4f6
 476:	f9fb           	.short 0xf9fb
 478:	fcfd           	.short 0xfcfd
 47a:	fefe           	.short 0xfefe
 47c:	fef3           	.short 0xfef3
 47e:	fcfb           	.short 0xfcfb
 480:	faf8           	.short 0xfaf8
 482:	f5f3           	.short 0xf5f3
 484:	f0ed           	.short 0xf0ed
 486:	eae6           	.short 0xeae6
 488:	e2de           	lsrw %fp@+
 48a:	dad6           	addaw %fp@,%a5
 48c:	d1cd           	addal %a5,%a0
 48e:	c8c3           	muluw %d3,%d4
 490:	beba b5b0      	cmpl %pc@(0xffffba42),%d7
 494:	aca7           	_SetRect
 496:	a39e           	.short 0xa39e  ; A-trap (unnamed)
 498:	9a96           	subl %fp@,%d5
 49a:	928e           	subl %fp,%d1
 49c:	8b88           	.short 0x8b88
 49e:	8482           	orl %d2,%d2
 4a0:	7f7d           	.short 0x7f7d
 4a2:	7b79           	.short 0x7b79
 4a4:	7776           	.short 0x7776
 4a6:	7574           	.short 0x7574
 4a8:	7373           	.short 0x7373
 4aa:	7373           	.short 0x7373
 4ac:	7374           	.short 0x7374
 4ae:	7475           	moveq #117,%d2
 4b0:	7778           	.short 0x7778
 4b2:	797b           	.short 0x797b
 4b4:	7d7e           	.short 0x7d7e
 4b6:	8082           	orl %d2,%d0
 4b8:	8486           	orl %d6,%d2
 4ba:	888a           	.short 0x888a
 4bc:	8c8e           	.short 0x8c8e
 4be:	9092           	subl %a2@,%d0
 4c0:	9496           	subl %fp@,%d2
 4c2:	9799           	subl %d3,%a1@+
 4c4:	9a9b           	subl %a3@+,%d5
 4c6:	9c9d           	subl %a5@+,%d6
 4c8:	9e9f           	subl %sp@+,%d7
 4ca:	9f9f           	subl %d7,%sp@+
 4cc:	9f9f           	subl %d7,%sp@+
 4ce:	9f9e           	subl %d7,%fp@+
 4d0:	9d9d           	subl %d6,%a5@+
 4d2:	9b9a           	subl %d5,%a2@+
 4d4:	9997           	subl %d4,%sp@
 4d6:	9694           	subl %a4@,%d3
 4d8:	9290           	subl %a0@,%d1
 4da:	8d8b           	.short 0x8d8b
 4dc:	8986           	.short 0x8986
 4de:	8481           	orl %d1,%d2
 4e0:	7f7d           	.short 0x7f7d
 4e2:	7a78           	moveq #120,%d5
 4e4:	7573           	.short 0x7573
 4e6:	716e           	.short 0x716e
 4e8:	6c6a           	bges 0x554
 4ea:	6867           	bvcs 0x553
 4ec:	6564           	bcss 0x552
 4ee:	6361           	blss 0x551
 4f0:	6160           	bsrs 0x552
 4f2:	5f5f           	subqw #7,%sp@+
 4f4:	5f5f           	subqw #7,%sp@+
 4f6:	5f5f           	subqw #7,%sp@+
 4f8:	6061           	bras 0x55b
 4fa:	6263           	bhis 0x55f
 4fc:	6465           	bccs 0x563
 4fe:	6768           	beqs 0x568
 500:	6a6c           	bpls 0x56e
 502:	6e70           	bgts 0x574
 504:	7274           	moveq #116,%d1
 506:	7678           	moveq #120,%d3
 508:	7a7c           	moveq #124,%d5
 50a:	7e80           	moveq #-128,%d7
 50c:	8183           	.short 0x8183
 50e:	8586           	.short 0x8586
 510:	8789           	.short 0x8789
 512:	8a8a           	.short 0x8a8a
 514:	8b8b           	.short 0x8b8b
 516:	8b8b           	.short 0x8b8b
 518:	8b8a           	.short 0x8b8a
 51a:	8988           	.short 0x8988
 51c:	8785           	.short 0x8785
 51e:	8381           	.short 0x8381
 520:	7f7c           	.short 0x7f7c
 522:	7a76           	moveq #118,%d5
 524:	7370           	.short 0x7370
 526:	6c68           	bges 0x590
 528:	6460           	bccs 0x58a
 52a:	5b57           	subqw #5,%sp@
 52c:	524e           	addqw #1,%fp
 52e:	4944           	.short 0x4944
 530:	403b           	.short 0x403b
 532:	3631 2d28 2420 	movew %a1@(2420,%d2:l:4),%d3
 538:	1c18           	moveb %a0@+,%d6
 53a:	1411           	moveb %a1@,%d2
 53c:	0e0b           	.short 0x0e0b
 53e:	0906           	btst %d4,%d6
 540:	0403 0101      	subib #1,%d3
 544:	0000 0001      	orib #1,%d0
 548:	0203 0508      	andib #8,%d3
 54c:	0a0d           	.short 0x0a0d
 54e:	1115           	moveb %a5@,%a0@-
 550:	191d           	moveb %a5@+,%a4@-
 552:	2227           	movel %sp@-,%d1
 554:	2d33 393f 454c 	movel %a3@(454c535a)@(61697078,%d3:l),%fp@-
 55a:	535a 6169 7078 
 560:	0060 4b78      	oriw #19320,%a0@-
 564:	0066 0550      	oriw #1360,%fp@-
 568:	006c 1658 0072 	oriw #5720,%a4@(114)
 56e:	8590           	orl %d2,%a0@
 570:	0079 52e0 0080 	oriw #21216,0x8089c0
 576:	89c0 
 578:	0088           	.short 0x0088
 57a:	2e70 0090      	moveal %a0@(ffffffffffffff90,%d0:w),%sp
 57e:	4770           	.short 0x4770
 580:	0098 dbc0 00a1 	oril #-608173919,%a0@+
 586:	f2a0           	.short 0xf2a0
 588:	00ab 93e8 00b5 	oril #-1813512011,%a3@(-14400)
 58e:	c7c0 
 590:	00c0           	.short 0x00c0
 592:	96f0 00cc      	subaw %a0@(ffffffffffffffcc,%d0:w),%a3
 596:	0aa0 00d8 2cb0 	eoril #14167216,%a0@-
 59c:	00e5           	.short 0x00e5
 59e:	0b20           	btst %d5,%a0@-
 5a0:	00f2           	.short 0x00f2
 5a2:	a5c0           	.short 0xa5c0  ; A-trap (unnamed)
 5a4:	0101           	btst %d0,%d1
 5a6:	1380 0110      	moveb %d0,%a1@(0,%d0:w)
 5aa:	5ce0           	sge %a0@-
 5ac:	0120           	btst %d0,%a0@-
 5ae:	8ee0           	divuw %a0@-,%d7
 5b0:	0131 b780      	btst %d0,@(0,%a3:w:8)
 5b4:	0143           	bchg %d0,%d3
 5b6:	e540           	aslw #2,%d0
 5b8:	0157           	bchg %d0,%sp@
 5ba:	27d0           	.short 0x27d0
 5bc:	016b 8f80      	bchg %d0,%a3@(-28800)
 5d8:	ffff           	.short 0xffff
