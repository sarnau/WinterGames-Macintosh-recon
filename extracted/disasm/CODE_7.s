; CODE 7: 4892 bytes, header jt_offset=680 jt_count=2
; addresses are relative to the code start (resource offset 4)
       0:	4e56 0000      	linkw %fp,#0
       4:	4cee 0300 0008 	moveml %fp@(8),%a0-%a1
       a:	3011           	movew %a1@,%d0
       c:	43fa 0016      	lea %pc@(0x24),%a1
      10:	d2c0           	addaw %d0,%a1
      12:	2089           	movel %a1,%a0@
      14:	4e5e           	unlk %fp
      16:	205f           	moveal %sp@+,%a0
      18:	defc 0008      	addaw #8,%sp
      1c:	4ed0           	jmp %a0@
      1e:	554e           	subqw #2,%fp
      20:	4f46           	.short 0x4f46
      22:	4653           	notw %a3@
      24:	000e           	.short 0x000e
      26:	001a 0000      	orib #0,%a2@+
      2a:	0000 00ff      	orib #-1,%d0
      2e:	001c 0400      	orib #0,%a4@+
      32:	283c 290a 2a3c 	movel #688532028,%d4
      38:	290a           	movel %a2,%a4@-
      3a:	2812           	movel %a2@,%d4
      3c:	ff00           	.short 0xff00
      3e:	ff00           	.short 0xff00
      40:	002a 0044 0007 	orib #68,%a2@(7)
      46:	0000 00ff      	orib #-1,%d0
      4a:	001c 0000      	orib #0,%a4@+
      4e:	221e           	movel %fp@+,%d1
      50:	230a           	movel %a2,%a1@-
      52:	240a           	movel %a2,%d2
      54:	2808           	movel %a0,%d4
      56:	250a           	movel %a2,%a2@-
      58:	260a           	movel %a2,%d3
      5a:	271e           	movel %fp@+,%a3@-
      5c:	260a           	movel %a2,%d3
      5e:	250a           	movel %a2,%a2@-
      60:	2808           	movel %a0,%d4
      62:	240a           	movel %a2,%d2
      64:	230a           	movel %a2,%a1@-
      66:	ff00           	.short 0xff00
      68:	0400 0504      	subib #4,%d0
      6c:	00fe           	.short 0x00fe
      6e:	0000 0405      	orib #5,%d0
      72:	0b0a 00fe      	movepw %a2@(254),%d5
      76:	0000 040b      	orib #11,%d0
      7a:	0c04 00fe      	cmpib #-2,%d4
      7e:	0000 0100      	orib #0,%d0
      82:	0cff           	.short 0x0cff
      84:	00c6           	.short 0x00c6
      86:	0000 0200      	orib #0,%d0
      8a:	0cff           	.short 0x0cff
      8c:	00c6           	.short 0x00c6
      8e:	0000 0500      	orib #0,%d0
      92:	0cff           	.short 0x0cff
      94:	00c6           	.short 0x00c6
      96:	0000 0908      	orib #8,%d0
      9a:	0c01 0114      	cmpib #20,%d1
      9e:	0000 0900      	orib #0,%d0
      a2:	0201 013c      	andib #60,%d1
      a6:	0000 0902      	orib #2,%d0
      aa:	0607 0114      	addib #20,%d7
      ae:	0000 0906      	orib #6,%d0
      b2:	0807 013c      	btst #60,%d7
      b6:	0000 0600      	orib #0,%d0
      ba:	0cff           	.short 0x0cff
      bc:	00c6           	.short 0x00c6
      be:	0000 0a08      	orib #8,%d0
      c2:	0c01 0122      	cmpib #34,%d1
      c6:	0000 0a00      	orib #0,%d0
      ca:	0201 014a      	andib #74,%d1
      ce:	0000 0a02      	orib #2,%d0
      d2:	0607 0122      	addib #34,%d7
      d6:	0000 0a06      	orib #6,%d0
      da:	0807 014a      	btst #74,%d7
      de:	0000 0f00      	orib #0,%d0
      e2:	0c04 0186      	cmpib #-122,%d4
      e6:	0000 ff00      	orib #0,%d0
      ea:	00d4           	.short 0x00d4
      ec:	001a 0000      	orib #0,%a2@+
      f0:	0001 03ff      	orib #-1,%d1
      f4:	001c 0300      	orib #0,%a4@+
      f8:	2f08           	movel %a0,%sp@-
      fa:	3006           	movew %d6,%d0
      fc:	3119           	movew %a1@+,%a0@-
      fe:	3208           	movew %a0,%d1
     100:	2814           	movel %a4@,%d4
     102:	ff00           	.short 0xff00
     104:	00ee           	.short 0x00ee
     106:	001a 0000      	orib #0,%a2@+
     10a:	0001 03ff      	orib #-1,%d1
     10e:	001c 0300      	orib #0,%a4@+
     112:	330a           	movew %a2,%a1@-
     114:	3414           	movew %a4@,%d2
     116:	350f           	movew %sp,%a2@-
     118:	360c           	movew %a4,%d3
     11a:	370c           	movew %a4,%a3@-
     11c:	380c           	movew %a4,%d4
     11e:	2814           	movel %a4@,%d4
     120:	ff00           	.short 0xff00
     122:	010c 001a      	movepw %a4@(26),%d0
     126:	0008           	.short 0x0008
     128:	0000 00ff      	orib #-1,%d0
     12c:	01a0           	bclr %d0,%a0@-
     12e:	0400 3907      	subib #7,%d0
     132:	3a07           	movew %d7,%d5
     134:	3b08           	movew %a0,%a5@-
     136:	ff00           	.short 0xff00
     138:	0130 001a      	btst %d0,%a0@(1a,%d0:w)
     13c:	0007 0402      	orib #2,%d7
     140:	00ff           	.short 0x00ff
     142:	0166           	bchg %d0,%fp@-
     144:	0000 0130      	orib #48,%d0
     148:	001a 0007      	orib #7,%a2@+
     14c:	0602 00ff      	addib #-1,%d2
     150:	0158           	bchg %d0,%a0@+
     152:	0000 0606      	orib #6,%d0
     156:	2f1e           	movel %fp@+,%sp@-
     158:	0704           	btst %d3,%d4
     15a:	0806 0906      	btst #6,%d6
     15e:	ff00           	.short 0xff00
     160:	0174 001a      	bchg %d0,%a4@(1a,%d0:w)
     164:	0007 0400      	orib #0,%d7
     168:	00ff           	.short 0x00ff
     16a:	0166           	bchg %d0,%fp@-
     16c:	0000 0174      	orib #116,%d0
     170:	001a 0007      	orib #7,%a2@+
     174:	0600 00ff      	addib #-1,%d0
     178:	0158           	bchg %d0,%a0@+
     17a:	0000 017e      	orib #126,%d0
     17e:	001a 0c08      	orib #8,%a2@+
     182:	0000 00ff      	orib #-1,%d0
     186:	0546           	bchg %d2,%d6
     188:	0000 017e      	orib #126,%d0
     18c:	001a 0908      	orib #8,%a2@+
     190:	0000 00ff      	orib #-1,%d0
     194:	0538 0000      	btst %d2,0x0
     198:	0606 0704      	addib #4,%d6
     19c:	0806 0906      	btst #6,%d6
     1a0:	ff00           	.short 0xff00
     1a2:	0a0a           	.short 0x0a0a
     1a4:	0b0a 0c0a      	movepw %a2@(3082),%d5
     1a8:	ff00           	.short 0xff00
     1aa:	0194           	bclr %d0,%a4@
     1ac:	001a 0000      	orib #0,%a2@+
     1b0:	0000 05ff      	orib #-1,%d0
     1b4:	0186           	bclr %d0,%d6
     1b6:	0300           	btst %d1,%d0
     1b8:	2b08           	movel %a0,%a5@-
     1ba:	2c06           	movel %d6,%d6
     1bc:	2d04           	movel %d4,%fp@-
     1be:	2e50           	moveal %a0@,%sp
     1c0:	2eff           	.short 0x2eff
     1c2:	ff00           	.short 0xff00
     1c4:	01ae 01c8      	bclr %d0,%fp@(456)
     1c8:	0008           	.short 0x0008
     1ca:	0000 00ff      	orib #-1,%d0
     1ce:	01a0           	bclr %d0,%a0@-
     1d0:	0000 1b0e      	orib #14,%d0
     1d4:	1c08           	.short 0x1c08
     1d6:	1d08           	.short 0x1d08
     1d8:	2106           	movel %d6,%a0@-
     1da:	1e08           	.short 0x1e08
     1dc:	1f08           	.short 0x1f08
     1de:	200e           	movel %fp,%d0
     1e0:	1f08           	.short 0x1f08
     1e2:	1e08           	.short 0x1e08
     1e4:	2106           	movel %d6,%a0@-
     1e6:	1d08           	.short 0x1d08
     1e8:	1c08           	.short 0x1c08
     1ea:	ff00           	.short 0xff00
     1ec:	0805 0b0a      	btst #10,%d5
     1f0:	029a 0000 080b 	andil #2059,%a2@+
     1f6:	0c04 029a      	cmpib #-102,%d4
     1fa:	0000 0800      	orib #0,%d0
     1fe:	0504           	btst %d2,%d4
     200:	029a 0000 0102 	andil #258,%a2@+
     206:	0403 02b0      	subib #-80,%d3
     20a:	0000 0100      	orib #0,%d0
     20e:	0203 02de      	andib #-34,%d3
     212:	0000 010a      	orib #10,%d0
     216:	0c03 02de      	cmpib #-34,%d3
     21a:	0000 0108      	orib #8,%d0
     21e:	0a09           	.short 0x0a09
     220:	02b0 0000 0104 	andil #260,%a0@(9,%d0:l)
     226:	0809 
     228:	02de           	.short 0x02de
     22a:	0000 0202      	orib #2,%d0
     22e:	0403 02c6      	subib #-58,%d3
     232:	0000 0200      	orib #0,%d0
     236:	0203 02f4      	andib #-12,%d3
     23a:	0000 020a      	orib #10,%d0
     23e:	0c03 02f4      	cmpib #-12,%d3
     242:	0000 0208      	orib #8,%d0
     246:	0a09           	.short 0x0a09
     248:	02c6           	.short 0x02c6
     24a:	0000 0204      	orib #4,%d0
     24e:	0809           	.short 0x0809
     250:	02f4           	.short 0x02f4
     252:	0000 0500      	orib #0,%d0
     256:	0203 032e      	andib #46,%d3
     25a:	0000 0502      	orib #2,%d0
     25e:	0403 030e      	subib #14,%d3
     262:	0000 0504      	orib #4,%d0
     266:	0809           	.short 0x0809
     268:	032e 0000      	btst %d1,%fp@(0)
     26c:	0508 0a09      	movepw %a0@(2569),%d2
     270:	030e 0000      	movepw %fp@(0),%d1
     274:	050a 0c03      	movepw %a2@(3075),%d2
     278:	032e 0000      	btst %d1,%fp@(0)
     27c:	0900           	btst %d4,%d0
     27e:	0cff           	.short 0x0cff
     280:	00e0           	.short 0x00e0
     282:	0000 0600      	orib #0,%d0
     286:	0203 033c      	andib #60,%d3
     28a:	0000 0602      	orib #2,%d0
     28e:	0403 031c      	subib #28,%d3
     292:	0000 0604      	orib #4,%d0
     296:	0809           	.short 0x0809
     298:	033c 0000      	btst %d1,#0
     29c:	0608           	.short 0x0608
     29e:	0a09           	.short 0x0a09
     2a0:	031c           	btst %d1,%a4@+
     2a2:	0000 060a      	orib #10,%d0
     2a6:	0c03 033c      	cmpib #60,%d3
     2aa:	0000 0a00      	orib #0,%d0
     2ae:	0cff           	.short 0x0cff
     2b0:	00e0           	.short 0x00e0
     2b2:	0000 0f00      	orib #0,%d0
     2b6:	0cff           	.short 0x0cff
     2b8:	00e0           	.short 0x00e0
     2ba:	0000 ff00      	orib #0,%d0
     2be:	02a8 001a 0008 	andil #1703944,%a0@(0)
     2c4:	0000 
     2c6:	00ff           	.short 0x00ff
     2c8:	001c 0900      	orib #0,%a4@+
     2cc:	3b07           	movew %d7,%a5@-
     2ce:	3a07           	movew %d7,%d5
     2d0:	3907           	movew %d7,%a4@-
     2d2:	ff00           	.short 0xff00
     2d4:	02be           	.short 0x02be
     2d6:	001a 0008      	orib #8,%a2@+
     2da:	0100           	btst %d0,%d0
     2dc:	00ff           	.short 0x00ff
     2de:	0350           	bchg %d1,%a0@
     2e0:	0000 0d0c      	orib #12,%d0
     2e4:	0e0a           	.short 0x0e0a
     2e6:	0f08 ff00      	movepw %a0@(-256),%d7
     2ea:	02d4           	.short 0x02d4
     2ec:	001a 0008      	orib #8,%a2@+
     2f0:	0200 00ff      	andib #-1,%d0
     2f4:	0430 0000 0d0c 	subib #0,%a0@(0)@(0,%d0:l:4)
     2fa:	140a           	.short 0x140a
     2fc:	1508           	.short 0x1508
     2fe:	1606           	moveb %d6,%d3
     300:	ff00           	.short 0xff00
     302:	02ec           	.short 0x02ec
     304:	001a 0008      	orib #8,%a2@+
     308:	0102           	btst %d0,%d2
     30a:	00ff           	.short 0x00ff
     30c:	0350           	bchg %d1,%a0@
     30e:	0000 0d0c      	orib #12,%d0
     312:	2f1e           	movel %fp@+,%sp@-
     314:	0f08 ff00      	movepw %a0@(-256),%d7
     318:	0302           	btst %d1,%d2
     31a:	001a 0008      	orib #8,%a2@+
     31e:	0202 00ff      	andib #-1,%d2
     322:	0430 0000 0d0c 	subib #0,%a0@(0)@(0,%d0:l:4)
     328:	3b1e           	movew %fp@+,%a5@-
     32a:	140a           	.short 0x140a
     32c:	1508           	.short 0x1508
     32e:	1606           	moveb %d6,%d3
     330:	ff00           	.short 0xff00
     332:	032a 001a      	btst %d1,%a2@(26)
     336:	0008           	.short 0x0008
     338:	0300           	btst %d1,%d0
     33a:	00ff           	.short 0x00ff
     33c:	04bc           	.short 0x04bc
     33e:	0000 032a      	orib #42,%d0
     342:	001a 0008      	orib #8,%a2@+
     346:	0500           	btst %d2,%d0
     348:	00ff           	.short 0x00ff
     34a:	04ca           	.short 0x04ca
     34c:	0000 0008      	orib #8,%d0
     350:	ff00           	.short 0xff00
     352:	034a 001a      	movepl %a2@(26),%d1
     356:	0008           	.short 0x0008
     358:	0302           	btst %d1,%d2
     35a:	00ff           	.short 0x00ff
     35c:	04bc           	.short 0x04bc
     35e:	0000 034a      	orib #74,%d0
     362:	001a 0008      	orib #8,%a2@+
     366:	0502           	btst %d2,%d2
     368:	00ff           	.short 0x00ff
     36a:	04ca           	.short 0x04ca
     36c:	0000 371e      	orib #30,%d0
     370:	0008           	.short 0x0008
     372:	ff00           	.short 0xff00
     374:	035e           	bchg %d1,%fp@+
     376:	0368 0000      	bchg %d1,%a0@(0)
     37a:	0000 0108      	orib #8,%d0
     37e:	0350           	bchg %d1,%a0@
     380:	0000 1006      	orib #6,%d0
     384:	1206           	moveb %d6,%d1
     386:	1106           	moveb %d6,%a0@-
     388:	1306           	moveb %d6,%a1@-
     38a:	ff00           	.short 0xff00
     38c:	0800 0c0a      	btst #10,%d0
     390:	03b2 0000      	bclr %d1,%a2@(0,%d0:w)
     394:	0400 0404      	subib #4,%d0
     398:	03e0           	bset %d1,%a0@-
     39a:	0000 0100      	orib #0,%d0
     39e:	04ff           	.short 0x04ff
     3a0:	03b2 0000      	bclr %d1,%a2@(0,%d0:w)
     3a4:	0200 0404      	andib #4,%d0
     3a8:	03f8 0000      	bset %d1,0x0
     3ac:	0500           	btst %d2,%d0
     3ae:	04ff           	.short 0x04ff
     3b0:	03b2 0000      	bclr %d1,%a2@(0,%d0:w)
     3b4:	0900           	btst %d4,%d0
     3b6:	04ff           	.short 0x04ff
     3b8:	03b2 0000      	bclr %d1,%a2@(0,%d0:w)
     3bc:	0600 04ff      	addib #-1,%d0
     3c0:	03b2 0000      	bclr %d1,%a2@(0,%d0:w)
     3c4:	0a00 04ff      	eorib #-1,%d0
     3c8:	03b2 0000      	bclr %d1,%a2@(0,%d0:w)
     3cc:	0f00           	btst %d7,%d0
     3ce:	04ff           	.short 0x04ff
     3d0:	03b2 0000      	bclr %d1,%a2@(0,%d0:w)
     3d4:	ff00           	.short 0xff00
     3d6:	03c0           	bset %d1,%d0
     3d8:	001a 0000      	orib #0,%a2@+
     3dc:	0000 00ff      	orib #-1,%d0
     3e0:	00c6           	.short 0x00c6
     3e2:	0000 0f05      	orib #5,%d0
     3e6:	0e06           	.short 0x0e06
     3e8:	ff00           	.short 0xff00
     3ea:	03d4           	bset %d1,%a4@
     3ec:	001a 0000      	orib #0,%a2@+
     3f0:	0002 00ff      	orib #-1,%d2
     3f4:	01a0           	bclr %d0,%a0@-
     3f6:	0b00           	btst %d5,%d0
     3f8:	1008           	.short 0x1008
     3fa:	0f08 0e08      	movepw %a0@(3592),%d7
     3fe:	0d08 3b1e      	movepw %a0@(15134),%d6
     402:	ff00           	.short 0xff00
     404:	03ee 001a      	bset %d1,%fp@(26)
     408:	0000 0000      	orib #0,%d0
     40c:	02ff           	.short 0x02ff
     40e:	01a0           	bclr %d0,%a0@-
     410:	0b00           	btst %d5,%d0
     412:	1008           	.short 0x1008
     414:	0f08 0e08      	movepw %a0@(3592),%d7
     418:	0d08 ff00      	movepw %a0@(-256),%d6
     41c:	0406 001a      	subib #26,%d6
     420:	0000 0000      	orib #0,%d0
     424:	04ff           	.short 0x04ff
     426:	0430 0000 150a 	subib #0,%a0@(0,%d1:w:4)@(1608)
     42c:	1608 
     42e:	1a08           	.short 0x1a08
     430:	1708           	.short 0x1708
     432:	1808           	.short 0x1808
     434:	1908           	.short 0x1908
     436:	ff00           	.short 0xff00
     438:	0422 001a      	subib #26,%a2@-
     43c:	0000 0002      	orib #2,%d0
     440:	04ff           	.short 0x04ff
     442:	0430 0000 140f 	subib #0,%a0@(f,%d1:w:4)
     448:	150a           	.short 0x150a
     44a:	1608           	.short 0x1608
     44c:	1708           	.short 0x1708
     44e:	1808           	.short 0x1808
     450:	1908           	.short 0x1908
     452:	ff00           	.short 0xff00
     454:	043e           	.short 0x043e
     456:	0448           	.short 0x0448
     458:	0000 0000      	orib #0,%d0
     45c:	0108 0430      	movepw %a0@(1072),%d0
     460:	0000 1a06      	orib #6,%d0
     464:	1706           	moveb %d6,%a3@-
     466:	1806           	moveb %d6,%d4
     468:	1906           	moveb %d6,%a4@-
     46a:	ff00           	.short 0xff00
     46c:	0800 040a      	btst #10,%d0
     470:	00e0           	.short 0x00e0
     472:	0100           	btst %d0,%d0
     474:	0400 0400      	subib #0,%d0
     478:	04a4 0000 0200 	subil #512,%a4@-
     47e:	04ff           	.short 0x04ff
     480:	00e0           	.short 0x00e0
     482:	0100           	btst %d0,%d0
     484:	0500           	btst %d2,%d0
     486:	04ff           	.short 0x04ff
     488:	00e0           	.short 0x00e0
     48a:	0100           	btst %d0,%d0
     48c:	0900           	btst %d4,%d0
     48e:	04ff           	.short 0x04ff
     490:	00e0           	.short 0x00e0
     492:	0100           	btst %d0,%d0
     494:	0600 04ff      	addib #-1,%d0
     498:	00e0           	.short 0x00e0
     49a:	0100           	btst %d0,%d0
     49c:	0a00 04ff      	eorib #-1,%d0
     4a0:	00e0           	.short 0x00e0
     4a2:	0100           	btst %d0,%d0
     4a4:	0f00           	btst %d7,%d0
     4a6:	04ff           	.short 0x04ff
     4a8:	00e0           	.short 0x00e0
     4aa:	0100           	btst %d0,%d0
     4ac:	ff00           	.short 0xff00
     4ae:	0498 001a 0000 	subil #1703936,%a0@+
     4b4:	0002 00ff      	orib #-1,%d2
     4b8:	01a0           	bclr %d0,%a0@-
     4ba:	0100           	btst %d0,%d0
     4bc:	1606           	moveb %d6,%d3
     4be:	1506           	moveb %d6,%a2@-
     4c0:	1406           	moveb %d6,%d2
     4c2:	3b1e           	movew %fp@+,%a5@-
     4c4:	0d09 ff00      	movepw %a1@(-256),%d6
     4c8:	04b2 001a 0000 	subil #1703936,%a2@(0,%d0:w)
     4ce:	0000 
     4d0:	02ff           	.short 0x02ff
     4d2:	01a0           	bclr %d0,%a0@-
     4d4:	0100           	btst %d0,%d0
     4d6:	1606           	moveb %d6,%d3
     4d8:	1506           	moveb %d6,%a2@-
     4da:	1406           	moveb %d6,%d2
     4dc:	0d09 ff00      	movepw %a1@(-256),%d6
     4e0:	04d8           	.short 0x04d8
     4e2:	001a 0308      	orib #8,%a2@+
     4e6:	0000 01ff      	orib #-1,%d0
     4ea:	04bc           	.short 0x04bc
     4ec:	ff00           	.short 0xff00
     4ee:	04e8           	.short 0x04e8
     4f0:	001a 0608      	orib #8,%a2@+
     4f4:	0000 01ff      	orib #-1,%d0
     4f8:	04ca           	.short 0x04ca
     4fa:	ff00           	.short 0xff00
     4fc:	050d 020d      	movepw %a5@(525),%d2
     500:	030d 040d      	movepw %a5@(1037),%d1
     504:	050d 020d      	movepw %a5@(525),%d2
     508:	030d ff00      	movepw %a5@(-256),%d1
     50c:	0508 0208      	movepw %a0@(520),%d2
     510:	0307           	btst %d1,%d7
     512:	0408           	.short 0x0408
     514:	0507           	btst %d2,%d7
     516:	0208           	.short 0x0208
     518:	0307           	btst %d1,%d7
     51a:	0408           	.short 0x0408
     51c:	0507           	btst %d2,%d7
     51e:	0208           	.short 0x0208
     520:	0307           	btst %d1,%d7
     522:	ff00           	.short 0xff00
     524:	050e 001a      	movepw %fp@(26),%d2
     528:	0000 0000      	orib #0,%d0
     52c:	00ff           	.short 0x00ff
     52e:	00e0           	.short 0x00e0
     530:	0000 0008      	orib #8,%d0
     534:	ff00           	.short 0xff00
     536:	0520           	btst %d2,%a0@-
     538:	001a 0008      	orib #8,%a2@+
     53c:	0002 02ff      	orib #-1,%d2
     540:	01a0           	bclr %d0,%a0@-
     542:	0b00           	btst %d5,%d0
     544:	0008           	.short 0x0008
     546:	3b1e           	movew %fp@+,%a5@-
     548:	ff00           	.short 0xff00
     54a:	0534 001a      	btst %d2,%a4@(1a,%d0:w)
     54e:	0008           	.short 0x0008
     550:	0000 02ff      	orib #-1,%d0
     554:	01a0           	bclr %d0,%a0@-
     556:	0b00           	btst %d5,%d0
     558:	0008           	.short 0x0008
     55a:	ff00           	.short 0xff00
     55c:	04d8           	.short 0x04d8
     55e:	001a 0008      	orib #8,%a2@+
     562:	0000 01ff      	orib #-1,%d0
     566:	0538 ff00      	btst %d2,0xffffff00
     56a:	04e8           	.short 0x04e8
     56c:	001a 0008      	orib #8,%a2@+
     570:	0000 01ff      	orib #-1,%d0
     574:	0546           	bchg %d2,%d6
     576:	ff00           	.short 0xff00
     578:	0576 001a      	bchg %d2,%fp@(1a,%d0:w)
     57c:	0008           	.short 0x0008
     57e:	0000 02ff      	orib #-1,%d0
     582:	01a0           	bclr %d0,%a0@-
     584:	0b00           	btst %d5,%d0
     586:	0570 001a      	bchg %d2,%a0@(1a,%d0:w)
     58a:	0008           	.short 0x0008
     58c:	0002 02ff      	orib #-1,%d2
     590:	01a0           	bclr %d0,%a0@-
     592:	0b00           	btst %d5,%d0
     594:	0008           	.short 0x0008
     596:	3b1e           	movew %fp@+,%a5@-
     598:	ff00           	.short 0xff00
     59a:	0008           	.short 0x0008
     59c:	ff00           	.short 0xff00
     59e:	4e56 fffa      	linkw %fp,#-6
     5a2:	48e7 0108      	moveml %d7/%a4,%sp@-
     5a6:	3f3c 0258      	movew #600,%sp@-
     5aa:	4267           	clrw %sp@-
     5ac:	487a 00ac      	pea %pc@(0x65a)
     5b0:	4ead 027a      	jsr %a5@(634)  ; -> CODE 5 + 0x1a6
     5b4:	0c2d 000c fe04 	cmpib #12,%a5@(-508)
     5ba:	661e           	bnes 0x5da
     5bc:	2f2d feb2      	movel %a5@(-334),%sp@-
     5c0:	a9a3           	_ReleaseResource
     5c2:	42a7           	clrl %sp@-
     5c4:	2f3a 0090      	movel %pc@(0x656),%sp@-
     5c8:	3f3c 0259      	movew #601,%sp@-
     5cc:	a9a0           	_GetResource
     5ce:	2b5f feb2      	movel %sp@+,%a5@(-334)
     5d2:	2f2d feb2      	movel %a5@(-334),%sp@-
     5d6:	4ead 0172      	jsr %a5@(370)  ; -> CODE 3 + 0x0
     5da:	487a 0070      	pea %pc@(0x64c)
     5de:	4ead 0032      	jsr %a5@(50)  ; -> CODE 1 + 0x81c
     5e2:	486d fc46      	pea %a5@(-954)
     5e6:	4ead 0102      	jsr %a5@(258)  ; -> CODE 1 + 0x772
     5ea:	41ed fca4      	lea %a5@(-860),%a0
     5ee:	2f08           	movel %a0,%sp@-
     5f0:	487a 0048      	pea %pc@(0x63a)
     5f4:	a866           	_StuffHex
     5f6:	4247           	clrw %d7
     5f8:	6018           	bras 0x612
     5fa:	42a7           	clrl %sp@-
     5fc:	2f3a 0038      	movel %pc@(0x636),%sp@-
     600:	2007           	movel %d7,%d0
     602:	c1fc 0003      	mulsw #3,%d0
     606:	d07c 0258      	addw #600,%d0
     60a:	3f00           	movew %d0,%sp@-
     60c:	a9a0           	_GetResource
     60e:	285f           	moveal %sp@+,%a4
     610:	5247           	addqw #1,%d7
     612:	0c47 0004      	cmpiw #4,%d7
     616:	6fe2           	bles 0x5fa
     618:	1b7c ffff fcae 	moveb #-1,%a5@(-850)
     61e:	1b7c ffff fcaf 	moveb #-1,%a5@(-849)
     624:	4cdf 1080      	moveml %sp@+,%d7/%a4
     628:	4e5e           	unlk %fp
     62a:	4e75           	rts
     62c:	c953           	andw %d4,%a3@
     62e:	4b41           	.short 0x4b41
     630:	5445           	addqw #2,%d5
     632:	2020           	movel %a0@-,%d0
     634:	002a 5645 494e 	orib #69,%a2@(18766)
     63a:	1030 3030      	moveb %a0@(30,%d3:w),%d0
     63e:	3030 3035      	movew %a0@(35,%d3:w),%d0
     642:	4337           	.short 0x4337
     644:	4135           	.short 0x4135
     646:	3037 3430      	movew %sp@(30,%d3:w:4),%d0
     64a:	3000           	movew %d0,%d0
     64c:	0953           	bchg %d4,%a3@
     64e:	6b61           	bmis 0x6b1
     650:	7465           	moveq #101,%d2
     652:	2e70 6963 536e 	moveal %a0@(536e)@(64540553),%sp
     658:	6454 0553 
     65c:	6b61           	bmis 0x6bf
     65e:	7465           	moveq #101,%d2
     660:	4e56 fff4      	linkw %fp,#-12
     664:	2f2d ff9e      	movel %a5@(-98),%sp@-
     668:	a873           	_SetPort
     66a:	486e fff8      	pea %fp@(-8)
     66e:	3f3c 015e      	movew #350,%sp@-
     672:	3f3c 012d      	movew #301,%sp@-
     676:	3f3c 019e      	movew #414,%sp@-
     67a:	3f3c 0136      	movew #310,%sp@-
     67e:	a8a7           	_SetRect
     680:	486e fff8      	pea %fp@(-8)
     684:	486d fc46      	pea %a5@(-954)
     688:	a8a5           	_FillRect
     68a:	2f2d fc6a      	movel %a5@(-918),%sp@-
     68e:	1f3c 0009      	moveb #9,%sp@-
     692:	3f3c 015e      	movew #350,%sp@-
     696:	3f3c 0136      	movew #310,%sp@-
     69a:	4ead 023a      	jsr %a5@(570)  ; -> CODE 4 + 0x532
     69e:	206d ff9e      	moveal %a5@(-98),%a0
     6a2:	2d48 fff4      	movel %a0,%fp@(-12)
     6a6:	206e fff4      	moveal %fp@(-12),%a0
     6aa:	4868 0002      	pea %a0@(2)
     6ae:	206d ffa2      	moveal %a5@(-94),%a0
     6b2:	4868 0002      	pea %a0@(2)
     6b6:	486e fff8      	pea %fp@(-8)
     6ba:	486e fff8      	pea %fp@(-8)
     6be:	4267           	clrw %sp@-
     6c0:	42a7           	clrl %sp@-
     6c2:	a8ec           	_CopyBits
     6c4:	4e5e           	unlk %fp
     6c6:	4e75           	rts
     6c8:	d348           	addxw %a0@-,%a1@-
     6ca:	4f57           	.short 0x4f57
     6cc:	5449           	addqw #2,%a1
     6ce:	4d45           	.short 0x4d45
     6d0:	0000 4e56      	orib #86,%d0
     6d4:	fffc           	.short 0xfffc
     6d6:	48e7 0108      	moveml %d7/%a4,%sp@-
     6da:	0c2d ffff fcae 	cmpib #-1,%a5@(-850)
     6e0:	6714           	beqs 0x6f6
     6e2:	49ed fe60      	lea %a5@(-416),%a4
     6e6:	2f2c 0038      	movel %a4@(56),%sp@-
     6ea:	4ead 01aa      	jsr %a5@(426)  ; -> CODE 4 + 0x810
     6ee:	2f2c 003c      	movel %a4@(60),%sp@-
     6f2:	4ead 01aa      	jsr %a5@(426)  ; -> CODE 4 + 0x810
     6f6:	4ead 004a      	jsr %a5@(74)  ; -> CODE 1 + 0x7fe
     6fa:	4247           	clrw %d7
     6fc:	600a           	bras 0x708
     6fe:	41ed fc7c      	lea %a5@(-900),%a0
     702:	4230 7000      	clrb %a0@(0,%d7:w)
     706:	5247           	addqw #1,%d7
     708:	0c47 0027      	cmpiw #39,%d7
     70c:	6ff0           	bles 0x6fe
     70e:	1b7c ffff fcae 	moveb #-1,%a5@(-850)
     714:	1b7c ffff fcaf 	moveb #-1,%a5@(-849)
     71a:	486d fe60      	pea %a5@(-416)
     71e:	3f3c 0258      	movew #600,%sp@-
     722:	4ead 01ea      	jsr %a5@(490)  ; -> CODE 4 + 0x2aa
     726:	422d fcd9      	clrb %a5@(-807)
     72a:	422d fcb0      	clrb %a5@(-848)
     72e:	422d fc77      	clrb %a5@(-905)
     732:	422d fc78      	clrb %a5@(-904)
     736:	422d fc75      	clrb %a5@(-907)
     73a:	422d fc76      	clrb %a5@(-906)
     73e:	422d fcac      	clrb %a5@(-852)
     742:	422d fcad      	clrb %a5@(-851)
     746:	42a7           	clrl %sp@-
     748:	a975           	_TickCount
     74a:	201f           	movel %sp@+,%d0
     74c:	7214           	moveq #20,%d1
     74e:	d081           	addl %d1,%d0
     750:	2b40 feae      	movel %d0,%a5@(-338)
     754:	41fa f8ce      	lea %pc@(0x24),%a0
     758:	2b48 fc62      	movel %a0,%a5@(-926)
     75c:	4eba 0672      	jsr %pc@(0xdd0)
     760:	49ed fc6a      	lea %a5@(-918),%a4
     764:	422c 0002      	clrb %a4@(2)
     768:	422c 0003      	clrb %a4@(3)
     76c:	0c2d 000c fe04 	cmpib #12,%a5@(-508)
     772:	6608           	bnes 0x77c
     774:	197c 0002 0001 	moveb #2,%a4@(1)
     77a:	6006           	bras 0x782
     77c:	197c 0001 0001 	moveb #1,%a4@(1)
     782:	422d fcb1      	clrb %a5@(-847)
     786:	4eba fed8      	jsr %pc@(0x660)
     78a:	4eba 0086      	jsr %pc@(0x812)
     78e:	4ead 024a      	jsr %a5@(586)  ; -> CODE 4 + 0xfc6
     792:	3f3c 0002      	movew #2,%sp@-
     796:	4ead 017a      	jsr %a5@(378)  ; -> CODE 3 + 0x4e
     79a:	42a7           	clrl %sp@-
     79c:	a975           	_TickCount
     79e:	2b5f fc52      	movel %sp@+,%a5@(-942)
     7a2:	202d fc52      	movel %a5@(-942),%d0
     7a6:	5c80           	addql #6,%d0
     7a8:	2b40 fc56      	movel %d0,%a5@(-938)
     7ac:	4cdf 1080      	moveml %sp@+,%d7/%a4
     7b0:	4e5e           	unlk %fp
     7b2:	4e75           	rts
     7b4:	d052           	addw %a2@,%d0
     7b6:	4541           	.short 0x4541
     7b8:	4354           	.short 0x4354
     7ba:	494f           	.short 0x494f
     7bc:	0000 4e56      	orib #86,%d0
     7c0:	fffa           	.short 0xfffa
     7c2:	48e7 0108      	moveml %d7/%a4,%sp@-
     7c6:	3f3c 0190      	movew #400,%sp@-
     7ca:	4ead 01b2      	jsr %a5@(434)  ; -> CODE 4 + 0xd34
     7ce:	41ed 02e2      	lea %a5@(738),%a0  ; -> CODE 9 + 0x2c
     7d2:	2f08           	movel %a0,%sp@-
     7d4:	a9f1           	_UnloadSeg
     7d6:	4247           	clrw %d7
     7d8:	601c           	bras 0x7f6
     7da:	42a7           	clrl %sp@-
     7dc:	2f3a 0030      	movel %pc@(0x80e),%sp@-
     7e0:	2007           	movel %d7,%d0
     7e2:	c1fc 0003      	mulsw #3,%d0
     7e6:	d07c 0258      	addw #600,%d0
     7ea:	3f00           	movew %d0,%sp@-
     7ec:	a9a0           	_GetResource
     7ee:	285f           	moveal %sp@+,%a4
     7f0:	2f0c           	movel %a4,%sp@-
     7f2:	a9a3           	_ReleaseResource
     7f4:	5247           	addqw #1,%d7
     7f6:	0c47 0004      	cmpiw #4,%d7
     7fa:	6fde           	bles 0x7da
     7fc:	4cdf 1080      	moveml %sp@+,%d7/%a4
     800:	4e5e           	unlk %fp
     802:	4e75           	rts
     804:	c649           	.short 0xc649
     806:	4e53 4b41      	linkw %a3,#19265
     80a:	5445           	addqw #2,%d5
     80c:	0004 5645      	orib #69,%d4
     810:	494e           	.short 0x494e
     812:	4e56 ffd0      	linkw %fp,#-48
     816:	48e7 0f08      	moveml %d4-%d7/%a4,%sp@-
     81a:	4205           	clrb %d5
     81c:	4a2d fc73      	tstb %a5@(-909)
     820:	673a           	beqs 0x85c
     822:	102d fcb0      	moveb %a5@(-848),%d0
     826:	b02d fc73      	cmpb %a5@(-909),%d0
     82a:	6c12           	bges 0x83e
     82c:	102d fcb0      	moveb %a5@(-848),%d0
     830:	4880           	extw %d0
     832:	122d fcb0      	moveb %a5@(-848),%d1
     836:	4881           	extw %d1
     838:	d240           	addw %d0,%d1
     83a:	1b41 fcb0      	moveb %d1,%a5@(-848)
     83e:	102d fcb0      	moveb %a5@(-848),%d0
     842:	b02d fc73      	cmpb %a5@(-909),%d0
     846:	6f06           	bles 0x84e
     848:	1b6d fc73 fcb0 	moveb %a5@(-909),%a5@(-848)
     84e:	4a2d fcb0      	tstb %a5@(-848)
     852:	6606           	bnes 0x85a
     854:	1b7c 0001 fcb0 	moveb #1,%a5@(-848)
     85a:	6014           	bras 0x870
     85c:	4a2d fcb0      	tstb %a5@(-848)
     860:	6f0e           	bles 0x870
     862:	4280           	clrl %d0
     864:	102d fcb0      	moveb %a5@(-848),%d0
     868:	e288           	lsrl #1,%d0
     86a:	1b40 fcb0      	moveb %d0,%a5@(-848)
     86e:	7a01           	moveq #1,%d5
     870:	4a2d fcb0      	tstb %a5@(-848)
     874:	5ec0           	sgt %d0
     876:	6e08           	bgts 0x880
     878:	8005           	orb %d5,%d0
     87a:	0240 0001      	andiw #1,%d0
     87e:	6776           	beqs 0x8f6
     880:	41ee ffd6      	lea %fp@(-42),%a0
     884:	43ed fbda      	lea %a5@(-1062),%a1
     888:	20d9           	movel %a1@+,%a0@+
     88a:	20d9           	movel %a1@+,%a0@+
     88c:	426e ffd6      	clrw %fp@(-42)
     890:	3d7c 0029 ffda 	movew #41,%fp@(-38)
     896:	41ee ffde      	lea %fp@(-34),%a0
     89a:	43ee ffd6      	lea %fp@(-42),%a1
     89e:	20d9           	movel %a1@+,%a0@+
     8a0:	20d9           	movel %a1@+,%a0@+
     8a2:	41ee ffe6      	lea %fp@(-26),%a0
     8a6:	43ee ffd6      	lea %fp@(-42),%a1
     8aa:	20d9           	movel %a1@+,%a0@+
     8ac:	20d9           	movel %a1@+,%a0@+
     8ae:	41ee ffee      	lea %fp@(-18),%a0
     8b2:	43ee ffd6      	lea %fp@(-42),%a1
     8b6:	20d9           	movel %a1@+,%a0@+
     8b8:	20d9           	movel %a1@+,%a0@+
     8ba:	102d fcb0      	moveb %a5@(-848),%d0
     8be:	4880           	extw %d0
     8c0:	d06e ffd8      	addw %fp@(-40),%d0
     8c4:	3d40 ffd8      	movew %d0,%fp@(-40)
     8c8:	102d fcb0      	moveb %a5@(-848),%d0
     8cc:	4880           	extw %d0
     8ce:	322e ffe4      	movew %fp@(-28),%d1
     8d2:	9240           	subw %d0,%d1
     8d4:	3d41 ffe4      	movew %d1,%fp@(-28)
     8d8:	102d fcb0      	moveb %a5@(-848),%d0
     8dc:	4880           	extw %d0
     8de:	d06e ffe8      	addw %fp@(-24),%d0
     8e2:	3d40 ffec      	movew %d0,%fp@(-20)
     8e6:	102d fcb0      	moveb %a5@(-848),%d0
     8ea:	4880           	extw %d0
     8ec:	322e fff4      	movew %fp@(-12),%d1
     8f0:	9240           	subw %d0,%d1
     8f2:	3d41 fff0      	movew %d1,%fp@(-16)
     8f6:	206d fc5e      	moveal %a5@(-930),%a0
     8fa:	102d fcd9      	moveb %a5@(-807),%d0
     8fe:	4880           	extw %d0
     900:	e340           	aslw #1,%d0
     902:	1c30 0000      	moveb %a0@(0,%d0:w),%d6
     906:	102d fb83      	moveb %a5@(-1149),%d0
     90a:	6702           	beqs 0x90e
     90c:	60f8           	bras 0x906
     90e:	42a7           	clrl %sp@-
     910:	a975           	_TickCount
     912:	281f           	movel %sp@+,%d4
     914:	486e fffc      	pea %fp@(-4)
     918:	a874           	_GetPort
     91a:	102d fb82      	moveb %a5@(-1150),%d0
     91e:	6714           	beqs 0x934
     920:	41ed fec6      	lea %a5@(-314),%a0
     924:	2b48 ff9e      	movel %a0,%a5@(-98)
     928:	41ed ff32      	lea %a5@(-206),%a0
     92c:	2b48 ffa2      	movel %a0,%a5@(-94)
     930:	4247           	clrw %d7
     932:	6012           	bras 0x946
     934:	41ed ff32      	lea %a5@(-206),%a0
     938:	2b48 ff9e      	movel %a0,%a5@(-98)
     93c:	41ed fec6      	lea %a5@(-314),%a0
     940:	2b48 ffa2      	movel %a0,%a5@(-94)
     944:	7e01           	moveq #1,%d7
     946:	2f2d ff9e      	movel %a5@(-98),%sp@-
     94a:	a873           	_SetPort
     94c:	4a2d fcb0      	tstb %a5@(-848)
     950:	5ec0           	sgt %d0
     952:	6e08           	bgts 0x95c
     954:	8005           	orb %d5,%d0
     956:	0240 0001      	andiw #1,%d0
     95a:	673c           	beqs 0x998
     95c:	206d ffa2      	moveal %a5@(-94),%a0
     960:	4868 0002      	pea %a0@(2)
     964:	206d ff9e      	moveal %a5@(-98),%a0
     968:	4868 0002      	pea %a0@(2)
     96c:	486e ffd6      	pea %fp@(-42)
     970:	486e ffde      	pea %fp@(-34)
     974:	4267           	clrw %sp@-
     976:	42a7           	clrl %sp@-
     978:	a8ec           	_CopyBits
     97a:	206d ffa2      	moveal %a5@(-94),%a0
     97e:	4868 0002      	pea %a0@(2)
     982:	206d ff9e      	moveal %a5@(-98),%a0
     986:	4868 0002      	pea %a0@(2)
     98a:	486e ffe6      	pea %fp@(-26)
     98e:	486e ffee      	pea %fp@(-18)
     992:	4267           	clrw %sp@-
     994:	42a7           	clrl %sp@-
     996:	a8ec           	_CopyBits
     998:	41ed fcae      	lea %a5@(-850),%a0
     99c:	bc30 7000      	cmpb %a0@(0,%d7:w),%d6
     9a0:	6700 0098      	beqw 0xa3a
     9a4:	4aad fe7c      	tstl %a5@(-388)
     9a8:	56c0           	sne %d0
     9aa:	4400           	negb %d0
     9ac:	1d40 fff6      	moveb %d0,%fp@(-10)
     9b0:	102e fff6      	moveb %fp@(-10),%d0
     9b4:	672c           	beqs 0x9e2
     9b6:	3f3c 00c8      	movew #200,%sp@-
     9ba:	3f3c 00ff      	movew #255,%sp@-
     9be:	41ed fcb2      	lea %a5@(-846),%a0
     9c2:	2f08           	movel %a0,%sp@-
     9c4:	42a7           	clrl %sp@-
     9c6:	2f2d feba      	movel %a5@(-326),%sp@-
     9ca:	3f3c 003c      	movew #60,%sp@-
     9ce:	4ead 0242      	jsr %a5@(578)  ; -> CODE 4 + 0x206
     9d2:	205f           	moveal %sp@+,%a0
     9d4:	2f10           	movel %a0@,%sp@-
     9d6:	206d ff9e      	moveal %a5@(-98),%a0
     9da:	4868 0002      	pea %a0@(2)
     9de:	4ead 026a      	jsr %a5@(618)  ; -> CODE 4 + 0x6de
     9e2:	2007           	movel %d7,%d0
     9e4:	41ed fe98      	lea %a5@(-360),%a0
     9e8:	e540           	aslw #2,%d0
     9ea:	2f30 0000      	movel %a0@(0,%d0:w),%sp@-
     9ee:	4ead 01aa      	jsr %a5@(426)  ; -> CODE 4 + 0x810
     9f2:	302d fe8c      	movew %a5@(-372),%d0
     9f6:	d07c 00c8      	addw #200,%d0
     9fa:	3f00           	movew %d0,%sp@-
     9fc:	3f3c 00ff      	movew #255,%sp@-
     a00:	2007           	movel %d7,%d0
     a02:	41ed fe98      	lea %a5@(-360),%a0
     a06:	e540           	aslw #2,%d0
     a08:	2f30 0000      	movel %a0@(0,%d0:w),%sp@-
     a0c:	42a7           	clrl %sp@-
     a0e:	2f2d feba      	movel %a5@(-326),%sp@-
     a12:	4886           	extw %d6
     a14:	3f06           	movew %d6,%sp@-
     a16:	4ead 0242      	jsr %a5@(578)  ; -> CODE 4 + 0x206
     a1a:	205f           	moveal %sp@+,%a0
     a1c:	2f10           	movel %a0@,%sp@-
     a1e:	206d ff9e      	moveal %a5@(-98),%a0
     a22:	4868 0002      	pea %a0@(2)
     a26:	4ead 026a      	jsr %a5@(618)  ; -> CODE 4 + 0x6de
     a2a:	102e fff6      	moveb %fp@(-10),%d0
     a2e:	6702           	beqs 0xa32
     a30:	7cff           	moveq #-1,%d6
     a32:	41ed fcae      	lea %a5@(-850),%a0
     a36:	1186 7000      	moveb %d6,%a0@(0,%d7:w)
     a3a:	1b7c 0001 fb83 	moveb #1,%a5@(-1149)
     a40:	2f2e fffc      	movel %fp@(-4),%sp@-
     a44:	a873           	_SetPort
     a46:	49ed fe60      	lea %a5@(-416),%a4
     a4a:	4aac 001c      	tstl %a4@(28)
     a4e:	6752           	beqs 0xaa2
     a50:	b8ad fc52      	cmpl %a5@(-942),%d4
     a54:	6f4c           	bles 0xaa2
     a56:	3d7c 0800 fffa 	movew #2048,%fp@(-6)
     a5c:	486d fe60      	pea %a5@(-416)
     a60:	486e fffa      	pea %fp@(-6)
     a64:	4ead 0262      	jsr %a5@(610)  ; -> CODE 4 + 0x886
     a68:	202d fc52      	movel %a5@(-942),%d0
     a6c:	5280           	addql #1,%d0
     a6e:	2b40 fc52      	movel %d0,%a5@(-942)
     a72:	102d fc7a      	moveb %a5@(-902),%d0
     a76:	4880           	extw %d0
     a78:	5240           	addqw #1,%d0
     a7a:	1b40 fc7a      	moveb %d0,%a5@(-902)
     a7e:	4280           	clrl %d0
     a80:	302e fffa      	movew %fp@(-6),%d0
     a84:	c0bc 0000 0002 	andl #2,%d0
     a8a:	0c80 0000 0002 	cmpil #2,%d0
     a90:	660e           	bnes 0xaa0
     a92:	486d fe60      	pea %a5@(-416)
     a96:	3f3c 0258      	movew #600,%sp@-
     a9a:	4ead 01ea      	jsr %a5@(490)  ; -> CODE 4 + 0x2aa
     a9e:	6002           	bras 0xaa2
     aa0:	60ae           	bras 0xa50
     aa2:	2b44 fc52      	movel %d4,%a5@(-942)
     aa6:	4cdf 10f0      	moveml %sp@+,%d4-%d7/%a4
     aaa:	4e5e           	unlk %fp
     aac:	4e75           	rts
     aae:	d348           	addxw %a0@-,%a1@-
     ab0:	4f57           	.short 0x4f57
     ab2:	4d41           	.short 0x4d41
     ab4:	4e20           	.short 0x4e20
     ab6:	0000 4e56      	orib #86,%d0
     aba:	fffa           	.short 0xfffa
     abc:	48e7 0700      	moveml %d5-%d7,%sp@-
     ac0:	422d fcd9      	clrb %a5@(-807)
     ac4:	4a2d fc79      	tstb %a5@(-903)
     ac8:	660a           	bnes 0xad4
     aca:	41fa fa58      	lea %pc@(0x524),%a0
     ace:	2b48 fc62      	movel %a0,%a5@(-926)
     ad2:	6066           	bras 0xb3a
     ad4:	4280           	clrl %d0
     ad6:	102d fc77      	moveb %a5@(-905),%d0
     ada:	c0bc 0000 0001 	andl #1,%d0
     ae0:	3e00           	movew %d0,%d7
     ae2:	4280           	clrl %d0
     ae4:	102d fc79      	moveb %a5@(-903),%d0
     ae8:	c0bc 0000 00ff 	andl #255,%d0
     aee:	3c00           	movew %d0,%d6
     af0:	4280           	clrl %d0
     af2:	122d fc77      	moveb %a5@(-905),%d1
     af6:	4881           	extw %d1
     af8:	41ed fca4      	lea %a5@(-860),%a0
     afc:	1030 1000      	moveb %a0@(0,%d1:w),%d0
     b00:	c0bc 0000 00ff 	andl #255,%d0
     b06:	3a00           	movew %d0,%d5
     b08:	ba46           	cmpw %d6,%d5
     b0a:	6e18           	bgts 0xb24
     b0c:	4a47           	tstw %d7
     b0e:	660a           	bnes 0xb1a
     b10:	41fa fa66      	lea %pc@(0x578),%a0
     b14:	2b48 fc62      	movel %a0,%a5@(-926)
     b18:	6020           	bras 0xb3a
     b1a:	41fa fa2e      	lea %pc@(0x54a),%a0
     b1e:	2b48 fc62      	movel %a0,%a5@(-926)
     b22:	6016           	bras 0xb3a
     b24:	4a47           	tstw %d7
     b26:	660a           	bnes 0xb32
     b28:	41fa fa5c      	lea %pc@(0x586),%a0
     b2c:	2b48 fc62      	movel %a0,%a5@(-926)
     b30:	6008           	bras 0xb3a
     b32:	41fa fa02      	lea %pc@(0x536),%a0
     b36:	2b48 fc62      	movel %a0,%a5@(-926)
     b3a:	4cdf 00e0      	moveml %sp@+,%d5-%d7
     b3e:	4e5e           	unlk %fp
     b40:	4e75           	rts
     b42:	c341           	exg %d1,%d1
     b44:	4c43           	.short 0x4c43
     b46:	4a45           	tstw %d5
     b48:	4e44           	trap #4
     b4a:	0000 4e56      	orib #86,%d0
     b4e:	0000 4a2d      	orib #45,%d0
     b52:	fc72           	.short 0xfc72
     b54:	6736           	beqs 0xb8c
     b56:	4a2d fc79      	tstb %a5@(-903)
     b5a:	57c0           	seq %d0
     b5c:	662e           	bnes 0xb8c
     b5e:	4281           	clrl %d1
     b60:	122d fcad      	moveb %a5@(-851),%d1
     b64:	c2bc 0000 0010 	andl #16,%d1
     b6a:	4a81           	tstl %d1
     b6c:	57c1           	seq %d1
     b6e:	c001           	andb %d1,%d0
     b70:	671a           	beqs 0xb8c
     b72:	4281           	clrl %d1
     b74:	122d fcac      	moveb %a5@(-852),%d1
     b78:	c2bc 0000 0010 	andl #16,%d1
     b7e:	4a81           	tstl %d1
     b80:	56c1           	sne %d1
     b82:	c001           	andb %d1,%d0
     b84:	6706           	beqs 0xb8c
     b86:	1b6d fc7a fc79 	moveb %a5@(-902),%a5@(-903)
     b8c:	1b6d fcac fcad 	moveb %a5@(-852),%a5@(-851)
     b92:	4e5e           	unlk %fp
     b94:	4e75           	rts
     b96:	d052           	addw %a2@,%d0
     b98:	4f43           	.short 0x4f43
     b9a:	4a55           	tstw %a5@
     b9c:	4d50           	.short 0x4d50
     b9e:	0000 4e56      	orib #86,%d0
     ba2:	0000 48e7      	orib #-25,%d0
     ba6:	0108 3e2e      	movepw %a0@(15918),%d0
     baa:	0008           	.short 0x0008
     bac:	4280           	clrl %d0
     bae:	3007           	movew %d7,%d0
     bb0:	c0bc 0000 000f 	andl #15,%d0
     bb6:	3e00           	movew %d0,%d7
     bb8:	206d fc5a      	moveal %a5@(-934),%a0
     bbc:	0c10 ffff      	cmpib #-1,%a0@
     bc0:	6774           	beqs 0xc36
     bc2:	286d fc5a      	moveal %a5@(-934),%a4
     bc6:	1014           	moveb %a4@,%d0
     bc8:	4880           	extw %d0
     bca:	b047           	cmpw %d7,%d0
     bcc:	57c0           	seq %d0
     bce:	665a           	bnes 0xc2a
     bd0:	122c 0001      	moveb %a4@(1),%d1
     bd4:	b22d fcd9      	cmpb %a5@(-807),%d1
     bd8:	5fc1           	sle %d1
     bda:	c001           	andb %d1,%d0
     bdc:	674c           	beqs 0xc2a
     bde:	122d fcd9      	moveb %a5@(-807),%d1
     be2:	b22c 0002      	cmpb %a4@(2),%d1
     be6:	5dc1           	slt %d1
     be8:	c001           	andb %d1,%d0
     bea:	673e           	beqs 0xc2a
     bec:	0c2c ffff 0003 	cmpib #-1,%a4@(3)
     bf2:	671c           	beqs 0xc10
     bf4:	204c           	moveal %a4,%a0
     bf6:	5888           	addql #4,%a0
     bf8:	2f08           	movel %a0,%sp@-
     bfa:	486d fc66      	pea %a5@(-922)
     bfe:	4eba f400      	jsr %pc@(0x0)
     c02:	1b6c 0003 fc74 	moveb %a4@(3),%a5@(-908)
     c08:	1b6c 0006 fc71 	moveb %a4@(6),%a5@(-911)
     c0e:	6026           	bras 0xc36
     c10:	204c           	moveal %a4,%a0
     c12:	5888           	addql #4,%a0
     c14:	2f08           	movel %a0,%sp@-
     c16:	486d fc62      	pea %a5@(-926)
     c1a:	4eba f3e4      	jsr %pc@(0x0)
     c1e:	1b6c 0006 fcd9 	moveb %a4@(6),%a5@(-807)
     c24:	4eba 01aa      	jsr %pc@(0xdd0)
     c28:	600c           	bras 0xc36
     c2a:	202d fc5a      	movel %a5@(-934),%d0
     c2e:	5080           	addql #8,%d0
     c30:	2b40 fc5a      	movel %d0,%a5@(-934)
     c34:	6082           	bras 0xbb8
     c36:	4cdf 1080      	moveml %sp@+,%d7/%a4
     c3a:	4e5e           	unlk %fp
     c3c:	205f           	moveal %sp@+,%a0
     c3e:	544f           	addqw #2,%sp
     c40:	4ed0           	jmp %a0@
     c42:	c348           	exg %a1,%a0
     c44:	4543           	.short 0x4543
     c46:	4b4a           	.short 0x4b4a
     c48:	3020           	movew %a0@-,%d0
     c4a:	0000 4e56      	orib #86,%d0
     c4e:	fffc           	.short 0xfffc
     c50:	48e7 0300      	moveml %d6-%d7,%sp@-
     c54:	4267           	clrw %sp@-
     c56:	3f3c 001e      	movew #30,%sp@-
     c5a:	486d ffec      	pea %a5@(-20)
     c5e:	a970           	_GetNextEvent
     c60:	101f           	moveb %sp@+,%d0
     c62:	0a00 0001      	eorib #1,%d0
     c66:	6704           	beqs 0xc6c
     c68:	6000 00da      	braw 0xd44
     c6c:	203c 0000 00ff 	movel #255,%d0
     c72:	c0ad ffee      	andl %a5@(-18),%d0
     c76:	3c00           	movew %d0,%d6
     c78:	4280           	clrl %d0
     c7a:	302d fffa      	movew %a5@(-6),%d0
     c7e:	c0bc 0000 0100 	andl #256,%d0
     c84:	4a80           	tstl %d0
     c86:	670c           	beqs 0xc94
     c88:	0c46 002e      	cmpiw #46,%d6
     c8c:	6606           	bnes 0xc94
     c8e:	1b7c 0001 fe03 	moveb #1,%a5@(-509)
     c94:	102d fe03      	moveb %a5@(-509),%d0
     c98:	6704           	beqs 0xc9e
     c9a:	6000 00a8      	braw 0xd44
     c9e:	302d ffec      	movew %a5@(-20),%d0
     ca2:	5740           	subqw #3,%d0
     ca4:	671c           	beqs 0xcc2
     ca6:	5340           	subqw #1,%d0
     ca8:	6704           	beqs 0xcae
     caa:	6000 0098      	braw 0xd44
     cae:	4280           	clrl %d0
     cb0:	102d fcac      	moveb %a5@(-852),%d0
     cb4:	c0bc 0000 000f 	andl #15,%d0
     cba:	1b40 fcac      	moveb %d0,%a5@(-852)
     cbe:	6000 0084      	braw 0xd44
     cc2:	3006           	movew %d6,%d0
     cc4:	0440 0041      	subiw #65,%d0
     cc8:	6756           	beqs 0xd20
     cca:	5540           	subqw #2,%d0
     ccc:	6766           	beqs 0xd34
     cce:	5340           	subqw #1,%d0
     cd0:	6756           	beqs 0xd28
     cd2:	5340           	subqw #1,%d0
     cd4:	6746           	beqs 0xd1c
     cd6:	0440 000c      	subiw #12,%d0
     cda:	6738           	beqs 0xd14
     cdc:	5540           	subqw #2,%d0
     cde:	6744           	beqs 0xd24
     ce0:	5940           	subqw #4,%d0
     ce2:	6734           	beqs 0xd18
     ce4:	5340           	subqw #1,%d0
     ce6:	6748           	beqs 0xd30
     ce8:	5540           	subqw #2,%d0
     cea:	6740           	beqs 0xd2c
     cec:	5f40           	subqw #7,%d0
     cee:	6730           	beqs 0xd20
     cf0:	5540           	subqw #2,%d0
     cf2:	6740           	beqs 0xd34
     cf4:	5340           	subqw #1,%d0
     cf6:	6730           	beqs 0xd28
     cf8:	5340           	subqw #1,%d0
     cfa:	6720           	beqs 0xd1c
     cfc:	0440 000c      	subiw #12,%d0
     d00:	6712           	beqs 0xd14
     d02:	5540           	subqw #2,%d0
     d04:	671e           	beqs 0xd24
     d06:	5940           	subqw #4,%d0
     d08:	670e           	beqs 0xd18
     d0a:	5340           	subqw #1,%d0
     d0c:	6722           	beqs 0xd30
     d0e:	5540           	subqw #2,%d0
     d10:	671a           	beqs 0xd2c
     d12:	6022           	bras 0xd36
     d14:	7e05           	moveq #5,%d7
     d16:	601e           	bras 0xd36
     d18:	7e01           	moveq #1,%d7
     d1a:	601a           	bras 0xd36
     d1c:	7e09           	moveq #9,%d7
     d1e:	6016           	bras 0xd36
     d20:	7e04           	moveq #4,%d7
     d22:	6012           	bras 0xd36
     d24:	7e04           	moveq #4,%d7
     d26:	600e           	bras 0xd36
     d28:	7e08           	moveq #8,%d7
     d2a:	600a           	bras 0xd36
     d2c:	7e06           	moveq #6,%d7
     d2e:	6006           	bras 0xd36
     d30:	7e02           	moveq #2,%d7
     d32:	6002           	bras 0xd36
     d34:	7e0a           	moveq #10,%d7
     d36:	4280           	clrl %d0
     d38:	1007           	moveb %d7,%d0
     d3a:	80bc 0000 0010 	orl #16,%d0
     d40:	1b40 fcac      	moveb %d0,%a5@(-852)
     d44:	4cdf 00c0      	moveml %sp@+,%d6-%d7
     d48:	4e5e           	unlk %fp
     d4a:	4e75           	rts
     d4c:	c745           	exg %d3,%d5
     d4e:	544a           	addqw #2,%a2
     d50:	4f59           	.short 0x4f59
     d52:	2020           	movel %a0@-,%d0
     d54:	0000 4e56      	orib #86,%d0
     d58:	0000 4eba      	orib #-70,%d0
     d5c:	fef0           	.short 0xfef0
     d5e:	0c2d 0003 fc77 	cmpib #3,%a5@(-905)
     d64:	5cc0           	sge %d0
     d66:	6d12           	blts 0xd7a
     d68:	0c2d 0006 fc77 	cmpib #6,%a5@(-905)
     d6e:	5fc1           	sle %d1
     d70:	c001           	andb %d1,%d0
     d72:	6706           	beqs 0xd7a
     d74:	4eba fdd6      	jsr %pc@(0xb4c)
     d78:	6048           	bras 0xdc2
     d7a:	102d fcb1      	moveb %a5@(-847),%d0
     d7e:	670a           	beqs 0xd8a
     d80:	3f3c 000f      	movew #15,%sp@-
     d84:	4eba fe1a      	jsr %pc@(0xba0)
     d88:	6038           	bras 0xdc2
     d8a:	4280           	clrl %d0
     d8c:	102d fcad      	moveb %a5@(-851),%d0
     d90:	c0bc 0000 0010 	andl #16,%d0
     d96:	4a80           	tstl %d0
     d98:	57c0           	seq %d0
     d9a:	6620           	bnes 0xdbc
     d9c:	4281           	clrl %d1
     d9e:	122d fcac      	moveb %a5@(-852),%d1
     da2:	c2bc 0000 0010 	andl #16,%d1
     da8:	4a81           	tstl %d1
     daa:	56c1           	sne %d1
     dac:	c001           	andb %d1,%d0
     dae:	670c           	beqs 0xdbc
     db0:	102d fcac      	moveb %a5@(-852),%d0
     db4:	4880           	extw %d0
     db6:	3f00           	movew %d0,%sp@-
     db8:	4eba fde6      	jsr %pc@(0xba0)
     dbc:	1b6d fcac fcad 	moveb %a5@(-852),%a5@(-851)
     dc2:	4e5e           	unlk %fp
     dc4:	4e75           	rts
     dc6:	c348           	exg %a1,%a0
     dc8:	4543           	.short 0x4543
     dca:	4b4a           	.short 0x4b4a
     dcc:	4f59           	.short 0x4f59
     dce:	0000 4e56      	orib #86,%d0
     dd2:	0000 48e7      	orib #-25,%d0
     dd6:	0018 286d      	orib #109,%a0@+
     dda:	fc62           	.short 0xfc62
     ddc:	47ed fe60      	lea %a5@(-416),%a3
     de0:	4aab 001c      	tstl %a3@(28)
     de4:	57c0           	seq %d0
     de6:	661e           	bnes 0xe06
     de8:	4a2c 0004      	tstb %a4@(4)
     dec:	56c1           	sne %d1
     dee:	c001           	andb %d1,%d0
     df0:	6714           	beqs 0xe06
     df2:	486d fe60      	pea %a5@(-416)
     df6:	102c 0004      	moveb %a4@(4),%d0
     dfa:	4880           	extw %d0
     dfc:	d07c 0258      	addw #600,%d0
     e00:	3f00           	movew %d0,%sp@-
     e02:	4ead 01ea      	jsr %a5@(490)  ; -> CODE 4 + 0x2aa
     e06:	1b6c 0005 fc73 	moveb %a4@(5),%a5@(-909)
     e0c:	4a2c 0006      	tstb %a4@(6)
     e10:	6712           	beqs 0xe24
     e12:	1b6c 0006 fc77 	moveb %a4@(6),%a5@(-905)
     e18:	102d fc78      	moveb %a5@(-904),%d0
     e1c:	4880           	extw %d0
     e1e:	5240           	addqw #1,%d0
     e20:	1b40 fc78      	moveb %d0,%a5@(-904)
     e24:	4a2c 0007      	tstb %a4@(7)
     e28:	6722           	beqs 0xe4c
     e2a:	0c2c 0001 0007 	cmpib #1,%a4@(7)
     e30:	660e           	bnes 0xe40
     e32:	102d fc75      	moveb %a5@(-907),%d0
     e36:	4880           	extw %d0
     e38:	5240           	addqw #1,%d0
     e3a:	1b40 fc75      	moveb %d0,%a5@(-907)
     e3e:	600c           	bras 0xe4c
     e40:	102d fc76      	moveb %a5@(-906),%d0
     e44:	4880           	extw %d0
     e46:	5240           	addqw #1,%d0
     e48:	1b40 fc76      	moveb %d0,%a5@(-906)
     e4c:	102c 0008      	moveb %a4@(8),%d0
     e50:	4880           	extw %d0
     e52:	6b00 00e0      	bmiw 0xf34
     e56:	0c40 0005      	cmpiw #5,%d0
     e5a:	6e00 00d8      	bgtw 0xf34
     e5e:	e348           	lslw #1,%d0
     e60:	303b 0006      	movew %pc@(0xe68,%d0:w),%d0
     e64:	4efb 0000      	jmp %pc@(0xe66,%d0:w)
     e68:	000e           	.short 0x000e
     e6a:	001e 002e      	orib #46,%fp@+
     e6e:	009a 00b2 00c0 	oril #11665600,%a2@+
     e74:	422d fc72      	clrb %a5@(-910)
     e78:	422d fc7a      	clrb %a5@(-902)
     e7c:	422d fc79      	clrb %a5@(-903)
     e80:	6000 00b2      	braw 0xf34
     e84:	102d fc72      	moveb %a5@(-910),%d0
     e88:	4880           	extw %d0
     e8a:	5240           	addqw #1,%d0
     e8c:	1b40 fc72      	moveb %d0,%a5@(-910)
     e90:	6000 00a2      	braw 0xf34
     e94:	102d fc78      	moveb %a5@(-904),%d0
     e98:	4880           	extw %d0
     e9a:	5340           	subqw #1,%d0
     e9c:	41ed fc7c      	lea %a5@(-900),%a0
     ea0:	11ad fc77 0000 	moveb %a5@(-905),%a0@(0,%d0:w)
     ea6:	0c2d 0001 fc77 	cmpib #1,%a5@(-905)
     eac:	57c0           	seq %d0
     eae:	6718           	beqs 0xec8
     eb0:	0c2d 0002 fc77 	cmpib #2,%a5@(-905)
     eb6:	57c1           	seq %d1
     eb8:	8001           	orb %d1,%d0
     eba:	660c           	bnes 0xec8
     ebc:	0c2d 0007 fc77 	cmpib #7,%a5@(-905)
     ec2:	57c1           	seq %d1
     ec4:	8001           	orb %d1,%d0
     ec6:	6732           	beqs 0xefa
     ec8:	0c2d 0007 fc72 	cmpib #7,%a5@(-910)
     ece:	672a           	beqs 0xefa
     ed0:	4280           	clrl %d0
     ed2:	102d fc77      	moveb %a5@(-905),%d0
     ed6:	c0bc 0000 0001 	andl #1,%d0
     edc:	4a80           	tstl %d0
     ede:	660a           	bnes 0xeea
     ee0:	41fa f508      	lea %pc@(0x3ea),%a0
     ee4:	2b48 fc62      	movel %a0,%a5@(-926)
     ee8:	6008           	bras 0xef2
     eea:	41fa f5c2      	lea %pc@(0x4ae),%a0
     eee:	2b48 fc62      	movel %a0,%a5@(-926)
     ef2:	422d fc77      	clrb %a5@(-905)
     ef6:	6000 fee0      	braw 0xdd8
     efa:	422d fc77      	clrb %a5@(-905)
     efe:	6034           	bras 0xf34
     f00:	4a2d fc77      	tstb %a5@(-905)
     f04:	6710           	beqs 0xf16
     f06:	102d fc78      	moveb %a5@(-904),%d0
     f0a:	4880           	extw %d0
     f0c:	5340           	subqw #1,%d0
     f0e:	1b40 fc78      	moveb %d0,%a5@(-904)
     f12:	422d fc77      	clrb %a5@(-905)
     f16:	601c           	bras 0xf34
     f18:	1b7c 0007 fc77 	moveb #7,%a5@(-905)
     f1e:	1b7c 0001 fc72 	moveb #1,%a5@(-910)
     f24:	600e           	bras 0xf34
     f26:	42a7           	clrl %sp@-
     f28:	a975           	_TickCount
     f2a:	201f           	movel %sp@+,%d0
     f2c:	721e           	moveq #30,%d1
     f2e:	d081           	addl %d1,%d0
     f30:	2b40 fcd4      	movel %d0,%a5@(-812)
     f34:	2f0c           	movel %a4,%sp@-
     f36:	486d fc5e      	pea %a5@(-930)
     f3a:	4eba f0c4      	jsr %pc@(0x0)
     f3e:	204c           	moveal %a4,%a0
     f40:	5488           	addql #2,%a0
     f42:	2f08           	movel %a0,%sp@-
     f44:	486d fc5a      	pea %a5@(-934)
     f48:	4eba f0b6      	jsr %pc@(0x0)
     f4c:	41ec 000a      	lea %a4@(10),%a0
     f50:	2f08           	movel %a0,%sp@-
     f52:	486d fc66      	pea %a5@(-922)
     f56:	4eba f0a8      	jsr %pc@(0x0)
     f5a:	1b6c 0009 fc70 	moveb %a4@(9),%a5@(-912)
     f60:	1b6c 000c fc71 	moveb %a4@(12),%a5@(-911)
     f66:	1b7c ffff fc74 	moveb #-1,%a5@(-908)
     f6c:	4cdf 1800      	moveml %sp@+,%a3-%a4
     f70:	4e5e           	unlk %fp
     f72:	4e75           	rts
     f74:	d345           	addxw %d5,%d1
     f76:	5450           	addqw #2,%a0@
     f78:	5452           	addqw #2,%a2@
     f7a:	5320           	subqb #1,%a0@-
     f7c:	0000 4e56      	orib #86,%d0
     f80:	fffa           	.short 0xfffa
     f82:	48e7 0300      	moveml %d6-%d7,%sp@-
     f86:	42a7           	clrl %sp@-
     f88:	a975           	_TickCount
     f8a:	2c1f           	movel %sp@+,%d6
     f8c:	bcad feae      	cmpl %a5@(-338),%d6
     f90:	6d00 00c0      	bltw 0x1052
     f94:	102d fcd9      	moveb %a5@(-807),%d0
     f98:	4880           	extw %d0
     f9a:	3e00           	movew %d0,%d7
     f9c:	102d fcd9      	moveb %a5@(-807),%d0
     fa0:	4880           	extw %d0
     fa2:	5240           	addqw #1,%d0
     fa4:	1b40 fcd9      	moveb %d0,%a5@(-807)
     fa8:	102d fc74      	moveb %a5@(-908),%d0
     fac:	4880           	extw %d0
     fae:	b047           	cmpw %d7,%d0
     fb0:	57c0           	seq %d0
     fb2:	6718           	beqs 0xfcc
     fb4:	206d fc5e      	moveal %a5@(-930),%a0
     fb8:	122d fcd9      	moveb %a5@(-807),%d1
     fbc:	4881           	extw %d1
     fbe:	e341           	aslw #1,%d1
     fc0:	0c30 ffff 1000 	cmpib #-1,%a0@(0,%d1:w)
     fc6:	57c1           	seq %d1
     fc8:	8001           	orb %d1,%d0
     fca:	676c           	beqs 0x1038
     fcc:	102d fc72      	moveb %a5@(-910),%d0
     fd0:	b02d fc70      	cmpb %a5@(-912),%d0
     fd4:	663a           	bnes 0x1010
     fd6:	0c2d 0001 fc77 	cmpib #1,%a5@(-905)
     fdc:	57c0           	seq %d0
     fde:	6718           	beqs 0xff8
     fe0:	0c2d 0002 fc77 	cmpib #2,%a5@(-905)
     fe6:	57c1           	seq %d1
     fe8:	8001           	orb %d1,%d0
     fea:	660c           	bnes 0xff8
     fec:	0c2d 0007 fc77 	cmpib #7,%a5@(-905)
     ff2:	57c1           	seq %d1
     ff4:	8001           	orb %d1,%d0
     ff6:	6712           	beqs 0x100a
     ff8:	1b7c 0001 fcd9 	moveb #1,%a5@(-807)
     ffe:	7e01           	moveq #1,%d7
    1000:	3f3c 0005      	movew #5,%sp@-
    1004:	4eba fb9a      	jsr %pc@(0xba0)
    1008:	602a           	bras 0x1034
    100a:	422d fc72      	clrb %a5@(-910)
    100e:	6024           	bras 0x1034
    1010:	2b6d fc66 fc62 	movel %a5@(-922),%a5@(-926)
    1016:	1b6d fc71 fcd9 	moveb %a5@(-911),%a5@(-807)
    101c:	102d fcd9      	moveb %a5@(-807),%d0
    1020:	4880           	extw %d0
    1022:	3e00           	movew %d0,%d7
    1024:	4a2d fc71      	tstb %a5@(-911)
    1028:	6c06           	bges 0x1030
    102a:	4eba fa8c      	jsr %pc@(0xab8)
    102e:	7e63           	moveq #99,%d7
    1030:	4eba fd9e      	jsr %pc@(0xdd0)
    1034:	6000 ff72      	braw 0xfa8
    1038:	206d fc5e      	moveal %a5@(-930),%a0
    103c:	102d fcd9      	moveb %a5@(-807),%d0
    1040:	4880           	extw %d0
    1042:	e340           	aslw #1,%d0
    1044:	1230 0001      	moveb %a0@(1,%d0:w),%d1
    1048:	4881           	extw %d1
    104a:	48c1           	extl %d1
    104c:	d286           	addl %d6,%d1
    104e:	2b41 feae      	movel %d1,%a5@(-338)
    1052:	4cdf 00c0      	moveml %sp@+,%d6-%d7
    1056:	4e5e           	unlk %fp
    1058:	4e75           	rts
    105a:	d345           	addxw %d5,%d1
    105c:	5155           	subqw #8,%a5@
    105e:	454e           	.short 0x454e
    1060:	4345           	.short 0x4345
    1062:	0000 4e56      	orib #86,%d0
    1066:	ffd4           	.short 0xffd4
    1068:	48e7 0f00      	moveml %d4-%d7,%sp@-
    106c:	102d fe03      	moveb %a5@(-509),%d0
    1070:	6704           	beqs 0x1076
    1072:	6000 0150      	braw 0x11c4
    1076:	41ee ffe4      	lea %fp@(-28),%a0
    107a:	2f08           	movel %a0,%sp@-
    107c:	487a 016a      	pea %pc@(0x11e8)
    1080:	a866           	_StuffHex
    1082:	41ee ffdc      	lea %fp@(-36),%a0
    1086:	2f08           	movel %a0,%sp@-
    1088:	487a 014c      	pea %pc@(0x11d6)
    108c:	a866           	_StuffHex
    108e:	4247           	clrw %d7
    1090:	426e fffe      	clrw %fp@(-2)
    1094:	600e           	bras 0x10a4
    1096:	302e fffe      	movew %fp@(-2),%d0
    109a:	e340           	aslw #1,%d0
    109c:	4276 00ec      	clrw %fp@(ffffffffffffffec,%d0:w)
    10a0:	526e fffe      	addqw #1,%fp@(-2)
    10a4:	0c6e 0007 fffe 	cmpiw #7,%fp@(-2)
    10aa:	6fea           	bles 0x1096
    10ac:	102d fc78      	moveb %a5@(-904),%d0
    10b0:	4880           	extw %d0
    10b2:	3a00           	movew %d0,%d5
    10b4:	3c05           	movew %d5,%d6
    10b6:	4a46           	tstw %d6
    10b8:	6c02           	bges 0x10bc
    10ba:	4246           	clrw %d6
    10bc:	0c2d 000a fe04 	cmpib #10,%a5@(-508)
    10c2:	6656           	bnes 0x111a
    10c4:	2006           	movel %d6,%d0
    10c6:	e540           	aslw #2,%d0
    10c8:	3c00           	movew %d0,%d6
    10ca:	5345           	subqw #1,%d5
    10cc:	4a45           	tstw %d5
    10ce:	6c02           	bges 0x10d2
    10d0:	602a           	bras 0x10fc
    10d2:	41ed fc7c      	lea %a5@(-900),%a0
    10d6:	1030 5000      	moveb %a0@(0,%d5:w),%d0
    10da:	4880           	extw %d0
    10dc:	3800           	movew %d0,%d4
    10de:	2004           	movel %d4,%d0
    10e0:	e340           	aslw #1,%d0
    10e2:	4a76 00ec      	tstw %fp@(ffffffffffffffec,%d0:w)
    10e6:	6612           	bnes 0x10fa
    10e8:	2004           	movel %d4,%d0
    10ea:	e340           	aslw #1,%d0
    10ec:	3dbc 0001 00ec 	movew #1,%fp@(ffffffffffffffec,%d0:w)
    10f2:	1036 40e4      	moveb %fp@(ffffffffffffffe4,%d4:w),%d0
    10f6:	4880           	extw %d0
    10f8:	de40           	addw %d0,%d7
    10fa:	60ce           	bras 0x10ca
    10fc:	102d fc76      	moveb %a5@(-906),%d0
    1100:	4880           	extw %d0
    1102:	e340           	aslw #1,%d0
    1104:	9e40           	subw %d0,%d7
    1106:	102d fc75      	moveb %a5@(-907),%d0
    110a:	4880           	extw %d0
    110c:	c1fc 0007      	mulsw #7,%d0
    1110:	9e40           	subw %d0,%d7
    1112:	3d7c 003c ffd8 	movew #60,%fp@(-40)
    1118:	6072           	bras 0x118c
    111a:	2006           	movel %d6,%d0
    111c:	e340           	aslw #1,%d0
    111e:	3c00           	movew %d0,%d6
    1120:	5345           	subqw #1,%d5
    1122:	4a45           	tstw %d5
    1124:	6c02           	bges 0x1128
    1126:	602a           	bras 0x1152
    1128:	41ed fc7c      	lea %a5@(-900),%a0
    112c:	1030 5000      	moveb %a0@(0,%d5:w),%d0
    1130:	4880           	extw %d0
    1132:	3800           	movew %d0,%d4
    1134:	2004           	movel %d4,%d0
    1136:	e340           	aslw #1,%d0
    1138:	0c76 0003 00ec 	cmpiw #3,%fp@(ffffffffffffffec,%d0:w)
    113e:	6c10           	bges 0x1150
    1140:	2004           	movel %d4,%d0
    1142:	e340           	aslw #1,%d0
    1144:	5276 00ec      	addqw #1,%fp@(ffffffffffffffec,%d0:w)
    1148:	1036 40dc      	moveb %fp@(ffffffffffffffdc,%d4:w),%d0
    114c:	4880           	extw %d0
    114e:	de40           	addw %d0,%d7
    1150:	60ce           	bras 0x1120
    1152:	102d fc76      	moveb %a5@(-906),%d0
    1156:	4880           	extw %d0
    1158:	e340           	aslw #1,%d0
    115a:	9e40           	subw %d0,%d7
    115c:	102d fc75      	moveb %a5@(-907),%d0
    1160:	4880           	extw %d0
    1162:	c1fc 0005      	mulsw #5,%d0
    1166:	9e40           	subw %d0,%d7
    1168:	4280           	clrl %d0
    116a:	102d fc76      	moveb %a5@(-906),%d0
    116e:	e288           	lsrl #1,%d0
    1170:	723c           	moveq #60,%d1
    1172:	9280           	subl %d0,%d1
    1174:	4280           	clrl %d0
    1176:	102d fc75      	moveb %a5@(-907),%d0
    117a:	e388           	lsll #1,%d0
    117c:	9280           	subl %d0,%d1
    117e:	3d41 ffd8      	movew %d1,%fp@(-40)
    1182:	4a6e ffd8      	tstw %fp@(-40)
    1186:	6c04           	bges 0x118c
    1188:	426e ffd8      	clrw %fp@(-40)
    118c:	be6e ffd8      	cmpw %fp@(-40),%d7
    1190:	6f04           	bles 0x1196
    1192:	3e2e ffd8      	movew %fp@(-40),%d7
    1196:	bc47           	cmpw %d7,%d6
    1198:	6f02           	bles 0x119c
    119a:	3e06           	movew %d6,%d7
    119c:	4267           	clrw %sp@-
    119e:	3f07           	movew %d7,%sp@-
    11a0:	3f3c 011e      	movew #286,%sp@-
    11a4:	3f3c 003a      	movew #58,%sp@-
    11a8:	4ead 02e2      	jsr %a5@(738)  ; -> CODE 9 + 0x2c
    11ac:	3d5f fffe      	movew %sp@+,%fp@(-2)
    11b0:	102d fdfc      	moveb %a5@(-516),%d0
    11b4:	4880           	extw %d0
    11b6:	41ed fcb6      	lea %a5@(-842),%a0
    11ba:	c1fc 0024      	mulsw #36,%d0
    11be:	11ae ffff 0007 	moveb %fp@(-1),%a0@(7,%d0:w)
    11c4:	4cdf 00f0      	moveml %sp@+,%d4-%d7
    11c8:	4e5e           	unlk %fp
    11ca:	4e75           	rts
    11cc:	d343           	addxw %d3,%d1
    11ce:	4f52           	.short 0x4f52
    11d0:	494e           	.short 0x494e
    11d2:	4720           	.short 0x4720
    11d4:	0024 1030      	orib #48,%a4@-
    11d8:	3030 3330 3330 	movew %a0@(33303230,%d3:w:2),%d0
    11de:	3230 
    11e0:	3230 3430      	movew %a0@(30,%d3:w:4),%d1
    11e4:	3430 3500      	movew %a0@(0,%d3:w:4),%d2
    11e8:	1030 3030      	moveb %a0@(30,%d3:w),%d0
    11ec:	3730 3730 3630 	movew %a0@(36303630,%d3:w:8),%a3@-
    11f2:	3630 
    11f4:	4230 4230      	clrb %a0@(30,%d4:w:2)
    11f8:	4300           	.short 0x4300
    11fa:	4e56 0000      	linkw %fp,#0
    11fe:	2f0c           	movel %a4,%sp@-
    1200:	102d fcb1      	moveb %a5@(-847),%d0
    1204:	6702           	beqs 0x1208
    1206:	607a           	bras 0x1282
    1208:	42a7           	clrl %sp@-
    120a:	a975           	_TickCount
    120c:	202d fc56      	movel %a5@(-938),%d0
    1210:	b09f           	cmpl %sp@+,%d0
    1212:	6e6a           	bgts 0x127e
    1214:	49ed fc6a      	lea %a5@(-918),%a4
    1218:	202d fc56      	movel %a5@(-938),%d0
    121c:	5c80           	addql #6,%d0
    121e:	2b40 fc56      	movel %d0,%a5@(-938)
    1222:	102c 0003      	moveb %a4@(3),%d0
    1226:	4880           	extw %d0
    1228:	5340           	subqw #1,%d0
    122a:	1940 0003      	moveb %d0,%a4@(3)
    122e:	4a2c 0003      	tstb %a4@(3)
    1232:	6c4a           	bges 0x127e
    1234:	197c 0009 0003 	moveb #9,%a4@(3)
    123a:	102c 0002      	moveb %a4@(2),%d0
    123e:	4880           	extw %d0
    1240:	5340           	subqw #1,%d0
    1242:	1940 0002      	moveb %d0,%a4@(2)
    1246:	4a2c 0002      	tstb %a4@(2)
    124a:	6c32           	bges 0x127e
    124c:	197c 003b 0002 	moveb #59,%a4@(2)
    1252:	102c 0001      	moveb %a4@(1),%d0
    1256:	4880           	extw %d0
    1258:	5340           	subqw #1,%d0
    125a:	1940 0001      	moveb %d0,%a4@(1)
    125e:	4a2c 0001      	tstb %a4@(1)
    1262:	6c1a           	bges 0x127e
    1264:	42ad fc6a      	clrl %a5@(-918)
    1268:	1b7c 0001 fcb1 	moveb #1,%a5@(-847)
    126e:	42a7           	clrl %sp@-
    1270:	a975           	_TickCount
    1272:	201f           	movel %sp@+,%d0
    1274:	d0bc 0000 0258 	addl #600,%d0
    127a:	2b40 fcd4      	movel %d0,%a5@(-812)
    127e:	4eba f3e0      	jsr %pc@(0x660)
    1282:	285f           	moveal %sp@+,%a4
    1284:	4e5e           	unlk %fp
    1286:	4e75           	rts
    1288:	c44f           	.short 0xc44f
    128a:	5449           	addqw #2,%a1
    128c:	4d45           	.short 0x4d45
    128e:	5220           	addqb #1,%a0@-
    1290:	0000 4e56      	orib #86,%d0
    1294:	fffe           	.short 0xfffe
    1296:	4eba f57a      	jsr %pc@(0x812)
    129a:	4eba ff5e      	jsr %pc@(0x11fa)
    129e:	4eba fab6      	jsr %pc@(0xd56)
    12a2:	4eba fcda      	jsr %pc@(0xf7e)
    12a6:	102d fcb1      	moveb %a5@(-847),%d0
    12aa:	6712           	beqs 0x12be
    12ac:	2f00           	movel %d0,%sp@-
    12ae:	42a7           	clrl %sp@-
    12b0:	a975           	_TickCount
    12b2:	221f           	movel %sp@+,%d1
    12b4:	201f           	movel %sp@+,%d0
    12b6:	b2ad fcd4      	cmpl %a5@(-812),%d1
    12ba:	5ec1           	sgt %d1
    12bc:	c001           	andb %d1,%d0
    12be:	1d40 ffff      	moveb %d0,%fp@(-1)
    12c2:	102e ffff      	moveb %fp@(-1),%d0
    12c6:	6606           	bnes 0x12ce
    12c8:	802d fe03      	orb %a5@(-509),%d0
    12cc:	67c8           	beqs 0x1296
    12ce:	4e5e           	unlk %fp
    12d0:	4e75           	rts
    12d2:	c143           	exg %d0,%d3
    12d4:	5449           	addqw #2,%a1
    12d6:	4f4e           	.short 0x4f4e
    12d8:	4c4f           	.short 0x4c4f
    12da:	0000 4e56      	orib #86,%d0
    12de:	0000 422d      	orib #45,%d0
    12e2:	fe03           	.short 0xfe03
    12e4:	3f3c 001e      	movew #30,%sp@-
    12e8:	31df 0144      	movew %sp@+,0x144
    12ec:	4ead 01f2      	jsr %a5@(498)  ; -> CODE 4 + 0xe48
    12f0:	4eba f3e0      	jsr %pc@(0x6d2)
    12f4:	4eba ff9c      	jsr %pc@(0x1292)
    12f8:	4eba fd6a      	jsr %pc@(0x1064)
    12fc:	4ead 01a2      	jsr %a5@(418)  ; -> CODE 4 + 0x956
    1300:	102d fe03      	moveb %a5@(-509),%d0
    1304:	67de           	beqs 0x12e4
    1306:	4eba f4b6      	jsr %pc@(0x7be)
    130a:	4e5e           	unlk %fp
    130c:	4e75           	rts
    130e:	d453           	addw %a3@,%d2
    1310:	4b41           	.short 0x4b41
    1312:	5445           	addqw #2,%d5
    1314:	2020           	movel %a0@-,%d0
