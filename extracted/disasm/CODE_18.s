; CODE 18: 1840 bytes, header jt_offset=832 jt_count=2
; addresses are relative to the code start (resource offset 4)
   0:	4e56 fff2      	linkw %fp,#-14
   4:	48e7 0f18      	moveml %d4-%d7/%a3-%a4,%sp@-
   8:	3f3c 0064      	movew #100,%sp@-
   c:	1f3c 0001      	moveb #1,%sp@-
  10:	487a 01d8      	pea %pc@(0x1ea)
  14:	4ead 027a      	jsr %a5@(634)  ; -> CODE 5 + 0x1a6
  18:	487a 01c4      	pea %pc@(0x1de)
  1c:	4ead 0032      	jsr %a5@(50)  ; -> CODE 1 + 0x81c
  20:	3f3c 0064      	movew #100,%sp@-
  24:	3f3c 0064      	movew #100,%sp@-
  28:	4267           	clrw %sp@-
  2a:	4ead 01ca      	jsr %a5@(458)  ; -> CODE 4 + 0xdec
  2e:	42a7           	clrl %sp@-
  30:	2f3c 0000 01f2 	movel #498,%sp@-
  36:	4ead 00ea      	jsr %a5@(234)  ; -> CODE 1 + 0xf2
  3a:	2b5f fb7e      	movel %sp@+,%a5@(-1154)
  3e:	2f2d fb7e      	movel %a5@(-1154),%sp@-
  42:	4ead 00c2      	jsr %a5@(194)  ; -> CODE 1 + 0x108
  46:	206d fb7e      	moveal %a5@(-1154),%a0
  4a:	2650           	moveal %a0@,%a3
  4c:	4207           	clrb %d7
  4e:	6000 013c      	braw 0x18c
  52:	4887           	extw %d7
  54:	3007           	movew %d7,%d0
  56:	6b62           	bmis 0xba
  58:	0c40 0005      	cmpiw #5,%d0
  5c:	6e5c           	bgts 0xba
  5e:	e348           	lslw #1,%d0
  60:	303b 0006      	movew %pc@(0x68,%d0:w),%d0
  64:	4efb 0000      	jmp %pc@(0x66,%d0:w)
  68:	000e           	.short 0x000e
  6a:	000e           	.short 0x000e
  6c:	000e           	.short 0x000e
  6e:	002e 002e 002e 	orib #46,%fp@(46)
  74:	4267           	clrw %sp@-
  76:	2f2d feba      	movel %a5@(-326),%sp@-
  7a:	3f3c 0014      	movew #20,%sp@-
  7e:	4ead 028a      	jsr %a5@(650)  ; -> CODE 5 + 0xcc
  82:	301f           	movew %sp@+,%d0
  84:	d07c 0020      	addw #32,%d0
  88:	3d40 fffa      	movew %d0,%fp@(-6)
  8c:	7a03           	moveq #3,%d5
  8e:	383c 0082      	movew #130,%d4
  92:	6026           	bras 0xba
  94:	4267           	clrw %sp@-
  96:	2f2d feba      	movel %a5@(-326),%sp@-
  9a:	3f3c 0017      	movew #23,%sp@-
  9e:	4ead 028a      	jsr %a5@(650)  ; -> CODE 5 + 0xcc
  a2:	301f           	movew %sp@+,%d0
  a4:	d07c 0020      	addw #32,%d0
  a8:	3d40 fffa      	movew %d0,%fp@(-6)
  ac:	7a04           	moveq #4,%d5
  ae:	4887           	extw %d7
  b0:	2007           	movel %d7,%d0
  b2:	5740           	subqw #3,%d0
  b4:	d07c 008c      	addw #140,%d0
  b8:	3800           	movew %d0,%d4
  ba:	4887           	extw %d7
  bc:	2007           	movel %d7,%d0
  be:	c1fc 004e      	mulsw #78,%d0
  c2:	49f3 0000      	lea %a3@(0,%d0:w),%a4
  c6:	4246           	clrw %d6
  c8:	602a           	bras 0xf4
  ca:	2006           	movel %d6,%d0
  cc:	e540           	aslw #2,%d0
  ce:	2f00           	movel %d0,%sp@-
  d0:	42a7           	clrl %sp@-
  d2:	322e fffa      	movew %fp@(-6),%d1
  d6:	48c1           	extl %d1
  d8:	2f01           	movel %d1,%sp@-
  da:	4ead 020a      	jsr %a5@(522)  ; -> CODE 4 + 0xa8
  de:	221f           	movel %sp@+,%d1
  e0:	201f           	movel %sp@+,%d0
  e2:	2981 0038      	movel %d1,%a4@(38,%d0:w)
  e6:	2006           	movel %d6,%d0
  e8:	e540           	aslw #2,%d0
  ea:	2074 0038      	moveal %a4@(38,%d0:w),%a0
  ee:	10bc ffff      	moveb #-1,%a0@
  f2:	5246           	addqw #1,%d6
  f4:	0c46 0001      	cmpiw #1,%d6
  f8:	6fd0           	bles 0xca
  fa:	486c 0040      	pea %a4@(64)
  fe:	3f05           	movew %d5,%sp@-
 100:	2f2d feb6      	movel %a5@(-330),%sp@-
 104:	2f2d feba      	movel %a5@(-326),%sp@-
 108:	4ead 02ba      	jsr %a5@(698)  ; -> CODE 6 + 0x3a
 10c:	2f0c           	movel %a4,%sp@-
 10e:	3f04           	movew %d4,%sp@-
 110:	4ead 01ea      	jsr %a5@(490)  ; -> CODE 4 + 0x2aa
 114:	4887           	extw %d7
 116:	3007           	movew %d7,%d0
 118:	6b18           	bmis 0x132
 11a:	b07c 0007      	cmpw #7,%d0
 11e:	6e12           	bgts 0x132
 120:	41fa 00bc      	lea %pc@(0x1de),%a0
 124:	3200           	movew %d0,%d1
 126:	e649           	lsrw #3,%d1
 128:	4441           	negw %d1
 12a:	0130 10ff      	btst %d0,%a0@(ffffffffffffffff,%d1:w)
 12e:	0a3c 0004      	eorib #4,%ccr
 132:	6656           	bnes 0x18a
 134:	4887           	extw %d7
 136:	2007           	movel %d7,%d0
 138:	e740           	aslw #3,%d0
 13a:	322c 0010      	movew %a4@(16),%d1
 13e:	9240           	subw %d0,%d1
 140:	3941 0010      	movew %d1,%a4@(16)
 144:	4887           	extw %d7
 146:	2007           	movel %d7,%d0
 148:	e740           	aslw #3,%d0
 14a:	322c 002c      	movew %a4@(44),%d1
 14e:	9240           	subw %d0,%d1
 150:	3941 002c      	movew %d1,%a4@(44)
 154:	4280           	clrl %d0
 156:	2f00           	movel %d0,%sp@-
 158:	4267           	clrw %sp@-
 15a:	a861           	_Random
 15c:	321f           	movew %sp@+,%d1
 15e:	201f           	movel %sp@+,%d0
 160:	3001           	movew %d1,%d0
 162:	c0bc ffff f000 	andl #-4096,%d0
 168:	3940 0022      	movew %d0,%a4@(34)
 16c:	4280           	clrl %d0
 16e:	2f00           	movel %d0,%sp@-
 170:	4267           	clrw %sp@-
 172:	a861           	_Random
 174:	321f           	movew %sp@+,%d1
 176:	201f           	movel %sp@+,%d0
 178:	3001           	movew %d1,%d0
 17a:	c0bc ffff f000 	andl #-4096,%d0
 180:	3940 0006      	movew %d0,%a4@(6)
 184:	4887           	extw %d7
 186:	1947 0048      	moveb %d7,%a4@(72)
 18a:	5207           	addqb #1,%d7
 18c:	0c07 0005      	cmpib #5,%d7
 190:	6f00 fec0      	blew 0x52
 194:	422b 01d4      	clrb %a3@(468)
 198:	426b 01d6      	clrw %a3@(470)
 19c:	426b 01d8      	clrw %a3@(472)
 1a0:	42a7           	clrl %sp@-
 1a2:	2f3a 0034      	movel %pc@(0x1d8),%sp@-
 1a6:	3f3c 0064      	movew #100,%sp@-
 1aa:	a9a0           	_GetResource
 1ac:	2d5f fff2      	movel %sp@+,%fp@(-14)
 1b0:	206e fff2      	moveal %fp@(-14),%a0
 1b4:	2050           	moveal %a0@,%a0
 1b6:	43eb 01da      	lea %a3@(474),%a1
 1ba:	7006           	moveq #6,%d0
 1bc:	22d8           	movel %a0@+,%a1@+
 1be:	5340           	subqw #1,%d0
 1c0:	6efa           	bgts 0x1bc
 1c2:	2f2e fff2      	movel %fp@(-14),%sp@-
 1c6:	a9a3           	_ReleaseResource
 1c8:	2f2d fb7e      	movel %a5@(-1154),%sp@-
 1cc:	4ead 00da      	jsr %a5@(218)  ; -> CODE 1 + 0x112
 1d0:	4cdf 18f0      	moveml %sp@+,%d4-%d7/%a3-%a4
 1d4:	4e5e           	unlk %fp
 1d6:	4e75           	rts
 1d8:	4d61           	.short 0x4d61
 1da:	6e54           	bgts 0x230
 1dc:	0007 0b4f      	orib #79,%d7
 1e0:	7065           	moveq #101,%d0
 1e2:	6e69           	bgts 0x24d
 1e4:	6e67           	bgts 0x24d
 1e6:	2e70 6963 074f 	moveal %a0@(74f)@(70656e69),%sp
 1ec:	7065 6e69 
 1f0:	6e67           	bgts 0x259
 1f2:	4e56 fffc      	linkw %fp,#-4
 1f6:	48e7 0308      	moveml %d6-%d7/%a4,%sp@-
 1fa:	206d fb7e      	moveal %a5@(-1154),%a0
 1fe:	2850           	moveal %a0@,%a4
 200:	4207           	clrb %d7
 202:	6024           	bras 0x228
 204:	4246           	clrw %d6
 206:	6018           	bras 0x220
 208:	4887           	extw %d7
 20a:	2007           	movel %d7,%d0
 20c:	c1fc 004e      	mulsw #78,%d0
 210:	2206           	movel %d6,%d1
 212:	e541           	aslw #2,%d1
 214:	d041           	addw %d1,%d0
 216:	2f34 0038      	movel %a4@(38,%d0:w),%sp@-
 21a:	4ead 019a      	jsr %a5@(410)  ; -> CODE 4 + 0x100
 21e:	5246           	addqw #1,%d6
 220:	0c46 0001      	cmpiw #1,%d6
 224:	6fe2           	bles 0x208
 226:	5207           	addqb #1,%d7
 228:	0c07 0005      	cmpib #5,%d7
 22c:	6fd6           	bles 0x204
 22e:	2f2d fb7e      	movel %a5@(-1154),%sp@-
 232:	4ead 0062      	jsr %a5@(98)  ; -> CODE 1 + 0xfe
 236:	3f3c 0064      	movew #100,%sp@-
 23a:	4ead 01b2      	jsr %a5@(434)  ; -> CODE 4 + 0xd34
 23e:	4cdf 10c0      	moveml %sp@+,%d6-%d7/%a4
 242:	4e5e           	unlk %fp
 244:	4e75           	rts
 246:	4e56 ffda      	linkw %fp,#-38
 24a:	48e7 0f18      	moveml %d4-%d7/%a3-%a4,%sp@-
 24e:	422e 000c      	clrb %fp@(12)
 252:	102d fb83      	moveb %a5@(-1149),%d0
 256:	6702           	beqs 0x25a
 258:	60f8           	bras 0x252
 25a:	102d fb82      	moveb %a5@(-1150),%d0
 25e:	6714           	beqs 0x274
 260:	41ed fec6      	lea %a5@(-314),%a0
 264:	2b48 ff9e      	movel %a0,%a5@(-98)
 268:	41ed ff32      	lea %a5@(-206),%a0
 26c:	2b48 ffa2      	movel %a0,%a5@(-94)
 270:	4246           	clrw %d6
 272:	6012           	bras 0x286
 274:	41ed ff32      	lea %a5@(-206),%a0
 278:	2b48 ff9e      	movel %a0,%a5@(-98)
 27c:	41ed fec6      	lea %a5@(-314),%a0
 280:	2b48 ffa2      	movel %a0,%a5@(-94)
 284:	7c01           	moveq #1,%d6
 286:	2f2d ff9e      	movel %a5@(-98),%sp@-
 28a:	a873           	_SetPort
 28c:	206d fb7e      	moveal %a5@(-1154),%a0
 290:	2650           	moveal %a0@,%a3
 292:	0c2b 0002 01d4 	cmpib #2,%a3@(468)
 298:	6d38           	blts 0x2d2
 29a:	7e05           	moveq #5,%d7
 29c:	6030           	bras 0x2ce
 29e:	4887           	extw %d7
 2a0:	2007           	movel %d7,%d0
 2a2:	c1fc 004e      	mulsw #78,%d0
 2a6:	49f3 0000      	lea %a3@(0,%d0:w),%a4
 2aa:	0c07 0002      	cmpib #2,%d7
 2ae:	5fc0           	sle %d0
 2b0:	6e0e           	bgts 0x2c0
 2b2:	0c2b 0003 01d4 	cmpib #3,%a3@(468)
 2b8:	5dc1           	slt %d1
 2ba:	c001           	andb %d1,%d0
 2bc:	6702           	beqs 0x2c0
 2be:	600c           	bras 0x2cc
 2c0:	2006           	movel %d6,%d0
 2c2:	e540           	aslw #2,%d0
 2c4:	2f34 0038      	movel %a4@(38,%d0:w),%sp@-
 2c8:	4ead 021a      	jsr %a5@(538)  ; -> CODE 4 + 0x6aa
 2cc:	5307           	subqb #1,%d7
 2ce:	4a07           	tstb %d7
 2d0:	6ccc           	bges 0x29e
 2d2:	2006           	movel %d6,%d0
 2d4:	41ed fe98      	lea %a5@(-360),%a0
 2d8:	e540           	aslw #2,%d0
 2da:	2f30 0000      	movel %a0@(0,%d0:w),%sp@-
 2de:	4ead 021a      	jsr %a5@(538)  ; -> CODE 4 + 0x6aa
 2e2:	47ed fe60      	lea %a5@(-416),%a3
 2e6:	49d3           	lea %a3@,%a4
 2e8:	206d fb7e      	moveal %a5@(-1154),%a0
 2ec:	2050           	moveal %a0@,%a0
 2ee:	2d48 ffe6      	movel %a0,%fp@(-26)
 2f2:	206e ffe6      	moveal %fp@(-26),%a0
 2f6:	3028 01d8      	movew %a0@(472),%d0
 2fa:	d06c 002c      	addw %a4@(44),%d0
 2fe:	3f00           	movew %d0,%sp@-
 300:	206e ffe6      	moveal %fp@(-26),%a0
 304:	3028 01d6      	movew %a0@(470),%d0
 308:	d06c 0010      	addw %a4@(16),%d0
 30c:	3f00           	movew %d0,%sp@-
 30e:	2006           	movel %d6,%d0
 310:	e540           	aslw #2,%d0
 312:	2f33 0038      	movel %a3@(38,%d0:w),%sp@-
 316:	42a7           	clrl %sp@-
 318:	486b 0040      	pea %a3@(64)
 31c:	4ead 029a      	jsr %a5@(666)  ; -> CODE 6 + 0x1dc
 320:	205f           	moveal %sp@+,%a0
 322:	2f10           	movel %a0@,%sp@-
 324:	206d ff9e      	moveal %a5@(-98),%a0
 328:	4868 0002      	pea %a0@(2)
 32c:	4ead 0272      	jsr %a5@(626)  ; -> CODE 4 + 0x56e
 330:	206d fb7e      	moveal %a5@(-1154),%a0
 334:	2650           	moveal %a0@,%a3
 336:	0c2b 0002 01d4 	cmpib #2,%a3@(468)
 33c:	6d64           	blts 0x3a2
 33e:	4207           	clrb %d7
 340:	605a           	bras 0x39c
 342:	4887           	extw %d7
 344:	2007           	movel %d7,%d0
 346:	c1fc 004e      	mulsw #78,%d0
 34a:	49f3 0000      	lea %a3@(0,%d0:w),%a4
 34e:	2d4c ffe2      	movel %a4,%fp@(-30)
 352:	0c07 0002      	cmpib #2,%d7
 356:	5fc0           	sle %d0
 358:	6e0e           	bgts 0x368
 35a:	0c2b 0003 01d4 	cmpib #3,%a3@(468)
 360:	5dc1           	slt %d1
 362:	c001           	andb %d1,%d0
 364:	6702           	beqs 0x368
 366:	6032           	bras 0x39a
 368:	206e ffe2      	moveal %fp@(-30),%a0
 36c:	3f28 002c      	movew %a0@(44),%sp@-
 370:	206e ffe2      	moveal %fp@(-30),%a0
 374:	3f28 0010      	movew %a0@(16),%sp@-
 378:	2006           	movel %d6,%d0
 37a:	e540           	aslw #2,%d0
 37c:	2f34 0038      	movel %a4@(38,%d0:w),%sp@-
 380:	42a7           	clrl %sp@-
 382:	486c 0040      	pea %a4@(64)
 386:	4ead 029a      	jsr %a5@(666)  ; -> CODE 6 + 0x1dc
 38a:	205f           	moveal %sp@+,%a0
 38c:	2f10           	movel %a0@,%sp@-
 38e:	206d ff9e      	moveal %a5@(-98),%a0
 392:	4868 0002      	pea %a0@(2)
 396:	4ead 0272      	jsr %a5@(626)  ; -> CODE 4 + 0x56e
 39a:	5207           	addqb #1,%d7
 39c:	0c07 0005      	cmpib #5,%d7
 3a0:	6fa0           	bles 0x342
 3a2:	1b7c 0001 fb83 	moveb #1,%a5@(-1149)
 3a8:	42a7           	clrl %sp@-
 3aa:	a975           	_TickCount
 3ac:	2a1f           	movel %sp@+,%d5
 3ae:	47ed fe60      	lea %a5@(-416),%a3
 3b2:	102b 0048      	moveb %a3@(72),%d0
 3b6:	0240 00ff      	andiw #255,%d0
 3ba:	3d40 fffc      	movew %d0,%fp@(-4)
 3be:	486b 0040      	pea %a3@(64)
 3c2:	2f05           	movel %d5,%sp@-
 3c4:	4ead 0292      	jsr %a5@(658)  ; -> CODE 6 + 0x84
 3c8:	206d fb7e      	moveal %a5@(-1154),%a0
 3cc:	2850           	moveal %a0@,%a4
 3ce:	102b 0048      	moveb %a3@(72),%d0
 3d2:	0240 00ff      	andiw #255,%d0
 3d6:	b06e fffc      	cmpw %fp@(-4),%d0
 3da:	6770           	beqs 0x44c
 3dc:	0c2c 0002 01d4 	cmpib #2,%a4@(468)
 3e2:	6d36           	blts 0x41a
 3e4:	4280           	clrl %d0
 3e6:	2f00           	movel %d0,%sp@-
 3e8:	4267           	clrw %sp@-
 3ea:	a861           	_Random
 3ec:	321f           	movew %sp@+,%d1
 3ee:	201f           	movel %sp@+,%d0
 3f0:	3001           	movew %d1,%d0
 3f2:	c0bc 0000 0003 	andl #3,%d0
 3f8:	5580           	subql #2,%d0
 3fa:	3940 01d6      	movew %d0,%a4@(470)
 3fe:	4280           	clrl %d0
 400:	2f00           	movel %d0,%sp@-
 402:	4267           	clrw %sp@-
 404:	a861           	_Random
 406:	321f           	movew %sp@+,%d1
 408:	201f           	movel %sp@+,%d0
 40a:	3001           	movew %d1,%d0
 40c:	c0bc 0000 0003 	andl #3,%d0
 412:	5380           	subql #1,%d0
 414:	3940 01d8      	movew %d0,%a4@(472)
 418:	6032           	bras 0x44c
 41a:	41eb 0010      	lea %a3@(16),%a0
 41e:	2d48 ffde      	movel %a0,%fp@(-34)
 422:	206d fb7e      	moveal %a5@(-1154),%a0
 426:	2050           	moveal %a0@,%a0
 428:	2d48 ffda      	movel %a0,%fp@(-38)
 42c:	206e ffde      	moveal %fp@(-34),%a0
 430:	226e ffda      	moveal %fp@(-38),%a1
 434:	302e fffc      	movew %fp@(-4),%d0
 438:	43e9 01da      	lea %a1@(474),%a1
 43c:	1231 0000      	moveb %a1@(0,%d0:w),%d1
 440:	4881           	extw %d1
 442:	3010           	movew %a0@,%d0
 444:	9041           	subw %d1,%d0
 446:	206e ffde      	moveal %fp@(-34),%a0
 44a:	3080           	movew %d0,%a0@
 44c:	3d7c 0400 fffc 	movew #1024,%fp@(-4)
 452:	2f0b           	movel %a3,%sp@-
 454:	486e fffc      	pea %fp@(-4)
 458:	4ead 0262      	jsr %a5@(610)  ; -> CODE 4 + 0x886
 45c:	4280           	clrl %d0
 45e:	302e fffc      	movew %fp@(-4),%d0
 462:	4281           	clrl %d1
 464:	323c 0030      	movew #48,%d1
 468:	c081           	andl %d1,%d0
 46a:	4a80           	tstl %d0
 46c:	6706           	beqs 0x474
 46e:	1d7c 0001 000c 	moveb #1,%fp@(12)
 474:	4267           	clrw %sp@-
 476:	4ead 02aa      	jsr %a5@(682)  ; -> CODE 6 + 0x218
 47a:	4267           	clrw %sp@-
 47c:	2f0b           	movel %a3,%sp@-
 47e:	4ead 02b2      	jsr %a5@(690)  ; -> CODE 6 + 0x29e
 482:	1d5f ffeb      	moveb %sp@+,%fp@(-21)
 486:	3d7c 0800 fffc 	movew #2048,%fp@(-4)
 48c:	2f0b           	movel %a3,%sp@-
 48e:	486e fffc      	pea %fp@(-4)
 492:	4ead 0262      	jsr %a5@(610)  ; -> CODE 4 + 0x886
 496:	206d fb7e      	moveal %a5@(-1154),%a0
 49a:	2650           	moveal %a0@,%a3
 49c:	0c2b 0002 01d4 	cmpib #2,%a3@(468)
 4a2:	6d00 00f6      	bltw 0x59a
 4a6:	4207           	clrb %d7
 4a8:	6000 00e4      	braw 0x58e
 4ac:	4887           	extw %d7
 4ae:	2007           	movel %d7,%d0
 4b0:	c1fc 004e      	mulsw #78,%d0
 4b4:	49f3 0000      	lea %a3@(0,%d0:w),%a4
 4b8:	0c07 0002      	cmpib #2,%d7
 4bc:	5fc0           	sle %d0
 4be:	6e10           	bgts 0x4d0
 4c0:	0c2b 0003 01d4 	cmpib #3,%a3@(468)
 4c6:	5dc1           	slt %d1
 4c8:	c001           	andb %d1,%d0
 4ca:	6704           	beqs 0x4d0
 4cc:	6000 00be      	braw 0x58c
 4d0:	486c 0040      	pea %a4@(64)
 4d4:	2f05           	movel %d5,%sp@-
 4d6:	4ead 0292      	jsr %a5@(658)  ; -> CODE 6 + 0x84
 4da:	426e fffc      	clrw %fp@(-4)
 4de:	0c07 0003      	cmpib #3,%d7
 4e2:	6d06           	blts 0x4ea
 4e4:	3d7c 0800 fffc 	movew #2048,%fp@(-4)
 4ea:	282d feae      	movel %a5@(-338),%d4
 4ee:	ba84           	cmpl %d4,%d5
 4f0:	6f0e           	bles 0x500
 4f2:	2f0c           	movel %a4,%sp@-
 4f4:	486e fffc      	pea %fp@(-4)
 4f8:	4ead 0262      	jsr %a5@(610)  ; -> CODE 4 + 0x886
 4fc:	5684           	addql #3,%d4
 4fe:	60ee           	bras 0x4ee
 500:	4887           	extw %d7
 502:	3007           	movew %d7,%d0
 504:	6b18           	bmis 0x51e
 506:	b07c 0007      	cmpw #7,%d0
 50a:	6e12           	bgts 0x51e
 50c:	41fa 0098      	lea %pc@(0x5a6),%a0
 510:	3200           	movew %d0,%d1
 512:	e649           	lsrw #3,%d1
 514:	4441           	negw %d1
 516:	0130 10ff      	btst %d0,%a0@(ffffffffffffffff,%d1:w)
 51a:	0a3c 0004      	eorib #4,%ccr
 51e:	666c           	bnes 0x58c
 520:	4280           	clrl %d0
 522:	302e fffc      	movew %fp@(-4),%d0
 526:	4281           	clrl %d1
 528:	323c 0021      	movew #33,%d1
 52c:	c081           	andl %d1,%d0
 52e:	4a80           	tstl %d0
 530:	675a           	beqs 0x58c
 532:	2f0c           	movel %a4,%sp@-
 534:	3f3c 0082      	movew #130,%sp@-
 538:	4ead 01ea      	jsr %a5@(490)  ; -> CODE 4 + 0x2aa
 53c:	4887           	extw %d7
 53e:	2007           	movel %d7,%d0
 540:	e740           	aslw #3,%d0
 542:	322c 0010      	movew %a4@(16),%d1
 546:	9240           	subw %d0,%d1
 548:	3941 0010      	movew %d1,%a4@(16)
 54c:	4887           	extw %d7
 54e:	2007           	movel %d7,%d0
 550:	e740           	aslw #3,%d0
 552:	322c 002c      	movew %a4@(44),%d1
 556:	9240           	subw %d0,%d1
 558:	3941 002c      	movew %d1,%a4@(44)
 55c:	4280           	clrl %d0
 55e:	2f00           	movel %d0,%sp@-
 560:	4267           	clrw %sp@-
 562:	a861           	_Random
 564:	321f           	movew %sp@+,%d1
 566:	201f           	movel %sp@+,%d0
 568:	3001           	movew %d1,%d0
 56a:	c0bc ffff f000 	andl #-4096,%d0
 570:	3940 0022      	movew %d0,%a4@(34)
 574:	4280           	clrl %d0
 576:	2f00           	movel %d0,%sp@-
 578:	4267           	clrw %sp@-
 57a:	a861           	_Random
 57c:	321f           	movew %sp@+,%d1
 57e:	201f           	movel %sp@+,%d0
 580:	3001           	movew %d1,%d0
 582:	c0bc ffff f000 	andl #-4096,%d0
 588:	3940 0006      	movew %d0,%a4@(6)
 58c:	5207           	addqb #1,%d7
 58e:	0c07 0005      	cmpib #5,%d7
 592:	6f00 ff18      	blew 0x4ac
 596:	2b44 feae      	movel %d4,%a5@(-338)
 59a:	4cdf 18f0      	moveml %sp@+,%d4-%d7/%a3-%a4
 59e:	4e5e           	unlk %fp
 5a0:	2e9f           	movel %sp@+,%sp@
 5a2:	4e75           	rts
 5a4:	0007 4e56      	orib #86,%d7
 5a8:	fff4           	.short 0xfff4
 5aa:	48e7 1f00      	moveml %d3-%d7,%sp@-
 5ae:	7801           	moveq #1,%d4
 5b0:	4267           	clrw %sp@-
 5b2:	3f3c 000a      	movew #10,%sp@-
 5b6:	486d ffec      	pea %a5@(-20)
 5ba:	4ead 00fa      	jsr %a5@(250)  ; -> CODE 1 + 0x312
 5be:	1b5f fe03      	moveb %sp@+,%a5@(-509)
 5c2:	42a7           	clrl %sp@-
 5c4:	a975           	_TickCount
 5c6:	2e1f           	movel %sp@+,%d7
 5c8:	206d fb7e      	moveal %a5@(-1154),%a0
 5cc:	2050           	moveal %a0@,%a0
 5ce:	0c28 0001 01d4 	cmpib #1,%a0@(468)
 5d4:	57c0           	seq %d0
 5d6:	6600 00ac      	bnew 0x684
 5da:	be86           	cmpl %d6,%d7
 5dc:	5cc1           	sge %d1
 5de:	c001           	andb %d1,%d0
 5e0:	6700 00a2      	beqw 0x684
 5e4:	206d fb7e      	moveal %a5@(-1154),%a0
 5e8:	2050           	moveal %a0@,%a0
 5ea:	117c 0002 01d4 	moveb #2,%a0@(468)
 5f0:	42a7           	clrl %sp@-
 5f2:	a975           	_TickCount
 5f4:	201f           	movel %sp@+,%d0
 5f6:	720a           	moveq #10,%d1
 5f8:	d081           	addl %d1,%d0
 5fa:	2b40 feae      	movel %d0,%a5@(-338)
 5fe:	7a03           	moveq #3,%d5
 600:	6040           	bras 0x642
 602:	206d fb7e      	moveal %a5@(-1154),%a0
 606:	2050           	moveal %a0@,%a0
 608:	4885           	extw %d5
 60a:	2005           	movel %d5,%d0
 60c:	c1fc 004e      	mulsw #78,%d0
 610:	48e7 8080      	moveml %d0/%a0,%sp@-
 614:	42a7           	clrl %sp@-
 616:	a975           	_TickCount
 618:	221f           	movel %sp@+,%d1
 61a:	4cdf 0101      	moveml %sp@+,%d0/%a0
 61e:	743c           	moveq #60,%d2
 620:	d282           	addl %d2,%d1
 622:	4282           	clrl %d2
 624:	48e7 e080      	moveml %d0-%d2/%a0,%sp@-
 628:	4267           	clrw %sp@-
 62a:	a861           	_Random
 62c:	361f           	movew %sp@+,%d3
 62e:	4cdf 0107      	moveml %sp@+,%d0-%d2/%a0
 632:	3403           	movew %d3,%d2
 634:	c4bc 0000 001f 	andl #31,%d2
 63a:	d481           	addl %d1,%d2
 63c:	2182 0040      	movel %d2,%a0@(40,%d0:w)
 640:	5205           	addqb #1,%d5
 642:	0c05 0005      	cmpib #5,%d5
 646:	6fba           	bles 0x602
 648:	42a7           	clrl %sp@-
 64a:	a975           	_TickCount
 64c:	2c1f           	movel %sp@+,%d6
 64e:	dcbc 0000 0168 	addl #360,%d6
 654:	486d fea0      	pea %a5@(-352)
 658:	3f3c 0002      	movew #2,%sp@-
 65c:	2f2d feb6      	movel %a5@(-330),%sp@-
 660:	2f2d feba      	movel %a5@(-326),%sp@-
 664:	4ead 02ba      	jsr %a5@(698)  ; -> CODE 6 + 0x3a
 668:	486d fe60      	pea %a5@(-416)
 66c:	3f3c 0066      	movew #102,%sp@-
 670:	4ead 01ea      	jsr %a5@(490)  ; -> CODE 4 + 0x2aa
 674:	206d fe9c      	moveal %a5@(-356),%a0
 678:	10bc ffff      	moveb #-1,%a0@
 67c:	206d fe98      	moveal %a5@(-360),%a0
 680:	10bc ffff      	moveb #-1,%a0@
 684:	206d fb7e      	moveal %a5@(-1154),%a0
 688:	2050           	moveal %a0@,%a0
 68a:	0c28 0002 01d4 	cmpib #2,%a0@(468)
 690:	57c0           	seq %d0
 692:	6614           	bnes 0x6a8
 694:	be86           	cmpl %d6,%d7
 696:	5cc1           	sge %d1
 698:	c001           	andb %d1,%d0
 69a:	670c           	beqs 0x6a8
 69c:	206d fb7e      	moveal %a5@(-1154),%a0
 6a0:	2050           	moveal %a0@,%a0
 6a2:	117c 0003 01d4 	moveb #3,%a0@(468)
 6a8:	4267           	clrw %sp@-
 6aa:	2f07           	movel %d7,%sp@-
 6ac:	4eba fb98      	jsr %pc@(0x246)
 6b0:	101f           	moveb %sp@+,%d0
 6b2:	6730           	beqs 0x6e4
 6b4:	c004           	andb %d4,%d0
 6b6:	672c           	beqs 0x6e4
 6b8:	4204           	clrb %d4
 6ba:	206d fb7e      	moveal %a5@(-1154),%a0
 6be:	2050           	moveal %a0@,%a0
 6c0:	117c 0001 01d4 	moveb #1,%a0@(468)
 6c6:	42a7           	clrl %sp@-
 6c8:	a975           	_TickCount
 6ca:	2c1f           	movel %sp@+,%d6
 6cc:	7078           	moveq #120,%d0
 6ce:	dc80           	addl %d0,%d6
 6d0:	486d fea0      	pea %a5@(-352)
 6d4:	3f3c 0001      	movew #1,%sp@-
 6d8:	2f2d feb6      	movel %a5@(-330),%sp@-
 6dc:	2f2d feba      	movel %a5@(-326),%sp@-
 6e0:	4ead 02ba      	jsr %a5@(698)  ; -> CODE 6 + 0x3a
 6e4:	102d fe03      	moveb %a5@(-509),%d0
 6e8:	6700 fec6      	beqw 0x5b0
 6ec:	4cdf 00f8      	moveml %sp@+,%d3-%d7
 6f0:	4e5e           	unlk %fp
 6f2:	4e75           	rts
 6f4:	4e56 0000      	linkw %fp,#0
 6f8:	422d fe03      	clrb %a5@(-509)
 6fc:	3f3c ffff      	movew #-1,%sp@-
 700:	4267           	clrw %sp@-
 702:	201f           	movel %sp@+,%d0
 704:	a032           	_FlushEvents
 706:	3f3c 0014      	movew #20,%sp@-
 70a:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
 70e:	4eba fe96      	jsr %pc@(0x5a6)
 712:	4eba fade      	jsr %pc@(0x1f2)
 716:	3f3c ffff      	movew #-1,%sp@-
 71a:	4267           	clrw %sp@-
 71c:	201f           	movel %sp@+,%d0
 71e:	a032           	_FlushEvents
 720:	1f3c 0001      	moveb #1,%sp@-
 724:	4ead 01da      	jsr %a5@(474)  ; -> CODE 4 + 0xa46
 728:	4e5e           	unlk %fp
 72a:	4e75           	rts
