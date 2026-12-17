; CODE 2  size 13194  MacsBug names: 

; ===== entry JT[49] A5+426 =====
0004: 4e56 ffce              linkw %fp,#-50
0008: 48e7 1000              moveml %d3,%sp@-
000c: 2f3c 0001 36b8         movel #79544,%sp@-
0012: 4ead 004a              jsr %a5@(74)   ; JT[5] -> CODE1:07dc
0016: 598f                   subql #4,%sp
0018: 2f3c 0000 0140         movel #320,%sp@-
001e: 4ead 0052              jsr %a5@(82)   ; JT[6] -> CODE1:0a96
0022: 2b5f abf6              movel %sp@+,%a5@(-21514)
0026: 598f                   subql #4,%sp
0028: 2f3c 0000 0140         movel #320,%sp@-
002e: 4ead 0052              jsr %a5@(82)   ; JT[6] -> CODE1:0a96
0032: 2b5f abf2              movel %sp@+,%a5@(-21518)
0036: 598f                   subql #4,%sp
0038: 2f3c 0000 0480         movel #1152,%sp@-
003e: 4ead 0052              jsr %a5@(82)   ; JT[6] -> CODE1:0a96
0042: 2b5f d60a              movel %sp@+,%a5@(-10742)
0046: 598f                   subql #4,%sp
0048: 2f3c 0000 0480         movel #1152,%sp@-
004e: 4ead 0052              jsr %a5@(82)   ; JT[6] -> CODE1:0a96
0052: 2b5f d5d6              movel %sp@+,%a5@(-10794)
0056: 598f                   subql #4,%sp
0058: 2f3c 0000 0d38         movel #3384,%sp@-
005e: 4ead 0052              jsr %a5@(82)   ; JT[6] -> CODE1:0a96
0062: 2b5f aaf6              movel %sp@+,%a5@(-21770)
0066: 2f07                   movel %d7,%sp@-
0068: 7001                   moveq #1,%d0
006a: 7e02                   moveq #2,%d7
006c: 9e40                   subw %d0,%d7
006e: 6d00 004a              bltw 0xba
0072: 3d40 fff0              movew %d0,%fp@(-16)
0076: 302e fff0              movew %fp@(-16),%d0
007a: c1fc 016c              mulsw #364,%d0
007e: 598f                   subql #4,%sp
0080: 2f3c 0000 1000         movel #4096,%sp@-
0086: 2600                   movel %d0,%d3
0088: 4ead 0052              jsr %a5@(82)   ; JT[6] -> CODE1:0a96
008c: 43ed a6ce              lea %a5@(-22834),%a1
0090: 239f 3000              movel %sp@+,%a1@(0,%d3:w)
0094: 302e fff0              movew %fp@(-16),%d0
0098: c1fc 016c              mulsw #364,%d0
009c: 598f                   subql #4,%sp
009e: 2f3c 0000 1000         movel #4096,%sp@-
00a4: 2600                   movel %d0,%d3
00a6: 4ead 0052              jsr %a5@(82)   ; JT[6] -> CODE1:0a96
00aa: 43ed a3f6              lea %a5@(-23562),%a1
00ae: 239f 3000              movel %sp@+,%a1@(0,%d3:w)
00b2: 526e fff0              addqw #1,%fp@(-16)
00b6: 51cf ffbe              dbf %d7,0x76
00ba: 2e1f                   movel %sp@+,%d7
00bc: 598f                   subql #4,%sp
00be: 2f3c 0000 1c00         movel #7168,%sp@-
00c4: 4ead 0052              jsr %a5@(82)   ; JT[6] -> CODE1:0a96
00c8: 2b5f d46e              movel %sp@+,%a5@(-11154)
00cc: 598f                   subql #4,%sp
00ce: 2f3c 0000 1c00         movel #7168,%sp@-
00d4: 4ead 0052              jsr %a5@(82)   ; JT[6] -> CODE1:0a96
00d8: 2b5f d2ce              movel %sp@+,%a5@(-11570)
00dc: 2f07                   movel %d7,%sp@-
00de: 7001                   moveq #1,%d0
00e0: 7e06                   moveq #6,%d7
00e2: 9e00                   subb %d0,%d7
00e4: 6d00 0050              bltw 0x136
00e8: 1d40 fff6              moveb %d0,%fp@(-10)
00ec: 102e fff6              moveb %fp@(-10),%d0
00f0: 4880                   extw %d0
00f2: c1fc 016c              mulsw #364,%d0
00f6: 598f                   subql #4,%sp
00f8: 2f3c 0000 0c00         movel #3072,%sp@-
00fe: 2600                   movel %d0,%d3
0100: 4ead 0052              jsr %a5@(82)   ; JT[6] -> CODE1:0a96
0104: 43ed c8be              lea %a5@(-14146),%a1
0108: 239f 3000              movel %sp@+,%a1@(0,%d3:w)
010c: 102e fff6              moveb %fp@(-10),%d0
0110: 4880                   extw %d0
0112: c1fc 016c              mulsw #364,%d0
0116: 598f                   subql #4,%sp
0118: 2f3c 0000 0c00         movel #3072,%sp@-
011e: 2600                   movel %d0,%d3
0120: 4ead 0052              jsr %a5@(82)   ; JT[6] -> CODE1:0a96
0124: 43ed beca              lea %a5@(-16694),%a1
0128: 239f 3000              movel %sp@+,%a1@(0,%d3:w)
012c: 522e fff6              addqb #1,%fp@(-10)
0130: 5307                   subqb #1,%d7
0132: 6400 ffb8              bccw 0xec
0136: 2e1f                   movel %sp@+,%d7
0138: 598f                   subql #4,%sp
013a: 2f3c 0000 0b00         movel #2816,%sp@-
0140: 4ead 0052              jsr %a5@(82)   ; JT[6] -> CODE1:0a96
0144: 2b5f be32              movel %sp@+,%a5@(-16846)
0148: 598f                   subql #4,%sp
014a: 2f3c 0000 0b00         movel #2816,%sp@-
0150: 4ead 0052              jsr %a5@(82)   ; JT[6] -> CODE1:0a96
0154: 2b5f bdb2              movel %sp@+,%a5@(-16974)
0158: 558f                   subql #2,%sp
015a: 4ead 0082              jsr %a5@(130)   ; JT[12] -> CODE1:0b8a
015e: 301f                   movew %sp@+,%d0
0160: 4a40                   tstw %d0
0162: 6700 0016              beqw 0x17a
0166: 3f3c 0001              movew #1,%sp@-
016a: a9c8                   TRAP _SysBeep
016c: 3f3c 0001              movew #1,%sp@-
0170: a9c8                   TRAP _SysBeep
0172: 3f3c 0001              movew #1,%sp@-
0176: a9c8                   TRAP _SysBeep
0178: a9f4                   TRAP _ExitToShell
017a: 2f07                   movel %d7,%sp@-
017c: 7000                   moveq #0,%d0
017e: 7e28                   moveq #40,%d7
0180: 9e00                   subb %d0,%d7
0182: 6d00 0030              bltw 0x1b4
0186: 1d40 fffb              moveb %d0,%fp@(-5)
018a: 102e fffb              moveb %fp@(-5),%d0
018e: 4880                   extw %d0
0190: e548                   lslw #2,%d0
0192: 122e fffb              moveb %fp@(-5),%d1
0196: 4881                   extw %d1
0198: c3fc 0048              mulsw #72,%d1
019c: 48c1                   extl %d1
019e: d2ad aaf6              addl %a5@(-21770),%d1
01a2: 43ed aaf6              lea %a5@(-21770),%a1
01a6: 2381 0000              movel %d1,%a1@(0,%d0:w)
01aa: 522e fffb              addqb #1,%fp@(-5)
01ae: 5307                   subqb #1,%d7
01b0: 6400 ffd8              bccw 0x18a
01b4: 2e1f                   movel %sp@+,%d7
01b6: 2f07                   movel %d7,%sp@-
01b8: 7029                   moveq #41,%d0
01ba: 7e38                   moveq #56,%d7
01bc: 9e00                   subb %d0,%d7
01be: 6d00 0034              bltw 0x1f4
01c2: 1d40 fffb              moveb %d0,%fp@(-5)
01c6: 102e fffb              moveb %fp@(-5),%d0
01ca: 4880                   extw %d0
01cc: e548                   lslw #2,%d0
01ce: 122e fffb              moveb %fp@(-5),%d1
01d2: 4881                   extw %d1
01d4: 0441 0029              subiw #41,%d1
01d8: c3fc 0048              mulsw #72,%d1
01dc: 48c1                   extl %d1
01de: d2ad ab4e              addl %a5@(-21682),%d1
01e2: 43ed aaf6              lea %a5@(-21770),%a1
01e6: 2381 0000              movel %d1,%a1@(0,%d0:w)
01ea: 522e fffb              addqb #1,%fp@(-5)
01ee: 5307                   subqb #1,%d7
01f0: 6400 ffd4              bccw 0x1c6
01f4: 2e1f                   movel %sp@+,%d7
01f6: 2f07                   movel %d7,%sp@-
01f8: 7039                   moveq #57,%d0
01fa: 7e3e                   moveq #62,%d7
01fc: 9e00                   subb %d0,%d7
01fe: 6d00 0034              bltw 0x234
0202: 1d40 fffb              moveb %d0,%fp@(-5)
0206: 102e fffb              moveb %fp@(-5),%d0
020a: 4880                   extw %d0
020c: e548                   lslw #2,%d0
020e: 122e fffb              moveb %fp@(-5),%d1
0212: 4881                   extw %d1
0214: 0441 0038              subiw #56,%d1
0218: c3fc 0048              mulsw #72,%d1
021c: 48c1                   extl %d1
021e: d2ad ab96              addl %a5@(-21610),%d1
0222: 43ed aaf6              lea %a5@(-21770),%a1
0226: 2381 0000              movel %d1,%a1@(0,%d0:w)
022a: 522e fffb              addqb #1,%fp@(-5)
022e: 5307                   subqb #1,%d7
0230: 6400 ffd4              bccw 0x206
0234: 2e1f                   movel %sp@+,%d7
0236: 2f07                   movel %d7,%sp@-
0238: 7001                   moveq #1,%d0
023a: 7e16                   moveq #22,%d7
023c: 9e00                   subb %d0,%d7
023e: 6d00 0050              bltw 0x290
0242: 1d40 fffa              moveb %d0,%fp@(-6)
0246: 102e fffa              moveb %fp@(-6),%d0
024a: 4880                   extw %d0
024c: e548                   lslw #2,%d0
024e: 122e fffa              moveb %fp@(-6),%d1
0252: 4881                   extw %d1
0254: 5341                   subqw #1,%d1
0256: ef49                   lslw #7,%d1
0258: 48c1                   extl %d1
025a: d2ad be32              addl %a5@(-16846),%d1
025e: 43ed be2e              lea %a5@(-16850),%a1
0262: 2381 0000              movel %d1,%a1@(0,%d0:w)
0266: 102e fffa              moveb %fp@(-6),%d0
026a: 4880                   extw %d0
026c: e548                   lslw #2,%d0
026e: 122e fffa              moveb %fp@(-6),%d1
0272: 4881                   extw %d1
0274: 5341                   subqw #1,%d1
0276: ef49                   lslw #7,%d1
0278: 48c1                   extl %d1
027a: d2ad bdb2              addl %a5@(-16974),%d1
027e: 43ed bdae              lea %a5@(-16978),%a1
0282: 2381 0000              movel %d1,%a1@(0,%d0:w)
0286: 522e fffa              addqb #1,%fp@(-6)
028a: 5307                   subqb #1,%d7
028c: 6400 ffb8              bccw 0x246
0290: 2e1f                   movel %sp@+,%d7
0292: 2f07                   movel %d7,%sp@-
0294: 7017                   moveq #23,%d0
0296: 7e1f                   moveq #31,%d7
0298: 9e00                   subb %d0,%d7
029a: 6d00 0064              bltw 0x300
029e: 1d40 fffa              moveb %d0,%fp@(-6)
02a2: 102e fffa              moveb %fp@(-6),%d0
02a6: 4880                   extw %d0
02a8: e548                   lslw #2,%d0
02aa: 122e fffa              moveb %fp@(-6),%d1
02ae: 4881                   extw %d1
02b0: 0441 0017              subiw #23,%d1
02b4: 48c1                   extl %d1
02b6: 83fc 0003              divsw #3,%d1
02ba: 4841                   swap %d1
02bc: ef49                   lslw #7,%d1
02be: 48c1                   extl %d1
02c0: d2ad be7e              addl %a5@(-16770),%d1
02c4: 43ed be2e              lea %a5@(-16850),%a1
02c8: 2381 0000              movel %d1,%a1@(0,%d0:w)
02cc: 102e fffa              moveb %fp@(-6),%d0
02d0: 4880                   extw %d0
02d2: e548                   lslw #2,%d0
02d4: 122e fffa              moveb %fp@(-6),%d1
02d8: 4881                   extw %d1
02da: 0441 0017              subiw #23,%d1
02de: 48c1                   extl %d1
02e0: 83fc 0003              divsw #3,%d1
02e4: 4841                   swap %d1
02e6: ef49                   lslw #7,%d1
02e8: 48c1                   extl %d1
02ea: d2ad bdfe              addl %a5@(-16898),%d1
02ee: 43ed bdae              lea %a5@(-16978),%a1
02f2: 2381 0000              movel %d1,%a1@(0,%d0:w)
02f6: 522e fffa              addqb #1,%fp@(-6)
02fa: 5307                   subqb #1,%d7
02fc: 6400 ffa4              bccw 0x2a2
0300: 2e1f                   movel %sp@+,%d7
0302: 2d6d d46e fff2         movel %a5@(-11154),%fp@(-14)
0308: 2f07                   movel %d7,%sp@-
030a: 7001                   moveq #1,%d0
030c: 7e07                   moveq #7,%d7
030e: 9e00                   subb %d0,%d7
0310: 6d00 00d4              bltw 0x3e6
0314: 1d40 fff7              moveb %d0,%fp@(-9)
0318: 2f07                   movel %d7,%sp@-
031a: 7001                   moveq #1,%d0
031c: 7e0c                   moveq #12,%d7
031e: 9e00                   subb %d0,%d7
0320: 6d00 00b8              bltw 0x3da
0324: 1d40 fff9              moveb %d0,%fp@(-7)
0328: 102e fff9              moveb %fp@(-7),%d0
032c: 4880                   extw %d0
032e: 3f00                   movew %d0,%sp@-
0330: 486e ffce              pea %fp@(-50)
0334: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
0338: 486e ffce              pea %fp@(-50)
033c: 3f3c 0001              movew #1,%sp@-
0340: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0344: 486e ffce              pea %fp@(-50)
0348: 3f3c 0002              movew #2,%sp@-
034c: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0350: 486e ffce              pea %fp@(-50)
0354: 3f3c 0003              movew #3,%sp@-
0358: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
035c: 486e ffce              pea %fp@(-50)
0360: 3f3c 0004              movew #4,%sp@-
0364: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0368: 486e ffce              pea %fp@(-50)
036c: 3f3c 0006              movew #6,%sp@-
0370: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0374: 486e ffce              pea %fp@(-50)
0378: 3f3c 0008              movew #8,%sp@-
037c: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0380: 486e ffce              pea %fp@(-50)
0384: 3f3c 0009              movew #9,%sp@-
0388: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
038c: 486e ffce              pea %fp@(-50)
0390: 3f3c 000c              movew #12,%sp@-
0394: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0398: 486e ffce              pea %fp@(-50)
039c: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
03a0: 6700 002e              beqw 0x3d0
03a4: 102e fff7              moveb %fp@(-9),%d0
03a8: 4880                   extw %d0
03aa: c1fc 0034              mulsw #52,%d0
03ae: 122e fff9              moveb %fp@(-7),%d1
03b2: 4881                   extw %d1
03b4: e549                   lslw #2,%d1
03b6: d041                   addw %d1,%d0
03b8: 43ed d436              lea %a5@(-11210),%a1
03bc: 23ae fff2 0000         movel %fp@(-14),%a1@(0,%d0:w)
03c2: 202e fff2              movel %fp@(-14),%d0
03c6: 0680 0000 0080         addil #128,%d0
03cc: 2d40 fff2              movel %d0,%fp@(-14)
03d0: 522e fff9              addqb #1,%fp@(-7)
03d4: 5307                   subqb #1,%d7
03d6: 6400 ff50              bccw 0x328
03da: 2e1f                   movel %sp@+,%d7
03dc: 522e fff7              addqb #1,%fp@(-9)
03e0: 5307                   subqb #1,%d7
03e2: 6400 ff34              bccw 0x318
03e6: 2e1f                   movel %sp@+,%d7
03e8: 2d6d d2ce fff2         movel %a5@(-11570),%fp@(-14)
03ee: 2f07                   movel %d7,%sp@-
03f0: 7001                   moveq #1,%d0
03f2: 7e07                   moveq #7,%d7
03f4: 9e00                   subb %d0,%d7
03f6: 6d00 00d4              bltw 0x4cc
03fa: 1d40 fff7              moveb %d0,%fp@(-9)
03fe: 2f07                   movel %d7,%sp@-
0400: 7001                   moveq #1,%d0
0402: 7e0c                   moveq #12,%d7
0404: 9e00                   subb %d0,%d7
0406: 6d00 00b8              bltw 0x4c0
040a: 1d40 fff9              moveb %d0,%fp@(-7)
040e: 102e fff9              moveb %fp@(-7),%d0
0412: 4880                   extw %d0
0414: 3f00                   movew %d0,%sp@-
0416: 486e ffce              pea %fp@(-50)
041a: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
041e: 486e ffce              pea %fp@(-50)
0422: 3f3c 0001              movew #1,%sp@-
0426: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
042a: 486e ffce              pea %fp@(-50)
042e: 3f3c 0002              movew #2,%sp@-
0432: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0436: 486e ffce              pea %fp@(-50)
043a: 3f3c 0003              movew #3,%sp@-
043e: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0442: 486e ffce              pea %fp@(-50)
0446: 3f3c 0004              movew #4,%sp@-
044a: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
044e: 486e ffce              pea %fp@(-50)
0452: 3f3c 0006              movew #6,%sp@-
0456: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
045a: 486e ffce              pea %fp@(-50)
045e: 3f3c 0008              movew #8,%sp@-
0462: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0466: 486e ffce              pea %fp@(-50)
046a: 3f3c 0009              movew #9,%sp@-
046e: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0472: 486e ffce              pea %fp@(-50)
0476: 3f3c 000c              movew #12,%sp@-
047a: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
047e: 486e ffce              pea %fp@(-50)
0482: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
0486: 6700 002e              beqw 0x4b6
048a: 102e fff7              moveb %fp@(-9),%d0
048e: 4880                   extw %d0
0490: c1fc 0034              mulsw #52,%d0
0494: 122e fff9              moveb %fp@(-7),%d1
0498: 4881                   extw %d1
049a: e549                   lslw #2,%d1
049c: d041                   addw %d1,%d0
049e: 43ed d296              lea %a5@(-11626),%a1
04a2: 23ae fff2 0000         movel %fp@(-14),%a1@(0,%d0:w)
04a8: 202e fff2              movel %fp@(-14),%d0
04ac: 0680 0000 0080         addil #128,%d0
04b2: 2d40 fff2              movel %d0,%fp@(-14)
04b6: 522e fff9              addqb #1,%fp@(-7)
04ba: 5307                   subqb #1,%d7
04bc: 6400 ff50              bccw 0x40e
04c0: 2e1f                   movel %sp@+,%d7
04c2: 522e fff7              addqb #1,%fp@(-9)
04c6: 5307                   subqb #1,%d7
04c8: 6400 ff34              bccw 0x3fe
04cc: 2e1f                   movel %sp@+,%d7
04ce: 2d6d d60a fff2         movel %a5@(-10742),%fp@(-14)
04d4: 2f07                   movel %d7,%sp@-
04d6: 7000                   moveq #0,%d0
04d8: 7e0c                   moveq #12,%d7
04da: 9e00                   subb %d0,%d7
04dc: 6d00 00b6              bltw 0x594
04e0: 1d40 fff9              moveb %d0,%fp@(-7)
04e4: 102e fff9              moveb %fp@(-7),%d0
04e8: 4880                   extw %d0
04ea: 3f00                   movew %d0,%sp@-
04ec: 486e ffce              pea %fp@(-50)
04f0: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
04f4: 486e ffce              pea %fp@(-50)
04f8: 4267                   clrw %sp@-
04fa: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
04fe: 486e ffce              pea %fp@(-50)
0502: 3f3c 0001              movew #1,%sp@-
0506: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
050a: 486e ffce              pea %fp@(-50)
050e: 3f3c 0002              movew #2,%sp@-
0512: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0516: 486e ffce              pea %fp@(-50)
051a: 3f3c 0003              movew #3,%sp@-
051e: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0522: 486e ffce              pea %fp@(-50)
0526: 3f3c 0004              movew #4,%sp@-
052a: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
052e: 486e ffce              pea %fp@(-50)
0532: 3f3c 0006              movew #6,%sp@-
0536: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
053a: 486e ffce              pea %fp@(-50)
053e: 3f3c 0008              movew #8,%sp@-
0542: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0546: 486e ffce              pea %fp@(-50)
054a: 3f3c 0009              movew #9,%sp@-
054e: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0552: 486e ffce              pea %fp@(-50)
0556: 3f3c 000c              movew #12,%sp@-
055a: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
055e: 486e ffce              pea %fp@(-50)
0562: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
0566: 6700 0022              beqw 0x58a
056a: 102e fff9              moveb %fp@(-7),%d0
056e: 4880                   extw %d0
0570: e548                   lslw #2,%d0
0572: 43ed d60a              lea %a5@(-10742),%a1
0576: 23ae fff2 0000         movel %fp@(-14),%a1@(0,%d0:w)
057c: 202e fff2              movel %fp@(-14),%d0
0580: 0680 0000 0080         addil #128,%d0
0586: 2d40 fff2              movel %d0,%fp@(-14)
058a: 522e fff9              addqb #1,%fp@(-7)
058e: 5307                   subqb #1,%d7
0590: 6400 ff52              bccw 0x4e4
0594: 2e1f                   movel %sp@+,%d7
0596: 2d6d d5d6 fff2         movel %a5@(-10794),%fp@(-14)
059c: 2f07                   movel %d7,%sp@-
059e: 7000                   moveq #0,%d0
05a0: 7e0c                   moveq #12,%d7
05a2: 9e00                   subb %d0,%d7
05a4: 6d00 00b6              bltw 0x65c
05a8: 1d40 fff9              moveb %d0,%fp@(-7)
05ac: 102e fff9              moveb %fp@(-7),%d0
05b0: 4880                   extw %d0
05b2: 3f00                   movew %d0,%sp@-
05b4: 486e ffce              pea %fp@(-50)
05b8: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
05bc: 486e ffce              pea %fp@(-50)
05c0: 4267                   clrw %sp@-
05c2: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
05c6: 486e ffce              pea %fp@(-50)
05ca: 3f3c 0001              movew #1,%sp@-
05ce: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
05d2: 486e ffce              pea %fp@(-50)
05d6: 3f3c 0002              movew #2,%sp@-
05da: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
05de: 486e ffce              pea %fp@(-50)
05e2: 3f3c 0003              movew #3,%sp@-
05e6: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
05ea: 486e ffce              pea %fp@(-50)
05ee: 3f3c 0004              movew #4,%sp@-
05f2: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
05f6: 486e ffce              pea %fp@(-50)
05fa: 3f3c 0006              movew #6,%sp@-
05fe: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0602: 486e ffce              pea %fp@(-50)
0606: 3f3c 0008              movew #8,%sp@-
060a: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
060e: 486e ffce              pea %fp@(-50)
0612: 3f3c 0009              movew #9,%sp@-
0616: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
061a: 486e ffce              pea %fp@(-50)
061e: 3f3c 000c              movew #12,%sp@-
0622: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0626: 486e ffce              pea %fp@(-50)
062a: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
062e: 6700 0022              beqw 0x652
0632: 102e fff9              moveb %fp@(-7),%d0
0636: 4880                   extw %d0
0638: e548                   lslw #2,%d0
063a: 43ed d5d6              lea %a5@(-10794),%a1
063e: 23ae fff2 0000         movel %fp@(-14),%a1@(0,%d0:w)
0644: 202e fff2              movel %fp@(-14),%d0
0648: 0680 0000 0080         addil #128,%d0
064e: 2d40 fff2              movel %d0,%fp@(-14)
0652: 522e fff9              addqb #1,%fp@(-7)
0656: 5307                   subqb #1,%d7
0658: 6400 ff52              bccw 0x5ac
065c: 2e1f                   movel %sp@+,%d7
065e: 2f07                   movel %d7,%sp@-
0660: 7001                   moveq #1,%d0
0662: 7e02                   moveq #2,%d7
0664: 9e40                   subw %d0,%d7
0666: 6d00 0472              bltw 0xada
066a: 3d40 fff0              movew %d0,%fp@(-16)
066e: 302e fff0              movew %fp@(-16),%d0
0672: c1fc 016c              mulsw #364,%d0
0676: 41ed a6ce              lea %a5@(-22834),%a0
067a: 2d70 0000 fff2         movel %a0@(0,%d0:w),%fp@(-14)
0680: 2f07                   movel %d7,%sp@-
0682: 7001                   moveq #1,%d0
0684: 7e0c                   moveq #12,%d7
0686: 9e00                   subb %d0,%d7
0688: 6d00 0214              bltw 0x89e
068c: 1d40 fff9              moveb %d0,%fp@(-7)
0690: 102e fff9              moveb %fp@(-7),%d0
0694: 4880                   extw %d0
0696: 3f00                   movew %d0,%sp@-
0698: 486e ffce              pea %fp@(-50)
069c: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
06a0: 486e ffce              pea %fp@(-50)
06a4: 3f3c 0001              movew #1,%sp@-
06a8: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
06ac: 486e ffce              pea %fp@(-50)
06b0: 3f3c 0002              movew #2,%sp@-
06b4: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
06b8: 486e ffce              pea %fp@(-50)
06bc: 3f3c 0003              movew #3,%sp@-
06c0: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
06c4: 486e ffce              pea %fp@(-50)
06c8: 3f3c 0004              movew #4,%sp@-
06cc: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
06d0: 486e ffce              pea %fp@(-50)
06d4: 3f3c 0006              movew #6,%sp@-
06d8: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
06dc: 486e ffce              pea %fp@(-50)
06e0: 3f3c 0008              movew #8,%sp@-
06e4: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
06e8: 486e ffce              pea %fp@(-50)
06ec: 3f3c 0009              movew #9,%sp@-
06f0: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
06f4: 486e ffce              pea %fp@(-50)
06f8: 3f3c 000c              movew #12,%sp@-
06fc: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0700: 486e ffce              pea %fp@(-50)
0704: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
0708: 6700 018a              beqw 0x894
070c: 302e fff0              movew %fp@(-16),%d0
0710: c1fc 016c              mulsw #364,%d0
0714: 122e fff9              moveb %fp@(-7),%d1
0718: 4881                   extw %d1
071a: c3fc 001c              mulsw #28,%d1
071e: d041                   addw %d1,%d0
0720: 43ed a6b2              lea %a5@(-22862),%a1
0724: 23ae fff2 0000         movel %fp@(-14),%a1@(0,%d0:w)
072a: 302e fff0              movew %fp@(-16),%d0
072e: c1fc 016c              mulsw #364,%d0
0732: 122e fff9              moveb %fp@(-7),%d1
0736: 4881                   extw %d1
0738: c3fc 001c              mulsw #28,%d1
073c: d041                   addw %d1,%d0
073e: 322e fff0              movew %fp@(-16),%d1
0742: c3fc 016c              mulsw #364,%d1
0746: 142e fff9              moveb %fp@(-7),%d2
074a: 4882                   extw %d2
074c: c5fc 001c              mulsw #28,%d2
0750: d242                   addw %d2,%d1
0752: 41ed a6b2              lea %a5@(-22862),%a0
0756: 2430 1000              movel %a0@(0,%d1:w),%d2
075a: 0682 0000 0400         addil #1024,%d2
0760: 43ed a6b6              lea %a5@(-22858),%a1
0764: 2382 0000              movel %d2,%a1@(0,%d0:w)
0768: 302e fff0              movew %fp@(-16),%d0
076c: c1fc 016c              mulsw #364,%d0
0770: 122e fff9              moveb %fp@(-7),%d1
0774: 4881                   extw %d1
0776: c3fc 001c              mulsw #28,%d1
077a: d041                   addw %d1,%d0
077c: 322e fff0              movew %fp@(-16),%d1
0780: c3fc 016c              mulsw #364,%d1
0784: 142e fff9              moveb %fp@(-7),%d2
0788: 4882                   extw %d2
078a: c5fc 001c              mulsw #28,%d2
078e: d242                   addw %d2,%d1
0790: 41ed a6b6              lea %a5@(-22858),%a0
0794: 2430 1000              movel %a0@(0,%d1:w),%d2
0798: 0682 0000 0400         addil #1024,%d2
079e: 43ed a6ba              lea %a5@(-22854),%a1
07a2: 2382 0000              movel %d2,%a1@(0,%d0:w)
07a6: 302e fff0              movew %fp@(-16),%d0
07aa: c1fc 016c              mulsw #364,%d0
07ae: 122e fff9              moveb %fp@(-7),%d1
07b2: 4881                   extw %d1
07b4: c3fc 001c              mulsw #28,%d1
07b8: d041                   addw %d1,%d0
07ba: 322e fff0              movew %fp@(-16),%d1
07be: c3fc 016c              mulsw #364,%d1
07c2: 142e fff9              moveb %fp@(-7),%d2
07c6: 4882                   extw %d2
07c8: c5fc 001c              mulsw #28,%d2
07cc: d242                   addw %d2,%d1
07ce: 41ed a6b6              lea %a5@(-22858),%a0
07d2: 43ed a6be              lea %a5@(-22850),%a1
07d6: 23b0 1000 0000         movel %a0@(0,%d1:w),%a1@(0,%d0:w)
07dc: 302e fff0              movew %fp@(-16),%d0
07e0: c1fc 016c              mulsw #364,%d0
07e4: 122e fff9              moveb %fp@(-7),%d1
07e8: 4881                   extw %d1
07ea: c3fc 001c              mulsw #28,%d1
07ee: d041                   addw %d1,%d0
07f0: 322e fff0              movew %fp@(-16),%d1
07f4: c3fc 016c              mulsw #364,%d1
07f8: 142e fff9              moveb %fp@(-7),%d2
07fc: 4882                   extw %d2
07fe: c5fc 001c              mulsw #28,%d2
0802: d242                   addw %d2,%d1
0804: 41ed a6b2              lea %a5@(-22862),%a0
0808: 43ed a6c2              lea %a5@(-22846),%a1
080c: 23b0 1000 0000         movel %a0@(0,%d1:w),%a1@(0,%d0:w)
0812: 302e fff0              movew %fp@(-16),%d0
0816: c1fc 016c              mulsw #364,%d0
081a: 122e fff9              moveb %fp@(-7),%d1
081e: 4881                   extw %d1
0820: c3fc 001c              mulsw #28,%d1
0824: d041                   addw %d1,%d0
0826: 322e fff0              movew %fp@(-16),%d1
082a: c3fc 016c              mulsw #364,%d1
082e: 142e fff9              moveb %fp@(-7),%d2
0832: 4882                   extw %d2
0834: c5fc 001c              mulsw #28,%d2
0838: d242                   addw %d2,%d1
083a: 41ed a6ba              lea %a5@(-22854),%a0
083e: 43ed a6c6              lea %a5@(-22842),%a1
0842: 23b0 1000 0000         movel %a0@(0,%d1:w),%a1@(0,%d0:w)
0848: 302e fff0              movew %fp@(-16),%d0
084c: c1fc 016c              mulsw #364,%d0
0850: 122e fff9              moveb %fp@(-7),%d1
0854: 4881                   extw %d1
0856: c3fc 001c              mulsw #28,%d1
085a: d041                   addw %d1,%d0
085c: 322e fff0              movew %fp@(-16),%d1
0860: c3fc 016c              mulsw #364,%d1
0864: 142e fff9              moveb %fp@(-7),%d2
0868: 4882                   extw %d2
086a: c5fc 001c              mulsw #28,%d2
086e: d242                   addw %d2,%d1
0870: 41ed a6ba              lea %a5@(-22854),%a0
0874: 2430 1000              movel %a0@(0,%d1:w),%d2
0878: 0682 0000 0400         addil #1024,%d2
087e: 43ed a6ca              lea %a5@(-22838),%a1
0882: 2382 0000              movel %d2,%a1@(0,%d0:w)
0886: 202e fff2              movel %fp@(-14),%d0
088a: 0680 0000 0080         addil #128,%d0
0890: 2d40 fff2              movel %d0,%fp@(-14)
0894: 522e fff9              addqb #1,%fp@(-7)
0898: 5307                   subqb #1,%d7
089a: 6400 fdf4              bccw 0x690
089e: 2e1f                   movel %sp@+,%d7
08a0: 302e fff0              movew %fp@(-16),%d0
08a4: c1fc 016c              mulsw #364,%d0
08a8: 41ed a3f6              lea %a5@(-23562),%a0
08ac: 2d70 0000 fff2         movel %a0@(0,%d0:w),%fp@(-14)
08b2: 2f07                   movel %d7,%sp@-
08b4: 7001                   moveq #1,%d0
08b6: 7e0c                   moveq #12,%d7
08b8: 9e00                   subb %d0,%d7
08ba: 6d00 0214              bltw 0xad0
08be: 1d40 fff9              moveb %d0,%fp@(-7)
08c2: 102e fff9              moveb %fp@(-7),%d0
08c6: 4880                   extw %d0
08c8: 3f00                   movew %d0,%sp@-
08ca: 486e ffce              pea %fp@(-50)
08ce: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
08d2: 486e ffce              pea %fp@(-50)
08d6: 3f3c 0001              movew #1,%sp@-
08da: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
08de: 486e ffce              pea %fp@(-50)
08e2: 3f3c 0002              movew #2,%sp@-
08e6: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
08ea: 486e ffce              pea %fp@(-50)
08ee: 3f3c 0003              movew #3,%sp@-
08f2: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
08f6: 486e ffce              pea %fp@(-50)
08fa: 3f3c 0004              movew #4,%sp@-
08fe: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0902: 486e ffce              pea %fp@(-50)
0906: 3f3c 0006              movew #6,%sp@-
090a: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
090e: 486e ffce              pea %fp@(-50)
0912: 3f3c 0008              movew #8,%sp@-
0916: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
091a: 486e ffce              pea %fp@(-50)
091e: 3f3c 0009              movew #9,%sp@-
0922: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0926: 486e ffce              pea %fp@(-50)
092a: 3f3c 000c              movew #12,%sp@-
092e: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0932: 486e ffce              pea %fp@(-50)
0936: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
093a: 6700 018a              beqw 0xac6
093e: 302e fff0              movew %fp@(-16),%d0
0942: c1fc 016c              mulsw #364,%d0
0946: 122e fff9              moveb %fp@(-7),%d1
094a: 4881                   extw %d1
094c: c3fc 001c              mulsw #28,%d1
0950: d041                   addw %d1,%d0
0952: 43ed a3da              lea %a5@(-23590),%a1
0956: 23ae fff2 0000         movel %fp@(-14),%a1@(0,%d0:w)
095c: 302e fff0              movew %fp@(-16),%d0
0960: c1fc 016c              mulsw #364,%d0
0964: 122e fff9              moveb %fp@(-7),%d1
0968: 4881                   extw %d1
096a: c3fc 001c              mulsw #28,%d1
096e: d041                   addw %d1,%d0
0970: 322e fff0              movew %fp@(-16),%d1
0974: c3fc 016c              mulsw #364,%d1
0978: 142e fff9              moveb %fp@(-7),%d2
097c: 4882                   extw %d2
097e: c5fc 001c              mulsw #28,%d2
0982: d242                   addw %d2,%d1
0984: 41ed a3da              lea %a5@(-23590),%a0
0988: 2430 1000              movel %a0@(0,%d1:w),%d2
098c: 0682 0000 0400         addil #1024,%d2
0992: 43ed a3de              lea %a5@(-23586),%a1
0996: 2382 0000              movel %d2,%a1@(0,%d0:w)
099a: 302e fff0              movew %fp@(-16),%d0
099e: c1fc 016c              mulsw #364,%d0
09a2: 122e fff9              moveb %fp@(-7),%d1
09a6: 4881                   extw %d1
09a8: c3fc 001c              mulsw #28,%d1
09ac: d041                   addw %d1,%d0
09ae: 322e fff0              movew %fp@(-16),%d1
09b2: c3fc 016c              mulsw #364,%d1
09b6: 142e fff9              moveb %fp@(-7),%d2
09ba: 4882                   extw %d2
09bc: c5fc 001c              mulsw #28,%d2
09c0: d242                   addw %d2,%d1
09c2: 41ed a3de              lea %a5@(-23586),%a0
09c6: 2430 1000              movel %a0@(0,%d1:w),%d2
09ca: 0682 0000 0400         addil #1024,%d2
09d0: 43ed a3e2              lea %a5@(-23582),%a1
09d4: 2382 0000              movel %d2,%a1@(0,%d0:w)
09d8: 302e fff0              movew %fp@(-16),%d0
09dc: c1fc 016c              mulsw #364,%d0
09e0: 122e fff9              moveb %fp@(-7),%d1
09e4: 4881                   extw %d1
09e6: c3fc 001c              mulsw #28,%d1
09ea: d041                   addw %d1,%d0
09ec: 322e fff0              movew %fp@(-16),%d1
09f0: c3fc 016c              mulsw #364,%d1
09f4: 142e fff9              moveb %fp@(-7),%d2
09f8: 4882                   extw %d2
09fa: c5fc 001c              mulsw #28,%d2
09fe: d242                   addw %d2,%d1
0a00: 41ed a3de              lea %a5@(-23586),%a0
0a04: 43ed a3e6              lea %a5@(-23578),%a1
0a08: 23b0 1000 0000         movel %a0@(0,%d1:w),%a1@(0,%d0:w)
0a0e: 302e fff0              movew %fp@(-16),%d0
0a12: c1fc 016c              mulsw #364,%d0
0a16: 122e fff9              moveb %fp@(-7),%d1
0a1a: 4881                   extw %d1
0a1c: c3fc 001c              mulsw #28,%d1
0a20: d041                   addw %d1,%d0
0a22: 322e fff0              movew %fp@(-16),%d1
0a26: c3fc 016c              mulsw #364,%d1
0a2a: 142e fff9              moveb %fp@(-7),%d2
0a2e: 4882                   extw %d2
0a30: c5fc 001c              mulsw #28,%d2
0a34: d242                   addw %d2,%d1
0a36: 41ed a3da              lea %a5@(-23590),%a0
0a3a: 43ed a3ea              lea %a5@(-23574),%a1
0a3e: 23b0 1000 0000         movel %a0@(0,%d1:w),%a1@(0,%d0:w)
0a44: 302e fff0              movew %fp@(-16),%d0
0a48: c1fc 016c              mulsw #364,%d0
0a4c: 122e fff9              moveb %fp@(-7),%d1
0a50: 4881                   extw %d1
0a52: c3fc 001c              mulsw #28,%d1
0a56: d041                   addw %d1,%d0
0a58: 322e fff0              movew %fp@(-16),%d1
0a5c: c3fc 016c              mulsw #364,%d1
0a60: 142e fff9              moveb %fp@(-7),%d2
0a64: 4882                   extw %d2
0a66: c5fc 001c              mulsw #28,%d2
0a6a: d242                   addw %d2,%d1
0a6c: 41ed a3e2              lea %a5@(-23582),%a0
0a70: 43ed a3ee              lea %a5@(-23570),%a1
0a74: 23b0 1000 0000         movel %a0@(0,%d1:w),%a1@(0,%d0:w)
0a7a: 302e fff0              movew %fp@(-16),%d0
0a7e: c1fc 016c              mulsw #364,%d0
0a82: 122e fff9              moveb %fp@(-7),%d1
0a86: 4881                   extw %d1
0a88: c3fc 001c              mulsw #28,%d1
0a8c: d041                   addw %d1,%d0
0a8e: 322e fff0              movew %fp@(-16),%d1
0a92: c3fc 016c              mulsw #364,%d1
0a96: 142e fff9              moveb %fp@(-7),%d2
0a9a: 4882                   extw %d2
0a9c: c5fc 001c              mulsw #28,%d2
0aa0: d242                   addw %d2,%d1
0aa2: 41ed a3e2              lea %a5@(-23582),%a0
0aa6: 2430 1000              movel %a0@(0,%d1:w),%d2
0aaa: 0682 0000 0400         addil #1024,%d2
0ab0: 43ed a3f2              lea %a5@(-23566),%a1
0ab4: 2382 0000              movel %d2,%a1@(0,%d0:w)
0ab8: 202e fff2              movel %fp@(-14),%d0
0abc: 0680 0000 0080         addil #128,%d0
0ac2: 2d40 fff2              movel %d0,%fp@(-14)
0ac6: 522e fff9              addqb #1,%fp@(-7)
0aca: 5307                   subqb #1,%d7
0acc: 6400 fdf4              bccw 0x8c2
0ad0: 2e1f                   movel %sp@+,%d7
0ad2: 526e fff0              addqw #1,%fp@(-16)
0ad6: 51cf fb96              dbf %d7,0x66e
0ada: 2e1f                   movel %sp@+,%d7
0adc: 2f07                   movel %d7,%sp@-
0ade: 7001                   moveq #1,%d0
0ae0: 7e06                   moveq #6,%d7
0ae2: 9e00                   subb %d0,%d7
0ae4: 6d00 0428              bltw 0xf0e
0ae8: 1d40 fff6              moveb %d0,%fp@(-10)
0aec: 102e fff6              moveb %fp@(-10),%d0
0af0: 4880                   extw %d0
0af2: c1fc 016c              mulsw #364,%d0
0af6: 41ed c8be              lea %a5@(-14146),%a0
0afa: 2d70 0000 fff2         movel %a0@(0,%d0:w),%fp@(-14)
0b00: 2f07                   movel %d7,%sp@-
0b02: 7001                   moveq #1,%d0
0b04: 7e0c                   moveq #12,%d7
0b06: 9e00                   subb %d0,%d7
0b08: 6d00 01ec              bltw 0xcf6
0b0c: 1d40 fff9              moveb %d0,%fp@(-7)
0b10: 102e fff9              moveb %fp@(-7),%d0
0b14: 4880                   extw %d0
0b16: 3f00                   movew %d0,%sp@-
0b18: 486e ffce              pea %fp@(-50)
0b1c: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
0b20: 486e ffce              pea %fp@(-50)
0b24: 3f3c 0001              movew #1,%sp@-
0b28: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0b2c: 486e ffce              pea %fp@(-50)
0b30: 3f3c 0002              movew #2,%sp@-
0b34: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0b38: 486e ffce              pea %fp@(-50)
0b3c: 3f3c 0003              movew #3,%sp@-
0b40: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0b44: 486e ffce              pea %fp@(-50)
0b48: 3f3c 0004              movew #4,%sp@-
0b4c: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0b50: 486e ffce              pea %fp@(-50)
0b54: 3f3c 0006              movew #6,%sp@-
0b58: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0b5c: 486e ffce              pea %fp@(-50)
0b60: 3f3c 0008              movew #8,%sp@-
0b64: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0b68: 486e ffce              pea %fp@(-50)
0b6c: 3f3c 0009              movew #9,%sp@-
0b70: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0b74: 486e ffce              pea %fp@(-50)
0b78: 3f3c 000c              movew #12,%sp@-
0b7c: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0b80: 486e ffce              pea %fp@(-50)
0b84: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
0b88: 6700 0162              beqw 0xcec
0b8c: 102e fff6              moveb %fp@(-10),%d0
0b90: 4880                   extw %d0
0b92: c1fc 016c              mulsw #364,%d0
0b96: 122e fff9              moveb %fp@(-7),%d1
0b9a: 4881                   extw %d1
0b9c: c3fc 001c              mulsw #28,%d1
0ba0: d041                   addw %d1,%d0
0ba2: 43ed c8a2              lea %a5@(-14174),%a1
0ba6: 23ae fff2 0000         movel %fp@(-14),%a1@(0,%d0:w)
0bac: 102e fff6              moveb %fp@(-10),%d0
0bb0: 4880                   extw %d0
0bb2: c1fc 016c              mulsw #364,%d0
0bb6: 122e fff9              moveb %fp@(-7),%d1
0bba: 4881                   extw %d1
0bbc: c3fc 001c              mulsw #28,%d1
0bc0: d041                   addw %d1,%d0
0bc2: 122e fff6              moveb %fp@(-10),%d1
0bc6: 4881                   extw %d1
0bc8: c3fc 016c              mulsw #364,%d1
0bcc: 142e fff9              moveb %fp@(-7),%d2
0bd0: 4882                   extw %d2
0bd2: c5fc 001c              mulsw #28,%d2
0bd6: d242                   addw %d2,%d1
0bd8: 41ed c8a2              lea %a5@(-14174),%a0
0bdc: 2430 1000              movel %a0@(0,%d1:w),%d2
0be0: 0682 0000 0400         addil #1024,%d2
0be6: 43ed c8a6              lea %a5@(-14170),%a1
0bea: 2382 0000              movel %d2,%a1@(0,%d0:w)
0bee: 102e fff6              moveb %fp@(-10),%d0
0bf2: 4880                   extw %d0
0bf4: c1fc 016c              mulsw #364,%d0
0bf8: 122e fff9              moveb %fp@(-7),%d1
0bfc: 4881                   extw %d1
0bfe: c3fc 001c              mulsw #28,%d1
0c02: d041                   addw %d1,%d0
0c04: 122e fff6              moveb %fp@(-10),%d1
0c08: 4881                   extw %d1
0c0a: c3fc 016c              mulsw #364,%d1
0c0e: 142e fff9              moveb %fp@(-7),%d2
0c12: 4882                   extw %d2
0c14: c5fc 001c              mulsw #28,%d2
0c18: d242                   addw %d2,%d1
0c1a: 41ed c8a6              lea %a5@(-14170),%a0
0c1e: 2430 1000              movel %a0@(0,%d1:w),%d2
0c22: 0682 0000 0400         addil #1024,%d2
0c28: 43ed c8aa              lea %a5@(-14166),%a1
0c2c: 2382 0000              movel %d2,%a1@(0,%d0:w)
0c30: 102e fff6              moveb %fp@(-10),%d0
0c34: 4880                   extw %d0
0c36: c1fc 016c              mulsw #364,%d0
0c3a: 122e fff9              moveb %fp@(-7),%d1
0c3e: 4881                   extw %d1
0c40: c3fc 001c              mulsw #28,%d1
0c44: d041                   addw %d1,%d0
0c46: 122e fff6              moveb %fp@(-10),%d1
0c4a: 4881                   extw %d1
0c4c: c3fc 016c              mulsw #364,%d1
0c50: 142e fff9              moveb %fp@(-7),%d2
0c54: 4882                   extw %d2
0c56: c5fc 001c              mulsw #28,%d2
0c5a: d242                   addw %d2,%d1
0c5c: 41ed c8a6              lea %a5@(-14170),%a0
0c60: 43ed c8ae              lea %a5@(-14162),%a1
0c64: 23b0 1000 0000         movel %a0@(0,%d1:w),%a1@(0,%d0:w)
0c6a: 102e fff6              moveb %fp@(-10),%d0
0c6e: 4880                   extw %d0
0c70: c1fc 016c              mulsw #364,%d0
0c74: 122e fff9              moveb %fp@(-7),%d1
0c78: 4881                   extw %d1
0c7a: c3fc 001c              mulsw #28,%d1
0c7e: d041                   addw %d1,%d0
0c80: 122e fff6              moveb %fp@(-10),%d1
0c84: 4881                   extw %d1
0c86: c3fc 016c              mulsw #364,%d1
0c8a: 142e fff9              moveb %fp@(-7),%d2
0c8e: 4882                   extw %d2
0c90: c5fc 001c              mulsw #28,%d2
0c94: d242                   addw %d2,%d1
0c96: 41ed c8a2              lea %a5@(-14174),%a0
0c9a: 43ed c8b2              lea %a5@(-14158),%a1
0c9e: 23b0 1000 0000         movel %a0@(0,%d1:w),%a1@(0,%d0:w)
0ca4: 102e fff6              moveb %fp@(-10),%d0
0ca8: 4880                   extw %d0
0caa: c1fc 016c              mulsw #364,%d0
0cae: 122e fff9              moveb %fp@(-7),%d1
0cb2: 4881                   extw %d1
0cb4: c3fc 001c              mulsw #28,%d1
0cb8: d041                   addw %d1,%d0
0cba: 122e fff6              moveb %fp@(-10),%d1
0cbe: 4881                   extw %d1
0cc0: c3fc 016c              mulsw #364,%d1
0cc4: 142e fff9              moveb %fp@(-7),%d2
0cc8: 4882                   extw %d2
0cca: c5fc 001c              mulsw #28,%d2
0cce: d242                   addw %d2,%d1
0cd0: 41ed c8aa              lea %a5@(-14166),%a0
0cd4: 43ed c8b6              lea %a5@(-14154),%a1
0cd8: 23b0 1000 0000         movel %a0@(0,%d1:w),%a1@(0,%d0:w)
0cde: 202e fff2              movel %fp@(-14),%d0
0ce2: 0680 0000 0080         addil #128,%d0
0ce8: 2d40 fff2              movel %d0,%fp@(-14)
0cec: 522e fff9              addqb #1,%fp@(-7)
0cf0: 5307                   subqb #1,%d7
0cf2: 6400 fe1c              bccw 0xb10
0cf6: 2e1f                   movel %sp@+,%d7
0cf8: 102e fff6              moveb %fp@(-10),%d0
0cfc: 4880                   extw %d0
0cfe: c1fc 016c              mulsw #364,%d0
0d02: 41ed beca              lea %a5@(-16694),%a0
0d06: 2d70 0000 fff2         movel %a0@(0,%d0:w),%fp@(-14)
0d0c: 2f07                   movel %d7,%sp@-
0d0e: 7001                   moveq #1,%d0
0d10: 7e0c                   moveq #12,%d7
0d12: 9e00                   subb %d0,%d7
0d14: 6d00 01ec              bltw 0xf02
0d18: 1d40 fff9              moveb %d0,%fp@(-7)
0d1c: 102e fff9              moveb %fp@(-7),%d0
0d20: 4880                   extw %d0
0d22: 3f00                   movew %d0,%sp@-
0d24: 486e ffce              pea %fp@(-50)
0d28: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
0d2c: 486e ffce              pea %fp@(-50)
0d30: 3f3c 0001              movew #1,%sp@-
0d34: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0d38: 486e ffce              pea %fp@(-50)
0d3c: 3f3c 0002              movew #2,%sp@-
0d40: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0d44: 486e ffce              pea %fp@(-50)
0d48: 3f3c 0003              movew #3,%sp@-
0d4c: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0d50: 486e ffce              pea %fp@(-50)
0d54: 3f3c 0004              movew #4,%sp@-
0d58: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0d5c: 486e ffce              pea %fp@(-50)
0d60: 3f3c 0006              movew #6,%sp@-
0d64: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0d68: 486e ffce              pea %fp@(-50)
0d6c: 3f3c 0008              movew #8,%sp@-
0d70: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0d74: 486e ffce              pea %fp@(-50)
0d78: 3f3c 0009              movew #9,%sp@-
0d7c: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0d80: 486e ffce              pea %fp@(-50)
0d84: 3f3c 000c              movew #12,%sp@-
0d88: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0d8c: 486e ffce              pea %fp@(-50)
0d90: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
0d94: 6700 0162              beqw 0xef8
0d98: 102e fff6              moveb %fp@(-10),%d0
0d9c: 4880                   extw %d0
0d9e: c1fc 016c              mulsw #364,%d0
0da2: 122e fff9              moveb %fp@(-7),%d1
0da6: 4881                   extw %d1
0da8: c3fc 001c              mulsw #28,%d1
0dac: d041                   addw %d1,%d0
0dae: 43ed beae              lea %a5@(-16722),%a1
0db2: 23ae fff2 0000         movel %fp@(-14),%a1@(0,%d0:w)
0db8: 102e fff6              moveb %fp@(-10),%d0
0dbc: 4880                   extw %d0
0dbe: c1fc 016c              mulsw #364,%d0
0dc2: 122e fff9              moveb %fp@(-7),%d1
0dc6: 4881                   extw %d1
0dc8: c3fc 001c              mulsw #28,%d1
0dcc: d041                   addw %d1,%d0
0dce: 122e fff6              moveb %fp@(-10),%d1
0dd2: 4881                   extw %d1
0dd4: c3fc 016c              mulsw #364,%d1
0dd8: 142e fff9              moveb %fp@(-7),%d2
0ddc: 4882                   extw %d2
0dde: c5fc 001c              mulsw #28,%d2
0de2: d242                   addw %d2,%d1
0de4: 41ed beae              lea %a5@(-16722),%a0
0de8: 2430 1000              movel %a0@(0,%d1:w),%d2
0dec: 0682 0000 0400         addil #1024,%d2
0df2: 43ed beb2              lea %a5@(-16718),%a1
0df6: 2382 0000              movel %d2,%a1@(0,%d0:w)
0dfa: 102e fff6              moveb %fp@(-10),%d0
0dfe: 4880                   extw %d0
0e00: c1fc 016c              mulsw #364,%d0
0e04: 122e fff9              moveb %fp@(-7),%d1
0e08: 4881                   extw %d1
0e0a: c3fc 001c              mulsw #28,%d1
0e0e: d041                   addw %d1,%d0
0e10: 122e fff6              moveb %fp@(-10),%d1
0e14: 4881                   extw %d1
0e16: c3fc 016c              mulsw #364,%d1
0e1a: 142e fff9              moveb %fp@(-7),%d2
0e1e: 4882                   extw %d2
0e20: c5fc 001c              mulsw #28,%d2
0e24: d242                   addw %d2,%d1
0e26: 41ed beb2              lea %a5@(-16718),%a0
0e2a: 2430 1000              movel %a0@(0,%d1:w),%d2
0e2e: 0682 0000 0400         addil #1024,%d2
0e34: 43ed beb6              lea %a5@(-16714),%a1
0e38: 2382 0000              movel %d2,%a1@(0,%d0:w)
0e3c: 102e fff6              moveb %fp@(-10),%d0
0e40: 4880                   extw %d0
0e42: c1fc 016c              mulsw #364,%d0
0e46: 122e fff9              moveb %fp@(-7),%d1
0e4a: 4881                   extw %d1
0e4c: c3fc 001c              mulsw #28,%d1
0e50: d041                   addw %d1,%d0
0e52: 122e fff6              moveb %fp@(-10),%d1
0e56: 4881                   extw %d1
0e58: c3fc 016c              mulsw #364,%d1
0e5c: 142e fff9              moveb %fp@(-7),%d2
0e60: 4882                   extw %d2
0e62: c5fc 001c              mulsw #28,%d2
0e66: d242                   addw %d2,%d1
0e68: 41ed beb2              lea %a5@(-16718),%a0
0e6c: 43ed beba              lea %a5@(-16710),%a1
0e70: 23b0 1000 0000         movel %a0@(0,%d1:w),%a1@(0,%d0:w)
0e76: 102e fff6              moveb %fp@(-10),%d0
0e7a: 4880                   extw %d0
0e7c: c1fc 016c              mulsw #364,%d0
0e80: 122e fff9              moveb %fp@(-7),%d1
0e84: 4881                   extw %d1
0e86: c3fc 001c              mulsw #28,%d1
0e8a: d041                   addw %d1,%d0
0e8c: 122e fff6              moveb %fp@(-10),%d1
0e90: 4881                   extw %d1
0e92: c3fc 016c              mulsw #364,%d1
0e96: 142e fff9              moveb %fp@(-7),%d2
0e9a: 4882                   extw %d2
0e9c: c5fc 001c              mulsw #28,%d2
0ea0: d242                   addw %d2,%d1
0ea2: 41ed beae              lea %a5@(-16722),%a0
0ea6: 43ed bebe              lea %a5@(-16706),%a1
0eaa: 23b0 1000 0000         movel %a0@(0,%d1:w),%a1@(0,%d0:w)
0eb0: 102e fff6              moveb %fp@(-10),%d0
0eb4: 4880                   extw %d0
0eb6: c1fc 016c              mulsw #364,%d0
0eba: 122e fff9              moveb %fp@(-7),%d1
0ebe: 4881                   extw %d1
0ec0: c3fc 001c              mulsw #28,%d1
0ec4: d041                   addw %d1,%d0
0ec6: 122e fff6              moveb %fp@(-10),%d1
0eca: 4881                   extw %d1
0ecc: c3fc 016c              mulsw #364,%d1
0ed0: 142e fff9              moveb %fp@(-7),%d2
0ed4: 4882                   extw %d2
0ed6: c5fc 001c              mulsw #28,%d2
0eda: d242                   addw %d2,%d1
0edc: 41ed beb6              lea %a5@(-16714),%a0
0ee0: 43ed bec2              lea %a5@(-16702),%a1
0ee4: 23b0 1000 0000         movel %a0@(0,%d1:w),%a1@(0,%d0:w)
0eea: 202e fff2              movel %fp@(-14),%d0
0eee: 0680 0000 0080         addil #128,%d0
0ef4: 2d40 fff2              movel %d0,%fp@(-14)
0ef8: 522e fff9              addqb #1,%fp@(-7)
0efc: 5307                   subqb #1,%d7
0efe: 6400 fe1c              bccw 0xd1c
0f02: 2e1f                   movel %sp@+,%d7
0f04: 522e fff6              addqb #1,%fp@(-10)
0f08: 5307                   subqb #1,%d7
0f0a: 6400 fbe0              bccw 0xaec
0f0e: 2e1f                   movel %sp@+,%d7
0f10: 4cdf 0008              moveml %sp@+,%d3
0f14: 4e5e                   unlk %fp
0f16: 4e75                   rts
0f18: 0000 0000              orib #0,%d0

; ===== entry JT[51] A5+442 =====
0f1c: 4e56 fefc              linkw %fp,#-260
0f20: 2f2e 0014              movel %fp@(20),%sp@-
0f24: 486e ff00              pea %fp@(-256)
0f28: 3f3c 00ff              movew #255,%sp@-
0f2c: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:011a
0f30: 598f                   subql #4,%sp
0f32: 2f3c 6d61 7073         movel #1835102323,%sp@-
0f38: 486e ff00              pea %fp@(-256)
0f3c: a9a1                   TRAP _GetNamedResource
0f3e: 2d5f fefc              movel %sp@+,%fp@(-260)
0f42: 2f2e fefc              movel %fp@(-260),%sp@-
0f46: 4ead 0072              jsr %a5@(114)   ; JT[10] -> CODE1:0b3c
0f4a: 206e fefc              moveal %fp@(-260),%a0
0f4e: 2f10                   movel %a0@,%sp@-
0f50: 2f2e 0010              movel %fp@(16),%sp@-
0f54: 2f2e 000c              movel %fp@(12),%sp@-
0f58: 4ead 007a              jsr %a5@(122)   ; JT[11] -> CODE1:0b7a
0f5c: 2f2e fefc              movel %fp@(-260),%sp@-
0f60: a9a3                   TRAP _ReleaseResource
0f62: 4e5e                   unlk %fp
0f64: 205f                   moveal %sp@+,%a0
0f66: 4fef 0010              lea %sp@(16),%sp
0f6a: 4ed0                   jmp %a0@
0f6c: 0000 0000              orib #0,%d0

; ===== entry JT[50] A5+434 =====
0f70: 4e56 fefe              linkw %fp,#-258
0f74: 558f                   subql #2,%sp
0f76: 487a 01b6              pea %pc@(0x112e)
0f7a: a997                   TRAP _OpenResFile
0f7c: 3d5f fffe              movew %sp@+,%fp@(-2)
0f80: 487a 01ba              pea %pc@(0x113c)
0f84: 2f2d aaf6              movel %a5@(-21770),%sp@-
0f88: 2f3c 0000 0d38         movel #3384,%sp@-
0f8e: 2f0e                   movel %fp,%sp@-
0f90: 4ead 01ba              jsr %a5@(442)   ; JT[51] -> CODE2:0f1c
0f94: 487a 01b0              pea %pc@(0x1146)
0f98: 2f2d be32              movel %a5@(-16846),%sp@-
0f9c: 2f3c 0000 0b00         movel #2816,%sp@-
0fa2: 2f0e                   movel %fp,%sp@-
0fa4: 4ead 01ba              jsr %a5@(442)   ; JT[51] -> CODE2:0f1c
0fa8: 487a 01a8              pea %pc@(0x1152)
0fac: 2f2d bdb2              movel %a5@(-16974),%sp@-
0fb0: 2f3c 0000 0b00         movel #2816,%sp@-
0fb6: 2f0e                   movel %fp,%sp@-
0fb8: 4ead 01ba              jsr %a5@(442)   ; JT[51] -> CODE2:0f1c
0fbc: 487a 01a0              pea %pc@(0x115e)
0fc0: 2f2d d46e              movel %a5@(-11154),%sp@-
0fc4: 2f3c 0000 1c00         movel #7168,%sp@-
0fca: 2f0e                   movel %fp,%sp@-
0fcc: 4ead 01ba              jsr %a5@(442)   ; JT[51] -> CODE2:0f1c
0fd0: 487a 0198              pea %pc@(0x116a)
0fd4: 2f2d d2ce              movel %a5@(-11570),%sp@-
0fd8: 2f3c 0000 1c00         movel #7168,%sp@-
0fde: 2f0e                   movel %fp,%sp@-
0fe0: 4ead 01ba              jsr %a5@(442)   ; JT[51] -> CODE2:0f1c
0fe4: 487a 0190              pea %pc@(0x1176)
0fe8: 2f2d d60a              movel %a5@(-10742),%sp@-
0fec: 2f3c 0000 0480         movel #1152,%sp@-
0ff2: 2f0e                   movel %fp,%sp@-
0ff4: 4ead 01ba              jsr %a5@(442)   ; JT[51] -> CODE2:0f1c
0ff8: 487a 0188              pea %pc@(0x1182)
0ffc: 2f2d d5d6              movel %a5@(-10794),%sp@-
1000: 2f3c 0000 0480         movel #1152,%sp@-
1006: 2f0e                   movel %fp,%sp@-
1008: 4ead 01ba              jsr %a5@(442)   ; JT[51] -> CODE2:0f1c
100c: 487a 0180              pea %pc@(0x118e)
1010: 2f2d abf6              movel %a5@(-21514),%sp@-
1014: 2f3c 0000 0140         movel #320,%sp@-
101a: 2f0e                   movel %fp,%sp@-
101c: 4ead 01ba              jsr %a5@(442)   ; JT[51] -> CODE2:0f1c
1020: 487a 0178              pea %pc@(0x119a)
1024: 2f2d abf2              movel %a5@(-21518),%sp@-
1028: 2f3c 0000 0140         movel #320,%sp@-
102e: 2f0e                   movel %fp,%sp@-
1030: 4ead 01ba              jsr %a5@(442)   ; JT[51] -> CODE2:0f1c
1034: 487a 0170              pea %pc@(0x11a6)
1038: 2f2d ca2a              movel %a5@(-13782),%sp@-
103c: 2f3c 0000 0c00         movel #3072,%sp@-
1042: 2f0e                   movel %fp,%sp@-
1044: 4ead 01ba              jsr %a5@(442)   ; JT[51] -> CODE2:0f1c
1048: 487a 016a              pea %pc@(0x11b4)
104c: 2f2d c036              movel %a5@(-16330),%sp@-
1050: 2f3c 0000 0c00         movel #3072,%sp@-
1056: 2f0e                   movel %fp,%sp@-
1058: 4ead 01ba              jsr %a5@(442)   ; JT[51] -> CODE2:0f1c
105c: 487a 0164              pea %pc@(0x11c2)
1060: 2f2d cb96              movel %a5@(-13418),%sp@-
1064: 2f3c 0000 0c00         movel #3072,%sp@-
106a: 2f0e                   movel %fp,%sp@-
106c: 4ead 01ba              jsr %a5@(442)   ; JT[51] -> CODE2:0f1c
1070: 487a 015e              pea %pc@(0x11d0)
1074: 2f2d c1a2              movel %a5@(-15966),%sp@-
1078: 2f3c 0000 0c00         movel #3072,%sp@-
107e: 2f0e                   movel %fp,%sp@-
1080: 4ead 01ba              jsr %a5@(442)   ; JT[51] -> CODE2:0f1c
1084: 487a 0158              pea %pc@(0x11de)
1088: 2f2d d146              movel %a5@(-11962),%sp@-
108c: 2f3c 0000 0c00         movel #3072,%sp@-
1092: 2f0e                   movel %fp,%sp@-
1094: 4ead 01ba              jsr %a5@(442)   ; JT[51] -> CODE2:0f1c
1098: 487a 0152              pea %pc@(0x11ec)
109c: 2f2d c752              movel %a5@(-14510),%sp@-
10a0: 2f3c 0000 0c00         movel #3072,%sp@-
10a6: 2f0e                   movel %fp,%sp@-
10a8: 4ead 01ba              jsr %a5@(442)   ; JT[51] -> CODE2:0f1c
10ac: 487a 014c              pea %pc@(0x11fa)
10b0: 2f2d cfda              movel %a5@(-12326),%sp@-
10b4: 2f3c 0000 0c00         movel #3072,%sp@-
10ba: 2f0e                   movel %fp,%sp@-
10bc: 4ead 01ba              jsr %a5@(442)   ; JT[51] -> CODE2:0f1c
10c0: 487a 0146              pea %pc@(0x1208)
10c4: 2f2d c5e6              movel %a5@(-14874),%sp@-
10c8: 2f3c 0000 0c00         movel #3072,%sp@-
10ce: 2f0e                   movel %fp,%sp@-
10d0: 4ead 01ba              jsr %a5@(442)   ; JT[51] -> CODE2:0f1c
10d4: 487a 0140              pea %pc@(0x1216)
10d8: 2f2d ce6e              movel %a5@(-12690),%sp@-
10dc: 2f3c 0000 0c00         movel #3072,%sp@-
10e2: 2f0e                   movel %fp,%sp@-
10e4: 4ead 01ba              jsr %a5@(442)   ; JT[51] -> CODE2:0f1c
10e8: 487a 013a              pea %pc@(0x1224)
10ec: 2f2d c47a              movel %a5@(-15238),%sp@-
10f0: 2f3c 0000 0c00         movel #3072,%sp@-
10f6: 2f0e                   movel %fp,%sp@-
10f8: 4ead 01ba              jsr %a5@(442)   ; JT[51] -> CODE2:0f1c
10fc: 487a 0134              pea %pc@(0x1232)
1100: 2f2d cd02              movel %a5@(-13054),%sp@-
1104: 2f3c 0000 0c00         movel #3072,%sp@-
110a: 2f0e                   movel %fp,%sp@-
110c: 4ead 01ba              jsr %a5@(442)   ; JT[51] -> CODE2:0f1c
1110: 487a 012e              pea %pc@(0x1240)
1114: 2f2d c30e              movel %a5@(-15602),%sp@-
1118: 2f3c 0000 0c00         movel #3072,%sp@-
111e: 2f0e                   movel %fp,%sp@-
1120: 4ead 01ba              jsr %a5@(442)   ; JT[51] -> CODE2:0f1c
1124: 3f2e fffe              movew %fp@(-2),%sp@-
1128: a99a                   TRAP _CloseResFile
112a: 4e5e                   unlk %fp
112c: 4e75                   rts
112e: 0d47                   bchg %d6,%d7
1130: 6175                   bsrs 0x11a7
1132: 6e74                   bgts 0x11a8
1134: 6c65                   bges 0x119b
1136: 742e                   moveq #46,%d2
1138: 6d61                   blts 0x119b
113a: 7073                   moveq #115,%d0
113c: 084d                   .short 0x084d
113e: 617a                   bsrs 0x11ba
1140: 654d                   bcss 0x118f
1142: 6170                   bsrs 0x11b4
1144: 7300                   .short 0x7300
1146: 0a4f                   .short 0x0a4f
1148: 626a                   bhis 0x11b4
114a: 5069 634d              addqw #8,%a1@(25421)
114e: 6170                   bsrs 0x11c0
1150: 7300                   .short 0x7300
1152: 0a4f                   .short 0x0a4f
1154: 626a                   bhis 0x11c0
1156: 5368 644d              subqw #1,%a0@(25677)
115a: 6170                   bsrs 0x11cc
115c: 7300                   .short 0x7300
115e: 0b53                   bchg %d5,%a3@
1160: 686f                   bvcs 0x11d1
1162: 7450                   moveq #80,%d2
1164: 6963                   bvss 0x11c9
1166: 4d61                   .short 0x4d61
1168: 7073                   moveq #115,%d0
116a: 0b53                   bchg %d5,%a3@
116c: 686f                   bvcs 0x11dd
116e: 7453                   moveq #83,%d2
1170: 6864                   bvcs 0x11d6
1172: 4d61                   .short 0x4d61
1174: 7073                   moveq #115,%d0
1176: 0b50                   bchg %d5,%a0@
1178: 6f69                   bles 0x11e3
117a: 6e74                   bgts 0x11f0
117c: 6572                   bcss 0x11f0
117e: 4d61                   .short 0x4d61
1180: 7073                   moveq #115,%d0
1182: 0b50                   bchg %d5,%a0@
1184: 6f69                   bles 0x11ef
1186: 6e74                   bgts 0x11fc
1188: 6572                   bcss 0x11fc
118a: 5368 6477              subqw #1,%a0@(25719)
118e: 0a53 796d              eoriw #31085,%a3@
1192: 626f                   bhis 0x1203
1194: 6c4d                   bges 0x11e3
1196: 6170                   bsrs 0x1208
1198: 7300                   .short 0x7300
119a: 0a4e                   .short 0x0a4e
119c: 756d                   .short 0x756d
119e: 6265                   bhis 0x1205
11a0: 724d                   moveq #77,%d1
11a2: 6170                   bsrs 0x1214
11a4: 7300                   .short 0x7300
11a6: 0c47 686f              cmpiw #26735,%d7
11aa: 7374                   .short 0x7374
11ac: 5069 634d              addqw #8,%a1@(25421)
11b0: 6170                   bsrs 0x1222
11b2: 7300                   .short 0x7300
11b4: 0c47 686f              cmpiw #26735,%d7
11b8: 7374                   .short 0x7374
11ba: 5368 644d              subqw #1,%a0@(25677)
11be: 6170                   bsrs 0x1230
11c0: 7300                   .short 0x7300
11c2: 0c47 7275              cmpiw #29301,%d7
11c6: 6e74                   bgts 0x123c
11c8: 5069 634d              addqw #8,%a1@(25421)
11cc: 6170                   bsrs 0x123e
11ce: 7300                   .short 0x7300
11d0: 0c47 7275              cmpiw #29301,%d7
11d4: 6e74                   bgts 0x124a
11d6: 5368 644d              subqw #1,%a0@(25677)
11da: 6170                   bsrs 0x124c
11dc: 7300                   .short 0x7300
11de: 0c44 6561              cmpiw #25953,%d4
11e2: 7468                   moveq #104,%d2
11e4: 5069 634d              addqw #8,%a1@(25421)
11e8: 6170                   bsrs 0x125a
11ea: 7300                   .short 0x7300
11ec: 0c44 6561              cmpiw #25953,%d4
11f0: 7468                   moveq #104,%d2
11f2: 5368 644d              subqw #1,%a0@(25677)
11f6: 6170                   bsrs 0x1268
11f8: 7300                   .short 0x7300
11fa: 0c44 656d              cmpiw #25965,%d4
11fe: 6f6e                   bles 0x126e
1200: 5069 634d              addqw #8,%a1@(25421)
1204: 6170                   bsrs 0x1276
1206: 7300                   .short 0x7300
1208: 0c44 656d              cmpiw #25965,%d4
120c: 6f6e                   bles 0x127c
120e: 5368 644d              subqw #1,%a0@(25677)
1212: 6170                   bsrs 0x1284
1214: 7300                   .short 0x7300
1216: 0c4c                   .short 0x0c4c
1218: 6f62                   bles 0x127c
121a: 6272                   bhis 0x128e
121c: 5069 634d              addqw #8,%a1@(25421)
1220: 6170                   bsrs 0x1292
1222: 7300                   .short 0x7300
1224: 0c4c                   .short 0x0c4c
1226: 6f62                   bles 0x128a
1228: 6272                   bhis 0x129c
122a: 5368 644d              subqw #1,%a0@(25677)
122e: 6170                   bsrs 0x12a0
1230: 7300                   .short 0x7300
1232: 0c53 6f72              cmpiw #28530,%a3@
1236: 6372                   blss 0x12aa
1238: 5069 634d              addqw #8,%a1@(25421)
123c: 6170                   bsrs 0x12ae
123e: 7300                   .short 0x7300
1240: 0c53 6f72              cmpiw #28530,%a3@
1244: 6372                   blss 0x12b8
1246: 5368 644d              subqw #1,%a0@(25677)
124a: 6170                   bsrs 0x12bc
124c: 7300                   .short 0x7300

; ===== entry JT[52] A5+450 =====
124e: 4e56 fef0              linkw %fp,#-272
1252: 48e7 1000              moveml %d3,%sp@-
1256: 2f2e 0008              movel %fp@(8),%sp@-
125a: 486e ff00              pea %fp@(-256)
125e: 3f3c 00ff              movew #255,%sp@-
1262: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:011a
1266: 598f                   subql #4,%sp
1268: 2f3c 4753 4e44         movel #1196641860,%sp@-
126e: 486e ff00              pea %fp@(-256)
1272: a9a1                   TRAP _GetNamedResource
1274: 2d5f fef2              movel %sp@+,%fp@(-270)
1278: 598f                   subql #4,%sp
127a: 2f2e fef2              movel %fp@(-270),%sp@-
127e: 4ead 006a              jsr %a5@(106)   ; JT[9] -> CODE1:0aee
1282: 2d5f fefc              movel %sp@+,%fp@(-260)
1286: 2d7c 0000 0172         movel #370,%fp@(-264)  [+fef8]
128e: 302e 000e              movew %fp@(14),%d0
1292: e548                   lslw #2,%d0
1294: 41ed a47c              lea %a5@(-23428),%a0
1298: 4ab0 0000              tstl %a0@(0,%d0:w)
129c: 6700 0014              beqw 0x12b2
12a0: 302e 000e              movew %fp@(14),%d0
12a4: e548                   lslw #2,%d0
12a6: 41ed a47c              lea %a5@(-23428),%a0
12aa: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
12ae: 4ead 005a              jsr %a5@(90)   ; JT[7] -> CODE1:0aa2
12b2: 302e 000e              movew %fp@(14),%d0
12b6: e548                   lslw #2,%d0
12b8: 598f                   subql #4,%sp
12ba: 222e fefc              movel %fp@(-260),%d1
12be: d2ae fef8              addl %fp@(-264),%d1
12c2: 2f01                   movel %d1,%sp@-
12c4: 2600                   movel %d0,%d3
12c6: 4ead 0052              jsr %a5@(82)   ; JT[6] -> CODE1:0a96
12ca: 43ed a47c              lea %a5@(-23428),%a1
12ce: 239f 3000              movel %sp@+,%a1@(0,%d3:w)
12d2: 302e 000e              movew %fp@(14),%d0
12d6: e548                   lslw #2,%d0
12d8: 322e 000c              movew %fp@(12),%d1
12dc: 48c1                   extl %d1
12de: 43ed a400              lea %a5@(-23552),%a1
12e2: 2381 0000              movel %d1,%a1@(0,%d0:w)
12e6: 302e 000e              movew %fp@(14),%d0
12ea: e548                   lslw #2,%d0
12ec: 598f                   subql #4,%sp
12ee: 322e 000e              movew %fp@(14),%d1
12f2: e549                   lslw #2,%d1
12f4: 41ed a47c              lea %a5@(-23428),%a0
12f8: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
12fc: 2600                   movel %d0,%d3
12fe: 4ead 0062              jsr %a5@(98)   ; JT[8] -> CODE1:0aac
1302: 43ed a384              lea %a5@(-23676),%a1
1306: 239f 3000              movel %sp@+,%a1@(0,%d3:w)
130a: 2f2e fef2              movel %fp@(-270),%sp@-
130e: 4ead 0072              jsr %a5@(114)   ; JT[10] -> CODE1:0b3c
1312: 206e fef2              moveal %fp@(-270),%a0
1316: 2f10                   movel %a0@,%sp@-
1318: 302e 000e              movew %fp@(14),%d0
131c: e548                   lslw #2,%d0
131e: 41ed a47c              lea %a5@(-23428),%a0
1322: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
1326: 2f2e fefc              movel %fp@(-260),%sp@-
132a: 4ead 007a              jsr %a5@(122)   ; JT[11] -> CODE1:0b7a
132e: 2f2e fef2              movel %fp@(-270),%sp@-
1332: a9a3                   TRAP _ReleaseResource
1334: 2f07                   movel %d7,%sp@-
1336: 202e fefc              movel %fp@(-260),%d0
133a: d0ae fef8              addl %fp@(-264),%d0
133e: 5380                   subql #1,%d0
1340: 222e fefc              movel %fp@(-260),%d1
1344: 2e00                   movel %d0,%d7
1346: 9e41                   subw %d1,%d7
1348: 6d00 0026              bltw 0x1370
134c: 3d41 fef6              movew %d1,%fp@(-266)
1350: 302e 000e              movew %fp@(14),%d0
1354: e548                   lslw #2,%d0
1356: 322e fef6              movew %fp@(-266),%d1
135a: 43ed a47c              lea %a5@(-23428),%a1
135e: 2271 0000              moveal %a1@(0,%d0:w),%a1
1362: 13bc 0080 1000         moveb #-128,%a1@(0,%d1:w)
1368: 526e fef6              addqw #1,%fp@(-266)
136c: 51cf ffe2              dbf %d7,0x1350
1370: 2e1f                   movel %sp@+,%d7
1372: 4cdf 0008              moveml %sp@+,%d3
1376: 4e5e                   unlk %fp
1378: 205f                   moveal %sp@+,%a0
137a: 508f                   addql #8,%sp
137c: 4ed0                   jmp %a0@
137e: 0000 0000              orib #0,%d0

; ===== entry JT[53] A5+458 =====
1382: 4e56 fdf8              linkw %fp,#-520
1386: 2f07                   movel %d7,%sp@-
1388: 7000                   moveq #0,%d0
138a: 7e1e                   moveq #30,%d7
138c: 9e40                   subw %d0,%d7
138e: 6d00 001c              bltw 0x13ac
1392: 3d40 fff8              movew %d0,%fp@(-8)
1396: 302e fff8              movew %fp@(-8),%d0
139a: e548                   lslw #2,%d0
139c: 41ed a47c              lea %a5@(-23428),%a0
13a0: 42b0 0000              clrl %a0@(0,%d0:w)
13a4: 526e fff8              addqw #1,%fp@(-8)
13a8: 51cf ffec              dbf %d7,0x1396
13ac: 2e1f                   movel %sp@+,%d7
13ae: 558f                   subql #2,%sp
13b0: 487a 01b4              pea %pc@(0x1566)
13b4: a997                   TRAP _OpenResFile
13b6: 3d5f fffa              movew %sp@+,%fp@(-6)
13ba: 3f3c 0001              movew #1,%sp@-
13be: 3f3c 0064              movew #100,%sp@-
13c2: 487a 01b0              pea %pc@(0x1574)
13c6: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
13ca: 3f3c 0002              movew #2,%sp@-
13ce: 3f3c 0046              movew #70,%sp@-
13d2: 487a 01a6              pea %pc@(0x157a)
13d6: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
13da: 3f3c 0003              movew #3,%sp@-
13de: 3f3c 0028              movew #40,%sp@-
13e2: 487a 019c              pea %pc@(0x1580)
13e6: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
13ea: 3f3c 0004              movew #4,%sp@-
13ee: 3f3c 0028              movew #40,%sp@-
13f2: 487a 0190              pea %pc@(0x1584)
13f6: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
13fa: 3f3c 0006              movew #6,%sp@-
13fe: 3f3c 003c              movew #60,%sp@-
1402: 487a 0186              pea %pc@(0x158a)
1406: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
140a: 3f3c 0007              movew #7,%sp@-
140e: 3f3c 0032              movew #50,%sp@-
1412: 487a 017c              pea %pc@(0x1590)
1416: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
141a: 3f3c 0008              movew #8,%sp@-
141e: 3f3c 0014              movew #20,%sp@-
1422: 487a 0170              pea %pc@(0x1594)
1426: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
142a: 3f3c 0009              movew #9,%sp@-
142e: 3f3c 0032              movew #50,%sp@-
1432: 487a 0166              pea %pc@(0x159a)
1436: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
143a: 3f3c 000a              movew #10,%sp@-
143e: 3f3c 0028              movew #40,%sp@-
1442: 487a 015c              pea %pc@(0x15a0)
1446: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
144a: 3f3c 000b              movew #11,%sp@-
144e: 3f3c 003c              movew #60,%sp@-
1452: 487a 0154              pea %pc@(0x15a8)
1456: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
145a: 3f3c 000c              movew #12,%sp@-
145e: 3f3c 0064              movew #100,%sp@-
1462: 487a 014a              pea %pc@(0x15ae)
1466: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
146a: 3f3c 000d              movew #13,%sp@-
146e: 3f3c 003c              movew #60,%sp@-
1472: 487a 0142              pea %pc@(0x15b6)
1476: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
147a: 3f3c 000e              movew #14,%sp@-
147e: 3f3c 001e              movew #30,%sp@-
1482: 487a 013e              pea %pc@(0x15c2)
1486: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
148a: 3f3c 000f              movew #15,%sp@-
148e: 3f3c 003c              movew #60,%sp@-
1492: 487a 0138              pea %pc@(0x15cc)
1496: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
149a: 3f3c 0018              movew #24,%sp@-
149e: 3f3c 0096              movew #150,%sp@-
14a2: 487a 0132              pea %pc@(0x15d6)
14a6: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
14aa: 3f3c 0019              movew #25,%sp@-
14ae: 3f3c 0096              movew #150,%sp@-
14b2: 487a 012a              pea %pc@(0x15de)
14b6: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
14ba: 3f3c 001a              movew #26,%sp@-
14be: 3f3c 0096              movew #150,%sp@-
14c2: 487a 012c              pea %pc@(0x15f0)
14c6: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
14ca: 3f3c 001b              movew #27,%sp@-
14ce: 3f3c 0096              movew #150,%sp@-
14d2: 487a 012c              pea %pc@(0x1600)
14d6: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
14da: 3f3c 001c              movew #28,%sp@-
14de: 3f3c 0096              movew #150,%sp@-
14e2: 487a 013c              pea %pc@(0x1620)
14e6: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
14ea: 598f                   subql #4,%sp
14ec: 2f3c 0000 02ea         movel #746,%sp@-
14f2: 4ead 0052              jsr %a5@(82)   ; JT[6] -> CODE1:0a96
14f6: 2b5f a47c              movel %sp@+,%a5@(-23428)
14fa: 42ad a400              clrl %a5@(-23552)
14fe: 598f                   subql #4,%sp
1500: 2f2d a47c              movel %a5@(-23428),%sp@-
1504: 4ead 0062              jsr %a5@(98)   ; JT[8] -> CODE1:0aac
1508: 2b5f a384              movel %sp@+,%a5@(-23676)
150c: 2f07                   movel %d7,%sp@-
150e: 7000                   moveq #0,%d0
1510: 3e3c 02e9              movew #745,%d7
1514: 9e40                   subw %d0,%d7
1516: 6d00 001c              bltw 0x1534
151a: 3d40 fff8              movew %d0,%fp@(-8)
151e: 302e fff8              movew %fp@(-8),%d0
1522: 226d a47c              moveal %a5@(-23428),%a1
1526: 13bc 0080 0000         moveb #-128,%a1@(0,%d0:w)
152c: 526e fff8              addqw #1,%fp@(-8)
1530: 51cf ffec              dbf %d7,0x151e
1534: 2e1f                   movel %sp@+,%d7
1536: 2f2d a47c              movel %a5@(-23428),%sp@-
153a: 487a 00f2              pea %pc@(0x162e)
153e: 486e fdf8              pea %fp@(-520)
1542: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:00ee
1546: 487a 00ec              pea %pc@(0x1634)
154a: 486e fdf8              pea %fp@(-520)
154e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1552: 486e fdf8              pea %fp@(-520)
1556: a866                   TRAP _StuffHex
1558: 42ad a37c              clrl %a5@(-23684)
155c: 3f2e fffa              movew %fp@(-6),%sp@-
1560: a99a                   TRAP _CloseResFile
1562: 4e5e                   unlk %fp
1564: 4e75                   rts
1566: 0d47                   bchg %d6,%d7
1568: 6175                   bsrs 0x15df
156a: 6e74                   bgts 0x15e0
156c: 6c65                   bges 0x15d3
156e: 742e                   moveq #46,%d2
1570: 736e                   .short 0x736e
1572: 6473                   bccs 0x15e7
1574: 0445 7869              subiw #30825,%d5
1578: 7400                   moveq #0,%d2
157a: 054d 6167              movepl %a5@(24935),%d2
157e: 6963                   bvss 0x15e3
1580: 0348 6974              movepl %a0@(26996),%d1
1584: 0547                   bchg %d2,%d7
1586: 686f                   bvcs 0x15f7
1588: 7374                   .short 0x7374
158a: 0444 6f6f              subiw #28527,%d4
158e: 7200                   moveq #0,%d1
1590: 034b 6579              movepl %a3@(25977),%d1
1594: 0543                   bchg %d2,%d3
1596: 6865                   bvcs 0x15fd
1598: 7374                   .short 0x7374
159a: 0446 6f6f              subiw #28527,%d6
159e: 6400 064c              bccw 0x1bec
15a2: 6f62                   bles 0x1606
15a4: 6265                   bhis 0x160b
15a6: 7200                   moveq #0,%d1
15a8: 0544                   bchg %d2,%d4
15aa: 6561                   bcss 0x160d
15ac: 7468                   moveq #104,%d2
15ae: 0653 6372              addiw #25458,%a3@
15b2: 6561                   bcss 0x1615
15b4: 6d00 0b54              bltw 0x210a
15b8: 7261                   moveq #97,%d1
15ba: 6e73                   bgts 0x162f
15bc: 706f                   moveq #111,%d0
15be: 7274                   moveq #116,%d1
15c0: 6572                   bcss 0x1634
15c2: 0943                   bchg %d4,%d3
15c4: 6f75                   bles 0x163b
15c6: 6e74                   bgts 0x163c
15c8: 446f 776e              negw %sp@(30574)
15cc: 0948 6561              movepl %a0@(25953),%d4
15d0: 7274                   moveq #116,%d1
15d2: 4265                   clrw %a5@-
15d4: 6174                   bsrs 0x164a
15d6: 0757                   bchg %d3,%sp@
15d8: 656c                   bcss 0x1646
15da: 636f                   blss 0x164b
15dc: 6d65                   blts 0x1643
15de: 104e                   .short 0x104e
15e0: 6565                   bcss 0x1647
15e2: 6473                   bccs 0x1657
15e4: 2046                   moveal %d6,%a0
15e6: 6f6f                   bles 0x1657
15e8: 6420                   bccs 0x160a
15ea: 4261                   clrw %a1@-
15ec: 646c                   bccs 0x165a
15ee: 7900                   .short 0x7900
15f0: 0f49 7320              movepl %a1@(29472),%d7
15f4: 4162                   .short 0x4162
15f6: 6f75                   bles 0x166d
15f8: 7420                   moveq #32,%d2
15fa: 746f                   moveq #111,%d2
15fc: 2044                   moveal %d4,%a0
15fe: 6965                   bvss 0x1665
1600: 1e59                   .short 0x1e59
1602: 6f75                   bles 0x1679
1604: 7220                   moveq #32,%d1
1606: 4c69                   .short 0x4c69
1608: 6665                   bnes 0x166f
160a: 2046                   moveal %d6,%a0
160c: 6f72                   bles 0x1680
160e: 6365                   blss 0x1675
1610: 2069 7320              moveal %a1@(29472),%a0
1614: 5275 6e6e              addqw #1,%a5@(6e,%d6:l:8)
1618: 696e                   bvss 0x1688
161a: 6720                   beqs 0x163c
161c: 4f75                   .short 0x4f75
161e: 7400                   moveq #0,%d2
1620: 0d53                   bchg %d6,%a3@
1622: 686f                   bvcs 0x1693
1624: 7420                   moveq #32,%d2
1626: 7468                   moveq #104,%d2
1628: 6520                   bcss 0x164a
162a: 466f 6f64              notw %sp@(28516)
162e: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
1634: 0830 3030 3035         btst #48,%a0@(35,%d3:w)
163a: 3530 3000              movew %a0@(0,%d3:w),%a2@-
163e: 0000 0000              orib #0,%d0

; ===== entry JT[54] A5+466 =====
1642: 4e56 fefe              linkw %fp,#-258
1646: 486d b004              pea %a5@(-20476)
164a: 487a 0870              pea %pc@(0x1ebc)
164e: 486e fefe              pea %fp@(-258)
1652: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:00ee
1656: 487a 086e              pea %pc@(0x1ec6)
165a: 486e fefe              pea %fp@(-258)
165e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1662: 487a 086c              pea %pc@(0x1ed0)
1666: 486e fefe              pea %fp@(-258)
166a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
166e: 487a 086a              pea %pc@(0x1eda)
1672: 486e fefe              pea %fp@(-258)
1676: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
167a: 487a 0868              pea %pc@(0x1ee4)
167e: 486e fefe              pea %fp@(-258)
1682: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1686: 487a 0866              pea %pc@(0x1eee)
168a: 486e fefe              pea %fp@(-258)
168e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1692: 487a 0864              pea %pc@(0x1ef8)
1696: 486e fefe              pea %fp@(-258)
169a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
169e: 487a 0862              pea %pc@(0x1f02)
16a2: 486e fefe              pea %fp@(-258)
16a6: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
16aa: 487a 0860              pea %pc@(0x1f0c)
16ae: 486e fefe              pea %fp@(-258)
16b2: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
16b6: 487a 085e              pea %pc@(0x1f16)
16ba: 486e fefe              pea %fp@(-258)
16be: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
16c2: 487a 085c              pea %pc@(0x1f20)
16c6: 486e fefe              pea %fp@(-258)
16ca: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
16ce: 487a 085a              pea %pc@(0x1f2a)
16d2: 486e fefe              pea %fp@(-258)
16d6: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
16da: 487a 0858              pea %pc@(0x1f34)
16de: 486e fefe              pea %fp@(-258)
16e2: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
16e6: 486e fefe              pea %fp@(-258)
16ea: a866                   TRAP _StuffHex
16ec: 486d af68              pea %a5@(-20632)
16f0: 487a 084c              pea %pc@(0x1f3e)
16f4: 486e fefe              pea %fp@(-258)
16f8: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:00ee
16fc: 487a 084a              pea %pc@(0x1f48)
1700: 486e fefe              pea %fp@(-258)
1704: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1708: 487a 0848              pea %pc@(0x1f52)
170c: 486e fefe              pea %fp@(-258)
1710: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1714: 487a 0846              pea %pc@(0x1f5c)
1718: 486e fefe              pea %fp@(-258)
171c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1720: 487a 0844              pea %pc@(0x1f66)
1724: 486e fefe              pea %fp@(-258)
1728: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
172c: 487a 0842              pea %pc@(0x1f70)
1730: 486e fefe              pea %fp@(-258)
1734: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1738: 487a 0840              pea %pc@(0x1f7a)
173c: 486e fefe              pea %fp@(-258)
1740: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1744: 487a 083e              pea %pc@(0x1f84)
1748: 486e fefe              pea %fp@(-258)
174c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1750: 487a 083c              pea %pc@(0x1f8e)
1754: 486e fefe              pea %fp@(-258)
1758: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
175c: 487a 083a              pea %pc@(0x1f98)
1760: 486e fefe              pea %fp@(-258)
1764: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1768: 487a 0838              pea %pc@(0x1fa2)
176c: 486e fefe              pea %fp@(-258)
1770: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1774: 487a 0836              pea %pc@(0x1fac)
1778: 486e fefe              pea %fp@(-258)
177c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1780: 487a 0834              pea %pc@(0x1fb6)
1784: 486e fefe              pea %fp@(-258)
1788: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
178c: 487a 0832              pea %pc@(0x1fc0)
1790: 486e fefe              pea %fp@(-258)
1794: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1798: 487a 0830              pea %pc@(0x1fca)
179c: 486e fefe              pea %fp@(-258)
17a0: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
17a4: 487a 082e              pea %pc@(0x1fd4)
17a8: 486e fefe              pea %fp@(-258)
17ac: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
17b0: 487a 082c              pea %pc@(0x1fde)
17b4: 486e fefe              pea %fp@(-258)
17b8: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
17bc: 487a 082a              pea %pc@(0x1fe8)
17c0: 486e fefe              pea %fp@(-258)
17c4: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
17c8: 487a 0828              pea %pc@(0x1ff2)
17cc: 486e fefe              pea %fp@(-258)
17d0: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
17d4: 487a 0826              pea %pc@(0x1ffc)
17d8: 486e fefe              pea %fp@(-258)
17dc: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
17e0: 487a 0824              pea %pc@(0x2006)
17e4: 486e fefe              pea %fp@(-258)
17e8: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
17ec: 487a 0822              pea %pc@(0x2010)
17f0: 486e fefe              pea %fp@(-258)
17f4: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
17f8: 487a 0820              pea %pc@(0x201a)
17fc: 486e fefe              pea %fp@(-258)
1800: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1804: 487a 081e              pea %pc@(0x2024)
1808: 486e fefe              pea %fp@(-258)
180c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1810: 487a 081c              pea %pc@(0x202e)
1814: 486e fefe              pea %fp@(-258)
1818: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
181c: 487a 081a              pea %pc@(0x2038)
1820: 486e fefe              pea %fp@(-258)
1824: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1828: 487a 0818              pea %pc@(0x2042)
182c: 486e fefe              pea %fp@(-258)
1830: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1834: 487a 0816              pea %pc@(0x204c)
1838: 486e fefe              pea %fp@(-258)
183c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1840: 487a 0814              pea %pc@(0x2056)
1844: 486e fefe              pea %fp@(-258)
1848: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
184c: 487a 0812              pea %pc@(0x2060)
1850: 486e fefe              pea %fp@(-258)
1854: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1858: 486e fefe              pea %fp@(-258)
185c: a866                   TRAP _StuffHex
185e: 486d aff8              pea %a5@(-20488)
1862: 487a 0806              pea %pc@(0x206a)
1866: 486e fefe              pea %fp@(-258)
186a: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:00ee
186e: 487a 0804              pea %pc@(0x2074)
1872: 486e fefe              pea %fp@(-258)
1876: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
187a: 487a 0802              pea %pc@(0x207e)
187e: 486e fefe              pea %fp@(-258)
1882: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1886: 486e fefe              pea %fp@(-258)
188a: a866                   TRAP _StuffHex
188c: 486d bda0              pea %a5@(-16992)
1890: 487a 07f6              pea %pc@(0x2088)
1894: 486e fefe              pea %fp@(-258)
1898: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:00ee
189c: 487a 07ee              pea %pc@(0x208c)
18a0: 486e fefe              pea %fp@(-258)
18a4: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
18a8: 487a 07e6              pea %pc@(0x2090)
18ac: 486e fefe              pea %fp@(-258)
18b0: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
18b4: 487a 07de              pea %pc@(0x2094)
18b8: 486e fefe              pea %fp@(-258)
18bc: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
18c0: 487a 07d6              pea %pc@(0x2098)
18c4: 486e fefe              pea %fp@(-258)
18c8: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
18cc: 487a 07ce              pea %pc@(0x209c)
18d0: 486e fefe              pea %fp@(-258)
18d4: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
18d8: 487a 07c6              pea %pc@(0x20a0)
18dc: 486e fefe              pea %fp@(-258)
18e0: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
18e4: 487a 07be              pea %pc@(0x20a4)
18e8: 486e fefe              pea %fp@(-258)
18ec: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
18f0: 487a 07b6              pea %pc@(0x20a8)
18f4: 486e fefe              pea %fp@(-258)
18f8: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
18fc: 487a 07ae              pea %pc@(0x20ac)
1900: 486e fefe              pea %fp@(-258)
1904: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1908: 487a 07a6              pea %pc@(0x20b0)
190c: 486e fefe              pea %fp@(-258)
1910: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1914: 487a 079e              pea %pc@(0x20b4)
1918: 486e fefe              pea %fp@(-258)
191c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1920: 487a 0796              pea %pc@(0x20b8)
1924: 486e fefe              pea %fp@(-258)
1928: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
192c: 486e fefe              pea %fp@(-258)
1930: a866                   TRAP _StuffHex
1932: 486d bd38              pea %a5@(-17096)
1936: 487a 0784              pea %pc@(0x20bc)
193a: 486e fefe              pea %fp@(-258)
193e: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:00ee
1942: 487a 077c              pea %pc@(0x20c0)
1946: 486e fefe              pea %fp@(-258)
194a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
194e: 487a 0774              pea %pc@(0x20c4)
1952: 486e fefe              pea %fp@(-258)
1956: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
195a: 487a 076c              pea %pc@(0x20c8)
195e: 486e fefe              pea %fp@(-258)
1962: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1966: 487a 0764              pea %pc@(0x20cc)
196a: 486e fefe              pea %fp@(-258)
196e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1972: 487a 075c              pea %pc@(0x20d0)
1976: 486e fefe              pea %fp@(-258)
197a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
197e: 487a 0754              pea %pc@(0x20d4)
1982: 486e fefe              pea %fp@(-258)
1986: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
198a: 487a 074c              pea %pc@(0x20d8)
198e: 486e fefe              pea %fp@(-258)
1992: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1996: 487a 0744              pea %pc@(0x20dc)
199a: 486e fefe              pea %fp@(-258)
199e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
19a2: 487a 073c              pea %pc@(0x20e0)
19a6: 486e fefe              pea %fp@(-258)
19aa: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
19ae: 487a 0734              pea %pc@(0x20e4)
19b2: 486e fefe              pea %fp@(-258)
19b6: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
19ba: 487a 072c              pea %pc@(0x20e8)
19be: 486e fefe              pea %fp@(-258)
19c2: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
19c6: 487a 0724              pea %pc@(0x20ec)
19ca: 486e fefe              pea %fp@(-258)
19ce: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
19d2: 487a 071c              pea %pc@(0x20f0)
19d6: 486e fefe              pea %fp@(-258)
19da: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
19de: 487a 0714              pea %pc@(0x20f4)
19e2: 486e fefe              pea %fp@(-258)
19e6: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
19ea: 487a 070c              pea %pc@(0x20f8)
19ee: 486e fefe              pea %fp@(-258)
19f2: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
19f6: 487a 0704              pea %pc@(0x20fc)
19fa: 486e fefe              pea %fp@(-258)
19fe: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1a02: 487a 06fc              pea %pc@(0x2100)
1a06: 486e fefe              pea %fp@(-258)
1a0a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1a0e: 487a 06f4              pea %pc@(0x2104)
1a12: 486e fefe              pea %fp@(-258)
1a16: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1a1a: 487a 06ec              pea %pc@(0x2108)
1a1e: 486e fefe              pea %fp@(-258)
1a22: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1a26: 487a 06e4              pea %pc@(0x210c)
1a2a: 486e fefe              pea %fp@(-258)
1a2e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1a32: 487a 06dc              pea %pc@(0x2110)
1a36: 486e fefe              pea %fp@(-258)
1a3a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1a3e: 487a 06d4              pea %pc@(0x2114)
1a42: 486e fefe              pea %fp@(-258)
1a46: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1a4a: 487a 06cc              pea %pc@(0x2118)
1a4e: 486e fefe              pea %fp@(-258)
1a52: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1a56: 487a 06c4              pea %pc@(0x211c)
1a5a: 486e fefe              pea %fp@(-258)
1a5e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1a62: 487a 06bc              pea %pc@(0x2120)
1a66: 486e fefe              pea %fp@(-258)
1a6a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1a6e: 487a 06b4              pea %pc@(0x2124)
1a72: 486e fefe              pea %fp@(-258)
1a76: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1a7a: 487a 06ac              pea %pc@(0x2128)
1a7e: 486e fefe              pea %fp@(-258)
1a82: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1a86: 487a 06a4              pea %pc@(0x212c)
1a8a: 486e fefe              pea %fp@(-258)
1a8e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1a92: 487a 069c              pea %pc@(0x2130)
1a96: 486e fefe              pea %fp@(-258)
1a9a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1a9e: 487a 0694              pea %pc@(0x2134)
1aa2: 486e fefe              pea %fp@(-258)
1aa6: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1aaa: 487a 068c              pea %pc@(0x2138)
1aae: 486e fefe              pea %fp@(-258)
1ab2: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1ab6: 487a 0684              pea %pc@(0x213c)
1aba: 486e fefe              pea %fp@(-258)
1abe: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1ac2: 487a 067c              pea %pc@(0x2140)
1ac6: 486e fefe              pea %fp@(-258)
1aca: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1ace: 487a 0674              pea %pc@(0x2144)
1ad2: 486e fefe              pea %fp@(-258)
1ad6: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1ada: 487a 066c              pea %pc@(0x2148)
1ade: 486e fefe              pea %fp@(-258)
1ae2: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1ae6: 487a 0664              pea %pc@(0x214c)
1aea: 486e fefe              pea %fp@(-258)
1aee: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1af2: 487a 065c              pea %pc@(0x2150)
1af6: 486e fefe              pea %fp@(-258)
1afa: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1afe: 487a 0654              pea %pc@(0x2154)
1b02: 486e fefe              pea %fp@(-258)
1b06: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1b0a: 487a 064c              pea %pc@(0x2158)
1b0e: 486e fefe              pea %fp@(-258)
1b12: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1b16: 487a 0644              pea %pc@(0x215c)
1b1a: 486e fefe              pea %fp@(-258)
1b1e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1b22: 487a 063c              pea %pc@(0x2160)
1b26: 486e fefe              pea %fp@(-258)
1b2a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1b2e: 487a 0634              pea %pc@(0x2164)
1b32: 486e fefe              pea %fp@(-258)
1b36: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1b3a: 487a 062c              pea %pc@(0x2168)
1b3e: 486e fefe              pea %fp@(-258)
1b42: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1b46: 487a 0624              pea %pc@(0x216c)
1b4a: 486e fefe              pea %fp@(-258)
1b4e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1b52: 487a 061c              pea %pc@(0x2170)
1b56: 486e fefe              pea %fp@(-258)
1b5a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1b5e: 487a 0614              pea %pc@(0x2174)
1b62: 486e fefe              pea %fp@(-258)
1b66: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1b6a: 487a 060c              pea %pc@(0x2178)
1b6e: 486e fefe              pea %fp@(-258)
1b72: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1b76: 487a 0604              pea %pc@(0x217c)
1b7a: 486e fefe              pea %fp@(-258)
1b7e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1b82: 487a 05fc              pea %pc@(0x2180)
1b86: 486e fefe              pea %fp@(-258)
1b8a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1b8e: 487a 05f4              pea %pc@(0x2184)
1b92: 486e fefe              pea %fp@(-258)
1b96: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1b9a: 487a 05ec              pea %pc@(0x2188)
1b9e: 486e fefe              pea %fp@(-258)
1ba2: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1ba6: 487a 05e4              pea %pc@(0x218c)
1baa: 486e fefe              pea %fp@(-258)
1bae: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1bb2: 487a 05dc              pea %pc@(0x2190)
1bb6: 486e fefe              pea %fp@(-258)
1bba: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1bbe: 487a 05d4              pea %pc@(0x2194)
1bc2: 486e fefe              pea %fp@(-258)
1bc6: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1bca: 487a 05cc              pea %pc@(0x2198)
1bce: 486e fefe              pea %fp@(-258)
1bd2: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1bd6: 487a 05c4              pea %pc@(0x219c)
1bda: 486e fefe              pea %fp@(-258)
1bde: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1be2: 487a 05bc              pea %pc@(0x21a0)
1be6: 486e fefe              pea %fp@(-258)
1bea: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1bee: 487a 05b4              pea %pc@(0x21a4)
1bf2: 486e fefe              pea %fp@(-258)
1bf6: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1bfa: 487a 05ac              pea %pc@(0x21a8)
1bfe: 486e fefe              pea %fp@(-258)
1c02: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1c06: 487a 05a4              pea %pc@(0x21ac)
1c0a: 486e fefe              pea %fp@(-258)
1c0e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1c12: 487a 059c              pea %pc@(0x21b0)
1c16: 486e fefe              pea %fp@(-258)
1c1a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1c1e: 487a 0594              pea %pc@(0x21b4)
1c22: 486e fefe              pea %fp@(-258)
1c26: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1c2a: 487a 058c              pea %pc@(0x21b8)
1c2e: 486e fefe              pea %fp@(-258)
1c32: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1c36: 487a 0584              pea %pc@(0x21bc)
1c3a: 486e fefe              pea %fp@(-258)
1c3e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1c42: 487a 057c              pea %pc@(0x21c0)
1c46: 486e fefe              pea %fp@(-258)
1c4a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1c4e: 487a 0574              pea %pc@(0x21c4)
1c52: 486e fefe              pea %fp@(-258)
1c56: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1c5a: 487a 056c              pea %pc@(0x21c8)
1c5e: 486e fefe              pea %fp@(-258)
1c62: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1c66: 487a 0564              pea %pc@(0x21cc)
1c6a: 486e fefe              pea %fp@(-258)
1c6e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1c72: 487a 055c              pea %pc@(0x21d0)
1c76: 486e fefe              pea %fp@(-258)
1c7a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1c7e: 487a 0554              pea %pc@(0x21d4)
1c82: 486e fefe              pea %fp@(-258)
1c86: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1c8a: 487a 054c              pea %pc@(0x21d8)
1c8e: 486e fefe              pea %fp@(-258)
1c92: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1c96: 487a 0544              pea %pc@(0x21dc)
1c9a: 486e fefe              pea %fp@(-258)
1c9e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1ca2: 487a 053c              pea %pc@(0x21e0)
1ca6: 486e fefe              pea %fp@(-258)
1caa: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1cae: 487a 0534              pea %pc@(0x21e4)
1cb2: 486e fefe              pea %fp@(-258)
1cb6: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1cba: 487a 052c              pea %pc@(0x21e8)
1cbe: 486e fefe              pea %fp@(-258)
1cc2: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1cc6: 487a 0524              pea %pc@(0x21ec)
1cca: 486e fefe              pea %fp@(-258)
1cce: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1cd2: 487a 051c              pea %pc@(0x21f0)
1cd6: 486e fefe              pea %fp@(-258)
1cda: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1cde: 487a 0514              pea %pc@(0x21f4)
1ce2: 486e fefe              pea %fp@(-258)
1ce6: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1cea: 487a 050c              pea %pc@(0x21f8)
1cee: 486e fefe              pea %fp@(-258)
1cf2: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1cf6: 487a 0504              pea %pc@(0x21fc)
1cfa: 486e fefe              pea %fp@(-258)
1cfe: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1d02: 487a 04fc              pea %pc@(0x2200)
1d06: 486e fefe              pea %fp@(-258)
1d0a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1d0e: 487a 04f4              pea %pc@(0x2204)
1d12: 486e fefe              pea %fp@(-258)
1d16: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1d1a: 487a 04ec              pea %pc@(0x2208)
1d1e: 486e fefe              pea %fp@(-258)
1d22: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1d26: 487a 04e4              pea %pc@(0x220c)
1d2a: 486e fefe              pea %fp@(-258)
1d2e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1d32: 487a 04dc              pea %pc@(0x2210)
1d36: 486e fefe              pea %fp@(-258)
1d3a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1d3e: 487a 04d4              pea %pc@(0x2214)
1d42: 486e fefe              pea %fp@(-258)
1d46: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1d4a: 487a 04cc              pea %pc@(0x2218)
1d4e: 486e fefe              pea %fp@(-258)
1d52: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1d56: 487a 04c4              pea %pc@(0x221c)
1d5a: 486e fefe              pea %fp@(-258)
1d5e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1d62: 487a 04bc              pea %pc@(0x2220)
1d66: 486e fefe              pea %fp@(-258)
1d6a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1d6e: 487a 04b4              pea %pc@(0x2224)
1d72: 486e fefe              pea %fp@(-258)
1d76: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1d7a: 487a 04ac              pea %pc@(0x2228)
1d7e: 486e fefe              pea %fp@(-258)
1d82: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1d86: 487a 04a4              pea %pc@(0x222c)
1d8a: 486e fefe              pea %fp@(-258)
1d8e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1d92: 487a 049c              pea %pc@(0x2230)
1d96: 486e fefe              pea %fp@(-258)
1d9a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1d9e: 487a 0494              pea %pc@(0x2234)
1da2: 486e fefe              pea %fp@(-258)
1da6: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1daa: 487a 048c              pea %pc@(0x2238)
1dae: 486e fefe              pea %fp@(-258)
1db2: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1db6: 487a 0484              pea %pc@(0x223c)
1dba: 486e fefe              pea %fp@(-258)
1dbe: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1dc2: 487a 047c              pea %pc@(0x2240)
1dc6: 486e fefe              pea %fp@(-258)
1dca: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1dce: 487a 0474              pea %pc@(0x2244)
1dd2: 486e fefe              pea %fp@(-258)
1dd6: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1dda: 487a 046c              pea %pc@(0x2248)
1dde: 486e fefe              pea %fp@(-258)
1de2: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1de6: 487a 0464              pea %pc@(0x224c)
1dea: 486e fefe              pea %fp@(-258)
1dee: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1df2: 487a 045c              pea %pc@(0x2250)
1df6: 486e fefe              pea %fp@(-258)
1dfa: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1dfe: 487a 0454              pea %pc@(0x2254)
1e02: 486e fefe              pea %fp@(-258)
1e06: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1e0a: 487a 044c              pea %pc@(0x2258)
1e0e: 486e fefe              pea %fp@(-258)
1e12: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1e16: 486e fefe              pea %fp@(-258)
1e1a: a866                   TRAP _StuffHex
1e1c: 2f07                   movel %d7,%sp@-
1e1e: 7000                   moveq #0,%d0
1e20: 7e2d                   moveq #45,%d7
1e22: 9e40                   subw %d0,%d7
1e24: 6d00 0024              bltw 0x1e4a
1e28: 3d40 fffe              movew %d0,%fp@(-2)
1e2c: 302e fffe              movew %fp@(-2),%d0
1e30: e348                   lslw #1,%d0
1e32: 322e fffe              movew %fp@(-2),%d1
1e36: c3fc 0003              mulsw #3,%d1
1e3a: 43ed af0c              lea %a5@(-20724),%a1
1e3e: 3381 0000              movew %d1,%a1@(0,%d0:w)
1e42: 526e fffe              addqw #1,%fp@(-2)
1e46: 51cf ffe4              dbf %d7,0x1e2c
1e4a: 2e1f                   movel %sp@+,%d7
1e4c: 2f07                   movel %d7,%sp@-
1e4e: 7000                   moveq #0,%d0
1e50: 7e5f                   moveq #95,%d7
1e52: 9e40                   subw %d0,%d7
1e54: 6d00 0026              bltw 0x1e7c
1e58: 3d40 fffe              movew %d0,%fp@(-2)
1e5c: 302e fffe              movew %fp@(-2),%d0
1e60: e348                   lslw #1,%d0
1e62: 322e fffe              movew %fp@(-2),%d1
1e66: 48c1                   extl %d1
1e68: 83fc 0003              divsw #3,%d1
1e6c: 43ed ae4c              lea %a5@(-20916),%a1
1e70: 3381 0000              movew %d1,%a1@(0,%d0:w)
1e74: 526e fffe              addqw #1,%fp@(-2)
1e78: 51cf ffe2              dbf %d7,0x1e5c
1e7c: 2e1f                   movel %sp@+,%d7
1e7e: 2f07                   movel %d7,%sp@-
1e80: 70a0                   moveq #-96,%d0
1e82: 3e3c 00c0              movew #192,%d7
1e86: 9e40                   subw %d0,%d7
1e88: 6d00 002c              bltw 0x1eb6
1e8c: 3d40 fffe              movew %d0,%fp@(-2)
1e90: 302e fffe              movew %fp@(-2),%d0
1e94: e348                   lslw #1,%d0
1e96: 322e fffe              movew %fp@(-2),%d1
1e9a: 0641 0060              addiw #96,%d1
1e9e: 48c1                   extl %d1
1ea0: 83fc 0060              divsw #96,%d1
1ea4: 4841                   swap %d1
1ea6: 43ed acca              lea %a5@(-21302),%a1
1eaa: 3381 0000              movew %d1,%a1@(0,%d0:w)
1eae: 526e fffe              addqw #1,%fp@(-2)
1eb2: 51cf ffdc              dbf %d7,0x1e90
1eb6: 2e1f                   movel %sp@+,%d7
1eb8: 4e5e                   unlk %fp
1eba: 4e75                   rts
1ebc: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
1ec2: 3030 3000              movew %a0@(0,%d3:w),%d0
1ec6: 0846 4646              bchg #70,%d6
1eca: 4630 3030              notb %a0@(30,%d3:w)
1ece: 3000                   movew %d0,%d0
1ed0: 0830 3030 3046         btst #48,%a0@(46,%d3:w)
1ed6: 4646                   notw %d6
1ed8: 4600                   notb %d0
1eda: 0846 4646              bchg #70,%d6
1ede: 4646                   notw %d6
1ee0: 4646                   notw %d6
1ee2: 4600                   notb %d0
1ee4: 0830 3030 3130         btst #48,%a0@(30303000,%d3:w)  [+3030 3000]
1eee: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
1ef4: 3030 3000              movew %a0@(0,%d3:w),%d0
1ef8: 0830 3030 3146         btst #48,%a0@(0)@(4646)  [+4646]
1f00: 4600                   notb %d0
1f02: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
1f08: 3030 3000              movew %a0@(0,%d3:w),%d0
1f0c: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
1f12: 3030 3100              movew %a0@(0,%d3:w),%d0
1f16: 0846 4646              bchg #70,%d6
1f1a: 4630 3030              notb %a0@(30,%d3:w)
1f1e: 3100                   movew %d0,%a0@-
1f20: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
1f26: 3030 3000              movew %a0@(0,%d3:w),%d0
1f2a: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
1f30: 3030 3000              movew %a0@(0,%d3:w),%d0
1f34: 0830 3030 3130         btst #48,%a0@(30303100,%d3:w)  [+3030 3100]
1f3e: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
1f44: 3030 3000              movew %a0@(0,%d3:w),%d0
1f48: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
1f4e: 3030 3000              movew %a0@(0,%d3:w),%d0
1f52: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
1f58: 3030 3000              movew %a0@(0,%d3:w),%d0
1f5c: 0846 4646              bchg #70,%d6
1f60: 4630 3030              notb %a0@(30,%d3:w)
1f64: 3000                   movew %d0,%d0
1f66: 0846 4646              bchg #70,%d6
1f6a: 4630 3030              notb %a0@(30,%d3:w)
1f6e: 3100                   movew %d0,%a0@-
1f70: 0846 4646              bchg #70,%d6
1f74: 4630 3030              notb %a0@(30,%d3:w)
1f78: 3200                   movew %d0,%d1
1f7a: 0830 3030 3046         btst #48,%a0@(46,%d3:w)
1f80: 4646                   notw %d6
1f82: 4600                   notb %d0
1f84: 0830 3030 3146         btst #48,%a0@(0)@(4646)  [+4646]
1f8c: 4600                   notb %d0
1f8e: 0830 3030 3246         btst #48,%a0@(46,%d3:w:2)
1f94: 4646                   notw %d6
1f96: 4600                   notb %d0
1f98: 0830 3030 3146         btst #48,%a0@(0)@(4646)  [+4646]
1fa0: 4600                   notb %d0
1fa2: 0846 4646              bchg #70,%d6
1fa6: 4646                   notw %d6
1fa8: 4646                   notw %d6
1faa: 4600                   notb %d0
1fac: 0846 4646              bchg #70,%d6
1fb0: 4630 3030              notb %a0@(30,%d3:w)
1fb4: 3100                   movew %d0,%a0@-
1fb6: 0830 3030 3330         btst #48,%a0@(30303000,%d3:w:2)  [+3030 3000]
1fc0: 0830 3030 3330         btst #48,%a0@(30303100,%d3:w:2)  [+3030 3100]
1fca: 0830 3030 3330         btst #48,%a0@(30303200,%d3:w:2)  [+3030 3200]
1fd4: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
1fda: 3030 3000              movew %a0@(0,%d3:w),%d0
1fde: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
1fe4: 3030 3000              movew %a0@(0,%d3:w),%d0
1fe8: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
1fee: 3030 3000              movew %a0@(0,%d3:w),%d0
1ff2: 0830 3030 3146         btst #48,%a0@(0)@(4646)  [+4646]
1ffa: 4600                   notb %d0
1ffc: 0830 3030 3346         btst #48,%a0@(0)@(4646)  [+4646]
2004: 4600                   notb %d0
2006: 0830 3030 3330         btst #48,%a0@(30303100,%d3:w:2)  [+3030 3100]
2010: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
2016: 3030 3000              movew %a0@(0,%d3:w),%d0
201a: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
2020: 3030 3000              movew %a0@(0,%d3:w),%d0
2024: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
202a: 3030 3000              movew %a0@(0,%d3:w),%d0
202e: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
2034: 3030 3300              movew %a0@(0,%d3:w:2),%d0
2038: 0830 3030 3130         btst #48,%a0@(30303300,%d3:w)  [+3030 3300]
2042: 0830 3030 3230         btst #48,%a0@(30,%d3:w:2)
2048: 3030 3300              movew %a0@(0,%d3:w:2),%d0
204c: 0830 3030 3130         btst #48,%a0@(30303300,%d3:w)  [+3030 3300]
2056: 0846 4646              bchg #70,%d6
205a: 4630 3030              notb %a0@(30,%d3:w)
205e: 3300                   movew %d0,%a1@-
2060: 0846 4646              bchg #70,%d6
2064: 4630 3030              notb %a0@(30,%d3:w)
2068: 3100                   movew %d0,%a0@-
206a: 0830 3030 3130         btst #48,%a0@(30303300,%d3:w)  [+3030 3300]
2074: 0830 3030 3330         btst #48,%a0@(30303300,%d3:w:2)  [+3030 3300]
207e: 0830 3030 3330         btst #48,%a0@(30303100,%d3:w:2)  [+3030 3100]
2088: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
208e: 3300                   movew %d0,%a1@-
2090: 0230 3600 0230         andib #0,%a0@(30,%d0:w:2)
2096: 3200                   movew %d0,%d1
2098: 0230 4300 0230         andib #0,%a0@(30,%d0:w:2)
209e: 3000                   movew %d0,%d0
20a0: 0230 3400 0230         andib #0,%a0@(30,%d0:w:2)
20a6: 3000                   movew %d0,%d0
20a8: 0230 3900 0230         andib #0,%a0@(30,%d0:w:2)
20ae: 3100                   movew %d0,%a0@-
20b0: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
20b6: 3000                   movew %d0,%d0
20b8: 0230 3800 0230         andib #0,%a0@(30,%d0:w:2)
20be: 3000                   movew %d0,%d0
20c0: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
20c6: 3000                   movew %d0,%d0
20c8: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
20ce: 3000                   movew %d0,%d0
20d0: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
20d6: 3000                   movew %d0,%d0
20d8: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
20de: 3100                   movew %d0,%a0@-
20e0: 0230 3200 0230         andib #0,%a0@(30,%d0:w:2)
20e6: 3400                   movew %d0,%d2
20e8: 0230 3800 0230         andib #0,%a0@(30,%d0:w:2)
20ee: 3000                   movew %d0,%d0
20f0: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
20f6: 3000                   movew %d0,%d0
20f8: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
20fe: 3200                   movew %d0,%d1
2100: 0230 3400 0230         andib #0,%a0@(30,%d0:w:2)
2106: 3800                   movew %d0,%d4
2108: 0230 3100 0230         andib #0,%a0@(30,%d0:w:2)
210e: 3000                   movew %d0,%d0
2110: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2116: 3000                   movew %d0,%d0
2118: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
211e: 3300                   movew %d0,%a1@-
2120: 0230 3600 0230         andib #0,%a0@(30,%d0:w:2)
2126: 4300                   .short 0x4300
2128: 0230 3900 0230         andib #0,%a0@(30,%d0:w:2)
212e: 3000                   movew %d0,%d0
2130: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2136: 3000                   movew %d0,%d0
2138: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
213e: 3400                   movew %d0,%d2
2140: 0230 3800 0230         andib #0,%a0@(30,%d0:w:2)
2146: 3100                   movew %d0,%a0@-
2148: 0230 3200 0230         andib #0,%a0@(30,%d0:w:2)
214e: 3000                   movew %d0,%d0
2150: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2156: 3000                   movew %d0,%d0
2158: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
215e: 3000                   movew %d0,%d0
2160: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2166: 3000                   movew %d0,%d0
2168: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
216e: 3000                   movew %d0,%d0
2170: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2176: 3000                   movew %d0,%d0
2178: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
217e: 3600                   movew %d0,%d3
2180: 0230 4300 0230         andib #0,%a0@(30,%d0:w:2)
2186: 3900                   movew %d0,%a4@-
2188: 0230 3300 0230         andib #0,%a0@(30,%d0:w:2)
218e: 3000                   movew %d0,%d0
2190: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2196: 3000                   movew %d0,%d0
2198: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
219e: 3000                   movew %d0,%d0
21a0: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
21a6: 3000                   movew %d0,%d0
21a8: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
21ae: 3000                   movew %d0,%d0
21b0: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
21b6: 3000                   movew %d0,%d0
21b8: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
21be: 3800                   movew %d0,%d4
21c0: 0230 3100 0230         andib #0,%a0@(30,%d0:w:2)
21c6: 3200                   movew %d0,%d1
21c8: 0230 3400 0230         andib #0,%a0@(30,%d0:w:2)
21ce: 3000                   movew %d0,%d0
21d0: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
21d6: 3000                   movew %d0,%d0
21d8: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
21de: 3900                   movew %d0,%a4@-
21e0: 0230 3300 0230         andib #0,%a0@(30,%d0:w:2)
21e6: 3600                   movew %d0,%d3
21e8: 0230 4300 0230         andib #0,%a0@(30,%d0:w:2)
21ee: 3000                   movew %d0,%d0
21f0: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
21f6: 3000                   movew %d0,%d0
21f8: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
21fe: 3000                   movew %d0,%d0
2200: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2206: 3000                   movew %d0,%d0
2208: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
220e: 3000                   movew %d0,%d0
2210: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2216: 3000                   movew %d0,%d0
2218: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
221e: 3000                   movew %d0,%d0
2220: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2226: 3000                   movew %d0,%d0
2228: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
222e: 3000                   movew %d0,%d0
2230: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2236: 3000                   movew %d0,%d0
2238: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
223e: 4300                   .short 0x4300
2240: 0230 3900 0230         andib #0,%a0@(30,%d0:w:2)
2246: 3300                   movew %d0,%a1@-
2248: 0230 3600 0230         andib #0,%a0@(30,%d0:w:2)
224e: 3000                   movew %d0,%d0
2250: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2256: 3000                   movew %d0,%d0
2258: 0230 3000 0000         andib #0,%a0@(0,%d0:w)
225e: 0000 4e56              orib #86,%d0
2262: fefa                   .short 0xfefa
2264: 558f                   subql #2,%sp
2266: 487a 0332              pea %pc@(0x259a)
226a: a997                   TRAP _OpenResFile
226c: 3d5f fffa              movew %sp@+,%fp@(-6)
2270: 102e 0008              moveb %fp@(8),%d0
2274: 0c00 0000              cmpib #0,%d0
2278: 6600 0018              bnew 0x2292
227c: 598f                   subql #4,%sp
227e: 2f3c 6d61 7073         movel #1835102323,%sp@-
2284: 487a 0322              pea %pc@(0x25a8)
2288: a9a1                   TRAP _GetNamedResource
228a: 2d5f fffc              movel %sp@+,%fp@(-4)
228e: 6000 0058              braw 0x22e8
2292: 0c00 0001              cmpib #1,%d0
2296: 6600 0018              bnew 0x22b0
229a: 598f                   subql #4,%sp
229c: 2f3c 6d61 7073         movel #1835102323,%sp@-
22a2: 487a 0310              pea %pc@(0x25b4)
22a6: a9a1                   TRAP _GetNamedResource
22a8: 2d5f fffc              movel %sp@+,%fp@(-4)
22ac: 6000 003a              braw 0x22e8
22b0: 0c00 0002              cmpib #2,%d0
22b4: 6600 0018              bnew 0x22ce
22b8: 598f                   subql #4,%sp
22ba: 2f3c 6d61 7073         movel #1835102323,%sp@-
22c0: 487a 02fe              pea %pc@(0x25c0)
22c4: a9a1                   TRAP _GetNamedResource
22c6: 2d5f fffc              movel %sp@+,%fp@(-4)
22ca: 6000 001c              braw 0x22e8
22ce: 0c00 0003              cmpib #3,%d0
22d2: 6600 0014              bnew 0x22e8
22d6: 598f                   subql #4,%sp
22d8: 2f3c 6d61 7073         movel #1835102323,%sp@-
22de: 487a 02ec              pea %pc@(0x25cc)
22e2: a9a1                   TRAP _GetNamedResource
22e4: 2d5f fffc              movel %sp@+,%fp@(-4)
22e8: 2f2e fffc              movel %fp@(-4),%sp@-
22ec: 4ead 0072              jsr %a5@(114)   ; JT[10] -> CODE1:0b3c
22f0: 206e fffc              moveal %fp@(-4),%a0
22f4: 2f10                   movel %a0@,%sp@-
22f6: 302e 000a              movew %fp@(10),%d0
22fa: c1fc 016c              mulsw #364,%d0
22fe: 41ed a6ce              lea %a5@(-22834),%a0
2302: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
2306: 2f3c 0000 1000         movel #4096,%sp@-
230c: 4ead 007a              jsr %a5@(122)   ; JT[11] -> CODE1:0b7a
2310: 2f2e fffc              movel %fp@(-4),%sp@-
2314: a9a3                   TRAP _ReleaseResource
2316: 102e 0008              moveb %fp@(8),%d0
231a: 0c00 0000              cmpib #0,%d0
231e: 6600 0018              bnew 0x2338
2322: 598f                   subql #4,%sp
2324: 2f3c 6d61 7073         movel #1835102323,%sp@-
232a: 487a 02ac              pea %pc@(0x25d8)
232e: a9a1                   TRAP _GetNamedResource
2330: 2d5f fffc              movel %sp@+,%fp@(-4)
2334: 6000 0058              braw 0x238e
2338: 0c00 0001              cmpib #1,%d0
233c: 6600 0018              bnew 0x2356
2340: 598f                   subql #4,%sp
2342: 2f3c 6d61 7073         movel #1835102323,%sp@-
2348: 487a 029a              pea %pc@(0x25e4)
234c: a9a1                   TRAP _GetNamedResource
234e: 2d5f fffc              movel %sp@+,%fp@(-4)
2352: 6000 003a              braw 0x238e
2356: 0c00 0002              cmpib #2,%d0
235a: 6600 0018              bnew 0x2374
235e: 598f                   subql #4,%sp
2360: 2f3c 6d61 7073         movel #1835102323,%sp@-
2366: 487a 0288              pea %pc@(0x25f0)
236a: a9a1                   TRAP _GetNamedResource
236c: 2d5f fffc              movel %sp@+,%fp@(-4)
2370: 6000 001c              braw 0x238e
2374: 0c00 0003              cmpib #3,%d0
2378: 6600 0014              bnew 0x238e
237c: 598f                   subql #4,%sp
237e: 2f3c 6d61 7073         movel #1835102323,%sp@-
2384: 487a 0276              pea %pc@(0x25fc)
2388: a9a1                   TRAP _GetNamedResource
238a: 2d5f fffc              movel %sp@+,%fp@(-4)
238e: 2f2e fffc              movel %fp@(-4),%sp@-
2392: 4ead 0072              jsr %a5@(114)   ; JT[10] -> CODE1:0b3c
2396: 206e fffc              moveal %fp@(-4),%a0
239a: 2f10                   movel %a0@,%sp@-
239c: 302e 000a              movew %fp@(10),%d0
23a0: c1fc 016c              mulsw #364,%d0
23a4: 41ed a3f6              lea %a5@(-23562),%a0
23a8: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
23ac: 2f3c 0000 1000         movel #4096,%sp@-
23b2: 4ead 007a              jsr %a5@(122)   ; JT[11] -> CODE1:0b7a
23b6: 2f2e fffc              movel %fp@(-4),%sp@-
23ba: a9a3                   TRAP _ReleaseResource
23bc: 3f2e fffa              movew %fp@(-6),%sp@-
23c0: a99a                   TRAP _CloseResFile
23c2: 558f                   subql #2,%sp
23c4: 487a 0242              pea %pc@(0x2608)
23c8: a997                   TRAP _OpenResFile
23ca: 3d5f fffa              movew %sp@+,%fp@(-6)
23ce: 102e 0008              moveb %fp@(8),%d0
23d2: 0c00 0000              cmpib #0,%d0
23d6: 6600 006a              bnew 0x2442
23da: 302e 000a              movew %fp@(10),%d0
23de: 0640 000f              addiw #15,%d0
23e2: 3f00                   movew %d0,%sp@-
23e4: 3f3c 0014              movew #20,%sp@-
23e8: 487a 022c              pea %pc@(0x2616)
23ec: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
23f0: 302e 000a              movew %fp@(10),%d0
23f4: c1fc 0003              mulsw #3,%d0
23f8: 0640 000f              addiw #15,%d0
23fc: 3f00                   movew %d0,%sp@-
23fe: 3f3c 0032              movew #50,%sp@-
2402: 487a 0218              pea %pc@(0x261c)
2406: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
240a: 302e 000a              movew %fp@(10),%d0
240e: c1fc 0003              mulsw #3,%d0
2412: 0640 0010              addiw #16,%d0
2416: 3f00                   movew %d0,%sp@-
2418: 3f3c 0032              movew #50,%sp@-
241c: 487a 0204              pea %pc@(0x2622)
2420: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
2424: 302e 000a              movew %fp@(10),%d0
2428: c1fc 0003              mulsw #3,%d0
242c: 0640 0011              addiw #17,%d0
2430: 3f00                   movew %d0,%sp@-
2432: 3f3c 0096              movew #150,%sp@-
2436: 487a 01ee              pea %pc@(0x2626)
243a: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
243e: 6000 014e              braw 0x258e
2442: 0c00 0001              cmpib #1,%d0
2446: 6600 006a              bnew 0x24b2
244a: 302e 000a              movew %fp@(10),%d0
244e: 0640 000f              addiw #15,%d0
2452: 3f00                   movew %d0,%sp@-
2454: 3f3c 0014              movew #20,%sp@-
2458: 487a 01d0              pea %pc@(0x262a)
245c: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
2460: 302e 000a              movew %fp@(10),%d0
2464: c1fc 0003              mulsw #3,%d0
2468: 0640 000f              addiw #15,%d0
246c: 3f00                   movew %d0,%sp@-
246e: 3f3c 0032              movew #50,%sp@-
2472: 487a 01bc              pea %pc@(0x2630)
2476: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
247a: 302e 000a              movew %fp@(10),%d0
247e: c1fc 0003              mulsw #3,%d0
2482: 0640 0010              addiw #16,%d0
2486: 3f00                   movew %d0,%sp@-
2488: 3f3c 0032              movew #50,%sp@-
248c: 487a 01a8              pea %pc@(0x2636)
2490: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
2494: 302e 000a              movew %fp@(10),%d0
2498: c1fc 0003              mulsw #3,%d0
249c: 0640 0011              addiw #17,%d0
24a0: 3f00                   movew %d0,%sp@-
24a2: 3f3c 0096              movew #150,%sp@-
24a6: 487a 0192              pea %pc@(0x263a)
24aa: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
24ae: 6000 00de              braw 0x258e
24b2: 0c00 0002              cmpib #2,%d0
24b6: 6600 006a              bnew 0x2522
24ba: 302e 000a              movew %fp@(10),%d0
24be: 0640 000f              addiw #15,%d0
24c2: 3f00                   movew %d0,%sp@-
24c4: 3f3c 0014              movew #20,%sp@-
24c8: 487a 017a              pea %pc@(0x2644)
24cc: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
24d0: 302e 000a              movew %fp@(10),%d0
24d4: c1fc 0003              mulsw #3,%d0
24d8: 0640 000f              addiw #15,%d0
24dc: 3f00                   movew %d0,%sp@-
24de: 3f3c 0032              movew #50,%sp@-
24e2: 487a 0164              pea %pc@(0x2648)
24e6: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
24ea: 302e 000a              movew %fp@(10),%d0
24ee: c1fc 0003              mulsw #3,%d0
24f2: 0640 0010              addiw #16,%d0
24f6: 3f00                   movew %d0,%sp@-
24f8: 3f3c 0032              movew #50,%sp@-
24fc: 487a 0150              pea %pc@(0x264e)
2500: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
2504: 302e 000a              movew %fp@(10),%d0
2508: c1fc 0003              mulsw #3,%d0
250c: 0640 0011              addiw #17,%d0
2510: 3f00                   movew %d0,%sp@-
2512: 3f3c 0096              movew #150,%sp@-
2516: 487a 013a              pea %pc@(0x2652)
251a: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
251e: 6000 006e              braw 0x258e
2522: 0c00 0003              cmpib #3,%d0
2526: 6600 0066              bnew 0x258e
252a: 302e 000a              movew %fp@(10),%d0
252e: 0640 000f              addiw #15,%d0
2532: 3f00                   movew %d0,%sp@-
2534: 3f3c 0014              movew #20,%sp@-
2538: 487a 0120              pea %pc@(0x265a)
253c: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
2540: 302e 000a              movew %fp@(10),%d0
2544: c1fc 0003              mulsw #3,%d0
2548: 0640 000f              addiw #15,%d0
254c: 3f00                   movew %d0,%sp@-
254e: 3f3c 0032              movew #50,%sp@-
2552: 487a 0110              pea %pc@(0x2664)
2556: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
255a: 302e 000a              movew %fp@(10),%d0
255e: c1fc 0003              mulsw #3,%d0
2562: 0640 0010              addiw #16,%d0
2566: 3f00                   movew %d0,%sp@-
2568: 3f3c 0032              movew #50,%sp@-
256c: 487a 00fc              pea %pc@(0x266a)
2570: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
2574: 302e 000a              movew %fp@(10),%d0
2578: c1fc 0003              mulsw #3,%d0
257c: 0640 0011              addiw #17,%d0
2580: 3f00                   movew %d0,%sp@-
2582: 3f3c 0096              movew #150,%sp@-
2586: 487a 00e6              pea %pc@(0x266e)
258a: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:124e
258e: 3f2e fffa              movew %fp@(-6),%sp@-
2592: a99a                   TRAP _CloseResFile
2594: 4e5e                   unlk %fp
2596: 2e9f                   movel %sp@+,%sp@
2598: 4e75                   rts
259a: 0d47                   bchg %d6,%d7
259c: 6175                   bsrs 0x2613
259e: 6e74                   bgts 0x2614
25a0: 6c65                   bges 0x2607
25a2: 742e                   moveq #46,%d2
25a4: 6d61                   blts 0x2607
25a6: 7073                   moveq #115,%d0
25a8: 0a45 6c66              eoriw #27750,%d5
25ac: 5069 634d              addqw #8,%a1@(25421)
25b0: 6170                   bsrs 0x2622
25b2: 7300                   .short 0x7300
25b4: 0a56 616c              eoriw #24940,%fp@
25b8: 5069 634d              addqw #8,%a1@(25421)
25bc: 6170                   bsrs 0x262e
25be: 7300                   .short 0x7300
25c0: 0a57 6172              eoriw #24946,%sp@
25c4: 5069 634d              addqw #8,%a1@(25421)
25c8: 6170                   bsrs 0x263a
25ca: 7300                   .short 0x7300
25cc: 0a57 697a              eoriw #27002,%sp@
25d0: 5069 634d              addqw #8,%a1@(25421)
25d4: 6170                   bsrs 0x2646
25d6: 7300                   .short 0x7300
25d8: 0a45 6c66              eoriw #27750,%d5
25dc: 5368 644d              subqw #1,%a0@(25677)
25e0: 6170                   bsrs 0x2652
25e2: 7300                   .short 0x7300
25e4: 0a56 616c              eoriw #24940,%fp@
25e8: 5368 644d              subqw #1,%a0@(25677)
25ec: 6170                   bsrs 0x265e
25ee: 7300                   .short 0x7300
25f0: 0a57 6172              eoriw #24946,%sp@
25f4: 5368 644d              subqw #1,%a0@(25677)
25f8: 6170                   bsrs 0x266a
25fa: 7300                   .short 0x7300
25fc: 0a57 697a              eoriw #27002,%sp@
2600: 5368 644d              subqw #1,%a0@(25677)
2604: 6170                   bsrs 0x2676
2606: 7300                   .short 0x7300
2608: 0d47                   bchg %d6,%d7
260a: 6175                   bsrs 0x2681
260c: 6e74                   bgts 0x2682
260e: 6c65                   bges 0x2675
2610: 742e                   moveq #46,%d2
2612: 736e                   .short 0x736e
2614: 6473                   bccs 0x2689
2616: 0561                   bchg %d2,%a1@-
2618: 7272                   moveq #114,%d1
261a: 6f77                   bles 0x2693
261c: 0445 6f6f              subiw #28527,%d5
2620: 6800 0345              bvcw 0x2967
2624: 6f77                   bles 0x269d
2626: 0345                   bchg %d1,%d5
2628: 6c66                   bges 0x2690
262a: 0573 776f 7264         bchg %d2,%a3@(7264)@(4566f6f)  [+0456 6f6f]
2634: 6800 0356              bvcw 0x298c
2638: 6f77                   bles 0x26b1
263a: 0856 616c              bchg #108,%fp@
263e: 6b79                   bmis 0x26b9
2640: 7269                   moveq #105,%d1
2642: 6500 0361              bcsw 0x29a5
2646: 7865                   moveq #101,%d4
2648: 0457 6f6f              subiw #28527,%sp@
264c: 6800 0357              bvcw 0x29a5
2650: 6f77                   bles 0x26c9
2652: 0757                   bchg %d3,%sp@
2654: 6172                   bsrs 0x26c8
2656: 7269                   moveq #105,%d1
2658: 6f72                   bles 0x26cc
265a: 0866 6972              bchg #114,%fp@-
265e: 6562                   bcss 0x26c2
2660: 616c                   bsrs 0x26ce
2662: 6c00 045a              bgew 0x2abe
2666: 6f6f                   bles 0x26d7
2668: 6800 035a              bvcw 0x29c4
266c: 6f77                   bles 0x26e5
266e: 0657 697a              addiw #27002,%sp@
2672: 6172                   bsrs 0x26e6
2674: 6400 0000              bccw 0x2676
2678: 0000 4e56              orib #86,%d0
267c: fff4                   .short 0xfff4
267e: 558f                   subql #2,%sp
2680: 487a 0128              pea %pc@(0x27aa)
2684: a997                   TRAP _OpenResFile
2686: 3d5f fffa              movew %sp@+,%fp@(-6)
268a: 302e 0008              movew %fp@(8),%d0
268e: 0c40 0000              cmpiw #0,%d0
2692: 6600 0018              bnew 0x26ac
2696: 598f                   subql #4,%sp
2698: 2f3c 6d61 7073         movel #1835102323,%sp@-
269e: 487a 0118              pea %pc@(0x27b8)
26a2: a9a1                   TRAP _GetNamedResource
26a4: 2d5f fffc              movel %sp@+,%fp@(-4)
26a8: 6000 00d0              braw 0x277a
26ac: 0c40 0001              cmpiw #1,%d0
26b0: 6600 0018              bnew 0x26ca
26b4: 598f                   subql #4,%sp
26b6: 2f3c 6d61 7073         movel #1835102323,%sp@-
26bc: 487a 0102              pea %pc@(0x27c0)
26c0: a9a1                   TRAP _GetNamedResource
26c2: 2d5f fffc              movel %sp@+,%fp@(-4)
26c6: 6000 00b2              braw 0x277a
26ca: 0c40 0002              cmpiw #2,%d0
26ce: 6600 0018              bnew 0x26e8
26d2: 598f                   subql #4,%sp
26d4: 2f3c 6d61 7073         movel #1835102323,%sp@-
26da: 487a 00ec              pea %pc@(0x27c8)
26de: a9a1                   TRAP _GetNamedResource
26e0: 2d5f fffc              movel %sp@+,%fp@(-4)
26e4: 6000 0094              braw 0x277a
26e8: 0c40 0003              cmpiw #3,%d0
26ec: 6600 0018              bnew 0x2706
26f0: 598f                   subql #4,%sp
26f2: 2f3c 6d61 7073         movel #1835102323,%sp@-
26f8: 487a 00d6              pea %pc@(0x27d0)
26fc: a9a1                   TRAP _GetNamedResource
26fe: 2d5f fffc              movel %sp@+,%fp@(-4)
2702: 6000 0076              braw 0x277a
2706: 0c40 0004              cmpiw #4,%d0
270a: 6600 0018              bnew 0x2724
270e: 598f                   subql #4,%sp
2710: 2f3c 6d61 7073         movel #1835102323,%sp@-
2716: 487a 00c0              pea %pc@(0x27d8)
271a: a9a1                   TRAP _GetNamedResource
271c: 2d5f fffc              movel %sp@+,%fp@(-4)
2720: 6000 0058              braw 0x277a
2724: 0c40 0005              cmpiw #5,%d0
2728: 6600 0018              bnew 0x2742
272c: 598f                   subql #4,%sp
272e: 2f3c 6d61 7073         movel #1835102323,%sp@-
2734: 487a 00aa              pea %pc@(0x27e0)
2738: a9a1                   TRAP _GetNamedResource
273a: 2d5f fffc              movel %sp@+,%fp@(-4)
273e: 6000 003a              braw 0x277a
2742: 0c40 0006              cmpiw #6,%d0
2746: 6600 0018              bnew 0x2760
274a: 598f                   subql #4,%sp
274c: 2f3c 6d61 7073         movel #1835102323,%sp@-
2752: 487a 0094              pea %pc@(0x27e8)
2756: a9a1                   TRAP _GetNamedResource
2758: 2d5f fffc              movel %sp@+,%fp@(-4)
275c: 6000 001c              braw 0x277a
2760: 0c40 0007              cmpiw #7,%d0
2764: 6600 0014              bnew 0x277a
2768: 598f                   subql #4,%sp
276a: 2f3c 6d61 7073         movel #1835102323,%sp@-
2770: 487a 007e              pea %pc@(0x27f0)
2774: a9a1                   TRAP _GetNamedResource
2776: 2d5f fffc              movel %sp@+,%fp@(-4)
277a: 2f2e fffc              movel %fp@(-4),%sp@-
277e: 4ead 0072              jsr %a5@(114)   ; JT[10] -> CODE1:0b3c
2782: 206e fffc              moveal %fp@(-4),%a0
2786: 2f10                   movel %a0@,%sp@-
2788: 2f2d aaf6              movel %a5@(-21770),%sp@-
278c: 2f3c 0000 0630         movel #1584,%sp@-
2792: 4ead 007a              jsr %a5@(122)   ; JT[11] -> CODE1:0b7a
2796: 2f2e fffc              movel %fp@(-4),%sp@-
279a: a9a3                   TRAP _ReleaseResource
279c: 3f2e fffa              movew %fp@(-6),%sp@-
27a0: a99a                   TRAP _CloseResFile
27a2: 4e5e                   unlk %fp
27a4: 205f                   moveal %sp@+,%a0
27a6: 548f                   addql #2,%sp
27a8: 4ed0                   jmp %a0@
27aa: 0d47                   bchg %d6,%d7
27ac: 6175                   bsrs 0x2823
27ae: 6e74                   bgts 0x2824
27b0: 6c65                   bges 0x2817
27b2: 742e                   moveq #46,%d2
27b4: 6d61                   blts 0x2817
27b6: 7073                   moveq #115,%d0
27b8: 0646 6c6f              addiw #27759,%d6
27bc: 6f72                   bles 0x2830
27be: 3000                   movew %d0,%d0
27c0: 0646 6c6f              addiw #27759,%d6
27c4: 6f72                   bles 0x2838
27c6: 3100                   movew %d0,%a0@-
27c8: 0646 6c6f              addiw #27759,%d6
27cc: 6f72                   bles 0x2840
27ce: 3200                   movew %d0,%d1
27d0: 0646 6c6f              addiw #27759,%d6
27d4: 6f72                   bles 0x2848
27d6: 3300                   movew %d0,%a1@-
27d8: 0646 6c6f              addiw #27759,%d6
27dc: 6f72                   bles 0x2850
27de: 3400                   movew %d0,%d2
27e0: 0646 6c6f              addiw #27759,%d6
27e4: 6f72                   bles 0x2858
27e6: 3500                   movew %d0,%a2@-
27e8: 0646 6c6f              addiw #27759,%d6
27ec: 6f72                   bles 0x2860
27ee: 3600                   movew %d0,%d3
27f0: 0646 6c6f              addiw #27759,%d6
27f4: 6f72                   bles 0x2868
27f6: 3700                   movew %d0,%a3@-
27f8: 0000 0000              orib #0,%d0

; ===== entry JT[43] A5+378 =====
27fc: 4e56 fffa              linkw %fp,#-6
2800: 558f                   subql #2,%sp
2802: 487a 00ec              pea %pc@(0x28f0)
2806: a997                   TRAP _OpenResFile
2808: 3d5f fffa              movew %sp@+,%fp@(-6)
280c: 302e 0008              movew %fp@(8),%d0
2810: 0c40 0000              cmpiw #0,%d0
2814: 6600 0018              bnew 0x282e
2818: 598f                   subql #4,%sp
281a: 2f3c 6d61 7073         movel #1835102323,%sp@-
2820: 487a 00dc              pea %pc@(0x28fe)
2824: a9a1                   TRAP _GetNamedResource
2826: 2d5f fffc              movel %sp@+,%fp@(-4)
282a: 6000 0094              braw 0x28c0
282e: 0c40 0001              cmpiw #1,%d0
2832: 6600 0018              bnew 0x284c
2836: 598f                   subql #4,%sp
2838: 2f3c 6d61 7073         movel #1835102323,%sp@-
283e: 487a 00c4              pea %pc@(0x2904)
2842: a9a1                   TRAP _GetNamedResource
2844: 2d5f fffc              movel %sp@+,%fp@(-4)
2848: 6000 0076              braw 0x28c0
284c: 0c40 0002              cmpiw #2,%d0
2850: 6600 0018              bnew 0x286a
2854: 598f                   subql #4,%sp
2856: 2f3c 6d61 7073         movel #1835102323,%sp@-
285c: 487a 00ac              pea %pc@(0x290a)
2860: a9a1                   TRAP _GetNamedResource
2862: 2d5f fffc              movel %sp@+,%fp@(-4)
2866: 6000 0058              braw 0x28c0
286a: 0c40 0003              cmpiw #3,%d0
286e: 6600 0018              bnew 0x2888
2872: 598f                   subql #4,%sp
2874: 2f3c 6d61 7073         movel #1835102323,%sp@-
287a: 487a 0094              pea %pc@(0x2910)
287e: a9a1                   TRAP _GetNamedResource
2880: 2d5f fffc              movel %sp@+,%fp@(-4)
2884: 6000 003a              braw 0x28c0
2888: 0c40 0004              cmpiw #4,%d0
288c: 6600 0018              bnew 0x28a6
2890: 598f                   subql #4,%sp
2892: 2f3c 6d61 7073         movel #1835102323,%sp@-
2898: 487a 007c              pea %pc@(0x2916)
289c: a9a1                   TRAP _GetNamedResource
289e: 2d5f fffc              movel %sp@+,%fp@(-4)
28a2: 6000 001c              braw 0x28c0
28a6: 0c40 0005              cmpiw #5,%d0
28aa: 6600 0014              bnew 0x28c0
28ae: 598f                   subql #4,%sp
28b0: 2f3c 6d61 7073         movel #1835102323,%sp@-
28b6: 487a 0064              pea %pc@(0x291c)
28ba: a9a1                   TRAP _GetNamedResource
28bc: 2d5f fffc              movel %sp@+,%fp@(-4)
28c0: 2f2e fffc              movel %fp@(-4),%sp@-
28c4: 4ead 0072              jsr %a5@(114)   ; JT[10] -> CODE1:0b3c
28c8: 206e fffc              moveal %fp@(-4),%a0
28cc: 2f10                   movel %a0@,%sp@-
28ce: 2f2d ab4e              movel %a5@(-21682),%sp@-
28d2: 2f3c 0000 0558         movel #1368,%sp@-
28d8: 4ead 007a              jsr %a5@(122)   ; JT[11] -> CODE1:0b7a
28dc: 2f2e fffc              movel %fp@(-4),%sp@-
28e0: a9a3                   TRAP _ReleaseResource
28e2: 3f2e fffa              movew %fp@(-6),%sp@-
28e6: a99a                   TRAP _CloseResFile
28e8: 4e5e                   unlk %fp
28ea: 205f                   moveal %sp@+,%a0
28ec: 548f                   addql #2,%sp
28ee: 4ed0                   jmp %a0@
28f0: 0d47                   bchg %d6,%d7
28f2: 6175                   bsrs 0x2969
28f4: 6e74                   bgts 0x296a
28f6: 6c65                   bges 0x295d
28f8: 742e                   moveq #46,%d2
28fa: 6d61                   blts 0x295d
28fc: 7073                   moveq #115,%d0
28fe: 0557                   bchg %d2,%sp@
2900: 616c                   bsrs 0x296e
2902: 6c30                   bges 0x2934
2904: 0557                   bchg %d2,%sp@
2906: 616c                   bsrs 0x2974
2908: 6c31                   bges 0x293b
290a: 0557                   bchg %d2,%sp@
290c: 616c                   bsrs 0x297a
290e: 6c32                   bges 0x2942
2910: 0557                   bchg %d2,%sp@
2912: 616c                   bsrs 0x2980
2914: 6c33                   bges 0x2949
2916: 0557                   bchg %d2,%sp@
2918: 616c                   bsrs 0x2986
291a: 6c34                   bges 0x2950
291c: 0557                   bchg %d2,%sp@
291e: 616c                   bsrs 0x298c
2920: 6c35                   bges 0x2957
2922: 0000 0000              orib #0,%d0

; ===== entry JT[55] A5+474 =====
2926: 4e56 fef8              linkw %fp,#-264
292a: 598f                   subql #4,%sp
292c: 2f3c 0000 0100         movel #256,%sp@-
2932: 4ead 0052              jsr %a5@(82)   ; JT[6] -> CODE1:0a96
2936: 2d5f fffc              movel %sp@+,%fp@(-4)
293a: 2d6e fffc 000c         movel %fp@(-4),%fp@(12)
2940: 2f2e fffc              movel %fp@(-4),%sp@-
2944: 487a 030a              pea %pc@(0x2c50)
2948: 486e fef8              pea %fp@(-264)
294c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:00ee
2950: 487a 0304              pea %pc@(0x2c56)
2954: 486e fef8              pea %fp@(-264)
2958: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
295c: 487a 02fe              pea %pc@(0x2c5c)
2960: 486e fef8              pea %fp@(-264)
2964: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2968: 487a 02f8              pea %pc@(0x2c62)
296c: 486e fef8              pea %fp@(-264)
2970: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2974: 487a 02f2              pea %pc@(0x2c68)
2978: 486e fef8              pea %fp@(-264)
297c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2980: 487a 02ec              pea %pc@(0x2c6e)
2984: 486e fef8              pea %fp@(-264)
2988: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
298c: 487a 02e6              pea %pc@(0x2c74)
2990: 486e fef8              pea %fp@(-264)
2994: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2998: 487a 02e0              pea %pc@(0x2c7a)
299c: 486e fef8              pea %fp@(-264)
29a0: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
29a4: 487a 02da              pea %pc@(0x2c80)
29a8: 486e fef8              pea %fp@(-264)
29ac: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
29b0: 487a 02d4              pea %pc@(0x2c86)
29b4: 486e fef8              pea %fp@(-264)
29b8: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
29bc: 487a 02ce              pea %pc@(0x2c8c)
29c0: 486e fef8              pea %fp@(-264)
29c4: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
29c8: 487a 02c8              pea %pc@(0x2c92)
29cc: 486e fef8              pea %fp@(-264)
29d0: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
29d4: 487a 02c2              pea %pc@(0x2c98)
29d8: 486e fef8              pea %fp@(-264)
29dc: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
29e0: 487a 02bc              pea %pc@(0x2c9e)
29e4: 486e fef8              pea %fp@(-264)
29e8: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
29ec: 487a 02b6              pea %pc@(0x2ca4)
29f0: 486e fef8              pea %fp@(-264)
29f4: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
29f8: 487a 02b0              pea %pc@(0x2caa)
29fc: 486e fef8              pea %fp@(-264)
2a00: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2a04: 487a 02aa              pea %pc@(0x2cb0)
2a08: 486e fef8              pea %fp@(-264)
2a0c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2a10: 487a 02a4              pea %pc@(0x2cb6)
2a14: 486e fef8              pea %fp@(-264)
2a18: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2a1c: 487a 029e              pea %pc@(0x2cbc)
2a20: 486e fef8              pea %fp@(-264)
2a24: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2a28: 487a 0298              pea %pc@(0x2cc2)
2a2c: 486e fef8              pea %fp@(-264)
2a30: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2a34: 487a 0292              pea %pc@(0x2cc8)
2a38: 486e fef8              pea %fp@(-264)
2a3c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2a40: 487a 028c              pea %pc@(0x2cce)
2a44: 486e fef8              pea %fp@(-264)
2a48: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2a4c: 487a 0286              pea %pc@(0x2cd4)
2a50: 486e fef8              pea %fp@(-264)
2a54: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2a58: 487a 0280              pea %pc@(0x2cda)
2a5c: 486e fef8              pea %fp@(-264)
2a60: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2a64: 487a 027a              pea %pc@(0x2ce0)
2a68: 486e fef8              pea %fp@(-264)
2a6c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2a70: 487a 0274              pea %pc@(0x2ce6)
2a74: 486e fef8              pea %fp@(-264)
2a78: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2a7c: 487a 026e              pea %pc@(0x2cec)
2a80: 486e fef8              pea %fp@(-264)
2a84: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2a88: 487a 0268              pea %pc@(0x2cf2)
2a8c: 486e fef8              pea %fp@(-264)
2a90: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2a94: 487a 0262              pea %pc@(0x2cf8)
2a98: 486e fef8              pea %fp@(-264)
2a9c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2aa0: 487a 025c              pea %pc@(0x2cfe)
2aa4: 486e fef8              pea %fp@(-264)
2aa8: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2aac: 487a 0256              pea %pc@(0x2d04)
2ab0: 486e fef8              pea %fp@(-264)
2ab4: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2ab8: 486e fef8              pea %fp@(-264)
2abc: a866                   TRAP _StuffHex
2abe: 202e fffc              movel %fp@(-4),%d0
2ac2: 0680 0000 003e         addil #62,%d0
2ac8: 2f00                   movel %d0,%sp@-
2aca: 487a 023e              pea %pc@(0x2d0a)
2ace: 486e fef8              pea %fp@(-264)
2ad2: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:00ee
2ad6: 487a 0238              pea %pc@(0x2d10)
2ada: 486e fef8              pea %fp@(-264)
2ade: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2ae2: 487a 0232              pea %pc@(0x2d16)
2ae6: 486e fef8              pea %fp@(-264)
2aea: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2aee: 487a 022c              pea %pc@(0x2d1c)
2af2: 486e fef8              pea %fp@(-264)
2af6: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2afa: 487a 0226              pea %pc@(0x2d22)
2afe: 486e fef8              pea %fp@(-264)
2b02: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2b06: 487a 0220              pea %pc@(0x2d28)
2b0a: 486e fef8              pea %fp@(-264)
2b0e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2b12: 487a 021a              pea %pc@(0x2d2e)
2b16: 486e fef8              pea %fp@(-264)
2b1a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2b1e: 487a 0214              pea %pc@(0x2d34)
2b22: 486e fef8              pea %fp@(-264)
2b26: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2b2a: 487a 020e              pea %pc@(0x2d3a)
2b2e: 486e fef8              pea %fp@(-264)
2b32: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2b36: 487a 0208              pea %pc@(0x2d40)
2b3a: 486e fef8              pea %fp@(-264)
2b3e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2b42: 487a 0202              pea %pc@(0x2d46)
2b46: 486e fef8              pea %fp@(-264)
2b4a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2b4e: 487a 01fc              pea %pc@(0x2d4c)
2b52: 486e fef8              pea %fp@(-264)
2b56: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2b5a: 487a 01f6              pea %pc@(0x2d52)
2b5e: 486e fef8              pea %fp@(-264)
2b62: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2b66: 487a 01f0              pea %pc@(0x2d58)
2b6a: 486e fef8              pea %fp@(-264)
2b6e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2b72: 487a 01ea              pea %pc@(0x2d5e)
2b76: 486e fef8              pea %fp@(-264)
2b7a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2b7e: 487a 01e4              pea %pc@(0x2d64)
2b82: 486e fef8              pea %fp@(-264)
2b86: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2b8a: 487a 01de              pea %pc@(0x2d6a)
2b8e: 486e fef8              pea %fp@(-264)
2b92: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2b96: 487a 01d8              pea %pc@(0x2d70)
2b9a: 486e fef8              pea %fp@(-264)
2b9e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2ba2: 487a 01d2              pea %pc@(0x2d76)
2ba6: 486e fef8              pea %fp@(-264)
2baa: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2bae: 487a 01cc              pea %pc@(0x2d7c)
2bb2: 486e fef8              pea %fp@(-264)
2bb6: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2bba: 487a 01c6              pea %pc@(0x2d82)
2bbe: 486e fef8              pea %fp@(-264)
2bc2: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2bc6: 487a 01c0              pea %pc@(0x2d88)
2bca: 486e fef8              pea %fp@(-264)
2bce: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2bd2: 487a 01ba              pea %pc@(0x2d8e)
2bd6: 486e fef8              pea %fp@(-264)
2bda: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2bde: 487a 01b4              pea %pc@(0x2d94)
2be2: 486e fef8              pea %fp@(-264)
2be6: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2bea: 487a 01ae              pea %pc@(0x2d9a)
2bee: 486e fef8              pea %fp@(-264)
2bf2: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2bf6: 487a 01a8              pea %pc@(0x2da0)
2bfa: 486e fef8              pea %fp@(-264)
2bfe: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2c02: 487a 01a2              pea %pc@(0x2da6)
2c06: 486e fef8              pea %fp@(-264)
2c0a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2c0e: 487a 019c              pea %pc@(0x2dac)
2c12: 486e fef8              pea %fp@(-264)
2c16: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2c1a: 487a 0196              pea %pc@(0x2db2)
2c1e: 486e fef8              pea %fp@(-264)
2c22: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2c26: 487a 0190              pea %pc@(0x2db8)
2c2a: 486e fef8              pea %fp@(-264)
2c2e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2c32: 486e fef8              pea %fp@(-264)
2c36: a866                   TRAP _StuffHex
2c38: 202e fffc              movel %fp@(-4),%d0
2c3c: 5480                   addql #2,%d0
2c3e: 2d40 fff8              movel %d0,%fp@(-8)
2c42: 226e fff8              moveal %fp@(-8),%a1
2c46: 22ae 0008              movel %fp@(8),%a1@
2c4a: 4e5e                   unlk %fp
2c4c: 2e9f                   movel %sp@+,%sp@
2c4e: 4e75                   rts
2c50: 0432 3037 4300         subib #55,%a2@(0,%d4:w:2)
2c56: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
2c5c: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
2c62: 0432 3235 3000         subib #53,%a2@(0,%d3:w)
2c68: 0433 3337 4300         subib #55,%a3@(0,%d4:w:2)
2c6e: 0430 3030 3200         subib #48,%a0@(0,%d3:w:2)
2c74: 0430 3030 4100         subib #48,%a0@(0,%d4:w)
2c7a: 0432 3636 3800         subib #54,%a2@(0,%d3:l)
2c80: 0430 3030 3400         subib #48,%a0@(0,%d3:w:4)
2c86: 0432 3432 4200         subib #50,%a2@(0,%d4:w:2)
2c8c: 0430 3032 3400         subib #50,%a0@(0,%d3:w:4)
2c92: 0444 3442              subiw #13378,%d4
2c96: 4300                   .short 0x4300
2c98: 0446 4646              subiw #17990,%d6
2c9c: 4600                   notb %d0
2c9e: 0446 4538              subiw #17720,%d6
2ca2: 4500                   .short 0x4500
2ca4: 0442 3441              subiw #13377,%d2
2ca8: 4200                   clrb %d0
2caa: 0430 3032 3800         subib #50,%a0@(0,%d3:l)
2cb0: 0436 4631 4300         subib #49,%fp@(0,%d4:w:2)
2cb6: 0432 3236 3800         subib #54,%a2@(0,%d3:l)
2cbc: 0430 3031 3800         subib #49,%a0@(0,%d3:l)
2cc2: 0432 3031 3100         subib #49,%a2@(0,%d3:w)
2cc8: 0436 3734 3600         subib #52,%fp@(0,%d3:w:8)
2cce: 0445 3538              subiw #13624,%d5
2cd2: 3000                   movew %d0,%d0
2cd4: 0432 3436 3800         subib #54,%a2@(0,%d3:l)
2cda: 0430 3030 3800         subib #48,%a0@(0,%d3:l)
2ce0: 0432 3236 3800         subib #54,%a2@(0,%d3:l)
2ce6: 0430 3031 3000         subib #49,%a0@(0,%d3:w)
2cec: 0444 3343              subiw #13123,%d4
2cf0: 3000                   movew %d0,%d0
2cf2: 0432 3231 3100         subib #49,%a2@(0,%d3:w)
2cf8: 0442 3439              subiw #13369,%d2
2cfc: 3100                   movew %d0,%a0@-
2cfe: 0436 4331 3800         subib #49,%fp@(0,%d3:l)
2d04: 0436 3033 3000         subib #51,%fp@(0,%d3:w)
2d0a: 0432 3236 3800         subib #54,%a2@(0,%d3:l)
2d10: 0430 3031 3800         subib #49,%a0@(0,%d3:l)
2d16: 0432 3031 3100         subib #49,%a2@(0,%d3:w)
2d1c: 0445 3538              subiw #13624,%d5
2d20: 3000                   movew %d0,%d0
2d22: 0432 3436 3800         subib #54,%a2@(0,%d3:l)
2d28: 0430 3030 3800         subib #48,%a0@(0,%d3:l)
2d2e: 0442 3439              subiw #13369,%d2
2d32: 3100                   movew %d0,%a0@-
2d34: 0432 3236 3800         subib #54,%a2@(0,%d3:l)
2d3a: 0430 3031 3000         subib #49,%a0@(0,%d3:w)
2d40: 0444 3343              subiw #13123,%d4
2d44: 3000                   movew %d0,%d0
2d46: 0432 3231 3100         subib #49,%a2@(0,%d3:w)
2d4c: 0432 3438 3100         subib #56,%a2@(0,%d3:w)
2d52: 0432 3236 3800         subib #54,%a2@(0,%d3:l)
2d58: 0430 3031 3400         subib #49,%a0@(0,%d3:w:4)
2d5e: 0444 3343              subiw #13123,%d4
2d62: 3000                   movew %d0,%d0
2d64: 0432 3735 3100         subib #53,%a2@(0,%d3:w)
2d6a: 0430 3032 3400         subib #50,%a0@(0,%d3:w:4)
2d70: 0432 3236 3800         subib #54,%a2@(0,%d3:l)
2d76: 0430 3030 4300         subib #48,%a0@(0,%d4:w:2)
2d7c: 0444 3343              subiw #13123,%d4
2d80: 3000                   movew %d0,%d0
2d82: 0432 3735 3100         subib #53,%a2@(0,%d3:w)
2d88: 0430 3032 3000         subib #50,%a0@(0,%d3:w)
2d8e: 0434 3241 4200         subib #65,%a4@(0,%d4:w:2)
2d94: 0430 3032 3800         subib #50,%a0@(0,%d3:l)
2d9a: 0432 3236 3800         subib #54,%a2@(0,%d3:l)
2da0: 0430 3031 3800         subib #49,%a0@(0,%d3:l)
2da6: 0432 3242 4300         subib #66,%a2@(0,%d4:w:2)
2dac: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
2db2: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
2db8: 0434 4537 3500         subib #55,%a4@(0,%d3:w:4)

; ===== entry JT[56] A5+482 =====
2dbe: 4e56 fff6              linkw %fp,#-10
2dc2: 48e7 0020              moveml %a2,%sp@-
2dc6: 598f                   subql #4,%sp
2dc8: 2f3c 0000 001c         movel #28,%sp@-
2dce: 4ead 0052              jsr %a5@(82)   ; JT[6] -> CODE1:0a96
2dd2: 2d5f fffa              movel %sp@+,%fp@(-6)
2dd6: 2d6e fffa fff6         movel %fp@(-6),%fp@(-10)
2ddc: 486d a31c              pea %a5@(-23780)
2de0: 226e fff6              moveal %fp@(-10),%a1
2de4: 229f                   movel %sp@+,%a1@
2de6: 202e fffa              movel %fp@(-6),%d0
2dea: 5880                   addql #4,%d0
2dec: 2d40 fff6              movel %d0,%fp@(-10)
2df0: 486d a32a              pea %a5@(-23766)
2df4: 226e fff6              moveal %fp@(-10),%a1
2df8: 229f                   movel %sp@+,%a1@
2dfa: 202e fffa              movel %fp@(-6),%d0
2dfe: 5080                   addql #8,%d0
2e00: 2d40 fff6              movel %d0,%fp@(-10)
2e04: 486d a37c              pea %a5@(-23684)
2e08: 226e fff6              moveal %fp@(-10),%a1
2e0c: 229f                   movel %sp@+,%a1@
2e0e: 202e fffa              movel %fp@(-6),%d0
2e12: 0680 0000 000c         addil #12,%d0
2e18: 2d40 fff6              movel %d0,%fp@(-10)
2e1c: 486d a47c              pea %a5@(-23428)
2e20: 226e fff6              moveal %fp@(-10),%a1
2e24: 229f                   movel %sp@+,%a1@
2e26: 202e fffa              movel %fp@(-6),%d0
2e2a: 0680 0000 0010         addil #16,%d0
2e30: 2d40 fff6              movel %d0,%fp@(-10)
2e34: 486d a400              pea %a5@(-23552)
2e38: 226e fff6              moveal %fp@(-10),%a1
2e3c: 229f                   movel %sp@+,%a1@
2e3e: 202e fffa              movel %fp@(-6),%d0
2e42: 0680 0000 0014         addil #20,%d0
2e48: 2d40 fff6              movel %d0,%fp@(-10)
2e4c: 486d a384              pea %a5@(-23676)
2e50: 226e fff6              moveal %fp@(-10),%a1
2e54: 229f                   movel %sp@+,%a1@
2e56: 202e fffa              movel %fp@(-6),%d0
2e5a: 0680 0000 0018         addil #24,%d0
2e60: 2d40 fff6              movel %d0,%fp@(-10)
2e64: 486d a380              pea %a5@(-23680)
2e68: 226e fff6              moveal %fp@(-10),%a1
2e6c: 229f                   movel %sp@+,%a1@
2e6e: 45ed a31c              lea %a5@(-23780),%a2
2e72: 357c 0001 0004         movew #1,%a2@(4)
2e78: 598f                   subql #4,%sp
2e7a: 2f2e fffa              movel %fp@(-6),%sp@-
2e7e: 4ead 01da              jsr %a5@(474)   ; JT[55] -> CODE2:2926
2e82: 255f 0006              movel %sp@+,%a2@(6)
2e86: 357c 0001 000a         movew #1,%a2@(10)
2e8c: 426a 000c              clrw %a2@(12)
2e90: 42ad a37c              clrl %a5@(-23684)
2e94: 42ad a380              clrl %a5@(-23680)
2e98: 4cdf 0400              moveml %sp@+,%a2
2e9c: 4e5e                   unlk %fp
2e9e: 4e75                   rts

; ===== entry JT[47] A5+410 =====
2ea0: 4e56 fffe              linkw %fp,#-2
2ea4: 48e7 0020              moveml %a2,%sp@-
2ea8: 558f                   subql #2,%sp
2eaa: 486d a31c              pea %a5@(-23780)
2eae: 4ead 008a              jsr %a5@(138)   ; JT[13] -> CODE1:0b9a
2eb2: 3d5f fffe              movew %sp@+,%fp@(-2)
2eb6: 45ed a32a              lea %a5@(-23766),%a2
2eba: 42aa 000c              clrl %a2@(12)
2ebe: 357c fffc 0018         movew #-4,%a2@(24)
2ec4: 256d a47c 0020         movel %a5@(-23428),%a2@(32)
2eca: 257c 0000 02ea         movel #746,%a2@(36)  [+0024]
2ed2: 558f                   subql #2,%sp
2ed4: 486d a32a              pea %a5@(-23766)
2ed8: 1f3c 0001              moveb #1,%sp@-
2edc: 4ead 009a              jsr %a5@(154)   ; JT[15] -> CODE1:11a4
2ee0: 3d5f fffe              movew %sp@+,%fp@(-2)
2ee4: 4cdf 0400              moveml %sp@+,%a2
2ee8: 4e5e                   unlk %fp
2eea: 4e75                   rts
2eec: 0000 0000              orib #0,%d0

; ===== entry JT[48] A5+418 =====
2ef0: 4e56 fffe              linkw %fp,#-2
2ef4: 558f                   subql #2,%sp
2ef6: 486d a31c              pea %a5@(-23780)
2efa: 4ead 0092              jsr %a5@(146)   ; JT[14] -> CODE1:0ba4
2efe: 3d5f fffe              movew %sp@+,%fp@(-2)
2f02: 42ad a380              clrl %a5@(-23680)
2f06: 42ad a37c              clrl %a5@(-23684)
2f0a: 4e5e                   unlk %fp
2f0c: 4e75                   rts

; ===== entry JT[57] A5+490 =====
2f0e: 4e56 fefc              linkw %fp,#-260
2f12: 48e7 0020              moveml %a2,%sp@-
2f16: 598f                   subql #4,%sp
2f18: 2f3c 0000 0020         movel #32,%sp@-
2f1e: 4ead 0052              jsr %a5@(82)   ; JT[6] -> CODE1:0a96
2f22: 2d5f fffc              movel %sp@+,%fp@(-4)
2f26: 45ed a30e              lea %a5@(-23794),%a2
2f2a: 357c 0001 0004         movew #1,%a2@(4)
2f30: 256e fffc 0006         movel %fp@(-4),%a2@(6)
2f36: 357c 0001 000a         movew #1,%a2@(10)
2f3c: 426a 000c              clrw %a2@(12)
2f40: 2f2e fffc              movel %fp@(-4),%sp@-
2f44: 487a 0084              pea %pc@(0x2fca)
2f48: 486e fefc              pea %fp@(-260)
2f4c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:00ee
2f50: 487a 007e              pea %pc@(0x2fd0)
2f54: 486e fefc              pea %fp@(-260)
2f58: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2f5c: 487a 0078              pea %pc@(0x2fd6)
2f60: 486e fefc              pea %fp@(-260)
2f64: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2f68: 487a 0072              pea %pc@(0x2fdc)
2f6c: 486e fefc              pea %fp@(-260)
2f70: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2f74: 487a 006c              pea %pc@(0x2fe2)
2f78: 486e fefc              pea %fp@(-260)
2f7c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2f80: 487a 0066              pea %pc@(0x2fe8)
2f84: 486e fefc              pea %fp@(-260)
2f88: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2f8c: 487a 0060              pea %pc@(0x2fee)
2f90: 486e fefc              pea %fp@(-260)
2f94: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2f98: 487a 005a              pea %pc@(0x2ff4)
2f9c: 486e fefc              pea %fp@(-260)
2fa0: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2fa4: 487a 0054              pea %pc@(0x2ffa)
2fa8: 486e fefc              pea %fp@(-260)
2fac: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2fb0: 487a 004e              pea %pc@(0x3000)
2fb4: 486e fefc              pea %fp@(-260)
2fb8: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
2fbc: 486e fefc              pea %fp@(-260)
2fc0: a866                   TRAP _StuffHex
2fc2: 4cdf 0400              moveml %sp@+,%a2
2fc6: 4e5e                   unlk %fp
2fc8: 4e75                   rts
2fca: 0432 3037 4300         subib #55,%a2@(0,%d4:w:2)
2fd0: 0430 3041 4200         subib #65,%a0@(0,%d4:w:2)
2fd6: 0430 3130 3000         subib #48,%a0@(0,%d3:w)
2fdc: 0432 3143 3800         subib #67,%a2@(0,%d3:l)
2fe2: 0430 3832 3800         subib #50,%a0@(0,%d3:l)
2fe8: 0432 3143 3800         subib #67,%a2@(0,%d3:l)
2fee: 0430 3832 4300         subib #50,%a0@(0,%d4:w:2)
2ff4: 0432 3143 3800         subib #67,%a2@(0,%d3:l)
2ffa: 0430 3833 3000         subib #51,%a0@(0,%d3:w)
3000: 0434 4537 3500         subib #55,%a4@(0,%d3:w:4)
3006: 0000 0000              orib #0,%d0

; ===== entry JT[45] A5+394 =====
300a: 4e56 0000              linkw %fp,#0
300e: 206d a1d2              moveal %a5@(-24110),%a0
3012: 4868 0002              pea %a0@(2)
3016: 486d a1bc              pea %a5@(-24132)
301a: 206d a1d2              moveal %a5@(-24110),%a0
301e: 4868 0010              pea %a0@(16)
3022: 486d a1c2              pea %a5@(-24126)
3026: 4267                   clrw %sp@-
3028: 42a7                   clrl %sp@-
302a: a8ec                   TRAP _CopyBits
302c: 4e5e                   unlk %fp
302e: 4e75                   rts
3030: 0000 0000              orib #0,%d0

; ===== entry JT[46] A5+402 =====
3034: 4e56 0000              linkw %fp,#0
3038: 486d a1bc              pea %a5@(-24132)
303c: 206d a1d2              moveal %a5@(-24110),%a0
3040: 4868 0002              pea %a0@(2)
3044: 486d a1c2              pea %a5@(-24126)
3048: 206d a1d2              moveal %a5@(-24110),%a0
304c: 4868 0010              pea %a0@(16)
3050: 4267                   clrw %sp@-
3052: 206d a1d2              moveal %a5@(-24110),%a0
3056: 2f28 0018              movel %a0@(24),%sp@-
305a: a8ec                   TRAP _CopyBits
305c: 4e5e                   unlk %fp
305e: 4e75                   rts
3060: 0000 0000              orib #0,%d0

; ===== entry JT[58] A5+498 =====
3064: 4e56 fef0              linkw %fp,#-272
3068: 206d fffc              moveal %a5@(-4),%a0
306c: 41e8 0010              lea %a0@(16),%a0
3070: 43ee fff8              lea %fp@(-8),%a1
3074: 22d8                   movel %a0@+,%a1@+
3076: 22d8                   movel %a0@+,%a1@+
3078: 302e fffe              movew %fp@(-2),%d0
307c: 906e fffa              subw %fp@(-6),%d0
3080: 3d40 fff6              movew %d0,%fp@(-10)
3084: 302e fff6              movew %fp@(-10),%d0
3088: 0440 0200              subiw #512,%d0
308c: 48c0                   extl %d0
308e: 81fc 0002              divsw #2,%d0
3092: 3d40 fff2              movew %d0,%fp@(-14)
3096: 302e fff2              movew %fp@(-14),%d0
309a: 48c0                   extl %d0
309c: 81fc 0008              divsw #8,%d0
30a0: e748                   lslw #3,%d0
30a2: 3d40 fff2              movew %d0,%fp@(-14)
30a6: 302e fffc              movew %fp@(-4),%d0
30aa: 906e fff8              subw %fp@(-8),%d0
30ae: 3d40 fff4              movew %d0,%fp@(-12)
30b2: 302e fff4              movew %fp@(-12),%d0
30b6: 0440 0156              subiw #342,%d0
30ba: 48c0                   extl %d0
30bc: 81fc 0002              divsw #2,%d0
30c0: 3d40 fff0              movew %d0,%fp@(-16)
30c4: 486e fff8              pea %fp@(-8)
30c8: 4267                   clrw %sp@-
30ca: 4267                   clrw %sp@-
30cc: 3f3c 0200              movew #512,%sp@-
30d0: 3f3c 0156              movew #342,%sp@-
30d4: a8a7                   TRAP _SetRect
30d6: 486e fff8              pea %fp@(-8)
30da: 3f2e fff2              movew %fp@(-14),%sp@-
30de: 3f2e fff0              movew %fp@(-16),%sp@-
30e2: a8a8                   TRAP _OffsetRect
30e4: 598f                   subql #4,%sp
30e6: 42a7                   clrl %sp@-
30e8: 486e fff8              pea %fp@(-8)
30ec: 487a 0098              pea %pc@(0x3186)
30f0: 1f3c 0001              moveb #1,%sp@-
30f4: 3f3c 0001              movew #1,%sp@-
30f8: 2f3c ffff ffff         movel #-1,%sp@-
30fe: 4227                   clrb %sp@-
3100: 42a7                   clrl %sp@-
3102: a913                   TRAP _NewWindow
3104: 2b5f a1d2              movel %sp@+,%a5@(-24110)
3108: 206d a1d2              moveal %a5@(-24110),%a0
310c: 2f28 0018              movel %a0@(24),%sp@-
3110: 206d a1d2              moveal %a5@(-24110),%a0
3114: 4868 0010              pea %a0@(16)
3118: a8df                   TRAP _RectRgn
311a: 2f2d a1d2              movel %a5@(-24110),%sp@-
311e: a873                   TRAP _SetPort
3120: 206d a1d2              moveal %a5@(-24110),%a0
3124: 41e8 0002              lea %a0@(2),%a0
3128: 43ed a1ae              lea %a5@(-24146),%a1
312c: 22d8                   movel %a0@+,%a1@+
312e: 22d8                   movel %a0@+,%a1@+
3130: 22d8                   movel %a0@+,%a1@+
3132: 32d8                   movew %a0@+,%a1@+
3134: 4a6e fff2              tstw %fp@(-14)
3138: 57c0                   seq %d0
313a: 4400                   negb %d0
313c: 4a6e fff0              tstw %fp@(-16)
3140: 57c1                   seq %d1
3142: 4401                   negb %d1
3144: c001                   andb %d1,%d0
3146: 0c6d 0040 a1b2         cmpiw #64,%a5@(-24142)
314c: 57c1                   seq %d1
314e: 4401                   negb %d1
3150: c001                   andb %d1,%d0
3152: 6700 000c              beqw 0x3160
3156: 1b7c 0001 a1ad         moveb #1,%a5@(-24147)
315c: 6000 0006              braw 0x3164
3160: 422d a1ad              clrb %a5@(-24147)
3164: 486d a1c2              pea %a5@(-24126)
3168: 4267                   clrw %sp@-
316a: 4267                   clrw %sp@-
316c: 3f3c 0200              movew #512,%sp@-
3170: 3f3c 0156              movew #342,%sp@-
3174: a8a7                   TRAP _SetRect
3176: 3b7c 0040 a1c0         movew #64,%a5@(-24128)
317c: 2b6d a1ce a1bc         movel %a5@(-24114),%a5@(-24132)
3182: 4e5e                   unlk %fp
3184: 4e75                   rts
3186: 0847 6175              bchg #117,%d7
318a: 6e74                   bgts 0x3200
318c: 6c65                   bges 0x31f3
318e: 7400                   moveq #0,%d2
3190: 0000 0000              orib #0,%d0

; ===== entry JT[59] A5+506 =====
3194: 4e56 0000              linkw %fp,#0
3198: 598f                   subql #4,%sp
319a: 2eb8 0824              movel 0x824,%sp@
319e: 2b5f a1ca              movel %sp@+,%a5@(-24118)
31a2: 598f                   subql #4,%sp
31a4: 2f3c 0000 5580         movel #21888,%sp@-
31aa: 4ead 0052              jsr %a5@(82)   ; JT[6] -> CODE1:0a96
31ae: 2b5f a1ce              movel %sp@+,%a5@(-24114)
31b2: 4e5e                   unlk %fp
31b4: 4e75                   rts
31b6: 0000 0000              orib #0,%d0

; ===== entry JT[44] A5+386 =====
31ba: 4e56 ff90              linkw %fp,#-112
31be: 598f                   subql #4,%sp
31c0: 2f3c 6d61 7073         movel #1835102323,%sp@-
31c6: 487a 0082              pea %pc@(0x324a)
31ca: a9a1                   TRAP _GetNamedResource
31cc: 2d5f fffc              movel %sp@+,%fp@(-4)
31d0: 2f2e fffc              movel %fp@(-4),%sp@-
31d4: 4ead 0072              jsr %a5@(114)   ; JT[10] -> CODE1:0b3c
31d8: 206e fffc              moveal %fp@(-4),%a0
31dc: 2f10                   movel %a0@,%sp@-
31de: 2f2d a1ce              movel %a5@(-24114),%sp@-
31e2: 2f3c 0000 5580         movel #21888,%sp@-
31e8: 4ead 007a              jsr %a5@(122)   ; JT[11] -> CODE1:0b7a
31ec: 2f2e fffc              movel %fp@(-4),%sp@-
31f0: a9a3                   TRAP _ReleaseResource
31f2: 598f                   subql #4,%sp
31f4: 2f3c 5049 4354         movel #1346978644,%sp@-
31fa: 3f3c 2ee0              movew #12000,%sp@-
31fe: a9a0                   TRAP _GetResource
3200: 2d5f fffc              movel %sp@+,%fp@(-4)
3204: 2f2e fffc              movel %fp@(-4),%sp@-
3208: 4ead 0072              jsr %a5@(114)   ; JT[10] -> CODE1:0b3c
320c: 2f2d a1d2              movel %a5@(-24110),%sp@-
3210: a91f                   TRAP _SelectWindow
3212: 206d a1d2              moveal %a5@(-24110),%a0
3216: 2f28 0018              movel %a0@(24),%sp@-
321a: 206d a1d2              moveal %a5@(-24110),%a0
321e: 4868 0010              pea %a0@(16)
3222: a8df                   TRAP _RectRgn
3224: 206d a1d2              moveal %a5@(-24110),%a0
3228: 4868 0010              pea %a0@(16)
322c: 486d fff4              pea %a5@(-12)
3230: a8a5                   TRAP _FillRect
3232: 2f2e fffc              movel %fp@(-4),%sp@-
3236: 206d a1d2              moveal %a5@(-24110),%a0
323a: 4868 0010              pea %a0@(16)
323e: a8f6                   TRAP _DrawPicture
3240: 2f2e fffc              movel %fp@(-4),%sp@-
3244: a9a3                   TRAP _ReleaseResource
3246: 4e5e                   unlk %fp
3248: 4e75                   rts
324a: 0554                   bchg %d2,%a4@
324c: 6974                   bvss 0x32c2
324e: 6c65                   bges 0x32b5
3250: 0000 0000              orib #0,%d0

; ===== entry JT[60] A5+514 =====
3254: 4e56 0000              linkw %fp,#0
3258: a930                   TRAP _InitMenus
325a: 598f                   subql #4,%sp
325c: 3f3c 03e8              movew #1000,%sp@-
3260: a9c0                   TRAP _GetNewMBar
3262: a93c                   TRAP _SetMenuBar
3264: 598f                   subql #4,%sp
3266: 3f3c 0001              movew #1,%sp@-
326a: a949                   TRAP _GetMHandle
326c: 2f3c 4452 5652         movel #1146246738,%sp@-
3272: a94d                   TRAP _AddResMenu
3274: a937                   TRAP _DrawMenuBar
3276: 4e5e                   unlk %fp
3278: 4e75                   rts
327a: 0000 0000              orib #0,%d0

; ===== entry JT[38] A5+338 =====
327e: 4e56 fdf2              linkw %fp,#-526
3282: 486d fffc              pea %a5@(-4)
3286: a86e                   TRAP _InitGraf
3288: a912                   TRAP _InitWindows
328a: 2f2d fffc              movel %a5@(-4),%sp@-
328e: a873                   TRAP _SetPort
3290: a9cc                   TRAP _TEGetText
3292: 42a7                   clrl %sp@-
3294: a97b                   TRAP _InitDialogs
3296: a850                   TRAP _InitCursor
3298: 4ead 01fa              jsr %a5@(506)   ; JT[59] -> CODE2:3194
329c: 4ead 01f2              jsr %a5@(498)   ; JT[58] -> CODE2:3064
32a0: 558f                   subql #2,%sp
32a2: 487a 009c              pea %pc@(0x3340)
32a6: a997                   TRAP _OpenResFile
32a8: 3b5f a4f8              movew %sp@+,%a5@(-23304)
32ac: 558f                   subql #2,%sp
32ae: 486e fdf2              pea %fp@(-526)
32b2: 486d a1d6              pea %a5@(-24106)
32b6: 4ead 00ca              jsr %a5@(202)   ; JT[21] -> CODE1:151e
32ba: 3d5f fefe              movew %sp@+,%fp@(-258)
32be: 4ead 0202              jsr %a5@(514)   ; JT[60] -> CODE2:3254
32c2: 4ead 01aa              jsr %a5@(426)   ; JT[49] -> CODE2:0004
32c6: 4ead 01b2              jsr %a5@(434)   ; JT[50] -> CODE2:0f70
32ca: 598f                   subql #4,%sp
32cc: a975                   TRAP _TickCount
32ce: 2b5f ff7e              movel %sp@+,%a5@(-130)
32d2: 4ead 01d2              jsr %a5@(466)   ; JT[54] -> CODE2:1642
32d6: 4ead 01ca              jsr %a5@(458)   ; JT[53] -> CODE2:1382
32da: 486d a37a              pea %a5@(-23686)
32de: 4ead 00fa              jsr %a5@(250)   ; JT[27] -> CODE1:1ac8
32e2: 4ead 01e2              jsr %a5@(482)   ; JT[56] -> CODE2:2dbe
32e6: 4ead 01ea              jsr %a5@(490)   ; JT[57] -> CODE2:2f0e
32ea: 1b7c 0001 abfb         moveb #1,%a5@(-21509)
32f0: 422d a2ed              clrb %a5@(-23827)
32f4: 422d a4fa              clrb %a5@(-23302)
32f8: 1b7c 0004 a520         moveb #4,%a5@(-23264)
32fe: 422d a1e6              clrb %a5@(-24090)
3302: 1b7c 0004 a1e5         moveb #4,%a5@(-24091)
3308: 1b7c 0001 a1e4         moveb #1,%a5@(-24092)
330e: 486d a1e8              pea %a5@(-24088)
3312: 4267                   clrw %sp@-
3314: 4267                   clrw %sp@-
3316: a880                   TRAP _SetPt
3318: 487a 0030              pea %pc@(0x334a)
331c: 486d a1ec              pea %a5@(-24084)
3320: 3f3c 00ff              movew #255,%sp@-
3324: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:011a
3328: 426d a2ee              clrw %a5@(-23826)
332c: 422d a4fd              clrb %a5@(-23299)
3330: 422d a523              clrb %a5@(-23261)
3334: 426d a1aa              clrw %a5@(-24150)
3338: 426d a1a8              clrw %a5@(-24152)
333c: 4e5e                   unlk %fp
333e: 4e75                   rts
3340: 0847 6175              bchg #117,%d7
3344: 6e74                   bgts 0x33ba
3346: 6c65                   bges 0x33ad
3348: 7400                   moveq #0,%d2
334a: 0a47 6175              eoriw #24949,%d7
334e: 6e74                   bgts 0x33c4
3350: 2053                   moveal %a3@,%a0
3352: 6176                   bsrs 0x33ca
3354: 6500 0000              bcsw 0x3356
3358: 0000 4e56              orib #86,%d0
335c: fffe                   .short 0xfffe
335e: 3f2d a4f8              movew %a5@(-23304),%sp@-
3362: a99a                   TRAP _CloseResFile
3364: 558f                   subql #2,%sp
3366: 486d a31c              pea %a5@(-23780)
336a: 4ead 0092              jsr %a5@(146)   ; JT[14] -> CODE1:0ba4
336e: 3d5f fffe              movew %sp@+,%fp@(-2)
3372: 3f2d a37a              movew %a5@(-23686),%sp@-
3376: 4ead 00f2              jsr %a5@(242)   ; JT[26] -> CODE1:1a4c
337a: 4e5e                   unlk %fp
337c: 4e75                   rts
337e: 0000 0000              orib #0,%d0

; ===== entry JT[40] A5+354 =====
3382: 4e56 0000              linkw %fp,#0
3386: 4e5e                   unlk %fp
3388: 4e75                   rts