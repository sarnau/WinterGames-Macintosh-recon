; CODE 16: 300 bytes, header jt_offset=808 jt_count=1
; addresses are relative to the code start (resource offset 4)
   0:	4e56 fffa      	linkw %fp,#-6
   4:	48e7 0700      	moveml %d5-%d7,%sp@-
   8:	41ed 02a2      	lea %a5@(674),%a0  ; -> CODE 6 + 0x254
   c:	2f08           	movel %a0,%sp@-
   e:	a9f1           	_UnloadSeg
  10:	3f3c 01f6      	movew #502,%sp@-
  14:	1f3c 0001      	moveb #1,%sp@-
  18:	487a 0106      	pea %pc@(0x120)
  1c:	4ead 027a      	jsr %a5@(634)  ; -> CODE 5 + 0x1a6
  20:	42a7           	clrl %sp@-
  22:	3f3c 01f5      	movew #501,%sp@-
  26:	4ead 0282      	jsr %a5@(642)  ; -> CODE 5 + 0x9c
  2a:	2b5f fc6a      	movel %sp@+,%a5@(-918)
  2e:	2b6d feba fc6e 	movel %a5@(-326),%a5@(-914)
  34:	42a7           	clrl %sp@-
  36:	3f3c 01f4      	movew #500,%sp@-
  3a:	4ead 0282      	jsr %a5@(642)  ; -> CODE 5 + 0x9c
  3e:	2b5f feba      	movel %sp@+,%a5@(-326)
  42:	4207           	clrb %d7
  44:	602e           	bras 0x74
  46:	4887           	extw %d7
  48:	2007           	movel %d7,%d0
  4a:	41ed fc56      	lea %a5@(-938),%a0
  4e:	e540           	aslw #2,%d0
  50:	48e7 8080      	moveml %d0/%a0,%sp@-
  54:	42a7           	clrl %sp@-
  56:	2f3a 00c4      	movel %pc@(0x11c),%sp@-
  5a:	4887           	extw %d7
  5c:	2207           	movel %d7,%d1
  5e:	d27c 01f4      	addw #500,%d1
  62:	3f01           	movew %d1,%sp@-
  64:	4ead 01c2      	jsr %a5@(450)  ; -> CODE 4 + 0x130
  68:	221f           	movel %sp@+,%d1
  6a:	4cdf 0101      	moveml %sp@+,%d0/%a0
  6e:	2181 0000      	movel %d1,%a0@(0,%d0:w)
  72:	5207           	addqb #1,%d7
  74:	0c07 0004      	cmpib #4,%d7
  78:	6fcc           	bles 0x46
  7a:	42a7           	clrl %sp@-
  7c:	2f3a 009a      	movel %pc@(0x118),%sp@-
  80:	3f3c 01f4      	movew #500,%sp@-
  84:	4ead 01c2      	jsr %a5@(450)  ; -> CODE 4 + 0x130
  88:	2b5f fc52      	movel %sp@+,%a5@(-942)
  8c:	42a7           	clrl %sp@-
  8e:	2f3a 0084      	movel %pc@(0x114),%sp@-
  92:	3f3c 01f4      	movew #500,%sp@-
  96:	4ead 01c2      	jsr %a5@(450)  ; -> CODE 4 + 0x130
  9a:	2b5f fc82      	movel %sp@+,%a5@(-894)
  9e:	4267           	clrw %sp@-
  a0:	2f2d fc6a      	movel %a5@(-918),%sp@-
  a4:	3f3c 0014      	movew #20,%sp@-
  a8:	4ead 028a      	jsr %a5@(650)  ; -> CODE 5 + 0xcc
  ac:	3a1f           	movew %sp@+,%d5
  ae:	4246           	clrw %d6
  b0:	6044           	bras 0xf6
  b2:	2006           	movel %d6,%d0
  b4:	41ed fc72      	lea %a5@(-910),%a0
  b8:	e540           	aslw #2,%d0
  ba:	48e7 8080      	moveml %d0/%a0,%sp@-
  be:	42a7           	clrl %sp@-
  c0:	48c5           	extl %d5
  c2:	2f05           	movel %d5,%sp@-
  c4:	4ead 020a      	jsr %a5@(522)  ; -> CODE 4 + 0xa8
  c8:	221f           	movel %sp@+,%d1
  ca:	4cdf 0101      	moveml %sp@+,%d0/%a0
  ce:	2181 0000      	movel %d1,%a0@(0,%d0:w)
  d2:	7a0a           	moveq #10,%d5
  d4:	2006           	movel %d6,%d0
  d6:	41ed fc7a      	lea %a5@(-902),%a0
  da:	e540           	aslw #2,%d0
  dc:	48e7 8080      	moveml %d0/%a0,%sp@-
  e0:	42a7           	clrl %sp@-
  e2:	48c5           	extl %d5
  e4:	2f05           	movel %d5,%sp@-
  e6:	4ead 020a      	jsr %a5@(522)  ; -> CODE 4 + 0xa8
  ea:	221f           	movel %sp@+,%d1
  ec:	4cdf 0101      	moveml %sp@+,%d0/%a0
  f0:	2181 0000      	movel %d1,%a0@(0,%d0:w)
  f4:	5246           	addqw #1,%d6
  f6:	0c46 0001      	cmpiw #1,%d6
  fa:	6fb6           	bles 0xb2
  fc:	486d fc3e      	pea %a5@(-962)
 100:	4ead 0102      	jsr %a5@(258)  ; -> CODE 1 + 0x772
 104:	41ed 027a      	lea %a5@(634),%a0  ; -> CODE 5 + 0x1a6
 108:	2f08           	movel %a0,%sp@-
 10a:	a9f1           	_UnloadSeg
 10c:	4cdf 00e0      	moveml %sp@+,%d5-%d7
 110:	4e5e           	unlk %fp
 112:	4e75           	rts
 114:	536c 6564      	subqw #1,%a4@(25956)
 118:	5472 616b 5061 	addqw #2,%a2@(5061)@(72740742)
 11e:	7274 0742 
 122:	6f62           	bles 0x186
 124:	536c 6564      	subqw #1,%a4@(25956)
