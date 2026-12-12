; CODE 20: 684 bytes, header jt_offset=864 jt_count=3
; addresses are relative to the code start (resource offset 4)
   0:	4e56 fffa      	linkw %fp,#-6
   4:	2f07           	movel %d7,%sp@-
   6:	102e 0008      	moveb %fp@(8),%d0
   a:	672e           	beqs 0x3a
   c:	4267           	clrw %sp@-
   e:	3f2d fe0a      	movew %a5@(-502),%sp@-
  12:	3f3c 0001      	movew #1,%sp@-
  16:	42a7           	clrl %sp@-
  18:	4ead 010a      	jsr %a5@(266)  ; -> CODE 1 + 0x2ea
  1c:	3e1f           	movew %sp@+,%d7
  1e:	2d7c 0000 00a8 	movel #168,%fp@(-6)
  24:	fffa 
  26:	4267           	clrw %sp@-
  28:	3f2d fe0a      	movew %a5@(-502),%sp@-
  2c:	486e fffa      	pea %fp@(-6)
  30:	2f2e 000a      	movel %fp@(10),%sp@-
  34:	4ead 009a      	jsr %a5@(154)  ; -> CODE 1 + 0x1b8
  38:	3e1f           	movew %sp@+,%d7
  3a:	4267           	clrw %sp@-
  3c:	3f2d fe0a      	movew %a5@(-502),%sp@-
  40:	4ead 007a      	jsr %a5@(122)  ; -> CODE 1 + 0x198
  44:	3e1f           	movew %sp@+,%d7
  46:	102e 0008      	moveb %fp@(8),%d0
  4a:	670c           	beqs 0x58
  4c:	4267           	clrw %sp@-
  4e:	42a7           	clrl %sp@-
  50:	4267           	clrw %sp@-
  52:	4ead 0072      	jsr %a5@(114)  ; -> CODE 1 + 0x25e
  56:	3e1f           	movew %sp@+,%d7
  58:	2e1f           	movel %sp@+,%d7
  5a:	4e5e           	unlk %fp
  5c:	205f           	moveal %sp@+,%a0
  5e:	5c4f           	addqw #6,%sp
  60:	4ed0           	jmp %a0@
  62:	4e56 ffe2      	linkw %fp,#-30
  66:	48e7 0318      	moveml %d6-%d7/%a3-%a4,%sp@-
  6a:	266e 0008      	moveal %fp@(8),%a3
  6e:	4267           	clrw %sp@-
  70:	487a 00b2      	pea %pc@(0x124)
  74:	4267           	clrw %sp@-
  76:	486e ffea      	pea %fp@(-22)
  7a:	4ead 00a2      	jsr %a5@(162)  ; -> CODE 1 + 0x200
  7e:	3e1f           	movew %sp@+,%d7
  80:	2d7c 0000 00a8 	movel #168,%fp@(-6)
  86:	fffa 
  88:	4a47           	tstw %d7
  8a:	676a           	beqs 0xf6
  8c:	4267           	clrw %sp@-
  8e:	487a 0094      	pea %pc@(0x124)
  92:	4267           	clrw %sp@-
  94:	4ead 0082      	jsr %a5@(130)  ; -> CODE 1 + 0x2c4
  98:	3e1f           	movew %sp@+,%d7
  9a:	4267           	clrw %sp@-
  9c:	487a 0086      	pea %pc@(0x124)
  a0:	4267           	clrw %sp@-
  a2:	2f3a 008e      	movel %pc@(0x132),%sp@-
  a6:	2f3a 008a      	movel %pc@(0x132),%sp@-
  aa:	4ead 0052      	jsr %a5@(82)  ; -> CODE 1 + 0x280
  ae:	3e1f           	movew %sp@+,%d7
  b0:	284b           	moveal %a3,%a4
  b2:	3d6e fffc ffe2 	movew %fp@(-4),%fp@(-30)
  b8:	4246           	clrw %d6
  ba:	6008           	bras 0xc4
  bc:	4214           	clrb %a4@
  be:	528c           	addql #1,%a4
  c0:	5246           	addqw #1,%d6
  c2:	6906           	bvss 0xca
  c4:	bc6e ffe2      	cmpw %fp@(-30),%d6
  c8:	6ff2           	bles 0xbc
  ca:	277c 0063 3b09 	movel #6503177,%a3@(28)
  d0:	001c 
  d2:	277c 0063 3b09 	movel #6503177,%a3@(140)
  d8:	008c 
  da:	4267           	clrw %sp@-
  dc:	487a 0046      	pea %pc@(0x124)
  e0:	4267           	clrw %sp@-
  e2:	486d fe0a      	pea %a5@(-502)
  e6:	4ead 008a      	jsr %a5@(138)  ; -> CODE 1 + 0x15e
  ea:	3e1f           	movew %sp@+,%d7
  ec:	2f0b           	movel %a3,%sp@-
  ee:	1f3c 0001      	moveb #1,%sp@-
  f2:	4eba ff0c      	jsr %pc@(0x0)
  f6:	4267           	clrw %sp@-
  f8:	487a 002a      	pea %pc@(0x124)
  fc:	4267           	clrw %sp@-
  fe:	486d fe0a      	pea %a5@(-502)
 102:	4ead 008a      	jsr %a5@(138)  ; -> CODE 1 + 0x15e
 106:	3e1f           	movew %sp@+,%d7
 108:	4267           	clrw %sp@-
 10a:	3f2d fe0a      	movew %a5@(-502),%sp@-
 10e:	486e fffa      	pea %fp@(-6)
 112:	2f0b           	movel %a3,%sp@-
 114:	4ead 0092      	jsr %a5@(146)  ; -> CODE 1 + 0x1b4
 118:	3e1f           	movew %sp@+,%d7
 11a:	4cdf 18c0      	moveml %sp@+,%d6-%d7/%a3-%a4
 11e:	4e5e           	unlk %fp
 120:	2e9f           	movel %sp@+,%sp@
 122:	4e75           	rts
 124:	0d57           	bchg %d6,%sp@
 126:	6f72           	bles 0x19a
 128:	6c64           	bges 0x18e
 12a:	2052           	moveal %a2@,%a0
 12c:	6563           	bcss 0x191
 12e:	6f72           	bles 0x1a2
 130:	6473           	bccs 0x1a5
 132:	3f3f           	.short 0x3f3f
 134:	3f3f           	.short 0x3f3f
 136:	4e56 fefe      	linkw %fp,#-258
 13a:	206e 000a      	moveal %fp@(10),%a0
 13e:	43ee ff00      	lea %fp@(-256),%a1
 142:	7040           	moveq #64,%d0
 144:	22d8           	movel %a0@+,%a1@+
 146:	5340           	subqw #1,%d0
 148:	6efa           	bgts 0x144
 14a:	4267           	clrw %sp@-
 14c:	486e ff00      	pea %fp@(-256)
 150:	a88c           	_StringWidth
 152:	302e 0008      	movew %fp@(8),%d0
 156:	905f           	subw %sp@+,%d0
 158:	3d40 fefe      	movew %d0,%fp@(-258)
 15c:	486e ff00      	pea %fp@(-256)
 160:	a884           	_DrawString
 162:	3f2e fefe      	movew %fp@(-258),%sp@-
 166:	4267           	clrw %sp@-
 168:	a894           	_Move
 16a:	4e5e           	unlk %fp
 16c:	205f           	moveal %sp@+,%a0
 16e:	5c4f           	addqw #6,%sp
 170:	4ed0           	jmp %a0@
 172:	4e56 fe54      	linkw %fp,#-428
 176:	48e7 0108      	moveml %d7/%a4,%sp@-
 17a:	206e 000a      	moveal %fp@(10),%a0
 17e:	43ee ff58      	lea %fp@(-168),%a1
 182:	702a           	moveq #42,%d0
 184:	22d8           	movel %a0@+,%a1@+
 186:	5340           	subqw #1,%d0
 188:	6efa           	bgts 0x184
 18a:	1e2e 0008      	moveb %fp@(8),%d7
 18e:	4887           	extw %d7
 190:	3007           	movew %d7,%d0
 192:	5140           	subqw #8,%d0
 194:	6b7a           	bmis 0x210
 196:	0c40 0005      	cmpiw #5,%d0
 19a:	6e74           	bgts 0x210
 19c:	e348           	lslw #1,%d0
 19e:	303b 0006      	movew %pc@(0x1a6,%d0:w),%d0
 1a2:	4efb 0000      	jmp %pc@(0x1a4,%d0:w)
 1a6:	001e 000e      	orib #14,%fp@+
 1aa:	004a           	.short 0x004a
 1ac:	002c 005c 003c 	orib #92,%a4@(60)
 1b2:	41ee fe54      	lea %fp@(-428),%a0
 1b6:	43fa 00e6      	lea %pc@(0x29e),%a1
 1ba:	20d9           	movel %a1@+,%a0@+
 1bc:	20d9           	movel %a1@+,%a0@+
 1be:	3091           	movew %a1@,%a0@
 1c0:	604e           	bras 0x210
 1c2:	41ee fe54      	lea %fp@(-428),%a0
 1c6:	43fa 00ce      	lea %pc@(0x296),%a1
 1ca:	20d9           	movel %a1@+,%a0@+
 1cc:	20d9           	movel %a1@+,%a0@+
 1ce:	6040           	bras 0x210
 1d0:	41ee fe54      	lea %fp@(-428),%a0
 1d4:	43fa 00b6      	lea %pc@(0x28c),%a1
 1d8:	20d9           	movel %a1@+,%a0@+
 1da:	20d9           	movel %a1@+,%a0@+
 1dc:	3091           	movew %a1@,%a0@
 1de:	6030           	bras 0x210
 1e0:	41ee fe54      	lea %fp@(-428),%a0
 1e4:	43fa 009e      	lea %pc@(0x284),%a1
 1e8:	20d9           	movel %a1@+,%a0@+
 1ea:	20d9           	movel %a1@+,%a0@+
 1ec:	6022           	bras 0x210
 1ee:	41ee fe54      	lea %fp@(-428),%a0
 1f2:	43fa 0080      	lea %pc@(0x274),%a1
 1f6:	20d9           	movel %a1@+,%a0@+
 1f8:	20d9           	movel %a1@+,%a0@+
 1fa:	20d9           	movel %a1@+,%a0@+
 1fc:	20d9           	movel %a1@+,%a0@+
 1fe:	6010           	bras 0x210
 200:	41ee fe54      	lea %fp@(-428),%a0
 204:	43fa 0060      	lea %pc@(0x266),%a1
 208:	20d9           	movel %a1@+,%a0@+
 20a:	20d9           	movel %a1@+,%a0@+
 20c:	20d9           	movel %a1@+,%a0@+
 20e:	3091           	movew %a1@,%a0@
 210:	4887           	extw %d7
 212:	2007           	movel %d7,%d0
 214:	c1fc 001c      	mulsw #28,%d0
 218:	41ee fe78      	lea %fp@(-392),%a0
 21c:	49f0 0000      	lea %a0@(0,%d0:w),%a4
 220:	486e fe54      	pea %fp@(-428)
 224:	3f3c 0064      	movew #100,%sp@-
 228:	4eba ff0c      	jsr %pc@(0x136)
 22c:	486c 0004      	pea %a4@(4)
 230:	3f3c 00a0      	movew #160,%sp@-
 234:	4eba ff00      	jsr %pc@(0x136)
 238:	486c 0018      	pea %a4@(24)
 23c:	3f3c 005a      	movew #90,%sp@-
 240:	4eba fef4      	jsr %pc@(0x136)
 244:	486e ff54      	pea %fp@(-172)
 248:	a89a           	_GetPen
 24a:	2f14           	movel %a4@,%sp@-
 24c:	1f07           	moveb %d7,%sp@-
 24e:	3f2e ff56      	movew %fp@(-170),%sp@-
 252:	3f2e ff54      	movew %fp@(-172),%sp@-
 256:	4ead 023a      	jsr %a5@(570)  ; -> CODE 4 + 0x532
 25a:	4cdf 1080      	moveml %sp@+,%d7/%a4
 25e:	4e5e           	unlk %fp
 260:	205f           	moveal %sp@+,%a0
 262:	5c4f           	addqw #6,%sp
 264:	4ed0           	jmp %a0@
 266:	0c46 7265      	cmpiw #29285,%d6
 26a:	6520           	bcss 0x28c
 26c:	536b 6174      	subqw #1,%a3@(24948)
 270:	696e           	bvss 0x2e0
 272:	6700 0e46      	beqw 0x10ba
 276:	6967           	bvss 0x2df
 278:	7572           	.short 0x7572
 27a:	6520           	bcss 0x29c
 27c:	536b 6174      	subqw #1,%a3@(24948)
 280:	696e           	bvss 0x2f0
 282:	6700 0742      	beqw 0x9c6
 286:	6f62           	bles 0x2ea
 288:	736c           	.short 0x736c
 28a:	6564           	bcss 0x2f0
 28c:	0853 6b69      	bchg #105,%a3@
 290:	204a           	moveal %a2,%a0
 292:	756d           	.short 0x756d
 294:	7000           	moveq #0,%d0
 296:	0748 6f74      	movepl %a0@(28532),%d3
 29a:	2044           	moveal %d4,%a0
 29c:	6f67           	bles 0x305
 29e:	0842 6961      	bchg #97,%d2
 2a2:	7468           	moveq #104,%d2
 2a4:	6c6f           	bges 0x315
 2a6:	Address 0x2a8 is out of bounds.
