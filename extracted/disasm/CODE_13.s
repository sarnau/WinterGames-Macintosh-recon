; CODE 13: 208 bytes, header jt_offset=760 jt_count=2
; addresses are relative to the code start (resource offset 4)
   0:	4e56 0000      	linkw %fp,#0
   4:	1b7c 0006 fe04 	moveb #6,%a5@(-508)
   a:	3f3c 01b8      	movew #440,%sp@-
   e:	1f3c 0001      	moveb #1,%sp@-
  12:	4ead 01d2      	jsr %a5@(466)  ; -> CODE 4 + 0x90e
  16:	4e5e           	unlk %fp
  18:	4e75           	rts
  1a:	4e56 0000      	linkw %fp,#0
  1e:	2f0c           	movel %a4,%sp@-
  20:	286e 0008      	moveal %fp@(8),%a4
  24:	0c6c 0001 fffe 	cmpiw #1,%a4@(-2)
  2a:	6602           	bnes 0x2e
  2c:	6056           	bras 0x84
  2e:	302c fffe      	movew %a4@(-2),%d0
  32:	5540           	subqw #2,%d0
  34:	3f00           	movew %d0,%sp@-
  36:	4ead 0112      	jsr %a5@(274)  ; -> CODE 1 + 0x34a
  3a:	2f2d fe06      	movel %a5@(-506),%sp@-
  3e:	3f2c fffe      	movew %a4@(-2),%sp@-
  42:	486c fff8      	pea %a4@(-8)
  46:	486c fffa      	pea %a4@(-6)
  4a:	486c fff0      	pea %a4@(-16)
  4e:	a98d           	_GetDItem
  50:	2f2c fffa      	movel %a4@(-6),%sp@-
  54:	3f3c 0001      	movew #1,%sp@-
  58:	a963           	_SetCtlValue
  5a:	4a6c ffee      	tstw %a4@(-18)
  5e:	671e           	beqs 0x7e
  60:	2f2d fe06      	movel %a5@(-506),%sp@-
  64:	3f2c ffee      	movew %a4@(-18),%sp@-
  68:	486c fff8      	pea %a4@(-8)
  6c:	486c fffa      	pea %a4@(-6)
  70:	486c fff0      	pea %a4@(-16)
  74:	a98d           	_GetDItem
  76:	2f2c fffa      	movel %a4@(-6),%sp@-
  7a:	4267           	clrw %sp@-
  7c:	a963           	_SetCtlValue
  7e:	396c fffe ffee 	movew %a4@(-2),%a4@(-18)
  84:	285f           	moveal %sp@+,%a4
  86:	4e5e           	unlk %fp
  88:	2e9f           	movel %sp@+,%sp@
  8a:	4e75           	rts
  8c:	4e56 ffee      	linkw %fp,#-18
  90:	426e ffee      	clrw %fp@(-18)
  94:	486e fffe      	pea %fp@(-2)
  98:	4ead 00ba      	jsr %a5@(186)  ; -> CODE 1 + 0x3c6
  9c:	546e fffe      	addqw #2,%fp@(-2)
  a0:	2f0e           	movel %fp,%sp@-
  a2:	4eba ff76      	jsr %pc@(0x1a)
  a6:	42a7           	clrl %sp@-
  a8:	486e fffe      	pea %fp@(-2)
  ac:	a991           	_ModalDialog
  ae:	2f0e           	movel %fp,%sp@-
  b0:	4eba ff68      	jsr %pc@(0x1a)
  b4:	0c6e 0001 fffe 	cmpiw #1,%fp@(-2)
  ba:	66ea           	bnes 0xa6
  bc:	2f2d fe06      	movel %a5@(-506),%sp@-
  c0:	a983           	_DisposDialog
  c2:	4267           	clrw %sp@-
  c4:	4ead 01da      	jsr %a5@(474)  ; -> CODE 4 + 0xa46
  c8:	4e5e           	unlk %fp
  ca:	4e75           	rts
