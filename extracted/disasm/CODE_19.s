; CODE 19: 1066 bytes, header jt_offset=848 jt_count=2
; addresses are relative to the code start (resource offset 4)
   0:	4e56 ff00      	linkw %fp,#-256
   4:	2f0c           	movel %a4,%sp@-
   6:	49ed fcda      	lea %a5@(-806),%a4
   a:	197c 0009 0020 	moveb #9,%a4@(32)
  10:	297c 0345 5058 	movel #54874200,%a4@(28)
  16:	001c 
  18:	41ee ff00      	lea %fp@(-256),%a0
  1c:	43fa 0076      	lea %pc@(0x94),%a1
  20:	20d9           	movel %a1@+,%a0@+
  22:	20d9           	movel %a1@+,%a0@+
  24:	20d9           	movel %a1@+,%a0@+
  26:	41ee ff00      	lea %fp@(-256),%a0
  2a:	2f08           	movel %a0,%sp@-
  2c:	204c           	moveal %a4,%a0
  2e:	5088           	addql #8,%a0
  30:	2f08           	movel %a0,%sp@-
  32:	7014           	moveq #20,%d0
  34:	2f00           	movel %d0,%sp@-
  36:	4ead 003a      	jsr %a5@(58)  ; -> CODE 1 + 0x136
  3a:	102d fe02      	moveb %a5@(-510),%d0
  3e:	0a00 0001      	eorib #1,%d0
  42:	6710           	beqs 0x54
  44:	1b7c 0001 fdfd 	moveb #1,%a5@(-515)
  4a:	1f3c 0001      	moveb #1,%sp@-
  4e:	4ead 01da      	jsr %a5@(474)  ; -> CODE 4 + 0xa46
  52:	6030           	bras 0x84
  54:	42a7           	clrl %sp@-
  56:	2f3a 0038      	movel %pc@(0x90),%sp@-
  5a:	3f3c 0064      	movew #100,%sp@-
  5e:	a9a0           	_GetResource
  60:	2b5f feb2      	movel %sp@+,%a5@(-334)
  64:	2f2d feb2      	movel %a5@(-334),%sp@-
  68:	4ead 0172      	jsr %a5@(370)  ; -> CODE 3 + 0x0
  6c:	4267           	clrw %sp@-
  6e:	487a 001a      	pea %pc@(0x8a)
  72:	a997           	_OpenResFile
  74:	3b5f fe0c      	movew %sp@+,%a5@(-500)
  78:	3f3c 012e      	movew #302,%sp@-
  7c:	1f3c 0001      	moveb #1,%sp@-
  80:	4ead 01d2      	jsr %a5@(466)  ; -> CODE 4 + 0x90e
  84:	285f           	moveal %sp@+,%a4
  86:	4e5e           	unlk %fp
  88:	4e75           	rts
  8a:	0546           	bchg %d2,%d6
  8c:	6c61           	bges 0xef
  8e:	6773           	beqs 0x103
  90:	536e 6454      	subqw #1,%fp@(25684)
  94:	0a43 6f6e      	eoriw #28526,%d3
  98:	7465           	moveq #101,%d2
  9a:	7374           	.short 0x7374
  9c:	616e           	bsrs 0x10c
  9e:	7400           	moveq #0,%d2
  a0:	4e56 0000      	linkw %fp,#0
  a4:	2f0c           	movel %a4,%sp@-
  a6:	286e 0008      	moveal %fp@(8),%a4
  aa:	4a2c ffdb      	tstb %a4@(-37)
  ae:	6720           	beqs 0xd0
  b0:	4ead 0182      	jsr %a5@(386)  ; -> CODE 3 + 0x18
  b4:	3f3c 0003      	movew #3,%sp@-
  b8:	3f3c 0003      	movew #3,%sp@-
  bc:	a89b           	_PenSize
  be:	3f3c 000a      	movew #10,%sp@-
  c2:	a89c           	_PenMode
  c4:	486c ffde      	pea %a4@(-34)
  c8:	a8a1           	_FrameRect
  ca:	422c ffdb      	clrb %a4@(-37)
  ce:	a89e           	_PenNormal
  d0:	285f           	moveal %sp@+,%a4
  d2:	4e5e           	unlk %fp
  d4:	2e9f           	movel %sp@+,%sp@
  d6:	4e75           	rts
  d8:	4e56 0000      	linkw %fp,#0
  dc:	48e7 0018      	moveml %a3-%a4,%sp@-
  e0:	266e 0008      	moveal %fp@(8),%a3
  e4:	4a2b ffdb      	tstb %a3@(-37)
  e8:	6708           	beqs 0xf2
  ea:	2f2e 0008      	movel %fp@(8),%sp@-
  ee:	4eba ffb0      	jsr %pc@(0xa0)
  f2:	2f2d fe06      	movel %a5@(-506),%sp@-
  f6:	3f2e 000c      	movew %fp@(12),%sp@-
  fa:	486b ffee      	pea %a3@(-18)
  fe:	486b fff2      	pea %a3@(-14)
 102:	486b ffde      	pea %a3@(-34)
 106:	a98d           	_GetDItem
 108:	49eb ffde      	lea %a3@(-34),%a4
 10c:	3014           	movew %a4@,%d0
 10e:	5940           	subqw #4,%d0
 110:	3880           	movew %d0,%a4@
 112:	302c 0002      	movew %a4@(2),%d0
 116:	5940           	subqw #4,%d0
 118:	3940 0002      	movew %d0,%a4@(2)
 11c:	302c 0006      	movew %a4@(6),%d0
 120:	5640           	addqw #3,%d0
 122:	3940 0006      	movew %d0,%a4@(6)
 126:	302c 0004      	movew %a4@(4),%d0
 12a:	5640           	addqw #3,%d0
 12c:	3940 0004      	movew %d0,%a4@(4)
 130:	3f3c 0003      	movew #3,%sp@-
 134:	3f3c 0003      	movew #3,%sp@-
 138:	a89b           	_PenSize
 13a:	49eb ffde      	lea %a3@(-34),%a4
 13e:	302c 0004      	movew %a4@(4),%d0
 142:	5240           	addqw #1,%d0
 144:	3940 0004      	movew %d0,%a4@(4)
 148:	302c 0006      	movew %a4@(6),%d0
 14c:	5240           	addqw #1,%d0
 14e:	3940 0006      	movew %d0,%a4@(6)
 152:	486b ffde      	pea %a3@(-34)
 156:	a8a1           	_FrameRect
 158:	302e 000c      	movew %fp@(12),%d0
 15c:	5940           	subqw #4,%d0
 15e:	322b ffdc      	movew %a3@(-36),%d1
 162:	d240           	addw %d0,%d1
 164:	927c 012d      	subw #301,%d1
 168:	1741 ffdb      	moveb %d1,%a3@(-37)
 16c:	102b ffdb      	moveb %a3@(-37),%d0
 170:	4880           	extw %d0
 172:	5340           	subqw #1,%d0
 174:	3f00           	movew %d0,%sp@-
 176:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
 17a:	4cdf 1800      	moveml %sp@+,%a3-%a4
 17e:	4e5e           	unlk %fp
 180:	205f           	moveal %sp@+,%a0
 182:	5c4f           	addqw #6,%sp
 184:	4ed0           	jmp %a0@
 186:	4e56 fdda      	linkw %fp,#-550
 18a:	48e7 0708      	moveml %d5-%d7/%a4,%sp@-
 18e:	422d fdfd      	clrb %a5@(-515)
 192:	3d7c 012d ffdc 	movew #301,%fp@(-36)
 198:	422e ffdb      	clrb %fp@(-37)
 19c:	41ee feda      	lea %fp@(-294),%a0
 1a0:	43fa 024c      	lea %pc@(0x3ee),%a1
 1a4:	700e           	moveq #14,%d0
 1a6:	20d9           	movel %a1@+,%a0@+
 1a8:	5340           	subqw #1,%d0
 1aa:	6efa           	bgts 0x1a6
 1ac:	2f2d fe06      	movel %a5@(-506),%sp@-
 1b0:	a915           	_ShowWindow
 1b2:	2f2d fe06      	movel %a5@(-506),%sp@-
 1b6:	a873           	_SetPort
 1b8:	42a7           	clrl %sp@-
 1ba:	486e fffa      	pea %fp@(-6)
 1be:	a991           	_ModalDialog
 1c0:	4205           	clrb %d5
 1c2:	302e fffa      	movew %fp@(-6),%d0
 1c6:	5340           	subqw #1,%d0
 1c8:	6700 008e      	beqw 0x258
 1cc:	5340           	subqw #1,%d0
 1ce:	6704           	beqs 0x1d4
 1d0:	6000 01c0      	braw 0x392
 1d4:	2f0e           	movel %fp,%sp@-
 1d6:	4eba fec8      	jsr %pc@(0xa0)
 1da:	0c6e 012d ffdc 	cmpiw #301,%fp@(-36)
 1e0:	6608           	bnes 0x1ea
 1e2:	3d7c 0136 ffdc 	movew #310,%fp@(-36)
 1e8:	6006           	bras 0x1f0
 1ea:	3d7c 012d ffdc 	movew #301,%fp@(-36)
 1f0:	4247           	clrw %d7
 1f2:	605a           	bras 0x24e
 1f4:	2007           	movel %d7,%d0
 1f6:	5840           	addqw #4,%d0
 1f8:	5240           	addqw #1,%d0
 1fa:	3d40 fffa      	movew %d0,%fp@(-6)
 1fe:	2f2d fe06      	movel %a5@(-506),%sp@-
 202:	3f2e fffa      	movew %fp@(-6),%sp@-
 206:	486e ffee      	pea %fp@(-18)
 20a:	486e fff2      	pea %fp@(-14)
 20e:	486e ffe6      	pea %fp@(-26)
 212:	a98d           	_GetDItem
 214:	2f2e fff2      	movel %fp@(-14),%sp@-
 218:	4ead 00d2      	jsr %a5@(210)  ; -> CODE 1 + 0x11c
 21c:	42a7           	clrl %sp@-
 21e:	2f3a 01ca      	movel %pc@(0x3ea),%sp@-
 222:	2007           	movel %d7,%d0
 224:	d06e ffdc      	addw %fp@(-36),%d0
 228:	3f00           	movew %d0,%sp@-
 22a:	a9a0           	_GetResource
 22c:	2d5f fff2      	movel %sp@+,%fp@(-14)
 230:	2f2d fe06      	movel %a5@(-506),%sp@-
 234:	3f2e fffa      	movew %fp@(-6),%sp@-
 238:	3f2e ffee      	movew %fp@(-18),%sp@-
 23c:	2f2e fff2      	movel %fp@(-14),%sp@-
 240:	486e ffe6      	pea %fp@(-26)
 244:	a98e           	_SetDItem
 246:	486e ffe6      	pea %fp@(-26)
 24a:	a928           	_InvalRect
 24c:	5247           	addqw #1,%d7
 24e:	0c47 0008      	cmpiw #8,%d7
 252:	6fa0           	bles 0x1f4
 254:	6000 014e      	braw 0x3a4
 258:	2f2d fe06      	movel %a5@(-506),%sp@-
 25c:	3f3c 0004      	movew #4,%sp@-
 260:	486e ffee      	pea %fp@(-18)
 264:	486e fff6      	pea %fp@(-10)
 268:	486e ffe6      	pea %fp@(-26)
 26c:	a98d           	_GetDItem
 26e:	2f2e fff6      	movel %fp@(-10),%sp@-
 272:	486e fdda      	pea %fp@(-550)
 276:	a990           	_GetIText
 278:	7000           	moveq #0,%d0
 27a:	41ee fdda      	lea %fp@(-550),%a0
 27e:	1230 0000      	moveb %a0@(0,%d0:w),%d1
 282:	0241 00ff      	andiw #255,%d1
 286:	3c01           	movew %d1,%d6
 288:	4a46           	tstw %d6
 28a:	6700 0102      	beqw 0x38e
 28e:	2f2e fff6      	movel %fp@(-10),%sp@-
 292:	487a 0154      	pea %pc@(0x3e8)
 296:	a98f           	_SetIText
 298:	4a2e ffdb      	tstb %fp@(-37)
 29c:	660a           	bnes 0x2a8
 29e:	3f3c 000d      	movew #13,%sp@-
 2a2:	2f0e           	movel %fp,%sp@-
 2a4:	4eba fe32      	jsr %pc@(0xd8)
 2a8:	102d fdfd      	moveb %a5@(-515),%d0
 2ac:	4880           	extw %d0
 2ae:	5240           	addqw #1,%d0
 2b0:	1b40 fdfd      	moveb %d0,%a5@(-515)
 2b4:	102d fdfd      	moveb %a5@(-515),%d0
 2b8:	4880           	extw %d0
 2ba:	41ed fcb6      	lea %a5@(-842),%a0
 2be:	c1fc 0024      	mulsw #36,%d0
 2c2:	49f0 0000      	lea %a0@(0,%d0:w),%a4
 2c6:	196e ffdb 0020 	moveb %fp@(-37),%a4@(32)
 2cc:	7000           	moveq #0,%d0
 2ce:	19bc 0003 001c 	moveb #3,%a4@(1c,%d0:w)
 2d4:	7e01           	moveq #1,%d7
 2d6:	6022           	bras 0x2fa
 2d8:	2007           	movel %d7,%d0
 2da:	122e ffdb      	moveb %fp@(-37),%d1
 2de:	4881           	extw %d1
 2e0:	5341           	subqw #1,%d1
 2e2:	c3fc 0003      	mulsw #3,%d1
 2e6:	d247           	addw %d7,%d1
 2e8:	41ee feda      	lea %fp@(-294),%a0
 2ec:	1430 1000      	moveb %a0@(0,%d1:w),%d2
 2f0:	0242 00ff      	andiw #255,%d2
 2f4:	1982 001c      	moveb %d2,%a4@(1c,%d0:w)
 2f8:	5247           	addqw #1,%d7
 2fa:	0c47 0003      	cmpiw #3,%d7
 2fe:	6fd8           	bles 0x2d8
 300:	0c46 0013      	cmpiw #19,%d6
 304:	6f0c           	bles 0x312
 306:	7000           	moveq #0,%d0
 308:	41ee fdda      	lea %fp@(-550),%a0
 30c:	11bc 0013 0000 	moveb #19,%a0@(0,%d0:w)
 312:	41ee fdda      	lea %fp@(-550),%a0
 316:	2f08           	movel %a0,%sp@-
 318:	204c           	moveal %a4,%a0
 31a:	5088           	addql #8,%a0
 31c:	2f08           	movel %a0,%sp@-
 31e:	7014           	moveq #20,%d0
 320:	2f00           	movel %d0,%sp@-
 322:	4ead 003a      	jsr %a5@(58)  ; -> CODE 1 + 0x136
 326:	2f0e           	movel %fp,%sp@-
 328:	4eba fd76      	jsr %pc@(0xa0)
 32c:	0c2d 0008 fdfd 	cmpib #8,%a5@(-515)
 332:	6d04           	blts 0x338
 334:	7a01           	moveq #1,%d5
 336:	606c           	bras 0x3a4
 338:	2f2d fe06      	movel %a5@(-506),%sp@-
 33c:	3f3c 0003      	movew #3,%sp@-
 340:	486e ffee      	pea %fp@(-18)
 344:	486e fff6      	pea %fp@(-10)
 348:	486e ffe6      	pea %fp@(-26)
 34c:	a98d           	_GetDItem
 34e:	2f2e fff6      	movel %fp@(-10),%sp@-
 352:	486e fdda      	pea %fp@(-550)
 356:	a990           	_GetIText
 358:	7000           	moveq #0,%d0
 35a:	41ee fdda      	lea %fp@(-550),%a0
 35e:	1230 0000      	moveb %a0@(0,%d0:w),%d1
 362:	0241 00ff      	andiw #255,%d1
 366:	3c01           	movew %d1,%d6
 368:	2006           	movel %d6,%d0
 36a:	122d fdfd      	moveb %a5@(-515),%d1
 36e:	4881           	extw %d1
 370:	d27c 0031      	addw #49,%d1
 374:	41ee fdda      	lea %fp@(-550),%a0
 378:	1181 0000      	moveb %d1,%a0@(0,%d0:w)
 37c:	2f2e fff6      	movel %fp@(-10),%sp@-
 380:	486e fdda      	pea %fp@(-550)
 384:	a98f           	_SetIText
 386:	486e ffe6      	pea %fp@(-26)
 38a:	a928           	_InvalRect
 38c:	6016           	bras 0x3a4
 38e:	7a01           	moveq #1,%d5
 390:	6012           	bras 0x3a4
 392:	0c6e 0004 fffa 	cmpiw #4,%fp@(-6)
 398:	6f0a           	bles 0x3a4
 39a:	3f2e fffa      	movew %fp@(-6),%sp@-
 39e:	2f0e           	movel %fp,%sp@-
 3a0:	4eba fd36      	jsr %pc@(0xd8)
 3a4:	a89e           	_PenNormal
 3a6:	1005           	moveb %d5,%d0
 3a8:	6700 fe0e      	beqw 0x1b8
 3ac:	3f2d fe0c      	movew %a5@(-500),%sp@-
 3b0:	a99a           	_CloseResFile
 3b2:	2f2d fe06      	movel %a5@(-506),%sp@-
 3b6:	a983           	_DisposDialog
 3b8:	a852           	_HideCursor
 3ba:	4ead 0182      	jsr %a5@(386)  ; -> CODE 3 + 0x18
 3be:	2f2d feb2      	movel %a5@(-334),%sp@-
 3c2:	4ead 00da      	jsr %a5@(218)  ; -> CODE 1 + 0x112
 3c6:	2f2d feb2      	movel %a5@(-334),%sp@-
 3ca:	4ead 00d2      	jsr %a5@(210)  ; -> CODE 1 + 0x11c
 3ce:	4a2d fdfd      	tstb %a5@(-515)
 3d2:	6604           	bnes 0x3d8
 3d4:	426d fdfe      	clrw %a5@(-514)
 3d8:	1f3c 0001      	moveb #1,%sp@-
 3dc:	4ead 01da      	jsr %a5@(474)  ; -> CODE 4 + 0xa46
 3e0:	4cdf 10e0      	moveml %sp@+,%d5-%d7/%a4
 3e4:	4e5e           	unlk %fp
 3e6:	4e75           	rts
 3e8:	0000 5049      	orib #73,%d0
 3ec:	4354           	.short 0x4354
 3ee:	3655           	moveaw %a5@,%a3
 3f0:	5341           	subqw #1,%d1
 3f2:	4652           	notw %a2@
 3f4:	4147           	.short 0x4147
 3f6:	4252           	clrw %a2@
 3f8:	5552           	subqw #2,%a2@
 3fa:	5343           	subqw #1,%d3
 3fc:	414e           	.short 0x414e
 3fe:	4d45           	.short 0x4d45
 400:	584a           	addqw #4,%a2
 402:	504e           	addqw #8,%fp
 404:	484f           	.short 0x484f
 406:	4c45           	.short 0x4c45
 408:	5058           	addqw #8,%a0@+
 40a:	4652           	notw %a2@
 40c:	4741           	.short 0x4741
 40e:	5554           	subqw #2,%a4@
 410:	4954           	.short 0x4954
 412:	4145           	.short 0x4145
 414:	5350           	subqw #1,%a0@
 416:	4445           	negw %d5
 418:	4e41           	trap #1
 41a:	5553           	subqw #2,%a3@
 41c:	4e4f           	trap #15
 41e:	5249           	addqw #1,%a1
 420:	524c           	addqw #1,%a4
 422:	4252           	clrw %a2@
 424:	4100           	.short 0x4100
