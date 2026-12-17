; CODE 5  size 2124  MacsBug names: 0010(fn ends)=LOADSCRO
0004: 0000 0000              orib #0,%d0

; ===== entry JT[66] A5+562 =====
0008: 4e56 0000              linkw %fp,#0
000c: 4e5e                   unlk %fp
000e: 4e75                   rts
0010: cc4f                   .short 0xcc4f
0012: 4144                   .short 0x4144
0014: 5343                   subqw #1,%d3
0016: 524f                   addqw #1,%sp
0018: 0000 0000              orib #0,%d0

; ===== entry JT[65] A5+554 =====
001c: 4e56 ffd8              linkw %fp,#-40
0020: 4a2d a1ad              tstb %a5@(-24147)
0024: 6700 0202              beqw 0x228
0028: 42ae fffc              clrl %fp@(-4)
002c: 42ae fff8              clrl %fp@(-8)
0030: 4a6e 000a              tstw %fp@(10)
0034: 6c00 0016              bgew 0x4c
0038: 302e 000a              movew %fp@(10),%d0
003c: 48c0                   extl %d0
003e: 222e fff8              movel %fp@(-8),%d1
0042: 9280                   subl %d0,%d1
0044: 2d41 fff8              movel %d1,%fp@(-8)
0048: 6000 0010              braw 0x5a
004c: 302e 000a              movew %fp@(10),%d0
0050: 48c0                   extl %d0
0052: d0ae fff8              addl %fp@(-8),%d0
0056: 2d40 fffc              movel %d0,%fp@(-4)
005a: 4a6e 0008              tstw %fp@(8)
005e: 6c00 001a              bgew 0x7a
0062: 302e 0008              movew %fp@(8),%d0
0066: 7209                   moveq #9,%d1
0068: e368                   lslw %d1,%d0
006a: 48c0                   extl %d0
006c: 222e fff8              movel %fp@(-8),%d1
0070: 9280                   subl %d0,%d1
0072: 2d41 fff8              movel %d1,%fp@(-8)
0076: 6000 0014              braw 0x8c
007a: 302e 0008              movew %fp@(8),%d0
007e: 7209                   moveq #9,%d1
0080: e368                   lslw %d1,%d0
0082: 48c0                   extl %d0
0084: d0ae fffc              addl %fp@(-4),%d0
0088: 2d40 fffc              movel %d0,%fp@(-4)
008c: 302e 0008              movew %fp@(8),%d0
0090: 4a40                   tstw %d0
0092: 6a02                   bpls 0x96
0094: 4440                   negw %d0
0096: e748                   lslw #3,%d0
0098: 323c 0150              movew #336,%d1
009c: 9240                   subw %d0,%d1
009e: 48c1                   extl %d1
00a0: 2d41 fff4              movel %d1,%fp@(-12)
00a4: 302e 000a              movew %fp@(10),%d0
00a8: 4a40                   tstw %d0
00aa: 6a02                   bpls 0xae
00ac: 4440                   negw %d0
00ae: 0c40 0000              cmpiw #0,%d0
00b2: 6600 005e              bnew 0x112
00b6: 202d a1ca              movel %a5@(-24118),%d0
00ba: d0ae fffc              addl %fp@(-4),%d0
00be: 2f00                   movel %d0,%sp@-
00c0: 202d a1ce              movel %a5@(-24114),%d0
00c4: d0ae fff8              addl %fp@(-8),%d0
00c8: 2f00                   movel %d0,%sp@-
00ca: 2f2e fff4              movel %fp@(-12),%sp@-
00ce: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
00d2: 202f 0010              movel %sp@(16),%d0
00d6: 206f 0014              moveal %sp@(20),%a0
00da: 226f 0018              moveal %sp@(24),%a1
00de: 20d9                   movel %a1@+,%a0@+
00e0: 20d9                   movel %a1@+,%a0@+
00e2: 20d9                   movel %a1@+,%a0@+
00e4: 20d9                   movel %a1@+,%a0@+
00e6: 20d9                   movel %a1@+,%a0@+
00e8: 20d9                   movel %a1@+,%a0@+
00ea: 20d9                   movel %a1@+,%a0@+
00ec: 20d9                   movel %a1@+,%a0@+
00ee: 20d9                   movel %a1@+,%a0@+
00f0: 20d9                   movel %a1@+,%a0@+
00f2: 30d9                   movew %a1@+,%a0@+
00f4: d1fc 0000 0016         addal #22,%a0
00fa: d3fc 0000 0016         addal #22,%a1
0100: 5380                   subql #1,%d0
0102: 66da                   bnes 0xde
0104: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
0108: dffc 0000 000c         addal #12,%sp
010e: 6000 0114              braw 0x224
0112: 0c40 0001              cmpiw #1,%d0
0116: 6600 009a              bnew 0x1b2
011a: 202d a1ca              movel %a5@(-24118),%d0
011e: d0ae fffc              addl %fp@(-4),%d0
0122: 2f00                   movel %d0,%sp@-
0124: 202d a1ce              movel %a5@(-24114),%d0
0128: d0ae fff8              addl %fp@(-8),%d0
012c: 2f00                   movel %d0,%sp@-
012e: 2f2e fff4              movel %fp@(-12),%sp@-
0132: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
0136: 202f 0010              movel %sp@(16),%d0
013a: 206f 0014              moveal %sp@(20),%a0
013e: 226f 0018              moveal %sp@(24),%a1
0142: 10d9                   moveb %a1@+,%a0@+
0144: 10d9                   moveb %a1@+,%a0@+
0146: 10d9                   moveb %a1@+,%a0@+
0148: 10d9                   moveb %a1@+,%a0@+
014a: 10d9                   moveb %a1@+,%a0@+
014c: 10d9                   moveb %a1@+,%a0@+
014e: 10d9                   moveb %a1@+,%a0@+
0150: 10d9                   moveb %a1@+,%a0@+
0152: 10d9                   moveb %a1@+,%a0@+
0154: 10d9                   moveb %a1@+,%a0@+
0156: 10d9                   moveb %a1@+,%a0@+
0158: 10d9                   moveb %a1@+,%a0@+
015a: 10d9                   moveb %a1@+,%a0@+
015c: 10d9                   moveb %a1@+,%a0@+
015e: 10d9                   moveb %a1@+,%a0@+
0160: 10d9                   moveb %a1@+,%a0@+
0162: 10d9                   moveb %a1@+,%a0@+
0164: 10d9                   moveb %a1@+,%a0@+
0166: 10d9                   moveb %a1@+,%a0@+
0168: 10d9                   moveb %a1@+,%a0@+
016a: 10d9                   moveb %a1@+,%a0@+
016c: 10d9                   moveb %a1@+,%a0@+
016e: 10d9                   moveb %a1@+,%a0@+
0170: 10d9                   moveb %a1@+,%a0@+
0172: 10d9                   moveb %a1@+,%a0@+
0174: 10d9                   moveb %a1@+,%a0@+
0176: 10d9                   moveb %a1@+,%a0@+
0178: 10d9                   moveb %a1@+,%a0@+
017a: 10d9                   moveb %a1@+,%a0@+
017c: 10d9                   moveb %a1@+,%a0@+
017e: 10d9                   moveb %a1@+,%a0@+
0180: 10d9                   moveb %a1@+,%a0@+
0182: 10d9                   moveb %a1@+,%a0@+
0184: 10d9                   moveb %a1@+,%a0@+
0186: 10d9                   moveb %a1@+,%a0@+
0188: 10d9                   moveb %a1@+,%a0@+
018a: 10d9                   moveb %a1@+,%a0@+
018c: 10d9                   moveb %a1@+,%a0@+
018e: 10d9                   moveb %a1@+,%a0@+
0190: 10d9                   moveb %a1@+,%a0@+
0192: 10d9                   moveb %a1@+,%a0@+
0194: d1fc 0000 0017         addal #23,%a0
019a: d3fc 0000 0017         addal #23,%a1
01a0: 5380                   subql #1,%d0
01a2: 669e                   bnes 0x142
01a4: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
01a8: dffc 0000 000c         addal #12,%sp
01ae: 6000 0074              braw 0x224
01b2: 0c40 0002              cmpiw #2,%d0
01b6: 6600 006c              bnew 0x224
01ba: 202d a1ca              movel %a5@(-24118),%d0
01be: d0ae fffc              addl %fp@(-4),%d0
01c2: 2f00                   movel %d0,%sp@-
01c4: 202d a1ce              movel %a5@(-24114),%d0
01c8: d0ae fff8              addl %fp@(-8),%d0
01cc: 2f00                   movel %d0,%sp@-
01ce: 2f2e fff4              movel %fp@(-12),%sp@-
01d2: 48e7 c0c0              moveml %d0-%d1/%a0-%a1,%sp@-
01d6: 202f 0010              movel %sp@(16),%d0
01da: 206f 0014              moveal %sp@(20),%a0
01de: 226f 0018              moveal %sp@(24),%a1
01e2: 30d9                   movew %a1@+,%a0@+
01e4: 30d9                   movew %a1@+,%a0@+
01e6: 30d9                   movew %a1@+,%a0@+
01e8: 30d9                   movew %a1@+,%a0@+
01ea: 30d9                   movew %a1@+,%a0@+
01ec: 30d9                   movew %a1@+,%a0@+
01ee: 30d9                   movew %a1@+,%a0@+
01f0: 30d9                   movew %a1@+,%a0@+
01f2: 30d9                   movew %a1@+,%a0@+
01f4: 30d9                   movew %a1@+,%a0@+
01f6: 30d9                   movew %a1@+,%a0@+
01f8: 30d9                   movew %a1@+,%a0@+
01fa: 30d9                   movew %a1@+,%a0@+
01fc: 30d9                   movew %a1@+,%a0@+
01fe: 30d9                   movew %a1@+,%a0@+
0200: 30d9                   movew %a1@+,%a0@+
0202: 30d9                   movew %a1@+,%a0@+
0204: 30d9                   movew %a1@+,%a0@+
0206: 30d9                   movew %a1@+,%a0@+
0208: 30d9                   movew %a1@+,%a0@+
020a: d1fc 0000 0018         addal #24,%a0
0210: d3fc 0000 0018         addal #24,%a1
0216: 5380                   subql #1,%d0
0218: 66c8                   bnes 0x1e2
021a: 4cdf 0303              moveml %sp@+,%d0-%d1/%a0-%a1
021e: dffc 0000 000c         addal #12,%sp
0224: 6000 00d0              braw 0x2f6
0228: 486e ffe0              pea %fp@(-32)
022c: 4267                   clrw %sp@-
022e: 4267                   clrw %sp@-
0230: 3f3c 0150              movew #336,%sp@-
0234: 3f3c 0150              movew #336,%sp@-
0238: a8a7                   TRAP _SetRect
023a: 486e ffd8              pea %fp@(-40)
023e: 4267                   clrw %sp@-
0240: 4267                   clrw %sp@-
0242: 3f3c 0150              movew #336,%sp@-
0246: 3f3c 0150              movew #336,%sp@-
024a: a8a7                   TRAP _SetRect
024c: 4a6e 000a              tstw %fp@(10)
0250: 6f00 0024              blew 0x276
0254: 302e 000a              movew %fp@(10),%d0
0258: e748                   lslw #3,%d0
025a: d06e ffe2              addw %fp@(-30),%d0
025e: 3d40 ffe2              movew %d0,%fp@(-30)
0262: 302e 000a              movew %fp@(10),%d0
0266: e748                   lslw #3,%d0
0268: 322e ffde              movew %fp@(-34),%d1
026c: 9240                   subw %d0,%d1
026e: 3d41 ffde              movew %d1,%fp@(-34)
0272: 6000 0020              braw 0x294
0276: 302e 000a              movew %fp@(10),%d0
027a: e748                   lslw #3,%d0
027c: d06e ffe6              addw %fp@(-26),%d0
0280: 3d40 ffe6              movew %d0,%fp@(-26)
0284: 302e 000a              movew %fp@(10),%d0
0288: e748                   lslw #3,%d0
028a: 322e ffda              movew %fp@(-38),%d1
028e: 9240                   subw %d0,%d1
0290: 3d41 ffda              movew %d1,%fp@(-38)
0294: 4a6e 0008              tstw %fp@(8)
0298: 6f00 0024              blew 0x2be
029c: 302e 0008              movew %fp@(8),%d0
02a0: e748                   lslw #3,%d0
02a2: d06e ffe0              addw %fp@(-32),%d0
02a6: 3d40 ffe0              movew %d0,%fp@(-32)
02aa: 302e 0008              movew %fp@(8),%d0
02ae: e748                   lslw #3,%d0
02b0: 322e ffdc              movew %fp@(-36),%d1
02b4: 9240                   subw %d0,%d1
02b6: 3d41 ffdc              movew %d1,%fp@(-36)
02ba: 6000 0020              braw 0x2dc
02be: 302e 0008              movew %fp@(8),%d0
02c2: e748                   lslw #3,%d0
02c4: d06e ffe4              addw %fp@(-28),%d0
02c8: 3d40 ffe4              movew %d0,%fp@(-28)
02cc: 302e 0008              movew %fp@(8),%d0
02d0: e748                   lslw #3,%d0
02d2: 322e ffd8              movew %fp@(-40),%d1
02d6: 9240                   subw %d0,%d1
02d8: 3d41 ffd8              movew %d1,%fp@(-40)
02dc: 206d a1d2              moveal %a5@(-24110),%a0
02e0: 4868 0002              pea %a0@(2)
02e4: 486d a1bc              pea %a5@(-24132)
02e8: 486e ffe0              pea %fp@(-32)
02ec: 486e ffd8              pea %fp@(-40)
02f0: 4267                   clrw %sp@-
02f2: 42a7                   clrl %sp@-
02f4: a8ec                   TRAP _CopyBits
02f6: 4a6e 000a              tstw %fp@(10)
02fa: 6c00 0138              bgew 0x434
02fe: 302d ac04              movew %a5@(-21500),%d0
0302: e348                   lslw #1,%d0
0304: 41ed ae4c              lea %a5@(-20916),%a0
0308: 3d70 0000 fff2         movew %a0@(0,%d0:w),%fp@(-14)
030e: 302e fff2              movew %fp@(-14),%d0
0312: e348                   lslw #1,%d0
0314: 41ed af0c              lea %a5@(-20724),%a0
0318: 3d70 0000 ffee         movew %a0@(0,%d0:w),%fp@(-18)
031e: 302d ac02              movew %a5@(-21502),%d0
0322: e348                   lslw #1,%d0
0324: 41ed ae4c              lea %a5@(-20916),%a0
0328: 3d70 0000 fff0         movew %a0@(0,%d0:w),%fp@(-16)
032e: 2f07                   movel %d7,%sp@-
0330: 302e fff0              movew %fp@(-16),%d0
0334: 0640 000e              addiw #14,%d0
0338: 322e fff0              movew %fp@(-16),%d1
033c: 3e00                   movew %d0,%d7
033e: 9e41                   subw %d1,%d7
0340: 6d00 004c              bltw 0x38e
0344: 3d41 ffe8              movew %d1,%fp@(-24)
0348: 3f2e ffee              movew %fp@(-18),%sp@-
034c: 302e ffe8              movew %fp@(-24),%d0
0350: 0240 001f              andiw #31,%d0
0354: e348                   lslw #1,%d0
0356: 41ed af0c              lea %a5@(-20724),%a0
035a: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
035e: 302e fff2              movew %fp@(-14),%d0
0362: eb48                   lslw #5,%d0
0364: 322e ffe8              movew %fp@(-24),%d1
0368: 0241 001f              andiw #31,%d1
036c: d041                   addw %d1,%d0
036e: 41ed fa3e              lea %a5@(-1474),%a0
0372: 1230 0000              moveb %a0@(0,%d0:w),%d1
0376: 4881                   extw %d1
0378: e549                   lslw #2,%d1
037a: 41ed aaf6              lea %a5@(-21770),%a0
037e: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
0382: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
0386: 526e ffe8              addqw #1,%fp@(-24)
038a: 51cf ffbc              dbf %d7,0x348
038e: 2e1f                   movel %sp@+,%d7
0390: 302d ac04              movew %a5@(-21500),%d0
0394: 48c0                   extl %d0
0396: 81fc 0003              divsw #3,%d0
039a: 4840                   swap %d0
039c: 0c40 0002              cmpiw #2,%d0
03a0: 6600 0092              bnew 0x434
03a4: 302e fff2              movew %fp@(-14),%d0
03a8: 5240                   addqw #1,%d0
03aa: 0240 001f              andiw #31,%d0
03ae: 3d40 fff2              movew %d0,%fp@(-14)
03b2: 302e fff2              movew %fp@(-14),%d0
03b6: e348                   lslw #1,%d0
03b8: 41ed af0c              lea %a5@(-20724),%a0
03bc: 3d70 0000 ffee         movew %a0@(0,%d0:w),%fp@(-18)
03c2: 302d ac02              movew %a5@(-21502),%d0
03c6: e348                   lslw #1,%d0
03c8: 41ed ae4c              lea %a5@(-20916),%a0
03cc: 3d70 0000 fff0         movew %a0@(0,%d0:w),%fp@(-16)
03d2: 2f07                   movel %d7,%sp@-
03d4: 302e fff0              movew %fp@(-16),%d0
03d8: 0640 000e              addiw #14,%d0
03dc: 322e fff0              movew %fp@(-16),%d1
03e0: 3e00                   movew %d0,%d7
03e2: 9e41                   subw %d1,%d7
03e4: 6d00 004c              bltw 0x432
03e8: 3d41 ffe8              movew %d1,%fp@(-24)
03ec: 3f2e ffee              movew %fp@(-18),%sp@-
03f0: 302e ffe8              movew %fp@(-24),%d0
03f4: 0240 001f              andiw #31,%d0
03f8: e348                   lslw #1,%d0
03fa: 41ed af0c              lea %a5@(-20724),%a0
03fe: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0402: 302e fff2              movew %fp@(-14),%d0
0406: eb48                   lslw #5,%d0
0408: 322e ffe8              movew %fp@(-24),%d1
040c: 0241 001f              andiw #31,%d1
0410: d041                   addw %d1,%d0
0412: 41ed fa3e              lea %a5@(-1474),%a0
0416: 1230 0000              moveb %a0@(0,%d0:w),%d1
041a: 4881                   extw %d1
041c: e549                   lslw #2,%d1
041e: 41ed aaf6              lea %a5@(-21770),%a0
0422: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
0426: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
042a: 526e ffe8              addqw #1,%fp@(-24)
042e: 51cf ffbc              dbf %d7,0x3ec
0432: 2e1f                   movel %sp@+,%d7
0434: 4a6e 000a              tstw %fp@(10)
0438: 6f00 0168              blew 0x5a2
043c: 302d ac04              movew %a5@(-21500),%d0
0440: 48c0                   extl %d0
0442: 81fc 0003              divsw #3,%d0
0446: 4840                   swap %d0
0448: 0c40 0002              cmpiw #2,%d0
044c: 6c00 00a2              bgew 0x4f0
0450: 302d ac04              movew %a5@(-21500),%d0
0454: 0640 0027              addiw #39,%d0
0458: e348                   lslw #1,%d0
045a: 41ed acca              lea %a5@(-21302),%a0
045e: 3230 0000              movew %a0@(0,%d0:w),%d1
0462: e349                   lslw #1,%d1
0464: 41ed ae4c              lea %a5@(-20916),%a0
0468: 3d70 1000 fff2         movew %a0@(0,%d1:w),%fp@(-14)
046e: 302e fff2              movew %fp@(-14),%d0
0472: e348                   lslw #1,%d0
0474: 41ed af0c              lea %a5@(-20724),%a0
0478: 3d70 0000 ffee         movew %a0@(0,%d0:w),%fp@(-18)
047e: 302d ac02              movew %a5@(-21502),%d0
0482: e348                   lslw #1,%d0
0484: 41ed ae4c              lea %a5@(-20916),%a0
0488: 3d70 0000 fff0         movew %a0@(0,%d0:w),%fp@(-16)
048e: 2f07                   movel %d7,%sp@-
0490: 302e fff0              movew %fp@(-16),%d0
0494: 0640 000e              addiw #14,%d0
0498: 322e fff0              movew %fp@(-16),%d1
049c: 3e00                   movew %d0,%d7
049e: 9e41                   subw %d1,%d7
04a0: 6d00 004c              bltw 0x4ee
04a4: 3d41 ffe8              movew %d1,%fp@(-24)
04a8: 3f2e ffee              movew %fp@(-18),%sp@-
04ac: 302e ffe8              movew %fp@(-24),%d0
04b0: 0240 001f              andiw #31,%d0
04b4: e348                   lslw #1,%d0
04b6: 41ed af0c              lea %a5@(-20724),%a0
04ba: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
04be: 302e fff2              movew %fp@(-14),%d0
04c2: eb48                   lslw #5,%d0
04c4: 322e ffe8              movew %fp@(-24),%d1
04c8: 0241 001f              andiw #31,%d1
04cc: d041                   addw %d1,%d0
04ce: 41ed fa3e              lea %a5@(-1474),%a0
04d2: 1230 0000              moveb %a0@(0,%d0:w),%d1
04d6: 4881                   extw %d1
04d8: e549                   lslw #2,%d1
04da: 41ed aaf6              lea %a5@(-21770),%a0
04de: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
04e2: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
04e6: 526e ffe8              addqw #1,%fp@(-24)
04ea: 51cf ffbc              dbf %d7,0x4a8
04ee: 2e1f                   movel %sp@+,%d7
04f0: 302d ac04              movew %a5@(-21500),%d0
04f4: 48c0                   extl %d0
04f6: 81fc 0003              divsw #3,%d0
04fa: 4840                   swap %d0
04fc: 4a40                   tstw %d0
04fe: 6f00 00a2              blew 0x5a2
0502: 302d ac04              movew %a5@(-21500),%d0
0506: 0640 002a              addiw #42,%d0
050a: e348                   lslw #1,%d0
050c: 41ed acca              lea %a5@(-21302),%a0
0510: 3230 0000              movew %a0@(0,%d0:w),%d1
0514: e349                   lslw #1,%d1
0516: 41ed ae4c              lea %a5@(-20916),%a0
051a: 3d70 1000 fff2         movew %a0@(0,%d1:w),%fp@(-14)
0520: 302e fff2              movew %fp@(-14),%d0
0524: e348                   lslw #1,%d0
0526: 41ed af0c              lea %a5@(-20724),%a0
052a: 3d70 0000 ffee         movew %a0@(0,%d0:w),%fp@(-18)
0530: 302d ac02              movew %a5@(-21502),%d0
0534: e348                   lslw #1,%d0
0536: 41ed ae4c              lea %a5@(-20916),%a0
053a: 3d70 0000 fff0         movew %a0@(0,%d0:w),%fp@(-16)
0540: 2f07                   movel %d7,%sp@-
0542: 302e fff0              movew %fp@(-16),%d0
0546: 0640 000e              addiw #14,%d0
054a: 322e fff0              movew %fp@(-16),%d1
054e: 3e00                   movew %d0,%d7
0550: 9e41                   subw %d1,%d7
0552: 6d00 004c              bltw 0x5a0
0556: 3d41 ffe8              movew %d1,%fp@(-24)
055a: 3f2e ffee              movew %fp@(-18),%sp@-
055e: 302e ffe8              movew %fp@(-24),%d0
0562: 0240 001f              andiw #31,%d0
0566: e348                   lslw #1,%d0
0568: 41ed af0c              lea %a5@(-20724),%a0
056c: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0570: 302e fff2              movew %fp@(-14),%d0
0574: eb48                   lslw #5,%d0
0576: 322e ffe8              movew %fp@(-24),%d1
057a: 0241 001f              andiw #31,%d1
057e: d041                   addw %d1,%d0
0580: 41ed fa3e              lea %a5@(-1474),%a0
0584: 1230 0000              moveb %a0@(0,%d0:w),%d1
0588: 4881                   extw %d1
058a: e549                   lslw #2,%d1
058c: 41ed aaf6              lea %a5@(-21770),%a0
0590: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
0594: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
0598: 526e ffe8              addqw #1,%fp@(-24)
059c: 51cf ffbc              dbf %d7,0x55a
05a0: 2e1f                   movel %sp@+,%d7
05a2: 4a6e 0008              tstw %fp@(8)
05a6: 6c00 0128              bgew 0x6d0
05aa: 302d ac04              movew %a5@(-21500),%d0
05ae: e348                   lslw #1,%d0
05b0: 41ed ae4c              lea %a5@(-20916),%a0
05b4: 3d70 0000 fff2         movew %a0@(0,%d0:w),%fp@(-14)
05ba: 302d ac02              movew %a5@(-21502),%d0
05be: e348                   lslw #1,%d0
05c0: 41ed ae4c              lea %a5@(-20916),%a0
05c4: 3d70 0000 fff0         movew %a0@(0,%d0:w),%fp@(-16)
05ca: 302e fff0              movew %fp@(-16),%d0
05ce: e348                   lslw #1,%d0
05d0: 41ed af0c              lea %a5@(-20724),%a0
05d4: 3d70 0000 ffec         movew %a0@(0,%d0:w),%fp@(-20)
05da: 2f07                   movel %d7,%sp@-
05dc: 302e fff2              movew %fp@(-14),%d0
05e0: 0640 000e              addiw #14,%d0
05e4: 322e fff2              movew %fp@(-14),%d1
05e8: 3e00                   movew %d0,%d7
05ea: 9e41                   subw %d1,%d7
05ec: 6d00 004c              bltw 0x63a
05f0: 3d41 ffea              movew %d1,%fp@(-22)
05f4: 302e ffea              movew %fp@(-22),%d0
05f8: 0240 001f              andiw #31,%d0
05fc: e348                   lslw #1,%d0
05fe: 41ed af0c              lea %a5@(-20724),%a0
0602: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0606: 3f2e ffec              movew %fp@(-20),%sp@-
060a: 302e ffea              movew %fp@(-22),%d0
060e: 0240 001f              andiw #31,%d0
0612: eb48                   lslw #5,%d0
0614: 322e fff0              movew %fp@(-16),%d1
0618: d041                   addw %d1,%d0
061a: 41ed fa3e              lea %a5@(-1474),%a0
061e: 1230 0000              moveb %a0@(0,%d0:w),%d1
0622: 4881                   extw %d1
0624: e549                   lslw #2,%d1
0626: 41ed aaf6              lea %a5@(-21770),%a0
062a: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
062e: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
0632: 526e ffea              addqw #1,%fp@(-22)
0636: 51cf ffbc              dbf %d7,0x5f4
063a: 2e1f                   movel %sp@+,%d7
063c: 302d ac02              movew %a5@(-21502),%d0
0640: 48c0                   extl %d0
0642: 81fc 0003              divsw #3,%d0
0646: 4840                   swap %d0
0648: 0c40 0002              cmpiw #2,%d0
064c: 6600 0082              bnew 0x6d0
0650: 302e fff0              movew %fp@(-16),%d0
0654: 5240                   addqw #1,%d0
0656: 0240 001f              andiw #31,%d0
065a: 3d40 fff0              movew %d0,%fp@(-16)
065e: 302e fff0              movew %fp@(-16),%d0
0662: e348                   lslw #1,%d0
0664: 41ed af0c              lea %a5@(-20724),%a0
0668: 3d70 0000 ffec         movew %a0@(0,%d0:w),%fp@(-20)
066e: 2f07                   movel %d7,%sp@-
0670: 302e fff2              movew %fp@(-14),%d0
0674: 0640 000e              addiw #14,%d0
0678: 322e fff2              movew %fp@(-14),%d1
067c: 3e00                   movew %d0,%d7
067e: 9e41                   subw %d1,%d7
0680: 6d00 004c              bltw 0x6ce
0684: 3d41 ffea              movew %d1,%fp@(-22)
0688: 302e ffea              movew %fp@(-22),%d0
068c: 0240 001f              andiw #31,%d0
0690: e348                   lslw #1,%d0
0692: 41ed af0c              lea %a5@(-20724),%a0
0696: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
069a: 3f2e ffec              movew %fp@(-20),%sp@-
069e: 302e ffea              movew %fp@(-22),%d0
06a2: 0240 001f              andiw #31,%d0
06a6: eb48                   lslw #5,%d0
06a8: 322e fff0              movew %fp@(-16),%d1
06ac: d041                   addw %d1,%d0
06ae: 41ed fa3e              lea %a5@(-1474),%a0
06b2: 1230 0000              moveb %a0@(0,%d0:w),%d1
06b6: 4881                   extw %d1
06b8: e549                   lslw #2,%d1
06ba: 41ed aaf6              lea %a5@(-21770),%a0
06be: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
06c2: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
06c6: 526e ffea              addqw #1,%fp@(-22)
06ca: 51cf ffbc              dbf %d7,0x688
06ce: 2e1f                   movel %sp@+,%d7
06d0: 4a6e 0008              tstw %fp@(8)
06d4: 6f00 0168              blew 0x83e
06d8: 302d ac02              movew %a5@(-21502),%d0
06dc: 48c0                   extl %d0
06de: 81fc 0003              divsw #3,%d0
06e2: 4840                   swap %d0
06e4: 0c40 0002              cmpiw #2,%d0
06e8: 6c00 00a2              bgew 0x78c
06ec: 302d ac04              movew %a5@(-21500),%d0
06f0: e348                   lslw #1,%d0
06f2: 41ed ae4c              lea %a5@(-20916),%a0
06f6: 3d70 0000 fff2         movew %a0@(0,%d0:w),%fp@(-14)
06fc: 302d ac02              movew %a5@(-21502),%d0
0700: 0640 0027              addiw #39,%d0
0704: e348                   lslw #1,%d0
0706: 41ed acca              lea %a5@(-21302),%a0
070a: 3230 0000              movew %a0@(0,%d0:w),%d1
070e: e349                   lslw #1,%d1
0710: 41ed ae4c              lea %a5@(-20916),%a0
0714: 3d70 1000 fff0         movew %a0@(0,%d1:w),%fp@(-16)
071a: 302e fff0              movew %fp@(-16),%d0
071e: e348                   lslw #1,%d0
0720: 41ed af0c              lea %a5@(-20724),%a0
0724: 3d70 0000 ffec         movew %a0@(0,%d0:w),%fp@(-20)
072a: 2f07                   movel %d7,%sp@-
072c: 302e fff2              movew %fp@(-14),%d0
0730: 0640 000e              addiw #14,%d0
0734: 322e fff2              movew %fp@(-14),%d1
0738: 3e00                   movew %d0,%d7
073a: 9e41                   subw %d1,%d7
073c: 6d00 004c              bltw 0x78a
0740: 3d41 ffea              movew %d1,%fp@(-22)
0744: 302e ffea              movew %fp@(-22),%d0
0748: 0240 001f              andiw #31,%d0
074c: e348                   lslw #1,%d0
074e: 41ed af0c              lea %a5@(-20724),%a0
0752: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0756: 3f2e ffec              movew %fp@(-20),%sp@-
075a: 302e ffea              movew %fp@(-22),%d0
075e: 0240 001f              andiw #31,%d0
0762: eb48                   lslw #5,%d0
0764: 322e fff0              movew %fp@(-16),%d1
0768: d041                   addw %d1,%d0
076a: 41ed fa3e              lea %a5@(-1474),%a0
076e: 1230 0000              moveb %a0@(0,%d0:w),%d1
0772: 4881                   extw %d1
0774: e549                   lslw #2,%d1
0776: 41ed aaf6              lea %a5@(-21770),%a0
077a: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
077e: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
0782: 526e ffea              addqw #1,%fp@(-22)
0786: 51cf ffbc              dbf %d7,0x744
078a: 2e1f                   movel %sp@+,%d7
078c: 302d ac02              movew %a5@(-21502),%d0
0790: 48c0                   extl %d0
0792: 81fc 0003              divsw #3,%d0
0796: 4840                   swap %d0
0798: 4a40                   tstw %d0
079a: 6f00 00a2              blew 0x83e
079e: 302d ac04              movew %a5@(-21500),%d0
07a2: e348                   lslw #1,%d0
07a4: 41ed ae4c              lea %a5@(-20916),%a0
07a8: 3d70 0000 fff2         movew %a0@(0,%d0:w),%fp@(-14)
07ae: 302d ac02              movew %a5@(-21502),%d0
07b2: 0640 002a              addiw #42,%d0
07b6: e348                   lslw #1,%d0
07b8: 41ed acca              lea %a5@(-21302),%a0
07bc: 3230 0000              movew %a0@(0,%d0:w),%d1
07c0: e349                   lslw #1,%d1
07c2: 41ed ae4c              lea %a5@(-20916),%a0
07c6: 3d70 1000 fff0         movew %a0@(0,%d1:w),%fp@(-16)
07cc: 302e fff0              movew %fp@(-16),%d0
07d0: e348                   lslw #1,%d0
07d2: 41ed af0c              lea %a5@(-20724),%a0
07d6: 3d70 0000 ffec         movew %a0@(0,%d0:w),%fp@(-20)
07dc: 2f07                   movel %d7,%sp@-
07de: 302e fff2              movew %fp@(-14),%d0
07e2: 0640 000e              addiw #14,%d0
07e6: 322e fff2              movew %fp@(-14),%d1
07ea: 3e00                   movew %d0,%d7
07ec: 9e41                   subw %d1,%d7
07ee: 6d00 004c              bltw 0x83c
07f2: 3d41 ffea              movew %d1,%fp@(-22)
07f6: 302e ffea              movew %fp@(-22),%d0
07fa: 0240 001f              andiw #31,%d0
07fe: e348                   lslw #1,%d0
0800: 41ed af0c              lea %a5@(-20724),%a0
0804: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0808: 3f2e ffec              movew %fp@(-20),%sp@-
080c: 302e ffea              movew %fp@(-22),%d0
0810: 0240 001f              andiw #31,%d0
0814: eb48                   lslw #5,%d0
0816: 322e fff0              movew %fp@(-16),%d1
081a: d041                   addw %d1,%d0
081c: 41ed fa3e              lea %a5@(-1474),%a0
0820: 1230 0000              moveb %a0@(0,%d0:w),%d1
0824: 4881                   extw %d1
0826: e549                   lslw #2,%d1
0828: 41ed aaf6              lea %a5@(-21770),%a0
082c: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
0830: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
0834: 526e ffea              addqw #1,%fp@(-22)
0838: 51cf ffbc              dbf %d7,0x7f6
083c: 2e1f                   movel %sp@+,%d7
083e: 4e5e                   unlk %fp
0840: 2e9f                   movel %sp@+,%sp@
0842: 4e75                   rts
0844: d343                   addxw %d3,%d1
0846: 524f                   addqw #1,%sp
0848: 4c4c                   .short 0x4c4c
084a: 2020                   movel %a0@-,%d0