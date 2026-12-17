; CODE 8  size 8712  MacsBug names: 
0004: 0000 0000              orib #0,%d0

; ===== entry JT[147] A5+1210 =====
0008: 4e56 0000              linkw %fp,#0
000c: 4e5e                   unlk %fp
000e: 4e75                   rts
0010: 0000 0000              orib #0,%d0

; ===== entry JT[148] A5+1218 =====
0014: 4e56 fff8              linkw %fp,#-8
0018: 426e fffc              clrw %fp@(-4)
001c: 2f07                   movel %d7,%sp@-
001e: 7001                   moveq #1,%d0
0020: 7e08                   moveq #8,%d7
0022: 9e40                   subw %d0,%d7
0024: 6d00 003c              bltw 0x62
0028: 3d40 fffe              movew %d0,%fp@(-2)
002c: 558f                   subql #2,%sp
002e: 2f2e 000a              movel %fp@(10),%sp@-
0032: 302e 0008              movew %fp@(8),%d0
0036: e748                   lslw #3,%d0
0038: 906e fffe              subw %fp@(-2),%d0
003c: 48c0                   extl %d0
003e: 2f00                   movel %d0,%sp@-
0040: a85d                   TRAP _BitTst
0042: 4a1f                   tstb %sp@+
0044: 6700 0014              beqw 0x5a
0048: 302e fffe              movew %fp@(-2),%d0
004c: 5340                   subqw #1,%d0
004e: 7201                   moveq #1,%d1
0050: e169                   lslw %d0,%d1
0052: d26e fffc              addw %fp@(-4),%d1
0056: 3d41 fffc              movew %d1,%fp@(-4)
005a: 526e fffe              addqw #1,%fp@(-2)
005e: 51cf ffcc              dbf %d7,0x2c
0062: 2e1f                   movel %sp@+,%d7
0064: 3d6e fffc 000e         movew %fp@(-4),%fp@(14)
006a: 4e5e                   unlk %fp
006c: 205f                   moveal %sp@+,%a0
006e: 5c8f                   addql #6,%sp
0070: 4ed0                   jmp %a0@
0072: 0000 0000              orib #0,%d0

; ===== entry JT[150] A5+1234 =====
0076: 4e56 fffa              linkw %fp,#-6
007a: 302e 000c              movew %fp@(12),%d0
007e: ea48                   lsrw #5,%d0
0080: 0240 0007              andiw #7,%d0
0084: 206e 0008              moveal %fp@(8),%a0
0088: 1d70 00ea ffff         moveb %a0@(ffffffffffffffea,%d0:w),%fp@(-1)
008e: 302e 000c              movew %fp@(12),%d0
0092: 0240 001f              andiw #31,%d0
0096: 3d40 fffc              movew %d0,%fp@(-4)
009a: 2f07                   movel %d7,%sp@-
009c: 7000                   moveq #0,%d0
009e: 3e2e fffc              movew %fp@(-4),%d7
00a2: 9e40                   subw %d0,%d7
00a4: 6d00 0214              bltw 0x2ba
00a8: 3d40 fffa              movew %d0,%fp@(-6)
00ac: 102e ffff              moveb %fp@(-1),%d0
00b0: 4880                   extw %d0
00b2: e548                   lslw #2,%d0
00b4: 206e 0008              moveal %fp@(8),%a0
00b8: 3228 fffe              movew %a0@(-2),%d1
00bc: 41ed af0a              lea %a5@(-20726),%a0
00c0: d270 0000              addw %a0@(0,%d0:w),%d1
00c4: 0241 001f              andiw #31,%d1
00c8: 226e 0008              moveal %fp@(8),%a1
00cc: 3341 fffe              movew %d1,%a1@(-2)
00d0: 102e ffff              moveb %fp@(-1),%d0
00d4: 4880                   extw %d0
00d6: e548                   lslw #2,%d0
00d8: 206e 0008              moveal %fp@(8),%a0
00dc: 3228 fffc              movew %a0@(-4),%d1
00e0: 41ed af08              lea %a5@(-20728),%a0
00e4: d270 0000              addw %a0@(0,%d0:w),%d1
00e8: 0241 001f              andiw #31,%d1
00ec: 226e 0008              moveal %fp@(8),%a1
00f0: 3341 fffc              movew %d1,%a1@(-4)
00f4: 206e 0008              moveal %fp@(8),%a0
00f8: 3028 fff2              movew %a0@(-14),%d0
00fc: 0c40 0001              cmpiw #1,%d0
0100: 6600 0050              bnew 0x152
0104: 206e 0008              moveal %fp@(8),%a0
0108: 3028 fffe              movew %a0@(-2),%d0
010c: eb48                   lslw #5,%d0
010e: 206e 0008              moveal %fp@(8),%a0
0112: 3228 fffc              movew %a0@(-4),%d1
0116: d041                   addw %d1,%d0
0118: 43ed fa32              lea %a5@(-1486),%a1
011c: 13bc 0039 0000         moveb #57,%a1@(0,%d0:w)
0122: 206e 0008              moveal %fp@(8),%a0
0126: 3028 fffe              movew %a0@(-2),%d0
012a: e348                   lslw #1,%d0
012c: 41ed ae10              lea %a5@(-20976),%a0
0130: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0134: 206e 0008              moveal %fp@(8),%a0
0138: 3028 fffc              movew %a0@(-4),%d0
013c: e348                   lslw #1,%d0
013e: 41ed ae10              lea %a5@(-20976),%a0
0142: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0146: 3f3c 00fb              movew #251,%sp@-
014a: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
014e: 6000 0162              braw 0x2b2
0152: 0c40 0002              cmpiw #2,%d0
0156: 6600 0050              bnew 0x1a8
015a: 206e 0008              moveal %fp@(8),%a0
015e: 3028 fffe              movew %a0@(-2),%d0
0162: eb48                   lslw #5,%d0
0164: 206e 0008              moveal %fp@(8),%a0
0168: 3228 fffc              movew %a0@(-4),%d1
016c: d041                   addw %d1,%d0
016e: 43ed fa32              lea %a5@(-1486),%a1
0172: 13bc 000c 0000         moveb #12,%a1@(0,%d0:w)
0178: 206e 0008              moveal %fp@(8),%a0
017c: 3028 fffe              movew %a0@(-2),%d0
0180: e348                   lslw #1,%d0
0182: 41ed ae10              lea %a5@(-20976),%a0
0186: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
018a: 206e 0008              moveal %fp@(8),%a0
018e: 3028 fffc              movew %a0@(-4),%d0
0192: e348                   lslw #1,%d0
0194: 41ed ae10              lea %a5@(-20976),%a0
0198: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
019c: 3f3c 00fa              movew #250,%sp@-
01a0: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
01a4: 6000 010c              braw 0x2b2
01a8: 0c40 0004              cmpiw #4,%d0
01ac: 6600 0050              bnew 0x1fe
01b0: 206e 0008              moveal %fp@(8),%a0
01b4: 3028 fffe              movew %a0@(-2),%d0
01b8: eb48                   lslw #5,%d0
01ba: 206e 0008              moveal %fp@(8),%a0
01be: 3228 fffc              movew %a0@(-4),%d1
01c2: d041                   addw %d1,%d0
01c4: 43ed fa32              lea %a5@(-1486),%a1
01c8: 13bc 0010 0000         moveb #16,%a1@(0,%d0:w)
01ce: 206e 0008              moveal %fp@(8),%a0
01d2: 3028 fffe              movew %a0@(-2),%d0
01d6: e348                   lslw #1,%d0
01d8: 41ed ae10              lea %a5@(-20976),%a0
01dc: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
01e0: 206e 0008              moveal %fp@(8),%a0
01e4: 3028 fffc              movew %a0@(-4),%d0
01e8: e348                   lslw #1,%d0
01ea: 41ed ae10              lea %a5@(-20976),%a0
01ee: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
01f2: 3f3c 00fa              movew #250,%sp@-
01f6: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
01fa: 6000 00b6              braw 0x2b2
01fe: 0c40 0005              cmpiw #5,%d0
0202: 6700 000a              beqw 0x20e
0206: 0c40 0006              cmpiw #6,%d0
020a: 6600 0050              bnew 0x25c
020e: 206e 0008              moveal %fp@(8),%a0
0212: 3028 fffe              movew %a0@(-2),%d0
0216: eb48                   lslw #5,%d0
0218: 206e 0008              moveal %fp@(8),%a0
021c: 3228 fffc              movew %a0@(-4),%d1
0220: d041                   addw %d1,%d0
0222: 43ed fa32              lea %a5@(-1486),%a1
0226: 13bc 0029 0000         moveb #41,%a1@(0,%d0:w)
022c: 206e 0008              moveal %fp@(8),%a0
0230: 3028 fffe              movew %a0@(-2),%d0
0234: e348                   lslw #1,%d0
0236: 41ed ae10              lea %a5@(-20976),%a0
023a: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
023e: 206e 0008              moveal %fp@(8),%a0
0242: 3028 fffc              movew %a0@(-4),%d0
0246: e348                   lslw #1,%d0
0248: 41ed ae10              lea %a5@(-20976),%a0
024c: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0250: 3f3c 00fd              movew #253,%sp@-
0254: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
0258: 6000 0058              braw 0x2b2
025c: 0c40 0007              cmpiw #7,%d0
0260: 6600 0050              bnew 0x2b2
0264: 206e 0008              moveal %fp@(8),%a0
0268: 3028 fffe              movew %a0@(-2),%d0
026c: eb48                   lslw #5,%d0
026e: 206e 0008              moveal %fp@(8),%a0
0272: 3228 fffc              movew %a0@(-4),%d1
0276: d041                   addw %d1,%d0
0278: 43ed fa32              lea %a5@(-1486),%a1
027c: 13bc 0016 0000         moveb #22,%a1@(0,%d0:w)
0282: 206e 0008              moveal %fp@(8),%a0
0286: 3028 fffe              movew %a0@(-2),%d0
028a: e348                   lslw #1,%d0
028c: 41ed ae10              lea %a5@(-20976),%a0
0290: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0294: 206e 0008              moveal %fp@(8),%a0
0298: 3028 fffc              movew %a0@(-4),%d0
029c: e348                   lslw #1,%d0
029e: 41ed ae10              lea %a5@(-20976),%a0
02a2: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
02a6: 3f3c 00fd              movew #253,%sp@-
02aa: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
02ae: 6000 0002              braw 0x2b2
02b2: 526e fffa              addqw #1,%fp@(-6)
02b6: 51cf fdf4              dbf %d7,0xac
02ba: 2e1f                   movel %sp@+,%d7
02bc: 206e 0008              moveal %fp@(8),%a0
02c0: 3028 ffe8              movew %a0@(-24),%d0
02c4: 5240                   addqw #1,%d0
02c6: 226e 0008              moveal %fp@(8),%a1
02ca: 3340 ffe8              movew %d0,%a1@(-24)
02ce: 4e5e                   unlk %fp
02d0: 205f                   moveal %sp@+,%a0
02d2: 5c8f                   addql #6,%sp
02d4: 4ed0                   jmp %a0@
02d6: 0000 0000              orib #0,%d0

; ===== entry JT[151] A5+1242 =====
02da: 4e56 0000              linkw %fp,#0
02de: 302e 000e              movew %fp@(14),%d0
02e2: 0240 001f              andiw #31,%d0
02e6: 226e 0008              moveal %fp@(8),%a1
02ea: 3340 fffe              movew %d0,%a1@(-2)
02ee: 302e 000c              movew %fp@(12),%d0
02f2: 0240 001f              andiw #31,%d0
02f6: 226e 0008              moveal %fp@(8),%a1
02fa: 3340 fffc              movew %d0,%a1@(-4)
02fe: 302e 000e              movew %fp@(14),%d0
0302: ea48                   lsrw #5,%d0
0304: 226e 0008              moveal %fp@(8),%a1
0308: 3340 fff2              movew %d0,%a1@(-14)
030c: 206e 0008              moveal %fp@(8),%a0
0310: 3028 fff2              movew %a0@(-14),%d0
0314: 0c40 0001              cmpiw #1,%d0
0318: 6600 0050              bnew 0x36a
031c: 206e 0008              moveal %fp@(8),%a0
0320: 3028 fffe              movew %a0@(-2),%d0
0324: eb48                   lslw #5,%d0
0326: 206e 0008              moveal %fp@(8),%a0
032a: 3228 fffc              movew %a0@(-4),%d1
032e: d041                   addw %d1,%d0
0330: 43ed fa32              lea %a5@(-1486),%a1
0334: 13bc 0039 0000         moveb #57,%a1@(0,%d0:w)
033a: 206e 0008              moveal %fp@(8),%a0
033e: 3028 fffe              movew %a0@(-2),%d0
0342: e348                   lslw #1,%d0
0344: 41ed ae10              lea %a5@(-20976),%a0
0348: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
034c: 206e 0008              moveal %fp@(8),%a0
0350: 3028 fffc              movew %a0@(-4),%d0
0354: e348                   lslw #1,%d0
0356: 41ed ae10              lea %a5@(-20976),%a0
035a: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
035e: 3f3c 00fb              movew #251,%sp@-
0362: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
0366: 6000 0162              braw 0x4ca
036a: 0c40 0002              cmpiw #2,%d0
036e: 6600 0050              bnew 0x3c0
0372: 206e 0008              moveal %fp@(8),%a0
0376: 3028 fffe              movew %a0@(-2),%d0
037a: eb48                   lslw #5,%d0
037c: 206e 0008              moveal %fp@(8),%a0
0380: 3228 fffc              movew %a0@(-4),%d1
0384: d041                   addw %d1,%d0
0386: 43ed fa32              lea %a5@(-1486),%a1
038a: 13bc 000c 0000         moveb #12,%a1@(0,%d0:w)
0390: 206e 0008              moveal %fp@(8),%a0
0394: 3028 fffe              movew %a0@(-2),%d0
0398: e348                   lslw #1,%d0
039a: 41ed ae10              lea %a5@(-20976),%a0
039e: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
03a2: 206e 0008              moveal %fp@(8),%a0
03a6: 3028 fffc              movew %a0@(-4),%d0
03aa: e348                   lslw #1,%d0
03ac: 41ed ae10              lea %a5@(-20976),%a0
03b0: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
03b4: 3f3c 00fa              movew #250,%sp@-
03b8: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
03bc: 6000 010c              braw 0x4ca
03c0: 0c40 0004              cmpiw #4,%d0
03c4: 6600 0050              bnew 0x416
03c8: 206e 0008              moveal %fp@(8),%a0
03cc: 3028 fffe              movew %a0@(-2),%d0
03d0: eb48                   lslw #5,%d0
03d2: 206e 0008              moveal %fp@(8),%a0
03d6: 3228 fffc              movew %a0@(-4),%d1
03da: d041                   addw %d1,%d0
03dc: 43ed fa32              lea %a5@(-1486),%a1
03e0: 13bc 0010 0000         moveb #16,%a1@(0,%d0:w)
03e6: 206e 0008              moveal %fp@(8),%a0
03ea: 3028 fffe              movew %a0@(-2),%d0
03ee: e348                   lslw #1,%d0
03f0: 41ed ae10              lea %a5@(-20976),%a0
03f4: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
03f8: 206e 0008              moveal %fp@(8),%a0
03fc: 3028 fffc              movew %a0@(-4),%d0
0400: e348                   lslw #1,%d0
0402: 41ed ae10              lea %a5@(-20976),%a0
0406: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
040a: 3f3c 00fa              movew #250,%sp@-
040e: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
0412: 6000 00b6              braw 0x4ca
0416: 0c40 0005              cmpiw #5,%d0
041a: 6700 000a              beqw 0x426
041e: 0c40 0006              cmpiw #6,%d0
0422: 6600 0050              bnew 0x474
0426: 206e 0008              moveal %fp@(8),%a0
042a: 3028 fffe              movew %a0@(-2),%d0
042e: eb48                   lslw #5,%d0
0430: 206e 0008              moveal %fp@(8),%a0
0434: 3228 fffc              movew %a0@(-4),%d1
0438: d041                   addw %d1,%d0
043a: 43ed fa32              lea %a5@(-1486),%a1
043e: 13bc 0029 0000         moveb #41,%a1@(0,%d0:w)
0444: 206e 0008              moveal %fp@(8),%a0
0448: 3028 fffe              movew %a0@(-2),%d0
044c: e348                   lslw #1,%d0
044e: 41ed ae10              lea %a5@(-20976),%a0
0452: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0456: 206e 0008              moveal %fp@(8),%a0
045a: 3028 fffc              movew %a0@(-4),%d0
045e: e348                   lslw #1,%d0
0460: 41ed ae10              lea %a5@(-20976),%a0
0464: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0468: 3f3c 00fd              movew #253,%sp@-
046c: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
0470: 6000 0058              braw 0x4ca
0474: 0c40 0007              cmpiw #7,%d0
0478: 6600 0050              bnew 0x4ca
047c: 206e 0008              moveal %fp@(8),%a0
0480: 3028 fffe              movew %a0@(-2),%d0
0484: eb48                   lslw #5,%d0
0486: 206e 0008              moveal %fp@(8),%a0
048a: 3228 fffc              movew %a0@(-4),%d1
048e: d041                   addw %d1,%d0
0490: 43ed fa32              lea %a5@(-1486),%a1
0494: 13bc 0016 0000         moveb #22,%a1@(0,%d0:w)
049a: 206e 0008              moveal %fp@(8),%a0
049e: 3028 fffe              movew %a0@(-2),%d0
04a2: e348                   lslw #1,%d0
04a4: 41ed ae10              lea %a5@(-20976),%a0
04a8: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
04ac: 206e 0008              moveal %fp@(8),%a0
04b0: 3028 fffc              movew %a0@(-4),%d0
04b4: e348                   lslw #1,%d0
04b6: 41ed ae10              lea %a5@(-20976),%a0
04ba: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
04be: 3f3c 00fd              movew #253,%sp@-
04c2: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
04c6: 6000 0002              braw 0x4ca
04ca: 206e 0008              moveal %fp@(8),%a0
04ce: 3028 ffe8              movew %a0@(-24),%d0
04d2: 5440                   addqw #2,%d0
04d4: 226e 0008              moveal %fp@(8),%a1
04d8: 3340 ffe8              movew %d0,%a1@(-24)
04dc: 4e5e                   unlk %fp
04de: 205f                   moveal %sp@+,%a0
04e0: 508f                   addql #8,%sp
04e2: 4ed0                   jmp %a0@
04e4: 0000 0000              orib #0,%d0

; ===== entry JT[149] A5+1226 =====
04e8: 4e56 fee8              linkw %fp,#-280
04ec: 486e ffea              pea %fp@(-22)
04f0: 487a 0254              pea %pc@(0x746)
04f4: 486e fee8              pea %fp@(-280)
04f8: 4ead 010a              jsr %a5@(266)   ; JT[29] -> CODE1:00ee
04fc: 487a 024c              pea %pc@(0x74a)
0500: 486e fee8              pea %fp@(-280)
0504: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
0508: 487a 0244              pea %pc@(0x74e)
050c: 486e fee8              pea %fp@(-280)
0510: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
0514: 487a 023c              pea %pc@(0x752)
0518: 486e fee8              pea %fp@(-280)
051c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
0520: 487a 0234              pea %pc@(0x756)
0524: 486e fee8              pea %fp@(-280)
0528: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
052c: 487a 022c              pea %pc@(0x75a)
0530: 486e fee8              pea %fp@(-280)
0534: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
0538: 487a 0224              pea %pc@(0x75e)
053c: 486e fee8              pea %fp@(-280)
0540: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
0544: 487a 021c              pea %pc@(0x762)
0548: 486e fee8              pea %fp@(-280)
054c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
0550: 486e fee8              pea %fp@(-280)
0554: a866                   TRAP _StuffHex
0556: 302e 000c              movew %fp@(12),%d0
055a: 5840                   addqw #4,%d0
055c: 3d40 000c              movew %d0,%fp@(12)
0560: 3d7c 0004 ffe8         movew #4,%fp@(-24)
0566: 558f                   subql #2,%sp
0568: 2f2e 0008              movel %fp@(8),%sp@-
056c: 302e ffe8              movew %fp@(-24),%d0
0570: 5240                   addqw #1,%d0
0572: 3f00                   movew %d0,%sp@-
0574: 4ead 04c2              jsr %a5@(1218)   ; JT[148] -> CODE8:0014
0578: 3d5f fffa              movew %sp@+,%fp@(-6)
057c: 558f                   subql #2,%sp
057e: 2f2e 0008              movel %fp@(8),%sp@-
0582: 302e ffe8              movew %fp@(-24),%d0
0586: 5440                   addqw #2,%d0
0588: 3f00                   movew %d0,%sp@-
058a: 4ead 04c2              jsr %a5@(1218)   ; JT[148] -> CODE8:0014
058e: 3d5f fff8              movew %sp@+,%fp@(-8)
0592: 558f                   subql #2,%sp
0594: 2f2e 0008              movel %fp@(8),%sp@-
0598: 302e ffe8              movew %fp@(-24),%d0
059c: 5640                   addqw #3,%d0
059e: 3f00                   movew %d0,%sp@-
05a0: 4ead 04c2              jsr %a5@(1218)   ; JT[148] -> CODE8:0014
05a4: 3d5f fff6              movew %sp@+,%fp@(-10)
05a8: 558f                   subql #2,%sp
05aa: 2f2e 0008              movel %fp@(8),%sp@-
05ae: 302e ffe8              movew %fp@(-24),%d0
05b2: 5840                   addqw #4,%d0
05b4: 3f00                   movew %d0,%sp@-
05b6: 4ead 04c2              jsr %a5@(1218)   ; JT[148] -> CODE8:0014
05ba: 3d5f fff4              movew %sp@+,%fp@(-12)
05be: 302e 000c              movew %fp@(12),%d0
05c2: 906e ffe8              subw %fp@(-24),%d0
05c6: 0c40 0000              cmpiw #0,%d0
05ca: 6600 0006              bnew 0x5d2
05ce: 6000 0162              braw 0x732
05d2: 0c40 0001              cmpiw #1,%d0
05d6: 6600 0010              bnew 0x5e8
05da: 3f2e fffa              movew %fp@(-6),%sp@-
05de: 2f0e                   movel %fp,%sp@-
05e0: 4ead 04d2              jsr %a5@(1234)   ; JT[150] -> CODE8:0076
05e4: 6000 014c              braw 0x732
05e8: 0c40 0002              cmpiw #2,%d0
05ec: 6600 0038              bnew 0x626
05f0: 302e fffa              movew %fp@(-6),%d0
05f4: 0240 00e0              andiw #224,%d0
05f8: 322e fff8              movew %fp@(-8),%d1
05fc: 0241 00e0              andiw #224,%d1
0600: b041                   cmpw %d1,%d0
0602: 6600 0014              bnew 0x618
0606: 3f2e fffa              movew %fp@(-6),%sp@-
060a: 3f2e fff8              movew %fp@(-8),%sp@-
060e: 2f0e                   movel %fp,%sp@-
0610: 4ead 04da              jsr %a5@(1242)   ; JT[151] -> CODE8:02da
0614: 6000 000c              braw 0x622
0618: 3f2e fffa              movew %fp@(-6),%sp@-
061c: 2f0e                   movel %fp,%sp@-
061e: 4ead 04d2              jsr %a5@(1234)   ; JT[150] -> CODE8:0076
0622: 6000 010e              braw 0x732
0626: 0c40 0003              cmpiw #3,%d0
062a: 6600 005c              bnew 0x688
062e: 302e fffa              movew %fp@(-6),%d0
0632: 0240 00e0              andiw #224,%d0
0636: 322e fff8              movew %fp@(-8),%d1
063a: 0241 00e0              andiw #224,%d1
063e: b041                   cmpw %d1,%d0
0640: 6700 0010              beqw 0x652
0644: 3f2e fffa              movew %fp@(-6),%sp@-
0648: 2f0e                   movel %fp,%sp@-
064a: 4ead 04d2              jsr %a5@(1234)   ; JT[150] -> CODE8:0076
064e: 6000 0034              braw 0x684
0652: 302e fffa              movew %fp@(-6),%d0
0656: 0240 00e0              andiw #224,%d0
065a: 322e fff6              movew %fp@(-10),%d1
065e: 0241 00e0              andiw #224,%d1
0662: b041                   cmpw %d1,%d0
0664: 6600 0010              bnew 0x676
0668: 3f2e fffa              movew %fp@(-6),%sp@-
066c: 2f0e                   movel %fp,%sp@-
066e: 4ead 04d2              jsr %a5@(1234)   ; JT[150] -> CODE8:0076
0672: 6000 0010              braw 0x684
0676: 3f2e fffa              movew %fp@(-6),%sp@-
067a: 3f2e fff8              movew %fp@(-8),%sp@-
067e: 2f0e                   movel %fp,%sp@-
0680: 4ead 04da              jsr %a5@(1242)   ; JT[151] -> CODE8:02da
0684: 6000 00ac              braw 0x732
0688: 302e fffa              movew %fp@(-6),%d0
068c: 0240 00e0              andiw #224,%d0
0690: 322e fff8              movew %fp@(-8),%d1
0694: 0241 00e0              andiw #224,%d1
0698: b041                   cmpw %d1,%d0
069a: 57c0                   seq %d0
069c: 4400                   negb %d0
069e: 322e fffa              movew %fp@(-6),%d1
06a2: 0241 00e0              andiw #224,%d1
06a6: 342e fff6              movew %fp@(-10),%d2
06aa: 0242 00e0              andiw #224,%d2
06ae: b242                   cmpw %d2,%d1
06b0: 57c1                   seq %d1
06b2: 4401                   negb %d1
06b4: c001                   andb %d1,%d0
06b6: 322e fffa              movew %fp@(-6),%d1
06ba: 0241 00e0              andiw #224,%d1
06be: 342e fff4              movew %fp@(-12),%d2
06c2: 0242 00e0              andiw #224,%d2
06c6: b242                   cmpw %d2,%d1
06c8: 57c1                   seq %d1
06ca: 4401                   negb %d1
06cc: c001                   andb %d1,%d0
06ce: 6700 0014              beqw 0x6e4
06d2: 3f2e fffa              movew %fp@(-6),%sp@-
06d6: 3f2e fff8              movew %fp@(-8),%sp@-
06da: 2f0e                   movel %fp,%sp@-
06dc: 4ead 04da              jsr %a5@(1242)   ; JT[151] -> CODE8:02da
06e0: 6000 0050              braw 0x732
06e4: 302e fffa              movew %fp@(-6),%d0
06e8: 0240 00e0              andiw #224,%d0
06ec: 322e fff8              movew %fp@(-8),%d1
06f0: 0241 00e0              andiw #224,%d1
06f4: b041                   cmpw %d1,%d0
06f6: 57c0                   seq %d0
06f8: 4400                   negb %d0
06fa: 322e fffa              movew %fp@(-6),%d1
06fe: 0241 00e0              andiw #224,%d1
0702: 342e fff6              movew %fp@(-10),%d2
0706: 0242 00e0              andiw #224,%d2
070a: b242                   cmpw %d2,%d1
070c: 56c1                   sne %d1
070e: 4401                   negb %d1
0710: c001                   andb %d1,%d0
0712: 6700 0014              beqw 0x728
0716: 3f2e fffa              movew %fp@(-6),%sp@-
071a: 3f2e fff8              movew %fp@(-8),%sp@-
071e: 2f0e                   movel %fp,%sp@-
0720: 4ead 04da              jsr %a5@(1242)   ; JT[151] -> CODE8:02da
0724: 6000 000c              braw 0x732
0728: 3f2e fffa              movew %fp@(-6),%sp@-
072c: 2f0e                   movel %fp,%sp@-
072e: 4ead 04d2              jsr %a5@(1234)   ; JT[150] -> CODE8:0076
0732: 302e ffe8              movew %fp@(-24),%d0
0736: b06e 000c              cmpw %fp@(12),%d0
073a: 6d00 fe2a              bltw 0x566
073e: 4e5e                   unlk %fp
0740: 205f                   moveal %sp@+,%a0
0742: 5c8f                   addql #6,%sp
0744: 4ed0                   jmp %a0@
0746: 0230 3100 0230         andib #0,%a0@(30,%d0:w:2)
074c: 3900                   movew %d0,%a4@-
074e: 0230 3800 0230         andib #0,%a0@(30,%d0:w:2)
0754: 4300                   .short 0x4300
0756: 0230 3400 0230         andib #0,%a0@(30,%d0:w:2)
075c: 3600                   movew %d0,%d3
075e: 0230 3200 0230         andib #0,%a0@(30,%d0:w:2)
0764: 3300                   movew %d0,%a1@-
0766: 0000 0000              orib #0,%d0

; ===== entry JT[153] A5+1258 =====
076a: 4e56 fffe              linkw %fp,#-2
076e: 206e 0008              moveal %fp@(8),%a0
0772: 3028 fffc              movew %a0@(-4),%d0
0776: eb48                   lslw #5,%d0
0778: 206e 0008              moveal %fp@(8),%a0
077c: d068 fffe              addw %a0@(-2),%d0
0780: 322e 000c              movew %fp@(12),%d1
0784: 0241 007f              andiw #127,%d1
0788: d041                   addw %d1,%d0
078a: 5240                   addqw #1,%d0
078c: 3d40 fffe              movew %d0,%fp@(-2)
0790: 302e fffe              movew %fp@(-2),%d0
0794: 0240 001f              andiw #31,%d0
0798: 226e 0008              moveal %fp@(8),%a1
079c: 3340 fffe              movew %d0,%a1@(-2)
07a0: 302e fffe              movew %fp@(-2),%d0
07a4: ea48                   lsrw #5,%d0
07a6: 0240 001f              andiw #31,%d0
07aa: 226e 0008              moveal %fp@(8),%a1
07ae: 3340 fffc              movew %d0,%a1@(-4)
07b2: 206e 0008              moveal %fp@(8),%a0
07b6: 3028 ffec              movew %a0@(-20),%d0
07ba: 5240                   addqw #1,%d0
07bc: 226e 0008              moveal %fp@(8),%a1
07c0: 3340 ffec              movew %d0,%a1@(-20)
07c4: 4e5e                   unlk %fp
07c6: 205f                   moveal %sp@+,%a0
07c8: 5c8f                   addql #6,%sp
07ca: 4ed0                   jmp %a0@
07cc: 0000 0000              orib #0,%d0

; ===== entry JT[154] A5+1266 =====
07d0: 4e56 0000              linkw %fp,#0
07d4: 206e 0008              moveal %fp@(8),%a0
07d8: 3028 fffe              movew %a0@(-2),%d0
07dc: eb48                   lslw #5,%d0
07de: 206e 0008              moveal %fp@(8),%a0
07e2: 3228 fffc              movew %a0@(-4),%d1
07e6: d041                   addw %d1,%d0
07e8: 41ed fa32              lea %a5@(-1486),%a0
07ec: 4230 0000              clrb %a0@(0,%d0:w)
07f0: 302e 000c              movew %fp@(12),%d0
07f4: 0c40 0013              cmpiw #19,%d0
07f8: 6600 0032              bnew 0x82c
07fc: 206e 0008              moveal %fp@(8),%a0
0800: 3028 fffe              movew %a0@(-2),%d0
0804: e348                   lslw #1,%d0
0806: 41ed ae10              lea %a5@(-20976),%a0
080a: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
080e: 206e 0008              moveal %fp@(8),%a0
0812: 3028 fffc              movew %a0@(-4),%d0
0816: e348                   lslw #1,%d0
0818: 41ed ae10              lea %a5@(-20976),%a0
081c: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0820: 3f3c 0001              movew #1,%sp@-
0824: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
0828: 6000 05fe              braw 0xe28
082c: 0c40 0014              cmpiw #20,%d0
0830: 6600 0032              bnew 0x864
0834: 206e 0008              moveal %fp@(8),%a0
0838: 3028 fffe              movew %a0@(-2),%d0
083c: e348                   lslw #1,%d0
083e: 41ed ae10              lea %a5@(-20976),%a0
0842: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0846: 206e 0008              moveal %fp@(8),%a0
084a: 3028 fffc              movew %a0@(-4),%d0
084e: e348                   lslw #1,%d0
0850: 41ed ae10              lea %a5@(-20976),%a0
0854: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0858: 3f3c 0008              movew #8,%sp@-
085c: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
0860: 6000 05c6              braw 0xe28
0864: 0c40 0015              cmpiw #21,%d0
0868: 6600 0032              bnew 0x89c
086c: 206e 0008              moveal %fp@(8),%a0
0870: 3028 fffe              movew %a0@(-2),%d0
0874: e348                   lslw #1,%d0
0876: 41ed ae10              lea %a5@(-20976),%a0
087a: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
087e: 206e 0008              moveal %fp@(8),%a0
0882: 3028 fffc              movew %a0@(-4),%d0
0886: e348                   lslw #1,%d0
0888: 41ed ae10              lea %a5@(-20976),%a0
088c: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0890: 3f3c 0004              movew #4,%sp@-
0894: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
0898: 6000 058e              braw 0xe28
089c: 0c40 0016              cmpiw #22,%d0
08a0: 6600 0032              bnew 0x8d4
08a4: 206e 0008              moveal %fp@(8),%a0
08a8: 3028 fffe              movew %a0@(-2),%d0
08ac: e348                   lslw #1,%d0
08ae: 41ed ae10              lea %a5@(-20976),%a0
08b2: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
08b6: 206e 0008              moveal %fp@(8),%a0
08ba: 3028 fffc              movew %a0@(-4),%d0
08be: e348                   lslw #1,%d0
08c0: 41ed ae10              lea %a5@(-20976),%a0
08c4: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
08c8: 3f3c 000a              movew #10,%sp@-
08cc: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
08d0: 6000 0556              braw 0xe28
08d4: 0c40 0017              cmpiw #23,%d0
08d8: 6600 0032              bnew 0x90c
08dc: 206e 0008              moveal %fp@(8),%a0
08e0: 3028 fffe              movew %a0@(-2),%d0
08e4: e348                   lslw #1,%d0
08e6: 41ed ae10              lea %a5@(-20976),%a0
08ea: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
08ee: 206e 0008              moveal %fp@(8),%a0
08f2: 3028 fffc              movew %a0@(-4),%d0
08f6: e348                   lslw #1,%d0
08f8: 41ed ae10              lea %a5@(-20976),%a0
08fc: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0900: 3f3c 000a              movew #10,%sp@-
0904: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
0908: 6000 051e              braw 0xe28
090c: 0c40 0018              cmpiw #24,%d0
0910: 6600 0032              bnew 0x944
0914: 206e 0008              moveal %fp@(8),%a0
0918: 3028 fffe              movew %a0@(-2),%d0
091c: e348                   lslw #1,%d0
091e: 41ed ae10              lea %a5@(-20976),%a0
0922: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0926: 206e 0008              moveal %fp@(8),%a0
092a: 3028 fffc              movew %a0@(-4),%d0
092e: e348                   lslw #1,%d0
0930: 41ed ae10              lea %a5@(-20976),%a0
0934: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0938: 3f3c 0006              movew #6,%sp@-
093c: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
0940: 6000 04e6              braw 0xe28
0944: 0c40 001f              cmpiw #31,%d0
0948: 6600 0032              bnew 0x97c
094c: 206e 0008              moveal %fp@(8),%a0
0950: 3028 fffe              movew %a0@(-2),%d0
0954: e348                   lslw #1,%d0
0956: 41ed ae10              lea %a5@(-20976),%a0
095a: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
095e: 206e 0008              moveal %fp@(8),%a0
0962: 3028 fffc              movew %a0@(-4),%d0
0966: e348                   lslw #1,%d0
0968: 41ed ae10              lea %a5@(-20976),%a0
096c: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0970: 3f3c 0007              movew #7,%sp@-
0974: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
0978: 6000 04ae              braw 0xe28
097c: 0c40 0020              cmpiw #32,%d0
0980: 6d00 0044              bltw 0x9c6
0984: 0c40 0022              cmpiw #34,%d0
0988: 6e00 003c              bgtw 0x9c6
098c: 206e 0008              moveal %fp@(8),%a0
0990: 3028 fffe              movew %a0@(-2),%d0
0994: e348                   lslw #1,%d0
0996: 41ed ae10              lea %a5@(-20976),%a0
099a: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
099e: 206e 0008              moveal %fp@(8),%a0
09a2: 3028 fffc              movew %a0@(-4),%d0
09a6: e348                   lslw #1,%d0
09a8: 41ed ae10              lea %a5@(-20976),%a0
09ac: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
09b0: 302e 000c              movew %fp@(12),%d0
09b4: 0440 0020              subiw #32,%d0
09b8: 0640 0011              addiw #17,%d0
09bc: 3f00                   movew %d0,%sp@-
09be: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
09c2: 6000 0464              braw 0xe28
09c6: 0c40 0023              cmpiw #35,%d0
09ca: 6d00 0044              bltw 0xa10
09ce: 0c40 0025              cmpiw #37,%d0
09d2: 6e00 003c              bgtw 0xa10
09d6: 206e 0008              moveal %fp@(8),%a0
09da: 3028 fffe              movew %a0@(-2),%d0
09de: e348                   lslw #1,%d0
09e0: 41ed ae10              lea %a5@(-20976),%a0
09e4: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
09e8: 206e 0008              moveal %fp@(8),%a0
09ec: 3028 fffc              movew %a0@(-4),%d0
09f0: e348                   lslw #1,%d0
09f2: 41ed ae10              lea %a5@(-20976),%a0
09f6: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
09fa: 302e 000c              movew %fp@(12),%d0
09fe: 0440 0023              subiw #35,%d0
0a02: 0640 0014              addiw #20,%d0
0a06: 3f00                   movew %d0,%sp@-
0a08: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
0a0c: 6000 041a              braw 0xe28
0a10: 0c40 0026              cmpiw #38,%d0
0a14: 6d00 0044              bltw 0xa5a
0a18: 0c40 0028              cmpiw #40,%d0
0a1c: 6e00 003c              bgtw 0xa5a
0a20: 206e 0008              moveal %fp@(8),%a0
0a24: 3028 fffe              movew %a0@(-2),%d0
0a28: e348                   lslw #1,%d0
0a2a: 41ed ae10              lea %a5@(-20976),%a0
0a2e: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0a32: 206e 0008              moveal %fp@(8),%a0
0a36: 3028 fffc              movew %a0@(-4),%d0
0a3a: e348                   lslw #1,%d0
0a3c: 41ed ae10              lea %a5@(-20976),%a0
0a40: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0a44: 302e 000c              movew %fp@(12),%d0
0a48: 0440 0026              subiw #38,%d0
0a4c: 0640 001d              addiw #29,%d0
0a50: 3f00                   movew %d0,%sp@-
0a52: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
0a56: 6000 03d0              braw 0xe28
0a5a: 0c40 0029              cmpiw #41,%d0
0a5e: 6d00 0044              bltw 0xaa4
0a62: 0c40 002b              cmpiw #43,%d0
0a66: 6e00 003c              bgtw 0xaa4
0a6a: 206e 0008              moveal %fp@(8),%a0
0a6e: 3028 fffe              movew %a0@(-2),%d0
0a72: e348                   lslw #1,%d0
0a74: 41ed ae10              lea %a5@(-20976),%a0
0a78: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0a7c: 206e 0008              moveal %fp@(8),%a0
0a80: 3028 fffc              movew %a0@(-4),%d0
0a84: e348                   lslw #1,%d0
0a86: 41ed ae10              lea %a5@(-20976),%a0
0a8a: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0a8e: 302e 000c              movew %fp@(12),%d0
0a92: 0440 0029              subiw #41,%d0
0a96: 0640 001a              addiw #26,%d0
0a9a: 3f00                   movew %d0,%sp@-
0a9c: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
0aa0: 6000 0386              braw 0xe28
0aa4: 0c40 002c              cmpiw #44,%d0
0aa8: 6d00 0044              bltw 0xaee
0aac: 0c40 002e              cmpiw #46,%d0
0ab0: 6e00 003c              bgtw 0xaee
0ab4: 206e 0008              moveal %fp@(8),%a0
0ab8: 3028 fffe              movew %a0@(-2),%d0
0abc: e348                   lslw #1,%d0
0abe: 41ed ae10              lea %a5@(-20976),%a0
0ac2: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0ac6: 206e 0008              moveal %fp@(8),%a0
0aca: 3028 fffc              movew %a0@(-4),%d0
0ace: e348                   lslw #1,%d0
0ad0: 41ed ae10              lea %a5@(-20976),%a0
0ad4: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0ad8: 302e 000c              movew %fp@(12),%d0
0adc: 0440 002c              subiw #44,%d0
0ae0: 0640 0017              addiw #23,%d0
0ae4: 3f00                   movew %d0,%sp@-
0ae6: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
0aea: 6000 033c              braw 0xe28
0aee: 0c40 002f              cmpiw #47,%d0
0af2: 6600 0050              bnew 0xb44
0af6: 206e 0008              moveal %fp@(8),%a0
0afa: 3028 fffe              movew %a0@(-2),%d0
0afe: eb48                   lslw #5,%d0
0b00: 206e 0008              moveal %fp@(8),%a0
0b04: 3228 fffc              movew %a0@(-4),%d1
0b08: d041                   addw %d1,%d0
0b0a: 43ed fa32              lea %a5@(-1486),%a1
0b0e: 13bc 0008 0000         moveb #8,%a1@(0,%d0:w)
0b14: 206e 0008              moveal %fp@(8),%a0
0b18: 3028 fffe              movew %a0@(-2),%d0
0b1c: e348                   lslw #1,%d0
0b1e: 41ed ae10              lea %a5@(-20976),%a0
0b22: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0b26: 206e 0008              moveal %fp@(8),%a0
0b2a: 3028 fffc              movew %a0@(-4),%d0
0b2e: e348                   lslw #1,%d0
0b30: 41ed ae10              lea %a5@(-20976),%a0
0b34: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0b38: 3f3c 00fb              movew #251,%sp@-
0b3c: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
0b40: 6000 02e6              braw 0xe28
0b44: 0c40 0030              cmpiw #48,%d0
0b48: 6600 0050              bnew 0xb9a
0b4c: 206e 0008              moveal %fp@(8),%a0
0b50: 3028 fffe              movew %a0@(-2),%d0
0b54: eb48                   lslw #5,%d0
0b56: 206e 0008              moveal %fp@(8),%a0
0b5a: 3228 fffc              movew %a0@(-4),%d1
0b5e: d041                   addw %d1,%d0
0b60: 43ed fa32              lea %a5@(-1486),%a1
0b64: 13bc 003c 0000         moveb #60,%a1@(0,%d0:w)
0b6a: 206e 0008              moveal %fp@(8),%a0
0b6e: 3028 fffe              movew %a0@(-2),%d0
0b72: e348                   lslw #1,%d0
0b74: 41ed ae10              lea %a5@(-20976),%a0
0b78: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0b7c: 206e 0008              moveal %fp@(8),%a0
0b80: 3028 fffc              movew %a0@(-4),%d0
0b84: e348                   lslw #1,%d0
0b86: 41ed ae10              lea %a5@(-20976),%a0
0b8a: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0b8e: 3f3c 00fb              movew #251,%sp@-
0b92: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
0b96: 6000 0290              braw 0xe28
0b9a: 0c40 0033              cmpiw #51,%d0
0b9e: 6600 0050              bnew 0xbf0
0ba2: 206e 0008              moveal %fp@(8),%a0
0ba6: 3028 fffe              movew %a0@(-2),%d0
0baa: eb48                   lslw #5,%d0
0bac: 206e 0008              moveal %fp@(8),%a0
0bb0: 3228 fffc              movew %a0@(-4),%d1
0bb4: d041                   addw %d1,%d0
0bb6: 43ed fa32              lea %a5@(-1486),%a1
0bba: 13bc 0028 0000         moveb #40,%a1@(0,%d0:w)
0bc0: 206e 0008              moveal %fp@(8),%a0
0bc4: 3028 fffe              movew %a0@(-2),%d0
0bc8: e348                   lslw #1,%d0
0bca: 41ed ae10              lea %a5@(-20976),%a0
0bce: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0bd2: 206e 0008              moveal %fp@(8),%a0
0bd6: 3028 fffc              movew %a0@(-4),%d0
0bda: e348                   lslw #1,%d0
0bdc: 41ed ae10              lea %a5@(-20976),%a0
0be0: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0be4: 3f3c 00fc              movew #252,%sp@-
0be8: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
0bec: 6000 023a              braw 0xe28
0bf0: 0c40 0036              cmpiw #54,%d0
0bf4: 6d00 0062              bltw 0xc58
0bf8: 0c40 0038              cmpiw #56,%d0
0bfc: 6e00 005a              bgtw 0xc58
0c00: 206e 0008              moveal %fp@(8),%a0
0c04: 3028 fffe              movew %a0@(-2),%d0
0c08: eb48                   lslw #5,%d0
0c0a: 206e 0008              moveal %fp@(8),%a0
0c0e: 3228 fffc              movew %a0@(-4),%d1
0c12: d041                   addw %d1,%d0
0c14: 322e 000c              movew %fp@(12),%d1
0c18: 0641 0039              addiw #57,%d1
0c1c: 0441 0036              subiw #54,%d1
0c20: 43ed fa32              lea %a5@(-1486),%a1
0c24: 1381 0000              moveb %d1,%a1@(0,%d0:w)
0c28: 206e 0008              moveal %fp@(8),%a0
0c2c: 3028 fffe              movew %a0@(-2),%d0
0c30: e348                   lslw #1,%d0
0c32: 41ed ae10              lea %a5@(-20976),%a0
0c36: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0c3a: 206e 0008              moveal %fp@(8),%a0
0c3e: 3028 fffc              movew %a0@(-4),%d0
0c42: e348                   lslw #1,%d0
0c44: 41ed ae10              lea %a5@(-20976),%a0
0c48: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0c4c: 3f3c 00fb              movew #251,%sp@-
0c50: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
0c54: 6000 01d2              braw 0xe28
0c58: 0c40 003f              cmpiw #63,%d0
0c5c: 6600 001c              bnew 0xc7a
0c60: 486d ab0a              pea %a5@(-21750)
0c64: 206e 0008              moveal %fp@(8),%a0
0c68: 3f28 fffe              movew %a0@(-2),%sp@-
0c6c: 206e 0008              moveal %fp@(8),%a0
0c70: 3f28 fffc              movew %a0@(-4),%sp@-
0c74: a880                   TRAP _SetPt
0c76: 6000 01b0              braw 0xe28
0c7a: 0c40 0040              cmpiw #64,%d0
0c7e: 6d00 0044              bltw 0xcc4
0c82: 0c40 0042              cmpiw #66,%d0
0c86: 6e00 003c              bgtw 0xcc4
0c8a: 206e 0008              moveal %fp@(8),%a0
0c8e: 3028 fffe              movew %a0@(-2),%d0
0c92: e348                   lslw #1,%d0
0c94: 41ed ae10              lea %a5@(-20976),%a0
0c98: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0c9c: 206e 0008              moveal %fp@(8),%a0
0ca0: 3028 fffc              movew %a0@(-4),%d0
0ca4: e348                   lslw #1,%d0
0ca6: 41ed ae10              lea %a5@(-20976),%a0
0caa: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0cae: 1f3c 0001              moveb #1,%sp@-
0cb2: 302e 000c              movew %fp@(12),%d0
0cb6: 0440 003f              subiw #63,%d0
0cba: 3f00                   movew %d0,%sp@-
0cbc: 4ead 0472              jsr %a5@(1138)   ; JT[138] -> CODE7:18b2
0cc0: 6000 0166              braw 0xe28
0cc4: 0c40 0048              cmpiw #72,%d0
0cc8: 6d00 0044              bltw 0xd0e
0ccc: 0c40 004a              cmpiw #74,%d0
0cd0: 6e00 003c              bgtw 0xd0e
0cd4: 206e 0008              moveal %fp@(8),%a0
0cd8: 3028 fffe              movew %a0@(-2),%d0
0cdc: e348                   lslw #1,%d0
0cde: 41ed ae10              lea %a5@(-20976),%a0
0ce2: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0ce6: 206e 0008              moveal %fp@(8),%a0
0cea: 3028 fffc              movew %a0@(-4),%d0
0cee: e348                   lslw #1,%d0
0cf0: 41ed ae10              lea %a5@(-20976),%a0
0cf4: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0cf8: 1f3c 0002              moveb #2,%sp@-
0cfc: 302e 000c              movew %fp@(12),%d0
0d00: 0440 0047              subiw #71,%d0
0d04: 3f00                   movew %d0,%sp@-
0d06: 4ead 0472              jsr %a5@(1138)   ; JT[138] -> CODE7:18b2
0d0a: 6000 011c              braw 0xe28
0d0e: 0c40 0050              cmpiw #80,%d0
0d12: 6d00 0044              bltw 0xd58
0d16: 0c40 0052              cmpiw #82,%d0
0d1a: 6e00 003c              bgtw 0xd58
0d1e: 206e 0008              moveal %fp@(8),%a0
0d22: 3028 fffe              movew %a0@(-2),%d0
0d26: e348                   lslw #1,%d0
0d28: 41ed ae10              lea %a5@(-20976),%a0
0d2c: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0d30: 206e 0008              moveal %fp@(8),%a0
0d34: 3028 fffc              movew %a0@(-4),%d0
0d38: e348                   lslw #1,%d0
0d3a: 41ed ae10              lea %a5@(-20976),%a0
0d3e: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0d42: 1f3c 0005              moveb #5,%sp@-
0d46: 302e 000c              movew %fp@(12),%d0
0d4a: 0440 004f              subiw #79,%d0
0d4e: 3f00                   movew %d0,%sp@-
0d50: 4ead 0472              jsr %a5@(1138)   ; JT[138] -> CODE7:18b2
0d54: 6000 00d2              braw 0xe28
0d58: 0c40 0058              cmpiw #88,%d0
0d5c: 6d00 0044              bltw 0xda2
0d60: 0c40 005a              cmpiw #90,%d0
0d64: 6e00 003c              bgtw 0xda2
0d68: 206e 0008              moveal %fp@(8),%a0
0d6c: 3028 fffe              movew %a0@(-2),%d0
0d70: e348                   lslw #1,%d0
0d72: 41ed ae10              lea %a5@(-20976),%a0
0d76: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0d7a: 206e 0008              moveal %fp@(8),%a0
0d7e: 3028 fffc              movew %a0@(-4),%d0
0d82: e348                   lslw #1,%d0
0d84: 41ed ae10              lea %a5@(-20976),%a0
0d88: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0d8c: 1f3c 0004              moveb #4,%sp@-
0d90: 302e 000c              movew %fp@(12),%d0
0d94: 0440 0057              subiw #87,%d0
0d98: 3f00                   movew %d0,%sp@-
0d9a: 4ead 0472              jsr %a5@(1138)   ; JT[138] -> CODE7:18b2
0d9e: 6000 0088              braw 0xe28
0da2: 0c40 0060              cmpiw #96,%d0
0da6: 6d00 0044              bltw 0xdec
0daa: 0c40 0062              cmpiw #98,%d0
0dae: 6e00 003c              bgtw 0xdec
0db2: 206e 0008              moveal %fp@(8),%a0
0db6: 3028 fffe              movew %a0@(-2),%d0
0dba: e348                   lslw #1,%d0
0dbc: 41ed ae10              lea %a5@(-20976),%a0
0dc0: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0dc4: 206e 0008              moveal %fp@(8),%a0
0dc8: 3028 fffc              movew %a0@(-4),%d0
0dcc: e348                   lslw #1,%d0
0dce: 41ed ae10              lea %a5@(-20976),%a0
0dd2: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0dd6: 1f3c 0003              moveb #3,%sp@-
0dda: 302e 000c              movew %fp@(12),%d0
0dde: 0440 005f              subiw #95,%d0
0de2: 3f00                   movew %d0,%sp@-
0de4: 4ead 0472              jsr %a5@(1138)   ; JT[138] -> CODE7:18b2
0de8: 6000 003e              braw 0xe28
0dec: 0c40 0068              cmpiw #104,%d0
0df0: 6600 0036              bnew 0xe28
0df4: 206e 0008              moveal %fp@(8),%a0
0df8: 3028 fffe              movew %a0@(-2),%d0
0dfc: e348                   lslw #1,%d0
0dfe: 41ed ae10              lea %a5@(-20976),%a0
0e02: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0e06: 206e 0008              moveal %fp@(8),%a0
0e0a: 3028 fffc              movew %a0@(-4),%d0
0e0e: e348                   lslw #1,%d0
0e10: 41ed ae10              lea %a5@(-20976),%a0
0e14: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0e18: 1f3c 0006              moveb #6,%sp@-
0e1c: 3f3c 00c8              movew #200,%sp@-
0e20: 4ead 0472              jsr %a5@(1138)   ; JT[138] -> CODE7:18b2
0e24: 6000 0002              braw 0xe28
0e28: 206e 0008              moveal %fp@(8),%a0
0e2c: 3028 fffe              movew %a0@(-2),%d0
0e30: 5240                   addqw #1,%d0
0e32: 0240 001f              andiw #31,%d0
0e36: 226e 0008              moveal %fp@(8),%a1
0e3a: 3340 fffe              movew %d0,%a1@(-2)
0e3e: 206e 0008              moveal %fp@(8),%a0
0e42: 4a68 fffe              tstw %a0@(-2)
0e46: 6600 0018              bnew 0xe60
0e4a: 206e 0008              moveal %fp@(8),%a0
0e4e: 3028 fffc              movew %a0@(-4),%d0
0e52: 5240                   addqw #1,%d0
0e54: 0240 001f              andiw #31,%d0
0e58: 226e 0008              moveal %fp@(8),%a1
0e5c: 3340 fffc              movew %d0,%a1@(-4)
0e60: 206e 0008              moveal %fp@(8),%a0
0e64: 3028 ffec              movew %a0@(-20),%d0
0e68: 5240                   addqw #1,%d0
0e6a: 226e 0008              moveal %fp@(8),%a1
0e6e: 3340 ffec              movew %d0,%a1@(-20)
0e72: 4e5e                   unlk %fp
0e74: 205f                   moveal %sp@+,%a0
0e76: 5c8f                   addql #6,%sp
0e78: 4ed0                   jmp %a0@
0e7a: 0000 0000              orib #0,%d0

; ===== entry JT[155] A5+1274 =====
0e7e: 4e56 0000              linkw %fp,#0
0e82: 0c6e 0013 000c         cmpiw #19,%fp@(12)
0e88: 6d00 0012              bltw 0xe9c
0e8c: 3f2e 000e              movew %fp@(14),%sp@-
0e90: 2f2e 0008              movel %fp@(8),%sp@-
0e94: 4ead 04f2              jsr %a5@(1266)   ; JT[154] -> CODE8:07d0
0e98: 6000 004e              braw 0xee8
0e9c: 302e 000c              movew %fp@(12),%d0
0ea0: 5440                   addqw #2,%d0
0ea2: 3d40 000c              movew %d0,%fp@(12)
0ea6: 3f2e 000e              movew %fp@(14),%sp@-
0eaa: 2f2e 0008              movel %fp@(8),%sp@-
0eae: 4ead 04f2              jsr %a5@(1266)   ; JT[154] -> CODE8:07d0
0eb2: 206e 0008              moveal %fp@(8),%a0
0eb6: 3028 ffec              movew %a0@(-20),%d0
0eba: 5340                   subqw #1,%d0
0ebc: 226e 0008              moveal %fp@(8),%a1
0ec0: 3340 ffec              movew %d0,%a1@(-20)
0ec4: 302e 000c              movew %fp@(12),%d0
0ec8: 5340                   subqw #1,%d0
0eca: 3d40 000c              movew %d0,%fp@(12)
0ece: 4a6e 000c              tstw %fp@(12)
0ed2: 6600 ffd2              bnew 0xea6
0ed6: 206e 0008              moveal %fp@(8),%a0
0eda: 3028 ffec              movew %a0@(-20),%d0
0ede: 5440                   addqw #2,%d0
0ee0: 226e 0008              moveal %fp@(8),%a1
0ee4: 3340 ffec              movew %d0,%a1@(-20)
0ee8: 4e5e                   unlk %fp
0eea: 205f                   moveal %sp@+,%a0
0eec: 508f                   addql #8,%sp
0eee: 4ed0                   jmp %a0@
0ef0: 0000 0000              orib #0,%d0

; ===== entry JT[152] A5+1250 =====
0ef4: 4e56 feec              linkw %fp,#-276
0ef8: 486e ffee              pea %fp@(-18)
0efc: 487a 011a              pea %pc@(0x1018)
0f00: 486e feec              pea %fp@(-276)
0f04: 4ead 010a              jsr %a5@(266)   ; JT[29] -> CODE1:00ee
0f08: 487a 0112              pea %pc@(0x101c)
0f0c: 486e feec              pea %fp@(-276)
0f10: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
0f14: 487a 010a              pea %pc@(0x1020)
0f18: 486e feec              pea %fp@(-276)
0f1c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
0f20: 487a 0102              pea %pc@(0x1024)
0f24: 486e feec              pea %fp@(-276)
0f28: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
0f2c: 487a 00fa              pea %pc@(0x1028)
0f30: 486e feec              pea %fp@(-276)
0f34: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
0f38: 487a 00f2              pea %pc@(0x102c)
0f3c: 486e feec              pea %fp@(-276)
0f40: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
0f44: 487a 00ea              pea %pc@(0x1030)
0f48: 486e feec              pea %fp@(-276)
0f4c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
0f50: 487a 00e2              pea %pc@(0x1034)
0f54: 486e feec              pea %fp@(-276)
0f58: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
0f5c: 486e feec              pea %fp@(-276)
0f60: a866                   TRAP _StuffHex
0f62: 302e 000e              movew %fp@(14),%d0
0f66: 5840                   addqw #4,%d0
0f68: 3d40 ffec              movew %d0,%fp@(-20)
0f6c: 426e fffe              clrw %fp@(-2)
0f70: 426e fffc              clrw %fp@(-4)
0f74: 558f                   subql #2,%sp
0f76: 2f2e 0008              movel %fp@(8),%sp@-
0f7a: 302e ffec              movew %fp@(-20),%d0
0f7e: 5240                   addqw #1,%d0
0f80: 3f00                   movew %d0,%sp@-
0f82: 4ead 04c2              jsr %a5@(1218)   ; JT[148] -> CODE8:0014
0f86: 3d5f fffa              movew %sp@+,%fp@(-6)
0f8a: 558f                   subql #2,%sp
0f8c: 2f2e 0008              movel %fp@(8),%sp@-
0f90: 302e ffec              movew %fp@(-20),%d0
0f94: 5440                   addqw #2,%d0
0f96: 3f00                   movew %d0,%sp@-
0f98: 4ead 04c2              jsr %a5@(1218)   ; JT[148] -> CODE8:0014
0f9c: 3d5f fff8              movew %sp@+,%fp@(-8)
0fa0: 302e 000e              movew %fp@(14),%d0
0fa4: 906e ffec              subw %fp@(-20),%d0
0fa8: 0c40 0001              cmpiw #1,%d0
0fac: 6600 0010              bnew 0xfbe
0fb0: 3f2e fffa              movew %fp@(-6),%sp@-
0fb4: 2f0e                   movel %fp,%sp@-
0fb6: 4ead 04f2              jsr %a5@(1266)   ; JT[154] -> CODE8:07d0
0fba: 6000 0048              braw 0x1004
0fbe: 302e fffa              movew %fp@(-6),%d0
0fc2: 0240 0080              andiw #128,%d0
0fc6: 4a40                   tstw %d0
0fc8: 6f00 0010              blew 0xfda
0fcc: 3f2e fffa              movew %fp@(-6),%sp@-
0fd0: 2f0e                   movel %fp,%sp@-
0fd2: 4ead 04ea              jsr %a5@(1258)   ; JT[153] -> CODE8:076a
0fd6: 6000 002c              braw 0x1004
0fda: 302e fff8              movew %fp@(-8),%d0
0fde: 0240 0080              andiw #128,%d0
0fe2: 4a40                   tstw %d0
0fe4: 6f00 0010              blew 0xff6
0fe8: 3f2e fffa              movew %fp@(-6),%sp@-
0fec: 2f0e                   movel %fp,%sp@-
0fee: 4ead 04f2              jsr %a5@(1266)   ; JT[154] -> CODE8:07d0
0ff2: 6000 0010              braw 0x1004
0ff6: 3f2e fffa              movew %fp@(-6),%sp@-
0ffa: 3f2e fff8              movew %fp@(-8),%sp@-
0ffe: 2f0e                   movel %fp,%sp@-
1000: 4ead 04fa              jsr %a5@(1274)   ; JT[155] -> CODE8:0e7e
1004: 302e ffec              movew %fp@(-20),%d0
1008: b06e 000c              cmpw %fp@(12),%d0
100c: 6d00 ff66              bltw 0xf74
1010: 4e5e                   unlk %fp
1012: 205f                   moveal %sp@+,%a0
1014: 508f                   addql #8,%sp
1016: 4ed0                   jmp %a0@
1018: 0230 3100 0230         andib #0,%a0@(30,%d0:w:2)
101e: 3900                   movew %d0,%a4@-
1020: 0230 3800 0230         andib #0,%a0@(30,%d0:w:2)
1026: 4300                   .short 0x4300
1028: 0230 3400 0230         andib #0,%a0@(30,%d0:w:2)
102e: 3600                   movew %d0,%d3
1030: 0230 3200 0230         andib #0,%a0@(30,%d0:w:2)
1036: 3300                   movew %d0,%a1@-
1038: 0000 0000              orib #0,%d0

; ===== entry JT[157] A5+1290 =====
103c: 4e56 ffe0              linkw %fp,#-32
1040: 302e 000e              movew %fp@(14),%d0
1044: 0240 001f              andiw #31,%d0
1048: eb48                   lslw #5,%d0
104a: 322e 000c              movew %fp@(12),%d1
104e: 0241 001f              andiw #31,%d1
1052: d041                   addw %d1,%d0
1054: 41ed fa32              lea %a5@(-1486),%a0
1058: 1230 0000              moveb %a0@(0,%d0:w),%d1
105c: 4881                   extw %d1
105e: 3f01                   movew %d1,%sp@-
1060: 486e ffe0              pea %fp@(-32)
1064: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1068: 486e ffe0              pea %fp@(-32)
106c: 3f3c 0016              movew #22,%sp@-
1070: 3f3c 0025              movew #37,%sp@-
1074: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
1078: 486e ffe0              pea %fp@(-32)
107c: 3f3c 0029              movew #41,%sp@-
1080: 3f3c 0038              movew #56,%sp@-
1084: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
1088: 486e ffe0              pea %fp@(-32)
108c: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
1090: 56c0                   sne %d0
1092: 4400                   negb %d0
1094: 1d40 0010              moveb %d0,%fp@(16)
1098: 4e5e                   unlk %fp
109a: 205f                   moveal %sp@+,%a0
109c: 508f                   addql #8,%sp
109e: 4ed0                   jmp %a0@
10a0: 0000 0000              orib #0,%d0

; ===== entry JT[156] A5+1282 =====
10a4: 4e56 ffdc              linkw %fp,#-36
10a8: 2f07                   movel %d7,%sp@-
10aa: 7000                   moveq #0,%d0
10ac: 7e1f                   moveq #31,%d7
10ae: 9e40                   subw %d0,%d7
10b0: 6d00 0170              bltw 0x1222
10b4: 3d40 fffe              movew %d0,%fp@(-2)
10b8: 2f07                   movel %d7,%sp@-
10ba: 7000                   moveq #0,%d0
10bc: 7e1f                   moveq #31,%d7
10be: 9e40                   subw %d0,%d7
10c0: 6d00 0156              bltw 0x1218
10c4: 3d40 fffc              movew %d0,%fp@(-4)
10c8: 302e fffe              movew %fp@(-2),%d0
10cc: eb48                   lslw #5,%d0
10ce: 322e fffc              movew %fp@(-4),%d1
10d2: d041                   addw %d1,%d0
10d4: 41ed fa32              lea %a5@(-1486),%a0
10d8: 1230 0000              moveb %a0@(0,%d0:w),%d1
10dc: 4881                   extw %d1
10de: 3f01                   movew %d1,%sp@-
10e0: 486e ffdc              pea %fp@(-36)
10e4: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
10e8: 486e ffdc              pea %fp@(-36)
10ec: 3f3c 0016              movew #22,%sp@-
10f0: 3f3c 0025              movew #37,%sp@-
10f4: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
10f8: 486e ffdc              pea %fp@(-36)
10fc: 3f3c 0029              movew #41,%sp@-
1100: 3f3c 0038              movew #56,%sp@-
1104: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
1108: 486e ffdc              pea %fp@(-36)
110c: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
1110: 6700 00fe              beqw 0x1210
1114: 558f                   subql #2,%sp
1116: 3f2e fffe              movew %fp@(-2),%sp@-
111a: 302e fffc              movew %fp@(-4),%d0
111e: 5340                   subqw #1,%d0
1120: 3f00                   movew %d0,%sp@-
1122: 2f0e                   movel %fp,%sp@-
1124: 4ead 050a              jsr %a5@(1290)   ; JT[157] -> CODE8:103c
1128: 4a1f                   tstb %sp@+
112a: 6700 0066              beqw 0x1192
112e: 302e fffe              movew %fp@(-2),%d0
1132: eb48                   lslw #5,%d0
1134: 322e fffc              movew %fp@(-4),%d1
1138: d041                   addw %d1,%d0
113a: 322e fffe              movew %fp@(-2),%d1
113e: eb49                   lslw #5,%d1
1140: 342e fffc              movew %fp@(-4),%d2
1144: d242                   addw %d2,%d1
1146: 41ed fa32              lea %a5@(-1486),%a0
114a: 1430 1000              moveb %a0@(0,%d1:w),%d2
114e: 4882                   extw %d2
1150: 5242                   addqw #1,%d2
1152: 43ed fa32              lea %a5@(-1486),%a1
1156: 1382 0000              moveb %d2,%a1@(0,%d0:w)
115a: 302e fffe              movew %fp@(-2),%d0
115e: eb48                   lslw #5,%d0
1160: 322e fffc              movew %fp@(-4),%d1
1164: 5341                   subqw #1,%d1
1166: 0241 001f              andiw #31,%d1
116a: d041                   addw %d1,%d0
116c: 322e fffe              movew %fp@(-2),%d1
1170: eb49                   lslw #5,%d1
1172: 342e fffc              movew %fp@(-4),%d2
1176: 5342                   subqw #1,%d2
1178: 0242 001f              andiw #31,%d2
117c: d242                   addw %d2,%d1
117e: 41ed fa32              lea %a5@(-1486),%a0
1182: 1430 1000              moveb %a0@(0,%d1:w),%d2
1186: 4882                   extw %d2
1188: 5842                   addqw #4,%d2
118a: 43ed fa32              lea %a5@(-1486),%a1
118e: 1382 0000              moveb %d2,%a1@(0,%d0:w)
1192: 558f                   subql #2,%sp
1194: 302e fffe              movew %fp@(-2),%d0
1198: 5340                   subqw #1,%d0
119a: 3f00                   movew %d0,%sp@-
119c: 3f2e fffc              movew %fp@(-4),%sp@-
11a0: 2f0e                   movel %fp,%sp@-
11a2: 4ead 050a              jsr %a5@(1290)   ; JT[157] -> CODE8:103c
11a6: 4a1f                   tstb %sp@+
11a8: 6700 0066              beqw 0x1210
11ac: 302e fffe              movew %fp@(-2),%d0
11b0: eb48                   lslw #5,%d0
11b2: 322e fffc              movew %fp@(-4),%d1
11b6: d041                   addw %d1,%d0
11b8: 322e fffe              movew %fp@(-2),%d1
11bc: eb49                   lslw #5,%d1
11be: 342e fffc              movew %fp@(-4),%d2
11c2: d242                   addw %d2,%d1
11c4: 41ed fa32              lea %a5@(-1486),%a0
11c8: 1430 1000              moveb %a0@(0,%d1:w),%d2
11cc: 4882                   extw %d2
11ce: 5442                   addqw #2,%d2
11d0: 43ed fa32              lea %a5@(-1486),%a1
11d4: 1382 0000              moveb %d2,%a1@(0,%d0:w)
11d8: 302e fffe              movew %fp@(-2),%d0
11dc: 5340                   subqw #1,%d0
11de: 0240 001f              andiw #31,%d0
11e2: eb48                   lslw #5,%d0
11e4: 322e fffc              movew %fp@(-4),%d1
11e8: d041                   addw %d1,%d0
11ea: 322e fffe              movew %fp@(-2),%d1
11ee: 5341                   subqw #1,%d1
11f0: 0241 001f              andiw #31,%d1
11f4: eb49                   lslw #5,%d1
11f6: 342e fffc              movew %fp@(-4),%d2
11fa: d242                   addw %d2,%d1
11fc: 41ed fa32              lea %a5@(-1486),%a0
1200: 1430 1000              moveb %a0@(0,%d1:w),%d2
1204: 4882                   extw %d2
1206: 5042                   addqw #8,%d2
1208: 43ed fa32              lea %a5@(-1486),%a1
120c: 1382 0000              moveb %d2,%a1@(0,%d0:w)
1210: 526e fffc              addqw #1,%fp@(-4)
1214: 51cf feb2              dbf %d7,0x10c8
1218: 2e1f                   movel %sp@+,%d7
121a: 526e fffe              addqw #1,%fp@(-2)
121e: 51cf fe98              dbf %d7,0x10b8
1222: 2e1f                   movel %sp@+,%d7
1224: 4e5e                   unlk %fp
1226: 4e75                   rts
1228: 0000 0000              orib #0,%d0

; ===== entry JT[159] A5+1306 =====
122c: 4e56 ffe0              linkw %fp,#-32
1230: 302e 000e              movew %fp@(14),%d0
1234: 0240 001f              andiw #31,%d0
1238: eb48                   lslw #5,%d0
123a: 322e 000c              movew %fp@(12),%d1
123e: 0241 001f              andiw #31,%d1
1242: d041                   addw %d1,%d0
1244: 41ed fa32              lea %a5@(-1486),%a0
1248: 1230 0000              moveb %a0@(0,%d0:w),%d1
124c: 4881                   extw %d1
124e: 3f01                   movew %d1,%sp@-
1250: 486e ffe0              pea %fp@(-32)
1254: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1258: 486e ffe0              pea %fp@(-32)
125c: 3f3c 000b              movew #11,%sp@-
1260: 3f3c 0015              movew #21,%sp@-
1264: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
1268: 486e ffe0              pea %fp@(-32)
126c: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
1270: 56c0                   sne %d0
1272: 4400                   negb %d0
1274: 1d40 0010              moveb %d0,%fp@(16)
1278: 4e5e                   unlk %fp
127a: 205f                   moveal %sp@+,%a0
127c: 508f                   addql #8,%sp
127e: 4ed0                   jmp %a0@
1280: 0000 0000              orib #0,%d0

; ===== entry JT[158] A5+1298 =====
1284: 4e56 ffda              linkw %fp,#-38
1288: 2f07                   movel %d7,%sp@-
128a: 7000                   moveq #0,%d0
128c: 7e1f                   moveq #31,%d7
128e: 9e40                   subw %d0,%d7
1290: 6d00 026c              bltw 0x14fe
1294: 3d40 fffe              movew %d0,%fp@(-2)
1298: 2f07                   movel %d7,%sp@-
129a: 7000                   moveq #0,%d0
129c: 7e1f                   moveq #31,%d7
129e: 9e40                   subw %d0,%d7
12a0: 6d00 0252              bltw 0x14f4
12a4: 3d40 fffc              movew %d0,%fp@(-4)
12a8: 302e fffe              movew %fp@(-2),%d0
12ac: eb48                   lslw #5,%d0
12ae: 322e fffc              movew %fp@(-4),%d1
12b2: d041                   addw %d1,%d0
12b4: 41ed fa32              lea %a5@(-1486),%a0
12b8: 1230 0000              moveb %a0@(0,%d0:w),%d1
12bc: 4881                   extw %d1
12be: 3f01                   movew %d1,%sp@-
12c0: 486e ffda              pea %fp@(-38)
12c4: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
12c8: 486e ffda              pea %fp@(-38)
12cc: 3f3c 000b              movew #11,%sp@-
12d0: 3f3c 0015              movew #21,%sp@-
12d4: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
12d8: 486e ffda              pea %fp@(-38)
12dc: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
12e0: 6700 020a              beqw 0x14ec
12e4: 558f                   subql #2,%sp
12e6: 3f2e fffe              movew %fp@(-2),%sp@-
12ea: 302e fffc              movew %fp@(-4),%d0
12ee: 5340                   subqw #1,%d0
12f0: 3f00                   movew %d0,%sp@-
12f2: 2f0e                   movel %fp,%sp@-
12f4: 4ead 051a              jsr %a5@(1306)   ; JT[159] -> CODE8:122c
12f8: 4a1f                   tstb %sp@+
12fa: 6700 000c              beqw 0x1308
12fe: 3d7c 0001 fffa         movew #1,%fp@(-6)
1304: 6000 0006              braw 0x130c
1308: 426e fffa              clrw %fp@(-6)
130c: 558f                   subql #2,%sp
130e: 302e fffe              movew %fp@(-2),%d0
1312: 5340                   subqw #1,%d0
1314: 3f00                   movew %d0,%sp@-
1316: 3f2e fffc              movew %fp@(-4),%sp@-
131a: 2f0e                   movel %fp,%sp@-
131c: 4ead 051a              jsr %a5@(1306)   ; JT[159] -> CODE8:122c
1320: 4a1f                   tstb %sp@+
1322: 6700 000c              beqw 0x1330
1326: 302e fffa              movew %fp@(-6),%d0
132a: 5440                   addqw #2,%d0
132c: 3d40 fffa              movew %d0,%fp@(-6)
1330: 558f                   subql #2,%sp
1332: 3f2e fffe              movew %fp@(-2),%sp@-
1336: 302e fffc              movew %fp@(-4),%d0
133a: 5240                   addqw #1,%d0
133c: 3f00                   movew %d0,%sp@-
133e: 2f0e                   movel %fp,%sp@-
1340: 4ead 051a              jsr %a5@(1306)   ; JT[159] -> CODE8:122c
1344: 4a1f                   tstb %sp@+
1346: 6700 000c              beqw 0x1354
134a: 302e fffa              movew %fp@(-6),%d0
134e: 5840                   addqw #4,%d0
1350: 3d40 fffa              movew %d0,%fp@(-6)
1354: 558f                   subql #2,%sp
1356: 302e fffe              movew %fp@(-2),%d0
135a: 5240                   addqw #1,%d0
135c: 3f00                   movew %d0,%sp@-
135e: 3f2e fffc              movew %fp@(-4),%sp@-
1362: 2f0e                   movel %fp,%sp@-
1364: 4ead 051a              jsr %a5@(1306)   ; JT[159] -> CODE8:122c
1368: 4a1f                   tstb %sp@+
136a: 6700 000c              beqw 0x1378
136e: 302e fffa              movew %fp@(-6),%d0
1372: 5040                   addqw #8,%d0
1374: 3d40 fffa              movew %d0,%fp@(-6)
1378: 302e fffa              movew %fp@(-6),%d0
137c: 0c40 0001              cmpiw #1,%d0
1380: 6700 0012              beqw 0x1394
1384: 0c40 0004              cmpiw #4,%d0
1388: 6700 000a              beqw 0x1394
138c: 0c40 0005              cmpiw #5,%d0
1390: 6600 001c              bnew 0x13ae
1394: 302e fffe              movew %fp@(-2),%d0
1398: eb48                   lslw #5,%d0
139a: 322e fffc              movew %fp@(-4),%d1
139e: d041                   addw %d1,%d0
13a0: 43ed fa32              lea %a5@(-1486),%a1
13a4: 13bc 000c 0000         moveb #12,%a1@(0,%d0:w)
13aa: 6000 0140              braw 0x14ec
13ae: 0c40 0002              cmpiw #2,%d0
13b2: 6700 0012              beqw 0x13c6
13b6: 0c40 0008              cmpiw #8,%d0
13ba: 6700 000a              beqw 0x13c6
13be: 0c40 000a              cmpiw #10,%d0
13c2: 6600 001c              bnew 0x13e0
13c6: 302e fffe              movew %fp@(-2),%d0
13ca: eb48                   lslw #5,%d0
13cc: 322e fffc              movew %fp@(-4),%d1
13d0: d041                   addw %d1,%d0
13d2: 43ed fa32              lea %a5@(-1486),%a1
13d6: 13bc 0010 0000         moveb #16,%a1@(0,%d0:w)
13dc: 6000 010e              braw 0x14ec
13e0: 0c40 0003              cmpiw #3,%d0
13e4: 6600 001c              bnew 0x1402
13e8: 302e fffe              movew %fp@(-2),%d0
13ec: eb48                   lslw #5,%d0
13ee: 322e fffc              movew %fp@(-4),%d1
13f2: d041                   addw %d1,%d0
13f4: 43ed fa32              lea %a5@(-1486),%a1
13f8: 13bc 000b 0000         moveb #11,%a1@(0,%d0:w)
13fe: 6000 00ec              braw 0x14ec
1402: 0c40 0006              cmpiw #6,%d0
1406: 6600 001c              bnew 0x1424
140a: 302e fffe              movew %fp@(-2),%d0
140e: eb48                   lslw #5,%d0
1410: 322e fffc              movew %fp@(-4),%d1
1414: d041                   addw %d1,%d0
1416: 43ed fa32              lea %a5@(-1486),%a1
141a: 13bc 000d 0000         moveb #13,%a1@(0,%d0:w)
1420: 6000 00ca              braw 0x14ec
1424: 0c40 0007              cmpiw #7,%d0
1428: 6600 001c              bnew 0x1446
142c: 302e fffe              movew %fp@(-2),%d0
1430: eb48                   lslw #5,%d0
1432: 322e fffc              movew %fp@(-4),%d1
1436: d041                   addw %d1,%d0
1438: 43ed fa32              lea %a5@(-1486),%a1
143c: 13bc 000e 0000         moveb #14,%a1@(0,%d0:w)
1442: 6000 00a8              braw 0x14ec
1446: 0c40 0009              cmpiw #9,%d0
144a: 6600 001c              bnew 0x1468
144e: 302e fffe              movew %fp@(-2),%d0
1452: eb48                   lslw #5,%d0
1454: 322e fffc              movew %fp@(-4),%d1
1458: d041                   addw %d1,%d0
145a: 43ed fa32              lea %a5@(-1486),%a1
145e: 13bc 000f 0000         moveb #15,%a1@(0,%d0:w)
1464: 6000 0086              braw 0x14ec
1468: 0c40 000b              cmpiw #11,%d0
146c: 6600 001c              bnew 0x148a
1470: 302e fffe              movew %fp@(-2),%d0
1474: eb48                   lslw #5,%d0
1476: 322e fffc              movew %fp@(-4),%d1
147a: d041                   addw %d1,%d0
147c: 43ed fa32              lea %a5@(-1486),%a1
1480: 13bc 0011 0000         moveb #17,%a1@(0,%d0:w)
1486: 6000 0064              braw 0x14ec
148a: 0c40 000c              cmpiw #12,%d0
148e: 6600 001c              bnew 0x14ac
1492: 302e fffe              movew %fp@(-2),%d0
1496: eb48                   lslw #5,%d0
1498: 322e fffc              movew %fp@(-4),%d1
149c: d041                   addw %d1,%d0
149e: 43ed fa32              lea %a5@(-1486),%a1
14a2: 13bc 0012 0000         moveb #18,%a1@(0,%d0:w)
14a8: 6000 0042              braw 0x14ec
14ac: 0c40 000d              cmpiw #13,%d0
14b0: 6600 001c              bnew 0x14ce
14b4: 302e fffe              movew %fp@(-2),%d0
14b8: eb48                   lslw #5,%d0
14ba: 322e fffc              movew %fp@(-4),%d1
14be: d041                   addw %d1,%d0
14c0: 43ed fa32              lea %a5@(-1486),%a1
14c4: 13bc 0013 0000         moveb #19,%a1@(0,%d0:w)
14ca: 6000 0020              braw 0x14ec
14ce: 0c40 000e              cmpiw #14,%d0
14d2: 6600 0018              bnew 0x14ec
14d6: 302e fffe              movew %fp@(-2),%d0
14da: eb48                   lslw #5,%d0
14dc: 322e fffc              movew %fp@(-4),%d1
14e0: d041                   addw %d1,%d0
14e2: 43ed fa32              lea %a5@(-1486),%a1
14e6: 13bc 0014 0000         moveb #20,%a1@(0,%d0:w)
14ec: 526e fffc              addqw #1,%fp@(-4)
14f0: 51cf fdb6              dbf %d7,0x12a8
14f4: 2e1f                   movel %sp@+,%d7
14f6: 526e fffe              addqw #1,%fp@(-2)
14fa: 51cf fd9c              dbf %d7,0x1298
14fe: 2e1f                   movel %sp@+,%d7
1500: 4e5e                   unlk %fp
1502: 4e75                   rts
1504: 0000 0000              orib #0,%d0

; ===== entry JT[160] A5+1314 =====
1508: 4e56 fff2              linkw %fp,#-14
150c: 2f07                   movel %d7,%sp@-
150e: 7000                   moveq #0,%d0
1510: 7e1f                   moveq #31,%d7
1512: 9e40                   subw %d0,%d7
1514: 6d00 007e              bltw 0x1594
1518: 3d40 fffe              movew %d0,%fp@(-2)
151c: 2f07                   movel %d7,%sp@-
151e: 7001                   moveq #1,%d0
1520: 7e0f                   moveq #15,%d7
1522: 9e40                   subw %d0,%d7
1524: 6d00 0064              bltw 0x158a
1528: 3d40 fffc              movew %d0,%fp@(-4)
152c: 302e fffe              movew %fp@(-2),%d0
1530: eb48                   lslw #5,%d0
1532: 322e fffc              movew %fp@(-4),%d1
1536: d041                   addw %d1,%d0
1538: 41ed fa32              lea %a5@(-1486),%a0
153c: 1d70 0000 fff5         moveb %a0@(0,%d0:w),%fp@(-11)
1542: 302e fffe              movew %fp@(-2),%d0
1546: eb48                   lslw #5,%d0
1548: 322e fffc              movew %fp@(-4),%d1
154c: d041                   addw %d1,%d0
154e: 322e fffe              movew %fp@(-2),%d1
1552: eb49                   lslw #5,%d1
1554: 7420                   moveq #32,%d2
1556: 946e fffc              subw %fp@(-4),%d2
155a: d242                   addw %d2,%d1
155c: 41ed fa32              lea %a5@(-1486),%a0
1560: 43ed fa32              lea %a5@(-1486),%a1
1564: 13b0 1000 0000         moveb %a0@(0,%d1:w),%a1@(0,%d0:w)
156a: 302e fffe              movew %fp@(-2),%d0
156e: eb48                   lslw #5,%d0
1570: 7220                   moveq #32,%d1
1572: 926e fffc              subw %fp@(-4),%d1
1576: d041                   addw %d1,%d0
1578: 43ed fa32              lea %a5@(-1486),%a1
157c: 13ae fff5 0000         moveb %fp@(-11),%a1@(0,%d0:w)
1582: 526e fffc              addqw #1,%fp@(-4)
1586: 51cf ffa4              dbf %d7,0x152c
158a: 2e1f                   movel %sp@+,%d7
158c: 526e fffe              addqw #1,%fp@(-2)
1590: 51cf ff8a              dbf %d7,0x151c
1594: 2e1f                   movel %sp@+,%d7
1596: 2f07                   movel %d7,%sp@-
1598: 7000                   moveq #0,%d0
159a: 7e5f                   moveq #95,%d7
159c: 9e40                   subw %d0,%d7
159e: 6d00 0090              bltw 0x1630
15a2: 3d40 fffa              movew %d0,%fp@(-6)
15a6: 2f07                   movel %d7,%sp@-
15a8: 7003                   moveq #3,%d0
15aa: 7e30                   moveq #48,%d7
15ac: 9e40                   subw %d0,%d7
15ae: 6d00 0076              bltw 0x1626
15b2: 3d40 fff8              movew %d0,%fp@(-8)
15b6: 302e fffa              movew %fp@(-6),%d0
15ba: c1fc 0060              mulsw #96,%d0
15be: 322e fff8              movew %fp@(-8),%d1
15c2: d041                   addw %d1,%d0
15c4: 7200                   moveq #0,%d1
15c6: 41ed d632              lea %a5@(-10702),%a0
15ca: 1230 0000              moveb %a0@(0,%d0:w),%d1
15ce: 3d41 fff2              movew %d1,%fp@(-14)
15d2: 302e fffa              movew %fp@(-6),%d0
15d6: c1fc 0060              mulsw #96,%d0
15da: 322e fff8              movew %fp@(-8),%d1
15de: d041                   addw %d1,%d0
15e0: 322e fffa              movew %fp@(-6),%d1
15e4: c3fc 0060              mulsw #96,%d1
15e8: 7462                   moveq #98,%d2
15ea: 946e fff8              subw %fp@(-8),%d2
15ee: d242                   addw %d2,%d1
15f0: 7400                   moveq #0,%d2
15f2: 41ed d632              lea %a5@(-10702),%a0
15f6: 1430 1000              moveb %a0@(0,%d1:w),%d2
15fa: 43ed d632              lea %a5@(-10702),%a1
15fe: 1382 0000              moveb %d2,%a1@(0,%d0:w)
1602: 302e fffa              movew %fp@(-6),%d0
1606: c1fc 0060              mulsw #96,%d0
160a: 7262                   moveq #98,%d1
160c: 926e fff8              subw %fp@(-8),%d1
1610: d041                   addw %d1,%d0
1612: 322e fff2              movew %fp@(-14),%d1
1616: 43ed d632              lea %a5@(-10702),%a1
161a: 1381 0000              moveb %d1,%a1@(0,%d0:w)
161e: 526e fff8              addqw #1,%fp@(-8)
1622: 51cf ff92              dbf %d7,0x15b6
1626: 2e1f                   movel %sp@+,%d7
1628: 526e fffa              addqw #1,%fp@(-6)
162c: 51cf ff78              dbf %d7,0x15a6
1630: 2e1f                   movel %sp@+,%d7
1632: 7020                   moveq #32,%d0
1634: 906d ab0a              subw %a5@(-21750),%d0
1638: 3b40 ab0a              movew %d0,%a5@(-21750)
163c: 2f07                   movel %d7,%sp@-
163e: 7020                   moveq #32,%d0
1640: 3e3c 00e0              movew #224,%d7
1644: 9e40                   subw %d0,%d7
1646: 6d00 0038              bltw 0x1680
164a: 3d40 fff6              movew %d0,%fp@(-10)
164e: 302e fff6              movew %fp@(-10),%d0
1652: c1fc 000e              mulsw #14,%d0
1656: 322e fff6              movew %fp@(-10),%d1
165a: c3fc 000e              mulsw #14,%d1
165e: 7460                   moveq #96,%d2
1660: 41ed b0e2              lea %a5@(-20254),%a0
1664: 9470 1000              subw %a0@(0,%d1:w),%d2
1668: e34a                   lslw #1,%d2
166a: 41ed abce              lea %a5@(-21554),%a0
166e: 43ed b0e2              lea %a5@(-20254),%a1
1672: 33b0 2000 0000         movew %a0@(0,%d2:w),%a1@(0,%d0:w)
1678: 526e fff6              addqw #1,%fp@(-10)
167c: 51cf ffd0              dbf %d7,0x164e
1680: 2e1f                   movel %sp@+,%d7
1682: 4e5e                   unlk %fp
1684: 4e75                   rts
1686: 0000 0000              orib #0,%d0

; ===== entry JT[161] A5+1322 =====
168a: 4e56 fff2              linkw %fp,#-14
168e: 2f07                   movel %d7,%sp@-
1690: 7001                   moveq #1,%d0
1692: 7e0f                   moveq #15,%d7
1694: 9e40                   subw %d0,%d7
1696: 6d00 007e              bltw 0x1716
169a: 3d40 fffe              movew %d0,%fp@(-2)
169e: 2f07                   movel %d7,%sp@-
16a0: 7000                   moveq #0,%d0
16a2: 7e1f                   moveq #31,%d7
16a4: 9e40                   subw %d0,%d7
16a6: 6d00 0064              bltw 0x170c
16aa: 3d40 fffc              movew %d0,%fp@(-4)
16ae: 302e fffe              movew %fp@(-2),%d0
16b2: eb48                   lslw #5,%d0
16b4: 322e fffc              movew %fp@(-4),%d1
16b8: d041                   addw %d1,%d0
16ba: 41ed fa32              lea %a5@(-1486),%a0
16be: 1d70 0000 fff5         moveb %a0@(0,%d0:w),%fp@(-11)
16c4: 302e fffe              movew %fp@(-2),%d0
16c8: eb48                   lslw #5,%d0
16ca: 322e fffc              movew %fp@(-4),%d1
16ce: d041                   addw %d1,%d0
16d0: 7220                   moveq #32,%d1
16d2: 926e fffe              subw %fp@(-2),%d1
16d6: eb49                   lslw #5,%d1
16d8: 342e fffc              movew %fp@(-4),%d2
16dc: d242                   addw %d2,%d1
16de: 41ed fa32              lea %a5@(-1486),%a0
16e2: 43ed fa32              lea %a5@(-1486),%a1
16e6: 13b0 1000 0000         moveb %a0@(0,%d1:w),%a1@(0,%d0:w)
16ec: 7020                   moveq #32,%d0
16ee: 906e fffe              subw %fp@(-2),%d0
16f2: eb48                   lslw #5,%d0
16f4: 322e fffc              movew %fp@(-4),%d1
16f8: d041                   addw %d1,%d0
16fa: 43ed fa32              lea %a5@(-1486),%a1
16fe: 13ae fff5 0000         moveb %fp@(-11),%a1@(0,%d0:w)
1704: 526e fffc              addqw #1,%fp@(-4)
1708: 51cf ffa4              dbf %d7,0x16ae
170c: 2e1f                   movel %sp@+,%d7
170e: 526e fffe              addqw #1,%fp@(-2)
1712: 51cf ff8a              dbf %d7,0x169e
1716: 2e1f                   movel %sp@+,%d7
1718: 2f07                   movel %d7,%sp@-
171a: 7003                   moveq #3,%d0
171c: 7e30                   moveq #48,%d7
171e: 9e40                   subw %d0,%d7
1720: 6d00 0090              bltw 0x17b2
1724: 3d40 fffa              movew %d0,%fp@(-6)
1728: 2f07                   movel %d7,%sp@-
172a: 7000                   moveq #0,%d0
172c: 7e5f                   moveq #95,%d7
172e: 9e40                   subw %d0,%d7
1730: 6d00 0076              bltw 0x17a8
1734: 3d40 fff8              movew %d0,%fp@(-8)
1738: 302e fffa              movew %fp@(-6),%d0
173c: c1fc 0060              mulsw #96,%d0
1740: 322e fff8              movew %fp@(-8),%d1
1744: d041                   addw %d1,%d0
1746: 7200                   moveq #0,%d1
1748: 41ed d632              lea %a5@(-10702),%a0
174c: 1230 0000              moveb %a0@(0,%d0:w),%d1
1750: 3d41 fff2              movew %d1,%fp@(-14)
1754: 302e fffa              movew %fp@(-6),%d0
1758: c1fc 0060              mulsw #96,%d0
175c: 322e fff8              movew %fp@(-8),%d1
1760: d041                   addw %d1,%d0
1762: 7262                   moveq #98,%d1
1764: 926e fffa              subw %fp@(-6),%d1
1768: c3fc 0060              mulsw #96,%d1
176c: 342e fff8              movew %fp@(-8),%d2
1770: d242                   addw %d2,%d1
1772: 7400                   moveq #0,%d2
1774: 41ed d632              lea %a5@(-10702),%a0
1778: 1430 1000              moveb %a0@(0,%d1:w),%d2
177c: 43ed d632              lea %a5@(-10702),%a1
1780: 1382 0000              moveb %d2,%a1@(0,%d0:w)
1784: 7062                   moveq #98,%d0
1786: 906e fffa              subw %fp@(-6),%d0
178a: c1fc 0060              mulsw #96,%d0
178e: 322e fff8              movew %fp@(-8),%d1
1792: d041                   addw %d1,%d0
1794: 322e fff2              movew %fp@(-14),%d1
1798: 43ed d632              lea %a5@(-10702),%a1
179c: 1381 0000              moveb %d1,%a1@(0,%d0:w)
17a0: 526e fff8              addqw #1,%fp@(-8)
17a4: 51cf ff92              dbf %d7,0x1738
17a8: 2e1f                   movel %sp@+,%d7
17aa: 526e fffa              addqw #1,%fp@(-6)
17ae: 51cf ff78              dbf %d7,0x1728
17b2: 2e1f                   movel %sp@+,%d7
17b4: 7020                   moveq #32,%d0
17b6: 906d ab0c              subw %a5@(-21748),%d0
17ba: 3b40 ab0c              movew %d0,%a5@(-21748)
17be: 2f07                   movel %d7,%sp@-
17c0: 7020                   moveq #32,%d0
17c2: 3e3c 00e0              movew #224,%d7
17c6: 9e40                   subw %d0,%d7
17c8: 6d00 0038              bltw 0x1802
17cc: 3d40 fff6              movew %d0,%fp@(-10)
17d0: 302e fff6              movew %fp@(-10),%d0
17d4: c1fc 000e              mulsw #14,%d0
17d8: 322e fff6              movew %fp@(-10),%d1
17dc: c3fc 000e              mulsw #14,%d1
17e0: 7460                   moveq #96,%d2
17e2: 41ed b0e4              lea %a5@(-20252),%a0
17e6: 9470 1000              subw %a0@(0,%d1:w),%d2
17ea: e34a                   lslw #1,%d2
17ec: 41ed abce              lea %a5@(-21554),%a0
17f0: 43ed b0e4              lea %a5@(-20252),%a1
17f4: 33b0 2000 0000         movew %a0@(0,%d2:w),%a1@(0,%d0:w)
17fa: 526e fff6              addqw #1,%fp@(-10)
17fe: 51cf ffd0              dbf %d7,0x17d0
1802: 2e1f                   movel %sp@+,%d7
1804: 4e5e                   unlk %fp
1806: 4e75                   rts
1808: 0000 0000              orib #0,%d0

; ===== entry JT[162] A5+1330 =====
180c: 4e56 feae              linkw %fp,#-338
1810: 42ae ffbc              clrl %fp@(-68)
1814: 486e feb0              pea %fp@(-336)
1818: 2d5f ffc2              movel %sp@+,%fp@(-62)
181c: 487a 003e              pea %pc@(0x185c)
1820: 486e feb0              pea %fp@(-336)
1824: 3f3c 00ff              movew #255,%sp@-
1828: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:011a
182c: 3d6d 9fbc ffc6         movew %a5@(-24644),%fp@(-58)
1832: 1d7c 0001 ffca         moveb #1,%fp@(-54)
1838: 1d7c 0001 ffcb         moveb #1,%fp@(-53)
183e: 42ae ffcc              clrl %fp@(-52)
1842: 558f                   subql #2,%sp
1844: 486e ffb0              pea %fp@(-80)
1848: 4227                   clrb %sp@-
184a: 4ead 0092              jsr %a5@(146)   ; JT[14] -> CODE1:116e
184e: 3d5f feae              movew %sp@+,%fp@(-338)
1852: 3d6e ffc8 0008         movew %fp@(-56),%fp@(8)
1858: 4e5e                   unlk %fp
185a: 4e75                   rts
185c: 0a4c                   .short 0x0a4c
185e: 6576                   bcss 0x18d6
1860: 656c                   bcss 0x18ce
1862: 2044                   moveal %d4,%a0
1864: 6174                   bsrs 0x18da
1866: 6100 0000              bsrw 0x1868
186a: 0000 4e56              orib #86,%d0
186e: fec2                   .short 0xfec2
1870: 558f                   subql #2,%sp
1872: 4ead 0532              jsr %a5@(1330)   ; JT[162] -> CODE8:180c
1876: 3d5f fee2              movew %sp@+,%fp@(-286)
187a: 558f                   subql #2,%sp
187c: 3f2e fee2              movew %fp@(-286),%sp@-
1880: 3f3c 0001              movew #1,%sp@-
1884: 302e 0008              movew %fp@(8),%d0
1888: 5340                   subqw #1,%d0
188a: 48c0                   extl %d0
188c: 7209                   moveq #9,%d1
188e: e3a8                   lsll %d1,%d0
1890: 2f00                   movel %d0,%sp@-
1892: 4ead 00ea              jsr %a5@(234)   ; JT[25] -> CODE1:17bc
1896: 3d5f fffe              movew %sp@+,%fp@(-2)
189a: 598f                   subql #4,%sp
189c: 2f3c 0000 0200         movel #512,%sp@-
18a2: 4ead 004a              jsr %a5@(74)   ; JT[5] -> CODE1:0a96
18a6: 2d5f fef4              movel %sp@+,%fp@(-268)
18aa: 2d7c 0000 0200         movel #512,%fp@(-6)  [+fffa]
18b2: 558f                   subql #2,%sp
18b4: 3f2e fee2              movew %fp@(-286),%sp@-
18b8: 486e fffa              pea %fp@(-6)
18bc: 2f2e fef4              movel %fp@(-268),%sp@-
18c0: 4ead 00b2              jsr %a5@(178)   ; JT[18] -> CODE1:13ce
18c4: 3d5f fffe              movew %sp@+,%fp@(-2)
18c8: 2f07                   movel %d7,%sp@-
18ca: 7000                   moveq #0,%d0
18cc: 7e1f                   moveq #31,%d7
18ce: 9e40                   subw %d0,%d7
18d0: 6d00 003c              bltw 0x190e
18d4: 3d40 feee              movew %d0,%fp@(-274)
18d8: 2f07                   movel %d7,%sp@-
18da: 7000                   moveq #0,%d0
18dc: 7e1f                   moveq #31,%d7
18de: 9e40                   subw %d0,%d7
18e0: 6d00 0022              bltw 0x1904
18e4: 3d40 feec              movew %d0,%fp@(-276)
18e8: 302e feee              movew %fp@(-274),%d0
18ec: eb48                   lslw #5,%d0
18ee: 322e feec              movew %fp@(-276),%d1
18f2: d041                   addw %d1,%d0
18f4: 41ed fa32              lea %a5@(-1486),%a0
18f8: 4230 0000              clrb %a0@(0,%d0:w)
18fc: 526e feec              addqw #1,%fp@(-276)
1900: 51cf ffe6              dbf %d7,0x18e8
1904: 2e1f                   movel %sp@+,%d7
1906: 526e feee              addqw #1,%fp@(-274)
190a: 51cf ffcc              dbf %d7,0x18d8
190e: 2e1f                   movel %sp@+,%d7
1910: 2f07                   movel %d7,%sp@-
1912: 7020                   moveq #32,%d0
1914: 3e3c 00e0              movew #224,%d7
1918: 9e40                   subw %d0,%d7
191a: 6d00 001e              bltw 0x193a
191e: 3d40 feee              movew %d0,%fp@(-274)
1922: 302e feee              movew %fp@(-274),%d0
1926: c1fc 000e              mulsw #14,%d0
192a: 41ed b0de              lea %a5@(-20258),%a0
192e: 4230 0000              clrb %a0@(0,%d0:w)
1932: 526e feee              addqw #1,%fp@(-274)
1936: 51cf ffea              dbf %d7,0x1922
193a: 2e1f                   movel %sp@+,%d7
193c: 2f07                   movel %d7,%sp@-
193e: 7000                   moveq #0,%d0
1940: 7e5f                   moveq #95,%d7
1942: 9e40                   subw %d0,%d7
1944: 6d00 003e              bltw 0x1984
1948: 3d40 feee              movew %d0,%fp@(-274)
194c: 2f07                   movel %d7,%sp@-
194e: 7000                   moveq #0,%d0
1950: 7e5f                   moveq #95,%d7
1952: 9e40                   subw %d0,%d7
1954: 6d00 0024              bltw 0x197a
1958: 3d40 feec              movew %d0,%fp@(-276)
195c: 302e feee              movew %fp@(-274),%d0
1960: c1fc 0060              mulsw #96,%d0
1964: 322e feec              movew %fp@(-276),%d1
1968: d041                   addw %d1,%d0
196a: 41ed d632              lea %a5@(-10702),%a0
196e: 4230 0000              clrb %a0@(0,%d0:w)
1972: 526e feec              addqw #1,%fp@(-276)
1976: 51cf ffe4              dbf %d7,0x195c
197a: 2e1f                   movel %sp@+,%d7
197c: 526e feee              addqw #1,%fp@(-274)
1980: 51cf ffca              dbf %d7,0x194c
1984: 2e1f                   movel %sp@+,%d7
1986: 558f                   subql #2,%sp
1988: 2f2e fef4              movel %fp@(-268),%sp@-
198c: 3f3c 0004              movew #4,%sp@-
1990: 4ead 04c2              jsr %a5@(1218)   ; JT[148] -> CODE8:0014
1994: 3d5f fee6              movew %sp@+,%fp@(-282)
1998: 3f2e fee6              movew %fp@(-282),%sp@-
199c: 2f2e fef4              movel %fp@(-268),%sp@-
19a0: 4ead 04ca              jsr %a5@(1226)   ; JT[149] -> CODE8:04e8
19a4: 0c6e 001f 0008         cmpiw #31,%fp@(8)
19aa: 6600 0014              bnew 0x19c0
19ae: 422d fc74              clrb %a5@(-908)
19b2: 3f2d ae34              movew %a5@(-20940),%sp@-
19b6: 3f2d ae14              movew %a5@(-20972),%sp@-
19ba: 4267                   clrw %sp@-
19bc: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
19c0: 558f                   subql #2,%sp
19c2: 2f2e fef4              movel %fp@(-268),%sp@-
19c6: 3f3c 0001              movew #1,%sp@-
19ca: 4ead 04c2              jsr %a5@(1218)   ; JT[148] -> CODE8:0014
19ce: 3d5f fee4              movew %sp@+,%fp@(-284)
19d2: 558f                   subql #2,%sp
19d4: 2f2e fef4              movel %fp@(-268),%sp@-
19d8: 2f3c 0000 0010         movel #16,%sp@-
19de: a85d                   TRAP _BitTst
19e0: 4a1f                   tstb %sp@+
19e2: 6700 000e              beqw 0x19f2
19e6: 302e fee4              movew %fp@(-284),%d0
19ea: 0640 0100              addiw #256,%d0
19ee: 3d40 fee4              movew %d0,%fp@(-284)
19f2: 3f2e fee6              movew %fp@(-282),%sp@-
19f6: 3f2e fee4              movew %fp@(-284),%sp@-
19fa: 2f2e fef4              movel %fp@(-268),%sp@-
19fe: 4ead 04e2              jsr %a5@(1250)   ; JT[152] -> CODE8:0ef4
1a02: 1b7c 0001 ab05         moveb #1,%a5@(-21755)
1a08: 2f07                   movel %d7,%sp@-
1a0a: 7000                   moveq #0,%d0
1a0c: 7e1f                   moveq #31,%d7
1a0e: 9e40                   subw %d0,%d7
1a10: 6d00 0036              bltw 0x1a48
1a14: 3d40 feee              movew %d0,%fp@(-274)
1a18: 302e feee              movew %fp@(-274),%d0
1a1c: eb48                   lslw #5,%d0
1a1e: 43ed fa32              lea %a5@(-1486),%a1
1a22: 13bc 0016 0000         moveb #22,%a1@(0,%d0:w)
1a28: 302e feee              movew %fp@(-274),%d0
1a2c: e348                   lslw #1,%d0
1a2e: 41ed ae10              lea %a5@(-20976),%a0
1a32: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1a36: 4267                   clrw %sp@-
1a38: 3f3c 00fd              movew #253,%sp@-
1a3c: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
1a40: 526e feee              addqw #1,%fp@(-274)
1a44: 51cf ffd2              dbf %d7,0x1a18
1a48: 2e1f                   movel %sp@+,%d7
1a4a: 558f                   subql #2,%sp
1a4c: 2f2e fef4              movel %fp@(-268),%sp@-
1a50: 2f3c 0000 0008         movel #8,%sp@-
1a56: a85d                   TRAP _BitTst
1a58: 4a1f                   tstb %sp@+
1a5a: 57c0                   seq %d0
1a5c: 4400                   negb %d0
1a5e: 1b40 ab04              moveb %d0,%a5@(-21756)
1a62: 4a2d ab04              tstb %a5@(-21756)
1a66: 6700 0042              beqw 0x1aaa
1a6a: 2f07                   movel %d7,%sp@-
1a6c: 7001                   moveq #1,%d0
1a6e: 7e1f                   moveq #31,%d7
1a70: 9e40                   subw %d0,%d7
1a72: 6d00 0034              bltw 0x1aa8
1a76: 3d40 feee              movew %d0,%fp@(-274)
1a7a: 302e feee              movew %fp@(-274),%d0
1a7e: 43ed fa32              lea %a5@(-1486),%a1
1a82: 13bc 0016 0000         moveb #22,%a1@(0,%d0:w)
1a88: 4267                   clrw %sp@-
1a8a: 302e feee              movew %fp@(-274),%d0
1a8e: e348                   lslw #1,%d0
1a90: 41ed ae10              lea %a5@(-20976),%a0
1a94: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1a98: 3f3c 00fd              movew #253,%sp@-
1a9c: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
1aa0: 526e feee              addqw #1,%fp@(-274)
1aa4: 51cf ffd4              dbf %d7,0x1a7a
1aa8: 2e1f                   movel %sp@+,%d7
1aaa: 0c6e 0007 0008         cmpiw #7,%fp@(8)
1ab0: 6f00 0136              blew 0x1be8
1ab4: 558f                   subql #2,%sp
1ab6: a861                   TRAP _Random
1ab8: 301f                   movew %sp@+,%d0
1aba: e208                   lsrb #1,%d0
1abc: 6400 0006              bccw 0x1ac4
1ac0: 4ead 0522              jsr %a5@(1314)   ; JT[160] -> CODE8:1508
1ac4: 558f                   subql #2,%sp
1ac6: a861                   TRAP _Random
1ac8: 301f                   movew %sp@+,%d0
1aca: e208                   lsrb #1,%d0
1acc: 6400 0006              bccw 0x1ad4
1ad0: 4ead 052a              jsr %a5@(1322)   ; JT[161] -> CODE8:168a
1ad4: 4a2d a1f4              tstb %a5@(-24076)
1ad8: 6700 008c              beqw 0x1b66
1adc: 558f                   subql #2,%sp
1ade: a861                   TRAP _Random
1ae0: 301f                   movew %sp@+,%d0
1ae2: 0240 001f              andiw #31,%d0
1ae6: 3d40 feee              movew %d0,%fp@(-274)
1aea: 558f                   subql #2,%sp
1aec: a861                   TRAP _Random
1aee: 301f                   movew %sp@+,%d0
1af0: 0240 001f              andiw #31,%d0
1af4: 3d40 feec              movew %d0,%fp@(-276)
1af8: 302e feee              movew %fp@(-274),%d0
1afc: e348                   lslw #1,%d0
1afe: 41ed ae10              lea %a5@(-20976),%a0
1b02: 3230 0000              movew %a0@(0,%d0:w),%d1
1b06: c3fc 0060              mulsw #96,%d1
1b0a: 302e feec              movew %fp@(-276),%d0
1b0e: e348                   lslw #1,%d0
1b10: 41ed ae10              lea %a5@(-20976),%a0
1b14: 3430 0000              movew %a0@(0,%d0:w),%d2
1b18: d242                   addw %d2,%d1
1b1a: 7000                   moveq #0,%d0
1b1c: 41ed d632              lea %a5@(-10702),%a0
1b20: 1030 1000              moveb %a0@(0,%d1:w),%d0
1b24: 4a40                   tstw %d0
1b26: 6600 ffb4              bnew 0x1adc
1b2a: 302e feee              movew %fp@(-274),%d0
1b2e: e348                   lslw #1,%d0
1b30: 41ed ae10              lea %a5@(-20976),%a0
1b34: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1b38: 302e feec              movew %fp@(-276),%d0
1b3c: e348                   lslw #1,%d0
1b3e: 41ed ae10              lea %a5@(-20976),%a0
1b42: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1b46: 558f                   subql #2,%sp
1b48: a861                   TRAP _Random
1b4a: 301f                   movew %sp@+,%d0
1b4c: 4a40                   tstw %d0
1b4e: 6a02                   bpls 0x1b52
1b50: 4440                   negw %d0
1b52: 48c0                   extl %d0
1b54: 81fc 0006              divsw #6,%d0
1b58: 4840                   swap %d0
1b5a: 0640 000a              addiw #10,%d0
1b5e: 5240                   addqw #1,%d0
1b60: 3f00                   movew %d0,%sp@-
1b62: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
1b66: 558f                   subql #2,%sp
1b68: a861                   TRAP _Random
1b6a: 301f                   movew %sp@+,%d0
1b6c: 0240 0003              andiw #3,%d0
1b70: 4a40                   tstw %d0
1b72: 6600 0074              bnew 0x1be8
1b76: 558f                   subql #2,%sp
1b78: a861                   TRAP _Random
1b7a: 301f                   movew %sp@+,%d0
1b7c: 0240 001f              andiw #31,%d0
1b80: 3d40 feee              movew %d0,%fp@(-274)
1b84: 558f                   subql #2,%sp
1b86: a861                   TRAP _Random
1b88: 301f                   movew %sp@+,%d0
1b8a: 0240 001f              andiw #31,%d0
1b8e: 3d40 feec              movew %d0,%fp@(-276)
1b92: 302e feee              movew %fp@(-274),%d0
1b96: e348                   lslw #1,%d0
1b98: 41ed ae10              lea %a5@(-20976),%a0
1b9c: 3230 0000              movew %a0@(0,%d0:w),%d1
1ba0: c3fc 0060              mulsw #96,%d1
1ba4: 302e feec              movew %fp@(-276),%d0
1ba8: e348                   lslw #1,%d0
1baa: 41ed ae10              lea %a5@(-20976),%a0
1bae: 3430 0000              movew %a0@(0,%d0:w),%d2
1bb2: d242                   addw %d2,%d1
1bb4: 7000                   moveq #0,%d0
1bb6: 41ed d632              lea %a5@(-10702),%a0
1bba: 1030 1000              moveb %a0@(0,%d1:w),%d0
1bbe: 4a40                   tstw %d0
1bc0: 6600 ffb4              bnew 0x1b76
1bc4: 302e feee              movew %fp@(-274),%d0
1bc8: e348                   lslw #1,%d0
1bca: 41ed ae10              lea %a5@(-20976),%a0
1bce: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1bd2: 302e feec              movew %fp@(-276),%d0
1bd6: e348                   lslw #1,%d0
1bd8: 41ed ae10              lea %a5@(-20976),%a0
1bdc: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1be0: 3f3c 0009              movew #9,%sp@-
1be4: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
1be8: 4ead 0502              jsr %a5@(1282)   ; JT[156] -> CODE8:10a4
1bec: 2f07                   movel %d7,%sp@-
1bee: 7000                   moveq #0,%d0
1bf0: 7e1f                   moveq #31,%d7
1bf2: 9e40                   subw %d0,%d7
1bf4: 6d00 006e              bltw 0x1c64
1bf8: 3d40 fef2              movew %d0,%fp@(-270)
1bfc: 2f07                   movel %d7,%sp@-
1bfe: 7000                   moveq #0,%d0
1c00: 7e1f                   moveq #31,%d7
1c02: 9e40                   subw %d0,%d7
1c04: 6d00 0054              bltw 0x1c5a
1c08: 3d40 fef0              movew %d0,%fp@(-272)
1c0c: 302e fef2              movew %fp@(-270),%d0
1c10: eb48                   lslw #5,%d0
1c12: 322e fef0              movew %fp@(-272),%d1
1c16: d041                   addw %d1,%d0
1c18: 41ed fa32              lea %a5@(-1486),%a0
1c1c: 1230 0000              moveb %a0@(0,%d0:w),%d1
1c20: 4881                   extw %d1
1c22: 3f01                   movew %d1,%sp@-
1c24: 486e fec2              pea %fp@(-318)
1c28: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1c2c: 486e fec2              pea %fp@(-318)
1c30: 4267                   clrw %sp@-
1c32: 3f3c 0007              movew #7,%sp@-
1c36: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
1c3a: 486e fec2              pea %fp@(-318)
1c3e: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
1c42: 6700 000e              beqw 0x1c52
1c46: 3f2e fef2              movew %fp@(-270),%sp@-
1c4a: 3f2e fef0              movew %fp@(-272),%sp@-
1c4e: 4ead 044a              jsr %a5@(1098)   ; JT[133] -> CODE7:15b2
1c52: 526e fef0              addqw #1,%fp@(-272)
1c56: 51cf ffb4              dbf %d7,0x1c0c
1c5a: 2e1f                   movel %sp@+,%d7
1c5c: 526e fef2              addqw #1,%fp@(-270)
1c60: 51cf ff9a              dbf %d7,0x1bfc
1c64: 2e1f                   movel %sp@+,%d7
1c66: 4ead 0512              jsr %a5@(1298)   ; JT[158] -> CODE8:1284
1c6a: 558f                   subql #2,%sp
1c6c: 3f2e fee2              movew %fp@(-286),%sp@-
1c70: 4ead 00aa              jsr %a5@(170)   ; JT[17] -> CODE1:13b2
1c74: 3d5f fffe              movew %sp@+,%fp@(-2)
1c78: 4e5e                   unlk %fp
1c7a: 205f                   moveal %sp@+,%a0
1c7c: 548f                   addql #2,%sp
1c7e: 4ed0                   jmp %a0@

; ===== entry JT[145] A5+1194 =====
1c80: 4e56 feae              linkw %fp,#-338
1c84: 48e7 1020              moveml %d3/%a2,%sp@-
1c88: 0c6e 0008 0008         cmpiw #8,%fp@(8)
1c8e: 6c00 000c              bgew 0x1c9c
1c92: 3d6e 0008 fef0         movew %fp@(8),%fp@(-272)
1c98: 6000 001e              braw 0x1cb8
1c9c: 302e 0008              movew %fp@(8),%d0
1ca0: 5140                   subqw #8,%d0
1ca2: 48c0                   extl %d0
1ca4: 81fc 006e              divsw #110,%d0
1ca8: 4840                   swap %d0
1caa: 5040                   addqw #8,%d0
1cac: e348                   lslw #1,%d0
1cae: 41ed af3a              lea %a5@(-20678),%a0
1cb2: 3d70 0000 fef0         movew %a0@(0,%d0:w),%fp@(-272)
1cb8: 3f2e fef0              movew %fp@(-272),%sp@-
1cbc: 486e fece              pea %fp@(-306)
1cc0: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1cc4: 486e fece              pea %fp@(-306)
1cc8: 3f3c 0021              movew #33,%sp@-
1ccc: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1cd0: 486e fece              pea %fp@(-306)
1cd4: 3f3c 0036              movew #54,%sp@-
1cd8: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1cdc: 486e fece              pea %fp@(-306)
1ce0: 3f3c 0051              movew #81,%sp@-
1ce4: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1ce8: 486e fece              pea %fp@(-306)
1cec: 3f3c 0063              movew #99,%sp@-
1cf0: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1cf4: 486e fece              pea %fp@(-306)
1cf8: 3f3c 0073              movew #115,%sp@-
1cfc: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1d00: 486e fece              pea %fp@(-306)
1d04: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
1d08: 56c0                   sne %d0
1d0a: 4400                   negb %d0
1d0c: 3f2e fef0              movew %fp@(-272),%sp@-
1d10: 486e feae              pea %fp@(-338)
1d14: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1d18: 486e feae              pea %fp@(-338)
1d1c: 3f3c 0001              movew #1,%sp@-
1d20: 3f3c 0075              movew #117,%sp@-
1d24: 2600                   movel %d0,%d3
1d26: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
1d2a: 486e feae              pea %fp@(-338)
1d2e: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
1d32: 57c0                   seq %d0
1d34: 4400                   negb %d0
1d36: 8600                   orb %d0,%d3
1d38: 6700 0020              beqw 0x1d5a
1d3c: 558f                   subql #2,%sp
1d3e: a861                   TRAP _Random
1d40: 301f                   movew %sp@+,%d0
1d42: 4a40                   tstw %d0
1d44: 6a02                   bpls 0x1d48
1d46: 4440                   negw %d0
1d48: 48c0                   extl %d0
1d4a: 81fc 0071              divsw #113,%d0
1d4e: 4840                   swap %d0
1d50: 5a40                   addqw #5,%d0
1d52: 3d40 fef0              movew %d0,%fp@(-272)
1d56: 6000 ff60              braw 0x1cb8
1d5a: 3f2e fef0              movew %fp@(-272),%sp@-
1d5e: 4ead 053a              jsr %a5@(1338)   ; JT[163] -> CODE8:186c
1d62: 302e fef0              movew %fp@(-272),%d0
1d66: 5340                   subqw #1,%d0
1d68: 48c0                   extl %d0
1d6a: 81fc 0008              divsw #8,%d0
1d6e: 4840                   swap %d0
1d70: 3f00                   movew %d0,%sp@-
1d72: 4ead 0222              jsr %a5@(546)   ; JT[64] -> CODE5:0068
1d76: 302e fef0              movew %fp@(-272),%d0
1d7a: 5340                   subqw #1,%d0
1d7c: 48c0                   extl %d0
1d7e: 81fc 0004              divsw #4,%d0
1d82: 48c0                   extl %d0
1d84: 81fc 0006              divsw #6,%d0
1d88: 4840                   swap %d0
1d8a: 3f00                   movew %d0,%sp@-
1d8c: 4ead 022a              jsr %a5@(554)   ; JT[65] -> CODE5:0294
1d90: 486d ab06              pea %a5@(-21754)
1d94: 302d ab0c              movew %a5@(-21748),%d0
1d98: 5d40                   subqw #6,%d0
1d9a: 0240 001f              andiw #31,%d0
1d9e: e348                   lslw #1,%d0
1da0: 41ed ae10              lea %a5@(-20976),%a0
1da4: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1da8: 302d ab0a              movew %a5@(-21750),%d0
1dac: 5d40                   subqw #6,%d0
1dae: 0240 001f              andiw #31,%d0
1db2: e348                   lslw #1,%d0
1db4: 41ed ae10              lea %a5@(-20976),%a0
1db8: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1dbc: a880                   TRAP _SetPt
1dbe: 0c6d 0006 ab0c         cmpiw #6,%a5@(-21748)
1dc4: 5dc0                   slt %d0
1dc6: 4400                   negb %d0
1dc8: c02d ab04              andb %a5@(-21756),%d0
1dcc: 6700 0006              beqw 0x1dd4
1dd0: 426d ab08              clrw %a5@(-21752)
1dd4: 0c6d 0019 ab0c         cmpiw #25,%a5@(-21748)
1dda: 5ec0                   sgt %d0
1ddc: 4400                   negb %d0
1dde: c02d ab04              andb %a5@(-21756),%d0
1de2: 6700 0008              beqw 0x1dec
1de6: 3b7c 0039 ab08         movew #57,%a5@(-21752)
1dec: 0c6d 0006 ab0a         cmpiw #6,%a5@(-21750)
1df2: 5dc0                   slt %d0
1df4: 4400                   negb %d0
1df6: c02d ab05              andb %a5@(-21755),%d0
1dfa: 6700 0006              beqw 0x1e02
1dfe: 426d ab06              clrw %a5@(-21754)
1e02: 0c6d 0019 ab0a         cmpiw #25,%a5@(-21750)
1e08: 5ec0                   sgt %d0
1e0a: 4400                   negb %d0
1e0c: c02d ab05              andb %a5@(-21755),%d0
1e10: 6700 0008              beqw 0x1e1a
1e14: 3b7c 0039 ab06         movew #57,%a5@(-21754)
1e1a: 2f07                   movel %d7,%sp@-
1e1c: 7001                   moveq #1,%d0
1e1e: 7e10                   moveq #16,%d7
1e20: 9e40                   subw %d0,%d7
1e22: 6d00 001e              bltw 0x1e42
1e26: 3d40 fff6              movew %d0,%fp@(-10)
1e2a: 302e fff6              movew %fp@(-10),%d0
1e2e: c1fc 000c              mulsw #12,%d0
1e32: 41ed b020              lea %a5@(-20448),%a0
1e36: 4230 0000              clrb %a0@(0,%d0:w)
1e3a: 526e fff6              addqw #1,%fp@(-10)
1e3e: 51cf ffea              dbf %d7,0x1e2a
1e42: 2e1f                   movel %sp@+,%d7
1e44: 4a2d a401              tstb %a5@(-23551)
1e48: 6700 004c              beqw 0x1e96
1e4c: 45ed a3fe              lea %a5@(-23554),%a2
1e50: 486a 001a              pea %a2@(26)
1e54: 302d ab0c              movew %a5@(-21748),%d0
1e58: e348                   lslw #1,%d0
1e5a: 41ed ae10              lea %a5@(-20976),%a0
1e5e: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1e62: 302d ab0a              movew %a5@(-21750),%d0
1e66: e348                   lslw #1,%d0
1e68: 41ed ae10              lea %a5@(-20976),%a0
1e6c: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1e70: a880                   TRAP _SetPt
1e72: 302d ab0c              movew %a5@(-21748),%d0
1e76: e348                   lslw #1,%d0
1e78: 41ed ae10              lea %a5@(-20976),%a0
1e7c: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1e80: 302d ab0a              movew %a5@(-21750),%d0
1e84: e348                   lslw #1,%d0
1e86: 41ed ae10              lea %a5@(-20976),%a0
1e8a: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1e8e: 3f3c 00fe              movew #254,%sp@-
1e92: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
1e96: 4a2d a427              tstb %a5@(-23513)
1e9a: 6700 0110              beqw 0x1fac
1e9e: 45ed a424              lea %a5@(-23516),%a2
1ea2: 4a2d a401              tstb %a5@(-23551)
1ea6: 6700 00d2              beqw 0x1f7a
1eaa: 1d7c 0003 feef         moveb #3,%fp@(-273)
1eb0: 102e feef              moveb %fp@(-273),%d0
1eb4: 4880                   extw %d0
1eb6: 41ed bd94              lea %a5@(-17004),%a0
1eba: 1d70 0000 feef         moveb %a0@(0,%d0:w),%fp@(-273)
1ec0: 0c2e 0003 feef         cmpib #3,%fp@(-273)
1ec6: 57c0                   seq %d0
1ec8: 4400                   negb %d0
1eca: 558f                   subql #2,%sp
1ecc: 122e feef              moveb %fp@(-273),%d1
1ed0: 4881                   extw %d1
1ed2: e549                   lslw #2,%d1
1ed4: 342d ab0c              movew %a5@(-21748),%d2
1ed8: 41ed af0a              lea %a5@(-20726),%a0
1edc: d470 1000              addw %a0@(0,%d1:w),%d2
1ee0: 0242 001f              andiw #31,%d2
1ee4: e34a                   lslw #1,%d2
1ee6: 41ed ae10              lea %a5@(-20976),%a0
1eea: 3f30 2000              movew %a0@(0,%d2:w),%sp@-
1eee: 122e feef              moveb %fp@(-273),%d1
1ef2: 4881                   extw %d1
1ef4: e549                   lslw #2,%d1
1ef6: 342d ab0a              movew %a5@(-21750),%d2
1efa: 41ed af08              lea %a5@(-20728),%a0
1efe: d470 1000              addw %a0@(0,%d1:w),%d2
1f02: 0242 001f              andiw #31,%d2
1f06: e34a                   lslw #1,%d2
1f08: 41ed ae10              lea %a5@(-20976),%a0
1f0c: 3f30 2000              movew %a0@(0,%d2:w),%sp@-
1f10: 2600                   movel %d0,%d3
1f12: 4ead 0412              jsr %a5@(1042)   ; JT[126] -> CODE7:0014
1f16: 861f                   orb %sp@+,%d3
1f18: 6700 ff96              beqw 0x1eb0
1f1c: 486a 001a              pea %a2@(26)
1f20: 102e feef              moveb %fp@(-273),%d0
1f24: 4880                   extw %d0
1f26: e548                   lslw #2,%d0
1f28: 322d ab0c              movew %a5@(-21748),%d1
1f2c: 41ed af0a              lea %a5@(-20726),%a0
1f30: d270 0000              addw %a0@(0,%d0:w),%d1
1f34: 0241 001f              andiw #31,%d1
1f38: e349                   lslw #1,%d1
1f3a: 41ed ae10              lea %a5@(-20976),%a0
1f3e: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
1f42: 102e feef              moveb %fp@(-273),%d0
1f46: 4880                   extw %d0
1f48: e548                   lslw #2,%d0
1f4a: 322d ab0a              movew %a5@(-21750),%d1
1f4e: 41ed af08              lea %a5@(-20728),%a0
1f52: d270 0000              addw %a0@(0,%d0:w),%d1
1f56: 0241 001f              andiw #31,%d1
1f5a: e349                   lslw #1,%d1
1f5c: 41ed ae10              lea %a5@(-20976),%a0
1f60: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
1f64: a880                   TRAP _SetPt
1f66: 3f2a 001c              movew %a2@(28),%sp@-
1f6a: 3f2a 001a              movew %a2@(26),%sp@-
1f6e: 3f3c 00ff              movew #255,%sp@-
1f72: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
1f76: 6000 0034              braw 0x1fac
1f7a: 486a 001a              pea %a2@(26)
1f7e: 302d ab0c              movew %a5@(-21748),%d0
1f82: e348                   lslw #1,%d0
1f84: 41ed ae10              lea %a5@(-20976),%a0
1f88: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1f8c: 302d ab0a              movew %a5@(-21750),%d0
1f90: e348                   lslw #1,%d0
1f92: 41ed ae10              lea %a5@(-20976),%a0
1f96: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1f9a: a880                   TRAP _SetPt
1f9c: 3f2a 001c              movew %a2@(28),%sp@-
1fa0: 3f2a 001a              movew %a2@(26),%sp@-
1fa4: 3f3c 00ff              movew #255,%sp@-
1fa8: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
1fac: 4cdf 0408              moveml %sp@+,%d3/%a2
1fb0: 4e5e                   unlk %fp
1fb2: 205f                   moveal %sp@+,%a0
1fb4: 548f                   addql #2,%sp
1fb6: 4ed0                   jmp %a0@

; ===== entry JT[146] A5+1202 =====
1fb8: 4e56 feee              linkw %fp,#-274
1fbc: 48e7 1020              moveml %d3/%a2,%sp@-
1fc0: 558f                   subql #2,%sp
1fc2: a861                   TRAP _Random
1fc4: 301f                   movew %sp@+,%d0
1fc6: 4a40                   tstw %d0
1fc8: 6a02                   bpls 0x1fcc
1fca: 4440                   negw %d0
1fcc: 48c0                   extl %d0
1fce: 81fc 000a              divsw #10,%d0
1fd2: 4840                   swap %d0
1fd4: 0640 0076              addiw #118,%d0
1fd8: 3d40 fef0              movew %d0,%fp@(-272)
1fdc: 3f2e fef0              movew %fp@(-272),%sp@-
1fe0: 4ead 053a              jsr %a5@(1338)   ; JT[163] -> CODE8:186c
1fe4: 486d ab06              pea %a5@(-21754)
1fe8: 302d ab0c              movew %a5@(-21748),%d0
1fec: 5d40                   subqw #6,%d0
1fee: 0240 001f              andiw #31,%d0
1ff2: e348                   lslw #1,%d0
1ff4: 41ed ae10              lea %a5@(-20976),%a0
1ff8: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1ffc: 302d ab0a              movew %a5@(-21750),%d0
2000: 5d40                   subqw #6,%d0
2002: 0240 001f              andiw #31,%d0
2006: e348                   lslw #1,%d0
2008: 41ed ae10              lea %a5@(-20976),%a0
200c: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
2010: a880                   TRAP _SetPt
2012: 0c6d 0006 ab0c         cmpiw #6,%a5@(-21748)
2018: 5dc0                   slt %d0
201a: 4400                   negb %d0
201c: c02d ab04              andb %a5@(-21756),%d0
2020: 6700 0006              beqw 0x2028
2024: 426d ab08              clrw %a5@(-21752)
2028: 0c6d 0019 ab0c         cmpiw #25,%a5@(-21748)
202e: 5ec0                   sgt %d0
2030: 4400                   negb %d0
2032: c02d ab04              andb %a5@(-21756),%d0
2036: 6700 0008              beqw 0x2040
203a: 3b7c 0039 ab08         movew #57,%a5@(-21752)
2040: 0c6d 0006 ab0a         cmpiw #6,%a5@(-21750)
2046: 5dc0                   slt %d0
2048: 4400                   negb %d0
204a: c02d ab05              andb %a5@(-21755),%d0
204e: 6700 0006              beqw 0x2056
2052: 426d ab06              clrw %a5@(-21754)
2056: 0c6d 0019 ab0a         cmpiw #25,%a5@(-21750)
205c: 5ec0                   sgt %d0
205e: 4400                   negb %d0
2060: c02d ab05              andb %a5@(-21755),%d0
2064: 6700 0008              beqw 0x206e
2068: 3b7c 0039 ab06         movew #57,%a5@(-21754)
206e: 2f07                   movel %d7,%sp@-
2070: 7001                   moveq #1,%d0
2072: 7e10                   moveq #16,%d7
2074: 9e40                   subw %d0,%d7
2076: 6d00 001e              bltw 0x2096
207a: 3d40 fff6              movew %d0,%fp@(-10)
207e: 302e fff6              movew %fp@(-10),%d0
2082: c1fc 000c              mulsw #12,%d0
2086: 41ed b020              lea %a5@(-20448),%a0
208a: 4230 0000              clrb %a0@(0,%d0:w)
208e: 526e fff6              addqw #1,%fp@(-10)
2092: 51cf ffea              dbf %d7,0x207e
2096: 2e1f                   movel %sp@+,%d7
2098: 4a2d a401              tstb %a5@(-23551)
209c: 6700 004c              beqw 0x20ea
20a0: 45ed a3fe              lea %a5@(-23554),%a2
20a4: 486a 001a              pea %a2@(26)
20a8: 302d ab0c              movew %a5@(-21748),%d0
20ac: e348                   lslw #1,%d0
20ae: 41ed ae10              lea %a5@(-20976),%a0
20b2: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
20b6: 302d ab0a              movew %a5@(-21750),%d0
20ba: e348                   lslw #1,%d0
20bc: 41ed ae10              lea %a5@(-20976),%a0
20c0: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
20c4: a880                   TRAP _SetPt
20c6: 302d ab0c              movew %a5@(-21748),%d0
20ca: e348                   lslw #1,%d0
20cc: 41ed ae10              lea %a5@(-20976),%a0
20d0: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
20d4: 302d ab0a              movew %a5@(-21750),%d0
20d8: e348                   lslw #1,%d0
20da: 41ed ae10              lea %a5@(-20976),%a0
20de: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
20e2: 3f3c 00fe              movew #254,%sp@-
20e6: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
20ea: 4a2d a427              tstb %a5@(-23513)
20ee: 6700 0110              beqw 0x2200
20f2: 45ed a424              lea %a5@(-23516),%a2
20f6: 4a2d a401              tstb %a5@(-23551)
20fa: 6700 00d2              beqw 0x21ce
20fe: 1d7c 0003 feef         moveb #3,%fp@(-273)
2104: 102e feef              moveb %fp@(-273),%d0
2108: 4880                   extw %d0
210a: 41ed bd94              lea %a5@(-17004),%a0
210e: 1d70 0000 feef         moveb %a0@(0,%d0:w),%fp@(-273)
2114: 0c2e 0003 feef         cmpib #3,%fp@(-273)
211a: 57c0                   seq %d0
211c: 4400                   negb %d0
211e: 558f                   subql #2,%sp
2120: 122e feef              moveb %fp@(-273),%d1
2124: 4881                   extw %d1
2126: e549                   lslw #2,%d1
2128: 342d ab0c              movew %a5@(-21748),%d2
212c: 41ed af0a              lea %a5@(-20726),%a0
2130: d470 1000              addw %a0@(0,%d1:w),%d2
2134: 0242 001f              andiw #31,%d2
2138: e34a                   lslw #1,%d2
213a: 41ed ae10              lea %a5@(-20976),%a0
213e: 3f30 2000              movew %a0@(0,%d2:w),%sp@-
2142: 122e feef              moveb %fp@(-273),%d1
2146: 4881                   extw %d1
2148: e549                   lslw #2,%d1
214a: 342d ab0a              movew %a5@(-21750),%d2
214e: 41ed af08              lea %a5@(-20728),%a0
2152: d470 1000              addw %a0@(0,%d1:w),%d2
2156: 0242 001f              andiw #31,%d2
215a: e34a                   lslw #1,%d2
215c: 41ed ae10              lea %a5@(-20976),%a0
2160: 3f30 2000              movew %a0@(0,%d2:w),%sp@-
2164: 2600                   movel %d0,%d3
2166: 4ead 0412              jsr %a5@(1042)   ; JT[126] -> CODE7:0014
216a: 861f                   orb %sp@+,%d3
216c: 6700 ff96              beqw 0x2104
2170: 486a 001a              pea %a2@(26)
2174: 102e feef              moveb %fp@(-273),%d0
2178: 4880                   extw %d0
217a: e548                   lslw #2,%d0
217c: 322d ab0c              movew %a5@(-21748),%d1
2180: 41ed af0a              lea %a5@(-20726),%a0
2184: d270 0000              addw %a0@(0,%d0:w),%d1
2188: 0241 001f              andiw #31,%d1
218c: e349                   lslw #1,%d1
218e: 41ed ae10              lea %a5@(-20976),%a0
2192: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
2196: 102e feef              moveb %fp@(-273),%d0
219a: 4880                   extw %d0
219c: e548                   lslw #2,%d0
219e: 322d ab0a              movew %a5@(-21750),%d1
21a2: 41ed af08              lea %a5@(-20728),%a0
21a6: d270 0000              addw %a0@(0,%d0:w),%d1
21aa: 0241 001f              andiw #31,%d1
21ae: e349                   lslw #1,%d1
21b0: 41ed ae10              lea %a5@(-20976),%a0
21b4: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
21b8: a880                   TRAP _SetPt
21ba: 3f2a 001c              movew %a2@(28),%sp@-
21be: 3f2a 001a              movew %a2@(26),%sp@-
21c2: 3f3c 00ff              movew #255,%sp@-
21c6: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
21ca: 6000 0034              braw 0x2200
21ce: 486a 001a              pea %a2@(26)
21d2: 302d ab0c              movew %a5@(-21748),%d0
21d6: e348                   lslw #1,%d0
21d8: 41ed ae10              lea %a5@(-20976),%a0
21dc: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
21e0: 302d ab0a              movew %a5@(-21750),%d0
21e4: e348                   lslw #1,%d0
21e6: 41ed ae10              lea %a5@(-20976),%a0
21ea: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
21ee: a880                   TRAP _SetPt
21f0: 3f2a 001c              movew %a2@(28),%sp@-
21f4: 3f2a 001a              movew %a2@(26),%sp@-
21f8: 3f3c 00ff              movew #255,%sp@-
21fc: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
2200: 4cdf 0408              moveml %sp@+,%d3/%a2
2204: 4e5e                   unlk %fp
2206: 4e75                   rts