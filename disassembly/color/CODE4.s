; CODE 4  size 9432  MacsBug names: 
0004: 0000 0000              orib #0,%d0

; ===== entry JT[62] A5+530 =====
0008: 4e56 0000              linkw %fp,#0
000c: 4e5e                   unlk %fp
000e: 4e75                   rts
0010: 0000 0000              orib #0,%d0

; ===== entry JT[61] A5+522 =====
0014: 4e56 fffc              linkw %fp,#-4
0018: 302e 0012              movew %fp@(18),%d0
001c: 906d ab08              subw %a5@(-21752),%d0
0020: e348                   lslw #1,%d0
0022: 41ed abce              lea %a5@(-21554),%a0
0026: 3d70 0000 0012         movew %a0@(0,%d0:w),%fp@(18)
002c: 302e 0010              movew %fp@(16),%d0
0030: 906d ab06              subw %a5@(-21754),%d0
0034: e348                   lslw #1,%d0
0036: 41ed abce              lea %a5@(-21554),%a0
003a: 3d70 0000 0010         movew %a0@(0,%d0:w),%fp@(16)
0040: 206d a112              moveal %a5@(-24302),%a0
0044: 2050                   moveal %a0@,%a0
0046: 2d50 fffc              movel %a0@,%fp@(-4)
004a: 302e 0012              movew %fp@(18),%d0
004e: 0c40 0000              cmpiw #0,%d0
0052: 6d00 0786              bltw 0x7da
0056: 0c40 0026              cmpiw #38,%d0
005a: 6e00 077e              bgtw 0x7da
005e: 302e 0010              movew %fp@(16),%d0
0062: 0c40 0001              cmpiw #1,%d0
0066: 6d00 0118              bltw 0x180
006a: 0c40 0027              cmpiw #39,%d0
006e: 6e00 0110              bgtw 0x180
0072: 302e 0010              movew %fp@(16),%d0
0076: 5340                   subqw #1,%d0
0078: 48c0                   extl %d0
007a: 720b                   moveq #11,%d1
007c: e3a8                   lsll %d1,%d0
007e: 322e 0012              movew %fp@(18),%d1
0082: e549                   lslw #2,%d1
0084: 48c1                   extl %d1
0086: d081                   addl %d1,%d0
0088: 2f00                   movel %d0,%sp@-
008a: 2f2e 000c              movel %fp@(12),%sp@-
008e: 2f2e fffc              movel %fp@(-4),%sp@-
0092: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
0096: 206f 0010              moveal %sp@(16),%a0
009a: 226f 0014              moveal %sp@(20),%a1
009e: d1ef 0018              addal %sp@(24),%a0
00a2: 323c 0020              movew #32,%d1
00a6: 1019                   moveb %a1@+,%d0
00a8: b03c 7777              cmpb #119,%d0
00ac: 6702                   beqs 0xb0
00ae: 1080                   moveb %d0,%a0@
00b0: 5288                   addql #1,%a0
00b2: 1019                   moveb %a1@+,%d0
00b4: b03c 7777              cmpb #119,%d0
00b8: 6702                   beqs 0xbc
00ba: 1080                   moveb %d0,%a0@
00bc: 5288                   addql #1,%a0
00be: 1019                   moveb %a1@+,%d0
00c0: b03c 7777              cmpb #119,%d0
00c4: 6702                   beqs 0xc8
00c6: 1080                   moveb %d0,%a0@
00c8: 5288                   addql #1,%a0
00ca: 1019                   moveb %a1@+,%d0
00cc: b03c 7777              cmpb #119,%d0
00d0: 6702                   beqs 0xd4
00d2: 1080                   moveb %d0,%a0@
00d4: 5288                   addql #1,%a0
00d6: 1019                   moveb %a1@+,%d0
00d8: b03c 7777              cmpb #119,%d0
00dc: 6702                   beqs 0xe0
00de: 1080                   moveb %d0,%a0@
00e0: 5288                   addql #1,%a0
00e2: 1019                   moveb %a1@+,%d0
00e4: b03c 7777              cmpb #119,%d0
00e8: 6702                   beqs 0xec
00ea: 1080                   moveb %d0,%a0@
00ec: 5288                   addql #1,%a0
00ee: 1019                   moveb %a1@+,%d0
00f0: b03c 7777              cmpb #119,%d0
00f4: 6702                   beqs 0xf8
00f6: 1080                   moveb %d0,%a0@
00f8: 5288                   addql #1,%a0
00fa: 1019                   moveb %a1@+,%d0
00fc: b03c 7777              cmpb #119,%d0
0100: 6702                   beqs 0x104
0102: 1080                   moveb %d0,%a0@
0104: 5288                   addql #1,%a0
0106: 1019                   moveb %a1@+,%d0
0108: b03c 7777              cmpb #119,%d0
010c: 6702                   beqs 0x110
010e: 1080                   moveb %d0,%a0@
0110: 5288                   addql #1,%a0
0112: 1019                   moveb %a1@+,%d0
0114: b03c 7777              cmpb #119,%d0
0118: 6702                   beqs 0x11c
011a: 1080                   moveb %d0,%a0@
011c: 5288                   addql #1,%a0
011e: 1019                   moveb %a1@+,%d0
0120: b03c 7777              cmpb #119,%d0
0124: 6702                   beqs 0x128
0126: 1080                   moveb %d0,%a0@
0128: 5288                   addql #1,%a0
012a: 1019                   moveb %a1@+,%d0
012c: b03c 7777              cmpb #119,%d0
0130: 6702                   beqs 0x134
0132: 1080                   moveb %d0,%a0@
0134: 5288                   addql #1,%a0
0136: 1019                   moveb %a1@+,%d0
0138: b03c 7777              cmpb #119,%d0
013c: 6702                   beqs 0x140
013e: 1080                   moveb %d0,%a0@
0140: 5288                   addql #1,%a0
0142: 1019                   moveb %a1@+,%d0
0144: b03c 7777              cmpb #119,%d0
0148: 6702                   beqs 0x14c
014a: 1080                   moveb %d0,%a0@
014c: 5288                   addql #1,%a0
014e: 1019                   moveb %a1@+,%d0
0150: b03c 7777              cmpb #119,%d0
0154: 6702                   beqs 0x158
0156: 1080                   moveb %d0,%a0@
0158: 5288                   addql #1,%a0
015a: 1019                   moveb %a1@+,%d0
015c: b03c 7777              cmpb #119,%d0
0160: 6702                   beqs 0x164
0162: 1080                   moveb %d0,%a0@
0164: 5288                   addql #1,%a0
0166: d1fc 0000 00f0         addal #240,%a0
016c: 5341                   subqw #1,%d1
016e: 6600 ff36              bnew 0xa6
0172: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
0176: dffc 0000 000c         addal #12,%sp
017c: 6000 0658              braw 0x7d6
0180: 0c40 005e              cmpiw #94,%d0
0184: 6600 010a              bnew 0x290
0188: 302e 0012              movew %fp@(18),%d0
018c: e548                   lslw #2,%d0
018e: 48c0                   extl %d0
0190: 2f00                   movel %d0,%sp@-
0192: 202e 000c              movel %fp@(12),%d0
0196: 0680 0000 0180         addil #384,%d0
019c: 2f00                   movel %d0,%sp@-
019e: 2f2e fffc              movel %fp@(-4),%sp@-
01a2: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
01a6: 206f 0010              moveal %sp@(16),%a0
01aa: 226f 0014              moveal %sp@(20),%a1
01ae: d1ef 0018              addal %sp@(24),%a0
01b2: 323c 0008              movew #8,%d1
01b6: 1019                   moveb %a1@+,%d0
01b8: b03c 7777              cmpb #119,%d0
01bc: 6702                   beqs 0x1c0
01be: 1080                   moveb %d0,%a0@
01c0: 5288                   addql #1,%a0
01c2: 1019                   moveb %a1@+,%d0
01c4: b03c 7777              cmpb #119,%d0
01c8: 6702                   beqs 0x1cc
01ca: 1080                   moveb %d0,%a0@
01cc: 5288                   addql #1,%a0
01ce: 1019                   moveb %a1@+,%d0
01d0: b03c 7777              cmpb #119,%d0
01d4: 6702                   beqs 0x1d8
01d6: 1080                   moveb %d0,%a0@
01d8: 5288                   addql #1,%a0
01da: 1019                   moveb %a1@+,%d0
01dc: b03c 7777              cmpb #119,%d0
01e0: 6702                   beqs 0x1e4
01e2: 1080                   moveb %d0,%a0@
01e4: 5288                   addql #1,%a0
01e6: 1019                   moveb %a1@+,%d0
01e8: b03c 7777              cmpb #119,%d0
01ec: 6702                   beqs 0x1f0
01ee: 1080                   moveb %d0,%a0@
01f0: 5288                   addql #1,%a0
01f2: 1019                   moveb %a1@+,%d0
01f4: b03c 7777              cmpb #119,%d0
01f8: 6702                   beqs 0x1fc
01fa: 1080                   moveb %d0,%a0@
01fc: 5288                   addql #1,%a0
01fe: 1019                   moveb %a1@+,%d0
0200: b03c 7777              cmpb #119,%d0
0204: 6702                   beqs 0x208
0206: 1080                   moveb %d0,%a0@
0208: 5288                   addql #1,%a0
020a: 1019                   moveb %a1@+,%d0
020c: b03c 7777              cmpb #119,%d0
0210: 6702                   beqs 0x214
0212: 1080                   moveb %d0,%a0@
0214: 5288                   addql #1,%a0
0216: 1019                   moveb %a1@+,%d0
0218: b03c 7777              cmpb #119,%d0
021c: 6702                   beqs 0x220
021e: 1080                   moveb %d0,%a0@
0220: 5288                   addql #1,%a0
0222: 1019                   moveb %a1@+,%d0
0224: b03c 7777              cmpb #119,%d0
0228: 6702                   beqs 0x22c
022a: 1080                   moveb %d0,%a0@
022c: 5288                   addql #1,%a0
022e: 1019                   moveb %a1@+,%d0
0230: b03c 7777              cmpb #119,%d0
0234: 6702                   beqs 0x238
0236: 1080                   moveb %d0,%a0@
0238: 5288                   addql #1,%a0
023a: 1019                   moveb %a1@+,%d0
023c: b03c 7777              cmpb #119,%d0
0240: 6702                   beqs 0x244
0242: 1080                   moveb %d0,%a0@
0244: 5288                   addql #1,%a0
0246: 1019                   moveb %a1@+,%d0
0248: b03c 7777              cmpb #119,%d0
024c: 6702                   beqs 0x250
024e: 1080                   moveb %d0,%a0@
0250: 5288                   addql #1,%a0
0252: 1019                   moveb %a1@+,%d0
0254: b03c 7777              cmpb #119,%d0
0258: 6702                   beqs 0x25c
025a: 1080                   moveb %d0,%a0@
025c: 5288                   addql #1,%a0
025e: 1019                   moveb %a1@+,%d0
0260: b03c 7777              cmpb #119,%d0
0264: 6702                   beqs 0x268
0266: 1080                   moveb %d0,%a0@
0268: 5288                   addql #1,%a0
026a: 1019                   moveb %a1@+,%d0
026c: b03c 7777              cmpb #119,%d0
0270: 6702                   beqs 0x274
0272: 1080                   moveb %d0,%a0@
0274: 5288                   addql #1,%a0
0276: d1fc 0000 00f0         addal #240,%a0
027c: 5341                   subqw #1,%d1
027e: 6600 ff36              bnew 0x1b6
0282: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
0286: dffc 0000 000c         addal #12,%sp
028c: 6000 0548              braw 0x7d6
0290: 0c40 005f              cmpiw #95,%d0
0294: 6600 010a              bnew 0x3a0
0298: 302e 0012              movew %fp@(18),%d0
029c: e548                   lslw #2,%d0
029e: 48c0                   extl %d0
02a0: 2f00                   movel %d0,%sp@-
02a2: 202e 000c              movel %fp@(12),%d0
02a6: 0680 0000 0100         addil #256,%d0
02ac: 2f00                   movel %d0,%sp@-
02ae: 2f2e fffc              movel %fp@(-4),%sp@-
02b2: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
02b6: 206f 0010              moveal %sp@(16),%a0
02ba: 226f 0014              moveal %sp@(20),%a1
02be: d1ef 0018              addal %sp@(24),%a0
02c2: 323c 0010              movew #16,%d1
02c6: 1019                   moveb %a1@+,%d0
02c8: b03c 7777              cmpb #119,%d0
02cc: 6702                   beqs 0x2d0
02ce: 1080                   moveb %d0,%a0@
02d0: 5288                   addql #1,%a0
02d2: 1019                   moveb %a1@+,%d0
02d4: b03c 7777              cmpb #119,%d0
02d8: 6702                   beqs 0x2dc
02da: 1080                   moveb %d0,%a0@
02dc: 5288                   addql #1,%a0
02de: 1019                   moveb %a1@+,%d0
02e0: b03c 7777              cmpb #119,%d0
02e4: 6702                   beqs 0x2e8
02e6: 1080                   moveb %d0,%a0@
02e8: 5288                   addql #1,%a0
02ea: 1019                   moveb %a1@+,%d0
02ec: b03c 7777              cmpb #119,%d0
02f0: 6702                   beqs 0x2f4
02f2: 1080                   moveb %d0,%a0@
02f4: 5288                   addql #1,%a0
02f6: 1019                   moveb %a1@+,%d0
02f8: b03c 7777              cmpb #119,%d0
02fc: 6702                   beqs 0x300
02fe: 1080                   moveb %d0,%a0@
0300: 5288                   addql #1,%a0
0302: 1019                   moveb %a1@+,%d0
0304: b03c 7777              cmpb #119,%d0
0308: 6702                   beqs 0x30c
030a: 1080                   moveb %d0,%a0@
030c: 5288                   addql #1,%a0
030e: 1019                   moveb %a1@+,%d0
0310: b03c 7777              cmpb #119,%d0
0314: 6702                   beqs 0x318
0316: 1080                   moveb %d0,%a0@
0318: 5288                   addql #1,%a0
031a: 1019                   moveb %a1@+,%d0
031c: b03c 7777              cmpb #119,%d0
0320: 6702                   beqs 0x324
0322: 1080                   moveb %d0,%a0@
0324: 5288                   addql #1,%a0
0326: 1019                   moveb %a1@+,%d0
0328: b03c 7777              cmpb #119,%d0
032c: 6702                   beqs 0x330
032e: 1080                   moveb %d0,%a0@
0330: 5288                   addql #1,%a0
0332: 1019                   moveb %a1@+,%d0
0334: b03c 7777              cmpb #119,%d0
0338: 6702                   beqs 0x33c
033a: 1080                   moveb %d0,%a0@
033c: 5288                   addql #1,%a0
033e: 1019                   moveb %a1@+,%d0
0340: b03c 7777              cmpb #119,%d0
0344: 6702                   beqs 0x348
0346: 1080                   moveb %d0,%a0@
0348: 5288                   addql #1,%a0
034a: 1019                   moveb %a1@+,%d0
034c: b03c 7777              cmpb #119,%d0
0350: 6702                   beqs 0x354
0352: 1080                   moveb %d0,%a0@
0354: 5288                   addql #1,%a0
0356: 1019                   moveb %a1@+,%d0
0358: b03c 7777              cmpb #119,%d0
035c: 6702                   beqs 0x360
035e: 1080                   moveb %d0,%a0@
0360: 5288                   addql #1,%a0
0362: 1019                   moveb %a1@+,%d0
0364: b03c 7777              cmpb #119,%d0
0368: 6702                   beqs 0x36c
036a: 1080                   moveb %d0,%a0@
036c: 5288                   addql #1,%a0
036e: 1019                   moveb %a1@+,%d0
0370: b03c 7777              cmpb #119,%d0
0374: 6702                   beqs 0x378
0376: 1080                   moveb %d0,%a0@
0378: 5288                   addql #1,%a0
037a: 1019                   moveb %a1@+,%d0
037c: b03c 7777              cmpb #119,%d0
0380: 6702                   beqs 0x384
0382: 1080                   moveb %d0,%a0@
0384: 5288                   addql #1,%a0
0386: d1fc 0000 00f0         addal #240,%a0
038c: 5341                   subqw #1,%d1
038e: 6600 ff36              bnew 0x2c6
0392: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
0396: dffc 0000 000c         addal #12,%sp
039c: 6000 0438              braw 0x7d6
03a0: 0c40 0000              cmpiw #0,%d0
03a4: 6600 010a              bnew 0x4b0
03a8: 302e 0012              movew %fp@(18),%d0
03ac: e548                   lslw #2,%d0
03ae: 48c0                   extl %d0
03b0: 2f00                   movel %d0,%sp@-
03b2: 202e 000c              movel %fp@(12),%d0
03b6: 0680 0000 0080         addil #128,%d0
03bc: 2f00                   movel %d0,%sp@-
03be: 2f2e fffc              movel %fp@(-4),%sp@-
03c2: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
03c6: 206f 0010              moveal %sp@(16),%a0
03ca: 226f 0014              moveal %sp@(20),%a1
03ce: d1ef 0018              addal %sp@(24),%a0
03d2: 323c 0018              movew #24,%d1
03d6: 1019                   moveb %a1@+,%d0
03d8: b03c 7777              cmpb #119,%d0
03dc: 6702                   beqs 0x3e0
03de: 1080                   moveb %d0,%a0@
03e0: 5288                   addql #1,%a0
03e2: 1019                   moveb %a1@+,%d0
03e4: b03c 7777              cmpb #119,%d0
03e8: 6702                   beqs 0x3ec
03ea: 1080                   moveb %d0,%a0@
03ec: 5288                   addql #1,%a0
03ee: 1019                   moveb %a1@+,%d0
03f0: b03c 7777              cmpb #119,%d0
03f4: 6702                   beqs 0x3f8
03f6: 1080                   moveb %d0,%a0@
03f8: 5288                   addql #1,%a0
03fa: 1019                   moveb %a1@+,%d0
03fc: b03c 7777              cmpb #119,%d0
0400: 6702                   beqs 0x404
0402: 1080                   moveb %d0,%a0@
0404: 5288                   addql #1,%a0
0406: 1019                   moveb %a1@+,%d0
0408: b03c 7777              cmpb #119,%d0
040c: 6702                   beqs 0x410
040e: 1080                   moveb %d0,%a0@
0410: 5288                   addql #1,%a0
0412: 1019                   moveb %a1@+,%d0
0414: b03c 7777              cmpb #119,%d0
0418: 6702                   beqs 0x41c
041a: 1080                   moveb %d0,%a0@
041c: 5288                   addql #1,%a0
041e: 1019                   moveb %a1@+,%d0
0420: b03c 7777              cmpb #119,%d0
0424: 6702                   beqs 0x428
0426: 1080                   moveb %d0,%a0@
0428: 5288                   addql #1,%a0
042a: 1019                   moveb %a1@+,%d0
042c: b03c 7777              cmpb #119,%d0
0430: 6702                   beqs 0x434
0432: 1080                   moveb %d0,%a0@
0434: 5288                   addql #1,%a0
0436: 1019                   moveb %a1@+,%d0
0438: b03c 7777              cmpb #119,%d0
043c: 6702                   beqs 0x440
043e: 1080                   moveb %d0,%a0@
0440: 5288                   addql #1,%a0
0442: 1019                   moveb %a1@+,%d0
0444: b03c 7777              cmpb #119,%d0
0448: 6702                   beqs 0x44c
044a: 1080                   moveb %d0,%a0@
044c: 5288                   addql #1,%a0
044e: 1019                   moveb %a1@+,%d0
0450: b03c 7777              cmpb #119,%d0
0454: 6702                   beqs 0x458
0456: 1080                   moveb %d0,%a0@
0458: 5288                   addql #1,%a0
045a: 1019                   moveb %a1@+,%d0
045c: b03c 7777              cmpb #119,%d0
0460: 6702                   beqs 0x464
0462: 1080                   moveb %d0,%a0@
0464: 5288                   addql #1,%a0
0466: 1019                   moveb %a1@+,%d0
0468: b03c 7777              cmpb #119,%d0
046c: 6702                   beqs 0x470
046e: 1080                   moveb %d0,%a0@
0470: 5288                   addql #1,%a0
0472: 1019                   moveb %a1@+,%d0
0474: b03c 7777              cmpb #119,%d0
0478: 6702                   beqs 0x47c
047a: 1080                   moveb %d0,%a0@
047c: 5288                   addql #1,%a0
047e: 1019                   moveb %a1@+,%d0
0480: b03c 7777              cmpb #119,%d0
0484: 6702                   beqs 0x488
0486: 1080                   moveb %d0,%a0@
0488: 5288                   addql #1,%a0
048a: 1019                   moveb %a1@+,%d0
048c: b03c 7777              cmpb #119,%d0
0490: 6702                   beqs 0x494
0492: 1080                   moveb %d0,%a0@
0494: 5288                   addql #1,%a0
0496: d1fc 0000 00f0         addal #240,%a0
049c: 5341                   subqw #1,%d1
049e: 6600 ff36              bnew 0x3d6
04a2: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
04a6: dffc 0000 000c         addal #12,%sp
04ac: 6000 0328              braw 0x7d6
04b0: 0c40 0028              cmpiw #40,%d0
04b4: 6600 0108              bnew 0x5be
04b8: 302e 0012              movew %fp@(18),%d0
04bc: e548                   lslw #2,%d0
04be: 48c0                   extl %d0
04c0: 0680 0001 3800         addil #79872,%d0
04c6: 2f00                   movel %d0,%sp@-
04c8: 2f2e 000c              movel %fp@(12),%sp@-
04cc: 2f2e fffc              movel %fp@(-4),%sp@-
04d0: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
04d4: 206f 0010              moveal %sp@(16),%a0
04d8: 226f 0014              moveal %sp@(20),%a1
04dc: d1ef 0018              addal %sp@(24),%a0
04e0: 323c 0018              movew #24,%d1
04e4: 1019                   moveb %a1@+,%d0
04e6: b03c 7777              cmpb #119,%d0
04ea: 6702                   beqs 0x4ee
04ec: 1080                   moveb %d0,%a0@
04ee: 5288                   addql #1,%a0
04f0: 1019                   moveb %a1@+,%d0
04f2: b03c 7777              cmpb #119,%d0
04f6: 6702                   beqs 0x4fa
04f8: 1080                   moveb %d0,%a0@
04fa: 5288                   addql #1,%a0
04fc: 1019                   moveb %a1@+,%d0
04fe: b03c 7777              cmpb #119,%d0
0502: 6702                   beqs 0x506
0504: 1080                   moveb %d0,%a0@
0506: 5288                   addql #1,%a0
0508: 1019                   moveb %a1@+,%d0
050a: b03c 7777              cmpb #119,%d0
050e: 6702                   beqs 0x512
0510: 1080                   moveb %d0,%a0@
0512: 5288                   addql #1,%a0
0514: 1019                   moveb %a1@+,%d0
0516: b03c 7777              cmpb #119,%d0
051a: 6702                   beqs 0x51e
051c: 1080                   moveb %d0,%a0@
051e: 5288                   addql #1,%a0
0520: 1019                   moveb %a1@+,%d0
0522: b03c 7777              cmpb #119,%d0
0526: 6702                   beqs 0x52a
0528: 1080                   moveb %d0,%a0@
052a: 5288                   addql #1,%a0
052c: 1019                   moveb %a1@+,%d0
052e: b03c 7777              cmpb #119,%d0
0532: 6702                   beqs 0x536
0534: 1080                   moveb %d0,%a0@
0536: 5288                   addql #1,%a0
0538: 1019                   moveb %a1@+,%d0
053a: b03c 7777              cmpb #119,%d0
053e: 6702                   beqs 0x542
0540: 1080                   moveb %d0,%a0@
0542: 5288                   addql #1,%a0
0544: 1019                   moveb %a1@+,%d0
0546: b03c 7777              cmpb #119,%d0
054a: 6702                   beqs 0x54e
054c: 1080                   moveb %d0,%a0@
054e: 5288                   addql #1,%a0
0550: 1019                   moveb %a1@+,%d0
0552: b03c 7777              cmpb #119,%d0
0556: 6702                   beqs 0x55a
0558: 1080                   moveb %d0,%a0@
055a: 5288                   addql #1,%a0
055c: 1019                   moveb %a1@+,%d0
055e: b03c 7777              cmpb #119,%d0
0562: 6702                   beqs 0x566
0564: 1080                   moveb %d0,%a0@
0566: 5288                   addql #1,%a0
0568: 1019                   moveb %a1@+,%d0
056a: b03c 7777              cmpb #119,%d0
056e: 6702                   beqs 0x572
0570: 1080                   moveb %d0,%a0@
0572: 5288                   addql #1,%a0
0574: 1019                   moveb %a1@+,%d0
0576: b03c 7777              cmpb #119,%d0
057a: 6702                   beqs 0x57e
057c: 1080                   moveb %d0,%a0@
057e: 5288                   addql #1,%a0
0580: 1019                   moveb %a1@+,%d0
0582: b03c 7777              cmpb #119,%d0
0586: 6702                   beqs 0x58a
0588: 1080                   moveb %d0,%a0@
058a: 5288                   addql #1,%a0
058c: 1019                   moveb %a1@+,%d0
058e: b03c 7777              cmpb #119,%d0
0592: 6702                   beqs 0x596
0594: 1080                   moveb %d0,%a0@
0596: 5288                   addql #1,%a0
0598: 1019                   moveb %a1@+,%d0
059a: b03c 7777              cmpb #119,%d0
059e: 6702                   beqs 0x5a2
05a0: 1080                   moveb %d0,%a0@
05a2: 5288                   addql #1,%a0
05a4: d1fc 0000 00f0         addal #240,%a0
05aa: 5341                   subqw #1,%d1
05ac: 6600 ff36              bnew 0x4e4
05b0: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
05b4: dffc 0000 000c         addal #12,%sp
05ba: 6000 021a              braw 0x7d6
05be: 0c40 0029              cmpiw #41,%d0
05c2: 6600 0108              bnew 0x6cc
05c6: 302e 0012              movew %fp@(18),%d0
05ca: e548                   lslw #2,%d0
05cc: 48c0                   extl %d0
05ce: 0680 0001 4000         addil #81920,%d0
05d4: 2f00                   movel %d0,%sp@-
05d6: 2f2e 000c              movel %fp@(12),%sp@-
05da: 2f2e fffc              movel %fp@(-4),%sp@-
05de: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
05e2: 206f 0010              moveal %sp@(16),%a0
05e6: 226f 0014              moveal %sp@(20),%a1
05ea: d1ef 0018              addal %sp@(24),%a0
05ee: 323c 0010              movew #16,%d1
05f2: 1019                   moveb %a1@+,%d0
05f4: b03c 7777              cmpb #119,%d0
05f8: 6702                   beqs 0x5fc
05fa: 1080                   moveb %d0,%a0@
05fc: 5288                   addql #1,%a0
05fe: 1019                   moveb %a1@+,%d0
0600: b03c 7777              cmpb #119,%d0
0604: 6702                   beqs 0x608
0606: 1080                   moveb %d0,%a0@
0608: 5288                   addql #1,%a0
060a: 1019                   moveb %a1@+,%d0
060c: b03c 7777              cmpb #119,%d0
0610: 6702                   beqs 0x614
0612: 1080                   moveb %d0,%a0@
0614: 5288                   addql #1,%a0
0616: 1019                   moveb %a1@+,%d0
0618: b03c 7777              cmpb #119,%d0
061c: 6702                   beqs 0x620
061e: 1080                   moveb %d0,%a0@
0620: 5288                   addql #1,%a0
0622: 1019                   moveb %a1@+,%d0
0624: b03c 7777              cmpb #119,%d0
0628: 6702                   beqs 0x62c
062a: 1080                   moveb %d0,%a0@
062c: 5288                   addql #1,%a0
062e: 1019                   moveb %a1@+,%d0
0630: b03c 7777              cmpb #119,%d0
0634: 6702                   beqs 0x638
0636: 1080                   moveb %d0,%a0@
0638: 5288                   addql #1,%a0
063a: 1019                   moveb %a1@+,%d0
063c: b03c 7777              cmpb #119,%d0
0640: 6702                   beqs 0x644
0642: 1080                   moveb %d0,%a0@
0644: 5288                   addql #1,%a0
0646: 1019                   moveb %a1@+,%d0
0648: b03c 7777              cmpb #119,%d0
064c: 6702                   beqs 0x650
064e: 1080                   moveb %d0,%a0@
0650: 5288                   addql #1,%a0
0652: 1019                   moveb %a1@+,%d0
0654: b03c 7777              cmpb #119,%d0
0658: 6702                   beqs 0x65c
065a: 1080                   moveb %d0,%a0@
065c: 5288                   addql #1,%a0
065e: 1019                   moveb %a1@+,%d0
0660: b03c 7777              cmpb #119,%d0
0664: 6702                   beqs 0x668
0666: 1080                   moveb %d0,%a0@
0668: 5288                   addql #1,%a0
066a: 1019                   moveb %a1@+,%d0
066c: b03c 7777              cmpb #119,%d0
0670: 6702                   beqs 0x674
0672: 1080                   moveb %d0,%a0@
0674: 5288                   addql #1,%a0
0676: 1019                   moveb %a1@+,%d0
0678: b03c 7777              cmpb #119,%d0
067c: 6702                   beqs 0x680
067e: 1080                   moveb %d0,%a0@
0680: 5288                   addql #1,%a0
0682: 1019                   moveb %a1@+,%d0
0684: b03c 7777              cmpb #119,%d0
0688: 6702                   beqs 0x68c
068a: 1080                   moveb %d0,%a0@
068c: 5288                   addql #1,%a0
068e: 1019                   moveb %a1@+,%d0
0690: b03c 7777              cmpb #119,%d0
0694: 6702                   beqs 0x698
0696: 1080                   moveb %d0,%a0@
0698: 5288                   addql #1,%a0
069a: 1019                   moveb %a1@+,%d0
069c: b03c 7777              cmpb #119,%d0
06a0: 6702                   beqs 0x6a4
06a2: 1080                   moveb %d0,%a0@
06a4: 5288                   addql #1,%a0
06a6: 1019                   moveb %a1@+,%d0
06a8: b03c 7777              cmpb #119,%d0
06ac: 6702                   beqs 0x6b0
06ae: 1080                   moveb %d0,%a0@
06b0: 5288                   addql #1,%a0
06b2: d1fc 0000 00f0         addal #240,%a0
06b8: 5341                   subqw #1,%d1
06ba: 6600 ff36              bnew 0x5f2
06be: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
06c2: dffc 0000 000c         addal #12,%sp
06c8: 6000 010c              braw 0x7d6
06cc: 0c40 002a              cmpiw #42,%d0
06d0: 6600 0104              bnew 0x7d6
06d4: 302e 0012              movew %fp@(18),%d0
06d8: e548                   lslw #2,%d0
06da: 48c0                   extl %d0
06dc: 0680 0001 4800         addil #83968,%d0
06e2: 2f00                   movel %d0,%sp@-
06e4: 2f2e 000c              movel %fp@(12),%sp@-
06e8: 2f2e fffc              movel %fp@(-4),%sp@-
06ec: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
06f0: 206f 0010              moveal %sp@(16),%a0
06f4: 226f 0014              moveal %sp@(20),%a1
06f8: d1ef 0018              addal %sp@(24),%a0
06fc: 323c 0008              movew #8,%d1
0700: 1019                   moveb %a1@+,%d0
0702: b03c 7777              cmpb #119,%d0
0706: 6702                   beqs 0x70a
0708: 1080                   moveb %d0,%a0@
070a: 5288                   addql #1,%a0
070c: 1019                   moveb %a1@+,%d0
070e: b03c 7777              cmpb #119,%d0
0712: 6702                   beqs 0x716
0714: 1080                   moveb %d0,%a0@
0716: 5288                   addql #1,%a0
0718: 1019                   moveb %a1@+,%d0
071a: b03c 7777              cmpb #119,%d0
071e: 6702                   beqs 0x722
0720: 1080                   moveb %d0,%a0@
0722: 5288                   addql #1,%a0
0724: 1019                   moveb %a1@+,%d0
0726: b03c 7777              cmpb #119,%d0
072a: 6702                   beqs 0x72e
072c: 1080                   moveb %d0,%a0@
072e: 5288                   addql #1,%a0
0730: 1019                   moveb %a1@+,%d0
0732: b03c 7777              cmpb #119,%d0
0736: 6702                   beqs 0x73a
0738: 1080                   moveb %d0,%a0@
073a: 5288                   addql #1,%a0
073c: 1019                   moveb %a1@+,%d0
073e: b03c 7777              cmpb #119,%d0
0742: 6702                   beqs 0x746
0744: 1080                   moveb %d0,%a0@
0746: 5288                   addql #1,%a0
0748: 1019                   moveb %a1@+,%d0
074a: b03c 7777              cmpb #119,%d0
074e: 6702                   beqs 0x752
0750: 1080                   moveb %d0,%a0@
0752: 5288                   addql #1,%a0
0754: 1019                   moveb %a1@+,%d0
0756: b03c 7777              cmpb #119,%d0
075a: 6702                   beqs 0x75e
075c: 1080                   moveb %d0,%a0@
075e: 5288                   addql #1,%a0
0760: 1019                   moveb %a1@+,%d0
0762: b03c 7777              cmpb #119,%d0
0766: 6702                   beqs 0x76a
0768: 1080                   moveb %d0,%a0@
076a: 5288                   addql #1,%a0
076c: 1019                   moveb %a1@+,%d0
076e: b03c 7777              cmpb #119,%d0
0772: 6702                   beqs 0x776
0774: 1080                   moveb %d0,%a0@
0776: 5288                   addql #1,%a0
0778: 1019                   moveb %a1@+,%d0
077a: b03c 7777              cmpb #119,%d0
077e: 6702                   beqs 0x782
0780: 1080                   moveb %d0,%a0@
0782: 5288                   addql #1,%a0
0784: 1019                   moveb %a1@+,%d0
0786: b03c 7777              cmpb #119,%d0
078a: 6702                   beqs 0x78e
078c: 1080                   moveb %d0,%a0@
078e: 5288                   addql #1,%a0
0790: 1019                   moveb %a1@+,%d0
0792: b03c 7777              cmpb #119,%d0
0796: 6702                   beqs 0x79a
0798: 1080                   moveb %d0,%a0@
079a: 5288                   addql #1,%a0
079c: 1019                   moveb %a1@+,%d0
079e: b03c 7777              cmpb #119,%d0
07a2: 6702                   beqs 0x7a6
07a4: 1080                   moveb %d0,%a0@
07a6: 5288                   addql #1,%a0
07a8: 1019                   moveb %a1@+,%d0
07aa: b03c 7777              cmpb #119,%d0
07ae: 6702                   beqs 0x7b2
07b0: 1080                   moveb %d0,%a0@
07b2: 5288                   addql #1,%a0
07b4: 1019                   moveb %a1@+,%d0
07b6: b03c 7777              cmpb #119,%d0
07ba: 6702                   beqs 0x7be
07bc: 1080                   moveb %d0,%a0@
07be: 5288                   addql #1,%a0
07c0: d1fc 0000 00f0         addal #240,%a0
07c6: 5341                   subqw #1,%d1
07c8: 6600 ff36              bnew 0x700
07cc: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
07d0: dffc 0000 000c         addal #12,%sp
07d6: 6000 1cf6              braw 0x24ce
07da: 0c40 005d              cmpiw #93,%d0
07de: 6600 03aa              bnew 0xb8a
07e2: 302e 0010              movew %fp@(16),%d0
07e6: 0c40 0001              cmpiw #1,%d0
07ea: 6d00 008c              bltw 0x878
07ee: 0c40 0027              cmpiw #39,%d0
07f2: 6e00 0084              bgtw 0x878
07f6: 302e 0010              movew %fp@(16),%d0
07fa: 5340                   subqw #1,%d0
07fc: 48c0                   extl %d0
07fe: 720b                   moveq #11,%d1
0800: e3a8                   lsll %d1,%d0
0802: 2f00                   movel %d0,%sp@-
0804: 202e 000c              movel %fp@(12),%d0
0808: 0680 0000 000c         addil #12,%d0
080e: 2f00                   movel %d0,%sp@-
0810: 2f2e fffc              movel %fp@(-4),%sp@-
0814: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
0818: 206f 0010              moveal %sp@(16),%a0
081c: 226f 0014              moveal %sp@(20),%a1
0820: d1ef 0018              addal %sp@(24),%a0
0824: 323c 0020              movew #32,%d1
0828: 1019                   moveb %a1@+,%d0
082a: b03c 7777              cmpb #119,%d0
082e: 6702                   beqs 0x832
0830: 1080                   moveb %d0,%a0@
0832: 5288                   addql #1,%a0
0834: 1019                   moveb %a1@+,%d0
0836: b03c 7777              cmpb #119,%d0
083a: 6702                   beqs 0x83e
083c: 1080                   moveb %d0,%a0@
083e: 5288                   addql #1,%a0
0840: 1019                   moveb %a1@+,%d0
0842: b03c 7777              cmpb #119,%d0
0846: 6702                   beqs 0x84a
0848: 1080                   moveb %d0,%a0@
084a: 5288                   addql #1,%a0
084c: 1019                   moveb %a1@+,%d0
084e: b03c 7777              cmpb #119,%d0
0852: 6702                   beqs 0x856
0854: 1080                   moveb %d0,%a0@
0856: 5288                   addql #1,%a0
0858: d3fc 0000 000c         addal #12,%a1
085e: d1fc 0000 00fc         addal #252,%a0
0864: 5341                   subqw #1,%d1
0866: 6600 ffc0              bnew 0x828
086a: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
086e: dffc 0000 000c         addal #12,%sp
0874: 6000 0310              braw 0xb86
0878: 0c40 005e              cmpiw #94,%d0
087c: 6600 007e              bnew 0x8fc
0880: 42a7                   clrl %sp@-
0882: 202e 000c              movel %fp@(12),%d0
0886: 0680 0000 0180         addil #384,%d0
088c: 0680 0000 000c         addil #12,%d0
0892: 2f00                   movel %d0,%sp@-
0894: 2f2e fffc              movel %fp@(-4),%sp@-
0898: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
089c: 206f 0010              moveal %sp@(16),%a0
08a0: 226f 0014              moveal %sp@(20),%a1
08a4: d1ef 0018              addal %sp@(24),%a0
08a8: 323c 0008              movew #8,%d1
08ac: 1019                   moveb %a1@+,%d0
08ae: b03c 7777              cmpb #119,%d0
08b2: 6702                   beqs 0x8b6
08b4: 1080                   moveb %d0,%a0@
08b6: 5288                   addql #1,%a0
08b8: 1019                   moveb %a1@+,%d0
08ba: b03c 7777              cmpb #119,%d0
08be: 6702                   beqs 0x8c2
08c0: 1080                   moveb %d0,%a0@
08c2: 5288                   addql #1,%a0
08c4: 1019                   moveb %a1@+,%d0
08c6: b03c 7777              cmpb #119,%d0
08ca: 6702                   beqs 0x8ce
08cc: 1080                   moveb %d0,%a0@
08ce: 5288                   addql #1,%a0
08d0: 1019                   moveb %a1@+,%d0
08d2: b03c 7777              cmpb #119,%d0
08d6: 6702                   beqs 0x8da
08d8: 1080                   moveb %d0,%a0@
08da: 5288                   addql #1,%a0
08dc: d3fc 0000 000c         addal #12,%a1
08e2: d1fc 0000 00fc         addal #252,%a0
08e8: 5341                   subqw #1,%d1
08ea: 6600 ffc0              bnew 0x8ac
08ee: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
08f2: dffc 0000 000c         addal #12,%sp
08f8: 6000 028c              braw 0xb86
08fc: 0c40 005f              cmpiw #95,%d0
0900: 6600 007e              bnew 0x980
0904: 42a7                   clrl %sp@-
0906: 202e 000c              movel %fp@(12),%d0
090a: 0680 0000 0100         addil #256,%d0
0910: 0680 0000 000c         addil #12,%d0
0916: 2f00                   movel %d0,%sp@-
0918: 2f2e fffc              movel %fp@(-4),%sp@-
091c: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
0920: 206f 0010              moveal %sp@(16),%a0
0924: 226f 0014              moveal %sp@(20),%a1
0928: d1ef 0018              addal %sp@(24),%a0
092c: 323c 0010              movew #16,%d1
0930: 1019                   moveb %a1@+,%d0
0932: b03c 7777              cmpb #119,%d0
0936: 6702                   beqs 0x93a
0938: 1080                   moveb %d0,%a0@
093a: 5288                   addql #1,%a0
093c: 1019                   moveb %a1@+,%d0
093e: b03c 7777              cmpb #119,%d0
0942: 6702                   beqs 0x946
0944: 1080                   moveb %d0,%a0@
0946: 5288                   addql #1,%a0
0948: 1019                   moveb %a1@+,%d0
094a: b03c 7777              cmpb #119,%d0
094e: 6702                   beqs 0x952
0950: 1080                   moveb %d0,%a0@
0952: 5288                   addql #1,%a0
0954: 1019                   moveb %a1@+,%d0
0956: b03c 7777              cmpb #119,%d0
095a: 6702                   beqs 0x95e
095c: 1080                   moveb %d0,%a0@
095e: 5288                   addql #1,%a0
0960: d3fc 0000 000c         addal #12,%a1
0966: d1fc 0000 00fc         addal #252,%a0
096c: 5341                   subqw #1,%d1
096e: 6600 ffc0              bnew 0x930
0972: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
0976: dffc 0000 000c         addal #12,%sp
097c: 6000 0208              braw 0xb86
0980: 0c40 0000              cmpiw #0,%d0
0984: 6600 007e              bnew 0xa04
0988: 42a7                   clrl %sp@-
098a: 202e 000c              movel %fp@(12),%d0
098e: 0680 0000 0080         addil #128,%d0
0994: 0680 0000 000c         addil #12,%d0
099a: 2f00                   movel %d0,%sp@-
099c: 2f2e fffc              movel %fp@(-4),%sp@-
09a0: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
09a4: 206f 0010              moveal %sp@(16),%a0
09a8: 226f 0014              moveal %sp@(20),%a1
09ac: d1ef 0018              addal %sp@(24),%a0
09b0: 323c 0018              movew #24,%d1
09b4: 1019                   moveb %a1@+,%d0
09b6: b03c 7777              cmpb #119,%d0
09ba: 6702                   beqs 0x9be
09bc: 1080                   moveb %d0,%a0@
09be: 5288                   addql #1,%a0
09c0: 1019                   moveb %a1@+,%d0
09c2: b03c 7777              cmpb #119,%d0
09c6: 6702                   beqs 0x9ca
09c8: 1080                   moveb %d0,%a0@
09ca: 5288                   addql #1,%a0
09cc: 1019                   moveb %a1@+,%d0
09ce: b03c 7777              cmpb #119,%d0
09d2: 6702                   beqs 0x9d6
09d4: 1080                   moveb %d0,%a0@
09d6: 5288                   addql #1,%a0
09d8: 1019                   moveb %a1@+,%d0
09da: b03c 7777              cmpb #119,%d0
09de: 6702                   beqs 0x9e2
09e0: 1080                   moveb %d0,%a0@
09e2: 5288                   addql #1,%a0
09e4: d3fc 0000 000c         addal #12,%a1
09ea: d1fc 0000 00fc         addal #252,%a0
09f0: 5341                   subqw #1,%d1
09f2: 6600 ffc0              bnew 0x9b4
09f6: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
09fa: dffc 0000 000c         addal #12,%sp
0a00: 6000 0184              braw 0xb86
0a04: 0c40 0028              cmpiw #40,%d0
0a08: 6600 007c              bnew 0xa86
0a0c: 2f3c 0001 3800         movel #79872,%sp@-
0a12: 202e 000c              movel %fp@(12),%d0
0a16: 0680 0000 000c         addil #12,%d0
0a1c: 2f00                   movel %d0,%sp@-
0a1e: 2f2e fffc              movel %fp@(-4),%sp@-
0a22: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
0a26: 206f 0010              moveal %sp@(16),%a0
0a2a: 226f 0014              moveal %sp@(20),%a1
0a2e: d1ef 0018              addal %sp@(24),%a0
0a32: 323c 0018              movew #24,%d1
0a36: 1019                   moveb %a1@+,%d0
0a38: b03c 7777              cmpb #119,%d0
0a3c: 6702                   beqs 0xa40
0a3e: 1080                   moveb %d0,%a0@
0a40: 5288                   addql #1,%a0
0a42: 1019                   moveb %a1@+,%d0
0a44: b03c 7777              cmpb #119,%d0
0a48: 6702                   beqs 0xa4c
0a4a: 1080                   moveb %d0,%a0@
0a4c: 5288                   addql #1,%a0
0a4e: 1019                   moveb %a1@+,%d0
0a50: b03c 7777              cmpb #119,%d0
0a54: 6702                   beqs 0xa58
0a56: 1080                   moveb %d0,%a0@
0a58: 5288                   addql #1,%a0
0a5a: 1019                   moveb %a1@+,%d0
0a5c: b03c 7777              cmpb #119,%d0
0a60: 6702                   beqs 0xa64
0a62: 1080                   moveb %d0,%a0@
0a64: 5288                   addql #1,%a0
0a66: d3fc 0000 000c         addal #12,%a1
0a6c: d1fc 0000 00fc         addal #252,%a0
0a72: 5341                   subqw #1,%d1
0a74: 6600 ffc0              bnew 0xa36
0a78: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
0a7c: dffc 0000 000c         addal #12,%sp
0a82: 6000 0102              braw 0xb86
0a86: 0c40 0029              cmpiw #41,%d0
0a8a: 6600 007c              bnew 0xb08
0a8e: 2f3c 0001 4000         movel #81920,%sp@-
0a94: 202e 000c              movel %fp@(12),%d0
0a98: 0680 0000 000c         addil #12,%d0
0a9e: 2f00                   movel %d0,%sp@-
0aa0: 2f2e fffc              movel %fp@(-4),%sp@-
0aa4: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
0aa8: 206f 0010              moveal %sp@(16),%a0
0aac: 226f 0014              moveal %sp@(20),%a1
0ab0: d1ef 0018              addal %sp@(24),%a0
0ab4: 323c 0010              movew #16,%d1
0ab8: 1019                   moveb %a1@+,%d0
0aba: b03c 7777              cmpb #119,%d0
0abe: 6702                   beqs 0xac2
0ac0: 1080                   moveb %d0,%a0@
0ac2: 5288                   addql #1,%a0
0ac4: 1019                   moveb %a1@+,%d0
0ac6: b03c 7777              cmpb #119,%d0
0aca: 6702                   beqs 0xace
0acc: 1080                   moveb %d0,%a0@
0ace: 5288                   addql #1,%a0
0ad0: 1019                   moveb %a1@+,%d0
0ad2: b03c 7777              cmpb #119,%d0
0ad6: 6702                   beqs 0xada
0ad8: 1080                   moveb %d0,%a0@
0ada: 5288                   addql #1,%a0
0adc: 1019                   moveb %a1@+,%d0
0ade: b03c 7777              cmpb #119,%d0
0ae2: 6702                   beqs 0xae6
0ae4: 1080                   moveb %d0,%a0@
0ae6: 5288                   addql #1,%a0
0ae8: d3fc 0000 000c         addal #12,%a1
0aee: d1fc 0000 00fc         addal #252,%a0
0af4: 5341                   subqw #1,%d1
0af6: 6600 ffc0              bnew 0xab8
0afa: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
0afe: dffc 0000 000c         addal #12,%sp
0b04: 6000 0080              braw 0xb86
0b08: 0c40 002a              cmpiw #42,%d0
0b0c: 6600 0078              bnew 0xb86
0b10: 2f3c 0001 4800         movel #83968,%sp@-
0b16: 202e 000c              movel %fp@(12),%d0
0b1a: 0680 0000 000c         addil #12,%d0
0b20: 2f00                   movel %d0,%sp@-
0b22: 2f2e fffc              movel %fp@(-4),%sp@-
0b26: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
0b2a: 206f 0010              moveal %sp@(16),%a0
0b2e: 226f 0014              moveal %sp@(20),%a1
0b32: d1ef 0018              addal %sp@(24),%a0
0b36: 323c 0008              movew #8,%d1
0b3a: 1019                   moveb %a1@+,%d0
0b3c: b03c 7777              cmpb #119,%d0
0b40: 6702                   beqs 0xb44
0b42: 1080                   moveb %d0,%a0@
0b44: 5288                   addql #1,%a0
0b46: 1019                   moveb %a1@+,%d0
0b48: b03c 7777              cmpb #119,%d0
0b4c: 6702                   beqs 0xb50
0b4e: 1080                   moveb %d0,%a0@
0b50: 5288                   addql #1,%a0
0b52: 1019                   moveb %a1@+,%d0
0b54: b03c 7777              cmpb #119,%d0
0b58: 6702                   beqs 0xb5c
0b5a: 1080                   moveb %d0,%a0@
0b5c: 5288                   addql #1,%a0
0b5e: 1019                   moveb %a1@+,%d0
0b60: b03c 7777              cmpb #119,%d0
0b64: 6702                   beqs 0xb68
0b66: 1080                   moveb %d0,%a0@
0b68: 5288                   addql #1,%a0
0b6a: d3fc 0000 000c         addal #12,%a1
0b70: d1fc 0000 00fc         addal #252,%a0
0b76: 5341                   subqw #1,%d1
0b78: 6600 ffc0              bnew 0xb3a
0b7c: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
0b80: dffc 0000 000c         addal #12,%sp
0b86: 6000 1946              braw 0x24ce
0b8a: 0c40 005e              cmpiw #94,%d0
0b8e: 6600 04c2              bnew 0x1052
0b92: 302e 0010              movew %fp@(16),%d0
0b96: 0c40 0001              cmpiw #1,%d0
0b9a: 6d00 00b4              bltw 0xc50
0b9e: 0c40 0027              cmpiw #39,%d0
0ba2: 6e00 00ac              bgtw 0xc50
0ba6: 302e 0010              movew %fp@(16),%d0
0baa: 5340                   subqw #1,%d0
0bac: 48c0                   extl %d0
0bae: 720b                   moveq #11,%d1
0bb0: e3a8                   lsll %d1,%d0
0bb2: 2f00                   movel %d0,%sp@-
0bb4: 202e 000c              movel %fp@(12),%d0
0bb8: 5080                   addql #8,%d0
0bba: 2f00                   movel %d0,%sp@-
0bbc: 2f2e fffc              movel %fp@(-4),%sp@-
0bc0: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
0bc4: 206f 0010              moveal %sp@(16),%a0
0bc8: 226f 0014              moveal %sp@(20),%a1
0bcc: d1ef 0018              addal %sp@(24),%a0
0bd0: 323c 0020              movew #32,%d1
0bd4: 1019                   moveb %a1@+,%d0
0bd6: b03c 7777              cmpb #119,%d0
0bda: 6702                   beqs 0xbde
0bdc: 1080                   moveb %d0,%a0@
0bde: 5288                   addql #1,%a0
0be0: 1019                   moveb %a1@+,%d0
0be2: b03c 7777              cmpb #119,%d0
0be6: 6702                   beqs 0xbea
0be8: 1080                   moveb %d0,%a0@
0bea: 5288                   addql #1,%a0
0bec: 1019                   moveb %a1@+,%d0
0bee: b03c 7777              cmpb #119,%d0
0bf2: 6702                   beqs 0xbf6
0bf4: 1080                   moveb %d0,%a0@
0bf6: 5288                   addql #1,%a0
0bf8: 1019                   moveb %a1@+,%d0
0bfa: b03c 7777              cmpb #119,%d0
0bfe: 6702                   beqs 0xc02
0c00: 1080                   moveb %d0,%a0@
0c02: 5288                   addql #1,%a0
0c04: 1019                   moveb %a1@+,%d0
0c06: b03c 7777              cmpb #119,%d0
0c0a: 6702                   beqs 0xc0e
0c0c: 1080                   moveb %d0,%a0@
0c0e: 5288                   addql #1,%a0
0c10: 1019                   moveb %a1@+,%d0
0c12: b03c 7777              cmpb #119,%d0
0c16: 6702                   beqs 0xc1a
0c18: 1080                   moveb %d0,%a0@
0c1a: 5288                   addql #1,%a0
0c1c: 1019                   moveb %a1@+,%d0
0c1e: b03c 7777              cmpb #119,%d0
0c22: 6702                   beqs 0xc26
0c24: 1080                   moveb %d0,%a0@
0c26: 5288                   addql #1,%a0
0c28: 1019                   moveb %a1@+,%d0
0c2a: b03c 7777              cmpb #119,%d0
0c2e: 6702                   beqs 0xc32
0c30: 1080                   moveb %d0,%a0@
0c32: 5288                   addql #1,%a0
0c34: 5089                   addql #8,%a1
0c36: d1fc 0000 00f8         addal #248,%a0
0c3c: 5341                   subqw #1,%d1
0c3e: 6600 ff94              bnew 0xbd4
0c42: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
0c46: dffc 0000 000c         addal #12,%sp
0c4c: 6000 0400              braw 0x104e
0c50: 0c40 005e              cmpiw #94,%d0
0c54: 6600 00a6              bnew 0xcfc
0c58: 42a7                   clrl %sp@-
0c5a: 202e 000c              movel %fp@(12),%d0
0c5e: 0680 0000 0180         addil #384,%d0
0c64: 5080                   addql #8,%d0
0c66: 2f00                   movel %d0,%sp@-
0c68: 2f2e fffc              movel %fp@(-4),%sp@-
0c6c: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
0c70: 206f 0010              moveal %sp@(16),%a0
0c74: 226f 0014              moveal %sp@(20),%a1
0c78: d1ef 0018              addal %sp@(24),%a0
0c7c: 323c 0008              movew #8,%d1
0c80: 1019                   moveb %a1@+,%d0
0c82: b03c 7777              cmpb #119,%d0
0c86: 6702                   beqs 0xc8a
0c88: 1080                   moveb %d0,%a0@
0c8a: 5288                   addql #1,%a0
0c8c: 1019                   moveb %a1@+,%d0
0c8e: b03c 7777              cmpb #119,%d0
0c92: 6702                   beqs 0xc96
0c94: 1080                   moveb %d0,%a0@
0c96: 5288                   addql #1,%a0
0c98: 1019                   moveb %a1@+,%d0
0c9a: b03c 7777              cmpb #119,%d0
0c9e: 6702                   beqs 0xca2
0ca0: 1080                   moveb %d0,%a0@
0ca2: 5288                   addql #1,%a0
0ca4: 1019                   moveb %a1@+,%d0
0ca6: b03c 7777              cmpb #119,%d0
0caa: 6702                   beqs 0xcae
0cac: 1080                   moveb %d0,%a0@
0cae: 5288                   addql #1,%a0
0cb0: 1019                   moveb %a1@+,%d0
0cb2: b03c 7777              cmpb #119,%d0
0cb6: 6702                   beqs 0xcba
0cb8: 1080                   moveb %d0,%a0@
0cba: 5288                   addql #1,%a0
0cbc: 1019                   moveb %a1@+,%d0
0cbe: b03c 7777              cmpb #119,%d0
0cc2: 6702                   beqs 0xcc6
0cc4: 1080                   moveb %d0,%a0@
0cc6: 5288                   addql #1,%a0
0cc8: 1019                   moveb %a1@+,%d0
0cca: b03c 7777              cmpb #119,%d0
0cce: 6702                   beqs 0xcd2
0cd0: 1080                   moveb %d0,%a0@
0cd2: 5288                   addql #1,%a0
0cd4: 1019                   moveb %a1@+,%d0
0cd6: b03c 7777              cmpb #119,%d0
0cda: 6702                   beqs 0xcde
0cdc: 1080                   moveb %d0,%a0@
0cde: 5288                   addql #1,%a0
0ce0: 5089                   addql #8,%a1
0ce2: d1fc 0000 00f8         addal #248,%a0
0ce8: 5341                   subqw #1,%d1
0cea: 6600 ff94              bnew 0xc80
0cee: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
0cf2: dffc 0000 000c         addal #12,%sp
0cf8: 6000 0354              braw 0x104e
0cfc: 0c40 005f              cmpiw #95,%d0
0d00: 6600 00a6              bnew 0xda8
0d04: 42a7                   clrl %sp@-
0d06: 202e 000c              movel %fp@(12),%d0
0d0a: 0680 0000 0100         addil #256,%d0
0d10: 5080                   addql #8,%d0
0d12: 2f00                   movel %d0,%sp@-
0d14: 2f2e fffc              movel %fp@(-4),%sp@-
0d18: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
0d1c: 206f 0010              moveal %sp@(16),%a0
0d20: 226f 0014              moveal %sp@(20),%a1
0d24: d1ef 0018              addal %sp@(24),%a0
0d28: 323c 0010              movew #16,%d1
0d2c: 1019                   moveb %a1@+,%d0
0d2e: b03c 7777              cmpb #119,%d0
0d32: 6702                   beqs 0xd36
0d34: 1080                   moveb %d0,%a0@
0d36: 5288                   addql #1,%a0
0d38: 1019                   moveb %a1@+,%d0
0d3a: b03c 7777              cmpb #119,%d0
0d3e: 6702                   beqs 0xd42
0d40: 1080                   moveb %d0,%a0@
0d42: 5288                   addql #1,%a0
0d44: 1019                   moveb %a1@+,%d0
0d46: b03c 7777              cmpb #119,%d0
0d4a: 6702                   beqs 0xd4e
0d4c: 1080                   moveb %d0,%a0@
0d4e: 5288                   addql #1,%a0
0d50: 1019                   moveb %a1@+,%d0
0d52: b03c 7777              cmpb #119,%d0
0d56: 6702                   beqs 0xd5a
0d58: 1080                   moveb %d0,%a0@
0d5a: 5288                   addql #1,%a0
0d5c: 1019                   moveb %a1@+,%d0
0d5e: b03c 7777              cmpb #119,%d0
0d62: 6702                   beqs 0xd66
0d64: 1080                   moveb %d0,%a0@
0d66: 5288                   addql #1,%a0
0d68: 1019                   moveb %a1@+,%d0
0d6a: b03c 7777              cmpb #119,%d0
0d6e: 6702                   beqs 0xd72
0d70: 1080                   moveb %d0,%a0@
0d72: 5288                   addql #1,%a0
0d74: 1019                   moveb %a1@+,%d0
0d76: b03c 7777              cmpb #119,%d0
0d7a: 6702                   beqs 0xd7e
0d7c: 1080                   moveb %d0,%a0@
0d7e: 5288                   addql #1,%a0
0d80: 1019                   moveb %a1@+,%d0
0d82: b03c 7777              cmpb #119,%d0
0d86: 6702                   beqs 0xd8a
0d88: 1080                   moveb %d0,%a0@
0d8a: 5288                   addql #1,%a0
0d8c: 5089                   addql #8,%a1
0d8e: d1fc 0000 00f8         addal #248,%a0
0d94: 5341                   subqw #1,%d1
0d96: 6600 ff94              bnew 0xd2c
0d9a: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
0d9e: dffc 0000 000c         addal #12,%sp
0da4: 6000 02a8              braw 0x104e
0da8: 0c40 0000              cmpiw #0,%d0
0dac: 6600 00a6              bnew 0xe54
0db0: 42a7                   clrl %sp@-
0db2: 202e 000c              movel %fp@(12),%d0
0db6: 0680 0000 0080         addil #128,%d0
0dbc: 5080                   addql #8,%d0
0dbe: 2f00                   movel %d0,%sp@-
0dc0: 2f2e fffc              movel %fp@(-4),%sp@-
0dc4: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
0dc8: 206f 0010              moveal %sp@(16),%a0
0dcc: 226f 0014              moveal %sp@(20),%a1
0dd0: d1ef 0018              addal %sp@(24),%a0
0dd4: 323c 0018              movew #24,%d1
0dd8: 1019                   moveb %a1@+,%d0
0dda: b03c 7777              cmpb #119,%d0
0dde: 6702                   beqs 0xde2
0de0: 1080                   moveb %d0,%a0@
0de2: 5288                   addql #1,%a0
0de4: 1019                   moveb %a1@+,%d0
0de6: b03c 7777              cmpb #119,%d0
0dea: 6702                   beqs 0xdee
0dec: 1080                   moveb %d0,%a0@
0dee: 5288                   addql #1,%a0
0df0: 1019                   moveb %a1@+,%d0
0df2: b03c 7777              cmpb #119,%d0
0df6: 6702                   beqs 0xdfa
0df8: 1080                   moveb %d0,%a0@
0dfa: 5288                   addql #1,%a0
0dfc: 1019                   moveb %a1@+,%d0
0dfe: b03c 7777              cmpb #119,%d0
0e02: 6702                   beqs 0xe06
0e04: 1080                   moveb %d0,%a0@
0e06: 5288                   addql #1,%a0
0e08: 1019                   moveb %a1@+,%d0
0e0a: b03c 7777              cmpb #119,%d0
0e0e: 6702                   beqs 0xe12
0e10: 1080                   moveb %d0,%a0@
0e12: 5288                   addql #1,%a0
0e14: 1019                   moveb %a1@+,%d0
0e16: b03c 7777              cmpb #119,%d0
0e1a: 6702                   beqs 0xe1e
0e1c: 1080                   moveb %d0,%a0@
0e1e: 5288                   addql #1,%a0
0e20: 1019                   moveb %a1@+,%d0
0e22: b03c 7777              cmpb #119,%d0
0e26: 6702                   beqs 0xe2a
0e28: 1080                   moveb %d0,%a0@
0e2a: 5288                   addql #1,%a0
0e2c: 1019                   moveb %a1@+,%d0
0e2e: b03c 7777              cmpb #119,%d0
0e32: 6702                   beqs 0xe36
0e34: 1080                   moveb %d0,%a0@
0e36: 5288                   addql #1,%a0
0e38: 5089                   addql #8,%a1
0e3a: d1fc 0000 00f8         addal #248,%a0
0e40: 5341                   subqw #1,%d1
0e42: 6600 ff94              bnew 0xdd8
0e46: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
0e4a: dffc 0000 000c         addal #12,%sp
0e50: 6000 01fc              braw 0x104e
0e54: 0c40 0028              cmpiw #40,%d0
0e58: 6600 00a4              bnew 0xefe
0e5c: 2f3c 0001 3800         movel #79872,%sp@-
0e62: 202e 000c              movel %fp@(12),%d0
0e66: 5080                   addql #8,%d0
0e68: 2f00                   movel %d0,%sp@-
0e6a: 2f2e fffc              movel %fp@(-4),%sp@-
0e6e: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
0e72: 206f 0010              moveal %sp@(16),%a0
0e76: 226f 0014              moveal %sp@(20),%a1
0e7a: d1ef 0018              addal %sp@(24),%a0
0e7e: 323c 0018              movew #24,%d1
0e82: 1019                   moveb %a1@+,%d0
0e84: b03c 7777              cmpb #119,%d0
0e88: 6702                   beqs 0xe8c
0e8a: 1080                   moveb %d0,%a0@
0e8c: 5288                   addql #1,%a0
0e8e: 1019                   moveb %a1@+,%d0
0e90: b03c 7777              cmpb #119,%d0
0e94: 6702                   beqs 0xe98
0e96: 1080                   moveb %d0,%a0@
0e98: 5288                   addql #1,%a0
0e9a: 1019                   moveb %a1@+,%d0
0e9c: b03c 7777              cmpb #119,%d0
0ea0: 6702                   beqs 0xea4
0ea2: 1080                   moveb %d0,%a0@
0ea4: 5288                   addql #1,%a0
0ea6: 1019                   moveb %a1@+,%d0
0ea8: b03c 7777              cmpb #119,%d0
0eac: 6702                   beqs 0xeb0
0eae: 1080                   moveb %d0,%a0@
0eb0: 5288                   addql #1,%a0
0eb2: 1019                   moveb %a1@+,%d0
0eb4: b03c 7777              cmpb #119,%d0
0eb8: 6702                   beqs 0xebc
0eba: 1080                   moveb %d0,%a0@
0ebc: 5288                   addql #1,%a0
0ebe: 1019                   moveb %a1@+,%d0
0ec0: b03c 7777              cmpb #119,%d0
0ec4: 6702                   beqs 0xec8
0ec6: 1080                   moveb %d0,%a0@
0ec8: 5288                   addql #1,%a0
0eca: 1019                   moveb %a1@+,%d0
0ecc: b03c 7777              cmpb #119,%d0
0ed0: 6702                   beqs 0xed4
0ed2: 1080                   moveb %d0,%a0@
0ed4: 5288                   addql #1,%a0
0ed6: 1019                   moveb %a1@+,%d0
0ed8: b03c 7777              cmpb #119,%d0
0edc: 6702                   beqs 0xee0
0ede: 1080                   moveb %d0,%a0@
0ee0: 5288                   addql #1,%a0
0ee2: 5089                   addql #8,%a1
0ee4: d1fc 0000 00f8         addal #248,%a0
0eea: 5341                   subqw #1,%d1
0eec: 6600 ff94              bnew 0xe82
0ef0: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
0ef4: dffc 0000 000c         addal #12,%sp
0efa: 6000 0152              braw 0x104e
0efe: 0c40 0029              cmpiw #41,%d0
0f02: 6600 00a4              bnew 0xfa8
0f06: 2f3c 0001 4000         movel #81920,%sp@-
0f0c: 202e 000c              movel %fp@(12),%d0
0f10: 5080                   addql #8,%d0
0f12: 2f00                   movel %d0,%sp@-
0f14: 2f2e fffc              movel %fp@(-4),%sp@-
0f18: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
0f1c: 206f 0010              moveal %sp@(16),%a0
0f20: 226f 0014              moveal %sp@(20),%a1
0f24: d1ef 0018              addal %sp@(24),%a0
0f28: 323c 0010              movew #16,%d1
0f2c: 1019                   moveb %a1@+,%d0
0f2e: b03c 7777              cmpb #119,%d0
0f32: 6702                   beqs 0xf36
0f34: 1080                   moveb %d0,%a0@
0f36: 5288                   addql #1,%a0
0f38: 1019                   moveb %a1@+,%d0
0f3a: b03c 7777              cmpb #119,%d0
0f3e: 6702                   beqs 0xf42
0f40: 1080                   moveb %d0,%a0@
0f42: 5288                   addql #1,%a0
0f44: 1019                   moveb %a1@+,%d0
0f46: b03c 7777              cmpb #119,%d0
0f4a: 6702                   beqs 0xf4e
0f4c: 1080                   moveb %d0,%a0@
0f4e: 5288                   addql #1,%a0
0f50: 1019                   moveb %a1@+,%d0
0f52: b03c 7777              cmpb #119,%d0
0f56: 6702                   beqs 0xf5a
0f58: 1080                   moveb %d0,%a0@
0f5a: 5288                   addql #1,%a0
0f5c: 1019                   moveb %a1@+,%d0
0f5e: b03c 7777              cmpb #119,%d0
0f62: 6702                   beqs 0xf66
0f64: 1080                   moveb %d0,%a0@
0f66: 5288                   addql #1,%a0
0f68: 1019                   moveb %a1@+,%d0
0f6a: b03c 7777              cmpb #119,%d0
0f6e: 6702                   beqs 0xf72
0f70: 1080                   moveb %d0,%a0@
0f72: 5288                   addql #1,%a0
0f74: 1019                   moveb %a1@+,%d0
0f76: b03c 7777              cmpb #119,%d0
0f7a: 6702                   beqs 0xf7e
0f7c: 1080                   moveb %d0,%a0@
0f7e: 5288                   addql #1,%a0
0f80: 1019                   moveb %a1@+,%d0
0f82: b03c 7777              cmpb #119,%d0
0f86: 6702                   beqs 0xf8a
0f88: 1080                   moveb %d0,%a0@
0f8a: 5288                   addql #1,%a0
0f8c: 5089                   addql #8,%a1
0f8e: d1fc 0000 00f8         addal #248,%a0
0f94: 5341                   subqw #1,%d1
0f96: 6600 ff94              bnew 0xf2c
0f9a: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
0f9e: dffc 0000 000c         addal #12,%sp
0fa4: 6000 00a8              braw 0x104e
0fa8: 0c40 002a              cmpiw #42,%d0
0fac: 6600 00a0              bnew 0x104e
0fb0: 2f3c 0001 4800         movel #83968,%sp@-
0fb6: 202e 000c              movel %fp@(12),%d0
0fba: 5080                   addql #8,%d0
0fbc: 2f00                   movel %d0,%sp@-
0fbe: 2f2e fffc              movel %fp@(-4),%sp@-
0fc2: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
0fc6: 206f 0010              moveal %sp@(16),%a0
0fca: 226f 0014              moveal %sp@(20),%a1
0fce: d1ef 0018              addal %sp@(24),%a0
0fd2: 323c 0008              movew #8,%d1
0fd6: 1019                   moveb %a1@+,%d0
0fd8: b03c 7777              cmpb #119,%d0
0fdc: 6702                   beqs 0xfe0
0fde: 1080                   moveb %d0,%a0@
0fe0: 5288                   addql #1,%a0
0fe2: 1019                   moveb %a1@+,%d0
0fe4: b03c 7777              cmpb #119,%d0
0fe8: 6702                   beqs 0xfec
0fea: 1080                   moveb %d0,%a0@
0fec: 5288                   addql #1,%a0
0fee: 1019                   moveb %a1@+,%d0
0ff0: b03c 7777              cmpb #119,%d0
0ff4: 6702                   beqs 0xff8
0ff6: 1080                   moveb %d0,%a0@
0ff8: 5288                   addql #1,%a0
0ffa: 1019                   moveb %a1@+,%d0
0ffc: b03c 7777              cmpb #119,%d0
1000: 6702                   beqs 0x1004
1002: 1080                   moveb %d0,%a0@
1004: 5288                   addql #1,%a0
1006: 1019                   moveb %a1@+,%d0
1008: b03c 7777              cmpb #119,%d0
100c: 6702                   beqs 0x1010
100e: 1080                   moveb %d0,%a0@
1010: 5288                   addql #1,%a0
1012: 1019                   moveb %a1@+,%d0
1014: b03c 7777              cmpb #119,%d0
1018: 6702                   beqs 0x101c
101a: 1080                   moveb %d0,%a0@
101c: 5288                   addql #1,%a0
101e: 1019                   moveb %a1@+,%d0
1020: b03c 7777              cmpb #119,%d0
1024: 6702                   beqs 0x1028
1026: 1080                   moveb %d0,%a0@
1028: 5288                   addql #1,%a0
102a: 1019                   moveb %a1@+,%d0
102c: b03c 7777              cmpb #119,%d0
1030: 6702                   beqs 0x1034
1032: 1080                   moveb %d0,%a0@
1034: 5288                   addql #1,%a0
1036: 5089                   addql #8,%a1
1038: d1fc 0000 00f8         addal #248,%a0
103e: 5341                   subqw #1,%d1
1040: 6600 ff94              bnew 0xfd6
1044: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
1048: dffc 0000 000c         addal #12,%sp
104e: 6000 147e              braw 0x24ce
1052: 0c40 005f              cmpiw #95,%d0
1056: 6600 0612              bnew 0x166a
105a: 302e 0010              movew %fp@(16),%d0
105e: 0c40 0001              cmpiw #1,%d0
1062: 6d00 00e4              bltw 0x1148
1066: 0c40 0027              cmpiw #39,%d0
106a: 6e00 00dc              bgtw 0x1148
106e: 302e 0010              movew %fp@(16),%d0
1072: 5340                   subqw #1,%d0
1074: 48c0                   extl %d0
1076: 720b                   moveq #11,%d1
1078: e3a8                   lsll %d1,%d0
107a: 2f00                   movel %d0,%sp@-
107c: 202e 000c              movel %fp@(12),%d0
1080: 5880                   addql #4,%d0
1082: 2f00                   movel %d0,%sp@-
1084: 2f2e fffc              movel %fp@(-4),%sp@-
1088: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
108c: 206f 0010              moveal %sp@(16),%a0
1090: 226f 0014              moveal %sp@(20),%a1
1094: d1ef 0018              addal %sp@(24),%a0
1098: 323c 0020              movew #32,%d1
109c: 1019                   moveb %a1@+,%d0
109e: b03c 7777              cmpb #119,%d0
10a2: 6702                   beqs 0x10a6
10a4: 1080                   moveb %d0,%a0@
10a6: 5288                   addql #1,%a0
10a8: 1019                   moveb %a1@+,%d0
10aa: b03c 7777              cmpb #119,%d0
10ae: 6702                   beqs 0x10b2
10b0: 1080                   moveb %d0,%a0@
10b2: 5288                   addql #1,%a0
10b4: 1019                   moveb %a1@+,%d0
10b6: b03c 7777              cmpb #119,%d0
10ba: 6702                   beqs 0x10be
10bc: 1080                   moveb %d0,%a0@
10be: 5288                   addql #1,%a0
10c0: 1019                   moveb %a1@+,%d0
10c2: b03c 7777              cmpb #119,%d0
10c6: 6702                   beqs 0x10ca
10c8: 1080                   moveb %d0,%a0@
10ca: 5288                   addql #1,%a0
10cc: 1019                   moveb %a1@+,%d0
10ce: b03c 7777              cmpb #119,%d0
10d2: 6702                   beqs 0x10d6
10d4: 1080                   moveb %d0,%a0@
10d6: 5288                   addql #1,%a0
10d8: 1019                   moveb %a1@+,%d0
10da: b03c 7777              cmpb #119,%d0
10de: 6702                   beqs 0x10e2
10e0: 1080                   moveb %d0,%a0@
10e2: 5288                   addql #1,%a0
10e4: 1019                   moveb %a1@+,%d0
10e6: b03c 7777              cmpb #119,%d0
10ea: 6702                   beqs 0x10ee
10ec: 1080                   moveb %d0,%a0@
10ee: 5288                   addql #1,%a0
10f0: 1019                   moveb %a1@+,%d0
10f2: b03c 7777              cmpb #119,%d0
10f6: 6702                   beqs 0x10fa
10f8: 1080                   moveb %d0,%a0@
10fa: 5288                   addql #1,%a0
10fc: 1019                   moveb %a1@+,%d0
10fe: b03c 7777              cmpb #119,%d0
1102: 6702                   beqs 0x1106
1104: 1080                   moveb %d0,%a0@
1106: 5288                   addql #1,%a0
1108: 1019                   moveb %a1@+,%d0
110a: b03c 7777              cmpb #119,%d0
110e: 6702                   beqs 0x1112
1110: 1080                   moveb %d0,%a0@
1112: 5288                   addql #1,%a0
1114: 1019                   moveb %a1@+,%d0
1116: b03c 7777              cmpb #119,%d0
111a: 6702                   beqs 0x111e
111c: 1080                   moveb %d0,%a0@
111e: 5288                   addql #1,%a0
1120: 1019                   moveb %a1@+,%d0
1122: b03c 7777              cmpb #119,%d0
1126: 6702                   beqs 0x112a
1128: 1080                   moveb %d0,%a0@
112a: 5288                   addql #1,%a0
112c: 5889                   addql #4,%a1
112e: d1fc 0000 00f4         addal #244,%a0
1134: 5341                   subqw #1,%d1
1136: 6600 ff64              bnew 0x109c
113a: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
113e: dffc 0000 000c         addal #12,%sp
1144: 6000 0520              braw 0x1666
1148: 0c40 005e              cmpiw #94,%d0
114c: 6600 00d6              bnew 0x1224
1150: 42a7                   clrl %sp@-
1152: 202e 000c              movel %fp@(12),%d0
1156: 0680 0000 0180         addil #384,%d0
115c: 5880                   addql #4,%d0
115e: 2f00                   movel %d0,%sp@-
1160: 2f2e fffc              movel %fp@(-4),%sp@-
1164: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
1168: 206f 0010              moveal %sp@(16),%a0
116c: 226f 0014              moveal %sp@(20),%a1
1170: d1ef 0018              addal %sp@(24),%a0
1174: 323c 0008              movew #8,%d1
1178: 1019                   moveb %a1@+,%d0
117a: b03c 7777              cmpb #119,%d0
117e: 6702                   beqs 0x1182
1180: 1080                   moveb %d0,%a0@
1182: 5288                   addql #1,%a0
1184: 1019                   moveb %a1@+,%d0
1186: b03c 7777              cmpb #119,%d0
118a: 6702                   beqs 0x118e
118c: 1080                   moveb %d0,%a0@
118e: 5288                   addql #1,%a0
1190: 1019                   moveb %a1@+,%d0
1192: b03c 7777              cmpb #119,%d0
1196: 6702                   beqs 0x119a
1198: 1080                   moveb %d0,%a0@
119a: 5288                   addql #1,%a0
119c: 1019                   moveb %a1@+,%d0
119e: b03c 7777              cmpb #119,%d0
11a2: 6702                   beqs 0x11a6
11a4: 1080                   moveb %d0,%a0@
11a6: 5288                   addql #1,%a0
11a8: 1019                   moveb %a1@+,%d0
11aa: b03c 7777              cmpb #119,%d0
11ae: 6702                   beqs 0x11b2
11b0: 1080                   moveb %d0,%a0@
11b2: 5288                   addql #1,%a0
11b4: 1019                   moveb %a1@+,%d0
11b6: b03c 7777              cmpb #119,%d0
11ba: 6702                   beqs 0x11be
11bc: 1080                   moveb %d0,%a0@
11be: 5288                   addql #1,%a0
11c0: 1019                   moveb %a1@+,%d0
11c2: b03c 7777              cmpb #119,%d0
11c6: 6702                   beqs 0x11ca
11c8: 1080                   moveb %d0,%a0@
11ca: 5288                   addql #1,%a0
11cc: 1019                   moveb %a1@+,%d0
11ce: b03c 7777              cmpb #119,%d0
11d2: 6702                   beqs 0x11d6
11d4: 1080                   moveb %d0,%a0@
11d6: 5288                   addql #1,%a0
11d8: 1019                   moveb %a1@+,%d0
11da: b03c 7777              cmpb #119,%d0
11de: 6702                   beqs 0x11e2
11e0: 1080                   moveb %d0,%a0@
11e2: 5288                   addql #1,%a0
11e4: 1019                   moveb %a1@+,%d0
11e6: b03c 7777              cmpb #119,%d0
11ea: 6702                   beqs 0x11ee
11ec: 1080                   moveb %d0,%a0@
11ee: 5288                   addql #1,%a0
11f0: 1019                   moveb %a1@+,%d0
11f2: b03c 7777              cmpb #119,%d0
11f6: 6702                   beqs 0x11fa
11f8: 1080                   moveb %d0,%a0@
11fa: 5288                   addql #1,%a0
11fc: 1019                   moveb %a1@+,%d0
11fe: b03c 7777              cmpb #119,%d0
1202: 6702                   beqs 0x1206
1204: 1080                   moveb %d0,%a0@
1206: 5288                   addql #1,%a0
1208: 5889                   addql #4,%a1
120a: d1fc 0000 00f4         addal #244,%a0
1210: 5341                   subqw #1,%d1
1212: 6600 ff64              bnew 0x1178
1216: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
121a: dffc 0000 000c         addal #12,%sp
1220: 6000 0444              braw 0x1666
1224: 0c40 005f              cmpiw #95,%d0
1228: 6600 00d6              bnew 0x1300
122c: 42a7                   clrl %sp@-
122e: 202e 000c              movel %fp@(12),%d0
1232: 0680 0000 0100         addil #256,%d0
1238: 5880                   addql #4,%d0
123a: 2f00                   movel %d0,%sp@-
123c: 2f2e fffc              movel %fp@(-4),%sp@-
1240: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
1244: 206f 0010              moveal %sp@(16),%a0
1248: 226f 0014              moveal %sp@(20),%a1
124c: d1ef 0018              addal %sp@(24),%a0
1250: 323c 0010              movew #16,%d1
1254: 1019                   moveb %a1@+,%d0
1256: b03c 7777              cmpb #119,%d0
125a: 6702                   beqs 0x125e
125c: 1080                   moveb %d0,%a0@
125e: 5288                   addql #1,%a0
1260: 1019                   moveb %a1@+,%d0
1262: b03c 7777              cmpb #119,%d0
1266: 6702                   beqs 0x126a
1268: 1080                   moveb %d0,%a0@
126a: 5288                   addql #1,%a0
126c: 1019                   moveb %a1@+,%d0
126e: b03c 7777              cmpb #119,%d0
1272: 6702                   beqs 0x1276
1274: 1080                   moveb %d0,%a0@
1276: 5288                   addql #1,%a0
1278: 1019                   moveb %a1@+,%d0
127a: b03c 7777              cmpb #119,%d0
127e: 6702                   beqs 0x1282
1280: 1080                   moveb %d0,%a0@
1282: 5288                   addql #1,%a0
1284: 1019                   moveb %a1@+,%d0
1286: b03c 7777              cmpb #119,%d0
128a: 6702                   beqs 0x128e
128c: 1080                   moveb %d0,%a0@
128e: 5288                   addql #1,%a0
1290: 1019                   moveb %a1@+,%d0
1292: b03c 7777              cmpb #119,%d0
1296: 6702                   beqs 0x129a
1298: 1080                   moveb %d0,%a0@
129a: 5288                   addql #1,%a0
129c: 1019                   moveb %a1@+,%d0
129e: b03c 7777              cmpb #119,%d0
12a2: 6702                   beqs 0x12a6
12a4: 1080                   moveb %d0,%a0@
12a6: 5288                   addql #1,%a0
12a8: 1019                   moveb %a1@+,%d0
12aa: b03c 7777              cmpb #119,%d0
12ae: 6702                   beqs 0x12b2
12b0: 1080                   moveb %d0,%a0@
12b2: 5288                   addql #1,%a0
12b4: 1019                   moveb %a1@+,%d0
12b6: b03c 7777              cmpb #119,%d0
12ba: 6702                   beqs 0x12be
12bc: 1080                   moveb %d0,%a0@
12be: 5288                   addql #1,%a0
12c0: 1019                   moveb %a1@+,%d0
12c2: b03c 7777              cmpb #119,%d0
12c6: 6702                   beqs 0x12ca
12c8: 1080                   moveb %d0,%a0@
12ca: 5288                   addql #1,%a0
12cc: 1019                   moveb %a1@+,%d0
12ce: b03c 7777              cmpb #119,%d0
12d2: 6702                   beqs 0x12d6
12d4: 1080                   moveb %d0,%a0@
12d6: 5288                   addql #1,%a0
12d8: 1019                   moveb %a1@+,%d0
12da: b03c 7777              cmpb #119,%d0
12de: 6702                   beqs 0x12e2
12e0: 1080                   moveb %d0,%a0@
12e2: 5288                   addql #1,%a0
12e4: 5889                   addql #4,%a1
12e6: d1fc 0000 00f4         addal #244,%a0
12ec: 5341                   subqw #1,%d1
12ee: 6600 ff64              bnew 0x1254
12f2: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
12f6: dffc 0000 000c         addal #12,%sp
12fc: 6000 0368              braw 0x1666
1300: 0c40 0000              cmpiw #0,%d0
1304: 6600 00d6              bnew 0x13dc
1308: 42a7                   clrl %sp@-
130a: 202e 000c              movel %fp@(12),%d0
130e: 0680 0000 0080         addil #128,%d0
1314: 5880                   addql #4,%d0
1316: 2f00                   movel %d0,%sp@-
1318: 2f2e fffc              movel %fp@(-4),%sp@-
131c: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
1320: 206f 0010              moveal %sp@(16),%a0
1324: 226f 0014              moveal %sp@(20),%a1
1328: d1ef 0018              addal %sp@(24),%a0
132c: 323c 0018              movew #24,%d1
1330: 1019                   moveb %a1@+,%d0
1332: b03c 7777              cmpb #119,%d0
1336: 6702                   beqs 0x133a
1338: 1080                   moveb %d0,%a0@
133a: 5288                   addql #1,%a0
133c: 1019                   moveb %a1@+,%d0
133e: b03c 7777              cmpb #119,%d0
1342: 6702                   beqs 0x1346
1344: 1080                   moveb %d0,%a0@
1346: 5288                   addql #1,%a0
1348: 1019                   moveb %a1@+,%d0
134a: b03c 7777              cmpb #119,%d0
134e: 6702                   beqs 0x1352
1350: 1080                   moveb %d0,%a0@
1352: 5288                   addql #1,%a0
1354: 1019                   moveb %a1@+,%d0
1356: b03c 7777              cmpb #119,%d0
135a: 6702                   beqs 0x135e
135c: 1080                   moveb %d0,%a0@
135e: 5288                   addql #1,%a0
1360: 1019                   moveb %a1@+,%d0
1362: b03c 7777              cmpb #119,%d0
1366: 6702                   beqs 0x136a
1368: 1080                   moveb %d0,%a0@
136a: 5288                   addql #1,%a0
136c: 1019                   moveb %a1@+,%d0
136e: b03c 7777              cmpb #119,%d0
1372: 6702                   beqs 0x1376
1374: 1080                   moveb %d0,%a0@
1376: 5288                   addql #1,%a0
1378: 1019                   moveb %a1@+,%d0
137a: b03c 7777              cmpb #119,%d0
137e: 6702                   beqs 0x1382
1380: 1080                   moveb %d0,%a0@
1382: 5288                   addql #1,%a0
1384: 1019                   moveb %a1@+,%d0
1386: b03c 7777              cmpb #119,%d0
138a: 6702                   beqs 0x138e
138c: 1080                   moveb %d0,%a0@
138e: 5288                   addql #1,%a0
1390: 1019                   moveb %a1@+,%d0
1392: b03c 7777              cmpb #119,%d0
1396: 6702                   beqs 0x139a
1398: 1080                   moveb %d0,%a0@
139a: 5288                   addql #1,%a0
139c: 1019                   moveb %a1@+,%d0
139e: b03c 7777              cmpb #119,%d0
13a2: 6702                   beqs 0x13a6
13a4: 1080                   moveb %d0,%a0@
13a6: 5288                   addql #1,%a0
13a8: 1019                   moveb %a1@+,%d0
13aa: b03c 7777              cmpb #119,%d0
13ae: 6702                   beqs 0x13b2
13b0: 1080                   moveb %d0,%a0@
13b2: 5288                   addql #1,%a0
13b4: 1019                   moveb %a1@+,%d0
13b6: b03c 7777              cmpb #119,%d0
13ba: 6702                   beqs 0x13be
13bc: 1080                   moveb %d0,%a0@
13be: 5288                   addql #1,%a0
13c0: 5889                   addql #4,%a1
13c2: d1fc 0000 00f4         addal #244,%a0
13c8: 5341                   subqw #1,%d1
13ca: 6600 ff64              bnew 0x1330
13ce: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
13d2: dffc 0000 000c         addal #12,%sp
13d8: 6000 028c              braw 0x1666
13dc: 0c40 0028              cmpiw #40,%d0
13e0: 6600 00d4              bnew 0x14b6
13e4: 2f3c 0001 3800         movel #79872,%sp@-
13ea: 202e 000c              movel %fp@(12),%d0
13ee: 5880                   addql #4,%d0
13f0: 2f00                   movel %d0,%sp@-
13f2: 2f2e fffc              movel %fp@(-4),%sp@-
13f6: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
13fa: 206f 0010              moveal %sp@(16),%a0
13fe: 226f 0014              moveal %sp@(20),%a1
1402: d1ef 0018              addal %sp@(24),%a0
1406: 323c 0018              movew #24,%d1
140a: 1019                   moveb %a1@+,%d0
140c: b03c 7777              cmpb #119,%d0
1410: 6702                   beqs 0x1414
1412: 1080                   moveb %d0,%a0@
1414: 5288                   addql #1,%a0
1416: 1019                   moveb %a1@+,%d0
1418: b03c 7777              cmpb #119,%d0
141c: 6702                   beqs 0x1420
141e: 1080                   moveb %d0,%a0@
1420: 5288                   addql #1,%a0
1422: 1019                   moveb %a1@+,%d0
1424: b03c 7777              cmpb #119,%d0
1428: 6702                   beqs 0x142c
142a: 1080                   moveb %d0,%a0@
142c: 5288                   addql #1,%a0
142e: 1019                   moveb %a1@+,%d0
1430: b03c 7777              cmpb #119,%d0
1434: 6702                   beqs 0x1438
1436: 1080                   moveb %d0,%a0@
1438: 5288                   addql #1,%a0
143a: 1019                   moveb %a1@+,%d0
143c: b03c 7777              cmpb #119,%d0
1440: 6702                   beqs 0x1444
1442: 1080                   moveb %d0,%a0@
1444: 5288                   addql #1,%a0
1446: 1019                   moveb %a1@+,%d0
1448: b03c 7777              cmpb #119,%d0
144c: 6702                   beqs 0x1450
144e: 1080                   moveb %d0,%a0@
1450: 5288                   addql #1,%a0
1452: 1019                   moveb %a1@+,%d0
1454: b03c 7777              cmpb #119,%d0
1458: 6702                   beqs 0x145c
145a: 1080                   moveb %d0,%a0@
145c: 5288                   addql #1,%a0
145e: 1019                   moveb %a1@+,%d0
1460: b03c 7777              cmpb #119,%d0
1464: 6702                   beqs 0x1468
1466: 1080                   moveb %d0,%a0@
1468: 5288                   addql #1,%a0
146a: 1019                   moveb %a1@+,%d0
146c: b03c 7777              cmpb #119,%d0
1470: 6702                   beqs 0x1474
1472: 1080                   moveb %d0,%a0@
1474: 5288                   addql #1,%a0
1476: 1019                   moveb %a1@+,%d0
1478: b03c 7777              cmpb #119,%d0
147c: 6702                   beqs 0x1480
147e: 1080                   moveb %d0,%a0@
1480: 5288                   addql #1,%a0
1482: 1019                   moveb %a1@+,%d0
1484: b03c 7777              cmpb #119,%d0
1488: 6702                   beqs 0x148c
148a: 1080                   moveb %d0,%a0@
148c: 5288                   addql #1,%a0
148e: 1019                   moveb %a1@+,%d0
1490: b03c 7777              cmpb #119,%d0
1494: 6702                   beqs 0x1498
1496: 1080                   moveb %d0,%a0@
1498: 5288                   addql #1,%a0
149a: 5889                   addql #4,%a1
149c: d1fc 0000 00f4         addal #244,%a0
14a2: 5341                   subqw #1,%d1
14a4: 6600 ff64              bnew 0x140a
14a8: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
14ac: dffc 0000 000c         addal #12,%sp
14b2: 6000 01b2              braw 0x1666
14b6: 0c40 0029              cmpiw #41,%d0
14ba: 6600 00d4              bnew 0x1590
14be: 2f3c 0001 4000         movel #81920,%sp@-
14c4: 202e 000c              movel %fp@(12),%d0
14c8: 5880                   addql #4,%d0
14ca: 2f00                   movel %d0,%sp@-
14cc: 2f2e fffc              movel %fp@(-4),%sp@-
14d0: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
14d4: 206f 0010              moveal %sp@(16),%a0
14d8: 226f 0014              moveal %sp@(20),%a1
14dc: d1ef 0018              addal %sp@(24),%a0
14e0: 323c 0010              movew #16,%d1
14e4: 1019                   moveb %a1@+,%d0
14e6: b03c 7777              cmpb #119,%d0
14ea: 6702                   beqs 0x14ee
14ec: 1080                   moveb %d0,%a0@
14ee: 5288                   addql #1,%a0
14f0: 1019                   moveb %a1@+,%d0
14f2: b03c 7777              cmpb #119,%d0
14f6: 6702                   beqs 0x14fa
14f8: 1080                   moveb %d0,%a0@
14fa: 5288                   addql #1,%a0
14fc: 1019                   moveb %a1@+,%d0
14fe: b03c 7777              cmpb #119,%d0
1502: 6702                   beqs 0x1506
1504: 1080                   moveb %d0,%a0@
1506: 5288                   addql #1,%a0
1508: 1019                   moveb %a1@+,%d0
150a: b03c 7777              cmpb #119,%d0
150e: 6702                   beqs 0x1512
1510: 1080                   moveb %d0,%a0@
1512: 5288                   addql #1,%a0
1514: 1019                   moveb %a1@+,%d0
1516: b03c 7777              cmpb #119,%d0
151a: 6702                   beqs 0x151e
151c: 1080                   moveb %d0,%a0@
151e: 5288                   addql #1,%a0
1520: 1019                   moveb %a1@+,%d0
1522: b03c 7777              cmpb #119,%d0
1526: 6702                   beqs 0x152a
1528: 1080                   moveb %d0,%a0@
152a: 5288                   addql #1,%a0
152c: 1019                   moveb %a1@+,%d0
152e: b03c 7777              cmpb #119,%d0
1532: 6702                   beqs 0x1536
1534: 1080                   moveb %d0,%a0@
1536: 5288                   addql #1,%a0
1538: 1019                   moveb %a1@+,%d0
153a: b03c 7777              cmpb #119,%d0
153e: 6702                   beqs 0x1542
1540: 1080                   moveb %d0,%a0@
1542: 5288                   addql #1,%a0
1544: 1019                   moveb %a1@+,%d0
1546: b03c 7777              cmpb #119,%d0
154a: 6702                   beqs 0x154e
154c: 1080                   moveb %d0,%a0@
154e: 5288                   addql #1,%a0
1550: 1019                   moveb %a1@+,%d0
1552: b03c 7777              cmpb #119,%d0
1556: 6702                   beqs 0x155a
1558: 1080                   moveb %d0,%a0@
155a: 5288                   addql #1,%a0
155c: 1019                   moveb %a1@+,%d0
155e: b03c 7777              cmpb #119,%d0
1562: 6702                   beqs 0x1566
1564: 1080                   moveb %d0,%a0@
1566: 5288                   addql #1,%a0
1568: 1019                   moveb %a1@+,%d0
156a: b03c 7777              cmpb #119,%d0
156e: 6702                   beqs 0x1572
1570: 1080                   moveb %d0,%a0@
1572: 5288                   addql #1,%a0
1574: 5889                   addql #4,%a1
1576: d1fc 0000 00f4         addal #244,%a0
157c: 5341                   subqw #1,%d1
157e: 6600 ff64              bnew 0x14e4
1582: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
1586: dffc 0000 000c         addal #12,%sp
158c: 6000 00d8              braw 0x1666
1590: 0c40 002a              cmpiw #42,%d0
1594: 6600 00d0              bnew 0x1666
1598: 2f3c 0001 4800         movel #83968,%sp@-
159e: 202e 000c              movel %fp@(12),%d0
15a2: 5880                   addql #4,%d0
15a4: 2f00                   movel %d0,%sp@-
15a6: 2f2e fffc              movel %fp@(-4),%sp@-
15aa: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
15ae: 206f 0010              moveal %sp@(16),%a0
15b2: 226f 0014              moveal %sp@(20),%a1
15b6: d1ef 0018              addal %sp@(24),%a0
15ba: 323c 0008              movew #8,%d1
15be: 1019                   moveb %a1@+,%d0
15c0: b03c 7777              cmpb #119,%d0
15c4: 6702                   beqs 0x15c8
15c6: 1080                   moveb %d0,%a0@
15c8: 5288                   addql #1,%a0
15ca: 1019                   moveb %a1@+,%d0
15cc: b03c 7777              cmpb #119,%d0
15d0: 6702                   beqs 0x15d4
15d2: 1080                   moveb %d0,%a0@
15d4: 5288                   addql #1,%a0
15d6: 1019                   moveb %a1@+,%d0
15d8: b03c 7777              cmpb #119,%d0
15dc: 6702                   beqs 0x15e0
15de: 1080                   moveb %d0,%a0@
15e0: 5288                   addql #1,%a0
15e2: 1019                   moveb %a1@+,%d0
15e4: b03c 7777              cmpb #119,%d0
15e8: 6702                   beqs 0x15ec
15ea: 1080                   moveb %d0,%a0@
15ec: 5288                   addql #1,%a0
15ee: 1019                   moveb %a1@+,%d0
15f0: b03c 7777              cmpb #119,%d0
15f4: 6702                   beqs 0x15f8
15f6: 1080                   moveb %d0,%a0@
15f8: 5288                   addql #1,%a0
15fa: 1019                   moveb %a1@+,%d0
15fc: b03c 7777              cmpb #119,%d0
1600: 6702                   beqs 0x1604
1602: 1080                   moveb %d0,%a0@
1604: 5288                   addql #1,%a0
1606: 1019                   moveb %a1@+,%d0
1608: b03c 7777              cmpb #119,%d0
160c: 6702                   beqs 0x1610
160e: 1080                   moveb %d0,%a0@
1610: 5288                   addql #1,%a0
1612: 1019                   moveb %a1@+,%d0
1614: b03c 7777              cmpb #119,%d0
1618: 6702                   beqs 0x161c
161a: 1080                   moveb %d0,%a0@
161c: 5288                   addql #1,%a0
161e: 1019                   moveb %a1@+,%d0
1620: b03c 7777              cmpb #119,%d0
1624: 6702                   beqs 0x1628
1626: 1080                   moveb %d0,%a0@
1628: 5288                   addql #1,%a0
162a: 1019                   moveb %a1@+,%d0
162c: b03c 7777              cmpb #119,%d0
1630: 6702                   beqs 0x1634
1632: 1080                   moveb %d0,%a0@
1634: 5288                   addql #1,%a0
1636: 1019                   moveb %a1@+,%d0
1638: b03c 7777              cmpb #119,%d0
163c: 6702                   beqs 0x1640
163e: 1080                   moveb %d0,%a0@
1640: 5288                   addql #1,%a0
1642: 1019                   moveb %a1@+,%d0
1644: b03c 7777              cmpb #119,%d0
1648: 6702                   beqs 0x164c
164a: 1080                   moveb %d0,%a0@
164c: 5288                   addql #1,%a0
164e: 5889                   addql #4,%a1
1650: d1fc 0000 00f4         addal #244,%a0
1656: 5341                   subqw #1,%d1
1658: 6600 ff64              bnew 0x15be
165c: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
1660: dffc 0000 000c         addal #12,%sp
1666: 6000 0e66              braw 0x24ce
166a: 0c40 0027              cmpiw #39,%d0
166e: 6600 060e              bnew 0x1c7e
1672: 302e 0010              movew %fp@(16),%d0
1676: 0c40 0001              cmpiw #1,%d0
167a: 6d00 00e6              bltw 0x1762
167e: 0c40 0027              cmpiw #39,%d0
1682: 6e00 00de              bgtw 0x1762
1686: 302e 0010              movew %fp@(16),%d0
168a: 5340                   subqw #1,%d0
168c: 48c0                   extl %d0
168e: 720b                   moveq #11,%d1
1690: e3a8                   lsll %d1,%d0
1692: 0680 0000 009c         addil #156,%d0
1698: 2f00                   movel %d0,%sp@-
169a: 2f2e 000c              movel %fp@(12),%sp@-
169e: 2f2e fffc              movel %fp@(-4),%sp@-
16a2: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
16a6: 206f 0010              moveal %sp@(16),%a0
16aa: 226f 0014              moveal %sp@(20),%a1
16ae: d1ef 0018              addal %sp@(24),%a0
16b2: 323c 0020              movew #32,%d1
16b6: 1019                   moveb %a1@+,%d0
16b8: b03c 7777              cmpb #119,%d0
16bc: 6702                   beqs 0x16c0
16be: 1080                   moveb %d0,%a0@
16c0: 5288                   addql #1,%a0
16c2: 1019                   moveb %a1@+,%d0
16c4: b03c 7777              cmpb #119,%d0
16c8: 6702                   beqs 0x16cc
16ca: 1080                   moveb %d0,%a0@
16cc: 5288                   addql #1,%a0
16ce: 1019                   moveb %a1@+,%d0
16d0: b03c 7777              cmpb #119,%d0
16d4: 6702                   beqs 0x16d8
16d6: 1080                   moveb %d0,%a0@
16d8: 5288                   addql #1,%a0
16da: 1019                   moveb %a1@+,%d0
16dc: b03c 7777              cmpb #119,%d0
16e0: 6702                   beqs 0x16e4
16e2: 1080                   moveb %d0,%a0@
16e4: 5288                   addql #1,%a0
16e6: 1019                   moveb %a1@+,%d0
16e8: b03c 7777              cmpb #119,%d0
16ec: 6702                   beqs 0x16f0
16ee: 1080                   moveb %d0,%a0@
16f0: 5288                   addql #1,%a0
16f2: 1019                   moveb %a1@+,%d0
16f4: b03c 7777              cmpb #119,%d0
16f8: 6702                   beqs 0x16fc
16fa: 1080                   moveb %d0,%a0@
16fc: 5288                   addql #1,%a0
16fe: 1019                   moveb %a1@+,%d0
1700: b03c 7777              cmpb #119,%d0
1704: 6702                   beqs 0x1708
1706: 1080                   moveb %d0,%a0@
1708: 5288                   addql #1,%a0
170a: 1019                   moveb %a1@+,%d0
170c: b03c 7777              cmpb #119,%d0
1710: 6702                   beqs 0x1714
1712: 1080                   moveb %d0,%a0@
1714: 5288                   addql #1,%a0
1716: 1019                   moveb %a1@+,%d0
1718: b03c 7777              cmpb #119,%d0
171c: 6702                   beqs 0x1720
171e: 1080                   moveb %d0,%a0@
1720: 5288                   addql #1,%a0
1722: 1019                   moveb %a1@+,%d0
1724: b03c 7777              cmpb #119,%d0
1728: 6702                   beqs 0x172c
172a: 1080                   moveb %d0,%a0@
172c: 5288                   addql #1,%a0
172e: 1019                   moveb %a1@+,%d0
1730: b03c 7777              cmpb #119,%d0
1734: 6702                   beqs 0x1738
1736: 1080                   moveb %d0,%a0@
1738: 5288                   addql #1,%a0
173a: 1019                   moveb %a1@+,%d0
173c: b03c 7777              cmpb #119,%d0
1740: 6702                   beqs 0x1744
1742: 1080                   moveb %d0,%a0@
1744: 5288                   addql #1,%a0
1746: 5889                   addql #4,%a1
1748: d1fc 0000 00f4         addal #244,%a0
174e: 5341                   subqw #1,%d1
1750: 6600 ff64              bnew 0x16b6
1754: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
1758: dffc 0000 000c         addal #12,%sp
175e: 6000 051a              braw 0x1c7a
1762: 0c40 005e              cmpiw #94,%d0
1766: 6600 00d8              bnew 0x1840
176a: 2f3c 0000 009c         movel #156,%sp@-
1770: 202e 000c              movel %fp@(12),%d0
1774: 0680 0000 0180         addil #384,%d0
177a: 2f00                   movel %d0,%sp@-
177c: 2f2e fffc              movel %fp@(-4),%sp@-
1780: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
1784: 206f 0010              moveal %sp@(16),%a0
1788: 226f 0014              moveal %sp@(20),%a1
178c: d1ef 0018              addal %sp@(24),%a0
1790: 323c 0008              movew #8,%d1
1794: 1019                   moveb %a1@+,%d0
1796: b03c 7777              cmpb #119,%d0
179a: 6702                   beqs 0x179e
179c: 1080                   moveb %d0,%a0@
179e: 5288                   addql #1,%a0
17a0: 1019                   moveb %a1@+,%d0
17a2: b03c 7777              cmpb #119,%d0
17a6: 6702                   beqs 0x17aa
17a8: 1080                   moveb %d0,%a0@
17aa: 5288                   addql #1,%a0
17ac: 1019                   moveb %a1@+,%d0
17ae: b03c 7777              cmpb #119,%d0
17b2: 6702                   beqs 0x17b6
17b4: 1080                   moveb %d0,%a0@
17b6: 5288                   addql #1,%a0
17b8: 1019                   moveb %a1@+,%d0
17ba: b03c 7777              cmpb #119,%d0
17be: 6702                   beqs 0x17c2
17c0: 1080                   moveb %d0,%a0@
17c2: 5288                   addql #1,%a0
17c4: 1019                   moveb %a1@+,%d0
17c6: b03c 7777              cmpb #119,%d0
17ca: 6702                   beqs 0x17ce
17cc: 1080                   moveb %d0,%a0@
17ce: 5288                   addql #1,%a0
17d0: 1019                   moveb %a1@+,%d0
17d2: b03c 7777              cmpb #119,%d0
17d6: 6702                   beqs 0x17da
17d8: 1080                   moveb %d0,%a0@
17da: 5288                   addql #1,%a0
17dc: 1019                   moveb %a1@+,%d0
17de: b03c 7777              cmpb #119,%d0
17e2: 6702                   beqs 0x17e6
17e4: 1080                   moveb %d0,%a0@
17e6: 5288                   addql #1,%a0
17e8: 1019                   moveb %a1@+,%d0
17ea: b03c 7777              cmpb #119,%d0
17ee: 6702                   beqs 0x17f2
17f0: 1080                   moveb %d0,%a0@
17f2: 5288                   addql #1,%a0
17f4: 1019                   moveb %a1@+,%d0
17f6: b03c 7777              cmpb #119,%d0
17fa: 6702                   beqs 0x17fe
17fc: 1080                   moveb %d0,%a0@
17fe: 5288                   addql #1,%a0
1800: 1019                   moveb %a1@+,%d0
1802: b03c 7777              cmpb #119,%d0
1806: 6702                   beqs 0x180a
1808: 1080                   moveb %d0,%a0@
180a: 5288                   addql #1,%a0
180c: 1019                   moveb %a1@+,%d0
180e: b03c 7777              cmpb #119,%d0
1812: 6702                   beqs 0x1816
1814: 1080                   moveb %d0,%a0@
1816: 5288                   addql #1,%a0
1818: 1019                   moveb %a1@+,%d0
181a: b03c 7777              cmpb #119,%d0
181e: 6702                   beqs 0x1822
1820: 1080                   moveb %d0,%a0@
1822: 5288                   addql #1,%a0
1824: 5889                   addql #4,%a1
1826: d1fc 0000 00f4         addal #244,%a0
182c: 5341                   subqw #1,%d1
182e: 6600 ff64              bnew 0x1794
1832: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
1836: dffc 0000 000c         addal #12,%sp
183c: 6000 043c              braw 0x1c7a
1840: 0c40 005f              cmpiw #95,%d0
1844: 6600 00d8              bnew 0x191e
1848: 2f3c 0000 009c         movel #156,%sp@-
184e: 202e 000c              movel %fp@(12),%d0
1852: 0680 0000 0100         addil #256,%d0
1858: 2f00                   movel %d0,%sp@-
185a: 2f2e fffc              movel %fp@(-4),%sp@-
185e: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
1862: 206f 0010              moveal %sp@(16),%a0
1866: 226f 0014              moveal %sp@(20),%a1
186a: d1ef 0018              addal %sp@(24),%a0
186e: 323c 0010              movew #16,%d1
1872: 1019                   moveb %a1@+,%d0
1874: b03c 7777              cmpb #119,%d0
1878: 6702                   beqs 0x187c
187a: 1080                   moveb %d0,%a0@
187c: 5288                   addql #1,%a0
187e: 1019                   moveb %a1@+,%d0
1880: b03c 7777              cmpb #119,%d0
1884: 6702                   beqs 0x1888
1886: 1080                   moveb %d0,%a0@
1888: 5288                   addql #1,%a0
188a: 1019                   moveb %a1@+,%d0
188c: b03c 7777              cmpb #119,%d0
1890: 6702                   beqs 0x1894
1892: 1080                   moveb %d0,%a0@
1894: 5288                   addql #1,%a0
1896: 1019                   moveb %a1@+,%d0
1898: b03c 7777              cmpb #119,%d0
189c: 6702                   beqs 0x18a0
189e: 1080                   moveb %d0,%a0@
18a0: 5288                   addql #1,%a0
18a2: 1019                   moveb %a1@+,%d0
18a4: b03c 7777              cmpb #119,%d0
18a8: 6702                   beqs 0x18ac
18aa: 1080                   moveb %d0,%a0@
18ac: 5288                   addql #1,%a0
18ae: 1019                   moveb %a1@+,%d0
18b0: b03c 7777              cmpb #119,%d0
18b4: 6702                   beqs 0x18b8
18b6: 1080                   moveb %d0,%a0@
18b8: 5288                   addql #1,%a0
18ba: 1019                   moveb %a1@+,%d0
18bc: b03c 7777              cmpb #119,%d0
18c0: 6702                   beqs 0x18c4
18c2: 1080                   moveb %d0,%a0@
18c4: 5288                   addql #1,%a0
18c6: 1019                   moveb %a1@+,%d0
18c8: b03c 7777              cmpb #119,%d0
18cc: 6702                   beqs 0x18d0
18ce: 1080                   moveb %d0,%a0@
18d0: 5288                   addql #1,%a0
18d2: 1019                   moveb %a1@+,%d0
18d4: b03c 7777              cmpb #119,%d0
18d8: 6702                   beqs 0x18dc
18da: 1080                   moveb %d0,%a0@
18dc: 5288                   addql #1,%a0
18de: 1019                   moveb %a1@+,%d0
18e0: b03c 7777              cmpb #119,%d0
18e4: 6702                   beqs 0x18e8
18e6: 1080                   moveb %d0,%a0@
18e8: 5288                   addql #1,%a0
18ea: 1019                   moveb %a1@+,%d0
18ec: b03c 7777              cmpb #119,%d0
18f0: 6702                   beqs 0x18f4
18f2: 1080                   moveb %d0,%a0@
18f4: 5288                   addql #1,%a0
18f6: 1019                   moveb %a1@+,%d0
18f8: b03c 7777              cmpb #119,%d0
18fc: 6702                   beqs 0x1900
18fe: 1080                   moveb %d0,%a0@
1900: 5288                   addql #1,%a0
1902: 5889                   addql #4,%a1
1904: d1fc 0000 00f4         addal #244,%a0
190a: 5341                   subqw #1,%d1
190c: 6600 ff64              bnew 0x1872
1910: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
1914: dffc 0000 000c         addal #12,%sp
191a: 6000 035e              braw 0x1c7a
191e: 0c40 0000              cmpiw #0,%d0
1922: 6600 00d8              bnew 0x19fc
1926: 2f3c 0000 009c         movel #156,%sp@-
192c: 202e 000c              movel %fp@(12),%d0
1930: 0680 0000 0080         addil #128,%d0
1936: 2f00                   movel %d0,%sp@-
1938: 2f2e fffc              movel %fp@(-4),%sp@-
193c: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
1940: 206f 0010              moveal %sp@(16),%a0
1944: 226f 0014              moveal %sp@(20),%a1
1948: d1ef 0018              addal %sp@(24),%a0
194c: 323c 0018              movew #24,%d1
1950: 1019                   moveb %a1@+,%d0
1952: b03c 7777              cmpb #119,%d0
1956: 6702                   beqs 0x195a
1958: 1080                   moveb %d0,%a0@
195a: 5288                   addql #1,%a0
195c: 1019                   moveb %a1@+,%d0
195e: b03c 7777              cmpb #119,%d0
1962: 6702                   beqs 0x1966
1964: 1080                   moveb %d0,%a0@
1966: 5288                   addql #1,%a0
1968: 1019                   moveb %a1@+,%d0
196a: b03c 7777              cmpb #119,%d0
196e: 6702                   beqs 0x1972
1970: 1080                   moveb %d0,%a0@
1972: 5288                   addql #1,%a0
1974: 1019                   moveb %a1@+,%d0
1976: b03c 7777              cmpb #119,%d0
197a: 6702                   beqs 0x197e
197c: 1080                   moveb %d0,%a0@
197e: 5288                   addql #1,%a0
1980: 1019                   moveb %a1@+,%d0
1982: b03c 7777              cmpb #119,%d0
1986: 6702                   beqs 0x198a
1988: 1080                   moveb %d0,%a0@
198a: 5288                   addql #1,%a0
198c: 1019                   moveb %a1@+,%d0
198e: b03c 7777              cmpb #119,%d0
1992: 6702                   beqs 0x1996
1994: 1080                   moveb %d0,%a0@
1996: 5288                   addql #1,%a0
1998: 1019                   moveb %a1@+,%d0
199a: b03c 7777              cmpb #119,%d0
199e: 6702                   beqs 0x19a2
19a0: 1080                   moveb %d0,%a0@
19a2: 5288                   addql #1,%a0
19a4: 1019                   moveb %a1@+,%d0
19a6: b03c 7777              cmpb #119,%d0
19aa: 6702                   beqs 0x19ae
19ac: 1080                   moveb %d0,%a0@
19ae: 5288                   addql #1,%a0
19b0: 1019                   moveb %a1@+,%d0
19b2: b03c 7777              cmpb #119,%d0
19b6: 6702                   beqs 0x19ba
19b8: 1080                   moveb %d0,%a0@
19ba: 5288                   addql #1,%a0
19bc: 1019                   moveb %a1@+,%d0
19be: b03c 7777              cmpb #119,%d0
19c2: 6702                   beqs 0x19c6
19c4: 1080                   moveb %d0,%a0@
19c6: 5288                   addql #1,%a0
19c8: 1019                   moveb %a1@+,%d0
19ca: b03c 7777              cmpb #119,%d0
19ce: 6702                   beqs 0x19d2
19d0: 1080                   moveb %d0,%a0@
19d2: 5288                   addql #1,%a0
19d4: 1019                   moveb %a1@+,%d0
19d6: b03c 7777              cmpb #119,%d0
19da: 6702                   beqs 0x19de
19dc: 1080                   moveb %d0,%a0@
19de: 5288                   addql #1,%a0
19e0: 5889                   addql #4,%a1
19e2: d1fc 0000 00f4         addal #244,%a0
19e8: 5341                   subqw #1,%d1
19ea: 6600 ff64              bnew 0x1950
19ee: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
19f2: dffc 0000 000c         addal #12,%sp
19f8: 6000 0280              braw 0x1c7a
19fc: 0c40 0028              cmpiw #40,%d0
1a00: 6600 00d0              bnew 0x1ad2
1a04: 2f3c 0001 389c         movel #80028,%sp@-
1a0a: 2f2e 000c              movel %fp@(12),%sp@-
1a0e: 2f2e fffc              movel %fp@(-4),%sp@-
1a12: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
1a16: 206f 0010              moveal %sp@(16),%a0
1a1a: 226f 0014              moveal %sp@(20),%a1
1a1e: d1ef 0018              addal %sp@(24),%a0
1a22: 323c 0018              movew #24,%d1
1a26: 1019                   moveb %a1@+,%d0
1a28: b03c 7777              cmpb #119,%d0
1a2c: 6702                   beqs 0x1a30
1a2e: 1080                   moveb %d0,%a0@
1a30: 5288                   addql #1,%a0
1a32: 1019                   moveb %a1@+,%d0
1a34: b03c 7777              cmpb #119,%d0
1a38: 6702                   beqs 0x1a3c
1a3a: 1080                   moveb %d0,%a0@
1a3c: 5288                   addql #1,%a0
1a3e: 1019                   moveb %a1@+,%d0
1a40: b03c 7777              cmpb #119,%d0
1a44: 6702                   beqs 0x1a48
1a46: 1080                   moveb %d0,%a0@
1a48: 5288                   addql #1,%a0
1a4a: 1019                   moveb %a1@+,%d0
1a4c: b03c 7777              cmpb #119,%d0
1a50: 6702                   beqs 0x1a54
1a52: 1080                   moveb %d0,%a0@
1a54: 5288                   addql #1,%a0
1a56: 1019                   moveb %a1@+,%d0
1a58: b03c 7777              cmpb #119,%d0
1a5c: 6702                   beqs 0x1a60
1a5e: 1080                   moveb %d0,%a0@
1a60: 5288                   addql #1,%a0
1a62: 1019                   moveb %a1@+,%d0
1a64: b03c 7777              cmpb #119,%d0
1a68: 6702                   beqs 0x1a6c
1a6a: 1080                   moveb %d0,%a0@
1a6c: 5288                   addql #1,%a0
1a6e: 1019                   moveb %a1@+,%d0
1a70: b03c 7777              cmpb #119,%d0
1a74: 6702                   beqs 0x1a78
1a76: 1080                   moveb %d0,%a0@
1a78: 5288                   addql #1,%a0
1a7a: 1019                   moveb %a1@+,%d0
1a7c: b03c 7777              cmpb #119,%d0
1a80: 6702                   beqs 0x1a84
1a82: 1080                   moveb %d0,%a0@
1a84: 5288                   addql #1,%a0
1a86: 1019                   moveb %a1@+,%d0
1a88: b03c 7777              cmpb #119,%d0
1a8c: 6702                   beqs 0x1a90
1a8e: 1080                   moveb %d0,%a0@
1a90: 5288                   addql #1,%a0
1a92: 1019                   moveb %a1@+,%d0
1a94: b03c 7777              cmpb #119,%d0
1a98: 6702                   beqs 0x1a9c
1a9a: 1080                   moveb %d0,%a0@
1a9c: 5288                   addql #1,%a0
1a9e: 1019                   moveb %a1@+,%d0
1aa0: b03c 7777              cmpb #119,%d0
1aa4: 6702                   beqs 0x1aa8
1aa6: 1080                   moveb %d0,%a0@
1aa8: 5288                   addql #1,%a0
1aaa: 1019                   moveb %a1@+,%d0
1aac: b03c 7777              cmpb #119,%d0
1ab0: 6702                   beqs 0x1ab4
1ab2: 1080                   moveb %d0,%a0@
1ab4: 5288                   addql #1,%a0
1ab6: 5889                   addql #4,%a1
1ab8: d1fc 0000 00f4         addal #244,%a0
1abe: 5341                   subqw #1,%d1
1ac0: 6600 ff64              bnew 0x1a26
1ac4: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
1ac8: dffc 0000 000c         addal #12,%sp
1ace: 6000 01aa              braw 0x1c7a
1ad2: 0c40 0029              cmpiw #41,%d0
1ad6: 6600 00d0              bnew 0x1ba8
1ada: 2f3c 0001 409c         movel #82076,%sp@-
1ae0: 2f2e 000c              movel %fp@(12),%sp@-
1ae4: 2f2e fffc              movel %fp@(-4),%sp@-
1ae8: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
1aec: 206f 0010              moveal %sp@(16),%a0
1af0: 226f 0014              moveal %sp@(20),%a1
1af4: d1ef 0018              addal %sp@(24),%a0
1af8: 323c 0010              movew #16,%d1
1afc: 1019                   moveb %a1@+,%d0
1afe: b03c 7777              cmpb #119,%d0
1b02: 6702                   beqs 0x1b06
1b04: 1080                   moveb %d0,%a0@
1b06: 5288                   addql #1,%a0
1b08: 1019                   moveb %a1@+,%d0
1b0a: b03c 7777              cmpb #119,%d0
1b0e: 6702                   beqs 0x1b12
1b10: 1080                   moveb %d0,%a0@
1b12: 5288                   addql #1,%a0
1b14: 1019                   moveb %a1@+,%d0
1b16: b03c 7777              cmpb #119,%d0
1b1a: 6702                   beqs 0x1b1e
1b1c: 1080                   moveb %d0,%a0@
1b1e: 5288                   addql #1,%a0
1b20: 1019                   moveb %a1@+,%d0
1b22: b03c 7777              cmpb #119,%d0
1b26: 6702                   beqs 0x1b2a
1b28: 1080                   moveb %d0,%a0@
1b2a: 5288                   addql #1,%a0
1b2c: 1019                   moveb %a1@+,%d0
1b2e: b03c 7777              cmpb #119,%d0
1b32: 6702                   beqs 0x1b36
1b34: 1080                   moveb %d0,%a0@
1b36: 5288                   addql #1,%a0
1b38: 1019                   moveb %a1@+,%d0
1b3a: b03c 7777              cmpb #119,%d0
1b3e: 6702                   beqs 0x1b42
1b40: 1080                   moveb %d0,%a0@
1b42: 5288                   addql #1,%a0
1b44: 1019                   moveb %a1@+,%d0
1b46: b03c 7777              cmpb #119,%d0
1b4a: 6702                   beqs 0x1b4e
1b4c: 1080                   moveb %d0,%a0@
1b4e: 5288                   addql #1,%a0
1b50: 1019                   moveb %a1@+,%d0
1b52: b03c 7777              cmpb #119,%d0
1b56: 6702                   beqs 0x1b5a
1b58: 1080                   moveb %d0,%a0@
1b5a: 5288                   addql #1,%a0
1b5c: 1019                   moveb %a1@+,%d0
1b5e: b03c 7777              cmpb #119,%d0
1b62: 6702                   beqs 0x1b66
1b64: 1080                   moveb %d0,%a0@
1b66: 5288                   addql #1,%a0
1b68: 1019                   moveb %a1@+,%d0
1b6a: b03c 7777              cmpb #119,%d0
1b6e: 6702                   beqs 0x1b72
1b70: 1080                   moveb %d0,%a0@
1b72: 5288                   addql #1,%a0
1b74: 1019                   moveb %a1@+,%d0
1b76: b03c 7777              cmpb #119,%d0
1b7a: 6702                   beqs 0x1b7e
1b7c: 1080                   moveb %d0,%a0@
1b7e: 5288                   addql #1,%a0
1b80: 1019                   moveb %a1@+,%d0
1b82: b03c 7777              cmpb #119,%d0
1b86: 6702                   beqs 0x1b8a
1b88: 1080                   moveb %d0,%a0@
1b8a: 5288                   addql #1,%a0
1b8c: 5889                   addql #4,%a1
1b8e: d1fc 0000 00f4         addal #244,%a0
1b94: 5341                   subqw #1,%d1
1b96: 6600 ff64              bnew 0x1afc
1b9a: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
1b9e: dffc 0000 000c         addal #12,%sp
1ba4: 6000 00d4              braw 0x1c7a
1ba8: 0c40 002a              cmpiw #42,%d0
1bac: 6600 00cc              bnew 0x1c7a
1bb0: 2f3c 0001 6fac         movel #94124,%sp@-
1bb6: 2f2e 000c              movel %fp@(12),%sp@-
1bba: 2f2e fffc              movel %fp@(-4),%sp@-
1bbe: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
1bc2: 206f 0010              moveal %sp@(16),%a0
1bc6: 226f 0014              moveal %sp@(20),%a1
1bca: d1ef 0018              addal %sp@(24),%a0
1bce: 323c 0008              movew #8,%d1
1bd2: 1019                   moveb %a1@+,%d0
1bd4: b03c 7777              cmpb #119,%d0
1bd8: 6702                   beqs 0x1bdc
1bda: 1080                   moveb %d0,%a0@
1bdc: 5288                   addql #1,%a0
1bde: 1019                   moveb %a1@+,%d0
1be0: b03c 7777              cmpb #119,%d0
1be4: 6702                   beqs 0x1be8
1be6: 1080                   moveb %d0,%a0@
1be8: 5288                   addql #1,%a0
1bea: 1019                   moveb %a1@+,%d0
1bec: b03c 7777              cmpb #119,%d0
1bf0: 6702                   beqs 0x1bf4
1bf2: 1080                   moveb %d0,%a0@
1bf4: 5288                   addql #1,%a0
1bf6: 1019                   moveb %a1@+,%d0
1bf8: b03c 7777              cmpb #119,%d0
1bfc: 6702                   beqs 0x1c00
1bfe: 1080                   moveb %d0,%a0@
1c00: 5288                   addql #1,%a0
1c02: 1019                   moveb %a1@+,%d0
1c04: b03c 7777              cmpb #119,%d0
1c08: 6702                   beqs 0x1c0c
1c0a: 1080                   moveb %d0,%a0@
1c0c: 5288                   addql #1,%a0
1c0e: 1019                   moveb %a1@+,%d0
1c10: b03c 7777              cmpb #119,%d0
1c14: 6702                   beqs 0x1c18
1c16: 1080                   moveb %d0,%a0@
1c18: 5288                   addql #1,%a0
1c1a: 1019                   moveb %a1@+,%d0
1c1c: b03c 7777              cmpb #119,%d0
1c20: 6702                   beqs 0x1c24
1c22: 1080                   moveb %d0,%a0@
1c24: 5288                   addql #1,%a0
1c26: 1019                   moveb %a1@+,%d0
1c28: b03c 7777              cmpb #119,%d0
1c2c: 6702                   beqs 0x1c30
1c2e: 1080                   moveb %d0,%a0@
1c30: 5288                   addql #1,%a0
1c32: 1019                   moveb %a1@+,%d0
1c34: b03c 7777              cmpb #119,%d0
1c38: 6702                   beqs 0x1c3c
1c3a: 1080                   moveb %d0,%a0@
1c3c: 5288                   addql #1,%a0
1c3e: 1019                   moveb %a1@+,%d0
1c40: b03c 7777              cmpb #119,%d0
1c44: 6702                   beqs 0x1c48
1c46: 1080                   moveb %d0,%a0@
1c48: 5288                   addql #1,%a0
1c4a: 1019                   moveb %a1@+,%d0
1c4c: b03c 7777              cmpb #119,%d0
1c50: 6702                   beqs 0x1c54
1c52: 1080                   moveb %d0,%a0@
1c54: 5288                   addql #1,%a0
1c56: 1019                   moveb %a1@+,%d0
1c58: b03c 7777              cmpb #119,%d0
1c5c: 6702                   beqs 0x1c60
1c5e: 1080                   moveb %d0,%a0@
1c60: 5288                   addql #1,%a0
1c62: 5889                   addql #4,%a1
1c64: d1fc 0000 00f4         addal #244,%a0
1c6a: 5341                   subqw #1,%d1
1c6c: 6600 ff64              bnew 0x1bd2
1c70: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
1c74: dffc 0000 000c         addal #12,%sp
1c7a: 6000 0852              braw 0x24ce
1c7e: 0c40 0028              cmpiw #40,%d0
1c82: 6600 04be              bnew 0x2142
1c86: 302e 0010              movew %fp@(16),%d0
1c8a: 0c40 0001              cmpiw #1,%d0
1c8e: 6d00 00b6              bltw 0x1d46
1c92: 0c40 0027              cmpiw #39,%d0
1c96: 6e00 00ae              bgtw 0x1d46
1c9a: 302e 0010              movew %fp@(16),%d0
1c9e: 5340                   subqw #1,%d0
1ca0: 48c0                   extl %d0
1ca2: 720b                   moveq #11,%d1
1ca4: e3a8                   lsll %d1,%d0
1ca6: 0680 0000 00a0         addil #160,%d0
1cac: 2f00                   movel %d0,%sp@-
1cae: 2f2e 000c              movel %fp@(12),%sp@-
1cb2: 2f2e fffc              movel %fp@(-4),%sp@-
1cb6: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
1cba: 206f 0010              moveal %sp@(16),%a0
1cbe: 226f 0014              moveal %sp@(20),%a1
1cc2: d1ef 0018              addal %sp@(24),%a0
1cc6: 323c 0020              movew #32,%d1
1cca: 1019                   moveb %a1@+,%d0
1ccc: b03c 7777              cmpb #119,%d0
1cd0: 6702                   beqs 0x1cd4
1cd2: 1080                   moveb %d0,%a0@
1cd4: 5288                   addql #1,%a0
1cd6: 1019                   moveb %a1@+,%d0
1cd8: b03c 7777              cmpb #119,%d0
1cdc: 6702                   beqs 0x1ce0
1cde: 1080                   moveb %d0,%a0@
1ce0: 5288                   addql #1,%a0
1ce2: 1019                   moveb %a1@+,%d0
1ce4: b03c 7777              cmpb #119,%d0
1ce8: 6702                   beqs 0x1cec
1cea: 1080                   moveb %d0,%a0@
1cec: 5288                   addql #1,%a0
1cee: 1019                   moveb %a1@+,%d0
1cf0: b03c 7777              cmpb #119,%d0
1cf4: 6702                   beqs 0x1cf8
1cf6: 1080                   moveb %d0,%a0@
1cf8: 5288                   addql #1,%a0
1cfa: 1019                   moveb %a1@+,%d0
1cfc: b03c 7777              cmpb #119,%d0
1d00: 6702                   beqs 0x1d04
1d02: 1080                   moveb %d0,%a0@
1d04: 5288                   addql #1,%a0
1d06: 1019                   moveb %a1@+,%d0
1d08: b03c 7777              cmpb #119,%d0
1d0c: 6702                   beqs 0x1d10
1d0e: 1080                   moveb %d0,%a0@
1d10: 5288                   addql #1,%a0
1d12: 1019                   moveb %a1@+,%d0
1d14: b03c 7777              cmpb #119,%d0
1d18: 6702                   beqs 0x1d1c
1d1a: 1080                   moveb %d0,%a0@
1d1c: 5288                   addql #1,%a0
1d1e: 1019                   moveb %a1@+,%d0
1d20: b03c 7777              cmpb #119,%d0
1d24: 6702                   beqs 0x1d28
1d26: 1080                   moveb %d0,%a0@
1d28: 5288                   addql #1,%a0
1d2a: 5089                   addql #8,%a1
1d2c: d1fc 0000 00f8         addal #248,%a0
1d32: 5341                   subqw #1,%d1
1d34: 6600 ff94              bnew 0x1cca
1d38: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
1d3c: dffc 0000 000c         addal #12,%sp
1d42: 6000 03fa              braw 0x213e
1d46: 0c40 005e              cmpiw #94,%d0
1d4a: 6600 00a8              bnew 0x1df4
1d4e: 2f3c 0000 00a0         movel #160,%sp@-
1d54: 202e 000c              movel %fp@(12),%d0
1d58: 0680 0000 0180         addil #384,%d0
1d5e: 2f00                   movel %d0,%sp@-
1d60: 2f2e fffc              movel %fp@(-4),%sp@-
1d64: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
1d68: 206f 0010              moveal %sp@(16),%a0
1d6c: 226f 0014              moveal %sp@(20),%a1
1d70: d1ef 0018              addal %sp@(24),%a0
1d74: 323c 0008              movew #8,%d1
1d78: 1019                   moveb %a1@+,%d0
1d7a: b03c 7777              cmpb #119,%d0
1d7e: 6702                   beqs 0x1d82
1d80: 1080                   moveb %d0,%a0@
1d82: 5288                   addql #1,%a0
1d84: 1019                   moveb %a1@+,%d0
1d86: b03c 7777              cmpb #119,%d0
1d8a: 6702                   beqs 0x1d8e
1d8c: 1080                   moveb %d0,%a0@
1d8e: 5288                   addql #1,%a0
1d90: 1019                   moveb %a1@+,%d0
1d92: b03c 7777              cmpb #119,%d0
1d96: 6702                   beqs 0x1d9a
1d98: 1080                   moveb %d0,%a0@
1d9a: 5288                   addql #1,%a0
1d9c: 1019                   moveb %a1@+,%d0
1d9e: b03c 7777              cmpb #119,%d0
1da2: 6702                   beqs 0x1da6
1da4: 1080                   moveb %d0,%a0@
1da6: 5288                   addql #1,%a0
1da8: 1019                   moveb %a1@+,%d0
1daa: b03c 7777              cmpb #119,%d0
1dae: 6702                   beqs 0x1db2
1db0: 1080                   moveb %d0,%a0@
1db2: 5288                   addql #1,%a0
1db4: 1019                   moveb %a1@+,%d0
1db6: b03c 7777              cmpb #119,%d0
1dba: 6702                   beqs 0x1dbe
1dbc: 1080                   moveb %d0,%a0@
1dbe: 5288                   addql #1,%a0
1dc0: 1019                   moveb %a1@+,%d0
1dc2: b03c 7777              cmpb #119,%d0
1dc6: 6702                   beqs 0x1dca
1dc8: 1080                   moveb %d0,%a0@
1dca: 5288                   addql #1,%a0
1dcc: 1019                   moveb %a1@+,%d0
1dce: b03c 7777              cmpb #119,%d0
1dd2: 6702                   beqs 0x1dd6
1dd4: 1080                   moveb %d0,%a0@
1dd6: 5288                   addql #1,%a0
1dd8: 5089                   addql #8,%a1
1dda: d1fc 0000 00f8         addal #248,%a0
1de0: 5341                   subqw #1,%d1
1de2: 6600 ff94              bnew 0x1d78
1de6: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
1dea: dffc 0000 000c         addal #12,%sp
1df0: 6000 034c              braw 0x213e
1df4: 0c40 005f              cmpiw #95,%d0
1df8: 6600 00a8              bnew 0x1ea2
1dfc: 2f3c 0000 00a0         movel #160,%sp@-
1e02: 202e 000c              movel %fp@(12),%d0
1e06: 0680 0000 0100         addil #256,%d0
1e0c: 2f00                   movel %d0,%sp@-
1e0e: 2f2e fffc              movel %fp@(-4),%sp@-
1e12: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
1e16: 206f 0010              moveal %sp@(16),%a0
1e1a: 226f 0014              moveal %sp@(20),%a1
1e1e: d1ef 0018              addal %sp@(24),%a0
1e22: 323c 0010              movew #16,%d1
1e26: 1019                   moveb %a1@+,%d0
1e28: b03c 7777              cmpb #119,%d0
1e2c: 6702                   beqs 0x1e30
1e2e: 1080                   moveb %d0,%a0@
1e30: 5288                   addql #1,%a0
1e32: 1019                   moveb %a1@+,%d0
1e34: b03c 7777              cmpb #119,%d0
1e38: 6702                   beqs 0x1e3c
1e3a: 1080                   moveb %d0,%a0@
1e3c: 5288                   addql #1,%a0
1e3e: 1019                   moveb %a1@+,%d0
1e40: b03c 7777              cmpb #119,%d0
1e44: 6702                   beqs 0x1e48
1e46: 1080                   moveb %d0,%a0@
1e48: 5288                   addql #1,%a0
1e4a: 1019                   moveb %a1@+,%d0
1e4c: b03c 7777              cmpb #119,%d0
1e50: 6702                   beqs 0x1e54
1e52: 1080                   moveb %d0,%a0@
1e54: 5288                   addql #1,%a0
1e56: 1019                   moveb %a1@+,%d0
1e58: b03c 7777              cmpb #119,%d0
1e5c: 6702                   beqs 0x1e60
1e5e: 1080                   moveb %d0,%a0@
1e60: 5288                   addql #1,%a0
1e62: 1019                   moveb %a1@+,%d0
1e64: b03c 7777              cmpb #119,%d0
1e68: 6702                   beqs 0x1e6c
1e6a: 1080                   moveb %d0,%a0@
1e6c: 5288                   addql #1,%a0
1e6e: 1019                   moveb %a1@+,%d0
1e70: b03c 7777              cmpb #119,%d0
1e74: 6702                   beqs 0x1e78
1e76: 1080                   moveb %d0,%a0@
1e78: 5288                   addql #1,%a0
1e7a: 1019                   moveb %a1@+,%d0
1e7c: b03c 7777              cmpb #119,%d0
1e80: 6702                   beqs 0x1e84
1e82: 1080                   moveb %d0,%a0@
1e84: 5288                   addql #1,%a0
1e86: 5089                   addql #8,%a1
1e88: d1fc 0000 00f8         addal #248,%a0
1e8e: 5341                   subqw #1,%d1
1e90: 6600 ff94              bnew 0x1e26
1e94: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
1e98: dffc 0000 000c         addal #12,%sp
1e9e: 6000 029e              braw 0x213e
1ea2: 0c40 0000              cmpiw #0,%d0
1ea6: 6600 00a8              bnew 0x1f50
1eaa: 2f3c 0000 00a0         movel #160,%sp@-
1eb0: 202e 000c              movel %fp@(12),%d0
1eb4: 0680 0000 0080         addil #128,%d0
1eba: 2f00                   movel %d0,%sp@-
1ebc: 2f2e fffc              movel %fp@(-4),%sp@-
1ec0: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
1ec4: 206f 0010              moveal %sp@(16),%a0
1ec8: 226f 0014              moveal %sp@(20),%a1
1ecc: d1ef 0018              addal %sp@(24),%a0
1ed0: 323c 0018              movew #24,%d1
1ed4: 1019                   moveb %a1@+,%d0
1ed6: b03c 7777              cmpb #119,%d0
1eda: 6702                   beqs 0x1ede
1edc: 1080                   moveb %d0,%a0@
1ede: 5288                   addql #1,%a0
1ee0: 1019                   moveb %a1@+,%d0
1ee2: b03c 7777              cmpb #119,%d0
1ee6: 6702                   beqs 0x1eea
1ee8: 1080                   moveb %d0,%a0@
1eea: 5288                   addql #1,%a0
1eec: 1019                   moveb %a1@+,%d0
1eee: b03c 7777              cmpb #119,%d0
1ef2: 6702                   beqs 0x1ef6
1ef4: 1080                   moveb %d0,%a0@
1ef6: 5288                   addql #1,%a0
1ef8: 1019                   moveb %a1@+,%d0
1efa: b03c 7777              cmpb #119,%d0
1efe: 6702                   beqs 0x1f02
1f00: 1080                   moveb %d0,%a0@
1f02: 5288                   addql #1,%a0
1f04: 1019                   moveb %a1@+,%d0
1f06: b03c 7777              cmpb #119,%d0
1f0a: 6702                   beqs 0x1f0e
1f0c: 1080                   moveb %d0,%a0@
1f0e: 5288                   addql #1,%a0
1f10: 1019                   moveb %a1@+,%d0
1f12: b03c 7777              cmpb #119,%d0
1f16: 6702                   beqs 0x1f1a
1f18: 1080                   moveb %d0,%a0@
1f1a: 5288                   addql #1,%a0
1f1c: 1019                   moveb %a1@+,%d0
1f1e: b03c 7777              cmpb #119,%d0
1f22: 6702                   beqs 0x1f26
1f24: 1080                   moveb %d0,%a0@
1f26: 5288                   addql #1,%a0
1f28: 1019                   moveb %a1@+,%d0
1f2a: b03c 7777              cmpb #119,%d0
1f2e: 6702                   beqs 0x1f32
1f30: 1080                   moveb %d0,%a0@
1f32: 5288                   addql #1,%a0
1f34: 5089                   addql #8,%a1
1f36: d1fc 0000 00f8         addal #248,%a0
1f3c: 5341                   subqw #1,%d1
1f3e: 6600 ff94              bnew 0x1ed4
1f42: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
1f46: dffc 0000 000c         addal #12,%sp
1f4c: 6000 01f0              braw 0x213e
1f50: 0c40 0028              cmpiw #40,%d0
1f54: 6600 00a0              bnew 0x1ff6
1f58: 2f3c 0001 38a0         movel #80032,%sp@-
1f5e: 2f2e 000c              movel %fp@(12),%sp@-
1f62: 2f2e fffc              movel %fp@(-4),%sp@-
1f66: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
1f6a: 206f 0010              moveal %sp@(16),%a0
1f6e: 226f 0014              moveal %sp@(20),%a1
1f72: d1ef 0018              addal %sp@(24),%a0
1f76: 323c 0018              movew #24,%d1
1f7a: 1019                   moveb %a1@+,%d0
1f7c: b03c 7777              cmpb #119,%d0
1f80: 6702                   beqs 0x1f84
1f82: 1080                   moveb %d0,%a0@
1f84: 5288                   addql #1,%a0
1f86: 1019                   moveb %a1@+,%d0
1f88: b03c 7777              cmpb #119,%d0
1f8c: 6702                   beqs 0x1f90
1f8e: 1080                   moveb %d0,%a0@
1f90: 5288                   addql #1,%a0
1f92: 1019                   moveb %a1@+,%d0
1f94: b03c 7777              cmpb #119,%d0
1f98: 6702                   beqs 0x1f9c
1f9a: 1080                   moveb %d0,%a0@
1f9c: 5288                   addql #1,%a0
1f9e: 1019                   moveb %a1@+,%d0
1fa0: b03c 7777              cmpb #119,%d0
1fa4: 6702                   beqs 0x1fa8
1fa6: 1080                   moveb %d0,%a0@
1fa8: 5288                   addql #1,%a0
1faa: 1019                   moveb %a1@+,%d0
1fac: b03c 7777              cmpb #119,%d0
1fb0: 6702                   beqs 0x1fb4
1fb2: 1080                   moveb %d0,%a0@
1fb4: 5288                   addql #1,%a0
1fb6: 1019                   moveb %a1@+,%d0
1fb8: b03c 7777              cmpb #119,%d0
1fbc: 6702                   beqs 0x1fc0
1fbe: 1080                   moveb %d0,%a0@
1fc0: 5288                   addql #1,%a0
1fc2: 1019                   moveb %a1@+,%d0
1fc4: b03c 7777              cmpb #119,%d0
1fc8: 6702                   beqs 0x1fcc
1fca: 1080                   moveb %d0,%a0@
1fcc: 5288                   addql #1,%a0
1fce: 1019                   moveb %a1@+,%d0
1fd0: b03c 7777              cmpb #119,%d0
1fd4: 6702                   beqs 0x1fd8
1fd6: 1080                   moveb %d0,%a0@
1fd8: 5288                   addql #1,%a0
1fda: 5089                   addql #8,%a1
1fdc: d1fc 0000 00f8         addal #248,%a0
1fe2: 5341                   subqw #1,%d1
1fe4: 6600 ff94              bnew 0x1f7a
1fe8: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
1fec: dffc 0000 000c         addal #12,%sp
1ff2: 6000 014a              braw 0x213e
1ff6: 0c40 0029              cmpiw #41,%d0
1ffa: 6600 00a0              bnew 0x209c
1ffe: 2f3c 0001 40a0         movel #82080,%sp@-
2004: 2f2e 000c              movel %fp@(12),%sp@-
2008: 2f2e fffc              movel %fp@(-4),%sp@-
200c: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
2010: 206f 0010              moveal %sp@(16),%a0
2014: 226f 0014              moveal %sp@(20),%a1
2018: d1ef 0018              addal %sp@(24),%a0
201c: 323c 0010              movew #16,%d1
2020: 1019                   moveb %a1@+,%d0
2022: b03c 7777              cmpb #119,%d0
2026: 6702                   beqs 0x202a
2028: 1080                   moveb %d0,%a0@
202a: 5288                   addql #1,%a0
202c: 1019                   moveb %a1@+,%d0
202e: b03c 7777              cmpb #119,%d0
2032: 6702                   beqs 0x2036
2034: 1080                   moveb %d0,%a0@
2036: 5288                   addql #1,%a0
2038: 1019                   moveb %a1@+,%d0
203a: b03c 7777              cmpb #119,%d0
203e: 6702                   beqs 0x2042
2040: 1080                   moveb %d0,%a0@
2042: 5288                   addql #1,%a0
2044: 1019                   moveb %a1@+,%d0
2046: b03c 7777              cmpb #119,%d0
204a: 6702                   beqs 0x204e
204c: 1080                   moveb %d0,%a0@
204e: 5288                   addql #1,%a0
2050: 1019                   moveb %a1@+,%d0
2052: b03c 7777              cmpb #119,%d0
2056: 6702                   beqs 0x205a
2058: 1080                   moveb %d0,%a0@
205a: 5288                   addql #1,%a0
205c: 1019                   moveb %a1@+,%d0
205e: b03c 7777              cmpb #119,%d0
2062: 6702                   beqs 0x2066
2064: 1080                   moveb %d0,%a0@
2066: 5288                   addql #1,%a0
2068: 1019                   moveb %a1@+,%d0
206a: b03c 7777              cmpb #119,%d0
206e: 6702                   beqs 0x2072
2070: 1080                   moveb %d0,%a0@
2072: 5288                   addql #1,%a0
2074: 1019                   moveb %a1@+,%d0
2076: b03c 7777              cmpb #119,%d0
207a: 6702                   beqs 0x207e
207c: 1080                   moveb %d0,%a0@
207e: 5288                   addql #1,%a0
2080: 5089                   addql #8,%a1
2082: d1fc 0000 00f8         addal #248,%a0
2088: 5341                   subqw #1,%d1
208a: 6600 ff94              bnew 0x2020
208e: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
2092: dffc 0000 000c         addal #12,%sp
2098: 6000 00a4              braw 0x213e
209c: 0c40 002a              cmpiw #42,%d0
20a0: 6600 009c              bnew 0x213e
20a4: 2f3c 0001 6fb0         movel #94128,%sp@-
20aa: 2f2e 000c              movel %fp@(12),%sp@-
20ae: 2f2e fffc              movel %fp@(-4),%sp@-
20b2: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
20b6: 206f 0010              moveal %sp@(16),%a0
20ba: 226f 0014              moveal %sp@(20),%a1
20be: d1ef 0018              addal %sp@(24),%a0
20c2: 323c 0008              movew #8,%d1
20c6: 1019                   moveb %a1@+,%d0
20c8: b03c 7777              cmpb #119,%d0
20cc: 6702                   beqs 0x20d0
20ce: 1080                   moveb %d0,%a0@
20d0: 5288                   addql #1,%a0
20d2: 1019                   moveb %a1@+,%d0
20d4: b03c 7777              cmpb #119,%d0
20d8: 6702                   beqs 0x20dc
20da: 1080                   moveb %d0,%a0@
20dc: 5288                   addql #1,%a0
20de: 1019                   moveb %a1@+,%d0
20e0: b03c 7777              cmpb #119,%d0
20e4: 6702                   beqs 0x20e8
20e6: 1080                   moveb %d0,%a0@
20e8: 5288                   addql #1,%a0
20ea: 1019                   moveb %a1@+,%d0
20ec: b03c 7777              cmpb #119,%d0
20f0: 6702                   beqs 0x20f4
20f2: 1080                   moveb %d0,%a0@
20f4: 5288                   addql #1,%a0
20f6: 1019                   moveb %a1@+,%d0
20f8: b03c 7777              cmpb #119,%d0
20fc: 6702                   beqs 0x2100
20fe: 1080                   moveb %d0,%a0@
2100: 5288                   addql #1,%a0
2102: 1019                   moveb %a1@+,%d0
2104: b03c 7777              cmpb #119,%d0
2108: 6702                   beqs 0x210c
210a: 1080                   moveb %d0,%a0@
210c: 5288                   addql #1,%a0
210e: 1019                   moveb %a1@+,%d0
2110: b03c 7777              cmpb #119,%d0
2114: 6702                   beqs 0x2118
2116: 1080                   moveb %d0,%a0@
2118: 5288                   addql #1,%a0
211a: 1019                   moveb %a1@+,%d0
211c: b03c 7777              cmpb #119,%d0
2120: 6702                   beqs 0x2124
2122: 1080                   moveb %d0,%a0@
2124: 5288                   addql #1,%a0
2126: 5089                   addql #8,%a1
2128: d1fc 0000 00f8         addal #248,%a0
212e: 5341                   subqw #1,%d1
2130: 6600 ff94              bnew 0x20c6
2134: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
2138: dffc 0000 000c         addal #12,%sp
213e: 6000 038e              braw 0x24ce
2142: 0c40 0029              cmpiw #41,%d0
2146: 6600 0386              bnew 0x24ce
214a: 302e 0010              movew %fp@(16),%d0
214e: 0c40 0001              cmpiw #1,%d0
2152: 6d00 008a              bltw 0x21de
2156: 0c40 0027              cmpiw #39,%d0
215a: 6e00 0082              bgtw 0x21de
215e: 302e 0010              movew %fp@(16),%d0
2162: 5340                   subqw #1,%d0
2164: 48c0                   extl %d0
2166: 720b                   moveq #11,%d1
2168: e3a8                   lsll %d1,%d0
216a: 0680 0000 00a4         addil #164,%d0
2170: 2f00                   movel %d0,%sp@-
2172: 2f2e 000c              movel %fp@(12),%sp@-
2176: 2f2e fffc              movel %fp@(-4),%sp@-
217a: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
217e: 206f 0010              moveal %sp@(16),%a0
2182: 226f 0014              moveal %sp@(20),%a1
2186: d1ef 0018              addal %sp@(24),%a0
218a: 323c 0020              movew #32,%d1
218e: 1019                   moveb %a1@+,%d0
2190: b03c 7777              cmpb #119,%d0
2194: 6702                   beqs 0x2198
2196: 1080                   moveb %d0,%a0@
2198: 5288                   addql #1,%a0
219a: 1019                   moveb %a1@+,%d0
219c: b03c 7777              cmpb #119,%d0
21a0: 6702                   beqs 0x21a4
21a2: 1080                   moveb %d0,%a0@
21a4: 5288                   addql #1,%a0
21a6: 1019                   moveb %a1@+,%d0
21a8: b03c 7777              cmpb #119,%d0
21ac: 6702                   beqs 0x21b0
21ae: 1080                   moveb %d0,%a0@
21b0: 5288                   addql #1,%a0
21b2: 1019                   moveb %a1@+,%d0
21b4: b03c 7777              cmpb #119,%d0
21b8: 6702                   beqs 0x21bc
21ba: 1080                   moveb %d0,%a0@
21bc: 5288                   addql #1,%a0
21be: d3fc 0000 000c         addal #12,%a1
21c4: d1fc 0000 00fc         addal #252,%a0
21ca: 5341                   subqw #1,%d1
21cc: 6600 ffc0              bnew 0x218e
21d0: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
21d4: dffc 0000 000c         addal #12,%sp
21da: 6000 02f2              braw 0x24ce
21de: 0c40 005e              cmpiw #94,%d0
21e2: 6600 007c              bnew 0x2260
21e6: 2f3c 0000 00a4         movel #164,%sp@-
21ec: 202e 000c              movel %fp@(12),%d0
21f0: 0680 0000 0180         addil #384,%d0
21f6: 2f00                   movel %d0,%sp@-
21f8: 2f2e fffc              movel %fp@(-4),%sp@-
21fc: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
2200: 206f 0010              moveal %sp@(16),%a0
2204: 226f 0014              moveal %sp@(20),%a1
2208: d1ef 0018              addal %sp@(24),%a0
220c: 323c 0008              movew #8,%d1
2210: 1019                   moveb %a1@+,%d0
2212: b03c 7777              cmpb #119,%d0
2216: 6702                   beqs 0x221a
2218: 1080                   moveb %d0,%a0@
221a: 5288                   addql #1,%a0
221c: 1019                   moveb %a1@+,%d0
221e: b03c 7777              cmpb #119,%d0
2222: 6702                   beqs 0x2226
2224: 1080                   moveb %d0,%a0@
2226: 5288                   addql #1,%a0
2228: 1019                   moveb %a1@+,%d0
222a: b03c 7777              cmpb #119,%d0
222e: 6702                   beqs 0x2232
2230: 1080                   moveb %d0,%a0@
2232: 5288                   addql #1,%a0
2234: 1019                   moveb %a1@+,%d0
2236: b03c 7777              cmpb #119,%d0
223a: 6702                   beqs 0x223e
223c: 1080                   moveb %d0,%a0@
223e: 5288                   addql #1,%a0
2240: d3fc 0000 000c         addal #12,%a1
2246: d1fc 0000 00fc         addal #252,%a0
224c: 5341                   subqw #1,%d1
224e: 6600 ffc0              bnew 0x2210
2252: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
2256: dffc 0000 000c         addal #12,%sp
225c: 6000 0270              braw 0x24ce
2260: 0c40 005f              cmpiw #95,%d0
2264: 6600 007c              bnew 0x22e2
2268: 2f3c 0000 00a4         movel #164,%sp@-
226e: 202e 000c              movel %fp@(12),%d0
2272: 0680 0000 0100         addil #256,%d0
2278: 2f00                   movel %d0,%sp@-
227a: 2f2e fffc              movel %fp@(-4),%sp@-
227e: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
2282: 206f 0010              moveal %sp@(16),%a0
2286: 226f 0014              moveal %sp@(20),%a1
228a: d1ef 0018              addal %sp@(24),%a0
228e: 323c 0010              movew #16,%d1
2292: 1019                   moveb %a1@+,%d0
2294: b03c 7777              cmpb #119,%d0
2298: 6702                   beqs 0x229c
229a: 1080                   moveb %d0,%a0@
229c: 5288                   addql #1,%a0
229e: 1019                   moveb %a1@+,%d0
22a0: b03c 7777              cmpb #119,%d0
22a4: 6702                   beqs 0x22a8
22a6: 1080                   moveb %d0,%a0@
22a8: 5288                   addql #1,%a0
22aa: 1019                   moveb %a1@+,%d0
22ac: b03c 7777              cmpb #119,%d0
22b0: 6702                   beqs 0x22b4
22b2: 1080                   moveb %d0,%a0@
22b4: 5288                   addql #1,%a0
22b6: 1019                   moveb %a1@+,%d0
22b8: b03c 7777              cmpb #119,%d0
22bc: 6702                   beqs 0x22c0
22be: 1080                   moveb %d0,%a0@
22c0: 5288                   addql #1,%a0
22c2: d3fc 0000 000c         addal #12,%a1
22c8: d1fc 0000 00fc         addal #252,%a0
22ce: 5341                   subqw #1,%d1
22d0: 6600 ffc0              bnew 0x2292
22d4: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
22d8: dffc 0000 000c         addal #12,%sp
22de: 6000 01ee              braw 0x24ce
22e2: 0c40 0000              cmpiw #0,%d0
22e6: 6600 007c              bnew 0x2364
22ea: 2f3c 0000 00a4         movel #164,%sp@-
22f0: 202e 000c              movel %fp@(12),%d0
22f4: 0680 0000 0080         addil #128,%d0
22fa: 2f00                   movel %d0,%sp@-
22fc: 2f2e fffc              movel %fp@(-4),%sp@-
2300: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
2304: 206f 0010              moveal %sp@(16),%a0
2308: 226f 0014              moveal %sp@(20),%a1
230c: d1ef 0018              addal %sp@(24),%a0
2310: 323c 0018              movew #24,%d1
2314: 1019                   moveb %a1@+,%d0
2316: b03c 7777              cmpb #119,%d0
231a: 6702                   beqs 0x231e
231c: 1080                   moveb %d0,%a0@
231e: 5288                   addql #1,%a0
2320: 1019                   moveb %a1@+,%d0
2322: b03c 7777              cmpb #119,%d0
2326: 6702                   beqs 0x232a
2328: 1080                   moveb %d0,%a0@
232a: 5288                   addql #1,%a0
232c: 1019                   moveb %a1@+,%d0
232e: b03c 7777              cmpb #119,%d0
2332: 6702                   beqs 0x2336
2334: 1080                   moveb %d0,%a0@
2336: 5288                   addql #1,%a0
2338: 1019                   moveb %a1@+,%d0
233a: b03c 7777              cmpb #119,%d0
233e: 6702                   beqs 0x2342
2340: 1080                   moveb %d0,%a0@
2342: 5288                   addql #1,%a0
2344: d3fc 0000 000c         addal #12,%a1
234a: d1fc 0000 00fc         addal #252,%a0
2350: 5341                   subqw #1,%d1
2352: 6600 ffc0              bnew 0x2314
2356: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
235a: dffc 0000 000c         addal #12,%sp
2360: 6000 016c              braw 0x24ce
2364: 0c40 0028              cmpiw #40,%d0
2368: 6600 0074              bnew 0x23de
236c: 2f3c 0001 38a4         movel #80036,%sp@-
2372: 2f2e 000c              movel %fp@(12),%sp@-
2376: 2f2e fffc              movel %fp@(-4),%sp@-
237a: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
237e: 206f 0010              moveal %sp@(16),%a0
2382: 226f 0014              moveal %sp@(20),%a1
2386: d1ef 0018              addal %sp@(24),%a0
238a: 323c 0018              movew #24,%d1
238e: 1019                   moveb %a1@+,%d0
2390: b03c 7777              cmpb #119,%d0
2394: 6702                   beqs 0x2398
2396: 1080                   moveb %d0,%a0@
2398: 5288                   addql #1,%a0
239a: 1019                   moveb %a1@+,%d0
239c: b03c 7777              cmpb #119,%d0
23a0: 6702                   beqs 0x23a4
23a2: 1080                   moveb %d0,%a0@
23a4: 5288                   addql #1,%a0
23a6: 1019                   moveb %a1@+,%d0
23a8: b03c 7777              cmpb #119,%d0
23ac: 6702                   beqs 0x23b0
23ae: 1080                   moveb %d0,%a0@
23b0: 5288                   addql #1,%a0
23b2: 1019                   moveb %a1@+,%d0
23b4: b03c 7777              cmpb #119,%d0
23b8: 6702                   beqs 0x23bc
23ba: 1080                   moveb %d0,%a0@
23bc: 5288                   addql #1,%a0
23be: d3fc 0000 000c         addal #12,%a1
23c4: d1fc 0000 00fc         addal #252,%a0
23ca: 5341                   subqw #1,%d1
23cc: 6600 ffc0              bnew 0x238e
23d0: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
23d4: dffc 0000 000c         addal #12,%sp
23da: 6000 00f2              braw 0x24ce
23de: 0c40 0029              cmpiw #41,%d0
23e2: 6600 0074              bnew 0x2458
23e6: 2f3c 0001 40a4         movel #82084,%sp@-
23ec: 2f2e 000c              movel %fp@(12),%sp@-
23f0: 2f2e fffc              movel %fp@(-4),%sp@-
23f4: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
23f8: 206f 0010              moveal %sp@(16),%a0
23fc: 226f 0014              moveal %sp@(20),%a1
2400: d1ef 0018              addal %sp@(24),%a0
2404: 323c 0010              movew #16,%d1
2408: 1019                   moveb %a1@+,%d0
240a: b03c 7777              cmpb #119,%d0
240e: 6702                   beqs 0x2412
2410: 1080                   moveb %d0,%a0@
2412: 5288                   addql #1,%a0
2414: 1019                   moveb %a1@+,%d0
2416: b03c 7777              cmpb #119,%d0
241a: 6702                   beqs 0x241e
241c: 1080                   moveb %d0,%a0@
241e: 5288                   addql #1,%a0
2420: 1019                   moveb %a1@+,%d0
2422: b03c 7777              cmpb #119,%d0
2426: 6702                   beqs 0x242a
2428: 1080                   moveb %d0,%a0@
242a: 5288                   addql #1,%a0
242c: 1019                   moveb %a1@+,%d0
242e: b03c 7777              cmpb #119,%d0
2432: 6702                   beqs 0x2436
2434: 1080                   moveb %d0,%a0@
2436: 5288                   addql #1,%a0
2438: d3fc 0000 000c         addal #12,%a1
243e: d1fc 0000 00fc         addal #252,%a0
2444: 5341                   subqw #1,%d1
2446: 6600 ffc0              bnew 0x2408
244a: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
244e: dffc 0000 000c         addal #12,%sp
2454: 6000 0078              braw 0x24ce
2458: 0c40 002a              cmpiw #42,%d0
245c: 6600 0070              bnew 0x24ce
2460: 2f3c 0001 6fb4         movel #94132,%sp@-
2466: 2f2e 000c              movel %fp@(12),%sp@-
246a: 2f2e fffc              movel %fp@(-4),%sp@-
246e: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
2472: 206f 0010              moveal %sp@(16),%a0
2476: 226f 0014              moveal %sp@(20),%a1
247a: d1ef 0018              addal %sp@(24),%a0
247e: 323c 0008              movew #8,%d1
2482: 1019                   moveb %a1@+,%d0
2484: b03c 7777              cmpb #119,%d0
2488: 6702                   beqs 0x248c
248a: 1080                   moveb %d0,%a0@
248c: 5288                   addql #1,%a0
248e: 1019                   moveb %a1@+,%d0
2490: b03c 7777              cmpb #119,%d0
2494: 6702                   beqs 0x2498
2496: 1080                   moveb %d0,%a0@
2498: 5288                   addql #1,%a0
249a: 1019                   moveb %a1@+,%d0
249c: b03c 7777              cmpb #119,%d0
24a0: 6702                   beqs 0x24a4
24a2: 1080                   moveb %d0,%a0@
24a4: 5288                   addql #1,%a0
24a6: 1019                   moveb %a1@+,%d0
24a8: b03c 7777              cmpb #119,%d0
24ac: 6702                   beqs 0x24b0
24ae: 1080                   moveb %d0,%a0@
24b0: 5288                   addql #1,%a0
24b2: d3fc 0000 000c         addal #12,%a1
24b8: d1fc 0000 00fc         addal #252,%a0
24be: 5341                   subqw #1,%d1
24c0: 6600 ffc0              bnew 0x2482
24c4: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
24c8: dffc 0000 000c         addal #12,%sp
24ce: 4e5e                   unlk %fp
24d0: 205f                   moveal %sp@+,%a0
24d2: 4fef 000c              lea %sp@(12),%sp
24d6: 4ed0                   jmp %a0@