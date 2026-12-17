; CODE 6  size 10916  MacsBug names: 0010(fn ends)=LOADSCRE, 007e(fn ends)=COPYFROM, 00ec(fn ends)=COPYTOSC, 04d4(fn ends)=ERASESPR, 057c(fn ends)=SHOWPOIN, 059c(fn ends)=HIDEPOIN, 0660(fn ends)=DRAWSCRE, 0898(fn ends)=REFRESHS, 13f6(fn ends)=DRAWSCOR, 15d4(fn ends)=ERASECLO, 2a1c(fn ends)=SPLASHSC, 2a48(fn ends)=ACTIVEEN, 2a84(fn ends)=ACTIVEEX, 2a9c(fn ends)=REQUESTS
0004: 0000 0000              orib #0,%d0

; ===== entry JT[84] A5+706 =====
0008: 4e56 0000              linkw %fp,#0
000c: 4e5e                   unlk %fp
000e: 4e75                   rts
0010: cc4f                   .short 0xcc4f
0012: 4144                   .short 0x4144
0014: 5343                   subqw #1,%d3
0016: 5245                   addqw #1,%d5
0018: 0000 0000              orib #0,%d0

; ===== entry JT[85] A5+714 =====
001c: 4e56 fff2              linkw %fp,#-14
0020: 4a2d a1ad              tstb %a5@(-24147)
0024: 6700 0018              beqw 0x3e
0028: 2f2d a1ca              movel %a5@(-24118),%sp@-
002c: 2f2d a1ce              movel %a5@(-24114),%sp@-
0030: 2f3c 0000 5580         movel #21888,%sp@-
0036: 4ead 007a              jsr %a5@(122)   ; JT[11] -> CODE1:0b7a
003a: 6000 003e              braw 0x7a
003e: 486e fff8              pea %fp@(-8)
0042: 4267                   clrw %sp@-
0044: 4267                   clrw %sp@-
0046: 3f3c 0200              movew #512,%sp@-
004a: 3f3c 0156              movew #342,%sp@-
004e: a8a7                   TRAP _SetRect
0050: 3d7c 0040 fff6         movew #64,%fp@(-10)
0056: 2d6d a1ce fff2         movel %a5@(-24114),%fp@(-14)
005c: 206d a1d2              moveal %a5@(-24110),%a0
0060: 4868 0002              pea %a0@(2)
0064: 486e fff2              pea %fp@(-14)
0068: 206d a1d2              moveal %a5@(-24110),%a0
006c: 4868 0010              pea %a0@(16)
0070: 486e fff8              pea %fp@(-8)
0074: 4267                   clrw %sp@-
0076: 42a7                   clrl %sp@-
0078: a8ec                   TRAP _CopyBits
007a: 4e5e                   unlk %fp
007c: 4e75                   rts
007e: c34f                   exg %a1,%sp
0080: 5059                   addqw #8,%a1@+
0082: 4652                   notw %a2@
0084: 4f4d                   .short 0x4f4d
0086: 0000 0000              orib #0,%d0

; ===== entry JT[86] A5+722 =====
008a: 4e56 fff2              linkw %fp,#-14
008e: 4a2d a1ad              tstb %a5@(-24147)
0092: 6700 0018              beqw 0xac
0096: 2f2d a1ce              movel %a5@(-24114),%sp@-
009a: 2f2d a1ca              movel %a5@(-24118),%sp@-
009e: 2f3c 0000 5580         movel #21888,%sp@-
00a4: 4ead 007a              jsr %a5@(122)   ; JT[11] -> CODE1:0b7a
00a8: 6000 003e              braw 0xe8
00ac: 486e fff8              pea %fp@(-8)
00b0: 4267                   clrw %sp@-
00b2: 4267                   clrw %sp@-
00b4: 3f3c 0200              movew #512,%sp@-
00b8: 3f3c 0156              movew #342,%sp@-
00bc: a8a7                   TRAP _SetRect
00be: 3d7c 0040 fff6         movew #64,%fp@(-10)
00c4: 2d6d a1ce fff2         movel %a5@(-24114),%fp@(-14)
00ca: 486e fff2              pea %fp@(-14)
00ce: 206d a1d2              moveal %a5@(-24110),%a0
00d2: 4868 0002              pea %a0@(2)
00d6: 486e fff8              pea %fp@(-8)
00da: 206d a1d2              moveal %a5@(-24110),%a0
00de: 4868 0010              pea %a0@(16)
00e2: 4267                   clrw %sp@-
00e4: 42a7                   clrl %sp@-
00e6: a8ec                   TRAP _CopyBits
00e8: 4e5e                   unlk %fp
00ea: 4e75                   rts
00ec: c34f                   exg %a1,%sp
00ee: 5059                   addqw #8,%a1@+
00f0: 544f                   addqw #2,%sp
00f2: 5343                   subqw #1,%d3
00f4: 0000 0000              orib #0,%d0

; ===== entry JT[68] A5+578 =====
00f8: 4e56 fff4              linkw %fp,#-12
00fc: 302e 0008              movew %fp@(8),%d0
0100: 0c40 0000              cmpiw #0,%d0
0104: 6600 0018              bnew 0x11e
0108: 598f                   subql #4,%sp
010a: 2f3c 6d61 7073         movel #1835102323,%sp@-
0110: 487a 010c              pea %pc@(0x21e)
0114: a9a1                   TRAP _GetNamedResource
0116: 2d5f fffc              movel %sp@+,%fp@(-4)
011a: 6000 00d0              braw 0x1ec
011e: 0c40 0001              cmpiw #1,%d0
0122: 6600 0018              bnew 0x13c
0126: 598f                   subql #4,%sp
0128: 2f3c 6d61 7073         movel #1835102323,%sp@-
012e: 487a 00f6              pea %pc@(0x226)
0132: a9a1                   TRAP _GetNamedResource
0134: 2d5f fffc              movel %sp@+,%fp@(-4)
0138: 6000 00b2              braw 0x1ec
013c: 0c40 0002              cmpiw #2,%d0
0140: 6600 0018              bnew 0x15a
0144: 598f                   subql #4,%sp
0146: 2f3c 6d61 7073         movel #1835102323,%sp@-
014c: 487a 00e0              pea %pc@(0x22e)
0150: a9a1                   TRAP _GetNamedResource
0152: 2d5f fffc              movel %sp@+,%fp@(-4)
0156: 6000 0094              braw 0x1ec
015a: 0c40 0003              cmpiw #3,%d0
015e: 6600 0018              bnew 0x178
0162: 598f                   subql #4,%sp
0164: 2f3c 6d61 7073         movel #1835102323,%sp@-
016a: 487a 00ca              pea %pc@(0x236)
016e: a9a1                   TRAP _GetNamedResource
0170: 2d5f fffc              movel %sp@+,%fp@(-4)
0174: 6000 0076              braw 0x1ec
0178: 0c40 0004              cmpiw #4,%d0
017c: 6600 0018              bnew 0x196
0180: 598f                   subql #4,%sp
0182: 2f3c 6d61 7073         movel #1835102323,%sp@-
0188: 487a 00b4              pea %pc@(0x23e)
018c: a9a1                   TRAP _GetNamedResource
018e: 2d5f fffc              movel %sp@+,%fp@(-4)
0192: 6000 0058              braw 0x1ec
0196: 0c40 0005              cmpiw #5,%d0
019a: 6600 0018              bnew 0x1b4
019e: 598f                   subql #4,%sp
01a0: 2f3c 6d61 7073         movel #1835102323,%sp@-
01a6: 487a 009e              pea %pc@(0x246)
01aa: a9a1                   TRAP _GetNamedResource
01ac: 2d5f fffc              movel %sp@+,%fp@(-4)
01b0: 6000 003a              braw 0x1ec
01b4: 0c40 0006              cmpiw #6,%d0
01b8: 6600 0018              bnew 0x1d2
01bc: 598f                   subql #4,%sp
01be: 2f3c 6d61 7073         movel #1835102323,%sp@-
01c4: 487a 0088              pea %pc@(0x24e)
01c8: a9a1                   TRAP _GetNamedResource
01ca: 2d5f fffc              movel %sp@+,%fp@(-4)
01ce: 6000 001c              braw 0x1ec
01d2: 0c40 0007              cmpiw #7,%d0
01d6: 6600 0014              bnew 0x1ec
01da: 598f                   subql #4,%sp
01dc: 2f3c 6d61 7073         movel #1835102323,%sp@-
01e2: 487a 0072              pea %pc@(0x256)
01e6: a9a1                   TRAP _GetNamedResource
01e8: 2d5f fffc              movel %sp@+,%fp@(-4)
01ec: 2f2e fffc              movel %fp@(-4),%sp@-
01f0: 4ead 0072              jsr %a5@(114)   ; JT[10] -> CODE1:0b3c
01f4: 206e fffc              moveal %fp@(-4),%a0
01f8: 2f10                   movel %a0@,%sp@-
01fa: 2f2d aaf6              movel %a5@(-21770),%sp@-
01fe: 2f3c 0000 0630         movel #1584,%sp@-
0204: 4ead 007a              jsr %a5@(122)   ; JT[11] -> CODE1:0b7a
0208: 2f2e fffc              movel %fp@(-4),%sp@-
020c: a9a3                   TRAP _ReleaseResource
020e: 4e5e                   unlk %fp
0210: 205f                   moveal %sp@+,%a0
0212: 548f                   addql #2,%sp
0214: 4ed0                   jmp %a0@
0216: cc4f                   .short 0xcc4f
0218: 4144                   .short 0x4144
021a: 464c                   .short 0x464c
021c: 4f4f                   .short 0x4f4f
021e: 0646 6c6f              addiw #27759,%d6
0222: 6f72                   bles 0x296
0224: 3000                   movew %d0,%d0
0226: 0646 6c6f              addiw #27759,%d6
022a: 6f72                   bles 0x29e
022c: 3100                   movew %d0,%a0@-
022e: 0646 6c6f              addiw #27759,%d6
0232: 6f72                   bles 0x2a6
0234: 3200                   movew %d0,%d1
0236: 0646 6c6f              addiw #27759,%d6
023a: 6f72                   bles 0x2ae
023c: 3300                   movew %d0,%a1@-
023e: 0646 6c6f              addiw #27759,%d6
0242: 6f72                   bles 0x2b6
0244: 3400                   movew %d0,%d2
0246: 0646 6c6f              addiw #27759,%d6
024a: 6f72                   bles 0x2be
024c: 3500                   movew %d0,%a2@-
024e: 0646 6c6f              addiw #27759,%d6
0252: 6f72                   bles 0x2c6
0254: 3600                   movew %d0,%d3
0256: 0646 6c6f              addiw #27759,%d6
025a: 6f72                   bles 0x2ce
025c: 3700                   movew %d0,%a3@-
025e: 0000 0000              orib #0,%d0

; ===== entry JT[67] A5+570 =====
0262: 4e56 fffa              linkw %fp,#-6
0266: 302e 0008              movew %fp@(8),%d0
026a: 0c40 0000              cmpiw #0,%d0
026e: 6600 0018              bnew 0x288
0272: 598f                   subql #4,%sp
0274: 2f3c 6d61 7073         movel #1835102323,%sp@-
027a: 487a 00d0              pea %pc@(0x34c)
027e: a9a1                   TRAP _GetNamedResource
0280: 2d5f fffc              movel %sp@+,%fp@(-4)
0284: 6000 0094              braw 0x31a
0288: 0c40 0001              cmpiw #1,%d0
028c: 6600 0018              bnew 0x2a6
0290: 598f                   subql #4,%sp
0292: 2f3c 6d61 7073         movel #1835102323,%sp@-
0298: 487a 00b8              pea %pc@(0x352)
029c: a9a1                   TRAP _GetNamedResource
029e: 2d5f fffc              movel %sp@+,%fp@(-4)
02a2: 6000 0076              braw 0x31a
02a6: 0c40 0002              cmpiw #2,%d0
02aa: 6600 0018              bnew 0x2c4
02ae: 598f                   subql #4,%sp
02b0: 2f3c 6d61 7073         movel #1835102323,%sp@-
02b6: 487a 00a0              pea %pc@(0x358)
02ba: a9a1                   TRAP _GetNamedResource
02bc: 2d5f fffc              movel %sp@+,%fp@(-4)
02c0: 6000 0058              braw 0x31a
02c4: 0c40 0003              cmpiw #3,%d0
02c8: 6600 0018              bnew 0x2e2
02cc: 598f                   subql #4,%sp
02ce: 2f3c 6d61 7073         movel #1835102323,%sp@-
02d4: 487a 0088              pea %pc@(0x35e)
02d8: a9a1                   TRAP _GetNamedResource
02da: 2d5f fffc              movel %sp@+,%fp@(-4)
02de: 6000 003a              braw 0x31a
02e2: 0c40 0004              cmpiw #4,%d0
02e6: 6600 0018              bnew 0x300
02ea: 598f                   subql #4,%sp
02ec: 2f3c 6d61 7073         movel #1835102323,%sp@-
02f2: 487a 0070              pea %pc@(0x364)
02f6: a9a1                   TRAP _GetNamedResource
02f8: 2d5f fffc              movel %sp@+,%fp@(-4)
02fc: 6000 001c              braw 0x31a
0300: 0c40 0005              cmpiw #5,%d0
0304: 6600 0014              bnew 0x31a
0308: 598f                   subql #4,%sp
030a: 2f3c 6d61 7073         movel #1835102323,%sp@-
0310: 487a 0058              pea %pc@(0x36a)
0314: a9a1                   TRAP _GetNamedResource
0316: 2d5f fffc              movel %sp@+,%fp@(-4)
031a: 2f2e fffc              movel %fp@(-4),%sp@-
031e: 4ead 0072              jsr %a5@(114)   ; JT[10] -> CODE1:0b3c
0322: 206e fffc              moveal %fp@(-4),%a0
0326: 2f10                   movel %a0@,%sp@-
0328: 2f2d ab4e              movel %a5@(-21682),%sp@-
032c: 2f3c 0000 0558         movel #1368,%sp@-
0332: 4ead 007a              jsr %a5@(122)   ; JT[11] -> CODE1:0b7a
0336: 2f2e fffc              movel %fp@(-4),%sp@-
033a: a9a3                   TRAP _ReleaseResource
033c: 4e5e                   unlk %fp
033e: 205f                   moveal %sp@+,%a0
0340: 548f                   addql #2,%sp
0342: 4ed0                   jmp %a0@
0344: cc4f                   .short 0xcc4f
0346: 4144                   .short 0x4144
0348: 5741                   subqw #3,%d1
034a: 4c4c                   .short 0x4c4c
034c: 0557                   bchg %d2,%sp@
034e: 616c                   bsrs 0x3bc
0350: 6c30                   bges 0x382
0352: 0557                   bchg %d2,%sp@
0354: 616c                   bsrs 0x3c2
0356: 6c31                   bges 0x389
0358: 0557                   bchg %d2,%sp@
035a: 616c                   bsrs 0x3c8
035c: 6c32                   bges 0x390
035e: 0557                   bchg %d2,%sp@
0360: 616c                   bsrs 0x3ce
0362: 6c33                   bges 0x397
0364: 0557                   bchg %d2,%sp@
0366: 616c                   bsrs 0x3d4
0368: 6c34                   bges 0x39e
036a: 0557                   bchg %d2,%sp@
036c: 616c                   bsrs 0x3da
036e: 6c35                   bges 0x3a5
0370: 0000 0000              orib #0,%d0

; ===== entry JT[69] A5+586 =====
0374: 4e56 fffc              linkw %fp,#-4
0378: 302e 000a              movew %fp@(10),%d0
037c: e348                   lslw #1,%d0
037e: 41ed acca              lea %a5@(-21302),%a0
0382: 3230 0000              movew %a0@(0,%d0:w),%d1
0386: e349                   lslw #1,%d1
0388: 41ed ae4c              lea %a5@(-20916),%a0
038c: 3d70 1000 fffe         movew %a0@(0,%d1:w),%fp@(-2)
0392: 302e 0008              movew %fp@(8),%d0
0396: 5340                   subqw #1,%d0
0398: e348                   lslw #1,%d0
039a: 41ed acca              lea %a5@(-21302),%a0
039e: 3230 0000              movew %a0@(0,%d0:w),%d1
03a2: e349                   lslw #1,%d1
03a4: 41ed ae4c              lea %a5@(-20916),%a0
03a8: 3d70 1000 fffc         movew %a0@(0,%d1:w),%fp@(-4)
03ae: 302e fffe              movew %fp@(-2),%d0
03b2: e348                   lslw #1,%d0
03b4: 41ed af0c              lea %a5@(-20724),%a0
03b8: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
03bc: 302e fffc              movew %fp@(-4),%d0
03c0: e348                   lslw #1,%d0
03c2: 41ed af0c              lea %a5@(-20724),%a0
03c6: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
03ca: 302e fffe              movew %fp@(-2),%d0
03ce: eb48                   lslw #5,%d0
03d0: 322e fffc              movew %fp@(-4),%d1
03d4: d041                   addw %d1,%d0
03d6: 41ed fa3e              lea %a5@(-1474),%a0
03da: 1230 0000              moveb %a0@(0,%d0:w),%d1
03de: 4881                   extw %d1
03e0: e549                   lslw #2,%d1
03e2: 41ed aaf6              lea %a5@(-21770),%a0
03e6: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
03ea: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
03ee: 302e fffe              movew %fp@(-2),%d0
03f2: 5240                   addqw #1,%d0
03f4: e348                   lslw #1,%d0
03f6: 41ed af0c              lea %a5@(-20724),%a0
03fa: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
03fe: 302e fffc              movew %fp@(-4),%d0
0402: e348                   lslw #1,%d0
0404: 41ed af0c              lea %a5@(-20724),%a0
0408: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
040c: 302e fffe              movew %fp@(-2),%d0
0410: 5240                   addqw #1,%d0
0412: 0240 001f              andiw #31,%d0
0416: eb48                   lslw #5,%d0
0418: 322e fffc              movew %fp@(-4),%d1
041c: d041                   addw %d1,%d0
041e: 41ed fa3e              lea %a5@(-1474),%a0
0422: 1230 0000              moveb %a0@(0,%d0:w),%d1
0426: 4881                   extw %d1
0428: e549                   lslw #2,%d1
042a: 41ed aaf6              lea %a5@(-21770),%a0
042e: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
0432: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
0436: 302e fffe              movew %fp@(-2),%d0
043a: e348                   lslw #1,%d0
043c: 41ed af0c              lea %a5@(-20724),%a0
0440: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0444: 302e fffc              movew %fp@(-4),%d0
0448: 5240                   addqw #1,%d0
044a: e348                   lslw #1,%d0
044c: 41ed af0c              lea %a5@(-20724),%a0
0450: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0454: 302e fffe              movew %fp@(-2),%d0
0458: eb48                   lslw #5,%d0
045a: 322e fffc              movew %fp@(-4),%d1
045e: 5241                   addqw #1,%d1
0460: 0241 001f              andiw #31,%d1
0464: d041                   addw %d1,%d0
0466: 41ed fa3e              lea %a5@(-1474),%a0
046a: 1230 0000              moveb %a0@(0,%d0:w),%d1
046e: 4881                   extw %d1
0470: e549                   lslw #2,%d1
0472: 41ed aaf6              lea %a5@(-21770),%a0
0476: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
047a: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
047e: 302e fffe              movew %fp@(-2),%d0
0482: 5240                   addqw #1,%d0
0484: e348                   lslw #1,%d0
0486: 41ed af0c              lea %a5@(-20724),%a0
048a: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
048e: 302e fffc              movew %fp@(-4),%d0
0492: 5240                   addqw #1,%d0
0494: e348                   lslw #1,%d0
0496: 41ed af0c              lea %a5@(-20724),%a0
049a: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
049e: 302e fffe              movew %fp@(-2),%d0
04a2: 5240                   addqw #1,%d0
04a4: 0240 001f              andiw #31,%d0
04a8: eb48                   lslw #5,%d0
04aa: 322e fffc              movew %fp@(-4),%d1
04ae: 5241                   addqw #1,%d1
04b0: 0241 001f              andiw #31,%d1
04b4: d041                   addw %d1,%d0
04b6: 41ed fa3e              lea %a5@(-1474),%a0
04ba: 1230 0000              moveb %a0@(0,%d0:w),%d1
04be: 4881                   extw %d1
04c0: e549                   lslw #2,%d1
04c2: 41ed aaf6              lea %a5@(-21770),%a0
04c6: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
04ca: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
04ce: 4e5e                   unlk %fp
04d0: 2e9f                   movel %sp@+,%sp@
04d2: 4e75                   rts
04d4: c552                   andw %d2,%a2@
04d6: 4153                   .short 0x4153
04d8: 4553                   .short 0x4553
04da: 5052                   addqw #8,%a2@
04dc: 0000 0000              orib #0,%d0

; ===== entry JT[70] A5+594 =====
04e0: 4e56 fffc              linkw %fp,#-4
04e4: 486d a1e8              pea %a5@(-24088)
04e8: a972                   TRAP _GetMouse
04ea: 4a2d a1e6              tstb %a5@(-24090)
04ee: 6600 0036              bnew 0x526
04f2: 302d a1ea              movew %a5@(-24086),%d0
04f6: c1fc 0007              mulsw #7,%d0
04fa: 48c0                   extl %d0
04fc: 81fc 0200              divsw #512,%d0
0500: d06d a516              addw %a5@(-23274),%d0
0504: 5740                   subqw #3,%d0
0506: 3d40 fffe              movew %d0,%fp@(-2)
050a: 302d a1e8              movew %a5@(-24088),%d0
050e: c1fc 0007              mulsw #7,%d0
0512: 48c0                   extl %d0
0514: 81fc 0156              divsw #342,%d0
0518: d06d a514              addw %a5@(-23276),%d0
051c: 5740                   subqw #3,%d0
051e: 3d40 fffc              movew %d0,%fp@(-4)
0522: 6000 0032              braw 0x556
0526: 302d a1ea              movew %a5@(-24086),%d0
052a: c1fc 0007              mulsw #7,%d0
052e: 48c0                   extl %d0
0530: 81fc 0200              divsw #512,%d0
0534: d06d a53c              addw %a5@(-23236),%d0
0538: 5740                   subqw #3,%d0
053a: 3d40 fffe              movew %d0,%fp@(-2)
053e: 302d a1e8              movew %a5@(-24088),%d0
0542: c1fc 0007              mulsw #7,%d0
0546: 48c0                   extl %d0
0548: 81fc 0156              divsw #342,%d0
054c: d06d a53a              addw %a5@(-23238),%d0
0550: 5740                   subqw #3,%d0
0552: 3d40 fffc              movew %d0,%fp@(-4)
0556: 486d a1e8              pea %a5@(-24088)
055a: 3f2e fffe              movew %fp@(-2),%sp@-
055e: 3f2e fffc              movew %fp@(-4),%sp@-
0562: a880                   TRAP _SetPt
0564: 3f2e fffe              movew %fp@(-2),%sp@-
0568: 3f2e fffc              movew %fp@(-4),%sp@-
056c: 2f2d d60a              movel %a5@(-10742),%sp@-
0570: 2f2d d5d6              movel %a5@(-10794),%sp@-
0574: 4ead 021a              jsr %a5@(538)   ; JT[63] -> CODE4:001c
0578: 4e5e                   unlk %fp
057a: 4e75                   rts
057c: d348                   addxw %a0@-,%a1@-
057e: 4f57                   .short 0x4f57
0580: 504f                   addqw #8,%sp
0582: 494e                   .short 0x494e
0584: 0000 0000              orib #0,%d0

; ===== entry JT[71] A5+602 =====
0588: 4e56 0000              linkw %fp,#0
058c: 3f2d a1ea              movew %a5@(-24086),%sp@-
0590: 3f2d a1e8              movew %a5@(-24088),%sp@-
0594: 4ead 024a              jsr %a5@(586)   ; JT[69] -> CODE6:0374
0598: 4e5e                   unlk %fp
059a: 4e75                   rts
059c: c849                   .short 0xc849
059e: 4445                   negw %d5
05a0: 504f                   addqw #8,%sp
05a2: 494e                   .short 0x494e
05a4: 0000 0000              orib #0,%d0

; ===== entry JT[72] A5+610 =====
05a8: 4e56 fff8              linkw %fp,#-8
05ac: 302d ac04              movew %a5@(-21500),%d0
05b0: e348                   lslw #1,%d0
05b2: 41ed ae4c              lea %a5@(-20916),%a0
05b6: 3d70 0000 fffe         movew %a0@(0,%d0:w),%fp@(-2)
05bc: 302d ac02              movew %a5@(-21502),%d0
05c0: e348                   lslw #1,%d0
05c2: 41ed ae4c              lea %a5@(-20916),%a0
05c6: 3d70 0000 fffc         movew %a0@(0,%d0:w),%fp@(-4)
05cc: 2f07                   movel %d7,%sp@-
05ce: 302e fffc              movew %fp@(-4),%d0
05d2: 0640 000e              addiw #14,%d0
05d6: 322e fffc              movew %fp@(-4),%d1
05da: 3e00                   movew %d0,%d7
05dc: 9e41                   subw %d1,%d7
05de: 6d00 007a              bltw 0x65a
05e2: 3d41 fff8              movew %d1,%fp@(-8)
05e6: 2f07                   movel %d7,%sp@-
05e8: 302e fffe              movew %fp@(-2),%d0
05ec: 0640 000e              addiw #14,%d0
05f0: 3e2e fffe              movew %fp@(-2),%d7
05f4: 9e40                   subw %d0,%d7
05f6: 6e00 0058              bgtw 0x650
05fa: 3d40 fffa              movew %d0,%fp@(-6)
05fe: 4447                   negw %d7
0600: 302e fffa              movew %fp@(-6),%d0
0604: e348                   lslw #1,%d0
0606: 41ed af0c              lea %a5@(-20724),%a0
060a: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
060e: 302e fff8              movew %fp@(-8),%d0
0612: e348                   lslw #1,%d0
0614: 41ed af0c              lea %a5@(-20724),%a0
0618: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
061c: 302e fffa              movew %fp@(-6),%d0
0620: 0240 001f              andiw #31,%d0
0624: eb48                   lslw #5,%d0
0626: 322e fff8              movew %fp@(-8),%d1
062a: 0241 001f              andiw #31,%d1
062e: d041                   addw %d1,%d0
0630: 41ed fa3e              lea %a5@(-1474),%a0
0634: 1230 0000              moveb %a0@(0,%d0:w),%d1
0638: 4881                   extw %d1
063a: e549                   lslw #2,%d1
063c: 41ed aaf6              lea %a5@(-21770),%a0
0640: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
0644: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
0648: 536e fffa              subqw #1,%fp@(-6)
064c: 51cf ffb2              dbf %d7,0x600
0650: 2e1f                   movel %sp@+,%d7
0652: 526e fff8              addqw #1,%fp@(-8)
0656: 51cf ff8e              dbf %d7,0x5e6
065a: 2e1f                   movel %sp@+,%d7
065c: 4e5e                   unlk %fp
065e: 4e75                   rts
0660: c452                   andw %a2@,%d2
0662: 4157                   .short 0x4157
0664: 5343                   subqw #1,%d3
0666: 5245                   addqw #1,%d5

; ===== entry JT[73] A5+618 =====
0668: 4e56 fff6              linkw %fp,#-10
066c: 48e7 0020              moveml %a2,%sp@-
0670: 302d ac04              movew %a5@(-21500),%d0
0674: e348                   lslw #1,%d0
0676: 41ed ae4c              lea %a5@(-20916),%a0
067a: 3d70 0000 fffe         movew %a0@(0,%d0:w),%fp@(-2)
0680: 302d ac02              movew %a5@(-21502),%d0
0684: e348                   lslw #1,%d0
0686: 41ed ae4c              lea %a5@(-20916),%a0
068a: 3d70 0000 fffc         movew %a0@(0,%d0:w),%fp@(-4)
0690: 2f07                   movel %d7,%sp@-
0692: 302e fffc              movew %fp@(-4),%d0
0696: 0640 000e              addiw #14,%d0
069a: 322e fffc              movew %fp@(-4),%d1
069e: 3e00                   movew %d0,%d7
06a0: 9e41                   subw %d1,%d7
06a2: 6d00 01ea              bltw 0x88e
06a6: 3d41 fff8              movew %d1,%fp@(-8)
06aa: 2f07                   movel %d7,%sp@-
06ac: 302e fffe              movew %fp@(-2),%d0
06b0: 0640 000e              addiw #14,%d0
06b4: 3e2e fffe              movew %fp@(-2),%d7
06b8: 9e40                   subw %d0,%d7
06ba: 6e00 01c8              bgtw 0x884
06be: 3d40 fffa              movew %d0,%fp@(-6)
06c2: 4447                   negw %d7
06c4: 302e fffa              movew %fp@(-6),%d0
06c8: 0240 001f              andiw #31,%d0
06cc: e348                   lslw #1,%d0
06ce: 41ed af0c              lea %a5@(-20724),%a0
06d2: 3230 0000              movew %a0@(0,%d0:w),%d1
06d6: c3fc 0060              mulsw #96,%d1
06da: 302e fff8              movew %fp@(-8),%d0
06de: 0240 001f              andiw #31,%d0
06e2: e348                   lslw #1,%d0
06e4: 41ed af0c              lea %a5@(-20724),%a0
06e8: 3430 0000              movew %a0@(0,%d0:w),%d2
06ec: d242                   addw %d2,%d1
06ee: 7000                   moveq #0,%d0
06f0: 41ed d63e              lea %a5@(-10690),%a0
06f4: 1030 1000              moveb %a0@(0,%d1:w),%d0
06f8: 3d40 fff6              movew %d0,%fp@(-10)
06fc: 302e fff6              movew %fp@(-10),%d0
0700: 0c40 0001              cmpiw #1,%d0
0704: 6d00 0056              bltw 0x75c
0708: 0c40 001f              cmpiw #31,%d0
070c: 6e00 004e              bgtw 0x75c
0710: 302e fffa              movew %fp@(-6),%d0
0714: 0240 001f              andiw #31,%d0
0718: e348                   lslw #1,%d0
071a: 41ed af0c              lea %a5@(-20724),%a0
071e: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0722: 302e fff8              movew %fp@(-8),%d0
0726: 0240 001f              andiw #31,%d0
072a: e348                   lslw #1,%d0
072c: 41ed af0c              lea %a5@(-20724),%a0
0730: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0734: 302e fff6              movew %fp@(-10),%d0
0738: 4880                   extw %d0
073a: e548                   lslw #2,%d0
073c: 41ed be2e              lea %a5@(-16850),%a0
0740: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
0744: 302e fff6              movew %fp@(-10),%d0
0748: 4880                   extw %d0
074a: e548                   lslw #2,%d0
074c: 41ed bdae              lea %a5@(-16978),%a0
0750: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
0754: 4ead 021a              jsr %a5@(538)   ; JT[63] -> CODE4:001c
0758: 6000 0122              braw 0x87c
075c: 0c40 0020              cmpiw #32,%d0
0760: 6d00 0076              bltw 0x7d8
0764: 0c40 00e0              cmpiw #224,%d0
0768: 6e00 006e              bgtw 0x7d8
076c: 302e fff6              movew %fp@(-10),%d0
0770: c1fc 000e              mulsw #14,%d0
0774: 45ed b0ea              lea %a5@(-20246),%a2
0778: 45f2 0000              lea %a2@(0,%d0:w),%a2
077c: 3f2a 0006              movew %a2@(6),%sp@-
0780: 3f2a 0004              movew %a2@(4),%sp@-
0784: 1012                   moveb %a2@,%d0
0786: 4880                   extw %d0
0788: c1fc 016c              mulsw #364,%d0
078c: 122a 0008              moveb %a2@(8),%d1
0790: 4881                   extw %d1
0792: c3fc 001c              mulsw #28,%d1
0796: d041                   addw %d1,%d0
0798: 122a 0001              moveb %a2@(1),%d1
079c: 4881                   extw %d1
079e: e549                   lslw #2,%d1
07a0: d041                   addw %d1,%d0
07a2: 41ed c8a2              lea %a5@(-14174),%a0
07a6: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
07aa: 1012                   moveb %a2@,%d0
07ac: 4880                   extw %d0
07ae: c1fc 016c              mulsw #364,%d0
07b2: 122a 0008              moveb %a2@(8),%d1
07b6: 4881                   extw %d1
07b8: c3fc 001c              mulsw #28,%d1
07bc: d041                   addw %d1,%d0
07be: 122a 0001              moveb %a2@(1),%d1
07c2: 4881                   extw %d1
07c4: e549                   lslw #2,%d1
07c6: d041                   addw %d1,%d0
07c8: 41ed beae              lea %a5@(-16722),%a0
07cc: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
07d0: 4ead 021a              jsr %a5@(538)   ; JT[63] -> CODE4:001c
07d4: 6000 00a6              braw 0x87c
07d8: 0c40 00fe              cmpiw #254,%d0
07dc: 6600 004e              bnew 0x82c
07e0: 45ed a4fa              lea %a5@(-23302),%a2
07e4: 3f2a 001c              movew %a2@(28),%sp@-
07e8: 3f2a 001a              movew %a2@(26),%sp@-
07ec: 102a 0002              moveb %a2@(2),%d0
07f0: 4880                   extw %d0
07f2: c1fc 001c              mulsw #28,%d0
07f6: 122a 0001              moveb %a2@(1),%d1
07fa: 4881                   extw %d1
07fc: e549                   lslw #2,%d1
07fe: d041                   addw %d1,%d0
0800: 41ed a81e              lea %a5@(-22498),%a0
0804: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
0808: 102a 0002              moveb %a2@(2),%d0
080c: 4880                   extw %d0
080e: c1fc 001c              mulsw #28,%d0
0812: 122a 0001              moveb %a2@(1),%d1
0816: 4881                   extw %d1
0818: e549                   lslw #2,%d1
081a: d041                   addw %d1,%d0
081c: 41ed a546              lea %a5@(-23226),%a0
0820: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
0824: 4ead 021a              jsr %a5@(538)   ; JT[63] -> CODE4:001c
0828: 6000 0052              braw 0x87c
082c: 0c40 00ff              cmpiw #255,%d0
0830: 6600 004a              bnew 0x87c
0834: 45ed a520              lea %a5@(-23264),%a2
0838: 3f2a 001c              movew %a2@(28),%sp@-
083c: 3f2a 001a              movew %a2@(26),%sp@-
0840: 102a 0002              moveb %a2@(2),%d0
0844: 4880                   extw %d0
0846: c1fc 001c              mulsw #28,%d0
084a: 122a 0001              moveb %a2@(1),%d1
084e: 4881                   extw %d1
0850: e549                   lslw #2,%d1
0852: d041                   addw %d1,%d0
0854: 41ed a98a              lea %a5@(-22134),%a0
0858: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
085c: 102a 0002              moveb %a2@(2),%d0
0860: 4880                   extw %d0
0862: c1fc 001c              mulsw #28,%d0
0866: 122a 0001              moveb %a2@(1),%d1
086a: 4881                   extw %d1
086c: e549                   lslw #2,%d1
086e: d041                   addw %d1,%d0
0870: 41ed a6b2              lea %a5@(-22862),%a0
0874: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
0878: 4ead 021a              jsr %a5@(538)   ; JT[63] -> CODE4:001c
087c: 536e fffa              subqw #1,%fp@(-6)
0880: 51cf fe42              dbf %d7,0x6c4
0884: 2e1f                   movel %sp@+,%d7
0886: 526e fff8              addqw #1,%fp@(-8)
088a: 51cf fe1e              dbf %d7,0x6aa
088e: 2e1f                   movel %sp@+,%d7
0890: 4cdf 0400              moveml %sp@+,%a2
0894: 4e5e                   unlk %fp
0896: 4e75                   rts
0898: d245                   addw %d5,%d1
089a: 4652                   notw %a2@
089c: 4553                   .short 0x4553
089e: 4853                   pea %a3@
08a0: 0000 0000              orib #0,%d0

; ===== entry JT[88] A5+738 =====
08a4: 4e56 fff4              linkw %fp,#-12
08a8: 598f                   subql #4,%sp
08aa: 2f3c 5049 4354         movel #1346978644,%sp@-
08b0: 3f2e 000c              movew %fp@(12),%sp@-
08b4: a9a0                   TRAP _GetResource
08b6: 2d5f fff4              movel %sp@+,%fp@(-12)
08ba: 206e fff4              moveal %fp@(-12),%a0
08be: 2050                   moveal %a0@,%a0
08c0: 41e8 0002              lea %a0@(2),%a0
08c4: 43ee fff8              lea %fp@(-8),%a1
08c8: 22d8                   movel %a0@+,%a1@+
08ca: 22d8                   movel %a0@+,%a1@+
08cc: 486e fff8              pea %fp@(-8)
08d0: 302e 000a              movew %fp@(10),%d0
08d4: 906e fffa              subw %fp@(-6),%d0
08d8: 3f00                   movew %d0,%sp@-
08da: 302e 0008              movew %fp@(8),%d0
08de: 906e fff8              subw %fp@(-8),%d0
08e2: 3f00                   movew %d0,%sp@-
08e4: a8a8                   TRAP _OffsetRect
08e6: 2f2e fff4              movel %fp@(-12),%sp@-
08ea: 486e fff8              pea %fp@(-8)
08ee: a8f6                   TRAP _DrawPicture
08f0: 2f2e fff4              movel %fp@(-12),%sp@-
08f4: a9a3                   TRAP _ReleaseResource
08f6: 4e5e                   unlk %fp
08f8: 205f                   moveal %sp@+,%a0
08fa: 5c8f                   addql #6,%sp
08fc: 4ed0                   jmp %a0@
08fe: d348                   addxw %a0@-,%a1@-
0900: 4f57                   .short 0x4f57
0902: 5049                   addqw #8,%a1
0904: 4320                   .short 0x4320
0906: 0000 0000              orib #0,%d0

; ===== entry JT[89] A5+746 =====
090a: 4e56 0000              linkw %fp,#0
090e: 202e 0008              movel %fp@(8),%d0
0912: 5480                   addql #2,%d0
0914: 2f00                   movel %d0,%sp@-
0916: 202e 000c              movel %fp@(12),%d0
091a: 720a                   moveq #10,%d1
091c: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:0060
0920: eb88                   lsll #5,%d0
0922: d0ad abf2              addl %a5@(-21518),%d0
0926: 2f00                   movel %d0,%sp@-
0928: 48e7 00c0              moveml %a0-%a1,%sp@-
092c: 226f 0008              moveal %sp@(8),%a1
0930: 206f 000c              moveal %sp@(12),%a0
0934: 10d9                   moveb %a1@+,%a0@+
0936: 10d9                   moveb %a1@+,%a0@+
0938: d1fc 0000 003e         addal #62,%a0
093e: 10d9                   moveb %a1@+,%a0@+
0940: 10d9                   moveb %a1@+,%a0@+
0942: d1fc 0000 003e         addal #62,%a0
0948: 10d9                   moveb %a1@+,%a0@+
094a: 10d9                   moveb %a1@+,%a0@+
094c: d1fc 0000 003e         addal #62,%a0
0952: 10d9                   moveb %a1@+,%a0@+
0954: 10d9                   moveb %a1@+,%a0@+
0956: d1fc 0000 003e         addal #62,%a0
095c: 10d9                   moveb %a1@+,%a0@+
095e: 10d9                   moveb %a1@+,%a0@+
0960: d1fc 0000 003e         addal #62,%a0
0966: 10d9                   moveb %a1@+,%a0@+
0968: 10d9                   moveb %a1@+,%a0@+
096a: d1fc 0000 003e         addal #62,%a0
0970: 10d9                   moveb %a1@+,%a0@+
0972: 10d9                   moveb %a1@+,%a0@+
0974: d1fc 0000 003e         addal #62,%a0
097a: 10d9                   moveb %a1@+,%a0@+
097c: 10d9                   moveb %a1@+,%a0@+
097e: d1fc 0000 003e         addal #62,%a0
0984: 10d9                   moveb %a1@+,%a0@+
0986: 10d9                   moveb %a1@+,%a0@+
0988: d1fc 0000 003e         addal #62,%a0
098e: 10d9                   moveb %a1@+,%a0@+
0990: 10d9                   moveb %a1@+,%a0@+
0992: d1fc 0000 003e         addal #62,%a0
0998: 10d9                   moveb %a1@+,%a0@+
099a: 10d9                   moveb %a1@+,%a0@+
099c: d1fc 0000 003e         addal #62,%a0
09a2: 10d9                   moveb %a1@+,%a0@+
09a4: 10d9                   moveb %a1@+,%a0@+
09a6: d1fc 0000 003e         addal #62,%a0
09ac: 10d9                   moveb %a1@+,%a0@+
09ae: 10d9                   moveb %a1@+,%a0@+
09b0: d1fc 0000 003e         addal #62,%a0
09b6: 10d9                   moveb %a1@+,%a0@+
09b8: 10d9                   moveb %a1@+,%a0@+
09ba: d1fc 0000 003e         addal #62,%a0
09c0: 10d9                   moveb %a1@+,%a0@+
09c2: 10d9                   moveb %a1@+,%a0@+
09c4: d1fc 0000 003e         addal #62,%a0
09ca: 10d9                   moveb %a1@+,%a0@+
09cc: 10d9                   moveb %a1@+,%a0@+
09ce: d1fc 0000 003e         addal #62,%a0
09d4: 4cdf 0300              moveml %sp@+,%a0-%a1
09d8: dffc 0000 0008         addal #8,%sp
09de: 2f2e 0008              movel %fp@(8),%sp@-
09e2: 202e 000c              movel %fp@(12),%d0
09e6: 720a                   moveq #10,%d1
09e8: 4ead 010a              jsr %a5@(266)   ; JT[29] -> CODE1:0020
09ec: eb88                   lsll #5,%d0
09ee: d0ad abf2              addl %a5@(-21518),%d0
09f2: 2f00                   movel %d0,%sp@-
09f4: 48e7 00c0              moveml %a0-%a1,%sp@-
09f8: 226f 0008              moveal %sp@(8),%a1
09fc: 206f 000c              moveal %sp@(12),%a0
0a00: 10d9                   moveb %a1@+,%a0@+
0a02: 10d9                   moveb %a1@+,%a0@+
0a04: d1fc 0000 003e         addal #62,%a0
0a0a: 10d9                   moveb %a1@+,%a0@+
0a0c: 10d9                   moveb %a1@+,%a0@+
0a0e: d1fc 0000 003e         addal #62,%a0
0a14: 10d9                   moveb %a1@+,%a0@+
0a16: 10d9                   moveb %a1@+,%a0@+
0a18: d1fc 0000 003e         addal #62,%a0
0a1e: 10d9                   moveb %a1@+,%a0@+
0a20: 10d9                   moveb %a1@+,%a0@+
0a22: d1fc 0000 003e         addal #62,%a0
0a28: 10d9                   moveb %a1@+,%a0@+
0a2a: 10d9                   moveb %a1@+,%a0@+
0a2c: d1fc 0000 003e         addal #62,%a0
0a32: 10d9                   moveb %a1@+,%a0@+
0a34: 10d9                   moveb %a1@+,%a0@+
0a36: d1fc 0000 003e         addal #62,%a0
0a3c: 10d9                   moveb %a1@+,%a0@+
0a3e: 10d9                   moveb %a1@+,%a0@+
0a40: d1fc 0000 003e         addal #62,%a0
0a46: 10d9                   moveb %a1@+,%a0@+
0a48: 10d9                   moveb %a1@+,%a0@+
0a4a: d1fc 0000 003e         addal #62,%a0
0a50: 10d9                   moveb %a1@+,%a0@+
0a52: 10d9                   moveb %a1@+,%a0@+
0a54: d1fc 0000 003e         addal #62,%a0
0a5a: 10d9                   moveb %a1@+,%a0@+
0a5c: 10d9                   moveb %a1@+,%a0@+
0a5e: d1fc 0000 003e         addal #62,%a0
0a64: 10d9                   moveb %a1@+,%a0@+
0a66: 10d9                   moveb %a1@+,%a0@+
0a68: d1fc 0000 003e         addal #62,%a0
0a6e: 10d9                   moveb %a1@+,%a0@+
0a70: 10d9                   moveb %a1@+,%a0@+
0a72: d1fc 0000 003e         addal #62,%a0
0a78: 10d9                   moveb %a1@+,%a0@+
0a7a: 10d9                   moveb %a1@+,%a0@+
0a7c: d1fc 0000 003e         addal #62,%a0
0a82: 10d9                   moveb %a1@+,%a0@+
0a84: 10d9                   moveb %a1@+,%a0@+
0a86: d1fc 0000 003e         addal #62,%a0
0a8c: 10d9                   moveb %a1@+,%a0@+
0a8e: 10d9                   moveb %a1@+,%a0@+
0a90: d1fc 0000 003e         addal #62,%a0
0a96: 10d9                   moveb %a1@+,%a0@+
0a98: 10d9                   moveb %a1@+,%a0@+
0a9a: d1fc 0000 003e         addal #62,%a0
0aa0: 4cdf 0300              moveml %sp@+,%a0-%a1
0aa4: dffc 0000 0008         addal #8,%sp
0aaa: 4e5e                   unlk %fp
0aac: 205f                   moveal %sp@+,%a0
0aae: 508f                   addql #8,%sp
0ab0: 4ed0                   jmp %a0@
0ab2: c452                   andw %a2@,%d2
0ab4: 4157                   .short 0x4157
0ab6: 3244                   moveaw %d4,%a1
0ab8: 4947                   .short 0x4947
0aba: 0000 0000              orib #0,%d0

; ===== entry JT[90] A5+754 =====
0abe: 4e56 fffc              linkw %fp,#-4
0ac2: 202d a1ce              movel %a5@(-24114),%d0
0ac6: d0ae 0008              addl %fp@(8),%d0
0aca: 5c80                   addql #6,%d0
0acc: 2f00                   movel %d0,%sp@-
0ace: 202e 000c              movel %fp@(12),%d0
0ad2: 720a                   moveq #10,%d1
0ad4: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:0060
0ad8: eb88                   lsll #5,%d0
0ada: d0ad abf2              addl %a5@(-21518),%d0
0ade: 2f00                   movel %d0,%sp@-
0ae0: 48e7 00c0              moveml %a0-%a1,%sp@-
0ae4: 226f 0008              moveal %sp@(8),%a1
0ae8: 206f 000c              moveal %sp@(12),%a0
0aec: 10d9                   moveb %a1@+,%a0@+
0aee: 10d9                   moveb %a1@+,%a0@+
0af0: d1fc 0000 003e         addal #62,%a0
0af6: 10d9                   moveb %a1@+,%a0@+
0af8: 10d9                   moveb %a1@+,%a0@+
0afa: d1fc 0000 003e         addal #62,%a0
0b00: 10d9                   moveb %a1@+,%a0@+
0b02: 10d9                   moveb %a1@+,%a0@+
0b04: d1fc 0000 003e         addal #62,%a0
0b0a: 10d9                   moveb %a1@+,%a0@+
0b0c: 10d9                   moveb %a1@+,%a0@+
0b0e: d1fc 0000 003e         addal #62,%a0
0b14: 10d9                   moveb %a1@+,%a0@+
0b16: 10d9                   moveb %a1@+,%a0@+
0b18: d1fc 0000 003e         addal #62,%a0
0b1e: 10d9                   moveb %a1@+,%a0@+
0b20: 10d9                   moveb %a1@+,%a0@+
0b22: d1fc 0000 003e         addal #62,%a0
0b28: 10d9                   moveb %a1@+,%a0@+
0b2a: 10d9                   moveb %a1@+,%a0@+
0b2c: d1fc 0000 003e         addal #62,%a0
0b32: 10d9                   moveb %a1@+,%a0@+
0b34: 10d9                   moveb %a1@+,%a0@+
0b36: d1fc 0000 003e         addal #62,%a0
0b3c: 10d9                   moveb %a1@+,%a0@+
0b3e: 10d9                   moveb %a1@+,%a0@+
0b40: d1fc 0000 003e         addal #62,%a0
0b46: 10d9                   moveb %a1@+,%a0@+
0b48: 10d9                   moveb %a1@+,%a0@+
0b4a: d1fc 0000 003e         addal #62,%a0
0b50: 10d9                   moveb %a1@+,%a0@+
0b52: 10d9                   moveb %a1@+,%a0@+
0b54: d1fc 0000 003e         addal #62,%a0
0b5a: 10d9                   moveb %a1@+,%a0@+
0b5c: 10d9                   moveb %a1@+,%a0@+
0b5e: d1fc 0000 003e         addal #62,%a0
0b64: 10d9                   moveb %a1@+,%a0@+
0b66: 10d9                   moveb %a1@+,%a0@+
0b68: d1fc 0000 003e         addal #62,%a0
0b6e: 10d9                   moveb %a1@+,%a0@+
0b70: 10d9                   moveb %a1@+,%a0@+
0b72: d1fc 0000 003e         addal #62,%a0
0b78: 10d9                   moveb %a1@+,%a0@+
0b7a: 10d9                   moveb %a1@+,%a0@+
0b7c: d1fc 0000 003e         addal #62,%a0
0b82: 10d9                   moveb %a1@+,%a0@+
0b84: 10d9                   moveb %a1@+,%a0@+
0b86: d1fc 0000 003e         addal #62,%a0
0b8c: 4cdf 0300              moveml %sp@+,%a0-%a1
0b90: dffc 0000 0008         addal #8,%sp
0b96: 202e 000c              movel %fp@(12),%d0
0b9a: 720a                   moveq #10,%d1
0b9c: 4ead 010a              jsr %a5@(266)   ; JT[29] -> CODE1:0020
0ba0: 2d40 fffc              movel %d0,%fp@(-4)
0ba4: 202d a1ce              movel %a5@(-24114),%d0
0ba8: d0ae 0008              addl %fp@(8),%d0
0bac: 5880                   addql #4,%d0
0bae: 2f00                   movel %d0,%sp@-
0bb0: 202e fffc              movel %fp@(-4),%d0
0bb4: 720a                   moveq #10,%d1
0bb6: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:0060
0bba: eb88                   lsll #5,%d0
0bbc: d0ad abf2              addl %a5@(-21518),%d0
0bc0: 2f00                   movel %d0,%sp@-
0bc2: 48e7 00c0              moveml %a0-%a1,%sp@-
0bc6: 226f 0008              moveal %sp@(8),%a1
0bca: 206f 000c              moveal %sp@(12),%a0
0bce: 10d9                   moveb %a1@+,%a0@+
0bd0: 10d9                   moveb %a1@+,%a0@+
0bd2: d1fc 0000 003e         addal #62,%a0
0bd8: 10d9                   moveb %a1@+,%a0@+
0bda: 10d9                   moveb %a1@+,%a0@+
0bdc: d1fc 0000 003e         addal #62,%a0
0be2: 10d9                   moveb %a1@+,%a0@+
0be4: 10d9                   moveb %a1@+,%a0@+
0be6: d1fc 0000 003e         addal #62,%a0
0bec: 10d9                   moveb %a1@+,%a0@+
0bee: 10d9                   moveb %a1@+,%a0@+
0bf0: d1fc 0000 003e         addal #62,%a0
0bf6: 10d9                   moveb %a1@+,%a0@+
0bf8: 10d9                   moveb %a1@+,%a0@+
0bfa: d1fc 0000 003e         addal #62,%a0
0c00: 10d9                   moveb %a1@+,%a0@+
0c02: 10d9                   moveb %a1@+,%a0@+
0c04: d1fc 0000 003e         addal #62,%a0
0c0a: 10d9                   moveb %a1@+,%a0@+
0c0c: 10d9                   moveb %a1@+,%a0@+
0c0e: d1fc 0000 003e         addal #62,%a0
0c14: 10d9                   moveb %a1@+,%a0@+
0c16: 10d9                   moveb %a1@+,%a0@+
0c18: d1fc 0000 003e         addal #62,%a0
0c1e: 10d9                   moveb %a1@+,%a0@+
0c20: 10d9                   moveb %a1@+,%a0@+
0c22: d1fc 0000 003e         addal #62,%a0
0c28: 10d9                   moveb %a1@+,%a0@+
0c2a: 10d9                   moveb %a1@+,%a0@+
0c2c: d1fc 0000 003e         addal #62,%a0
0c32: 10d9                   moveb %a1@+,%a0@+
0c34: 10d9                   moveb %a1@+,%a0@+
0c36: d1fc 0000 003e         addal #62,%a0
0c3c: 10d9                   moveb %a1@+,%a0@+
0c3e: 10d9                   moveb %a1@+,%a0@+
0c40: d1fc 0000 003e         addal #62,%a0
0c46: 10d9                   moveb %a1@+,%a0@+
0c48: 10d9                   moveb %a1@+,%a0@+
0c4a: d1fc 0000 003e         addal #62,%a0
0c50: 10d9                   moveb %a1@+,%a0@+
0c52: 10d9                   moveb %a1@+,%a0@+
0c54: d1fc 0000 003e         addal #62,%a0
0c5a: 10d9                   moveb %a1@+,%a0@+
0c5c: 10d9                   moveb %a1@+,%a0@+
0c5e: d1fc 0000 003e         addal #62,%a0
0c64: 10d9                   moveb %a1@+,%a0@+
0c66: 10d9                   moveb %a1@+,%a0@+
0c68: d1fc 0000 003e         addal #62,%a0
0c6e: 4cdf 0300              moveml %sp@+,%a0-%a1
0c72: dffc 0000 0008         addal #8,%sp
0c78: 202e fffc              movel %fp@(-4),%d0
0c7c: 720a                   moveq #10,%d1
0c7e: 4ead 010a              jsr %a5@(266)   ; JT[29] -> CODE1:0020
0c82: 2d40 fffc              movel %d0,%fp@(-4)
0c86: 202d a1ce              movel %a5@(-24114),%d0
0c8a: d0ae 0008              addl %fp@(8),%d0
0c8e: 5480                   addql #2,%d0
0c90: 2f00                   movel %d0,%sp@-
0c92: 202e fffc              movel %fp@(-4),%d0
0c96: 720a                   moveq #10,%d1
0c98: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:0060
0c9c: eb88                   lsll #5,%d0
0c9e: d0ad abf2              addl %a5@(-21518),%d0
0ca2: 2f00                   movel %d0,%sp@-
0ca4: 48e7 00c0              moveml %a0-%a1,%sp@-
0ca8: 226f 0008              moveal %sp@(8),%a1
0cac: 206f 000c              moveal %sp@(12),%a0
0cb0: 10d9                   moveb %a1@+,%a0@+
0cb2: 10d9                   moveb %a1@+,%a0@+
0cb4: d1fc 0000 003e         addal #62,%a0
0cba: 10d9                   moveb %a1@+,%a0@+
0cbc: 10d9                   moveb %a1@+,%a0@+
0cbe: d1fc 0000 003e         addal #62,%a0
0cc4: 10d9                   moveb %a1@+,%a0@+
0cc6: 10d9                   moveb %a1@+,%a0@+
0cc8: d1fc 0000 003e         addal #62,%a0
0cce: 10d9                   moveb %a1@+,%a0@+
0cd0: 10d9                   moveb %a1@+,%a0@+
0cd2: d1fc 0000 003e         addal #62,%a0
0cd8: 10d9                   moveb %a1@+,%a0@+
0cda: 10d9                   moveb %a1@+,%a0@+
0cdc: d1fc 0000 003e         addal #62,%a0
0ce2: 10d9                   moveb %a1@+,%a0@+
0ce4: 10d9                   moveb %a1@+,%a0@+
0ce6: d1fc 0000 003e         addal #62,%a0
0cec: 10d9                   moveb %a1@+,%a0@+
0cee: 10d9                   moveb %a1@+,%a0@+
0cf0: d1fc 0000 003e         addal #62,%a0
0cf6: 10d9                   moveb %a1@+,%a0@+
0cf8: 10d9                   moveb %a1@+,%a0@+
0cfa: d1fc 0000 003e         addal #62,%a0
0d00: 10d9                   moveb %a1@+,%a0@+
0d02: 10d9                   moveb %a1@+,%a0@+
0d04: d1fc 0000 003e         addal #62,%a0
0d0a: 10d9                   moveb %a1@+,%a0@+
0d0c: 10d9                   moveb %a1@+,%a0@+
0d0e: d1fc 0000 003e         addal #62,%a0
0d14: 10d9                   moveb %a1@+,%a0@+
0d16: 10d9                   moveb %a1@+,%a0@+
0d18: d1fc 0000 003e         addal #62,%a0
0d1e: 10d9                   moveb %a1@+,%a0@+
0d20: 10d9                   moveb %a1@+,%a0@+
0d22: d1fc 0000 003e         addal #62,%a0
0d28: 10d9                   moveb %a1@+,%a0@+
0d2a: 10d9                   moveb %a1@+,%a0@+
0d2c: d1fc 0000 003e         addal #62,%a0
0d32: 10d9                   moveb %a1@+,%a0@+
0d34: 10d9                   moveb %a1@+,%a0@+
0d36: d1fc 0000 003e         addal #62,%a0
0d3c: 10d9                   moveb %a1@+,%a0@+
0d3e: 10d9                   moveb %a1@+,%a0@+
0d40: d1fc 0000 003e         addal #62,%a0
0d46: 10d9                   moveb %a1@+,%a0@+
0d48: 10d9                   moveb %a1@+,%a0@+
0d4a: d1fc 0000 003e         addal #62,%a0
0d50: 4cdf 0300              moveml %sp@+,%a0-%a1
0d54: dffc 0000 0008         addal #8,%sp
0d5a: 202e fffc              movel %fp@(-4),%d0
0d5e: 720a                   moveq #10,%d1
0d60: 4ead 010a              jsr %a5@(266)   ; JT[29] -> CODE1:0020
0d64: 2d40 fffc              movel %d0,%fp@(-4)
0d68: 202d a1ce              movel %a5@(-24114),%d0
0d6c: d0ae 0008              addl %fp@(8),%d0
0d70: 2f00                   movel %d0,%sp@-
0d72: 202e fffc              movel %fp@(-4),%d0
0d76: 720a                   moveq #10,%d1
0d78: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:0060
0d7c: eb88                   lsll #5,%d0
0d7e: d0ad abf2              addl %a5@(-21518),%d0
0d82: 2f00                   movel %d0,%sp@-
0d84: 48e7 00c0              moveml %a0-%a1,%sp@-
0d88: 226f 0008              moveal %sp@(8),%a1
0d8c: 206f 000c              moveal %sp@(12),%a0
0d90: 10d9                   moveb %a1@+,%a0@+
0d92: 10d9                   moveb %a1@+,%a0@+
0d94: d1fc 0000 003e         addal #62,%a0
0d9a: 10d9                   moveb %a1@+,%a0@+
0d9c: 10d9                   moveb %a1@+,%a0@+
0d9e: d1fc 0000 003e         addal #62,%a0
0da4: 10d9                   moveb %a1@+,%a0@+
0da6: 10d9                   moveb %a1@+,%a0@+
0da8: d1fc 0000 003e         addal #62,%a0
0dae: 10d9                   moveb %a1@+,%a0@+
0db0: 10d9                   moveb %a1@+,%a0@+
0db2: d1fc 0000 003e         addal #62,%a0
0db8: 10d9                   moveb %a1@+,%a0@+
0dba: 10d9                   moveb %a1@+,%a0@+
0dbc: d1fc 0000 003e         addal #62,%a0
0dc2: 10d9                   moveb %a1@+,%a0@+
0dc4: 10d9                   moveb %a1@+,%a0@+
0dc6: d1fc 0000 003e         addal #62,%a0
0dcc: 10d9                   moveb %a1@+,%a0@+
0dce: 10d9                   moveb %a1@+,%a0@+
0dd0: d1fc 0000 003e         addal #62,%a0
0dd6: 10d9                   moveb %a1@+,%a0@+
0dd8: 10d9                   moveb %a1@+,%a0@+
0dda: d1fc 0000 003e         addal #62,%a0
0de0: 10d9                   moveb %a1@+,%a0@+
0de2: 10d9                   moveb %a1@+,%a0@+
0de4: d1fc 0000 003e         addal #62,%a0
0dea: 10d9                   moveb %a1@+,%a0@+
0dec: 10d9                   moveb %a1@+,%a0@+
0dee: d1fc 0000 003e         addal #62,%a0
0df4: 10d9                   moveb %a1@+,%a0@+
0df6: 10d9                   moveb %a1@+,%a0@+
0df8: d1fc 0000 003e         addal #62,%a0
0dfe: 10d9                   moveb %a1@+,%a0@+
0e00: 10d9                   moveb %a1@+,%a0@+
0e02: d1fc 0000 003e         addal #62,%a0
0e08: 10d9                   moveb %a1@+,%a0@+
0e0a: 10d9                   moveb %a1@+,%a0@+
0e0c: d1fc 0000 003e         addal #62,%a0
0e12: 10d9                   moveb %a1@+,%a0@+
0e14: 10d9                   moveb %a1@+,%a0@+
0e16: d1fc 0000 003e         addal #62,%a0
0e1c: 10d9                   moveb %a1@+,%a0@+
0e1e: 10d9                   moveb %a1@+,%a0@+
0e20: d1fc 0000 003e         addal #62,%a0
0e26: 10d9                   moveb %a1@+,%a0@+
0e28: 10d9                   moveb %a1@+,%a0@+
0e2a: d1fc 0000 003e         addal #62,%a0
0e30: 4cdf 0300              moveml %sp@+,%a0-%a1
0e34: dffc 0000 0008         addal #8,%sp
0e3a: 4e5e                   unlk %fp
0e3c: 205f                   moveal %sp@+,%a0
0e3e: 508f                   addql #8,%sp
0e40: 4ed0                   jmp %a0@
0e42: c452                   andw %a2@,%d2
0e44: 4157                   .short 0x4157
0e46: 3444                   moveaw %d4,%a2
0e48: 4947                   .short 0x4947
0e4a: 0000 0000              orib #0,%d0

; ===== entry JT[91] A5+762 =====
0e4e: 4e56 fffc              linkw %fp,#-4
0e52: 202d a1ce              movel %a5@(-24114),%d0
0e56: d0ae 0008              addl %fp@(8),%d0
0e5a: 0680 0000 000a         addil #10,%d0
0e60: 2f00                   movel %d0,%sp@-
0e62: 202e 000c              movel %fp@(12),%d0
0e66: 720a                   moveq #10,%d1
0e68: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:0060
0e6c: eb88                   lsll #5,%d0
0e6e: d0ad abf2              addl %a5@(-21518),%d0
0e72: 2f00                   movel %d0,%sp@-
0e74: 48e7 00c0              moveml %a0-%a1,%sp@-
0e78: 226f 0008              moveal %sp@(8),%a1
0e7c: 206f 000c              moveal %sp@(12),%a0
0e80: 10d9                   moveb %a1@+,%a0@+
0e82: 10d9                   moveb %a1@+,%a0@+
0e84: d1fc 0000 003e         addal #62,%a0
0e8a: 10d9                   moveb %a1@+,%a0@+
0e8c: 10d9                   moveb %a1@+,%a0@+
0e8e: d1fc 0000 003e         addal #62,%a0
0e94: 10d9                   moveb %a1@+,%a0@+
0e96: 10d9                   moveb %a1@+,%a0@+
0e98: d1fc 0000 003e         addal #62,%a0
0e9e: 10d9                   moveb %a1@+,%a0@+
0ea0: 10d9                   moveb %a1@+,%a0@+
0ea2: d1fc 0000 003e         addal #62,%a0
0ea8: 10d9                   moveb %a1@+,%a0@+
0eaa: 10d9                   moveb %a1@+,%a0@+
0eac: d1fc 0000 003e         addal #62,%a0
0eb2: 10d9                   moveb %a1@+,%a0@+
0eb4: 10d9                   moveb %a1@+,%a0@+
0eb6: d1fc 0000 003e         addal #62,%a0
0ebc: 10d9                   moveb %a1@+,%a0@+
0ebe: 10d9                   moveb %a1@+,%a0@+
0ec0: d1fc 0000 003e         addal #62,%a0
0ec6: 10d9                   moveb %a1@+,%a0@+
0ec8: 10d9                   moveb %a1@+,%a0@+
0eca: d1fc 0000 003e         addal #62,%a0
0ed0: 10d9                   moveb %a1@+,%a0@+
0ed2: 10d9                   moveb %a1@+,%a0@+
0ed4: d1fc 0000 003e         addal #62,%a0
0eda: 10d9                   moveb %a1@+,%a0@+
0edc: 10d9                   moveb %a1@+,%a0@+
0ede: d1fc 0000 003e         addal #62,%a0
0ee4: 10d9                   moveb %a1@+,%a0@+
0ee6: 10d9                   moveb %a1@+,%a0@+
0ee8: d1fc 0000 003e         addal #62,%a0
0eee: 10d9                   moveb %a1@+,%a0@+
0ef0: 10d9                   moveb %a1@+,%a0@+
0ef2: d1fc 0000 003e         addal #62,%a0
0ef8: 10d9                   moveb %a1@+,%a0@+
0efa: 10d9                   moveb %a1@+,%a0@+
0efc: d1fc 0000 003e         addal #62,%a0
0f02: 10d9                   moveb %a1@+,%a0@+
0f04: 10d9                   moveb %a1@+,%a0@+
0f06: d1fc 0000 003e         addal #62,%a0
0f0c: 10d9                   moveb %a1@+,%a0@+
0f0e: 10d9                   moveb %a1@+,%a0@+
0f10: d1fc 0000 003e         addal #62,%a0
0f16: 10d9                   moveb %a1@+,%a0@+
0f18: 10d9                   moveb %a1@+,%a0@+
0f1a: d1fc 0000 003e         addal #62,%a0
0f20: 4cdf 0300              moveml %sp@+,%a0-%a1
0f24: dffc 0000 0008         addal #8,%sp
0f2a: 202e 000c              movel %fp@(12),%d0
0f2e: 720a                   moveq #10,%d1
0f30: 4ead 010a              jsr %a5@(266)   ; JT[29] -> CODE1:0020
0f34: 2d40 fffc              movel %d0,%fp@(-4)
0f38: 202d a1ce              movel %a5@(-24114),%d0
0f3c: d0ae 0008              addl %fp@(8),%d0
0f40: 5080                   addql #8,%d0
0f42: 2f00                   movel %d0,%sp@-
0f44: 202e fffc              movel %fp@(-4),%d0
0f48: 720a                   moveq #10,%d1
0f4a: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:0060
0f4e: eb88                   lsll #5,%d0
0f50: d0ad abf2              addl %a5@(-21518),%d0
0f54: 2f00                   movel %d0,%sp@-
0f56: 48e7 00c0              moveml %a0-%a1,%sp@-
0f5a: 226f 0008              moveal %sp@(8),%a1
0f5e: 206f 000c              moveal %sp@(12),%a0
0f62: 10d9                   moveb %a1@+,%a0@+
0f64: 10d9                   moveb %a1@+,%a0@+
0f66: d1fc 0000 003e         addal #62,%a0
0f6c: 10d9                   moveb %a1@+,%a0@+
0f6e: 10d9                   moveb %a1@+,%a0@+
0f70: d1fc 0000 003e         addal #62,%a0
0f76: 10d9                   moveb %a1@+,%a0@+
0f78: 10d9                   moveb %a1@+,%a0@+
0f7a: d1fc 0000 003e         addal #62,%a0
0f80: 10d9                   moveb %a1@+,%a0@+
0f82: 10d9                   moveb %a1@+,%a0@+
0f84: d1fc 0000 003e         addal #62,%a0
0f8a: 10d9                   moveb %a1@+,%a0@+
0f8c: 10d9                   moveb %a1@+,%a0@+
0f8e: d1fc 0000 003e         addal #62,%a0
0f94: 10d9                   moveb %a1@+,%a0@+
0f96: 10d9                   moveb %a1@+,%a0@+
0f98: d1fc 0000 003e         addal #62,%a0
0f9e: 10d9                   moveb %a1@+,%a0@+
0fa0: 10d9                   moveb %a1@+,%a0@+
0fa2: d1fc 0000 003e         addal #62,%a0
0fa8: 10d9                   moveb %a1@+,%a0@+
0faa: 10d9                   moveb %a1@+,%a0@+
0fac: d1fc 0000 003e         addal #62,%a0
0fb2: 10d9                   moveb %a1@+,%a0@+
0fb4: 10d9                   moveb %a1@+,%a0@+
0fb6: d1fc 0000 003e         addal #62,%a0
0fbc: 10d9                   moveb %a1@+,%a0@+
0fbe: 10d9                   moveb %a1@+,%a0@+
0fc0: d1fc 0000 003e         addal #62,%a0
0fc6: 10d9                   moveb %a1@+,%a0@+
0fc8: 10d9                   moveb %a1@+,%a0@+
0fca: d1fc 0000 003e         addal #62,%a0
0fd0: 10d9                   moveb %a1@+,%a0@+
0fd2: 10d9                   moveb %a1@+,%a0@+
0fd4: d1fc 0000 003e         addal #62,%a0
0fda: 10d9                   moveb %a1@+,%a0@+
0fdc: 10d9                   moveb %a1@+,%a0@+
0fde: d1fc 0000 003e         addal #62,%a0
0fe4: 10d9                   moveb %a1@+,%a0@+
0fe6: 10d9                   moveb %a1@+,%a0@+
0fe8: d1fc 0000 003e         addal #62,%a0
0fee: 10d9                   moveb %a1@+,%a0@+
0ff0: 10d9                   moveb %a1@+,%a0@+
0ff2: d1fc 0000 003e         addal #62,%a0
0ff8: 10d9                   moveb %a1@+,%a0@+
0ffa: 10d9                   moveb %a1@+,%a0@+
0ffc: d1fc 0000 003e         addal #62,%a0
1002: 4cdf 0300              moveml %sp@+,%a0-%a1
1006: dffc 0000 0008         addal #8,%sp
100c: 202e fffc              movel %fp@(-4),%d0
1010: 720a                   moveq #10,%d1
1012: 4ead 010a              jsr %a5@(266)   ; JT[29] -> CODE1:0020
1016: 2d40 fffc              movel %d0,%fp@(-4)
101a: 202d a1ce              movel %a5@(-24114),%d0
101e: d0ae 0008              addl %fp@(8),%d0
1022: 5c80                   addql #6,%d0
1024: 2f00                   movel %d0,%sp@-
1026: 202e fffc              movel %fp@(-4),%d0
102a: 720a                   moveq #10,%d1
102c: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:0060
1030: eb88                   lsll #5,%d0
1032: d0ad abf2              addl %a5@(-21518),%d0
1036: 2f00                   movel %d0,%sp@-
1038: 48e7 00c0              moveml %a0-%a1,%sp@-
103c: 226f 0008              moveal %sp@(8),%a1
1040: 206f 000c              moveal %sp@(12),%a0
1044: 10d9                   moveb %a1@+,%a0@+
1046: 10d9                   moveb %a1@+,%a0@+
1048: d1fc 0000 003e         addal #62,%a0
104e: 10d9                   moveb %a1@+,%a0@+
1050: 10d9                   moveb %a1@+,%a0@+
1052: d1fc 0000 003e         addal #62,%a0
1058: 10d9                   moveb %a1@+,%a0@+
105a: 10d9                   moveb %a1@+,%a0@+
105c: d1fc 0000 003e         addal #62,%a0
1062: 10d9                   moveb %a1@+,%a0@+
1064: 10d9                   moveb %a1@+,%a0@+
1066: d1fc 0000 003e         addal #62,%a0
106c: 10d9                   moveb %a1@+,%a0@+
106e: 10d9                   moveb %a1@+,%a0@+
1070: d1fc 0000 003e         addal #62,%a0
1076: 10d9                   moveb %a1@+,%a0@+
1078: 10d9                   moveb %a1@+,%a0@+
107a: d1fc 0000 003e         addal #62,%a0
1080: 10d9                   moveb %a1@+,%a0@+
1082: 10d9                   moveb %a1@+,%a0@+
1084: d1fc 0000 003e         addal #62,%a0
108a: 10d9                   moveb %a1@+,%a0@+
108c: 10d9                   moveb %a1@+,%a0@+
108e: d1fc 0000 003e         addal #62,%a0
1094: 10d9                   moveb %a1@+,%a0@+
1096: 10d9                   moveb %a1@+,%a0@+
1098: d1fc 0000 003e         addal #62,%a0
109e: 10d9                   moveb %a1@+,%a0@+
10a0: 10d9                   moveb %a1@+,%a0@+
10a2: d1fc 0000 003e         addal #62,%a0
10a8: 10d9                   moveb %a1@+,%a0@+
10aa: 10d9                   moveb %a1@+,%a0@+
10ac: d1fc 0000 003e         addal #62,%a0
10b2: 10d9                   moveb %a1@+,%a0@+
10b4: 10d9                   moveb %a1@+,%a0@+
10b6: d1fc 0000 003e         addal #62,%a0
10bc: 10d9                   moveb %a1@+,%a0@+
10be: 10d9                   moveb %a1@+,%a0@+
10c0: d1fc 0000 003e         addal #62,%a0
10c6: 10d9                   moveb %a1@+,%a0@+
10c8: 10d9                   moveb %a1@+,%a0@+
10ca: d1fc 0000 003e         addal #62,%a0
10d0: 10d9                   moveb %a1@+,%a0@+
10d2: 10d9                   moveb %a1@+,%a0@+
10d4: d1fc 0000 003e         addal #62,%a0
10da: 10d9                   moveb %a1@+,%a0@+
10dc: 10d9                   moveb %a1@+,%a0@+
10de: d1fc 0000 003e         addal #62,%a0
10e4: 4cdf 0300              moveml %sp@+,%a0-%a1
10e8: dffc 0000 0008         addal #8,%sp
10ee: 202e fffc              movel %fp@(-4),%d0
10f2: 720a                   moveq #10,%d1
10f4: 4ead 010a              jsr %a5@(266)   ; JT[29] -> CODE1:0020
10f8: 2d40 fffc              movel %d0,%fp@(-4)
10fc: 202d a1ce              movel %a5@(-24114),%d0
1100: d0ae 0008              addl %fp@(8),%d0
1104: 5880                   addql #4,%d0
1106: 2f00                   movel %d0,%sp@-
1108: 202e fffc              movel %fp@(-4),%d0
110c: 720a                   moveq #10,%d1
110e: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:0060
1112: eb88                   lsll #5,%d0
1114: d0ad abf2              addl %a5@(-21518),%d0
1118: 2f00                   movel %d0,%sp@-
111a: 48e7 00c0              moveml %a0-%a1,%sp@-
111e: 226f 0008              moveal %sp@(8),%a1
1122: 206f 000c              moveal %sp@(12),%a0
1126: 10d9                   moveb %a1@+,%a0@+
1128: 10d9                   moveb %a1@+,%a0@+
112a: d1fc 0000 003e         addal #62,%a0
1130: 10d9                   moveb %a1@+,%a0@+
1132: 10d9                   moveb %a1@+,%a0@+
1134: d1fc 0000 003e         addal #62,%a0
113a: 10d9                   moveb %a1@+,%a0@+
113c: 10d9                   moveb %a1@+,%a0@+
113e: d1fc 0000 003e         addal #62,%a0
1144: 10d9                   moveb %a1@+,%a0@+
1146: 10d9                   moveb %a1@+,%a0@+
1148: d1fc 0000 003e         addal #62,%a0
114e: 10d9                   moveb %a1@+,%a0@+
1150: 10d9                   moveb %a1@+,%a0@+
1152: d1fc 0000 003e         addal #62,%a0
1158: 10d9                   moveb %a1@+,%a0@+
115a: 10d9                   moveb %a1@+,%a0@+
115c: d1fc 0000 003e         addal #62,%a0
1162: 10d9                   moveb %a1@+,%a0@+
1164: 10d9                   moveb %a1@+,%a0@+
1166: d1fc 0000 003e         addal #62,%a0
116c: 10d9                   moveb %a1@+,%a0@+
116e: 10d9                   moveb %a1@+,%a0@+
1170: d1fc 0000 003e         addal #62,%a0
1176: 10d9                   moveb %a1@+,%a0@+
1178: 10d9                   moveb %a1@+,%a0@+
117a: d1fc 0000 003e         addal #62,%a0
1180: 10d9                   moveb %a1@+,%a0@+
1182: 10d9                   moveb %a1@+,%a0@+
1184: d1fc 0000 003e         addal #62,%a0
118a: 10d9                   moveb %a1@+,%a0@+
118c: 10d9                   moveb %a1@+,%a0@+
118e: d1fc 0000 003e         addal #62,%a0
1194: 10d9                   moveb %a1@+,%a0@+
1196: 10d9                   moveb %a1@+,%a0@+
1198: d1fc 0000 003e         addal #62,%a0
119e: 10d9                   moveb %a1@+,%a0@+
11a0: 10d9                   moveb %a1@+,%a0@+
11a2: d1fc 0000 003e         addal #62,%a0
11a8: 10d9                   moveb %a1@+,%a0@+
11aa: 10d9                   moveb %a1@+,%a0@+
11ac: d1fc 0000 003e         addal #62,%a0
11b2: 10d9                   moveb %a1@+,%a0@+
11b4: 10d9                   moveb %a1@+,%a0@+
11b6: d1fc 0000 003e         addal #62,%a0
11bc: 10d9                   moveb %a1@+,%a0@+
11be: 10d9                   moveb %a1@+,%a0@+
11c0: d1fc 0000 003e         addal #62,%a0
11c6: 4cdf 0300              moveml %sp@+,%a0-%a1
11ca: dffc 0000 0008         addal #8,%sp
11d0: 202e fffc              movel %fp@(-4),%d0
11d4: 720a                   moveq #10,%d1
11d6: 4ead 010a              jsr %a5@(266)   ; JT[29] -> CODE1:0020
11da: 2d40 fffc              movel %d0,%fp@(-4)
11de: 202d a1ce              movel %a5@(-24114),%d0
11e2: d0ae 0008              addl %fp@(8),%d0
11e6: 5480                   addql #2,%d0
11e8: 2f00                   movel %d0,%sp@-
11ea: 202e fffc              movel %fp@(-4),%d0
11ee: 720a                   moveq #10,%d1
11f0: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:0060
11f4: eb88                   lsll #5,%d0
11f6: d0ad abf2              addl %a5@(-21518),%d0
11fa: 2f00                   movel %d0,%sp@-
11fc: 48e7 00c0              moveml %a0-%a1,%sp@-
1200: 226f 0008              moveal %sp@(8),%a1
1204: 206f 000c              moveal %sp@(12),%a0
1208: 10d9                   moveb %a1@+,%a0@+
120a: 10d9                   moveb %a1@+,%a0@+
120c: d1fc 0000 003e         addal #62,%a0
1212: 10d9                   moveb %a1@+,%a0@+
1214: 10d9                   moveb %a1@+,%a0@+
1216: d1fc 0000 003e         addal #62,%a0
121c: 10d9                   moveb %a1@+,%a0@+
121e: 10d9                   moveb %a1@+,%a0@+
1220: d1fc 0000 003e         addal #62,%a0
1226: 10d9                   moveb %a1@+,%a0@+
1228: 10d9                   moveb %a1@+,%a0@+
122a: d1fc 0000 003e         addal #62,%a0
1230: 10d9                   moveb %a1@+,%a0@+
1232: 10d9                   moveb %a1@+,%a0@+
1234: d1fc 0000 003e         addal #62,%a0
123a: 10d9                   moveb %a1@+,%a0@+
123c: 10d9                   moveb %a1@+,%a0@+
123e: d1fc 0000 003e         addal #62,%a0
1244: 10d9                   moveb %a1@+,%a0@+
1246: 10d9                   moveb %a1@+,%a0@+
1248: d1fc 0000 003e         addal #62,%a0
124e: 10d9                   moveb %a1@+,%a0@+
1250: 10d9                   moveb %a1@+,%a0@+
1252: d1fc 0000 003e         addal #62,%a0
1258: 10d9                   moveb %a1@+,%a0@+
125a: 10d9                   moveb %a1@+,%a0@+
125c: d1fc 0000 003e         addal #62,%a0
1262: 10d9                   moveb %a1@+,%a0@+
1264: 10d9                   moveb %a1@+,%a0@+
1266: d1fc 0000 003e         addal #62,%a0
126c: 10d9                   moveb %a1@+,%a0@+
126e: 10d9                   moveb %a1@+,%a0@+
1270: d1fc 0000 003e         addal #62,%a0
1276: 10d9                   moveb %a1@+,%a0@+
1278: 10d9                   moveb %a1@+,%a0@+
127a: d1fc 0000 003e         addal #62,%a0
1280: 10d9                   moveb %a1@+,%a0@+
1282: 10d9                   moveb %a1@+,%a0@+
1284: d1fc 0000 003e         addal #62,%a0
128a: 10d9                   moveb %a1@+,%a0@+
128c: 10d9                   moveb %a1@+,%a0@+
128e: d1fc 0000 003e         addal #62,%a0
1294: 10d9                   moveb %a1@+,%a0@+
1296: 10d9                   moveb %a1@+,%a0@+
1298: d1fc 0000 003e         addal #62,%a0
129e: 10d9                   moveb %a1@+,%a0@+
12a0: 10d9                   moveb %a1@+,%a0@+
12a2: d1fc 0000 003e         addal #62,%a0
12a8: 4cdf 0300              moveml %sp@+,%a0-%a1
12ac: dffc 0000 0008         addal #8,%sp
12b2: 202e fffc              movel %fp@(-4),%d0
12b6: 720a                   moveq #10,%d1
12b8: 4ead 010a              jsr %a5@(266)   ; JT[29] -> CODE1:0020
12bc: 2d40 fffc              movel %d0,%fp@(-4)
12c0: 202d a1ce              movel %a5@(-24114),%d0
12c4: d0ae 0008              addl %fp@(8),%d0
12c8: 2f00                   movel %d0,%sp@-
12ca: 202e fffc              movel %fp@(-4),%d0
12ce: 720a                   moveq #10,%d1
12d0: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:0060
12d4: eb88                   lsll #5,%d0
12d6: d0ad abf2              addl %a5@(-21518),%d0
12da: 2f00                   movel %d0,%sp@-
12dc: 48e7 00c0              moveml %a0-%a1,%sp@-
12e0: 226f 0008              moveal %sp@(8),%a1
12e4: 206f 000c              moveal %sp@(12),%a0
12e8: 10d9                   moveb %a1@+,%a0@+
12ea: 10d9                   moveb %a1@+,%a0@+
12ec: d1fc 0000 003e         addal #62,%a0
12f2: 10d9                   moveb %a1@+,%a0@+
12f4: 10d9                   moveb %a1@+,%a0@+
12f6: d1fc 0000 003e         addal #62,%a0
12fc: 10d9                   moveb %a1@+,%a0@+
12fe: 10d9                   moveb %a1@+,%a0@+
1300: d1fc 0000 003e         addal #62,%a0
1306: 10d9                   moveb %a1@+,%a0@+
1308: 10d9                   moveb %a1@+,%a0@+
130a: d1fc 0000 003e         addal #62,%a0
1310: 10d9                   moveb %a1@+,%a0@+
1312: 10d9                   moveb %a1@+,%a0@+
1314: d1fc 0000 003e         addal #62,%a0
131a: 10d9                   moveb %a1@+,%a0@+
131c: 10d9                   moveb %a1@+,%a0@+
131e: d1fc 0000 003e         addal #62,%a0
1324: 10d9                   moveb %a1@+,%a0@+
1326: 10d9                   moveb %a1@+,%a0@+
1328: d1fc 0000 003e         addal #62,%a0
132e: 10d9                   moveb %a1@+,%a0@+
1330: 10d9                   moveb %a1@+,%a0@+
1332: d1fc 0000 003e         addal #62,%a0
1338: 10d9                   moveb %a1@+,%a0@+
133a: 10d9                   moveb %a1@+,%a0@+
133c: d1fc 0000 003e         addal #62,%a0
1342: 10d9                   moveb %a1@+,%a0@+
1344: 10d9                   moveb %a1@+,%a0@+
1346: d1fc 0000 003e         addal #62,%a0
134c: 10d9                   moveb %a1@+,%a0@+
134e: 10d9                   moveb %a1@+,%a0@+
1350: d1fc 0000 003e         addal #62,%a0
1356: 10d9                   moveb %a1@+,%a0@+
1358: 10d9                   moveb %a1@+,%a0@+
135a: d1fc 0000 003e         addal #62,%a0
1360: 10d9                   moveb %a1@+,%a0@+
1362: 10d9                   moveb %a1@+,%a0@+
1364: d1fc 0000 003e         addal #62,%a0
136a: 10d9                   moveb %a1@+,%a0@+
136c: 10d9                   moveb %a1@+,%a0@+
136e: d1fc 0000 003e         addal #62,%a0
1374: 10d9                   moveb %a1@+,%a0@+
1376: 10d9                   moveb %a1@+,%a0@+
1378: d1fc 0000 003e         addal #62,%a0
137e: 10d9                   moveb %a1@+,%a0@+
1380: 10d9                   moveb %a1@+,%a0@+
1382: d1fc 0000 003e         addal #62,%a0
1388: 4cdf 0300              moveml %sp@+,%a0-%a1
138c: dffc 0000 0008         addal #8,%sp
1392: 4e5e                   unlk %fp
1394: 205f                   moveal %sp@+,%a0
1396: 508f                   addql #8,%sp
1398: 4ed0                   jmp %a0@
139a: c452                   andw %a2@,%d2
139c: 4157                   .short 0x4157
139e: 3644                   moveaw %d4,%a3
13a0: 4947                   .short 0x4947
13a2: 0000 0000              orib #0,%d0

; ===== entry JT[74] A5+626 =====
13a6: 4e56 0000              linkw %fp,#0
13aa: 4a2d a4fd              tstb %a5@(-23299)
13ae: 6700 001e              beqw 0x13ce
13b2: 2f2d a51c              movel %a5@(-23268),%sp@-
13b6: 2f3c 0000 2034         movel #8244,%sp@-
13bc: 4ead 02fa              jsr %a5@(762)   ; JT[91] -> CODE6:0e4e
13c0: 2f2d a518              movel %a5@(-23272),%sp@-
13c4: 2f3c 0000 2678         movel #9848,%sp@-
13ca: 4ead 02f2              jsr %a5@(754)   ; JT[90] -> CODE6:0abe
13ce: 4a2d a523              tstb %a5@(-23261)
13d2: 6700 001e              beqw 0x13f2
13d6: 2f2d a542              movel %a5@(-23230),%sp@-
13da: 2f3c 0000 3f74         movel #16244,%sp@-
13e0: 4ead 02fa              jsr %a5@(762)   ; JT[91] -> CODE6:0e4e
13e4: 2f2d a53e              movel %a5@(-23234),%sp@-
13e8: 2f3c 0000 45b8         movel #17848,%sp@-
13ee: 4ead 02f2              jsr %a5@(754)   ; JT[90] -> CODE6:0abe
13f2: 4e5e                   unlk %fp
13f4: 4e75                   rts
13f6: c452                   andw %a2@,%d2
13f8: 4157                   .short 0x4157
13fa: 5343                   subqw #1,%d3
13fc: 4f52                   .short 0x4f52
13fe: 0000 0000              orib #0,%d0

; ===== entry JT[75] A5+634 =====
1402: 4e56 0000              linkw %fp,#0
1406: 302e 0008              movew %fp@(8),%d0
140a: 48c0                   extl %d0
140c: 2f00                   movel %d0,%sp@-
140e: 202d a1ce              movel %a5@(-24114),%d0
1412: 0680 0000 0033         addil #51,%d0
1418: 2f00                   movel %d0,%sp@-
141a: 4ead 02ea              jsr %a5@(746)   ; JT[89] -> CODE6:090a
141e: 4e5e                   unlk %fp
1420: 205f                   moveal %sp@+,%a0
1422: 548f                   addql #2,%sp
1424: 4ed0                   jmp %a0@
1426: c452                   andw %a2@,%d2
1428: 4157                   .short 0x4157
142a: 434c                   .short 0x434c
142c: 4f43                   .short 0x4f43
142e: 0000 0000              orib #0,%d0

; ===== entry JT[76] A5+642 =====
1432: 4e56 0000              linkw %fp,#0
1436: 202d a1ce              movel %a5@(-24114),%d0
143a: 0680 0000 0033         addil #51,%d0
1440: 5480                   addql #2,%d0
1442: 2f00                   movel %d0,%sp@-
1444: 3f3c ffff              movew #-1,%sp@-
1448: 48e7 c080              moveml %d0-%d1/%a0,%sp@-
144c: 206f 000e              moveal %sp@(14),%a0
1450: 302f 000c              movew %sp@(12),%d0
1454: 3200                   movew %d0,%d1
1456: e859                   rorw #4,%d1
1458: e859                   rorw #4,%d1
145a: 8318                   orb %d1,%a0@+
145c: 8118                   orb %d0,%a0@+
145e: d1fc 0000 003e         addal #62,%a0
1464: 8318                   orb %d1,%a0@+
1466: 8118                   orb %d0,%a0@+
1468: d1fc 0000 003e         addal #62,%a0
146e: 8318                   orb %d1,%a0@+
1470: 8118                   orb %d0,%a0@+
1472: d1fc 0000 003e         addal #62,%a0
1478: 8318                   orb %d1,%a0@+
147a: 8118                   orb %d0,%a0@+
147c: d1fc 0000 003e         addal #62,%a0
1482: 8318                   orb %d1,%a0@+
1484: 8118                   orb %d0,%a0@+
1486: d1fc 0000 003e         addal #62,%a0
148c: 8318                   orb %d1,%a0@+
148e: 8118                   orb %d0,%a0@+
1490: d1fc 0000 003e         addal #62,%a0
1496: 8318                   orb %d1,%a0@+
1498: 8118                   orb %d0,%a0@+
149a: d1fc 0000 003e         addal #62,%a0
14a0: 8318                   orb %d1,%a0@+
14a2: 8118                   orb %d0,%a0@+
14a4: d1fc 0000 003e         addal #62,%a0
14aa: 8318                   orb %d1,%a0@+
14ac: 8118                   orb %d0,%a0@+
14ae: d1fc 0000 003e         addal #62,%a0
14b4: 8318                   orb %d1,%a0@+
14b6: 8118                   orb %d0,%a0@+
14b8: d1fc 0000 003e         addal #62,%a0
14be: 8318                   orb %d1,%a0@+
14c0: 8118                   orb %d0,%a0@+
14c2: d1fc 0000 003e         addal #62,%a0
14c8: 8318                   orb %d1,%a0@+
14ca: 8118                   orb %d0,%a0@+
14cc: d1fc 0000 003e         addal #62,%a0
14d2: 8318                   orb %d1,%a0@+
14d4: 8118                   orb %d0,%a0@+
14d6: d1fc 0000 003e         addal #62,%a0
14dc: 8318                   orb %d1,%a0@+
14de: 8118                   orb %d0,%a0@+
14e0: d1fc 0000 003e         addal #62,%a0
14e6: 8318                   orb %d1,%a0@+
14e8: 8118                   orb %d0,%a0@+
14ea: d1fc 0000 003e         addal #62,%a0
14f0: 8318                   orb %d1,%a0@+
14f2: 8118                   orb %d0,%a0@+
14f4: d1fc 0000 003e         addal #62,%a0
14fa: 4cdf 0103              moveml %sp@+,%d0-%d1/%a0
14fe: dffc 0000 0006         addal #6,%sp
1504: 202d a1ce              movel %a5@(-24114),%d0
1508: 0680 0000 0033         addil #51,%d0
150e: 2f00                   movel %d0,%sp@-
1510: 3f3c ffff              movew #-1,%sp@-
1514: 48e7 c080              moveml %d0-%d1/%a0,%sp@-
1518: 206f 000e              moveal %sp@(14),%a0
151c: 302f 000c              movew %sp@(12),%d0
1520: 3200                   movew %d0,%d1
1522: e859                   rorw #4,%d1
1524: e859                   rorw #4,%d1
1526: 8318                   orb %d1,%a0@+
1528: 8118                   orb %d0,%a0@+
152a: d1fc 0000 003e         addal #62,%a0
1530: 8318                   orb %d1,%a0@+
1532: 8118                   orb %d0,%a0@+
1534: d1fc 0000 003e         addal #62,%a0
153a: 8318                   orb %d1,%a0@+
153c: 8118                   orb %d0,%a0@+
153e: d1fc 0000 003e         addal #62,%a0
1544: 8318                   orb %d1,%a0@+
1546: 8118                   orb %d0,%a0@+
1548: d1fc 0000 003e         addal #62,%a0
154e: 8318                   orb %d1,%a0@+
1550: 8118                   orb %d0,%a0@+
1552: d1fc 0000 003e         addal #62,%a0
1558: 8318                   orb %d1,%a0@+
155a: 8118                   orb %d0,%a0@+
155c: d1fc 0000 003e         addal #62,%a0
1562: 8318                   orb %d1,%a0@+
1564: 8118                   orb %d0,%a0@+
1566: d1fc 0000 003e         addal #62,%a0
156c: 8318                   orb %d1,%a0@+
156e: 8118                   orb %d0,%a0@+
1570: d1fc 0000 003e         addal #62,%a0
1576: 8318                   orb %d1,%a0@+
1578: 8118                   orb %d0,%a0@+
157a: d1fc 0000 003e         addal #62,%a0
1580: 8318                   orb %d1,%a0@+
1582: 8118                   orb %d0,%a0@+
1584: d1fc 0000 003e         addal #62,%a0
158a: 8318                   orb %d1,%a0@+
158c: 8118                   orb %d0,%a0@+
158e: d1fc 0000 003e         addal #62,%a0
1594: 8318                   orb %d1,%a0@+
1596: 8118                   orb %d0,%a0@+
1598: d1fc 0000 003e         addal #62,%a0
159e: 8318                   orb %d1,%a0@+
15a0: 8118                   orb %d0,%a0@+
15a2: d1fc 0000 003e         addal #62,%a0
15a8: 8318                   orb %d1,%a0@+
15aa: 8118                   orb %d0,%a0@+
15ac: d1fc 0000 003e         addal #62,%a0
15b2: 8318                   orb %d1,%a0@+
15b4: 8118                   orb %d0,%a0@+
15b6: d1fc 0000 003e         addal #62,%a0
15bc: 8318                   orb %d1,%a0@+
15be: 8118                   orb %d0,%a0@+
15c0: d1fc 0000 003e         addal #62,%a0
15c6: 4cdf 0103              moveml %sp@+,%d0-%d1/%a0
15ca: dffc 0000 0006         addal #6,%sp
15d0: 4e5e                   unlk %fp
15d2: 4e75                   rts
15d4: c552                   andw %d2,%a2@
15d6: 4153                   .short 0x4153
15d8: 4543                   .short 0x4543
15da: 4c4f                   .short 0x4c4f
15dc: 0000 0000              orib #0,%d0
15e0: 4e56 0000              linkw %fp,#0
15e4: 302e 0008              movew %fp@(8),%d0
15e8: 48c0                   extl %d0
15ea: 2f00                   movel %d0,%sp@-
15ec: 302e 000a              movew %fp@(10),%d0
15f0: ed48                   lslw #6,%d0
15f2: 322e 000c              movew %fp@(12),%d1
15f6: 48c1                   extl %d1
15f8: 83fc 0008              divsw #8,%d1
15fc: d041                   addw %d1,%d0
15fe: 0640 0010              addiw #16,%d0
1602: 48c0                   extl %d0
1604: 2f00                   movel %d0,%sp@-
1606: 4ead 02fa              jsr %a5@(762)   ; JT[91] -> CODE6:0e4e
160a: 4e5e                   unlk %fp
160c: 205f                   moveal %sp@+,%a0
160e: 5c8f                   addql #6,%sp
1610: 4ed0                   jmp %a0@
1612: c452                   andw %a2@,%d2
1614: 4157                   .short 0x4157
1616: 434f                   .short 0x434f
1618: 4445                   negw %d5
161a: 0000 0000              orib #0,%d0

; ===== entry JT[77] A5+650 =====
161e: 4e56 fdf2              linkw %fp,#-526
1622: 486e fef4              pea %fp@(-268)
1626: 4267                   clrw %sp@-
1628: 4267                   clrw %sp@-
162a: 3f3c 0150              movew #336,%sp@-
162e: 3f3c 0150              movew #336,%sp@-
1632: a8a7                   TRAP _SetRect
1634: 486e fef4              pea %fp@(-268)
1638: 486d fff4              pea %a5@(-12)
163c: a8a5                   TRAP _FillRect
163e: 487a 019e              pea %pc@(0x17de)
1642: 486e fef2              pea %fp@(-270)
1646: a900                   TRAP _GetFNum
1648: 3f2e fef2              movew %fp@(-270),%sp@-
164c: a887                   TRAP _TextFont
164e: 3f3c 0024              movew #36,%sp@-
1652: a88a                   TRAP _TextSize
1654: 302e 0008              movew %fp@(8),%d0
1658: 48c0                   extl %d0
165a: 2f00                   movel %d0,%sp@-
165c: 486e ff00              pea %fp@(-256)
1660: 4ead 0042              jsr %a5@(66)   ; JT[4] -> CODE1:217e
1664: 487a 0180              pea %pc@(0x17e6)
1668: 486e fdf2              pea %fp@(-526)
166c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:00ee
1670: 486e ff00              pea %fp@(-256)
1674: 486e fdf2              pea %fp@(-526)
1678: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
167c: 486e fdf2              pea %fp@(-526)
1680: 486e ff00              pea %fp@(-256)
1684: 3f3c 00ff              movew #255,%sp@-
1688: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:011a
168c: 3f3c 0050              movew #80,%sp@-
1690: 3f3c 0078              movew #120,%sp@-
1694: a893                   TRAP _MoveTo
1696: 486e ff00              pea %fp@(-256)
169a: a884                   TRAP _DrawString
169c: 3f3c 0012              movew #18,%sp@-
16a0: a88a                   TRAP _TextSize
16a2: 4a2d a2f0              tstb %a5@(-23824)
16a6: 6700 0022              beqw 0x16ca
16aa: 487a 0142              pea %pc@(0x17ee)
16ae: 486e ff00              pea %fp@(-256)
16b2: 3f3c 00ff              movew #255,%sp@-
16b6: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:011a
16ba: 3f3c 003c              movew #60,%sp@-
16be: 3f3c 00b4              movew #180,%sp@-
16c2: a893                   TRAP _MoveTo
16c4: 486e ff00              pea %fp@(-256)
16c8: a884                   TRAP _DrawString
16ca: 102d a2ed              moveb %a5@(-23827),%d0
16ce: c02d a305              andb %a5@(-23803),%d0
16d2: 6700 0038              beqw 0x170c
16d6: 487a 012e              pea %pc@(0x1806)
16da: 486e ff00              pea %fp@(-256)
16de: 3f3c 00ff              movew #255,%sp@-
16e2: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:011a
16e6: 4a2d a2f0              tstb %a5@(-23824)
16ea: 6700 0010              beqw 0x16fc
16ee: 3f3c 0014              movew #20,%sp@-
16f2: 3f3c 00d2              movew #210,%sp@-
16f6: a893                   TRAP _MoveTo
16f8: 6000 000c              braw 0x1706
16fc: 3f3c 0014              movew #20,%sp@-
1700: 3f3c 00b4              movew #180,%sp@-
1704: a893                   TRAP _MoveTo
1706: 486e ff00              pea %fp@(-256)
170a: a884                   TRAP _DrawString
170c: 102d a2ed              moveb %a5@(-23827),%d0
1710: c02d a304              andb %a5@(-23804),%d0
1714: 6700 0038              beqw 0x174e
1718: 487a 010a              pea %pc@(0x1824)
171c: 486e ff00              pea %fp@(-256)
1720: 3f3c 00ff              movew #255,%sp@-
1724: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:011a
1728: 4a2d a2f0              tstb %a5@(-23824)
172c: 6700 0010              beqw 0x173e
1730: 3f3c 0014              movew #20,%sp@-
1734: 3f3c 00d2              movew #210,%sp@-
1738: a893                   TRAP _MoveTo
173a: 6000 000c              braw 0x1748
173e: 3f3c 0014              movew #20,%sp@-
1742: 3f3c 00b4              movew #180,%sp@-
1746: a893                   TRAP _MoveTo
1748: 486e ff00              pea %fp@(-256)
174c: a884                   TRAP _DrawString
174e: 4267                   clrw %sp@-
1750: a887                   TRAP _TextFont
1752: 3f3c 000c              movew #12,%sp@-
1756: a88a                   TRAP _TextSize
1758: 486e fef4              pea %fp@(-268)
175c: 3f3c 0150              movew #336,%sp@-
1760: 3f3c 0140              movew #320,%sp@-
1764: 3f3c 0200              movew #512,%sp@-
1768: 3f3c 0156              movew #342,%sp@-
176c: a8a7                   TRAP _SetRect
176e: 486e fef4              pea %fp@(-268)
1772: 486d ffec              pea %a5@(-20)
1776: a8a5                   TRAP _FillRect
1778: 3f3c 2394              movew #9108,%sp@-
177c: 3f3c 0180              movew #384,%sp@-
1780: 3f3c 0140              movew #320,%sp@-
1784: 4ead 02e2              jsr %a5@(738)   ; JT[88] -> CODE6:08a4
1788: 4ead 02ca              jsr %a5@(714)   ; JT[85] -> CODE6:001c
178c: 0c6e 0064 0008         cmpiw #100,%fp@(8)
1792: 6c00 001e              bgew 0x17b2
1796: 302e 0008              movew %fp@(8),%d0
179a: 48c0                   extl %d0
179c: 2f00                   movel %d0,%sp@-
179e: 202d a1ce              movel %a5@(-24114),%d0
17a2: 0680 0000 5138         addil #20792,%d0
17a8: 2f00                   movel %d0,%sp@-
17aa: 4ead 02ea              jsr %a5@(746)   ; JT[89] -> CODE6:090a
17ae: 6000 001a              braw 0x17ca
17b2: 302e 0008              movew %fp@(8),%d0
17b6: 48c0                   extl %d0
17b8: 2f00                   movel %d0,%sp@-
17ba: 202d a1ce              movel %a5@(-24114),%d0
17be: 0680 0000 5138         addil #20792,%d0
17c4: 2f00                   movel %d0,%sp@-
17c6: 4ead 02f2              jsr %a5@(754)   ; JT[90] -> CODE6:0abe
17ca: 4ead 02d2              jsr %a5@(722)   ; JT[86] -> CODE6:008a
17ce: 4e5e                   unlk %fp
17d0: 205f                   moveal %sp@+,%a0
17d2: 548f                   addql #2,%sp
17d4: 4ed0                   jmp %a0@
17d6: c94e                   exg %a4,%fp
17d8: 5452                   addqw #2,%a2@
17da: 4f53                   .short 0x4f53
17dc: 4352                   .short 0x4352
17de: 064c                   .short 0x064c
17e0: 6f6e                   bles 0x1850
17e2: 646f                   bccs 0x1853
17e4: 6e00 064c              bgtw 0x1e32
17e8: 6576                   bcss 0x1860
17ea: 656c                   bcss 0x1858
17ec: 2000                   movel %d0,%d0
17ee: 1646                   .short 0x1646
17f0: 696e                   bvss 0x1860
17f2: 6420                   bccs 0x1814
17f4: 7468                   moveq #104,%d2
17f6: 6520                   bcss 0x1818
17f8: 4869 6464              pea %a1@(25700)
17fc: 656e                   bcss 0x186c
17fe: 2050                   moveal %a0@,%a0
1800: 6f74                   bles 0x1876
1802: 696f                   bvss 0x1873
1804: 6e00 1c53              bgtw 0x3459
1808: 686f                   bvcs 0x1879
180a: 7473                   moveq #115,%d2
180c: 204e                   moveal %fp,%a0
180e: 6f77                   bles 0x1887
1810: 2048                   moveal %a0,%a0
1812: 7572                   .short 0x7572
1814: 7420                   moveq #32,%d2
1816: 4f74                   .short 0x4f74
1818: 6865                   bvcs 0x187f
181a: 7220                   moveq #32,%d1
181c: 506c 6179              addqw #8,%a4@(24953)
1820: 6572                   bcss 0x1894
1822: 7300                   .short 0x7300
1824: 1c53                   .short 0x1c53
1826: 686f                   bvcs 0x1897
1828: 7473                   moveq #115,%d2
182a: 204e                   moveal %fp,%a0
182c: 6f77                   bles 0x18a5
182e: 2053                   moveal %a3@,%a0
1830: 7475                   moveq #117,%d2
1832: 6e20                   bgts 0x1854
1834: 4f74                   .short 0x4f74
1836: 6865                   bvcs 0x189d
1838: 7220                   moveq #32,%d1
183a: 506c 6179              addqw #8,%a4@(24953)
183e: 6572                   bcss 0x18b2
1840: 7300                   .short 0x7300
1842: 0000 0000              orib #0,%d0

; ===== entry JT[78] A5+658 =====
1846: 4e56 fef2              linkw %fp,#-270
184a: 486e fef4              pea %fp@(-268)
184e: 4267                   clrw %sp@-
1850: 4267                   clrw %sp@-
1852: 3f3c 0150              movew #336,%sp@-
1856: 3f3c 0150              movew #336,%sp@-
185a: a8a7                   TRAP _SetRect
185c: 486e fef4              pea %fp@(-268)
1860: 486d fff4              pea %a5@(-12)
1864: a8a5                   TRAP _FillRect
1866: 487a 0140              pea %pc@(0x19a8)
186a: 486e fef2              pea %fp@(-270)
186e: a900                   TRAP _GetFNum
1870: 3f2e fef2              movew %fp@(-270),%sp@-
1874: a887                   TRAP _TextFont
1876: 3f3c 0024              movew #36,%sp@-
187a: a88a                   TRAP _TextSize
187c: 487a 0132              pea %pc@(0x19b0)
1880: 486e ff00              pea %fp@(-256)
1884: 3f3c 00ff              movew #255,%sp@-
1888: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:011a
188c: 3f3c 0050              movew #80,%sp@-
1890: 3f3c 0064              movew #100,%sp@-
1894: a893                   TRAP _MoveTo
1896: 486e ff00              pea %fp@(-256)
189a: a884                   TRAP _DrawString
189c: 487a 011c              pea %pc@(0x19ba)
18a0: 486e ff00              pea %fp@(-256)
18a4: 3f3c 00ff              movew #255,%sp@-
18a8: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:011a
18ac: 3f3c 0078              movew #120,%sp@-
18b0: 3f3c 00a0              movew #160,%sp@-
18b4: a893                   TRAP _MoveTo
18b6: 486e ff00              pea %fp@(-256)
18ba: a884                   TRAP _DrawString
18bc: 3f3c 0012              movew #18,%sp@-
18c0: a88a                   TRAP _TextSize
18c2: 4a2d a2f0              tstb %a5@(-23824)
18c6: 6700 0022              beqw 0x18ea
18ca: 487a 00f4              pea %pc@(0x19c0)
18ce: 486e ff00              pea %fp@(-256)
18d2: 3f3c 00ff              movew #255,%sp@-
18d6: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:011a
18da: 3f3c 003c              movew #60,%sp@-
18de: 3f3c 00dc              movew #220,%sp@-
18e2: a893                   TRAP _MoveTo
18e4: 486e ff00              pea %fp@(-256)
18e8: a884                   TRAP _DrawString
18ea: 102d a2ed              moveb %a5@(-23827),%d0
18ee: c02d a305              andb %a5@(-23803),%d0
18f2: 6700 0038              beqw 0x192c
18f6: 487a 00e0              pea %pc@(0x19d8)
18fa: 486e ff00              pea %fp@(-256)
18fe: 3f3c 00ff              movew #255,%sp@-
1902: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:011a
1906: 4a2d a2f0              tstb %a5@(-23824)
190a: 6700 0010              beqw 0x191c
190e: 3f3c 0014              movew #20,%sp@-
1912: 3f3c 00fa              movew #250,%sp@-
1916: a893                   TRAP _MoveTo
1918: 6000 000c              braw 0x1926
191c: 3f3c 0014              movew #20,%sp@-
1920: 3f3c 00dc              movew #220,%sp@-
1924: a893                   TRAP _MoveTo
1926: 486e ff00              pea %fp@(-256)
192a: a884                   TRAP _DrawString
192c: 102d a2ed              moveb %a5@(-23827),%d0
1930: c02d a304              andb %a5@(-23804),%d0
1934: 6700 0038              beqw 0x196e
1938: 487a 00bc              pea %pc@(0x19f6)
193c: 486e ff00              pea %fp@(-256)
1940: 3f3c 00ff              movew #255,%sp@-
1944: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:011a
1948: 4a2d a2f0              tstb %a5@(-23824)
194c: 6700 0010              beqw 0x195e
1950: 3f3c 0014              movew #20,%sp@-
1954: 3f3c 00fa              movew #250,%sp@-
1958: a893                   TRAP _MoveTo
195a: 6000 000c              braw 0x1968
195e: 3f3c 0014              movew #20,%sp@-
1962: 3f3c 00dc              movew #220,%sp@-
1966: a893                   TRAP _MoveTo
1968: 486e ff00              pea %fp@(-256)
196c: a884                   TRAP _DrawString
196e: 4267                   clrw %sp@-
1970: a887                   TRAP _TextFont
1972: 3f3c 000c              movew #12,%sp@-
1976: a88a                   TRAP _TextSize
1978: 486e fef4              pea %fp@(-268)
197c: 3f3c 0150              movew #336,%sp@-
1980: 3f3c 0140              movew #320,%sp@-
1984: 3f3c 0200              movew #512,%sp@-
1988: 3f3c 0156              movew #342,%sp@-
198c: a8a7                   TRAP _SetRect
198e: 486e fef4              pea %fp@(-268)
1992: 486d ffec              pea %a5@(-20)
1996: a8a5                   TRAP _FillRect
1998: 4ead 02ca              jsr %a5@(714)   ; JT[85] -> CODE6:001c
199c: 4e5e                   unlk %fp
199e: 4e75                   rts
19a0: d44c                   addw %a4,%d2
19a2: 494e                   .short 0x494e
19a4: 5452                   addqw #2,%a2@
19a6: 4f20                   .short 0x4f20
19a8: 064c                   .short 0x064c
19aa: 6f6e                   bles 0x1a1a
19ac: 646f                   bccs 0x1a1d
19ae: 6e00 0854              bgtw 0x2204
19b2: 7265                   moveq #101,%d1
19b4: 6173                   bsrs 0x1a29
19b6: 7572                   .short 0x7572
19b8: 6500 054c              bcsw 0x1f06
19bc: 6576                   bcss 0x1a34
19be: 656c                   bcss 0x1a2c
19c0: 1646                   .short 0x1646
19c2: 696e                   bvss 0x1a32
19c4: 6420                   bccs 0x19e6
19c6: 7468                   moveq #104,%d2
19c8: 6520                   bcss 0x19ea
19ca: 4869 6464              pea %a1@(25700)
19ce: 656e                   bcss 0x1a3e
19d0: 2050                   moveal %a0@,%a0
19d2: 6f74                   bles 0x1a48
19d4: 696f                   bvss 0x1a45
19d6: 6e00 1c53              bgtw 0x362b
19da: 686f                   bvcs 0x1a4b
19dc: 7473                   moveq #115,%d2
19de: 204e                   moveal %fp,%a0
19e0: 6f77                   bles 0x1a59
19e2: 2048                   moveal %a0,%a0
19e4: 7572                   .short 0x7572
19e6: 7420                   moveq #32,%d2
19e8: 4f74                   .short 0x4f74
19ea: 6865                   bvcs 0x1a51
19ec: 7220                   moveq #32,%d1
19ee: 506c 6179              addqw #8,%a4@(24953)
19f2: 6572                   bcss 0x1a66
19f4: 7300                   .short 0x7300
19f6: 1c53                   .short 0x1c53
19f8: 686f                   bvcs 0x1a69
19fa: 7473                   moveq #115,%d2
19fc: 204e                   moveal %fp,%a0
19fe: 6f77                   bles 0x1a77
1a00: 2053                   moveal %a3@,%a0
1a02: 7475                   moveq #117,%d2
1a04: 6e20                   bgts 0x1a26
1a06: 4f74                   .short 0x4f74
1a08: 6865                   bvcs 0x1a6f
1a0a: 7220                   moveq #32,%d1
1a0c: 506c 6179              addqw #8,%a4@(24953)
1a10: 6572                   bcss 0x1a84
1a12: 7300                   .short 0x7300
1a14: 0000 0000              orib #0,%d0

; ===== entry JT[79] A5+666 =====
1a18: 4e56 fcf2              linkw %fp,#-782
1a1c: 486e fdf4              pea %fp@(-524)
1a20: 4267                   clrw %sp@-
1a22: 4267                   clrw %sp@-
1a24: 3f3c 0150              movew #336,%sp@-
1a28: 3f3c 0150              movew #336,%sp@-
1a2c: a8a7                   TRAP _SetRect
1a2e: 486e fdf4              pea %fp@(-524)
1a32: 486d fff4              pea %a5@(-12)
1a36: a8a5                   TRAP _FillRect
1a38: 487a 017c              pea %pc@(0x1bb6)
1a3c: 486e fdf2              pea %fp@(-526)
1a40: a900                   TRAP _GetFNum
1a42: 3f2e fdf2              movew %fp@(-526),%sp@-
1a46: a887                   TRAP _TextFont
1a48: 3f3c 0012              movew #18,%sp@-
1a4c: a88a                   TRAP _TextSize
1a4e: 4a2d a4fd              tstb %a5@(-23299)
1a52: 6700 0092              beqw 0x1ae6
1a56: 4a2d a303              tstb %a5@(-23805)
1a5a: 6600 006a              bnew 0x1ac6
1a5e: 302d a308              movew %a5@(-23800),%d0
1a62: 48c0                   extl %d0
1a64: 2f00                   movel %d0,%sp@-
1a66: 486e ff00              pea %fp@(-256)
1a6a: 4ead 0042              jsr %a5@(66)   ; JT[4] -> CODE1:217e
1a6e: 302d a308              movew %a5@(-23800),%d0
1a72: c1fc 0064              mulsw #100,%d0
1a76: 48c0                   extl %d0
1a78: 2f00                   movel %d0,%sp@-
1a7a: 486e fe00              pea %fp@(-512)
1a7e: 4ead 0042              jsr %a5@(66)   ; JT[4] -> CODE1:217e
1a82: 487a 013a              pea %pc@(0x1bbe)
1a86: 486e fcf2              pea %fp@(-782)
1a8a: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:00ee
1a8e: 486e ff00              pea %fp@(-256)
1a92: 486e fcf2              pea %fp@(-782)
1a96: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1a9a: 487a 0136              pea %pc@(0x1bd2)
1a9e: 486e fcf2              pea %fp@(-782)
1aa2: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1aa6: 486e fe00              pea %fp@(-512)
1aaa: 486e fcf2              pea %fp@(-782)
1aae: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1ab2: 486e fcf2              pea %fp@(-782)
1ab6: 486e ff00              pea %fp@(-256)
1aba: 3f3c 00ff              movew #255,%sp@-
1abe: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:011a
1ac2: 6000 0012              braw 0x1ad6
1ac6: 487a 0110              pea %pc@(0x1bd8)
1aca: 486e ff00              pea %fp@(-256)
1ace: 3f3c 00ff              movew #255,%sp@-
1ad2: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:011a
1ad6: 3f3c 0014              movew #20,%sp@-
1ada: 3f3c 0064              movew #100,%sp@-
1ade: a893                   TRAP _MoveTo
1ae0: 486e ff00              pea %fp@(-256)
1ae4: a884                   TRAP _DrawString
1ae6: 4a2d a523              tstb %a5@(-23261)
1aea: 6700 0092              beqw 0x1b7e
1aee: 4a2d a302              tstb %a5@(-23806)
1af2: 6600 006a              bnew 0x1b5e
1af6: 302d a306              movew %a5@(-23802),%d0
1afa: 48c0                   extl %d0
1afc: 2f00                   movel %d0,%sp@-
1afe: 486e ff00              pea %fp@(-256)
1b02: 4ead 0042              jsr %a5@(66)   ; JT[4] -> CODE1:217e
1b06: 302d a306              movew %a5@(-23802),%d0
1b0a: c1fc 0064              mulsw #100,%d0
1b0e: 48c0                   extl %d0
1b10: 2f00                   movel %d0,%sp@-
1b12: 486e fe00              pea %fp@(-512)
1b16: 4ead 0042              jsr %a5@(66)   ; JT[4] -> CODE1:217e
1b1a: 487a 00d2              pea %pc@(0x1bee)
1b1e: 486e fcf2              pea %fp@(-782)
1b22: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:00ee
1b26: 486e ff00              pea %fp@(-256)
1b2a: 486e fcf2              pea %fp@(-782)
1b2e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1b32: 487a 00ce              pea %pc@(0x1c02)
1b36: 486e fcf2              pea %fp@(-782)
1b3a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1b3e: 486e fe00              pea %fp@(-512)
1b42: 486e fcf2              pea %fp@(-782)
1b46: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1b4a: 486e fcf2              pea %fp@(-782)
1b4e: 486e ff00              pea %fp@(-256)
1b52: 3f3c 00ff              movew #255,%sp@-
1b56: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:011a
1b5a: 6000 0012              braw 0x1b6e
1b5e: 487a 00a8              pea %pc@(0x1c08)
1b62: 486e ff00              pea %fp@(-256)
1b66: 3f3c 00ff              movew #255,%sp@-
1b6a: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:011a
1b6e: 3f3c 0014              movew #20,%sp@-
1b72: 3f3c 00a0              movew #160,%sp@-
1b76: a893                   TRAP _MoveTo
1b78: 486e ff00              pea %fp@(-256)
1b7c: a884                   TRAP _DrawString
1b7e: 4267                   clrw %sp@-
1b80: a887                   TRAP _TextFont
1b82: 3f3c 000c              movew #12,%sp@-
1b86: a88a                   TRAP _TextSize
1b88: 486e fdf4              pea %fp@(-524)
1b8c: 3f3c 0150              movew #336,%sp@-
1b90: 4267                   clrw %sp@-
1b92: 3f3c 0200              movew #512,%sp@-
1b96: 3f3c 0014              movew #20,%sp@-
1b9a: a8a7                   TRAP _SetRect
1b9c: 486e fdf4              pea %fp@(-524)
1ba0: 486d ffec              pea %a5@(-20)
1ba4: a8a5                   TRAP _FillRect
1ba6: 4ead 02ca              jsr %a5@(714)   ; JT[85] -> CODE6:001c
1baa: 4e5e                   unlk %fp
1bac: 4e75                   rts
1bae: d44c                   addw %a4,%d2
1bb0: 4146                   .short 0x4146
1bb2: 5445                   addqw #2,%d5
1bb4: 5220                   addqb #1,%a0@-
1bb6: 064c                   .short 0x064c
1bb8: 6f6e                   bles 0x1c28
1bba: 646f                   bccs 0x1c2b
1bbc: 6e00 1250              bgtw 0x2e0e
1bc0: 6c61                   bges 0x1c23
1bc2: 7965                   .short 0x7965
1bc4: 7220                   moveq #32,%d1
1bc6: 4f6e                   .short 0x4f6e
1bc8: 6520                   bcss 0x1bea
1bca: 426f 6e75              clrw %sp@(28277)
1bce: 733a                   .short 0x733a
1bd0: 2000                   movel %d0,%d0
1bd2: 0578 3130              bchg %d2,0x3130
1bd6: 303d                   .short 0x303d
1bd8: 1550 6c61              moveb %a0@,%a2@(27745)
1bdc: 7965                   .short 0x7965
1bde: 7220                   moveq #32,%d1
1be0: 4f6e                   .short 0x4f6e
1be2: 6520                   bcss 0x1c04
1be4: 2d20                   movel %a0@-,%fp@-
1be6: 4e6f                   movel %usp,%sp
1be8: 2042                   moveal %d2,%a0
1bea: 6f6e                   bles 0x1c5a
1bec: 7573                   .short 0x7573
1bee: 1250                   .short 0x1250
1bf0: 6c61                   bges 0x1c53
1bf2: 7965                   .short 0x7965
1bf4: 7220                   moveq #32,%d1
1bf6: 5477 6f20 426f         addqw #2,%sp@(426f,%d6:l:8)
1bfc: 6e75                   bgts 0x1c73
1bfe: 733a                   .short 0x733a
1c00: 2000                   movel %d0,%d0
1c02: 0578 3130              bchg %d2,0x3130
1c06: 303d                   .short 0x303d
1c08: 1550 6c61              moveb %a0@,%a2@(27745)
1c0c: 7965                   .short 0x7965
1c0e: 7220                   moveq #32,%d1
1c10: 5477 6f20 2d20         addqw #2,%sp@(2d20,%d6:l:8)
1c16: 4e6f                   movel %usp,%sp
1c18: 2042                   moveal %d2,%a0
1c1a: 6f6e                   bles 0x1c8a
1c1c: 7573                   .short 0x7573
1c1e: 0000 0000              orib #0,%d0

; ===== entry JT[80] A5+674 =====
1c22: 4e56 fffc              linkw %fp,#-4
1c26: 0c6e 0001 0008         cmpiw #1,%fp@(8)
1c2c: 6600 000c              bnew 0x1c3a
1c30: 3d7c 0064 fffc         movew #100,%fp@(-4)
1c36: 6000 0008              braw 0x1c40
1c3a: 3d7c 00e1 fffc         movew #225,%fp@(-4)
1c40: 102e 000c              moveb %fp@(12),%d0
1c44: 0c00 0007              cmpib #7,%d0
1c48: 6600 0268              bnew 0x1eb2
1c4c: 302e 000a              movew %fp@(10),%d0
1c50: e208                   lsrb #1,%d0
1c52: 6400 012c              bccw 0x1d80
1c56: 302e fffc              movew %fp@(-4),%d0
1c5a: 0640 004b              addiw #75,%d0
1c5e: ed48                   lslw #6,%d0
1c60: 48c0                   extl %d0
1c62: d0ad a1ce              addl %a5@(-24114),%d0
1c66: 0680 0000 002a         addil #42,%d0
1c6c: 322e 000a              movew %fp@(10),%d1
1c70: 5341                   subqw #1,%d1
1c72: c3fc 0003              mulsw #3,%d1
1c76: 48c1                   extl %d1
1c78: 83fc 0002              divsw #2,%d1
1c7c: 48c1                   extl %d1
1c7e: d081                   addl %d1,%d0
1c80: 2f00                   movel %d0,%sp@-
1c82: 2f2d abf6              movel %a5@(-21514),%sp@-
1c86: 48e7 80c0              moveml %d0/%a0-%a1,%sp@-
1c8a: 226f 000c              moveal %sp@(12),%a1
1c8e: 206f 0010              moveal %sp@(16),%a0
1c92: 1019                   moveb %a1@+,%d0
1c94: c118                   andb %d0,%a0@+
1c96: 1019                   moveb %a1@+,%d0
1c98: c118                   andb %d0,%a0@+
1c9a: d1fc 0000 003e         addal #62,%a0
1ca0: 1019                   moveb %a1@+,%d0
1ca2: c118                   andb %d0,%a0@+
1ca4: 1019                   moveb %a1@+,%d0
1ca6: c118                   andb %d0,%a0@+
1ca8: d1fc 0000 003e         addal #62,%a0
1cae: 1019                   moveb %a1@+,%d0
1cb0: c118                   andb %d0,%a0@+
1cb2: 1019                   moveb %a1@+,%d0
1cb4: c118                   andb %d0,%a0@+
1cb6: d1fc 0000 003e         addal #62,%a0
1cbc: 1019                   moveb %a1@+,%d0
1cbe: c118                   andb %d0,%a0@+
1cc0: 1019                   moveb %a1@+,%d0
1cc2: c118                   andb %d0,%a0@+
1cc4: d1fc 0000 003e         addal #62,%a0
1cca: 1019                   moveb %a1@+,%d0
1ccc: c118                   andb %d0,%a0@+
1cce: 1019                   moveb %a1@+,%d0
1cd0: c118                   andb %d0,%a0@+
1cd2: d1fc 0000 003e         addal #62,%a0
1cd8: 1019                   moveb %a1@+,%d0
1cda: c118                   andb %d0,%a0@+
1cdc: 1019                   moveb %a1@+,%d0
1cde: c118                   andb %d0,%a0@+
1ce0: d1fc 0000 003e         addal #62,%a0
1ce6: 1019                   moveb %a1@+,%d0
1ce8: c118                   andb %d0,%a0@+
1cea: 1019                   moveb %a1@+,%d0
1cec: c118                   andb %d0,%a0@+
1cee: d1fc 0000 003e         addal #62,%a0
1cf4: 1019                   moveb %a1@+,%d0
1cf6: c118                   andb %d0,%a0@+
1cf8: 1019                   moveb %a1@+,%d0
1cfa: c118                   andb %d0,%a0@+
1cfc: d1fc 0000 003e         addal #62,%a0
1d02: 1019                   moveb %a1@+,%d0
1d04: c118                   andb %d0,%a0@+
1d06: 1019                   moveb %a1@+,%d0
1d08: c118                   andb %d0,%a0@+
1d0a: d1fc 0000 003e         addal #62,%a0
1d10: 1019                   moveb %a1@+,%d0
1d12: c118                   andb %d0,%a0@+
1d14: 1019                   moveb %a1@+,%d0
1d16: c118                   andb %d0,%a0@+
1d18: d1fc 0000 003e         addal #62,%a0
1d1e: 1019                   moveb %a1@+,%d0
1d20: c118                   andb %d0,%a0@+
1d22: 1019                   moveb %a1@+,%d0
1d24: c118                   andb %d0,%a0@+
1d26: d1fc 0000 003e         addal #62,%a0
1d2c: 1019                   moveb %a1@+,%d0
1d2e: c118                   andb %d0,%a0@+
1d30: 1019                   moveb %a1@+,%d0
1d32: c118                   andb %d0,%a0@+
1d34: d1fc 0000 003e         addal #62,%a0
1d3a: 1019                   moveb %a1@+,%d0
1d3c: c118                   andb %d0,%a0@+
1d3e: 1019                   moveb %a1@+,%d0
1d40: c118                   andb %d0,%a0@+
1d42: d1fc 0000 003e         addal #62,%a0
1d48: 1019                   moveb %a1@+,%d0
1d4a: c118                   andb %d0,%a0@+
1d4c: 1019                   moveb %a1@+,%d0
1d4e: c118                   andb %d0,%a0@+
1d50: d1fc 0000 003e         addal #62,%a0
1d56: 1019                   moveb %a1@+,%d0
1d58: c118                   andb %d0,%a0@+
1d5a: 1019                   moveb %a1@+,%d0
1d5c: c118                   andb %d0,%a0@+
1d5e: d1fc 0000 003e         addal #62,%a0
1d64: 1019                   moveb %a1@+,%d0
1d66: c118                   andb %d0,%a0@+
1d68: 1019                   moveb %a1@+,%d0
1d6a: c118                   andb %d0,%a0@+
1d6c: d1fc 0000 003e         addal #62,%a0
1d72: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
1d76: dffc 0000 0008         addal #8,%sp
1d7c: 6000 0130              braw 0x1eae
1d80: 302e fffc              movew %fp@(-4),%d0
1d84: 0640 004b              addiw #75,%d0
1d88: ed48                   lslw #6,%d0
1d8a: 48c0                   extl %d0
1d8c: d0ad a1ce              addl %a5@(-24114),%d0
1d90: 0680 0000 002a         addil #42,%d0
1d96: 322e 000a              movew %fp@(10),%d1
1d9a: 5341                   subqw #1,%d1
1d9c: c3fc 0003              mulsw #3,%d1
1da0: 48c1                   extl %d1
1da2: 83fc 0002              divsw #2,%d1
1da6: 48c1                   extl %d1
1da8: d081                   addl %d1,%d0
1daa: 2f00                   movel %d0,%sp@-
1dac: 202d abf6              movel %a5@(-21514),%d0
1db0: 0680 0000 0020         addil #32,%d0
1db6: 2f00                   movel %d0,%sp@-
1db8: 48e7 80c0              moveml %d0/%a0-%a1,%sp@-
1dbc: 226f 000c              moveal %sp@(12),%a1
1dc0: 206f 0010              moveal %sp@(16),%a0
1dc4: 1019                   moveb %a1@+,%d0
1dc6: c118                   andb %d0,%a0@+
1dc8: 1019                   moveb %a1@+,%d0
1dca: c118                   andb %d0,%a0@+
1dcc: d1fc 0000 003e         addal #62,%a0
1dd2: 1019                   moveb %a1@+,%d0
1dd4: c118                   andb %d0,%a0@+
1dd6: 1019                   moveb %a1@+,%d0
1dd8: c118                   andb %d0,%a0@+
1dda: d1fc 0000 003e         addal #62,%a0
1de0: 1019                   moveb %a1@+,%d0
1de2: c118                   andb %d0,%a0@+
1de4: 1019                   moveb %a1@+,%d0
1de6: c118                   andb %d0,%a0@+
1de8: d1fc 0000 003e         addal #62,%a0
1dee: 1019                   moveb %a1@+,%d0
1df0: c118                   andb %d0,%a0@+
1df2: 1019                   moveb %a1@+,%d0
1df4: c118                   andb %d0,%a0@+
1df6: d1fc 0000 003e         addal #62,%a0
1dfc: 1019                   moveb %a1@+,%d0
1dfe: c118                   andb %d0,%a0@+
1e00: 1019                   moveb %a1@+,%d0
1e02: c118                   andb %d0,%a0@+
1e04: d1fc 0000 003e         addal #62,%a0
1e0a: 1019                   moveb %a1@+,%d0
1e0c: c118                   andb %d0,%a0@+
1e0e: 1019                   moveb %a1@+,%d0
1e10: c118                   andb %d0,%a0@+
1e12: d1fc 0000 003e         addal #62,%a0
1e18: 1019                   moveb %a1@+,%d0
1e1a: c118                   andb %d0,%a0@+
1e1c: 1019                   moveb %a1@+,%d0
1e1e: c118                   andb %d0,%a0@+
1e20: d1fc 0000 003e         addal #62,%a0
1e26: 1019                   moveb %a1@+,%d0
1e28: c118                   andb %d0,%a0@+
1e2a: 1019                   moveb %a1@+,%d0
1e2c: c118                   andb %d0,%a0@+
1e2e: d1fc 0000 003e         addal #62,%a0
1e34: 1019                   moveb %a1@+,%d0
1e36: c118                   andb %d0,%a0@+
1e38: 1019                   moveb %a1@+,%d0
1e3a: c118                   andb %d0,%a0@+
1e3c: d1fc 0000 003e         addal #62,%a0
1e42: 1019                   moveb %a1@+,%d0
1e44: c118                   andb %d0,%a0@+
1e46: 1019                   moveb %a1@+,%d0
1e48: c118                   andb %d0,%a0@+
1e4a: d1fc 0000 003e         addal #62,%a0
1e50: 1019                   moveb %a1@+,%d0
1e52: c118                   andb %d0,%a0@+
1e54: 1019                   moveb %a1@+,%d0
1e56: c118                   andb %d0,%a0@+
1e58: d1fc 0000 003e         addal #62,%a0
1e5e: 1019                   moveb %a1@+,%d0
1e60: c118                   andb %d0,%a0@+
1e62: 1019                   moveb %a1@+,%d0
1e64: c118                   andb %d0,%a0@+
1e66: d1fc 0000 003e         addal #62,%a0
1e6c: 1019                   moveb %a1@+,%d0
1e6e: c118                   andb %d0,%a0@+
1e70: 1019                   moveb %a1@+,%d0
1e72: c118                   andb %d0,%a0@+
1e74: d1fc 0000 003e         addal #62,%a0
1e7a: 1019                   moveb %a1@+,%d0
1e7c: c118                   andb %d0,%a0@+
1e7e: 1019                   moveb %a1@+,%d0
1e80: c118                   andb %d0,%a0@+
1e82: d1fc 0000 003e         addal #62,%a0
1e88: 1019                   moveb %a1@+,%d0
1e8a: c118                   andb %d0,%a0@+
1e8c: 1019                   moveb %a1@+,%d0
1e8e: c118                   andb %d0,%a0@+
1e90: d1fc 0000 003e         addal #62,%a0
1e96: 1019                   moveb %a1@+,%d0
1e98: c118                   andb %d0,%a0@+
1e9a: 1019                   moveb %a1@+,%d0
1e9c: c118                   andb %d0,%a0@+
1e9e: d1fc 0000 003e         addal #62,%a0
1ea4: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
1ea8: dffc 0000 0008         addal #8,%sp
1eae: 6000 03d4              braw 0x2284
1eb2: 0c00 000a              cmpib #10,%d0
1eb6: 6600 0270              bnew 0x2128
1eba: 302e 000a              movew %fp@(10),%d0
1ebe: e208                   lsrb #1,%d0
1ec0: 6400 0134              bccw 0x1ff6
1ec4: 302e fffc              movew %fp@(-4),%d0
1ec8: 0640 004b              addiw #75,%d0
1ecc: ed48                   lslw #6,%d0
1ece: 48c0                   extl %d0
1ed0: d0ad a1ce              addl %a5@(-24114),%d0
1ed4: 0680 0000 003e         addil #62,%d0
1eda: 322e 000a              movew %fp@(10),%d1
1ede: 5341                   subqw #1,%d1
1ee0: c3fc 0003              mulsw #3,%d1
1ee4: 48c1                   extl %d1
1ee6: 83fc 0002              divsw #2,%d1
1eea: 48c1                   extl %d1
1eec: 9081                   subl %d1,%d0
1eee: 2f00                   movel %d0,%sp@-
1ef0: 202d abf6              movel %a5@(-21514),%d0
1ef4: 0680 0000 0060         addil #96,%d0
1efa: 2f00                   movel %d0,%sp@-
1efc: 48e7 80c0              moveml %d0/%a0-%a1,%sp@-
1f00: 226f 000c              moveal %sp@(12),%a1
1f04: 206f 0010              moveal %sp@(16),%a0
1f08: 1019                   moveb %a1@+,%d0
1f0a: c118                   andb %d0,%a0@+
1f0c: 1019                   moveb %a1@+,%d0
1f0e: c118                   andb %d0,%a0@+
1f10: d1fc 0000 003e         addal #62,%a0
1f16: 1019                   moveb %a1@+,%d0
1f18: c118                   andb %d0,%a0@+
1f1a: 1019                   moveb %a1@+,%d0
1f1c: c118                   andb %d0,%a0@+
1f1e: d1fc 0000 003e         addal #62,%a0
1f24: 1019                   moveb %a1@+,%d0
1f26: c118                   andb %d0,%a0@+
1f28: 1019                   moveb %a1@+,%d0
1f2a: c118                   andb %d0,%a0@+
1f2c: d1fc 0000 003e         addal #62,%a0
1f32: 1019                   moveb %a1@+,%d0
1f34: c118                   andb %d0,%a0@+
1f36: 1019                   moveb %a1@+,%d0
1f38: c118                   andb %d0,%a0@+
1f3a: d1fc 0000 003e         addal #62,%a0
1f40: 1019                   moveb %a1@+,%d0
1f42: c118                   andb %d0,%a0@+
1f44: 1019                   moveb %a1@+,%d0
1f46: c118                   andb %d0,%a0@+
1f48: d1fc 0000 003e         addal #62,%a0
1f4e: 1019                   moveb %a1@+,%d0
1f50: c118                   andb %d0,%a0@+
1f52: 1019                   moveb %a1@+,%d0
1f54: c118                   andb %d0,%a0@+
1f56: d1fc 0000 003e         addal #62,%a0
1f5c: 1019                   moveb %a1@+,%d0
1f5e: c118                   andb %d0,%a0@+
1f60: 1019                   moveb %a1@+,%d0
1f62: c118                   andb %d0,%a0@+
1f64: d1fc 0000 003e         addal #62,%a0
1f6a: 1019                   moveb %a1@+,%d0
1f6c: c118                   andb %d0,%a0@+
1f6e: 1019                   moveb %a1@+,%d0
1f70: c118                   andb %d0,%a0@+
1f72: d1fc 0000 003e         addal #62,%a0
1f78: 1019                   moveb %a1@+,%d0
1f7a: c118                   andb %d0,%a0@+
1f7c: 1019                   moveb %a1@+,%d0
1f7e: c118                   andb %d0,%a0@+
1f80: d1fc 0000 003e         addal #62,%a0
1f86: 1019                   moveb %a1@+,%d0
1f88: c118                   andb %d0,%a0@+
1f8a: 1019                   moveb %a1@+,%d0
1f8c: c118                   andb %d0,%a0@+
1f8e: d1fc 0000 003e         addal #62,%a0
1f94: 1019                   moveb %a1@+,%d0
1f96: c118                   andb %d0,%a0@+
1f98: 1019                   moveb %a1@+,%d0
1f9a: c118                   andb %d0,%a0@+
1f9c: d1fc 0000 003e         addal #62,%a0
1fa2: 1019                   moveb %a1@+,%d0
1fa4: c118                   andb %d0,%a0@+
1fa6: 1019                   moveb %a1@+,%d0
1fa8: c118                   andb %d0,%a0@+
1faa: d1fc 0000 003e         addal #62,%a0
1fb0: 1019                   moveb %a1@+,%d0
1fb2: c118                   andb %d0,%a0@+
1fb4: 1019                   moveb %a1@+,%d0
1fb6: c118                   andb %d0,%a0@+
1fb8: d1fc 0000 003e         addal #62,%a0
1fbe: 1019                   moveb %a1@+,%d0
1fc0: c118                   andb %d0,%a0@+
1fc2: 1019                   moveb %a1@+,%d0
1fc4: c118                   andb %d0,%a0@+
1fc6: d1fc 0000 003e         addal #62,%a0
1fcc: 1019                   moveb %a1@+,%d0
1fce: c118                   andb %d0,%a0@+
1fd0: 1019                   moveb %a1@+,%d0
1fd2: c118                   andb %d0,%a0@+
1fd4: d1fc 0000 003e         addal #62,%a0
1fda: 1019                   moveb %a1@+,%d0
1fdc: c118                   andb %d0,%a0@+
1fde: 1019                   moveb %a1@+,%d0
1fe0: c118                   andb %d0,%a0@+
1fe2: d1fc 0000 003e         addal #62,%a0
1fe8: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
1fec: dffc 0000 0008         addal #8,%sp
1ff2: 6000 0130              braw 0x2124
1ff6: 302e fffc              movew %fp@(-4),%d0
1ffa: 0640 004b              addiw #75,%d0
1ffe: ed48                   lslw #6,%d0
2000: 48c0                   extl %d0
2002: d0ad a1ce              addl %a5@(-24114),%d0
2006: 0680 0000 003e         addil #62,%d0
200c: 322e 000a              movew %fp@(10),%d1
2010: 5341                   subqw #1,%d1
2012: c3fc 0003              mulsw #3,%d1
2016: 48c1                   extl %d1
2018: 83fc 0002              divsw #2,%d1
201c: 48c1                   extl %d1
201e: 9081                   subl %d1,%d0
2020: 2f00                   movel %d0,%sp@-
2022: 202d abf6              movel %a5@(-21514),%d0
2026: 0680 0000 0040         addil #64,%d0
202c: 2f00                   movel %d0,%sp@-
202e: 48e7 80c0              moveml %d0/%a0-%a1,%sp@-
2032: 226f 000c              moveal %sp@(12),%a1
2036: 206f 0010              moveal %sp@(16),%a0
203a: 1019                   moveb %a1@+,%d0
203c: c118                   andb %d0,%a0@+
203e: 1019                   moveb %a1@+,%d0
2040: c118                   andb %d0,%a0@+
2042: d1fc 0000 003e         addal #62,%a0
2048: 1019                   moveb %a1@+,%d0
204a: c118                   andb %d0,%a0@+
204c: 1019                   moveb %a1@+,%d0
204e: c118                   andb %d0,%a0@+
2050: d1fc 0000 003e         addal #62,%a0
2056: 1019                   moveb %a1@+,%d0
2058: c118                   andb %d0,%a0@+
205a: 1019                   moveb %a1@+,%d0
205c: c118                   andb %d0,%a0@+
205e: d1fc 0000 003e         addal #62,%a0
2064: 1019                   moveb %a1@+,%d0
2066: c118                   andb %d0,%a0@+
2068: 1019                   moveb %a1@+,%d0
206a: c118                   andb %d0,%a0@+
206c: d1fc 0000 003e         addal #62,%a0
2072: 1019                   moveb %a1@+,%d0
2074: c118                   andb %d0,%a0@+
2076: 1019                   moveb %a1@+,%d0
2078: c118                   andb %d0,%a0@+
207a: d1fc 0000 003e         addal #62,%a0
2080: 1019                   moveb %a1@+,%d0
2082: c118                   andb %d0,%a0@+
2084: 1019                   moveb %a1@+,%d0
2086: c118                   andb %d0,%a0@+
2088: d1fc 0000 003e         addal #62,%a0
208e: 1019                   moveb %a1@+,%d0
2090: c118                   andb %d0,%a0@+
2092: 1019                   moveb %a1@+,%d0
2094: c118                   andb %d0,%a0@+
2096: d1fc 0000 003e         addal #62,%a0
209c: 1019                   moveb %a1@+,%d0
209e: c118                   andb %d0,%a0@+
20a0: 1019                   moveb %a1@+,%d0
20a2: c118                   andb %d0,%a0@+
20a4: d1fc 0000 003e         addal #62,%a0
20aa: 1019                   moveb %a1@+,%d0
20ac: c118                   andb %d0,%a0@+
20ae: 1019                   moveb %a1@+,%d0
20b0: c118                   andb %d0,%a0@+
20b2: d1fc 0000 003e         addal #62,%a0
20b8: 1019                   moveb %a1@+,%d0
20ba: c118                   andb %d0,%a0@+
20bc: 1019                   moveb %a1@+,%d0
20be: c118                   andb %d0,%a0@+
20c0: d1fc 0000 003e         addal #62,%a0
20c6: 1019                   moveb %a1@+,%d0
20c8: c118                   andb %d0,%a0@+
20ca: 1019                   moveb %a1@+,%d0
20cc: c118                   andb %d0,%a0@+
20ce: d1fc 0000 003e         addal #62,%a0
20d4: 1019                   moveb %a1@+,%d0
20d6: c118                   andb %d0,%a0@+
20d8: 1019                   moveb %a1@+,%d0
20da: c118                   andb %d0,%a0@+
20dc: d1fc 0000 003e         addal #62,%a0
20e2: 1019                   moveb %a1@+,%d0
20e4: c118                   andb %d0,%a0@+
20e6: 1019                   moveb %a1@+,%d0
20e8: c118                   andb %d0,%a0@+
20ea: d1fc 0000 003e         addal #62,%a0
20f0: 1019                   moveb %a1@+,%d0
20f2: c118                   andb %d0,%a0@+
20f4: 1019                   moveb %a1@+,%d0
20f6: c118                   andb %d0,%a0@+
20f8: d1fc 0000 003e         addal #62,%a0
20fe: 1019                   moveb %a1@+,%d0
2100: c118                   andb %d0,%a0@+
2102: 1019                   moveb %a1@+,%d0
2104: c118                   andb %d0,%a0@+
2106: d1fc 0000 003e         addal #62,%a0
210c: 1019                   moveb %a1@+,%d0
210e: c118                   andb %d0,%a0@+
2110: 1019                   moveb %a1@+,%d0
2112: c118                   andb %d0,%a0@+
2114: d1fc 0000 003e         addal #62,%a0
211a: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
211e: dffc 0000 0008         addal #8,%sp
2124: 6000 015e              braw 0x2284
2128: 0c00 000b              cmpib #11,%d0
212c: 6700 002a              beqw 0x2158
2130: 0c00 000c              cmpib #12,%d0
2134: 6700 0022              beqw 0x2158
2138: 0c00 000d              cmpib #13,%d0
213c: 6700 001a              beqw 0x2158
2140: 0c00 000e              cmpib #14,%d0
2144: 6700 0012              beqw 0x2158
2148: 0c00 000f              cmpib #15,%d0
214c: 6700 000a              beqw 0x2158
2150: 0c00 0010              cmpib #16,%d0
2154: 6600 012e              bnew 0x2284
2158: 302e fffc              movew %fp@(-4),%d0
215c: 0640 000a              addiw #10,%d0
2160: ed48                   lslw #6,%d0
2162: 48c0                   extl %d0
2164: d0ad a1ce              addl %a5@(-24114),%d0
2168: 122e 000c              moveb %fp@(12),%d1
216c: 4881                   extw %d1
216e: 0441 000a              subiw #10,%d1
2172: e549                   lslw #2,%d1
2174: 48c1                   extl %d1
2176: 9081                   subl %d1,%d0
2178: 5480                   addql #2,%d0
217a: 2f00                   movel %d0,%sp@-
217c: 102e 000c              moveb %fp@(12),%d0
2180: 4880                   extw %d0
2182: 5f40                   subqw #7,%d0
2184: eb48                   lslw #5,%d0
2186: 48c0                   extl %d0
2188: d0ad abf6              addl %a5@(-21514),%d0
218c: 2f00                   movel %d0,%sp@-
218e: 48e7 80c0              moveml %d0/%a0-%a1,%sp@-
2192: 226f 000c              moveal %sp@(12),%a1
2196: 206f 0010              moveal %sp@(16),%a0
219a: 1019                   moveb %a1@+,%d0
219c: c118                   andb %d0,%a0@+
219e: 1019                   moveb %a1@+,%d0
21a0: c118                   andb %d0,%a0@+
21a2: d1fc 0000 003e         addal #62,%a0
21a8: 1019                   moveb %a1@+,%d0
21aa: c118                   andb %d0,%a0@+
21ac: 1019                   moveb %a1@+,%d0
21ae: c118                   andb %d0,%a0@+
21b0: d1fc 0000 003e         addal #62,%a0
21b6: 1019                   moveb %a1@+,%d0
21b8: c118                   andb %d0,%a0@+
21ba: 1019                   moveb %a1@+,%d0
21bc: c118                   andb %d0,%a0@+
21be: d1fc 0000 003e         addal #62,%a0
21c4: 1019                   moveb %a1@+,%d0
21c6: c118                   andb %d0,%a0@+
21c8: 1019                   moveb %a1@+,%d0
21ca: c118                   andb %d0,%a0@+
21cc: d1fc 0000 003e         addal #62,%a0
21d2: 1019                   moveb %a1@+,%d0
21d4: c118                   andb %d0,%a0@+
21d6: 1019                   moveb %a1@+,%d0
21d8: c118                   andb %d0,%a0@+
21da: d1fc 0000 003e         addal #62,%a0
21e0: 1019                   moveb %a1@+,%d0
21e2: c118                   andb %d0,%a0@+
21e4: 1019                   moveb %a1@+,%d0
21e6: c118                   andb %d0,%a0@+
21e8: d1fc 0000 003e         addal #62,%a0
21ee: 1019                   moveb %a1@+,%d0
21f0: c118                   andb %d0,%a0@+
21f2: 1019                   moveb %a1@+,%d0
21f4: c118                   andb %d0,%a0@+
21f6: d1fc 0000 003e         addal #62,%a0
21fc: 1019                   moveb %a1@+,%d0
21fe: c118                   andb %d0,%a0@+
2200: 1019                   moveb %a1@+,%d0
2202: c118                   andb %d0,%a0@+
2204: d1fc 0000 003e         addal #62,%a0
220a: 1019                   moveb %a1@+,%d0
220c: c118                   andb %d0,%a0@+
220e: 1019                   moveb %a1@+,%d0
2210: c118                   andb %d0,%a0@+
2212: d1fc 0000 003e         addal #62,%a0
2218: 1019                   moveb %a1@+,%d0
221a: c118                   andb %d0,%a0@+
221c: 1019                   moveb %a1@+,%d0
221e: c118                   andb %d0,%a0@+
2220: d1fc 0000 003e         addal #62,%a0
2226: 1019                   moveb %a1@+,%d0
2228: c118                   andb %d0,%a0@+
222a: 1019                   moveb %a1@+,%d0
222c: c118                   andb %d0,%a0@+
222e: d1fc 0000 003e         addal #62,%a0
2234: 1019                   moveb %a1@+,%d0
2236: c118                   andb %d0,%a0@+
2238: 1019                   moveb %a1@+,%d0
223a: c118                   andb %d0,%a0@+
223c: d1fc 0000 003e         addal #62,%a0
2242: 1019                   moveb %a1@+,%d0
2244: c118                   andb %d0,%a0@+
2246: 1019                   moveb %a1@+,%d0
2248: c118                   andb %d0,%a0@+
224a: d1fc 0000 003e         addal #62,%a0
2250: 1019                   moveb %a1@+,%d0
2252: c118                   andb %d0,%a0@+
2254: 1019                   moveb %a1@+,%d0
2256: c118                   andb %d0,%a0@+
2258: d1fc 0000 003e         addal #62,%a0
225e: 1019                   moveb %a1@+,%d0
2260: c118                   andb %d0,%a0@+
2262: 1019                   moveb %a1@+,%d0
2264: c118                   andb %d0,%a0@+
2266: d1fc 0000 003e         addal #62,%a0
226c: 1019                   moveb %a1@+,%d0
226e: c118                   andb %d0,%a0@+
2270: 1019                   moveb %a1@+,%d0
2272: c118                   andb %d0,%a0@+
2274: d1fc 0000 003e         addal #62,%a0
227a: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
227e: dffc 0000 0008         addal #8,%sp
2284: 4e5e                   unlk %fp
2286: 205f                   moveal %sp@+,%a0
2288: 5c8f                   addql #6,%sp
228a: 4ed0                   jmp %a0@
228c: c452                   andw %a2@,%d2
228e: 4157                   .short 0x4157
2290: 4954                   .short 0x4954
2292: 454d                   .short 0x454d
2294: 0000 0000              orib #0,%d0

; ===== entry JT[81] A5+682 =====
2298: 4e56 fffc              linkw %fp,#-4
229c: 0c6e 0001 0008         cmpiw #1,%fp@(8)
22a2: 6600 000c              bnew 0x22b0
22a6: 3d7c 0064 fffc         movew #100,%fp@(-4)
22ac: 6000 0008              braw 0x22b6
22b0: 3d7c 00e1 fffc         movew #225,%fp@(-4)
22b6: 102e 000c              moveb %fp@(12),%d0
22ba: 0c00 0007              cmpib #7,%d0
22be: 6600 01ec              bnew 0x24ac
22c2: 302e 000a              movew %fp@(10),%d0
22c6: e208                   lsrb #1,%d0
22c8: 6400 00f2              bccw 0x23bc
22cc: 302e fffc              movew %fp@(-4),%d0
22d0: 0640 004b              addiw #75,%d0
22d4: ed48                   lslw #6,%d0
22d6: 48c0                   extl %d0
22d8: d0ad a1ce              addl %a5@(-24114),%d0
22dc: 0680 0000 002a         addil #42,%d0
22e2: 322e 000a              movew %fp@(10),%d1
22e6: 5341                   subqw #1,%d1
22e8: c3fc 0003              mulsw #3,%d1
22ec: 48c1                   extl %d1
22ee: 83fc 0002              divsw #2,%d1
22f2: 48c1                   extl %d1
22f4: d081                   addl %d1,%d0
22f6: 2f00                   movel %d0,%sp@-
22f8: 3f3c fff0              movew #-16,%sp@-
22fc: 48e7 c080              moveml %d0-%d1/%a0,%sp@-
2300: 206f 000e              moveal %sp@(14),%a0
2304: 302f 000c              movew %sp@(12),%d0
2308: 3200                   movew %d0,%d1
230a: e859                   rorw #4,%d1
230c: e859                   rorw #4,%d1
230e: 8318                   orb %d1,%a0@+
2310: 8118                   orb %d0,%a0@+
2312: d1fc 0000 003e         addal #62,%a0
2318: 8318                   orb %d1,%a0@+
231a: 8118                   orb %d0,%a0@+
231c: d1fc 0000 003e         addal #62,%a0
2322: 8318                   orb %d1,%a0@+
2324: 8118                   orb %d0,%a0@+
2326: d1fc 0000 003e         addal #62,%a0
232c: 8318                   orb %d1,%a0@+
232e: 8118                   orb %d0,%a0@+
2330: d1fc 0000 003e         addal #62,%a0
2336: 8318                   orb %d1,%a0@+
2338: 8118                   orb %d0,%a0@+
233a: d1fc 0000 003e         addal #62,%a0
2340: 8318                   orb %d1,%a0@+
2342: 8118                   orb %d0,%a0@+
2344: d1fc 0000 003e         addal #62,%a0
234a: 8318                   orb %d1,%a0@+
234c: 8118                   orb %d0,%a0@+
234e: d1fc 0000 003e         addal #62,%a0
2354: 8318                   orb %d1,%a0@+
2356: 8118                   orb %d0,%a0@+
2358: d1fc 0000 003e         addal #62,%a0
235e: 8318                   orb %d1,%a0@+
2360: 8118                   orb %d0,%a0@+
2362: d1fc 0000 003e         addal #62,%a0
2368: 8318                   orb %d1,%a0@+
236a: 8118                   orb %d0,%a0@+
236c: d1fc 0000 003e         addal #62,%a0
2372: 8318                   orb %d1,%a0@+
2374: 8118                   orb %d0,%a0@+
2376: d1fc 0000 003e         addal #62,%a0
237c: 8318                   orb %d1,%a0@+
237e: 8118                   orb %d0,%a0@+
2380: d1fc 0000 003e         addal #62,%a0
2386: 8318                   orb %d1,%a0@+
2388: 8118                   orb %d0,%a0@+
238a: d1fc 0000 003e         addal #62,%a0
2390: 8318                   orb %d1,%a0@+
2392: 8118                   orb %d0,%a0@+
2394: d1fc 0000 003e         addal #62,%a0
239a: 8318                   orb %d1,%a0@+
239c: 8118                   orb %d0,%a0@+
239e: d1fc 0000 003e         addal #62,%a0
23a4: 8318                   orb %d1,%a0@+
23a6: 8118                   orb %d0,%a0@+
23a8: d1fc 0000 003e         addal #62,%a0
23ae: 4cdf 0103              moveml %sp@+,%d0-%d1/%a0
23b2: dffc 0000 0006         addal #6,%sp
23b8: 6000 00ee              braw 0x24a8
23bc: 302e fffc              movew %fp@(-4),%d0
23c0: 0640 004b              addiw #75,%d0
23c4: ed48                   lslw #6,%d0
23c6: 48c0                   extl %d0
23c8: d0ad a1ce              addl %a5@(-24114),%d0
23cc: 0680 0000 002a         addil #42,%d0
23d2: 322e 000a              movew %fp@(10),%d1
23d6: 5341                   subqw #1,%d1
23d8: c3fc 0003              mulsw #3,%d1
23dc: 48c1                   extl %d1
23de: 83fc 0002              divsw #2,%d1
23e2: 48c1                   extl %d1
23e4: d081                   addl %d1,%d0
23e6: 2f00                   movel %d0,%sp@-
23e8: 3f3c 0fff              movew #4095,%sp@-
23ec: 48e7 c080              moveml %d0-%d1/%a0,%sp@-
23f0: 206f 000e              moveal %sp@(14),%a0
23f4: 302f 000c              movew %sp@(12),%d0
23f8: 3200                   movew %d0,%d1
23fa: e859                   rorw #4,%d1
23fc: e859                   rorw #4,%d1
23fe: 8318                   orb %d1,%a0@+
2400: 8118                   orb %d0,%a0@+
2402: d1fc 0000 003e         addal #62,%a0
2408: 8318                   orb %d1,%a0@+
240a: 8118                   orb %d0,%a0@+
240c: d1fc 0000 003e         addal #62,%a0
2412: 8318                   orb %d1,%a0@+
2414: 8118                   orb %d0,%a0@+
2416: d1fc 0000 003e         addal #62,%a0
241c: 8318                   orb %d1,%a0@+
241e: 8118                   orb %d0,%a0@+
2420: d1fc 0000 003e         addal #62,%a0
2426: 8318                   orb %d1,%a0@+
2428: 8118                   orb %d0,%a0@+
242a: d1fc 0000 003e         addal #62,%a0
2430: 8318                   orb %d1,%a0@+
2432: 8118                   orb %d0,%a0@+
2434: d1fc 0000 003e         addal #62,%a0
243a: 8318                   orb %d1,%a0@+
243c: 8118                   orb %d0,%a0@+
243e: d1fc 0000 003e         addal #62,%a0
2444: 8318                   orb %d1,%a0@+
2446: 8118                   orb %d0,%a0@+
2448: d1fc 0000 003e         addal #62,%a0
244e: 8318                   orb %d1,%a0@+
2450: 8118                   orb %d0,%a0@+
2452: d1fc 0000 003e         addal #62,%a0
2458: 8318                   orb %d1,%a0@+
245a: 8118                   orb %d0,%a0@+
245c: d1fc 0000 003e         addal #62,%a0
2462: 8318                   orb %d1,%a0@+
2464: 8118                   orb %d0,%a0@+
2466: d1fc 0000 003e         addal #62,%a0
246c: 8318                   orb %d1,%a0@+
246e: 8118                   orb %d0,%a0@+
2470: d1fc 0000 003e         addal #62,%a0
2476: 8318                   orb %d1,%a0@+
2478: 8118                   orb %d0,%a0@+
247a: d1fc 0000 003e         addal #62,%a0
2480: 8318                   orb %d1,%a0@+
2482: 8118                   orb %d0,%a0@+
2484: d1fc 0000 003e         addal #62,%a0
248a: 8318                   orb %d1,%a0@+
248c: 8118                   orb %d0,%a0@+
248e: d1fc 0000 003e         addal #62,%a0
2494: 8318                   orb %d1,%a0@+
2496: 8118                   orb %d0,%a0@+
2498: d1fc 0000 003e         addal #62,%a0
249e: 4cdf 0103              moveml %sp@+,%d0-%d1/%a0
24a2: dffc 0000 0006         addal #6,%sp
24a8: 6000 0308              braw 0x27b2
24ac: 0c00 000a              cmpib #10,%d0
24b0: 6600 01ec              bnew 0x269e
24b4: 302e 000a              movew %fp@(10),%d0
24b8: e208                   lsrb #1,%d0
24ba: 6400 00f2              bccw 0x25ae
24be: 302e fffc              movew %fp@(-4),%d0
24c2: 0640 004b              addiw #75,%d0
24c6: ed48                   lslw #6,%d0
24c8: 48c0                   extl %d0
24ca: d0ad a1ce              addl %a5@(-24114),%d0
24ce: 0680 0000 003e         addil #62,%d0
24d4: 322e 000a              movew %fp@(10),%d1
24d8: 5341                   subqw #1,%d1
24da: c3fc 0003              mulsw #3,%d1
24de: 48c1                   extl %d1
24e0: 83fc 0002              divsw #2,%d1
24e4: 48c1                   extl %d1
24e6: 9081                   subl %d1,%d0
24e8: 2f00                   movel %d0,%sp@-
24ea: 3f3c 0fff              movew #4095,%sp@-
24ee: 48e7 c080              moveml %d0-%d1/%a0,%sp@-
24f2: 206f 000e              moveal %sp@(14),%a0
24f6: 302f 000c              movew %sp@(12),%d0
24fa: 3200                   movew %d0,%d1
24fc: e859                   rorw #4,%d1
24fe: e859                   rorw #4,%d1
2500: 8318                   orb %d1,%a0@+
2502: 8118                   orb %d0,%a0@+
2504: d1fc 0000 003e         addal #62,%a0
250a: 8318                   orb %d1,%a0@+
250c: 8118                   orb %d0,%a0@+
250e: d1fc 0000 003e         addal #62,%a0
2514: 8318                   orb %d1,%a0@+
2516: 8118                   orb %d0,%a0@+
2518: d1fc 0000 003e         addal #62,%a0
251e: 8318                   orb %d1,%a0@+
2520: 8118                   orb %d0,%a0@+
2522: d1fc 0000 003e         addal #62,%a0
2528: 8318                   orb %d1,%a0@+
252a: 8118                   orb %d0,%a0@+
252c: d1fc 0000 003e         addal #62,%a0
2532: 8318                   orb %d1,%a0@+
2534: 8118                   orb %d0,%a0@+
2536: d1fc 0000 003e         addal #62,%a0
253c: 8318                   orb %d1,%a0@+
253e: 8118                   orb %d0,%a0@+
2540: d1fc 0000 003e         addal #62,%a0
2546: 8318                   orb %d1,%a0@+
2548: 8118                   orb %d0,%a0@+
254a: d1fc 0000 003e         addal #62,%a0
2550: 8318                   orb %d1,%a0@+
2552: 8118                   orb %d0,%a0@+
2554: d1fc 0000 003e         addal #62,%a0
255a: 8318                   orb %d1,%a0@+
255c: 8118                   orb %d0,%a0@+
255e: d1fc 0000 003e         addal #62,%a0
2564: 8318                   orb %d1,%a0@+
2566: 8118                   orb %d0,%a0@+
2568: d1fc 0000 003e         addal #62,%a0
256e: 8318                   orb %d1,%a0@+
2570: 8118                   orb %d0,%a0@+
2572: d1fc 0000 003e         addal #62,%a0
2578: 8318                   orb %d1,%a0@+
257a: 8118                   orb %d0,%a0@+
257c: d1fc 0000 003e         addal #62,%a0
2582: 8318                   orb %d1,%a0@+
2584: 8118                   orb %d0,%a0@+
2586: d1fc 0000 003e         addal #62,%a0
258c: 8318                   orb %d1,%a0@+
258e: 8118                   orb %d0,%a0@+
2590: d1fc 0000 003e         addal #62,%a0
2596: 8318                   orb %d1,%a0@+
2598: 8118                   orb %d0,%a0@+
259a: d1fc 0000 003e         addal #62,%a0
25a0: 4cdf 0103              moveml %sp@+,%d0-%d1/%a0
25a4: dffc 0000 0006         addal #6,%sp
25aa: 6000 00ee              braw 0x269a
25ae: 302e fffc              movew %fp@(-4),%d0
25b2: 0640 004b              addiw #75,%d0
25b6: ed48                   lslw #6,%d0
25b8: 48c0                   extl %d0
25ba: d0ad a1ce              addl %a5@(-24114),%d0
25be: 0680 0000 003e         addil #62,%d0
25c4: 322e 000a              movew %fp@(10),%d1
25c8: 5341                   subqw #1,%d1
25ca: c3fc 0003              mulsw #3,%d1
25ce: 48c1                   extl %d1
25d0: 83fc 0002              divsw #2,%d1
25d4: 48c1                   extl %d1
25d6: 9081                   subl %d1,%d0
25d8: 2f00                   movel %d0,%sp@-
25da: 3f3c fff0              movew #-16,%sp@-
25de: 48e7 c080              moveml %d0-%d1/%a0,%sp@-
25e2: 206f 000e              moveal %sp@(14),%a0
25e6: 302f 000c              movew %sp@(12),%d0
25ea: 3200                   movew %d0,%d1
25ec: e859                   rorw #4,%d1
25ee: e859                   rorw #4,%d1
25f0: 8318                   orb %d1,%a0@+
25f2: 8118                   orb %d0,%a0@+
25f4: d1fc 0000 003e         addal #62,%a0
25fa: 8318                   orb %d1,%a0@+
25fc: 8118                   orb %d0,%a0@+
25fe: d1fc 0000 003e         addal #62,%a0
2604: 8318                   orb %d1,%a0@+
2606: 8118                   orb %d0,%a0@+
2608: d1fc 0000 003e         addal #62,%a0
260e: 8318                   orb %d1,%a0@+
2610: 8118                   orb %d0,%a0@+
2612: d1fc 0000 003e         addal #62,%a0
2618: 8318                   orb %d1,%a0@+
261a: 8118                   orb %d0,%a0@+
261c: d1fc 0000 003e         addal #62,%a0
2622: 8318                   orb %d1,%a0@+
2624: 8118                   orb %d0,%a0@+
2626: d1fc 0000 003e         addal #62,%a0
262c: 8318                   orb %d1,%a0@+
262e: 8118                   orb %d0,%a0@+
2630: d1fc 0000 003e         addal #62,%a0
2636: 8318                   orb %d1,%a0@+
2638: 8118                   orb %d0,%a0@+
263a: d1fc 0000 003e         addal #62,%a0
2640: 8318                   orb %d1,%a0@+
2642: 8118                   orb %d0,%a0@+
2644: d1fc 0000 003e         addal #62,%a0
264a: 8318                   orb %d1,%a0@+
264c: 8118                   orb %d0,%a0@+
264e: d1fc 0000 003e         addal #62,%a0
2654: 8318                   orb %d1,%a0@+
2656: 8118                   orb %d0,%a0@+
2658: d1fc 0000 003e         addal #62,%a0
265e: 8318                   orb %d1,%a0@+
2660: 8118                   orb %d0,%a0@+
2662: d1fc 0000 003e         addal #62,%a0
2668: 8318                   orb %d1,%a0@+
266a: 8118                   orb %d0,%a0@+
266c: d1fc 0000 003e         addal #62,%a0
2672: 8318                   orb %d1,%a0@+
2674: 8118                   orb %d0,%a0@+
2676: d1fc 0000 003e         addal #62,%a0
267c: 8318                   orb %d1,%a0@+
267e: 8118                   orb %d0,%a0@+
2680: d1fc 0000 003e         addal #62,%a0
2686: 8318                   orb %d1,%a0@+
2688: 8118                   orb %d0,%a0@+
268a: d1fc 0000 003e         addal #62,%a0
2690: 4cdf 0103              moveml %sp@+,%d0-%d1/%a0
2694: dffc 0000 0006         addal #6,%sp
269a: 6000 0116              braw 0x27b2
269e: 0c00 000b              cmpib #11,%d0
26a2: 6700 002a              beqw 0x26ce
26a6: 0c00 000c              cmpib #12,%d0
26aa: 6700 0022              beqw 0x26ce
26ae: 0c00 000d              cmpib #13,%d0
26b2: 6700 001a              beqw 0x26ce
26b6: 0c00 000e              cmpib #14,%d0
26ba: 6700 0012              beqw 0x26ce
26be: 0c00 000f              cmpib #15,%d0
26c2: 6700 000a              beqw 0x26ce
26c6: 0c00 0010              cmpib #16,%d0
26ca: 6600 00e6              bnew 0x27b2
26ce: 302e fffc              movew %fp@(-4),%d0
26d2: 0640 000a              addiw #10,%d0
26d6: ed48                   lslw #6,%d0
26d8: 48c0                   extl %d0
26da: d0ad a1ce              addl %a5@(-24114),%d0
26de: 122e 000c              moveb %fp@(12),%d1
26e2: 4881                   extw %d1
26e4: 0441 000a              subiw #10,%d1
26e8: e549                   lslw #2,%d1
26ea: 48c1                   extl %d1
26ec: 9081                   subl %d1,%d0
26ee: 5480                   addql #2,%d0
26f0: 2f00                   movel %d0,%sp@-
26f2: 3f3c ffff              movew #-1,%sp@-
26f6: 48e7 c080              moveml %d0-%d1/%a0,%sp@-
26fa: 206f 000e              moveal %sp@(14),%a0
26fe: 302f 000c              movew %sp@(12),%d0
2702: 3200                   movew %d0,%d1
2704: e859                   rorw #4,%d1
2706: e859                   rorw #4,%d1
2708: 8318                   orb %d1,%a0@+
270a: 8118                   orb %d0,%a0@+
270c: d1fc 0000 003e         addal #62,%a0
2712: 8318                   orb %d1,%a0@+
2714: 8118                   orb %d0,%a0@+
2716: d1fc 0000 003e         addal #62,%a0
271c: 8318                   orb %d1,%a0@+
271e: 8118                   orb %d0,%a0@+
2720: d1fc 0000 003e         addal #62,%a0
2726: 8318                   orb %d1,%a0@+
2728: 8118                   orb %d0,%a0@+
272a: d1fc 0000 003e         addal #62,%a0
2730: 8318                   orb %d1,%a0@+
2732: 8118                   orb %d0,%a0@+
2734: d1fc 0000 003e         addal #62,%a0
273a: 8318                   orb %d1,%a0@+
273c: 8118                   orb %d0,%a0@+
273e: d1fc 0000 003e         addal #62,%a0
2744: 8318                   orb %d1,%a0@+
2746: 8118                   orb %d0,%a0@+
2748: d1fc 0000 003e         addal #62,%a0
274e: 8318                   orb %d1,%a0@+
2750: 8118                   orb %d0,%a0@+
2752: d1fc 0000 003e         addal #62,%a0
2758: 8318                   orb %d1,%a0@+
275a: 8118                   orb %d0,%a0@+
275c: d1fc 0000 003e         addal #62,%a0
2762: 8318                   orb %d1,%a0@+
2764: 8118                   orb %d0,%a0@+
2766: d1fc 0000 003e         addal #62,%a0
276c: 8318                   orb %d1,%a0@+
276e: 8118                   orb %d0,%a0@+
2770: d1fc 0000 003e         addal #62,%a0
2776: 8318                   orb %d1,%a0@+
2778: 8118                   orb %d0,%a0@+
277a: d1fc 0000 003e         addal #62,%a0
2780: 8318                   orb %d1,%a0@+
2782: 8118                   orb %d0,%a0@+
2784: d1fc 0000 003e         addal #62,%a0
278a: 8318                   orb %d1,%a0@+
278c: 8118                   orb %d0,%a0@+
278e: d1fc 0000 003e         addal #62,%a0
2794: 8318                   orb %d1,%a0@+
2796: 8118                   orb %d0,%a0@+
2798: d1fc 0000 003e         addal #62,%a0
279e: 8318                   orb %d1,%a0@+
27a0: 8118                   orb %d0,%a0@+
27a2: d1fc 0000 003e         addal #62,%a0
27a8: 4cdf 0103              moveml %sp@+,%d0-%d1/%a0
27ac: dffc 0000 0006         addal #6,%sp
27b2: 4e5e                   unlk %fp
27b4: 205f                   moveal %sp@+,%a0
27b6: 5c8f                   addql #6,%sp
27b8: 4ed0                   jmp %a0@
27ba: c552                   andw %d2,%a2@
27bc: 4153                   .short 0x4153
27be: 4549                   .short 0x4549
27c0: 5445                   addqw #2,%d5
27c2: 0000 0000              orib #0,%d0

; ===== entry JT[92] A5+770 =====
27c6: 4e56 fff6              linkw %fp,#-10
27ca: 3f3c 2390              movew #9104,%sp@-
27ce: 3f3c 0150              movew #336,%sp@-
27d2: 3f3c 0014              movew #20,%sp@-
27d6: 4ead 02e2              jsr %a5@(738)   ; JT[88] -> CODE6:08a4
27da: 4a2d a4fd              tstb %a5@(-23299)
27de: 6700 00d8              beqw 0x28b8
27e2: 102d a4fa              moveb %a5@(-23302),%d0
27e6: 4880                   extw %d0
27e8: 0640 238c              addiw #9100,%d0
27ec: 3f00                   movew %d0,%sp@-
27ee: 3f3c 0160              movew #352,%sp@-
27f2: 3f3c 0055              movew #85,%sp@-
27f6: 4ead 02e2              jsr %a5@(738)   ; JT[88] -> CODE6:08a4
27fa: 3f3c 2392              movew #9106,%sp@-
27fe: 3f3c 0150              movew #336,%sp@-
2802: 3f3c 007d              movew #125,%sp@-
2806: 4ead 02e2              jsr %a5@(738)   ; JT[88] -> CODE6:08a4
280a: 3f3c 2393              movew #9107,%sp@-
280e: 3f3c 0150              movew #336,%sp@-
2812: 3f3c 0096              movew #150,%sp@-
2816: 4ead 02e2              jsr %a5@(738)   ; JT[88] -> CODE6:08a4
281a: 4ead 02ca              jsr %a5@(714)   ; JT[85] -> CODE6:001c
281e: 2f07                   movel %d7,%sp@-
2820: 7001                   moveq #1,%d0
2822: 3e2d a510              movew %a5@(-23280),%d7
2826: 9e40                   subw %d0,%d7
2828: 6d00 001e              bltw 0x2848
282c: 3d40 fffe              movew %d0,%fp@(-2)
2830: 1f3c 0007              moveb #7,%sp@-
2834: 3f2e fffe              movew %fp@(-2),%sp@-
2838: 3f3c 0001              movew #1,%sp@-
283c: 4ead 02a2              jsr %a5@(674)   ; JT[80] -> CODE6:1c22
2840: 526e fffe              addqw #1,%fp@(-2)
2844: 51cf ffea              dbf %d7,0x2830
2848: 2e1f                   movel %sp@+,%d7
284a: 2f07                   movel %d7,%sp@-
284c: 7001                   moveq #1,%d0
284e: 3e2d a512              movew %a5@(-23278),%d7
2852: 9e40                   subw %d0,%d7
2854: 6d00 001e              bltw 0x2874
2858: 3d40 fffe              movew %d0,%fp@(-2)
285c: 1f3c 000a              moveb #10,%sp@-
2860: 3f2e fffe              movew %fp@(-2),%sp@-
2864: 3f3c 0001              movew #1,%sp@-
2868: 4ead 02a2              jsr %a5@(674)   ; JT[80] -> CODE6:1c22
286c: 526e fffe              addqw #1,%fp@(-2)
2870: 51cf ffea              dbf %d7,0x285c
2874: 2e1f                   movel %sp@+,%d7
2876: 2f07                   movel %d7,%sp@-
2878: 7001                   moveq #1,%d0
287a: 7e06                   moveq #6,%d7
287c: 9e40                   subw %d0,%d7
287e: 6d00 0032              bltw 0x28b2
2882: 3d40 fffe              movew %d0,%fp@(-2)
2886: 302e fffe              movew %fp@(-2),%d0
288a: 41ed a4fd              lea %a5@(-23299),%a0
288e: 4a30 0000              tstb %a0@(0,%d0:w)
2892: 6700 0016              beqw 0x28aa
2896: 302e fffe              movew %fp@(-2),%d0
289a: 0640 000a              addiw #10,%d0
289e: 1f00                   moveb %d0,%sp@-
28a0: 4267                   clrw %sp@-
28a2: 3f3c 0001              movew #1,%sp@-
28a6: 4ead 02a2              jsr %a5@(674)   ; JT[80] -> CODE6:1c22
28aa: 526e fffe              addqw #1,%fp@(-2)
28ae: 51cf ffd6              dbf %d7,0x2886
28b2: 2e1f                   movel %sp@+,%d7
28b4: 4ead 02d2              jsr %a5@(722)   ; JT[86] -> CODE6:008a
28b8: 4a2d a523              tstb %a5@(-23261)
28bc: 6700 00d8              beqw 0x2996
28c0: 102d a520              moveb %a5@(-23264),%d0
28c4: 4880                   extw %d0
28c6: 0640 238c              addiw #9100,%d0
28ca: 3f00                   movew %d0,%sp@-
28cc: 3f3c 0160              movew #352,%sp@-
28d0: 3f3c 00d2              movew #210,%sp@-
28d4: 4ead 02e2              jsr %a5@(738)   ; JT[88] -> CODE6:08a4
28d8: 3f3c 2392              movew #9106,%sp@-
28dc: 3f3c 0150              movew #336,%sp@-
28e0: 3f3c 00fa              movew #250,%sp@-
28e4: 4ead 02e2              jsr %a5@(738)   ; JT[88] -> CODE6:08a4
28e8: 3f3c 2393              movew #9107,%sp@-
28ec: 3f3c 0150              movew #336,%sp@-
28f0: 3f3c 0113              movew #275,%sp@-
28f4: 4ead 02e2              jsr %a5@(738)   ; JT[88] -> CODE6:08a4
28f8: 4ead 02ca              jsr %a5@(714)   ; JT[85] -> CODE6:001c
28fc: 2f07                   movel %d7,%sp@-
28fe: 7001                   moveq #1,%d0
2900: 3e2d a536              movew %a5@(-23242),%d7
2904: 9e40                   subw %d0,%d7
2906: 6d00 001e              bltw 0x2926
290a: 3d40 fffe              movew %d0,%fp@(-2)
290e: 1f3c 0007              moveb #7,%sp@-
2912: 3f2e fffe              movew %fp@(-2),%sp@-
2916: 3f3c 0002              movew #2,%sp@-
291a: 4ead 02a2              jsr %a5@(674)   ; JT[80] -> CODE6:1c22
291e: 526e fffe              addqw #1,%fp@(-2)
2922: 51cf ffea              dbf %d7,0x290e
2926: 2e1f                   movel %sp@+,%d7
2928: 2f07                   movel %d7,%sp@-
292a: 7001                   moveq #1,%d0
292c: 3e2d a538              movew %a5@(-23240),%d7
2930: 9e40                   subw %d0,%d7
2932: 6d00 001e              bltw 0x2952
2936: 3d40 fffe              movew %d0,%fp@(-2)
293a: 1f3c 000a              moveb #10,%sp@-
293e: 3f2e fffe              movew %fp@(-2),%sp@-
2942: 3f3c 0002              movew #2,%sp@-
2946: 4ead 02a2              jsr %a5@(674)   ; JT[80] -> CODE6:1c22
294a: 526e fffe              addqw #1,%fp@(-2)
294e: 51cf ffea              dbf %d7,0x293a
2952: 2e1f                   movel %sp@+,%d7
2954: 2f07                   movel %d7,%sp@-
2956: 7001                   moveq #1,%d0
2958: 7e06                   moveq #6,%d7
295a: 9e40                   subw %d0,%d7
295c: 6d00 0032              bltw 0x2990
2960: 3d40 fffe              movew %d0,%fp@(-2)
2964: 302e fffe              movew %fp@(-2),%d0
2968: 41ed a523              lea %a5@(-23261),%a0
296c: 4a30 0000              tstb %a0@(0,%d0:w)
2970: 6700 0016              beqw 0x2988
2974: 302e fffe              movew %fp@(-2),%d0
2978: 0640 000a              addiw #10,%d0
297c: 1f00                   moveb %d0,%sp@-
297e: 4267                   clrw %sp@-
2980: 3f3c 0002              movew #2,%sp@-
2984: 4ead 02a2              jsr %a5@(674)   ; JT[80] -> CODE6:1c22
2988: 526e fffe              addqw #1,%fp@(-2)
298c: 51cf ffd6              dbf %d7,0x2964
2990: 2e1f                   movel %sp@+,%d7
2992: 4ead 02d2              jsr %a5@(722)   ; JT[86] -> CODE6:008a
2996: 486e fff6              pea %fp@(-10)
299a: 3f3c 0150              movew #336,%sp@-
299e: 3f3c 0140              movew #320,%sp@-
29a2: 3f3c 0200              movew #512,%sp@-
29a6: 3f3c 0156              movew #342,%sp@-
29aa: a8a7                   TRAP _SetRect
29ac: 486e fff6              pea %fp@(-10)
29b0: 486d ffec              pea %a5@(-20)
29b4: a8a5                   TRAP _FillRect
29b6: 4a2d a30d              tstb %a5@(-23795)
29ba: 6600 0058              bnew 0x2a14
29be: 3f3c 2394              movew #9108,%sp@-
29c2: 3f3c 0180              movew #384,%sp@-
29c6: 3f3c 0140              movew #320,%sp@-
29ca: 4ead 02e2              jsr %a5@(738)   ; JT[88] -> CODE6:08a4
29ce: 4ead 02ca              jsr %a5@(714)   ; JT[85] -> CODE6:001c
29d2: 0c6d 0064 a2fe         cmpiw #100,%a5@(-23810)
29d8: 6c00 001e              bgew 0x29f8
29dc: 302d a2fe              movew %a5@(-23810),%d0
29e0: 48c0                   extl %d0
29e2: 2f00                   movel %d0,%sp@-
29e4: 202d a1ce              movel %a5@(-24114),%d0
29e8: 0680 0000 5138         addil #20792,%d0
29ee: 2f00                   movel %d0,%sp@-
29f0: 4ead 02ea              jsr %a5@(746)   ; JT[89] -> CODE6:090a
29f4: 6000 001a              braw 0x2a10
29f8: 302d a2fe              movew %a5@(-23810),%d0
29fc: 48c0                   extl %d0
29fe: 2f00                   movel %d0,%sp@-
2a00: 202d a1ce              movel %a5@(-24114),%d0
2a04: 0680 0000 5138         addil #20792,%d0
2a0a: 2f00                   movel %d0,%sp@-
2a0c: 4ead 02f2              jsr %a5@(754)   ; JT[90] -> CODE6:0abe
2a10: 4ead 02d2              jsr %a5@(722)   ; JT[86] -> CODE6:008a
2a14: 4ead 02ca              jsr %a5@(714)   ; JT[85] -> CODE6:001c
2a18: 4e5e                   unlk %fp
2a1a: 4e75                   rts
2a1c: d350                   addw %d1,%a0@
2a1e: 4c41                   .short 0x4c41
2a20: 5348                   subqw #1,%a0
2a22: 5343                   subqw #1,%d3
2a24: 0000 0000              orib #0,%d0

; ===== entry JT[82] A5+690 =====
2a28: 4e56 fffe              linkw %fp,#-2
2a2c: a852                   TRAP _HideCursor
2a2e: 3f3c 008a              movew #138,%sp@-
2a32: 31df 0144              movew %sp@+,0x144
2a36: 3f3c ffff              movew #-1,%sp@-
2a3a: 4267                   clrw %sp@-
2a3c: 201f                   movel %sp@+,%d0
2a3e: a032                   TRAP _FlushEvents
2a40: 4ead 0302              jsr %a5@(770)   ; JT[92] -> CODE6:27c6
2a44: 4e5e                   unlk %fp
2a46: 4e75                   rts
2a48: c143                   exg %d0,%d3
2a4a: 5449                   addqw #2,%a1
2a4c: 5645                   addqw #3,%d5
2a4e: 454e                   .short 0x454e
2a50: 0000 0000              orib #0,%d0

; ===== entry JT[83] A5+698 =====
2a54: 4e56 fffa              linkw %fp,#-6
2a58: a853                   TRAP _ShowCursor
2a5a: 3f3c ffff              movew #-1,%sp@-
2a5e: 31df 0144              movew %sp@+,0x144
2a62: 4267                   clrw %sp@-
2a64: a887                   TRAP _TextFont
2a66: a937                   TRAP _DrawMenuBar
2a68: 2d7c 0000 08d0         movel #2256,%fp@(-6)  [+fffa]
2a70: 206e fffa              moveal %fp@(-6),%a0
2a74: 4a90                   tstl %a0@
2a76: 6c00 0008              bgew 0x2a80
2a7a: a853                   TRAP _ShowCursor
2a7c: 6000 fff2              braw 0x2a70
2a80: 4e5e                   unlk %fp
2a82: 4e75                   rts
2a84: c143                   exg %d0,%d3
2a86: 5449                   addqw #2,%a1
2a88: 5645                   addqw #3,%d5
2a8a: 4558                   .short 0x4558
2a8c: 0000 0000              orib #0,%d0

; ===== entry JT[87] A5+730 =====
2a90: 4e56 fffc              linkw %fp,#-4
2a94: 4ead 02d2              jsr %a5@(722)   ; JT[86] -> CODE6:008a
2a98: 4e5e                   unlk %fp
2a9a: 4e75                   rts
2a9c: d245                   addw %d5,%d1
2a9e: 5155                   subqw #8,%a5@
2aa0: 4553                   .short 0x4553
2aa2: 5453                   addqw #2,%a3@