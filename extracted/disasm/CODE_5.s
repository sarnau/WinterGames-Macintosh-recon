; CODE 5: 732 bytes, header jt_offset=600 jt_count=3
; addresses are relative to the code start (resource offset 4)
   0:	4e56 ffee      	linkw %fp,#-18
   4:	48e7 0318      	moveml %d6-%d7/%a3-%a4,%sp@-
   8:	42a7           	clrl %sp@-
   a:	2f2e 000e      	movel %fp@(14),%sp@-
   e:	3f2e 0008      	movew %fp@(8),%sp@-
  12:	a9a0           	_GetResource
  14:	285f           	moveal %sp@+,%a4
  16:	200c           	movel %a4,%d0
  18:	6606           	bnes 0x20
  1a:	42ae 0012      	clrl %fp@(18)
  1e:	606e           	bras 0x8e
  20:	2054           	moveal %a4@,%a0
  22:	2d48 fff0      	movel %a0,%fp@(-16)
  26:	206e fff0      	moveal %fp@(-16),%a0
  2a:	3e10           	movew %a0@,%d7
  2c:	42a7           	clrl %sp@-
  2e:	2007           	movel %d7,%d0
  30:	e540           	aslw #2,%d0
  32:	5440           	addqw #2,%d0
  34:	48c0           	extl %d0
  36:	2f00           	movel %d0,%sp@-
  38:	4ead 0202      	jsr %a5@(514)  ; -> CODE 4 + 0x78
  3c:	265f           	moveal %sp@+,%a3
  3e:	5347           	subqw #1,%d7
  40:	200b           	movel %a3,%d0
  42:	6604           	bnes 0x48
  44:	4ead 0212      	jsr %a5@(530)  ; -> CODE 4 + 0x11e
  48:	2d4b 0012      	movel %a3,%fp@(18)
  4c:	206e 0012      	moveal %fp@(18),%a0
  50:	2050           	moveal %a0@,%a0
  52:	3087           	movew %d7,%a0@
  54:	3d47 ffee      	movew %d7,%fp@(-18)
  58:	4246           	clrw %d6
  5a:	6028           	bras 0x84
  5c:	42a7           	clrl %sp@-
  5e:	2f2e 000a      	movel %fp@(10),%sp@-
  62:	2054           	moveal %a4@,%a0
  64:	2006           	movel %d6,%d0
  66:	e340           	aslw #1,%d0
  68:	3f30 0002      	movew %a0@(2,%d0:w),%sp@-
  6c:	4ead 01c2      	jsr %a5@(450)  ; -> CODE 4 + 0x130
  70:	265f           	moveal %sp@+,%a3
  72:	206e 0012      	moveal %fp@(18),%a0
  76:	2050           	moveal %a0@,%a0
  78:	2006           	movel %d6,%d0
  7a:	e540           	aslw #2,%d0
  7c:	218b 0002      	movel %a3,%a0@(2,%d0:w)
  80:	5246           	addqw #1,%d6
  82:	6906           	bvss 0x8a
  84:	bc6e ffee      	cmpw %fp@(-18),%d6
  88:	6fd2           	bles 0x5c
  8a:	2f0c           	movel %a4,%sp@-
  8c:	a9a3           	_ReleaseResource
  8e:	4cdf 18c0      	moveml %sp@+,%d6-%d7/%a3-%a4
  92:	4e5e           	unlk %fp
  94:	205f           	moveal %sp@+,%a0
  96:	defc 000a      	addaw #10,%sp
  9a:	4ed0           	jmp %a0@
  9c:	4e56 fffc      	linkw %fp,#-4
  a0:	42a7           	clrl %sp@-
  a2:	2f3a 0024      	movel %pc@(0xc8),%sp@-
  a6:	2f3a 001c      	movel %pc@(0xc4),%sp@-
  aa:	3f2e 0008      	movew %fp@(8),%sp@-
  ae:	4eba ff50      	jsr %pc@(0x0)
  b2:	2d5f fffc      	movel %sp@+,%fp@(-4)
  b6:	2d6e fffc 000a 	movel %fp@(-4),%fp@(10)
  bc:	4e5e           	unlk %fp
  be:	205f           	moveal %sp@+,%a0
  c0:	544f           	addqw #2,%sp
  c2:	4ed0           	jmp %a0@
  c4:	5350           	subqw #1,%a0@
  c6:	6174           	bsrs 0x13c
  c8:	5350           	subqw #1,%a0@
  ca:	494e           	.short 0x494e
  cc:	4e56 0000      	linkw %fp,#0
  d0:	48e7 0018      	moveml %a3-%a4,%sp@-
  d4:	206e 000a      	moveal %fp@(10),%a0
  d8:	2650           	moveal %a0@,%a3
  da:	302e 0008      	movew %fp@(8),%d0
  de:	e540           	aslw #2,%d0
  e0:	2073 0002      	moveal %a3@(2,%d0:w),%a0
  e4:	2850           	moveal %a0@,%a4
  e6:	4280           	clrl %d0
  e8:	302c 0004      	movew %a4@(4),%d0
  ec:	c0bc 0000 7fff 	andl #32767,%d0
  f2:	5280           	addql #1,%d0
  f4:	322c 0006      	movew %a4@(6),%d1
  f8:	48c1           	extl %d1
  fa:	2f00           	movel %d0,%sp@-
  fc:	2f01           	movel %d1,%sp@-
  fe:	4ead 012a      	jsr %a5@(298)  ; -> CODE 1 + 0x470
 102:	201f           	movel %sp@+,%d0
 104:	e380           	asll #1,%d0
 106:	5080           	addql #8,%d0
 108:	3d40 000e      	movew %d0,%fp@(14)
 10c:	4cdf 1800      	moveml %sp@+,%a3-%a4
 110:	4e5e           	unlk %fp
 112:	205f           	moveal %sp@+,%a0
 114:	5c4f           	addqw #6,%sp
 116:	4ed0           	jmp %a0@
 118:	4e56 fff2      	linkw %fp,#-14
 11c:	48e7 0718      	moveml %d5-%d7/%a3-%a4,%sp@-
 120:	4247           	clrw %d7
 122:	206e 0008      	moveal %fp@(8),%a0
 126:	2850           	moveal %a0@,%a4
 128:	3d54 fff2      	movew %a4@,%fp@(-14)
 12c:	4246           	clrw %d6
 12e:	6038           	bras 0x168
 130:	2006           	movel %d6,%d0
 132:	e540           	aslw #2,%d0
 134:	2074 0002      	moveal %a4@(2,%d0:w),%a0
 138:	2650           	moveal %a0@,%a3
 13a:	4280           	clrl %d0
 13c:	302b 0004      	movew %a3@(4),%d0
 140:	c0bc 0000 7fff 	andl #32767,%d0
 146:	5280           	addql #1,%d0
 148:	322b 0006      	movew %a3@(6),%d1
 14c:	48c1           	extl %d1
 14e:	2f00           	movel %d0,%sp@-
 150:	2f01           	movel %d1,%sp@-
 152:	4ead 012a      	jsr %a5@(298)  ; -> CODE 1 + 0x470
 156:	201f           	movel %sp@+,%d0
 158:	e380           	asll #1,%d0
 15a:	5080           	addql #8,%d0
 15c:	3e00           	movew %d0,%d7
 15e:	ba47           	cmpw %d7,%d5
 160:	6c02           	bges 0x164
 162:	3a07           	movew %d7,%d5
 164:	5246           	addqw #1,%d6
 166:	6906           	bvss 0x16e
 168:	bc6e fff2      	cmpw %fp@(-14),%d6
 16c:	6fc2           	bles 0x130
 16e:	3d45 000c      	movew %d5,%fp@(12)
 172:	4cdf 18e0      	moveml %sp@+,%d5-%d7/%a3-%a4
 176:	4e5e           	unlk %fp
 178:	2e9f           	movel %sp@+,%sp@
 17a:	4e75           	rts
 17c:	4e56 0000      	linkw %fp,#0
 180:	42a7           	clrl %sp@-
 182:	2f3a 001e      	movel %pc@(0x1a2),%sp@-
 186:	2f3a 0016      	movel %pc@(0x19e),%sp@-
 18a:	3f2e 0008      	movew %fp@(8),%sp@-
 18e:	4eba fe70      	jsr %pc@(0x0)
 192:	2d5f 000a      	movel %sp@+,%fp@(10)
 196:	4e5e           	unlk %fp
 198:	205f           	moveal %sp@+,%a0
 19a:	544f           	addqw #2,%sp
 19c:	4ed0           	jmp %a0@
 19e:	4153           	.short 0x4153
 1a0:	6572           	bcss 0x214
 1a2:	414e           	.short 0x414e
 1a4:	494e           	.short 0x494e
 1a6:	4e56 fef2      	linkw %fp,#-270
 1aa:	48e7 0f00      	moveml %d4-%d7,%sp@-
 1ae:	206e 0008      	moveal %fp@(8),%a0
 1b2:	43ee ff00      	lea %fp@(-256),%a1
 1b6:	7040           	moveq #64,%d0
 1b8:	22d8           	movel %a0@+,%a1@+
 1ba:	5340           	subqw #1,%d0
 1bc:	6efa           	bgts 0x1b8
 1be:	382e 000e      	movew %fp@(14),%d4
 1c2:	4ead 01e2      	jsr %a5@(482)  ; -> CODE 4 + 0x36
 1c6:	2d7c ffff e000 	movel #-8192,%fp@(-266)
 1cc:	fef6 
 1ce:	42a7           	clrl %sp@-
 1d0:	486e fef6      	pea %fp@(-266)
 1d4:	4ead 00e2      	jsr %a5@(226)  ; -> CODE 1 + 0xe2
 1d8:	2d5f fef2      	movel %sp@+,%fp@(-270)
 1dc:	4267           	clrw %sp@-
 1de:	486e ff00      	pea %fp@(-256)
 1e2:	a997           	_OpenResFile
 1e4:	3b5f fe0c      	movew %sp@+,%a5@(-500)
 1e8:	42a7           	clrl %sp@-
 1ea:	3f04           	movew %d4,%sp@-
 1ec:	4eba feae      	jsr %pc@(0x9c)
 1f0:	2b5f feba      	movel %sp@+,%a5@(-326)
 1f4:	4267           	clrw %sp@-
 1f6:	2f2d feba      	movel %a5@(-326),%sp@-
 1fa:	4eba ff1c      	jsr %pc@(0x118)
 1fe:	3c1f           	movew %sp@+,%d6
 200:	42a7           	clrl %sp@-
 202:	2006           	movel %d6,%d0
 204:	e340           	aslw #1,%d0
 206:	d07c 0014      	addw #20,%d0
 20a:	48c0           	extl %d0
 20c:	2f00           	movel %d0,%sp@-
 20e:	4ead 020a      	jsr %a5@(522)  ; -> CODE 4 + 0xa8
 212:	2b5f fe0e      	movel %sp@+,%a5@(-498)
 216:	102e 000c      	moveb %fp@(12),%d0
 21a:	6704           	beqs 0x220
 21c:	3a06           	movew %d6,%d5
 21e:	6002           	bras 0x222
 220:	7a0a           	moveq #10,%d5
 222:	4247           	clrw %d7
 224:	6032           	bras 0x258
 226:	2007           	movel %d7,%d0
 228:	41ed fe98      	lea %a5@(-360),%a0
 22c:	e540           	aslw #2,%d0
 22e:	48e7 8080      	moveml %d0/%a0,%sp@-
 232:	42a7           	clrl %sp@-
 234:	48c5           	extl %d5
 236:	2f05           	movel %d5,%sp@-
 238:	4ead 020a      	jsr %a5@(522)  ; -> CODE 4 + 0xa8
 23c:	221f           	movel %sp@+,%d1
 23e:	4cdf 0101      	moveml %sp@+,%d0/%a0
 242:	2181 0000      	movel %d1,%a0@(0,%d0:w)
 246:	2007           	movel %d7,%d0
 248:	41ed fe98      	lea %a5@(-360),%a0
 24c:	e540           	aslw #2,%d0
 24e:	2070 0000      	moveal %a0@(0,%d0:w),%a0
 252:	10bc ffff      	moveb #-1,%a0@
 256:	5247           	addqw #1,%d7
 258:	0c47 0001      	cmpiw #1,%d7
 25c:	6fc8           	bles 0x226
 25e:	42a7           	clrl %sp@-
 260:	3f04           	movew %d4,%sp@-
 262:	4eba ff18      	jsr %pc@(0x17c)
 266:	2b5f feb6      	movel %sp@+,%a5@(-330)
 26a:	42a7           	clrl %sp@-
 26c:	2f3a 0066      	movel %pc@(0x2d4),%sp@-
 270:	3f04           	movew %d4,%sp@-
 272:	4ead 01c2      	jsr %a5@(450)  ; -> CODE 4 + 0x130
 276:	2b5f feb2      	movel %sp@+,%a5@(-334)
 27a:	2f2d feb2      	movel %a5@(-334),%sp@-
 27e:	4ead 0172      	jsr %a5@(370)  ; -> CODE 3 + 0x0
 282:	42a7           	clrl %sp@-
 284:	a975           	_TickCount
 286:	2b5f feae      	movel %sp@+,%a5@(-338)
 28a:	1b7c 0001 fdfc 	moveb #1,%a5@(-516)
 290:	1b7c 0001 fdfa 	moveb #1,%a5@(-518)
 296:	102d fe04      	moveb %a5@(-508),%d0
 29a:	4880           	extw %d0
 29c:	6b18           	bmis 0x2b6
 29e:	b07c 000f      	cmpw #15,%d0
 2a2:	6e12           	bgts 0x2b6
 2a4:	41fa 002e      	lea %pc@(0x2d4),%a0
 2a8:	3200           	movew %d0,%d1
 2aa:	e649           	lsrw #3,%d1
 2ac:	4441           	negw %d1
 2ae:	0130 10ff      	btst %d0,%a0@(ffffffffffffffff,%d1:w)
 2b2:	0a3c 0004      	eorib #4,%ccr
 2b6:	6608           	bnes 0x2c0
 2b8:	1b7c 0003 fdfb 	moveb #3,%a5@(-517)
 2be:	6006           	bras 0x2c6
 2c0:	1b7c 0001 fdfb 	moveb #1,%a5@(-517)
 2c6:	4cdf 00f0      	moveml %sp@+,%d4-%d7
 2ca:	4e5e           	unlk %fp
 2cc:	205f           	moveal %sp@+,%a0
 2ce:	504f           	addqw #8,%sp
 2d0:	4ed0           	jmp %a0@
 2d2:	2900           	movel %d0,%a4@-
 2d4:	536e 6454      	subqw #1,%fp@(25684)
