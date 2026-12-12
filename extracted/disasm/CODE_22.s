; CODE 22: 338 bytes, header jt_offset=912 jt_count=2
; addresses are relative to the code start (resource offset 4)
   0:	4e56 fff8      	linkw %fp,#-8
   4:	42a7           	clrl %sp@-
   6:	2f3a 006c      	movel %pc@(0x74),%sp@-
   a:	3f3c 0064      	movew #100,%sp@-
   e:	a9a0           	_GetResource
  10:	2b5f feb2      	movel %sp@+,%a5@(-334)
  14:	2f2d feb2      	movel %a5@(-334),%sp@-
  18:	4ead 0172      	jsr %a5@(370)  ; -> CODE 3 + 0x0
  1c:	41ed fec6      	lea %a5@(-314),%a0
  20:	2f08           	movel %a0,%sp@-
  22:	a873           	_SetPort
  24:	486e fff8      	pea %fp@(-8)
  28:	3f3c 0028      	movew #40,%sp@-
  2c:	3f3c 0028      	movew #40,%sp@-
  30:	3f3c 01d3      	movew #467,%sp@-
  34:	3f3c 00f5      	movew #245,%sp@-
  38:	a8a7           	_SetRect
  3a:	486e fff8      	pea %fp@(-8)
  3e:	486d fc46      	pea %a5@(-954)
  42:	a8a5           	_FillRect
  44:	486e fff8      	pea %fp@(-8)
  48:	a8a1           	_FrameRect
  4a:	3f3c 00c8      	movew #200,%sp@-
  4e:	3f3c 003c      	movew #60,%sp@-
  52:	a893           	_MoveTo
  54:	487a 0010      	pea %pc@(0x66)
  58:	a884           	_DrawString
  5a:	a850           	_InitCursor
  5c:	486d ffa8      	pea %a5@(-88)
  60:	a851           	_SetCursor
  62:	4e5e           	unlk %fp
  64:	4e75           	rts
  66:	0d57           	bchg %d6,%sp@
  68:	6f72           	bles 0xdc
  6a:	6c64           	bges 0xd0
  6c:	2052           	moveal %a2@,%a0
  6e:	6563           	bcss 0xd3
  70:	6f72           	bles 0xe4
  72:	6473           	bccs 0xe7
  74:	536e 6454      	subqw #1,%fp@(25684)
  78:	4e56 ff48      	linkw %fp,#-184
  7c:	48e7 0300      	moveml %d6-%d7,%sp@-
  80:	41ee ff54      	lea %fp@(-172),%a0
  84:	2f08           	movel %a0,%sp@-
  86:	4ead 038a      	jsr %a5@(906)  ; -> CODE 20 + 0x62
  8a:	41ee ff54      	lea %fp@(-172),%a0
  8e:	2f08           	movel %a0,%sp@-
  90:	4267           	clrw %sp@-
  92:	4ead 0382      	jsr %a5@(898)  ; -> CODE 20 + 0x0
  96:	41ed 0382      	lea %a5@(898),%a0  ; -> CODE 20 + 0x0
  9a:	2f08           	movel %a0,%sp@-
  9c:	a9f1           	_UnloadSeg
  9e:	3f3c 0013      	movew #19,%sp@-
  a2:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
  a6:	4246           	clrw %d6
  a8:	7e08           	moveq #8,%d7
  aa:	6034           	bras 0xe0
  ac:	4887           	extw %d7
  ae:	2007           	movel %d7,%d0
  b0:	c1fc 001c      	mulsw #28,%d0
  b4:	43ee fe74      	lea %fp@(-396),%a1
  b8:	41f1 0000      	lea %a1@(0,%d0:w),%a0
  bc:	2d48 ff48      	movel %a0,%fp@(-184)
  c0:	3f3c 0037      	movew #55,%sp@-
  c4:	2006           	movel %d6,%d0
  c6:	c1fc 0014      	mulsw #20,%d0
  ca:	d07c 0064      	addw #100,%d0
  ce:	3f00           	movew %d0,%sp@-
  d0:	a893           	_MoveTo
  d2:	486e ff54      	pea %fp@(-172)
  d6:	1f07           	moveb %d7,%sp@-
  d8:	4ead 0392      	jsr %a5@(914)  ; -> CODE 20 + 0x172
  dc:	5246           	addqw #1,%d6
  de:	5207           	addqb #1,%d7
  e0:	0c07 000d      	cmpib #13,%d7
  e4:	6fc6           	bles 0xac
  e6:	486e ff4c      	pea %fp@(-180)
  ea:	3f3c 0096      	movew #150,%sp@-
  ee:	3f3c 00dc      	movew #220,%sp@-
  f2:	3f3c 00c8      	movew #200,%sp@-
  f6:	3f3c 00f0      	movew #240,%sp@-
  fa:	a8a7           	_SetRect
  fc:	486e ff4c      	pea %fp@(-180)
 100:	3f3c 0008      	movew #8,%sp@-
 104:	3f3c 0008      	movew #8,%sp@-
 108:	a8b0           	_FrameRoundRect
 10a:	3f3c 00a8      	movew #168,%sp@-
 10e:	3f3c 00ea      	movew #234,%sp@-
 112:	a893           	_MoveTo
 114:	487a 0034      	pea %pc@(0x14a)
 118:	a884           	_DrawString
 11a:	a850           	_InitCursor
 11c:	1f3c 0001      	moveb #1,%sp@-
 120:	4267           	clrw %sp@-
 122:	4ead 0042      	jsr %a5@(66)  ; -> CODE 1 + 0x7a2
 126:	4ead 0182      	jsr %a5@(386)  ; -> CODE 3 + 0x18
 12a:	2f2d feb2      	movel %a5@(-334),%sp@-
 12e:	4ead 00da      	jsr %a5@(218)  ; -> CODE 1 + 0x112
 132:	2f2d feb2      	movel %a5@(-334),%sp@-
 136:	4ead 00d2      	jsr %a5@(210)  ; -> CODE 1 + 0x11c
 13a:	1f3c 0001      	moveb #1,%sp@-
 13e:	4ead 01da      	jsr %a5@(474)  ; -> CODE 4 + 0xa46
 142:	4cdf 00c0      	moveml %sp@+,%d6-%d7
 146:	4e5e           	unlk %fp
 148:	4e75           	rts
 14a:	024f           	.short 0x024f
 14c:	4b00           	.short 0x4b00
