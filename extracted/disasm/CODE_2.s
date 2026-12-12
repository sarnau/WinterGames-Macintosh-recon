; CODE 2: 270 bytes, header jt_offset=312 jt_count=1
; addresses are relative to the code start (resource offset 4)
   0:	4e56 fff8      	linkw %fp,#-8
   4:	4eba 00ee      	jsr %pc@(0xf4)
   8:	41ed fec6      	lea %a5@(-314),%a0
   c:	2b48 ffa2      	movel %a0,%a5@(-94)
  10:	41ed ff32      	lea %a5@(-206),%a0
  14:	2b48 ff9e      	movel %a0,%a5@(-98)
  18:	41ed fec6      	lea %a5@(-314),%a0
  1c:	2f08           	movel %a0,%sp@-
  1e:	a86f           	_OpenPort
  20:	41ed ff32      	lea %a5@(-206),%a0
  24:	2f08           	movel %a0,%sp@-
  26:	a86f           	_OpenPort
  28:	42a7           	clrl %sp@-
  2a:	4ead 002a      	jsr %a5@(42)  ; -> CODE 1 + 0x684
  2e:	2b5f ff34      	movel %sp@+,%a5@(-204)
  32:	486d fc26      	pea %a5@(-986)
  36:	4ead 006a      	jsr %a5@(106)  ; -> CODE 1 + 0x8fa
  3a:	4e5e           	unlk %fp
  3c:	4e75           	rts
  3e:	4e56 fff6      	linkw %fp,#-10
  42:	48e7 0018      	moveml %a3-%a4,%sp@-
  46:	422d ffa7      	clrb %a5@(-89)
  4a:	422d fdfd      	clrb %a5@(-515)
  4e:	422d fdfc      	clrb %a5@(-516)
  52:	486d febe      	pea %a5@(-322)
  56:	4ead 00aa      	jsr %a5@(170)  ; -> CODE 1 + 0x940
  5a:	426d fdfe      	clrw %a5@(-514)
  5e:	42a7           	clrl %sp@-
  60:	3f3c 0004      	movew #4,%sp@-
  64:	a9b9           	_GetCursor
  66:	285f           	moveal %sp@+,%a4
  68:	2054           	moveal %a4@,%a0
  6a:	43ed ffa8      	lea %a5@(-88),%a1
  6e:	7011           	moveq #17,%d0
  70:	22d8           	movel %a0@+,%a1@+
  72:	5340           	subqw #1,%d0
  74:	6efa           	bgts 0x70
  76:	2f0c           	movel %a4,%sp@-
  78:	a9a3           	_ReleaseResource
  7a:	486d ffa8      	pea %a5@(-88)
  7e:	a851           	_SetCursor
  80:	4eba ff7e      	jsr %pc@(0x0)
  84:	42a7           	clrl %sp@-
  86:	2f3a 003e      	movel %pc@(0xc6),%sp@-
  8a:	4267           	clrw %sp@-
  8c:	a9a0           	_GetResource
  8e:	265f           	moveal %sp@+,%a3
  90:	2f0b           	movel %a3,%sp@-
  92:	4ead 00ca      	jsr %a5@(202)  ; -> CODE 1 + 0x126
  96:	487a 0024      	pea %pc@(0xbc)
  9a:	4ead 0032      	jsr %a5@(50)  ; -> CODE 1 + 0x81c
  9e:	1f3c 0001      	moveb #1,%sp@-
  a2:	3f3c 04b0      	movew #1200,%sp@-
  a6:	4ead 0042      	jsr %a5@(66)  ; -> CODE 1 + 0x7a2
  aa:	a853           	_ShowCursor
  ac:	4ead 0162      	jsr %a5@(354)  ; -> CODE 3 + 0xca
  b0:	4eba 0018      	jsr %pc@(0xca)
  b4:	4cdf 1800      	moveml %sp@+,%a3-%a4
  b8:	4e5e           	unlk %fp
  ba:	4e75           	rts
  bc:	0954           	bchg %d4,%a4@
  be:	6974           	bvss 0x134
  c0:	6c65           	bges 0x127
  c2:	2e50           	moveal %a0@,%sp
  c4:	6963           	bvss 0x129
  c6:	4344           	.short 0x4344
  c8:	4546           	.short 0x4546
  ca:	4e56 0000      	linkw %fp,#0
  ce:	422d fb82      	clrb %a5@(-1150)
  d2:	422d fb83      	clrb %a5@(-1149)
  d6:	41ed fb83      	lea %a5@(-1149),%a0
  da:	2f08           	movel %a0,%sp@-
  dc:	41ed fb82      	lea %a5@(-1150),%a0
  e0:	2f08           	movel %a0,%sp@-
  e2:	4ead 011a      	jsr %a5@(282)  ; -> CODE 1 + 0x6ea
  e6:	4e5e           	unlk %fp
  e8:	4e75           	rts
  ea:	d345           	addxw %d5,%d1
  ec:	5455           	addqw #2,%a5@
  ee:	5049           	addqw #8,%a1
  f0:	4e54 0000      	linkw %a4,#0
  f4:	2f38 09de      	movel 0x9de,%sp@-
  f8:	a86d           	_InitPort
  fa:	2f38 09ee      	movel 0x9ee,%sp@-
  fe:	2078 09de      	moveal 0x9de,%a0
 102:	4868 0010      	pea %a0@(16)
 106:	a8df           	_RectRgn
 108:	4e75           	rts
