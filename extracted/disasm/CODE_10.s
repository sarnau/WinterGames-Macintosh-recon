; CODE 10: 346 bytes, header jt_offset=712 jt_count=3
; addresses are relative to the code start (resource offset 4)
   0:	4e56 fff8      	linkw %fp,#-8
   4:	486e fff8      	pea %fp@(-8)
   8:	303c 0100      	movew #256,%d0
   c:	906e 000a      	subw %fp@(10),%d0
  10:	3f00           	movew %d0,%sp@-
  12:	303c 00aa      	movew #170,%d0
  16:	906e 0008      	subw %fp@(8),%d0
  1a:	3f00           	movew %d0,%sp@-
  1c:	302e 000a      	movew %fp@(10),%d0
  20:	d07c 0100      	addw #256,%d0
  24:	3f00           	movew %d0,%sp@-
  26:	302e 0008      	movew %fp@(8),%d0
  2a:	d07c 00aa      	addw #170,%d0
  2e:	3f00           	movew %d0,%sp@-
  30:	a8a7           	_SetRect
  32:	486e fff8      	pea %fp@(-8)
  36:	4ead 0232      	jsr %a5@(562)  ; -> CODE 4 + 0x85a
  3a:	4e5e           	unlk %fp
  3c:	2e9f           	movel %sp@+,%sp@
  3e:	4e75           	rts
  40:	4e56 0000      	linkw %fp,#0
  44:	3f3c 0028      	movew #40,%sp@-
  48:	3f3c 0028      	movew #40,%sp@-
  4c:	4eba ffb2      	jsr %pc@(0x0)
  50:	3f3c 0100      	movew #256,%sp@-
  54:	3f3c 00aa      	movew #170,%sp@-
  58:	4ead 022a      	jsr %a5@(554)  ; -> CODE 4 + 0x86c
  5c:	422d fb6f      	clrb %a5@(-1169)
  60:	4e5e           	unlk %fp
  62:	4e75           	rts
  64:	4e56 fff0      	linkw %fp,#-16
  68:	48e7 0f00      	moveml %d4-%d7,%sp@-
  6c:	4267           	clrw %sp@-
  6e:	3f3c ffff      	movew #-1,%sp@-
  72:	486d ffec      	pea %a5@(-20)
  76:	4ead 00b2      	jsr %a5@(178)  ; -> CODE 1 + 0x32e
  7a:	101f           	moveb %sp@+,%d0
  7c:	6728           	beqs 0xa6
  7e:	4280           	clrl %d0
  80:	302d fffa      	movew %a5@(-6),%d0
  84:	c0bc 0000 0100 	andl #256,%d0
  8a:	4a80           	tstl %d0
  8c:	6718           	beqs 0xa6
  8e:	203c 0000 00ff 	movel #255,%d0
  94:	c0ad ffee      	andl %a5@(-18),%d0
  98:	0c80 0000 002e 	cmpil #46,%d0
  9e:	6606           	bnes 0xa6
  a0:	1b7c 0001 fe03 	moveb #1,%a5@(-509)
  a6:	422e fff2      	clrb %fp@(-14)
  aa:	486e fffc      	pea %fp@(-4)
  ae:	a972           	_GetMouse
  b0:	302e fffe      	movew %fp@(-2),%d0
  b4:	907c 0100      	subw #256,%d0
  b8:	3d40 fff8      	movew %d0,%fp@(-8)
  bc:	3c2e fff8      	movew %fp@(-8),%d6
  c0:	302e fffc      	movew %fp@(-4),%d0
  c4:	907c 00aa      	subw #170,%d0
  c8:	3800           	movew %d0,%d4
  ca:	3a04           	movew %d4,%d5
  cc:	4a6e fff8      	tstw %fp@(-8)
  d0:	6c06           	bges 0xd8
  d2:	2006           	movel %d6,%d0
  d4:	4440           	negw %d0
  d6:	3c00           	movew %d0,%d6
  d8:	4a44           	tstw %d4
  da:	6c06           	bges 0xe2
  dc:	2005           	movel %d5,%d0
  de:	4440           	negw %d0
  e0:	3a00           	movew %d0,%d5
  e2:	0c46 0020      	cmpiw #32,%d6
  e6:	5ec0           	sgt %d0
  e8:	6e0a           	bgts 0xf4
  ea:	0c45 0020      	cmpiw #32,%d5
  ee:	5ec1           	sgt %d1
  f0:	8001           	orb %d1,%d0
  f2:	6732           	beqs 0x126
  f4:	1d7c 0001 fff2 	moveb #1,%fp@(-14)
  fa:	ba46           	cmpw %d6,%d5
  fc:	6c0e           	bges 0x10c
  fe:	4a6e fff8      	tstw %fp@(-8)
 102:	6f04           	bles 0x108
 104:	7e03           	moveq #3,%d7
 106:	600e           	bras 0x116
 108:	7e04           	moveq #4,%d7
 10a:	600a           	bras 0x116
 10c:	4a44           	tstw %d4
 10e:	6f04           	bles 0x114
 110:	7e02           	moveq #2,%d7
 112:	6002           	bras 0x116
 114:	7e01           	moveq #1,%d7
 116:	be2d fb6f      	cmpb %a5@(-1169),%d7
 11a:	6708           	beqs 0x124
 11c:	1b47 fb6f      	moveb %d7,%a5@(-1169)
 120:	1d47 0008      	moveb %d7,%fp@(8)
 124:	6004           	bras 0x12a
 126:	422e 0008      	clrb %fp@(8)
 12a:	4267           	clrw %sp@-
 12c:	a974           	_Button
 12e:	101f           	moveb %sp@+,%d0
 130:	670a           	beqs 0x13c
 132:	422e 0008      	clrb %fp@(8)
 136:	1d7c 0001 fff2 	moveb #1,%fp@(-14)
 13c:	102e fff2      	moveb %fp@(-14),%d0
 140:	670c           	beqs 0x14e
 142:	3f3c 0100      	movew #256,%sp@-
 146:	3f3c 00aa      	movew #170,%sp@-
 14a:	4ead 022a      	jsr %a5@(554)  ; -> CODE 4 + 0x86c
 14e:	4cdf 00f0      	moveml %sp@+,%d4-%d7
 152:	4e5e           	unlk %fp
 154:	4e75           	rts
