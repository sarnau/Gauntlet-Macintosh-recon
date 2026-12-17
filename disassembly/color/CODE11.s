; CODE 11  size 7242  MacsBug names: 
0004: 0000 0000              orib #0,%d0

; ===== entry JT[186] A5+1522 =====
0008: 4e56 0000              linkw %fp,#0
000c: 4ead 0212              jsr %a5@(530)   ; JT[62] -> CODE4:0008
0010: 4ead 0202              jsr %a5@(514)   ; JT[60] -> CODE3:0008
0014: 4ead 02b2              jsr %a5@(690)   ; JT[82] -> CODE5:0008
0018: 4ead 0492              jsr %a5@(1170)   ; JT[142] -> CODE7:0008
001c: 4ead 054a              jsr %a5@(1354)   ; JT[165] -> CODE9:0008
0020: 4ead 04ba              jsr %a5@(1210)   ; JT[147] -> CODE8:0008
0024: 4ead 058a              jsr %a5@(1418)   ; JT[173] -> CODE10:0008
0028: 4e5e                   unlk %fp
002a: 4e75                   rts
002c: 0000 0000              orib #0,%d0

; ===== entry JT[187] A5+1530 =====
0030: 4e56 0000              linkw %fp,#0
0034: 0c6e 0001 0008         cmpiw #1,%fp@(8)
003a: 6600 000c              bnew 0x48
003e: 3b7c 001e a1fe         movew #30,%a5@(-24066)
0044: 6000 0008              braw 0x4e
0048: 3b7c 001e a1fc         movew #30,%a5@(-24068)
004e: 4e5e                   unlk %fp
0050: 205f                   moveal %sp@+,%a0
0052: 548f                   addql #2,%sp
0054: 4ed0                   jmp %a0@

; ===== entry JT[188] A5+1538 =====
0056: 4e56 ffc8              linkw %fp,#-56
005a: 48e7 0030              moveml %a2-%a3,%sp@-
005e: 2f07                   movel %d7,%sp@-
0060: 7001                   moveq #1,%d0
0062: 7e02                   moveq #2,%d7
0064: 9e40                   subw %d0,%d7
0066: 6d00 0540              bltw 0x5a8
006a: 3d40 ffec              movew %d0,%fp@(-20)
006e: 302e ffec              movew %fp@(-20),%d0
0072: c1fc 000c              mulsw #12,%d0
0076: 45ed b020              lea %a5@(-20448),%a2
007a: 45f2 0000              lea %a2@(0,%d0:w),%a2
007e: 4a12                   tstb %a2@
0080: 5ec0                   sgt %d0
0082: 4400                   negb %d0
0084: 0c12 0007              cmpib #7,%a2@
0088: 5fc1                   sle %d1
008a: 4401                   negb %d1
008c: c001                   andb %d1,%d0
008e: 6700 0510              beqw 0x5a0
0092: 0c12 0007              cmpib #7,%a2@
0096: 6600 0004              bnew 0x9c
009a: 4212                   clrb %a2@
009c: 302a 0008              movew %a2@(8),%d0
00a0: 5240                   addqw #1,%d0
00a2: e348                   lslw #1,%d0
00a4: 41ed abce              lea %a5@(-21554),%a0
00a8: 3d70 0000 fffe         movew %a0@(0,%d0:w),%fp@(-2)
00ae: 302a 0006              movew %a2@(6),%d0
00b2: 5240                   addqw #1,%d0
00b4: e348                   lslw #1,%d0
00b6: 41ed abce              lea %a5@(-21554),%a0
00ba: 3d70 0000 fffc         movew %a0@(0,%d0:w),%fp@(-4)
00c0: 558f                   subql #2,%sp
00c2: 3f2e fffe              movew %fp@(-2),%sp@-
00c6: 3f2e fffc              movew %fp@(-4),%sp@-
00ca: 4ead 0442              jsr %a5@(1090)   ; JT[132] -> CODE7:13c2
00ce: 4a1f                   tstb %sp@+
00d0: 6600 0004              bnew 0xd6
00d4: 4212                   clrb %a2@
00d6: 102a 000b              moveb %a2@(11),%d0
00da: 4880                   extw %d0
00dc: 5240                   addqw #1,%d0
00de: 48c0                   extl %d0
00e0: 81fc 0004              divsw #4,%d0
00e4: 4840                   swap %d0
00e6: 1540 000b              moveb %d0,%a2@(11)
00ea: 2f07                   movel %d7,%sp@-
00ec: 302e ffec              movew %fp@(-20),%d0
00f0: c1fc 0026              mulsw #38,%d0
00f4: 41ed a3e6              lea %a5@(-23578),%a0
00f8: 3230 0000              movew %a0@(0,%d0:w),%d1
00fc: e349                   lslw #1,%d1
00fe: 7001                   moveq #1,%d0
0100: 3e01                   movew %d1,%d7
0102: 9e40                   subw %d0,%d7
0104: 6d00 0472              bltw 0x578
0108: 3d40 fffa              movew %d0,%fp@(-6)
010c: 1012                   moveb %a2@,%d0
010e: 4880                   extw %d0
0110: 3f00                   movew %d0,%sp@-
0112: 486e ffc8              pea %fp@(-56)
0116: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
011a: 486e ffc8              pea %fp@(-56)
011e: 3f3c 0001              movew #1,%sp@-
0122: 3f3c 0004              movew #4,%sp@-
0126: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
012a: 486e ffc8              pea %fp@(-56)
012e: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
0132: 6700 043c              beqw 0x570
0136: 102a 000a              moveb %a2@(10),%d0
013a: 4880                   extw %d0
013c: e548                   lslw #2,%d0
013e: 322e fffe              movew %fp@(-2),%d1
0142: 41ed af0a              lea %a5@(-20726),%a0
0146: d270 0000              addw %a0@(0,%d0:w),%d1
014a: e349                   lslw #1,%d1
014c: 41ed abce              lea %a5@(-21554),%a0
0150: 3d70 1000 fffe         movew %a0@(0,%d1:w),%fp@(-2)
0156: 102a 000a              moveb %a2@(10),%d0
015a: 4880                   extw %d0
015c: e548                   lslw #2,%d0
015e: 322e fffc              movew %fp@(-4),%d1
0162: 41ed af08              lea %a5@(-20728),%a0
0166: d270 0000              addw %a0@(0,%d0:w),%d1
016a: e349                   lslw #1,%d1
016c: 41ed abce              lea %a5@(-21554),%a0
0170: 3d70 1000 fffc         movew %a0@(0,%d1:w),%fp@(-4)
0176: 302e fffe              movew %fp@(-2),%d0
017a: c1fc 0060              mulsw #96,%d0
017e: 322e fffc              movew %fp@(-4),%d1
0182: d041                   addw %d1,%d0
0184: 7200                   moveq #0,%d1
0186: 41ed d632              lea %a5@(-10702),%a0
018a: 1230 0000              moveb %a0@(0,%d0:w),%d1
018e: 3d41 ffe8              movew %d1,%fp@(-24)
0192: 302e ffe8              movew %fp@(-24),%d0
0196: 0c40 0020              cmpiw #32,%d0
019a: 6d00 005a              bltw 0x1f6
019e: 0c40 00e0              cmpiw #224,%d0
01a2: 6e00 0052              bgtw 0x1f6
01a6: 302e ffe8              movew %fp@(-24),%d0
01aa: c1fc 000e              mulsw #14,%d0
01ae: 47ed b0de              lea %a5@(-20258),%a3
01b2: 47f3 0000              lea %a3@(0,%d0:w),%a3
01b6: 0c13 0006              cmpib #6,%a3@
01ba: 6700 002c              beqw 0x1e8
01be: 302e ffec              movew %fp@(-20),%d0
01c2: c1fc 0026              mulsw #38,%d0
01c6: 322b 0002              movew %a3@(2),%d1
01ca: 41ed a3e8              lea %a5@(-23576),%a0
01ce: 9270 0000              subw %a0@(0,%d0:w),%d1
01d2: 3741 0002              movew %d1,%a3@(2)
01d6: 0c6b 0001 0002         cmpiw #1,%a3@(2)
01dc: 6c00 000a              bgew 0x1e8
01e0: 3f2e ffe8              movew %fp@(-24),%sp@-
01e4: 4ead 0462              jsr %a5@(1122)   ; JT[136] -> CODE7:1834
01e8: 14bc 0007              moveb #7,%a2@
01ec: 3b7c 0180 a1f6         movew #384,%a5@(-24074)
01f2: 6000 037c              braw 0x570
01f6: 0c40 0011              cmpiw #17,%d0
01fa: 6d00 0046              bltw 0x242
01fe: 0c40 001f              cmpiw #31,%d0
0202: 6e00 003e              bgtw 0x242
0206: 3f2e fffe              movew %fp@(-2),%sp@-
020a: 3f2e fffc              movew %fp@(-4),%sp@-
020e: 4ead 045a              jsr %a5@(1114)   ; JT[135] -> CODE7:171a
0212: 302e ffec              movew %fp@(-20),%d0
0216: c1fc 0026              mulsw #38,%d0
021a: 41ed a3e8              lea %a5@(-23576),%a0
021e: 0c70 0001 0000         cmpiw #1,%a0@(0,%d0:w)
0224: 6f00 000e              blew 0x234
0228: 3f2e fffe              movew %fp@(-2),%sp@-
022c: 3f2e fffc              movew %fp@(-4),%sp@-
0230: 4ead 045a              jsr %a5@(1114)   ; JT[135] -> CODE7:171a
0234: 14bc 0007              moveb #7,%a2@
0238: 3b7c 0180 a1f6         movew #384,%a5@(-24074)
023e: 6000 0330              braw 0x570
0242: 0c40 0008              cmpiw #8,%d0
0246: 6d00 005e              bltw 0x2a6
024a: 0c40 0009              cmpiw #9,%d0
024e: 6e00 0056              bgtw 0x2a6
0252: 302e fffe              movew %fp@(-2),%d0
0256: e348                   lslw #1,%d0
0258: 41ed ad50              lea %a5@(-21168),%a0
025c: 3230 0000              movew %a0@(0,%d0:w),%d1
0260: e349                   lslw #1,%d1
0262: 41ed ae10              lea %a5@(-20976),%a0
0266: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
026a: 302e fffc              movew %fp@(-4),%d0
026e: e348                   lslw #1,%d0
0270: 41ed ad50              lea %a5@(-21168),%a0
0274: 3230 0000              movew %a0@(0,%d0:w),%d1
0278: e349                   lslw #1,%d1
027a: 41ed ae10              lea %a5@(-20976),%a0
027e: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
0282: 4267                   clrw %sp@-
0284: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
0288: 14bc 0007              moveb #7,%a2@
028c: 0c6e 0008 ffe8         cmpiw #8,%fp@(-24)
0292: 6600 000e              bnew 0x2a2
0296: 3f2e ffec              movew %fp@(-20),%sp@-
029a: 3f3c 0005              movew #5,%sp@-
029e: 4ead 048a              jsr %a5@(1162)   ; JT[141] -> CODE7:19ca
02a2: 6000 02cc              braw 0x570
02a6: 0c40 000a              cmpiw #10,%d0
02aa: 6d00 0054              bltw 0x300
02ae: 0c40 0010              cmpiw #16,%d0
02b2: 6e00 004c              bgtw 0x300
02b6: 302e fffe              movew %fp@(-2),%d0
02ba: e348                   lslw #1,%d0
02bc: 41ed ad50              lea %a5@(-21168),%a0
02c0: 3230 0000              movew %a0@(0,%d0:w),%d1
02c4: e349                   lslw #1,%d1
02c6: 41ed ae10              lea %a5@(-20976),%a0
02ca: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
02ce: 302e fffc              movew %fp@(-4),%d0
02d2: e348                   lslw #1,%d0
02d4: 41ed ad50              lea %a5@(-21168),%a0
02d8: 3230 0000              movew %a0@(0,%d0:w),%d1
02dc: e349                   lslw #1,%d1
02de: 41ed ae10              lea %a5@(-20976),%a0
02e2: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
02e6: 4267                   clrw %sp@-
02e8: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
02ec: 14bc 0007              moveb #7,%a2@
02f0: 3f2e ffec              movew %fp@(-20),%sp@-
02f4: 3f3c 0001              movew #1,%sp@-
02f8: 4ead 0572              jsr %a5@(1394)   ; JT[170] -> CODE10:0932
02fc: 6000 0272              braw 0x570
0300: 0c40 0001              cmpiw #1,%d0
0304: 6d00 000a              bltw 0x310
0308: 0c40 0003              cmpiw #3,%d0
030c: 6f00 0012              blew 0x320
0310: 0c40 00fd              cmpiw #253,%d0
0314: 6700 000a              beqw 0x320
0318: 0c40 00fa              cmpiw #250,%d0
031c: 6600 000a              bnew 0x328
0320: 14bc 0007              moveb #7,%a2@
0324: 6000 024a              braw 0x570
0328: 0c40 00fc              cmpiw #252,%d0
032c: 6600 01c2              bnew 0x4f0
0330: 14bc 0007              moveb #7,%a2@
0334: 302e fffe              movew %fp@(-2),%d0
0338: e348                   lslw #1,%d0
033a: 41ed ad50              lea %a5@(-21168),%a0
033e: 3d70 0000 fff4         movew %a0@(0,%d0:w),%fp@(-12)
0344: 302e fffc              movew %fp@(-4),%d0
0348: e348                   lslw #1,%d0
034a: 41ed ad50              lea %a5@(-21168),%a0
034e: 3d70 0000 fff2         movew %a0@(0,%d0:w),%fp@(-14)
0354: 302e fff4              movew %fp@(-12),%d0
0358: eb48                   lslw #5,%d0
035a: 322e fff2              movew %fp@(-14),%d1
035e: d041                   addw %d1,%d0
0360: 41ed fa32              lea %a5@(-1486),%a0
0364: 1230 0000              moveb %a0@(0,%d0:w),%d1
0368: 0c01 0027              cmpib #39,%d1
036c: 6600 001c              bnew 0x38a
0370: 302e fff4              movew %fp@(-12),%d0
0374: eb48                   lslw #5,%d0
0376: 322e fff2              movew %fp@(-14),%d1
037a: d041                   addw %d1,%d0
037c: 43ed fa32              lea %a5@(-1486),%a1
0380: 13bc 0026 0000         moveb #38,%a1@(0,%d0:w)
0386: 6000 0164              braw 0x4ec
038a: 0c01 0028              cmpib #40,%d1
038e: 6600 001c              bnew 0x3ac
0392: 302e fff4              movew %fp@(-12),%d0
0396: eb48                   lslw #5,%d0
0398: 322e fff2              movew %fp@(-14),%d1
039c: d041                   addw %d1,%d0
039e: 43ed fa32              lea %a5@(-1486),%a1
03a2: 13bc 0027 0000         moveb #39,%a1@(0,%d0:w)
03a8: 6000 0142              braw 0x4ec
03ac: 0c01 0026              cmpib #38,%d1
03b0: 6600 013a              bnew 0x4ec
03b4: 3f2e fff4              movew %fp@(-12),%sp@-
03b8: 3f2e fff2              movew %fp@(-14),%sp@-
03bc: 4ead 044a              jsr %a5@(1098)   ; JT[133] -> CODE7:15b2
03c0: 302e fff4              movew %fp@(-12),%d0
03c4: e348                   lslw #1,%d0
03c6: 41ed ae10              lea %a5@(-20976),%a0
03ca: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
03ce: 302e fff2              movew %fp@(-14),%d0
03d2: e348                   lslw #1,%d0
03d4: 41ed ae10              lea %a5@(-20976),%a0
03d8: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
03dc: 4267                   clrw %sp@-
03de: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
03e2: 302e fff4              movew %fp@(-12),%d0
03e6: 5240                   addqw #1,%d0
03e8: 0240 001f              andiw #31,%d0
03ec: eb48                   lslw #5,%d0
03ee: 322e fff2              movew %fp@(-14),%d1
03f2: d041                   addw %d1,%d0
03f4: 41ed fa32              lea %a5@(-1486),%a0
03f8: 1230 0000              moveb %a0@(0,%d0:w),%d1
03fc: 4881                   extw %d1
03fe: 3f01                   movew %d1,%sp@-
0400: 486e ffc8              pea %fp@(-56)
0404: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
0408: 486e ffc8              pea %fp@(-56)
040c: 4267                   clrw %sp@-
040e: 3f3c 0007              movew #7,%sp@-
0412: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
0416: 486e ffc8              pea %fp@(-56)
041a: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
041e: 6700 0016              beqw 0x436
0422: 302e fff4              movew %fp@(-12),%d0
0426: 5240                   addqw #1,%d0
0428: 0240 001f              andiw #31,%d0
042c: 3f00                   movew %d0,%sp@-
042e: 3f2e fff2              movew %fp@(-14),%sp@-
0432: 4ead 044a              jsr %a5@(1098)   ; JT[133] -> CODE7:15b2
0436: 302e fff4              movew %fp@(-12),%d0
043a: 5240                   addqw #1,%d0
043c: 0240 001f              andiw #31,%d0
0440: eb48                   lslw #5,%d0
0442: 322e fff2              movew %fp@(-14),%d1
0446: 5341                   subqw #1,%d1
0448: 0241 001f              andiw #31,%d1
044c: d041                   addw %d1,%d0
044e: 41ed fa32              lea %a5@(-1486),%a0
0452: 1230 0000              moveb %a0@(0,%d0:w),%d1
0456: 4881                   extw %d1
0458: 3f01                   movew %d1,%sp@-
045a: 486e ffc8              pea %fp@(-56)
045e: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
0462: 486e ffc8              pea %fp@(-56)
0466: 4267                   clrw %sp@-
0468: 3f3c 0007              movew #7,%sp@-
046c: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
0470: 486e ffc8              pea %fp@(-56)
0474: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
0478: 6700 001e              beqw 0x498
047c: 302e fff4              movew %fp@(-12),%d0
0480: 5240                   addqw #1,%d0
0482: 0240 001f              andiw #31,%d0
0486: 3f00                   movew %d0,%sp@-
0488: 302e fff2              movew %fp@(-14),%d0
048c: 5340                   subqw #1,%d0
048e: 0240 001f              andiw #31,%d0
0492: 3f00                   movew %d0,%sp@-
0494: 4ead 044a              jsr %a5@(1098)   ; JT[133] -> CODE7:15b2
0498: 302e fff4              movew %fp@(-12),%d0
049c: eb48                   lslw #5,%d0
049e: 322e fff2              movew %fp@(-14),%d1
04a2: 5341                   subqw #1,%d1
04a4: 0241 001f              andiw #31,%d1
04a8: d041                   addw %d1,%d0
04aa: 41ed fa32              lea %a5@(-1486),%a0
04ae: 1230 0000              moveb %a0@(0,%d0:w),%d1
04b2: 4881                   extw %d1
04b4: 3f01                   movew %d1,%sp@-
04b6: 486e ffc8              pea %fp@(-56)
04ba: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
04be: 486e ffc8              pea %fp@(-56)
04c2: 4267                   clrw %sp@-
04c4: 3f3c 0007              movew #7,%sp@-
04c8: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
04cc: 486e ffc8              pea %fp@(-56)
04d0: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
04d4: 6700 0016              beqw 0x4ec
04d8: 3f2e fff4              movew %fp@(-12),%sp@-
04dc: 302e fff2              movew %fp@(-14),%d0
04e0: 5340                   subqw #1,%d0
04e2: 0240 001f              andiw #31,%d0
04e6: 3f00                   movew %d0,%sp@-
04e8: 4ead 044a              jsr %a5@(1098)   ; JT[133] -> CODE7:15b2
04ec: 6000 0082              braw 0x570
04f0: 0c40 00fe              cmpiw #254,%d0
04f4: 6700 000a              beqw 0x500
04f8: 0c40 00ff              cmpiw #255,%d0
04fc: 6600 0072              bnew 0x570
0500: 0c12 0005              cmpib #5,%a2@
0504: 6600 001c              bnew 0x522
0508: 302e ffe8              movew %fp@(-24),%d0
050c: 0440 00fd              subiw #253,%d0
0510: 3f00                   movew %d0,%sp@-
0512: 3f3c 000a              movew #10,%sp@-
0516: 3f3c 0001              movew #1,%sp@-
051a: 4ead 0432              jsr %a5@(1074)   ; JT[130] -> CODE7:123a
051e: 6000 003a              braw 0x55a
0522: 4a2d a208              tstb %a5@(-24056)
0526: 6700 0014              beqw 0x53c
052a: 302e ffe8              movew %fp@(-24),%d0
052e: 0440 00fd              subiw #253,%d0
0532: 3f00                   movew %d0,%sp@-
0534: 4ead 05fa              jsr %a5@(1530)   ; JT[187] -> CODE11:0030
0538: 6000 0020              braw 0x55a
053c: 4a2d a209              tstb %a5@(-24055)
0540: 6700 0018              beqw 0x55a
0544: 302e ffe8              movew %fp@(-24),%d0
0548: 0440 00fd              subiw #253,%d0
054c: 3f00                   movew %d0,%sp@-
054e: 3f3c 0014              movew #20,%sp@-
0552: 3f3c 0002              movew #2,%sp@-
0556: 4ead 0432              jsr %a5@(1074)   ; JT[130] -> CODE7:123a
055a: 14bc 0007              moveb #7,%a2@
055e: 3f3c 0003              movew #3,%sp@-
0562: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
0566: 3b7c 0180 a1f6         movew #384,%a5@(-24074)
056c: 6000 0002              braw 0x570
0570: 526e fffa              addqw #1,%fp@(-6)
0574: 51cf fb96              dbf %d7,0x10c
0578: 2e1f                   movel %sp@+,%d7
057a: 486a 0006              pea %a2@(6)
057e: 302e fffe              movew %fp@(-2),%d0
0582: 5340                   subqw #1,%d0
0584: e348                   lslw #1,%d0
0586: 41ed abce              lea %a5@(-21554),%a0
058a: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
058e: 302e fffc              movew %fp@(-4),%d0
0592: 5340                   subqw #1,%d0
0594: e348                   lslw #1,%d0
0596: 41ed abce              lea %a5@(-21554),%a0
059a: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
059e: a880                   TRAP _SetPt
05a0: 526e ffec              addqw #1,%fp@(-20)
05a4: 51cf fac8              dbf %d7,0x6e
05a8: 2e1f                   movel %sp@+,%d7
05aa: 2f07                   movel %d7,%sp@-
05ac: 7003                   moveq #3,%d0
05ae: 7e10                   moveq #16,%d7
05b0: 9e40                   subw %d0,%d7
05b2: 6d00 06b8              bltw 0xc6c
05b6: 3d40 ffec              movew %d0,%fp@(-20)
05ba: 302e ffec              movew %fp@(-20),%d0
05be: c1fc 000c              mulsw #12,%d0
05c2: 45ed b020              lea %a5@(-20448),%a2
05c6: 45f2 0000              lea %a2@(0,%d0:w),%a2
05ca: 4a12                   tstb %a2@
05cc: 5ec0                   sgt %d0
05ce: 4400                   negb %d0
05d0: 0c12 0007              cmpib #7,%a2@
05d4: 5fc1                   sle %d1
05d6: 4401                   negb %d1
05d8: c001                   andb %d1,%d0
05da: 6700 0688              beqw 0xc64
05de: 0c12 0007              cmpib #7,%a2@
05e2: 6600 0004              bnew 0x5e8
05e6: 4212                   clrb %a2@
05e8: 0c12 0006              cmpib #6,%a2@
05ec: 6600 0234              bnew 0x822
05f0: 302a 0004              movew %a2@(4),%d0
05f4: 906a 0008              subw %a2@(8),%d0
05f8: 3d40 fffe              movew %d0,%fp@(-2)
05fc: 302e fffe              movew %fp@(-2),%d0
0600: 4a40                   tstw %d0
0602: 6a02                   bpls 0x606
0604: 4440                   negw %d0
0606: 0c40 0030              cmpiw #48,%d0
060a: 6f00 000c              blew 0x618
060e: 302e fffe              movew %fp@(-2),%d0
0612: 4440                   negw %d0
0614: 3d40 fffe              movew %d0,%fp@(-2)
0618: 302a 0002              movew %a2@(2),%d0
061c: 906a 0006              subw %a2@(6),%d0
0620: 3d40 fffc              movew %d0,%fp@(-4)
0624: 302e fffe              movew %fp@(-2),%d0
0628: 4a40                   tstw %d0
062a: 6a02                   bpls 0x62e
062c: 4440                   negw %d0
062e: 322e fffc              movew %fp@(-4),%d1
0632: 4a41                   tstw %d1
0634: 6a02                   bpls 0x638
0636: 4441                   negw %d1
0638: d041                   addw %d1,%d0
063a: 0c40 0005              cmpiw #5,%d0
063e: 6c00 008a              bgew 0x6ca
0642: 14bc 0007              moveb #7,%a2@
0646: 302a 0004              movew %a2@(4),%d0
064a: c1fc 0060              mulsw #96,%d0
064e: 322a 0002              movew %a2@(2),%d1
0652: d041                   addw %d1,%d0
0654: 7200                   moveq #0,%d1
0656: 41ed d632              lea %a5@(-10702),%a0
065a: 1230 0000              moveb %a0@(0,%d0:w),%d1
065e: 3d41 ffe8              movew %d1,%fp@(-24)
0662: 3f2e ffe8              movew %fp@(-24),%sp@-
0666: 486e ffc8              pea %fp@(-56)
066a: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
066e: 486e ffc8              pea %fp@(-56)
0672: 3f3c 00fe              movew #254,%sp@-
0676: 3f3c 00ff              movew #255,%sp@-
067a: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
067e: 486e ffc8              pea %fp@(-56)
0682: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
0686: 6700 003e              beqw 0x6c6
068a: 0c6e 00fe ffe8         cmpiw #254,%fp@(-24)
0690: 6600 0016              bnew 0x6a8
0694: 3f3c 0001              movew #1,%sp@-
0698: 3f3c 000a              movew #10,%sp@-
069c: 3f3c 0001              movew #1,%sp@-
06a0: 4ead 0432              jsr %a5@(1074)   ; JT[130] -> CODE7:123a
06a4: 6000 0012              braw 0x6b8
06a8: 3f3c 0002              movew #2,%sp@-
06ac: 3f3c 000a              movew #10,%sp@-
06b0: 3f3c 0001              movew #1,%sp@-
06b4: 4ead 0432              jsr %a5@(1074)   ; JT[130] -> CODE7:123a
06b8: 3f3c 0003              movew #3,%sp@-
06bc: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
06c0: 3b7c 0180 a1f6         movew #384,%a5@(-24074)
06c6: 6000 015a              braw 0x822
06ca: 302e fffe              movew %fp@(-2),%d0
06ce: 4a40                   tstw %d0
06d0: 6a02                   bpls 0x6d4
06d2: 4440                   negw %d0
06d4: 3d40 fff8              movew %d0,%fp@(-8)
06d8: 0c6e 0030 fff8         cmpiw #48,%fp@(-8)
06de: 6f00 000c              blew 0x6ec
06e2: 7060                   moveq #96,%d0
06e4: 906e fff8              subw %fp@(-8),%d0
06e8: 3d40 fff8              movew %d0,%fp@(-8)
06ec: 302e fffc              movew %fp@(-4),%d0
06f0: 4a40                   tstw %d0
06f2: 6a02                   bpls 0x6f6
06f4: 4440                   negw %d0
06f6: d06e fff8              addw %fp@(-8),%d0
06fa: 3d40 fff6              movew %d0,%fp@(-10)
06fe: 4a6e fffe              tstw %fp@(-2)
0702: 6c00 000c              bgew 0x710
0706: 3d7c ffff fffe         movew #-1,%fp@(-2)
070c: 6000 0008              braw 0x716
0710: 3d7c 0001 fffe         movew #1,%fp@(-2)
0716: 4a6e fffc              tstw %fp@(-4)
071a: 6c00 000c              bgew 0x728
071e: 3d7c ffff fffc         movew #-1,%fp@(-4)
0724: 6000 0008              braw 0x72e
0728: 3d7c 0001 fffc         movew #1,%fp@(-4)
072e: 2f07                   movel %d7,%sp@-
0730: 7001                   moveq #1,%d0
0732: 7e06                   moveq #6,%d7
0734: 9e40                   subw %d0,%d7
0736: 6d00 0056              bltw 0x78e
073a: 3d40 fffa              movew %d0,%fp@(-6)
073e: 558f                   subql #2,%sp
0740: a861                   TRAP _Random
0742: 301f                   movew %sp@+,%d0
0744: 4a40                   tstw %d0
0746: 6a02                   bpls 0x74a
0748: 4440                   negw %d0
074a: 48c0                   extl %d0
074c: 81ee fff6              divsw %fp@(-10),%d0
0750: 4840                   swap %d0
0752: b06e fff8              cmpw %fp@(-8),%d0
0756: 6c00 001a              bgew 0x772
075a: 302a 0008              movew %a2@(8),%d0
075e: d06e fffe              addw %fp@(-2),%d0
0762: e348                   lslw #1,%d0
0764: 41ed abce              lea %a5@(-21554),%a0
0768: 3570 0000 0008         movew %a0@(0,%d0:w),%a2@(8)
076e: 6000 0016              braw 0x786
0772: 302a 0006              movew %a2@(6),%d0
0776: d06e fffc              addw %fp@(-4),%d0
077a: e348                   lslw #1,%d0
077c: 41ed abce              lea %a5@(-21554),%a0
0780: 3570 0000 0006         movew %a0@(0,%d0:w),%a2@(6)
0786: 526e fffa              addqw #1,%fp@(-6)
078a: 51cf ffb2              dbf %d7,0x73e
078e: 2e1f                   movel %sp@+,%d7
0790: 302e fff6              movew %fp@(-10),%d0
0794: 0c40 0005              cmpiw #5,%d0
0798: 6d00 0014              bltw 0x7ae
079c: 0c40 0008              cmpiw #8,%d0
07a0: 6e00 000c              bgtw 0x7ae
07a4: 157c 0001 000a         moveb #1,%a2@(10)
07aa: 6000 0076              braw 0x822
07ae: 0c40 0009              cmpiw #9,%d0
07b2: 6d00 0014              bltw 0x7c8
07b6: 0c40 000c              cmpiw #12,%d0
07ba: 6e00 000c              bgtw 0x7c8
07be: 157c 0002 000a         moveb #2,%a2@(10)
07c4: 6000 005c              braw 0x822
07c8: 0c40 000d              cmpiw #13,%d0
07cc: 6d00 0014              bltw 0x7e2
07d0: 0c40 0010              cmpiw #16,%d0
07d4: 6e00 000c              bgtw 0x7e2
07d8: 157c 0003 000a         moveb #3,%a2@(10)
07de: 6000 0042              braw 0x822
07e2: 0c40 0011              cmpiw #17,%d0
07e6: 6d00 0014              bltw 0x7fc
07ea: 0c40 0014              cmpiw #20,%d0
07ee: 6e00 000c              bgtw 0x7fc
07f2: 157c 0004 000a         moveb #4,%a2@(10)
07f8: 6000 0028              braw 0x822
07fc: 0c2a 0006 000a         cmpib #6,%a2@(10)
0802: 6c00 000e              bgew 0x812
0806: 102a 000a              moveb %a2@(10),%d0
080a: 4880                   extw %d0
080c: 5240                   addqw #1,%d0
080e: 1540 000a              moveb %d0,%a2@(10)
0812: 0c2a 0005 000a         cmpib #5,%a2@(10)
0818: 6600 0008              bnew 0x822
081c: 157c 0006 000a         moveb #6,%a2@(10)
0822: 1012                   moveb %a2@,%d0
0824: 4880                   extw %d0
0826: 3f00                   movew %d0,%sp@-
0828: 486e ffc8              pea %fp@(-56)
082c: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
0830: 486e ffc8              pea %fp@(-56)
0834: 3f3c 0001              movew #1,%sp@-
0838: 3f3c 0005              movew #5,%sp@-
083c: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
0840: 486e ffc8              pea %fp@(-56)
0844: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
0848: 6700 041a              beqw 0xc64
084c: 302a 0008              movew %a2@(8),%d0
0850: 5240                   addqw #1,%d0
0852: e348                   lslw #1,%d0
0854: 41ed abce              lea %a5@(-21554),%a0
0858: 3d70 0000 fffe         movew %a0@(0,%d0:w),%fp@(-2)
085e: 302a 0006              movew %a2@(6),%d0
0862: 5240                   addqw #1,%d0
0864: e348                   lslw #1,%d0
0866: 41ed abce              lea %a5@(-21554),%a0
086a: 3d70 0000 fffc         movew %a0@(0,%d0:w),%fp@(-4)
0870: 558f                   subql #2,%sp
0872: 3f2e fffe              movew %fp@(-2),%sp@-
0876: 3f2e fffc              movew %fp@(-4),%sp@-
087a: 4ead 0442              jsr %a5@(1090)   ; JT[132] -> CODE7:13c2
087e: 4a1f                   tstb %sp@+
0880: 6600 0004              bnew 0x886
0884: 4212                   clrb %a2@
0886: 102a 000b              moveb %a2@(11),%d0
088a: 4880                   extw %d0
088c: 5240                   addqw #1,%d0
088e: 48c0                   extl %d0
0890: 81fc 0004              divsw #4,%d0
0894: 4840                   swap %d0
0896: 1540 000b              moveb %d0,%a2@(11)
089a: 2f07                   movel %d7,%sp@-
089c: 7001                   moveq #1,%d0
089e: 7e05                   moveq #5,%d7
08a0: 9e40                   subw %d0,%d7
08a2: 6d00 0398              bltw 0xc3c
08a6: 3d40 fffa              movew %d0,%fp@(-6)
08aa: 0c12 0007              cmpib #7,%a2@
08ae: 6700 0384              beqw 0xc34
08b2: 102a 000a              moveb %a2@(10),%d0
08b6: 4880                   extw %d0
08b8: e548                   lslw #2,%d0
08ba: 322e fffe              movew %fp@(-2),%d1
08be: 41ed af0a              lea %a5@(-20726),%a0
08c2: d270 0000              addw %a0@(0,%d0:w),%d1
08c6: e349                   lslw #1,%d1
08c8: 41ed abce              lea %a5@(-21554),%a0
08cc: 3d70 1000 fffe         movew %a0@(0,%d1:w),%fp@(-2)
08d2: 102a 000a              moveb %a2@(10),%d0
08d6: 4880                   extw %d0
08d8: e548                   lslw #2,%d0
08da: 322e fffc              movew %fp@(-4),%d1
08de: 41ed af08              lea %a5@(-20728),%a0
08e2: d270 0000              addw %a0@(0,%d0:w),%d1
08e6: e349                   lslw #1,%d1
08e8: 41ed abce              lea %a5@(-21554),%a0
08ec: 3d70 1000 fffc         movew %a0@(0,%d1:w),%fp@(-4)
08f2: 302e fffe              movew %fp@(-2),%d0
08f6: c1fc 0060              mulsw #96,%d0
08fa: 322e fffc              movew %fp@(-4),%d1
08fe: d041                   addw %d1,%d0
0900: 7200                   moveq #0,%d1
0902: 41ed d632              lea %a5@(-10702),%a0
0906: 1230 0000              moveb %a0@(0,%d0:w),%d1
090a: 3d41 ffe8              movew %d1,%fp@(-24)
090e: 302e ffe8              movew %fp@(-24),%d0
0912: 0c40 0020              cmpiw #32,%d0
0916: 6d00 0030              bltw 0x948
091a: 0c40 00e0              cmpiw #224,%d0
091e: 6e00 0028              bgtw 0x948
0922: 302e ffe8              movew %fp@(-24),%d0
0926: c1fc 000e              mulsw #14,%d0
092a: 41ed b0de              lea %a5@(-20258),%a0
092e: 0c30 0006 0000         cmpib #6,%a0@(0,%d0:w)
0934: 6700 000a              beqw 0x940
0938: 3f2e ffe8              movew %fp@(-24),%sp@-
093c: 4ead 046a              jsr %a5@(1130)   ; JT[137] -> CODE7:1868
0940: 14bc 0007              moveb #7,%a2@
0944: 6000 02ee              braw 0xc34
0948: 0c40 0011              cmpiw #17,%d0
094c: 6d00 001e              bltw 0x96c
0950: 0c40 001f              cmpiw #31,%d0
0954: 6e00 0016              bgtw 0x96c
0958: 3f2e fffe              movew %fp@(-2),%sp@-
095c: 3f2e fffc              movew %fp@(-4),%sp@-
0960: 4ead 045a              jsr %a5@(1114)   ; JT[135] -> CODE7:171a
0964: 14bc 0007              moveb #7,%a2@
0968: 6000 02ca              braw 0xc34
096c: 0c40 0008              cmpiw #8,%d0
0970: 6d00 0048              bltw 0x9ba
0974: 0c40 0009              cmpiw #9,%d0
0978: 6e00 0040              bgtw 0x9ba
097c: 302e fffe              movew %fp@(-2),%d0
0980: e348                   lslw #1,%d0
0982: 41ed ad50              lea %a5@(-21168),%a0
0986: 3230 0000              movew %a0@(0,%d0:w),%d1
098a: e349                   lslw #1,%d1
098c: 41ed ae10              lea %a5@(-20976),%a0
0990: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
0994: 302e fffc              movew %fp@(-4),%d0
0998: e348                   lslw #1,%d0
099a: 41ed ad50              lea %a5@(-21168),%a0
099e: 3230 0000              movew %a0@(0,%d0:w),%d1
09a2: e349                   lslw #1,%d1
09a4: 41ed ae10              lea %a5@(-20976),%a0
09a8: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
09ac: 4267                   clrw %sp@-
09ae: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
09b2: 14bc 0007              moveb #7,%a2@
09b6: 6000 027c              braw 0xc34
09ba: 0c40 000a              cmpiw #10,%d0
09be: 6d00 0048              bltw 0xa08
09c2: 0c40 0010              cmpiw #16,%d0
09c6: 6e00 0040              bgtw 0xa08
09ca: 302e fffe              movew %fp@(-2),%d0
09ce: e348                   lslw #1,%d0
09d0: 41ed ad50              lea %a5@(-21168),%a0
09d4: 3230 0000              movew %a0@(0,%d0:w),%d1
09d8: e349                   lslw #1,%d1
09da: 41ed ae10              lea %a5@(-20976),%a0
09de: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
09e2: 302e fffc              movew %fp@(-4),%d0
09e6: e348                   lslw #1,%d0
09e8: 41ed ad50              lea %a5@(-21168),%a0
09ec: 3230 0000              movew %a0@(0,%d0:w),%d1
09f0: e349                   lslw #1,%d1
09f2: 41ed ae10              lea %a5@(-20976),%a0
09f6: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
09fa: 4267                   clrw %sp@-
09fc: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
0a00: 14bc 0007              moveb #7,%a2@
0a04: 6000 022e              braw 0xc34
0a08: 0c40 0001              cmpiw #1,%d0
0a0c: 6d00 000a              bltw 0xa18
0a10: 0c40 0003              cmpiw #3,%d0
0a14: 6f00 0012              blew 0xa28
0a18: 0c40 00fd              cmpiw #253,%d0
0a1c: 6700 000a              beqw 0xa28
0a20: 0c40 00fa              cmpiw #250,%d0
0a24: 6600 000a              bnew 0xa30
0a28: 14bc 0007              moveb #7,%a2@
0a2c: 6000 0206              braw 0xc34
0a30: 0c40 00fc              cmpiw #252,%d0
0a34: 6600 01c2              bnew 0xbf8
0a38: 14bc 0007              moveb #7,%a2@
0a3c: 302e fffe              movew %fp@(-2),%d0
0a40: e348                   lslw #1,%d0
0a42: 41ed ad50              lea %a5@(-21168),%a0
0a46: 3d70 0000 fff4         movew %a0@(0,%d0:w),%fp@(-12)
0a4c: 302e fffc              movew %fp@(-4),%d0
0a50: e348                   lslw #1,%d0
0a52: 41ed ad50              lea %a5@(-21168),%a0
0a56: 3d70 0000 fff2         movew %a0@(0,%d0:w),%fp@(-14)
0a5c: 302e fff4              movew %fp@(-12),%d0
0a60: eb48                   lslw #5,%d0
0a62: 322e fff2              movew %fp@(-14),%d1
0a66: d041                   addw %d1,%d0
0a68: 41ed fa32              lea %a5@(-1486),%a0
0a6c: 1230 0000              moveb %a0@(0,%d0:w),%d1
0a70: 0c01 0027              cmpib #39,%d1
0a74: 6600 001c              bnew 0xa92
0a78: 302e fff4              movew %fp@(-12),%d0
0a7c: eb48                   lslw #5,%d0
0a7e: 322e fff2              movew %fp@(-14),%d1
0a82: d041                   addw %d1,%d0
0a84: 43ed fa32              lea %a5@(-1486),%a1
0a88: 13bc 0026 0000         moveb #38,%a1@(0,%d0:w)
0a8e: 6000 0164              braw 0xbf4
0a92: 0c01 0028              cmpib #40,%d1
0a96: 6600 001c              bnew 0xab4
0a9a: 302e fff4              movew %fp@(-12),%d0
0a9e: eb48                   lslw #5,%d0
0aa0: 322e fff2              movew %fp@(-14),%d1
0aa4: d041                   addw %d1,%d0
0aa6: 43ed fa32              lea %a5@(-1486),%a1
0aaa: 13bc 0027 0000         moveb #39,%a1@(0,%d0:w)
0ab0: 6000 0142              braw 0xbf4
0ab4: 0c01 0026              cmpib #38,%d1
0ab8: 6600 013a              bnew 0xbf4
0abc: 3f2e fff4              movew %fp@(-12),%sp@-
0ac0: 3f2e fff2              movew %fp@(-14),%sp@-
0ac4: 4ead 044a              jsr %a5@(1098)   ; JT[133] -> CODE7:15b2
0ac8: 302e fff4              movew %fp@(-12),%d0
0acc: e348                   lslw #1,%d0
0ace: 41ed ae10              lea %a5@(-20976),%a0
0ad2: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0ad6: 302e fff2              movew %fp@(-14),%d0
0ada: e348                   lslw #1,%d0
0adc: 41ed ae10              lea %a5@(-20976),%a0
0ae0: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0ae4: 4267                   clrw %sp@-
0ae6: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
0aea: 302e fff4              movew %fp@(-12),%d0
0aee: 5240                   addqw #1,%d0
0af0: 0240 001f              andiw #31,%d0
0af4: eb48                   lslw #5,%d0
0af6: 322e fff2              movew %fp@(-14),%d1
0afa: d041                   addw %d1,%d0
0afc: 41ed fa32              lea %a5@(-1486),%a0
0b00: 1230 0000              moveb %a0@(0,%d0:w),%d1
0b04: 4881                   extw %d1
0b06: 3f01                   movew %d1,%sp@-
0b08: 486e ffc8              pea %fp@(-56)
0b0c: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
0b10: 486e ffc8              pea %fp@(-56)
0b14: 4267                   clrw %sp@-
0b16: 3f3c 0007              movew #7,%sp@-
0b1a: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
0b1e: 486e ffc8              pea %fp@(-56)
0b22: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
0b26: 6700 0016              beqw 0xb3e
0b2a: 302e fff4              movew %fp@(-12),%d0
0b2e: 5240                   addqw #1,%d0
0b30: 0240 001f              andiw #31,%d0
0b34: 3f00                   movew %d0,%sp@-
0b36: 3f2e fff2              movew %fp@(-14),%sp@-
0b3a: 4ead 044a              jsr %a5@(1098)   ; JT[133] -> CODE7:15b2
0b3e: 302e fff4              movew %fp@(-12),%d0
0b42: 5240                   addqw #1,%d0
0b44: 0240 001f              andiw #31,%d0
0b48: eb48                   lslw #5,%d0
0b4a: 322e fff2              movew %fp@(-14),%d1
0b4e: 5341                   subqw #1,%d1
0b50: 0241 001f              andiw #31,%d1
0b54: d041                   addw %d1,%d0
0b56: 41ed fa32              lea %a5@(-1486),%a0
0b5a: 1230 0000              moveb %a0@(0,%d0:w),%d1
0b5e: 4881                   extw %d1
0b60: 3f01                   movew %d1,%sp@-
0b62: 486e ffc8              pea %fp@(-56)
0b66: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
0b6a: 486e ffc8              pea %fp@(-56)
0b6e: 4267                   clrw %sp@-
0b70: 3f3c 0007              movew #7,%sp@-
0b74: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
0b78: 486e ffc8              pea %fp@(-56)
0b7c: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
0b80: 6700 001e              beqw 0xba0
0b84: 302e fff4              movew %fp@(-12),%d0
0b88: 5240                   addqw #1,%d0
0b8a: 0240 001f              andiw #31,%d0
0b8e: 3f00                   movew %d0,%sp@-
0b90: 302e fff2              movew %fp@(-14),%d0
0b94: 5340                   subqw #1,%d0
0b96: 0240 001f              andiw #31,%d0
0b9a: 3f00                   movew %d0,%sp@-
0b9c: 4ead 044a              jsr %a5@(1098)   ; JT[133] -> CODE7:15b2
0ba0: 302e fff4              movew %fp@(-12),%d0
0ba4: eb48                   lslw #5,%d0
0ba6: 322e fff2              movew %fp@(-14),%d1
0baa: 5341                   subqw #1,%d1
0bac: 0241 001f              andiw #31,%d1
0bb0: d041                   addw %d1,%d0
0bb2: 41ed fa32              lea %a5@(-1486),%a0
0bb6: 1230 0000              moveb %a0@(0,%d0:w),%d1
0bba: 4881                   extw %d1
0bbc: 3f01                   movew %d1,%sp@-
0bbe: 486e ffc8              pea %fp@(-56)
0bc2: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
0bc6: 486e ffc8              pea %fp@(-56)
0bca: 4267                   clrw %sp@-
0bcc: 3f3c 0007              movew #7,%sp@-
0bd0: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
0bd4: 486e ffc8              pea %fp@(-56)
0bd8: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
0bdc: 6700 0016              beqw 0xbf4
0be0: 3f2e fff4              movew %fp@(-12),%sp@-
0be4: 302e fff2              movew %fp@(-14),%d0
0be8: 5340                   subqw #1,%d0
0bea: 0240 001f              andiw #31,%d0
0bee: 3f00                   movew %d0,%sp@-
0bf0: 4ead 044a              jsr %a5@(1098)   ; JT[133] -> CODE7:15b2
0bf4: 6000 003e              braw 0xc34
0bf8: 0c40 00fe              cmpiw #254,%d0
0bfc: 6700 000a              beqw 0xc08
0c00: 0c40 00ff              cmpiw #255,%d0
0c04: 6600 002e              bnew 0xc34
0c08: 302e ffe8              movew %fp@(-24),%d0
0c0c: 0440 00fd              subiw #253,%d0
0c10: 3f00                   movew %d0,%sp@-
0c12: 3f3c 000a              movew #10,%sp@-
0c16: 3f3c 0001              movew #1,%sp@-
0c1a: 4ead 0432              jsr %a5@(1074)   ; JT[130] -> CODE7:123a
0c1e: 14bc 0007              moveb #7,%a2@
0c22: 3f3c 0003              movew #3,%sp@-
0c26: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
0c2a: 3b7c 0100 a1f6         movew #256,%a5@(-24074)
0c30: 6000 0002              braw 0xc34
0c34: 526e fffa              addqw #1,%fp@(-6)
0c38: 51cf fc70              dbf %d7,0x8aa
0c3c: 2e1f                   movel %sp@+,%d7
0c3e: 486a 0006              pea %a2@(6)
0c42: 302e fffe              movew %fp@(-2),%d0
0c46: 5340                   subqw #1,%d0
0c48: e348                   lslw #1,%d0
0c4a: 41ed abce              lea %a5@(-21554),%a0
0c4e: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0c52: 302e fffc              movew %fp@(-4),%d0
0c56: 5340                   subqw #1,%d0
0c58: e348                   lslw #1,%d0
0c5a: 41ed abce              lea %a5@(-21554),%a0
0c5e: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0c62: a880                   TRAP _SetPt
0c64: 526e ffec              addqw #1,%fp@(-20)
0c68: 51cf f950              dbf %d7,0x5ba
0c6c: 2e1f                   movel %sp@+,%d7
0c6e: 4cdf 0c00              moveml %sp@+,%a2-%a3
0c72: 4e5e                   unlk %fp
0c74: 4e75                   rts
0c76: 0000 0000              orib #0,%d0

; ===== entry JT[189] A5+1546 =====
0c7a: 4e56 fff8              linkw %fp,#-8
0c7e: 4a2d a206              tstb %a5@(-24058)
0c82: 57c0                   seq %d0
0c84: 4400                   negb %d0
0c86: c02d a207              andb %a5@(-24057),%d0
0c8a: 6700 0008              beqw 0xc94
0c8e: 2d6d a418 fffc         movel %a5@(-23528),%fp@(-4)
0c94: 4a2d a207              tstb %a5@(-24057)
0c98: 57c0                   seq %d0
0c9a: 4400                   negb %d0
0c9c: c02d a206              andb %a5@(-24058),%d0
0ca0: 6700 0008              beqw 0xcaa
0ca4: 2d6d a43e fffc         movel %a5@(-23490),%fp@(-4)
0caa: 102d a207              moveb %a5@(-24057),%d0
0cae: c02d a206              andb %a5@(-24058),%d0
0cb2: 6700 0028              beqw 0xcdc
0cb6: 486e fffc              pea %fp@(-4)
0cba: 302d a41a              movew %a5@(-23526),%d0
0cbe: d06d a440              addw %a5@(-23488),%d0
0cc2: 48c0                   extl %d0
0cc4: 81fc 0002              divsw #2,%d0
0cc8: 3f00                   movew %d0,%sp@-
0cca: 302d a418              movew %a5@(-23528),%d0
0cce: d06d a43e              addw %a5@(-23490),%d0
0cd2: 48c0                   extl %d0
0cd4: 81fc 0002              divsw #2,%d0
0cd8: 3f00                   movew %d0,%sp@-
0cda: a880                   TRAP _SetPt
0cdc: 486e fffc              pea %fp@(-4)
0ce0: 302e fffe              movew %fp@(-2),%d0
0ce4: 906d ab08              subw %a5@(-21752),%d0
0ce8: 5240                   addqw #1,%d0
0cea: e348                   lslw #1,%d0
0cec: 41ed abce              lea %a5@(-21554),%a0
0cf0: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0cf4: 302e fffc              movew %fp@(-4),%d0
0cf8: 906d ab06              subw %a5@(-21754),%d0
0cfc: 5240                   addqw #1,%d0
0cfe: e348                   lslw #1,%d0
0d00: 41ed abce              lea %a5@(-21554),%a0
0d04: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0d08: a880                   TRAP _SetPt
0d0a: 302e fffe              movew %fp@(-2),%d0
0d0e: 0c40 0000              cmpiw #0,%d0
0d12: 6d00 0014              bltw 0xd28
0d16: 0c40 000e              cmpiw #14,%d0
0d1a: 6e00 000c              bgtw 0xd28
0d1e: 3d7c fffe fffa         movew #-2,%fp@(-6)
0d24: 6000 0054              braw 0xd7a
0d28: 0c40 000f              cmpiw #15,%d0
0d2c: 6d00 0014              bltw 0xd42
0d30: 0c40 0013              cmpiw #19,%d0
0d34: 6e00 000c              bgtw 0xd42
0d38: 3d7c ffff fffa         movew #-1,%fp@(-6)
0d3e: 6000 003a              braw 0xd7a
0d42: 0c40 0016              cmpiw #22,%d0
0d46: 6d00 0014              bltw 0xd5c
0d4a: 0c40 001a              cmpiw #26,%d0
0d4e: 6e00 000c              bgtw 0xd5c
0d52: 3d7c 0001 fffa         movew #1,%fp@(-6)
0d58: 6000 0020              braw 0xd7a
0d5c: 0c40 001b              cmpiw #27,%d0
0d60: 6d00 0014              bltw 0xd76
0d64: 0c40 0029              cmpiw #41,%d0
0d68: 6e00 000c              bgtw 0xd76
0d6c: 3d7c 0002 fffa         movew #2,%fp@(-6)
0d72: 6000 0006              braw 0xd7a
0d76: 426e fffa              clrw %fp@(-6)
0d7a: 4a2d ab04              tstb %a5@(-21756)
0d7e: 6700 0034              beqw 0xdb4
0d82: 302d ab08              movew %a5@(-21752),%d0
0d86: d06e fffa              addw %fp@(-6),%d0
0d8a: 4a40                   tstw %d0
0d8c: 6c00 000c              bgew 0xd9a
0d90: 302d ab08              movew %a5@(-21752),%d0
0d94: 4440                   negw %d0
0d96: 3d40 fffa              movew %d0,%fp@(-6)
0d9a: 302d ab08              movew %a5@(-21752),%d0
0d9e: d06e fffa              addw %fp@(-6),%d0
0da2: 0c40 0039              cmpiw #57,%d0
0da6: 6f00 000c              blew 0xdb4
0daa: 7039                   moveq #57,%d0
0dac: 906d ab08              subw %a5@(-21752),%d0
0db0: 3d40 fffa              movew %d0,%fp@(-6)
0db4: 302d ab08              movew %a5@(-21752),%d0
0db8: d06e fffa              addw %fp@(-6),%d0
0dbc: e348                   lslw #1,%d0
0dbe: 41ed abce              lea %a5@(-21554),%a0
0dc2: 3b70 0000 ab08         movew %a0@(0,%d0:w),%a5@(-21752)
0dc8: 302e fffc              movew %fp@(-4),%d0
0dcc: 0c40 0000              cmpiw #0,%d0
0dd0: 6d00 0014              bltw 0xde6
0dd4: 0c40 000e              cmpiw #14,%d0
0dd8: 6e00 000c              bgtw 0xde6
0ddc: 3d7c fffe fff8         movew #-2,%fp@(-8)
0de2: 6000 0054              braw 0xe38
0de6: 0c40 000f              cmpiw #15,%d0
0dea: 6d00 0014              bltw 0xe00
0dee: 0c40 0013              cmpiw #19,%d0
0df2: 6e00 000c              bgtw 0xe00
0df6: 3d7c ffff fff8         movew #-1,%fp@(-8)
0dfc: 6000 003a              braw 0xe38
0e00: 0c40 0016              cmpiw #22,%d0
0e04: 6d00 0014              bltw 0xe1a
0e08: 0c40 001a              cmpiw #26,%d0
0e0c: 6e00 000c              bgtw 0xe1a
0e10: 3d7c 0001 fff8         movew #1,%fp@(-8)
0e16: 6000 0020              braw 0xe38
0e1a: 0c40 001b              cmpiw #27,%d0
0e1e: 6d00 0014              bltw 0xe34
0e22: 0c40 0029              cmpiw #41,%d0
0e26: 6e00 000c              bgtw 0xe34
0e2a: 3d7c 0002 fff8         movew #2,%fp@(-8)
0e30: 6000 0006              braw 0xe38
0e34: 426e fff8              clrw %fp@(-8)
0e38: 302d ab06              movew %a5@(-21754),%d0
0e3c: d06e fff8              addw %fp@(-8),%d0
0e40: 4a40                   tstw %d0
0e42: 6c00 000c              bgew 0xe50
0e46: 302d ab06              movew %a5@(-21754),%d0
0e4a: 4440                   negw %d0
0e4c: 3d40 fff8              movew %d0,%fp@(-8)
0e50: 302d ab06              movew %a5@(-21754),%d0
0e54: d06e fff8              addw %fp@(-8),%d0
0e58: 0c40 0039              cmpiw #57,%d0
0e5c: 6f00 000c              blew 0xe6a
0e60: 7039                   moveq #57,%d0
0e62: 906d ab06              subw %a5@(-21754),%d0
0e66: 3d40 fff8              movew %d0,%fp@(-8)
0e6a: 302d ab06              movew %a5@(-21754),%d0
0e6e: d06e fff8              addw %fp@(-8),%d0
0e72: e348                   lslw #1,%d0
0e74: 41ed abce              lea %a5@(-21554),%a0
0e78: 3b70 0000 ab06         movew %a0@(0,%d0:w),%a5@(-21754)
0e7e: 4e5e                   unlk %fp
0e80: 4e75                   rts
0e82: 0000 0000              orib #0,%d0

; ===== entry JT[190] A5+1554 =====
0e86: 4e56 ffd8              linkw %fp,#-40
0e8a: 558f                   subql #2,%sp
0e8c: a861                   TRAP _Random
0e8e: 301f                   movew %sp@+,%d0
0e90: 0240 000f              andiw #15,%d0
0e94: 1d40 ffff              moveb %d0,%fp@(-1)
0e98: 102e ffff              moveb %fp@(-1),%d0
0e9c: 4880                   extw %d0
0e9e: 3f00                   movew %d0,%sp@-
0ea0: 486e ffd8              pea %fp@(-40)
0ea4: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
0ea8: 486e ffd8              pea %fp@(-40)
0eac: 3f3c 0001              movew #1,%sp@-
0eb0: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
0eb4: 486e ffd8              pea %fp@(-40)
0eb8: 3f3c 0002              movew #2,%sp@-
0ebc: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
0ec0: 486e ffd8              pea %fp@(-40)
0ec4: 3f3c 0003              movew #3,%sp@-
0ec8: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
0ecc: 486e ffd8              pea %fp@(-40)
0ed0: 3f3c 0004              movew #4,%sp@-
0ed4: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
0ed8: 486e ffd8              pea %fp@(-40)
0edc: 3f3c 0006              movew #6,%sp@-
0ee0: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
0ee4: 486e ffd8              pea %fp@(-40)
0ee8: 3f3c 0008              movew #8,%sp@-
0eec: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
0ef0: 486e ffd8              pea %fp@(-40)
0ef4: 3f3c 0009              movew #9,%sp@-
0ef8: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
0efc: 486e ffd8              pea %fp@(-40)
0f00: 3f3c 000c              movew #12,%sp@-
0f04: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
0f08: 486e ffd8              pea %fp@(-40)
0f0c: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
0f10: 6700 ff78              beqw 0xe8a
0f14: 302e 0008              movew %fp@(8),%d0
0f18: 0440 0011              subiw #17,%d0
0f1c: 5640                   addqw #3,%d0
0f1e: 3d40 fffc              movew %d0,%fp@(-4)
0f22: 558f                   subql #2,%sp
0f24: 102e ffff              moveb %fp@(-1),%d0
0f28: 4880                   extw %d0
0f2a: e548                   lslw #2,%d0
0f2c: 322e 000c              movew %fp@(12),%d1
0f30: 41ed af0a              lea %a5@(-20726),%a0
0f34: d270 0000              addw %a0@(0,%d0:w),%d1
0f38: 0241 001f              andiw #31,%d1
0f3c: e349                   lslw #1,%d1
0f3e: 41ed ae10              lea %a5@(-20976),%a0
0f42: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
0f46: 102e ffff              moveb %fp@(-1),%d0
0f4a: 4880                   extw %d0
0f4c: e548                   lslw #2,%d0
0f4e: 322e 000a              movew %fp@(10),%d1
0f52: 41ed af08              lea %a5@(-20728),%a0
0f56: d270 0000              addw %a0@(0,%d0:w),%d1
0f5a: 0241 001f              andiw #31,%d1
0f5e: e349                   lslw #1,%d1
0f60: 41ed ae10              lea %a5@(-20976),%a0
0f64: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
0f68: 4ead 0412              jsr %a5@(1042)   ; JT[126] -> CODE7:0014
0f6c: 4a1f                   tstb %sp@+
0f6e: 6700 006a              beqw 0xfda
0f72: 102e ffff              moveb %fp@(-1),%d0
0f76: 4880                   extw %d0
0f78: e548                   lslw #2,%d0
0f7a: 322e 000c              movew %fp@(12),%d1
0f7e: 41ed af0a              lea %a5@(-20726),%a0
0f82: d270 0000              addw %a0@(0,%d0:w),%d1
0f86: 0241 001f              andiw #31,%d1
0f8a: e349                   lslw #1,%d1
0f8c: 41ed ae10              lea %a5@(-20976),%a0
0f90: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
0f94: 102e ffff              moveb %fp@(-1),%d0
0f98: 4880                   extw %d0
0f9a: e548                   lslw #2,%d0
0f9c: 322e 000a              movew %fp@(10),%d1
0fa0: 41ed af08              lea %a5@(-20728),%a0
0fa4: d270 0000              addw %a0@(0,%d0:w),%d1
0fa8: 0241 001f              andiw #31,%d1
0fac: e349                   lslw #1,%d1
0fae: 41ed ae10              lea %a5@(-20976),%a0
0fb2: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
0fb6: 302e fffc              movew %fp@(-4),%d0
0fba: e348                   lslw #1,%d0
0fbc: 41ed ad50              lea %a5@(-21168),%a0
0fc0: 3230 0000              movew %a0@(0,%d0:w),%d1
0fc4: 1f01                   moveb %d1,%sp@-
0fc6: 302e fffc              movew %fp@(-4),%d0
0fca: 48c0                   extl %d0
0fcc: 81fc 0003              divsw #3,%d0
0fd0: 4840                   swap %d0
0fd2: 5240                   addqw #1,%d0
0fd4: 3f00                   movew %d0,%sp@-
0fd6: 4ead 0472              jsr %a5@(1138)   ; JT[138] -> CODE7:18b2
0fda: 4e5e                   unlk %fp
0fdc: 205f                   moveal %sp@+,%a0
0fde: 5c8f                   addql #6,%sp
0fe0: 4ed0                   jmp %a0@

; ===== entry JT[191] A5+1562 =====
0fe2: 4e56 fffa              linkw %fp,#-6
0fe6: 48e7 1000              moveml %d3,%sp@-
0fea: 558f                   subql #2,%sp
0fec: 487a 00be              pea %pc@(0x10ac)
0ff0: a997                   TRAP _OpenResFile
0ff2: 3d5f fffe              movew %sp@+,%fp@(-2)
0ff6: 598f                   subql #4,%sp
0ff8: 2f3c 4753 4e44         movel #1196641860,%sp@-
0ffe: 487a 00ba              pea %pc@(0x10ba)
1002: a9a1                   TRAP _GetNamedResource
1004: 2d5f fffa              movel %sp@+,%fp@(-6)
1008: 4aae fffa              tstl %fp@(-6)
100c: 6700 003c              beqw 0x104a
1010: 2f2e fffa              movel %fp@(-6),%sp@-
1014: 4ead 006a              jsr %a5@(106)   ; JT[9] -> CODE1:0b3c
1018: 206e fffa              moveal %fp@(-6),%a0
101c: 2b50 a3f8              movel %a0@,%a5@(-23560)
1020: 598f                   subql #4,%sp
1022: 2f2e fffa              movel %fp@(-6),%sp@-
1026: 4ead 0062              jsr %a5@(98)   ; JT[8] -> CODE1:0aee
102a: 2b5f a300              movel %sp@+,%a5@(-23808)
102e: 2b7c 0000 006e         movel #110,%a5@(-23684)  [+a37c]
1036: 3f3c 001e              movew #30,%sp@-
103a: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
103e: 4aad a284              tstl %a5@(-23932)
1042: 6700 0006              beqw 0x104a
1046: 6000 fff6              braw 0x103e
104a: 4aad a280              tstl %a5@(-23936)
104e: 5ec0                   sgt %d0
1050: 4400                   negb %d0
1052: 558f                   subql #2,%sp
1054: 2600                   movel %d0,%d3
1056: a974                   TRAP _Button
1058: 4a1f                   tstb %sp@+
105a: 57c0                   seq %d0
105c: 4400                   negb %d0
105e: c600                   andb %d0,%d3
1060: 6700 0006              beqw 0x1068
1064: 6000 ffe4              braw 0x104a
1068: 4aad a280              tstl %a5@(-23936)
106c: 6f00 002a              blew 0x1098
1070: 2b6d a380 a3f4         movel %a5@(-23680),%a5@(-23564)
1076: 2b6d a288 a2fc         movel %a5@(-23928),%a5@(-23812)
107c: 2b7c 0000 0078         movel #120,%a5@(-23688)  [+a378]
1084: 2b7c 0000 001d         movel #29,%a5@(-23932)  [+a284]
108c: 4aad a284              tstl %a5@(-23932)
1090: 6700 0006              beqw 0x1098
1094: 6000 fff6              braw 0x108c
1098: 2f2e fffa              movel %fp@(-6),%sp@-
109c: a9a3                   TRAP _ReleaseResource
109e: 3f2e fffe              movew %fp@(-2),%sp@-
10a2: a99a                   TRAP _CloseResFile
10a4: 4cdf 0008              moveml %sp@+,%d3
10a8: 4e5e                   unlk %fp
10aa: 4e75                   rts
10ac: 0d47                   bchg %d6,%d7
10ae: 6175                   bsrs 0x1125
10b0: 6e74                   bgts 0x1126
10b2: 6c65                   bges 0x1119
10b4: 742e                   moveq #46,%d2
10b6: 736e                   .short 0x736e
10b8: 6473                   bccs 0x112d
10ba: 0b42                   bchg %d5,%d2
10bc: 7269                   moveq #105,%d1
10be: 6566                   bcss 0x1126
10c0: 204d                   moveal %a5,%a0
10c2: 7573                   .short 0x7573
10c4: 6963                   bvss 0x1129
10c6: 0000 0000              orib #0,%d0

; ===== entry JT[192] A5+1570 =====
10ca: 4e56 fffe              linkw %fp,#-2
10ce: 558f                   subql #2,%sp
10d0: 486d a212              pea %a5@(-24046)
10d4: 4ead 008a              jsr %a5@(138)   ; JT[13] -> CODE1:0ba4
10d8: 3d5f fffe              movew %sp@+,%fp@(-2)
10dc: 3b7c 0001 a21c         movew #1,%a5@(-24036)
10e2: 558f                   subql #2,%sp
10e4: 486d a212              pea %a5@(-24046)
10e8: 4ead 0082              jsr %a5@(130)   ; JT[12] -> CODE1:0b9a
10ec: 3d5f fffe              movew %sp@+,%fp@(-2)
10f0: 4e5e                   unlk %fp
10f2: 4e75                   rts

; ===== entry JT[185] A5+1514 =====
10f4: 4e56 fec2              linkw %fp,#-318
10f8: 48e7 1020              moveml %d3/%a2,%sp@-
10fc: 4ead 029a              jsr %a5@(666)   ; JT[79] -> CODE5:16aa
1100: 2f2d 9fc8              movel %a5@(-24632),%sp@-
1104: a91f                   TRAP _SelectWindow
1106: 2d7c 0000 08d0         movel #2256,%fp@(-286)  [+fee2]
110e: 102d aaff              moveb %a5@(-21761),%d0
1112: 4880                   extw %d0
1114: 3f00                   movew %d0,%sp@-
1116: 486e fec2              pea %fp@(-318)
111a: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
111e: 486e fec2              pea %fp@(-318)
1122: 3f3c 0004              movew #4,%sp@-
1126: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
112a: 486e fec2              pea %fp@(-318)
112e: 4267                   clrw %sp@-
1130: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1134: 486e fec2              pea %fp@(-318)
1138: 3f3c 0005              movew #5,%sp@-
113c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1140: 486e fec2              pea %fp@(-318)
1144: 3f3c 0006              movew #6,%sp@-
1148: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
114c: 486e fec2              pea %fp@(-318)
1150: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
1154: 6700 0ae8              beqw 0x1c3e
1158: 0c2d 0004 aaff         cmpib #4,%a5@(-21761)
115e: 6600 00f0              bnew 0x1250
1162: 302d a202              movew %a5@(-24062),%d0
1166: b06d a20e              cmpw %a5@(-24050),%d0
116a: 6600 0008              bnew 0x1174
116e: 1b7c 0001 a211         moveb #1,%a5@(-24047)
1174: 422d a1f4              clrb %a5@(-24076)
1178: 422d a209              clrb %a5@(-24055)
117c: 422d a208              clrb %a5@(-24056)
1180: 0c6d 0007 a202         cmpiw #7,%a5@(-24062)
1186: 6f00 0040              blew 0x11c8
118a: 558f                   subql #2,%sp
118c: a861                   TRAP _Random
118e: 301f                   movew %sp@+,%d0
1190: 0240 0003              andiw #3,%d0
1194: 4a40                   tstw %d0
1196: 57c0                   seq %d0
1198: 4400                   negb %d0
119a: 1b40 a1f4              moveb %d0,%a5@(-24076)
119e: 558f                   subql #2,%sp
11a0: a861                   TRAP _Random
11a2: 301f                   movew %sp@+,%d0
11a4: 0240 0003              andiw #3,%d0
11a8: 0c40 0000              cmpiw #0,%d0
11ac: 6600 000c              bnew 0x11ba
11b0: 1b7c 0001 a209         moveb #1,%a5@(-24055)
11b6: 6000 0010              braw 0x11c8
11ba: 0c40 0001              cmpiw #1,%d0
11be: 6600 0008              bnew 0x11c8
11c2: 1b7c 0001 a208         moveb #1,%a5@(-24056)
11c8: 4a2d a211              tstb %a5@(-24047)
11cc: 6700 0044              beqw 0x1212
11d0: 4ead 0262              jsr %a5@(610)   ; JT[72] -> CODE5:0d52
11d4: 4ead 027a              jsr %a5@(634)   ; JT[75] -> CODE5:1134
11d8: 4ead 04b2              jsr %a5@(1202)   ; JT[146] -> CODE8:1fb8
11dc: 3b7c 001e 9fb4         movew #30,%a5@(-24652)
11e2: 302d a202              movew %a5@(-24062),%d0
11e6: 5840                   addqw #4,%d0
11e8: 558f                   subql #2,%sp
11ea: 2600                   movel %d0,%d3
11ec: a861                   TRAP _Random
11ee: 301f                   movew %sp@+,%d0
11f0: 0240 0003              andiw #3,%d0
11f4: d640                   addw %d0,%d3
11f6: 3b43 a20e              movew %d3,%a5@(-24050)
11fa: 426d a20c              clrw %a5@(-24052)
11fe: 426d a20a              clrw %a5@(-24054)
1202: 2b7c 0000 0001         movel #1,%a5@(-21760)  [+ab00]
120a: 4ead 061a              jsr %a5@(1562)   ; JT[191] -> CODE11:0fe2
120e: 6000 0040              braw 0x1250
1212: 3f2d a200              movew %a5@(-24064),%sp@-
1216: 4ead 025a              jsr %a5@(602)   ; JT[71] -> CODE5:0cf2
121a: 3f2d a200              movew %a5@(-24064),%sp@-
121e: 4ead 0272              jsr %a5@(626)   ; JT[74] -> CODE5:0f80
1222: 3b6d a200 a202         movew %a5@(-24064),%a5@(-24062)
1228: 3f2d a202              movew %a5@(-24062),%sp@-
122c: 4ead 04aa              jsr %a5@(1194)   ; JT[145] -> CODE8:1c80
1230: 302d a202              movew %a5@(-24062),%d0
1234: 5240                   addqw #1,%d0
1236: 3b40 a200              movew %d0,%a5@(-24064)
123a: 2b7c 0000 0001         movel #1,%a5@(-21760)  [+ab00]
1242: 422d a1f5              clrb %a5@(-24075)
1246: 3b7c 0180 a1f6         movew #384,%a5@(-24074)
124c: 4ead 061a              jsr %a5@(1562)   ; JT[191] -> CODE11:0fe2
1250: 4a2d aaff              tstb %a5@(-21761)
1254: 6600 0068              bnew 0x12be
1258: 422d a209              clrb %a5@(-24055)
125c: 422d a208              clrb %a5@(-24056)
1260: 422d a1f4              clrb %a5@(-24076)
1264: 3b7c 0001 a200         movew #1,%a5@(-24064)
126a: 3f2d a200              movew %a5@(-24064),%sp@-
126e: 4ead 025a              jsr %a5@(602)   ; JT[71] -> CODE5:0cf2
1272: 3f2d a200              movew %a5@(-24064),%sp@-
1276: 4ead 0272              jsr %a5@(626)   ; JT[74] -> CODE5:0f80
127a: 3b6d a200 a202         movew %a5@(-24064),%a5@(-24062)
1280: 3f2d a202              movew %a5@(-24062),%sp@-
1284: 4ead 04aa              jsr %a5@(1194)   ; JT[145] -> CODE8:1c80
1288: 302d a202              movew %a5@(-24062),%d0
128c: 5240                   addqw #1,%d0
128e: 3b40 a200              movew %d0,%a5@(-24064)
1292: 2b7c 0000 0001         movel #1,%a5@(-21760)  [+ab00]
129a: 422d a1f5              clrb %a5@(-24075)
129e: 3b7c 0180 a1f6         movew #384,%a5@(-24074)
12a4: 558f                   subql #2,%sp
12a6: a861                   TRAP _Random
12a8: 301f                   movew %sp@+,%d0
12aa: 0240 0003              andiw #3,%d0
12ae: 0640 000b              addiw #11,%d0
12b2: 3b40 a20e              movew %d0,%a5@(-24050)
12b6: 422d a211              clrb %a5@(-24047)
12ba: 4ead 061a              jsr %a5@(1562)   ; JT[191] -> CODE11:0fe2
12be: 0c2d 0005 aaff         cmpib #5,%a5@(-21761)
12c4: 6700 005e              beqw 0x1324
12c8: 4a2d a401              tstb %a5@(-23551)
12cc: 6700 0028              beqw 0x12f6
12d0: 1b7c 0001 a401         moveb #1,%a5@(-23551)
12d6: 1b7c 0001 a3ff         moveb #1,%a5@(-23553)
12dc: 1b7c 0004 a400         moveb #4,%a5@(-23552)
12e2: 1b7c 0001 a207         moveb #1,%a5@(-24057)
12e8: 0c6d ffff a1fa         cmpiw #-1,%a5@(-24070)
12ee: 6600 0006              bnew 0x12f6
12f2: 426d a1fa              clrw %a5@(-24070)
12f6: 4a2d a427              tstb %a5@(-23513)
12fa: 6700 0028              beqw 0x1324
12fe: 1b7c 0001 a427         moveb #1,%a5@(-23513)
1304: 1b7c 0001 a425         moveb #1,%a5@(-23515)
130a: 1b7c 0004 a426         moveb #4,%a5@(-23514)
1310: 1b7c 0001 a206         moveb #1,%a5@(-24058)
1316: 0c6d ffff a1f8         cmpiw #-1,%a5@(-24072)
131c: 6600 0006              bnew 0x1324
1320: 426d a1f8              clrw %a5@(-24072)
1324: 4a2d a211              tstb %a5@(-24047)
1328: 6600 000a              bnew 0x1334
132c: 3f2d a202              movew %a5@(-24062),%sp@-
1330: 4ead 025a              jsr %a5@(602)   ; JT[71] -> CODE5:0cf2
1334: 598f                   subql #4,%sp
1336: a975                   TRAP _TickCount
1338: 201f                   movel %sp@+,%d0
133a: 0680 0000 001e         addil #30,%d0
1340: 2d40 fee8              movel %d0,%fp@(-280)
1344: 598f                   subql #4,%sp
1346: a975                   TRAP _TickCount
1348: 201f                   movel %sp@+,%d0
134a: 0680 0000 001e         addil #30,%d0
1350: 2d40 fffc              movel %d0,%fp@(-4)
1354: 4ead 023a              jsr %a5@(570)   ; JT[67] -> CODE5:0536
1358: 4ead 0242              jsr %a5@(578)   ; JT[68] -> CODE5:05f6
135c: 4ead 021a              jsr %a5@(538)   ; JT[63] -> CODE5:003e
1360: 102d aaff              moveb %a5@(-21761),%d0
1364: 4880                   extw %d0
1366: 3f00                   movew %d0,%sp@-
1368: 486e fec2              pea %fp@(-318)
136c: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1370: 486e fec2              pea %fp@(-318)
1374: 4267                   clrw %sp@-
1376: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
137a: 486e fec2              pea %fp@(-318)
137e: 3f3c 0006              movew #6,%sp@-
1382: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1386: 486e fec2              pea %fp@(-318)
138a: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
138e: 6700 00cc              beqw 0x145c
1392: 4a2d a205              tstb %a5@(-24059)
1396: 6700 004c              beqw 0x13e4
139a: 3f3c 0001              movew #1,%sp@-
139e: 3f3c 0001              movew #1,%sp@-
13a2: 4ead 048a              jsr %a5@(1162)   ; JT[141] -> CODE7:19ca
13a6: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE7:1a18
13aa: 598f                   subql #4,%sp
13ac: a975                   TRAP _TickCount
13ae: 201f                   movel %sp@+,%d0
13b0: 5c80                   addql #6,%d0
13b2: 2d40 fffc              movel %d0,%fp@(-4)
13b6: 598f                   subql #4,%sp
13b8: a975                   TRAP _TickCount
13ba: 202e fffc              movel %fp@(-4),%d0
13be: b09f                   cmpl %sp@+,%d0
13c0: 6f00 0006              blew 0x13c8
13c4: 6000 fff0              braw 0x13b6
13c8: 4a6d 9fb6              tstw %a5@(-24650)
13cc: 6f00 000a              blew 0x13d8
13d0: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE7:1a18
13d4: 6000 fff2              braw 0x13c8
13d8: 4aad a280              tstl %a5@(-23936)
13dc: 6f00 0006              blew 0x13e4
13e0: 6000 fff6              braw 0x13d8
13e4: 4a2d a204              tstb %a5@(-24060)
13e8: 6700 006a              beqw 0x1454
13ec: 598f                   subql #4,%sp
13ee: a975                   TRAP _TickCount
13f0: 201f                   movel %sp@+,%d0
13f2: 0680 0000 0064         addil #100,%d0
13f8: 2d40 fffc              movel %d0,%fp@(-4)
13fc: 4a2d a205              tstb %a5@(-24059)
1400: 6700 0014              beqw 0x1416
1404: 598f                   subql #4,%sp
1406: a975                   TRAP _TickCount
1408: 202e fffc              movel %fp@(-4),%d0
140c: b09f                   cmpl %sp@+,%d0
140e: 6f00 0006              blew 0x1416
1412: 6000 fff0              braw 0x1404
1416: 3f3c 0002              movew #2,%sp@-
141a: 3f3c 0001              movew #1,%sp@-
141e: 4ead 048a              jsr %a5@(1162)   ; JT[141] -> CODE7:19ca
1422: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE7:1a18
1426: 598f                   subql #4,%sp
1428: a975                   TRAP _TickCount
142a: 201f                   movel %sp@+,%d0
142c: 5c80                   addql #6,%d0
142e: 2d40 fffc              movel %d0,%fp@(-4)
1432: 598f                   subql #4,%sp
1434: a975                   TRAP _TickCount
1436: 202e fffc              movel %fp@(-4),%d0
143a: b09f                   cmpl %sp@+,%d0
143c: 6f00 0006              blew 0x1444
1440: 6000 fff0              braw 0x1432
1444: 4a6d 9fb6              tstw %a5@(-24650)
1448: 6f00 000a              blew 0x1454
144c: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE7:1a18
1450: 6000 fff2              braw 0x1444
1454: 422d a205              clrb %a5@(-24059)
1458: 422d a204              clrb %a5@(-24060)
145c: 1b7c 0003 aaff         moveb #3,%a5@(-21761)
1462: 4ead 0622              jsr %a5@(1570)   ; JT[192] -> CODE11:10ca
1466: 0c2d 0003 aaff         cmpib #3,%a5@(-21761)
146c: 6600 0712              bnew 0x1b80
1470: 598f                   subql #4,%sp
1472: a975                   TRAP _TickCount
1474: 201f                   movel %sp@+,%d0
1476: 5c80                   addql #6,%d0
1478: 2d40 fffc              movel %d0,%fp@(-4)
147c: 206e fee2              moveal %fp@(-286),%a0
1480: 4a90                   tstl %a0@
1482: 6600 0004              bnew 0x1488
1486: a852                   TRAP _HideCursor
1488: 202d ab00              movel %a5@(-21760),%d0
148c: 720c                   moveq #12,%d1
148e: 4ead 0102              jsr %a5@(258)   ; JT[28] -> CODE1:0060
1492: 4a80                   tstl %d0
1494: 6600 0056              bnew 0x14ec
1498: 4a2d a207              tstb %a5@(-24057)
149c: 6700 0024              beqw 0x14c2
14a0: 3f3c 0001              movew #1,%sp@-
14a4: 3f3c 0001              movew #1,%sp@-
14a8: 4267                   clrw %sp@-
14aa: 4ead 0432              jsr %a5@(1074)   ; JT[130] -> CODE7:123a
14ae: 0cad 0000 0064         cmpil #100,%a5@(-23524)  [+a41c]
14b6: 6c00 000a              bgew 0x14c2
14ba: 3f3c 000e              movew #14,%sp@-
14be: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
14c2: 4a2d a206              tstb %a5@(-24058)
14c6: 6700 0024              beqw 0x14ec
14ca: 3f3c 0002              movew #2,%sp@-
14ce: 3f3c 0001              movew #1,%sp@-
14d2: 4267                   clrw %sp@-
14d4: 4ead 0432              jsr %a5@(1074)   ; JT[130] -> CODE7:123a
14d8: 0cad 0000 0064         cmpil #100,%a5@(-23486)  [+a442]
14e0: 6c00 000a              bgew 0x14ec
14e4: 3f3c 000e              movew #14,%sp@-
14e8: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
14ec: 4ead 060a              jsr %a5@(1546)   ; JT[189] -> CODE11:0c7a
14f0: 4aad a41c              tstl %a5@(-23524)
14f4: 57c0                   seq %d0
14f6: 4400                   negb %d0
14f8: 4a2d a401              tstb %a5@(-23551)
14fc: 56c1                   sne %d1
14fe: 4401                   negb %d1
1500: c001                   andb %d1,%d0
1502: 6700 000a              beqw 0x150e
1506: 3f3c 0001              movew #1,%sp@-
150a: 4ead 042a              jsr %a5@(1066)   ; JT[129] -> CODE7:110e
150e: 4aad a442              tstl %a5@(-23486)
1512: 57c0                   seq %d0
1514: 4400                   negb %d0
1516: 4a2d a427              tstb %a5@(-23513)
151a: 56c1                   sne %d1
151c: 4401                   negb %d1
151e: c001                   andb %d1,%d0
1520: 6700 000a              beqw 0x152c
1524: 3f3c 0002              movew #2,%sp@-
1528: 4ead 042a              jsr %a5@(1066)   ; JT[129] -> CODE7:110e
152c: 4ead 023a              jsr %a5@(570)   ; JT[67] -> CODE5:0536
1530: 4ead 0542              jsr %a5@(1346)   ; JT[164] -> CODE9:0820
1534: 4ead 0602              jsr %a5@(1538)   ; JT[188] -> CODE11:0056
1538: 4ead 056a              jsr %a5@(1386)   ; JT[169] -> CODE10:290a
153c: 302d ab08              movew %a5@(-21752),%d0
1540: e348                   lslw #1,%d0
1542: 41ed ad50              lea %a5@(-21168),%a0
1546: 3d70 0000 fef6         movew %a0@(0,%d0:w),%fp@(-266)
154c: 302d ab06              movew %a5@(-21754),%d0
1550: e348                   lslw #1,%d0
1552: 41ed ad50              lea %a5@(-21168),%a0
1556: 3d70 0000 fef8         movew %a0@(0,%d0:w),%fp@(-264)
155c: 202d ab00              movel %a5@(-21760),%d0
1560: 7204                   moveq #4,%d1
1562: 4ead 0102              jsr %a5@(258)   ; JT[28] -> CODE1:0060
1566: 3d40 feee              movew %d0,%fp@(-274)
156a: 0c6e 0003 feee         cmpiw #3,%fp@(-274)
1570: 6600 0008              bnew 0x157a
1574: 3d7c 0001 feee         movew #1,%fp@(-274)
157a: 2f07                   movel %d7,%sp@-
157c: 302e fef8              movew %fp@(-264),%d0
1580: 0640 000e              addiw #14,%d0
1584: 322e fef8              movew %fp@(-264),%d1
1588: 3e00                   movew %d0,%d7
158a: 9e41                   subw %d1,%d7
158c: 6d00 0412              bltw 0x19a0
1590: 3d41 fef2              movew %d1,%fp@(-270)
1594: 2f07                   movel %d7,%sp@-
1596: 302e fef6              movew %fp@(-266),%d0
159a: 0640 000e              addiw #14,%d0
159e: 3e2e fef6              movew %fp@(-266),%d7
15a2: 9e40                   subw %d0,%d7
15a4: 6e00 03f0              bgtw 0x1996
15a8: 3d40 fef4              movew %d0,%fp@(-268)
15ac: 4447                   negw %d7
15ae: 302e fef4              movew %fp@(-268),%d0
15b2: 0240 001f              andiw #31,%d0
15b6: e348                   lslw #1,%d0
15b8: 41ed ae10              lea %a5@(-20976),%a0
15bc: 3230 0000              movew %a0@(0,%d0:w),%d1
15c0: c3fc 0060              mulsw #96,%d1
15c4: 302e fef2              movew %fp@(-270),%d0
15c8: 0240 001f              andiw #31,%d0
15cc: e348                   lslw #1,%d0
15ce: 41ed ae10              lea %a5@(-20976),%a0
15d2: 3430 0000              movew %a0@(0,%d0:w),%d2
15d6: d242                   addw %d2,%d1
15d8: 7000                   moveq #0,%d0
15da: 41ed d632              lea %a5@(-10702),%a0
15de: 1030 1000              moveb %a0@(0,%d1:w),%d0
15e2: 3d40 feec              movew %d0,%fp@(-276)
15e6: 302e feec              movew %fp@(-276),%d0
15ea: 0c40 0001              cmpiw #1,%d0
15ee: 6d00 0086              bltw 0x1676
15f2: 0c40 0003              cmpiw #3,%d0
15f6: 6e00 007e              bgtw 0x1676
15fa: 302e fef4              movew %fp@(-268),%d0
15fe: 0240 001f              andiw #31,%d0
1602: e348                   lslw #1,%d0
1604: 41ed ae10              lea %a5@(-20976),%a0
1608: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
160c: 302e fef2              movew %fp@(-270),%d0
1610: 0240 001f              andiw #31,%d0
1614: e348                   lslw #1,%d0
1616: 41ed ae10              lea %a5@(-20976),%a0
161a: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
161e: 302e feee              movew %fp@(-274),%d0
1622: 5240                   addqw #1,%d0
1624: 3f00                   movew %d0,%sp@-
1626: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
162a: 302e fef4              movew %fp@(-268),%d0
162e: 0240 001f              andiw #31,%d0
1632: e348                   lslw #1,%d0
1634: 41ed ae10              lea %a5@(-20976),%a0
1638: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
163c: 302e fef2              movew %fp@(-270),%d0
1640: 0240 001f              andiw #31,%d0
1644: e348                   lslw #1,%d0
1646: 41ed ae10              lea %a5@(-20976),%a0
164a: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
164e: 302e feec              movew %fp@(-276),%d0
1652: 4880                   extw %d0
1654: e548                   lslw #2,%d0
1656: 41ed be22              lea %a5@(-16862),%a0
165a: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
165e: 302e feec              movew %fp@(-276),%d0
1662: 4880                   extw %d0
1664: e548                   lslw #2,%d0
1666: 41ed bda2              lea %a5@(-16990),%a0
166a: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
166e: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE4:0014
1672: 6000 031a              braw 0x198e
1676: 0c40 0004              cmpiw #4,%d0
167a: 6d00 0056              bltw 0x16d2
167e: 0c40 0010              cmpiw #16,%d0
1682: 6e00 004e              bgtw 0x16d2
1686: 302e fef4              movew %fp@(-268),%d0
168a: 0240 001f              andiw #31,%d0
168e: e348                   lslw #1,%d0
1690: 41ed ae10              lea %a5@(-20976),%a0
1694: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1698: 302e fef2              movew %fp@(-270),%d0
169c: 0240 001f              andiw #31,%d0
16a0: e348                   lslw #1,%d0
16a2: 41ed ae10              lea %a5@(-20976),%a0
16a6: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
16aa: 302e feec              movew %fp@(-276),%d0
16ae: 4880                   extw %d0
16b0: e548                   lslw #2,%d0
16b2: 41ed be22              lea %a5@(-16862),%a0
16b6: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
16ba: 302e feec              movew %fp@(-276),%d0
16be: 4880                   extw %d0
16c0: e548                   lslw #2,%d0
16c2: 41ed bda2              lea %a5@(-16990),%a0
16c6: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
16ca: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE4:0014
16ce: 6000 02be              braw 0x198e
16d2: 0c40 0011              cmpiw #17,%d0
16d6: 6d00 007a              bltw 0x1752
16da: 0c40 001f              cmpiw #31,%d0
16de: 6e00 0072              bgtw 0x1752
16e2: 558f                   subql #2,%sp
16e4: a861                   TRAP _Random
16e6: 301f                   movew %sp@+,%d0
16e8: 48c0                   extl %d0
16ea: 81fc 000c              divsw #12,%d0
16ee: 4840                   swap %d0
16f0: 4a40                   tstw %d0
16f2: 6600 0012              bnew 0x1706
16f6: 3f2e fef4              movew %fp@(-268),%sp@-
16fa: 3f2e fef2              movew %fp@(-270),%sp@-
16fe: 3f2e feec              movew %fp@(-276),%sp@-
1702: 4ead 0612              jsr %a5@(1554)   ; JT[190] -> CODE11:0e86
1706: 302e fef4              movew %fp@(-268),%d0
170a: 0240 001f              andiw #31,%d0
170e: e348                   lslw #1,%d0
1710: 41ed ae10              lea %a5@(-20976),%a0
1714: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1718: 302e fef2              movew %fp@(-270),%d0
171c: 0240 001f              andiw #31,%d0
1720: e348                   lslw #1,%d0
1722: 41ed ae10              lea %a5@(-20976),%a0
1726: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
172a: 302e feec              movew %fp@(-276),%d0
172e: 4880                   extw %d0
1730: e548                   lslw #2,%d0
1732: 41ed be22              lea %a5@(-16862),%a0
1736: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
173a: 302e feec              movew %fp@(-276),%d0
173e: 4880                   extw %d0
1740: e548                   lslw #2,%d0
1742: 41ed bda2              lea %a5@(-16990),%a0
1746: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
174a: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE4:0014
174e: 6000 023e              braw 0x198e
1752: 0c40 00fb              cmpiw #251,%d0
1756: 6600 0102              bnew 0x185a
175a: 302e fef4              movew %fp@(-268),%d0
175e: 0240 001f              andiw #31,%d0
1762: eb48                   lslw #5,%d0
1764: 322e fef2              movew %fp@(-270),%d1
1768: 0241 001f              andiw #31,%d1
176c: d041                   addw %d1,%d0
176e: 41ed fa32              lea %a5@(-1486),%a0
1772: 1230 0000              moveb %a0@(0,%d0:w),%d1
1776: 0c01 003c              cmpib #60,%d1
177a: 6d00 006e              bltw 0x17ea
177e: 0c01 003e              cmpib #62,%d1
1782: 6e00 0066              bgtw 0x17ea
1786: 302e fef4              movew %fp@(-268),%d0
178a: eb48                   lslw #5,%d0
178c: 322e fef2              movew %fp@(-270),%d1
1790: d041                   addw %d1,%d0
1792: 322e feee              movew %fp@(-274),%d1
1796: 0641 003c              addiw #60,%d1
179a: 43ed fa32              lea %a5@(-1486),%a1
179e: 1381 0000              moveb %d1,%a1@(0,%d0:w)
17a2: 302e fef4              movew %fp@(-268),%d0
17a6: 0240 001f              andiw #31,%d0
17aa: e348                   lslw #1,%d0
17ac: 41ed ae10              lea %a5@(-20976),%a0
17b0: 3230 0000              movew %a0@(0,%d0:w),%d1
17b4: 48c1                   extl %d1
17b6: 2f01                   movel %d1,%sp@-
17b8: 302e fef2              movew %fp@(-270),%d0
17bc: 0240 001f              andiw #31,%d0
17c0: e348                   lslw #1,%d0
17c2: 41ed ae10              lea %a5@(-20976),%a0
17c6: 3230 0000              movew %a0@(0,%d0:w),%d1
17ca: 48c1                   extl %d1
17cc: 2f01                   movel %d1,%sp@-
17ce: 302e feee              movew %fp@(-274),%d0
17d2: 0640 003c              addiw #60,%d0
17d6: 4880                   extw %d0
17d8: e548                   lslw #2,%d0
17da: 41ed a9fa              lea %a5@(-22022),%a0
17de: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
17e2: 4ead 01fa              jsr %a5@(506)   ; JT[59] -> CODE3:0014
17e6: 6000 006e              braw 0x1856
17ea: 0c01 0008              cmpib #8,%d1
17ee: 6d00 0066              bltw 0x1856
17f2: 0c01 000a              cmpib #10,%d1
17f6: 6e00 005e              bgtw 0x1856
17fa: 302e fef4              movew %fp@(-268),%d0
17fe: eb48                   lslw #5,%d0
1800: 322e fef2              movew %fp@(-270),%d1
1804: d041                   addw %d1,%d0
1806: 322e feee              movew %fp@(-274),%d1
180a: 5041                   addqw #8,%d1
180c: 43ed fa32              lea %a5@(-1486),%a1
1810: 1381 0000              moveb %d1,%a1@(0,%d0:w)
1814: 302e fef4              movew %fp@(-268),%d0
1818: 0240 001f              andiw #31,%d0
181c: e348                   lslw #1,%d0
181e: 41ed ae10              lea %a5@(-20976),%a0
1822: 3230 0000              movew %a0@(0,%d0:w),%d1
1826: 48c1                   extl %d1
1828: 2f01                   movel %d1,%sp@-
182a: 302e fef2              movew %fp@(-270),%d0
182e: 0240 001f              andiw #31,%d0
1832: e348                   lslw #1,%d0
1834: 41ed ae10              lea %a5@(-20976),%a0
1838: 3230 0000              movew %a0@(0,%d0:w),%d1
183c: 48c1                   extl %d1
183e: 2f01                   movel %d1,%sp@-
1840: 302e feee              movew %fp@(-274),%d0
1844: 5040                   addqw #8,%d0
1846: 4880                   extw %d0
1848: e548                   lslw #2,%d0
184a: 41ed a9fa              lea %a5@(-22022),%a0
184e: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
1852: 4ead 01fa              jsr %a5@(506)   ; JT[59] -> CODE3:0014
1856: 6000 0136              braw 0x198e
185a: 0c40 0020              cmpiw #32,%d0
185e: 6d00 0076              bltw 0x18d6
1862: 0c40 00e0              cmpiw #224,%d0
1866: 6e00 006e              bgtw 0x18d6
186a: 302e feec              movew %fp@(-276),%d0
186e: c1fc 000e              mulsw #14,%d0
1872: 45ed b0de              lea %a5@(-20258),%a2
1876: 45f2 0000              lea %a2@(0,%d0:w),%a2
187a: 3f2a 0006              movew %a2@(6),%sp@-
187e: 3f2a 0004              movew %a2@(4),%sp@-
1882: 1012                   moveb %a2@,%d0
1884: 4880                   extw %d0
1886: c1fc 016c              mulsw #364,%d0
188a: 122a 0008              moveb %a2@(8),%d1
188e: 4881                   extw %d1
1890: c3fc 001c              mulsw #28,%d1
1894: d041                   addw %d1,%d0
1896: 122a 0001              moveb %a2@(1),%d1
189a: 4881                   extw %d1
189c: e549                   lslw #2,%d1
189e: d041                   addw %d1,%d0
18a0: 41ed c896              lea %a5@(-14186),%a0
18a4: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
18a8: 1012                   moveb %a2@,%d0
18aa: 4880                   extw %d0
18ac: c1fc 016c              mulsw #364,%d0
18b0: 122a 0008              moveb %a2@(8),%d1
18b4: 4881                   extw %d1
18b6: c3fc 001c              mulsw #28,%d1
18ba: d041                   addw %d1,%d0
18bc: 122a 0001              moveb %a2@(1),%d1
18c0: 4881                   extw %d1
18c2: e549                   lslw #2,%d1
18c4: d041                   addw %d1,%d0
18c6: 41ed bea2              lea %a5@(-16734),%a0
18ca: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
18ce: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE4:0014
18d2: 6000 00ba              braw 0x198e
18d6: 0c40 00fe              cmpiw #254,%d0
18da: 6600 0058              bnew 0x1934
18de: 302d a1fa              movew %a5@(-24070),%d0
18e2: e208                   lsrb #1,%d0
18e4: 6500 004a              bcsw 0x1930
18e8: 45ed a3fe              lea %a5@(-23554),%a2
18ec: 3f2a 001c              movew %a2@(28),%sp@-
18f0: 3f2a 001a              movew %a2@(26),%sp@-
18f4: 102a 0002              moveb %a2@(2),%d0
18f8: 4880                   extw %d0
18fa: c1fc 001c              mulsw #28,%d0
18fe: 122a 0001              moveb %a2@(1),%d1
1902: 4881                   extw %d1
1904: e549                   lslw #2,%d1
1906: d041                   addw %d1,%d0
1908: 41ed a722              lea %a5@(-22750),%a0
190c: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
1910: 102a 0002              moveb %a2@(2),%d0
1914: 4880                   extw %d0
1916: c1fc 001c              mulsw #28,%d0
191a: 122a 0001              moveb %a2@(1),%d1
191e: 4881                   extw %d1
1920: e549                   lslw #2,%d1
1922: d041                   addw %d1,%d0
1924: 41ed a44a              lea %a5@(-23478),%a0
1928: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
192c: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE4:0014
1930: 6000 005c              braw 0x198e
1934: 0c40 00ff              cmpiw #255,%d0
1938: 6600 0054              bnew 0x198e
193c: 302d a1f8              movew %a5@(-24072),%d0
1940: e208                   lsrb #1,%d0
1942: 6500 004a              bcsw 0x198e
1946: 45ed a424              lea %a5@(-23516),%a2
194a: 3f2a 001c              movew %a2@(28),%sp@-
194e: 3f2a 001a              movew %a2@(26),%sp@-
1952: 102a 0002              moveb %a2@(2),%d0
1956: 4880                   extw %d0
1958: c1fc 001c              mulsw #28,%d0
195c: 122a 0001              moveb %a2@(1),%d1
1960: 4881                   extw %d1
1962: e549                   lslw #2,%d1
1964: d041                   addw %d1,%d0
1966: 41ed a88e              lea %a5@(-22386),%a0
196a: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
196e: 102a 0002              moveb %a2@(2),%d0
1972: 4880                   extw %d0
1974: c1fc 001c              mulsw #28,%d0
1978: 122a 0001              moveb %a2@(1),%d1
197c: 4881                   extw %d1
197e: e549                   lslw #2,%d1
1980: d041                   addw %d1,%d0
1982: 41ed a5b6              lea %a5@(-23114),%a0
1986: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
198a: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE4:0014
198e: 536e fef4              subqw #1,%fp@(-268)
1992: 51cf fc1a              dbf %d7,0x15ae
1996: 2e1f                   movel %sp@+,%d7
1998: 526e fef2              addqw #1,%fp@(-270)
199c: 51cf fbf6              dbf %d7,0x1594
19a0: 2e1f                   movel %sp@+,%d7
19a2: 2f07                   movel %d7,%sp@-
19a4: 7001                   moveq #1,%d0
19a6: 7e10                   moveq #16,%d7
19a8: 9e40                   subw %d0,%d7
19aa: 6d00 00e0              bltw 0x1a8c
19ae: 3d40 fef4              movew %d0,%fp@(-268)
19b2: 302e fef4              movew %fp@(-268),%d0
19b6: c1fc 000c              mulsw #12,%d0
19ba: 45ed b020              lea %a5@(-20448),%a2
19be: 45f2 0000              lea %a2@(0,%d0:w),%a2
19c2: 1012                   moveb %a2@,%d0
19c4: 0c00 0000              cmpib #0,%d0
19c8: 6600 0006              bnew 0x19d0
19cc: 6000 00b6              braw 0x1a84
19d0: 0c00 0003              cmpib #3,%d0
19d4: 6600 006e              bnew 0x1a44
19d8: 3f2a 0008              movew %a2@(8),%sp@-
19dc: 3f2a 0006              movew %a2@(6),%sp@-
19e0: 1012                   moveb %a2@,%d0
19e2: 4880                   extw %d0
19e4: c1fc 0034              mulsw #52,%d0
19e8: 122a 000a              moveb %a2@(10),%d1
19ec: 4881                   extw %d1
19ee: e749                   lslw #3,%d1
19f0: 142a 000b              moveb %a2@(11),%d2
19f4: 4882                   extw %d2
19f6: d242                   addw %d2,%d1
19f8: 41ed bd2c              lea %a5@(-17108),%a0
19fc: 1430 1000              moveb %a0@(0,%d1:w),%d2
1a00: 4882                   extw %d2
1a02: e54a                   lslw #2,%d2
1a04: d042                   addw %d2,%d0
1a06: 41ed d42a              lea %a5@(-11222),%a0
1a0a: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
1a0e: 1012                   moveb %a2@,%d0
1a10: 4880                   extw %d0
1a12: c1fc 0034              mulsw #52,%d0
1a16: 122a 000a              moveb %a2@(10),%d1
1a1a: 4881                   extw %d1
1a1c: e749                   lslw #3,%d1
1a1e: 142a 000b              moveb %a2@(11),%d2
1a22: 4882                   extw %d2
1a24: d242                   addw %d2,%d1
1a26: 41ed bd2c              lea %a5@(-17108),%a0
1a2a: 1430 1000              moveb %a0@(0,%d1:w),%d2
1a2e: 4882                   extw %d2
1a30: e54a                   lslw #2,%d2
1a32: d042                   addw %d2,%d0
1a34: 41ed d28a              lea %a5@(-11638),%a0
1a38: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
1a3c: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE4:0014
1a40: 6000 0042              braw 0x1a84
1a44: 3f2a 0008              movew %a2@(8),%sp@-
1a48: 3f2a 0006              movew %a2@(6),%sp@-
1a4c: 1012                   moveb %a2@,%d0
1a4e: 4880                   extw %d0
1a50: c1fc 0034              mulsw #52,%d0
1a54: 122a 000a              moveb %a2@(10),%d1
1a58: 4881                   extw %d1
1a5a: e549                   lslw #2,%d1
1a5c: d041                   addw %d1,%d0
1a5e: 41ed d42a              lea %a5@(-11222),%a0
1a62: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
1a66: 1012                   moveb %a2@,%d0
1a68: 4880                   extw %d0
1a6a: c1fc 0034              mulsw #52,%d0
1a6e: 122a 000a              moveb %a2@(10),%d1
1a72: 4881                   extw %d1
1a74: e549                   lslw #2,%d1
1a76: d041                   addw %d1,%d0
1a78: 41ed d28a              lea %a5@(-11638),%a0
1a7c: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
1a80: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE4:0014
1a84: 526e fef4              addqw #1,%fp@(-268)
1a88: 51cf ff28              dbf %d7,0x19b2
1a8c: 2e1f                   movel %sp@+,%d7
1a8e: 0c2d 0003 aaff         cmpib #3,%a5@(-21761)
1a94: 57c0                   seq %d0
1a96: 4400                   negb %d0
1a98: c02d a1e8              andb %a5@(-24088),%d0
1a9c: 6700 0006              beqw 0x1aa4
1aa0: 4ead 0232              jsr %a5@(562)   ; JT[66] -> CODE5:0468
1aa4: 202d ab00              movel %a5@(-21760),%d0
1aa8: 5280                   addql #1,%d0
1aaa: 2b40 ab00              movel %d0,%a5@(-21760)
1aae: 4a2d a211              tstb %a5@(-24047)
1ab2: 6700 004e              beqw 0x1b02
1ab6: 598f                   subql #4,%sp
1ab8: a975                   TRAP _TickCount
1aba: 202e fee8              movel %fp@(-280),%d0
1abe: b09f                   cmpl %sp@+,%d0
1ac0: 6e00 0024              bgtw 0x1ae6
1ac4: 302d 9fb4              movew %a5@(-24652),%d0
1ac8: 5340                   subqw #1,%d0
1aca: 3b40 9fb4              movew %d0,%a5@(-24652)
1ace: 598f                   subql #4,%sp
1ad0: a975                   TRAP _TickCount
1ad2: 201f                   movel %sp@+,%d0
1ad4: 0680 0000 003c         addil #60,%d0
1ada: 2d40 fee8              movel %d0,%fp@(-280)
1ade: 3f3c 000f              movew #15,%sp@-
1ae2: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
1ae6: 3f2d 9fb4              movew %a5@(-24652),%sp@-
1aea: 4ead 0252              jsr %a5@(594)   ; JT[70] -> CODE5:0cc4
1aee: 0c6d 0001 9fb4         cmpiw #1,%a5@(-24652)
1af4: 6c00 0008              bgew 0x1afe
1af8: 1b7c 0004 aaff         moveb #4,%a5@(-21761)
1afe: 6000 003a              braw 0x1b3a
1b02: 302d a1f6              movew %a5@(-24074),%d0
1b06: 5340                   subqw #1,%d0
1b08: 3b40 a1f6              movew %d0,%a5@(-24074)
1b0c: 0c6d 00c0 a1f6         cmpiw #192,%a5@(-24074)
1b12: 57c0                   seq %d0
1b14: 4400                   negb %d0
1b16: 4a2d a1f5              tstb %a5@(-24075)
1b1a: 57c1                   seq %d1
1b1c: 4401                   negb %d1
1b1e: c001                   andb %d1,%d0
1b20: 6700 000c              beqw 0x1b2e
1b24: 4ead 057a              jsr %a5@(1402)   ; JT[171] -> CODE10:0264
1b28: 1b7c 0001 a1f5         moveb #1,%a5@(-24075)
1b2e: 4a6d a1f6              tstw %a5@(-24074)
1b32: 6600 0006              bnew 0x1b3a
1b36: 4ead 0582              jsr %a5@(1410)   ; JT[172] -> CODE10:039c
1b3a: 4a6d a1fa              tstw %a5@(-24070)
1b3e: 6f00 000c              blew 0x1b4c
1b42: 302d a1fa              movew %a5@(-24070),%d0
1b46: 5340                   subqw #1,%d0
1b48: 3b40 a1fa              movew %d0,%a5@(-24070)
1b4c: 4a6d a1f8              tstw %a5@(-24072)
1b50: 6f00 000c              blew 0x1b5e
1b54: 302d a1f8              movew %a5@(-24072),%d0
1b58: 5340                   subqw #1,%d0
1b5a: 3b40 a1f8              movew %d0,%a5@(-24072)
1b5e: 4ead 024a              jsr %a5@(586)   ; JT[69] -> CODE5:0c68
1b62: 598f                   subql #4,%sp
1b64: a975                   TRAP _TickCount
1b66: 202e fffc              movel %fp@(-4),%d0
1b6a: b09f                   cmpl %sp@+,%d0
1b6c: 6f00 0006              blew 0x1b74
1b70: 6000 fff0              braw 0x1b62
1b74: 4ead 02aa              jsr %a5@(682)   ; JT[81] -> CODE5:1710
1b78: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE7:1a18
1b7c: 6000 f8e8              braw 0x1466
1b80: 4ead 023a              jsr %a5@(570)   ; JT[67] -> CODE5:0536
1b84: 4ead 0242              jsr %a5@(578)   ; JT[68] -> CODE5:05f6
1b88: 4ead 021a              jsr %a5@(538)   ; JT[63] -> CODE5:003e
1b8c: 0c2d 0004 aaff         cmpib #4,%a5@(-21761)
1b92: 57c0                   seq %d0
1b94: 4400                   negb %d0
1b96: c02d a211              andb %a5@(-24047),%d0
1b9a: 6700 0086              beqw 0x1c22
1b9e: 4ead 026a              jsr %a5@(618)   ; JT[73] -> CODE5:0d7e
1ba2: 598f                   subql #4,%sp
1ba4: a975                   TRAP _TickCount
1ba6: 201f                   movel %sp@+,%d0
1ba8: 0680 0000 00b4         addil #180,%d0
1bae: 2d40 fffc              movel %d0,%fp@(-4)
1bb2: 4ead 0282              jsr %a5@(642)   ; JT[76] -> CODE5:12e4
1bb6: 4a2d a207              tstb %a5@(-24057)
1bba: 6700 000a              beqw 0x1bc6
1bbe: 422d a207              clrb %a5@(-24057)
1bc2: 6000 0014              braw 0x1bd8
1bc6: 302d a20c              movew %a5@(-24052),%d0
1bca: c1fc 0064              mulsw #100,%d0
1bce: 48c0                   extl %d0
1bd0: d0ad a420              addl %a5@(-23520),%d0
1bd4: 2b40 a420              movel %d0,%a5@(-23520)
1bd8: 4a2d a206              tstb %a5@(-24058)
1bdc: 6700 000a              beqw 0x1be8
1be0: 422d a206              clrb %a5@(-24058)
1be4: 6000 0014              braw 0x1bfa
1be8: 302d a20a              movew %a5@(-24054),%d0
1bec: c1fc 0064              mulsw #100,%d0
1bf0: 48c0                   extl %d0
1bf2: d0ad a446              addl %a5@(-23482),%d0
1bf6: 2b40 a446              movel %d0,%a5@(-23482)
1bfa: 422d a211              clrb %a5@(-24047)
1bfe: 598f                   subql #4,%sp
1c00: a975                   TRAP _TickCount
1c02: 202e fffc              movel %fp@(-4),%d0
1c06: b09f                   cmpl %sp@+,%d0
1c08: 5ec0                   sgt %d0
1c0a: 4400                   negb %d0
1c0c: 558f                   subql #2,%sp
1c0e: 2600                   movel %d0,%d3
1c10: a974                   TRAP _Button
1c12: 4a1f                   tstb %sp@+
1c14: 57c0                   seq %d0
1c16: 4400                   negb %d0
1c18: c600                   andb %d0,%d3
1c1a: 6700 0006              beqw 0x1c22
1c1e: 6000 ffde              braw 0x1bfe
1c22: 4aad a284              tstl %a5@(-23932)
1c26: 6f00 0006              blew 0x1c2e
1c2a: 6000 fff6              braw 0x1c22
1c2e: 4aad a280              tstl %a5@(-23936)
1c32: 6f00 0006              blew 0x1c3a
1c36: 6000 fff6              braw 0x1c2e
1c3a: 6000 f4d2              braw 0x110e
1c3e: 4ead 02a2              jsr %a5@(674)   ; JT[80] -> CODE5:16ce
1c42: 4cdf 0408              moveml %sp@+,%d3/%a2
1c46: 4e5e                   unlk %fp
1c48: 4e75                   rts