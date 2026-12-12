; CODE 21494: 1036 bytes, header jt_offset=0 jt_count=1
; addresses are relative to the code start (resource offset 4)
   0:	4eba 02f2      	jsr %pc@(0x2f4)
   4:	4efa 002e      	jmp %pc@(0x34)
   8:	4280           	clrl %d0
   a:	207c 0040 0009 	moveal #4194313,%a0
  10:	1010           	moveb %a0@,%d0
  12:	0c00 00ff      	cmpib #-1,%d0
  16:	6700 0004      	beqw 0x1c
  1a:	4200           	clrb %d0
  1c:	4e75           	rts
  1e:	2040           	moveal %d0,%a0
  20:	2a01           	movel %d1,%d5
  22:	4e90           	jsr %a0@
  24:	4e75           	rts
  26:	45de           	.short 0x45de
  28:	0004 99ed      	orib #-19,%d4
  2c:	6aa0           	bpls 0xffffffce
  2e:	0004 508f      	orib #-113,%d4
  32:	4e75           	rts
  34:	323a fff2      	movew %pc@(0x28),%d1
  38:	243a fff0      	movel %pc@(0x2a),%d2
  3c:	303a ffe8      	movew %pc@(0x26),%d0
  40:	363a ffec      	movew %pc@(0x2e),%d3
  44:	383a ffea      	movew %pc@(0x30),%d4
  48:	42a7           	clrl %sp@-
  4a:	4e56 ffdc      	linkw %fp,#-36
  4e:	48ee 001f ffe8 	moveml %d0-%d4,%fp@(-24)
  54:	42ae ffdc      	clrl %fp@(-36)
  58:	defc fffe      	addaw #-2,%sp
  5c:	422e ffda      	clrb %fp@(-38)
  60:	4eba 0292      	jsr %pc@(0x2f4)
  64:	4eba ffa2      	jsr %pc@(0x8)
  68:	4a00           	tstb %d0
  6a:	6700 0030      	beqw 0x9c
  6e:	3d7c 0005 ffe0 	movew #5,%fp@(-32)
  74:	0c6e 0003 ffee 	cmpiw #3,%fp@(-18)
  7a:	6600 001c      	bnew 0x98
  7e:	162e ffda      	moveb %fp@(-38),%d3
  82:	4883           	extw %d3
  84:	48c3           	extl %d3
  86:	342e fffa      	movew %fp@(-6),%d2
  8a:	48c2           	extl %d2
  8c:	302e fff6      	movew %fp@(-10),%d0
  90:	48c0           	extl %d0
  92:	4281           	clrl %d1
  94:	4eba 012c      	jsr %pc@(0x1c2)
  98:	4efa 002c      	jmp %pc@(0xc6)
  9c:	3d7c 0003 ffe0 	movew #3,%fp@(-32)
  a2:	0c6e 0005 ffee 	cmpiw #5,%fp@(-18)
  a8:	6600 001c      	bnew 0xc6
  ac:	162e ffda      	moveb %fp@(-38),%d3
  b0:	4883           	extw %d3
  b2:	48c3           	extl %d3
  b4:	342e fffa      	movew %fp@(-6),%d2
  b8:	48c2           	extl %d2
  ba:	302e fff6      	movew %fp@(-10),%d0
  be:	48c0           	extl %d0
  c0:	4281           	clrl %d1
  c2:	4eba 00fe      	jsr %pc@(0x1c2)
  c6:	302e ffe0      	movew %fp@(-32),%d0
  ca:	48c0           	extl %d0
  cc:	4eba 02b2      	jsr %pc@(0x380)
  d0:	42a7           	clrl %sp@-
  d2:	2f3c 434f 4445 	movel #1129268293,%sp@-
  d8:	3f2e ffea      	movew %fp@(-22),%sp@-
  dc:	a9a0           	_GetResource
  de:	205f           	moveal %sp@+,%a0
  e0:	2d48 ffe4      	movel %a0,%fp@(-28)
  e4:	2e08           	movel %a0,%d7
  e6:	6700 009a      	beqw 0x182
  ea:	206e ffe4      	moveal %fp@(-28),%a0
  ee:	a025           	_GetHandleSize
  f0:	3d40 ffe2      	movew %d0,%fp@(-30)
  f4:	206e ffe4      	moveal %fp@(-28),%a0
  f8:	a029           	_HLock
  fa:	206e ffe4      	moveal %fp@(-28),%a0
  fe:	302e ffe2      	movew %fp@(-30),%d0
 102:	48c0           	extl %d0
 104:	222e fff0      	movel %fp@(-16),%d1
 108:	2410           	movel %a0@,%d2
 10a:	4e71           	nop
 10c:	4e71           	nop
 10e:	322e ffe0      	movew %fp@(-32),%d1
 112:	48c1           	extl %d1
 114:	206e ffe4      	moveal %fp@(-28),%a0
 118:	2010           	movel %a0@,%d0
 11a:	4eba ff02      	jsr %pc@(0x1e)
 11e:	2d40 ffdc      	movel %d0,%fp@(-36)
 122:	4a80           	tstl %d0
 124:	6600 0038      	bnew 0x15e
 128:	302e ffe0      	movew %fp@(-32),%d0
 12c:	48c0           	extl %d0
 12e:	4eba 0250      	jsr %pc@(0x380)
 132:	4eba 01c0      	jsr %pc@(0x2f4)
 136:	162e ffda      	moveb %fp@(-38),%d3
 13a:	4883           	extw %d3
 13c:	48c3           	extl %d3
 13e:	342e fffa      	movew %fp@(-6),%d2
 142:	48c2           	extl %d2
 144:	302e fff6      	movew %fp@(-10),%d0
 148:	48c0           	extl %d0
 14a:	223c 0000 0001 	movel #1,%d1
 150:	4eba 0070      	jsr %pc@(0x1c2)
 154:	1d7c 00ff ffda 	moveb #-1,%fp@(-38)
 15a:	4efa ffb2      	jmp %pc@(0x10e)
 15e:	206e ffe4      	moveal %fp@(-28),%a0
 162:	a02a           	_HUnlock
 164:	2f2e ffe4      	movel %fp@(-28),%sp@-
 168:	a9a3           	_ReleaseResource
 16a:	4a2e ffda      	tstb %fp@(-38)
 16e:	6700 0006      	beqw 0x176
 172:	4eba 0272      	jsr %pc@(0x3e6)
 176:	202e ffdc      	movel %fp@(-36),%d0
 17a:	4eba 0114      	jsr %pc@(0x290)
 17e:	4efa 000c      	jmp %pc@(0x18c)
 182:	203c 0000 0003 	movel #3,%d0
 188:	4eba 0038      	jsr %pc@(0x1c2)
 18c:	4e5e           	unlk %fp
 18e:	588f           	addql #4,%sp
 190:	4e75           	rts
 192:	203c 0000 00ce 	movel #206,%d0
 198:	a11e           	_NewPtr
 19a:	43fa 01de      	lea %pc@(0x37a),%a1
 19e:	2288           	movel %a0,%a1@
 1a0:	d1fc 0000 00ca 	addal #202,%a0
 1a6:	2f08           	movel %a0,%sp@-
 1a8:	a86e           	_InitGraf
 1aa:	42a7           	clrl %sp@-
 1ac:	4e56 fffc      	linkw %fp,#-4
 1b0:	a8fe           	_InitFonts
 1b2:	a912           	_InitWindows
 1b4:	a930           	_InitMenus
 1b6:	a9cc           	_TEInit
 1b8:	42a7           	clrl %sp@-
 1ba:	a97b           	_InitDialogs
 1bc:	4e5e           	unlk %fp
 1be:	588f           	addql #4,%sp
 1c0:	4e75           	rts
 1c2:	42a7           	clrl %sp@-
 1c4:	4e56 ffe4      	linkw %fp,#-28
 1c8:	48ee 000f ffec 	moveml %d0-%d3,%fp@(-20)
 1ce:	0c6e 0003 ffee 	cmpiw #3,%fp@(-18)
 1d4:	6600 0010      	bnew 0x1e6
 1d8:	4eba 020c      	jsr %pc@(0x3e6)
 1dc:	4ef9 0040 000a 	jmp 0x40000a
 1e2:	4efa 0052      	jmp %pc@(0x236)
 1e6:	4a2e fffb      	tstb %fp@(-5)
 1ea:	6600 0006      	bnew 0x1f2
 1ee:	4eba ffa2      	jsr %pc@(0x192)
 1f2:	4a6e fff2      	tstw %fp@(-14)
 1f6:	6600 0012      	bnew 0x20a
 1fa:	4eba 01ea      	jsr %pc@(0x3e6)
 1fe:	a850           	_InitCursor
 200:	4ef9 0040 000a 	jmp 0x40000a
 206:	4efa 002e      	jmp %pc@(0x236)
 20a:	42a7           	clrl %sp@-
 20c:	3f2e fff6      	movew %fp@(-10),%sp@-
 210:	42a7           	clrl %sp@-
 212:	2f3c ffff ffff 	movel #-1,%sp@-
 218:	a97c           	_GetNewDialog
 21a:	205f           	moveal %sp@+,%a0
 21c:	2d48 ffe4      	movel %a0,%fp@(-28)
 220:	2f2e ffe4      	movel %fp@(-28),%sp@-
 224:	a981           	_DrawDialog
 226:	4eba 01be      	jsr %pc@(0x3e6)
 22a:	a850           	_InitCursor
 22c:	4eba 000e      	jsr %pc@(0x23c)
 230:	2f2e ffe4      	movel %fp@(-28),%sp@-
 234:	a983           	_DisposDialog
 236:	4e5e           	unlk %fp
 238:	588f           	addql #4,%sp
 23a:	4e75           	rts
 23c:	42a7           	clrl %sp@-
 23e:	4e56 ffea      	linkw %fp,#-22
 242:	1d7c 00ff ffea 	moveb #-1,%fp@(-22)
 248:	203c 0000 ffff 	movel #65535,%d0
 24e:	a032           	_FlushEvents
 250:	4a2e ffea      	tstb %fp@(-22)
 254:	6700 0034      	beqw 0x28a
 258:	4227           	clrb %sp@-
 25a:	3f3c ffff      	movew #-1,%sp@-
 25e:	486e ffec      	pea %fp@(-20)
 262:	a970           	_GetNextEvent
 264:	101f           	moveb %sp@+,%d0
 266:	4a00           	tstb %d0
 268:	6700 001c      	beqw 0x286
 26c:	302e ffec      	movew %fp@(-20),%d0
 270:	4efa 000e      	jmp %pc@(0x280)
 274:	422e ffea      	clrb %fp@(-22)
 278:	4efa 000c      	jmp %pc@(0x286)
 27c:	4efa 0008      	jmp %pc@(0x286)
 280:	0c40 0007      	cmpiw #7,%d0
 284:	67ee           	beqs 0x274
 286:	4efa ffc8      	jmp %pc@(0x250)
 28a:	4e5e           	unlk %fp
 28c:	588f           	addql #4,%sp
 28e:	4e75           	rts
 290:	205f           	moveal %sp@+,%a0
 292:	4e5e           	unlk %fp
 294:	588f           	addql #4,%sp
 296:	2f00           	movel %d0,%sp@-
 298:	41f8 08f2      	lea 0x8f2,%a0
 29c:	0c10 0000      	cmpib #0,%a0@
 2a0:	6610           	bnes 0x2b2
 2a2:	30bc ffff      	movew #-1,%a0@
 2a6:	2078 09de      	moveal 0x9de,%a0
 2aa:	a01f           	_DisposPtr
 2ac:	207a 00cc      	moveal %pc@(0x37a),%a0
 2b0:	a01f           	_DisposPtr
 2b2:	203a 003a      	movel %pc@(0x2ee),%d0
 2b6:	a522           	_NewHandle
 2b8:	a029           	_HLock
 2ba:	43fa 002e      	lea %pc@(0x2ea),%a1
 2be:	2288           	movel %a0,%a1@
 2c0:	41fa 001a      	lea %pc@(0x2dc),%a0
 2c4:	227a 0024      	moveal %pc@(0x2ea),%a1
 2c8:	2f11           	movel %a1@,%sp@-
 2ca:	4217           	clrb %sp@
 2cc:	225f           	moveal %sp@+,%a1
 2ce:	203a 001e      	movel %pc@(0x2ee),%d0
 2d2:	a02e           	_BlockMove
 2d4:	41fa fd26      	lea %pc@(0xfffffffc),%a0
 2d8:	a128           	_RecoverHandle
 2da:	4ed1           	jmp %a1@
 2dc:	2f08           	movel %a0,%sp@-
 2de:	a9a3           	_ReleaseResource
 2e0:	4280           	clrl %d0
 2e2:	207a 0006      	moveal %pc@(0x2ea),%a0
 2e6:	a023           	_DisposHandle
 2e8:	4e75           	rts
 2ea:	0000 0000      	orib #0,%d0
 2ee:	0000 0012      	orib #18,%d0
 2f2:	4e75           	rts
 2f4:	40c3           	movew %sr,%d3
 2f6:	46fc 2700      	movew #9984,%sr
 2fa:	205f           	moveal %sp@+,%a0
 2fc:	48e7 fffe      	moveml %d0-%fp,%sp@-
 300:	41fa 0026      	lea %pc@(0x328),%a0
 304:	227c 0040 000a 	moveal #4194314,%a1
 30a:	203c 0000 0008 	movel #8,%d0
 310:	1218           	moveb %a0@+,%d1
 312:	0281 0000 00ff 	andil #255,%d1
 318:	2441           	moveal %d1,%a2
 31a:	2489           	movel %a1,%a2@
 31c:	51c8 fff2      	dbf %d0,0x310
 320:	46c3           	movew %d3,%sr
 322:	4cdf 7fff      	moveml %sp@+,%d0-%fp
 326:	4ed0           	jmp %a0@
 328:	080c           	.short 0x080c
 32a:	1014           	moveb %a4@,%d0
 32c:	181c           	moveb %a4@+,%d4
 32e:	2c70 bc00      	moveal %a0@(0,%a3:l:4),%fp
 332:	4ef9 0040 000a 	jmp 0x40000a
 338:	0006 acac      	orib #-84,%d6
 33c:	acac           	_Pt2Rect
 33e:	acac           	_Pt2Rect
 340:	acac           	_Pt2Rect
 342:	acac           	_Pt2Rect
 344:	acac           	_Pt2Rect
 346:	acac           	_Pt2Rect
 348:	acac           	_Pt2Rect
 34a:	acac           	_Pt2Rect
 34c:	acac           	_Pt2Rect
 34e:	acac           	_Pt2Rect
 350:	acac           	_Pt2Rect
 352:	acac           	_Pt2Rect
 354:	acac           	_Pt2Rect
 356:	acac           	_Pt2Rect
 358:	acac           	_Pt2Rect
 35a:	acac           	_Pt2Rect
 35c:	acac           	_Pt2Rect
 35e:	acac           	_Pt2Rect
 360:	acac           	_Pt2Rect
 362:	acac           	_Pt2Rect
 364:	acac           	_Pt2Rect
 366:	acac           	_Pt2Rect
 368:	acac           	_Pt2Rect
 36a:	acac           	_Pt2Rect
 36c:	acac           	_Pt2Rect
 36e:	acac           	_Pt2Rect
 370:	acac           	_Pt2Rect
 372:	acac           	_Pt2Rect
 374:	acac           	_Pt2Rect
 376:	acac           	_Pt2Rect
 378:	acac           	_Pt2Rect
 37a:	0000 0000      	orib #0,%d0
 37e:	4e75           	rts
 380:	40c3           	movew %sr,%d3
 382:	46fc 2700      	movew #9984,%sr
 386:	205f           	moveal %sp@+,%a0
 388:	48e7 fffe      	moveml %d0-%fp,%sp@-
 38c:	0c40 0005      	cmpiw #5,%d0
 390:	6714           	beqs 0x3a6
 392:	41fa ff9e      	lea %pc@(0x332),%a0
 396:	2278 0028      	moveal 0x28,%a1
 39a:	4280           	clrl %d0
 39c:	303a ff9a      	movew %pc@(0x338),%d0
 3a0:	12d8           	moveb %a0@+,%a1@+
 3a2:	51c8 fffc      	dbf %d0,0x3a0
 3a6:	46c3           	movew %d3,%sr
 3a8:	4cdf 7fff      	moveml %sp@+,%d0-%fp
 3ac:	4ed0           	jmp %a0@
 3ae:	4e75           	rts
 3b0:	48e7 fffe      	moveml %d0-%fp,%sp@-
 3b4:	2042           	moveal %d2,%a0
 3b6:	2448           	moveal %a0,%a2
 3b8:	d5c0           	addal %d0,%a2
 3ba:	2401           	movel %d1,%d2
 3bc:	2601           	movel %d1,%d3
 3be:	4842           	swap %d2
 3c0:	d282           	addl %d2,%d1
 3c2:	0281 0000 ffff 	andil #65535,%d1
 3c8:	4843           	swap %d3
 3ca:	0283 ffff 0000 	andil #-65536,%d3
 3d0:	d283           	addl %d3,%d1
 3d2:	4841           	swap %d1
 3d4:	0681 5a6b 7c8d 	addil #1516993677,%d1
 3da:	b318           	eorb %d1,%a0@+
 3dc:	b1ca           	cmpal %a2,%a0
 3de:	6dda           	blts 0x3ba
 3e0:	4cdf 7fff      	moveml %sp@+,%d0-%fp
 3e4:	4e75           	rts
 3e6:	41fa ff52      	lea %pc@(0x33a),%a0
 3ea:	317c 0001 0016 	movew #1,%a0@(22)
 3f0:	42a8 0012      	clrl %a0@(18)
 3f4:	a017           	_Eject
 3f6:	41fa ff42      	lea %pc@(0x33a),%a0
 3fa:	317c 0002 0016 	movew #2,%a0@(22)
 400:	42a8 0012      	clrl %a0@(18)
 404:	a017           	_Eject
 406:	4e75           	rts
