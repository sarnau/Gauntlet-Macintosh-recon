; CODE 3  size 5772  MacsBug names: 
0004: 0000 0000              orib #0,%d0

; ===== entry JT[60] A5+514 =====
0008: 4e56 0000              linkw %fp,#0
000c: 4e5e                   unlk %fp
000e: 4e75                   rts
0010: 0000 0000              orib #0,%d0

; ===== entry JT[59] A5+506 =====
0014: 4e56 fffc              linkw %fp,#-4
0018: 302d ab08              movew %a5@(-21752),%d0
001c: 48c0                   extl %d0
001e: 222e 0010              movel %fp@(16),%d1
0022: 9280                   subl %d0,%d1
0024: 0681 0000 0060         addil #96,%d1
002a: e349                   lslw #1,%d1
002c: 41ed abce              lea %a5@(-21554),%a0
0030: 3030 1000              movew %a0@(0,%d1:w),%d0
0034: 48c0                   extl %d0
0036: 2d40 0010              movel %d0,%fp@(16)
003a: 302d ab06              movew %a5@(-21754),%d0
003e: 48c0                   extl %d0
0040: 222e 000c              movel %fp@(12),%d1
0044: 9280                   subl %d0,%d1
0046: 0681 0000 0060         addil #96,%d1
004c: e349                   lslw #1,%d1
004e: 41ed abce              lea %a5@(-21554),%a0
0052: 3030 1000              movew %a0@(0,%d1:w),%d0
0056: 48c0                   extl %d0
0058: 2d40 000c              movel %d0,%fp@(12)
005c: 206d a112              moveal %a5@(-24302),%a0
0060: 2050                   moveal %a0@,%a0
0062: 2d50 fffc              movel %a0@,%fp@(-4)
0066: 202e 0010              movel %fp@(16),%d0
006a: 0c80 0000 0000         cmpil #0,%d0
0070: 6d00 04b8              bltw 0x52a
0074: 0c80 0000 0027         cmpil #39,%d0
007a: 6e00 04ae              bgtw 0x52a
007e: 202e 000c              movel %fp@(12),%d0
0082: 0c80 0000 0000         cmpil #0,%d0
0088: 6d00 0164              bltw 0x1ee
008c: 0c80 0000 0027         cmpil #39,%d0
0092: 6e00 015a              bgtw 0x1ee
0096: 202e 000c              movel %fp@(12),%d0
009a: 720b                   moveq #11,%d1
009c: e3a8                   lsll %d1,%d0
009e: 222e 0010              movel %fp@(16),%d1
00a2: e589                   lsll #2,%d1
00a4: d081                   addl %d1,%d0
00a6: 2f00                   movel %d0,%sp@-
00a8: 2f2e 0008              movel %fp@(8),%sp@-
00ac: 2f2e fffc              movel %fp@(-4),%sp@-
00b0: 48e7 80c0              moveml %d0/%a0-%a1,%sp@-
00b4: 206f 000c              moveal %sp@(12),%a0
00b8: 226f 0010              moveal %sp@(16),%a1
00bc: d1ef 0014              addal %sp@(20),%a0
00c0: 20d9                   movel %a1@+,%a0@+
00c2: 20d9                   movel %a1@+,%a0@+
00c4: 20d9                   movel %a1@+,%a0@+
00c6: d1fc 0000 00f4         addal #244,%a0
00cc: 20d9                   movel %a1@+,%a0@+
00ce: 20d9                   movel %a1@+,%a0@+
00d0: 20d9                   movel %a1@+,%a0@+
00d2: d1fc 0000 00f4         addal #244,%a0
00d8: 20d9                   movel %a1@+,%a0@+
00da: 20d9                   movel %a1@+,%a0@+
00dc: 20d9                   movel %a1@+,%a0@+
00de: d1fc 0000 00f4         addal #244,%a0
00e4: 20d9                   movel %a1@+,%a0@+
00e6: 20d9                   movel %a1@+,%a0@+
00e8: 20d9                   movel %a1@+,%a0@+
00ea: d1fc 0000 00f4         addal #244,%a0
00f0: 20d9                   movel %a1@+,%a0@+
00f2: 20d9                   movel %a1@+,%a0@+
00f4: 20d9                   movel %a1@+,%a0@+
00f6: d1fc 0000 00f4         addal #244,%a0
00fc: 20d9                   movel %a1@+,%a0@+
00fe: 20d9                   movel %a1@+,%a0@+
0100: 20d9                   movel %a1@+,%a0@+
0102: d1fc 0000 00f4         addal #244,%a0
0108: 20d9                   movel %a1@+,%a0@+
010a: 20d9                   movel %a1@+,%a0@+
010c: 20d9                   movel %a1@+,%a0@+
010e: d1fc 0000 00f4         addal #244,%a0
0114: 20d9                   movel %a1@+,%a0@+
0116: 20d9                   movel %a1@+,%a0@+
0118: 20d9                   movel %a1@+,%a0@+
011a: d1fc 0000 00f4         addal #244,%a0
0120: 20d9                   movel %a1@+,%a0@+
0122: 20d9                   movel %a1@+,%a0@+
0124: 20d9                   movel %a1@+,%a0@+
0126: d1fc 0000 00f4         addal #244,%a0
012c: 20d9                   movel %a1@+,%a0@+
012e: 20d9                   movel %a1@+,%a0@+
0130: 20d9                   movel %a1@+,%a0@+
0132: d1fc 0000 00f4         addal #244,%a0
0138: 20d9                   movel %a1@+,%a0@+
013a: 20d9                   movel %a1@+,%a0@+
013c: 20d9                   movel %a1@+,%a0@+
013e: d1fc 0000 00f4         addal #244,%a0
0144: 20d9                   movel %a1@+,%a0@+
0146: 20d9                   movel %a1@+,%a0@+
0148: 20d9                   movel %a1@+,%a0@+
014a: d1fc 0000 00f4         addal #244,%a0
0150: 20d9                   movel %a1@+,%a0@+
0152: 20d9                   movel %a1@+,%a0@+
0154: 20d9                   movel %a1@+,%a0@+
0156: d1fc 0000 00f4         addal #244,%a0
015c: 20d9                   movel %a1@+,%a0@+
015e: 20d9                   movel %a1@+,%a0@+
0160: 20d9                   movel %a1@+,%a0@+
0162: d1fc 0000 00f4         addal #244,%a0
0168: 20d9                   movel %a1@+,%a0@+
016a: 20d9                   movel %a1@+,%a0@+
016c: 20d9                   movel %a1@+,%a0@+
016e: d1fc 0000 00f4         addal #244,%a0
0174: 20d9                   movel %a1@+,%a0@+
0176: 20d9                   movel %a1@+,%a0@+
0178: 20d9                   movel %a1@+,%a0@+
017a: d1fc 0000 00f4         addal #244,%a0
0180: 20d9                   movel %a1@+,%a0@+
0182: 20d9                   movel %a1@+,%a0@+
0184: 20d9                   movel %a1@+,%a0@+
0186: d1fc 0000 00f4         addal #244,%a0
018c: 20d9                   movel %a1@+,%a0@+
018e: 20d9                   movel %a1@+,%a0@+
0190: 20d9                   movel %a1@+,%a0@+
0192: d1fc 0000 00f4         addal #244,%a0
0198: 20d9                   movel %a1@+,%a0@+
019a: 20d9                   movel %a1@+,%a0@+
019c: 20d9                   movel %a1@+,%a0@+
019e: d1fc 0000 00f4         addal #244,%a0
01a4: 20d9                   movel %a1@+,%a0@+
01a6: 20d9                   movel %a1@+,%a0@+
01a8: 20d9                   movel %a1@+,%a0@+
01aa: d1fc 0000 00f4         addal #244,%a0
01b0: 20d9                   movel %a1@+,%a0@+
01b2: 20d9                   movel %a1@+,%a0@+
01b4: 20d9                   movel %a1@+,%a0@+
01b6: d1fc 0000 00f4         addal #244,%a0
01bc: 20d9                   movel %a1@+,%a0@+
01be: 20d9                   movel %a1@+,%a0@+
01c0: 20d9                   movel %a1@+,%a0@+
01c2: d1fc 0000 00f4         addal #244,%a0
01c8: 20d9                   movel %a1@+,%a0@+
01ca: 20d9                   movel %a1@+,%a0@+
01cc: 20d9                   movel %a1@+,%a0@+
01ce: d1fc 0000 00f4         addal #244,%a0
01d4: 20d9                   movel %a1@+,%a0@+
01d6: 20d9                   movel %a1@+,%a0@+
01d8: 20d9                   movel %a1@+,%a0@+
01da: d1fc 0000 00f4         addal #244,%a0
01e0: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
01e4: dffc 0000 000c         addal #12,%sp
01ea: 6000 033a              braw 0x526
01ee: 0c80 0000 005e         cmpil #94,%d0
01f4: 6600 0098              bnew 0x28e
01f8: 202e 0010              movel %fp@(16),%d0
01fc: e588                   lsll #2,%d0
01fe: 2f00                   movel %d0,%sp@-
0200: 202e 0008              movel %fp@(8),%d0
0204: 0680 0000 00c0         addil #192,%d0
020a: 2f00                   movel %d0,%sp@-
020c: 2f2e fffc              movel %fp@(-4),%sp@-
0210: 48e7 80c0              moveml %d0/%a0-%a1,%sp@-
0214: 206f 000c              moveal %sp@(12),%a0
0218: 226f 0010              moveal %sp@(16),%a1
021c: d1ef 0014              addal %sp@(20),%a0
0220: 20d9                   movel %a1@+,%a0@+
0222: 20d9                   movel %a1@+,%a0@+
0224: 20d9                   movel %a1@+,%a0@+
0226: d1fc 0000 00f4         addal #244,%a0
022c: 20d9                   movel %a1@+,%a0@+
022e: 20d9                   movel %a1@+,%a0@+
0230: 20d9                   movel %a1@+,%a0@+
0232: d1fc 0000 00f4         addal #244,%a0
0238: 20d9                   movel %a1@+,%a0@+
023a: 20d9                   movel %a1@+,%a0@+
023c: 20d9                   movel %a1@+,%a0@+
023e: d1fc 0000 00f4         addal #244,%a0
0244: 20d9                   movel %a1@+,%a0@+
0246: 20d9                   movel %a1@+,%a0@+
0248: 20d9                   movel %a1@+,%a0@+
024a: d1fc 0000 00f4         addal #244,%a0
0250: 20d9                   movel %a1@+,%a0@+
0252: 20d9                   movel %a1@+,%a0@+
0254: 20d9                   movel %a1@+,%a0@+
0256: d1fc 0000 00f4         addal #244,%a0
025c: 20d9                   movel %a1@+,%a0@+
025e: 20d9                   movel %a1@+,%a0@+
0260: 20d9                   movel %a1@+,%a0@+
0262: d1fc 0000 00f4         addal #244,%a0
0268: 20d9                   movel %a1@+,%a0@+
026a: 20d9                   movel %a1@+,%a0@+
026c: 20d9                   movel %a1@+,%a0@+
026e: d1fc 0000 00f4         addal #244,%a0
0274: 20d9                   movel %a1@+,%a0@+
0276: 20d9                   movel %a1@+,%a0@+
0278: 20d9                   movel %a1@+,%a0@+
027a: d1fc 0000 00f4         addal #244,%a0
0280: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
0284: dffc 0000 000c         addal #12,%sp
028a: 6000 029a              braw 0x526
028e: 0c80 0000 005f         cmpil #95,%d0
0294: 6600 00f8              bnew 0x38e
0298: 202e 0010              movel %fp@(16),%d0
029c: e588                   lsll #2,%d0
029e: 2f00                   movel %d0,%sp@-
02a0: 202e 0008              movel %fp@(8),%d0
02a4: 0680 0000 0060         addil #96,%d0
02aa: 2f00                   movel %d0,%sp@-
02ac: 2f2e fffc              movel %fp@(-4),%sp@-
02b0: 48e7 80c0              moveml %d0/%a0-%a1,%sp@-
02b4: 206f 000c              moveal %sp@(12),%a0
02b8: 226f 0010              moveal %sp@(16),%a1
02bc: d1ef 0014              addal %sp@(20),%a0
02c0: 20d9                   movel %a1@+,%a0@+
02c2: 20d9                   movel %a1@+,%a0@+
02c4: 20d9                   movel %a1@+,%a0@+
02c6: d1fc 0000 00f4         addal #244,%a0
02cc: 20d9                   movel %a1@+,%a0@+
02ce: 20d9                   movel %a1@+,%a0@+
02d0: 20d9                   movel %a1@+,%a0@+
02d2: d1fc 0000 00f4         addal #244,%a0
02d8: 20d9                   movel %a1@+,%a0@+
02da: 20d9                   movel %a1@+,%a0@+
02dc: 20d9                   movel %a1@+,%a0@+
02de: d1fc 0000 00f4         addal #244,%a0
02e4: 20d9                   movel %a1@+,%a0@+
02e6: 20d9                   movel %a1@+,%a0@+
02e8: 20d9                   movel %a1@+,%a0@+
02ea: d1fc 0000 00f4         addal #244,%a0
02f0: 20d9                   movel %a1@+,%a0@+
02f2: 20d9                   movel %a1@+,%a0@+
02f4: 20d9                   movel %a1@+,%a0@+
02f6: d1fc 0000 00f4         addal #244,%a0
02fc: 20d9                   movel %a1@+,%a0@+
02fe: 20d9                   movel %a1@+,%a0@+
0300: 20d9                   movel %a1@+,%a0@+
0302: d1fc 0000 00f4         addal #244,%a0
0308: 20d9                   movel %a1@+,%a0@+
030a: 20d9                   movel %a1@+,%a0@+
030c: 20d9                   movel %a1@+,%a0@+
030e: d1fc 0000 00f4         addal #244,%a0
0314: 20d9                   movel %a1@+,%a0@+
0316: 20d9                   movel %a1@+,%a0@+
0318: 20d9                   movel %a1@+,%a0@+
031a: d1fc 0000 00f4         addal #244,%a0
0320: 20d9                   movel %a1@+,%a0@+
0322: 20d9                   movel %a1@+,%a0@+
0324: 20d9                   movel %a1@+,%a0@+
0326: d1fc 0000 00f4         addal #244,%a0
032c: 20d9                   movel %a1@+,%a0@+
032e: 20d9                   movel %a1@+,%a0@+
0330: 20d9                   movel %a1@+,%a0@+
0332: d1fc 0000 00f4         addal #244,%a0
0338: 20d9                   movel %a1@+,%a0@+
033a: 20d9                   movel %a1@+,%a0@+
033c: 20d9                   movel %a1@+,%a0@+
033e: d1fc 0000 00f4         addal #244,%a0
0344: 20d9                   movel %a1@+,%a0@+
0346: 20d9                   movel %a1@+,%a0@+
0348: 20d9                   movel %a1@+,%a0@+
034a: d1fc 0000 00f4         addal #244,%a0
0350: 20d9                   movel %a1@+,%a0@+
0352: 20d9                   movel %a1@+,%a0@+
0354: 20d9                   movel %a1@+,%a0@+
0356: d1fc 0000 00f4         addal #244,%a0
035c: 20d9                   movel %a1@+,%a0@+
035e: 20d9                   movel %a1@+,%a0@+
0360: 20d9                   movel %a1@+,%a0@+
0362: d1fc 0000 00f4         addal #244,%a0
0368: 20d9                   movel %a1@+,%a0@+
036a: 20d9                   movel %a1@+,%a0@+
036c: 20d9                   movel %a1@+,%a0@+
036e: d1fc 0000 00f4         addal #244,%a0
0374: 20d9                   movel %a1@+,%a0@+
0376: 20d9                   movel %a1@+,%a0@+
0378: 20d9                   movel %a1@+,%a0@+
037a: d1fc 0000 00f4         addal #244,%a0
0380: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
0384: dffc 0000 000c         addal #12,%sp
038a: 6000 019a              braw 0x526
038e: 0c80 0000 0028         cmpil #40,%d0
0394: 6600 00f6              bnew 0x48c
0398: 202e 0010              movel %fp@(16),%d0
039c: e588                   lsll #2,%d0
039e: 0680 0001 4000         addil #81920,%d0
03a4: 2f00                   movel %d0,%sp@-
03a6: 2f2e 0008              movel %fp@(8),%sp@-
03aa: 2f2e fffc              movel %fp@(-4),%sp@-
03ae: 48e7 80c0              moveml %d0/%a0-%a1,%sp@-
03b2: 206f 000c              moveal %sp@(12),%a0
03b6: 226f 0010              moveal %sp@(16),%a1
03ba: d1ef 0014              addal %sp@(20),%a0
03be: 20d9                   movel %a1@+,%a0@+
03c0: 20d9                   movel %a1@+,%a0@+
03c2: 20d9                   movel %a1@+,%a0@+
03c4: d1fc 0000 00f4         addal #244,%a0
03ca: 20d9                   movel %a1@+,%a0@+
03cc: 20d9                   movel %a1@+,%a0@+
03ce: 20d9                   movel %a1@+,%a0@+
03d0: d1fc 0000 00f4         addal #244,%a0
03d6: 20d9                   movel %a1@+,%a0@+
03d8: 20d9                   movel %a1@+,%a0@+
03da: 20d9                   movel %a1@+,%a0@+
03dc: d1fc 0000 00f4         addal #244,%a0
03e2: 20d9                   movel %a1@+,%a0@+
03e4: 20d9                   movel %a1@+,%a0@+
03e6: 20d9                   movel %a1@+,%a0@+
03e8: d1fc 0000 00f4         addal #244,%a0
03ee: 20d9                   movel %a1@+,%a0@+
03f0: 20d9                   movel %a1@+,%a0@+
03f2: 20d9                   movel %a1@+,%a0@+
03f4: d1fc 0000 00f4         addal #244,%a0
03fa: 20d9                   movel %a1@+,%a0@+
03fc: 20d9                   movel %a1@+,%a0@+
03fe: 20d9                   movel %a1@+,%a0@+
0400: d1fc 0000 00f4         addal #244,%a0
0406: 20d9                   movel %a1@+,%a0@+
0408: 20d9                   movel %a1@+,%a0@+
040a: 20d9                   movel %a1@+,%a0@+
040c: d1fc 0000 00f4         addal #244,%a0
0412: 20d9                   movel %a1@+,%a0@+
0414: 20d9                   movel %a1@+,%a0@+
0416: 20d9                   movel %a1@+,%a0@+
0418: d1fc 0000 00f4         addal #244,%a0
041e: 20d9                   movel %a1@+,%a0@+
0420: 20d9                   movel %a1@+,%a0@+
0422: 20d9                   movel %a1@+,%a0@+
0424: d1fc 0000 00f4         addal #244,%a0
042a: 20d9                   movel %a1@+,%a0@+
042c: 20d9                   movel %a1@+,%a0@+
042e: 20d9                   movel %a1@+,%a0@+
0430: d1fc 0000 00f4         addal #244,%a0
0436: 20d9                   movel %a1@+,%a0@+
0438: 20d9                   movel %a1@+,%a0@+
043a: 20d9                   movel %a1@+,%a0@+
043c: d1fc 0000 00f4         addal #244,%a0
0442: 20d9                   movel %a1@+,%a0@+
0444: 20d9                   movel %a1@+,%a0@+
0446: 20d9                   movel %a1@+,%a0@+
0448: d1fc 0000 00f4         addal #244,%a0
044e: 20d9                   movel %a1@+,%a0@+
0450: 20d9                   movel %a1@+,%a0@+
0452: 20d9                   movel %a1@+,%a0@+
0454: d1fc 0000 00f4         addal #244,%a0
045a: 20d9                   movel %a1@+,%a0@+
045c: 20d9                   movel %a1@+,%a0@+
045e: 20d9                   movel %a1@+,%a0@+
0460: d1fc 0000 00f4         addal #244,%a0
0466: 20d9                   movel %a1@+,%a0@+
0468: 20d9                   movel %a1@+,%a0@+
046a: 20d9                   movel %a1@+,%a0@+
046c: d1fc 0000 00f4         addal #244,%a0
0472: 20d9                   movel %a1@+,%a0@+
0474: 20d9                   movel %a1@+,%a0@+
0476: 20d9                   movel %a1@+,%a0@+
0478: d1fc 0000 00f4         addal #244,%a0
047e: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
0482: dffc 0000 000c         addal #12,%sp
0488: 6000 009c              braw 0x526
048c: 0c80 0000 0029         cmpil #41,%d0
0492: 6600 0092              bnew 0x526
0496: 202e 0010              movel %fp@(16),%d0
049a: e588                   lsll #2,%d0
049c: 0680 0001 4800         addil #83968,%d0
04a2: 2f00                   movel %d0,%sp@-
04a4: 2f2e 0008              movel %fp@(8),%sp@-
04a8: 2f2e fffc              movel %fp@(-4),%sp@-
04ac: 48e7 80c0              moveml %d0/%a0-%a1,%sp@-
04b0: 206f 000c              moveal %sp@(12),%a0
04b4: 226f 0010              moveal %sp@(16),%a1
04b8: d1ef 0014              addal %sp@(20),%a0
04bc: 20d9                   movel %a1@+,%a0@+
04be: 20d9                   movel %a1@+,%a0@+
04c0: 20d9                   movel %a1@+,%a0@+
04c2: d1fc 0000 00f4         addal #244,%a0
04c8: 20d9                   movel %a1@+,%a0@+
04ca: 20d9                   movel %a1@+,%a0@+
04cc: 20d9                   movel %a1@+,%a0@+
04ce: d1fc 0000 00f4         addal #244,%a0
04d4: 20d9                   movel %a1@+,%a0@+
04d6: 20d9                   movel %a1@+,%a0@+
04d8: 20d9                   movel %a1@+,%a0@+
04da: d1fc 0000 00f4         addal #244,%a0
04e0: 20d9                   movel %a1@+,%a0@+
04e2: 20d9                   movel %a1@+,%a0@+
04e4: 20d9                   movel %a1@+,%a0@+
04e6: d1fc 0000 00f4         addal #244,%a0
04ec: 20d9                   movel %a1@+,%a0@+
04ee: 20d9                   movel %a1@+,%a0@+
04f0: 20d9                   movel %a1@+,%a0@+
04f2: d1fc 0000 00f4         addal #244,%a0
04f8: 20d9                   movel %a1@+,%a0@+
04fa: 20d9                   movel %a1@+,%a0@+
04fc: 20d9                   movel %a1@+,%a0@+
04fe: d1fc 0000 00f4         addal #244,%a0
0504: 20d9                   movel %a1@+,%a0@+
0506: 20d9                   movel %a1@+,%a0@+
0508: 20d9                   movel %a1@+,%a0@+
050a: d1fc 0000 00f4         addal #244,%a0
0510: 20d9                   movel %a1@+,%a0@+
0512: 20d9                   movel %a1@+,%a0@+
0514: 20d9                   movel %a1@+,%a0@+
0516: d1fc 0000 00f4         addal #244,%a0
051c: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
0520: dffc 0000 000c         addal #12,%sp
0526: 6000 115a              braw 0x1682
052a: 0c80 0000 005e         cmpil #94,%d0
0530: 6600 0406              bnew 0x938
0534: 202e 000c              movel %fp@(12),%d0
0538: 0c80 0000 0000         cmpil #0,%d0
053e: 6d00 0130              bltw 0x670
0542: 0c80 0000 0027         cmpil #39,%d0
0548: 6e00 0126              bgtw 0x670
054c: 202e 000c              movel %fp@(12),%d0
0550: 720b                   moveq #11,%d1
0552: e3a8                   lsll %d1,%d0
0554: 2f00                   movel %d0,%sp@-
0556: 202e 0008              movel %fp@(8),%d0
055a: 5080                   addql #8,%d0
055c: 2f00                   movel %d0,%sp@-
055e: 2f2e fffc              movel %fp@(-4),%sp@-
0562: 48e7 80c0              moveml %d0/%a0-%a1,%sp@-
0566: 206f 000c              moveal %sp@(12),%a0
056a: 226f 0010              moveal %sp@(16),%a1
056e: d1ef 0014              addal %sp@(20),%a0
0572: 20d9                   movel %a1@+,%a0@+
0574: 5089                   addql #8,%a1
0576: d1fc 0000 00fc         addal #252,%a0
057c: 20d9                   movel %a1@+,%a0@+
057e: 5089                   addql #8,%a1
0580: d1fc 0000 00fc         addal #252,%a0
0586: 20d9                   movel %a1@+,%a0@+
0588: 5089                   addql #8,%a1
058a: d1fc 0000 00fc         addal #252,%a0
0590: 20d9                   movel %a1@+,%a0@+
0592: 5089                   addql #8,%a1
0594: d1fc 0000 00fc         addal #252,%a0
059a: 20d9                   movel %a1@+,%a0@+
059c: 5089                   addql #8,%a1
059e: d1fc 0000 00fc         addal #252,%a0
05a4: 20d9                   movel %a1@+,%a0@+
05a6: 5089                   addql #8,%a1
05a8: d1fc 0000 00fc         addal #252,%a0
05ae: 20d9                   movel %a1@+,%a0@+
05b0: 5089                   addql #8,%a1
05b2: d1fc 0000 00fc         addal #252,%a0
05b8: 20d9                   movel %a1@+,%a0@+
05ba: 5089                   addql #8,%a1
05bc: d1fc 0000 00fc         addal #252,%a0
05c2: 20d9                   movel %a1@+,%a0@+
05c4: 5089                   addql #8,%a1
05c6: d1fc 0000 00fc         addal #252,%a0
05cc: 20d9                   movel %a1@+,%a0@+
05ce: 5089                   addql #8,%a1
05d0: d1fc 0000 00fc         addal #252,%a0
05d6: 20d9                   movel %a1@+,%a0@+
05d8: 5089                   addql #8,%a1
05da: d1fc 0000 00fc         addal #252,%a0
05e0: 20d9                   movel %a1@+,%a0@+
05e2: 5089                   addql #8,%a1
05e4: d1fc 0000 00fc         addal #252,%a0
05ea: 20d9                   movel %a1@+,%a0@+
05ec: 5089                   addql #8,%a1
05ee: d1fc 0000 00fc         addal #252,%a0
05f4: 20d9                   movel %a1@+,%a0@+
05f6: 5089                   addql #8,%a1
05f8: d1fc 0000 00fc         addal #252,%a0
05fe: 20d9                   movel %a1@+,%a0@+
0600: 5089                   addql #8,%a1
0602: d1fc 0000 00fc         addal #252,%a0
0608: 20d9                   movel %a1@+,%a0@+
060a: 5089                   addql #8,%a1
060c: d1fc 0000 00fc         addal #252,%a0
0612: 20d9                   movel %a1@+,%a0@+
0614: 5089                   addql #8,%a1
0616: d1fc 0000 00fc         addal #252,%a0
061c: 20d9                   movel %a1@+,%a0@+
061e: 5089                   addql #8,%a1
0620: d1fc 0000 00fc         addal #252,%a0
0626: 20d9                   movel %a1@+,%a0@+
0628: 5089                   addql #8,%a1
062a: d1fc 0000 00fc         addal #252,%a0
0630: 20d9                   movel %a1@+,%a0@+
0632: 5089                   addql #8,%a1
0634: d1fc 0000 00fc         addal #252,%a0
063a: 20d9                   movel %a1@+,%a0@+
063c: 5089                   addql #8,%a1
063e: d1fc 0000 00fc         addal #252,%a0
0644: 20d9                   movel %a1@+,%a0@+
0646: 5089                   addql #8,%a1
0648: d1fc 0000 00fc         addal #252,%a0
064e: 20d9                   movel %a1@+,%a0@+
0650: 5089                   addql #8,%a1
0652: d1fc 0000 00fc         addal #252,%a0
0658: 20d9                   movel %a1@+,%a0@+
065a: 5089                   addql #8,%a1
065c: d1fc 0000 00fc         addal #252,%a0
0662: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
0666: dffc 0000 000c         addal #12,%sp
066c: 6000 02c6              braw 0x934
0670: 0c80 0000 005e         cmpil #94,%d0
0676: 6600 0082              bnew 0x6fa
067a: 42a7                   clrl %sp@-
067c: 202e 0008              movel %fp@(8),%d0
0680: 0680 0000 00c8         addil #200,%d0
0686: 2f00                   movel %d0,%sp@-
0688: 2f2e fffc              movel %fp@(-4),%sp@-
068c: 48e7 80c0              moveml %d0/%a0-%a1,%sp@-
0690: 206f 000c              moveal %sp@(12),%a0
0694: 226f 0010              moveal %sp@(16),%a1
0698: d1ef 0014              addal %sp@(20),%a0
069c: 20d9                   movel %a1@+,%a0@+
069e: 5089                   addql #8,%a1
06a0: d1fc 0000 00fc         addal #252,%a0
06a6: 20d9                   movel %a1@+,%a0@+
06a8: 5089                   addql #8,%a1
06aa: d1fc 0000 00fc         addal #252,%a0
06b0: 20d9                   movel %a1@+,%a0@+
06b2: 5089                   addql #8,%a1
06b4: d1fc 0000 00fc         addal #252,%a0
06ba: 20d9                   movel %a1@+,%a0@+
06bc: 5089                   addql #8,%a1
06be: d1fc 0000 00fc         addal #252,%a0
06c4: 20d9                   movel %a1@+,%a0@+
06c6: 5089                   addql #8,%a1
06c8: d1fc 0000 00fc         addal #252,%a0
06ce: 20d9                   movel %a1@+,%a0@+
06d0: 5089                   addql #8,%a1
06d2: d1fc 0000 00fc         addal #252,%a0
06d8: 20d9                   movel %a1@+,%a0@+
06da: 5089                   addql #8,%a1
06dc: d1fc 0000 00fc         addal #252,%a0
06e2: 20d9                   movel %a1@+,%a0@+
06e4: 5089                   addql #8,%a1
06e6: d1fc 0000 00fc         addal #252,%a0
06ec: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
06f0: dffc 0000 000c         addal #12,%sp
06f6: 6000 023c              braw 0x934
06fa: 0c80 0000 005f         cmpil #95,%d0
0700: 6600 00d2              bnew 0x7d4
0704: 42a7                   clrl %sp@-
0706: 202e 0008              movel %fp@(8),%d0
070a: 0680 0000 0068         addil #104,%d0
0710: 2f00                   movel %d0,%sp@-
0712: 2f2e fffc              movel %fp@(-4),%sp@-
0716: 48e7 80c0              moveml %d0/%a0-%a1,%sp@-
071a: 206f 000c              moveal %sp@(12),%a0
071e: 226f 0010              moveal %sp@(16),%a1
0722: d1ef 0014              addal %sp@(20),%a0
0726: 20d9                   movel %a1@+,%a0@+
0728: 5089                   addql #8,%a1
072a: d1fc 0000 00fc         addal #252,%a0
0730: 20d9                   movel %a1@+,%a0@+
0732: 5089                   addql #8,%a1
0734: d1fc 0000 00fc         addal #252,%a0
073a: 20d9                   movel %a1@+,%a0@+
073c: 5089                   addql #8,%a1
073e: d1fc 0000 00fc         addal #252,%a0
0744: 20d9                   movel %a1@+,%a0@+
0746: 5089                   addql #8,%a1
0748: d1fc 0000 00fc         addal #252,%a0
074e: 20d9                   movel %a1@+,%a0@+
0750: 5089                   addql #8,%a1
0752: d1fc 0000 00fc         addal #252,%a0
0758: 20d9                   movel %a1@+,%a0@+
075a: 5089                   addql #8,%a1
075c: d1fc 0000 00fc         addal #252,%a0
0762: 20d9                   movel %a1@+,%a0@+
0764: 5089                   addql #8,%a1
0766: d1fc 0000 00fc         addal #252,%a0
076c: 20d9                   movel %a1@+,%a0@+
076e: 5089                   addql #8,%a1
0770: d1fc 0000 00fc         addal #252,%a0
0776: 20d9                   movel %a1@+,%a0@+
0778: 5089                   addql #8,%a1
077a: d1fc 0000 00fc         addal #252,%a0
0780: 20d9                   movel %a1@+,%a0@+
0782: 5089                   addql #8,%a1
0784: d1fc 0000 00fc         addal #252,%a0
078a: 20d9                   movel %a1@+,%a0@+
078c: 5089                   addql #8,%a1
078e: d1fc 0000 00fc         addal #252,%a0
0794: 20d9                   movel %a1@+,%a0@+
0796: 5089                   addql #8,%a1
0798: d1fc 0000 00fc         addal #252,%a0
079e: 20d9                   movel %a1@+,%a0@+
07a0: 5089                   addql #8,%a1
07a2: d1fc 0000 00fc         addal #252,%a0
07a8: 20d9                   movel %a1@+,%a0@+
07aa: 5089                   addql #8,%a1
07ac: d1fc 0000 00fc         addal #252,%a0
07b2: 20d9                   movel %a1@+,%a0@+
07b4: 5089                   addql #8,%a1
07b6: d1fc 0000 00fc         addal #252,%a0
07bc: 20d9                   movel %a1@+,%a0@+
07be: 5089                   addql #8,%a1
07c0: d1fc 0000 00fc         addal #252,%a0
07c6: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
07ca: dffc 0000 000c         addal #12,%sp
07d0: 6000 0162              braw 0x934
07d4: 0c80 0000 0028         cmpil #40,%d0
07da: 6600 00d2              bnew 0x8ae
07de: 2f3c 0001 4000         movel #81920,%sp@-
07e4: 202e 0008              movel %fp@(8),%d0
07e8: 5080                   addql #8,%d0
07ea: 2f00                   movel %d0,%sp@-
07ec: 2f2e fffc              movel %fp@(-4),%sp@-
07f0: 48e7 80c0              moveml %d0/%a0-%a1,%sp@-
07f4: 206f 000c              moveal %sp@(12),%a0
07f8: 226f 0010              moveal %sp@(16),%a1
07fc: d1ef 0014              addal %sp@(20),%a0
0800: 20d9                   movel %a1@+,%a0@+
0802: 5089                   addql #8,%a1
0804: d1fc 0000 00fc         addal #252,%a0
080a: 20d9                   movel %a1@+,%a0@+
080c: 5089                   addql #8,%a1
080e: d1fc 0000 00fc         addal #252,%a0
0814: 20d9                   movel %a1@+,%a0@+
0816: 5089                   addql #8,%a1
0818: d1fc 0000 00fc         addal #252,%a0
081e: 20d9                   movel %a1@+,%a0@+
0820: 5089                   addql #8,%a1
0822: d1fc 0000 00fc         addal #252,%a0
0828: 20d9                   movel %a1@+,%a0@+
082a: 5089                   addql #8,%a1
082c: d1fc 0000 00fc         addal #252,%a0
0832: 20d9                   movel %a1@+,%a0@+
0834: 5089                   addql #8,%a1
0836: d1fc 0000 00fc         addal #252,%a0
083c: 20d9                   movel %a1@+,%a0@+
083e: 5089                   addql #8,%a1
0840: d1fc 0000 00fc         addal #252,%a0
0846: 20d9                   movel %a1@+,%a0@+
0848: 5089                   addql #8,%a1
084a: d1fc 0000 00fc         addal #252,%a0
0850: 20d9                   movel %a1@+,%a0@+
0852: 5089                   addql #8,%a1
0854: d1fc 0000 00fc         addal #252,%a0
085a: 20d9                   movel %a1@+,%a0@+
085c: 5089                   addql #8,%a1
085e: d1fc 0000 00fc         addal #252,%a0
0864: 20d9                   movel %a1@+,%a0@+
0866: 5089                   addql #8,%a1
0868: d1fc 0000 00fc         addal #252,%a0
086e: 20d9                   movel %a1@+,%a0@+
0870: 5089                   addql #8,%a1
0872: d1fc 0000 00fc         addal #252,%a0
0878: 20d9                   movel %a1@+,%a0@+
087a: 5089                   addql #8,%a1
087c: d1fc 0000 00fc         addal #252,%a0
0882: 20d9                   movel %a1@+,%a0@+
0884: 5089                   addql #8,%a1
0886: d1fc 0000 00fc         addal #252,%a0
088c: 20d9                   movel %a1@+,%a0@+
088e: 5089                   addql #8,%a1
0890: d1fc 0000 00fc         addal #252,%a0
0896: 20d9                   movel %a1@+,%a0@+
0898: 5089                   addql #8,%a1
089a: d1fc 0000 00fc         addal #252,%a0
08a0: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
08a4: dffc 0000 000c         addal #12,%sp
08aa: 6000 0088              braw 0x934
08ae: 0c80 0000 0029         cmpil #41,%d0
08b4: 6600 007e              bnew 0x934
08b8: 2f3c 0001 4800         movel #83968,%sp@-
08be: 202e 0008              movel %fp@(8),%d0
08c2: 5080                   addql #8,%d0
08c4: 2f00                   movel %d0,%sp@-
08c6: 2f2e fffc              movel %fp@(-4),%sp@-
08ca: 48e7 80c0              moveml %d0/%a0-%a1,%sp@-
08ce: 206f 000c              moveal %sp@(12),%a0
08d2: 226f 0010              moveal %sp@(16),%a1
08d6: d1ef 0014              addal %sp@(20),%a0
08da: 20d9                   movel %a1@+,%a0@+
08dc: 5089                   addql #8,%a1
08de: d1fc 0000 00fc         addal #252,%a0
08e4: 20d9                   movel %a1@+,%a0@+
08e6: 5089                   addql #8,%a1
08e8: d1fc 0000 00fc         addal #252,%a0
08ee: 20d9                   movel %a1@+,%a0@+
08f0: 5089                   addql #8,%a1
08f2: d1fc 0000 00fc         addal #252,%a0
08f8: 20d9                   movel %a1@+,%a0@+
08fa: 5089                   addql #8,%a1
08fc: d1fc 0000 00fc         addal #252,%a0
0902: 20d9                   movel %a1@+,%a0@+
0904: 5089                   addql #8,%a1
0906: d1fc 0000 00fc         addal #252,%a0
090c: 20d9                   movel %a1@+,%a0@+
090e: 5089                   addql #8,%a1
0910: d1fc 0000 00fc         addal #252,%a0
0916: 20d9                   movel %a1@+,%a0@+
0918: 5089                   addql #8,%a1
091a: d1fc 0000 00fc         addal #252,%a0
0920: 20d9                   movel %a1@+,%a0@+
0922: 5089                   addql #8,%a1
0924: d1fc 0000 00fc         addal #252,%a0
092a: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
092e: dffc 0000 000c         addal #12,%sp
0934: 6000 0d4c              braw 0x1682
0938: 0c80 0000 005f         cmpil #95,%d0
093e: 6600 0496              bnew 0xdd6
0942: 202e 000c              movel %fp@(12),%d0
0946: 0c80 0000 0000         cmpil #0,%d0
094c: 6d00 0160              bltw 0xaae
0950: 0c80 0000 0027         cmpil #39,%d0
0956: 6e00 0156              bgtw 0xaae
095a: 202e 000c              movel %fp@(12),%d0
095e: 720b                   moveq #11,%d1
0960: e3a8                   lsll %d1,%d0
0962: 2f00                   movel %d0,%sp@-
0964: 202e 0008              movel %fp@(8),%d0
0968: 5880                   addql #4,%d0
096a: 2f00                   movel %d0,%sp@-
096c: 2f2e fffc              movel %fp@(-4),%sp@-
0970: 48e7 80c0              moveml %d0/%a0-%a1,%sp@-
0974: 206f 000c              moveal %sp@(12),%a0
0978: 226f 0010              moveal %sp@(16),%a1
097c: d1ef 0014              addal %sp@(20),%a0
0980: 20d9                   movel %a1@+,%a0@+
0982: 20d9                   movel %a1@+,%a0@+
0984: 5889                   addql #4,%a1
0986: d1fc 0000 00f8         addal #248,%a0
098c: 20d9                   movel %a1@+,%a0@+
098e: 20d9                   movel %a1@+,%a0@+
0990: 5889                   addql #4,%a1
0992: d1fc 0000 00f8         addal #248,%a0
0998: 20d9                   movel %a1@+,%a0@+
099a: 20d9                   movel %a1@+,%a0@+
099c: 5889                   addql #4,%a1
099e: d1fc 0000 00f8         addal #248,%a0
09a4: 20d9                   movel %a1@+,%a0@+
09a6: 20d9                   movel %a1@+,%a0@+
09a8: 5889                   addql #4,%a1
09aa: d1fc 0000 00f8         addal #248,%a0
09b0: 20d9                   movel %a1@+,%a0@+
09b2: 20d9                   movel %a1@+,%a0@+
09b4: 5889                   addql #4,%a1
09b6: d1fc 0000 00f8         addal #248,%a0
09bc: 20d9                   movel %a1@+,%a0@+
09be: 20d9                   movel %a1@+,%a0@+
09c0: 5889                   addql #4,%a1
09c2: d1fc 0000 00f8         addal #248,%a0
09c8: 20d9                   movel %a1@+,%a0@+
09ca: 20d9                   movel %a1@+,%a0@+
09cc: 5889                   addql #4,%a1
09ce: d1fc 0000 00f8         addal #248,%a0
09d4: 20d9                   movel %a1@+,%a0@+
09d6: 20d9                   movel %a1@+,%a0@+
09d8: 5889                   addql #4,%a1
09da: d1fc 0000 00f8         addal #248,%a0
09e0: 20d9                   movel %a1@+,%a0@+
09e2: 20d9                   movel %a1@+,%a0@+
09e4: 5889                   addql #4,%a1
09e6: d1fc 0000 00f8         addal #248,%a0
09ec: 20d9                   movel %a1@+,%a0@+
09ee: 20d9                   movel %a1@+,%a0@+
09f0: 5889                   addql #4,%a1
09f2: d1fc 0000 00f8         addal #248,%a0
09f8: 20d9                   movel %a1@+,%a0@+
09fa: 20d9                   movel %a1@+,%a0@+
09fc: 5889                   addql #4,%a1
09fe: d1fc 0000 00f8         addal #248,%a0
0a04: 20d9                   movel %a1@+,%a0@+
0a06: 20d9                   movel %a1@+,%a0@+
0a08: 5889                   addql #4,%a1
0a0a: d1fc 0000 00f8         addal #248,%a0
0a10: 20d9                   movel %a1@+,%a0@+
0a12: 20d9                   movel %a1@+,%a0@+
0a14: 5889                   addql #4,%a1
0a16: d1fc 0000 00f8         addal #248,%a0
0a1c: 20d9                   movel %a1@+,%a0@+
0a1e: 20d9                   movel %a1@+,%a0@+
0a20: 5889                   addql #4,%a1
0a22: d1fc 0000 00f8         addal #248,%a0
0a28: 20d9                   movel %a1@+,%a0@+
0a2a: 20d9                   movel %a1@+,%a0@+
0a2c: 5889                   addql #4,%a1
0a2e: d1fc 0000 00f8         addal #248,%a0
0a34: 20d9                   movel %a1@+,%a0@+
0a36: 20d9                   movel %a1@+,%a0@+
0a38: 5889                   addql #4,%a1
0a3a: d1fc 0000 00f8         addal #248,%a0
0a40: 20d9                   movel %a1@+,%a0@+
0a42: 20d9                   movel %a1@+,%a0@+
0a44: 5889                   addql #4,%a1
0a46: d1fc 0000 00f8         addal #248,%a0
0a4c: 20d9                   movel %a1@+,%a0@+
0a4e: 20d9                   movel %a1@+,%a0@+
0a50: 5889                   addql #4,%a1
0a52: d1fc 0000 00f8         addal #248,%a0
0a58: 20d9                   movel %a1@+,%a0@+
0a5a: 20d9                   movel %a1@+,%a0@+
0a5c: 5889                   addql #4,%a1
0a5e: d1fc 0000 00f8         addal #248,%a0
0a64: 20d9                   movel %a1@+,%a0@+
0a66: 20d9                   movel %a1@+,%a0@+
0a68: 5889                   addql #4,%a1
0a6a: d1fc 0000 00f8         addal #248,%a0
0a70: 20d9                   movel %a1@+,%a0@+
0a72: 20d9                   movel %a1@+,%a0@+
0a74: 5889                   addql #4,%a1
0a76: d1fc 0000 00f8         addal #248,%a0
0a7c: 20d9                   movel %a1@+,%a0@+
0a7e: 20d9                   movel %a1@+,%a0@+
0a80: 5889                   addql #4,%a1
0a82: d1fc 0000 00f8         addal #248,%a0
0a88: 20d9                   movel %a1@+,%a0@+
0a8a: 20d9                   movel %a1@+,%a0@+
0a8c: 5889                   addql #4,%a1
0a8e: d1fc 0000 00f8         addal #248,%a0
0a94: 20d9                   movel %a1@+,%a0@+
0a96: 20d9                   movel %a1@+,%a0@+
0a98: 5889                   addql #4,%a1
0a9a: d1fc 0000 00f8         addal #248,%a0
0aa0: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
0aa4: dffc 0000 000c         addal #12,%sp
0aaa: 6000 0326              braw 0xdd2
0aae: 0c80 0000 005e         cmpil #94,%d0
0ab4: 6600 0092              bnew 0xb48
0ab8: 42a7                   clrl %sp@-
0aba: 202e 0008              movel %fp@(8),%d0
0abe: 0680 0000 00c4         addil #196,%d0
0ac4: 2f00                   movel %d0,%sp@-
0ac6: 2f2e fffc              movel %fp@(-4),%sp@-
0aca: 48e7 80c0              moveml %d0/%a0-%a1,%sp@-
0ace: 206f 000c              moveal %sp@(12),%a0
0ad2: 226f 0010              moveal %sp@(16),%a1
0ad6: d1ef 0014              addal %sp@(20),%a0
0ada: 20d9                   movel %a1@+,%a0@+
0adc: 20d9                   movel %a1@+,%a0@+
0ade: 5889                   addql #4,%a1
0ae0: d1fc 0000 00f8         addal #248,%a0
0ae6: 20d9                   movel %a1@+,%a0@+
0ae8: 20d9                   movel %a1@+,%a0@+
0aea: 5889                   addql #4,%a1
0aec: d1fc 0000 00f8         addal #248,%a0
0af2: 20d9                   movel %a1@+,%a0@+
0af4: 20d9                   movel %a1@+,%a0@+
0af6: 5889                   addql #4,%a1
0af8: d1fc 0000 00f8         addal #248,%a0
0afe: 20d9                   movel %a1@+,%a0@+
0b00: 20d9                   movel %a1@+,%a0@+
0b02: 5889                   addql #4,%a1
0b04: d1fc 0000 00f8         addal #248,%a0
0b0a: 20d9                   movel %a1@+,%a0@+
0b0c: 20d9                   movel %a1@+,%a0@+
0b0e: 5889                   addql #4,%a1
0b10: d1fc 0000 00f8         addal #248,%a0
0b16: 20d9                   movel %a1@+,%a0@+
0b18: 20d9                   movel %a1@+,%a0@+
0b1a: 5889                   addql #4,%a1
0b1c: d1fc 0000 00f8         addal #248,%a0
0b22: 20d9                   movel %a1@+,%a0@+
0b24: 20d9                   movel %a1@+,%a0@+
0b26: 5889                   addql #4,%a1
0b28: d1fc 0000 00f8         addal #248,%a0
0b2e: 20d9                   movel %a1@+,%a0@+
0b30: 20d9                   movel %a1@+,%a0@+
0b32: 5889                   addql #4,%a1
0b34: d1fc 0000 00f8         addal #248,%a0
0b3a: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
0b3e: dffc 0000 000c         addal #12,%sp
0b44: 6000 028c              braw 0xdd2
0b48: 0c80 0000 005f         cmpil #95,%d0
0b4e: 6600 00f2              bnew 0xc42
0b52: 42a7                   clrl %sp@-
0b54: 202e 0008              movel %fp@(8),%d0
0b58: 0680 0000 0064         addil #100,%d0
0b5e: 2f00                   movel %d0,%sp@-
0b60: 2f2e fffc              movel %fp@(-4),%sp@-
0b64: 48e7 80c0              moveml %d0/%a0-%a1,%sp@-
0b68: 206f 000c              moveal %sp@(12),%a0
0b6c: 226f 0010              moveal %sp@(16),%a1
0b70: d1ef 0014              addal %sp@(20),%a0
0b74: 20d9                   movel %a1@+,%a0@+
0b76: 20d9                   movel %a1@+,%a0@+
0b78: 5889                   addql #4,%a1
0b7a: d1fc 0000 00f8         addal #248,%a0
0b80: 20d9                   movel %a1@+,%a0@+
0b82: 20d9                   movel %a1@+,%a0@+
0b84: 5889                   addql #4,%a1
0b86: d1fc 0000 00f8         addal #248,%a0
0b8c: 20d9                   movel %a1@+,%a0@+
0b8e: 20d9                   movel %a1@+,%a0@+
0b90: 5889                   addql #4,%a1
0b92: d1fc 0000 00f8         addal #248,%a0
0b98: 20d9                   movel %a1@+,%a0@+
0b9a: 20d9                   movel %a1@+,%a0@+
0b9c: 5889                   addql #4,%a1
0b9e: d1fc 0000 00f8         addal #248,%a0
0ba4: 20d9                   movel %a1@+,%a0@+
0ba6: 20d9                   movel %a1@+,%a0@+
0ba8: 5889                   addql #4,%a1
0baa: d1fc 0000 00f8         addal #248,%a0
0bb0: 20d9                   movel %a1@+,%a0@+
0bb2: 20d9                   movel %a1@+,%a0@+
0bb4: 5889                   addql #4,%a1
0bb6: d1fc 0000 00f8         addal #248,%a0
0bbc: 20d9                   movel %a1@+,%a0@+
0bbe: 20d9                   movel %a1@+,%a0@+
0bc0: 5889                   addql #4,%a1
0bc2: d1fc 0000 00f8         addal #248,%a0
0bc8: 20d9                   movel %a1@+,%a0@+
0bca: 20d9                   movel %a1@+,%a0@+
0bcc: 5889                   addql #4,%a1
0bce: d1fc 0000 00f8         addal #248,%a0
0bd4: 20d9                   movel %a1@+,%a0@+
0bd6: 20d9                   movel %a1@+,%a0@+
0bd8: 5889                   addql #4,%a1
0bda: d1fc 0000 00f8         addal #248,%a0
0be0: 20d9                   movel %a1@+,%a0@+
0be2: 20d9                   movel %a1@+,%a0@+
0be4: 5889                   addql #4,%a1
0be6: d1fc 0000 00f8         addal #248,%a0
0bec: 20d9                   movel %a1@+,%a0@+
0bee: 20d9                   movel %a1@+,%a0@+
0bf0: 5889                   addql #4,%a1
0bf2: d1fc 0000 00f8         addal #248,%a0
0bf8: 20d9                   movel %a1@+,%a0@+
0bfa: 20d9                   movel %a1@+,%a0@+
0bfc: 5889                   addql #4,%a1
0bfe: d1fc 0000 00f8         addal #248,%a0
0c04: 20d9                   movel %a1@+,%a0@+
0c06: 20d9                   movel %a1@+,%a0@+
0c08: 5889                   addql #4,%a1
0c0a: d1fc 0000 00f8         addal #248,%a0
0c10: 20d9                   movel %a1@+,%a0@+
0c12: 20d9                   movel %a1@+,%a0@+
0c14: 5889                   addql #4,%a1
0c16: d1fc 0000 00f8         addal #248,%a0
0c1c: 20d9                   movel %a1@+,%a0@+
0c1e: 20d9                   movel %a1@+,%a0@+
0c20: 5889                   addql #4,%a1
0c22: d1fc 0000 00f8         addal #248,%a0
0c28: 20d9                   movel %a1@+,%a0@+
0c2a: 20d9                   movel %a1@+,%a0@+
0c2c: 5889                   addql #4,%a1
0c2e: d1fc 0000 00f8         addal #248,%a0
0c34: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
0c38: dffc 0000 000c         addal #12,%sp
0c3e: 6000 0192              braw 0xdd2
0c42: 0c80 0000 0028         cmpil #40,%d0
0c48: 6600 00f2              bnew 0xd3c
0c4c: 2f3c 0001 4000         movel #81920,%sp@-
0c52: 202e 0008              movel %fp@(8),%d0
0c56: 5880                   addql #4,%d0
0c58: 2f00                   movel %d0,%sp@-
0c5a: 2f2e fffc              movel %fp@(-4),%sp@-
0c5e: 48e7 80c0              moveml %d0/%a0-%a1,%sp@-
0c62: 206f 000c              moveal %sp@(12),%a0
0c66: 226f 0010              moveal %sp@(16),%a1
0c6a: d1ef 0014              addal %sp@(20),%a0
0c6e: 20d9                   movel %a1@+,%a0@+
0c70: 20d9                   movel %a1@+,%a0@+
0c72: 5889                   addql #4,%a1
0c74: d1fc 0000 00f8         addal #248,%a0
0c7a: 20d9                   movel %a1@+,%a0@+
0c7c: 20d9                   movel %a1@+,%a0@+
0c7e: 5889                   addql #4,%a1
0c80: d1fc 0000 00f8         addal #248,%a0
0c86: 20d9                   movel %a1@+,%a0@+
0c88: 20d9                   movel %a1@+,%a0@+
0c8a: 5889                   addql #4,%a1
0c8c: d1fc 0000 00f8         addal #248,%a0
0c92: 20d9                   movel %a1@+,%a0@+
0c94: 20d9                   movel %a1@+,%a0@+
0c96: 5889                   addql #4,%a1
0c98: d1fc 0000 00f8         addal #248,%a0
0c9e: 20d9                   movel %a1@+,%a0@+
0ca0: 20d9                   movel %a1@+,%a0@+
0ca2: 5889                   addql #4,%a1
0ca4: d1fc 0000 00f8         addal #248,%a0
0caa: 20d9                   movel %a1@+,%a0@+
0cac: 20d9                   movel %a1@+,%a0@+
0cae: 5889                   addql #4,%a1
0cb0: d1fc 0000 00f8         addal #248,%a0
0cb6: 20d9                   movel %a1@+,%a0@+
0cb8: 20d9                   movel %a1@+,%a0@+
0cba: 5889                   addql #4,%a1
0cbc: d1fc 0000 00f8         addal #248,%a0
0cc2: 20d9                   movel %a1@+,%a0@+
0cc4: 20d9                   movel %a1@+,%a0@+
0cc6: 5889                   addql #4,%a1
0cc8: d1fc 0000 00f8         addal #248,%a0
0cce: 20d9                   movel %a1@+,%a0@+
0cd0: 20d9                   movel %a1@+,%a0@+
0cd2: 5889                   addql #4,%a1
0cd4: d1fc 0000 00f8         addal #248,%a0
0cda: 20d9                   movel %a1@+,%a0@+
0cdc: 20d9                   movel %a1@+,%a0@+
0cde: 5889                   addql #4,%a1
0ce0: d1fc 0000 00f8         addal #248,%a0
0ce6: 20d9                   movel %a1@+,%a0@+
0ce8: 20d9                   movel %a1@+,%a0@+
0cea: 5889                   addql #4,%a1
0cec: d1fc 0000 00f8         addal #248,%a0
0cf2: 20d9                   movel %a1@+,%a0@+
0cf4: 20d9                   movel %a1@+,%a0@+
0cf6: 5889                   addql #4,%a1
0cf8: d1fc 0000 00f8         addal #248,%a0
0cfe: 20d9                   movel %a1@+,%a0@+
0d00: 20d9                   movel %a1@+,%a0@+
0d02: 5889                   addql #4,%a1
0d04: d1fc 0000 00f8         addal #248,%a0
0d0a: 20d9                   movel %a1@+,%a0@+
0d0c: 20d9                   movel %a1@+,%a0@+
0d0e: 5889                   addql #4,%a1
0d10: d1fc 0000 00f8         addal #248,%a0
0d16: 20d9                   movel %a1@+,%a0@+
0d18: 20d9                   movel %a1@+,%a0@+
0d1a: 5889                   addql #4,%a1
0d1c: d1fc 0000 00f8         addal #248,%a0
0d22: 20d9                   movel %a1@+,%a0@+
0d24: 20d9                   movel %a1@+,%a0@+
0d26: 5889                   addql #4,%a1
0d28: d1fc 0000 00f8         addal #248,%a0
0d2e: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
0d32: dffc 0000 000c         addal #12,%sp
0d38: 6000 0098              braw 0xdd2
0d3c: 0c80 0000 0029         cmpil #41,%d0
0d42: 6600 008e              bnew 0xdd2
0d46: 2f3c 0001 4800         movel #83968,%sp@-
0d4c: 202e 0008              movel %fp@(8),%d0
0d50: 5880                   addql #4,%d0
0d52: 2f00                   movel %d0,%sp@-
0d54: 2f2e fffc              movel %fp@(-4),%sp@-
0d58: 48e7 80c0              moveml %d0/%a0-%a1,%sp@-
0d5c: 206f 000c              moveal %sp@(12),%a0
0d60: 226f 0010              moveal %sp@(16),%a1
0d64: d1ef 0014              addal %sp@(20),%a0
0d68: 20d9                   movel %a1@+,%a0@+
0d6a: 20d9                   movel %a1@+,%a0@+
0d6c: 5889                   addql #4,%a1
0d6e: d1fc 0000 00f8         addal #248,%a0
0d74: 20d9                   movel %a1@+,%a0@+
0d76: 20d9                   movel %a1@+,%a0@+
0d78: 5889                   addql #4,%a1
0d7a: d1fc 0000 00f8         addal #248,%a0
0d80: 20d9                   movel %a1@+,%a0@+
0d82: 20d9                   movel %a1@+,%a0@+
0d84: 5889                   addql #4,%a1
0d86: d1fc 0000 00f8         addal #248,%a0
0d8c: 20d9                   movel %a1@+,%a0@+
0d8e: 20d9                   movel %a1@+,%a0@+
0d90: 5889                   addql #4,%a1
0d92: d1fc 0000 00f8         addal #248,%a0
0d98: 20d9                   movel %a1@+,%a0@+
0d9a: 20d9                   movel %a1@+,%a0@+
0d9c: 5889                   addql #4,%a1
0d9e: d1fc 0000 00f8         addal #248,%a0
0da4: 20d9                   movel %a1@+,%a0@+
0da6: 20d9                   movel %a1@+,%a0@+
0da8: 5889                   addql #4,%a1
0daa: d1fc 0000 00f8         addal #248,%a0
0db0: 20d9                   movel %a1@+,%a0@+
0db2: 20d9                   movel %a1@+,%a0@+
0db4: 5889                   addql #4,%a1
0db6: d1fc 0000 00f8         addal #248,%a0
0dbc: 20d9                   movel %a1@+,%a0@+
0dbe: 20d9                   movel %a1@+,%a0@+
0dc0: 5889                   addql #4,%a1
0dc2: d1fc 0000 00f8         addal #248,%a0
0dc8: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
0dcc: dffc 0000 000c         addal #12,%sp
0dd2: 6000 08ae              braw 0x1682
0dd6: 0c80 0000 0028         cmpil #40,%d0
0ddc: 6600 0498              bnew 0x1276
0de0: 202e 000c              movel %fp@(12),%d0
0de4: 0c80 0000 0000         cmpil #0,%d0
0dea: 6d00 0162              bltw 0xf4e
0dee: 0c80 0000 0027         cmpil #39,%d0
0df4: 6e00 0158              bgtw 0xf4e
0df8: 202e 000c              movel %fp@(12),%d0
0dfc: 720b                   moveq #11,%d1
0dfe: e3a8                   lsll %d1,%d0
0e00: 0680 0000 00a0         addil #160,%d0
0e06: 2f00                   movel %d0,%sp@-
0e08: 2f2e 0008              movel %fp@(8),%sp@-
0e0c: 2f2e fffc              movel %fp@(-4),%sp@-
0e10: 48e7 80c0              moveml %d0/%a0-%a1,%sp@-
0e14: 206f 000c              moveal %sp@(12),%a0
0e18: 226f 0010              moveal %sp@(16),%a1
0e1c: d1ef 0014              addal %sp@(20),%a0
0e20: 20d9                   movel %a1@+,%a0@+
0e22: 20d9                   movel %a1@+,%a0@+
0e24: 5889                   addql #4,%a1
0e26: d1fc 0000 00f8         addal #248,%a0
0e2c: 20d9                   movel %a1@+,%a0@+
0e2e: 20d9                   movel %a1@+,%a0@+
0e30: 5889                   addql #4,%a1
0e32: d1fc 0000 00f8         addal #248,%a0
0e38: 20d9                   movel %a1@+,%a0@+
0e3a: 20d9                   movel %a1@+,%a0@+
0e3c: 5889                   addql #4,%a1
0e3e: d1fc 0000 00f8         addal #248,%a0
0e44: 20d9                   movel %a1@+,%a0@+
0e46: 20d9                   movel %a1@+,%a0@+
0e48: 5889                   addql #4,%a1
0e4a: d1fc 0000 00f8         addal #248,%a0
0e50: 20d9                   movel %a1@+,%a0@+
0e52: 20d9                   movel %a1@+,%a0@+
0e54: 5889                   addql #4,%a1
0e56: d1fc 0000 00f8         addal #248,%a0
0e5c: 20d9                   movel %a1@+,%a0@+
0e5e: 20d9                   movel %a1@+,%a0@+
0e60: 5889                   addql #4,%a1
0e62: d1fc 0000 00f8         addal #248,%a0
0e68: 20d9                   movel %a1@+,%a0@+
0e6a: 20d9                   movel %a1@+,%a0@+
0e6c: 5889                   addql #4,%a1
0e6e: d1fc 0000 00f8         addal #248,%a0
0e74: 20d9                   movel %a1@+,%a0@+
0e76: 20d9                   movel %a1@+,%a0@+
0e78: 5889                   addql #4,%a1
0e7a: d1fc 0000 00f8         addal #248,%a0
0e80: 20d9                   movel %a1@+,%a0@+
0e82: 20d9                   movel %a1@+,%a0@+
0e84: 5889                   addql #4,%a1
0e86: d1fc 0000 00f8         addal #248,%a0
0e8c: 20d9                   movel %a1@+,%a0@+
0e8e: 20d9                   movel %a1@+,%a0@+
0e90: 5889                   addql #4,%a1
0e92: d1fc 0000 00f8         addal #248,%a0
0e98: 20d9                   movel %a1@+,%a0@+
0e9a: 20d9                   movel %a1@+,%a0@+
0e9c: 5889                   addql #4,%a1
0e9e: d1fc 0000 00f8         addal #248,%a0
0ea4: 20d9                   movel %a1@+,%a0@+
0ea6: 20d9                   movel %a1@+,%a0@+
0ea8: 5889                   addql #4,%a1
0eaa: d1fc 0000 00f8         addal #248,%a0
0eb0: 20d9                   movel %a1@+,%a0@+
0eb2: 20d9                   movel %a1@+,%a0@+
0eb4: 5889                   addql #4,%a1
0eb6: d1fc 0000 00f8         addal #248,%a0
0ebc: 20d9                   movel %a1@+,%a0@+
0ebe: 20d9                   movel %a1@+,%a0@+
0ec0: 5889                   addql #4,%a1
0ec2: d1fc 0000 00f8         addal #248,%a0
0ec8: 20d9                   movel %a1@+,%a0@+
0eca: 20d9                   movel %a1@+,%a0@+
0ecc: 5889                   addql #4,%a1
0ece: d1fc 0000 00f8         addal #248,%a0
0ed4: 20d9                   movel %a1@+,%a0@+
0ed6: 20d9                   movel %a1@+,%a0@+
0ed8: 5889                   addql #4,%a1
0eda: d1fc 0000 00f8         addal #248,%a0
0ee0: 20d9                   movel %a1@+,%a0@+
0ee2: 20d9                   movel %a1@+,%a0@+
0ee4: 5889                   addql #4,%a1
0ee6: d1fc 0000 00f8         addal #248,%a0
0eec: 20d9                   movel %a1@+,%a0@+
0eee: 20d9                   movel %a1@+,%a0@+
0ef0: 5889                   addql #4,%a1
0ef2: d1fc 0000 00f8         addal #248,%a0
0ef8: 20d9                   movel %a1@+,%a0@+
0efa: 20d9                   movel %a1@+,%a0@+
0efc: 5889                   addql #4,%a1
0efe: d1fc 0000 00f8         addal #248,%a0
0f04: 20d9                   movel %a1@+,%a0@+
0f06: 20d9                   movel %a1@+,%a0@+
0f08: 5889                   addql #4,%a1
0f0a: d1fc 0000 00f8         addal #248,%a0
0f10: 20d9                   movel %a1@+,%a0@+
0f12: 20d9                   movel %a1@+,%a0@+
0f14: 5889                   addql #4,%a1
0f16: d1fc 0000 00f8         addal #248,%a0
0f1c: 20d9                   movel %a1@+,%a0@+
0f1e: 20d9                   movel %a1@+,%a0@+
0f20: 5889                   addql #4,%a1
0f22: d1fc 0000 00f8         addal #248,%a0
0f28: 20d9                   movel %a1@+,%a0@+
0f2a: 20d9                   movel %a1@+,%a0@+
0f2c: 5889                   addql #4,%a1
0f2e: d1fc 0000 00f8         addal #248,%a0
0f34: 20d9                   movel %a1@+,%a0@+
0f36: 20d9                   movel %a1@+,%a0@+
0f38: 5889                   addql #4,%a1
0f3a: d1fc 0000 00f8         addal #248,%a0
0f40: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
0f44: dffc 0000 000c         addal #12,%sp
0f4a: 6000 0326              braw 0x1272
0f4e: 0c80 0000 005e         cmpil #94,%d0
0f54: 6600 0096              bnew 0xfec
0f58: 2f3c 0000 00a0         movel #160,%sp@-
0f5e: 202e 0008              movel %fp@(8),%d0
0f62: 0680 0000 00c0         addil #192,%d0
0f68: 2f00                   movel %d0,%sp@-
0f6a: 2f2e fffc              movel %fp@(-4),%sp@-
0f6e: 48e7 80c0              moveml %d0/%a0-%a1,%sp@-
0f72: 206f 000c              moveal %sp@(12),%a0
0f76: 226f 0010              moveal %sp@(16),%a1
0f7a: d1ef 0014              addal %sp@(20),%a0
0f7e: 20d9                   movel %a1@+,%a0@+
0f80: 20d9                   movel %a1@+,%a0@+
0f82: 5889                   addql #4,%a1
0f84: d1fc 0000 00f8         addal #248,%a0
0f8a: 20d9                   movel %a1@+,%a0@+
0f8c: 20d9                   movel %a1@+,%a0@+
0f8e: 5889                   addql #4,%a1
0f90: d1fc 0000 00f8         addal #248,%a0
0f96: 20d9                   movel %a1@+,%a0@+
0f98: 20d9                   movel %a1@+,%a0@+
0f9a: 5889                   addql #4,%a1
0f9c: d1fc 0000 00f8         addal #248,%a0
0fa2: 20d9                   movel %a1@+,%a0@+
0fa4: 20d9                   movel %a1@+,%a0@+
0fa6: 5889                   addql #4,%a1
0fa8: d1fc 0000 00f8         addal #248,%a0
0fae: 20d9                   movel %a1@+,%a0@+
0fb0: 20d9                   movel %a1@+,%a0@+
0fb2: 5889                   addql #4,%a1
0fb4: d1fc 0000 00f8         addal #248,%a0
0fba: 20d9                   movel %a1@+,%a0@+
0fbc: 20d9                   movel %a1@+,%a0@+
0fbe: 5889                   addql #4,%a1
0fc0: d1fc 0000 00f8         addal #248,%a0
0fc6: 20d9                   movel %a1@+,%a0@+
0fc8: 20d9                   movel %a1@+,%a0@+
0fca: 5889                   addql #4,%a1
0fcc: d1fc 0000 00f8         addal #248,%a0
0fd2: 20d9                   movel %a1@+,%a0@+
0fd4: 20d9                   movel %a1@+,%a0@+
0fd6: 5889                   addql #4,%a1
0fd8: d1fc 0000 00f8         addal #248,%a0
0fde: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
0fe2: dffc 0000 000c         addal #12,%sp
0fe8: 6000 0288              braw 0x1272
0fec: 0c80 0000 005f         cmpil #95,%d0
0ff2: 6600 00f6              bnew 0x10ea
0ff6: 2f3c 0000 00a0         movel #160,%sp@-
0ffc: 202e 0008              movel %fp@(8),%d0
1000: 0680 0000 0060         addil #96,%d0
1006: 2f00                   movel %d0,%sp@-
1008: 2f2e fffc              movel %fp@(-4),%sp@-
100c: 48e7 80c0              moveml %d0/%a0-%a1,%sp@-
1010: 206f 000c              moveal %sp@(12),%a0
1014: 226f 0010              moveal %sp@(16),%a1
1018: d1ef 0014              addal %sp@(20),%a0
101c: 20d9                   movel %a1@+,%a0@+
101e: 20d9                   movel %a1@+,%a0@+
1020: 5889                   addql #4,%a1
1022: d1fc 0000 00f8         addal #248,%a0
1028: 20d9                   movel %a1@+,%a0@+
102a: 20d9                   movel %a1@+,%a0@+
102c: 5889                   addql #4,%a1
102e: d1fc 0000 00f8         addal #248,%a0
1034: 20d9                   movel %a1@+,%a0@+
1036: 20d9                   movel %a1@+,%a0@+
1038: 5889                   addql #4,%a1
103a: d1fc 0000 00f8         addal #248,%a0
1040: 20d9                   movel %a1@+,%a0@+
1042: 20d9                   movel %a1@+,%a0@+
1044: 5889                   addql #4,%a1
1046: d1fc 0000 00f8         addal #248,%a0
104c: 20d9                   movel %a1@+,%a0@+
104e: 20d9                   movel %a1@+,%a0@+
1050: 5889                   addql #4,%a1
1052: d1fc 0000 00f8         addal #248,%a0
1058: 20d9                   movel %a1@+,%a0@+
105a: 20d9                   movel %a1@+,%a0@+
105c: 5889                   addql #4,%a1
105e: d1fc 0000 00f8         addal #248,%a0
1064: 20d9                   movel %a1@+,%a0@+
1066: 20d9                   movel %a1@+,%a0@+
1068: 5889                   addql #4,%a1
106a: d1fc 0000 00f8         addal #248,%a0
1070: 20d9                   movel %a1@+,%a0@+
1072: 20d9                   movel %a1@+,%a0@+
1074: 5889                   addql #4,%a1
1076: d1fc 0000 00f8         addal #248,%a0
107c: 20d9                   movel %a1@+,%a0@+
107e: 20d9                   movel %a1@+,%a0@+
1080: 5889                   addql #4,%a1
1082: d1fc 0000 00f8         addal #248,%a0
1088: 20d9                   movel %a1@+,%a0@+
108a: 20d9                   movel %a1@+,%a0@+
108c: 5889                   addql #4,%a1
108e: d1fc 0000 00f8         addal #248,%a0
1094: 20d9                   movel %a1@+,%a0@+
1096: 20d9                   movel %a1@+,%a0@+
1098: 5889                   addql #4,%a1
109a: d1fc 0000 00f8         addal #248,%a0
10a0: 20d9                   movel %a1@+,%a0@+
10a2: 20d9                   movel %a1@+,%a0@+
10a4: 5889                   addql #4,%a1
10a6: d1fc 0000 00f8         addal #248,%a0
10ac: 20d9                   movel %a1@+,%a0@+
10ae: 20d9                   movel %a1@+,%a0@+
10b0: 5889                   addql #4,%a1
10b2: d1fc 0000 00f8         addal #248,%a0
10b8: 20d9                   movel %a1@+,%a0@+
10ba: 20d9                   movel %a1@+,%a0@+
10bc: 5889                   addql #4,%a1
10be: d1fc 0000 00f8         addal #248,%a0
10c4: 20d9                   movel %a1@+,%a0@+
10c6: 20d9                   movel %a1@+,%a0@+
10c8: 5889                   addql #4,%a1
10ca: d1fc 0000 00f8         addal #248,%a0
10d0: 20d9                   movel %a1@+,%a0@+
10d2: 20d9                   movel %a1@+,%a0@+
10d4: 5889                   addql #4,%a1
10d6: d1fc 0000 00f8         addal #248,%a0
10dc: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
10e0: dffc 0000 000c         addal #12,%sp
10e6: 6000 018a              braw 0x1272
10ea: 0c80 0000 0028         cmpil #40,%d0
10f0: 6600 00ee              bnew 0x11e0
10f4: 2f3c 0001 40a0         movel #82080,%sp@-
10fa: 2f2e 0008              movel %fp@(8),%sp@-
10fe: 2f2e fffc              movel %fp@(-4),%sp@-
1102: 48e7 80c0              moveml %d0/%a0-%a1,%sp@-
1106: 206f 000c              moveal %sp@(12),%a0
110a: 226f 0010              moveal %sp@(16),%a1
110e: d1ef 0014              addal %sp@(20),%a0
1112: 20d9                   movel %a1@+,%a0@+
1114: 20d9                   movel %a1@+,%a0@+
1116: 5889                   addql #4,%a1
1118: d1fc 0000 00f8         addal #248,%a0
111e: 20d9                   movel %a1@+,%a0@+
1120: 20d9                   movel %a1@+,%a0@+
1122: 5889                   addql #4,%a1
1124: d1fc 0000 00f8         addal #248,%a0
112a: 20d9                   movel %a1@+,%a0@+
112c: 20d9                   movel %a1@+,%a0@+
112e: 5889                   addql #4,%a1
1130: d1fc 0000 00f8         addal #248,%a0
1136: 20d9                   movel %a1@+,%a0@+
1138: 20d9                   movel %a1@+,%a0@+
113a: 5889                   addql #4,%a1
113c: d1fc 0000 00f8         addal #248,%a0
1142: 20d9                   movel %a1@+,%a0@+
1144: 20d9                   movel %a1@+,%a0@+
1146: 5889                   addql #4,%a1
1148: d1fc 0000 00f8         addal #248,%a0
114e: 20d9                   movel %a1@+,%a0@+
1150: 20d9                   movel %a1@+,%a0@+
1152: 5889                   addql #4,%a1
1154: d1fc 0000 00f8         addal #248,%a0
115a: 20d9                   movel %a1@+,%a0@+
115c: 20d9                   movel %a1@+,%a0@+
115e: 5889                   addql #4,%a1
1160: d1fc 0000 00f8         addal #248,%a0
1166: 20d9                   movel %a1@+,%a0@+
1168: 20d9                   movel %a1@+,%a0@+
116a: 5889                   addql #4,%a1
116c: d1fc 0000 00f8         addal #248,%a0
1172: 20d9                   movel %a1@+,%a0@+
1174: 20d9                   movel %a1@+,%a0@+
1176: 5889                   addql #4,%a1
1178: d1fc 0000 00f8         addal #248,%a0
117e: 20d9                   movel %a1@+,%a0@+
1180: 20d9                   movel %a1@+,%a0@+
1182: 5889                   addql #4,%a1
1184: d1fc 0000 00f8         addal #248,%a0
118a: 20d9                   movel %a1@+,%a0@+
118c: 20d9                   movel %a1@+,%a0@+
118e: 5889                   addql #4,%a1
1190: d1fc 0000 00f8         addal #248,%a0
1196: 20d9                   movel %a1@+,%a0@+
1198: 20d9                   movel %a1@+,%a0@+
119a: 5889                   addql #4,%a1
119c: d1fc 0000 00f8         addal #248,%a0
11a2: 20d9                   movel %a1@+,%a0@+
11a4: 20d9                   movel %a1@+,%a0@+
11a6: 5889                   addql #4,%a1
11a8: d1fc 0000 00f8         addal #248,%a0
11ae: 20d9                   movel %a1@+,%a0@+
11b0: 20d9                   movel %a1@+,%a0@+
11b2: 5889                   addql #4,%a1
11b4: d1fc 0000 00f8         addal #248,%a0
11ba: 20d9                   movel %a1@+,%a0@+
11bc: 20d9                   movel %a1@+,%a0@+
11be: 5889                   addql #4,%a1
11c0: d1fc 0000 00f8         addal #248,%a0
11c6: 20d9                   movel %a1@+,%a0@+
11c8: 20d9                   movel %a1@+,%a0@+
11ca: 5889                   addql #4,%a1
11cc: d1fc 0000 00f8         addal #248,%a0
11d2: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
11d6: dffc 0000 000c         addal #12,%sp
11dc: 6000 0094              braw 0x1272
11e0: 0c80 0000 0029         cmpil #41,%d0
11e6: 6600 008a              bnew 0x1272
11ea: 2f3c 0001 48a0         movel #84128,%sp@-
11f0: 2f2e 0008              movel %fp@(8),%sp@-
11f4: 2f2e fffc              movel %fp@(-4),%sp@-
11f8: 48e7 80c0              moveml %d0/%a0-%a1,%sp@-
11fc: 206f 000c              moveal %sp@(12),%a0
1200: 226f 0010              moveal %sp@(16),%a1
1204: d1ef 0014              addal %sp@(20),%a0
1208: 20d9                   movel %a1@+,%a0@+
120a: 20d9                   movel %a1@+,%a0@+
120c: 5889                   addql #4,%a1
120e: d1fc 0000 00f8         addal #248,%a0
1214: 20d9                   movel %a1@+,%a0@+
1216: 20d9                   movel %a1@+,%a0@+
1218: 5889                   addql #4,%a1
121a: d1fc 0000 00f8         addal #248,%a0
1220: 20d9                   movel %a1@+,%a0@+
1222: 20d9                   movel %a1@+,%a0@+
1224: 5889                   addql #4,%a1
1226: d1fc 0000 00f8         addal #248,%a0
122c: 20d9                   movel %a1@+,%a0@+
122e: 20d9                   movel %a1@+,%a0@+
1230: 5889                   addql #4,%a1
1232: d1fc 0000 00f8         addal #248,%a0
1238: 20d9                   movel %a1@+,%a0@+
123a: 20d9                   movel %a1@+,%a0@+
123c: 5889                   addql #4,%a1
123e: d1fc 0000 00f8         addal #248,%a0
1244: 20d9                   movel %a1@+,%a0@+
1246: 20d9                   movel %a1@+,%a0@+
1248: 5889                   addql #4,%a1
124a: d1fc 0000 00f8         addal #248,%a0
1250: 20d9                   movel %a1@+,%a0@+
1252: 20d9                   movel %a1@+,%a0@+
1254: 5889                   addql #4,%a1
1256: d1fc 0000 00f8         addal #248,%a0
125c: 20d9                   movel %a1@+,%a0@+
125e: 20d9                   movel %a1@+,%a0@+
1260: 5889                   addql #4,%a1
1262: d1fc 0000 00f8         addal #248,%a0
1268: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
126c: dffc 0000 000c         addal #12,%sp
1272: 6000 040e              braw 0x1682
1276: 0c80 0000 0029         cmpil #41,%d0
127c: 6600 0404              bnew 0x1682
1280: 202e 000c              movel %fp@(12),%d0
1284: 0c80 0000 0000         cmpil #0,%d0
128a: 6d00 0132              bltw 0x13be
128e: 0c80 0000 0027         cmpil #39,%d0
1294: 6e00 0128              bgtw 0x13be
1298: 202e 000c              movel %fp@(12),%d0
129c: 720b                   moveq #11,%d1
129e: e3a8                   lsll %d1,%d0
12a0: 0680 0000 00a4         addil #164,%d0
12a6: 2f00                   movel %d0,%sp@-
12a8: 2f2e 0008              movel %fp@(8),%sp@-
12ac: 2f2e fffc              movel %fp@(-4),%sp@-
12b0: 48e7 80c0              moveml %d0/%a0-%a1,%sp@-
12b4: 206f 000c              moveal %sp@(12),%a0
12b8: 226f 0010              moveal %sp@(16),%a1
12bc: d1ef 0014              addal %sp@(20),%a0
12c0: 20d9                   movel %a1@+,%a0@+
12c2: 5089                   addql #8,%a1
12c4: d1fc 0000 00fc         addal #252,%a0
12ca: 20d9                   movel %a1@+,%a0@+
12cc: 5089                   addql #8,%a1
12ce: d1fc 0000 00fc         addal #252,%a0
12d4: 20d9                   movel %a1@+,%a0@+
12d6: 5089                   addql #8,%a1
12d8: d1fc 0000 00fc         addal #252,%a0
12de: 20d9                   movel %a1@+,%a0@+
12e0: 5089                   addql #8,%a1
12e2: d1fc 0000 00fc         addal #252,%a0
12e8: 20d9                   movel %a1@+,%a0@+
12ea: 5089                   addql #8,%a1
12ec: d1fc 0000 00fc         addal #252,%a0
12f2: 20d9                   movel %a1@+,%a0@+
12f4: 5089                   addql #8,%a1
12f6: d1fc 0000 00fc         addal #252,%a0
12fc: 20d9                   movel %a1@+,%a0@+
12fe: 5089                   addql #8,%a1
1300: d1fc 0000 00fc         addal #252,%a0
1306: 20d9                   movel %a1@+,%a0@+
1308: 5089                   addql #8,%a1
130a: d1fc 0000 00fc         addal #252,%a0
1310: 20d9                   movel %a1@+,%a0@+
1312: 5089                   addql #8,%a1
1314: d1fc 0000 00fc         addal #252,%a0
131a: 20d9                   movel %a1@+,%a0@+
131c: 5089                   addql #8,%a1
131e: d1fc 0000 00fc         addal #252,%a0
1324: 20d9                   movel %a1@+,%a0@+
1326: 5089                   addql #8,%a1
1328: d1fc 0000 00fc         addal #252,%a0
132e: 20d9                   movel %a1@+,%a0@+
1330: 5089                   addql #8,%a1
1332: d1fc 0000 00fc         addal #252,%a0
1338: 20d9                   movel %a1@+,%a0@+
133a: 5089                   addql #8,%a1
133c: d1fc 0000 00fc         addal #252,%a0
1342: 20d9                   movel %a1@+,%a0@+
1344: 5089                   addql #8,%a1
1346: d1fc 0000 00fc         addal #252,%a0
134c: 20d9                   movel %a1@+,%a0@+
134e: 5089                   addql #8,%a1
1350: d1fc 0000 00fc         addal #252,%a0
1356: 20d9                   movel %a1@+,%a0@+
1358: 5089                   addql #8,%a1
135a: d1fc 0000 00fc         addal #252,%a0
1360: 20d9                   movel %a1@+,%a0@+
1362: 5089                   addql #8,%a1
1364: d1fc 0000 00fc         addal #252,%a0
136a: 20d9                   movel %a1@+,%a0@+
136c: 5089                   addql #8,%a1
136e: d1fc 0000 00fc         addal #252,%a0
1374: 20d9                   movel %a1@+,%a0@+
1376: 5089                   addql #8,%a1
1378: d1fc 0000 00fc         addal #252,%a0
137e: 20d9                   movel %a1@+,%a0@+
1380: 5089                   addql #8,%a1
1382: d1fc 0000 00fc         addal #252,%a0
1388: 20d9                   movel %a1@+,%a0@+
138a: 5089                   addql #8,%a1
138c: d1fc 0000 00fc         addal #252,%a0
1392: 20d9                   movel %a1@+,%a0@+
1394: 5089                   addql #8,%a1
1396: d1fc 0000 00fc         addal #252,%a0
139c: 20d9                   movel %a1@+,%a0@+
139e: 5089                   addql #8,%a1
13a0: d1fc 0000 00fc         addal #252,%a0
13a6: 20d9                   movel %a1@+,%a0@+
13a8: 5089                   addql #8,%a1
13aa: d1fc 0000 00fc         addal #252,%a0
13b0: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
13b4: dffc 0000 000c         addal #12,%sp
13ba: 6000 02c6              braw 0x1682
13be: 0c80 0000 005e         cmpil #94,%d0
13c4: 6600 0086              bnew 0x144c
13c8: 2f3c 0000 00a4         movel #164,%sp@-
13ce: 202e 0008              movel %fp@(8),%d0
13d2: 0680 0000 00c0         addil #192,%d0
13d8: 2f00                   movel %d0,%sp@-
13da: 2f2e fffc              movel %fp@(-4),%sp@-
13de: 48e7 80c0              moveml %d0/%a0-%a1,%sp@-
13e2: 206f 000c              moveal %sp@(12),%a0
13e6: 226f 0010              moveal %sp@(16),%a1
13ea: d1ef 0014              addal %sp@(20),%a0
13ee: 20d9                   movel %a1@+,%a0@+
13f0: 5089                   addql #8,%a1
13f2: d1fc 0000 00fc         addal #252,%a0
13f8: 20d9                   movel %a1@+,%a0@+
13fa: 5089                   addql #8,%a1
13fc: d1fc 0000 00fc         addal #252,%a0
1402: 20d9                   movel %a1@+,%a0@+
1404: 5089                   addql #8,%a1
1406: d1fc 0000 00fc         addal #252,%a0
140c: 20d9                   movel %a1@+,%a0@+
140e: 5089                   addql #8,%a1
1410: d1fc 0000 00fc         addal #252,%a0
1416: 20d9                   movel %a1@+,%a0@+
1418: 5089                   addql #8,%a1
141a: d1fc 0000 00fc         addal #252,%a0
1420: 20d9                   movel %a1@+,%a0@+
1422: 5089                   addql #8,%a1
1424: d1fc 0000 00fc         addal #252,%a0
142a: 20d9                   movel %a1@+,%a0@+
142c: 5089                   addql #8,%a1
142e: d1fc 0000 00fc         addal #252,%a0
1434: 20d9                   movel %a1@+,%a0@+
1436: 5089                   addql #8,%a1
1438: d1fc 0000 00fc         addal #252,%a0
143e: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
1442: dffc 0000 000c         addal #12,%sp
1448: 6000 0238              braw 0x1682
144c: 0c80 0000 005f         cmpil #95,%d0
1452: 6600 00d6              bnew 0x152a
1456: 2f3c 0000 00a4         movel #164,%sp@-
145c: 202e 0008              movel %fp@(8),%d0
1460: 0680 0000 0060         addil #96,%d0
1466: 2f00                   movel %d0,%sp@-
1468: 2f2e fffc              movel %fp@(-4),%sp@-
146c: 48e7 80c0              moveml %d0/%a0-%a1,%sp@-
1470: 206f 000c              moveal %sp@(12),%a0
1474: 226f 0010              moveal %sp@(16),%a1
1478: d1ef 0014              addal %sp@(20),%a0
147c: 20d9                   movel %a1@+,%a0@+
147e: 5089                   addql #8,%a1
1480: d1fc 0000 00fc         addal #252,%a0
1486: 20d9                   movel %a1@+,%a0@+
1488: 5089                   addql #8,%a1
148a: d1fc 0000 00fc         addal #252,%a0
1490: 20d9                   movel %a1@+,%a0@+
1492: 5089                   addql #8,%a1
1494: d1fc 0000 00fc         addal #252,%a0
149a: 20d9                   movel %a1@+,%a0@+
149c: 5089                   addql #8,%a1
149e: d1fc 0000 00fc         addal #252,%a0
14a4: 20d9                   movel %a1@+,%a0@+
14a6: 5089                   addql #8,%a1
14a8: d1fc 0000 00fc         addal #252,%a0
14ae: 20d9                   movel %a1@+,%a0@+
14b0: 5089                   addql #8,%a1
14b2: d1fc 0000 00fc         addal #252,%a0
14b8: 20d9                   movel %a1@+,%a0@+
14ba: 5089                   addql #8,%a1
14bc: d1fc 0000 00fc         addal #252,%a0
14c2: 20d9                   movel %a1@+,%a0@+
14c4: 5089                   addql #8,%a1
14c6: d1fc 0000 00fc         addal #252,%a0
14cc: 20d9                   movel %a1@+,%a0@+
14ce: 5089                   addql #8,%a1
14d0: d1fc 0000 00fc         addal #252,%a0
14d6: 20d9                   movel %a1@+,%a0@+
14d8: 5089                   addql #8,%a1
14da: d1fc 0000 00fc         addal #252,%a0
14e0: 20d9                   movel %a1@+,%a0@+
14e2: 5089                   addql #8,%a1
14e4: d1fc 0000 00fc         addal #252,%a0
14ea: 20d9                   movel %a1@+,%a0@+
14ec: 5089                   addql #8,%a1
14ee: d1fc 0000 00fc         addal #252,%a0
14f4: 20d9                   movel %a1@+,%a0@+
14f6: 5089                   addql #8,%a1
14f8: d1fc 0000 00fc         addal #252,%a0
14fe: 20d9                   movel %a1@+,%a0@+
1500: 5089                   addql #8,%a1
1502: d1fc 0000 00fc         addal #252,%a0
1508: 20d9                   movel %a1@+,%a0@+
150a: 5089                   addql #8,%a1
150c: d1fc 0000 00fc         addal #252,%a0
1512: 20d9                   movel %a1@+,%a0@+
1514: 5089                   addql #8,%a1
1516: d1fc 0000 00fc         addal #252,%a0
151c: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
1520: dffc 0000 000c         addal #12,%sp
1526: 6000 015a              braw 0x1682
152a: 0c80 0000 0028         cmpil #40,%d0
1530: 6600 00ce              bnew 0x1600
1534: 2f3c 0001 40a4         movel #82084,%sp@-
153a: 2f2e 0008              movel %fp@(8),%sp@-
153e: 2f2e fffc              movel %fp@(-4),%sp@-
1542: 48e7 80c0              moveml %d0/%a0-%a1,%sp@-
1546: 206f 000c              moveal %sp@(12),%a0
154a: 226f 0010              moveal %sp@(16),%a1
154e: d1ef 0014              addal %sp@(20),%a0
1552: 20d9                   movel %a1@+,%a0@+
1554: 5089                   addql #8,%a1
1556: d1fc 0000 00fc         addal #252,%a0
155c: 20d9                   movel %a1@+,%a0@+
155e: 5089                   addql #8,%a1
1560: d1fc 0000 00fc         addal #252,%a0
1566: 20d9                   movel %a1@+,%a0@+
1568: 5089                   addql #8,%a1
156a: d1fc 0000 00fc         addal #252,%a0
1570: 20d9                   movel %a1@+,%a0@+
1572: 5089                   addql #8,%a1
1574: d1fc 0000 00fc         addal #252,%a0
157a: 20d9                   movel %a1@+,%a0@+
157c: 5089                   addql #8,%a1
157e: d1fc 0000 00fc         addal #252,%a0
1584: 20d9                   movel %a1@+,%a0@+
1586: 5089                   addql #8,%a1
1588: d1fc 0000 00fc         addal #252,%a0
158e: 20d9                   movel %a1@+,%a0@+
1590: 5089                   addql #8,%a1
1592: d1fc 0000 00fc         addal #252,%a0
1598: 20d9                   movel %a1@+,%a0@+
159a: 5089                   addql #8,%a1
159c: d1fc 0000 00fc         addal #252,%a0
15a2: 20d9                   movel %a1@+,%a0@+
15a4: 5089                   addql #8,%a1
15a6: d1fc 0000 00fc         addal #252,%a0
15ac: 20d9                   movel %a1@+,%a0@+
15ae: 5089                   addql #8,%a1
15b0: d1fc 0000 00fc         addal #252,%a0
15b6: 20d9                   movel %a1@+,%a0@+
15b8: 5089                   addql #8,%a1
15ba: d1fc 0000 00fc         addal #252,%a0
15c0: 20d9                   movel %a1@+,%a0@+
15c2: 5089                   addql #8,%a1
15c4: d1fc 0000 00fc         addal #252,%a0
15ca: 20d9                   movel %a1@+,%a0@+
15cc: 5089                   addql #8,%a1
15ce: d1fc 0000 00fc         addal #252,%a0
15d4: 20d9                   movel %a1@+,%a0@+
15d6: 5089                   addql #8,%a1
15d8: d1fc 0000 00fc         addal #252,%a0
15de: 20d9                   movel %a1@+,%a0@+
15e0: 5089                   addql #8,%a1
15e2: d1fc 0000 00fc         addal #252,%a0
15e8: 20d9                   movel %a1@+,%a0@+
15ea: 5089                   addql #8,%a1
15ec: d1fc 0000 00fc         addal #252,%a0
15f2: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
15f6: dffc 0000 000c         addal #12,%sp
15fc: 6000 0084              braw 0x1682
1600: 0c80 0000 0029         cmpil #41,%d0
1606: 6600 007a              bnew 0x1682
160a: 2f3c 0001 48a4         movel #84132,%sp@-
1610: 2f2e 0008              movel %fp@(8),%sp@-
1614: 2f2e fffc              movel %fp@(-4),%sp@-
1618: 48e7 80c0              moveml %d0/%a0-%a1,%sp@-
161c: 206f 000c              moveal %sp@(12),%a0
1620: 226f 0010              moveal %sp@(16),%a1
1624: d1ef 0014              addal %sp@(20),%a0
1628: 20d9                   movel %a1@+,%a0@+
162a: 5089                   addql #8,%a1
162c: d1fc 0000 00fc         addal #252,%a0
1632: 20d9                   movel %a1@+,%a0@+
1634: 5089                   addql #8,%a1
1636: d1fc 0000 00fc         addal #252,%a0
163c: 20d9                   movel %a1@+,%a0@+
163e: 5089                   addql #8,%a1
1640: d1fc 0000 00fc         addal #252,%a0
1646: 20d9                   movel %a1@+,%a0@+
1648: 5089                   addql #8,%a1
164a: d1fc 0000 00fc         addal #252,%a0
1650: 20d9                   movel %a1@+,%a0@+
1652: 5089                   addql #8,%a1
1654: d1fc 0000 00fc         addal #252,%a0
165a: 20d9                   movel %a1@+,%a0@+
165c: 5089                   addql #8,%a1
165e: d1fc 0000 00fc         addal #252,%a0
1664: 20d9                   movel %a1@+,%a0@+
1666: 5089                   addql #8,%a1
1668: d1fc 0000 00fc         addal #252,%a0
166e: 20d9                   movel %a1@+,%a0@+
1670: 5089                   addql #8,%a1
1672: d1fc 0000 00fc         addal #252,%a0
1678: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
167c: dffc 0000 000c         addal #12,%sp
1682: 4e5e                   unlk %fp
1684: 205f                   moveal %sp@+,%a0
1686: 4fef 000c              lea %sp@(12),%sp
168a: 4ed0                   jmp %a0@