; CODE 4: 4174 bytes, header jt_offset=360 jt_count=30
; addresses are relative to the code start (resource offset 4)
       0:	4e56 0000      	linkw %fp,#0
       4:	42a7           	clrl %sp@-
       6:	42a7           	clrl %sp@-
       8:	4ead 011a      	jsr %a5@(282)  ; -> CODE 1 + 0x6ea
       c:	4eba 001c      	jsr %pc@(0x2a)
      10:	4e5e           	unlk %fp
      12:	4e75           	rts
      14:	d354           	addw %d1,%a4@
      16:	4f50           	.short 0x4f50
      18:	494e           	.short 0x494e
      1a:	5420           	addqb #2,%a0@-
      1c:	0000 2078      	orib #120,%d0
      20:	01d4           	bset %d0,%a4@
      22:	08a8 0006 1e00 	bclr #6,%a0@(7680)
      28:	4e75           	rts
      2a:	2078 01d4      	moveal 0x1d4,%a0
      2e:	08e8 0006 1e00 	bset #6,%a0@(7680)
      34:	4e75           	rts
      36:	41fa 0032      	lea %pc@(0x6a),%a0
      3a:	2038 0824      	movel 0x824,%d0
      3e:	0680 0000 5580 	addil #21888,%d0
      44:	0840 000f      	bchg #15,%d0
      48:	21c0 0a7c      	movel %d0,0xa7c
      4c:	2080           	movel %d0,%a0@
      4e:	0680 0000 2a80 	addil #10880,%d0
      54:	2140 0004      	movel %d0,%a0@(4)
      58:	a019           	_InitZone
      5a:	6704           	beqs 0x60
      5c:	4efa 00c0      	jmp %pc@(0x11e)
      60:	2078 02aa      	moveal 0x2aa,%a0
      64:	a01b           	_SetZone
      66:	a11d           	_MaxMem
      68:	4e75           	rts
      72:	0010 0000      	orib #0,%a0@
      76:	0000 2078      	orib #120,%d0
      7a:	0a7c a01b      	eoriw #-24549,%sr
      7e:	6120           	bsrs 0xa0
      80:	670e           	beqs 0x90
      82:	2078 02aa      	moveal 0x2aa,%a0
      86:	a01b           	_SetZone
      88:	6116           	bsrs 0xa0
      8a:	6704           	beqs 0x90
      8c:	4efa 0090      	jmp %pc@(0x11e)
      90:	2f48 0008      	movel %a0,%sp@(8)
      94:	2078 02aa      	moveal 0x2aa,%a0
      98:	a01b           	_SetZone
      9a:	2057           	moveal %sp@,%a0
      9c:	504f           	addqw #8,%sp
      9e:	4ed0           	jmp %a0@
      a0:	202f 0008      	movel %sp@(8),%d0
      a4:	a122           	_NewHandle
      a6:	4e75           	rts
      a8:	2078 0a7c      	moveal 0xa7c,%a0
      ac:	a01b           	_SetZone
      ae:	612a           	bsrs 0xda
      b0:	6718           	beqs 0xca
      b2:	2078 02aa      	moveal 0x2aa,%a0
      b6:	a01b           	_SetZone
      b8:	6120           	bsrs 0xda
      ba:	670e           	beqs 0xca
      bc:	2078 02a6      	moveal 0x2a6,%a0
      c0:	a01b           	_SetZone
      c2:	6116           	bsrs 0xda
      c4:	6704           	beqs 0xca
      c6:	4efa 0056      	jmp %pc@(0x11e)
      ca:	2f48 0008      	movel %a0,%sp@(8)
      ce:	2078 02aa      	moveal 0x2aa,%a0
      d2:	a01b           	_SetZone
      d4:	2057           	moveal %sp@,%a0
      d6:	504f           	addqw #8,%sp
      d8:	4ed0           	jmp %a0@
      da:	202f 0008      	movel %sp@(8),%d0
      de:	a11e           	_NewPtr
      e0:	4e75           	rts
      e2:	206f 0004      	moveal %sp@(4),%a0
      e6:	a126           	_HandleZone
      e8:	6610           	bnes 0xfa
      ea:	a01b           	_SetZone
      ec:	660c           	bnes 0xfa
      ee:	206f 0004      	moveal %sp@(4),%a0
      f2:	a023           	_DisposHandle
      f4:	2078 02aa      	moveal 0x2aa,%a0
      f8:	a01b           	_SetZone
      fa:	2057           	moveal %sp@,%a0
      fc:	504f           	addqw #8,%sp
      fe:	4ed0           	jmp %a0@
     100:	206f 0004      	moveal %sp@(4),%a0
     104:	a148           	_PtrZone
     106:	6610           	bnes 0x118
     108:	a01b           	_SetZone
     10a:	660c           	bnes 0x118
     10c:	206f 0004      	moveal %sp@(4),%a0
     110:	a01f           	_DisposPtr
     112:	2078 02aa      	moveal 0x2aa,%a0
     116:	a01b           	_SetZone
     118:	2057           	moveal %sp@,%a0
     11a:	504f           	addqw #8,%sp
     11c:	4ed0           	jmp %a0@
     11e:	2078 01d4      	moveal 0x1d4,%a0
     122:	08e8 0006 1e00 	bset #6,%a0@(7680)
     128:	303c ff94      	movew #-108,%d0
     12c:	a9c9           	_SysError
     12e:	60fe           	bras 0x12e
     130:	2078 0a7c      	moveal 0xa7c,%a0
     134:	a01b           	_SetZone
     136:	6126           	bsrs 0x15e
     138:	670e           	beqs 0x148
     13a:	2078 02aa      	moveal 0x2aa,%a0
     13e:	a01b           	_SetZone
     140:	611c           	bsrs 0x15e
     142:	6704           	beqs 0x148
     144:	4efa ffd8      	jmp %pc@(0x11e)
     148:	2f48 000a      	movel %a0,%sp@(10)
     14c:	2f08           	movel %a0,%sp@-
     14e:	a992           	_DetachResource
     150:	2078 02aa      	moveal 0x2aa,%a0
     154:	a01b           	_SetZone
     156:	2057           	moveal %sp@,%a0
     158:	defc 000a      	addaw #10,%sp
     15c:	4ed0           	jmp %a0@
     15e:	42a7           	clrl %sp@-
     160:	2f2f 000e      	movel %sp@(14),%sp@-
     164:	3f2f 0010      	movew %sp@(16),%sp@-
     168:	a9a0           	_GetResource
     16a:	205f           	moveal %sp@+,%a0
     16c:	3038 0a60      	movew 0xa60,%d0
     170:	4e75           	rts
     172:	4e56 fff4      	linkw %fp,#-12
     176:	48e7 0118      	moveml %d7/%a3-%a4,%sp@-
     17a:	266e 0008      	moveal %fp@(8),%a3
     17e:	2853           	moveal %a3@,%a4
     180:	4280           	clrl %d0
     182:	302c 0004      	movew %a4@(4),%d0
     186:	c0bc 0000 7fff 	andl #32767,%d0
     18c:	322c 0006      	movew %a4@(6),%d1
     190:	48c1           	extl %d1
     192:	2f00           	movel %d0,%sp@-
     194:	2f01           	movel %d1,%sp@-
     196:	4ead 012a      	jsr %a5@(298)  ; -> CODE 1 + 0x470
     19a:	201f           	movel %sp@+,%d0
     19c:	e380           	asll #1,%d0
     19e:	3e00           	movew %d0,%d7
     1a0:	2053           	moveal %a3@,%a0
     1a2:	2d48 fff4      	movel %a0,%fp@(-12)
     1a6:	206d fe0e      	moveal %a5@(-498),%a0
     1aa:	2d48 fff8      	movel %a0,%fp@(-8)
     1ae:	2f2e fff4      	movel %fp@(-12),%sp@-
     1b2:	2f2e fff8      	movel %fp@(-8),%sp@-
     1b6:	7008           	moveq #8,%d0
     1b8:	2f00           	movel %d0,%sp@-
     1ba:	4ead 003a      	jsr %a5@(58)  ; -> CODE 1 + 0x136
     1be:	2053           	moveal %a3@,%a0
     1c0:	5088           	addql #8,%a0
     1c2:	2d48 fff4      	movel %a0,%fp@(-12)
     1c6:	206d fe0e      	moveal %a5@(-498),%a0
     1ca:	5088           	addql #8,%a0
     1cc:	2d48 fff8      	movel %a0,%fp@(-8)
     1d0:	486e fff4      	pea %fp@(-12)
     1d4:	486e fff8      	pea %fp@(-8)
     1d8:	3f07           	movew %d7,%sp@-
     1da:	a8d0           	_UnpackBits
     1dc:	486e fff4      	pea %fp@(-12)
     1e0:	486e fff8      	pea %fp@(-8)
     1e4:	3f07           	movew %d7,%sp@-
     1e6:	a8d0           	_UnpackBits
     1e8:	286d fe0e      	moveal %a5@(-498),%a4
     1ec:	4280           	clrl %d0
     1ee:	302c 0004      	movew %a4@(4),%d0
     1f2:	c0bc 0000 7fff 	andl #32767,%d0
     1f8:	3940 0004      	movew %d0,%a4@(4)
     1fc:	4cdf 1880      	moveml %sp@+,%d7/%a3-%a4
     200:	4e5e           	unlk %fp
     202:	2e9f           	movel %sp@+,%sp@
     204:	4e75           	rts
     206:	4e56 fff8      	linkw %fp,#-8
     20a:	48e7 0118      	moveml %d7/%a3-%a4,%sp@-
     20e:	3e2e 0008      	movew %fp@(8),%d7
     212:	206e 000a      	moveal %fp@(10),%a0
     216:	2850           	moveal %a0@,%a4
     218:	be54           	cmpw %a4@,%d7
     21a:	5ec0           	sgt %d0
     21c:	4a47           	tstw %d7
     21e:	5dc1           	slt %d1
     220:	8001           	orb %d1,%d0
     222:	6702           	beqs 0x226
     224:	4247           	clrw %d7
     226:	2007           	movel %d7,%d0
     228:	e540           	aslw #2,%d0
     22a:	2674 0002      	moveal %a4@(2,%d0:w),%a3
     22e:	2053           	moveal %a3@,%a0
     230:	2d48 fff8      	movel %a0,%fp@(-8)
     234:	4280           	clrl %d0
     236:	206e fff8      	moveal %fp@(-8),%a0
     23a:	3028 0004      	movew %a0@(4),%d0
     23e:	c0bc ffff 8000 	andl #-32768,%d0
     244:	4a80           	tstl %d0
     246:	670c           	beqs 0x254
     248:	2f0b           	movel %a3,%sp@-
     24a:	4eba ff26      	jsr %pc@(0x172)
     24e:	41ed fe0e      	lea %a5@(-498),%a0
     252:	2648           	moveal %a0,%a3
     254:	2d4b 000e      	movel %a3,%fp@(14)
     258:	4cdf 1880      	moveml %sp@+,%d7/%a3-%a4
     25c:	4e5e           	unlk %fp
     25e:	205f           	moveal %sp@+,%a0
     260:	5c4f           	addqw #6,%sp
     262:	4ed0           	jmp %a0@
     264:	4e56 fffa      	linkw %fp,#-6
     268:	48e7 0308      	moveml %d6-%d7/%a4,%sp@-
     26c:	286e 0008      	moveal %fp@(8),%a4
     270:	200c           	movel %a4,%d0
     272:	6602           	bnes 0x276
     274:	602a           	bras 0x2a0
     276:	2054           	moveal %a4@,%a0
     278:	3c10           	movew %a0@,%d6
     27a:	3d46 fffa      	movew %d6,%fp@(-6)
     27e:	4247           	clrw %d7
     280:	6012           	bras 0x294
     282:	2054           	moveal %a4@,%a0
     284:	2007           	movel %d7,%d0
     286:	e540           	aslw #2,%d0
     288:	2f30 0002      	movel %a0@(2,%d0:w),%sp@-
     28c:	4eba fe54      	jsr %pc@(0xe2)
     290:	5247           	addqw #1,%d7
     292:	6906           	bvss 0x29a
     294:	be6e fffa      	cmpw %fp@(-6),%d7
     298:	6fe8           	bles 0x282
     29a:	2f0c           	movel %a4,%sp@-
     29c:	4eba fe44      	jsr %pc@(0xe2)
     2a0:	4cdf 10c0      	moveml %sp@+,%d6-%d7/%a4
     2a4:	4e5e           	unlk %fp
     2a6:	2e9f           	movel %sp@+,%sp@
     2a8:	4e75           	rts
     2aa:	4e56 fffc      	linkw %fp,#-4
     2ae:	42a7           	clrl %sp@-
     2b0:	2f3a 0026      	movel %pc@(0x2d8),%sp@-
     2b4:	3f2e 0008      	movew %fp@(8),%sp@-
     2b8:	a9a0           	_GetResource
     2ba:	2d5f fffc      	movel %sp@+,%fp@(-4)
     2be:	206e fffc      	moveal %fp@(-4),%a0
     2c2:	2050           	moveal %a0@,%a0
     2c4:	226e 000a      	moveal %fp@(10),%a1
     2c8:	700e           	moveq #14,%d0
     2ca:	22d8           	movel %a0@+,%a1@+
     2cc:	5340           	subqw #1,%d0
     2ce:	6efa           	bgts 0x2ca
     2d0:	4e5e           	unlk %fp
     2d2:	205f           	moveal %sp@+,%a0
     2d4:	5c4f           	addqw #6,%sp
     2d6:	4ed0           	jmp %a0@
     2d8:	5645           	addqw #3,%d5
     2da:	494e           	.short 0x494e
     2dc:	4e56 fff6      	linkw %fp,#-10
     2e0:	48e7 0308      	moveml %d6-%d7/%a4,%sp@-
     2e4:	4267           	clrw %sp@-
     2e6:	a99b           	_SetResLoad
     2e8:	4267           	clrw %sp@-
     2ea:	2f3a 003e      	movel %pc@(0x32a),%sp@-
     2ee:	a99c           	_CountResources
     2f0:	3c1f           	movew %sp@+,%d6
     2f2:	3d46 fff6      	movew %d6,%fp@(-10)
     2f6:	7e01           	moveq #1,%d7
     2f8:	6018           	bras 0x312
     2fa:	42a7           	clrl %sp@-
     2fc:	2f3a 002c      	movel %pc@(0x32a),%sp@-
     300:	3f07           	movew %d7,%sp@-
     302:	a99d           	_GetIndResource
     304:	285f           	moveal %sp@+,%a4
     306:	200c           	movel %a4,%d0
     308:	6704           	beqs 0x30e
     30a:	2f0c           	movel %a4,%sp@-
     30c:	a9a3           	_ReleaseResource
     30e:	5247           	addqw #1,%d7
     310:	6906           	bvss 0x318
     312:	be6e fff6      	cmpw %fp@(-10),%d7
     316:	6fe2           	bles 0x2fa
     318:	1f3c 0001      	moveb #1,%sp@-
     31c:	a99b           	_SetResLoad
     31e:	4cdf 10c0      	moveml %sp@+,%d6-%d7/%a4
     322:	4e5e           	unlk %fp
     324:	205f           	moveal %sp@+,%a0
     326:	544f           	addqw #2,%sp
     328:	4ed0           	jmp %a0@
     32a:	5645           	addqw #3,%d5
     32c:	494e           	.short 0x494e
     32e:	4e56 fffe      	linkw %fp,#-2
     332:	48e7 0108      	moveml %d7/%a4,%sp@-
     336:	286e 0008      	moveal %fp@(8),%a4
     33a:	7000           	moveq #0,%d0
     33c:	41ec ff00      	lea %a4@(-256),%a0
     340:	1230 0000      	moveb %a0@(0,%d0:w),%d1
     344:	0241 00ff      	andiw #255,%d1
     348:	1e01           	moveb %d1,%d7
     34a:	4887           	extw %d7
     34c:	2007           	movel %d7,%d0
     34e:	5240           	addqw #1,%d0
     350:	1e00           	moveb %d0,%d7
     352:	4887           	extw %d7
     354:	2007           	movel %d7,%d0
     356:	41ec ff00      	lea %a4@(-256),%a0
     35a:	11ae 000d 0000 	moveb %fp@(13),%a0@(0,%d0:w)
     360:	7000           	moveq #0,%d0
     362:	4887           	extw %d7
     364:	41ec ff00      	lea %a4@(-256),%a0
     368:	1187 0000      	moveb %d7,%a0@(0,%d0:w)
     36c:	4cdf 1080      	moveml %sp@+,%d7/%a4
     370:	4e5e           	unlk %fp
     372:	205f           	moveal %sp@+,%a0
     374:	5c4f           	addqw #6,%sp
     376:	4ed0           	jmp %a0@
     378:	4e56 0000      	linkw %fp,#0
     37c:	302e 000c      	movew %fp@(12),%d0
     380:	d07c 0030      	addw #48,%d0
     384:	3f00           	movew %d0,%sp@-
     386:	2f2e 0008      	movel %fp@(8),%sp@-
     38a:	4eba ffa2      	jsr %pc@(0x32e)
     38e:	4e5e           	unlk %fp
     390:	205f           	moveal %sp@+,%a0
     392:	5c4f           	addqw #6,%sp
     394:	4ed0           	jmp %a0@
     396:	4e56 fffe      	linkw %fp,#-2
     39a:	2f07           	movel %d7,%sp@-
     39c:	302e 000e      	movew %fp@(14),%d0
     3a0:	48c0           	extl %d0
     3a2:	81fc 000a      	divsw #10,%d0
     3a6:	3e00           	movew %d0,%d7
     3a8:	4a47           	tstw %d7
     3aa:	57c0           	seq %d0
     3ac:	6614           	bnes 0x3c2
     3ae:	c02e 000c      	andb %fp@(12),%d0
     3b2:	670e           	beqs 0x3c2
     3b4:	3f3c 0020      	movew #32,%sp@-
     3b8:	2f2e 0008      	movel %fp@(8),%sp@-
     3bc:	4eba ff70      	jsr %pc@(0x32e)
     3c0:	600a           	bras 0x3cc
     3c2:	3f07           	movew %d7,%sp@-
     3c4:	2f2e 0008      	movel %fp@(8),%sp@-
     3c8:	4eba ffae      	jsr %pc@(0x378)
     3cc:	302e 000e      	movew %fp@(14),%d0
     3d0:	48c0           	extl %d0
     3d2:	81fc 000a      	divsw #10,%d0
     3d6:	4840           	swap %d0
     3d8:	4a40           	tstw %d0
     3da:	3f00           	movew %d0,%sp@-
     3dc:	2f2e 0008      	movel %fp@(8),%sp@-
     3e0:	4eba ff96      	jsr %pc@(0x378)
     3e4:	2e1f           	movel %sp@+,%d7
     3e6:	4e5e           	unlk %fp
     3e8:	205f           	moveal %sp@+,%a0
     3ea:	504f           	addqw #8,%sp
     3ec:	4ed0           	jmp %a0@
     3ee:	4e56 fefa      	linkw %fp,#-262
     3f2:	48e7 0700      	moveml %d5-%d7,%sp@-
     3f6:	422e ff00      	clrb %fp@(-256)
     3fa:	102e 0008      	moveb %fp@(8),%d0
     3fe:	4880           	extw %d0
     400:	5140           	subqw #8,%d0
     402:	6b00 0112      	bmiw 0x516
     406:	0c40 0006      	cmpiw #6,%d0
     40a:	6e00 010a      	bgtw 0x516
     40e:	e348           	lslw #1,%d0
     410:	303b 0006      	movew %pc@(0x418,%d0:w),%d0
     414:	4efb 0000      	jmp %pc@(0x416,%d0:w)
     418:	00b2 0010 00b2 	oril #1048754,%a2@(58,%d0:w)
     41e:	0058 
     420:	00b2 0010 00ee 	oril #1048814,%a2@(2e,%d1:w)
     426:	102e 
     428:	000b           	.short 0x000b
     42a:	4880           	extw %d0
     42c:	3f00           	movew %d0,%sp@-
     42e:	1f3c 0001      	moveb #1,%sp@-
     432:	2f0e           	movel %fp,%sp@-
     434:	4eba ff60      	jsr %pc@(0x396)
     438:	3f3c 003a      	movew #58,%sp@-
     43c:	2f0e           	movel %fp,%sp@-
     43e:	4eba feee      	jsr %pc@(0x32e)
     442:	102e 000c      	moveb %fp@(12),%d0
     446:	4880           	extw %d0
     448:	3f00           	movew %d0,%sp@-
     44a:	4267           	clrw %sp@-
     44c:	2f0e           	movel %fp,%sp@-
     44e:	4eba ff46      	jsr %pc@(0x396)
     452:	3f3c 002e      	movew #46,%sp@-
     456:	2f0e           	movel %fp,%sp@-
     458:	4eba fed4      	jsr %pc@(0x32e)
     45c:	102e 000d      	moveb %fp@(13),%d0
     460:	4880           	extw %d0
     462:	3f00           	movew %d0,%sp@-
     464:	2f0e           	movel %fp,%sp@-
     466:	4eba ff10      	jsr %pc@(0x378)
     46a:	6000 00aa      	braw 0x516
     46e:	302e 000c      	movew %fp@(12),%d0
     472:	48c0           	extl %d0
     474:	81fc 0064      	divsw #100,%d0
     478:	3e00           	movew %d0,%d7
     47a:	302e 000c      	movew %fp@(12),%d0
     47e:	48c0           	extl %d0
     480:	81fc 000a      	divsw #10,%d0
     484:	48c0           	extl %d0
     486:	81fc 000a      	divsw #10,%d0
     48a:	4840           	swap %d0
     48c:	4a40           	tstw %d0
     48e:	3c00           	movew %d0,%d6
     490:	302e 000c      	movew %fp@(12),%d0
     494:	48c0           	extl %d0
     496:	81fc 000a      	divsw #10,%d0
     49a:	4840           	swap %d0
     49c:	4a40           	tstw %d0
     49e:	3a00           	movew %d0,%d5
     4a0:	3f07           	movew %d7,%sp@-
     4a2:	1f3c 0001      	moveb #1,%sp@-
     4a6:	2f0e           	movel %fp,%sp@-
     4a8:	4eba feec      	jsr %pc@(0x396)
     4ac:	3f06           	movew %d6,%sp@-
     4ae:	2f0e           	movel %fp,%sp@-
     4b0:	4eba fec6      	jsr %pc@(0x378)
     4b4:	3f3c 002e      	movew #46,%sp@-
     4b8:	2f0e           	movel %fp,%sp@-
     4ba:	4eba fe72      	jsr %pc@(0x32e)
     4be:	3f05           	movew %d5,%sp@-
     4c0:	2f0e           	movel %fp,%sp@-
     4c2:	4eba feb4      	jsr %pc@(0x378)
     4c6:	604e           	bras 0x516
     4c8:	102e 000d      	moveb %fp@(13),%d0
     4cc:	4880           	extw %d0
     4ce:	48c0           	extl %d0
     4d0:	81fc 000a      	divsw #10,%d0
     4d4:	3f00           	movew %d0,%sp@-
     4d6:	1f3c 0001      	moveb #1,%sp@-
     4da:	2f0e           	movel %fp,%sp@-
     4dc:	4eba feb8      	jsr %pc@(0x396)
     4e0:	3f3c 002e      	movew #46,%sp@-
     4e4:	2f0e           	movel %fp,%sp@-
     4e6:	4eba fe46      	jsr %pc@(0x32e)
     4ea:	102e 000d      	moveb %fp@(13),%d0
     4ee:	4880           	extw %d0
     4f0:	48c0           	extl %d0
     4f2:	81fc 000a      	divsw #10,%d0
     4f6:	4840           	swap %d0
     4f8:	4a40           	tstw %d0
     4fa:	3f00           	movew %d0,%sp@-
     4fc:	2f0e           	movel %fp,%sp@-
     4fe:	4eba fe78      	jsr %pc@(0x378)
     502:	6012           	bras 0x516
     504:	102e 000d      	moveb %fp@(13),%d0
     508:	4880           	extw %d0
     50a:	3f00           	movew %d0,%sp@-
     50c:	1f3c 0001      	moveb #1,%sp@-
     510:	2f0e           	movel %fp,%sp@-
     512:	4eba fe82      	jsr %pc@(0x396)
     516:	206e 000e      	moveal %fp@(14),%a0
     51a:	43ee ff00      	lea %fp@(-256),%a1
     51e:	7040           	moveq #64,%d0
     520:	20d9           	movel %a1@+,%a0@+
     522:	5340           	subqw #1,%d0
     524:	6efa           	bgts 0x520
     526:	4cdf 00e0      	moveml %sp@+,%d5-%d7
     52a:	4e5e           	unlk %fp
     52c:	205f           	moveal %sp@+,%a0
     52e:	5c4f           	addqw #6,%sp
     530:	4ed0           	jmp %a0@
     532:	4e56 fe00      	linkw %fp,#-512
     536:	486e fe00      	pea %fp@(-512)
     53a:	2f2e 000e      	movel %fp@(14),%sp@-
     53e:	1f2e 000c      	moveb %fp@(12),%sp@-
     542:	4eba feaa      	jsr %pc@(0x3ee)
     546:	205f           	moveal %sp@+,%a0
     548:	43ee ff00      	lea %fp@(-256),%a1
     54c:	7040           	moveq #64,%d0
     54e:	22d8           	movel %a0@+,%a1@+
     550:	5340           	subqw #1,%d0
     552:	6efa           	bgts 0x54e
     554:	3f2e 000a      	movew %fp@(10),%sp@-
     558:	3f2e 0008      	movew %fp@(8),%sp@-
     55c:	a893           	_MoveTo
     55e:	486e ff00      	pea %fp@(-256)
     562:	a884           	_DrawString
     564:	4e5e           	unlk %fp
     566:	205f           	moveal %sp@+,%a0
     568:	defc 000a      	addaw #10,%sp
     56c:	4ed0           	jmp %a0@
     56e:	4e56 0000      	linkw %fp,#0
     572:	48e7 3f38      	moveml %d2-%d7/%a2-%a4,%sp@-
     576:	286e 0008      	moveal %fp@(8),%a4
     57a:	4cee 0a00 000c 	moveml %fp@(12),%a1/%a3
     580:	2054           	moveal %a4@,%a0
     582:	4c99 00cc      	movemw %a1@+,%d2-%d3/%d6-%d7
     586:	3006           	movew %d6,%d0
     588:	d040           	addw %d0,%d0
     58a:	c0c7           	muluw %d7,%d0
     58c:	d46e 0014      	addw %fp@(20),%d2
     590:	d66e 0016      	addw %fp@(22),%d3
     594:	6c0e           	bges 0x5a4
     596:	3806           	movew %d6,%d4
     598:	d844           	addw %d4,%d4
     59a:	c9c3           	mulsw %d3,%d4
     59c:	92c4           	subaw %d4,%a1
     59e:	de43           	addw %d3,%d7
     5a0:	6f3e           	bles 0x5e0
     5a2:	4243           	clrw %d3
     5a4:	382c 000a      	movew %a4@(10),%d4
     5a8:	9843           	subw %d3,%d4
     5aa:	be44           	cmpw %d4,%d7
     5ac:	6f04           	bles 0x5b2
     5ae:	3e04           	movew %d4,%d7
     5b0:	6f2e           	bles 0x5e0
     5b2:	3203           	movew %d3,%d1
     5b4:	c2ec 0004      	muluw %a4@(4),%d1
     5b8:	d1c1           	addal %d1,%a0
     5ba:	4284           	clrl %d4
     5bc:	3a06           	movew %d6,%d5
     5be:	4845           	swap %d5
     5c0:	3802           	movew %d2,%d4
     5c2:	0244 000f      	andiw #15,%d4
     5c6:	6604           	bnes 0x5cc
     5c8:	08c4 0011      	bset #17,%d4
     5cc:	e842           	asrw #4,%d2
     5ce:	6c16           	bges 0x5e6
     5d0:	08c4 0010      	bset #16,%d4
     5d4:	92c2           	subaw %d2,%a1
     5d6:	92c2           	subaw %d2,%a1
     5d8:	dc42           	addw %d2,%d6
     5da:	6d04           	blts 0x5e0
     5dc:	4242           	clrw %d2
     5de:	6006           	bras 0x5e6
     5e0:	36fc ffff      	movew #-1,%a3@+
     5e4:	6058           	bras 0x63e
     5e6:	322c 0004      	movew %a4@(4),%d1
     5ea:	3601           	movew %d1,%d3
     5ec:	e241           	asrw #1,%d1
     5ee:	9242           	subw %d2,%d1
     5f0:	bc41           	cmpw %d1,%d6
     5f2:	6d08           	blts 0x5fc
     5f4:	08c4 0011      	bset #17,%d4
     5f8:	3c01           	movew %d1,%d6
     5fa:	6fe4           	bles 0x5e0
     5fc:	d442           	addw %d2,%d2
     5fe:	d0c2           	addaw %d2,%a0
     600:	2449           	moveal %a1,%a2
     602:	d4c0           	addaw %d0,%a2
     604:	2205           	movel %d5,%d1
     606:	4841           	swap %d1
     608:	9246           	subw %d6,%d1
     60a:	3a01           	movew %d1,%d5
     60c:	da41           	addw %d1,%d5
     60e:	9646           	subw %d6,%d3
     610:	9646           	subw %d6,%d3
     612:	3403           	movew %d3,%d2
     614:	5347           	subqw #1,%d7
     616:	4893 00c0      	movemw %d6-%d7,%a3@
     61a:	2748 0004      	movel %a0,%a3@(4)
     61e:	0804 0011      	btst #17,%d4
     622:	6702           	beqs 0x626
     624:	5353           	subqw #1,%a3@
     626:	504b           	addqw #8,%a3
     628:	5346           	subqw #1,%d6
     62a:	4842           	swap %d2
     62c:	4845           	swap %d5
     62e:	611c           	bsrs 0x64c
     630:	4845           	swap %d5
     632:	4842           	swap %d2
     634:	d2c5           	addaw %d5,%a1
     636:	d4c5           	addaw %d5,%a2
     638:	d0c2           	addaw %d2,%a0
     63a:	51cf ffee      	dbf %d7,0x62a
     63e:	4cdf 1cfc      	moveml %sp@+,%d2-%d7/%a2-%a4
     642:	4e5e           	unlk %fp
     644:	205f           	moveal %sp@+,%a0
     646:	defc 0010      	addaw #16,%sp
     64a:	4ed0           	jmp %a0@
     64c:	3a06           	movew %d6,%d5
     64e:	4283           	clrl %d3
     650:	0804 0010      	btst #16,%d4
     654:	670e           	beqs 0x664
     656:	3629 fffe      	movew %a1@(-2),%d3
     65a:	4843           	swap %d3
     65c:	362a fffe      	movew %a2@(-2),%d3
     660:	4a45           	tstw %d5
     662:	6d24           	blts 0x688
     664:	2003           	movel %d3,%d0
     666:	4843           	swap %d3
     668:	2203           	movel %d3,%d1
     66a:	3019           	movew %a1@+,%d0
     66c:	321a           	movew %a2@+,%d1
     66e:	3600           	movew %d0,%d3
     670:	4843           	swap %d3
     672:	3601           	movew %d1,%d3
     674:	e8b8           	rorl %d4,%d0
     676:	e8b9           	rorl %d4,%d1
     678:	3410           	movew %a0@,%d2
     67a:	36c2           	movew %d2,%a3@+
     67c:	4641           	notw %d1
     67e:	c441           	andw %d1,%d2
     680:	8440           	orw %d0,%d2
     682:	30c2           	movew %d2,%a0@+
     684:	51cd ffde      	dbf %d5,0x664
     688:	0804 0011      	btst #17,%d4
     68c:	661a           	bnes 0x6a8
     68e:	2003           	movel %d3,%d0
     690:	4843           	swap %d3
     692:	2203           	movel %d3,%d1
     694:	4240           	clrw %d0
     696:	4241           	clrw %d1
     698:	e8b8           	rorl %d4,%d0
     69a:	e8b9           	rorl %d4,%d1
     69c:	3410           	movew %a0@,%d2
     69e:	36c2           	movew %d2,%a3@+
     6a0:	4641           	notw %d1
     6a2:	c441           	andw %d1,%d2
     6a4:	8440           	orw %d0,%d2
     6a6:	3082           	movew %d2,%a0@
     6a8:	4e75           	rts
     6aa:	201f           	movel %sp@+,%d0
     6ac:	2057           	moveal %sp@,%a0
     6ae:	2e80           	movel %d0,%sp@
     6b0:	48e7 3000      	moveml %d2-%d3,%sp@-
     6b4:	4c98 0009      	movemw %a0@+,%d0/%d3
     6b8:	4a40           	tstw %d0
     6ba:	6d1c           	blts 0x6d8
     6bc:	2258           	moveal %a0@+,%a1
     6be:	3200           	movew %d0,%d1
     6c0:	3438 0106      	movew 0x106,%d2
     6c4:	9440           	subw %d0,%d2
     6c6:	9440           	subw %d0,%d2
     6c8:	5542           	subqw #2,%d2
     6ca:	32d8           	movew %a0@+,%a1@+
     6cc:	51c8 fffc      	dbf %d0,0x6ca
     6d0:	d2c2           	addaw %d2,%a1
     6d2:	3001           	movew %d1,%d0
     6d4:	51cb fff4      	dbf %d3,0x6ca
     6d8:	4cdf 000c      	moveml %sp@+,%d2-%d3
     6dc:	4e75           	rts
     6de:	4e56 0000      	linkw %fp,#0
     6e2:	48e7 3f38      	moveml %d2-%d7/%a2-%a4,%sp@-
     6e6:	286e 0008      	moveal %fp@(8),%a4
     6ea:	4cee 0a00 000c 	moveml %fp@(12),%a1/%a3
     6f0:	2054           	moveal %a4@,%a0
     6f2:	4c99 00cc      	movemw %a1@+,%d2-%d3/%d6-%d7
     6f6:	d46e 0014      	addw %fp@(20),%d2
     6fa:	d66e 0016      	addw %fp@(22),%d3
     6fe:	3743 0004      	movew %d3,%a3@(4)
     702:	6c0e           	bges 0x712
     704:	3806           	movew %d6,%d4
     706:	d844           	addw %d4,%d4
     708:	c9c3           	mulsw %d3,%d4
     70a:	92c4           	subaw %d4,%a1
     70c:	de43           	addw %d3,%d7
     70e:	6f3e           	bles 0x74e
     710:	4243           	clrw %d3
     712:	382c 000a      	movew %a4@(10),%d4
     716:	9843           	subw %d3,%d4
     718:	be44           	cmpw %d4,%d7
     71a:	6f04           	bles 0x720
     71c:	3e04           	movew %d4,%d7
     71e:	6f2e           	bles 0x74e
     720:	3203           	movew %d3,%d1
     722:	c2ec 0004      	muluw %a4@(4),%d1
     726:	d1c1           	addal %d1,%a0
     728:	4284           	clrl %d4
     72a:	3a06           	movew %d6,%d5
     72c:	4845           	swap %d5
     72e:	3802           	movew %d2,%d4
     730:	0244 000f      	andiw #15,%d4
     734:	6604           	bnes 0x73a
     736:	08c4 0011      	bset #17,%d4
     73a:	e842           	asrw #4,%d2
     73c:	6c16           	bges 0x754
     73e:	08c4 0010      	bset #16,%d4
     742:	92c2           	subaw %d2,%a1
     744:	92c2           	subaw %d2,%a1
     746:	dc42           	addw %d2,%d6
     748:	6d04           	blts 0x74e
     74a:	4242           	clrw %d2
     74c:	6006           	bras 0x754
     74e:	36fc ffff      	movew #-1,%a3@+
     752:	6052           	bras 0x7a6
     754:	322c 0004      	movew %a4@(4),%d1
     758:	3601           	movew %d1,%d3
     75a:	e241           	asrw #1,%d1
     75c:	9242           	subw %d2,%d1
     75e:	bc41           	cmpw %d1,%d6
     760:	6d08           	blts 0x76a
     762:	08c4 0011      	bset #17,%d4
     766:	3c01           	movew %d1,%d6
     768:	6fe4           	bles 0x74e
     76a:	d442           	addw %d2,%d2
     76c:	d0c2           	addaw %d2,%a0
     76e:	2205           	movel %d5,%d1
     770:	4841           	swap %d1
     772:	9246           	subw %d6,%d1
     774:	3a01           	movew %d1,%d5
     776:	da41           	addw %d1,%d5
     778:	9646           	subw %d6,%d3
     77a:	9646           	subw %d6,%d3
     77c:	3403           	movew %d3,%d2
     77e:	5347           	subqw #1,%d7
     780:	4893 00c0      	movemw %d6-%d7,%a3@
     784:	2748 0006      	movel %a0,%a3@(6)
     788:	0804 0011      	btst #17,%d4
     78c:	6702           	beqs 0x790
     78e:	5353           	subqw #1,%a3@
     790:	5346           	subqw #1,%d6
     792:	4842           	swap %d2
     794:	4845           	swap %d5
     796:	611c           	bsrs 0x7b4
     798:	4845           	swap %d5
     79a:	4842           	swap %d2
     79c:	d2c5           	addaw %d5,%a1
     79e:	d4c5           	addaw %d5,%a2
     7a0:	d0c2           	addaw %d2,%a0
     7a2:	51cf ffee      	dbf %d7,0x792
     7a6:	4cdf 1cfc      	moveml %sp@+,%d2-%d7/%a2-%a4
     7aa:	4e5e           	unlk %fp
     7ac:	205f           	moveal %sp@+,%a0
     7ae:	defc 0010      	addaw #16,%sp
     7b2:	4ed0           	jmp %a0@
     7b4:	3a06           	movew %d6,%d5
     7b6:	4283           	clrl %d3
     7b8:	0804 0010      	btst #16,%d4
     7bc:	670e           	beqs 0x7cc
     7be:	3629 fffe      	movew %a1@(-2),%d3
     7c2:	4843           	swap %d3
     7c4:	363c ffff      	movew #-1,%d3
     7c8:	4a45           	tstw %d5
     7ca:	6d24           	blts 0x7f0
     7cc:	2003           	movel %d3,%d0
     7ce:	4843           	swap %d3
     7d0:	2203           	movel %d3,%d1
     7d2:	3019           	movew %a1@+,%d0
     7d4:	323c ffff      	movew #-1,%d1
     7d8:	3600           	movew %d0,%d3
     7da:	4843           	swap %d3
     7dc:	3601           	movew %d1,%d3
     7de:	e8b8           	rorl %d4,%d0
     7e0:	e8b9           	rorl %d4,%d1
     7e2:	3410           	movew %a0@,%d2
     7e4:	4641           	notw %d1
     7e6:	c441           	andw %d1,%d2
     7e8:	8440           	orw %d0,%d2
     7ea:	30c2           	movew %d2,%a0@+
     7ec:	51cd ffde      	dbf %d5,0x7cc
     7f0:	0804 0011      	btst #17,%d4
     7f4:	6618           	bnes 0x80e
     7f6:	2003           	movel %d3,%d0
     7f8:	4843           	swap %d3
     7fa:	2203           	movel %d3,%d1
     7fc:	4240           	clrw %d0
     7fe:	4241           	clrw %d1
     800:	e8b8           	rorl %d4,%d0
     802:	e8b9           	rorl %d4,%d1
     804:	3410           	movew %a0@,%d2
     806:	4641           	notw %d1
     808:	c441           	andw %d1,%d2
     80a:	8440           	orw %d0,%d2
     80c:	3082           	movew %d2,%a0@
     80e:	4e75           	rts
     810:	201f           	movel %sp@+,%d0
     812:	2057           	moveal %sp@,%a0
     814:	2e80           	movel %d0,%sp@
     816:	48e7 3e00      	moveml %d2-%d6,%sp@-
     81a:	4c98 0019      	movemw %a0@+,%d0/%d3-%d4
     81e:	4a40           	tstw %d0
     820:	6d32           	blts 0x854
     822:	2258           	moveal %a0@+,%a1
     824:	3200           	movew %d0,%d1
     826:	41f8 0a3c      	lea 0xa3c,%a0
     82a:	3438 0106      	movew 0x106,%d2
     82e:	9440           	subw %d0,%d2
     830:	9440           	subw %d0,%d2
     832:	5542           	subqw #2,%d2
     834:	0244 0007      	andiw #7,%d4
     838:	1a30 4000      	moveb %a0@(0,%d4:w),%d5
     83c:	1c05           	moveb %d5,%d6
     83e:	e15d           	rolw #8,%d5
     840:	1a06           	moveb %d6,%d5
     842:	32c5           	movew %d5,%a1@+
     844:	51c8 fffc      	dbf %d0,0x842
     848:	d2c2           	addaw %d2,%a1
     84a:	3001           	movew %d1,%d0
     84c:	0644 0001      	addiw #1,%d4
     850:	51cb ffe2      	dbf %d3,0x834
     854:	4cdf 007c      	moveml %sp@+,%d2-%d6
     858:	4e75           	rts
     85a:	206f 0004      	moveal %sp@(4),%a0
     85e:	43f8 0834      	lea 0x834,%a1
     862:	22d8           	movel %a0@+,%a1@+
     864:	22d8           	movel %a0@+,%a1@+
     866:	4cdf 0300      	moveml %sp@+,%a0-%a1
     86a:	4ed0           	jmp %a0@
     86c:	202f 0004      	movel %sp@(4),%d0
     870:	41f8 0828      	lea 0x828,%a0
     874:	20c0           	movel %d0,%a0@+
     876:	20c0           	movel %d0,%a0@+
     878:	20c0           	movel %d0,%a0@+
     87a:	11fc 0001 08ce 	moveb #1,0x8ce
     880:	4cdf 0300      	moveml %sp@+,%a0-%a1
     884:	4ed0           	jmp %a0@
     886:	4e56 0000      	linkw %fp,#0
     88a:	48e7 3f00      	moveml %d2-%d7,%sp@-
     88e:	4cee 0300 0008 	moveml %fp@(8),%a0-%a1
     894:	3810           	movew %a0@,%d4
     896:	4204           	clrb %d4
     898:	0804 000b      	btst #11,%d4
     89c:	6622           	bnes 0x8c0
     89e:	2019           	movel %a1@+,%d0
     8a0:	614a           	bsrs 0x8ec
     8a2:	6148           	bsrs 0x8ec
     8a4:	0804 0009      	btst #9,%d4
     8a8:	670c           	beqs 0x8b6
     8aa:	1004           	moveb %d4,%d0
     8ac:	0240 0003      	andiw #3,%d0
     8b0:	6704           	beqs 0x8b6
     8b2:	44a9 ffe8      	negl %a1@(-24)
     8b6:	0804 000a      	btst #10,%d4
     8ba:	6708           	beqs 0x8c4
     8bc:	e904           	aslb #4,%d4
     8be:	601c           	bras 0x8dc
     8c0:	d2fc 001c      	addaw #28,%a1
     8c4:	2019           	movel %a1@+,%d0
     8c6:	6124           	bsrs 0x8ec
     8c8:	6122           	bsrs 0x8ec
     8ca:	0804 0008      	btst #8,%d4
     8ce:	670c           	beqs 0x8dc
     8d0:	1004           	moveb %d4,%d0
     8d2:	0240 0003      	andiw #3,%d0
     8d6:	6704           	beqs 0x8dc
     8d8:	44a9 ffe8      	negl %a1@(-24)
     8dc:	3084           	movew %d4,%a0@
     8de:	4cdf 00fc      	moveml %sp@+,%d2-%d7
     8e2:	4e5e           	unlk %fp
     8e4:	205f           	moveal %sp@+,%a0
     8e6:	defc 0008      	addaw #8,%sp
     8ea:	4ed0           	jmp %a0@
     8ec:	e504           	aslb #2,%d4
     8ee:	4cd9 000e      	moveml %a1@+,%d1-%d3
     8f2:	d081           	addl %d1,%d0
     8f4:	b082           	cmpl %d2,%d0
     8f6:	6c06           	bges 0x8fe
     8f8:	2002           	movel %d2,%d0
     8fa:	08c4 0000      	bset #0,%d4
     8fe:	b083           	cmpl %d3,%d0
     900:	6f06           	bles 0x908
     902:	2003           	movel %d3,%d0
     904:	08c4 0001      	bset #1,%d4
     908:	2340 fff4      	movel %d0,%a1@(-12)
     90c:	4e75           	rts
     90e:	4e56 0000      	linkw %fp,#0
     912:	422d fb83      	clrb %a5@(-1149)
     916:	4eba f712      	jsr %pc@(0x2a)
     91a:	486d febe      	pea %a5@(-322)
     91e:	4eba ff3a      	jsr %pc@(0x85a)
     922:	41ed fec6      	lea %a5@(-314),%a0
     926:	2f08           	movel %a0,%sp@-
     928:	a873           	_SetPort
     92a:	102e 0008      	moveb %fp@(8),%d0
     92e:	670c           	beqs 0x93c
     930:	486d fc36      	pea %a5@(-970)
     934:	a87c           	_BackPat
     936:	486d fed6      	pea %a5@(-298)
     93a:	a8a3           	_EraseRect
     93c:	42a7           	clrl %sp@-
     93e:	3f2e 000a      	movew %fp@(10),%sp@-
     942:	42a7           	clrl %sp@-
     944:	70ff           	moveq #-1,%d0
     946:	2f00           	movel %d0,%sp@-
     948:	a97c           	_GetNewDialog
     94a:	2b5f fe06      	movel %sp@+,%a5@(-506)
     94e:	a850           	_InitCursor
     950:	4e5e           	unlk %fp
     952:	2e9f           	movel %sp@+,%sp@
     954:	4e75           	rts
     956:	4e56 fffe      	linkw %fp,#-2
     95a:	102d fb83      	moveb %a5@(-1149),%d0
     95e:	6702           	beqs 0x962
     960:	60f8           	bras 0x95a
     962:	1b6d fe04 fe05 	moveb %a5@(-508),%a5@(-507)
     968:	3f3c ffef      	movew #-17,%sp@-
     96c:	31df 0144      	movew %sp@+,0x144
     970:	3f3c ffff      	movew #-1,%sp@-
     974:	4267           	clrw %sp@-
     976:	201f           	movel %sp@+,%d0
     978:	a032           	_FlushEvents
     97a:	102d fe03      	moveb %a5@(-509),%d0
     97e:	670c           	beqs 0x98c
     980:	1f3c 0001      	moveb #1,%sp@-
     984:	4eba 00c0      	jsr %pc@(0xa46)
     988:	6000 00a0      	braw 0xa2a
     98c:	102d fe02      	moveb %a5@(-510),%d0
     990:	670c           	beqs 0x99e
     992:	1f3c 0001      	moveb #1,%sp@-
     996:	3f3c 0258      	movew #600,%sp@-
     99a:	4ead 0042      	jsr %a5@(66)  ; -> CODE 1 + 0x7a2
     99e:	4eba f68a      	jsr %pc@(0x2a)
     9a2:	102d fdfc      	moveb %a5@(-516),%d0
     9a6:	4880           	extw %d0
     9a8:	5240           	addqw #1,%d0
     9aa:	1b40 fdfc      	moveb %d0,%a5@(-516)
     9ae:	102d fdfc      	moveb %a5@(-516),%d0
     9b2:	b02d fdfd      	cmpb %a5@(-515),%d0
     9b6:	6e02           	bgts 0x9ba
     9b8:	6070           	bras 0xa2a
     9ba:	1b7c 0001 fdfc 	moveb #1,%a5@(-516)
     9c0:	102d fdfa      	moveb %a5@(-518),%d0
     9c4:	4880           	extw %d0
     9c6:	5240           	addqw #1,%d0
     9c8:	1b40 fdfa      	moveb %d0,%a5@(-518)
     9cc:	102d fdfa      	moveb %a5@(-518),%d0
     9d0:	b02d fdfb      	cmpb %a5@(-517),%d0
     9d4:	5fc0           	sle %d0
     9d6:	6e08           	bgts 0x9e0
     9d8:	c02d fe02      	andb %a5@(-510),%d0
     9dc:	6702           	beqs 0x9e0
     9de:	604a           	bras 0xa2a
     9e0:	102d fe02      	moveb %a5@(-510),%d0
     9e4:	670e           	beqs 0x9f4
     9e6:	1b7c 0001 fe03 	moveb #1,%a5@(-509)
     9ec:	1b7c 0001 fe01 	moveb #1,%a5@(-511)
     9f2:	6028           	bras 0xa1c
     9f4:	3f3c 0384      	movew #900,%sp@-
     9f8:	4267           	clrw %sp@-
     9fa:	4eba ff12      	jsr %pc@(0x90e)
     9fe:	42a7           	clrl %sp@-
     a00:	486e fffe      	pea %fp@(-2)
     a04:	a991           	_ModalDialog
     a06:	2f2d fe06      	movel %a5@(-506),%sp@-
     a0a:	a983           	_DisposDialog
     a0c:	a852           	_HideCursor
     a0e:	0c6e 0001 fffe 	cmpiw #1,%fp@(-2)
     a14:	56c0           	sne %d0
     a16:	4400           	negb %d0
     a18:	1b40 fe03      	moveb %d0,%a5@(-509)
     a1c:	102d fe03      	moveb %a5@(-509),%d0
     a20:	6708           	beqs 0xa2a
     a22:	1f3c 0001      	moveb #1,%sp@-
     a26:	4eba 001e      	jsr %pc@(0xa46)
     a2a:	4e5e           	unlk %fp
     a2c:	4e75           	rts
     a2e:	4e56 0000      	linkw %fp,#0
     a32:	422d fe04      	clrb %a5@(-508)
     a36:	3f3c 012c      	movew #300,%sp@-
     a3a:	1f3c 0001      	moveb #1,%sp@-
     a3e:	4eba fece      	jsr %pc@(0x90e)
     a42:	4e5e           	unlk %fp
     a44:	4e75           	rts
     a46:	4e56 fff8      	linkw %fp,#-8
     a4a:	422d fdfc      	clrb %a5@(-516)
     a4e:	3f3c ffff      	movew #-1,%sp@-
     a52:	4267           	clrw %sp@-
     a54:	201f           	movel %sp@+,%d0
     a56:	a032           	_FlushEvents
     a58:	486d ffa8      	pea %a5@(-88)
     a5c:	a851           	_SetCursor
     a5e:	4eba f5ca      	jsr %pc@(0x2a)
     a62:	41ed fec6      	lea %a5@(-314),%a0
     a66:	2f08           	movel %a0,%sp@-
     a68:	a873           	_SetPort
     a6a:	1b6e 0008 fe04 	moveb %fp@(8),%a5@(-508)
     a70:	486d fc36      	pea %a5@(-970)
     a74:	4ead 006a      	jsr %a5@(106)  ; -> CODE 1 + 0x8fa
     a78:	102e 0008      	moveb %fp@(8),%d0
     a7c:	4880           	extw %d0
     a7e:	6b00 008e      	bmiw 0xb0e
     a82:	0c40 000e      	cmpiw #14,%d0
     a86:	6e00 0086      	bgtw 0xb0e
     a8a:	e348           	lslw #1,%d0
     a8c:	303b 0006      	movew %pc@(0xa94,%d0:w),%d0
     a90:	4efb 0000      	jmp %pc@(0xa92,%d0:w)
     a94:	0020 0026      	orib #38,%a0@-
     a98:	002e 0028 0034 	orib #40,%fp@(52)
     a9e:	003a           	.short 0x003a
     aa0:	0046 004c      	oriw #76,%d6
     aa4:	0058 0078      	oriw #120,%a0@+
     aa8:	0072 0052 006c 	oriw #82,%a2@(6c,%d0:w)
     aae:	005e 0040      	oriw #64,%fp@+
     ab2:	4eba ff7a      	jsr %pc@(0xa2e)
     ab6:	6056           	bras 0xb0e
     ab8:	6054           	bras 0xb0e
     aba:	4ead 030a      	jsr %a5@(778)  ; -> CODE 12 + 0x0
     abe:	604e           	bras 0xb0e
     ac0:	4ead 0372      	jsr %a5@(882)  ; -> CODE 19 + 0x0
     ac4:	6048           	bras 0xb0e
     ac6:	4ead 03b2      	jsr %a5@(946)  ; -> CODE 22 + 0x0
     aca:	6042           	bras 0xb0e
     acc:	4ead 039a      	jsr %a5@(922)  ; -> CODE 21 + 0x0
     ad0:	603c           	bras 0xb0e
     ad2:	4ead 03a2      	jsr %a5@(930)  ; -> CODE 21 + 0x1bc
     ad6:	6036           	bras 0xb0e
     ad8:	4ead 031a      	jsr %a5@(794)  ; -> CODE 13 + 0x0
     adc:	6030           	bras 0xb0e
     ade:	4ead 0362      	jsr %a5@(866)  ; -> CODE 18 + 0x0
     ae2:	602a           	bras 0xb0e
     ae4:	4ead 0352      	jsr %a5@(850)  ; -> CODE 17 + 0x0
     ae8:	6024           	bras 0xb0e
     aea:	4ead 032a      	jsr %a5@(810)  ; -> CODE 14 + 0x0
     aee:	601e           	bras 0xb0e
     af0:	4ead 034a      	jsr %a5@(842)  ; -> CODE 16 + 0x0
     af4:	41ed 034a      	lea %a5@(842),%a0  ; -> CODE 16 + 0x0
     af8:	2f08           	movel %a0,%sp@-
     afa:	a9f1           	_UnloadSeg
     afc:	6010           	bras 0xb0e
     afe:	4ead 02ca      	jsr %a5@(714)  ; -> CODE 7 + 0x59e
     b02:	600a           	bras 0xb0e
     b04:	4ead 02ca      	jsr %a5@(714)  ; -> CODE 7 + 0x59e
     b08:	6004           	bras 0xb0e
     b0a:	4ead 033a      	jsr %a5@(826)  ; -> CODE 15 + 0x0
     b0e:	4e5e           	unlk %fp
     b10:	205f           	moveal %sp@+,%a0
     b12:	544f           	addqw #2,%sp
     b14:	4ed0           	jmp %a0@
     b16:	4e56 fffe      	linkw %fp,#-2
     b1a:	42a7           	clrl %sp@-
     b1c:	486e fffe      	pea %fp@(-2)
     b20:	a991           	_ModalDialog
     b22:	0c6e 0001 fffe 	cmpiw #1,%fp@(-2)
     b28:	67f0           	beqs 0xb1a
     b2a:	2f2d fe06      	movel %a5@(-506),%sp@-
     b2e:	a983           	_DisposDialog
     b30:	302e fffe      	movew %fp@(-2),%d0
     b34:	5540           	subqw #2,%d0
     b36:	6b78           	bmis 0xbb0
     b38:	0c40 0007      	cmpiw #7,%d0
     b3c:	6e72           	bgts 0xbb0
     b3e:	e348           	lslw #1,%d0
     b40:	303b 0006      	movew %pc@(0xb48,%d0:w),%d0
     b44:	4efb 0000      	jmp %pc@(0xb46,%d0:w)
     b48:	003a           	.short 0x003a
     b4a:	0046 0054      	oriw #84,%d6
     b4e:	002e 0024 001a 	orib #36,%fp@(26)
     b54:	0062 0012      	oriw #18,%a2@-
     b58:	1b7c 0001 ffa7 	moveb #1,%a5@(-89)
     b5e:	6050           	bras 0xbb0
     b60:	1f3c 0007      	moveb #7,%sp@-
     b64:	4eba fee0      	jsr %pc@(0xa46)
     b68:	6046           	bras 0xbb0
     b6a:	1f3c 0004      	moveb #4,%sp@-
     b6e:	4eba fed6      	jsr %pc@(0xa46)
     b72:	603c           	bras 0xbb0
     b74:	1f3c 0002      	moveb #2,%sp@-
     b78:	4267           	clrw %sp@-
     b7a:	4ead 0312      	jsr %a5@(786)  ; -> CODE 12 + 0x1a
     b7e:	6030           	bras 0xbb0
     b80:	4267           	clrw %sp@-
     b82:	1f3c 0001      	moveb #1,%sp@-
     b86:	4ead 0312      	jsr %a5@(786)  ; -> CODE 12 + 0x1a
     b8a:	6024           	bras 0xbb0
     b8c:	1f3c 0001      	moveb #1,%sp@-
     b90:	1f3c 0001      	moveb #1,%sp@-
     b94:	4ead 0312      	jsr %a5@(786)  ; -> CODE 12 + 0x1a
     b98:	6016           	bras 0xbb0
     b9a:	1f3c 0002      	moveb #2,%sp@-
     b9e:	1f3c 0001      	moveb #1,%sp@-
     ba2:	4ead 0312      	jsr %a5@(786)  ; -> CODE 12 + 0x1a
     ba6:	6008           	bras 0xbb0
     ba8:	1f3c 0006      	moveb #6,%sp@-
     bac:	4eba fe98      	jsr %pc@(0xa46)
     bb0:	4e5e           	unlk %fp
     bb2:	4e75           	rts
     bb4:	4e56 fffe      	linkw %fp,#-2
     bb8:	2f07           	movel %d7,%sp@-
     bba:	102d fe01      	moveb %a5@(-511),%d0
     bbe:	670a           	beqs 0xbca
     bc0:	1f3c 0005      	moveb #5,%sp@-
     bc4:	4eba fe80      	jsr %pc@(0xa46)
     bc8:	606a           	bras 0xc34
     bca:	302d fdfe      	movew %a5@(-514),%d0
     bce:	7200           	moveq #0,%d1
     bd0:	b041           	cmpw %d1,%d0
     bd2:	675a           	beqs 0xc2e
     bd4:	4207           	clrb %d7
     bd6:	6050           	bras 0xc28
     bd8:	4887           	extw %d7
     bda:	3007           	movew %d7,%d0
     bdc:	6b18           	bmis 0xbf6
     bde:	b07c 000f      	cmpw #15,%d0
     be2:	6e12           	bgts 0xbf6
     be4:	41ed fe00      	lea %a5@(-512),%a0
     be8:	3200           	movew %d0,%d1
     bea:	e649           	lsrw #3,%d1
     bec:	4441           	negw %d1
     bee:	0130 10ff      	btst %d0,%a0@(ffffffffffffffff,%d1:w)
     bf2:	0a3c 0004      	eorib #4,%ccr
     bf6:	662e           	bnes 0xc26
     bf8:	3f2d fdfe      	movew %a5@(-514),%sp@-
     bfc:	3f3c 0002      	movew #2,%sp@-
     c00:	4887           	extw %d7
     c02:	3f07           	movew %d7,%sp@-
     c04:	4ead 014a      	jsr %a5@(330)  ; -> CODE 1 + 0x550
     c08:	4ead 0142      	jsr %a5@(322)  ; -> CODE 1 + 0x5e2
     c0c:	3f3c 0002      	movew #2,%sp@-
     c10:	4ead 0132      	jsr %a5@(306)  ; -> CODE 1 + 0x626
     c14:	3f3c 0002      	movew #2,%sp@-
     c18:	548f           	addql #2,%sp
     c1a:	3b5f fdfe      	movew %sp@+,%a5@(-514)
     c1e:	1f07           	moveb %d7,%sp@-
     c20:	4eba fe24      	jsr %pc@(0xa46)
     c24:	600e           	bras 0xc34
     c26:	5207           	addqb #1,%d7
     c28:	0c07 000e      	cmpib #14,%d7
     c2c:	6faa           	bles 0xbd8
     c2e:	4267           	clrw %sp@-
     c30:	4eba fe14      	jsr %pc@(0xa46)
     c34:	2e1f           	movel %sp@+,%d7
     c36:	4e5e           	unlk %fp
     c38:	4e75           	rts
     c3a:	4e56 0000      	linkw %fp,#0
     c3e:	41ed 0282      	lea %a5@(642),%a0  ; -> CODE 5 + 0x9c
     c42:	2f08           	movel %a0,%sp@-
     c44:	a9f1           	_UnloadSeg
     c46:	102d fe04      	moveb %a5@(-508),%d0
     c4a:	4880           	extw %d0
     c4c:	6b00 0082      	bmiw 0xcd0
     c50:	0c40 000e      	cmpiw #14,%d0
     c54:	6e7a           	bgts 0xcd0
     c56:	e348           	lslw #1,%d0
     c58:	303b 0006      	movew %pc@(0xc60,%d0:w),%d0
     c5c:	4efb 0000      	jmp %pc@(0xc5e,%d0:w)
     c60:	0020 0026      	orib #38,%a0@-
     c64:	0038 002c 003e 	orib #44,0x3e
     c6a:	0032 0044 004a 	orib #68,%a2@(4a,%d0:w)
     c70:	0056 006e      	oriw #110,%fp@
     c74:	0068 0050 0062 	oriw #80,%a0@(98)
     c7a:	005c 0032      	oriw #50,%a4@+
     c7e:	4eba fe96      	jsr %pc@(0xb16)
     c82:	604c           	bras 0xcd0
     c84:	4eba ff2e      	jsr %pc@(0xbb4)
     c88:	6046           	bras 0xcd0
     c8a:	4ead 0302      	jsr %a5@(770)  ; -> CODE 12 + 0x8c
     c8e:	6040           	bras 0xcd0
     c90:	4ead 03aa      	jsr %a5@(938)  ; -> CODE 21 + 0x26c
     c94:	603a           	bras 0xcd0
     c96:	4ead 037a      	jsr %a5@(890)  ; -> CODE 19 + 0x186
     c9a:	6034           	bras 0xcd0
     c9c:	4ead 03ba      	jsr %a5@(954)  ; -> CODE 22 + 0x78
     ca0:	602e           	bras 0xcd0
     ca2:	4ead 0322      	jsr %a5@(802)  ; -> CODE 13 + 0x8c
     ca6:	6028           	bras 0xcd0
     ca8:	4ead 036a      	jsr %a5@(874)  ; -> CODE 18 + 0x6f4
     cac:	6022           	bras 0xcd0
     cae:	4ead 035a      	jsr %a5@(858)  ; -> CODE 17 + 0xb2c
     cb2:	601c           	bras 0xcd0
     cb4:	4ead 0332      	jsr %a5@(818)  ; -> CODE 14 + 0x75c
     cb8:	6016           	bras 0xcd0
     cba:	4ead 02da      	jsr %a5@(730)  ; -> CODE 8 + 0xabe
     cbe:	6010           	bras 0xcd0
     cc0:	4ead 02d2      	jsr %a5@(722)  ; -> CODE 7 + 0x12dc
     cc4:	600a           	bras 0xcd0
     cc6:	4ead 02d2      	jsr %a5@(722)  ; -> CODE 7 + 0x12dc
     cca:	6004           	bras 0xcd0
     ccc:	4ead 0342      	jsr %a5@(834)  ; -> CODE 15 + 0xe54
     cd0:	41ed 035a      	lea %a5@(858),%a0  ; -> CODE 17 + 0xb2c
     cd4:	2f08           	movel %a0,%sp@-
     cd6:	a9f1           	_UnloadSeg
     cd8:	41ed 02d2      	lea %a5@(722),%a0  ; -> CODE 7 + 0x12dc
     cdc:	2f08           	movel %a0,%sp@-
     cde:	a9f1           	_UnloadSeg
     ce0:	41ed 0342      	lea %a5@(834),%a0  ; -> CODE 15 + 0xe54
     ce4:	2f08           	movel %a0,%sp@-
     ce6:	a9f1           	_UnloadSeg
     ce8:	41ed 0332      	lea %a5@(818),%a0  ; -> CODE 14 + 0x75c
     cec:	2f08           	movel %a0,%sp@-
     cee:	a9f1           	_UnloadSeg
     cf0:	41ed 02da      	lea %a5@(730),%a0  ; -> CODE 8 + 0xabe
     cf4:	2f08           	movel %a0,%sp@-
     cf6:	a9f1           	_UnloadSeg
     cf8:	41ed 0302      	lea %a5@(770),%a0  ; -> CODE 12 + 0x8c
     cfc:	2f08           	movel %a0,%sp@-
     cfe:	a9f1           	_UnloadSeg
     d00:	41ed 036a      	lea %a5@(874),%a0  ; -> CODE 18 + 0x6f4
     d04:	2f08           	movel %a0,%sp@-
     d06:	a9f1           	_UnloadSeg
     d08:	41ed 03aa      	lea %a5@(938),%a0  ; -> CODE 21 + 0x26c
     d0c:	2f08           	movel %a0,%sp@-
     d0e:	a9f1           	_UnloadSeg
     d10:	41ed 037a      	lea %a5@(890),%a0  ; -> CODE 19 + 0x186
     d14:	2f08           	movel %a0,%sp@-
     d16:	a9f1           	_UnloadSeg
     d18:	41ed 03ba      	lea %a5@(954),%a0  ; -> CODE 22 + 0x78
     d1c:	2f08           	movel %a0,%sp@-
     d1e:	a9f1           	_UnloadSeg
     d20:	41ed 0322      	lea %a5@(802),%a0  ; -> CODE 13 + 0x8c
     d24:	2f08           	movel %a0,%sp@-
     d26:	a9f1           	_UnloadSeg
     d28:	41ed 0292      	lea %a5@(658),%a0  ; -> CODE 6 + 0x84
     d2c:	2f08           	movel %a0,%sp@-
     d2e:	a9f1           	_UnloadSeg
     d30:	4e5e           	unlk %fp
     d32:	4e75           	rts
     d34:	4e56 fff6      	linkw %fp,#-10
     d38:	2f07           	movel %d7,%sp@-
     d3a:	4ead 0182      	jsr %a5@(386)  ; -> CODE 3 + 0x18
     d3e:	4247           	clrw %d7
     d40:	603c           	bras 0xd7e
     d42:	2007           	movel %d7,%d0
     d44:	41ed fe98      	lea %a5@(-360),%a0
     d48:	e540           	aslw #2,%d0
     d4a:	48e7 8080      	moveml %d0/%a0,%sp@-
     d4e:	42a7           	clrl %sp@-
     d50:	4ead 002a      	jsr %a5@(42)  ; -> CODE 1 + 0x684
     d54:	221f           	movel %sp@+,%d1
     d56:	4cdf 0101      	moveml %sp@+,%d0/%a0
     d5a:	b2b0 0000      	cmpl %a0@(0,%d0:w),%d1
     d5e:	6f10           	bles 0xd70
     d60:	2007           	movel %d7,%d0
     d62:	41ed fe98      	lea %a5@(-360),%a0
     d66:	e540           	aslw #2,%d0
     d68:	2f30 0000      	movel %a0@(0,%d0:w),%sp@-
     d6c:	4eba f392      	jsr %pc@(0x100)
     d70:	2007           	movel %d7,%d0
     d72:	41ed fe98      	lea %a5@(-360),%a0
     d76:	e540           	aslw #2,%d0
     d78:	42b0 0000      	clrl %a0@(0,%d0:w)
     d7c:	5247           	addqw #1,%d7
     d7e:	0c47 0001      	cmpiw #1,%d7
     d82:	6fbe           	bles 0xd42
     d84:	2f2d feba      	movel %a5@(-326),%sp@-
     d88:	4eba f4da      	jsr %pc@(0x264)
     d8c:	2f2d feb6      	movel %a5@(-330),%sp@-
     d90:	4eba f4d2      	jsr %pc@(0x264)
     d94:	2f2d feb2      	movel %a5@(-334),%sp@-
     d98:	4ead 00da      	jsr %a5@(218)  ; -> CODE 1 + 0x112
     d9c:	2f2d feb2      	movel %a5@(-334),%sp@-
     da0:	4ead 00d2      	jsr %a5@(210)  ; -> CODE 1 + 0x11c
     da4:	3f2e 0008      	movew %fp@(8),%sp@-
     da8:	4eba f532      	jsr %pc@(0x2dc)
     dac:	2f2d fe0e      	movel %a5@(-498),%sp@-
     db0:	4eba f34e      	jsr %pc@(0x100)
     db4:	3f2d fe0c      	movew %a5@(-500),%sp@-
     db8:	a99a           	_CloseResFile
     dba:	41ed fec6      	lea %a5@(-314),%a0
     dbe:	2f08           	movel %a0,%sp@-
     dc0:	a873           	_SetPort
     dc2:	41ee fff6      	lea %fp@(-10),%a0
     dc6:	43ed fed6      	lea %a5@(-298),%a1
     dca:	20d9           	movel %a1@+,%a0@+
     dcc:	20d9           	movel %a1@+,%a0@+
     dce:	486e fff6      	pea %fp@(-10)
     dd2:	a87b           	_ClipRect
     dd4:	41ed ff32      	lea %a5@(-206),%a0
     dd8:	2f08           	movel %a0,%sp@-
     dda:	a873           	_SetPort
     ddc:	486e fff6      	pea %fp@(-10)
     de0:	a87b           	_ClipRect
     de2:	2e1f           	movel %sp@+,%d7
     de4:	4e5e           	unlk %fp
     de6:	205f           	moveal %sp@+,%a0
     de8:	544f           	addqw #2,%sp
     dea:	4ed0           	jmp %a0@
     dec:	4e56 fffe      	linkw %fp,#-2
     df0:	2f07           	movel %d7,%sp@-
     df2:	4aad feb6      	tstl %a5@(-330)
     df6:	6714           	beqs 0xe0c
     df8:	486d fea0      	pea %a5@(-352)
     dfc:	3f2e 0008      	movew %fp@(8),%sp@-
     e00:	2f2d feb6      	movel %a5@(-330),%sp@-
     e04:	2f2d feba      	movel %a5@(-326),%sp@-
     e08:	4ead 02ba      	jsr %a5@(698)  ; -> CODE 6 + 0x3a
     e0c:	486d fe60      	pea %a5@(-416)
     e10:	3f2e 000a      	movew %fp@(10),%sp@-
     e14:	4eba f494      	jsr %pc@(0x2aa)
     e18:	3f2e 000c      	movew %fp@(12),%sp@-
     e1c:	4267           	clrw %sp@-
     e1e:	4ead 02a2      	jsr %a5@(674)  ; -> CODE 6 + 0x254
     e22:	4247           	clrw %d7
     e24:	6012           	bras 0xe38
     e26:	2007           	movel %d7,%d0
     e28:	41ed fe98      	lea %a5@(-360),%a0
     e2c:	e540           	aslw #2,%d0
     e2e:	2070 0000      	moveal %a0@(0,%d0:w),%a0
     e32:	10bc ffff      	moveb #-1,%a0@
     e36:	5247           	addqw #1,%d7
     e38:	0c47 0001      	cmpiw #1,%d7
     e3c:	6fe8           	bles 0xe26
     e3e:	2e1f           	movel %sp@+,%d7
     e40:	4e5e           	unlk %fp
     e42:	205f           	moveal %sp@+,%a0
     e44:	5c4f           	addqw #6,%sp
     e46:	4ed0           	jmp %a0@
     e48:	4e56 fff2      	linkw %fp,#-14
     e4c:	48e7 0318      	moveml %d6-%d7/%a3-%a4,%sp@-
     e50:	4eba f1d8      	jsr %pc@(0x2a)
     e54:	1b7c 0001 fb82 	moveb #1,%a5@(-1150)
     e5a:	102d fe04      	moveb %a5@(-508),%d0
     e5e:	4880           	extw %d0
     e60:	6b18           	bmis 0xe7a
     e62:	b07c 000f      	cmpw #15,%d0
     e66:	6e12           	bgts 0xe7a
     e68:	41fa 015c      	lea %pc@(0xfc6),%a0
     e6c:	3200           	movew %d0,%d1
     e6e:	e649           	lsrw #3,%d1
     e70:	4441           	negw %d1
     e72:	0130 10ff      	btst %d0,%a0@(ffffffffffffffff,%d1:w)
     e76:	0a3c 0004      	eorib #4,%ccr
     e7a:	57c0           	seq %d0
     e7c:	4400           	negb %d0
     e7e:	1e00           	moveb %d0,%d7
     e80:	102d fdfc      	moveb %a5@(-516),%d0
     e84:	4880           	extw %d0
     e86:	41ed fcb6      	lea %a5@(-842),%a0
     e8a:	c1fc 0024      	mulsw #36,%d0
     e8e:	49f0 0000      	lea %a0@(0,%d0:w),%a4
     e92:	0c2d 0001 fdfa 	cmpib #1,%a5@(-518)
     e98:	6610           	bnes 0xeaa
     e9a:	1007           	moveb %d7,%d0
     e9c:	6704           	beqs 0xea2
     e9e:	4294           	clrl %a4@
     ea0:	601c           	bras 0xebe
     ea2:	28bc 0063 3b09 	movel #6503177,%a4@
     ea8:	6014           	bras 0xebe
     eaa:	2014           	movel %a4@,%d0
     eac:	b0ac 0004      	cmpl %a4@(4),%d0
     eb0:	5dc0           	slt %d0
     eb2:	4400           	negb %d0
     eb4:	1c00           	moveb %d0,%d6
     eb6:	bc07           	cmpb %d7,%d6
     eb8:	6604           	bnes 0xebe
     eba:	28ac 0004      	movel %a4@(4),%a4@
     ebe:	42ac 0004      	clrl %a4@(4)
     ec2:	41ed ff32      	lea %a5@(-206),%a0
     ec6:	2f08           	movel %a0,%sp@-
     ec8:	a873           	_SetPort
     eca:	486d ff42      	pea %a5@(-190)
     ece:	a87b           	_ClipRect
     ed0:	41ed fec6      	lea %a5@(-314),%a0
     ed4:	2f08           	movel %a0,%sp@-
     ed6:	a873           	_SetPort
     ed8:	486d fed6      	pea %a5@(-298)
     edc:	a87b           	_ClipRect
     ede:	486e fff8      	pea %fp@(-8)
     ee2:	4267           	clrw %sp@-
     ee4:	3f3c 0147      	movew #327,%sp@-
     ee8:	3f3c 012c      	movew #300,%sp@-
     eec:	3f3c 0156      	movew #342,%sp@-
     ef0:	a8a7           	_SetRect
     ef2:	486e fff8      	pea %fp@(-8)
     ef6:	486d fc3e      	pea %a5@(-962)
     efa:	a8a5           	_FillRect
     efc:	3f3c 000b      	movew #11,%sp@-
     f00:	a889           	_TextMode
     f02:	3f3c 000a      	movew #10,%sp@-
     f06:	3f3c 0153      	movew #339,%sp@-
     f0a:	a893           	_MoveTo
     f0c:	102d fdfc      	moveb %a5@(-516),%d0
     f10:	4880           	extw %d0
     f12:	41ed fcb6      	lea %a5@(-842),%a0
     f16:	c1fc 0024      	mulsw #36,%d0
     f1a:	4870 0008      	pea %a0@(8,%d0:w)
     f1e:	a884           	_DrawString
     f20:	3f3c 00b4      	movew #180,%sp@-
     f24:	3f3c 0153      	movew #339,%sp@-
     f28:	a893           	_MoveTo
     f2a:	102d fdfc      	moveb %a5@(-516),%d0
     f2e:	4880           	extw %d0
     f30:	41ed fcb6      	lea %a5@(-842),%a0
     f34:	c1fc 0024      	mulsw #36,%d0
     f38:	4870 001c      	pea %a0@(1c,%d0:w)
     f3c:	a884           	_DrawString
     f3e:	0c2d 0001 fdfa 	cmpib #1,%a5@(-518)
     f44:	6f22           	bles 0xf68
     f46:	102d fdfc      	moveb %a5@(-516),%d0
     f4a:	4880           	extw %d0
     f4c:	41ed fcb6      	lea %a5@(-842),%a0
     f50:	c1fc 0024      	mulsw #36,%d0
     f54:	2f30 0000      	movel %a0@(0,%d0:w),%sp@-
     f58:	1f2d fe04      	moveb %a5@(-508),%sp@-
     f5c:	3f3c 00f0      	movew #240,%sp@-
     f60:	3f3c 0153      	movew #339,%sp@-
     f64:	4eba f5cc      	jsr %pc@(0x532)
     f68:	3f3c 0009      	movew #9,%sp@-
     f6c:	a889           	_TextMode
     f6e:	49ed fec6      	lea %a5@(-314),%a4
     f72:	486c 0002      	pea %a4@(2)
     f76:	486d ff34      	pea %a5@(-204)
     f7a:	486e fff8      	pea %fp@(-8)
     f7e:	486e fff8      	pea %fp@(-8)
     f82:	4267           	clrw %sp@-
     f84:	42a7           	clrl %sp@-
     f86:	a8ec           	_CopyBits
     f88:	41ed fec6      	lea %a5@(-314),%a0
     f8c:	2f08           	movel %a0,%sp@-
     f8e:	a873           	_SetPort
     f90:	42a7           	clrl %sp@-
     f92:	a8d8           	_NewRgn
     f94:	265f           	moveal %sp@+,%a3
     f96:	2f0b           	movel %a3,%sp@-
     f98:	486e fff8      	pea %fp@(-8)
     f9c:	a8df           	_RectRgn
     f9e:	2f2d fee2      	movel %a5@(-286),%sp@-
     fa2:	2f0b           	movel %a3,%sp@-
     fa4:	2f0b           	movel %a3,%sp@-
     fa6:	a8e6           	_DiffRgn
     fa8:	2f0b           	movel %a3,%sp@-
     faa:	a879           	_SetClip
     fac:	41ed ff32      	lea %a5@(-206),%a0
     fb0:	2f08           	movel %a0,%sp@-
     fb2:	a873           	_SetPort
     fb4:	2f0b           	movel %a3,%sp@-
     fb6:	a879           	_SetClip
     fb8:	2f0b           	movel %a3,%sp@-
     fba:	a8d9           	_DisposRgn
     fbc:	4cdf 18c0      	moveml %sp@+,%d6-%d7/%a3-%a4
     fc0:	4e5e           	unlk %fp
     fc2:	4e75           	rts
     fc4:	1d00           	moveb %d0,%fp@-
     fc6:	4e56 ff84      	linkw %fp,#-124
     fca:	48e7 0300      	moveml %d6-%d7,%sp@-
     fce:	4267           	clrw %sp@-
     fd0:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
     fd4:	486e fff2      	pea %fp@(-14)
     fd8:	4267           	clrw %sp@-
     fda:	3f3c 0147      	movew #327,%sp@-
     fde:	3f3c 012c      	movew #300,%sp@-
     fe2:	3f3c 0156      	movew #342,%sp@-
     fe6:	a8a7           	_SetRect
     fe8:	41ee ff86      	lea %fp@(-122),%a0
     fec:	2f08           	movel %a0,%sp@-
     fee:	a86f           	_OpenPort
     ff0:	41ee ff86      	lea %fp@(-122),%a0
     ff4:	2f08           	movel %a0,%sp@-
     ff6:	a873           	_SetPort
     ff8:	42a7           	clrl %sp@-
     ffa:	a975           	_TickCount
     ffc:	2c1f           	movel %sp@+,%d6
     ffe:	4207           	clrb %d7
    1000:	42a7           	clrl %sp@-
    1002:	a975           	_TickCount
    1004:	bc9f           	cmpl %sp@+,%d6
    1006:	6c12           	bges 0x101a
    1008:	486e fff2      	pea %fp@(-14)
    100c:	a8a4           	_InverRect
    100e:	7028           	moveq #40,%d0
    1010:	dc80           	addl %d0,%d6
    1012:	2007           	movel %d7,%d0
    1014:	0a00 0001      	eorib #1,%d0
    1018:	1e00           	moveb %d0,%d7
    101a:	4267           	clrw %sp@-
    101c:	3f3c 000a      	movew #10,%sp@-
    1020:	486d ffec      	pea %a5@(-20)
    1024:	4ead 00fa      	jsr %a5@(250)  ; -> CODE 1 + 0x312
    1028:	101f           	moveb %sp@+,%d0
    102a:	67d4           	beqs 0x1000
    102c:	1007           	moveb %d7,%d0
    102e:	6706           	beqs 0x1036
    1030:	486e fff2      	pea %fp@(-14)
    1034:	a8a4           	_InverRect
    1036:	41ee ff86      	lea %fp@(-122),%a0
    103a:	2f08           	movel %a0,%sp@-
    103c:	a87d           	_ClosePort
    103e:	4ead 0182      	jsr %a5@(386)  ; -> CODE 3 + 0x18
    1042:	4cdf 00c0      	moveml %sp@+,%d6-%d7
    1046:	4e5e           	unlk %fp
    1048:	4e75           	rts
