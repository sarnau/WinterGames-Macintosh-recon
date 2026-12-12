; CODE 12: 632 bytes, header jt_offset=736 jt_count=3
; addresses are relative to the code start (resource offset 4)
   0:	4e56 0000      	linkw %fp,#0
   4:	1b7c 0003 fe04 	moveb #3,%a5@(-508)
   a:	3f3c 012d      	movew #301,%sp@-
   e:	1f3c 0001      	moveb #1,%sp@-
  12:	4ead 01d2      	jsr %a5@(466)  ; -> CODE 4 + 0x90e
  16:	4e5e           	unlk %fp
  18:	4e75           	rts
  1a:	4e56 fffc      	linkw %fp,#-4
  1e:	48e7 1300      	moveml %d3/%d6-%d7,%sp@-
  22:	1b6e 000a fe00 	moveb %fp@(10),%a5@(-512)
  28:	1b6e 0008 fe02 	moveb %fp@(8),%a5@(-510)
  2e:	7e01           	moveq #1,%d7
  30:	603c           	bras 0x6e
  32:	4206           	clrb %d6
  34:	6030           	bras 0x66
  36:	2007           	movel %d7,%d0
  38:	41ed fcb6      	lea %a5@(-842),%a0
  3c:	c1fc 0024      	mulsw #36,%d0
  40:	4886           	extw %d6
  42:	2206           	movel %d6,%d1
  44:	7400           	moveq #0,%d2
  46:	0242 000f      	andiw #15,%d2
  4a:	3601           	movew %d1,%d3
  4c:	0243 0001      	andiw #1,%d3
  50:	e54b           	lslw #2,%d3
  52:	e249           	lsrw #1,%d1
  54:	d240           	addw %d0,%d1
  56:	41f0 1022      	lea %a0@(22,%d1:w),%a0
  5a:	70f0           	moveq #-16,%d0
  5c:	e738           	rolb %d3,%d0
  5e:	e72a           	lslb %d3,%d2
  60:	c110           	andb %d0,%a0@
  62:	8510           	orb %d2,%a0@
  64:	5206           	addqb #1,%d6
  66:	0c06 0002      	cmpib #2,%d6
  6a:	6fca           	bles 0x36
  6c:	5247           	addqw #1,%d7
  6e:	0c47 0008      	cmpiw #8,%d7
  72:	6fbe           	bles 0x32
  74:	3b7c 000c fdfe 	movew #12,%a5@(-514)
  7a:	1f3c 0001      	moveb #1,%sp@-
  7e:	4ead 01da      	jsr %a5@(474)  ; -> CODE 4 + 0xa46
  82:	4cdf 00c8      	moveml %sp@+,%d3/%d6-%d7
  86:	4e5e           	unlk %fp
  88:	2e9f           	movel %sp@+,%sp@
  8a:	4e75           	rts
  8c:	4e56 ffe6      	linkw %fp,#-26
  90:	48e7 0f00      	moveml %d4-%d7,%sp@-
  94:	426d fdfe      	clrw %a5@(-514)
  98:	4a2d fe00      	tstb %a5@(-512)
  9c:	6612           	bnes 0xb0
  9e:	3b7c 7f80 fdfe 	movew #32640,%a5@(-514)
  a4:	1f3c 0001      	moveb #1,%sp@-
  a8:	4ead 01da      	jsr %a5@(474)  ; -> CODE 4 + 0xa46
  ac:	6000 01be      	braw 0x26c
  b0:	0c2d 0002 fe00 	cmpib #2,%a5@(-512)
  b6:	6626           	bnes 0xde
  b8:	2f2d fe06      	movel %a5@(-506),%sp@-
  bc:	3f3c 0001      	movew #1,%sp@-
  c0:	486e fff6      	pea %fp@(-10)
  c4:	486e fff8      	pea %fp@(-8)
  c8:	486e ffee      	pea %fp@(-18)
  cc:	a98d           	_GetDItem
  ce:	2f2e fff8      	movel %fp@(-8),%sp@-
  d2:	3f3c 03e8      	movew #1000,%sp@-
  d6:	3f3c 03e8      	movew #1000,%sp@-
  da:	a959           	_MoveControl
  dc:	6062           	bras 0x140
  de:	3b7c 4000 fdfe 	movew #16384,%a5@(-514)
  e4:	3d7c 0003 fffe 	movew #3,%fp@(-2)
  ea:	604c           	bras 0x138
  ec:	2f2d fe06      	movel %a5@(-506),%sp@-
  f0:	3f2e fffe      	movew %fp@(-2),%sp@-
  f4:	486e fff6      	pea %fp@(-10)
  f8:	486e fff8      	pea %fp@(-8)
  fc:	486e ffee      	pea %fp@(-18)
 100:	a98d           	_GetDItem
 102:	0c6e 0004 fff6 	cmpiw #4,%fp@(-10)
 108:	662a           	bnes 0x134
 10a:	206e fff8      	moveal %fp@(-8),%a0
 10e:	2050           	moveal %a0@,%a0
 110:	2a28 0018      	movel %a0@(24),%d5
 114:	2005           	movel %d5,%d0
 116:	c0bc 00ff ffff 	andl #16777215,%d0
 11c:	4281           	clrl %d1
 11e:	323c 0005      	movew #5,%d1
 122:	7418           	moveq #24,%d2
 124:	e5a9           	lsll %d2,%d1
 126:	8081           	orl %d1,%d0
 128:	2a00           	movel %d0,%d5
 12a:	206e fff8      	moveal %fp@(-8),%a0
 12e:	2050           	moveal %a0@,%a0
 130:	2145 0018      	movel %d5,%a0@(24)
 134:	526e fffe      	addqw #1,%fp@(-2)
 138:	0c6e 0008 fffe 	cmpiw #8,%fp@(-2)
 13e:	6fac           	bles 0xec
 140:	4206           	clrb %d6
 142:	2f2d fe06      	movel %a5@(-506),%sp@-
 146:	a915           	_ShowWindow
 148:	42a7           	clrl %sp@-
 14a:	486e fffe      	pea %fp@(-2)
 14e:	a991           	_ModalDialog
 150:	302e fffe      	movew %fp@(-2),%d0
 154:	5340           	subqw #1,%d0
 156:	6b48           	bmis 0x1a0
 158:	0c40 0007      	cmpiw #7,%d0
 15c:	6e42           	bgts 0x1a0
 15e:	e348           	lslw #1,%d0
 160:	303b 0006      	movew %pc@(0x168,%d0:w),%d0
 164:	4efb 0000      	jmp %pc@(0x166,%d0:w)
 168:	0012 0012      	orib #18,%a2@
 16c:	0024 0028      	orib #40,%a4@-
 170:	0034 0030 0038 	orib #48,%a4@(38,%d0:w)
 176:	002c 7c01 4207 	orib #1,%a4@(16903)
 17c:	0c6e 0002 fffe 	cmpiw #2,%fp@(-2)
 182:	6604           	bnes 0x188
 184:	426d fdfe      	clrw %a5@(-514)
 188:	6016           	bras 0x1a0
 18a:	7e08           	moveq #8,%d7
 18c:	6012           	bras 0x1a0
 18e:	7e09           	moveq #9,%d7
 190:	600e           	bras 0x1a0
 192:	7e0d           	moveq #13,%d7
 194:	600a           	bras 0x1a0
 196:	7e0b           	moveq #11,%d7
 198:	6006           	bras 0x1a0
 19a:	7e0a           	moveq #10,%d7
 19c:	6002           	bras 0x1a0
 19e:	7e0c           	moveq #12,%d7
 1a0:	4a07           	tstb %d7
 1a2:	6700 0096      	beqw 0x23a
 1a6:	2f2d fe06      	movel %a5@(-506),%sp@-
 1aa:	3f2e fffe      	movew %fp@(-2),%sp@-
 1ae:	486e fff6      	pea %fp@(-10)
 1b2:	486e fff8      	pea %fp@(-8)
 1b6:	486e ffee      	pea %fp@(-18)
 1ba:	a98d           	_GetDItem
 1bc:	4267           	clrw %sp@-
 1be:	2f2e fff8      	movel %fp@(-8),%sp@-
 1c2:	a960           	_GetCtlValue
 1c4:	381f           	movew %sp@+,%d4
 1c6:	4a44           	tstw %d4
 1c8:	6628           	bnes 0x1f2
 1ca:	3f2d fdfe      	movew %a5@(-514),%sp@-
 1ce:	3f3c 0002      	movew #2,%sp@-
 1d2:	4887           	extw %d7
 1d4:	3f07           	movew %d7,%sp@-
 1d6:	4ead 014a      	jsr %a5@(330)  ; -> CODE 1 + 0x550
 1da:	4ead 0152      	jsr %a5@(338)  ; -> CODE 1 + 0x592
 1de:	3f3c 0002      	movew #2,%sp@-
 1e2:	4ead 0132      	jsr %a5@(306)  ; -> CODE 1 + 0x626
 1e6:	3f3c 0002      	movew #2,%sp@-
 1ea:	548f           	addql #2,%sp
 1ec:	3b5f fdfe      	movew %sp@+,%a5@(-514)
 1f0:	6026           	bras 0x218
 1f2:	3f2d fdfe      	movew %a5@(-514),%sp@-
 1f6:	3f3c 0002      	movew #2,%sp@-
 1fa:	4887           	extw %d7
 1fc:	3f07           	movew %d7,%sp@-
 1fe:	4ead 014a      	jsr %a5@(330)  ; -> CODE 1 + 0x550
 202:	4ead 0142      	jsr %a5@(322)  ; -> CODE 1 + 0x5e2
 206:	3f3c 0002      	movew #2,%sp@-
 20a:	4ead 0132      	jsr %a5@(306)  ; -> CODE 1 + 0x626
 20e:	3f3c 0002      	movew #2,%sp@-
 212:	548f           	addql #2,%sp
 214:	3b5f fdfe      	movew %sp@+,%a5@(-514)
 218:	0c2d 0002 fe00 	cmpib #2,%a5@(-512)
 21e:	6604           	bnes 0x224
 220:	7c01           	moveq #1,%d6
 222:	6016           	bras 0x23a
 224:	2f2e fff8      	movel %fp@(-8),%sp@-
 228:	4280           	clrl %d0
 22a:	2204           	movel %d4,%d1
 22c:	5241           	addqw #1,%d1
 22e:	3001           	movew %d1,%d0
 230:	c0bc 0000 0001 	andl #1,%d0
 236:	3f00           	movew %d0,%sp@-
 238:	a963           	_SetCtlValue
 23a:	1006           	moveb %d6,%d0
 23c:	6700 ff0a      	beqw 0x148
 240:	2f2d fe06      	movel %a5@(-506),%sp@-
 244:	a983           	_DisposDialog
 246:	302d fdfe      	movew %a5@(-514),%d0
 24a:	7200           	moveq #0,%d1
 24c:	b041           	cmpw %d1,%d0
 24e:	56c0           	sne %d0
 250:	6712           	beqs 0x264
 252:	c02d fe02      	andb %a5@(-510),%d0
 256:	670c           	beqs 0x264
 258:	303c 0080      	movew #128,%d0
 25c:	806d fdfe      	orw %a5@(-514),%d0
 260:	3b40 fdfe      	movew %d0,%a5@(-514)
 264:	1f3c 0001      	moveb #1,%sp@-
 268:	4ead 01da      	jsr %a5@(474)  ; -> CODE 4 + 0xa46
 26c:	4cdf 00f0      	moveml %sp@+,%d4-%d7
 270:	4e5e           	unlk %fp
 272:	4e75           	rts
