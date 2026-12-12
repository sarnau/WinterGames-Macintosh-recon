; CODE 6: 806 bytes, header jt_offset=624 jt_count=7
; addresses are relative to the code start (resource offset 4)
   0:	4e56 0000      	linkw %fp,#0
   4:	48e7 0108      	moveml %d7/%a4,%sp@-
   8:	3e2e 0008      	movew %fp@(8),%d7
   c:	206e 000a      	moveal %fp@(10),%a0
  10:	2850           	moveal %a0@,%a4
  12:	be54           	cmpw %a4@,%d7
  14:	5ec0           	sgt %d0
  16:	4a47           	tstw %d7
  18:	5dc1           	slt %d1
  1a:	8001           	orb %d1,%d0
  1c:	6706           	beqs 0x24
  1e:	42ae 000e      	clrl %fp@(14)
  22:	600a           	bras 0x2e
  24:	2007           	movel %d7,%d0
  26:	e540           	aslw #2,%d0
  28:	2d74 0002 000e 	movel %a4@(2,%d0:w),%fp@(14)
  2e:	4cdf 1080      	moveml %sp@+,%d7/%a4
  32:	4e5e           	unlk %fp
  34:	205f           	moveal %sp@+,%a0
  36:	5c4f           	addqw #6,%sp
  38:	4ed0           	jmp %a0@
  3a:	4e56 0000      	linkw %fp,#0
  3e:	2f0c           	movel %a4,%sp@-
  40:	286e 0012      	moveal %fp@(18),%a4
  44:	296e 0008 000a 	movel %fp@(8),%a4@(10)
  4a:	42a7           	clrl %sp@-
  4c:	2f2e 000c      	movel %fp@(12),%sp@-
  50:	3f2e 0010      	movew %fp@(16),%sp@-
  54:	4eba ffaa      	jsr %pc@(0x0)
  58:	295f 0004      	movel %sp@+,%a4@(4)
  5c:	42a7           	clrl %sp@-
  5e:	a975           	_TickCount
  60:	289f           	movel %sp@+,%a4@
  62:	7000           	moveq #0,%d0
  64:	1940 0008      	moveb %d0,%a4@(8)
  68:	206c 0004      	moveal %a4@(4),%a0
  6c:	2050           	moveal %a0@,%a0
  6e:	1010           	moveb %a0@,%d0
  70:	0240 00ff      	andiw #255,%d0
  74:	1940 0009      	moveb %d0,%a4@(9)
  78:	285f           	moveal %sp@+,%a4
  7a:	4e5e           	unlk %fp
  7c:	205f           	moveal %sp@+,%a0
  7e:	defc 000e      	addaw #14,%sp
  82:	4ed0           	jmp %a0@
  84:	4e56 fffa      	linkw %fp,#-6
  88:	48e7 0f18      	moveml %d4-%d7/%a3-%a4,%sp@-
  8c:	282e 0008      	movel %fp@(8),%d4
  90:	286e 000c      	moveal %fp@(12),%a4
  94:	206c 0004      	moveal %a4@(4),%a0
  98:	2650           	moveal %a0@,%a3
  9a:	b894           	cmpl %a4@,%d4
  9c:	6c04           	bges 0xa2
  9e:	6000 0130      	braw 0x1d0
  a2:	206c 0004      	moveal %a4@(4),%a0
  a6:	2050           	moveal %a0@,%a0
  a8:	3a28 0002      	movew %a0@(2),%d5
  ac:	102c 0008      	moveb %a4@(8),%d0
  b0:	0240 00ff      	andiw #255,%d0
  b4:	3e00           	movew %d0,%d7
  b6:	7c01           	moveq #1,%d6
  b8:	4280           	clrl %d0
  ba:	122c 0009      	moveb %a4@(9),%d1
  be:	0241 00ff      	andiw #255,%d1
  c2:	3001           	movew %d1,%d0
  c4:	c0bc 0000 0080 	andl #128,%d0
  ca:	4a80           	tstl %d0
  cc:	6702           	beqs 0xd0
  ce:	7c02           	moveq #2,%d6
  d0:	4280           	clrl %d0
  d2:	122c 0009      	moveb %a4@(9),%d1
  d6:	0241 00ff      	andiw #255,%d1
  da:	3001           	movew %d1,%d0
  dc:	c0bc 0000 0001 	andl #1,%d0
  e2:	4a80           	tstl %d0
  e4:	6704           	beqs 0xea
  e6:	de46           	addw %d6,%d7
  e8:	6018           	bras 0x102
  ea:	4280           	clrl %d0
  ec:	122c 0009      	moveb %a4@(9),%d1
  f0:	0241 00ff      	andiw #255,%d1
  f4:	3001           	movew %d1,%d0
  f6:	c0bc 0000 0002 	andl #2,%d0
  fc:	4a80           	tstl %d0
  fe:	6702           	beqs 0x102
 100:	9e46           	subw %d6,%d7
 102:	4a47           	tstw %d7
 104:	5dc0           	slt %d0
 106:	6d08           	blts 0x110
 108:	ba47           	cmpw %d7,%d5
 10a:	5dc1           	slt %d1
 10c:	8001           	orb %d1,%d0
 10e:	676a           	beqs 0x17a
 110:	4280           	clrl %d0
 112:	122c 0009      	moveb %a4@(9),%d1
 116:	0241 00ff      	andiw #255,%d1
 11a:	3001           	movew %d1,%d0
 11c:	c0bc 0000 0004 	andl #4,%d0
 122:	4a80           	tstl %d0
 124:	670c           	beqs 0x132
 126:	4a47           	tstw %d7
 128:	6c04           	bges 0x12e
 12a:	3e05           	movew %d5,%d7
 12c:	604c           	bras 0x17a
 12e:	4247           	clrw %d7
 130:	6048           	bras 0x17a
 132:	4280           	clrl %d0
 134:	122c 0009      	moveb %a4@(9),%d1
 138:	0241 00ff      	andiw #255,%d1
 13c:	3001           	movew %d1,%d0
 13e:	c0bc 0000 0008 	andl #8,%d0
 144:	4a80           	tstl %d0
 146:	6728           	beqs 0x170
 148:	4280           	clrl %d0
 14a:	122c 0009      	moveb %a4@(9),%d1
 14e:	0241 00ff      	andiw #255,%d1
 152:	3001           	movew %d1,%d0
 154:	4281           	clrl %d1
 156:	323c 0003      	movew #3,%d1
 15a:	b380           	eorl %d1,%d0
 15c:	1940 0009      	moveb %d0,%a4@(9)
 160:	4a47           	tstw %d7
 162:	6c04           	bges 0x168
 164:	3e06           	movew %d6,%d7
 166:	6012           	bras 0x17a
 168:	2005           	movel %d5,%d0
 16a:	9046           	subw %d6,%d0
 16c:	3e00           	movew %d0,%d7
 16e:	600a           	bras 0x17a
 170:	102c 0008      	moveb %a4@(8),%d0
 174:	0240 00ff      	andiw #255,%d0
 178:	3e00           	movew %d0,%d7
 17a:	4a33 7004      	tstb %a3@(4,%d7:w)
 17e:	6c08           	bges 0x188
 180:	1033 7004      	moveb %a3@(4,%d7:w),%d0
 184:	4880           	extw %d0
 186:	de40           	addw %d0,%d7
 188:	4280           	clrl %d0
 18a:	122c 0009      	moveb %a4@(9),%d1
 18e:	0241 00ff      	andiw #255,%d1
 192:	3001           	movew %d1,%d0
 194:	c0bc 0000 0080 	andl #128,%d0
 19a:	4a80           	tstl %d0
 19c:	6712           	beqs 0x1b0
 19e:	2007           	movel %d7,%d0
 1a0:	5240           	addqw #1,%d0
 1a2:	1233 0004      	moveb %a3@(4,%d0:w),%d1
 1a6:	4881           	extw %d1
 1a8:	48c1           	extl %d1
 1aa:	d284           	addl %d4,%d1
 1ac:	2881           	movel %d1,%a4@
 1ae:	601c           	bras 0x1cc
 1b0:	4280           	clrl %d0
 1b2:	206c 0004      	moveal %a4@(4),%a0
 1b6:	2050           	moveal %a0@,%a0
 1b8:	1228 0001      	moveb %a0@(1),%d1
 1bc:	0241 00ff      	andiw #255,%d1
 1c0:	3001           	movew %d1,%d0
 1c2:	c0bc 0000 00ff 	andl #255,%d0
 1c8:	d084           	addl %d4,%d0
 1ca:	2880           	movel %d0,%a4@
 1cc:	1947 0008      	moveb %d7,%a4@(8)
 1d0:	4cdf 18f0      	moveml %sp@+,%d4-%d7/%a3-%a4
 1d4:	4e5e           	unlk %fp
 1d6:	205f           	moveal %sp@+,%a0
 1d8:	504f           	addqw #8,%sp
 1da:	4ed0           	jmp %a0@
 1dc:	4e56 fffa      	linkw %fp,#-6
 1e0:	48e7 0118      	moveml %d7/%a3-%a4,%sp@-
 1e4:	286e 0008      	moveal %fp@(8),%a4
 1e8:	206c 0004      	moveal %a4@(4),%a0
 1ec:	2650           	moveal %a0@,%a3
 1ee:	102c 0008      	moveb %a4@(8),%d0
 1f2:	0240 00ff      	andiw #255,%d0
 1f6:	1233 0004      	moveb %a3@(4,%d0:w),%d1
 1fa:	4881           	extw %d1
 1fc:	3e01           	movew %d1,%d7
 1fe:	42a7           	clrl %sp@-
 200:	2f2c 000a      	movel %a4@(10),%sp@-
 204:	3f07           	movew %d7,%sp@-
 206:	4ead 0242      	jsr %a5@(578)  ; -> CODE 4 + 0x206
 20a:	2d5f 000c      	movel %sp@+,%fp@(12)
 20e:	4cdf 1880      	moveml %sp@+,%d7/%a3-%a4
 212:	4e5e           	unlk %fp
 214:	2e9f           	movel %sp@+,%sp@
 216:	4e75           	rts
 218:	4e56 0000      	linkw %fp,#0
 21c:	206d fb7a      	moveal %a5@(-1158),%a0
 220:	2050           	moveal %a0@,%a0
 222:	302e 0008      	movew %fp@(8),%d0
 226:	e540           	aslw #2,%d0
 228:	2b70 0000 fb70 	movel %a0@(0,%d0:w),%a5@(-1168)
 22e:	206d fb7a      	moveal %a5@(-1158),%a0
 232:	2050           	moveal %a0@,%a0
 234:	302e 0008      	movew %fp@(8),%d0
 238:	5240           	addqw #1,%d0
 23a:	e540           	aslw #2,%d0
 23c:	2b70 0000 fb74 	movel %a0@(0,%d0:w),%a5@(-1164)
 242:	302e 0008      	movew %fp@(8),%d0
 246:	5440           	addqw #2,%d0
 248:	3b40 fb78      	movew %d0,%a5@(-1160)
 24c:	4e5e           	unlk %fp
 24e:	205f           	moveal %sp@+,%a0
 250:	544f           	addqw #2,%sp
 252:	4ed0           	jmp %a0@
 254:	4e56 0000      	linkw %fp,#0
 258:	42a7           	clrl %sp@-
 25a:	2f3a 0028      	movel %pc@(0x284),%sp@-
 25e:	3f2e 000a      	movew %fp@(10),%sp@-
 262:	a9a0           	_GetResource
 264:	2b5f fb7a      	movel %sp@+,%a5@(-1158)
 268:	2f2d fb7a      	movel %a5@(-1158),%sp@-
 26c:	a9a2           	_LoadResource
 26e:	2f2d fb7a      	movel %a5@(-1158),%sp@-
 272:	4ead 00ca      	jsr %a5@(202)  ; -> CODE 1 + 0x126
 276:	3f2e 0008      	movew %fp@(8),%sp@-
 27a:	4eba ff9c      	jsr %pc@(0x218)
 27e:	4e5e           	unlk %fp
 280:	2e9f           	movel %sp@+,%sp@
 282:	4e75           	rts
 284:	4c49           	.short 0x4c49
 286:	4d54           	.short 0x4d54
 288:	4e56 0000      	linkw %fp,#0
 28c:	4aad fb7a      	tstl %a5@(-1158)
 290:	6708           	beqs 0x29a
 292:	2f2d fb7a      	movel %a5@(-1158),%sp@-
 296:	4ead 00d2      	jsr %a5@(210)  ; -> CODE 1 + 0x11c
 29a:	4e5e           	unlk %fp
 29c:	4e75           	rts
 29e:	4e56 fffa      	linkw %fp,#-6
 2a2:	48e7 0308      	moveml %d6-%d7/%a4,%sp@-
 2a6:	422e 000c      	clrb %fp@(12)
 2aa:	286e 0008      	moveal %fp@(8),%a4
 2ae:	3c2c 0010      	movew %a4@(16),%d6
 2b2:	bc6d fb76      	cmpw %a5@(-1162),%d6
 2b6:	6f24           	bles 0x2dc
 2b8:	2b6d fb74 fb70 	movel %a5@(-1164),%a5@(-1168)
 2be:	206d fb7a      	moveal %a5@(-1158),%a0
 2c2:	2050           	moveal %a0@,%a0
 2c4:	302d fb78      	movew %a5@(-1160),%d0
 2c8:	e540           	aslw #2,%d0
 2ca:	2b70 0000 fb74 	movel %a0@(0,%d0:w),%a5@(-1164)
 2d0:	526d fb78      	addqw #1,%a5@(-1160)
 2d4:	1d7c 0001 000c 	moveb #1,%fp@(12)
 2da:	60d6           	bras 0x2b2
 2dc:	2006           	movel %d6,%d0
 2de:	906d fb72      	subw %a5@(-1166),%d0
 2e2:	48c0           	extl %d0
 2e4:	322d fb74      	movew %a5@(-1164),%d1
 2e8:	926d fb70      	subw %a5@(-1168),%d1
 2ec:	48c1           	extl %d1
 2ee:	2f00           	movel %d0,%sp@-
 2f0:	2f01           	movel %d1,%sp@-
 2f2:	4ead 012a      	jsr %a5@(298)  ; -> CODE 1 + 0x470
 2f6:	2e1f           	movel %sp@+,%d7
 2f8:	2f07           	movel %d7,%sp@-
 2fa:	302d fb76      	movew %a5@(-1162),%d0
 2fe:	906d fb72      	subw %a5@(-1166),%d0
 302:	48c0           	extl %d0
 304:	2f00           	movel %d0,%sp@-
 306:	4ead 0122      	jsr %a5@(290)  ; -> CODE 1 + 0x4b6
 30a:	302d fb70      	movew %a5@(-1168),%d0
 30e:	48c0           	extl %d0
 310:	d09f           	addl %sp@+,%d0
 312:	2e00           	movel %d0,%d7
 314:	3947 0034      	movew %d7,%a4@(52)
 318:	4cdf 10c0      	moveml %sp@+,%d6-%d7/%a4
 31c:	4e5e           	unlk %fp
 31e:	2e9f           	movel %sp@+,%sp@
 320:	4e75           	rts
