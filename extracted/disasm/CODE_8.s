; CODE 8: 2812 bytes, header jt_offset=696 jt_count=1
; addresses are relative to the code start (resource offset 4)
  14:	41fa 00e8      	lea %pc@(0xfe),%a0
  18:	43fa ffe6      	lea %pc@(0x0),%a1
  1c:	2288           	movel %a0,%a1@
  1e:	4e75           	rts
  20:	205f           	moveal %sp@+,%a0
  22:	4c9f 0003      	movemw %sp@+,%d0-%d1
  26:	2f08           	movel %a0,%sp@-
  28:	48e7 1f00      	moveml %d3-%d7,%sp@-
  2c:	43fa ffd2      	lea %pc@(0x0),%a1
  30:	2051           	moveal %a1@,%a0
  32:	1340 0012      	moveb %d0,%a1@(18)
  36:	6614           	bnes 0x4c
  38:	4c90 00f0      	movemw %a0@,%d4-%d7
  3c:	9c44           	subw %d4,%d6
  3e:	48c6           	extl %d6
  40:	8dc1           	divsw %d1,%d6
  42:	9e45           	subw %d5,%d7
  44:	48c7           	extl %d7
  46:	8fc1           	divsw %d1,%d7
  48:	5848           	addqw #4,%a0
  4a:	601e           	bras 0x6a
  4c:	4c90 00f0      	movemw %a0@,%d4-%d7
  50:	5048           	addqw #8,%a0
  52:	3347 0010      	movew %d7,%a1@(16)
  56:	3e06           	movew %d6,%d7
  58:	e246           	asrw #1,%d6
  5a:	0246 ff80      	andiw #-128,%d6
  5e:	dc44           	addw %d4,%d6
  60:	e14f           	lslw #8,%d7
  62:	e247           	asrw #1,%d7
  64:	0247 ff80      	andiw #-128,%d7
  68:	de45           	addw %d5,%d7
  6a:	48a9 00f0 0004 	movemw %d4-%d7,%a1@(4)
  70:	2288           	movel %a0,%a1@
  72:	4cdf 00f8      	moveml %sp@+,%d3-%d7
  76:	4e75           	rts
  78:	48e7 1f00      	moveml %d3-%d7,%sp@-
  7c:	43fa ff82      	lea %pc@(0x0),%a1
  80:	4ca9 0003 0004 	movemw %a1@(4),%d0-%d1
  86:	7407           	moveq #7,%d2
  88:	e468           	lsrw %d2,%d0
  8a:	e469           	lsrw %d2,%d1
  8c:	2055           	moveal %a5@,%a0
  8e:	2050           	moveal %a0@,%a0
  90:	c2e8 0006      	muluw %a0@(6),%d1
  94:	3400           	movew %d0,%d2
  96:	0242 0007      	andiw #7,%d2
  9a:	e648           	lsrw #3,%d0
  9c:	48c0           	extl %d0
  9e:	d280           	addl %d0,%d1
  a0:	103c 0080      	moveb #-128,%d0
  a4:	e428           	lsrb %d2,%d0
  a6:	1400           	moveb %d0,%d2
  a8:	2078 0824      	moveal 0x824,%a0
  ac:	d0c1           	addaw %d1,%a0
  ae:	b110           	eorb %d0,%a0@
  b0:	2038 0824      	movel 0x824,%d0
  b4:	0840 000f      	bchg #15,%d0
  b8:	2040           	moveal %d0,%a0
  ba:	d0c1           	addaw %d1,%a0
  bc:	b510           	eorb %d2,%a0@
  be:	4ca9 00f0 0004 	movemw %a1@(4),%d4-%d7
  c4:	4a29 0012      	tstb %a1@(18)
  c8:	6610           	bnes 0xda
  ca:	3004           	movew %d4,%d0
  cc:	3205           	movew %d5,%d1
  ce:	d846           	addw %d6,%d4
  d0:	da47           	addw %d7,%d5
  d2:	48a9 00f0 0004 	movemw %d4-%d7,%a1@(4)
  d8:	601e           	bras 0xf8
  da:	3629 0010      	movew %a1@(16),%d3
  de:	7007           	moveq #7,%d0
  e0:	9e45           	subw %d5,%d7
  e2:	cfc3           	mulsw %d3,%d7
  e4:	e0af           	lsrl %d0,%d7
  e6:	d847           	addw %d7,%d4
  e8:	3e04           	movew %d4,%d7
  ea:	9e46           	subw %d6,%d7
  ec:	cfc3           	mulsw %d3,%d7
  ee:	e0af           	lsrl %d0,%d7
  f0:	da47           	addw %d7,%d5
  f2:	48a9 0030 0004 	movemw %d4-%d5,%a1@(4)
  f8:	4cdf 00f8      	moveml %sp@+,%d3-%d7
  fc:	4e75           	rts
  fe:	4f00           	.short 0x4f00
 100:	9f80           	subxl %d0,%d7
 102:	3a80           	movew %d0,%a5@
 104:	8b00           	sbcd %d0,%d5
 106:	09f9 0010 3b00 	bset %d4,0x103b00
 10c:	8280           	orl %d0,%d1
 10e:	3f80 8000      	movew %d0,%sp@(0,%a0:w)
 112:	f5f4           	.short 0xf5f4
 114:	fff3           	.short 0xfff3
 116:	3c80           	movew %d0,%fp@
 118:	7180           	.short 0x7180
 11a:	3980 7080      	movew %d0,%a4@(ffffffffffffff80,%d7:w)
 11e:	fefa           	.short 0xfefa
 120:	0024 3680      	orib #-128,%a4@-
 124:	6f00 2880      	blew 0x29a6
 128:	6080           	bras 0xaa
 12a:	e428           	lsrb %d2,%d0
 12c:	fff8           	.short 0xfff8
 12e:	1c00           	moveb %d0,%d6
 130:	5c80           	addql #6,%d0
 132:	00fc           	.short 0x00fc
 134:	0020 1c00      	orib #0,%a0@-
 138:	5800           	addqb #4,%d0
 13a:	3500           	movew %d0,%a2@-
 13c:	5800           	addqb #4,%d0
 13e:	00f7           	.short 0x00f7
 140:	ffee           	.short 0xffee
 142:	3500           	movew %d0,%a2@-
 144:	4e80           	.short 0x4e80
 146:	2c80           	movel %d0,%fp@
 148:	4e00           	.short 0x4e00
 14a:	00f7           	.short 0x00f7
 14c:	0015 2f00      	orib #0,%a5@
 150:	4400           	negb %d0
 152:	4d80           	chkw %d0,%d6
 154:	4400           	negb %d0
 156:	5880           	addql #4,%d0
 158:	4400           	negb %d0
 15a:	7180           	.short 0x7180
 15c:	4400           	negb %d0
 15e:	ffef           	.short 0xffef
 160:	fff1           	.short 0xfff1
 162:	6a00 3580      	bplw 0x36e4
 166:	eded           	.short 0xeded
 168:	0010 6280      	orib #-128,%a0@
 16c:	3980 5700      	movew %d0,%a4@(0,%d5:w:8)
 170:	3880           	movew %d0,%a4@
 172:	00f1           	.short 0x00f1
 174:	0010 5080      	orib #-128,%a0@
 178:	3400           	movew %d0,%d2
 17a:	4480           	negl %d0
 17c:	2300           	movel %d0,%a1@-
 17e:	3e80           	movew %d0,%sp@
 180:	1a80           	moveb %d0,%a5@
 182:	3480           	movew %d0,%a2@
 184:	0b80           	bclr %d5,%d0
 186:	1306           	moveb %d6,%a1@-
 188:	000c           	.short 0x000c
 18a:	4400           	negb %d0
 18c:	0580           	bclr %d2,%d0
 18e:	5e00           	addqb #7,%d0
 190:	1d00           	moveb %d0,%fp@-
 192:	7180           	.short 0x7180
 194:	2d00           	movel %d0,%fp@-
 196:	4e56 fffc      	linkw %fp,#-4
 19a:	48e7 0300      	moveml %d6-%d7,%sp@-
 19e:	3f3c 01f4      	movew #500,%sp@-
 1a2:	4ead 01b2      	jsr %a5@(434)  ; -> CODE 4 + 0xd34
 1a6:	2f2d fc6a      	movel %a5@(-918),%sp@-
 1aa:	4ead 025a      	jsr %a5@(602)  ; -> CODE 4 + 0x264
 1ae:	2f2d fc6e      	movel %a5@(-914),%sp@-
 1b2:	4ead 025a      	jsr %a5@(602)  ; -> CODE 4 + 0x264
 1b6:	4206           	clrb %d6
 1b8:	6014           	bras 0x1ce
 1ba:	4886           	extw %d6
 1bc:	2006           	movel %d6,%d0
 1be:	41ed fc56      	lea %a5@(-938),%a0
 1c2:	e540           	aslw #2,%d0
 1c4:	2f30 0000      	movel %a0@(0,%d0:w),%sp@-
 1c8:	4ead 0192      	jsr %a5@(402)  ; -> CODE 4 + 0xe2
 1cc:	5206           	addqb #1,%d6
 1ce:	0c06 0004      	cmpib #4,%d6
 1d2:	6fe6           	bles 0x1ba
 1d4:	2f2d fc52      	movel %a5@(-942),%sp@-
 1d8:	4ead 0192      	jsr %a5@(402)  ; -> CODE 4 + 0xe2
 1dc:	2f2d fc82      	movel %a5@(-894),%sp@-
 1e0:	4ead 0192      	jsr %a5@(402)  ; -> CODE 4 + 0xe2
 1e4:	4247           	clrw %d7
 1e6:	6022           	bras 0x20a
 1e8:	2007           	movel %d7,%d0
 1ea:	41ed fc72      	lea %a5@(-910),%a0
 1ee:	e540           	aslw #2,%d0
 1f0:	2f30 0000      	movel %a0@(0,%d0:w),%sp@-
 1f4:	4ead 019a      	jsr %a5@(410)  ; -> CODE 4 + 0x100
 1f8:	2007           	movel %d7,%d0
 1fa:	41ed fc7a      	lea %a5@(-902),%a0
 1fe:	e540           	aslw #2,%d0
 200:	2f30 0000      	movel %a0@(0,%d0:w),%sp@-
 204:	4ead 019a      	jsr %a5@(410)  ; -> CODE 4 + 0x100
 208:	5247           	addqw #1,%d7
 20a:	0c47 0001      	cmpiw #1,%d7
 20e:	6fd8           	bles 0x1e8
 210:	486d fc36      	pea %a5@(-970)
 214:	4ead 0102      	jsr %a5@(258)  ; -> CODE 1 + 0x772
 218:	4cdf 00c0      	moveml %sp@+,%d6-%d7
 21c:	4e5e           	unlk %fp
 21e:	4e75           	rts
 220:	4e56 fff4      	linkw %fp,#-12
 224:	2f2d ff9e      	movel %a5@(-98),%sp@-
 228:	a873           	_SetPort
 22a:	486e fff8      	pea %fp@(-8)
 22e:	3f3c 0178      	movew #376,%sp@-
 232:	3f3c 00d2      	movew #210,%sp@-
 236:	3f3c 01af      	movew #431,%sp@-
 23a:	3f3c 00db      	movew #219,%sp@-
 23e:	a8a7           	_SetRect
 240:	486e fff8      	pea %fp@(-8)
 244:	486d fc46      	pea %a5@(-954)
 248:	a8a5           	_FillRect
 24a:	102d fdfc      	moveb %a5@(-516),%d0
 24e:	4880           	extw %d0
 250:	41ed fcb6      	lea %a5@(-842),%a0
 254:	c1fc 0024      	mulsw #36,%d0
 258:	2f30 0004      	movel %a0@(4,%d0:w),%sp@-
 25c:	1f3c 000d      	moveb #13,%sp@-
 260:	3f3c 0178      	movew #376,%sp@-
 264:	3f3c 00db      	movew #219,%sp@-
 268:	4ead 023a      	jsr %a5@(570)  ; -> CODE 4 + 0x532
 26c:	206d ff9e      	moveal %a5@(-98),%a0
 270:	2d48 fff4      	movel %a0,%fp@(-12)
 274:	206e fff4      	moveal %fp@(-12),%a0
 278:	4868 0002      	pea %a0@(2)
 27c:	206d ffa2      	moveal %a5@(-94),%a0
 280:	4868 0002      	pea %a0@(2)
 284:	486e fff8      	pea %fp@(-8)
 288:	486e fff8      	pea %fp@(-8)
 28c:	4267           	clrw %sp@-
 28e:	42a7           	clrl %sp@-
 290:	a8ec           	_CopyBits
 292:	4e5e           	unlk %fp
 294:	4e75           	rts
 296:	4e56 ffda      	linkw %fp,#-38
 29a:	48e7 1f18      	moveml %d3-%d7/%a3-%a4,%sp@-
 29e:	206d fc82      	moveal %a5@(-894),%a0
 2a2:	2850           	moveal %a0@,%a4
 2a4:	3014           	movew %a4@,%d0
 2a6:	d06d fe8c      	addw %a5@(-372),%d0
 2aa:	3c00           	movew %d0,%d6
 2ac:	4204           	clrb %d4
 2ae:	4a46           	tstw %d6
 2b0:	6e04           	bgts 0x2b6
 2b2:	4246           	clrw %d6
 2b4:	7801           	moveq #1,%d4
 2b6:	bc6c 0002      	cmpw %a4@(2),%d6
 2ba:	6d06           	blts 0x2c2
 2bc:	3c2c 0002      	movew %a4@(2),%d6
 2c0:	7801           	moveq #1,%d4
 2c2:	1004           	moveb %d4,%d0
 2c4:	673c           	beqs 0x302
 2c6:	4a2d fc8a      	tstb %a5@(-886)
 2ca:	57c1           	seq %d1
 2cc:	c001           	andb %d1,%d0
 2ce:	6732           	beqs 0x302
 2d0:	302d fc88      	movew %a5@(-888),%d0
 2d4:	5240           	addqw #1,%d0
 2d6:	3b40 fc88      	movew %d0,%a5@(-888)
 2da:	0c6d 0004 fc88 	cmpiw #4,%a5@(-888)
 2e0:	6f1e           	bles 0x300
 2e2:	3f3c 0003      	movew #3,%sp@-
 2e6:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
 2ea:	42ad fe68      	clrl %a5@(-408)
 2ee:	4a46           	tstw %d6
 2f0:	6608           	bnes 0x2fa
 2f2:	1b7c 0002 fc8a 	moveb #2,%a5@(-886)
 2f8:	600c           	bras 0x306
 2fa:	1b7c 0001 fc8a 	moveb #1,%a5@(-886)
 300:	6004           	bras 0x306
 302:	426d fc88      	clrw %a5@(-888)
 306:	4a2d fc8a      	tstb %a5@(-886)
 30a:	6702           	beqs 0x30e
 30c:	3c14           	movew %a4@,%d6
 30e:	3b46 fc86      	movew %d6,%a5@(-890)
 312:	2006           	movel %d6,%d0
 314:	e540           	aslw #2,%d0
 316:	47f4 0004      	lea %a4@(4,%d0:w),%a3
 31a:	102b 0002      	moveb %a3@(2),%d0
 31e:	4880           	extw %d0
 320:	3d40 ffdc      	movew %d0,%fp@(-36)
 324:	1013           	moveb %a3@,%d0
 326:	4880           	extw %d0
 328:	d07c 0191      	addw #401,%d0
 32c:	3e00           	movew %d0,%d7
 32e:	102b 0001      	moveb %a3@(1),%d0
 332:	4880           	extw %d0
 334:	d07c 0072      	addw #114,%d0
 338:	3d40 ffe0      	movew %d0,%fp@(-32)
 33c:	4a2d fc8a      	tstb %a5@(-886)
 340:	6750           	beqs 0x392
 342:	102d fc8a      	moveb %a5@(-886),%d0
 346:	4880           	extw %d0
 348:	5040           	addqw #8,%d0
 34a:	3d40 ffdc      	movew %d0,%fp@(-36)
 34e:	48c7           	extl %d7
 350:	4280           	clrl %d0
 352:	2f00           	movel %d0,%sp@-
 354:	4267           	clrw %sp@-
 356:	a861           	_Random
 358:	321f           	movew %sp@+,%d1
 35a:	201f           	movel %sp@+,%d0
 35c:	3001           	movew %d1,%d0
 35e:	c0bc 0000 0003 	andl #3,%d0
 364:	d087           	addl %d7,%d0
 366:	5580           	subql #2,%d0
 368:	3e00           	movew %d0,%d7
 36a:	302e ffe0      	movew %fp@(-32),%d0
 36e:	48c0           	extl %d0
 370:	720c           	moveq #12,%d1
 372:	242d fe64      	movel %a5@(-412),%d2
 376:	e2aa           	lsrl %d1,%d2
 378:	4281           	clrl %d1
 37a:	48e7 e000      	moveml %d0-%d2,%sp@-
 37e:	4267           	clrw %sp@-
 380:	a861           	_Random
 382:	361f           	movew %sp@+,%d3
 384:	4cdf 0007      	moveml %sp@+,%d0-%d2
 388:	3203           	movew %d3,%d1
 38a:	c481           	andl %d1,%d2
 38c:	9082           	subl %d2,%d0
 38e:	3d40 ffe0      	movew %d0,%fp@(-32)
 392:	102d fb83      	moveb %a5@(-1149),%d0
 396:	6704           	beqs 0x39c
 398:	6000 0166      	braw 0x500
 39c:	486e fff6      	pea %fp@(-10)
 3a0:	a874           	_GetPort
 3a2:	102d fb82      	moveb %a5@(-1150),%d0
 3a6:	6714           	beqs 0x3bc
 3a8:	41ed fec6      	lea %a5@(-314),%a0
 3ac:	2b48 ff9e      	movel %a0,%a5@(-98)
 3b0:	41ed ff32      	lea %a5@(-206),%a0
 3b4:	2b48 ffa2      	movel %a0,%a5@(-94)
 3b8:	4245           	clrw %d5
 3ba:	6012           	bras 0x3ce
 3bc:	41ed ff32      	lea %a5@(-206),%a0
 3c0:	2b48 ff9e      	movel %a0,%a5@(-98)
 3c4:	41ed fec6      	lea %a5@(-314),%a0
 3c8:	2b48 ffa2      	movel %a0,%a5@(-94)
 3cc:	7a01           	moveq #1,%d5
 3ce:	2f2d ff9e      	movel %a5@(-98),%sp@-
 3d2:	a873           	_SetPort
 3d4:	2005           	movel %d5,%d0
 3d6:	41ed fc7a      	lea %a5@(-902),%a0
 3da:	e540           	aslw #2,%d0
 3dc:	2f30 0000      	movel %a0@(0,%d0:w),%sp@-
 3e0:	4ead 01aa      	jsr %a5@(426)  ; -> CODE 4 + 0x810
 3e4:	2005           	movel %d5,%d0
 3e6:	41ed fc72      	lea %a5@(-910),%a0
 3ea:	e540           	aslw #2,%d0
 3ec:	2f30 0000      	movel %a0@(0,%d0:w),%sp@-
 3f0:	4ead 01aa      	jsr %a5@(426)  ; -> CODE 4 + 0x810
 3f4:	286d ff9e      	moveal %a5@(-98),%a4
 3f8:	3f3c 0039      	movew #57,%sp@-
 3fc:	3f3c 013f      	movew #319,%sp@-
 400:	41ee ffe4      	lea %fp@(-28),%a0
 404:	2f08           	movel %a0,%sp@-
 406:	42a7           	clrl %sp@-
 408:	2f2d fc6a      	movel %a5@(-918),%sp@-
 40c:	3f2e 000c      	movew %fp@(12),%sp@-
 410:	4ead 0242      	jsr %a5@(578)  ; -> CODE 4 + 0x206
 414:	205f           	moveal %sp@+,%a0
 416:	2f10           	movel %a0@,%sp@-
 418:	486c 0002      	pea %a4@(2)
 41c:	4ead 026a      	jsr %a5@(618)  ; -> CODE 4 + 0x6de
 420:	3f3c 0061      	movew #97,%sp@-
 424:	3f3c 015f      	movew #351,%sp@-
 428:	41ee ffe4      	lea %fp@(-28),%a0
 42c:	2f08           	movel %a0,%sp@-
 42e:	42a7           	clrl %sp@-
 430:	2f2d fc6e      	movel %a5@(-914),%sp@-
 434:	3f2e 000a      	movew %fp@(10),%sp@-
 438:	4ead 0242      	jsr %a5@(578)  ; -> CODE 4 + 0x206
 43c:	205f           	moveal %sp@+,%a0
 43e:	2f10           	movel %a0@,%sp@-
 440:	486c 0002      	pea %a4@(2)
 444:	4ead 026a      	jsr %a5@(618)  ; -> CODE 4 + 0x6de
 448:	47ed fe60      	lea %a5@(-416),%a3
 44c:	3f2e ffe0      	movew %fp@(-32),%sp@-
 450:	3f07           	movew %d7,%sp@-
 452:	2005           	movel %d5,%d0
 454:	e540           	aslw #2,%d0
 456:	2f33 0038      	movel %a3@(38,%d0:w),%sp@-
 45a:	42a7           	clrl %sp@-
 45c:	2f2d feba      	movel %a5@(-326),%sp@-
 460:	3f2e ffdc      	movew %fp@(-36),%sp@-
 464:	4ead 0242      	jsr %a5@(578)  ; -> CODE 4 + 0x206
 468:	205f           	moveal %sp@+,%a0
 46a:	2f10           	movel %a0@,%sp@-
 46c:	486c 0002      	pea %a4@(2)
 470:	4ead 0272      	jsr %a5@(626)  ; -> CODE 4 + 0x56e
 474:	202b 0004      	movel %a3@(4),%d0
 478:	ee88           	lsrl #7,%d0
 47a:	3e00           	movew %d0,%d7
 47c:	2007           	movel %d7,%d0
 47e:	c1fc 0003      	mulsw #3,%d0
 482:	3e00           	movew %d0,%d7
 484:	4280           	clrl %d0
 486:	3007           	movew %d7,%d0
 488:	e688           	lsrl #3,%d0
 48a:	223c 0000 01ae 	movel #430,%d1
 490:	9280           	subl %d0,%d1
 492:	3e01           	movew %d1,%d7
 494:	3f3c 00eb      	movew #235,%sp@-
 498:	3f07           	movew %d7,%sp@-
 49a:	2005           	movel %d5,%d0
 49c:	41ed fc7a      	lea %a5@(-902),%a0
 4a0:	e540           	aslw #2,%d0
 4a2:	2f30 0000      	movel %a0@(0,%d0:w),%sp@-
 4a6:	42a7           	clrl %sp@-
 4a8:	2f2d feba      	movel %a5@(-326),%sp@-
 4ac:	3f3c 000b      	movew #11,%sp@-
 4b0:	4ead 0242      	jsr %a5@(578)  ; -> CODE 4 + 0x206
 4b4:	205f           	moveal %sp@+,%a0
 4b6:	2f10           	movel %a0@,%sp@-
 4b8:	486c 0002      	pea %a4@(2)
 4bc:	4ead 026a      	jsr %a5@(618)  ; -> CODE 4 + 0x6de
 4c0:	3f3c 00a5      	movew #165,%sp@-
 4c4:	302e 0008      	movew %fp@(8),%d0
 4c8:	d07c 0190      	addw #400,%d0
 4cc:	3f00           	movew %d0,%sp@-
 4ce:	2005           	movel %d5,%d0
 4d0:	41ed fc72      	lea %a5@(-910),%a0
 4d4:	e540           	aslw #2,%d0
 4d6:	2f30 0000      	movel %a0@(0,%d0:w),%sp@-
 4da:	42a7           	clrl %sp@-
 4dc:	2f2d fc6a      	movel %a5@(-918),%sp@-
 4e0:	3f3c 0014      	movew #20,%sp@-
 4e4:	4ead 0242      	jsr %a5@(578)  ; -> CODE 4 + 0x206
 4e8:	205f           	moveal %sp@+,%a0
 4ea:	2f10           	movel %a0@,%sp@-
 4ec:	486c 0002      	pea %a4@(2)
 4f0:	4ead 026a      	jsr %a5@(618)  ; -> CODE 4 + 0x6de
 4f4:	1b7c 0001 fb83 	moveb #1,%a5@(-1149)
 4fa:	2f2e fff6      	movel %fp@(-10),%sp@-
 4fe:	a873           	_SetPort
 500:	4cdf 18f8      	moveml %sp@+,%d3-%d7/%a3-%a4
 504:	4e5e           	unlk %fp
 506:	205f           	moveal %sp@+,%a0
 508:	5c4f           	addqw #6,%sp
 50a:	4ed0           	jmp %a0@
 50c:	4e56 ffee      	linkw %fp,#-18
 510:	48e7 0f08      	moveml %d4-%d7/%a4,%sp@-
 514:	286e 0008      	moveal %fp@(8),%a4
 518:	206d fc82      	moveal %a5@(-894),%a0
 51c:	2050           	moveal %a0@,%a0
 51e:	302c ffe4      	movew %a4@(-28),%d0
 522:	c1fc 0006      	mulsw #6,%d0
 526:	d050           	addw %a0@,%d0
 528:	3e00           	movew %d0,%d7
 52a:	302d fc86      	movew %a5@(-890),%d0
 52e:	9047           	subw %d7,%d0
 530:	3a00           	movew %d0,%d5
 532:	4a45           	tstw %d5
 534:	6c06           	bges 0x53c
 536:	2005           	movel %d5,%d0
 538:	4440           	negw %d0
 53a:	3a00           	movew %d0,%d5
 53c:	0c45 0008      	cmpiw #8,%d5
 540:	6f02           	bles 0x544
 542:	7a08           	moveq #8,%d5
 544:	4a6c ffe4      	tstw %a4@(-28)
 548:	6602           	bnes 0x54c
 54a:	da45           	addw %d5,%d5
 54c:	2c3c 0000 0180 	movel #384,%d6
 552:	4267           	clrw %sp@-
 554:	a974           	_Button
 556:	101f           	moveb %sp@+,%d0
 558:	6702           	beqs 0x55c
 55a:	7ce0           	moveq #-32,%d6
 55c:	4a2d fc8a      	tstb %a5@(-886)
 560:	670a           	beqs 0x56c
 562:	2b7c ffff ff40 	movel #-192,%a5@(-416)
 568:	fe60 
 56a:	6024           	bras 0x590
 56c:	4280           	clrl %d0
 56e:	2205           	movel %d5,%d1
 570:	c3fc 0090      	mulsw #144,%d1
 574:	3001           	movew %d1,%d0
 576:	e488           	lsrl #2,%d0
 578:	720d           	moveq #13,%d1
 57a:	242d fe64      	movel %a5@(-412),%d2
 57e:	e2aa           	lsrl %d1,%d2
 580:	2f00           	movel %d0,%sp@-
 582:	2f02           	movel %d2,%sp@-
 584:	4ead 012a      	jsr %a5@(298)  ; -> CODE 1 + 0x470
 588:	2006           	movel %d6,%d0
 58a:	909f           	subl %sp@+,%d0
 58c:	2b40 fe60      	movel %d0,%a5@(-416)
 590:	3e2c ffe0      	movew %a4@(-32),%d7
 594:	4a47           	tstw %d7
 596:	6c06           	bges 0x59e
 598:	2007           	movel %d7,%d0
 59a:	4440           	negw %d0
 59c:	3e00           	movew %d0,%d7
 59e:	206d fc82      	moveal %a5@(-894),%a0
 5a2:	2050           	moveal %a0@,%a0
 5a4:	2007           	movel %d7,%d0
 5a6:	e540           	aslw #2,%d0
 5a8:	1230 0007      	moveb %a0@(7,%d0:w),%d1
 5ac:	4881           	extw %d1
 5ae:	48c1           	extl %d1
 5b0:	2801           	movel %d1,%d4
 5b2:	4a6c ffe0      	tstw %a4@(-32)
 5b6:	6c06           	bges 0x5be
 5b8:	2004           	movel %d4,%d0
 5ba:	4480           	negl %d0
 5bc:	2800           	movel %d0,%d4
 5be:	206d fc82      	moveal %a5@(-894),%a0
 5c2:	2050           	moveal %a0@,%a0
 5c4:	3010           	movew %a0@,%d0
 5c6:	906d fc86      	subw %a5@(-890),%d0
 5ca:	3d40 ffee      	movew %d0,%fp@(-18)
 5ce:	4286           	clrl %d6
 5d0:	0c6e 0002 ffee 	cmpiw #2,%fp@(-18)
 5d6:	6f06           	bles 0x5de
 5d8:	2c3c 0001 0000 	movel #65536,%d6
 5de:	0c6e fffe ffee 	cmpiw #-2,%fp@(-18)
 5e4:	6c06           	bges 0x5ec
 5e6:	2c3c ffff 0000 	movel #-65536,%d6
 5ec:	0c6e ffff ffee 	cmpiw #-1,%fp@(-18)
 5f2:	660c           	bnes 0x600
 5f4:	203c 0001 0000 	movel #65536,%d0
 5fa:	e288           	lsrl #1,%d0
 5fc:	4480           	negl %d0
 5fe:	2c00           	movel %d0,%d6
 600:	0c6e 0001 ffee 	cmpiw #1,%fp@(-18)
 606:	660a           	bnes 0x612
 608:	203c 0001 0000 	movel #65536,%d0
 60e:	e288           	lsrl #1,%d0
 610:	2c00           	movel %d0,%d6
 612:	7003           	moveq #3,%d0
 614:	c1ec ffe4      	mulsw %a4@(-28),%d0
 618:	3e00           	movew %d0,%d7
 61a:	48c7           	extl %d7
 61c:	2f2d fe64      	movel %a5@(-412),%sp@-
 620:	2f07           	movel %d7,%sp@-
 622:	4ead 012a      	jsr %a5@(298)  ; -> CODE 1 + 0x470
 626:	2d5f fffc      	movel %sp@+,%fp@(-4)
 62a:	4a6c ffe4      	tstw %a4@(-28)
 62e:	6604           	bnes 0x634
 630:	7e03           	moveq #3,%d7
 632:	6002           	bras 0x636
 634:	7e02           	moveq #2,%d7
 636:	202d fe64      	movel %a5@(-412),%d0
 63a:	eea8           	lsrl %d7,%d0
 63c:	2f04           	movel %d4,%sp@-
 63e:	2f00           	movel %d0,%sp@-
 640:	4ead 012a      	jsr %a5@(298)  ; -> CODE 1 + 0x470
 644:	281f           	movel %sp@+,%d4
 646:	102d fc8b      	moveb %a5@(-885),%d0
 64a:	670a           	beqs 0x656
 64c:	2006           	movel %d6,%d0
 64e:	e388           	lsll #1,%d0
 650:	2b40 fe80      	movel %d0,%a5@(-384)
 654:	600e           	bras 0x664
 656:	2006           	movel %d6,%d0
 658:	d084           	addl %d4,%d0
 65a:	222e fffc      	movel %fp@(-4),%d1
 65e:	d280           	addl %d0,%d1
 660:	2b41 fe80      	movel %d1,%a5@(-384)
 664:	4cdf 10f0      	moveml %sp@+,%d4-%d7/%a4
 668:	4e5e           	unlk %fp
 66a:	2e9f           	movel %sp@+,%sp@
 66c:	4e75           	rts
 66e:	4e56 fffc      	linkw %fp,#-4
 672:	48e7 0318      	moveml %d6-%d7/%a3-%a4,%sp@-
 676:	286e 0008      	moveal %fp@(8),%a4
 67a:	206d fc52      	moveal %a5@(-942),%a0
 67e:	2050           	moveal %a0@,%a0
 680:	302c fff2      	movew %a4@(-14),%d0
 684:	e340           	aslw #1,%d0
 686:	47f0 0000      	lea %a0@(0,%d0:w),%a3
 68a:	1953 fff5      	moveb %a3@,%a4@(-11)
 68e:	102b 0001      	moveb %a3@(1),%d0
 692:	4880           	extw %d0
 694:	3940 ffec      	movew %d0,%a4@(-20)
 698:	4247           	clrw %d7
 69a:	426c fff6      	clrw %a4@(-10)
 69e:	426c ffee      	clrw %a4@(-18)
 6a2:	397c 0014 fff0 	movew #20,%a4@(-16)
 6a8:	102c fff5      	moveb %a4@(-11),%d0
 6ac:	4880           	extw %d0
 6ae:	6712           	beqs 0x6c2
 6b0:	5340           	subqw #1,%d0
 6b2:	6724           	beqs 0x6d8
 6b4:	5340           	subqw #1,%d0
 6b6:	6718           	beqs 0x6d0
 6b8:	5340           	subqw #1,%d0
 6ba:	672e           	beqs 0x6ea
 6bc:	5340           	subqw #1,%d0
 6be:	672a           	beqs 0x6ea
 6c0:	603c           	bras 0x6fe
 6c2:	397c 0007 ffea 	movew #7,%a4@(-22)
 6c8:	1b7c 0001 fc8b 	moveb #1,%a5@(-885)
 6ce:	602e           	bras 0x6fe
 6d0:	397c 0007 ffea 	movew #7,%a4@(-22)
 6d6:	6026           	bras 0x6fe
 6d8:	426c ffee      	clrw %a4@(-18)
 6dc:	397c 0003 fff0 	movew #3,%a4@(-16)
 6e2:	397c 0003 ffea 	movew #3,%a4@(-22)
 6e8:	6014           	bras 0x6fe
 6ea:	397c 0005 ffee 	movew #5,%a4@(-18)
 6f0:	397c 0008 fff0 	movew #8,%a4@(-16)
 6f6:	397c 0009 ffea 	movew #9,%a4@(-22)
 6fc:	7e01           	moveq #1,%d7
 6fe:	302c ffea      	movew %a4@(-22),%d0
 702:	5240           	addqw #1,%d0
 704:	322c ffec      	movew %a4@(-20),%d1
 708:	5341           	subqw #1,%d1
 70a:	342c fff0      	movew %a4@(-16),%d2
 70e:	946c ffee      	subw %a4@(-18),%d2
 712:	5242           	addqw #1,%d2
 714:	c3c2           	mulsw %d2,%d1
 716:	d240           	addw %d0,%d1
 718:	3c01           	movew %d1,%d6
 71a:	3f06           	movew %d6,%sp@-
 71c:	3f07           	movew %d7,%sp@-
 71e:	4eba f900      	jsr %pc@(0x20)
 722:	4a2d fc8a      	tstb %a5@(-886)
 726:	662e           	bnes 0x756
 728:	0c47 0001      	cmpiw #1,%d7
 72c:	660e           	bnes 0x73c
 72e:	3f3c 0001      	movew #1,%sp@-
 732:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
 736:	1b7c 0001 fc8c 	moveb #1,%a5@(-884)
 73c:	102d fc8c      	moveb %a5@(-884),%d0
 740:	6714           	beqs 0x756
 742:	4a47           	tstw %d7
 744:	57c1           	seq %d1
 746:	c001           	andb %d1,%d0
 748:	670c           	beqs 0x756
 74a:	3f3c 0002      	movew #2,%sp@-
 74e:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
 752:	422d fc8c      	clrb %a5@(-884)
 756:	4cdf 18c0      	moveml %sp@+,%d6-%d7/%a3-%a4
 75a:	4e5e           	unlk %fp
 75c:	2e9f           	movel %sp@+,%sp@
 75e:	4e75           	rts
 760:	4e56 fffe      	linkw %fp,#-2
 764:	48e7 0108      	moveml %d7/%a4,%sp@-
 768:	286e 0008      	moveal %fp@(8),%a4
 76c:	422d fc8c      	clrb %a5@(-884)
 770:	486d fe60      	pea %a5@(-416)
 774:	3f3c 01f4      	movew #500,%sp@-
 778:	4ead 01ea      	jsr %a5@(490)  ; -> CODE 4 + 0x2aa
 77c:	4247           	clrw %d7
 77e:	6032           	bras 0x7b2
 780:	2007           	movel %d7,%d0
 782:	41ed fe98      	lea %a5@(-360),%a0
 786:	e540           	aslw #2,%d0
 788:	2070 0000      	moveal %a0@(0,%d0:w),%a0
 78c:	10bc ffff      	moveb #-1,%a0@
 790:	2007           	movel %d7,%d0
 792:	41ed fc72      	lea %a5@(-910),%a0
 796:	e540           	aslw #2,%d0
 798:	2070 0000      	moveal %a0@(0,%d0:w),%a0
 79c:	10bc ffff      	moveb #-1,%a0@
 7a0:	2007           	movel %d7,%d0
 7a2:	41ed fc7a      	lea %a5@(-902),%a0
 7a6:	e540           	aslw #2,%d0
 7a8:	2070 0000      	moveal %a0@(0,%d0:w),%a0
 7ac:	10bc ffff      	moveb #-1,%a0@
 7b0:	5247           	addqw #1,%d7
 7b2:	0c47 0001      	cmpiw #1,%d7
 7b6:	6fc8           	bles 0x780
 7b8:	426c fff2      	clrw %a4@(-14)
 7bc:	426c fff6      	clrw %a4@(-10)
 7c0:	197c 0001 fff5 	moveb #1,%a4@(-11)
 7c6:	426c ffe6      	clrw %a4@(-26)
 7ca:	426c ffe8      	clrw %a4@(-24)
 7ce:	426d fc88      	clrw %a5@(-888)
 7d2:	422d fc8a      	clrb %a5@(-886)
 7d6:	426c ffe4      	clrw %a4@(-28)
 7da:	422d fc8b      	clrb %a5@(-885)
 7de:	4eba f834      	jsr %pc@(0x14)
 7e2:	2f2e 0008      	movel %fp@(8),%sp@-
 7e6:	4eba fe86      	jsr %pc@(0x66e)
 7ea:	4eba f88c      	jsr %pc@(0x78)
 7ee:	4eba fa30      	jsr %pc@(0x220)
 7f2:	4cdf 1080      	moveml %sp@+,%d7/%a4
 7f6:	4e5e           	unlk %fp
 7f8:	2e9f           	movel %sp@+,%sp@
 7fa:	4e75           	rts
 7fc:	4e56 0000      	linkw %fp,#0
 800:	206e 0008      	moveal %fp@(8),%a0
 804:	5268 fff2      	addqw #1,%a0@(-14)
 808:	2f2e 0008      	movel %fp@(8),%sp@-
 80c:	4eba fe60      	jsr %pc@(0x66e)
 810:	4e5e           	unlk %fp
 812:	2e9f           	movel %sp@+,%sp@
 814:	4e75           	rts
 816:	4e56 0000      	linkw %fp,#0
 81a:	48e7 0018      	moveml %a3-%a4,%sp@-
 81e:	286e 0008      	moveal %fp@(8),%a4
 822:	302c fff6      	movew %a4@(-10),%d0
 826:	b06c fff0      	cmpw %a4@(-16),%d0
 82a:	57c0           	seq %d0
 82c:	6616           	bnes 0x844
 82e:	4a6c ffec      	tstw %a4@(-20)
 832:	5ec1           	sgt %d1
 834:	c001           	andb %d1,%d0
 836:	670c           	beqs 0x844
 838:	396c ffee fff6 	movew %a4@(-18),%a4@(-10)
 83e:	536c ffec      	subqw #1,%a4@(-20)
 842:	6004           	bras 0x848
 844:	526c fff6      	addqw #1,%a4@(-10)
 848:	302c fff6      	movew %a4@(-10),%d0
 84c:	b06c ffee      	cmpw %a4@(-18),%d0
 850:	57c0           	seq %d0
 852:	6614           	bnes 0x868
 854:	4a6c ffec      	tstw %a4@(-20)
 858:	57c1           	seq %d1
 85a:	c001           	andb %d1,%d0
 85c:	670a           	beqs 0x868
 85e:	302c fff0      	movew %a4@(-16),%d0
 862:	5240           	addqw #1,%d0
 864:	3940 fff6      	movew %d0,%a4@(-10)
 868:	302c fff6      	movew %a4@(-10),%d0
 86c:	b06c ffea      	cmpw %a4@(-22),%d0
 870:	6f18           	bles 0x88a
 872:	4a2c fff5      	tstb %a4@(-11)
 876:	670a           	beqs 0x882
 878:	2f2e 0008      	movel %fp@(8),%sp@-
 87c:	4eba ff7e      	jsr %pc@(0x7fc)
 880:	6008           	bras 0x88a
 882:	1b7c 0001 fc8d 	moveb #1,%a5@(-883)
 888:	6046           	bras 0x8d0
 88a:	102c fff5      	moveb %a4@(-11),%d0
 88e:	4880           	extw %d0
 890:	41ed fc56      	lea %a5@(-938),%a0
 894:	e540           	aslw #2,%d0
 896:	2070 0000      	moveal %a0@(0,%d0:w),%a0
 89a:	2050           	moveal %a0@,%a0
 89c:	302c fff6      	movew %a4@(-10),%d0
 8a0:	e540           	aslw #2,%d0
 8a2:	47f0 0000      	lea %a0@(0,%d0:w),%a3
 8a6:	1013           	moveb %a3@,%d0
 8a8:	4880           	extw %d0
 8aa:	3940 ffe6      	movew %d0,%a4@(-26)
 8ae:	102b 0001      	moveb %a3@(1),%d0
 8b2:	4880           	extw %d0
 8b4:	3940 ffe8      	movew %d0,%a4@(-24)
 8b8:	102b 0003      	moveb %a3@(3),%d0
 8bc:	4880           	extw %d0
 8be:	3940 ffe2      	movew %d0,%a4@(-30)
 8c2:	102b 0002      	moveb %a3@(2),%d0
 8c6:	4880           	extw %d0
 8c8:	3940 ffe4      	movew %d0,%a4@(-28)
 8cc:	4eba f7aa      	jsr %pc@(0x78)
 8d0:	4cdf 1800      	moveml %sp@+,%a3-%a4
 8d4:	4e5e           	unlk %fp
 8d6:	2e9f           	movel %sp@+,%sp@
 8d8:	4e75           	rts
 8da:	4e56 fff0      	linkw %fp,#-16
 8de:	48e7 0718      	moveml %d5-%d7/%a3-%a4,%sp@-
 8e2:	266e 0008      	moveal %fp@(8),%a3
 8e6:	42a7           	clrl %sp@-
 8e8:	a975           	_TickCount
 8ea:	275f fff8      	movel %sp@+,%a3@(-8)
 8ee:	202b fff8      	movel %a3@(-8),%d0
 8f2:	b0ad feae      	cmpl %a5@(-338),%d0
 8f6:	6c04           	bges 0x8fc
 8f8:	6000 0128      	braw 0xa22
 8fc:	486e fff6      	pea %fp@(-10)
 900:	a972           	_GetMouse
 902:	302e fff8      	movew %fp@(-8),%d0
 906:	907c 0100      	subw #256,%d0
 90a:	3740 ffe0      	movew %d0,%a3@(-32)
 90e:	3f2b ffe6      	movew %a3@(-26),%sp@-
 912:	3f2b ffe8      	movew %a3@(-24),%sp@-
 916:	302b ffe0      	movew %a3@(-32),%d0
 91a:	e340           	aslw #1,%d0
 91c:	3f00           	movew %d0,%sp@-
 91e:	4eba f976      	jsr %pc@(0x296)
 922:	42a7           	clrl %sp@-
 924:	a975           	_TickCount
 926:	275f fff8      	movel %sp@+,%a3@(-8)
 92a:	4207           	clrb %d7
 92c:	202b fffc      	movel %a3@(-4),%d0
 930:	b0ab fff8      	cmpl %a3@(-8),%d0
 934:	6c60           	bges 0x996
 936:	102d fdfc      	moveb %a5@(-516),%d0
 93a:	4880           	extw %d0
 93c:	41ed fcb6      	lea %a5@(-842),%a0
 940:	c1fc 0024      	mulsw #36,%d0
 944:	49f0 0004      	lea %a0@(4,%d0:w),%a4
 948:	102c 0003      	moveb %a4@(3),%d0
 94c:	4880           	extw %d0
 94e:	5240           	addqw #1,%d0
 950:	1940 0003      	moveb %d0,%a4@(3)
 954:	7e01           	moveq #1,%d7
 956:	0c2c 0009 0003 	cmpib #9,%a4@(3)
 95c:	6f32           	bles 0x990
 95e:	422c 0003      	clrb %a4@(3)
 962:	102c 0002      	moveb %a4@(2),%d0
 966:	4880           	extw %d0
 968:	5240           	addqw #1,%d0
 96a:	1940 0002      	moveb %d0,%a4@(2)
 96e:	0c2c 003b 0002 	cmpib #59,%a4@(2)
 974:	6f1a           	bles 0x990
 976:	102c 0002      	moveb %a4@(2),%d0
 97a:	4880           	extw %d0
 97c:	907c 003c      	subw #60,%d0
 980:	1940 0002      	moveb %d0,%a4@(2)
 984:	102c 0001      	moveb %a4@(1),%d0
 988:	4880           	extw %d0
 98a:	5240           	addqw #1,%d0
 98c:	1940 0001      	moveb %d0,%a4@(1)
 990:	5cab fffc      	addql #6,%a3@(-4)
 994:	6096           	bras 0x92c
 996:	4a2d fc8a      	tstb %a5@(-886)
 99a:	6716           	beqs 0x9b2
 99c:	102d fdfc      	moveb %a5@(-516),%d0
 9a0:	4880           	extw %d0
 9a2:	41ed fcb6      	lea %a5@(-842),%a0
 9a6:	c1fc 0024      	mulsw #36,%d0
 9aa:	21bc 0063 3b00 	movel #6503168,%a0@(4,%d0:w)
 9b0:	0004 
 9b2:	1007           	moveb %d7,%d0
 9b4:	6704           	beqs 0x9ba
 9b6:	4eba f868      	jsr %pc@(0x220)
 9ba:	2f2e 0008      	movel %fp@(8),%sp@-
 9be:	4eba fb4c      	jsr %pc@(0x50c)
 9c2:	202d feae      	movel %a5@(-338),%d0
 9c6:	b0ab fff8      	cmpl %a3@(-8),%d0
 9ca:	6c40           	bges 0xa0c
 9cc:	49ed fe60      	lea %a5@(-416),%a4
 9d0:	2d4c fff0      	movel %a4,%fp@(-16)
 9d4:	52ad feae      	addql #1,%a5@(-338)
 9d8:	426e fffa      	clrw %fp@(-6)
 9dc:	206e fff0      	moveal %fp@(-16),%a0
 9e0:	3c28 0010      	movew %a0@(16),%d6
 9e4:	206e fff0      	moveal %fp@(-16),%a0
 9e8:	3a28 002c      	movew %a0@(44),%d5
 9ec:	2f0c           	movel %a4,%sp@-
 9ee:	486e fffa      	pea %fp@(-6)
 9f2:	4ead 0262      	jsr %a5@(610)  ; -> CODE 4 + 0x886
 9f6:	206e fff0      	moveal %fp@(-16),%a0
 9fa:	bc68 0010      	cmpw %a0@(16),%d6
 9fe:	670a           	beqs 0xa0a
 a00:	2f2e 0008      	movel %fp@(8),%sp@-
 a04:	4eba fe10      	jsr %pc@(0x816)
 a08:	6002           	bras 0xa0c
 a0a:	60b6           	bras 0x9c2
 a0c:	202b fff8      	movel %a3@(-8),%d0
 a10:	5280           	addql #1,%d0
 a12:	2b40 feae      	movel %d0,%a5@(-338)
 a16:	4aad fe64      	tstl %a5@(-412)
 a1a:	6606           	bnes 0xa22
 a1c:	1b7c 0001 fc8d 	moveb #1,%a5@(-883)
 a22:	4cdf 18e0      	moveml %sp@+,%d5-%d7/%a3-%a4
 a26:	4e5e           	unlk %fp
 a28:	2e9f           	movel %sp@+,%sp@
 a2a:	4e75           	rts
 a2c:	4e56 ffe0      	linkw %fp,#-32
 a30:	4ead 02ea      	jsr %a5@(746)  ; -> CODE 10 + 0x40
 a34:	2f0e           	movel %fp,%sp@-
 a36:	4eba fd28      	jsr %pc@(0x760)
 a3a:	4ead 024a      	jsr %a5@(586)  ; -> CODE 4 + 0xfc6
 a3e:	4ead 02ea      	jsr %a5@(746)  ; -> CODE 10 + 0x40
 a42:	3f3c 0012      	movew #18,%sp@-
 a46:	3f3c 0001      	movew #1,%sp@-
 a4a:	4ead 02fa      	jsr %a5@(762)  ; -> CODE 10 + 0x0
 a4e:	42a7           	clrl %sp@-
 a50:	a975           	_TickCount
 a52:	2b5f feae      	movel %sp@+,%a5@(-338)
 a56:	2d6d feae fff8 	movel %a5@(-338),%fp@(-8)
 a5c:	202d feae      	movel %a5@(-338),%d0
 a60:	5480           	addql #2,%d0
 a62:	2d40 fffc      	movel %d0,%fp@(-4)
 a66:	3f3c 0002      	movew #2,%sp@-
 a6a:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
 a6e:	4267           	clrw %sp@-
 a70:	3f3c ffff      	movew #-1,%sp@-
 a74:	486d ffec      	pea %a5@(-20)
 a78:	4ead 00b2      	jsr %a5@(178)  ; -> CODE 1 + 0x32e
 a7c:	101f           	moveb %sp@+,%d0
 a7e:	6728           	beqs 0xaa8
 a80:	4280           	clrl %d0
 a82:	302d fffa      	movew %a5@(-6),%d0
 a86:	c0bc 0000 0100 	andl #256,%d0
 a8c:	4a80           	tstl %d0
 a8e:	6718           	beqs 0xaa8
 a90:	203c 0000 00ff 	movel #255,%d0
 a96:	c0ad ffee      	andl %a5@(-18),%d0
 a9a:	0c80 0000 002e 	cmpil #46,%d0
 aa0:	6606           	bnes 0xaa8
 aa2:	1b7c 0001 fe03 	moveb #1,%a5@(-509)
 aa8:	1b6d fe03 fc8d 	moveb %a5@(-509),%a5@(-883)
 aae:	2f0e           	movel %fp,%sp@-
 ab0:	4eba fe28      	jsr %pc@(0x8da)
 ab4:	102d fc8d      	moveb %a5@(-883),%d0
 ab8:	67b4           	beqs 0xa6e
 aba:	4e5e           	unlk %fp
 abc:	4e75           	rts
 abe:	4e56 0000      	linkw %fp,#0
 ac2:	422d fe03      	clrb %a5@(-509)
 ac6:	487a 0024      	pea %pc@(0xaec)
 aca:	4ead 0032      	jsr %a5@(50)  ; -> CODE 1 + 0x81c
 ace:	4ead 01f2      	jsr %a5@(498)  ; -> CODE 4 + 0xe48
 ad2:	4eba ff58      	jsr %pc@(0xa2c)
 ad6:	4ead 0182      	jsr %a5@(386)  ; -> CODE 3 + 0x18
 ada:	4ead 01a2      	jsr %a5@(418)  ; -> CODE 4 + 0x956
 ade:	102d fe03      	moveb %a5@(-509),%d0
 ae2:	67e2           	beqs 0xac6
 ae4:	4eba f6b0      	jsr %pc@(0x196)
 ae8:	4e5e           	unlk %fp
 aea:	4e75           	rts
 aec:	0b42           	bchg %d5,%d2
 aee:	6f62           	bles 0xb52
 af0:	536c 6564      	subqw #1,%a4@(25956)
 af4:	Address 0xaf8 is out of bounds.
