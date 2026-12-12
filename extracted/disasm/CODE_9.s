; CODE 9: 608 bytes, header jt_offset=704 jt_count=1
; addresses are relative to the code start (resource offset 4)
   0:	4e56 ff00      	linkw %fp,#-256
   4:	206e 000c      	moveal %fp@(12),%a0
   8:	43ee ff00      	lea %fp@(-256),%a1
   c:	7040           	moveq #64,%d0
   e:	22d8           	movel %a0@+,%a1@+
  10:	5340           	subqw #1,%d0
  12:	6efa           	bgts 0xe
  14:	3f2e 000a      	movew %fp@(10),%sp@-
  18:	3f2e 0008      	movew %fp@(8),%sp@-
  1c:	a893           	_MoveTo
  1e:	486e ff00      	pea %fp@(-256)
  22:	a884           	_DrawString
  24:	4e5e           	unlk %fp
  26:	205f           	moveal %sp@+,%a0
  28:	504f           	addqw #8,%sp
  2a:	4ed0           	jmp %a0@
  2c:	4e56 feec      	linkw %fp,#-276
  30:	48e7 0f00      	moveml %d4-%d7,%sp@-
  34:	382e 000a      	movew %fp@(10),%d4
  38:	700a           	moveq #10,%d0
  3a:	2f00           	movel %d0,%sp@-
  3c:	486e fffa      	pea %fp@(-6)
  40:	4ead 005a      	jsr %a5@(90)  ; -> CODE 1 + 0x146
  44:	4ead 01fa      	jsr %a5@(506)  ; -> CODE 4 + 0x2a
  48:	41ed fec6      	lea %a5@(-314),%a0
  4c:	2f08           	movel %a0,%sp@-
  4e:	a873           	_SetPort
  50:	486e ffec      	pea %fp@(-20)
  54:	3f3c 0014      	movew #20,%sp@-
  58:	3f04           	movew %d4,%sp@-
  5a:	3f3c 01ec      	movew #492,%sp@-
  5e:	2004           	movel %d4,%d0
  60:	d07c 0028      	addw #40,%d0
  64:	3f00           	movew %d0,%sp@-
  66:	a8a7           	_SetRect
  68:	486e ffec      	pea %fp@(-20)
  6c:	486d fc46      	pea %a5@(-954)
  70:	a8a5           	_FillRect
  72:	3f3c 0002      	movew #2,%sp@-
  76:	3f3c 0002      	movew #2,%sp@-
  7a:	a89b           	_PenSize
  7c:	486e ffec      	pea %fp@(-20)
  80:	a8a1           	_FrameRect
  82:	486e ffec      	pea %fp@(-20)
  86:	3f3c 0003      	movew #3,%sp@-
  8a:	3f3c 0003      	movew #3,%sp@-
  8e:	a8a9           	_InsetRect
  90:	3f3c 0001      	movew #1,%sp@-
  94:	3f3c 0001      	movew #1,%sp@-
  98:	a89b           	_PenSize
  9a:	302e ffee      	movew %fp@(-18),%d0
  9e:	d07c 0032      	addw #50,%d0
  a2:	3d40 fff2      	movew %d0,%fp@(-14)
  a6:	486e ffec      	pea %fp@(-20)
  aa:	3f3c 0002      	movew #2,%sp@-
  ae:	3f3c 0002      	movew #2,%sp@-
  b2:	a8a9           	_InsetRect
  b4:	4247           	clrw %d7
  b6:	6014           	bras 0xcc
  b8:	486e ffec      	pea %fp@(-20)
  bc:	a8a1           	_FrameRect
  be:	486e ffec      	pea %fp@(-20)
  c2:	3f3c 0032      	movew #50,%sp@-
  c6:	4267           	clrw %sp@-
  c8:	a8a8           	_OffsetRect
  ca:	5247           	addqw #1,%d7
  cc:	0c47 0007      	cmpiw #7,%d7
  d0:	6fe6           	bles 0xb8
  d2:	3d7c 0011 fff2 	movew #17,%fp@(-14)
  d8:	486e ffec      	pea %fp@(-20)
  dc:	a8a1           	_FrameRect
  de:	426e fff8      	clrw %fp@(-8)
  e2:	41ee feec      	lea %fp@(-276),%a0
  e6:	43fa 015a      	lea %pc@(0x242),%a1
  ea:	7006           	moveq #6,%d0
  ec:	20d9           	movel %a1@+,%a0@+
  ee:	5340           	subqw #1,%d0
  f0:	6efa           	bgts 0xec
  f2:	3091           	movew %a1@,%a0@
  f4:	4247           	clrw %d7
  f6:	6054           	bras 0x14c
  f8:	7000           	moveq #0,%d0
  fa:	41ee feec      	lea %fp@(-276),%a0
  fe:	11bc 0003 0000 	moveb #3,%a0@(0,%d0:w)
 104:	486e feec      	pea %fp@(-276)
 108:	2007           	movel %d7,%d0
 10a:	c1fc 0032      	mulsw #50,%d0
 10e:	d07c 0026      	addw #38,%d0
 112:	3f00           	movew %d0,%sp@-
 114:	2004           	movel %d4,%d0
 116:	d07c 0012      	addw #18,%d0
 11a:	3f00           	movew %d0,%sp@-
 11c:	4eba fee2      	jsr %pc@(0x0)
 120:	7a01           	moveq #1,%d5
 122:	6020           	bras 0x144
 124:	4885           	extw %d5
 126:	2005           	movel %d5,%d0
 128:	4885           	extw %d5
 12a:	2205           	movel %d5,%d1
 12c:	5641           	addqw #3,%d1
 12e:	41ee feec      	lea %fp@(-276),%a0
 132:	1430 1000      	moveb %a0@(0,%d1:w),%d2
 136:	0242 00ff      	andiw #255,%d2
 13a:	41ee feec      	lea %fp@(-276),%a0
 13e:	1182 0000      	moveb %d2,%a0@(0,%d0:w)
 142:	5205           	addqb #1,%d5
 144:	0c05 0016      	cmpib #22,%d5
 148:	6fda           	bles 0x124
 14a:	5247           	addqw #1,%d7
 14c:	0c47 0007      	cmpiw #7,%d7
 150:	6fa6           	bles 0xf8
 152:	487a 00e8      	pea %pc@(0x23c)
 156:	3f3c 01b8      	movew #440,%sp@-
 15a:	2004           	movel %d4,%d0
 15c:	d07c 0012      	addw #18,%d0
 160:	3f00           	movew %d0,%sp@-
 162:	4eba fe9c      	jsr %pc@(0x0)
 166:	4247           	clrw %d7
 168:	6000 008c      	braw 0x1f6
 16c:	4a6e 000c      	tstw %fp@(12)
 170:	6f34           	bles 0x1a6
 172:	302e 000c      	movew %fp@(12),%d0
 176:	b06e 0008      	cmpw %fp@(8),%d0
 17a:	6c24           	bges 0x1a0
 17c:	4280           	clrl %d0
 17e:	2f00           	movel %d0,%sp@-
 180:	4267           	clrw %sp@-
 182:	a861           	_Random
 184:	321f           	movew %sp@+,%d1
 186:	201f           	movel %sp@+,%d0
 188:	3001           	movew %d1,%d0
 18a:	ea88           	lsrl #5,%d0
 18c:	c0bc 0000 0003 	andl #3,%d0
 192:	322e 000c      	movew %fp@(12),%d1
 196:	48c1           	extl %d1
 198:	d280           	addl %d0,%d1
 19a:	5381           	subql #1,%d1
 19c:	3c01           	movew %d1,%d6
 19e:	6008           	bras 0x1a8
 1a0:	3c2e 0008      	movew %fp@(8),%d6
 1a4:	6002           	bras 0x1a8
 1a6:	4246           	clrw %d6
 1a8:	4a46           	tstw %d6
 1aa:	6c02           	bges 0x1ae
 1ac:	4246           	clrw %d6
 1ae:	bc6e 0008      	cmpw %fp@(8),%d6
 1b2:	6f04           	bles 0x1b8
 1b4:	3c2e 0008      	movew %fp@(8),%d6
 1b8:	dd6e fff8      	addw %d6,%fp@(-8)
 1bc:	48c6           	extl %d6
 1be:	2f06           	movel %d6,%sp@-
 1c0:	1f3c 0008      	moveb #8,%sp@-
 1c4:	2007           	movel %d7,%d0
 1c6:	c1fc 0032      	mulsw #50,%d0
 1ca:	d07c 0026      	addw #38,%d0
 1ce:	3f00           	movew %d0,%sp@-
 1d0:	2004           	movel %d4,%d0
 1d2:	d07c 0020      	addw #32,%d0
 1d6:	3f00           	movew %d0,%sp@-
 1d8:	4ead 023a      	jsr %a5@(570)  ; -> CODE 4 + 0x532
 1dc:	4a46           	tstw %d6
 1de:	6f14           	bles 0x1f4
 1e0:	3f3c 0001      	movew #1,%sp@-
 1e4:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
 1e8:	700f           	moveq #15,%d0
 1ea:	2f00           	movel %d0,%sp@-
 1ec:	486e fffa      	pea %fp@(-6)
 1f0:	4ead 005a      	jsr %a5@(90)  ; -> CODE 1 + 0x146
 1f4:	5247           	addqw #1,%d7
 1f6:	0c47 0007      	cmpiw #7,%d7
 1fa:	6f00 ff70      	blew 0x16c
 1fe:	302e fff8      	movew %fp@(-8),%d0
 202:	5840           	addqw #4,%d0
 204:	48c0           	extl %d0
 206:	81fc 0008      	divsw #8,%d0
 20a:	3e00           	movew %d0,%d7
 20c:	48c7           	extl %d7
 20e:	2f07           	movel %d7,%sp@-
 210:	1f3c 0008      	moveb #8,%sp@-
 214:	3f3c 01bc      	movew #444,%sp@-
 218:	2004           	movel %d4,%d0
 21a:	d07c 0020      	addw #32,%d0
 21e:	3f00           	movew %d0,%sp@-
 220:	4ead 023a      	jsr %a5@(570)  ; -> CODE 4 + 0x532
 224:	3f3c 0001      	movew #1,%sp@-
 228:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
 22c:	3d47 000e      	movew %d7,%fp@(14)
 230:	4cdf 00f0      	moveml %sp@+,%d4-%d7
 234:	4e5e           	unlk %fp
 236:	205f           	moveal %sp@+,%a0
 238:	5c4f           	addqw #6,%sp
 23a:	4ed0           	jmp %a0@
 23c:	0554           	bchg %d2,%a4@
 23e:	6f74           	bles 0x2b4
 240:	616c           	bsrs 0x2ae
 242:	1855           	.short 0x1855
 244:	5253           	addqw #1,%a3@
 246:	5955           	subqw #4,%a5@
 248:	4746           	.short 0x4746
 24a:	5247           	addqw #1,%d7
 24c:	4954           	.short 0x4954
 24e:	4153           	.short 0x4153
 250:	5549           	subqw #2,%a1
 252:	4744           	.short 0x4744
 254:	5255           	addqw #1,%a5@
 256:	5341           	subqw #1,%d1
 258:	4341           	.short 0x4341
 25a:	4e00           	.short 0x4e00
