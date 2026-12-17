; CODE 2  size 13020  MacsBug names: 
0004: 0000 0000              orib #0,%d0

; ===== entry JT[44] A5+386 =====
0008: 4e56 0000              linkw %fp,#0
000c: 4e5e                   unlk %fp
000e: 4e75                   rts

; ===== entry JT[48] A5+418 =====
0010: 4e56 fef0              linkw %fp,#-272
0014: 48e7 1000              moveml %d3,%sp@-
0018: 2f2e 0008              movel %fp@(8),%sp@-
001c: 486e ff00              pea %fp@(-256)
0020: 3f3c 00ff              movew #255,%sp@-
0024: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:011a
0028: 302e 000e              movew %fp@(14),%d0
002c: e548                   lslw #2,%d0
002e: 41ed a380              lea %a5@(-23680),%a0
0032: 4ab0 0000              tstl %a0@(0,%d0:w)
0036: 6700 0014              beqw 0x4c
003a: 302e 000e              movew %fp@(14),%d0
003e: e548                   lslw #2,%d0
0040: 41ed a380              lea %a5@(-23680),%a0
0044: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
0048: 4ead 0052              jsr %a5@(82)   ; JT[6] -> CODE1:0aa2
004c: 598f                   subql #4,%sp
004e: 2f3c 4753 4e44         movel #1196641860,%sp@-
0054: 486e ff00              pea %fp@(-256)
0058: a9a1                   TRAP _GetNamedResource
005a: 2d5f fef2              movel %sp@+,%fp@(-270)
005e: 598f                   subql #4,%sp
0060: 2f2e fef2              movel %fp@(-270),%sp@-
0064: 4ead 0062              jsr %a5@(98)   ; JT[8] -> CODE1:0aee
0068: 2d5f fefc              movel %sp@+,%fp@(-260)
006c: 2d7c 0000 0172         movel #370,%fp@(-264)  [+fef8]
0074: 302e 000e              movew %fp@(14),%d0
0078: e548                   lslw #2,%d0
007a: 598f                   subql #4,%sp
007c: 222e fefc              movel %fp@(-260),%d1
0080: d2ae fef8              addl %fp@(-264),%d1
0084: 2f01                   movel %d1,%sp@-
0086: 2600                   movel %d0,%d3
0088: 4ead 004a              jsr %a5@(74)   ; JT[5] -> CODE1:0a96
008c: 43ed a380              lea %a5@(-23680),%a1
0090: 239f 3000              movel %sp@+,%a1@(0,%d3:w)
0094: 302e 000e              movew %fp@(14),%d0
0098: e548                   lslw #2,%d0
009a: 322e 000c              movew %fp@(12),%d1
009e: 48c1                   extl %d1
00a0: 43ed a304              lea %a5@(-23804),%a1
00a4: 2381 0000              movel %d1,%a1@(0,%d0:w)
00a8: 302e 000e              movew %fp@(14),%d0
00ac: e548                   lslw #2,%d0
00ae: 598f                   subql #4,%sp
00b0: 322e 000e              movew %fp@(14),%d1
00b4: e549                   lslw #2,%d1
00b6: 41ed a380              lea %a5@(-23680),%a0
00ba: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
00be: 2600                   movel %d0,%d3
00c0: 4ead 005a              jsr %a5@(90)   ; JT[7] -> CODE1:0aac
00c4: 43ed a288              lea %a5@(-23928),%a1
00c8: 239f 3000              movel %sp@+,%a1@(0,%d3:w)
00cc: 2f2e fef2              movel %fp@(-270),%sp@-
00d0: 4ead 006a              jsr %a5@(106)   ; JT[9] -> CODE1:0b3c
00d4: 206e fef2              moveal %fp@(-270),%a0
00d8: 2f10                   movel %a0@,%sp@-
00da: 302e 000e              movew %fp@(14),%d0
00de: e548                   lslw #2,%d0
00e0: 41ed a380              lea %a5@(-23680),%a0
00e4: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
00e8: 2f2e fefc              movel %fp@(-260),%sp@-
00ec: 4ead 0072              jsr %a5@(114)   ; JT[10] -> CODE1:0b7a
00f0: 2f2e fef2              movel %fp@(-270),%sp@-
00f4: a9a3                   TRAP _ReleaseResource
00f6: 2f07                   movel %d7,%sp@-
00f8: 202e fefc              movel %fp@(-260),%d0
00fc: d0ae fef8              addl %fp@(-264),%d0
0100: 5380                   subql #1,%d0
0102: 222e fefc              movel %fp@(-260),%d1
0106: 2e00                   movel %d0,%d7
0108: 9e41                   subw %d1,%d7
010a: 6d00 0026              bltw 0x132
010e: 3d41 fef6              movew %d1,%fp@(-266)
0112: 302e 000e              movew %fp@(14),%d0
0116: e548                   lslw #2,%d0
0118: 322e fef6              movew %fp@(-266),%d1
011c: 43ed a380              lea %a5@(-23680),%a1
0120: 2271 0000              moveal %a1@(0,%d0:w),%a1
0124: 13bc 0080 1000         moveb #-128,%a1@(0,%d1:w)
012a: 526e fef6              addqw #1,%fp@(-266)
012e: 51cf ffe2              dbf %d7,0x112
0132: 2e1f                   movel %sp@+,%d7
0134: 4cdf 0008              moveml %sp@+,%d3
0138: 4e5e                   unlk %fp
013a: 205f                   moveal %sp@+,%a0
013c: 508f                   addql #8,%sp
013e: 4ed0                   jmp %a0@

; ===== entry JT[49] A5+426 =====
0140: 4e56 fffc              linkw %fp,#-4
0144: 48e7 0020              moveml %a2,%sp@-
0148: 45ed a038              lea %a5@(-24520),%a2
014c: 206a 0002              moveal %a2@(2),%a0
0150: 2050                   moveal %a0@,%a0
0152: 4868 0006              pea %a0@(6)
0156: 4267                   clrw %sp@-
0158: 4267                   clrw %sp@-
015a: 3f3c 0020              movew #32,%sp@-
015e: 302e 0008              movew %fp@(8),%d0
0162: eb48                   lslw #5,%d0
0164: 3f00                   movew %d0,%sp@-
0166: a8a7                   TRAP _SetRect
0168: 206a 0002              moveal %a2@(2),%a0
016c: 2050                   moveal %a0@,%a0
016e: 2d50 fffc              movel %a0@,%fp@(-4)
0172: 206e 000a              moveal %fp@(10),%a0
0176: 226a 0002              moveal %a2@(2),%a1
017a: 2251                   moveal %a1@,%a1
017c: 2290                   movel %a0@,%a1@
017e: 226a 0002              moveal %a2@(2),%a1
0182: 2251                   moveal %a1@,%a1
0184: 337c 8010 0004         movew #-32752,%a1@(4)
018a: 206a 0002              moveal %a2@(2),%a0
018e: 2050                   moveal %a0@,%a0
0190: 41e8 0006              lea %a0@(6),%a0
0194: 43ea 0010              lea %a2@(16),%a1
0198: 22d8                   movel %a0@+,%a1@+
019a: 22d8                   movel %a0@+,%a1@+
019c: 2f2a 0018              movel %a2@(24),%sp@-
01a0: 206a 0002              moveal %a2@(2),%a0
01a4: 2050                   moveal %a0@,%a0
01a6: 4868 0006              pea %a0@(6)
01aa: a8df                   TRAP _RectRgn
01ac: 45ed a0a4              lea %a5@(-24412),%a2
01b0: 206a 0002              moveal %a2@(2),%a0
01b4: 2050                   moveal %a0@,%a0
01b6: 4868 0006              pea %a0@(6)
01ba: 4267                   clrw %sp@-
01bc: 4267                   clrw %sp@-
01be: 3f3c 0010              movew #16,%sp@-
01c2: 302e 0008              movew %fp@(8),%d0
01c6: e948                   lslw #4,%d0
01c8: 3f00                   movew %d0,%sp@-
01ca: a8a7                   TRAP _SetRect
01cc: 206e 000e              moveal %fp@(14),%a0
01d0: 226a 0002              moveal %a2@(2),%a1
01d4: 2251                   moveal %a1@,%a1
01d6: 2290                   movel %a0@,%a1@
01d8: 226a 0002              moveal %a2@(2),%a1
01dc: 2251                   moveal %a1@,%a1
01de: 337c 8008 0004         movew #-32760,%a1@(4)
01e4: 206a 0002              moveal %a2@(2),%a0
01e8: 2050                   moveal %a0@,%a0
01ea: 41e8 0006              lea %a0@(6),%a0
01ee: 43ea 0010              lea %a2@(16),%a1
01f2: 22d8                   movel %a0@+,%a1@+
01f4: 22d8                   movel %a0@+,%a1@+
01f6: 2f2a 0018              movel %a2@(24),%sp@-
01fa: 206a 0002              moveal %a2@(2),%a0
01fe: 2050                   moveal %a0@,%a0
0200: 4868 0006              pea %a0@(6)
0204: a8df                   TRAP _RectRgn
0206: 486d a0a6              pea %a5@(-24410)
020a: 486d a03a              pea %a5@(-24518)
020e: 206d a0a6              moveal %a5@(-24410),%a0
0212: 2050                   moveal %a0@,%a0
0214: 4868 0006              pea %a0@(6)
0218: 206d a03a              moveal %a5@(-24518),%a0
021c: 2050                   moveal %a0@,%a0
021e: 4868 0006              pea %a0@(6)
0222: 4267                   clrw %sp@-
0224: 42a7                   clrl %sp@-
0226: a8ec                   TRAP _CopyBits
0228: 45ed a038              lea %a5@(-24520),%a2
022c: 226a 0002              moveal %a2@(2),%a1
0230: 2251                   moveal %a1@,%a1
0232: 22ae fffc              movel %fp@(-4),%a1@
0236: 226a 0002              moveal %a2@(2),%a1
023a: 2251                   moveal %a1@,%a1
023c: 337c 800c 0004         movew #-32756,%a1@(4)
0242: 206a 0002              moveal %a2@(2),%a0
0246: 2050                   moveal %a0@,%a0
0248: 4868 0006              pea %a0@(6)
024c: 4267                   clrw %sp@-
024e: 4267                   clrw %sp@-
0250: 3f3c 0018              movew #24,%sp@-
0254: 3f3c 0018              movew #24,%sp@-
0258: a8a7                   TRAP _SetRect
025a: 206a 0002              moveal %a2@(2),%a0
025e: 2050                   moveal %a0@,%a0
0260: 41e8 0006              lea %a0@(6),%a0
0264: 43ea 0010              lea %a2@(16),%a1
0268: 22d8                   movel %a0@+,%a1@+
026a: 22d8                   movel %a0@+,%a1@+
026c: 2f2a 0018              movel %a2@(24),%sp@-
0270: 206a 0002              moveal %a2@(2),%a0
0274: 2050                   moveal %a0@,%a0
0276: 4868 0006              pea %a0@(6)
027a: a8df                   TRAP _RectRgn
027c: 45ed a0a4              lea %a5@(-24412),%a2
0280: 206a 0002              moveal %a2@(2),%a0
0284: 2050                   moveal %a0@,%a0
0286: 4868 0006              pea %a0@(6)
028a: 4267                   clrw %sp@-
028c: 4267                   clrw %sp@-
028e: 3f3c 0020              movew #32,%sp@-
0292: 3f3c 0020              movew #32,%sp@-
0296: a8a7                   TRAP _SetRect
0298: 226a 0002              moveal %a2@(2),%a1
029c: 2251                   moveal %a1@,%a1
029e: 337c 8010 0004         movew #-32752,%a1@(4)
02a4: 206a 0002              moveal %a2@(2),%a0
02a8: 2050                   moveal %a0@,%a0
02aa: 41e8 0006              lea %a0@(6),%a0
02ae: 43ea 0010              lea %a2@(16),%a1
02b2: 22d8                   movel %a0@+,%a1@+
02b4: 22d8                   movel %a0@+,%a1@+
02b6: 2f2a 0018              movel %a2@(24),%sp@-
02ba: 206a 0002              moveal %a2@(2),%a0
02be: 2050                   moveal %a0@,%a0
02c0: 4868 0006              pea %a0@(6)
02c4: a8df                   TRAP _RectRgn
02c6: 4cdf 0400              moveml %sp@+,%a2
02ca: 4e5e                   unlk %fp
02cc: 205f                   moveal %sp@+,%a0
02ce: 4fef 000a              lea %sp@(10),%sp
02d2: 4ed0                   jmp %a0@
02d4: 0000 0000              orib #0,%d0

; ===== entry JT[38] A5+338 =====
02d8: 4e56 fffa              linkw %fp,#-6
02dc: 558f                   subql #2,%sp
02de: 487a 0288              pea %pc@(0x568)
02e2: a997                   TRAP _OpenResFile
02e4: 3d5f fffa              movew %sp@+,%fp@(-6)
02e8: 102e 0008              moveb %fp@(8),%d0
02ec: 0c00 0000              cmpib #0,%d0
02f0: 6600 0018              bnew 0x30a
02f4: 598f                   subql #4,%sp
02f6: 2f3c 6d61 7073         movel #1835102323,%sp@-
02fc: 487a 027a              pea %pc@(0x578)
0300: a9a1                   TRAP _GetNamedResource
0302: 2d5f fffc              movel %sp@+,%fp@(-4)
0306: 6000 0058              braw 0x360
030a: 0c00 0001              cmpib #1,%d0
030e: 6600 0018              bnew 0x328
0312: 598f                   subql #4,%sp
0314: 2f3c 6d61 7073         movel #1835102323,%sp@-
031a: 487a 0268              pea %pc@(0x584)
031e: a9a1                   TRAP _GetNamedResource
0320: 2d5f fffc              movel %sp@+,%fp@(-4)
0324: 6000 003a              braw 0x360
0328: 0c00 0002              cmpib #2,%d0
032c: 6600 0018              bnew 0x346
0330: 598f                   subql #4,%sp
0332: 2f3c 6d61 7073         movel #1835102323,%sp@-
0338: 487a 0256              pea %pc@(0x590)
033c: a9a1                   TRAP _GetNamedResource
033e: 2d5f fffc              movel %sp@+,%fp@(-4)
0342: 6000 001c              braw 0x360
0346: 0c00 0003              cmpib #3,%d0
034a: 6600 0014              bnew 0x360
034e: 598f                   subql #4,%sp
0350: 2f3c 6d61 7073         movel #1835102323,%sp@-
0356: 487a 0244              pea %pc@(0x59c)
035a: a9a1                   TRAP _GetNamedResource
035c: 2d5f fffc              movel %sp@+,%fp@(-4)
0360: 2f2e fffc              movel %fp@(-4),%sp@-
0364: 4ead 006a              jsr %a5@(106)   ; JT[9] -> CODE1:0b3c
0368: 2f2e fffc              movel %fp@(-4),%sp@-
036c: 302e 000a              movew %fp@(10),%d0
0370: c1fc 016c              mulsw #364,%d0
0374: 41ed a5d2              lea %a5@(-23086),%a0
0378: 4870 0000              pea %a0@(0,%d0:w)
037c: 3f3c 0020              movew #32,%sp@-
0380: 4ead 01aa              jsr %a5@(426)   ; JT[49] -> CODE2:0140
0384: 2f2e fffc              movel %fp@(-4),%sp@-
0388: a9a3                   TRAP _ReleaseResource
038a: 3f2e fffa              movew %fp@(-6),%sp@-
038e: a99a                   TRAP _CloseResFile
0390: 558f                   subql #2,%sp
0392: 487a 0214              pea %pc@(0x5a8)
0396: a997                   TRAP _OpenResFile
0398: 3d5f fffa              movew %sp@+,%fp@(-6)
039c: 102e 0008              moveb %fp@(8),%d0
03a0: 0c00 0000              cmpib #0,%d0
03a4: 6600 006a              bnew 0x410
03a8: 302e 000a              movew %fp@(10),%d0
03ac: 0640 000f              addiw #15,%d0
03b0: 3f00                   movew %d0,%sp@-
03b2: 3f3c 0014              movew #20,%sp@-
03b6: 487a 01fe              pea %pc@(0x5b6)
03ba: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
03be: 302e 000a              movew %fp@(10),%d0
03c2: c1fc 0003              mulsw #3,%d0
03c6: 0640 000f              addiw #15,%d0
03ca: 3f00                   movew %d0,%sp@-
03cc: 3f3c 0032              movew #50,%sp@-
03d0: 487a 01ea              pea %pc@(0x5bc)
03d4: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
03d8: 302e 000a              movew %fp@(10),%d0
03dc: c1fc 0003              mulsw #3,%d0
03e0: 0640 0010              addiw #16,%d0
03e4: 3f00                   movew %d0,%sp@-
03e6: 3f3c 0032              movew #50,%sp@-
03ea: 487a 01d6              pea %pc@(0x5c2)
03ee: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
03f2: 302e 000a              movew %fp@(10),%d0
03f6: c1fc 0003              mulsw #3,%d0
03fa: 0640 0011              addiw #17,%d0
03fe: 3f00                   movew %d0,%sp@-
0400: 3f3c 0096              movew #150,%sp@-
0404: 487a 01c0              pea %pc@(0x5c6)
0408: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
040c: 6000 014e              braw 0x55c
0410: 0c00 0001              cmpib #1,%d0
0414: 6600 006a              bnew 0x480
0418: 302e 000a              movew %fp@(10),%d0
041c: 0640 000f              addiw #15,%d0
0420: 3f00                   movew %d0,%sp@-
0422: 3f3c 0014              movew #20,%sp@-
0426: 487a 01a2              pea %pc@(0x5ca)
042a: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
042e: 302e 000a              movew %fp@(10),%d0
0432: c1fc 0003              mulsw #3,%d0
0436: 0640 000f              addiw #15,%d0
043a: 3f00                   movew %d0,%sp@-
043c: 3f3c 0032              movew #50,%sp@-
0440: 487a 018e              pea %pc@(0x5d0)
0444: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
0448: 302e 000a              movew %fp@(10),%d0
044c: c1fc 0003              mulsw #3,%d0
0450: 0640 0010              addiw #16,%d0
0454: 3f00                   movew %d0,%sp@-
0456: 3f3c 0032              movew #50,%sp@-
045a: 487a 017a              pea %pc@(0x5d6)
045e: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
0462: 302e 000a              movew %fp@(10),%d0
0466: c1fc 0003              mulsw #3,%d0
046a: 0640 0011              addiw #17,%d0
046e: 3f00                   movew %d0,%sp@-
0470: 3f3c 0096              movew #150,%sp@-
0474: 487a 0164              pea %pc@(0x5da)
0478: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
047c: 6000 00de              braw 0x55c
0480: 0c00 0002              cmpib #2,%d0
0484: 6600 006a              bnew 0x4f0
0488: 302e 000a              movew %fp@(10),%d0
048c: 0640 000f              addiw #15,%d0
0490: 3f00                   movew %d0,%sp@-
0492: 3f3c 0014              movew #20,%sp@-
0496: 487a 014c              pea %pc@(0x5e4)
049a: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
049e: 302e 000a              movew %fp@(10),%d0
04a2: c1fc 0003              mulsw #3,%d0
04a6: 0640 000f              addiw #15,%d0
04aa: 3f00                   movew %d0,%sp@-
04ac: 3f3c 0032              movew #50,%sp@-
04b0: 487a 0136              pea %pc@(0x5e8)
04b4: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
04b8: 302e 000a              movew %fp@(10),%d0
04bc: c1fc 0003              mulsw #3,%d0
04c0: 0640 0010              addiw #16,%d0
04c4: 3f00                   movew %d0,%sp@-
04c6: 3f3c 0032              movew #50,%sp@-
04ca: 487a 0122              pea %pc@(0x5ee)
04ce: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
04d2: 302e 000a              movew %fp@(10),%d0
04d6: c1fc 0003              mulsw #3,%d0
04da: 0640 0011              addiw #17,%d0
04de: 3f00                   movew %d0,%sp@-
04e0: 3f3c 0096              movew #150,%sp@-
04e4: 487a 010c              pea %pc@(0x5f2)
04e8: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
04ec: 6000 006e              braw 0x55c
04f0: 0c00 0003              cmpib #3,%d0
04f4: 6600 0066              bnew 0x55c
04f8: 302e 000a              movew %fp@(10),%d0
04fc: 0640 000f              addiw #15,%d0
0500: 3f00                   movew %d0,%sp@-
0502: 3f3c 0014              movew #20,%sp@-
0506: 487a 00f2              pea %pc@(0x5fa)
050a: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
050e: 302e 000a              movew %fp@(10),%d0
0512: c1fc 0003              mulsw #3,%d0
0516: 0640 000f              addiw #15,%d0
051a: 3f00                   movew %d0,%sp@-
051c: 3f3c 0032              movew #50,%sp@-
0520: 487a 00e2              pea %pc@(0x604)
0524: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
0528: 302e 000a              movew %fp@(10),%d0
052c: c1fc 0003              mulsw #3,%d0
0530: 0640 0010              addiw #16,%d0
0534: 3f00                   movew %d0,%sp@-
0536: 3f3c 0032              movew #50,%sp@-
053a: 487a 00ce              pea %pc@(0x60a)
053e: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
0542: 302e 000a              movew %fp@(10),%d0
0546: c1fc 0003              mulsw #3,%d0
054a: 0640 0011              addiw #17,%d0
054e: 3f00                   movew %d0,%sp@-
0550: 3f3c 0096              movew #150,%sp@-
0554: 487a 00b8              pea %pc@(0x60e)
0558: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
055c: 3f2e fffa              movew %fp@(-6),%sp@-
0560: a99a                   TRAP _CloseResFile
0562: 4e5e                   unlk %fp
0564: 2e9f                   movel %sp@+,%sp@
0566: 4e75                   rts
0568: 0f4d 3247              movepl %a5@(12871),%d7
056c: 6175                   bsrs 0x5e3
056e: 6e74                   bgts 0x5e4
0570: 6c65                   bges 0x5d7
0572: 742e                   moveq #46,%d2
0574: 6d61                   blts 0x5d7
0576: 7073                   moveq #115,%d0
0578: 0a45 6c66              eoriw #27750,%d5
057c: 5069 634d              addqw #8,%a1@(25421)
0580: 6170                   bsrs 0x5f2
0582: 7300                   .short 0x7300
0584: 0a56 616c              eoriw #24940,%fp@
0588: 5069 634d              addqw #8,%a1@(25421)
058c: 6170                   bsrs 0x5fe
058e: 7300                   .short 0x7300
0590: 0a57 6172              eoriw #24946,%sp@
0594: 5069 634d              addqw #8,%a1@(25421)
0598: 6170                   bsrs 0x60a
059a: 7300                   .short 0x7300
059c: 0a57 697a              eoriw #27002,%sp@
05a0: 5069 634d              addqw #8,%a1@(25421)
05a4: 6170                   bsrs 0x616
05a6: 7300                   .short 0x7300
05a8: 0d47                   bchg %d6,%d7
05aa: 6175                   bsrs 0x621
05ac: 6e74                   bgts 0x622
05ae: 6c65                   bges 0x615
05b0: 742e                   moveq #46,%d2
05b2: 736e                   .short 0x736e
05b4: 6473                   bccs 0x629
05b6: 0561                   bchg %d2,%a1@-
05b8: 7272                   moveq #114,%d1
05ba: 6f77                   bles 0x633
05bc: 0445 6f6f              subiw #28527,%d5
05c0: 6800 0345              bvcw 0x907
05c4: 6f77                   bles 0x63d
05c6: 0345                   bchg %d1,%d5
05c8: 6c66                   bges 0x630
05ca: 0573 776f 7264         bchg %d2,%a3@(7264)@(4566f6f)  [+0456 6f6f]
05d4: 6800 0356              bvcw 0x92c
05d8: 6f77                   bles 0x651
05da: 0856 616c              bchg #108,%fp@
05de: 6b79                   bmis 0x659
05e0: 7269                   moveq #105,%d1
05e2: 6500 0361              bcsw 0x945
05e6: 7865                   moveq #101,%d4
05e8: 0457 6f6f              subiw #28527,%sp@
05ec: 6800 0357              bvcw 0x945
05f0: 6f77                   bles 0x669
05f2: 0757                   bchg %d3,%sp@
05f4: 6172                   bsrs 0x668
05f6: 7269                   moveq #105,%d1
05f8: 6f72                   bles 0x66c
05fa: 0866 6972              bchg #114,%fp@-
05fe: 6562                   bcss 0x662
0600: 616c                   bsrs 0x66e
0602: 6c00 045a              bgew 0xa5e
0606: 6f6f                   bles 0x677
0608: 6800 035a              bvcw 0x964
060c: 6f77                   bles 0x685
060e: 0657 697a              addiw #27002,%sp@
0612: 6172                   bsrs 0x686
0614: 6400 0000              bccw 0x616
0618: 0000 4e56              orib #86,%d0
061c: fff0                   .short 0xfff0
061e: 558f                   subql #2,%sp
0620: 487a 01d0              pea %pc@(0x7f2)
0624: a997                   TRAP _OpenResFile
0626: 3d5f fffa              movew %sp@+,%fp@(-6)
062a: 302e 0008              movew %fp@(8),%d0
062e: 0c40 0000              cmpiw #0,%d0
0632: 6600 0018              bnew 0x64c
0636: 598f                   subql #4,%sp
0638: 2f3c 6d61 7073         movel #1835102323,%sp@-
063e: 487a 01c2              pea %pc@(0x802)
0642: a9a1                   TRAP _GetNamedResource
0644: 2d5f fffc              movel %sp@+,%fp@(-4)
0648: 6000 00d0              braw 0x71a
064c: 0c40 0001              cmpiw #1,%d0
0650: 6600 0018              bnew 0x66a
0654: 598f                   subql #4,%sp
0656: 2f3c 6d61 7073         movel #1835102323,%sp@-
065c: 487a 01ac              pea %pc@(0x80a)
0660: a9a1                   TRAP _GetNamedResource
0662: 2d5f fffc              movel %sp@+,%fp@(-4)
0666: 6000 00b2              braw 0x71a
066a: 0c40 0002              cmpiw #2,%d0
066e: 6600 0018              bnew 0x688
0672: 598f                   subql #4,%sp
0674: 2f3c 6d61 7073         movel #1835102323,%sp@-
067a: 487a 0196              pea %pc@(0x812)
067e: a9a1                   TRAP _GetNamedResource
0680: 2d5f fffc              movel %sp@+,%fp@(-4)
0684: 6000 0094              braw 0x71a
0688: 0c40 0003              cmpiw #3,%d0
068c: 6600 0018              bnew 0x6a6
0690: 598f                   subql #4,%sp
0692: 2f3c 6d61 7073         movel #1835102323,%sp@-
0698: 487a 0180              pea %pc@(0x81a)
069c: a9a1                   TRAP _GetNamedResource
069e: 2d5f fffc              movel %sp@+,%fp@(-4)
06a2: 6000 0076              braw 0x71a
06a6: 0c40 0004              cmpiw #4,%d0
06aa: 6600 0018              bnew 0x6c4
06ae: 598f                   subql #4,%sp
06b0: 2f3c 6d61 7073         movel #1835102323,%sp@-
06b6: 487a 016a              pea %pc@(0x822)
06ba: a9a1                   TRAP _GetNamedResource
06bc: 2d5f fffc              movel %sp@+,%fp@(-4)
06c0: 6000 0058              braw 0x71a
06c4: 0c40 0005              cmpiw #5,%d0
06c8: 6600 0018              bnew 0x6e2
06cc: 598f                   subql #4,%sp
06ce: 2f3c 6d61 7073         movel #1835102323,%sp@-
06d4: 487a 0154              pea %pc@(0x82a)
06d8: a9a1                   TRAP _GetNamedResource
06da: 2d5f fffc              movel %sp@+,%fp@(-4)
06de: 6000 003a              braw 0x71a
06e2: 0c40 0006              cmpiw #6,%d0
06e6: 6600 0018              bnew 0x700
06ea: 598f                   subql #4,%sp
06ec: 2f3c 6d61 7073         movel #1835102323,%sp@-
06f2: 487a 013e              pea %pc@(0x832)
06f6: a9a1                   TRAP _GetNamedResource
06f8: 2d5f fffc              movel %sp@+,%fp@(-4)
06fc: 6000 001c              braw 0x71a
0700: 0c40 0007              cmpiw #7,%d0
0704: 6600 0014              bnew 0x71a
0708: 598f                   subql #4,%sp
070a: 2f3c 6d61 7073         movel #1835102323,%sp@-
0710: 487a 0128              pea %pc@(0x83a)
0714: a9a1                   TRAP _GetNamedResource
0716: 2d5f fffc              movel %sp@+,%fp@(-4)
071a: 2f2e fffc              movel %fp@(-4),%sp@-
071e: 4ead 006a              jsr %a5@(106)   ; JT[9] -> CODE1:0b3c
0722: 206e fffc              moveal %fp@(-4),%a0
0726: 2f10                   movel %a0@,%sp@-
0728: 2f2d a9fa              movel %a5@(-22022),%sp@-
072c: 2f3c 0000 18c0         movel #6336,%sp@-
0732: 4ead 0072              jsr %a5@(114)   ; JT[10] -> CODE1:0b7a
0736: 2f2e fffc              movel %fp@(-4),%sp@-
073a: a9a3                   TRAP _ReleaseResource
073c: 3f2e fffa              movew %fp@(-6),%sp@-
0740: a99a                   TRAP _CloseResFile
0742: 2d6d a9fa fff6         movel %a5@(-22022),%fp@(-10)
0748: 7008                   moveq #8,%d0
074a: 906e 0008              subw %fp@(8),%d0
074e: 3d40 fff0              movew %d0,%fp@(-16)
0752: 302e fff0              movew %fp@(-16),%d0
0756: e948                   lslw #4,%d0
0758: d06e fff0              addw %fp@(-16),%d0
075c: 3d40 fff0              movew %d0,%fp@(-16)
0760: 2f07                   movel %d7,%sp@-
0762: 7000                   moveq #0,%d0
0764: 3e3c 18bf              movew #6335,%d7
0768: 9e40                   subw %d0,%d7
076a: 6d00 007c              bltw 0x7e8
076e: 3d40 fff4              movew %d0,%fp@(-12)
0772: 302e fff4              movew %fp@(-12),%d0
0776: 7200                   moveq #0,%d1
0778: 206e fff6              moveal %fp@(-10),%a0
077c: 1230 0000              moveb %a0@(0,%d0:w),%d1
0780: 3d41 fff2              movew %d1,%fp@(-14)
0784: 302e fff2              movew %fp@(-14),%d0
0788: 0240 000f              andiw #15,%d0
078c: 0c40 0004              cmpiw #4,%d0
0790: 6600 0018              bnew 0x7aa
0794: 302e fff0              movew %fp@(-16),%d0
0798: 0240 000f              andiw #15,%d0
079c: 322e fff2              movew %fp@(-14),%d1
07a0: 0241 00f0              andiw #240,%d1
07a4: d041                   addw %d1,%d0
07a6: 3d40 fff2              movew %d0,%fp@(-14)
07aa: 302e fff2              movew %fp@(-14),%d0
07ae: 0240 00f0              andiw #240,%d0
07b2: 0c40 0040              cmpiw #64,%d0
07b6: 6600 0018              bnew 0x7d0
07ba: 302e fff0              movew %fp@(-16),%d0
07be: 0240 00f0              andiw #240,%d0
07c2: 322e fff2              movew %fp@(-14),%d1
07c6: 0241 000f              andiw #15,%d1
07ca: d041                   addw %d1,%d0
07cc: 3d40 fff2              movew %d0,%fp@(-14)
07d0: 302e fff4              movew %fp@(-12),%d0
07d4: 322e fff2              movew %fp@(-14),%d1
07d8: 226e fff6              moveal %fp@(-10),%a1
07dc: 1381 0000              moveb %d1,%a1@(0,%d0:w)
07e0: 526e fff4              addqw #1,%fp@(-12)
07e4: 51cf ff8c              dbf %d7,0x772
07e8: 2e1f                   movel %sp@+,%d7
07ea: 4e5e                   unlk %fp
07ec: 205f                   moveal %sp@+,%a0
07ee: 548f                   addql #2,%sp
07f0: 4ed0                   jmp %a0@
07f2: 0f4d 3247              movepl %a5@(12871),%d7
07f6: 6175                   bsrs 0x86d
07f8: 6e74                   bgts 0x86e
07fa: 6c65                   bges 0x861
07fc: 742e                   moveq #46,%d2
07fe: 6d61                   blts 0x861
0800: 7073                   moveq #115,%d0
0802: 0646 6c6f              addiw #27759,%d6
0806: 6f72                   bles 0x87a
0808: 3000                   movew %d0,%d0
080a: 0646 6c6f              addiw #27759,%d6
080e: 6f72                   bles 0x882
0810: 3100                   movew %d0,%a0@-
0812: 0646 6c6f              addiw #27759,%d6
0816: 6f72                   bles 0x88a
0818: 3200                   movew %d0,%d1
081a: 0646 6c6f              addiw #27759,%d6
081e: 6f72                   bles 0x892
0820: 3300                   movew %d0,%a1@-
0822: 0646 6c6f              addiw #27759,%d6
0826: 6f72                   bles 0x89a
0828: 3400                   movew %d0,%d2
082a: 0646 6c6f              addiw #27759,%d6
082e: 6f72                   bles 0x8a2
0830: 3500                   movew %d0,%a2@-
0832: 0646 6c6f              addiw #27759,%d6
0836: 6f72                   bles 0x8aa
0838: 3600                   movew %d0,%d3
083a: 0646 6c6f              addiw #27759,%d6
083e: 6f72                   bles 0x8b2
0840: 3700                   movew %d0,%a3@-
0842: 0000 0000              orib #0,%d0

; ===== entry JT[40] A5+354 =====
0846: 4e56 fff0              linkw %fp,#-16
084a: 558f                   subql #2,%sp
084c: 487a 0194              pea %pc@(0x9e2)
0850: a997                   TRAP _OpenResFile
0852: 3d5f fffa              movew %sp@+,%fp@(-6)
0856: 302e 0008              movew %fp@(8),%d0
085a: 0c40 0000              cmpiw #0,%d0
085e: 6600 0018              bnew 0x878
0862: 598f                   subql #4,%sp
0864: 2f3c 6d61 7073         movel #1835102323,%sp@-
086a: 487a 0186              pea %pc@(0x9f2)
086e: a9a1                   TRAP _GetNamedResource
0870: 2d5f fffc              movel %sp@+,%fp@(-4)
0874: 6000 0094              braw 0x90a
0878: 0c40 0001              cmpiw #1,%d0
087c: 6600 0018              bnew 0x896
0880: 598f                   subql #4,%sp
0882: 2f3c 6d61 7073         movel #1835102323,%sp@-
0888: 487a 016e              pea %pc@(0x9f8)
088c: a9a1                   TRAP _GetNamedResource
088e: 2d5f fffc              movel %sp@+,%fp@(-4)
0892: 6000 0076              braw 0x90a
0896: 0c40 0002              cmpiw #2,%d0
089a: 6600 0018              bnew 0x8b4
089e: 598f                   subql #4,%sp
08a0: 2f3c 6d61 7073         movel #1835102323,%sp@-
08a6: 487a 0156              pea %pc@(0x9fe)
08aa: a9a1                   TRAP _GetNamedResource
08ac: 2d5f fffc              movel %sp@+,%fp@(-4)
08b0: 6000 0058              braw 0x90a
08b4: 0c40 0003              cmpiw #3,%d0
08b8: 6600 0018              bnew 0x8d2
08bc: 598f                   subql #4,%sp
08be: 2f3c 6d61 7073         movel #1835102323,%sp@-
08c4: 487a 013e              pea %pc@(0xa04)
08c8: a9a1                   TRAP _GetNamedResource
08ca: 2d5f fffc              movel %sp@+,%fp@(-4)
08ce: 6000 003a              braw 0x90a
08d2: 0c40 0004              cmpiw #4,%d0
08d6: 6600 0018              bnew 0x8f0
08da: 598f                   subql #4,%sp
08dc: 2f3c 6d61 7073         movel #1835102323,%sp@-
08e2: 487a 0126              pea %pc@(0xa0a)
08e6: a9a1                   TRAP _GetNamedResource
08e8: 2d5f fffc              movel %sp@+,%fp@(-4)
08ec: 6000 001c              braw 0x90a
08f0: 0c40 0005              cmpiw #5,%d0
08f4: 6600 0014              bnew 0x90a
08f8: 598f                   subql #4,%sp
08fa: 2f3c 6d61 7073         movel #1835102323,%sp@-
0900: 487a 010e              pea %pc@(0xa10)
0904: a9a1                   TRAP _GetNamedResource
0906: 2d5f fffc              movel %sp@+,%fp@(-4)
090a: 2f2e fffc              movel %fp@(-4),%sp@-
090e: 4ead 006a              jsr %a5@(106)   ; JT[9] -> CODE1:0b3c
0912: 206e fffc              moveal %fp@(-4),%a0
0916: 2f10                   movel %a0@,%sp@-
0918: 2f2d aa52              movel %a5@(-21934),%sp@-
091c: 2f3c 0000 1560         movel #5472,%sp@-
0922: 4ead 0072              jsr %a5@(114)   ; JT[10] -> CODE1:0b7a
0926: 2f2e fffc              movel %fp@(-4),%sp@-
092a: a9a3                   TRAP _ReleaseResource
092c: 3f2e fffa              movew %fp@(-6),%sp@-
0930: a99a                   TRAP _CloseResFile
0932: 2d6d aa52 fff6         movel %a5@(-21934),%fp@(-10)
0938: 302e 0008              movew %fp@(8),%d0
093c: 0640 0009              addiw #9,%d0
0940: 3d40 fff0              movew %d0,%fp@(-16)
0944: 302e fff0              movew %fp@(-16),%d0
0948: c1fc 0011              mulsw #17,%d0
094c: 3d40 fff0              movew %d0,%fp@(-16)
0950: 2f07                   movel %d7,%sp@-
0952: 7000                   moveq #0,%d0
0954: 3e3c 155f              movew #5471,%d7
0958: 9e40                   subw %d0,%d7
095a: 6d00 007c              bltw 0x9d8
095e: 3d40 fff4              movew %d0,%fp@(-12)
0962: 302e fff4              movew %fp@(-12),%d0
0966: 7200                   moveq #0,%d1
0968: 206e fff6              moveal %fp@(-10),%a0
096c: 1230 0000              moveb %a0@(0,%d0:w),%d1
0970: 3d41 fff2              movew %d1,%fp@(-14)
0974: 302e fff2              movew %fp@(-14),%d0
0978: 0240 000f              andiw #15,%d0
097c: 0c40 000a              cmpiw #10,%d0
0980: 6600 0018              bnew 0x99a
0984: 302e fff0              movew %fp@(-16),%d0
0988: 0240 000f              andiw #15,%d0
098c: 322e fff2              movew %fp@(-14),%d1
0990: 0241 00f0              andiw #240,%d1
0994: 8041                   orw %d1,%d0
0996: 3d40 fff2              movew %d0,%fp@(-14)
099a: 302e fff2              movew %fp@(-14),%d0
099e: 0240 00f0              andiw #240,%d0
09a2: 0c40 00a0              cmpiw #160,%d0
09a6: 6600 0018              bnew 0x9c0
09aa: 302e fff0              movew %fp@(-16),%d0
09ae: 0240 00f0              andiw #240,%d0
09b2: 322e fff2              movew %fp@(-14),%d1
09b6: 0241 000f              andiw #15,%d1
09ba: 8041                   orw %d1,%d0
09bc: 3d40 fff2              movew %d0,%fp@(-14)
09c0: 302e fff4              movew %fp@(-12),%d0
09c4: 322e fff2              movew %fp@(-14),%d1
09c8: 226e fff6              moveal %fp@(-10),%a1
09cc: 1381 0000              moveb %d1,%a1@(0,%d0:w)
09d0: 526e fff4              addqw #1,%fp@(-12)
09d4: 51cf ff8c              dbf %d7,0x962
09d8: 2e1f                   movel %sp@+,%d7
09da: 4e5e                   unlk %fp
09dc: 205f                   moveal %sp@+,%a0
09de: 548f                   addql #2,%sp
09e0: 4ed0                   jmp %a0@
09e2: 0f4d 3247              movepl %a5@(12871),%d7
09e6: 6175                   bsrs 0xa5d
09e8: 6e74                   bgts 0xa5e
09ea: 6c65                   bges 0xa51
09ec: 742e                   moveq #46,%d2
09ee: 6d61                   blts 0xa51
09f0: 7073                   moveq #115,%d0
09f2: 0557                   bchg %d2,%sp@
09f4: 616c                   bsrs 0xa62
09f6: 6c30                   bges 0xa28
09f8: 0557                   bchg %d2,%sp@
09fa: 616c                   bsrs 0xa68
09fc: 6c31                   bges 0xa2f
09fe: 0557                   bchg %d2,%sp@
0a00: 616c                   bsrs 0xa6e
0a02: 6c32                   bges 0xa36
0a04: 0557                   bchg %d2,%sp@
0a06: 616c                   bsrs 0xa74
0a08: 6c33                   bges 0xa3d
0a0a: 0557                   bchg %d2,%sp@
0a0c: 616c                   bsrs 0xa7a
0a0e: 6c34                   bges 0xa44
0a10: 0557                   bchg %d2,%sp@
0a12: 616c                   bsrs 0xa80
0a14: 6c35                   bges 0xa4b
0a16: 0000 0000              orib #0,%d0

; ===== entry JT[47] A5+410 =====
0a1a: 4e56 fffa              linkw %fp,#-6
0a1e: 598f                   subql #4,%sp
0a20: 3f3c 0bb8              movew #3000,%sp@-
0a24: 42a7                   clrl %sp@-
0a26: 2f3c ffff ffff         movel #-1,%sp@-
0a2c: a97c                   TRAP _GetNewDialog
0a2e: 2d5f fffc              movel %sp@+,%fp@(-4)
0a32: 42a7                   clrl %sp@-
0a34: 486e fffa              pea %fp@(-6)
0a38: a991                   TRAP _ModalDialog
0a3a: 0c6e 0001 fffa         cmpiw #1,%fp@(-6)
0a40: 6600 fff0              bnew 0xa32
0a44: 2f2e fffc              movel %fp@(-4),%sp@-
0a48: a983                   TRAP _DisposDialog
0a4a: 4e5e                   unlk %fp
0a4c: 4e75                   rts

; ===== entry JT[50] A5+434 =====
0a4e: 4e56 fff8              linkw %fp,#-8
0a52: 48e7 0020              moveml %a2,%sp@-
0a56: 486d a17c              pea %a5@(-24196)
0a5a: aa00                   TRAP _OpenCPort
0a5c: 206d a17e              moveal %a5@(-24194),%a0
0a60: 2050                   moveal %a0@,%a0
0a62: 0c68 0004 0020         cmpiw #4,%a0@(32)
0a68: 6700 0008              beqw 0xa72
0a6c: 4ead 019a              jsr %a5@(410)   ; JT[47] -> CODE2:0a1a
0a70: a9f4                   TRAP _ExitToShell
0a72: 598f                   subql #4,%sp
0a74: 206d a17e              moveal %a5@(-24194),%a0
0a78: 2050                   moveal %a0@,%a0
0a7a: 3f28 0020              movew %a0@(32),%sp@-
0a7e: aa18                   TRAP _GetCTable
0a80: 226d a17e              moveal %a5@(-24194),%a1
0a84: 2251                   moveal %a1@,%a1
0a86: 235f 002a              movel %sp@+,%a1@(42)
0a8a: 486d a17c              pea %a5@(-24196)
0a8e: a873                   TRAP _SetPort
0a90: 486d a110              pea %a5@(-24304)
0a94: aa00                   TRAP _OpenCPort
0a96: 45ed a110              lea %a5@(-24304),%a2
0a9a: 598f                   subql #4,%sp
0a9c: 2f3c 0001 5600         movel #87552,%sp@-
0aa2: 4ead 004a              jsr %a5@(74)   ; JT[5] -> CODE1:0a96
0aa6: 226a 0002              moveal %a2@(2),%a1
0aaa: 2251                   moveal %a1@,%a1
0aac: 229f                   movel %sp@+,%a1@
0aae: 226a 0002              moveal %a2@(2),%a1
0ab2: 2251                   moveal %a1@,%a1
0ab4: 337c 8100 0004         movew #-32512,%a1@(4)
0aba: 206a 0002              moveal %a2@(2),%a0
0abe: 2050                   moveal %a0@,%a0
0ac0: 4868 0006              pea %a0@(6)
0ac4: 4267                   clrw %sp@-
0ac6: 4267                   clrw %sp@-
0ac8: 3f3c 0200              movew #512,%sp@-
0acc: 3f3c 0156              movew #342,%sp@-
0ad0: a8a7                   TRAP _SetRect
0ad2: 206a 0002              moveal %a2@(2),%a0
0ad6: 2050                   moveal %a0@,%a0
0ad8: 41e8 0006              lea %a0@(6),%a0
0adc: 43ea 0010              lea %a2@(16),%a1
0ae0: 22d8                   movel %a0@+,%a1@+
0ae2: 22d8                   movel %a0@+,%a1@+
0ae4: 2f2a 0018              movel %a2@(24),%sp@-
0ae8: 206a 0002              moveal %a2@(2),%a0
0aec: 2050                   moveal %a0@,%a0
0aee: 4868 0006              pea %a0@(6)
0af2: a8df                   TRAP _RectRgn
0af4: 486d a0a4              pea %a5@(-24412)
0af8: aa00                   TRAP _OpenCPort
0afa: 45ed a0a4              lea %a5@(-24412),%a2
0afe: 206a 0002              moveal %a2@(2),%a0
0b02: 2050                   moveal %a0@,%a0
0b04: 4868 0006              pea %a0@(6)
0b08: 4267                   clrw %sp@-
0b0a: 4267                   clrw %sp@-
0b0c: 3f3c 0020              movew #32,%sp@-
0b10: 3f3c 0020              movew #32,%sp@-
0b14: a8a7                   TRAP _SetRect
0b16: 226a 0002              moveal %a2@(2),%a1
0b1a: 2251                   moveal %a1@,%a1
0b1c: 337c 8010 0004         movew #-32752,%a1@(4)
0b22: 206a 0002              moveal %a2@(2),%a0
0b26: 2050                   moveal %a0@,%a0
0b28: 41e8 0006              lea %a0@(6),%a0
0b2c: 43ea 0010              lea %a2@(16),%a1
0b30: 22d8                   movel %a0@+,%a1@+
0b32: 22d8                   movel %a0@+,%a1@+
0b34: 2f2a 0018              movel %a2@(24),%sp@-
0b38: 206a 0002              moveal %a2@(2),%a0
0b3c: 2050                   moveal %a0@,%a0
0b3e: 4868 0006              pea %a0@(6)
0b42: a8df                   TRAP _RectRgn
0b44: 486d a038              pea %a5@(-24520)
0b48: aa00                   TRAP _OpenCPort
0b4a: 45ed a038              lea %a5@(-24520),%a2
0b4e: 206a 0002              moveal %a2@(2),%a0
0b52: 2050                   moveal %a0@,%a0
0b54: 4868 0006              pea %a0@(6)
0b58: 4267                   clrw %sp@-
0b5a: 4267                   clrw %sp@-
0b5c: 3f3c 0018              movew #24,%sp@-
0b60: 3f3c 0018              movew #24,%sp@-
0b64: a8a7                   TRAP _SetRect
0b66: 226a 0002              moveal %a2@(2),%a1
0b6a: 2251                   moveal %a1@,%a1
0b6c: 337c 800c 0004         movew #-32756,%a1@(4)
0b72: 206a 0002              moveal %a2@(2),%a0
0b76: 2050                   moveal %a0@,%a0
0b78: 41e8 0006              lea %a0@(6),%a0
0b7c: 43ea 0010              lea %a2@(16),%a1
0b80: 22d8                   movel %a0@+,%a1@+
0b82: 22d8                   movel %a0@+,%a1@+
0b84: 2f2a 0018              movel %a2@(24),%sp@-
0b88: 206a 0002              moveal %a2@(2),%a0
0b8c: 2050                   moveal %a0@,%a0
0b8e: 4868 0006              pea %a0@(6)
0b92: a8df                   TRAP _RectRgn
0b94: 486d 9fcc              pea %a5@(-24628)
0b98: aa00                   TRAP _OpenCPort
0b9a: 45ed 9fcc              lea %a5@(-24628),%a2
0b9e: 206a 0002              moveal %a2@(2),%a0
0ba2: 2050                   moveal %a0@,%a0
0ba4: 4868 0006              pea %a0@(6)
0ba8: 4267                   clrw %sp@-
0baa: 4267                   clrw %sp@-
0bac: 3f3c 0010              movew #16,%sp@-
0bb0: 3f3c 0010              movew #16,%sp@-
0bb4: a8a7                   TRAP _SetRect
0bb6: 226a 0002              moveal %a2@(2),%a1
0bba: 2251                   moveal %a1@,%a1
0bbc: 337c 8008 0004         movew #-32760,%a1@(4)
0bc2: 206a 0002              moveal %a2@(2),%a0
0bc6: 2050                   moveal %a0@,%a0
0bc8: 41e8 0006              lea %a0@(6),%a0
0bcc: 43ea 0010              lea %a2@(16),%a1
0bd0: 22d8                   movel %a0@+,%a1@+
0bd2: 22d8                   movel %a0@+,%a1@+
0bd4: 2f2a 0018              movel %a2@(24),%sp@-
0bd8: 206a 0002              moveal %a2@(2),%a0
0bdc: 2050                   moveal %a0@,%a0
0bde: 4868 0006              pea %a0@(6)
0be2: a8df                   TRAP _RectRgn
0be4: 41ed a120              lea %a5@(-24288),%a0
0be8: 43ed 9fbe              lea %a5@(-24642),%a1
0bec: 22d8                   movel %a0@+,%a1@+
0bee: 22d8                   movel %a0@+,%a1@+
0bf0: 302d a192              movew %a5@(-24174),%d0
0bf4: 906d a18e              subw %a5@(-24178),%d0
0bf8: 3d40 fffe              movew %d0,%fp@(-2)
0bfc: 302e fffe              movew %fp@(-2),%d0
0c00: 0440 0200              subiw #512,%d0
0c04: 48c0                   extl %d0
0c06: 81fc 0002              divsw #2,%d0
0c0a: 3d40 fffa              movew %d0,%fp@(-6)
0c0e: 302e fffa              movew %fp@(-6),%d0
0c12: 48c0                   extl %d0
0c14: 81fc 0008              divsw #8,%d0
0c18: e748                   lslw #3,%d0
0c1a: 3d40 fffa              movew %d0,%fp@(-6)
0c1e: 302d a190              movew %a5@(-24176),%d0
0c22: 906d a18c              subw %a5@(-24180),%d0
0c26: 3d40 fffc              movew %d0,%fp@(-4)
0c2a: 302e fffc              movew %fp@(-4),%d0
0c2e: 0440 0156              subiw #342,%d0
0c32: 48c0                   extl %d0
0c34: 81fc 0002              divsw #2,%d0
0c38: 3d40 fff8              movew %d0,%fp@(-8)
0c3c: 486d 9fbe              pea %a5@(-24642)
0c40: 3f2e fffa              movew %fp@(-6),%sp@-
0c44: 3f2e fff8              movew %fp@(-8),%sp@-
0c48: a8a8                   TRAP _OffsetRect
0c4a: 598f                   subql #4,%sp
0c4c: 42a7                   clrl %sp@-
0c4e: 486d 9fbe              pea %a5@(-24642)
0c52: 487a 0028              pea %pc@(0xc7c)
0c56: 1f3c 0001              moveb #1,%sp@-
0c5a: 3f3c 0001              movew #1,%sp@-
0c5e: 2f3c ffff ffff         movel #-1,%sp@-
0c64: 4227                   clrb %sp@-
0c66: 42a7                   clrl %sp@-
0c68: a913                   TRAP _NewWindow
0c6a: 2b5f 9fc8              movel %sp@+,%a5@(-24632)
0c6e: 2f2d 9fc8              movel %a5@(-24632),%sp@-
0c72: a873                   TRAP _SetPort
0c74: 4cdf 0400              moveml %sp@+,%a2
0c78: 4e5e                   unlk %fp
0c7a: 4e75                   rts
0c7c: 0847 6175              bchg #117,%d7
0c80: 6e74                   bgts 0xcf6
0c82: 6c65                   bges 0xce9
0c84: 7400                   moveq #0,%d2

; ===== entry JT[51] A5+442 =====
0c86: 4e56 ffce              linkw %fp,#-50
0c8a: 48e7 1000              moveml %d3,%sp@-
0c8e: 598f                   subql #4,%sp
0c90: 2f3c 0000 0500         movel #1280,%sp@-
0c96: 4ead 004a              jsr %a5@(74)   ; JT[5] -> CODE1:0a96
0c9a: 2b5f aafa              movel %sp@+,%a5@(-21766)
0c9e: 598f                   subql #4,%sp
0ca0: 2f3c 0000 0500         movel #1280,%sp@-
0ca6: 4ead 004a              jsr %a5@(74)   ; JT[5] -> CODE1:0a96
0caa: 2b5f aaf6              movel %sp@+,%a5@(-21770)
0cae: 598f                   subql #4,%sp
0cb0: 2f3c 0000 1200         movel #4608,%sp@-
0cb6: 4ead 004a              jsr %a5@(74)   ; JT[5] -> CODE1:0a96
0cba: 2b5f d5fe              movel %sp@+,%a5@(-10754)
0cbe: 598f                   subql #4,%sp
0cc0: 2f3c 0000 2e20         movel #11808,%sp@-
0cc6: 4ead 004a              jsr %a5@(74)   ; JT[5] -> CODE1:0a96
0cca: 2b5f a9fa              movel %sp@+,%a5@(-22022)
0cce: 598f                   subql #4,%sp
0cd0: 2f3c 0000 06c0         movel #1728,%sp@-
0cd6: 4ead 004a              jsr %a5@(74)   ; JT[5] -> CODE1:0a96
0cda: 2b5f aade              movel %sp@+,%a5@(-21794)
0cde: 2f07                   movel %d7,%sp@-
0ce0: 7001                   moveq #1,%d0
0ce2: 7e02                   moveq #2,%d7
0ce4: 9e40                   subw %d0,%d7
0ce6: 6d00 002c              bltw 0xd14
0cea: 3d40 fff0              movew %d0,%fp@(-16)
0cee: 302e fff0              movew %fp@(-16),%d0
0cf2: c1fc 016c              mulsw #364,%d0
0cf6: 598f                   subql #4,%sp
0cf8: 2f3c 0000 4000         movel #16384,%sp@-
0cfe: 2600                   movel %d0,%d3
0d00: 4ead 004a              jsr %a5@(74)   ; JT[5] -> CODE1:0a96
0d04: 43ed a5d2              lea %a5@(-23086),%a1
0d08: 239f 3000              movel %sp@+,%a1@(0,%d3:w)
0d0c: 526e fff0              addqw #1,%fp@(-16)
0d10: 51cf ffdc              dbf %d7,0xcee
0d14: 2e1f                   movel %sp@+,%d7
0d16: 598f                   subql #4,%sp
0d18: 2f3c 0000 7000         movel #28672,%sp@-
0d1e: 4ead 004a              jsr %a5@(74)   ; JT[5] -> CODE1:0a96
0d22: 2b5f d462              movel %sp@+,%a5@(-11166)
0d26: 2f07                   movel %d7,%sp@-
0d28: 7001                   moveq #1,%d0
0d2a: 7e06                   moveq #6,%d7
0d2c: 9e00                   subb %d0,%d7
0d2e: 6d00 0030              bltw 0xd60
0d32: 1d40 fff6              moveb %d0,%fp@(-10)
0d36: 102e fff6              moveb %fp@(-10),%d0
0d3a: 4880                   extw %d0
0d3c: c1fc 016c              mulsw #364,%d0
0d40: 598f                   subql #4,%sp
0d42: 2f3c 0000 3000         movel #12288,%sp@-
0d48: 2600                   movel %d0,%d3
0d4a: 4ead 004a              jsr %a5@(74)   ; JT[5] -> CODE1:0a96
0d4e: 43ed c8b2              lea %a5@(-14158),%a1
0d52: 239f 3000              movel %sp@+,%a1@(0,%d3:w)
0d56: 522e fff6              addqb #1,%fp@(-10)
0d5a: 5307                   subqb #1,%d7
0d5c: 6400 ffd8              bccw 0xd36
0d60: 2e1f                   movel %sp@+,%d7
0d62: 598f                   subql #4,%sp
0d64: 2f3c 0000 2c00         movel #11264,%sp@-
0d6a: 4ead 004a              jsr %a5@(74)   ; JT[5] -> CODE1:0a96
0d6e: 2b5f be26              movel %sp@+,%a5@(-16858)
0d72: 558f                   subql #2,%sp
0d74: 4ead 007a              jsr %a5@(122)   ; JT[11] -> CODE1:0b8a
0d78: 301f                   movew %sp@+,%d0
0d7a: 4a40                   tstw %d0
0d7c: 6700 0016              beqw 0xd94
0d80: 3f3c 0001              movew #1,%sp@-
0d84: a9c8                   TRAP _SysBeep
0d86: 3f3c 0001              movew #1,%sp@-
0d8a: a9c8                   TRAP _SysBeep
0d8c: 3f3c 0001              movew #1,%sp@-
0d90: a9c8                   TRAP _SysBeep
0d92: a9f4                   TRAP _ExitToShell
0d94: 2f07                   movel %d7,%sp@-
0d96: 7000                   moveq #0,%d0
0d98: 7e28                   moveq #40,%d7
0d9a: 9e00                   subb %d0,%d7
0d9c: 6d00 0030              bltw 0xdce
0da0: 1d40 fffb              moveb %d0,%fp@(-5)
0da4: 102e fffb              moveb %fp@(-5),%d0
0da8: 4880                   extw %d0
0daa: e548                   lslw #2,%d0
0dac: 122e fffb              moveb %fp@(-5),%d1
0db0: 4881                   extw %d1
0db2: c3fc 0120              mulsw #288,%d1
0db6: 48c1                   extl %d1
0db8: d2ad a9fa              addl %a5@(-22022),%d1
0dbc: 43ed a9fa              lea %a5@(-22022),%a1
0dc0: 2381 0000              movel %d1,%a1@(0,%d0:w)
0dc4: 522e fffb              addqb #1,%fp@(-5)
0dc8: 5307                   subqb #1,%d7
0dca: 6400 ffd8              bccw 0xda4
0dce: 2e1f                   movel %sp@+,%d7
0dd0: 2f07                   movel %d7,%sp@-
0dd2: 7029                   moveq #41,%d0
0dd4: 7e38                   moveq #56,%d7
0dd6: 9e00                   subb %d0,%d7
0dd8: 6d00 0034              bltw 0xe0e
0ddc: 1d40 fffb              moveb %d0,%fp@(-5)
0de0: 102e fffb              moveb %fp@(-5),%d0
0de4: 4880                   extw %d0
0de6: e548                   lslw #2,%d0
0de8: 122e fffb              moveb %fp@(-5),%d1
0dec: 4881                   extw %d1
0dee: 0441 0029              subiw #41,%d1
0df2: c3fc 0120              mulsw #288,%d1
0df6: 48c1                   extl %d1
0df8: d2ad aa52              addl %a5@(-21934),%d1
0dfc: 43ed a9fa              lea %a5@(-22022),%a1
0e00: 2381 0000              movel %d1,%a1@(0,%d0:w)
0e04: 522e fffb              addqb #1,%fp@(-5)
0e08: 5307                   subqb #1,%d7
0e0a: 6400 ffd4              bccw 0xde0
0e0e: 2e1f                   movel %sp@+,%d7
0e10: 2f07                   movel %d7,%sp@-
0e12: 7039                   moveq #57,%d0
0e14: 7e3e                   moveq #62,%d7
0e16: 9e00                   subb %d0,%d7
0e18: 6d00 0034              bltw 0xe4e
0e1c: 1d40 fffb              moveb %d0,%fp@(-5)
0e20: 102e fffb              moveb %fp@(-5),%d0
0e24: 4880                   extw %d0
0e26: e548                   lslw #2,%d0
0e28: 122e fffb              moveb %fp@(-5),%d1
0e2c: 4881                   extw %d1
0e2e: 0441 0039              subiw #57,%d1
0e32: c3fc 0120              mulsw #288,%d1
0e36: 48c1                   extl %d1
0e38: d2ad aade              addl %a5@(-21794),%d1
0e3c: 43ed a9fa              lea %a5@(-22022),%a1
0e40: 2381 0000              movel %d1,%a1@(0,%d0:w)
0e44: 522e fffb              addqb #1,%fp@(-5)
0e48: 5307                   subqb #1,%d7
0e4a: 6400 ffd4              bccw 0xe20
0e4e: 2e1f                   movel %sp@+,%d7
0e50: 2f07                   movel %d7,%sp@-
0e52: 7001                   moveq #1,%d0
0e54: 7e16                   moveq #22,%d7
0e56: 9e00                   subb %d0,%d7
0e58: 6d00 0054              bltw 0xeae
0e5c: 1d40 fffa              moveb %d0,%fp@(-6)
0e60: 102e fffa              moveb %fp@(-6),%d0
0e64: 4880                   extw %d0
0e66: e548                   lslw #2,%d0
0e68: 122e fffa              moveb %fp@(-6),%d1
0e6c: 4881                   extw %d1
0e6e: 5341                   subqw #1,%d1
0e70: 7409                   moveq #9,%d2
0e72: e569                   lslw %d2,%d1
0e74: 48c1                   extl %d1
0e76: d2ad be26              addl %a5@(-16858),%d1
0e7a: 43ed be22              lea %a5@(-16862),%a1
0e7e: 2381 0000              movel %d1,%a1@(0,%d0:w)
0e82: 102e fffa              moveb %fp@(-6),%d0
0e86: 4880                   extw %d0
0e88: e548                   lslw #2,%d0
0e8a: 122e fffa              moveb %fp@(-6),%d1
0e8e: 4881                   extw %d1
0e90: 5341                   subqw #1,%d1
0e92: 7409                   moveq #9,%d2
0e94: e569                   lslw %d2,%d1
0e96: 48c1                   extl %d1
0e98: d2ad bda6              addl %a5@(-16986),%d1
0e9c: 43ed bda2              lea %a5@(-16990),%a1
0ea0: 2381 0000              movel %d1,%a1@(0,%d0:w)
0ea4: 522e fffa              addqb #1,%fp@(-6)
0ea8: 5307                   subqb #1,%d7
0eaa: 6400 ffb4              bccw 0xe60
0eae: 2e1f                   movel %sp@+,%d7
0eb0: 2f07                   movel %d7,%sp@-
0eb2: 7017                   moveq #23,%d0
0eb4: 7e1f                   moveq #31,%d7
0eb6: 9e00                   subb %d0,%d7
0eb8: 6d00 0068              bltw 0xf22
0ebc: 1d40 fffa              moveb %d0,%fp@(-6)
0ec0: 102e fffa              moveb %fp@(-6),%d0
0ec4: 4880                   extw %d0
0ec6: e548                   lslw #2,%d0
0ec8: 122e fffa              moveb %fp@(-6),%d1
0ecc: 4881                   extw %d1
0ece: 0441 0017              subiw #23,%d1
0ed2: 48c1                   extl %d1
0ed4: 83fc 0003              divsw #3,%d1
0ed8: 4841                   swap %d1
0eda: 7409                   moveq #9,%d2
0edc: e569                   lslw %d2,%d1
0ede: 48c1                   extl %d1
0ee0: d2ad be72              addl %a5@(-16782),%d1
0ee4: 43ed be22              lea %a5@(-16862),%a1
0ee8: 2381 0000              movel %d1,%a1@(0,%d0:w)
0eec: 102e fffa              moveb %fp@(-6),%d0
0ef0: 4880                   extw %d0
0ef2: e548                   lslw #2,%d0
0ef4: 122e fffa              moveb %fp@(-6),%d1
0ef8: 4881                   extw %d1
0efa: 0441 0017              subiw #23,%d1
0efe: 48c1                   extl %d1
0f00: 83fc 0003              divsw #3,%d1
0f04: 4841                   swap %d1
0f06: 7409                   moveq #9,%d2
0f08: e569                   lslw %d2,%d1
0f0a: 48c1                   extl %d1
0f0c: d2ad bdf2              addl %a5@(-16910),%d1
0f10: 43ed bda2              lea %a5@(-16990),%a1
0f14: 2381 0000              movel %d1,%a1@(0,%d0:w)
0f18: 522e fffa              addqb #1,%fp@(-6)
0f1c: 5307                   subqb #1,%d7
0f1e: 6400 ffa0              bccw 0xec0
0f22: 2e1f                   movel %sp@+,%d7
0f24: 2d6d d462 fff2         movel %a5@(-11166),%fp@(-14)
0f2a: 2f07                   movel %d7,%sp@-
0f2c: 7001                   moveq #1,%d0
0f2e: 7e07                   moveq #7,%d7
0f30: 9e00                   subb %d0,%d7
0f32: 6d00 00d4              bltw 0x1008
0f36: 1d40 fff7              moveb %d0,%fp@(-9)
0f3a: 2f07                   movel %d7,%sp@-
0f3c: 7001                   moveq #1,%d0
0f3e: 7e0c                   moveq #12,%d7
0f40: 9e00                   subb %d0,%d7
0f42: 6d00 00b8              bltw 0xffc
0f46: 1d40 fff9              moveb %d0,%fp@(-7)
0f4a: 102e fff9              moveb %fp@(-7),%d0
0f4e: 4880                   extw %d0
0f50: 3f00                   movew %d0,%sp@-
0f52: 486e ffce              pea %fp@(-50)
0f56: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
0f5a: 486e ffce              pea %fp@(-50)
0f5e: 3f3c 0001              movew #1,%sp@-
0f62: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
0f66: 486e ffce              pea %fp@(-50)
0f6a: 3f3c 0002              movew #2,%sp@-
0f6e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
0f72: 486e ffce              pea %fp@(-50)
0f76: 3f3c 0003              movew #3,%sp@-
0f7a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
0f7e: 486e ffce              pea %fp@(-50)
0f82: 3f3c 0004              movew #4,%sp@-
0f86: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
0f8a: 486e ffce              pea %fp@(-50)
0f8e: 3f3c 0006              movew #6,%sp@-
0f92: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
0f96: 486e ffce              pea %fp@(-50)
0f9a: 3f3c 0008              movew #8,%sp@-
0f9e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
0fa2: 486e ffce              pea %fp@(-50)
0fa6: 3f3c 0009              movew #9,%sp@-
0faa: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
0fae: 486e ffce              pea %fp@(-50)
0fb2: 3f3c 000c              movew #12,%sp@-
0fb6: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
0fba: 486e ffce              pea %fp@(-50)
0fbe: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
0fc2: 6700 002e              beqw 0xff2
0fc6: 102e fff7              moveb %fp@(-9),%d0
0fca: 4880                   extw %d0
0fcc: c1fc 0034              mulsw #52,%d0
0fd0: 122e fff9              moveb %fp@(-7),%d1
0fd4: 4881                   extw %d1
0fd6: e549                   lslw #2,%d1
0fd8: d041                   addw %d1,%d0
0fda: 43ed d42a              lea %a5@(-11222),%a1
0fde: 23ae fff2 0000         movel %fp@(-14),%a1@(0,%d0:w)
0fe4: 202e fff2              movel %fp@(-14),%d0
0fe8: 0680 0000 0200         addil #512,%d0
0fee: 2d40 fff2              movel %d0,%fp@(-14)
0ff2: 522e fff9              addqb #1,%fp@(-7)
0ff6: 5307                   subqb #1,%d7
0ff8: 6400 ff50              bccw 0xf4a
0ffc: 2e1f                   movel %sp@+,%d7
0ffe: 522e fff7              addqb #1,%fp@(-9)
1002: 5307                   subqb #1,%d7
1004: 6400 ff34              bccw 0xf3a
1008: 2e1f                   movel %sp@+,%d7
100a: 2d6d d2c2 fff2         movel %a5@(-11582),%fp@(-14)
1010: 2f07                   movel %d7,%sp@-
1012: 7001                   moveq #1,%d0
1014: 7e07                   moveq #7,%d7
1016: 9e00                   subb %d0,%d7
1018: 6d00 00d4              bltw 0x10ee
101c: 1d40 fff7              moveb %d0,%fp@(-9)
1020: 2f07                   movel %d7,%sp@-
1022: 7001                   moveq #1,%d0
1024: 7e0c                   moveq #12,%d7
1026: 9e00                   subb %d0,%d7
1028: 6d00 00b8              bltw 0x10e2
102c: 1d40 fff9              moveb %d0,%fp@(-7)
1030: 102e fff9              moveb %fp@(-7),%d0
1034: 4880                   extw %d0
1036: 3f00                   movew %d0,%sp@-
1038: 486e ffce              pea %fp@(-50)
103c: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1040: 486e ffce              pea %fp@(-50)
1044: 3f3c 0001              movew #1,%sp@-
1048: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
104c: 486e ffce              pea %fp@(-50)
1050: 3f3c 0002              movew #2,%sp@-
1054: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1058: 486e ffce              pea %fp@(-50)
105c: 3f3c 0003              movew #3,%sp@-
1060: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1064: 486e ffce              pea %fp@(-50)
1068: 3f3c 0004              movew #4,%sp@-
106c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1070: 486e ffce              pea %fp@(-50)
1074: 3f3c 0006              movew #6,%sp@-
1078: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
107c: 486e ffce              pea %fp@(-50)
1080: 3f3c 0008              movew #8,%sp@-
1084: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1088: 486e ffce              pea %fp@(-50)
108c: 3f3c 0009              movew #9,%sp@-
1090: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1094: 486e ffce              pea %fp@(-50)
1098: 3f3c 000c              movew #12,%sp@-
109c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
10a0: 486e ffce              pea %fp@(-50)
10a4: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
10a8: 6700 002e              beqw 0x10d8
10ac: 102e fff7              moveb %fp@(-9),%d0
10b0: 4880                   extw %d0
10b2: c1fc 0034              mulsw #52,%d0
10b6: 122e fff9              moveb %fp@(-7),%d1
10ba: 4881                   extw %d1
10bc: e549                   lslw #2,%d1
10be: d041                   addw %d1,%d0
10c0: 43ed d28a              lea %a5@(-11638),%a1
10c4: 23ae fff2 0000         movel %fp@(-14),%a1@(0,%d0:w)
10ca: 202e fff2              movel %fp@(-14),%d0
10ce: 0680 0000 0200         addil #512,%d0
10d4: 2d40 fff2              movel %d0,%fp@(-14)
10d8: 522e fff9              addqb #1,%fp@(-7)
10dc: 5307                   subqb #1,%d7
10de: 6400 ff50              bccw 0x1030
10e2: 2e1f                   movel %sp@+,%d7
10e4: 522e fff7              addqb #1,%fp@(-9)
10e8: 5307                   subqb #1,%d7
10ea: 6400 ff34              bccw 0x1020
10ee: 2e1f                   movel %sp@+,%d7
10f0: 2d6d d5fe fff2         movel %a5@(-10754),%fp@(-14)
10f6: 2f07                   movel %d7,%sp@-
10f8: 7000                   moveq #0,%d0
10fa: 7e0c                   moveq #12,%d7
10fc: 9e00                   subb %d0,%d7
10fe: 6d00 00b6              bltw 0x11b6
1102: 1d40 fff9              moveb %d0,%fp@(-7)
1106: 102e fff9              moveb %fp@(-7),%d0
110a: 4880                   extw %d0
110c: 3f00                   movew %d0,%sp@-
110e: 486e ffce              pea %fp@(-50)
1112: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1116: 486e ffce              pea %fp@(-50)
111a: 4267                   clrw %sp@-
111c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1120: 486e ffce              pea %fp@(-50)
1124: 3f3c 0001              movew #1,%sp@-
1128: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
112c: 486e ffce              pea %fp@(-50)
1130: 3f3c 0002              movew #2,%sp@-
1134: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1138: 486e ffce              pea %fp@(-50)
113c: 3f3c 0003              movew #3,%sp@-
1140: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1144: 486e ffce              pea %fp@(-50)
1148: 3f3c 0004              movew #4,%sp@-
114c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1150: 486e ffce              pea %fp@(-50)
1154: 3f3c 0006              movew #6,%sp@-
1158: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
115c: 486e ffce              pea %fp@(-50)
1160: 3f3c 0008              movew #8,%sp@-
1164: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1168: 486e ffce              pea %fp@(-50)
116c: 3f3c 0009              movew #9,%sp@-
1170: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1174: 486e ffce              pea %fp@(-50)
1178: 3f3c 000c              movew #12,%sp@-
117c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1180: 486e ffce              pea %fp@(-50)
1184: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
1188: 6700 0022              beqw 0x11ac
118c: 102e fff9              moveb %fp@(-7),%d0
1190: 4880                   extw %d0
1192: e548                   lslw #2,%d0
1194: 43ed d5fe              lea %a5@(-10754),%a1
1198: 23ae fff2 0000         movel %fp@(-14),%a1@(0,%d0:w)
119e: 202e fff2              movel %fp@(-14),%d0
11a2: 0680 0000 0200         addil #512,%d0
11a8: 2d40 fff2              movel %d0,%fp@(-14)
11ac: 522e fff9              addqb #1,%fp@(-7)
11b0: 5307                   subqb #1,%d7
11b2: 6400 ff52              bccw 0x1106
11b6: 2e1f                   movel %sp@+,%d7
11b8: 2f07                   movel %d7,%sp@-
11ba: 7001                   moveq #1,%d0
11bc: 7e02                   moveq #2,%d7
11be: 9e40                   subw %d0,%d7
11c0: 6d00 0240              bltw 0x1402
11c4: 3d40 fff0              movew %d0,%fp@(-16)
11c8: 302e fff0              movew %fp@(-16),%d0
11cc: c1fc 016c              mulsw #364,%d0
11d0: 41ed a5d2              lea %a5@(-23086),%a0
11d4: 2d70 0000 fff2         movel %a0@(0,%d0:w),%fp@(-14)
11da: 2f07                   movel %d7,%sp@-
11dc: 7001                   moveq #1,%d0
11de: 7e0c                   moveq #12,%d7
11e0: 9e00                   subb %d0,%d7
11e2: 6d00 0214              bltw 0x13f8
11e6: 1d40 fff9              moveb %d0,%fp@(-7)
11ea: 102e fff9              moveb %fp@(-7),%d0
11ee: 4880                   extw %d0
11f0: 3f00                   movew %d0,%sp@-
11f2: 486e ffce              pea %fp@(-50)
11f6: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
11fa: 486e ffce              pea %fp@(-50)
11fe: 3f3c 0001              movew #1,%sp@-
1202: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1206: 486e ffce              pea %fp@(-50)
120a: 3f3c 0002              movew #2,%sp@-
120e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1212: 486e ffce              pea %fp@(-50)
1216: 3f3c 0003              movew #3,%sp@-
121a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
121e: 486e ffce              pea %fp@(-50)
1222: 3f3c 0004              movew #4,%sp@-
1226: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
122a: 486e ffce              pea %fp@(-50)
122e: 3f3c 0006              movew #6,%sp@-
1232: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1236: 486e ffce              pea %fp@(-50)
123a: 3f3c 0008              movew #8,%sp@-
123e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1242: 486e ffce              pea %fp@(-50)
1246: 3f3c 0009              movew #9,%sp@-
124a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
124e: 486e ffce              pea %fp@(-50)
1252: 3f3c 000c              movew #12,%sp@-
1256: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
125a: 486e ffce              pea %fp@(-50)
125e: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
1262: 6700 018a              beqw 0x13ee
1266: 302e fff0              movew %fp@(-16),%d0
126a: c1fc 016c              mulsw #364,%d0
126e: 122e fff9              moveb %fp@(-7),%d1
1272: 4881                   extw %d1
1274: c3fc 001c              mulsw #28,%d1
1278: d041                   addw %d1,%d0
127a: 43ed a5b6              lea %a5@(-23114),%a1
127e: 23ae fff2 0000         movel %fp@(-14),%a1@(0,%d0:w)
1284: 302e fff0              movew %fp@(-16),%d0
1288: c1fc 016c              mulsw #364,%d0
128c: 122e fff9              moveb %fp@(-7),%d1
1290: 4881                   extw %d1
1292: c3fc 001c              mulsw #28,%d1
1296: d041                   addw %d1,%d0
1298: 322e fff0              movew %fp@(-16),%d1
129c: c3fc 016c              mulsw #364,%d1
12a0: 142e fff9              moveb %fp@(-7),%d2
12a4: 4882                   extw %d2
12a6: c5fc 001c              mulsw #28,%d2
12aa: d242                   addw %d2,%d1
12ac: 41ed a5b6              lea %a5@(-23114),%a0
12b0: 2430 1000              movel %a0@(0,%d1:w),%d2
12b4: 0682 0000 1000         addil #4096,%d2
12ba: 43ed a5ba              lea %a5@(-23110),%a1
12be: 2382 0000              movel %d2,%a1@(0,%d0:w)
12c2: 302e fff0              movew %fp@(-16),%d0
12c6: c1fc 016c              mulsw #364,%d0
12ca: 122e fff9              moveb %fp@(-7),%d1
12ce: 4881                   extw %d1
12d0: c3fc 001c              mulsw #28,%d1
12d4: d041                   addw %d1,%d0
12d6: 322e fff0              movew %fp@(-16),%d1
12da: c3fc 016c              mulsw #364,%d1
12de: 142e fff9              moveb %fp@(-7),%d2
12e2: 4882                   extw %d2
12e4: c5fc 001c              mulsw #28,%d2
12e8: d242                   addw %d2,%d1
12ea: 41ed a5ba              lea %a5@(-23110),%a0
12ee: 2430 1000              movel %a0@(0,%d1:w),%d2
12f2: 0682 0000 1000         addil #4096,%d2
12f8: 43ed a5be              lea %a5@(-23106),%a1
12fc: 2382 0000              movel %d2,%a1@(0,%d0:w)
1300: 302e fff0              movew %fp@(-16),%d0
1304: c1fc 016c              mulsw #364,%d0
1308: 122e fff9              moveb %fp@(-7),%d1
130c: 4881                   extw %d1
130e: c3fc 001c              mulsw #28,%d1
1312: d041                   addw %d1,%d0
1314: 322e fff0              movew %fp@(-16),%d1
1318: c3fc 016c              mulsw #364,%d1
131c: 142e fff9              moveb %fp@(-7),%d2
1320: 4882                   extw %d2
1322: c5fc 001c              mulsw #28,%d2
1326: d242                   addw %d2,%d1
1328: 41ed a5ba              lea %a5@(-23110),%a0
132c: 43ed a5c2              lea %a5@(-23102),%a1
1330: 23b0 1000 0000         movel %a0@(0,%d1:w),%a1@(0,%d0:w)
1336: 302e fff0              movew %fp@(-16),%d0
133a: c1fc 016c              mulsw #364,%d0
133e: 122e fff9              moveb %fp@(-7),%d1
1342: 4881                   extw %d1
1344: c3fc 001c              mulsw #28,%d1
1348: d041                   addw %d1,%d0
134a: 322e fff0              movew %fp@(-16),%d1
134e: c3fc 016c              mulsw #364,%d1
1352: 142e fff9              moveb %fp@(-7),%d2
1356: 4882                   extw %d2
1358: c5fc 001c              mulsw #28,%d2
135c: d242                   addw %d2,%d1
135e: 41ed a5b6              lea %a5@(-23114),%a0
1362: 43ed a5c6              lea %a5@(-23098),%a1
1366: 23b0 1000 0000         movel %a0@(0,%d1:w),%a1@(0,%d0:w)
136c: 302e fff0              movew %fp@(-16),%d0
1370: c1fc 016c              mulsw #364,%d0
1374: 122e fff9              moveb %fp@(-7),%d1
1378: 4881                   extw %d1
137a: c3fc 001c              mulsw #28,%d1
137e: d041                   addw %d1,%d0
1380: 322e fff0              movew %fp@(-16),%d1
1384: c3fc 016c              mulsw #364,%d1
1388: 142e fff9              moveb %fp@(-7),%d2
138c: 4882                   extw %d2
138e: c5fc 001c              mulsw #28,%d2
1392: d242                   addw %d2,%d1
1394: 41ed a5be              lea %a5@(-23106),%a0
1398: 43ed a5ca              lea %a5@(-23094),%a1
139c: 23b0 1000 0000         movel %a0@(0,%d1:w),%a1@(0,%d0:w)
13a2: 302e fff0              movew %fp@(-16),%d0
13a6: c1fc 016c              mulsw #364,%d0
13aa: 122e fff9              moveb %fp@(-7),%d1
13ae: 4881                   extw %d1
13b0: c3fc 001c              mulsw #28,%d1
13b4: d041                   addw %d1,%d0
13b6: 322e fff0              movew %fp@(-16),%d1
13ba: c3fc 016c              mulsw #364,%d1
13be: 142e fff9              moveb %fp@(-7),%d2
13c2: 4882                   extw %d2
13c4: c5fc 001c              mulsw #28,%d2
13c8: d242                   addw %d2,%d1
13ca: 41ed a5be              lea %a5@(-23106),%a0
13ce: 2430 1000              movel %a0@(0,%d1:w),%d2
13d2: 0682 0000 1000         addil #4096,%d2
13d8: 43ed a5ce              lea %a5@(-23090),%a1
13dc: 2382 0000              movel %d2,%a1@(0,%d0:w)
13e0: 202e fff2              movel %fp@(-14),%d0
13e4: 0680 0000 0200         addil #512,%d0
13ea: 2d40 fff2              movel %d0,%fp@(-14)
13ee: 522e fff9              addqb #1,%fp@(-7)
13f2: 5307                   subqb #1,%d7
13f4: 6400 fdf4              bccw 0x11ea
13f8: 2e1f                   movel %sp@+,%d7
13fa: 526e fff0              addqw #1,%fp@(-16)
13fe: 51cf fdc8              dbf %d7,0x11c8
1402: 2e1f                   movel %sp@+,%d7
1404: 2f07                   movel %d7,%sp@-
1406: 7001                   moveq #1,%d0
1408: 7e06                   moveq #6,%d7
140a: 9e00                   subb %d0,%d7
140c: 6d00 021c              bltw 0x162a
1410: 1d40 fff6              moveb %d0,%fp@(-10)
1414: 102e fff6              moveb %fp@(-10),%d0
1418: 4880                   extw %d0
141a: c1fc 016c              mulsw #364,%d0
141e: 41ed c8b2              lea %a5@(-14158),%a0
1422: 2d70 0000 fff2         movel %a0@(0,%d0:w),%fp@(-14)
1428: 2f07                   movel %d7,%sp@-
142a: 7001                   moveq #1,%d0
142c: 7e0c                   moveq #12,%d7
142e: 9e00                   subb %d0,%d7
1430: 6d00 01ec              bltw 0x161e
1434: 1d40 fff9              moveb %d0,%fp@(-7)
1438: 102e fff9              moveb %fp@(-7),%d0
143c: 4880                   extw %d0
143e: 3f00                   movew %d0,%sp@-
1440: 486e ffce              pea %fp@(-50)
1444: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1448: 486e ffce              pea %fp@(-50)
144c: 3f3c 0001              movew #1,%sp@-
1450: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1454: 486e ffce              pea %fp@(-50)
1458: 3f3c 0002              movew #2,%sp@-
145c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1460: 486e ffce              pea %fp@(-50)
1464: 3f3c 0003              movew #3,%sp@-
1468: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
146c: 486e ffce              pea %fp@(-50)
1470: 3f3c 0004              movew #4,%sp@-
1474: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1478: 486e ffce              pea %fp@(-50)
147c: 3f3c 0006              movew #6,%sp@-
1480: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1484: 486e ffce              pea %fp@(-50)
1488: 3f3c 0008              movew #8,%sp@-
148c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1490: 486e ffce              pea %fp@(-50)
1494: 3f3c 0009              movew #9,%sp@-
1498: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
149c: 486e ffce              pea %fp@(-50)
14a0: 3f3c 000c              movew #12,%sp@-
14a4: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
14a8: 486e ffce              pea %fp@(-50)
14ac: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
14b0: 6700 0162              beqw 0x1614
14b4: 102e fff6              moveb %fp@(-10),%d0
14b8: 4880                   extw %d0
14ba: c1fc 016c              mulsw #364,%d0
14be: 122e fff9              moveb %fp@(-7),%d1
14c2: 4881                   extw %d1
14c4: c3fc 001c              mulsw #28,%d1
14c8: d041                   addw %d1,%d0
14ca: 43ed c896              lea %a5@(-14186),%a1
14ce: 23ae fff2 0000         movel %fp@(-14),%a1@(0,%d0:w)
14d4: 102e fff6              moveb %fp@(-10),%d0
14d8: 4880                   extw %d0
14da: c1fc 016c              mulsw #364,%d0
14de: 122e fff9              moveb %fp@(-7),%d1
14e2: 4881                   extw %d1
14e4: c3fc 001c              mulsw #28,%d1
14e8: d041                   addw %d1,%d0
14ea: 122e fff6              moveb %fp@(-10),%d1
14ee: 4881                   extw %d1
14f0: c3fc 016c              mulsw #364,%d1
14f4: 142e fff9              moveb %fp@(-7),%d2
14f8: 4882                   extw %d2
14fa: c5fc 001c              mulsw #28,%d2
14fe: d242                   addw %d2,%d1
1500: 41ed c896              lea %a5@(-14186),%a0
1504: 2430 1000              movel %a0@(0,%d1:w),%d2
1508: 0682 0000 1000         addil #4096,%d2
150e: 43ed c89a              lea %a5@(-14182),%a1
1512: 2382 0000              movel %d2,%a1@(0,%d0:w)
1516: 102e fff6              moveb %fp@(-10),%d0
151a: 4880                   extw %d0
151c: c1fc 016c              mulsw #364,%d0
1520: 122e fff9              moveb %fp@(-7),%d1
1524: 4881                   extw %d1
1526: c3fc 001c              mulsw #28,%d1
152a: d041                   addw %d1,%d0
152c: 122e fff6              moveb %fp@(-10),%d1
1530: 4881                   extw %d1
1532: c3fc 016c              mulsw #364,%d1
1536: 142e fff9              moveb %fp@(-7),%d2
153a: 4882                   extw %d2
153c: c5fc 001c              mulsw #28,%d2
1540: d242                   addw %d2,%d1
1542: 41ed c89a              lea %a5@(-14182),%a0
1546: 2430 1000              movel %a0@(0,%d1:w),%d2
154a: 0682 0000 1000         addil #4096,%d2
1550: 43ed c89e              lea %a5@(-14178),%a1
1554: 2382 0000              movel %d2,%a1@(0,%d0:w)
1558: 102e fff6              moveb %fp@(-10),%d0
155c: 4880                   extw %d0
155e: c1fc 016c              mulsw #364,%d0
1562: 122e fff9              moveb %fp@(-7),%d1
1566: 4881                   extw %d1
1568: c3fc 001c              mulsw #28,%d1
156c: d041                   addw %d1,%d0
156e: 122e fff6              moveb %fp@(-10),%d1
1572: 4881                   extw %d1
1574: c3fc 016c              mulsw #364,%d1
1578: 142e fff9              moveb %fp@(-7),%d2
157c: 4882                   extw %d2
157e: c5fc 001c              mulsw #28,%d2
1582: d242                   addw %d2,%d1
1584: 41ed c89a              lea %a5@(-14182),%a0
1588: 43ed c8a2              lea %a5@(-14174),%a1
158c: 23b0 1000 0000         movel %a0@(0,%d1:w),%a1@(0,%d0:w)
1592: 102e fff6              moveb %fp@(-10),%d0
1596: 4880                   extw %d0
1598: c1fc 016c              mulsw #364,%d0
159c: 122e fff9              moveb %fp@(-7),%d1
15a0: 4881                   extw %d1
15a2: c3fc 001c              mulsw #28,%d1
15a6: d041                   addw %d1,%d0
15a8: 122e fff6              moveb %fp@(-10),%d1
15ac: 4881                   extw %d1
15ae: c3fc 016c              mulsw #364,%d1
15b2: 142e fff9              moveb %fp@(-7),%d2
15b6: 4882                   extw %d2
15b8: c5fc 001c              mulsw #28,%d2
15bc: d242                   addw %d2,%d1
15be: 41ed c896              lea %a5@(-14186),%a0
15c2: 43ed c8a6              lea %a5@(-14170),%a1
15c6: 23b0 1000 0000         movel %a0@(0,%d1:w),%a1@(0,%d0:w)
15cc: 102e fff6              moveb %fp@(-10),%d0
15d0: 4880                   extw %d0
15d2: c1fc 016c              mulsw #364,%d0
15d6: 122e fff9              moveb %fp@(-7),%d1
15da: 4881                   extw %d1
15dc: c3fc 001c              mulsw #28,%d1
15e0: d041                   addw %d1,%d0
15e2: 122e fff6              moveb %fp@(-10),%d1
15e6: 4881                   extw %d1
15e8: c3fc 016c              mulsw #364,%d1
15ec: 142e fff9              moveb %fp@(-7),%d2
15f0: 4882                   extw %d2
15f2: c5fc 001c              mulsw #28,%d2
15f6: d242                   addw %d2,%d1
15f8: 41ed c89e              lea %a5@(-14178),%a0
15fc: 43ed c8aa              lea %a5@(-14166),%a1
1600: 23b0 1000 0000         movel %a0@(0,%d1:w),%a1@(0,%d0:w)
1606: 202e fff2              movel %fp@(-14),%d0
160a: 0680 0000 0200         addil #512,%d0
1610: 2d40 fff2              movel %d0,%fp@(-14)
1614: 522e fff9              addqb #1,%fp@(-7)
1618: 5307                   subqb #1,%d7
161a: 6400 fe1c              bccw 0x1438
161e: 2e1f                   movel %sp@+,%d7
1620: 522e fff6              addqb #1,%fp@(-10)
1624: 5307                   subqb #1,%d7
1626: 6400 fdec              bccw 0x1414
162a: 2e1f                   movel %sp@+,%d7
162c: 4cdf 0008              moveml %sp@+,%d3
1630: 4e5e                   unlk %fp
1632: 4e75                   rts
1634: 0000 0000              orib #0,%d0

; ===== entry JT[52] A5+450 =====
1638: 4e56 fffa              linkw %fp,#-6
163c: 558f                   subql #2,%sp
163e: 487a 0262              pea %pc@(0x18a2)
1642: a997                   TRAP _OpenResFile
1644: 3d5f fffa              movew %sp@+,%fp@(-6)
1648: 598f                   subql #4,%sp
164a: 2f3c 6d61 7073         movel #1835102323,%sp@-
1650: 487a 0260              pea %pc@(0x18b2)
1654: a9a1                   TRAP _GetNamedResource
1656: 2d5f fffc              movel %sp@+,%fp@(-4)
165a: 2f2e fffc              movel %fp@(-4),%sp@-
165e: 4ead 006a              jsr %a5@(106)   ; JT[9] -> CODE1:0b3c
1662: 206e fffc              moveal %fp@(-4),%a0
1666: 2f10                   movel %a0@,%sp@-
1668: 2f2d aade              movel %a5@(-21794),%sp@-
166c: 2f3c 0000 06c0         movel #1728,%sp@-
1672: 4ead 0072              jsr %a5@(114)   ; JT[10] -> CODE1:0b7a
1676: 2f2e fffc              movel %fp@(-4),%sp@-
167a: a9a3                   TRAP _ReleaseResource
167c: 598f                   subql #4,%sp
167e: 2f3c 6d61 7073         movel #1835102323,%sp@-
1684: 487a 0236              pea %pc@(0x18bc)
1688: a9a1                   TRAP _GetNamedResource
168a: 2d5f fffc              movel %sp@+,%fp@(-4)
168e: 2f2e fffc              movel %fp@(-4),%sp@-
1692: 4ead 006a              jsr %a5@(106)   ; JT[9] -> CODE1:0b3c
1696: 2f2e fffc              movel %fp@(-4),%sp@-
169a: 486d be26              pea %a5@(-16858)
169e: 3f3c 0016              movew #22,%sp@-
16a2: 4ead 01aa              jsr %a5@(426)   ; JT[49] -> CODE2:0140
16a6: 2f2e fffc              movel %fp@(-4),%sp@-
16aa: a9a3                   TRAP _ReleaseResource
16ac: 598f                   subql #4,%sp
16ae: 2f3c 6d61 7073         movel #1835102323,%sp@-
16b4: 487a 0212              pea %pc@(0x18c8)
16b8: a9a1                   TRAP _GetNamedResource
16ba: 2d5f fffc              movel %sp@+,%fp@(-4)
16be: 2f2e fffc              movel %fp@(-4),%sp@-
16c2: 4ead 006a              jsr %a5@(106)   ; JT[9] -> CODE1:0b3c
16c6: 2f2e fffc              movel %fp@(-4),%sp@-
16ca: 486d d462              pea %a5@(-11166)
16ce: 3f3c 0038              movew #56,%sp@-
16d2: 4ead 01aa              jsr %a5@(426)   ; JT[49] -> CODE2:0140
16d6: 2f2e fffc              movel %fp@(-4),%sp@-
16da: a9a3                   TRAP _ReleaseResource
16dc: 598f                   subql #4,%sp
16de: 2f3c 6d61 7073         movel #1835102323,%sp@-
16e4: 487a 01ee              pea %pc@(0x18d4)
16e8: a9a1                   TRAP _GetNamedResource
16ea: 2d5f fffc              movel %sp@+,%fp@(-4)
16ee: 2f2e fffc              movel %fp@(-4),%sp@-
16f2: 4ead 006a              jsr %a5@(106)   ; JT[9] -> CODE1:0b3c
16f6: 206e fffc              moveal %fp@(-4),%a0
16fa: 2f10                   movel %a0@,%sp@-
16fc: 2f2d d5fe              movel %a5@(-10754),%sp@-
1700: 2f3c 0000 1200         movel #4608,%sp@-
1706: 4ead 0072              jsr %a5@(114)   ; JT[10] -> CODE1:0b7a
170a: 2f2e fffc              movel %fp@(-4),%sp@-
170e: a9a3                   TRAP _ReleaseResource
1710: 598f                   subql #4,%sp
1712: 2f3c 6d61 7073         movel #1835102323,%sp@-
1718: 487a 01c6              pea %pc@(0x18e0)
171c: a9a1                   TRAP _GetNamedResource
171e: 2d5f fffc              movel %sp@+,%fp@(-4)
1722: 2f2e fffc              movel %fp@(-4),%sp@-
1726: 4ead 006a              jsr %a5@(106)   ; JT[9] -> CODE1:0b3c
172a: 206e fffc              moveal %fp@(-4),%a0
172e: 2f10                   movel %a0@,%sp@-
1730: 2f2d aafa              movel %a5@(-21766),%sp@-
1734: 2f3c 0000 0500         movel #1280,%sp@-
173a: 4ead 0072              jsr %a5@(114)   ; JT[10] -> CODE1:0b7a
173e: 2f2e fffc              movel %fp@(-4),%sp@-
1742: a9a3                   TRAP _ReleaseResource
1744: 598f                   subql #4,%sp
1746: 2f3c 6d61 7073         movel #1835102323,%sp@-
174c: 487a 019e              pea %pc@(0x18ec)
1750: a9a1                   TRAP _GetNamedResource
1752: 2d5f fffc              movel %sp@+,%fp@(-4)
1756: 2f2e fffc              movel %fp@(-4),%sp@-
175a: 4ead 006a              jsr %a5@(106)   ; JT[9] -> CODE1:0b3c
175e: 206e fffc              moveal %fp@(-4),%a0
1762: 2f10                   movel %a0@,%sp@-
1764: 2f2d aaf6              movel %a5@(-21770),%sp@-
1768: 2f3c 0000 0500         movel #1280,%sp@-
176e: 4ead 0072              jsr %a5@(114)   ; JT[10] -> CODE1:0b7a
1772: 2f2e fffc              movel %fp@(-4),%sp@-
1776: a9a3                   TRAP _ReleaseResource
1778: 598f                   subql #4,%sp
177a: 2f3c 6d61 7073         movel #1835102323,%sp@-
1780: 487a 0176              pea %pc@(0x18f8)
1784: a9a1                   TRAP _GetNamedResource
1786: 2d5f fffc              movel %sp@+,%fp@(-4)
178a: 2f2e fffc              movel %fp@(-4),%sp@-
178e: 4ead 006a              jsr %a5@(106)   ; JT[9] -> CODE1:0b3c
1792: 2f2e fffc              movel %fp@(-4),%sp@-
1796: 486d ca1e              pea %a5@(-13794)
179a: 3f3c 0018              movew #24,%sp@-
179e: 4ead 01aa              jsr %a5@(426)   ; JT[49] -> CODE2:0140
17a2: 2f2e fffc              movel %fp@(-4),%sp@-
17a6: a9a3                   TRAP _ReleaseResource
17a8: 598f                   subql #4,%sp
17aa: 2f3c 6d61 7073         movel #1835102323,%sp@-
17b0: 487a 0154              pea %pc@(0x1906)
17b4: a9a1                   TRAP _GetNamedResource
17b6: 2d5f fffc              movel %sp@+,%fp@(-4)
17ba: 2f2e fffc              movel %fp@(-4),%sp@-
17be: 4ead 006a              jsr %a5@(106)   ; JT[9] -> CODE1:0b3c
17c2: 2f2e fffc              movel %fp@(-4),%sp@-
17c6: 486d cb8a              pea %a5@(-13430)
17ca: 3f3c 0018              movew #24,%sp@-
17ce: 4ead 01aa              jsr %a5@(426)   ; JT[49] -> CODE2:0140
17d2: 2f2e fffc              movel %fp@(-4),%sp@-
17d6: a9a3                   TRAP _ReleaseResource
17d8: 598f                   subql #4,%sp
17da: 2f3c 6d61 7073         movel #1835102323,%sp@-
17e0: 487a 0132              pea %pc@(0x1914)
17e4: a9a1                   TRAP _GetNamedResource
17e6: 2d5f fffc              movel %sp@+,%fp@(-4)
17ea: 2f2e fffc              movel %fp@(-4),%sp@-
17ee: 4ead 006a              jsr %a5@(106)   ; JT[9] -> CODE1:0b3c
17f2: 2f2e fffc              movel %fp@(-4),%sp@-
17f6: 486d d13a              pea %a5@(-11974)
17fa: 3f3c 0018              movew #24,%sp@-
17fe: 4ead 01aa              jsr %a5@(426)   ; JT[49] -> CODE2:0140
1802: 2f2e fffc              movel %fp@(-4),%sp@-
1806: a9a3                   TRAP _ReleaseResource
1808: 598f                   subql #4,%sp
180a: 2f3c 6d61 7073         movel #1835102323,%sp@-
1810: 487a 0110              pea %pc@(0x1922)
1814: a9a1                   TRAP _GetNamedResource
1816: 2d5f fffc              movel %sp@+,%fp@(-4)
181a: 2f2e fffc              movel %fp@(-4),%sp@-
181e: 4ead 006a              jsr %a5@(106)   ; JT[9] -> CODE1:0b3c
1822: 2f2e fffc              movel %fp@(-4),%sp@-
1826: 486d cfce              pea %a5@(-12338)
182a: 3f3c 0018              movew #24,%sp@-
182e: 4ead 01aa              jsr %a5@(426)   ; JT[49] -> CODE2:0140
1832: 2f2e fffc              movel %fp@(-4),%sp@-
1836: a9a3                   TRAP _ReleaseResource
1838: 598f                   subql #4,%sp
183a: 2f3c 6d61 7073         movel #1835102323,%sp@-
1840: 487a 00ee              pea %pc@(0x1930)
1844: a9a1                   TRAP _GetNamedResource
1846: 2d5f fffc              movel %sp@+,%fp@(-4)
184a: 2f2e fffc              movel %fp@(-4),%sp@-
184e: 4ead 006a              jsr %a5@(106)   ; JT[9] -> CODE1:0b3c
1852: 2f2e fffc              movel %fp@(-4),%sp@-
1856: 486d ce62              pea %a5@(-12702)
185a: 3f3c 0018              movew #24,%sp@-
185e: 4ead 01aa              jsr %a5@(426)   ; JT[49] -> CODE2:0140
1862: 2f2e fffc              movel %fp@(-4),%sp@-
1866: a9a3                   TRAP _ReleaseResource
1868: 598f                   subql #4,%sp
186a: 2f3c 6d61 7073         movel #1835102323,%sp@-
1870: 487a 00cc              pea %pc@(0x193e)
1874: a9a1                   TRAP _GetNamedResource
1876: 2d5f fffc              movel %sp@+,%fp@(-4)
187a: 2f2e fffc              movel %fp@(-4),%sp@-
187e: 4ead 006a              jsr %a5@(106)   ; JT[9] -> CODE1:0b3c
1882: 2f2e fffc              movel %fp@(-4),%sp@-
1886: 486d ccf6              pea %a5@(-13066)
188a: 3f3c 0018              movew #24,%sp@-
188e: 4ead 01aa              jsr %a5@(426)   ; JT[49] -> CODE2:0140
1892: 2f2e fffc              movel %fp@(-4),%sp@-
1896: a9a3                   TRAP _ReleaseResource
1898: 3f2e fffa              movew %fp@(-6),%sp@-
189c: a99a                   TRAP _CloseResFile
189e: 4e5e                   unlk %fp
18a0: 4e75                   rts
18a2: 0f4d 3247              movepl %a5@(12871),%d7
18a6: 6175                   bsrs 0x191d
18a8: 6e74                   bgts 0x191e
18aa: 6c65                   bges 0x1911
18ac: 742e                   moveq #46,%d2
18ae: 6d61                   blts 0x1911
18b0: 7073                   moveq #115,%d0
18b2: 0945                   bchg %d4,%d5
18b4: 7874                   moveq #116,%d4
18b6: 7261                   moveq #97,%d1
18b8: 4d61                   .short 0x4d61
18ba: 7073                   moveq #115,%d0
18bc: 0a4f                   .short 0x0a4f
18be: 626a                   bhis 0x192a
18c0: 5069 634d              addqw #8,%a1@(25421)
18c4: 6170                   bsrs 0x1936
18c6: 7300                   .short 0x7300
18c8: 0b53                   bchg %d5,%a3@
18ca: 686f                   bvcs 0x193b
18cc: 7450                   moveq #80,%d2
18ce: 6963                   bvss 0x1933
18d0: 4d61                   .short 0x4d61
18d2: 7073                   moveq #115,%d0
18d4: 0b50                   bchg %d5,%a0@
18d6: 6f69                   bles 0x1941
18d8: 6e74                   bgts 0x194e
18da: 6572                   bcss 0x194e
18dc: 4d61                   .short 0x4d61
18de: 7073                   moveq #115,%d0
18e0: 0a53 796d              eoriw #31085,%a3@
18e4: 626f                   bhis 0x1955
18e6: 6c4d                   bges 0x1935
18e8: 6170                   bsrs 0x195a
18ea: 7300                   .short 0x7300
18ec: 0a4e                   .short 0x0a4e
18ee: 756d                   .short 0x756d
18f0: 6265                   bhis 0x1957
18f2: 724d                   moveq #77,%d1
18f4: 6170                   bsrs 0x1966
18f6: 7300                   .short 0x7300
18f8: 0c47 686f              cmpiw #26735,%d7
18fc: 7374                   .short 0x7374
18fe: 5069 634d              addqw #8,%a1@(25421)
1902: 6170                   bsrs 0x1974
1904: 7300                   .short 0x7300
1906: 0c47 7275              cmpiw #29301,%d7
190a: 6e74                   bgts 0x1980
190c: 5069 634d              addqw #8,%a1@(25421)
1910: 6170                   bsrs 0x1982
1912: 7300                   .short 0x7300
1914: 0c44 6561              cmpiw #25953,%d4
1918: 7468                   moveq #104,%d2
191a: 5069 634d              addqw #8,%a1@(25421)
191e: 6170                   bsrs 0x1990
1920: 7300                   .short 0x7300
1922: 0c44 656d              cmpiw #25965,%d4
1926: 6f6e                   bles 0x1996
1928: 5069 634d              addqw #8,%a1@(25421)
192c: 6170                   bsrs 0x199e
192e: 7300                   .short 0x7300
1930: 0c4c                   .short 0x0c4c
1932: 6f62                   bles 0x1996
1934: 6272                   bhis 0x19a8
1936: 5069 634d              addqw #8,%a1@(25421)
193a: 6170                   bsrs 0x19ac
193c: 7300                   .short 0x7300
193e: 0c53 6f72              cmpiw #28530,%a3@
1942: 6372                   blss 0x19b6
1944: 5069 634d              addqw #8,%a1@(25421)
1948: 6170                   bsrs 0x19ba
194a: 7300                   .short 0x7300
194c: 0000 0000              orib #0,%d0

; ===== entry JT[53] A5+458 =====
1950: 4e56 fdf8              linkw %fp,#-520
1954: 2f07                   movel %d7,%sp@-
1956: 7000                   moveq #0,%d0
1958: 7e1e                   moveq #30,%d7
195a: 9e40                   subw %d0,%d7
195c: 6d00 001c              bltw 0x197a
1960: 3d40 fff8              movew %d0,%fp@(-8)
1964: 302e fff8              movew %fp@(-8),%d0
1968: e548                   lslw #2,%d0
196a: 41ed a380              lea %a5@(-23680),%a0
196e: 42b0 0000              clrl %a0@(0,%d0:w)
1972: 526e fff8              addqw #1,%fp@(-8)
1976: 51cf ffec              dbf %d7,0x1964
197a: 2e1f                   movel %sp@+,%d7
197c: 558f                   subql #2,%sp
197e: 487a 01d0              pea %pc@(0x1b50)
1982: a997                   TRAP _OpenResFile
1984: 3d5f fffa              movew %sp@+,%fp@(-6)
1988: 3f3c 0001              movew #1,%sp@-
198c: 3f3c 0064              movew #100,%sp@-
1990: 487a 01cc              pea %pc@(0x1b5e)
1994: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
1998: 3f3c 0014              movew #20,%sp@-
199c: 4267                   clrw %sp@-
199e: 487a 01c4              pea %pc@(0x1b64)
19a2: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
19a6: 3f3c 0017              movew #23,%sp@-
19aa: 4267                   clrw %sp@-
19ac: 487a 01bc              pea %pc@(0x1b6a)
19b0: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
19b4: 3f3c 0006              movew #6,%sp@-
19b8: 3f3c 003c              movew #60,%sp@-
19bc: 487a 01b2              pea %pc@(0x1b70)
19c0: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
19c4: 3f3c 0007              movew #7,%sp@-
19c8: 3f3c 0032              movew #50,%sp@-
19cc: 487a 01a8              pea %pc@(0x1b76)
19d0: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
19d4: 3f3c 0008              movew #8,%sp@-
19d8: 3f3c 0014              movew #20,%sp@-
19dc: 487a 019c              pea %pc@(0x1b7a)
19e0: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
19e4: 3f3c 0009              movew #9,%sp@-
19e8: 3f3c 0032              movew #50,%sp@-
19ec: 487a 0192              pea %pc@(0x1b80)
19f0: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
19f4: 3f3c 0002              movew #2,%sp@-
19f8: 3f3c 0046              movew #70,%sp@-
19fc: 487a 0188              pea %pc@(0x1b86)
1a00: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
1a04: 3f3c 0003              movew #3,%sp@-
1a08: 3f3c 0028              movew #40,%sp@-
1a0c: 487a 017e              pea %pc@(0x1b8c)
1a10: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
1a14: 3f3c 0004              movew #4,%sp@-
1a18: 3f3c 0028              movew #40,%sp@-
1a1c: 487a 0172              pea %pc@(0x1b90)
1a20: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
1a24: 3f3c 000a              movew #10,%sp@-
1a28: 3f3c 0028              movew #40,%sp@-
1a2c: 487a 0168              pea %pc@(0x1b96)
1a30: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
1a34: 3f3c 000b              movew #11,%sp@-
1a38: 3f3c 003c              movew #60,%sp@-
1a3c: 487a 0160              pea %pc@(0x1b9e)
1a40: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
1a44: 3f3c 000c              movew #12,%sp@-
1a48: 3f3c 0064              movew #100,%sp@-
1a4c: 487a 0156              pea %pc@(0x1ba4)
1a50: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
1a54: 3f3c 000d              movew #13,%sp@-
1a58: 3f3c 003c              movew #60,%sp@-
1a5c: 487a 014e              pea %pc@(0x1bac)
1a60: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
1a64: 3f3c 000e              movew #14,%sp@-
1a68: 3f3c 001e              movew #30,%sp@-
1a6c: 487a 014a              pea %pc@(0x1bb8)
1a70: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
1a74: 3f3c 000f              movew #15,%sp@-
1a78: 3f3c 001e              movew #30,%sp@-
1a7c: 487a 0144              pea %pc@(0x1bc2)
1a80: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
1a84: 3f3c 0018              movew #24,%sp@-
1a88: 3f3c 0096              movew #150,%sp@-
1a8c: 487a 013e              pea %pc@(0x1bcc)
1a90: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
1a94: 3f3c 0019              movew #25,%sp@-
1a98: 3f3c 0096              movew #150,%sp@-
1a9c: 487a 0136              pea %pc@(0x1bd4)
1aa0: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
1aa4: 3f3c 001a              movew #26,%sp@-
1aa8: 3f3c 0096              movew #150,%sp@-
1aac: 487a 0138              pea %pc@(0x1be6)
1ab0: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
1ab4: 3f3c 001b              movew #27,%sp@-
1ab8: 3f3c 0096              movew #150,%sp@-
1abc: 487a 0138              pea %pc@(0x1bf6)
1ac0: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
1ac4: 3f3c 001c              movew #28,%sp@-
1ac8: 3f3c 0096              movew #150,%sp@-
1acc: 487a 0148              pea %pc@(0x1c16)
1ad0: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:0010
1ad4: 598f                   subql #4,%sp
1ad6: 2f3c 0000 02ea         movel #746,%sp@-
1adc: 4ead 004a              jsr %a5@(74)   ; JT[5] -> CODE1:0a96
1ae0: 2b5f a380              movel %sp@+,%a5@(-23680)
1ae4: 42ad a304              clrl %a5@(-23804)
1ae8: 598f                   subql #4,%sp
1aea: 2f2d a380              movel %a5@(-23680),%sp@-
1aee: 4ead 005a              jsr %a5@(90)   ; JT[7] -> CODE1:0aac
1af2: 2b5f a288              movel %sp@+,%a5@(-23928)
1af6: 2f07                   movel %d7,%sp@-
1af8: 7000                   moveq #0,%d0
1afa: 3e3c 02e9              movew #745,%d7
1afe: 9e40                   subw %d0,%d7
1b00: 6d00 001c              bltw 0x1b1e
1b04: 3d40 fff8              movew %d0,%fp@(-8)
1b08: 302e fff8              movew %fp@(-8),%d0
1b0c: 226d a380              moveal %a5@(-23680),%a1
1b10: 13bc 0080 0000         moveb #-128,%a1@(0,%d0:w)
1b16: 526e fff8              addqw #1,%fp@(-8)
1b1a: 51cf ffec              dbf %d7,0x1b08
1b1e: 2e1f                   movel %sp@+,%d7
1b20: 2f2d a380              movel %a5@(-23680),%sp@-
1b24: 487a 00fe              pea %pc@(0x1c24)
1b28: 486e fdf8              pea %fp@(-520)
1b2c: 4ead 010a              jsr %a5@(266)   ; JT[29] -> CODE1:00ee
1b30: 487a 00f8              pea %pc@(0x1c2a)
1b34: 486e fdf8              pea %fp@(-520)
1b38: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1b3c: 486e fdf8              pea %fp@(-520)
1b40: a866                   TRAP _StuffHex
1b42: 42ad a280              clrl %a5@(-23936)
1b46: 3f2e fffa              movew %fp@(-6),%sp@-
1b4a: a99a                   TRAP _CloseResFile
1b4c: 4e5e                   unlk %fp
1b4e: 4e75                   rts
1b50: 0d47                   bchg %d6,%d7
1b52: 6175                   bsrs 0x1bc9
1b54: 6e74                   bgts 0x1bca
1b56: 6c65                   bges 0x1bbd
1b58: 742e                   moveq #46,%d2
1b5a: 736e                   .short 0x736e
1b5c: 6473                   bccs 0x1bd1
1b5e: 0445 7869              subiw #30825,%d5
1b62: 7400                   moveq #0,%d2
1b64: 054d 6167              movepl %a5@(24935),%d2
1b68: 6963                   bvss 0x1bcd
1b6a: 054d 6167              movepl %a5@(24935),%d2
1b6e: 6963                   bvss 0x1bd3
1b70: 0444 6f6f              subiw #28527,%d4
1b74: 7200                   moveq #0,%d1
1b76: 034b 6579              movepl %a3@(25977),%d1
1b7a: 0543                   bchg %d2,%d3
1b7c: 6865                   bvcs 0x1be3
1b7e: 7374                   .short 0x7374
1b80: 0446 6f6f              subiw #28527,%d6
1b84: 6400 054d              bccw 0x20d3
1b88: 6167                   bsrs 0x1bf1
1b8a: 6963                   bvss 0x1bef
1b8c: 0348 6974              movepl %a0@(26996),%d1
1b90: 0547                   bchg %d2,%d7
1b92: 686f                   bvcs 0x1c03
1b94: 7374                   .short 0x7374
1b96: 064c                   .short 0x064c
1b98: 6f62                   bles 0x1bfc
1b9a: 6265                   bhis 0x1c01
1b9c: 7200                   moveq #0,%d1
1b9e: 0544                   bchg %d2,%d4
1ba0: 6561                   bcss 0x1c03
1ba2: 7468                   moveq #104,%d2
1ba4: 0653 6372              addiw #25458,%a3@
1ba8: 6561                   bcss 0x1c0b
1baa: 6d00 0b54              bltw 0x2700
1bae: 7261                   moveq #97,%d1
1bb0: 6e73                   bgts 0x1c25
1bb2: 706f                   moveq #111,%d0
1bb4: 7274                   moveq #116,%d1
1bb6: 6572                   bcss 0x1c2a
1bb8: 0943                   bchg %d4,%d3
1bba: 6f75                   bles 0x1c31
1bbc: 6e74                   bgts 0x1c32
1bbe: 446f 776e              negw %sp@(30574)
1bc2: 0948 6561              movepl %a0@(25953),%d4
1bc6: 7274                   moveq #116,%d1
1bc8: 4265                   clrw %a5@-
1bca: 6174                   bsrs 0x1c40
1bcc: 0757                   bchg %d3,%sp@
1bce: 656c                   bcss 0x1c3c
1bd0: 636f                   blss 0x1c41
1bd2: 6d65                   blts 0x1c39
1bd4: 104e                   .short 0x104e
1bd6: 6565                   bcss 0x1c3d
1bd8: 6473                   bccs 0x1c4d
1bda: 2046                   moveal %d6,%a0
1bdc: 6f6f                   bles 0x1c4d
1bde: 6420                   bccs 0x1c00
1be0: 4261                   clrw %a1@-
1be2: 646c                   bccs 0x1c50
1be4: 7900                   .short 0x7900
1be6: 0f49 7320              movepl %a1@(29472),%d7
1bea: 4162                   .short 0x4162
1bec: 6f75                   bles 0x1c63
1bee: 7420                   moveq #32,%d2
1bf0: 546f 2044              addqw #2,%sp@(8260)
1bf4: 6965                   bvss 0x1c5b
1bf6: 1e59                   .short 0x1e59
1bf8: 6f75                   bles 0x1c6f
1bfa: 7220                   moveq #32,%d1
1bfc: 4c69                   .short 0x4c69
1bfe: 6665                   bnes 0x1c65
1c00: 2046                   moveal %d6,%a0
1c02: 6f72                   bles 0x1c76
1c04: 6365                   blss 0x1c6b
1c06: 2049                   moveal %a1,%a0
1c08: 7320                   .short 0x7320
1c0a: 5275 6e6e              addqw #1,%a5@(6e,%d6:l:8)
1c0e: 696e                   bvss 0x1c7e
1c10: 6720                   beqs 0x1c32
1c12: 4f75                   .short 0x4f75
1c14: 7400                   moveq #0,%d2
1c16: 0d53                   bchg %d6,%a3@
1c18: 686f                   bvcs 0x1c89
1c1a: 7420                   moveq #32,%d2
1c1c: 7468                   moveq #104,%d2
1c1e: 6520                   bcss 0x1c40
1c20: 466f 6f64              notw %sp@(28516)
1c24: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
1c2a: 0830 3030 3035         btst #48,%a0@(35,%d3:w)
1c30: 3530 3000              movew %a0@(0,%d3:w),%a2@-
1c34: 0000 0000              orib #0,%d0

; ===== entry JT[54] A5+466 =====
1c38: 4e56 fef8              linkw %fp,#-264
1c3c: 598f                   subql #4,%sp
1c3e: 2f3c 0000 0100         movel #256,%sp@-
1c44: 4ead 004a              jsr %a5@(74)   ; JT[5] -> CODE1:0a96
1c48: 2d5f fffc              movel %sp@+,%fp@(-4)
1c4c: 2d6e fffc 000c         movel %fp@(-4),%fp@(12)
1c52: 2f2e fffc              movel %fp@(-4),%sp@-
1c56: 487a 030a              pea %pc@(0x1f62)
1c5a: 486e fef8              pea %fp@(-264)
1c5e: 4ead 010a              jsr %a5@(266)   ; JT[29] -> CODE1:00ee
1c62: 487a 0304              pea %pc@(0x1f68)
1c66: 486e fef8              pea %fp@(-264)
1c6a: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1c6e: 487a 02fe              pea %pc@(0x1f6e)
1c72: 486e fef8              pea %fp@(-264)
1c76: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1c7a: 487a 02f8              pea %pc@(0x1f74)
1c7e: 486e fef8              pea %fp@(-264)
1c82: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1c86: 487a 02f2              pea %pc@(0x1f7a)
1c8a: 486e fef8              pea %fp@(-264)
1c8e: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1c92: 487a 02ec              pea %pc@(0x1f80)
1c96: 486e fef8              pea %fp@(-264)
1c9a: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1c9e: 487a 02e6              pea %pc@(0x1f86)
1ca2: 486e fef8              pea %fp@(-264)
1ca6: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1caa: 487a 02e0              pea %pc@(0x1f8c)
1cae: 486e fef8              pea %fp@(-264)
1cb2: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1cb6: 487a 02da              pea %pc@(0x1f92)
1cba: 486e fef8              pea %fp@(-264)
1cbe: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1cc2: 487a 02d4              pea %pc@(0x1f98)
1cc6: 486e fef8              pea %fp@(-264)
1cca: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1cce: 487a 02ce              pea %pc@(0x1f9e)
1cd2: 486e fef8              pea %fp@(-264)
1cd6: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1cda: 487a 02c8              pea %pc@(0x1fa4)
1cde: 486e fef8              pea %fp@(-264)
1ce2: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1ce6: 487a 02c2              pea %pc@(0x1faa)
1cea: 486e fef8              pea %fp@(-264)
1cee: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1cf2: 487a 02bc              pea %pc@(0x1fb0)
1cf6: 486e fef8              pea %fp@(-264)
1cfa: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1cfe: 487a 02b6              pea %pc@(0x1fb6)
1d02: 486e fef8              pea %fp@(-264)
1d06: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1d0a: 487a 02b0              pea %pc@(0x1fbc)
1d0e: 486e fef8              pea %fp@(-264)
1d12: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1d16: 487a 02aa              pea %pc@(0x1fc2)
1d1a: 486e fef8              pea %fp@(-264)
1d1e: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1d22: 487a 02a4              pea %pc@(0x1fc8)
1d26: 486e fef8              pea %fp@(-264)
1d2a: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1d2e: 487a 029e              pea %pc@(0x1fce)
1d32: 486e fef8              pea %fp@(-264)
1d36: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1d3a: 487a 0298              pea %pc@(0x1fd4)
1d3e: 486e fef8              pea %fp@(-264)
1d42: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1d46: 487a 0292              pea %pc@(0x1fda)
1d4a: 486e fef8              pea %fp@(-264)
1d4e: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1d52: 487a 028c              pea %pc@(0x1fe0)
1d56: 486e fef8              pea %fp@(-264)
1d5a: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1d5e: 487a 0286              pea %pc@(0x1fe6)
1d62: 486e fef8              pea %fp@(-264)
1d66: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1d6a: 487a 0280              pea %pc@(0x1fec)
1d6e: 486e fef8              pea %fp@(-264)
1d72: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1d76: 487a 027a              pea %pc@(0x1ff2)
1d7a: 486e fef8              pea %fp@(-264)
1d7e: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1d82: 487a 0274              pea %pc@(0x1ff8)
1d86: 486e fef8              pea %fp@(-264)
1d8a: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1d8e: 487a 026e              pea %pc@(0x1ffe)
1d92: 486e fef8              pea %fp@(-264)
1d96: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1d9a: 487a 0268              pea %pc@(0x2004)
1d9e: 486e fef8              pea %fp@(-264)
1da2: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1da6: 487a 0262              pea %pc@(0x200a)
1daa: 486e fef8              pea %fp@(-264)
1dae: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1db2: 487a 025c              pea %pc@(0x2010)
1db6: 486e fef8              pea %fp@(-264)
1dba: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1dbe: 487a 0256              pea %pc@(0x2016)
1dc2: 486e fef8              pea %fp@(-264)
1dc6: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1dca: 486e fef8              pea %fp@(-264)
1dce: a866                   TRAP _StuffHex
1dd0: 202e fffc              movel %fp@(-4),%d0
1dd4: 0680 0000 003e         addil #62,%d0
1dda: 2f00                   movel %d0,%sp@-
1ddc: 487a 023e              pea %pc@(0x201c)
1de0: 486e fef8              pea %fp@(-264)
1de4: 4ead 010a              jsr %a5@(266)   ; JT[29] -> CODE1:00ee
1de8: 487a 0238              pea %pc@(0x2022)
1dec: 486e fef8              pea %fp@(-264)
1df0: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1df4: 487a 0232              pea %pc@(0x2028)
1df8: 486e fef8              pea %fp@(-264)
1dfc: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1e00: 487a 022c              pea %pc@(0x202e)
1e04: 486e fef8              pea %fp@(-264)
1e08: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1e0c: 487a 0226              pea %pc@(0x2034)
1e10: 486e fef8              pea %fp@(-264)
1e14: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1e18: 487a 0220              pea %pc@(0x203a)
1e1c: 486e fef8              pea %fp@(-264)
1e20: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1e24: 487a 021a              pea %pc@(0x2040)
1e28: 486e fef8              pea %fp@(-264)
1e2c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1e30: 487a 0214              pea %pc@(0x2046)
1e34: 486e fef8              pea %fp@(-264)
1e38: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1e3c: 487a 020e              pea %pc@(0x204c)
1e40: 486e fef8              pea %fp@(-264)
1e44: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1e48: 487a 0208              pea %pc@(0x2052)
1e4c: 486e fef8              pea %fp@(-264)
1e50: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1e54: 487a 0202              pea %pc@(0x2058)
1e58: 486e fef8              pea %fp@(-264)
1e5c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1e60: 487a 01fc              pea %pc@(0x205e)
1e64: 486e fef8              pea %fp@(-264)
1e68: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1e6c: 487a 01f6              pea %pc@(0x2064)
1e70: 486e fef8              pea %fp@(-264)
1e74: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1e78: 487a 01f0              pea %pc@(0x206a)
1e7c: 486e fef8              pea %fp@(-264)
1e80: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1e84: 487a 01ea              pea %pc@(0x2070)
1e88: 486e fef8              pea %fp@(-264)
1e8c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1e90: 487a 01e4              pea %pc@(0x2076)
1e94: 486e fef8              pea %fp@(-264)
1e98: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1e9c: 487a 01de              pea %pc@(0x207c)
1ea0: 486e fef8              pea %fp@(-264)
1ea4: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1ea8: 487a 01d8              pea %pc@(0x2082)
1eac: 486e fef8              pea %fp@(-264)
1eb0: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1eb4: 487a 01d2              pea %pc@(0x2088)
1eb8: 486e fef8              pea %fp@(-264)
1ebc: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1ec0: 487a 01cc              pea %pc@(0x208e)
1ec4: 486e fef8              pea %fp@(-264)
1ec8: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1ecc: 487a 01c6              pea %pc@(0x2094)
1ed0: 486e fef8              pea %fp@(-264)
1ed4: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1ed8: 487a 01c0              pea %pc@(0x209a)
1edc: 486e fef8              pea %fp@(-264)
1ee0: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1ee4: 487a 01ba              pea %pc@(0x20a0)
1ee8: 486e fef8              pea %fp@(-264)
1eec: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1ef0: 487a 01b4              pea %pc@(0x20a6)
1ef4: 486e fef8              pea %fp@(-264)
1ef8: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1efc: 487a 01ae              pea %pc@(0x20ac)
1f00: 486e fef8              pea %fp@(-264)
1f04: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1f08: 487a 01a8              pea %pc@(0x20b2)
1f0c: 486e fef8              pea %fp@(-264)
1f10: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1f14: 487a 01a2              pea %pc@(0x20b8)
1f18: 486e fef8              pea %fp@(-264)
1f1c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1f20: 487a 019c              pea %pc@(0x20be)
1f24: 486e fef8              pea %fp@(-264)
1f28: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1f2c: 487a 0196              pea %pc@(0x20c4)
1f30: 486e fef8              pea %fp@(-264)
1f34: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1f38: 487a 0190              pea %pc@(0x20ca)
1f3c: 486e fef8              pea %fp@(-264)
1f40: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1f44: 486e fef8              pea %fp@(-264)
1f48: a866                   TRAP _StuffHex
1f4a: 202e fffc              movel %fp@(-4),%d0
1f4e: 5480                   addql #2,%d0
1f50: 2d40 fff8              movel %d0,%fp@(-8)
1f54: 226e fff8              moveal %fp@(-8),%a1
1f58: 22ae 0008              movel %fp@(8),%a1@
1f5c: 4e5e                   unlk %fp
1f5e: 2e9f                   movel %sp@+,%sp@
1f60: 4e75                   rts
1f62: 0432 3037 4300         subib #55,%a2@(0,%d4:w:2)
1f68: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
1f6e: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
1f74: 0432 3235 3000         subib #53,%a2@(0,%d3:w)
1f7a: 0433 3337 4300         subib #55,%a3@(0,%d4:w:2)
1f80: 0430 3030 3200         subib #48,%a0@(0,%d3:w:2)
1f86: 0430 3030 4100         subib #48,%a0@(0,%d4:w)
1f8c: 0432 3636 3800         subib #54,%a2@(0,%d3:l)
1f92: 0430 3030 3400         subib #48,%a0@(0,%d3:w:4)
1f98: 0432 3432 4200         subib #50,%a2@(0,%d4:w:2)
1f9e: 0430 3032 3400         subib #50,%a0@(0,%d3:w:4)
1fa4: 0444 3442              subiw #13378,%d4
1fa8: 4300                   .short 0x4300
1faa: 0446 4646              subiw #17990,%d6
1fae: 4600                   notb %d0
1fb0: 0446 4538              subiw #17720,%d6
1fb4: 4500                   .short 0x4500
1fb6: 0442 3441              subiw #13377,%d2
1fba: 4200                   clrb %d0
1fbc: 0430 3032 3800         subib #50,%a0@(0,%d3:l)
1fc2: 0436 4631 4300         subib #49,%fp@(0,%d4:w:2)
1fc8: 0432 3236 3800         subib #54,%a2@(0,%d3:l)
1fce: 0430 3031 3800         subib #49,%a0@(0,%d3:l)
1fd4: 0432 3031 3100         subib #49,%a2@(0,%d3:w)
1fda: 0436 3734 3600         subib #52,%fp@(0,%d3:w:8)
1fe0: 0445 3538              subiw #13624,%d5
1fe4: 3000                   movew %d0,%d0
1fe6: 0432 3436 3800         subib #54,%a2@(0,%d3:l)
1fec: 0430 3030 3800         subib #48,%a0@(0,%d3:l)
1ff2: 0432 3236 3800         subib #54,%a2@(0,%d3:l)
1ff8: 0430 3031 3000         subib #49,%a0@(0,%d3:w)
1ffe: 0444 3343              subiw #13123,%d4
2002: 3000                   movew %d0,%d0
2004: 0432 3231 3100         subib #49,%a2@(0,%d3:w)
200a: 0442 3439              subiw #13369,%d2
200e: 3100                   movew %d0,%a0@-
2010: 0436 4331 3800         subib #49,%fp@(0,%d3:l)
2016: 0436 3033 3000         subib #51,%fp@(0,%d3:w)
201c: 0432 3236 3800         subib #54,%a2@(0,%d3:l)
2022: 0430 3031 3800         subib #49,%a0@(0,%d3:l)
2028: 0432 3031 3100         subib #49,%a2@(0,%d3:w)
202e: 0445 3538              subiw #13624,%d5
2032: 3000                   movew %d0,%d0
2034: 0432 3436 3800         subib #54,%a2@(0,%d3:l)
203a: 0430 3030 3800         subib #48,%a0@(0,%d3:l)
2040: 0442 3439              subiw #13369,%d2
2044: 3100                   movew %d0,%a0@-
2046: 0432 3236 3800         subib #54,%a2@(0,%d3:l)
204c: 0430 3031 3000         subib #49,%a0@(0,%d3:w)
2052: 0444 3343              subiw #13123,%d4
2056: 3000                   movew %d0,%d0
2058: 0432 3231 3100         subib #49,%a2@(0,%d3:w)
205e: 0432 3438 3100         subib #56,%a2@(0,%d3:w)
2064: 0432 3236 3800         subib #54,%a2@(0,%d3:l)
206a: 0430 3031 3400         subib #49,%a0@(0,%d3:w:4)
2070: 0444 3343              subiw #13123,%d4
2074: 3000                   movew %d0,%d0
2076: 0432 3735 3100         subib #53,%a2@(0,%d3:w)
207c: 0430 3032 3400         subib #50,%a0@(0,%d3:w:4)
2082: 0432 3236 3800         subib #54,%a2@(0,%d3:l)
2088: 0430 3030 4300         subib #48,%a0@(0,%d4:w:2)
208e: 0444 3343              subiw #13123,%d4
2092: 3000                   movew %d0,%d0
2094: 0432 3735 3100         subib #53,%a2@(0,%d3:w)
209a: 0430 3032 3000         subib #50,%a0@(0,%d3:w)
20a0: 0434 3241 4200         subib #65,%a4@(0,%d4:w:2)
20a6: 0430 3032 3800         subib #50,%a0@(0,%d3:l)
20ac: 0432 3236 3800         subib #54,%a2@(0,%d3:l)
20b2: 0430 3031 3800         subib #49,%a0@(0,%d3:l)
20b8: 0432 3242 4300         subib #66,%a2@(0,%d4:w:2)
20be: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
20c4: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
20ca: 0434 4537 3500         subib #55,%a4@(0,%d3:w:4)

; ===== entry JT[55] A5+474 =====
20d0: 4e56 fff6              linkw %fp,#-10
20d4: 48e7 0020              moveml %a2,%sp@-
20d8: 598f                   subql #4,%sp
20da: 2f3c 0000 001c         movel #28,%sp@-
20e0: 4ead 004a              jsr %a5@(74)   ; JT[5] -> CODE1:0a96
20e4: 2d5f fffa              movel %sp@+,%fp@(-6)
20e8: 2d6e fffa fff6         movel %fp@(-6),%fp@(-10)
20ee: 486d a220              pea %a5@(-24032)
20f2: 226e fff6              moveal %fp@(-10),%a1
20f6: 229f                   movel %sp@+,%a1@
20f8: 202e fffa              movel %fp@(-6),%d0
20fc: 5880                   addql #4,%d0
20fe: 2d40 fff6              movel %d0,%fp@(-10)
2102: 486d a22e              pea %a5@(-24018)
2106: 226e fff6              moveal %fp@(-10),%a1
210a: 229f                   movel %sp@+,%a1@
210c: 202e fffa              movel %fp@(-6),%d0
2110: 5080                   addql #8,%d0
2112: 2d40 fff6              movel %d0,%fp@(-10)
2116: 486d a280              pea %a5@(-23936)
211a: 226e fff6              moveal %fp@(-10),%a1
211e: 229f                   movel %sp@+,%a1@
2120: 202e fffa              movel %fp@(-6),%d0
2124: 0680 0000 000c         addil #12,%d0
212a: 2d40 fff6              movel %d0,%fp@(-10)
212e: 486d a380              pea %a5@(-23680)
2132: 226e fff6              moveal %fp@(-10),%a1
2136: 229f                   movel %sp@+,%a1@
2138: 202e fffa              movel %fp@(-6),%d0
213c: 0680 0000 0010         addil #16,%d0
2142: 2d40 fff6              movel %d0,%fp@(-10)
2146: 486d a304              pea %a5@(-23804)
214a: 226e fff6              moveal %fp@(-10),%a1
214e: 229f                   movel %sp@+,%a1@
2150: 202e fffa              movel %fp@(-6),%d0
2154: 0680 0000 0014         addil #20,%d0
215a: 2d40 fff6              movel %d0,%fp@(-10)
215e: 486d a288              pea %a5@(-23928)
2162: 226e fff6              moveal %fp@(-10),%a1
2166: 229f                   movel %sp@+,%a1@
2168: 202e fffa              movel %fp@(-6),%d0
216c: 0680 0000 0018         addil #24,%d0
2172: 2d40 fff6              movel %d0,%fp@(-10)
2176: 486d a284              pea %a5@(-23932)
217a: 226e fff6              moveal %fp@(-10),%a1
217e: 229f                   movel %sp@+,%a1@
2180: 45ed a220              lea %a5@(-24032),%a2
2184: 357c 0001 0004         movew #1,%a2@(4)
218a: 598f                   subql #4,%sp
218c: 2f2e fffa              movel %fp@(-6),%sp@-
2190: 4ead 01d2              jsr %a5@(466)   ; JT[54] -> CODE2:1c38
2194: 255f 0006              movel %sp@+,%a2@(6)
2198: 357c 0001 000a         movew #1,%a2@(10)
219e: 426a 000c              clrw %a2@(12)
21a2: 42ad a280              clrl %a5@(-23936)
21a6: 42ad a284              clrl %a5@(-23932)
21aa: 4cdf 0400              moveml %sp@+,%a2
21ae: 4e5e                   unlk %fp
21b0: 4e75                   rts

; ===== entry JT[45] A5+394 =====
21b2: 4e56 fffe              linkw %fp,#-2
21b6: 48e7 0020              moveml %a2,%sp@-
21ba: 558f                   subql #2,%sp
21bc: 486d a220              pea %a5@(-24032)
21c0: 4ead 0082              jsr %a5@(130)   ; JT[12] -> CODE1:0b9a
21c4: 3d5f fffe              movew %sp@+,%fp@(-2)
21c8: 45ed a22e              lea %a5@(-24018),%a2
21cc: 42aa 000c              clrl %a2@(12)
21d0: 357c fffc 0018         movew #-4,%a2@(24)
21d6: 256d a380 0020         movel %a5@(-23680),%a2@(32)
21dc: 257c 0000 02ea         movel #746,%a2@(36)  [+0024]
21e4: 558f                   subql #2,%sp
21e6: 486d a22e              pea %a5@(-24018)
21ea: 1f3c 0001              moveb #1,%sp@-
21ee: 4ead 009a              jsr %a5@(154)   ; JT[15] -> CODE1:11a4
21f2: 3d5f fffe              movew %sp@+,%fp@(-2)
21f6: 4cdf 0400              moveml %sp@+,%a2
21fa: 4e5e                   unlk %fp
21fc: 4e75                   rts
21fe: 0000 0000              orib #0,%d0

; ===== entry JT[46] A5+402 =====
2202: 4e56 fffe              linkw %fp,#-2
2206: 558f                   subql #2,%sp
2208: 486d a220              pea %a5@(-24032)
220c: 4ead 008a              jsr %a5@(138)   ; JT[13] -> CODE1:0ba4
2210: 3d5f fffe              movew %sp@+,%fp@(-2)
2214: 42ad a284              clrl %a5@(-23932)
2218: 42ad a280              clrl %a5@(-23936)
221c: 4e5e                   unlk %fp
221e: 4e75                   rts
2220: 0000 0000              orib #0,%d0

; ===== entry JT[56] A5+482 =====
2224: 4e56 fefe              linkw %fp,#-258
2228: 486d af08              pea %a5@(-20728)
222c: 487a 0870              pea %pc@(0x2a9e)
2230: 486e fefe              pea %fp@(-258)
2234: 4ead 010a              jsr %a5@(266)   ; JT[29] -> CODE1:00ee
2238: 487a 086e              pea %pc@(0x2aa8)
223c: 486e fefe              pea %fp@(-258)
2240: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2244: 487a 086c              pea %pc@(0x2ab2)
2248: 486e fefe              pea %fp@(-258)
224c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2250: 487a 086a              pea %pc@(0x2abc)
2254: 486e fefe              pea %fp@(-258)
2258: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
225c: 487a 0868              pea %pc@(0x2ac6)
2260: 486e fefe              pea %fp@(-258)
2264: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2268: 487a 0866              pea %pc@(0x2ad0)
226c: 486e fefe              pea %fp@(-258)
2270: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2274: 487a 0864              pea %pc@(0x2ada)
2278: 486e fefe              pea %fp@(-258)
227c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2280: 487a 0862              pea %pc@(0x2ae4)
2284: 486e fefe              pea %fp@(-258)
2288: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
228c: 487a 0860              pea %pc@(0x2aee)
2290: 486e fefe              pea %fp@(-258)
2294: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2298: 487a 085e              pea %pc@(0x2af8)
229c: 486e fefe              pea %fp@(-258)
22a0: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
22a4: 487a 085c              pea %pc@(0x2b02)
22a8: 486e fefe              pea %fp@(-258)
22ac: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
22b0: 487a 085a              pea %pc@(0x2b0c)
22b4: 486e fefe              pea %fp@(-258)
22b8: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
22bc: 487a 0858              pea %pc@(0x2b16)
22c0: 486e fefe              pea %fp@(-258)
22c4: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
22c8: 486e fefe              pea %fp@(-258)
22cc: a866                   TRAP _StuffHex
22ce: 486d ae6c              pea %a5@(-20884)
22d2: 487a 084c              pea %pc@(0x2b20)
22d6: 486e fefe              pea %fp@(-258)
22da: 4ead 010a              jsr %a5@(266)   ; JT[29] -> CODE1:00ee
22de: 487a 084a              pea %pc@(0x2b2a)
22e2: 486e fefe              pea %fp@(-258)
22e6: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
22ea: 487a 0848              pea %pc@(0x2b34)
22ee: 486e fefe              pea %fp@(-258)
22f2: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
22f6: 487a 0846              pea %pc@(0x2b3e)
22fa: 486e fefe              pea %fp@(-258)
22fe: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2302: 487a 0844              pea %pc@(0x2b48)
2306: 486e fefe              pea %fp@(-258)
230a: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
230e: 487a 0842              pea %pc@(0x2b52)
2312: 486e fefe              pea %fp@(-258)
2316: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
231a: 487a 0840              pea %pc@(0x2b5c)
231e: 486e fefe              pea %fp@(-258)
2322: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2326: 487a 083e              pea %pc@(0x2b66)
232a: 486e fefe              pea %fp@(-258)
232e: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2332: 487a 083c              pea %pc@(0x2b70)
2336: 486e fefe              pea %fp@(-258)
233a: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
233e: 487a 083a              pea %pc@(0x2b7a)
2342: 486e fefe              pea %fp@(-258)
2346: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
234a: 487a 0838              pea %pc@(0x2b84)
234e: 486e fefe              pea %fp@(-258)
2352: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2356: 487a 0836              pea %pc@(0x2b8e)
235a: 486e fefe              pea %fp@(-258)
235e: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2362: 487a 0834              pea %pc@(0x2b98)
2366: 486e fefe              pea %fp@(-258)
236a: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
236e: 487a 0832              pea %pc@(0x2ba2)
2372: 486e fefe              pea %fp@(-258)
2376: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
237a: 487a 0830              pea %pc@(0x2bac)
237e: 486e fefe              pea %fp@(-258)
2382: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2386: 487a 082e              pea %pc@(0x2bb6)
238a: 486e fefe              pea %fp@(-258)
238e: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2392: 487a 082c              pea %pc@(0x2bc0)
2396: 486e fefe              pea %fp@(-258)
239a: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
239e: 487a 082a              pea %pc@(0x2bca)
23a2: 486e fefe              pea %fp@(-258)
23a6: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
23aa: 487a 0828              pea %pc@(0x2bd4)
23ae: 486e fefe              pea %fp@(-258)
23b2: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
23b6: 487a 0826              pea %pc@(0x2bde)
23ba: 486e fefe              pea %fp@(-258)
23be: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
23c2: 487a 0824              pea %pc@(0x2be8)
23c6: 486e fefe              pea %fp@(-258)
23ca: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
23ce: 487a 0822              pea %pc@(0x2bf2)
23d2: 486e fefe              pea %fp@(-258)
23d6: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
23da: 487a 0820              pea %pc@(0x2bfc)
23de: 486e fefe              pea %fp@(-258)
23e2: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
23e6: 487a 081e              pea %pc@(0x2c06)
23ea: 486e fefe              pea %fp@(-258)
23ee: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
23f2: 487a 081c              pea %pc@(0x2c10)
23f6: 486e fefe              pea %fp@(-258)
23fa: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
23fe: 487a 081a              pea %pc@(0x2c1a)
2402: 486e fefe              pea %fp@(-258)
2406: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
240a: 487a 0818              pea %pc@(0x2c24)
240e: 486e fefe              pea %fp@(-258)
2412: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2416: 487a 0816              pea %pc@(0x2c2e)
241a: 486e fefe              pea %fp@(-258)
241e: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2422: 487a 0814              pea %pc@(0x2c38)
2426: 486e fefe              pea %fp@(-258)
242a: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
242e: 487a 0812              pea %pc@(0x2c42)
2432: 486e fefe              pea %fp@(-258)
2436: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
243a: 486e fefe              pea %fp@(-258)
243e: a866                   TRAP _StuffHex
2440: 486d aefc              pea %a5@(-20740)
2444: 487a 0806              pea %pc@(0x2c4c)
2448: 486e fefe              pea %fp@(-258)
244c: 4ead 010a              jsr %a5@(266)   ; JT[29] -> CODE1:00ee
2450: 487a 0804              pea %pc@(0x2c56)
2454: 486e fefe              pea %fp@(-258)
2458: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
245c: 487a 0802              pea %pc@(0x2c60)
2460: 486e fefe              pea %fp@(-258)
2464: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2468: 486e fefe              pea %fp@(-258)
246c: a866                   TRAP _StuffHex
246e: 486d bd94              pea %a5@(-17004)
2472: 487a 07f6              pea %pc@(0x2c6a)
2476: 486e fefe              pea %fp@(-258)
247a: 4ead 010a              jsr %a5@(266)   ; JT[29] -> CODE1:00ee
247e: 487a 07ee              pea %pc@(0x2c6e)
2482: 486e fefe              pea %fp@(-258)
2486: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
248a: 487a 07e6              pea %pc@(0x2c72)
248e: 486e fefe              pea %fp@(-258)
2492: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2496: 487a 07de              pea %pc@(0x2c76)
249a: 486e fefe              pea %fp@(-258)
249e: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
24a2: 487a 07d6              pea %pc@(0x2c7a)
24a6: 486e fefe              pea %fp@(-258)
24aa: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
24ae: 487a 07ce              pea %pc@(0x2c7e)
24b2: 486e fefe              pea %fp@(-258)
24b6: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
24ba: 487a 07c6              pea %pc@(0x2c82)
24be: 486e fefe              pea %fp@(-258)
24c2: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
24c6: 487a 07be              pea %pc@(0x2c86)
24ca: 486e fefe              pea %fp@(-258)
24ce: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
24d2: 487a 07b6              pea %pc@(0x2c8a)
24d6: 486e fefe              pea %fp@(-258)
24da: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
24de: 487a 07ae              pea %pc@(0x2c8e)
24e2: 486e fefe              pea %fp@(-258)
24e6: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
24ea: 487a 07a6              pea %pc@(0x2c92)
24ee: 486e fefe              pea %fp@(-258)
24f2: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
24f6: 487a 079e              pea %pc@(0x2c96)
24fa: 486e fefe              pea %fp@(-258)
24fe: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2502: 487a 0796              pea %pc@(0x2c9a)
2506: 486e fefe              pea %fp@(-258)
250a: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
250e: 486e fefe              pea %fp@(-258)
2512: a866                   TRAP _StuffHex
2514: 486d bd2c              pea %a5@(-17108)
2518: 487a 0784              pea %pc@(0x2c9e)
251c: 486e fefe              pea %fp@(-258)
2520: 4ead 010a              jsr %a5@(266)   ; JT[29] -> CODE1:00ee
2524: 487a 077c              pea %pc@(0x2ca2)
2528: 486e fefe              pea %fp@(-258)
252c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2530: 487a 0774              pea %pc@(0x2ca6)
2534: 486e fefe              pea %fp@(-258)
2538: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
253c: 487a 076c              pea %pc@(0x2caa)
2540: 486e fefe              pea %fp@(-258)
2544: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2548: 487a 0764              pea %pc@(0x2cae)
254c: 486e fefe              pea %fp@(-258)
2550: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2554: 487a 075c              pea %pc@(0x2cb2)
2558: 486e fefe              pea %fp@(-258)
255c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2560: 487a 0754              pea %pc@(0x2cb6)
2564: 486e fefe              pea %fp@(-258)
2568: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
256c: 487a 074c              pea %pc@(0x2cba)
2570: 486e fefe              pea %fp@(-258)
2574: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2578: 487a 0744              pea %pc@(0x2cbe)
257c: 486e fefe              pea %fp@(-258)
2580: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2584: 487a 073c              pea %pc@(0x2cc2)
2588: 486e fefe              pea %fp@(-258)
258c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2590: 487a 0734              pea %pc@(0x2cc6)
2594: 486e fefe              pea %fp@(-258)
2598: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
259c: 487a 072c              pea %pc@(0x2cca)
25a0: 486e fefe              pea %fp@(-258)
25a4: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
25a8: 487a 0724              pea %pc@(0x2cce)
25ac: 486e fefe              pea %fp@(-258)
25b0: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
25b4: 487a 071c              pea %pc@(0x2cd2)
25b8: 486e fefe              pea %fp@(-258)
25bc: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
25c0: 487a 0714              pea %pc@(0x2cd6)
25c4: 486e fefe              pea %fp@(-258)
25c8: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
25cc: 487a 070c              pea %pc@(0x2cda)
25d0: 486e fefe              pea %fp@(-258)
25d4: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
25d8: 487a 0704              pea %pc@(0x2cde)
25dc: 486e fefe              pea %fp@(-258)
25e0: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
25e4: 487a 06fc              pea %pc@(0x2ce2)
25e8: 486e fefe              pea %fp@(-258)
25ec: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
25f0: 487a 06f4              pea %pc@(0x2ce6)
25f4: 486e fefe              pea %fp@(-258)
25f8: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
25fc: 487a 06ec              pea %pc@(0x2cea)
2600: 486e fefe              pea %fp@(-258)
2604: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2608: 487a 06e4              pea %pc@(0x2cee)
260c: 486e fefe              pea %fp@(-258)
2610: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2614: 487a 06dc              pea %pc@(0x2cf2)
2618: 486e fefe              pea %fp@(-258)
261c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2620: 487a 06d4              pea %pc@(0x2cf6)
2624: 486e fefe              pea %fp@(-258)
2628: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
262c: 487a 06cc              pea %pc@(0x2cfa)
2630: 486e fefe              pea %fp@(-258)
2634: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2638: 487a 06c4              pea %pc@(0x2cfe)
263c: 486e fefe              pea %fp@(-258)
2640: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2644: 487a 06bc              pea %pc@(0x2d02)
2648: 486e fefe              pea %fp@(-258)
264c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2650: 487a 06b4              pea %pc@(0x2d06)
2654: 486e fefe              pea %fp@(-258)
2658: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
265c: 487a 06ac              pea %pc@(0x2d0a)
2660: 486e fefe              pea %fp@(-258)
2664: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2668: 487a 06a4              pea %pc@(0x2d0e)
266c: 486e fefe              pea %fp@(-258)
2670: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2674: 487a 069c              pea %pc@(0x2d12)
2678: 486e fefe              pea %fp@(-258)
267c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2680: 487a 0694              pea %pc@(0x2d16)
2684: 486e fefe              pea %fp@(-258)
2688: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
268c: 487a 068c              pea %pc@(0x2d1a)
2690: 486e fefe              pea %fp@(-258)
2694: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2698: 487a 0684              pea %pc@(0x2d1e)
269c: 486e fefe              pea %fp@(-258)
26a0: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
26a4: 487a 067c              pea %pc@(0x2d22)
26a8: 486e fefe              pea %fp@(-258)
26ac: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
26b0: 487a 0674              pea %pc@(0x2d26)
26b4: 486e fefe              pea %fp@(-258)
26b8: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
26bc: 487a 066c              pea %pc@(0x2d2a)
26c0: 486e fefe              pea %fp@(-258)
26c4: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
26c8: 487a 0664              pea %pc@(0x2d2e)
26cc: 486e fefe              pea %fp@(-258)
26d0: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
26d4: 487a 065c              pea %pc@(0x2d32)
26d8: 486e fefe              pea %fp@(-258)
26dc: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
26e0: 487a 0654              pea %pc@(0x2d36)
26e4: 486e fefe              pea %fp@(-258)
26e8: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
26ec: 487a 064c              pea %pc@(0x2d3a)
26f0: 486e fefe              pea %fp@(-258)
26f4: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
26f8: 487a 0644              pea %pc@(0x2d3e)
26fc: 486e fefe              pea %fp@(-258)
2700: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2704: 487a 063c              pea %pc@(0x2d42)
2708: 486e fefe              pea %fp@(-258)
270c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2710: 487a 0634              pea %pc@(0x2d46)
2714: 486e fefe              pea %fp@(-258)
2718: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
271c: 487a 062c              pea %pc@(0x2d4a)
2720: 486e fefe              pea %fp@(-258)
2724: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2728: 487a 0624              pea %pc@(0x2d4e)
272c: 486e fefe              pea %fp@(-258)
2730: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2734: 487a 061c              pea %pc@(0x2d52)
2738: 486e fefe              pea %fp@(-258)
273c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2740: 487a 0614              pea %pc@(0x2d56)
2744: 486e fefe              pea %fp@(-258)
2748: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
274c: 487a 060c              pea %pc@(0x2d5a)
2750: 486e fefe              pea %fp@(-258)
2754: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2758: 487a 0604              pea %pc@(0x2d5e)
275c: 486e fefe              pea %fp@(-258)
2760: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2764: 487a 05fc              pea %pc@(0x2d62)
2768: 486e fefe              pea %fp@(-258)
276c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2770: 487a 05f4              pea %pc@(0x2d66)
2774: 486e fefe              pea %fp@(-258)
2778: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
277c: 487a 05ec              pea %pc@(0x2d6a)
2780: 486e fefe              pea %fp@(-258)
2784: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2788: 487a 05e4              pea %pc@(0x2d6e)
278c: 486e fefe              pea %fp@(-258)
2790: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2794: 487a 05dc              pea %pc@(0x2d72)
2798: 486e fefe              pea %fp@(-258)
279c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
27a0: 487a 05d4              pea %pc@(0x2d76)
27a4: 486e fefe              pea %fp@(-258)
27a8: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
27ac: 487a 05cc              pea %pc@(0x2d7a)
27b0: 486e fefe              pea %fp@(-258)
27b4: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
27b8: 487a 05c4              pea %pc@(0x2d7e)
27bc: 486e fefe              pea %fp@(-258)
27c0: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
27c4: 487a 05bc              pea %pc@(0x2d82)
27c8: 486e fefe              pea %fp@(-258)
27cc: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
27d0: 487a 05b4              pea %pc@(0x2d86)
27d4: 486e fefe              pea %fp@(-258)
27d8: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
27dc: 487a 05ac              pea %pc@(0x2d8a)
27e0: 486e fefe              pea %fp@(-258)
27e4: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
27e8: 487a 05a4              pea %pc@(0x2d8e)
27ec: 486e fefe              pea %fp@(-258)
27f0: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
27f4: 487a 059c              pea %pc@(0x2d92)
27f8: 486e fefe              pea %fp@(-258)
27fc: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2800: 487a 0594              pea %pc@(0x2d96)
2804: 486e fefe              pea %fp@(-258)
2808: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
280c: 487a 058c              pea %pc@(0x2d9a)
2810: 486e fefe              pea %fp@(-258)
2814: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2818: 487a 0584              pea %pc@(0x2d9e)
281c: 486e fefe              pea %fp@(-258)
2820: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2824: 487a 057c              pea %pc@(0x2da2)
2828: 486e fefe              pea %fp@(-258)
282c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2830: 487a 0574              pea %pc@(0x2da6)
2834: 486e fefe              pea %fp@(-258)
2838: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
283c: 487a 056c              pea %pc@(0x2daa)
2840: 486e fefe              pea %fp@(-258)
2844: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2848: 487a 0564              pea %pc@(0x2dae)
284c: 486e fefe              pea %fp@(-258)
2850: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2854: 487a 055c              pea %pc@(0x2db2)
2858: 486e fefe              pea %fp@(-258)
285c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2860: 487a 0554              pea %pc@(0x2db6)
2864: 486e fefe              pea %fp@(-258)
2868: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
286c: 487a 054c              pea %pc@(0x2dba)
2870: 486e fefe              pea %fp@(-258)
2874: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2878: 487a 0544              pea %pc@(0x2dbe)
287c: 486e fefe              pea %fp@(-258)
2880: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2884: 487a 053c              pea %pc@(0x2dc2)
2888: 486e fefe              pea %fp@(-258)
288c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2890: 487a 0534              pea %pc@(0x2dc6)
2894: 486e fefe              pea %fp@(-258)
2898: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
289c: 487a 052c              pea %pc@(0x2dca)
28a0: 486e fefe              pea %fp@(-258)
28a4: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
28a8: 487a 0524              pea %pc@(0x2dce)
28ac: 486e fefe              pea %fp@(-258)
28b0: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
28b4: 487a 051c              pea %pc@(0x2dd2)
28b8: 486e fefe              pea %fp@(-258)
28bc: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
28c0: 487a 0514              pea %pc@(0x2dd6)
28c4: 486e fefe              pea %fp@(-258)
28c8: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
28cc: 487a 050c              pea %pc@(0x2dda)
28d0: 486e fefe              pea %fp@(-258)
28d4: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
28d8: 487a 0504              pea %pc@(0x2dde)
28dc: 486e fefe              pea %fp@(-258)
28e0: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
28e4: 487a 04fc              pea %pc@(0x2de2)
28e8: 486e fefe              pea %fp@(-258)
28ec: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
28f0: 487a 04f4              pea %pc@(0x2de6)
28f4: 486e fefe              pea %fp@(-258)
28f8: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
28fc: 487a 04ec              pea %pc@(0x2dea)
2900: 486e fefe              pea %fp@(-258)
2904: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2908: 487a 04e4              pea %pc@(0x2dee)
290c: 486e fefe              pea %fp@(-258)
2910: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2914: 487a 04dc              pea %pc@(0x2df2)
2918: 486e fefe              pea %fp@(-258)
291c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2920: 487a 04d4              pea %pc@(0x2df6)
2924: 486e fefe              pea %fp@(-258)
2928: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
292c: 487a 04cc              pea %pc@(0x2dfa)
2930: 486e fefe              pea %fp@(-258)
2934: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2938: 487a 04c4              pea %pc@(0x2dfe)
293c: 486e fefe              pea %fp@(-258)
2940: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2944: 487a 04bc              pea %pc@(0x2e02)
2948: 486e fefe              pea %fp@(-258)
294c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2950: 487a 04b4              pea %pc@(0x2e06)
2954: 486e fefe              pea %fp@(-258)
2958: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
295c: 487a 04ac              pea %pc@(0x2e0a)
2960: 486e fefe              pea %fp@(-258)
2964: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2968: 487a 04a4              pea %pc@(0x2e0e)
296c: 486e fefe              pea %fp@(-258)
2970: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2974: 487a 049c              pea %pc@(0x2e12)
2978: 486e fefe              pea %fp@(-258)
297c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2980: 487a 0494              pea %pc@(0x2e16)
2984: 486e fefe              pea %fp@(-258)
2988: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
298c: 487a 048c              pea %pc@(0x2e1a)
2990: 486e fefe              pea %fp@(-258)
2994: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
2998: 487a 0484              pea %pc@(0x2e1e)
299c: 486e fefe              pea %fp@(-258)
29a0: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
29a4: 487a 047c              pea %pc@(0x2e22)
29a8: 486e fefe              pea %fp@(-258)
29ac: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
29b0: 487a 0474              pea %pc@(0x2e26)
29b4: 486e fefe              pea %fp@(-258)
29b8: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
29bc: 487a 046c              pea %pc@(0x2e2a)
29c0: 486e fefe              pea %fp@(-258)
29c4: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
29c8: 487a 0464              pea %pc@(0x2e2e)
29cc: 486e fefe              pea %fp@(-258)
29d0: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
29d4: 487a 045c              pea %pc@(0x2e32)
29d8: 486e fefe              pea %fp@(-258)
29dc: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
29e0: 487a 0454              pea %pc@(0x2e36)
29e4: 486e fefe              pea %fp@(-258)
29e8: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
29ec: 487a 044c              pea %pc@(0x2e3a)
29f0: 486e fefe              pea %fp@(-258)
29f4: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
29f8: 486e fefe              pea %fp@(-258)
29fc: a866                   TRAP _StuffHex
29fe: 2f07                   movel %d7,%sp@-
2a00: 7000                   moveq #0,%d0
2a02: 7e2d                   moveq #45,%d7
2a04: 9e40                   subw %d0,%d7
2a06: 6d00 0024              bltw 0x2a2c
2a0a: 3d40 fffe              movew %d0,%fp@(-2)
2a0e: 302e fffe              movew %fp@(-2),%d0
2a12: e348                   lslw #1,%d0
2a14: 322e fffe              movew %fp@(-2),%d1
2a18: c3fc 0003              mulsw #3,%d1
2a1c: 43ed ae10              lea %a5@(-20976),%a1
2a20: 3381 0000              movew %d1,%a1@(0,%d0:w)
2a24: 526e fffe              addqw #1,%fp@(-2)
2a28: 51cf ffe4              dbf %d7,0x2a0e
2a2c: 2e1f                   movel %sp@+,%d7
2a2e: 2f07                   movel %d7,%sp@-
2a30: 7000                   moveq #0,%d0
2a32: 7e5f                   moveq #95,%d7
2a34: 9e40                   subw %d0,%d7
2a36: 6d00 0026              bltw 0x2a5e
2a3a: 3d40 fffe              movew %d0,%fp@(-2)
2a3e: 302e fffe              movew %fp@(-2),%d0
2a42: e348                   lslw #1,%d0
2a44: 322e fffe              movew %fp@(-2),%d1
2a48: 48c1                   extl %d1
2a4a: 83fc 0003              divsw #3,%d1
2a4e: 43ed ad50              lea %a5@(-21168),%a1
2a52: 3381 0000              movew %d1,%a1@(0,%d0:w)
2a56: 526e fffe              addqw #1,%fp@(-2)
2a5a: 51cf ffe2              dbf %d7,0x2a3e
2a5e: 2e1f                   movel %sp@+,%d7
2a60: 2f07                   movel %d7,%sp@-
2a62: 70a0                   moveq #-96,%d0
2a64: 3e3c 00c0              movew #192,%d7
2a68: 9e40                   subw %d0,%d7
2a6a: 6d00 002c              bltw 0x2a98
2a6e: 3d40 fffe              movew %d0,%fp@(-2)
2a72: 302e fffe              movew %fp@(-2),%d0
2a76: e348                   lslw #1,%d0
2a78: 322e fffe              movew %fp@(-2),%d1
2a7c: 0641 0060              addiw #96,%d1
2a80: 48c1                   extl %d1
2a82: 83fc 0060              divsw #96,%d1
2a86: 4841                   swap %d1
2a88: 43ed abce              lea %a5@(-21554),%a1
2a8c: 3381 0000              movew %d1,%a1@(0,%d0:w)
2a90: 526e fffe              addqw #1,%fp@(-2)
2a94: 51cf ffdc              dbf %d7,0x2a72
2a98: 2e1f                   movel %sp@+,%d7
2a9a: 4e5e                   unlk %fp
2a9c: 4e75                   rts
2a9e: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
2aa4: 3030 3000              movew %a0@(0,%d3:w),%d0
2aa8: 0846 4646              bchg #70,%d6
2aac: 4630 3030              notb %a0@(30,%d3:w)
2ab0: 3000                   movew %d0,%d0
2ab2: 0830 3030 3046         btst #48,%a0@(46,%d3:w)
2ab8: 4646                   notw %d6
2aba: 4600                   notb %d0
2abc: 0846 4646              bchg #70,%d6
2ac0: 4646                   notw %d6
2ac2: 4646                   notw %d6
2ac4: 4600                   notb %d0
2ac6: 0830 3030 3130         btst #48,%a0@(30303000,%d3:w)  [+3030 3000]
2ad0: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
2ad6: 3030 3000              movew %a0@(0,%d3:w),%d0
2ada: 0830 3030 3146         btst #48,%a0@(0)@(4646)  [+4646]
2ae2: 4600                   notb %d0
2ae4: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
2aea: 3030 3000              movew %a0@(0,%d3:w),%d0
2aee: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
2af4: 3030 3100              movew %a0@(0,%d3:w),%d0
2af8: 0846 4646              bchg #70,%d6
2afc: 4630 3030              notb %a0@(30,%d3:w)
2b00: 3100                   movew %d0,%a0@-
2b02: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
2b08: 3030 3000              movew %a0@(0,%d3:w),%d0
2b0c: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
2b12: 3030 3000              movew %a0@(0,%d3:w),%d0
2b16: 0830 3030 3130         btst #48,%a0@(30303100,%d3:w)  [+3030 3100]
2b20: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
2b26: 3030 3000              movew %a0@(0,%d3:w),%d0
2b2a: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
2b30: 3030 3000              movew %a0@(0,%d3:w),%d0
2b34: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
2b3a: 3030 3000              movew %a0@(0,%d3:w),%d0
2b3e: 0846 4646              bchg #70,%d6
2b42: 4630 3030              notb %a0@(30,%d3:w)
2b46: 3000                   movew %d0,%d0
2b48: 0846 4646              bchg #70,%d6
2b4c: 4630 3030              notb %a0@(30,%d3:w)
2b50: 3100                   movew %d0,%a0@-
2b52: 0846 4646              bchg #70,%d6
2b56: 4630 3030              notb %a0@(30,%d3:w)
2b5a: 3200                   movew %d0,%d1
2b5c: 0830 3030 3046         btst #48,%a0@(46,%d3:w)
2b62: 4646                   notw %d6
2b64: 4600                   notb %d0
2b66: 0830 3030 3146         btst #48,%a0@(0)@(4646)  [+4646]
2b6e: 4600                   notb %d0
2b70: 0830 3030 3246         btst #48,%a0@(46,%d3:w:2)
2b76: 4646                   notw %d6
2b78: 4600                   notb %d0
2b7a: 0830 3030 3146         btst #48,%a0@(0)@(4646)  [+4646]
2b82: 4600                   notb %d0
2b84: 0846 4646              bchg #70,%d6
2b88: 4646                   notw %d6
2b8a: 4646                   notw %d6
2b8c: 4600                   notb %d0
2b8e: 0846 4646              bchg #70,%d6
2b92: 4630 3030              notb %a0@(30,%d3:w)
2b96: 3100                   movew %d0,%a0@-
2b98: 0830 3030 3330         btst #48,%a0@(30303000,%d3:w:2)  [+3030 3000]
2ba2: 0830 3030 3330         btst #48,%a0@(30303100,%d3:w:2)  [+3030 3100]
2bac: 0830 3030 3330         btst #48,%a0@(30303200,%d3:w:2)  [+3030 3200]
2bb6: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
2bbc: 3030 3000              movew %a0@(0,%d3:w),%d0
2bc0: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
2bc6: 3030 3000              movew %a0@(0,%d3:w),%d0
2bca: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
2bd0: 3030 3000              movew %a0@(0,%d3:w),%d0
2bd4: 0830 3030 3146         btst #48,%a0@(0)@(4646)  [+4646]
2bdc: 4600                   notb %d0
2bde: 0830 3030 3346         btst #48,%a0@(0)@(4646)  [+4646]
2be6: 4600                   notb %d0
2be8: 0830 3030 3330         btst #48,%a0@(30303100,%d3:w:2)  [+3030 3100]
2bf2: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
2bf8: 3030 3000              movew %a0@(0,%d3:w),%d0
2bfc: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
2c02: 3030 3000              movew %a0@(0,%d3:w),%d0
2c06: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
2c0c: 3030 3000              movew %a0@(0,%d3:w),%d0
2c10: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
2c16: 3030 3300              movew %a0@(0,%d3:w:2),%d0
2c1a: 0830 3030 3130         btst #48,%a0@(30303300,%d3:w)  [+3030 3300]
2c24: 0830 3030 3230         btst #48,%a0@(30,%d3:w:2)
2c2a: 3030 3300              movew %a0@(0,%d3:w:2),%d0
2c2e: 0830 3030 3130         btst #48,%a0@(30303300,%d3:w)  [+3030 3300]
2c38: 0846 4646              bchg #70,%d6
2c3c: 4630 3030              notb %a0@(30,%d3:w)
2c40: 3300                   movew %d0,%a1@-
2c42: 0846 4646              bchg #70,%d6
2c46: 4630 3030              notb %a0@(30,%d3:w)
2c4a: 3100                   movew %d0,%a0@-
2c4c: 0830 3030 3130         btst #48,%a0@(30303300,%d3:w)  [+3030 3300]
2c56: 0830 3030 3330         btst #48,%a0@(30303300,%d3:w:2)  [+3030 3300]
2c60: 0830 3030 3330         btst #48,%a0@(30303100,%d3:w:2)  [+3030 3100]
2c6a: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2c70: 3300                   movew %d0,%a1@-
2c72: 0230 3600 0230         andib #0,%a0@(30,%d0:w:2)
2c78: 3200                   movew %d0,%d1
2c7a: 0230 4300 0230         andib #0,%a0@(30,%d0:w:2)
2c80: 3000                   movew %d0,%d0
2c82: 0230 3400 0230         andib #0,%a0@(30,%d0:w:2)
2c88: 3000                   movew %d0,%d0
2c8a: 0230 3900 0230         andib #0,%a0@(30,%d0:w:2)
2c90: 3100                   movew %d0,%a0@-
2c92: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2c98: 3000                   movew %d0,%d0
2c9a: 0230 3800 0230         andib #0,%a0@(30,%d0:w:2)
2ca0: 3000                   movew %d0,%d0
2ca2: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2ca8: 3000                   movew %d0,%d0
2caa: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2cb0: 3000                   movew %d0,%d0
2cb2: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2cb8: 3000                   movew %d0,%d0
2cba: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2cc0: 3100                   movew %d0,%a0@-
2cc2: 0230 3200 0230         andib #0,%a0@(30,%d0:w:2)
2cc8: 3400                   movew %d0,%d2
2cca: 0230 3800 0230         andib #0,%a0@(30,%d0:w:2)
2cd0: 3000                   movew %d0,%d0
2cd2: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2cd8: 3000                   movew %d0,%d0
2cda: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2ce0: 3200                   movew %d0,%d1
2ce2: 0230 3400 0230         andib #0,%a0@(30,%d0:w:2)
2ce8: 3800                   movew %d0,%d4
2cea: 0230 3100 0230         andib #0,%a0@(30,%d0:w:2)
2cf0: 3000                   movew %d0,%d0
2cf2: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2cf8: 3000                   movew %d0,%d0
2cfa: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2d00: 3300                   movew %d0,%a1@-
2d02: 0230 3600 0230         andib #0,%a0@(30,%d0:w:2)
2d08: 4300                   .short 0x4300
2d0a: 0230 3900 0230         andib #0,%a0@(30,%d0:w:2)
2d10: 3000                   movew %d0,%d0
2d12: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2d18: 3000                   movew %d0,%d0
2d1a: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2d20: 3400                   movew %d0,%d2
2d22: 0230 3800 0230         andib #0,%a0@(30,%d0:w:2)
2d28: 3100                   movew %d0,%a0@-
2d2a: 0230 3200 0230         andib #0,%a0@(30,%d0:w:2)
2d30: 3000                   movew %d0,%d0
2d32: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2d38: 3000                   movew %d0,%d0
2d3a: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2d40: 3000                   movew %d0,%d0
2d42: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2d48: 3000                   movew %d0,%d0
2d4a: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2d50: 3000                   movew %d0,%d0
2d52: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2d58: 3000                   movew %d0,%d0
2d5a: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2d60: 3600                   movew %d0,%d3
2d62: 0230 4300 0230         andib #0,%a0@(30,%d0:w:2)
2d68: 3900                   movew %d0,%a4@-
2d6a: 0230 3300 0230         andib #0,%a0@(30,%d0:w:2)
2d70: 3000                   movew %d0,%d0
2d72: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2d78: 3000                   movew %d0,%d0
2d7a: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2d80: 3000                   movew %d0,%d0
2d82: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2d88: 3000                   movew %d0,%d0
2d8a: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2d90: 3000                   movew %d0,%d0
2d92: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2d98: 3000                   movew %d0,%d0
2d9a: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2da0: 3800                   movew %d0,%d4
2da2: 0230 3100 0230         andib #0,%a0@(30,%d0:w:2)
2da8: 3200                   movew %d0,%d1
2daa: 0230 3400 0230         andib #0,%a0@(30,%d0:w:2)
2db0: 3000                   movew %d0,%d0
2db2: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2db8: 3000                   movew %d0,%d0
2dba: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2dc0: 3900                   movew %d0,%a4@-
2dc2: 0230 3300 0230         andib #0,%a0@(30,%d0:w:2)
2dc8: 3600                   movew %d0,%d3
2dca: 0230 4300 0230         andib #0,%a0@(30,%d0:w:2)
2dd0: 3000                   movew %d0,%d0
2dd2: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2dd8: 3000                   movew %d0,%d0
2dda: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2de0: 3000                   movew %d0,%d0
2de2: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2de8: 3000                   movew %d0,%d0
2dea: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2df0: 3000                   movew %d0,%d0
2df2: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2df8: 3000                   movew %d0,%d0
2dfa: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2e00: 3000                   movew %d0,%d0
2e02: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2e08: 3000                   movew %d0,%d0
2e0a: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2e10: 3000                   movew %d0,%d0
2e12: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2e18: 3000                   movew %d0,%d0
2e1a: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2e20: 4300                   .short 0x4300
2e22: 0230 3900 0230         andib #0,%a0@(30,%d0:w:2)
2e28: 3300                   movew %d0,%a1@-
2e2a: 0230 3600 0230         andib #0,%a0@(30,%d0:w:2)
2e30: 3000                   movew %d0,%d0
2e32: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
2e38: 3000                   movew %d0,%d0
2e3a: 0230 3000 0000         andib #0,%a0@(0,%d0:w)
2e40: 0000 4e56              orib #86,%d0
2e44: 0000 558f              orib #-113,%d0
2e48: a861                   TRAP _Random
2e4a: 301f                   movew %sp@+,%d0
2e4c: 4a40                   tstw %d0
2e4e: 6a02                   bpls 0x2e52
2e50: 4440                   negw %d0
2e52: 48c0                   extl %d0
2e54: 81ee 0008              divsw %fp@(8),%d0
2e58: 4840                   swap %d0
2e5a: 3d40 000a              movew %d0,%fp@(10)
2e5e: 4e5e                   unlk %fp
2e60: 205f                   moveal %sp@+,%a0
2e62: 548f                   addql #2,%sp
2e64: 4ed0                   jmp %a0@
2e66: 0000 0000              orib #0,%d0

; ===== entry JT[41] A5+362 =====
2e6a: 4e56 fffa              linkw %fp,#-6
2e6e: 598f                   subql #4,%sp
2e70: 2f3c 434c 5554         movel #1129076052,%sp@-
2e76: 102d 9fc7              moveb %a5@(-24633),%d0
2e7a: 4880                   extw %d0
2e7c: 0640 03e8              addiw #1000,%d0
2e80: 3f00                   movew %d0,%sp@-
2e82: a9a0                   TRAP _GetResource
2e84: 2d5f fffa              movel %sp@+,%fp@(-6)
2e88: 2f07                   movel %d7,%sp@-
2e8a: 7000                   moveq #0,%d0
2e8c: 7e0f                   moveq #15,%d7
2e8e: 9e40                   subw %d0,%d7
2e90: 6d00 0016              bltw 0x2ea8
2e94: 3d40 fffe              movew %d0,%fp@(-2)
2e98: 3f2e fffe              movew %fp@(-2),%sp@-
2e9c: 4227                   clrb %sp@-
2e9e: aa3d                   TRAP _ReserveEntry
2ea0: 526e fffe              addqw #1,%fp@(-2)
2ea4: 51cf fff2              dbf %d7,0x2e98
2ea8: 2e1f                   movel %sp@+,%d7
2eaa: 2f2e fffa              movel %fp@(-6),%sp@-
2eae: 4ead 006a              jsr %a5@(106)   ; JT[9] -> CODE1:0b3c
2eb2: 4267                   clrw %sp@-
2eb4: 3f3c 000f              movew #15,%sp@-
2eb8: 206e fffa              moveal %fp@(-6),%a0
2ebc: 2f10                   movel %a0@,%sp@-
2ebe: aa3f                   TRAP _QDError
2ec0: 2f07                   movel %d7,%sp@-
2ec2: 7000                   moveq #0,%d0
2ec4: 7e0f                   moveq #15,%d7
2ec6: 9e40                   subw %d0,%d7
2ec8: 6d00 0018              bltw 0x2ee2
2ecc: 3d40 fffe              movew %d0,%fp@(-2)
2ed0: 3f2e fffe              movew %fp@(-2),%sp@-
2ed4: 1f3c 0001              moveb #1,%sp@-
2ed8: aa3d                   TRAP _ReserveEntry
2eda: 526e fffe              addqw #1,%fp@(-2)
2ede: 51cf fff0              dbf %d7,0x2ed0
2ee2: 2e1f                   movel %sp@+,%d7
2ee4: 2f2e fffa              movel %fp@(-6),%sp@-
2ee8: a9a3                   TRAP _ReleaseResource
2eea: 4e5e                   unlk %fp
2eec: 4e75                   rts
2eee: 0000 0000              orib #0,%d0
2ef2: 4e56 0000              linkw %fp,#0
2ef6: 206d 9fc8              moveal %a5@(-24632),%a0
2efa: 4868 0002              pea %a0@(2)
2efe: 486d a112              pea %a5@(-24302)
2f02: 206d 9fc8              moveal %a5@(-24632),%a0
2f06: 4868 0010              pea %a0@(16)
2f0a: 486d a120              pea %a5@(-24288)
2f0e: 4267                   clrw %sp@-
2f10: 42a7                   clrl %sp@-
2f12: a8ec                   TRAP _CopyBits
2f14: 4e5e                   unlk %fp
2f16: 4e75                   rts
2f18: 0000 0000              orib #0,%d0

; ===== entry JT[42] A5+370 =====
2f1c: 4e56 0000              linkw %fp,#0
2f20: 486d a112              pea %a5@(-24302)
2f24: 206d 9fc8              moveal %a5@(-24632),%a0
2f28: 4868 0002              pea %a0@(2)
2f2c: 486d a120              pea %a5@(-24288)
2f30: 206d 9fc8              moveal %a5@(-24632),%a0
2f34: 4868 0010              pea %a0@(16)
2f38: 4267                   clrw %sp@-
2f3a: 206d 9fc8              moveal %a5@(-24632),%a0
2f3e: 2f28 0018              movel %a0@(24),%sp@-
2f42: a8ec                   TRAP _CopyBits
2f44: 4e5e                   unlk %fp
2f46: 4e75                   rts

; ===== entry JT[43] A5+378 =====
2f48: 4e56 ffb6              linkw %fp,#-74
2f4c: 48e7 0020              moveml %a2,%sp@-
2f50: 1b7c 0001 9fc7         moveb #1,%a5@(-24633)
2f56: 4ead 016a              jsr %a5@(362)   ; JT[41] -> CODE2:2e6a
2f5a: 598f                   subql #4,%sp
2f5c: 2f3c 5049 4354         movel #1346978644,%sp@-
2f62: 3f3c 232d              movew #9005,%sp@-
2f66: a9a0                   TRAP _GetResource
2f68: 2d5f fff8              movel %sp@+,%fp@(-8)
2f6c: 206e fff8              moveal %fp@(-8),%a0
2f70: 2050                   moveal %a0@,%a0
2f72: 41e8 0002              lea %a0@(2),%a0
2f76: 43ee ffbe              lea %fp@(-66),%a1
2f7a: 22d8                   movel %a0@+,%a1@+
2f7c: 22d8                   movel %a0@+,%a1@+
2f7e: 486e ffbe              pea %fp@(-66)
2f82: 302e ffc0              movew %fp@(-64),%d0
2f86: 4440                   negw %d0
2f88: 3f00                   movew %d0,%sp@-
2f8a: 302e ffbe              movew %fp@(-66),%d0
2f8e: 4440                   negw %d0
2f90: 3f00                   movew %d0,%sp@-
2f92: a8a8                   TRAP _OffsetRect
2f94: 45ed 9fcc              lea %a5@(-24628),%a2
2f98: 598f                   subql #4,%sp
2f9a: 2f3c 0001 5600         movel #87552,%sp@-
2fa0: 4ead 004a              jsr %a5@(74)   ; JT[5] -> CODE1:0a96
2fa4: 226a 0002              moveal %a2@(2),%a1
2fa8: 2251                   moveal %a1@,%a1
2faa: 229f                   movel %sp@+,%a1@
2fac: 226a 0002              moveal %a2@(2),%a1
2fb0: 2251                   moveal %a1@,%a1
2fb2: 337c 8100 0004         movew #-32512,%a1@(4)
2fb8: 206a 0002              moveal %a2@(2),%a0
2fbc: 2050                   moveal %a0@,%a0
2fbe: 4868 0006              pea %a0@(6)
2fc2: 4267                   clrw %sp@-
2fc4: 4267                   clrw %sp@-
2fc6: 3f3c 0200              movew #512,%sp@-
2fca: 3f3c 0156              movew #342,%sp@-
2fce: a8a7                   TRAP _SetRect
2fd0: 206a 0002              moveal %a2@(2),%a0
2fd4: 2050                   moveal %a0@,%a0
2fd6: 41e8 0006              lea %a0@(6),%a0
2fda: 43ea 0010              lea %a2@(16),%a1
2fde: 22d8                   movel %a0@+,%a1@+
2fe0: 22d8                   movel %a0@+,%a1@+
2fe2: 2f2a 0018              movel %a2@(24),%sp@-
2fe6: 206a 0002              moveal %a2@(2),%a0
2fea: 2050                   moveal %a0@,%a0
2fec: 4868 0006              pea %a0@(6)
2ff0: a8df                   TRAP _RectRgn
2ff2: 486d 9fcc              pea %a5@(-24628)
2ff6: a873                   TRAP _SetPort
2ff8: 2f2e fff8              movel %fp@(-8),%sp@-
2ffc: 486e ffbe              pea %fp@(-66)
3000: a8f6                   TRAP _DrawPicture
3002: 2f2e fff8              movel %fp@(-8),%sp@-
3006: a9a3                   TRAP _ReleaseResource
3008: 486d 9fce              pea %a5@(-24626)
300c: 486d a112              pea %a5@(-24302)
3010: 486e ffbe              pea %fp@(-66)
3014: 486d a120              pea %a5@(-24288)
3018: 4267                   clrw %sp@-
301a: 42a7                   clrl %sp@-
301c: a8ec                   TRAP _CopyBits
301e: 45ed 9fcc              lea %a5@(-24628),%a2
3022: 206a 0002              moveal %a2@(2),%a0
3026: 2050                   moveal %a0@,%a0
3028: 2f10                   movel %a0@,%sp@-
302a: 4ead 0052              jsr %a5@(82)   ; JT[6] -> CODE1:0aa2
302e: 206a 0002              moveal %a2@(2),%a0
3032: 2050                   moveal %a0@,%a0
3034: 4868 0006              pea %a0@(6)
3038: 4267                   clrw %sp@-
303a: 4267                   clrw %sp@-
303c: 3f3c 0010              movew #16,%sp@-
3040: 3f3c 0010              movew #16,%sp@-
3044: a8a7                   TRAP _SetRect
3046: 226a 0002              moveal %a2@(2),%a1
304a: 2251                   moveal %a1@,%a1
304c: 337c 8008 0004         movew #-32760,%a1@(4)
3052: 206a 0002              moveal %a2@(2),%a0
3056: 2050                   moveal %a0@,%a0
3058: 41e8 0006              lea %a0@(6),%a0
305c: 43ea 0010              lea %a2@(16),%a1
3060: 22d8                   movel %a0@+,%a1@+
3062: 22d8                   movel %a0@+,%a1@+
3064: 2f2a 0018              movel %a2@(24),%sp@-
3068: 206a 0002              moveal %a2@(2),%a0
306c: 2050                   moveal %a0@,%a0
306e: 4868 0006              pea %a0@(6)
3072: a8df                   TRAP _RectRgn
3074: 598f                   subql #4,%sp
3076: 2f3c 5049 4354         movel #1346978644,%sp@-
307c: 3f3c 2ee0              movew #12000,%sp@-
3080: a9a0                   TRAP _GetResource
3082: 2d5f fff8              movel %sp@+,%fp@(-8)
3086: 2f2d 9fc8              movel %a5@(-24632),%sp@-
308a: a873                   TRAP _SetPort
308c: 206d 9fc8              moveal %a5@(-24632),%a0
3090: 4868 0010              pea %a0@(16)
3094: a8a3                   TRAP _EraseRect
3096: 2f2e fff8              movel %fp@(-8),%sp@-
309a: 206d 9fc8              moveal %a5@(-24632),%a0
309e: 4868 0010              pea %a0@(16)
30a2: a8f6                   TRAP _DrawPicture
30a4: 2f2e fff8              movel %fp@(-8),%sp@-
30a8: a9a3                   TRAP _ReleaseResource
30aa: 4cdf 0400              moveml %sp@+,%a2
30ae: 4e5e                   unlk %fp
30b0: 4e75                   rts

; ===== entry JT[57] A5+490 =====
30b2: 4e56 fefc              linkw %fp,#-260
30b6: 48e7 0020              moveml %a2,%sp@-
30ba: 598f                   subql #4,%sp
30bc: 2f3c 0000 0020         movel #32,%sp@-
30c2: 4ead 004a              jsr %a5@(74)   ; JT[5] -> CODE1:0a96
30c6: 2d5f fffc              movel %sp@+,%fp@(-4)
30ca: 45ed a212              lea %a5@(-24046),%a2
30ce: 357c 0001 0004         movew #1,%a2@(4)
30d4: 256e fffc 0006         movel %fp@(-4),%a2@(6)
30da: 357c 0001 000a         movew #1,%a2@(10)
30e0: 426a 000c              clrw %a2@(12)
30e4: 2f2e fffc              movel %fp@(-4),%sp@-
30e8: 487a 0084              pea %pc@(0x316e)
30ec: 486e fefc              pea %fp@(-260)
30f0: 4ead 010a              jsr %a5@(266)   ; JT[29] -> CODE1:00ee
30f4: 487a 007e              pea %pc@(0x3174)
30f8: 486e fefc              pea %fp@(-260)
30fc: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
3100: 487a 0078              pea %pc@(0x317a)
3104: 486e fefc              pea %fp@(-260)
3108: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
310c: 487a 0072              pea %pc@(0x3180)
3110: 486e fefc              pea %fp@(-260)
3114: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
3118: 487a 006c              pea %pc@(0x3186)
311c: 486e fefc              pea %fp@(-260)
3120: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
3124: 487a 0066              pea %pc@(0x318c)
3128: 486e fefc              pea %fp@(-260)
312c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
3130: 487a 0060              pea %pc@(0x3192)
3134: 486e fefc              pea %fp@(-260)
3138: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
313c: 487a 005a              pea %pc@(0x3198)
3140: 486e fefc              pea %fp@(-260)
3144: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
3148: 487a 0054              pea %pc@(0x319e)
314c: 486e fefc              pea %fp@(-260)
3150: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
3154: 487a 004e              pea %pc@(0x31a4)
3158: 486e fefc              pea %fp@(-260)
315c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
3160: 486e fefc              pea %fp@(-260)
3164: a866                   TRAP _StuffHex
3166: 4cdf 0400              moveml %sp@+,%a2
316a: 4e5e                   unlk %fp
316c: 4e75                   rts
316e: 0432 3037 4300         subib #55,%a2@(0,%d4:w:2)
3174: 0430 3130 3000         subib #48,%a0@(0,%d3:w)
317a: 0430 3134 3000         subib #52,%a0@(0,%d3:w)
3180: 0432 3143 3800         subib #67,%a2@(0,%d3:l)
3186: 0430 3832 3800         subib #50,%a0@(0,%d3:l)
318c: 0432 3143 3800         subib #67,%a2@(0,%d3:l)
3192: 0430 3832 4300         subib #50,%a0@(0,%d4:w:2)
3198: 0432 3143 3800         subib #67,%a2@(0,%d3:l)
319e: 0430 3833 3000         subib #51,%a0@(0,%d3:w)
31a4: 0434 4537 3500         subib #55,%a4@(0,%d3:w:4)
31aa: 0000 0000              orib #0,%d0

; ===== entry JT[58] A5+498 =====
31ae: 4e56 0000              linkw %fp,#0
31b2: a930                   TRAP _InitMenus
31b4: 598f                   subql #4,%sp
31b6: 3f3c 03e8              movew #1000,%sp@-
31ba: a9c0                   TRAP _GetNewMBar
31bc: a93c                   TRAP _SetMenuBar
31be: 598f                   subql #4,%sp
31c0: 3f3c 0001              movew #1,%sp@-
31c4: a949                   TRAP _GetMHandle
31c6: 2f3c 4452 5652         movel #1146246738,%sp@-
31cc: a94d                   TRAP _AddResMenu
31ce: a937                   TRAP _DrawMenuBar
31d0: 4e5e                   unlk %fp
31d2: 4e75                   rts
31d4: 0000 0000              orib #0,%d0

; ===== entry JT[36] A5+322 =====
31d8: 4e56 fefa              linkw %fp,#-262
31dc: 486d fffc              pea %a5@(-4)
31e0: a86e                   TRAP _InitGraf
31e2: a912                   TRAP _InitWindows
31e4: 2f2d fffc              movel %a5@(-4),%sp@-
31e8: a873                   TRAP _SetPort
31ea: a9cc                   TRAP _TEGetText
31ec: 42a7                   clrl %sp@-
31ee: a97b                   TRAP _InitDialogs
31f0: a850                   TRAP _InitCursor
31f2: 558f                   subql #2,%sp
31f4: 487a 00b0              pea %pc@(0x32a6)
31f8: a997                   TRAP _OpenResFile
31fa: 3b5f a3fc              movew %sp@+,%a5@(-23556)
31fe: 558f                   subql #2,%sp
3200: 486e ff00              pea %fp@(-256)
3204: 486d 9fbc              pea %a5@(-24644)
3208: 4ead 00ca              jsr %a5@(202)   ; JT[21] -> CODE1:151e
320c: 3d5f fefe              movew %sp@+,%fp@(-258)
3210: 4ead 01f2              jsr %a5@(498)   ; JT[58] -> CODE2:31ae
3214: 4ead 01b2              jsr %a5@(434)   ; JT[50] -> CODE2:0a4e
3218: 4ead 01ba              jsr %a5@(442)   ; JT[51] -> CODE2:0c86
321c: 4ead 01c2              jsr %a5@(450)   ; JT[52] -> CODE2:1638
3220: 4ead 01e2              jsr %a5@(482)   ; JT[56] -> CODE2:2224
3224: 4ead 01ca              jsr %a5@(458)   ; JT[53] -> CODE2:1950
3228: 3f3c 0001              movew #1,%sp@-
322c: a9c8                   TRAP _SysBeep
322e: 598f                   subql #4,%sp
3230: a975                   TRAP _TickCount
3232: 2b5f ff7e              movel %sp@+,%a5@(-130)
3236: 4ead 01da              jsr %a5@(474)   ; JT[55] -> CODE2:20d0
323a: 4ead 01ea              jsr %a5@(490)   ; JT[57] -> CODE2:30b2
323e: 1b7c 0001 9fc7         moveb #1,%a5@(-24633)
3244: 4ead 016a              jsr %a5@(362)   ; JT[41] -> CODE2:2e6a
3248: 1b7c 0001 aaff         moveb #1,%a5@(-21761)
324e: 422d a1f1              clrb %a5@(-24079)
3252: 422d a3fe              clrb %a5@(-23554)
3256: 1b7c 0004 a424         moveb #4,%a5@(-23516)
325c: 422d a1ea              clrb %a5@(-24086)
3260: 1b7c 0004 a1e9         moveb #4,%a5@(-24087)
3266: 422d a401              clrb %a5@(-23551)
326a: 422d a427              clrb %a5@(-23513)
326e: 1b7c 0001 a1e8         moveb #1,%a5@(-24088)
3274: 486d a1ec              pea %a5@(-24084)
3278: 4267                   clrw %sp@-
327a: 4267                   clrw %sp@-
327c: a880                   TRAP _SetPt
327e: 487a 0030              pea %pc@(0x32b0)
3282: 486d fe32              pea %a5@(-462)
3286: 3f3c 00ff              movew #255,%sp@-
328a: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:011a
328e: 426d a1f2              clrw %a5@(-24078)
3292: 422d a401              clrb %a5@(-23551)
3296: 422d a427              clrb %a5@(-23513)
329a: 426d 9fb8              clrw %a5@(-24648)
329e: 426d 9fb6              clrw %a5@(-24650)
32a2: 4e5e                   unlk %fp
32a4: 4e75                   rts
32a6: 0847 6175              bchg #117,%d7
32aa: 6e74                   bgts 0x3320
32ac: 6c65                   bges 0x3313
32ae: 7400                   moveq #0,%d2
32b0: 0a47 6175              eoriw #24949,%d7
32b4: 6e74                   bgts 0x332a
32b6: 2053                   moveal %a3@,%a0
32b8: 6176                   bsrs 0x3330
32ba: 6500 0000              bcsw 0x32bc
32be: 0000 4e56              orib #86,%d0
32c2: fffe                   .short 0xfffe
32c4: 3f2d a3fc              movew %a5@(-23556),%sp@-
32c8: a99a                   TRAP _CloseResFile
32ca: 558f                   subql #2,%sp
32cc: 486d a220              pea %a5@(-24032)
32d0: 4ead 008a              jsr %a5@(138)   ; JT[13] -> CODE1:0ba4
32d4: 3d5f fffe              movew %sp@+,%fp@(-2)
32d8: 4e5e                   unlk %fp
32da: 4e75                   rts