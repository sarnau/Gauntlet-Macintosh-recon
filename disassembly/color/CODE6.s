; CODE 6  size 12662  MacsBug names: 
0004: 0000 0000              orib #0,%d0

; ===== entry JT[95] A5+794 =====
0008: 4e56 0000              linkw %fp,#0
000c: 4ead 0182              jsr %a5@(386)   ; JT[44] -> CODE2:0008
0010: 4e5e                   unlk %fp
0012: 4e75                   rts
0014: 0000 0000              orib #0,%d0

; ===== entry JT[96] A5+802 =====
0018: 4e56 fffa              linkw %fp,#-6
001c: 2f2d 9fc8              movel %a5@(-24632),%sp@-
0020: 42a7                   clrl %sp@-
0022: a921                   TRAP _SendBehind
0024: 598f                   subql #4,%sp
0026: a924                   TRAP _FrontWindow
0028: 2d5f fffc              movel %sp@+,%fp@(-4)
002c: 202e fffc              movel %fp@(-4),%d0
0030: b0ad 9fc8              cmpl %a5@(-24632),%d0
0034: 6700 001e              beqw 0x54
0038: 206e fffc              moveal %fp@(-4),%a0
003c: 3d68 006c fffa         movew %a0@(108),%fp@(-6)
0042: 3f2e fffa              movew %fp@(-6),%sp@-
0046: a9b7                   TRAP _CloseDeskAcc
0048: 598f                   subql #4,%sp
004a: a924                   TRAP _FrontWindow
004c: 2d5f fffc              movel %sp@+,%fp@(-4)
0050: 6000 ffda              braw 0x2c
0054: 4e5e                   unlk %fp
0056: 4e75                   rts
0058: 0000 0000              orib #0,%d0

; ===== entry JT[97] A5+810 =====
005c: 4e56 0000              linkw %fp,#0
0060: 4aae 000c              tstl %fp@(12)
0064: 6600 0006              bnew 0x6c
0068: 6000 003a              braw 0xa4
006c: 0c6e 0001 000a         cmpiw #1,%fp@(10)
0072: 6f00 0026              blew 0x9a
0076: 206e 000c              moveal %fp@(12),%a0
007a: 2050                   moveal %a0@,%a0
007c: 2d50 000c              movel %a0@,%fp@(12)
0080: 4aae 000c              tstl %fp@(12)
0084: 6600 0006              bnew 0x8c
0088: 6000 001a              braw 0xa4
008c: 302e 000a              movew %fp@(10),%d0
0090: 5340                   subqw #1,%d0
0092: 3d40 000a              movew %d0,%fp@(10)
0096: 6000 ffd4              braw 0x6c
009a: 2f2e 000c              movel %fp@(12),%sp@-
009e: 3f2e 0008              movew %fp@(8),%sp@-
00a2: a963                   TRAP _SetCtlValue
00a4: 4e5e                   unlk %fp
00a6: 205f                   moveal %sp@+,%a0
00a8: 508f                   addql #8,%sp
00aa: 4ed0                   jmp %a0@
00ac: 0000 0000              orib #0,%d0

; ===== entry JT[98] A5+818 =====
00b0: 4e56 0000              linkw %fp,#0
00b4: 4aae 000c              tstl %fp@(12)
00b8: 6600 0006              bnew 0xc0
00bc: 6000 003a              braw 0xf8
00c0: 0c6e 0001 000a         cmpiw #1,%fp@(10)
00c6: 6f00 0026              blew 0xee
00ca: 206e 000c              moveal %fp@(12),%a0
00ce: 2050                   moveal %a0@,%a0
00d0: 2d50 000c              movel %a0@,%fp@(12)
00d4: 4aae 000c              tstl %fp@(12)
00d8: 6600 0006              bnew 0xe0
00dc: 6000 001a              braw 0xf8
00e0: 302e 000a              movew %fp@(10),%d0
00e4: 5340                   subqw #1,%d0
00e6: 3d40 000a              movew %d0,%fp@(10)
00ea: 6000 ffd4              braw 0xc0
00ee: 2f2e 000c              movel %fp@(12),%sp@-
00f2: 3f2e 0008              movew %fp@(8),%sp@-
00f6: a95d                   TRAP _HiliteControl
00f8: 4e5e                   unlk %fp
00fa: 205f                   moveal %sp@+,%a0
00fc: 508f                   addql #8,%sp
00fe: 4ed0                   jmp %a0@
0100: 0000 0000              orib #0,%d0

; ===== entry JT[99] A5+826 =====
0104: 4e56 fffe              linkw %fp,#-2
0108: 426e fffe              clrw %fp@(-2)
010c: 4aae 0008              tstl %fp@(8)
0110: 6700 0028              beqw 0x13a
0114: 302e fffe              movew %fp@(-2),%d0
0118: 5240                   addqw #1,%d0
011a: 3d40 fffe              movew %d0,%fp@(-2)
011e: 2f2e 0008              movel %fp@(8),%sp@-
0122: 302e fffe              movew %fp@(-2),%d0
0126: 48c0                   extl %d0
0128: 2f00                   movel %d0,%sp@-
012a: a95b                   TRAP _SetCRefCon
012c: 206e 0008              moveal %fp@(8),%a0
0130: 2050                   moveal %a0@,%a0
0132: 2d50 0008              movel %a0@,%fp@(8)
0136: 6000 ffd4              braw 0x10c
013a: 4e5e                   unlk %fp
013c: 2e9f                   movel %sp@+,%sp@
013e: 4e75                   rts

; ===== entry JT[100] A5+834 =====
0140: 4e56 fee6              linkw %fp,#-282
0144: 48e7 1000              moveml %d3,%sp@-
0148: 598f                   subql #4,%sp
014a: 3f3c 03e9              movew #1001,%sp@-
014e: 42a7                   clrl %sp@-
0150: 2f3c ffff ffff         movel #-1,%sp@-
0156: a97c                   TRAP _GetNewDialog
0158: 2d5f fffa              movel %sp@+,%fp@(-6)
015c: 4ead 016a              jsr %a5@(362)   ; JT[41] -> CODE2:2e6a
0160: 2f2e fffa              movel %fp@(-6),%sp@-
0164: a873                   TRAP _SetPort
0166: 598f                   subql #4,%sp
0168: 2f3c 5049 4354         movel #1346978644,%sp@-
016e: 3f3c 138b              movew #5003,%sp@-
0172: a9a0                   TRAP _GetResource
0174: 2d5f fff6              movel %sp@+,%fp@(-10)
0178: 598f                   subql #4,%sp
017a: 2f3c 5049 4354         movel #1346978644,%sp@-
0180: 3f3c 138c              movew #5004,%sp@-
0184: a9a0                   TRAP _GetResource
0186: 2d5f fff2              movel %sp@+,%fp@(-14)
018a: 4ead 018a              jsr %a5@(394)   ; JT[45] -> CODE2:21b2
018e: 558f                   subql #2,%sp
0190: 487a 015a              pea %pc@(0x2ec)
0194: a997                   TRAP _OpenResFile
0196: 3d5f ffea              movew %sp@+,%fp@(-22)
019a: 598f                   subql #4,%sp
019c: 2f3c 4753 4e44         movel #1196641860,%sp@-
01a2: 487a 0156              pea %pc@(0x2fa)
01a6: a9a1                   TRAP _GetNamedResource
01a8: 2d5f ffe6              movel %sp@+,%fp@(-26)
01ac: 4aae ffe6              tstl %fp@(-26)
01b0: 6700 003c              beqw 0x1ee
01b4: 2f2e ffe6              movel %fp@(-26),%sp@-
01b8: 4ead 006a              jsr %a5@(106)   ; JT[9] -> CODE1:0b3c
01bc: 206e ffe6              moveal %fp@(-26),%a0
01c0: 2b50 a3f8              movel %a0@,%a5@(-23560)
01c4: 598f                   subql #4,%sp
01c6: 2f2e ffe6              movel %fp@(-26),%sp@-
01ca: 4ead 0062              jsr %a5@(98)   ; JT[8] -> CODE1:0aee
01ce: 2b5f a300              movel %sp@+,%a5@(-23808)
01d2: 2b7c 0000 0064         movel #100,%a5@(-23684)  [+a37c]
01da: 2b7c 0000 001e         movel #30,%a5@(-23932)  [+a284]
01e2: 4aad a284              tstl %a5@(-23932)
01e6: 6f00 0006              blew 0x1ee
01ea: 6000 fff6              braw 0x1e2
01ee: 2f2e fff2              movel %fp@(-14),%sp@-
01f2: 206e fffa              moveal %fp@(-6),%a0
01f6: 4868 0010              pea %a0@(16)
01fa: a8f6                   TRAP _DrawPicture
01fc: 422e ffed              clrb %fp@(-19)
0200: 598f                   subql #4,%sp
0202: a975                   TRAP _TickCount
0204: 2d5f ffee              movel %sp@+,%fp@(-18)
0208: 558f                   subql #2,%sp
020a: a974                   TRAP _Button
020c: 4a1f                   tstb %sp@+
020e: 6600 0070              bnew 0x280
0212: 598f                   subql #4,%sp
0214: a975                   TRAP _TickCount
0216: 201f                   movel %sp@+,%d0
0218: b0ae ffee              cmpl %fp@(-18),%d0
021c: 6f00 005e              blew 0x27c
0220: 4a2e ffed              tstb %fp@(-19)
0224: 6700 0032              beqw 0x258
0228: 2f2e fff2              movel %fp@(-14),%sp@-
022c: 206e fffa              moveal %fp@(-6),%a0
0230: 4868 0010              pea %a0@(16)
0234: a8f6                   TRAP _DrawPicture
0236: 422e ffed              clrb %fp@(-19)
023a: 598f                   subql #4,%sp
023c: a975                   TRAP _TickCount
023e: 201f                   movel %sp@+,%d0
0240: 558f                   subql #2,%sp
0242: 2600                   movel %d0,%d3
0244: a861                   TRAP _Random
0246: 301f                   movew %sp@+,%d0
0248: 0240 00ff              andiw #255,%d0
024c: 48c0                   extl %d0
024e: d680                   addl %d0,%d3
0250: 2d43 ffee              movel %d3,%fp@(-18)
0254: 6000 0026              braw 0x27c
0258: 2f2e fff6              movel %fp@(-10),%sp@-
025c: 206e fffa              moveal %fp@(-6),%a0
0260: 4868 0010              pea %a0@(16)
0264: a8f6                   TRAP _DrawPicture
0266: 598f                   subql #4,%sp
0268: a975                   TRAP _TickCount
026a: 201f                   movel %sp@+,%d0
026c: 0680 0000 0014         addil #20,%d0
0272: 2d40 ffee              movel %d0,%fp@(-18)
0276: 1d7c 0001 ffed         moveb #1,%fp@(-19)
027c: 6000 ff8a              braw 0x208
0280: 4aad a280              tstl %a5@(-23936)
0284: 6f00 0036              blew 0x2bc
0288: 2b6d a380 a3f4         movel %a5@(-23680),%a5@(-23564)
028e: 2b6d a288 a2fc         movel %a5@(-23928),%a5@(-23812)
0294: 2b7c 0000 006e         movel #110,%a5@(-23688)  [+a378]
029c: 2b7c 0000 001d         movel #29,%a5@(-23932)  [+a284]
02a4: 4aad a284              tstl %a5@(-23932)
02a8: 6f00 0006              blew 0x2b0
02ac: 6000 fff6              braw 0x2a4
02b0: 4aad a280              tstl %a5@(-23936)
02b4: 6f00 0006              blew 0x2bc
02b8: 6000 fff6              braw 0x2b0
02bc: 2f2e ffe6              movel %fp@(-26),%sp@-
02c0: a9a3                   TRAP _ReleaseResource
02c2: 3f2e ffea              movew %fp@(-22),%sp@-
02c6: a99a                   TRAP _CloseResFile
02c8: 2f2e fff6              movel %fp@(-10),%sp@-
02cc: a9a3                   TRAP _ReleaseResource
02ce: 2f2e fff2              movel %fp@(-14),%sp@-
02d2: a9a3                   TRAP _ReleaseResource
02d4: 2f2d fffc              movel %a5@(-4),%sp@-
02d8: a873                   TRAP _SetPort
02da: 2f2e fffa              movel %fp@(-6),%sp@-
02de: a983                   TRAP _DisposDialog
02e0: 4ead 0192              jsr %a5@(402)   ; JT[46] -> CODE2:2202
02e4: 4cdf 0008              moveml %sp@+,%d3
02e8: 4e5e                   unlk %fp
02ea: 4e75                   rts
02ec: 0d47                   bchg %d6,%d7
02ee: 6175                   bsrs 0x365
02f0: 6e74                   bgts 0x366
02f2: 6c65                   bges 0x359
02f4: 742e                   moveq #46,%d2
02f6: 736e                   .short 0x736e
02f8: 6473                   bccs 0x36d
02fa: 0a41 7070              eoriw #28784,%d1
02fe: 7265                   moveq #101,%d1
0300: 6e74                   bgts 0x376
0302: 6963                   bvss 0x367
0304: 6500 0000              bcsw 0x306
0308: 0000 4e56              orib #86,%d0
030c: fed2                   .short 0xfed2
030e: a852                   TRAP _HideCursor
0310: 4ead 017a              jsr %a5@(378)   ; JT[43] -> CODE2:2f48
0314: 4ead 018a              jsr %a5@(394)   ; JT[45] -> CODE2:21b2
0318: 558f                   subql #2,%sp
031a: 487a 0140              pea %pc@(0x45c)
031e: a997                   TRAP _OpenResFile
0320: 3d5f fee2              movew %sp@+,%fp@(-286)
0324: 598f                   subql #4,%sp
0326: 2f3c 4753 4e44         movel #1196641860,%sp@-
032c: 487a 013c              pea %pc@(0x46a)
0330: a9a1                   TRAP _GetNamedResource
0332: 2d5f fffc              movel %sp@+,%fp@(-4)
0336: 4aae fffc              tstl %fp@(-4)
033a: 6600 0014              bnew 0x350
033e: 598f                   subql #4,%sp
0340: 2f3c 4753 4e44         movel #1196641860,%sp@-
0346: 487a 0128              pea %pc@(0x470)
034a: a9a1                   TRAP _GetNamedResource
034c: 2d5f fffc              movel %sp@+,%fp@(-4)
0350: 4aae fffc              tstl %fp@(-4)
0354: 6700 003c              beqw 0x392
0358: 2f2e fffc              movel %fp@(-4),%sp@-
035c: 4ead 006a              jsr %a5@(106)   ; JT[9] -> CODE1:0b3c
0360: 206e fffc              moveal %fp@(-4),%a0
0364: 2b50 a3f8              movel %a0@,%a5@(-23560)
0368: 598f                   subql #4,%sp
036a: 2f2e fffc              movel %fp@(-4),%sp@-
036e: 4ead 0062              jsr %a5@(98)   ; JT[8] -> CODE1:0aee
0372: 2b5f a300              movel %sp@+,%a5@(-23808)
0376: 2b7c 0000 0064         movel #100,%a5@(-23684)  [+a37c]
037e: 2b7c 0000 001e         movel #30,%a5@(-23932)  [+a284]
0386: 4aad a284              tstl %a5@(-23932)
038a: 6f00 0006              blew 0x392
038e: 6000 fff6              braw 0x386
0392: 486e fed8              pea %fp@(-296)
0396: 4267                   clrw %sp@-
0398: 4267                   clrw %sp@-
039a: 3f3c 0004              movew #4,%sp@-
039e: 3f3c 0004              movew #4,%sp@-
03a2: a8a7                   TRAP _SetRect
03a4: 558f                   subql #2,%sp
03a6: a974                   TRAP _Button
03a8: 4a1f                   tstb %sp@+
03aa: 6600 005a              bnew 0x406
03ae: 486e fed8              pea %fp@(-296)
03b2: 3f3c 00ac              movew #172,%sp@-
03b6: 3f3c 0068              movew #104,%sp@-
03ba: a8a8                   TRAP _OffsetRect
03bc: 0c6e 01ff feda         cmpiw #511,%fp@(-294)
03c2: 6f00 000e              blew 0x3d2
03c6: 486e fed8              pea %fp@(-296)
03ca: 3f3c fe00              movew #-512,%sp@-
03ce: 4267                   clrw %sp@-
03d0: a8a8                   TRAP _OffsetRect
03d2: 0c6e 015b fedc         cmpiw #347,%fp@(-292)
03d8: 6f00 000e              blew 0x3e8
03dc: 486e fed8              pea %fp@(-296)
03e0: 4267                   clrw %sp@-
03e2: 3f3c fea4              movew #-348,%sp@-
03e6: a8a8                   TRAP _OffsetRect
03e8: 486d a112              pea %a5@(-24302)
03ec: 206d 9fc8              moveal %a5@(-24632),%a0
03f0: 4868 0002              pea %a0@(2)
03f4: 486e fed8              pea %fp@(-296)
03f8: 486e fed8              pea %fp@(-296)
03fc: 4267                   clrw %sp@-
03fe: 42a7                   clrl %sp@-
0400: a8ec                   TRAP _CopyBits
0402: 6000 ffa0              braw 0x3a4
0406: 4aad a280              tstl %a5@(-23936)
040a: 6f00 0036              blew 0x442
040e: 2b6d a380 a3f4         movel %a5@(-23680),%a5@(-23564)
0414: 2b6d a288 a2fc         movel %a5@(-23928),%a5@(-23812)
041a: 2b7c 0000 006e         movel #110,%a5@(-23688)  [+a378]
0422: 2b7c 0000 001d         movel #29,%a5@(-23932)  [+a284]
042a: 4aad a284              tstl %a5@(-23932)
042e: 6f00 0006              blew 0x436
0432: 6000 fff6              braw 0x42a
0436: 4aad a280              tstl %a5@(-23936)
043a: 6f00 0006              blew 0x442
043e: 6000 fff6              braw 0x436
0442: 2f2e fffc              movel %fp@(-4),%sp@-
0446: a9a3                   TRAP _ReleaseResource
0448: 3f2e fee2              movew %fp@(-286),%sp@-
044c: a99a                   TRAP _CloseResFile
044e: 4ead 0172              jsr %a5@(370)   ; JT[42] -> CODE2:2f1c
0452: a853                   TRAP _ShowCursor
0454: 4ead 0192              jsr %a5@(402)   ; JT[46] -> CODE2:2202
0458: 4e5e                   unlk %fp
045a: 4e75                   rts
045c: 0d47                   bchg %d6,%d7
045e: 6175                   bsrs 0x4d5
0460: 6e74                   bgts 0x4d6
0462: 6c65                   bges 0x4c9
0464: 742e                   moveq #46,%d2
0466: 736e                   .short 0x736e
0468: 6473                   bccs 0x4dd
046a: 054d 7573              movepl %a5@(30067),%d2
046e: 6963                   bvss 0x4d3
0470: 0b42                   bchg %d5,%d2
0472: 7269                   moveq #105,%d1
0474: 6566                   bcss 0x4dc
0476: 204d                   moveal %a5,%a0
0478: 7573                   .short 0x7573
047a: 6963                   bvss 0x4df
047c: 0000 0000              orib #0,%d0

; ===== entry JT[101] A5+842 =====
0480: 4e56 fffa              linkw %fp,#-6
0484: 598f                   subql #4,%sp
0486: 3f3c 03ed              movew #1005,%sp@-
048a: 42a7                   clrl %sp@-
048c: 2f3c ffff ffff         movel #-1,%sp@-
0492: a97c                   TRAP _GetNewDialog
0494: 2d5f fffa              movel %sp@+,%fp@(-6)
0498: 4ead 016a              jsr %a5@(362)   ; JT[41] -> CODE2:2e6a
049c: 42a7                   clrl %sp@-
049e: 486e fffe              pea %fp@(-2)
04a2: a991                   TRAP _ModalDialog
04a4: 0c6e 0001 fffe         cmpiw #1,%fp@(-2)
04aa: 6600 fff0              bnew 0x49c
04ae: 2f2e fffa              movel %fp@(-6),%sp@-
04b2: a983                   TRAP _DisposDialog
04b4: 4e5e                   unlk %fp
04b6: 4e75                   rts
04b8: 0000 0000              orib #0,%d0

; ===== entry JT[102] A5+850 =====
04bc: 4e56 ffc0              linkw %fp,#-64
04c0: 426e fffe              clrw %fp@(-2)
04c4: 3f3c ffff              movew #-1,%sp@-
04c8: 4267                   clrw %sp@-
04ca: 201f                   movel %sp@+,%d0
04cc: a032                   TRAP _FlushEvents
04ce: 598f                   subql #4,%sp
04d0: 3f3c 03ec              movew #1004,%sp@-
04d4: 42a7                   clrl %sp@-
04d6: 2f3c ffff ffff         movel #-1,%sp@-
04dc: a97c                   TRAP _GetNewDialog
04de: 2d5f fffa              movel %sp@+,%fp@(-6)
04e2: 4ead 016a              jsr %a5@(362)   ; JT[41] -> CODE2:2e6a
04e6: 206e fffa              moveal %fp@(-6),%a0
04ea: 2d68 008c fff6         movel %a0@(140),%fp@(-10)
04f0: 2f2e fff6              movel %fp@(-10),%sp@-
04f4: 4ead 033a              jsr %a5@(826)   ; JT[99] -> CODE6:0104
04f8: 2f2e fffa              movel %fp@(-6),%sp@-
04fc: a873                   TRAP _SetPort
04fe: 2f2e fffa              movel %fp@(-6),%sp@-
0502: a981                   TRAP _DrawDialog
0504: 2f2e fff6              movel %fp@(-10),%sp@-
0508: 3f3c 0001              movew #1,%sp@-
050c: 3f3c 0001              movew #1,%sp@-
0510: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE6:00b0
0514: 2f2e fff6              movel %fp@(-10),%sp@-
0518: 3f3c 0001              movew #1,%sp@-
051c: 4267                   clrw %sp@-
051e: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE6:00b0
0522: 2f2e fff6              movel %fp@(-10),%sp@-
0526: 3f3c 0002              movew #2,%sp@-
052a: 3f3c 0001              movew #1,%sp@-
052e: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE6:00b0
0532: 2f2e fff6              movel %fp@(-10),%sp@-
0536: 3f3c 0002              movew #2,%sp@-
053a: 4267                   clrw %sp@-
053c: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE6:00b0
0540: 2f2e fffa              movel %fp@(-6),%sp@-
0544: a873                   TRAP _SetPort
0546: 558f                   subql #2,%sp
0548: 3f3c ffff              movew #-1,%sp@-
054c: 486e ffe2              pea %fp@(-30)
0550: a970                   TRAP _GetNextEvent
0552: 4a1f                   tstb %sp@+
0554: 6600 0006              bnew 0x55c
0558: 6000 ffec              braw 0x546
055c: 302e ffe2              movew %fp@(-30),%d0
0560: 0c40 0002              cmpiw #2,%d0
0564: 6600 002e              bnew 0x594
0568: 486e ffec              pea %fp@(-20)
056c: a871                   TRAP _GlobalToLocal
056e: 558f                   subql #2,%sp
0570: 2f2e ffec              movel %fp@(-20),%sp@-
0574: 2f2e fffa              movel %fp@(-6),%sp@-
0578: 486e fff2              pea %fp@(-14)
057c: a96c                   TRAP _FindControl
057e: 3d5f ffe0              movew %sp@+,%fp@(-32)
0582: 598f                   subql #4,%sp
0584: 2f2e fff2              movel %fp@(-14),%sp@-
0588: a95a                   TRAP _GetCRefCon
058a: 201f                   movel %sp@+,%d0
058c: 3d40 fffe              movew %d0,%fp@(-2)
0590: 6000 007e              braw 0x610
0594: 0c40 0001              cmpiw #1,%d0
0598: 6600 0076              bnew 0x610
059c: 486e ffec              pea %fp@(-20)
05a0: a871                   TRAP _GlobalToLocal
05a2: 558f                   subql #2,%sp
05a4: 2f2e ffec              movel %fp@(-20),%sp@-
05a8: 2f2e fffa              movel %fp@(-6),%sp@-
05ac: 486e fff2              pea %fp@(-14)
05b0: a96c                   TRAP _FindControl
05b2: 3d5f ffe0              movew %sp@+,%fp@(-32)
05b6: 4aae fff2              tstl %fp@(-14)
05ba: 6700 0054              beqw 0x610
05be: 598f                   subql #4,%sp
05c0: 2f2e fff2              movel %fp@(-14),%sp@-
05c4: a95a                   TRAP _GetCRefCon
05c6: 201f                   movel %sp@+,%d0
05c8: 3d40 fffe              movew %d0,%fp@(-2)
05cc: 302e fffe              movew %fp@(-2),%d0
05d0: 0c40 0001              cmpiw #1,%d0
05d4: 6700 000a              beqw 0x5e0
05d8: 0c40 0002              cmpiw #2,%d0
05dc: 6600 0032              bnew 0x610
05e0: 2f2e fff6              movel %fp@(-10),%sp@-
05e4: 3f2e fffe              movew %fp@(-2),%sp@-
05e8: 3f3c 0001              movew #1,%sp@-
05ec: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE6:00b0
05f0: 558f                   subql #2,%sp
05f2: a973                   TRAP _StillDown
05f4: 4a1f                   tstb %sp@+
05f6: 6700 0006              beqw 0x5fe
05fa: 6000 fff4              braw 0x5f0
05fe: 2f2e fff6              movel %fp@(-10),%sp@-
0602: 3f2e fffe              movew %fp@(-2),%sp@-
0606: 4267                   clrw %sp@-
0608: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE6:00b0
060c: 426e fffe              clrw %fp@(-2)
0610: 3f2e fffe              movew %fp@(-2),%sp@-
0614: 486e ffc0              pea %fp@(-64)
0618: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
061c: 486e ffc0              pea %fp@(-64)
0620: 3f3c 0001              movew #1,%sp@-
0624: 3f3c 0002              movew #2,%sp@-
0628: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
062c: 486e ffc0              pea %fp@(-64)
0630: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
0634: 6700 ff10              beqw 0x546
0638: 2f2e fffa              movel %fp@(-6),%sp@-
063c: a983                   TRAP _DisposDialog
063e: 0c6e 0001 fffe         cmpiw #1,%fp@(-2)
0644: 6700 0006              beqw 0x64c
0648: 4ead 034a              jsr %a5@(842)   ; JT[101] -> CODE6:0480
064c: 4e5e                   unlk %fp
064e: 4e75                   rts
0650: 0000 0000              orib #0,%d0

; ===== entry JT[104] A5+866 =====
0654: 4e56 fffc              linkw %fp,#-4
0658: 2f07                   movel %d7,%sp@-
065a: 7001                   moveq #1,%d0
065c: 7e0a                   moveq #10,%d7
065e: 9e40                   subw %d0,%d7
0660: 6d00 0020              bltw 0x682
0664: 3d40 fffe              movew %d0,%fp@(-2)
0668: 206e 0008              moveal %fp@(8),%a0
066c: 2f28 fff6              movel %a0@(-10),%sp@-
0670: 3f2e fffe              movew %fp@(-2),%sp@-
0674: 4267                   clrw %sp@-
0676: 4ead 032a              jsr %a5@(810)   ; JT[97] -> CODE6:005c
067a: 526e fffe              addqw #1,%fp@(-2)
067e: 51cf ffe8              dbf %d7,0x668
0682: 2e1f                   movel %sp@+,%d7
0684: 4a2d a1f1              tstb %a5@(-24079)
0688: 6700 0086              beqw 0x710
068c: 206e 0008              moveal %fp@(8),%a0
0690: 2f28 fff6              movel %a0@(-10),%sp@-
0694: 3f3c 0001              movew #1,%sp@-
0698: 4267                   clrw %sp@-
069a: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE6:00b0
069e: 206e 0008              moveal %fp@(8),%a0
06a2: 2f28 fff6              movel %a0@(-10),%sp@-
06a6: 3f3c 0002              movew #2,%sp@-
06aa: 4267                   clrw %sp@-
06ac: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE6:00b0
06b0: 206e 0008              moveal %fp@(8),%a0
06b4: 2f28 fff6              movel %a0@(-10),%sp@-
06b8: 3f3c 0003              movew #3,%sp@-
06bc: 4267                   clrw %sp@-
06be: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE6:00b0
06c2: 206e 0008              moveal %fp@(8),%a0
06c6: 2f28 fff6              movel %a0@(-10),%sp@-
06ca: 3f3c 0004              movew #4,%sp@-
06ce: 4267                   clrw %sp@-
06d0: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE6:00b0
06d4: 206e 0008              moveal %fp@(8),%a0
06d8: 2f28 fff6              movel %a0@(-10),%sp@-
06dc: 102d a1e9              moveb %a5@(-24087),%d0
06e0: 4880                   extw %d0
06e2: 7204                   moveq #4,%d1
06e4: 9240                   subw %d0,%d1
06e6: 3f01                   movew %d1,%sp@-
06e8: 3f3c 0001              movew #1,%sp@-
06ec: 4ead 032a              jsr %a5@(810)   ; JT[97] -> CODE6:005c
06f0: 206e 0008              moveal %fp@(8),%a0
06f4: 2f28 fff6              movel %a0@(-10),%sp@-
06f8: 102d a1ea              moveb %a5@(-24086),%d0
06fc: 4880                   extw %d0
06fe: 7208                   moveq #8,%d1
0700: 9240                   subw %d0,%d1
0702: 3f01                   movew %d1,%sp@-
0704: 3f3c 0001              movew #1,%sp@-
0708: 4ead 032a              jsr %a5@(810)   ; JT[97] -> CODE6:005c
070c: 6000 006e              braw 0x77c
0710: 206e 0008              moveal %fp@(8),%a0
0714: 2f28 fff6              movel %a0@(-10),%sp@-
0718: 3f3c 0001              movew #1,%sp@-
071c: 3f3c 00ff              movew #255,%sp@-
0720: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE6:00b0
0724: 206e 0008              moveal %fp@(8),%a0
0728: 2f28 fff6              movel %a0@(-10),%sp@-
072c: 3f3c 0002              movew #2,%sp@-
0730: 3f3c 00ff              movew #255,%sp@-
0734: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE6:00b0
0738: 206e 0008              moveal %fp@(8),%a0
073c: 2f28 fff6              movel %a0@(-10),%sp@-
0740: 3f3c 0003              movew #3,%sp@-
0744: 3f3c 00ff              movew #255,%sp@-
0748: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE6:00b0
074c: 206e 0008              moveal %fp@(8),%a0
0750: 2f28 fff6              movel %a0@(-10),%sp@-
0754: 3f3c 0004              movew #4,%sp@-
0758: 3f3c 00ff              movew #255,%sp@-
075c: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE6:00b0
0760: 206e 0008              moveal %fp@(8),%a0
0764: 2f28 fff6              movel %a0@(-10),%sp@-
0768: 102d a1ea              moveb %a5@(-24086),%d0
076c: 4880                   extw %d0
076e: 7208                   moveq #8,%d1
0770: 9240                   subw %d0,%d1
0772: 3f01                   movew %d1,%sp@-
0774: 3f3c 0001              movew #1,%sp@-
0778: 4ead 032a              jsr %a5@(810)   ; JT[97] -> CODE6:005c
077c: 4e5e                   unlk %fp
077e: 2e9f                   movel %sp@+,%sp@
0780: 4e75                   rts
0782: 0000 0000              orib #0,%d0

; ===== entry JT[103] A5+858 =====
0786: 4e56 ffc0              linkw %fp,#-64
078a: 426e fffe              clrw %fp@(-2)
078e: 3f3c ffff              movew #-1,%sp@-
0792: 4267                   clrw %sp@-
0794: 201f                   movel %sp@+,%d0
0796: a032                   TRAP _FlushEvents
0798: 598f                   subql #4,%sp
079a: 3f3c 03ea              movew #1002,%sp@-
079e: 42a7                   clrl %sp@-
07a0: 2f3c ffff ffff         movel #-1,%sp@-
07a6: a97c                   TRAP _GetNewDialog
07a8: 2d5f fffa              movel %sp@+,%fp@(-6)
07ac: 4ead 016a              jsr %a5@(362)   ; JT[41] -> CODE2:2e6a
07b0: 206e fffa              moveal %fp@(-6),%a0
07b4: 2d68 008c fff6         movel %a0@(140),%fp@(-10)
07ba: 2f2e fff6              movel %fp@(-10),%sp@-
07be: 4ead 033a              jsr %a5@(826)   ; JT[99] -> CODE6:0104
07c2: 2f2e fffa              movel %fp@(-6),%sp@-
07c6: a873                   TRAP _SetPort
07c8: 2f2e fffa              movel %fp@(-6),%sp@-
07cc: a981                   TRAP _DrawDialog
07ce: 0c2d 0004 a1e9         cmpib #4,%a5@(-24087)
07d4: 57c0                   seq %d0
07d6: 4400                   negb %d0
07d8: c02d a1f1              andb %a5@(-24079),%d0
07dc: 6700 0016              beqw 0x7f4
07e0: 102d a1ea              moveb %a5@(-24086),%d0
07e4: 4880                   extw %d0
07e6: 5240                   addqw #1,%d0
07e8: 48c0                   extl %d0
07ea: 81fc 0004              divsw #4,%d0
07ee: 4840                   swap %d0
07f0: 1b40 a1e9              moveb %d0,%a5@(-24087)
07f4: 4a2d a1f1              tstb %a5@(-24079)
07f8: 6600 0008              bnew 0x802
07fc: 1b7c 0004 a1e9         moveb #4,%a5@(-24087)
0802: 2f0e                   movel %fp,%sp@-
0804: 4ead 0362              jsr %a5@(866)   ; JT[104] -> CODE6:0654
0808: 558f                   subql #2,%sp
080a: 3f3c ffff              movew #-1,%sp@-
080e: 486e ffe2              pea %fp@(-30)
0812: a970                   TRAP _GetNextEvent
0814: 4a1f                   tstb %sp@+
0816: 6600 0006              bnew 0x81e
081a: 6000 ffec              braw 0x808
081e: 302e ffe2              movew %fp@(-30),%d0
0822: 0c40 0002              cmpiw #2,%d0
0826: 6600 002e              bnew 0x856
082a: 486e ffec              pea %fp@(-20)
082e: a871                   TRAP _GlobalToLocal
0830: 558f                   subql #2,%sp
0832: 2f2e ffec              movel %fp@(-20),%sp@-
0836: 2f2e fffa              movel %fp@(-6),%sp@-
083a: 486e fff2              pea %fp@(-14)
083e: a96c                   TRAP _FindControl
0840: 3d5f ffe0              movew %sp@+,%fp@(-32)
0844: 598f                   subql #4,%sp
0846: 2f2e fff2              movel %fp@(-14),%sp@-
084a: a95a                   TRAP _GetCRefCon
084c: 201f                   movel %sp@+,%d0
084e: 3d40 fffe              movew %d0,%fp@(-2)
0852: 6000 01ac              braw 0xa00
0856: 0c40 0001              cmpiw #1,%d0
085a: 6600 01a4              bnew 0xa00
085e: 486e ffec              pea %fp@(-20)
0862: a871                   TRAP _GlobalToLocal
0864: 558f                   subql #2,%sp
0866: 2f2e ffec              movel %fp@(-20),%sp@-
086a: 2f2e fffa              movel %fp@(-6),%sp@-
086e: 486e fff2              pea %fp@(-14)
0872: a96c                   TRAP _FindControl
0874: 3d5f ffe0              movew %sp@+,%fp@(-32)
0878: 4aae fff2              tstl %fp@(-14)
087c: 6700 0182              beqw 0xa00
0880: 598f                   subql #4,%sp
0882: 2f2e fff2              movel %fp@(-14),%sp@-
0886: a95a                   TRAP _GetCRefCon
0888: 201f                   movel %sp@+,%d0
088a: 3d40 fffe              movew %d0,%fp@(-2)
088e: 302e fffe              movew %fp@(-2),%d0
0892: 0c40 0008              cmpiw #8,%d0
0896: 6600 001c              bnew 0x8b4
089a: 4a2d a1e9              tstb %a5@(-24087)
089e: 6600 000c              bnew 0x8ac
08a2: 3f3c 0001              movew #1,%sp@-
08a6: a9c8                   TRAP _SysBeep
08a8: 6000 0006              braw 0x8b0
08ac: 422d a1ea              clrb %a5@(-24086)
08b0: 6000 0148              braw 0x9fa
08b4: 0c40 0007              cmpiw #7,%d0
08b8: 6600 0020              bnew 0x8da
08bc: 0c2d 0001 a1e9         cmpib #1,%a5@(-24087)
08c2: 6600 000c              bnew 0x8d0
08c6: 3f3c 0001              movew #1,%sp@-
08ca: a9c8                   TRAP _SysBeep
08cc: 6000 0008              braw 0x8d6
08d0: 1b7c 0001 a1ea         moveb #1,%a5@(-24086)
08d6: 6000 0122              braw 0x9fa
08da: 0c40 0006              cmpiw #6,%d0
08de: 6600 0020              bnew 0x900
08e2: 0c2d 0002 a1e9         cmpib #2,%a5@(-24087)
08e8: 6600 000c              bnew 0x8f6
08ec: 3f3c 0001              movew #1,%sp@-
08f0: a9c8                   TRAP _SysBeep
08f2: 6000 0008              braw 0x8fc
08f6: 1b7c 0002 a1ea         moveb #2,%a5@(-24086)
08fc: 6000 00fc              braw 0x9fa
0900: 0c40 0005              cmpiw #5,%d0
0904: 6600 0020              bnew 0x926
0908: 0c2d 0003 a1e9         cmpib #3,%a5@(-24087)
090e: 6600 000c              bnew 0x91c
0912: 3f3c 0001              movew #1,%sp@-
0916: a9c8                   TRAP _SysBeep
0918: 6000 0008              braw 0x922
091c: 1b7c 0003 a1ea         moveb #3,%a5@(-24086)
0922: 6000 00d6              braw 0x9fa
0926: 0c40 0004              cmpiw #4,%d0
092a: 6600 001c              bnew 0x948
092e: 4a2d a1ea              tstb %a5@(-24086)
0932: 6600 000c              bnew 0x940
0936: 3f3c 0001              movew #1,%sp@-
093a: a9c8                   TRAP _SysBeep
093c: 6000 0006              braw 0x944
0940: 422d a1e9              clrb %a5@(-24087)
0944: 6000 00b4              braw 0x9fa
0948: 0c40 0003              cmpiw #3,%d0
094c: 6600 0020              bnew 0x96e
0950: 0c2d 0001 a1ea         cmpib #1,%a5@(-24086)
0956: 6600 000c              bnew 0x964
095a: 3f3c 0001              movew #1,%sp@-
095e: a9c8                   TRAP _SysBeep
0960: 6000 0008              braw 0x96a
0964: 1b7c 0001 a1e9         moveb #1,%a5@(-24087)
096a: 6000 008e              braw 0x9fa
096e: 0c40 0002              cmpiw #2,%d0
0972: 6600 0020              bnew 0x994
0976: 0c2d 0002 a1ea         cmpib #2,%a5@(-24086)
097c: 6600 000c              bnew 0x98a
0980: 3f3c 0001              movew #1,%sp@-
0984: a9c8                   TRAP _SysBeep
0986: 6000 0008              braw 0x990
098a: 1b7c 0002 a1e9         moveb #2,%a5@(-24087)
0990: 6000 0068              braw 0x9fa
0994: 0c40 0001              cmpiw #1,%d0
0998: 6600 0020              bnew 0x9ba
099c: 0c2d 0003 a1ea         cmpib #3,%a5@(-24086)
09a2: 6600 000c              bnew 0x9b0
09a6: 3f3c 0001              movew #1,%sp@-
09aa: a9c8                   TRAP _SysBeep
09ac: 6000 0008              braw 0x9b6
09b0: 1b7c 0003 a1e9         moveb #3,%a5@(-24087)
09b6: 6000 0042              braw 0x9fa
09ba: 0c40 0009              cmpiw #9,%d0
09be: 6700 000a              beqw 0x9ca
09c2: 0c40 000a              cmpiw #10,%d0
09c6: 6600 0032              bnew 0x9fa
09ca: 2f2e fff6              movel %fp@(-10),%sp@-
09ce: 3f2e fffe              movew %fp@(-2),%sp@-
09d2: 3f3c 0001              movew #1,%sp@-
09d6: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE6:00b0
09da: 558f                   subql #2,%sp
09dc: a973                   TRAP _StillDown
09de: 4a1f                   tstb %sp@+
09e0: 6700 0006              beqw 0x9e8
09e4: 6000 fff4              braw 0x9da
09e8: 2f2e fff6              movel %fp@(-10),%sp@-
09ec: 3f2e fffe              movew %fp@(-2),%sp@-
09f0: 4267                   clrw %sp@-
09f2: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE6:00b0
09f6: 426e fffe              clrw %fp@(-2)
09fa: 2f0e                   movel %fp,%sp@-
09fc: 4ead 0362              jsr %a5@(866)   ; JT[104] -> CODE6:0654
0a00: 3f2e fffe              movew %fp@(-2),%sp@-
0a04: 486e ffc0              pea %fp@(-64)
0a08: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
0a0c: 486e ffc0              pea %fp@(-64)
0a10: 3f3c 0009              movew #9,%sp@-
0a14: 3f3c 000a              movew #10,%sp@-
0a18: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
0a1c: 486e ffc0              pea %fp@(-64)
0a20: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
0a24: 6700 fde2              beqw 0x808
0a28: 2f2e fffa              movel %fp@(-6),%sp@-
0a2c: a983                   TRAP _DisposDialog
0a2e: 0c6e 000a fffe         cmpiw #10,%fp@(-2)
0a34: 6700 0006              beqw 0xa3c
0a38: 4ead 0352              jsr %a5@(850)   ; JT[102] -> CODE6:04bc
0a3c: 4e5e                   unlk %fp
0a3e: 4e75                   rts
0a40: 0000 0000              orib #0,%d0

; ===== entry JT[106] A5+882 =====
0a44: 4e56 fffe              linkw %fp,#-2
0a48: 2f07                   movel %d7,%sp@-
0a4a: 7001                   moveq #1,%d0
0a4c: 7e0c                   moveq #12,%d7
0a4e: 9e40                   subw %d0,%d7
0a50: 6d00 0020              bltw 0xa72
0a54: 3d40 fffe              movew %d0,%fp@(-2)
0a58: 206e 0008              moveal %fp@(8),%a0
0a5c: 2f28 ffe6              movel %a0@(-26),%sp@-
0a60: 3f2e fffe              movew %fp@(-2),%sp@-
0a64: 4267                   clrw %sp@-
0a66: 4ead 032a              jsr %a5@(810)   ; JT[97] -> CODE6:005c
0a6a: 526e fffe              addqw #1,%fp@(-2)
0a6e: 51cf ffe8              dbf %d7,0xa58
0a72: 2e1f                   movel %sp@+,%d7
0a74: 4a2d a1f1              tstb %a5@(-24079)
0a78: 6700 00a8              beqw 0xb22
0a7c: 206e 0008              moveal %fp@(8),%a0
0a80: 2f28 ffe6              movel %a0@(-26),%sp@-
0a84: 3f3c 0001              movew #1,%sp@-
0a88: 4267                   clrw %sp@-
0a8a: 4ead 032a              jsr %a5@(810)   ; JT[97] -> CODE6:005c
0a8e: 206e 0008              moveal %fp@(8),%a0
0a92: 2f28 ffe6              movel %a0@(-26),%sp@-
0a96: 3f3c 0002              movew #2,%sp@-
0a9a: 3f3c 0001              movew #1,%sp@-
0a9e: 4ead 032a              jsr %a5@(810)   ; JT[97] -> CODE6:005c
0aa2: 206e 0008              moveal %fp@(8),%a0
0aa6: 2f28 ffe6              movel %a0@(-26),%sp@-
0aaa: 3f3c 0007              movew #7,%sp@-
0aae: 4267                   clrw %sp@-
0ab0: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE6:00b0
0ab4: 206e 0008              moveal %fp@(8),%a0
0ab8: 2f28 ffe6              movel %a0@(-26),%sp@-
0abc: 3f3c 0008              movew #8,%sp@-
0ac0: 4267                   clrw %sp@-
0ac2: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE6:00b0
0ac6: 206e 0008              moveal %fp@(8),%a0
0aca: 2f28 ffe6              movel %a0@(-26),%sp@-
0ace: 3f3c 0009              movew #9,%sp@-
0ad2: 4267                   clrw %sp@-
0ad4: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE6:00b0
0ad8: 206e 0008              moveal %fp@(8),%a0
0adc: 2f28 ffe6              movel %a0@(-26),%sp@-
0ae0: 3f3c 000a              movew #10,%sp@-
0ae4: 4267                   clrw %sp@-
0ae6: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE6:00b0
0aea: 206e 0008              moveal %fp@(8),%a0
0aee: 2f28 ffe6              movel %a0@(-26),%sp@-
0af2: 102d a3fe              moveb %a5@(-23554),%d0
0af6: 4880                   extw %d0
0af8: 5640                   addqw #3,%d0
0afa: 3f00                   movew %d0,%sp@-
0afc: 3f3c 0001              movew #1,%sp@-
0b00: 4ead 032a              jsr %a5@(810)   ; JT[97] -> CODE6:005c
0b04: 206e 0008              moveal %fp@(8),%a0
0b08: 2f28 ffe6              movel %a0@(-26),%sp@-
0b0c: 102d a424              moveb %a5@(-23516),%d0
0b10: 4880                   extw %d0
0b12: 5e40                   addqw #7,%d0
0b14: 3f00                   movew %d0,%sp@-
0b16: 3f3c 0001              movew #1,%sp@-
0b1a: 4ead 032a              jsr %a5@(810)   ; JT[97] -> CODE6:005c
0b1e: 6000 0092              braw 0xbb2
0b22: 206e 0008              moveal %fp@(8),%a0
0b26: 2f28 ffe6              movel %a0@(-26),%sp@-
0b2a: 3f3c 0001              movew #1,%sp@-
0b2e: 3f3c 0001              movew #1,%sp@-
0b32: 4ead 032a              jsr %a5@(810)   ; JT[97] -> CODE6:005c
0b36: 206e 0008              moveal %fp@(8),%a0
0b3a: 2f28 ffe6              movel %a0@(-26),%sp@-
0b3e: 3f3c 0002              movew #2,%sp@-
0b42: 4267                   clrw %sp@-
0b44: 4ead 032a              jsr %a5@(810)   ; JT[97] -> CODE6:005c
0b48: 206e 0008              moveal %fp@(8),%a0
0b4c: 2f28 ffe6              movel %a0@(-26),%sp@-
0b50: 3f3c 0007              movew #7,%sp@-
0b54: 3f3c 00ff              movew #255,%sp@-
0b58: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE6:00b0
0b5c: 206e 0008              moveal %fp@(8),%a0
0b60: 2f28 ffe6              movel %a0@(-26),%sp@-
0b64: 3f3c 0008              movew #8,%sp@-
0b68: 3f3c 00ff              movew #255,%sp@-
0b6c: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE6:00b0
0b70: 206e 0008              moveal %fp@(8),%a0
0b74: 2f28 ffe6              movel %a0@(-26),%sp@-
0b78: 3f3c 0009              movew #9,%sp@-
0b7c: 3f3c 00ff              movew #255,%sp@-
0b80: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE6:00b0
0b84: 206e 0008              moveal %fp@(8),%a0
0b88: 2f28 ffe6              movel %a0@(-26),%sp@-
0b8c: 3f3c 000a              movew #10,%sp@-
0b90: 3f3c 00ff              movew #255,%sp@-
0b94: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE6:00b0
0b98: 206e 0008              moveal %fp@(8),%a0
0b9c: 2f28 ffe6              movel %a0@(-26),%sp@-
0ba0: 102d a3fe              moveb %a5@(-23554),%d0
0ba4: 4880                   extw %d0
0ba6: 5640                   addqw #3,%d0
0ba8: 3f00                   movew %d0,%sp@-
0baa: 3f3c 0001              movew #1,%sp@-
0bae: 4ead 032a              jsr %a5@(810)   ; JT[97] -> CODE6:005c
0bb2: 4e5e                   unlk %fp
0bb4: 2e9f                   movel %sp@+,%sp@
0bb6: 4e75                   rts

; ===== entry JT[105] A5+874 =====
0bb8: 4e56 ff9e              linkw %fp,#-98
0bbc: 48e7 1000              moveml %d3,%sp@-
0bc0: 3f3c ffff              movew #-1,%sp@-
0bc4: 4267                   clrw %sp@-
0bc6: 201f                   movel %sp@+,%d0
0bc8: a032                   TRAP _FlushEvents
0bca: 598f                   subql #4,%sp
0bcc: 3f3c 03eb              movew #1003,%sp@-
0bd0: 42a7                   clrl %sp@-
0bd2: 2f3c ffff ffff         movel #-1,%sp@-
0bd8: a97c                   TRAP _GetNewDialog
0bda: 2d5f fffa              movel %sp@+,%fp@(-6)
0bde: 4ead 016a              jsr %a5@(362)   ; JT[41] -> CODE2:2e6a
0be2: 2f2e fffa              movel %fp@(-6),%sp@-
0be6: a873                   TRAP _SetPort
0be8: 2f2e fffa              movel %fp@(-6),%sp@-
0bec: a981                   TRAP _DrawDialog
0bee: 206e fffa              moveal %fp@(-6),%a0
0bf2: 2d68 008c ffe6         movel %a0@(140),%fp@(-26)
0bf8: 2f2e ffe6              movel %fp@(-26),%sp@-
0bfc: 4ead 033a              jsr %a5@(826)   ; JT[99] -> CODE6:0104
0c00: 2f0e                   movel %fp,%sp@-
0c02: 4ead 0372              jsr %a5@(882)   ; JT[106] -> CODE6:0a44
0c06: 426e fffe              clrw %fp@(-2)
0c0a: 558f                   subql #2,%sp
0c0c: 3f3c ffff              movew #-1,%sp@-
0c10: 486e ffea              pea %fp@(-22)
0c14: a970                   TRAP _GetNextEvent
0c16: 4a1f                   tstb %sp@+
0c18: 6600 0006              bnew 0xc20
0c1c: 6000 ffec              braw 0xc0a
0c20: 302e ffea              movew %fp@(-22),%d0
0c24: 0c40 0002              cmpiw #2,%d0
0c28: 6600 002e              bnew 0xc58
0c2c: 486e fff4              pea %fp@(-12)
0c30: a871                   TRAP _GlobalToLocal
0c32: 558f                   subql #2,%sp
0c34: 2f2e fff4              movel %fp@(-12),%sp@-
0c38: 2f2e fffa              movel %fp@(-6),%sp@-
0c3c: 486e ffe0              pea %fp@(-32)
0c40: a96c                   TRAP _FindControl
0c42: 3d5f ffe4              movew %sp@+,%fp@(-28)
0c46: 598f                   subql #4,%sp
0c48: 2f2e ffe0              movel %fp@(-32),%sp@-
0c4c: a95a                   TRAP _GetCRefCon
0c4e: 201f                   movel %sp@+,%d0
0c50: 3d40 fffe              movew %d0,%fp@(-2)
0c54: 6000 02cc              braw 0xf22
0c58: 0c40 0001              cmpiw #1,%d0
0c5c: 6600 02c4              bnew 0xf22
0c60: 486e fff4              pea %fp@(-12)
0c64: a871                   TRAP _GlobalToLocal
0c66: 558f                   subql #2,%sp
0c68: 2f2e fff4              movel %fp@(-12),%sp@-
0c6c: 2f2e fffa              movel %fp@(-6),%sp@-
0c70: 486e ffe0              pea %fp@(-32)
0c74: a96c                   TRAP _FindControl
0c76: 3d5f ffe4              movew %sp@+,%fp@(-28)
0c7a: 598f                   subql #4,%sp
0c7c: 2f2e ffe0              movel %fp@(-32),%sp@-
0c80: a95a                   TRAP _GetCRefCon
0c82: 201f                   movel %sp@+,%d0
0c84: 3d40 fffe              movew %d0,%fp@(-2)
0c88: 302e fffe              movew %fp@(-2),%d0
0c8c: 0c40 000b              cmpiw #11,%d0
0c90: 6700 000a              beqw 0xc9c
0c94: 0c40 000c              cmpiw #12,%d0
0c98: 6600 0036              bnew 0xcd0
0c9c: 2f2e ffe6              movel %fp@(-26),%sp@-
0ca0: 3f2e fffe              movew %fp@(-2),%sp@-
0ca4: 3f3c 0001              movew #1,%sp@-
0ca8: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE6:00b0
0cac: 558f                   subql #2,%sp
0cae: a973                   TRAP _StillDown
0cb0: 4a1f                   tstb %sp@+
0cb2: 6700 0006              beqw 0xcba
0cb6: 6000 fff4              braw 0xcac
0cba: 2f2e ffe6              movel %fp@(-26),%sp@-
0cbe: 3f2e fffe              movew %fp@(-2),%sp@-
0cc2: 4267                   clrw %sp@-
0cc4: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE6:00b0
0cc8: 426e fffe              clrw %fp@(-2)
0ccc: 6000 01b8              braw 0xe86
0cd0: 0c40 0001              cmpiw #1,%d0
0cd4: 6600 0046              bnew 0xd1c
0cd8: 4a2d a1f1              tstb %a5@(-24079)
0cdc: 6700 003a              beqw 0xd18
0ce0: 422d a1f1              clrb %a5@(-24079)
0ce4: 1b7c 0004 a424         moveb #4,%a5@(-23516)
0cea: 422d a427              clrb %a5@(-23513)
0cee: 598f                   subql #4,%sp
0cf0: 3f3c 0002              movew #2,%sp@-
0cf4: a949                   TRAP _GetMHandle
0cf6: 3f3c 0001              movew #1,%sp@-
0cfa: a93a                   TRAP _DisableItem
0cfc: 598f                   subql #4,%sp
0cfe: 3f3c 0002              movew #2,%sp@-
0d02: a949                   TRAP _GetMHandle
0d04: 3f3c 0002              movew #2,%sp@-
0d08: a93a                   TRAP _DisableItem
0d0a: 598f                   subql #4,%sp
0d0c: 3f3c 0002              movew #2,%sp@-
0d10: a949                   TRAP _GetMHandle
0d12: 3f3c 0006              movew #6,%sp@-
0d16: a93a                   TRAP _DisableItem
0d18: 6000 016c              braw 0xe86
0d1c: 0c40 0002              cmpiw #2,%d0
0d20: 6600 0040              bnew 0xd62
0d24: 4a2d a1f1              tstb %a5@(-24079)
0d28: 6600 0034              bnew 0xd5e
0d2c: 0c2d 0002 aaff         cmpib #2,%a5@(-21761)
0d32: 6600 0010              bnew 0xd44
0d36: 598f                   subql #4,%sp
0d38: 3f3c 0002              movew #2,%sp@-
0d3c: a949                   TRAP _GetMHandle
0d3e: 3f3c 0002              movew #2,%sp@-
0d42: a939                   TRAP _EnableItem
0d44: 1b7c 0001 a1f1         moveb #1,%a5@(-24079)
0d4a: 102d a3fe              moveb %a5@(-23554),%d0
0d4e: 4880                   extw %d0
0d50: 5240                   addqw #1,%d0
0d52: 48c0                   extl %d0
0d54: 81fc 0004              divsw #4,%d0
0d58: 4840                   swap %d0
0d5a: 1b40 a424              moveb %d0,%a5@(-23516)
0d5e: 6000 0126              braw 0xe86
0d62: 0c40 0003              cmpiw #3,%d0
0d66: 6600 001c              bnew 0xd84
0d6a: 4a2d a424              tstb %a5@(-23516)
0d6e: 6600 000c              bnew 0xd7c
0d72: 3f3c 0001              movew #1,%sp@-
0d76: a9c8                   TRAP _SysBeep
0d78: 6000 0006              braw 0xd80
0d7c: 422d a3fe              clrb %a5@(-23554)
0d80: 6000 0104              braw 0xe86
0d84: 0c40 0004              cmpiw #4,%d0
0d88: 6600 0020              bnew 0xdaa
0d8c: 0c2d 0001 a424         cmpib #1,%a5@(-23516)
0d92: 6600 000c              bnew 0xda0
0d96: 3f3c 0001              movew #1,%sp@-
0d9a: a9c8                   TRAP _SysBeep
0d9c: 6000 0008              braw 0xda6
0da0: 1b7c 0001 a3fe         moveb #1,%a5@(-23554)
0da6: 6000 00de              braw 0xe86
0daa: 0c40 0005              cmpiw #5,%d0
0dae: 6600 0020              bnew 0xdd0
0db2: 0c2d 0002 a424         cmpib #2,%a5@(-23516)
0db8: 6600 000c              bnew 0xdc6
0dbc: 3f3c 0001              movew #1,%sp@-
0dc0: a9c8                   TRAP _SysBeep
0dc2: 6000 0008              braw 0xdcc
0dc6: 1b7c 0002 a3fe         moveb #2,%a5@(-23554)
0dcc: 6000 00b8              braw 0xe86
0dd0: 0c40 0006              cmpiw #6,%d0
0dd4: 6600 0020              bnew 0xdf6
0dd8: 0c2d 0003 a424         cmpib #3,%a5@(-23516)
0dde: 6600 000c              bnew 0xdec
0de2: 3f3c 0001              movew #1,%sp@-
0de6: a9c8                   TRAP _SysBeep
0de8: 6000 0008              braw 0xdf2
0dec: 1b7c 0003 a3fe         moveb #3,%a5@(-23554)
0df2: 6000 0092              braw 0xe86
0df6: 0c40 0007              cmpiw #7,%d0
0dfa: 6600 001c              bnew 0xe18
0dfe: 4a2d a3fe              tstb %a5@(-23554)
0e02: 6600 000c              bnew 0xe10
0e06: 3f3c 0001              movew #1,%sp@-
0e0a: a9c8                   TRAP _SysBeep
0e0c: 6000 0006              braw 0xe14
0e10: 422d a424              clrb %a5@(-23516)
0e14: 6000 0070              braw 0xe86
0e18: 0c40 0008              cmpiw #8,%d0
0e1c: 6600 0020              bnew 0xe3e
0e20: 0c2d 0001 a3fe         cmpib #1,%a5@(-23554)
0e26: 6600 000c              bnew 0xe34
0e2a: 3f3c 0001              movew #1,%sp@-
0e2e: a9c8                   TRAP _SysBeep
0e30: 6000 0008              braw 0xe3a
0e34: 1b7c 0001 a424         moveb #1,%a5@(-23516)
0e3a: 6000 004a              braw 0xe86
0e3e: 0c40 0009              cmpiw #9,%d0
0e42: 6600 0020              bnew 0xe64
0e46: 0c2d 0002 a3fe         cmpib #2,%a5@(-23554)
0e4c: 6600 000c              bnew 0xe5a
0e50: 3f3c 0001              movew #1,%sp@-
0e54: a9c8                   TRAP _SysBeep
0e56: 6000 0008              braw 0xe60
0e5a: 1b7c 0002 a424         moveb #2,%a5@(-23516)
0e60: 6000 0024              braw 0xe86
0e64: 0c40 000a              cmpiw #10,%d0
0e68: 6600 001c              bnew 0xe86
0e6c: 0c2d 0003 a3fe         cmpib #3,%a5@(-23554)
0e72: 6600 000c              bnew 0xe80
0e76: 3f3c 0001              movew #1,%sp@-
0e7a: a9c8                   TRAP _SysBeep
0e7c: 6000 0008              braw 0xe86
0e80: 1b7c 0003 a424         moveb #3,%a5@(-23516)
0e86: 2f0e                   movel %fp,%sp@-
0e88: 4ead 0372              jsr %a5@(882)   ; JT[106] -> CODE6:0a44
0e8c: 3f2e fffe              movew %fp@(-2),%sp@-
0e90: 486e ffbe              pea %fp@(-66)
0e94: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
0e98: 486e ffbe              pea %fp@(-66)
0e9c: 3f3c 0003              movew #3,%sp@-
0ea0: 3f3c 0006              movew #6,%sp@-
0ea4: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
0ea8: 486e ffbe              pea %fp@(-66)
0eac: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
0eb0: 56c0                   sne %d0
0eb2: 4400                   negb %d0
0eb4: 4a2d a401              tstb %a5@(-23551)
0eb8: 56c1                   sne %d1
0eba: 4401                   negb %d1
0ebc: c001                   andb %d1,%d0
0ebe: 3f2e fffe              movew %fp@(-2),%sp@-
0ec2: 486e ff9e              pea %fp@(-98)
0ec6: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
0eca: 486e ff9e              pea %fp@(-98)
0ece: 3f3c 0007              movew #7,%sp@-
0ed2: 3f3c 000a              movew #10,%sp@-
0ed6: 2600                   movel %d0,%d3
0ed8: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
0edc: 486e ff9e              pea %fp@(-98)
0ee0: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
0ee4: 56c0                   sne %d0
0ee6: 4400                   negb %d0
0ee8: 4a2d a427              tstb %a5@(-23513)
0eec: 56c1                   sne %d1
0eee: 4401                   negb %d1
0ef0: c001                   andb %d1,%d0
0ef2: 8600                   orb %d0,%d3
0ef4: 6700 002c              beqw 0xf22
0ef8: 598f                   subql #4,%sp
0efa: 3f3c 0002              movew #2,%sp@-
0efe: a949                   TRAP _GetMHandle
0f00: 3f3c 0001              movew #1,%sp@-
0f04: a93a                   TRAP _DisableItem
0f06: 598f                   subql #4,%sp
0f08: 3f3c 0002              movew #2,%sp@-
0f0c: a949                   TRAP _GetMHandle
0f0e: 3f3c 0002              movew #2,%sp@-
0f12: a93a                   TRAP _DisableItem
0f14: 598f                   subql #4,%sp
0f16: 3f3c 0002              movew #2,%sp@-
0f1a: a949                   TRAP _GetMHandle
0f1c: 3f3c 0006              movew #6,%sp@-
0f20: a93a                   TRAP _DisableItem
0f22: 3f2e fffe              movew %fp@(-2),%sp@-
0f26: 486e ffbe              pea %fp@(-66)
0f2a: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
0f2e: 486e ffbe              pea %fp@(-66)
0f32: 3f3c 000b              movew #11,%sp@-
0f36: 3f3c 000c              movew #12,%sp@-
0f3a: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
0f3e: 486e ffbe              pea %fp@(-66)
0f42: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
0f46: 6700 fcc2              beqw 0xc0a
0f4a: 2f2d fffc              movel %a5@(-4),%sp@-
0f4e: a873                   TRAP _SetPort
0f50: 2f2e fffa              movel %fp@(-6),%sp@-
0f54: a983                   TRAP _DisposDialog
0f56: 0c6e 000c fffe         cmpiw #12,%fp@(-2)
0f5c: 6700 0006              beqw 0xf64
0f60: 4ead 035a              jsr %a5@(858)   ; JT[103] -> CODE6:0786
0f64: 4cdf 0008              moveml %sp@+,%d3
0f68: 4e5e                   unlk %fp
0f6a: 4e75                   rts
0f6c: 0000 0000              orib #0,%d0

; ===== entry JT[107] A5+890 =====
0f70: 4e56 fffe              linkw %fp,#-2
0f74: 302e 000a              movew %fp@(10),%d0
0f78: e348                   lslw #1,%d0
0f7a: 41ed af3a              lea %a5@(-20678),%a0
0f7e: 3d70 0000 fffe         movew %a0@(0,%d0:w),%fp@(-2)
0f84: 302e 000a              movew %fp@(10),%d0
0f88: e348                   lslw #1,%d0
0f8a: 322e 0008              movew %fp@(8),%d1
0f8e: e349                   lslw #1,%d1
0f90: 41ed af3a              lea %a5@(-20678),%a0
0f94: 43ed af3a              lea %a5@(-20678),%a1
0f98: 33b0 1000 0000         movew %a0@(0,%d1:w),%a1@(0,%d0:w)
0f9e: 302e 0008              movew %fp@(8),%d0
0fa2: e348                   lslw #1,%d0
0fa4: 43ed af3a              lea %a5@(-20678),%a1
0fa8: 33ae fffe 0000         movew %fp@(-2),%a1@(0,%d0:w)
0fae: 4e5e                   unlk %fp
0fb0: 2e9f                   movel %sp@+,%sp@
0fb2: 4e75                   rts
0fb4: 0000 0000              orib #0,%d0

; ===== entry JT[108] A5+898 =====
0fb8: 4e56 ff00              linkw %fp,#-256
0fbc: 0c6e 0001 0008         cmpiw #1,%fp@(8)
0fc2: 6600 0022              bnew 0xfe6
0fc6: 426d a1fa              clrw %a5@(-24070)
0fca: 426d a1fe              clrw %a5@(-24066)
0fce: 1b7c 0001 a205         moveb #1,%a5@(-24059)
0fd4: 4a2d a1ea              tstb %a5@(-24086)
0fd8: 6600 0008              bnew 0xfe2
0fdc: 1b7c 0001 a1e8         moveb #1,%a5@(-24088)
0fe2: 6000 003c              braw 0x1020
0fe6: 426d a1f8              clrw %a5@(-24072)
0fea: 426d a1fc              clrw %a5@(-24068)
0fee: 1b7c 0001 a204         moveb #1,%a5@(-24060)
0ff4: 4a2d a1e9              tstb %a5@(-24087)
0ff8: 6600 0008              bnew 0x1002
0ffc: 1b7c 0001 a1e8         moveb #1,%a5@(-24088)
1002: 0c2d 0004 a1e9         cmpib #4,%a5@(-24087)
1008: 6600 0016              bnew 0x1020
100c: 102d a1ea              moveb %a5@(-24086),%d0
1010: 4880                   extw %d0
1012: 5240                   addqw #1,%d0
1014: 48c0                   extl %d0
1016: 81fc 0004              divsw #4,%d0
101a: 4840                   swap %d0
101c: 1b40 a1e9              moveb %d0,%a5@(-24087)
1020: 3f2e 0008              movew %fp@(8),%sp@-
1024: 302e 0008              movew %fp@(8),%d0
1028: c1fc 0026              mulsw #38,%d0
102c: 41ed a3d8              lea %a5@(-23592),%a0
1030: 1f30 0000              moveb %a0@(0,%d0:w),%sp@-
1034: 4ead 0152              jsr %a5@(338)   ; JT[38] -> CODE2:02d8
1038: 302e 0008              movew %fp@(8),%d0
103c: c1fc 0026              mulsw #38,%d0
1040: 41ed a3d8              lea %a5@(-23592),%a0
1044: 1230 0000              moveb %a0@(0,%d0:w),%d1
1048: 0c01 0000              cmpib #0,%d1
104c: 6600 0124              bnew 0x1172
1050: 302e 0008              movew %fp@(8),%d0
1054: c1fc 0026              mulsw #38,%d0
1058: 41ed a3d8              lea %a5@(-23592),%a0
105c: 4870 0000              pea %a0@(0,%d0:w)
1060: 487a 0492              pea %pc@(0x14f4)
1064: 486e ff00              pea %fp@(-256)
1068: 4ead 010a              jsr %a5@(266)   ; JT[29] -> CODE1:00ee
106c: 487a 048a              pea %pc@(0x14f8)
1070: 486e ff00              pea %fp@(-256)
1074: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1078: 487a 0482              pea %pc@(0x14fc)
107c: 486e ff00              pea %fp@(-256)
1080: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1084: 487a 047a              pea %pc@(0x1500)
1088: 486e ff00              pea %fp@(-256)
108c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1090: 487a 0472              pea %pc@(0x1504)
1094: 486e ff00              pea %fp@(-256)
1098: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
109c: 487a 046a              pea %pc@(0x1508)
10a0: 486e ff00              pea %fp@(-256)
10a4: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
10a8: 487a 0462              pea %pc@(0x150c)
10ac: 486e ff00              pea %fp@(-256)
10b0: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
10b4: 487a 045a              pea %pc@(0x1510)
10b8: 486e ff00              pea %fp@(-256)
10bc: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
10c0: 487a 0452              pea %pc@(0x1514)
10c4: 486e ff00              pea %fp@(-256)
10c8: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
10cc: 487a 044a              pea %pc@(0x1518)
10d0: 486e ff00              pea %fp@(-256)
10d4: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
10d8: 487a 0442              pea %pc@(0x151c)
10dc: 486e ff00              pea %fp@(-256)
10e0: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
10e4: 487a 043c              pea %pc@(0x1522)
10e8: 486e ff00              pea %fp@(-256)
10ec: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
10f0: 487a 0436              pea %pc@(0x1528)
10f4: 486e ff00              pea %fp@(-256)
10f8: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
10fc: 487a 0430              pea %pc@(0x152e)
1100: 486e ff00              pea %fp@(-256)
1104: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1108: 487a 042a              pea %pc@(0x1534)
110c: 486e ff00              pea %fp@(-256)
1110: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1114: 487a 0424              pea %pc@(0x153a)
1118: 486e ff00              pea %fp@(-256)
111c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1120: 487a 041e              pea %pc@(0x1540)
1124: 486e ff00              pea %fp@(-256)
1128: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
112c: 487a 0418              pea %pc@(0x1546)
1130: 486e ff00              pea %fp@(-256)
1134: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1138: 487a 0412              pea %pc@(0x154c)
113c: 486e ff00              pea %fp@(-256)
1140: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1144: 487a 040c              pea %pc@(0x1552)
1148: 486e ff00              pea %fp@(-256)
114c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1150: 487a 0406              pea %pc@(0x1558)
1154: 486e ff00              pea %fp@(-256)
1158: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
115c: 487a 0404              pea %pc@(0x1562)
1160: 486e ff00              pea %fp@(-256)
1164: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1168: 486e ff00              pea %fp@(-256)
116c: a866                   TRAP _StuffHex
116e: 6000 037c              braw 0x14ec
1172: 0c01 0001              cmpib #1,%d1
1176: 6600 0124              bnew 0x129c
117a: 302e 0008              movew %fp@(8),%d0
117e: c1fc 0026              mulsw #38,%d0
1182: 41ed a3d8              lea %a5@(-23592),%a0
1186: 4870 0000              pea %a0@(0,%d0:w)
118a: 487a 03e0              pea %pc@(0x156c)
118e: 486e ff00              pea %fp@(-256)
1192: 4ead 010a              jsr %a5@(266)   ; JT[29] -> CODE1:00ee
1196: 487a 03d8              pea %pc@(0x1570)
119a: 486e ff00              pea %fp@(-256)
119e: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
11a2: 487a 03d0              pea %pc@(0x1574)
11a6: 486e ff00              pea %fp@(-256)
11aa: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
11ae: 487a 03c8              pea %pc@(0x1578)
11b2: 486e ff00              pea %fp@(-256)
11b6: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
11ba: 487a 03c0              pea %pc@(0x157c)
11be: 486e ff00              pea %fp@(-256)
11c2: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
11c6: 487a 03b8              pea %pc@(0x1580)
11ca: 486e ff00              pea %fp@(-256)
11ce: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
11d2: 487a 03b0              pea %pc@(0x1584)
11d6: 486e ff00              pea %fp@(-256)
11da: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
11de: 487a 03a8              pea %pc@(0x1588)
11e2: 486e ff00              pea %fp@(-256)
11e6: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
11ea: 487a 03a0              pea %pc@(0x158c)
11ee: 486e ff00              pea %fp@(-256)
11f2: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
11f6: 487a 0398              pea %pc@(0x1590)
11fa: 486e ff00              pea %fp@(-256)
11fe: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1202: 487a 0390              pea %pc@(0x1594)
1206: 486e ff00              pea %fp@(-256)
120a: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
120e: 487a 038a              pea %pc@(0x159a)
1212: 486e ff00              pea %fp@(-256)
1216: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
121a: 487a 0384              pea %pc@(0x15a0)
121e: 486e ff00              pea %fp@(-256)
1222: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1226: 487a 037e              pea %pc@(0x15a6)
122a: 486e ff00              pea %fp@(-256)
122e: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1232: 487a 0378              pea %pc@(0x15ac)
1236: 486e ff00              pea %fp@(-256)
123a: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
123e: 487a 0372              pea %pc@(0x15b2)
1242: 486e ff00              pea %fp@(-256)
1246: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
124a: 487a 036c              pea %pc@(0x15b8)
124e: 486e ff00              pea %fp@(-256)
1252: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1256: 487a 0366              pea %pc@(0x15be)
125a: 486e ff00              pea %fp@(-256)
125e: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1262: 487a 0360              pea %pc@(0x15c4)
1266: 486e ff00              pea %fp@(-256)
126a: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
126e: 487a 035a              pea %pc@(0x15ca)
1272: 486e ff00              pea %fp@(-256)
1276: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
127a: 487a 0354              pea %pc@(0x15d0)
127e: 486e ff00              pea %fp@(-256)
1282: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1286: 487a 0352              pea %pc@(0x15da)
128a: 486e ff00              pea %fp@(-256)
128e: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1292: 486e ff00              pea %fp@(-256)
1296: a866                   TRAP _StuffHex
1298: 6000 0252              braw 0x14ec
129c: 0c01 0002              cmpib #2,%d1
12a0: 6600 0124              bnew 0x13c6
12a4: 302e 0008              movew %fp@(8),%d0
12a8: c1fc 0026              mulsw #38,%d0
12ac: 41ed a3d8              lea %a5@(-23592),%a0
12b0: 4870 0000              pea %a0@(0,%d0:w)
12b4: 487a 032e              pea %pc@(0x15e4)
12b8: 486e ff00              pea %fp@(-256)
12bc: 4ead 010a              jsr %a5@(266)   ; JT[29] -> CODE1:00ee
12c0: 487a 0326              pea %pc@(0x15e8)
12c4: 486e ff00              pea %fp@(-256)
12c8: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
12cc: 487a 031e              pea %pc@(0x15ec)
12d0: 486e ff00              pea %fp@(-256)
12d4: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
12d8: 487a 0316              pea %pc@(0x15f0)
12dc: 486e ff00              pea %fp@(-256)
12e0: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
12e4: 487a 030e              pea %pc@(0x15f4)
12e8: 486e ff00              pea %fp@(-256)
12ec: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
12f0: 487a 0306              pea %pc@(0x15f8)
12f4: 486e ff00              pea %fp@(-256)
12f8: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
12fc: 487a 02fe              pea %pc@(0x15fc)
1300: 486e ff00              pea %fp@(-256)
1304: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1308: 487a 02f6              pea %pc@(0x1600)
130c: 486e ff00              pea %fp@(-256)
1310: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1314: 487a 02ee              pea %pc@(0x1604)
1318: 486e ff00              pea %fp@(-256)
131c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1320: 487a 02e6              pea %pc@(0x1608)
1324: 486e ff00              pea %fp@(-256)
1328: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
132c: 487a 02de              pea %pc@(0x160c)
1330: 486e ff00              pea %fp@(-256)
1334: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1338: 487a 02d8              pea %pc@(0x1612)
133c: 486e ff00              pea %fp@(-256)
1340: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1344: 487a 02d2              pea %pc@(0x1618)
1348: 486e ff00              pea %fp@(-256)
134c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1350: 487a 02cc              pea %pc@(0x161e)
1354: 486e ff00              pea %fp@(-256)
1358: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
135c: 487a 02c6              pea %pc@(0x1624)
1360: 486e ff00              pea %fp@(-256)
1364: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1368: 487a 02c0              pea %pc@(0x162a)
136c: 486e ff00              pea %fp@(-256)
1370: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1374: 487a 02ba              pea %pc@(0x1630)
1378: 486e ff00              pea %fp@(-256)
137c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1380: 487a 02b4              pea %pc@(0x1636)
1384: 486e ff00              pea %fp@(-256)
1388: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
138c: 487a 02ae              pea %pc@(0x163c)
1390: 486e ff00              pea %fp@(-256)
1394: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1398: 487a 02a8              pea %pc@(0x1642)
139c: 486e ff00              pea %fp@(-256)
13a0: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
13a4: 487a 02a2              pea %pc@(0x1648)
13a8: 486e ff00              pea %fp@(-256)
13ac: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
13b0: 487a 02a0              pea %pc@(0x1652)
13b4: 486e ff00              pea %fp@(-256)
13b8: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
13bc: 486e ff00              pea %fp@(-256)
13c0: a866                   TRAP _StuffHex
13c2: 6000 0128              braw 0x14ec
13c6: 0c01 0003              cmpib #3,%d1
13ca: 6600 0120              bnew 0x14ec
13ce: 302e 0008              movew %fp@(8),%d0
13d2: c1fc 0026              mulsw #38,%d0
13d6: 41ed a3d8              lea %a5@(-23592),%a0
13da: 4870 0000              pea %a0@(0,%d0:w)
13de: 487a 027c              pea %pc@(0x165c)
13e2: 486e ff00              pea %fp@(-256)
13e6: 4ead 010a              jsr %a5@(266)   ; JT[29] -> CODE1:00ee
13ea: 487a 0274              pea %pc@(0x1660)
13ee: 486e ff00              pea %fp@(-256)
13f2: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
13f6: 487a 026c              pea %pc@(0x1664)
13fa: 486e ff00              pea %fp@(-256)
13fe: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1402: 487a 0264              pea %pc@(0x1668)
1406: 486e ff00              pea %fp@(-256)
140a: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
140e: 487a 025c              pea %pc@(0x166c)
1412: 486e ff00              pea %fp@(-256)
1416: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
141a: 487a 0254              pea %pc@(0x1670)
141e: 486e ff00              pea %fp@(-256)
1422: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1426: 487a 024c              pea %pc@(0x1674)
142a: 486e ff00              pea %fp@(-256)
142e: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1432: 487a 0244              pea %pc@(0x1678)
1436: 486e ff00              pea %fp@(-256)
143a: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
143e: 487a 023c              pea %pc@(0x167c)
1442: 486e ff00              pea %fp@(-256)
1446: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
144a: 487a 0234              pea %pc@(0x1680)
144e: 486e ff00              pea %fp@(-256)
1452: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1456: 487a 022c              pea %pc@(0x1684)
145a: 486e ff00              pea %fp@(-256)
145e: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1462: 487a 0226              pea %pc@(0x168a)
1466: 486e ff00              pea %fp@(-256)
146a: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
146e: 487a 0220              pea %pc@(0x1690)
1472: 486e ff00              pea %fp@(-256)
1476: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
147a: 487a 021a              pea %pc@(0x1696)
147e: 486e ff00              pea %fp@(-256)
1482: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1486: 487a 0214              pea %pc@(0x169c)
148a: 486e ff00              pea %fp@(-256)
148e: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1492: 487a 020e              pea %pc@(0x16a2)
1496: 486e ff00              pea %fp@(-256)
149a: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
149e: 487a 0208              pea %pc@(0x16a8)
14a2: 486e ff00              pea %fp@(-256)
14a6: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
14aa: 487a 0202              pea %pc@(0x16ae)
14ae: 486e ff00              pea %fp@(-256)
14b2: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
14b6: 487a 01fc              pea %pc@(0x16b4)
14ba: 486e ff00              pea %fp@(-256)
14be: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
14c2: 487a 01f6              pea %pc@(0x16ba)
14c6: 486e ff00              pea %fp@(-256)
14ca: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
14ce: 487a 01f0              pea %pc@(0x16c0)
14d2: 486e ff00              pea %fp@(-256)
14d6: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
14da: 487a 01ee              pea %pc@(0x16ca)
14de: 486e ff00              pea %fp@(-256)
14e2: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
14e6: 486e ff00              pea %fp@(-256)
14ea: a866                   TRAP _StuffHex
14ec: 4e5e                   unlk %fp
14ee: 205f                   moveal %sp@+,%a0
14f0: 548f                   addql #2,%sp
14f2: 4ed0                   jmp %a0@
14f4: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
14fa: 3100                   movew %d0,%a0@-
14fc: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
1502: 3100                   movew %d0,%a0@-
1504: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
150a: 3000                   movew %d0,%d0
150c: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
1512: 3000                   movew %d0,%d0
1514: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
151a: 3000                   movew %d0,%d0
151c: 0430 3030 3100         subib #48,%a0@(0,%d3:w)
1522: 0430 3030 3300         subib #48,%a0@(0,%d3:w:2)
1528: 0430 3030 3400         subib #48,%a0@(0,%d3:w:4)
152e: 0430 3030 3100         subib #48,%a0@(0,%d3:w)
1534: 0430 3030 3100         subib #48,%a0@(0,%d3:w)
153a: 0430 3030 4100         subib #48,%a0@(0,%d4:w)
1540: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
1546: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
154c: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
1552: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
1558: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
155e: 3744 3000              movew %d4,%a3@(12288)
1562: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
1568: 3030 3000              movew %a0@(0,%d3:w),%d0
156c: 0230 3100 0230         andib #0,%a0@(30,%d0:w:2)
1572: 3100                   movew %d0,%a0@-
1574: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
157a: 3100                   movew %d0,%a0@-
157c: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
1582: 3000                   movew %d0,%d0
1584: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
158a: 3000                   movew %d0,%d0
158c: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
1592: 3000                   movew %d0,%d0
1594: 0430 3030 3300         subib #48,%a0@(0,%d3:w:2)
159a: 0430 3030 3200         subib #48,%a0@(0,%d3:w:2)
15a0: 0430 3030 3300         subib #48,%a0@(0,%d3:w:2)
15a6: 0430 3030 3100         subib #48,%a0@(0,%d3:w)
15ac: 0430 3030 3100         subib #48,%a0@(0,%d3:w)
15b2: 0430 3030 4100         subib #48,%a0@(0,%d4:w)
15b8: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
15be: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
15c4: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
15ca: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
15d0: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
15d6: 3744 3000              movew %d4,%a3@(12288)
15da: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
15e0: 3030 3000              movew %a0@(0,%d3:w),%d0
15e4: 0230 3200 0230         andib #0,%a0@(30,%d0:w:2)
15ea: 3100                   movew %d0,%a0@-
15ec: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
15f2: 3100                   movew %d0,%a0@-
15f4: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
15fa: 3000                   movew %d0,%d0
15fc: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
1602: 3000                   movew %d0,%d0
1604: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
160a: 3000                   movew %d0,%d0
160c: 0430 3030 3200         subib #48,%a0@(0,%d3:w:2)
1612: 0430 3030 3100         subib #48,%a0@(0,%d3:w)
1618: 0430 3030 3300         subib #48,%a0@(0,%d3:w:2)
161e: 0430 3030 3200         subib #48,%a0@(0,%d3:w:2)
1624: 0430 3030 3100         subib #48,%a0@(0,%d3:w)
162a: 0430 3030 4100         subib #48,%a0@(0,%d4:w)
1630: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
1636: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
163c: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
1642: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
1648: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
164e: 3744 3000              movew %d4,%a3@(12288)
1652: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
1658: 3030 3000              movew %a0@(0,%d3:w),%d0
165c: 0230 3300 0230         andib #0,%a0@(30,%d0:w:2)
1662: 3100                   movew %d0,%a0@-
1664: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
166a: 3100                   movew %d0,%a0@-
166c: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
1672: 3000                   movew %d0,%d0
1674: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
167a: 3000                   movew %d0,%d0
167c: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
1682: 3000                   movew %d0,%d0
1684: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
168a: 0430 3030 3400         subib #48,%a0@(0,%d3:w:4)
1690: 0430 3030 3300         subib #48,%a0@(0,%d3:w:2)
1696: 0430 3030 3100         subib #48,%a0@(0,%d3:w)
169c: 0430 3030 3100         subib #48,%a0@(0,%d3:w)
16a2: 0430 3030 4100         subib #48,%a0@(0,%d4:w)
16a8: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
16ae: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
16b4: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
16ba: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
16c0: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
16c6: 3744 3000              movew %d4,%a3@(12288)
16ca: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
16d0: 3030 3000              movew %a0@(0,%d3:w),%d0
16d4: 0000 0000              orib #0,%d0

; ===== entry JT[109] A5+906 =====
16d8: 4e56 0000              linkw %fp,#0
16dc: 302e 000c              movew %fp@(12),%d0
16e0: c1fc 0060              mulsw #96,%d0
16e4: 322e 000a              movew %fp@(10),%d1
16e8: d041                   addw %d1,%d0
16ea: 322e 0008              movew %fp@(8),%d1
16ee: 43ed d632              lea %a5@(-10702),%a1
16f2: 1381 0000              moveb %d1,%a1@(0,%d0:w)
16f6: 302e 000c              movew %fp@(12),%d0
16fa: c1fc 0060              mulsw #96,%d0
16fe: 322e 000a              movew %fp@(10),%d1
1702: 5241                   addqw #1,%d1
1704: e349                   lslw #1,%d1
1706: 41ed abce              lea %a5@(-21554),%a0
170a: 3430 1000              movew %a0@(0,%d1:w),%d2
170e: d042                   addw %d2,%d0
1710: 322e 0008              movew %fp@(8),%d1
1714: 43ed d632              lea %a5@(-10702),%a1
1718: 1381 0000              moveb %d1,%a1@(0,%d0:w)
171c: 302e 000c              movew %fp@(12),%d0
1720: c1fc 0060              mulsw #96,%d0
1724: 322e 000a              movew %fp@(10),%d1
1728: 5441                   addqw #2,%d1
172a: e349                   lslw #1,%d1
172c: 41ed abce              lea %a5@(-21554),%a0
1730: 3430 1000              movew %a0@(0,%d1:w),%d2
1734: d042                   addw %d2,%d0
1736: 322e 0008              movew %fp@(8),%d1
173a: 43ed d632              lea %a5@(-10702),%a1
173e: 1381 0000              moveb %d1,%a1@(0,%d0:w)
1742: 302e 000c              movew %fp@(12),%d0
1746: 5240                   addqw #1,%d0
1748: e348                   lslw #1,%d0
174a: 41ed abce              lea %a5@(-21554),%a0
174e: 3230 0000              movew %a0@(0,%d0:w),%d1
1752: c3fc 0060              mulsw #96,%d1
1756: 302e 000a              movew %fp@(10),%d0
175a: d240                   addw %d0,%d1
175c: 302e 0008              movew %fp@(8),%d0
1760: 43ed d632              lea %a5@(-10702),%a1
1764: 1380 1000              moveb %d0,%a1@(0,%d1:w)
1768: 302e 000c              movew %fp@(12),%d0
176c: 5240                   addqw #1,%d0
176e: e348                   lslw #1,%d0
1770: 41ed abce              lea %a5@(-21554),%a0
1774: 3230 0000              movew %a0@(0,%d0:w),%d1
1778: c3fc 0060              mulsw #96,%d1
177c: 302e 000a              movew %fp@(10),%d0
1780: 5240                   addqw #1,%d0
1782: e348                   lslw #1,%d0
1784: 41ed abce              lea %a5@(-21554),%a0
1788: 3430 0000              movew %a0@(0,%d0:w),%d2
178c: d242                   addw %d2,%d1
178e: 302e 0008              movew %fp@(8),%d0
1792: 43ed d632              lea %a5@(-10702),%a1
1796: 1380 1000              moveb %d0,%a1@(0,%d1:w)
179a: 302e 000c              movew %fp@(12),%d0
179e: 5240                   addqw #1,%d0
17a0: e348                   lslw #1,%d0
17a2: 41ed abce              lea %a5@(-21554),%a0
17a6: 3230 0000              movew %a0@(0,%d0:w),%d1
17aa: c3fc 0060              mulsw #96,%d1
17ae: 302e 000a              movew %fp@(10),%d0
17b2: 5440                   addqw #2,%d0
17b4: e348                   lslw #1,%d0
17b6: 41ed abce              lea %a5@(-21554),%a0
17ba: 3430 0000              movew %a0@(0,%d0:w),%d2
17be: d242                   addw %d2,%d1
17c0: 302e 0008              movew %fp@(8),%d0
17c4: 43ed d632              lea %a5@(-10702),%a1
17c8: 1380 1000              moveb %d0,%a1@(0,%d1:w)
17cc: 302e 000c              movew %fp@(12),%d0
17d0: 5440                   addqw #2,%d0
17d2: e348                   lslw #1,%d0
17d4: 41ed abce              lea %a5@(-21554),%a0
17d8: 3230 0000              movew %a0@(0,%d0:w),%d1
17dc: c3fc 0060              mulsw #96,%d1
17e0: 302e 000a              movew %fp@(10),%d0
17e4: d240                   addw %d0,%d1
17e6: 302e 0008              movew %fp@(8),%d0
17ea: 43ed d632              lea %a5@(-10702),%a1
17ee: 1380 1000              moveb %d0,%a1@(0,%d1:w)
17f2: 302e 000c              movew %fp@(12),%d0
17f6: 5440                   addqw #2,%d0
17f8: e348                   lslw #1,%d0
17fa: 41ed abce              lea %a5@(-21554),%a0
17fe: 3230 0000              movew %a0@(0,%d0:w),%d1
1802: c3fc 0060              mulsw #96,%d1
1806: 302e 000a              movew %fp@(10),%d0
180a: 5240                   addqw #1,%d0
180c: e348                   lslw #1,%d0
180e: 41ed abce              lea %a5@(-21554),%a0
1812: 3430 0000              movew %a0@(0,%d0:w),%d2
1816: d242                   addw %d2,%d1
1818: 302e 0008              movew %fp@(8),%d0
181c: 43ed d632              lea %a5@(-10702),%a1
1820: 1380 1000              moveb %d0,%a1@(0,%d1:w)
1824: 302e 000c              movew %fp@(12),%d0
1828: 5440                   addqw #2,%d0
182a: e348                   lslw #1,%d0
182c: 41ed abce              lea %a5@(-21554),%a0
1830: 3230 0000              movew %a0@(0,%d0:w),%d1
1834: c3fc 0060              mulsw #96,%d1
1838: 302e 000a              movew %fp@(10),%d0
183c: 5440                   addqw #2,%d0
183e: e348                   lslw #1,%d0
1840: 41ed abce              lea %a5@(-21554),%a0
1844: 3430 0000              movew %a0@(0,%d0:w),%d2
1848: d242                   addw %d2,%d1
184a: 302e 0008              movew %fp@(8),%d0
184e: 43ed d632              lea %a5@(-10702),%a1
1852: 1380 1000              moveb %d0,%a1@(0,%d1:w)
1856: 4e5e                   unlk %fp
1858: 205f                   moveal %sp@+,%a0
185a: 5c8f                   addql #6,%sp
185c: 4ed0                   jmp %a0@
185e: 0000 0000              orib #0,%d0

; ===== entry JT[110] A5+914 =====
1862: 4e56 ffe0              linkw %fp,#-32
1866: 422e 000c              clrb %fp@(12)
186a: 302e 000a              movew %fp@(10),%d0
186e: c1fc 0060              mulsw #96,%d0
1872: 322e 0008              movew %fp@(8),%d1
1876: d041                   addw %d1,%d0
1878: 7200                   moveq #0,%d1
187a: 41ed d632              lea %a5@(-10702),%a0
187e: 1230 0000              moveb %a0@(0,%d0:w),%d1
1882: 3f01                   movew %d1,%sp@-
1884: 486e ffe0              pea %fp@(-32)
1888: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
188c: 486e ffe0              pea %fp@(-32)
1890: 3f3c 00fd              movew #253,%sp@-
1894: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1898: 486e ffe0              pea %fp@(-32)
189c: 3f3c 00fa              movew #250,%sp@-
18a0: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
18a4: 486e ffe0              pea %fp@(-32)
18a8: 3f3c 00fb              movew #251,%sp@-
18ac: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
18b0: 486e ffe0              pea %fp@(-32)
18b4: 3f3c 00fc              movew #252,%sp@-
18b8: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
18bc: 486e ffe0              pea %fp@(-32)
18c0: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
18c4: 6700 0006              beqw 0x18cc
18c8: 6000 0136              braw 0x1a00
18cc: 302e 000a              movew %fp@(10),%d0
18d0: 5440                   addqw #2,%d0
18d2: c1fc 0060              mulsw #96,%d0
18d6: 322e 0008              movew %fp@(8),%d1
18da: d041                   addw %d1,%d0
18dc: 7200                   moveq #0,%d1
18de: 41ed d632              lea %a5@(-10702),%a0
18e2: 1230 0000              moveb %a0@(0,%d0:w),%d1
18e6: 3f01                   movew %d1,%sp@-
18e8: 486e ffe0              pea %fp@(-32)
18ec: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
18f0: 486e ffe0              pea %fp@(-32)
18f4: 3f3c 00fd              movew #253,%sp@-
18f8: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
18fc: 486e ffe0              pea %fp@(-32)
1900: 3f3c 00fa              movew #250,%sp@-
1904: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1908: 486e ffe0              pea %fp@(-32)
190c: 3f3c 00fb              movew #251,%sp@-
1910: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1914: 486e ffe0              pea %fp@(-32)
1918: 3f3c 00fc              movew #252,%sp@-
191c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1920: 486e ffe0              pea %fp@(-32)
1924: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
1928: 6700 0006              beqw 0x1930
192c: 6000 00d2              braw 0x1a00
1930: 302e 000a              movew %fp@(10),%d0
1934: c1fc 0060              mulsw #96,%d0
1938: 322e 0008              movew %fp@(8),%d1
193c: 5441                   addqw #2,%d1
193e: d041                   addw %d1,%d0
1940: 7200                   moveq #0,%d1
1942: 41ed d632              lea %a5@(-10702),%a0
1946: 1230 0000              moveb %a0@(0,%d0:w),%d1
194a: 3f01                   movew %d1,%sp@-
194c: 486e ffe0              pea %fp@(-32)
1950: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1954: 486e ffe0              pea %fp@(-32)
1958: 3f3c 00fd              movew #253,%sp@-
195c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1960: 486e ffe0              pea %fp@(-32)
1964: 3f3c 00fa              movew #250,%sp@-
1968: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
196c: 486e ffe0              pea %fp@(-32)
1970: 3f3c 00fb              movew #251,%sp@-
1974: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1978: 486e ffe0              pea %fp@(-32)
197c: 3f3c 00fc              movew #252,%sp@-
1980: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1984: 486e ffe0              pea %fp@(-32)
1988: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
198c: 6700 0006              beqw 0x1994
1990: 6000 006e              braw 0x1a00
1994: 302e 000a              movew %fp@(10),%d0
1998: 5440                   addqw #2,%d0
199a: c1fc 0060              mulsw #96,%d0
199e: 322e 0008              movew %fp@(8),%d1
19a2: 5441                   addqw #2,%d1
19a4: d041                   addw %d1,%d0
19a6: 7200                   moveq #0,%d1
19a8: 41ed d632              lea %a5@(-10702),%a0
19ac: 1230 0000              moveb %a0@(0,%d0:w),%d1
19b0: 3f01                   movew %d1,%sp@-
19b2: 486e ffe0              pea %fp@(-32)
19b6: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
19ba: 486e ffe0              pea %fp@(-32)
19be: 3f3c 00fd              movew #253,%sp@-
19c2: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
19c6: 486e ffe0              pea %fp@(-32)
19ca: 3f3c 00fa              movew #250,%sp@-
19ce: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
19d2: 486e ffe0              pea %fp@(-32)
19d6: 3f3c 00fb              movew #251,%sp@-
19da: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
19de: 486e ffe0              pea %fp@(-32)
19e2: 3f3c 00fc              movew #252,%sp@-
19e6: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
19ea: 486e ffe0              pea %fp@(-32)
19ee: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
19f2: 6700 0006              beqw 0x19fa
19f6: 6000 0008              braw 0x1a00
19fa: 1d7c 0001 000c         moveb #1,%fp@(12)
1a00: 4e5e                   unlk %fp
1a02: 2e9f                   movel %sp@+,%sp@
1a04: 4e75                   rts

; ===== entry JT[111] A5+922 =====
1a06: 4e56 0000              linkw %fp,#0
1a0a: 48e7 0020              moveml %a2,%sp@-
1a0e: 302e 0008              movew %fp@(8),%d0
1a12: c1fc 000e              mulsw #14,%d0
1a16: 45ed b0de              lea %a5@(-20258),%a2
1a1a: 45f2 0000              lea %a2@(0,%d0:w),%a2
1a1e: 3f2a 0006              movew %a2@(6),%sp@-
1a22: 3f2a 0004              movew %a2@(4),%sp@-
1a26: 4267                   clrw %sp@-
1a28: 4ead 038a              jsr %a5@(906)   ; JT[109] -> CODE6:16d8
1a2c: 4212                   clrb %a2@
1a2e: 4cdf 0400              moveml %sp@+,%a2
1a32: 4e5e                   unlk %fp
1a34: 205f                   moveal %sp@+,%a0
1a36: 548f                   addql #2,%sp
1a38: 4ed0                   jmp %a0@
1a3a: 0000 0000              orib #0,%d0

; ===== entry JT[112] A5+930 =====
1a3e: 4e56 ffdc              linkw %fp,#-36
1a42: 302e 0008              movew %fp@(8),%d0
1a46: c1fc 0026              mulsw #38,%d0
1a4a: 41ed a3f4              lea %a5@(-23564),%a0
1a4e: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1a52: 302e 0008              movew %fp@(8),%d0
1a56: c1fc 0026              mulsw #38,%d0
1a5a: 41ed a3f2              lea %a5@(-23566),%a0
1a5e: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1a62: 4267                   clrw %sp@-
1a64: 4ead 038a              jsr %a5@(906)   ; JT[109] -> CODE6:16d8
1a68: 302e 0008              movew %fp@(8),%d0
1a6c: c1fc 0026              mulsw #38,%d0
1a70: 41ed a3f4              lea %a5@(-23564),%a0
1a74: 3230 0000              movew %a0@(0,%d0:w),%d1
1a78: e349                   lslw #1,%d1
1a7a: 41ed ad50              lea %a5@(-21168),%a0
1a7e: 3030 1000              movew %a0@(0,%d1:w),%d0
1a82: e348                   lslw #1,%d0
1a84: 41ed ae10              lea %a5@(-20976),%a0
1a88: 3d70 0000 fffe         movew %a0@(0,%d0:w),%fp@(-2)
1a8e: 302e 0008              movew %fp@(8),%d0
1a92: c1fc 0026              mulsw #38,%d0
1a96: 41ed a3f2              lea %a5@(-23566),%a0
1a9a: 3230 0000              movew %a0@(0,%d0:w),%d1
1a9e: e349                   lslw #1,%d1
1aa0: 41ed ad50              lea %a5@(-21168),%a0
1aa4: 3030 1000              movew %a0@(0,%d1:w),%d0
1aa8: e348                   lslw #1,%d0
1aaa: 41ed ae10              lea %a5@(-20976),%a0
1aae: 3d70 0000 fffc         movew %a0@(0,%d0:w),%fp@(-4)
1ab4: 302e 0008              movew %fp@(8),%d0
1ab8: c1fc 0026              mulsw #38,%d0
1abc: 41ed a3f2              lea %a5@(-23566),%a0
1ac0: 4870 0000              pea %a0@(0,%d0:w)
1ac4: 3f2e fffe              movew %fp@(-2),%sp@-
1ac8: 3f2e fffc              movew %fp@(-4),%sp@-
1acc: a880                   TRAP _SetPt
1ace: 302e fffe              movew %fp@(-2),%d0
1ad2: c1fc 0060              mulsw #96,%d0
1ad6: 322e fffc              movew %fp@(-4),%d1
1ada: d041                   addw %d1,%d0
1adc: 7200                   moveq #0,%d1
1ade: 41ed d632              lea %a5@(-10702),%a0
1ae2: 1230 0000              moveb %a0@(0,%d0:w),%d1
1ae6: 3f01                   movew %d1,%sp@-
1ae8: 486e ffdc              pea %fp@(-36)
1aec: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1af0: 486e ffdc              pea %fp@(-36)
1af4: 3f3c 0020              movew #32,%sp@-
1af8: 3f3c 00e0              movew #224,%sp@-
1afc: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
1b00: 486e ffdc              pea %fp@(-36)
1b04: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
1b08: 6700 0020              beqw 0x1b2a
1b0c: 302e fffe              movew %fp@(-2),%d0
1b10: c1fc 0060              mulsw #96,%d0
1b14: 322e fffc              movew %fp@(-4),%d1
1b18: d041                   addw %d1,%d0
1b1a: 7200                   moveq #0,%d1
1b1c: 41ed d632              lea %a5@(-10702),%a0
1b20: 1230 0000              moveb %a0@(0,%d0:w),%d1
1b24: 3f01                   movew %d1,%sp@-
1b26: 4ead 039a              jsr %a5@(922)   ; JT[111] -> CODE6:1a06
1b2a: 302e fffe              movew %fp@(-2),%d0
1b2e: 5440                   addqw #2,%d0
1b30: e348                   lslw #1,%d0
1b32: 41ed abce              lea %a5@(-21554),%a0
1b36: 3230 0000              movew %a0@(0,%d0:w),%d1
1b3a: c3fc 0060              mulsw #96,%d1
1b3e: 302e fffc              movew %fp@(-4),%d0
1b42: d240                   addw %d0,%d1
1b44: 7000                   moveq #0,%d0
1b46: 41ed d632              lea %a5@(-10702),%a0
1b4a: 1030 1000              moveb %a0@(0,%d1:w),%d0
1b4e: 3f00                   movew %d0,%sp@-
1b50: 486e ffdc              pea %fp@(-36)
1b54: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1b58: 486e ffdc              pea %fp@(-36)
1b5c: 3f3c 0020              movew #32,%sp@-
1b60: 3f3c 00e0              movew #224,%sp@-
1b64: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
1b68: 486e ffdc              pea %fp@(-36)
1b6c: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
1b70: 6700 002c              beqw 0x1b9e
1b74: 302e fffe              movew %fp@(-2),%d0
1b78: 5440                   addqw #2,%d0
1b7a: e348                   lslw #1,%d0
1b7c: 41ed abce              lea %a5@(-21554),%a0
1b80: 3230 0000              movew %a0@(0,%d0:w),%d1
1b84: c3fc 0060              mulsw #96,%d1
1b88: 302e fffc              movew %fp@(-4),%d0
1b8c: d240                   addw %d0,%d1
1b8e: 7000                   moveq #0,%d0
1b90: 41ed d632              lea %a5@(-10702),%a0
1b94: 1030 1000              moveb %a0@(0,%d1:w),%d0
1b98: 3f00                   movew %d0,%sp@-
1b9a: 4ead 039a              jsr %a5@(922)   ; JT[111] -> CODE6:1a06
1b9e: 302e fffe              movew %fp@(-2),%d0
1ba2: c1fc 0060              mulsw #96,%d0
1ba6: 322e fffc              movew %fp@(-4),%d1
1baa: 5441                   addqw #2,%d1
1bac: e349                   lslw #1,%d1
1bae: 41ed abce              lea %a5@(-21554),%a0
1bb2: 3430 1000              movew %a0@(0,%d1:w),%d2
1bb6: d042                   addw %d2,%d0
1bb8: 7200                   moveq #0,%d1
1bba: 41ed d632              lea %a5@(-10702),%a0
1bbe: 1230 0000              moveb %a0@(0,%d0:w),%d1
1bc2: 3f01                   movew %d1,%sp@-
1bc4: 486e ffdc              pea %fp@(-36)
1bc8: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1bcc: 486e ffdc              pea %fp@(-36)
1bd0: 3f3c 0020              movew #32,%sp@-
1bd4: 3f3c 00e0              movew #224,%sp@-
1bd8: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
1bdc: 486e ffdc              pea %fp@(-36)
1be0: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
1be4: 6700 002c              beqw 0x1c12
1be8: 302e fffe              movew %fp@(-2),%d0
1bec: c1fc 0060              mulsw #96,%d0
1bf0: 322e fffc              movew %fp@(-4),%d1
1bf4: 5441                   addqw #2,%d1
1bf6: e349                   lslw #1,%d1
1bf8: 41ed abce              lea %a5@(-21554),%a0
1bfc: 3430 1000              movew %a0@(0,%d1:w),%d2
1c00: d042                   addw %d2,%d0
1c02: 7200                   moveq #0,%d1
1c04: 41ed d632              lea %a5@(-10702),%a0
1c08: 1230 0000              moveb %a0@(0,%d0:w),%d1
1c0c: 3f01                   movew %d1,%sp@-
1c0e: 4ead 039a              jsr %a5@(922)   ; JT[111] -> CODE6:1a06
1c12: 302e fffe              movew %fp@(-2),%d0
1c16: 5440                   addqw #2,%d0
1c18: e348                   lslw #1,%d0
1c1a: 41ed abce              lea %a5@(-21554),%a0
1c1e: 3230 0000              movew %a0@(0,%d0:w),%d1
1c22: c3fc 0060              mulsw #96,%d1
1c26: 302e fffc              movew %fp@(-4),%d0
1c2a: 5440                   addqw #2,%d0
1c2c: e348                   lslw #1,%d0
1c2e: 41ed abce              lea %a5@(-21554),%a0
1c32: 3430 0000              movew %a0@(0,%d0:w),%d2
1c36: d242                   addw %d2,%d1
1c38: 7000                   moveq #0,%d0
1c3a: 41ed d632              lea %a5@(-10702),%a0
1c3e: 1030 1000              moveb %a0@(0,%d1:w),%d0
1c42: 3f00                   movew %d0,%sp@-
1c44: 486e ffdc              pea %fp@(-36)
1c48: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1c4c: 486e ffdc              pea %fp@(-36)
1c50: 3f3c 0020              movew #32,%sp@-
1c54: 3f3c 00e0              movew #224,%sp@-
1c58: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
1c5c: 486e ffdc              pea %fp@(-36)
1c60: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
1c64: 6700 0038              beqw 0x1c9e
1c68: 302e fffe              movew %fp@(-2),%d0
1c6c: 5440                   addqw #2,%d0
1c6e: e348                   lslw #1,%d0
1c70: 41ed abce              lea %a5@(-21554),%a0
1c74: 3230 0000              movew %a0@(0,%d0:w),%d1
1c78: c3fc 0060              mulsw #96,%d1
1c7c: 302e fffc              movew %fp@(-4),%d0
1c80: 5440                   addqw #2,%d0
1c82: e348                   lslw #1,%d0
1c84: 41ed abce              lea %a5@(-21554),%a0
1c88: 3430 0000              movew %a0@(0,%d0:w),%d2
1c8c: d242                   addw %d2,%d1
1c8e: 7000                   moveq #0,%d0
1c90: 41ed d632              lea %a5@(-10702),%a0
1c94: 1030 1000              moveb %a0@(0,%d1:w),%d0
1c98: 3f00                   movew %d0,%sp@-
1c9a: 4ead 039a              jsr %a5@(922)   ; JT[111] -> CODE6:1a06
1c9e: 3f2e fffe              movew %fp@(-2),%sp@-
1ca2: 3f2e fffc              movew %fp@(-4),%sp@-
1ca6: 302e 0008              movew %fp@(8),%d0
1caa: 0640 00fd              addiw #253,%d0
1cae: 3f00                   movew %d0,%sp@-
1cb0: 4ead 038a              jsr %a5@(906)   ; JT[109] -> CODE6:16d8
1cb4: 4e5e                   unlk %fp
1cb6: 205f                   moveal %sp@+,%a0
1cb8: 548f                   addql #2,%sp
1cba: 4ed0                   jmp %a0@

; ===== entry JT[113] A5+938 =====
1cbc: 4e56 ffda              linkw %fp,#-38
1cc0: 48e7 1000              moveml %d3,%sp@-
1cc4: 1d7c 0003 ffff         moveb #3,%fp@(-1)
1cca: 7003                   moveq #3,%d0
1ccc: 906e 0008              subw %fp@(8),%d0
1cd0: c1fc 0026              mulsw #38,%d0
1cd4: 41ed a3f4              lea %a5@(-23564),%a0
1cd8: 3d70 0000 fffc         movew %a0@(0,%d0:w),%fp@(-4)
1cde: 7003                   moveq #3,%d0
1ce0: 906e 0008              subw %fp@(8),%d0
1ce4: c1fc 0026              mulsw #38,%d0
1ce8: 41ed a3f2              lea %a5@(-23566),%a0
1cec: 3d70 0000 fffa         movew %a0@(0,%d0:w),%fp@(-6)
1cf2: 102e ffff              moveb %fp@(-1),%d0
1cf6: 4880                   extw %d0
1cf8: 41ed bd94              lea %a5@(-17004),%a0
1cfc: 1d70 0000 ffff         moveb %a0@(0,%d0:w),%fp@(-1)
1d02: 0c2e 0003 ffff         cmpib #3,%fp@(-1)
1d08: 57c0                   seq %d0
1d0a: 4400                   negb %d0
1d0c: 558f                   subql #2,%sp
1d0e: 122e ffff              moveb %fp@(-1),%d1
1d12: 4881                   extw %d1
1d14: e549                   lslw #2,%d1
1d16: 41ed af0a              lea %a5@(-20726),%a0
1d1a: 3430 1000              movew %a0@(0,%d1:w),%d2
1d1e: c5fc 0003              mulsw #3,%d2
1d22: d46e fffc              addw %fp@(-4),%d2
1d26: e34a                   lslw #1,%d2
1d28: 41ed abce              lea %a5@(-21554),%a0
1d2c: 3f30 2000              movew %a0@(0,%d2:w),%sp@-
1d30: 122e ffff              moveb %fp@(-1),%d1
1d34: 4881                   extw %d1
1d36: e549                   lslw #2,%d1
1d38: 41ed af08              lea %a5@(-20728),%a0
1d3c: 3430 1000              movew %a0@(0,%d1:w),%d2
1d40: c5fc 0003              mulsw #3,%d2
1d44: d46e fffa              addw %fp@(-6),%d2
1d48: e34a                   lslw #1,%d2
1d4a: 41ed abce              lea %a5@(-21554),%a0
1d4e: 3f30 2000              movew %a0@(0,%d2:w),%sp@-
1d52: 2600                   movel %d0,%d3
1d54: 4ead 0392              jsr %a5@(914)   ; JT[110] -> CODE6:1862
1d58: 861f                   orb %sp@+,%d3
1d5a: 6700 ff96              beqw 0x1cf2
1d5e: 102e ffff              moveb %fp@(-1),%d0
1d62: 4880                   extw %d0
1d64: e548                   lslw #2,%d0
1d66: 41ed af0a              lea %a5@(-20726),%a0
1d6a: 3230 0000              movew %a0@(0,%d0:w),%d1
1d6e: c3fc 0003              mulsw #3,%d1
1d72: d26e fffc              addw %fp@(-4),%d1
1d76: e349                   lslw #1,%d1
1d78: 41ed abce              lea %a5@(-21554),%a0
1d7c: 3d70 1000 fffc         movew %a0@(0,%d1:w),%fp@(-4)
1d82: 102e ffff              moveb %fp@(-1),%d0
1d86: 4880                   extw %d0
1d88: e548                   lslw #2,%d0
1d8a: 41ed af08              lea %a5@(-20728),%a0
1d8e: 3230 0000              movew %a0@(0,%d0:w),%d1
1d92: c3fc 0003              mulsw #3,%d1
1d96: d26e fffa              addw %fp@(-6),%d1
1d9a: e349                   lslw #1,%d1
1d9c: 41ed abce              lea %a5@(-21554),%a0
1da0: 3d70 1000 fffa         movew %a0@(0,%d1:w),%fp@(-6)
1da6: 302e 0008              movew %fp@(8),%d0
1daa: c1fc 0026              mulsw #38,%d0
1dae: 41ed a3f2              lea %a5@(-23566),%a0
1db2: 4870 0000              pea %a0@(0,%d0:w)
1db6: 3f2e fffc              movew %fp@(-4),%sp@-
1dba: 3f2e fffa              movew %fp@(-6),%sp@-
1dbe: a880                   TRAP _SetPt
1dc0: 302e fffc              movew %fp@(-4),%d0
1dc4: c1fc 0060              mulsw #96,%d0
1dc8: 322e fffa              movew %fp@(-6),%d1
1dcc: d041                   addw %d1,%d0
1dce: 7200                   moveq #0,%d1
1dd0: 41ed d632              lea %a5@(-10702),%a0
1dd4: 1230 0000              moveb %a0@(0,%d0:w),%d1
1dd8: 3f01                   movew %d1,%sp@-
1dda: 486e ffda              pea %fp@(-38)
1dde: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1de2: 486e ffda              pea %fp@(-38)
1de6: 3f3c 0020              movew #32,%sp@-
1dea: 3f3c 00e0              movew #224,%sp@-
1dee: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
1df2: 486e ffda              pea %fp@(-38)
1df6: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
1dfa: 6700 0020              beqw 0x1e1c
1dfe: 302e fffc              movew %fp@(-4),%d0
1e02: c1fc 0060              mulsw #96,%d0
1e06: 322e fffa              movew %fp@(-6),%d1
1e0a: d041                   addw %d1,%d0
1e0c: 7200                   moveq #0,%d1
1e0e: 41ed d632              lea %a5@(-10702),%a0
1e12: 1230 0000              moveb %a0@(0,%d0:w),%d1
1e16: 3f01                   movew %d1,%sp@-
1e18: 4ead 039a              jsr %a5@(922)   ; JT[111] -> CODE6:1a06
1e1c: 302e fffc              movew %fp@(-4),%d0
1e20: 5440                   addqw #2,%d0
1e22: e348                   lslw #1,%d0
1e24: 41ed abce              lea %a5@(-21554),%a0
1e28: 3230 0000              movew %a0@(0,%d0:w),%d1
1e2c: c3fc 0060              mulsw #96,%d1
1e30: 302e fffa              movew %fp@(-6),%d0
1e34: d240                   addw %d0,%d1
1e36: 7000                   moveq #0,%d0
1e38: 41ed d632              lea %a5@(-10702),%a0
1e3c: 1030 1000              moveb %a0@(0,%d1:w),%d0
1e40: 3f00                   movew %d0,%sp@-
1e42: 486e ffda              pea %fp@(-38)
1e46: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1e4a: 486e ffda              pea %fp@(-38)
1e4e: 3f3c 0020              movew #32,%sp@-
1e52: 3f3c 00e0              movew #224,%sp@-
1e56: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
1e5a: 486e ffda              pea %fp@(-38)
1e5e: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
1e62: 6700 002c              beqw 0x1e90
1e66: 302e fffc              movew %fp@(-4),%d0
1e6a: 5440                   addqw #2,%d0
1e6c: e348                   lslw #1,%d0
1e6e: 41ed abce              lea %a5@(-21554),%a0
1e72: 3230 0000              movew %a0@(0,%d0:w),%d1
1e76: c3fc 0060              mulsw #96,%d1
1e7a: 302e fffa              movew %fp@(-6),%d0
1e7e: d240                   addw %d0,%d1
1e80: 7000                   moveq #0,%d0
1e82: 41ed d632              lea %a5@(-10702),%a0
1e86: 1030 1000              moveb %a0@(0,%d1:w),%d0
1e8a: 3f00                   movew %d0,%sp@-
1e8c: 4ead 039a              jsr %a5@(922)   ; JT[111] -> CODE6:1a06
1e90: 302e fffc              movew %fp@(-4),%d0
1e94: c1fc 0060              mulsw #96,%d0
1e98: 322e fffa              movew %fp@(-6),%d1
1e9c: 5441                   addqw #2,%d1
1e9e: e349                   lslw #1,%d1
1ea0: 41ed abce              lea %a5@(-21554),%a0
1ea4: 3430 1000              movew %a0@(0,%d1:w),%d2
1ea8: d042                   addw %d2,%d0
1eaa: 7200                   moveq #0,%d1
1eac: 41ed d632              lea %a5@(-10702),%a0
1eb0: 1230 0000              moveb %a0@(0,%d0:w),%d1
1eb4: 3f01                   movew %d1,%sp@-
1eb6: 486e ffda              pea %fp@(-38)
1eba: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1ebe: 486e ffda              pea %fp@(-38)
1ec2: 3f3c 0020              movew #32,%sp@-
1ec6: 3f3c 00e0              movew #224,%sp@-
1eca: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
1ece: 486e ffda              pea %fp@(-38)
1ed2: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
1ed6: 6700 002c              beqw 0x1f04
1eda: 302e fffc              movew %fp@(-4),%d0
1ede: c1fc 0060              mulsw #96,%d0
1ee2: 322e fffa              movew %fp@(-6),%d1
1ee6: 5441                   addqw #2,%d1
1ee8: e349                   lslw #1,%d1
1eea: 41ed abce              lea %a5@(-21554),%a0
1eee: 3430 1000              movew %a0@(0,%d1:w),%d2
1ef2: d042                   addw %d2,%d0
1ef4: 7200                   moveq #0,%d1
1ef6: 41ed d632              lea %a5@(-10702),%a0
1efa: 1230 0000              moveb %a0@(0,%d0:w),%d1
1efe: 3f01                   movew %d1,%sp@-
1f00: 4ead 039a              jsr %a5@(922)   ; JT[111] -> CODE6:1a06
1f04: 302e fffc              movew %fp@(-4),%d0
1f08: 5440                   addqw #2,%d0
1f0a: e348                   lslw #1,%d0
1f0c: 41ed abce              lea %a5@(-21554),%a0
1f10: 3230 0000              movew %a0@(0,%d0:w),%d1
1f14: c3fc 0060              mulsw #96,%d1
1f18: 302e fffa              movew %fp@(-6),%d0
1f1c: 5440                   addqw #2,%d0
1f1e: e348                   lslw #1,%d0
1f20: 41ed abce              lea %a5@(-21554),%a0
1f24: 3430 0000              movew %a0@(0,%d0:w),%d2
1f28: d242                   addw %d2,%d1
1f2a: 7000                   moveq #0,%d0
1f2c: 41ed d632              lea %a5@(-10702),%a0
1f30: 1030 1000              moveb %a0@(0,%d1:w),%d0
1f34: 3f00                   movew %d0,%sp@-
1f36: 486e ffda              pea %fp@(-38)
1f3a: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1f3e: 486e ffda              pea %fp@(-38)
1f42: 3f3c 0020              movew #32,%sp@-
1f46: 3f3c 00e0              movew #224,%sp@-
1f4a: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
1f4e: 486e ffda              pea %fp@(-38)
1f52: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
1f56: 6700 0038              beqw 0x1f90
1f5a: 302e fffc              movew %fp@(-4),%d0
1f5e: 5440                   addqw #2,%d0
1f60: e348                   lslw #1,%d0
1f62: 41ed abce              lea %a5@(-21554),%a0
1f66: 3230 0000              movew %a0@(0,%d0:w),%d1
1f6a: c3fc 0060              mulsw #96,%d1
1f6e: 302e fffa              movew %fp@(-6),%d0
1f72: 5440                   addqw #2,%d0
1f74: e348                   lslw #1,%d0
1f76: 41ed abce              lea %a5@(-21554),%a0
1f7a: 3430 0000              movew %a0@(0,%d0:w),%d2
1f7e: d242                   addw %d2,%d1
1f80: 7000                   moveq #0,%d0
1f82: 41ed d632              lea %a5@(-10702),%a0
1f86: 1030 1000              moveb %a0@(0,%d1:w),%d0
1f8a: 3f00                   movew %d0,%sp@-
1f8c: 4ead 039a              jsr %a5@(922)   ; JT[111] -> CODE6:1a06
1f90: 3f2e fffc              movew %fp@(-4),%sp@-
1f94: 3f2e fffa              movew %fp@(-6),%sp@-
1f98: 302e 0008              movew %fp@(8),%d0
1f9c: 0640 00fd              addiw #253,%d0
1fa0: 3f00                   movew %d0,%sp@-
1fa2: 4ead 038a              jsr %a5@(906)   ; JT[109] -> CODE6:16d8
1fa6: 4cdf 0008              moveml %sp@+,%d3
1faa: 4e5e                   unlk %fp
1fac: 205f                   moveal %sp@+,%a0
1fae: 548f                   addql #2,%sp
1fb0: 4ed0                   jmp %a0@

; ===== entry JT[114] A5+946 =====
1fb2: 4e56 fffe              linkw %fp,#-2
1fb6: 48e7 0020              moveml %a2,%sp@-
1fba: 4ead 0322              jsr %a5@(802)   ; JT[96] -> CODE6:0018
1fbe: 1b7c 0006 aaff         moveb #6,%a5@(-21761)
1fc4: 598f                   subql #4,%sp
1fc6: 3f3c 0002              movew #2,%sp@-
1fca: a949                   TRAP _GetMHandle
1fcc: 3f3c 0002              movew #2,%sp@-
1fd0: a93a                   TRAP _DisableItem
1fd2: 4a2d a401              tstb %a5@(-23551)
1fd6: 6600 0058              bnew 0x2030
1fda: 45ed a3fe              lea %a5@(-23554),%a2
1fde: 0c2d 0004 a1ea         cmpib #4,%a5@(-24086)
1fe4: 6600 0016              bnew 0x1ffc
1fe8: 102d a1e9              moveb %a5@(-24087),%d0
1fec: 4880                   extw %d0
1fee: 5240                   addqw #1,%d0
1ff0: 48c0                   extl %d0
1ff2: 81fc 0004              divsw #4,%d0
1ff6: 4840                   swap %d0
1ff8: 1b40 a1ea              moveb %d0,%a5@(-24086)
1ffc: 3f3c 0001              movew #1,%sp@-
2000: 4ead 0382              jsr %a5@(898)   ; JT[108] -> CODE6:0fb8
2004: 1b7c 0001 a207         moveb #1,%a5@(-24057)
200a: 157c 0001 0003         moveb #1,%a2@(3)
2010: 157c 0001 0001         moveb #1,%a2@(1)
2016: 156d a426 0002         moveb %a5@(-23514),%a2@(2)
201c: 3f3c 0002              movew #2,%sp@-
2020: 4ead 03a2              jsr %a5@(930)   ; JT[112] -> CODE6:1a3e
2024: 3f3c 0001              movew #1,%sp@-
2028: 4ead 03aa              jsr %a5@(938)   ; JT[113] -> CODE6:1cbc
202c: 6000 0054              braw 0x2082
2030: 45ed a424              lea %a5@(-23516),%a2
2034: 0c2d 0004 a1ea         cmpib #4,%a5@(-24086)
203a: 6600 0016              bnew 0x2052
203e: 102d a1e9              moveb %a5@(-24087),%d0
2042: 4880                   extw %d0
2044: 5240                   addqw #1,%d0
2046: 48c0                   extl %d0
2048: 81fc 0004              divsw #4,%d0
204c: 4840                   swap %d0
204e: 1b40 a1ea              moveb %d0,%a5@(-24086)
2052: 3f3c 0002              movew #2,%sp@-
2056: 4ead 0382              jsr %a5@(898)   ; JT[108] -> CODE6:0fb8
205a: 1b7c 0001 a206         moveb #1,%a5@(-24058)
2060: 157c 0001 0003         moveb #1,%a2@(3)
2066: 157c 0001 0001         moveb #1,%a2@(1)
206c: 156d a400 0002         moveb %a5@(-23552),%a2@(2)
2072: 3f3c 0001              movew #1,%sp@-
2076: 4ead 03a2              jsr %a5@(930)   ; JT[112] -> CODE6:1a3e
207a: 3f3c 0002              movew #2,%sp@-
207e: 4ead 03aa              jsr %a5@(938)   ; JT[113] -> CODE6:1cbc
2082: 1b7c 0001 a1f1         moveb #1,%a5@(-24079)
2088: 4a2d a1ea              tstb %a5@(-24086)
208c: 57c0                   seq %d0
208e: 4400                   negb %d0
2090: 4a2d a401              tstb %a5@(-23551)
2094: 56c1                   sne %d1
2096: 4401                   negb %d1
2098: c001                   andb %d1,%d0
209a: 4a2d a1e9              tstb %a5@(-24087)
209e: 57c1                   seq %d1
20a0: 4401                   negb %d1
20a2: 4a2d a427              tstb %a5@(-23513)
20a6: 56c2                   sne %d2
20a8: 4402                   negb %d2
20aa: c202                   andb %d2,%d1
20ac: 8001                   orb %d1,%d0
20ae: 1b40 a1e8              moveb %d0,%a5@(-24088)
20b2: 4cdf 0400              moveml %sp@+,%a2
20b6: 4e5e                   unlk %fp
20b8: 4e75                   rts

; ===== entry JT[115] A5+954 =====
20ba: 4e56 fffc              linkw %fp,#-4
20be: 48e7 0020              moveml %a2,%sp@-
20c2: 4ead 0322              jsr %a5@(802)   ; JT[96] -> CODE6:0018
20c6: 422d aaff              clrb %a5@(-21761)
20ca: 422d a207              clrb %a5@(-24057)
20ce: 422d a206              clrb %a5@(-24058)
20d2: 598f                   subql #4,%sp
20d4: 3f3c 0002              movew #2,%sp@-
20d8: a949                   TRAP _GetMHandle
20da: 3f3c 0001              movew #1,%sp@-
20de: a939                   TRAP _EnableItem
20e0: 598f                   subql #4,%sp
20e2: 3f3c 0002              movew #2,%sp@-
20e6: a949                   TRAP _GetMHandle
20e8: 3f3c 0006              movew #6,%sp@-
20ec: a939                   TRAP _EnableItem
20ee: 3f3c 0001              movew #1,%sp@-
20f2: 4ead 0382              jsr %a5@(898)   ; JT[108] -> CODE6:0fb8
20f6: 4a2d a1f1              tstb %a5@(-24079)
20fa: 6700 001c              beqw 0x2118
20fe: 3f3c 0002              movew #2,%sp@-
2102: 4ead 0382              jsr %a5@(898)   ; JT[108] -> CODE6:0fb8
2106: 598f                   subql #4,%sp
2108: 3f3c 0002              movew #2,%sp@-
210c: a949                   TRAP _GetMHandle
210e: 3f3c 0002              movew #2,%sp@-
2112: a93a                   TRAP _DisableItem
2114: 6000 001c              braw 0x2132
2118: 45ed a424              lea %a5@(-23516),%a2
211c: 422a 0003              clrb %a2@(3)
2120: 42aa 0022              clrl %a2@(34)
2124: 42aa 001e              clrl %a2@(30)
2128: 3b7c ffff a1f8         movew #-1,%a5@(-24072)
212e: 422d a204              clrb %a5@(-24060)
2132: 4a2d a1ea              tstb %a5@(-24086)
2136: 57c0                   seq %d0
2138: 4400                   negb %d0
213a: 4a2d a401              tstb %a5@(-23551)
213e: 56c1                   sne %d1
2140: 4401                   negb %d1
2142: c001                   andb %d1,%d0
2144: 4a2d a1e9              tstb %a5@(-24087)
2148: 57c1                   seq %d1
214a: 4401                   negb %d1
214c: 4a2d a427              tstb %a5@(-23513)
2150: 56c2                   sne %d2
2152: 4402                   negb %d2
2154: c202                   andb %d2,%d1
2156: 8001                   orb %d1,%d0
2158: 1b40 a1e8              moveb %d0,%a5@(-24088)
215c: 2f07                   movel %d7,%sp@-
215e: 7001                   moveq #1,%d0
2160: 7e75                   moveq #117,%d7
2162: 9e40                   subw %d0,%d7
2164: 6d00 001e              bltw 0x2184
2168: 3d40 fffc              movew %d0,%fp@(-4)
216c: 302e fffc              movew %fp@(-4),%d0
2170: e348                   lslw #1,%d0
2172: 43ed af3a              lea %a5@(-20678),%a1
2176: 33ae fffc 0000         movew %fp@(-4),%a1@(0,%d0:w)
217c: 526e fffc              addqw #1,%fp@(-4)
2180: 51cf ffea              dbf %d7,0x216c
2184: 2e1f                   movel %sp@+,%d7
2186: 2f07                   movel %d7,%sp@-
2188: 7000                   moveq #0,%d0
218a: 3e3c 03ff              movew #1023,%d7
218e: 9e40                   subw %d0,%d7
2190: 6d00 0042              bltw 0x21d4
2194: 3d40 fffc              movew %d0,%fp@(-4)
2198: 558f                   subql #2,%sp
219a: a861                   TRAP _Random
219c: 301f                   movew %sp@+,%d0
219e: 4a40                   tstw %d0
21a0: 6a02                   bpls 0x21a4
21a2: 4440                   negw %d0
21a4: 48c0                   extl %d0
21a6: 81fc 006e              divsw #110,%d0
21aa: 4840                   swap %d0
21ac: 5040                   addqw #8,%d0
21ae: 3f00                   movew %d0,%sp@-
21b0: 558f                   subql #2,%sp
21b2: a861                   TRAP _Random
21b4: 301f                   movew %sp@+,%d0
21b6: 4a40                   tstw %d0
21b8: 6a02                   bpls 0x21bc
21ba: 4440                   negw %d0
21bc: 48c0                   extl %d0
21be: 81fc 006e              divsw #110,%d0
21c2: 4840                   swap %d0
21c4: 5040                   addqw #8,%d0
21c6: 3f00                   movew %d0,%sp@-
21c8: 4ead 037a              jsr %a5@(890)   ; JT[107] -> CODE6:0f70
21cc: 526e fffc              addqw #1,%fp@(-4)
21d0: 51cf ffc6              dbf %d7,0x2198
21d4: 2e1f                   movel %sp@+,%d7
21d6: 4cdf 0400              moveml %sp@+,%a2
21da: 4e5e                   unlk %fp
21dc: 4e75                   rts
21de: 0000 0000              orib #0,%d0

; ===== entry JT[117] A5+970 =====
21e2: 4e56 ffdc              linkw %fp,#-36
21e6: 2d6e 0010 fffc         movel %fp@(16),%fp@(-4)
21ec: 558f                   subql #2,%sp
21ee: 206e 0008              moveal %fp@(8),%a0
21f2: 3f28 ff9c              movew %a0@(-100),%sp@-
21f6: 486e fffc              pea %fp@(-4)
21fa: 2f2e 000c              movel %fp@(12),%sp@-
21fe: 4ead 00b2              jsr %a5@(178)   ; JT[18] -> CODE1:13ce
2202: 226e 0008              moveal %fp@(8),%a1
2206: 335f ff98              movew %sp@+,%a1@(-104)
220a: 206e 0008              moveal %fp@(8),%a0
220e: 3028 ff98              movew %a0@(-104),%d0
2212: 4640                   notw %d0
2214: 3f00                   movew %d0,%sp@-
2216: 486e ffdc              pea %fp@(-36)
221a: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
221e: 486e ffdc              pea %fp@(-36)
2222: 4267                   clrw %sp@-
2224: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
2228: 486e ffdc              pea %fp@(-36)
222c: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
2230: 6700 0026              beqw 0x2258
2234: 3f3c 0001              movew #1,%sp@-
2238: a9c8                   TRAP _SysBeep
223a: 558f                   subql #2,%sp
223c: 206e 0008              moveal %fp@(8),%a0
2240: 3f28 ff9c              movew %a0@(-100),%sp@-
2244: 4ead 00aa              jsr %a5@(170)   ; JT[17] -> CODE1:13b2
2248: 226e 0008              moveal %fp@(8),%a1
224c: 335f ff98              movew %sp@+,%a1@(-104)
2250: 422e 0014              clrb %fp@(20)
2254: 6000 0008              braw 0x225e
2258: 1d7c 0001 0014         moveb #1,%fp@(20)
225e: 4e5e                   unlk %fp
2260: 205f                   moveal %sp@+,%a0
2262: 4fef 000c              lea %sp@(12),%sp
2266: 4ed0                   jmp %a0@
2268: 0000 0000              orib #0,%d0

; ===== entry JT[116] A5+962 =====
226c: 4e56 fe76              linkw %fp,#-394
2270: 4ead 0322              jsr %a5@(802)   ; JT[96] -> CODE6:0018
2274: 3d7c 0032 fffc         movew #50,%fp@(-4)
227a: 3d7c 0032 fffe         movew #50,%fp@(-2)
2280: 3d7c 0001 ff9a         movew #1,%fp@(-102)
2286: 2d7c 474e 5347         movel #1196315463,%fp@(-20)  [+ffec]
228e: 2f2e fffc              movel %fp@(-4),%sp@-
2292: 487a 0520              pea %pc@(0x27b4)
2296: 42a7                   clrl %sp@-
2298: 3f2e ff9a              movew %fp@(-102),%sp@-
229c: 486e ffec              pea %fp@(-20)
22a0: 42a7                   clrl %sp@-
22a2: 486e ffa2              pea %fp@(-94)
22a6: 4ead 003a              jsr %a5@(58)   ; JT[3] -> CODE1:20c0
22aa: 4ead 0172              jsr %a5@(370)   ; JT[42] -> CODE2:2f1c
22ae: 4a2e ffa2              tstb %fp@(-94)
22b2: 6600 0006              bnew 0x22ba
22b6: 6000 04f8              braw 0x27b0
22ba: 486e ffac              pea %fp@(-84)
22be: 486d fe32              pea %a5@(-462)
22c2: 3f3c 00ff              movew #255,%sp@-
22c6: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:011a
22ca: 558f                   subql #2,%sp
22cc: 486e ffac              pea %fp@(-84)
22d0: 3f2e ffa8              movew %fp@(-88),%sp@-
22d4: 486e ff9c              pea %fp@(-100)
22d8: 4ead 00a2              jsr %a5@(162)   ; JT[16] -> CODE1:1378
22dc: 3d5f ff98              movew %sp@+,%fp@(-104)
22e0: 302e ff98              movew %fp@(-104),%d0
22e4: 4640                   notw %d0
22e6: 3f00                   movew %d0,%sp@-
22e8: 486e fe76              pea %fp@(-394)
22ec: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
22f0: 486e fe76              pea %fp@(-394)
22f4: 4267                   clrw %sp@-
22f6: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
22fa: 486e fe76              pea %fp@(-394)
22fe: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
2302: 6700 000c              beqw 0x2310
2306: 3f3c 0001              movew #1,%sp@-
230a: a9c8                   TRAP _SysBeep
230c: 6000 04a2              braw 0x27b0
2310: 558f                   subql #2,%sp
2312: 3f2e ff9c              movew %fp@(-100),%sp@-
2316: 3f3c 0001              movew #1,%sp@-
231a: 42a7                   clrl %sp@-
231c: 4ead 00ea              jsr %a5@(234)   ; JT[25] -> CODE1:17bc
2320: 3d5f ff98              movew %sp@+,%fp@(-104)
2324: 302e ff98              movew %fp@(-104),%d0
2328: 4640                   notw %d0
232a: 3f00                   movew %d0,%sp@-
232c: 486e fe76              pea %fp@(-394)
2330: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
2334: 486e fe76              pea %fp@(-394)
2338: 4267                   clrw %sp@-
233a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
233e: 486e fe76              pea %fp@(-394)
2342: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
2346: 6700 000c              beqw 0x2354
234a: 3f3c 0001              movew #1,%sp@-
234e: a9c8                   TRAP _SysBeep
2350: 6000 045e              braw 0x27b0
2354: 558f                   subql #2,%sp
2356: 2f3c 0000 0400         movel #1024,%sp@-
235c: 486d fa32              pea %a5@(-1486)
2360: 2f0e                   movel %fp,%sp@-
2362: 4ead 03ca              jsr %a5@(970)   ; JT[117] -> CODE6:21e2
2366: 4a1f                   tstb %sp@+
2368: 6600 0006              bnew 0x2370
236c: 6000 0442              braw 0x27b0
2370: 558f                   subql #2,%sp
2372: 2f3c 0000 2400         movel #9216,%sp@-
2378: 486d d632              pea %a5@(-10702)
237c: 2f0e                   movel %fp,%sp@-
237e: 4ead 03ca              jsr %a5@(970)   ; JT[117] -> CODE6:21e2
2382: 4a1f                   tstb %sp@+
2384: 6600 0006              bnew 0x238c
2388: 6000 0426              braw 0x27b0
238c: 558f                   subql #2,%sp
238e: 2f3c 0000 0c40         movel #3136,%sp@-
2394: 486d b0ec              pea %a5@(-20244)
2398: 2f0e                   movel %fp,%sp@-
239a: 4ead 03ca              jsr %a5@(970)   ; JT[117] -> CODE6:21e2
239e: 4a1f                   tstb %sp@+
23a0: 6600 0006              bnew 0x23a8
23a4: 6000 040a              braw 0x27b0
23a8: 558f                   subql #2,%sp
23aa: 2f3c 0000 004c         movel #76,%sp@-
23b0: 486d a3fe              pea %a5@(-23554)
23b4: 2f0e                   movel %fp,%sp@-
23b6: 4ead 03ca              jsr %a5@(970)   ; JT[117] -> CODE6:21e2
23ba: 4a1f                   tstb %sp@+
23bc: 6600 0006              bnew 0x23c4
23c0: 6000 03ee              braw 0x27b0
23c4: 558f                   subql #2,%sp
23c6: 2f3c 0000 00c0         movel #192,%sp@-
23cc: 486d b02c              pea %a5@(-20436)
23d0: 2f0e                   movel %fp,%sp@-
23d2: 4ead 03ca              jsr %a5@(970)   ; JT[117] -> CODE6:21e2
23d6: 4a1f                   tstb %sp@+
23d8: 6600 0006              bnew 0x23e0
23dc: 6000 03d2              braw 0x27b0
23e0: 558f                   subql #2,%sp
23e2: 2f3c 0000 00f0         movel #240,%sp@-
23e8: 486d af3c              pea %a5@(-20676)
23ec: 2f0e                   movel %fp,%sp@-
23ee: 4ead 03ca              jsr %a5@(970)   ; JT[117] -> CODE6:21e2
23f2: 4a1f                   tstb %sp@+
23f4: 6600 0006              bnew 0x23fc
23f8: 6000 03b6              braw 0x27b0
23fc: 558f                   subql #2,%sp
23fe: 2f3c 0000 0004         movel #4,%sp@-
2404: 486d ab06              pea %a5@(-21754)
2408: 2f0e                   movel %fp,%sp@-
240a: 4ead 03ca              jsr %a5@(970)   ; JT[117] -> CODE6:21e2
240e: 4a1f                   tstb %sp@+
2410: 6600 0006              bnew 0x2418
2414: 6000 039a              braw 0x27b0
2418: 558f                   subql #2,%sp
241a: 2f3c 0000 0001         movel #1,%sp@-
2420: 486d ab05              pea %a5@(-21755)
2424: 2f0e                   movel %fp,%sp@-
2426: 4ead 03ca              jsr %a5@(970)   ; JT[117] -> CODE6:21e2
242a: 4a1f                   tstb %sp@+
242c: 6600 0006              bnew 0x2434
2430: 6000 037e              braw 0x27b0
2434: 558f                   subql #2,%sp
2436: 2f3c 0000 0001         movel #1,%sp@-
243c: 486d ab04              pea %a5@(-21756)
2440: 2f0e                   movel %fp,%sp@-
2442: 4ead 03ca              jsr %a5@(970)   ; JT[117] -> CODE6:21e2
2446: 4a1f                   tstb %sp@+
2448: 6600 0006              bnew 0x2450
244c: 6000 0362              braw 0x27b0
2450: 558f                   subql #2,%sp
2452: 2f3c 0000 0004         movel #4,%sp@-
2458: 486d ab00              pea %a5@(-21760)
245c: 2f0e                   movel %fp,%sp@-
245e: 4ead 03ca              jsr %a5@(970)   ; JT[117] -> CODE6:21e2
2462: 4a1f                   tstb %sp@+
2464: 6600 0006              bnew 0x246c
2468: 6000 0346              braw 0x27b0
246c: 558f                   subql #2,%sp
246e: 2f3c 0000 0001         movel #1,%sp@-
2474: 486d a211              pea %a5@(-24047)
2478: 2f0e                   movel %fp,%sp@-
247a: 4ead 03ca              jsr %a5@(970)   ; JT[117] -> CODE6:21e2
247e: 4a1f                   tstb %sp@+
2480: 6600 0006              bnew 0x2488
2484: 6000 032a              braw 0x27b0
2488: 558f                   subql #2,%sp
248a: 2f3c 0000 0002         movel #2,%sp@-
2490: 486d a20e              pea %a5@(-24050)
2494: 2f0e                   movel %fp,%sp@-
2496: 4ead 03ca              jsr %a5@(970)   ; JT[117] -> CODE6:21e2
249a: 4a1f                   tstb %sp@+
249c: 6600 0006              bnew 0x24a4
24a0: 6000 030e              braw 0x27b0
24a4: 558f                   subql #2,%sp
24a6: 2f3c 0000 0002         movel #2,%sp@-
24ac: 486d a20c              pea %a5@(-24052)
24b0: 2f0e                   movel %fp,%sp@-
24b2: 4ead 03ca              jsr %a5@(970)   ; JT[117] -> CODE6:21e2
24b6: 4a1f                   tstb %sp@+
24b8: 6600 0006              bnew 0x24c0
24bc: 6000 02f2              braw 0x27b0
24c0: 558f                   subql #2,%sp
24c2: 2f3c 0000 0002         movel #2,%sp@-
24c8: 486d a20a              pea %a5@(-24054)
24cc: 2f0e                   movel %fp,%sp@-
24ce: 4ead 03ca              jsr %a5@(970)   ; JT[117] -> CODE6:21e2
24d2: 4a1f                   tstb %sp@+
24d4: 6600 0006              bnew 0x24dc
24d8: 6000 02d6              braw 0x27b0
24dc: 558f                   subql #2,%sp
24de: 2f3c 0000 0001         movel #1,%sp@-
24e4: 486d a209              pea %a5@(-24055)
24e8: 2f0e                   movel %fp,%sp@-
24ea: 4ead 03ca              jsr %a5@(970)   ; JT[117] -> CODE6:21e2
24ee: 4a1f                   tstb %sp@+
24f0: 6600 0006              bnew 0x24f8
24f4: 6000 02ba              braw 0x27b0
24f8: 558f                   subql #2,%sp
24fa: 2f3c 0000 0001         movel #1,%sp@-
2500: 486d a208              pea %a5@(-24056)
2504: 2f0e                   movel %fp,%sp@-
2506: 4ead 03ca              jsr %a5@(970)   ; JT[117] -> CODE6:21e2
250a: 4a1f                   tstb %sp@+
250c: 6600 0006              bnew 0x2514
2510: 6000 029e              braw 0x27b0
2514: 558f                   subql #2,%sp
2516: 2f3c 0000 0001         movel #1,%sp@-
251c: 486d a207              pea %a5@(-24057)
2520: 2f0e                   movel %fp,%sp@-
2522: 4ead 03ca              jsr %a5@(970)   ; JT[117] -> CODE6:21e2
2526: 4a1f                   tstb %sp@+
2528: 6600 0006              bnew 0x2530
252c: 6000 0282              braw 0x27b0
2530: 558f                   subql #2,%sp
2532: 2f3c 0000 0001         movel #1,%sp@-
2538: 486d a206              pea %a5@(-24058)
253c: 2f0e                   movel %fp,%sp@-
253e: 4ead 03ca              jsr %a5@(970)   ; JT[117] -> CODE6:21e2
2542: 4a1f                   tstb %sp@+
2544: 6600 0006              bnew 0x254c
2548: 6000 0266              braw 0x27b0
254c: 558f                   subql #2,%sp
254e: 2f3c 0000 0001         movel #1,%sp@-
2554: 486d a1ea              pea %a5@(-24086)
2558: 2f0e                   movel %fp,%sp@-
255a: 4ead 03ca              jsr %a5@(970)   ; JT[117] -> CODE6:21e2
255e: 4a1f                   tstb %sp@+
2560: 6600 0006              bnew 0x2568
2564: 6000 024a              braw 0x27b0
2568: 558f                   subql #2,%sp
256a: 2f3c 0000 0001         movel #1,%sp@-
2570: 486d a1e9              pea %a5@(-24087)
2574: 2f0e                   movel %fp,%sp@-
2576: 4ead 03ca              jsr %a5@(970)   ; JT[117] -> CODE6:21e2
257a: 4a1f                   tstb %sp@+
257c: 6600 0006              bnew 0x2584
2580: 6000 022e              braw 0x27b0
2584: 558f                   subql #2,%sp
2586: 2f3c 0000 0002         movel #2,%sp@-
258c: 486d a202              pea %a5@(-24062)
2590: 2f0e                   movel %fp,%sp@-
2592: 4ead 03ca              jsr %a5@(970)   ; JT[117] -> CODE6:21e2
2596: 4a1f                   tstb %sp@+
2598: 6600 0006              bnew 0x25a0
259c: 6000 0212              braw 0x27b0
25a0: 558f                   subql #2,%sp
25a2: 2f3c 0000 0002         movel #2,%sp@-
25a8: 486d a200              pea %a5@(-24064)
25ac: 2f0e                   movel %fp,%sp@-
25ae: 4ead 03ca              jsr %a5@(970)   ; JT[117] -> CODE6:21e2
25b2: 4a1f                   tstb %sp@+
25b4: 6600 0006              bnew 0x25bc
25b8: 6000 01f6              braw 0x27b0
25bc: 558f                   subql #2,%sp
25be: 2f3c 0000 0002         movel #2,%sp@-
25c4: 486d a1fe              pea %a5@(-24066)
25c8: 2f0e                   movel %fp,%sp@-
25ca: 4ead 03ca              jsr %a5@(970)   ; JT[117] -> CODE6:21e2
25ce: 4a1f                   tstb %sp@+
25d0: 6600 0006              bnew 0x25d8
25d4: 6000 01da              braw 0x27b0
25d8: 558f                   subql #2,%sp
25da: 2f3c 0000 0002         movel #2,%sp@-
25e0: 486d a1fc              pea %a5@(-24068)
25e4: 2f0e                   movel %fp,%sp@-
25e6: 4ead 03ca              jsr %a5@(970)   ; JT[117] -> CODE6:21e2
25ea: 4a1f                   tstb %sp@+
25ec: 6600 0006              bnew 0x25f4
25f0: 6000 01be              braw 0x27b0
25f4: 558f                   subql #2,%sp
25f6: 2f3c 0000 0002         movel #2,%sp@-
25fc: 486d a1fa              pea %a5@(-24070)
2600: 2f0e                   movel %fp,%sp@-
2602: 4ead 03ca              jsr %a5@(970)   ; JT[117] -> CODE6:21e2
2606: 4a1f                   tstb %sp@+
2608: 6600 0006              bnew 0x2610
260c: 6000 01a2              braw 0x27b0
2610: 558f                   subql #2,%sp
2612: 2f3c 0000 0002         movel #2,%sp@-
2618: 486d a1f8              pea %a5@(-24072)
261c: 2f0e                   movel %fp,%sp@-
261e: 4ead 03ca              jsr %a5@(970)   ; JT[117] -> CODE6:21e2
2622: 4a1f                   tstb %sp@+
2624: 6600 0006              bnew 0x262c
2628: 6000 0186              braw 0x27b0
262c: 558f                   subql #2,%sp
262e: 2f3c 0000 0002         movel #2,%sp@-
2634: 486d a1f6              pea %a5@(-24074)
2638: 2f0e                   movel %fp,%sp@-
263a: 4ead 03ca              jsr %a5@(970)   ; JT[117] -> CODE6:21e2
263e: 4a1f                   tstb %sp@+
2640: 6600 0006              bnew 0x2648
2644: 6000 016a              braw 0x27b0
2648: 558f                   subql #2,%sp
264a: 2f3c 0000 0001         movel #1,%sp@-
2650: 486d a1f5              pea %a5@(-24075)
2654: 2f0e                   movel %fp,%sp@-
2656: 4ead 03ca              jsr %a5@(970)   ; JT[117] -> CODE6:21e2
265a: 4a1f                   tstb %sp@+
265c: 6600 0006              bnew 0x2664
2660: 6000 014e              braw 0x27b0
2664: 558f                   subql #2,%sp
2666: 2f3c 0000 0001         movel #1,%sp@-
266c: 486d a1f4              pea %a5@(-24076)
2670: 2f0e                   movel %fp,%sp@-
2672: 4ead 03ca              jsr %a5@(970)   ; JT[117] -> CODE6:21e2
2676: 4a1f                   tstb %sp@+
2678: 6600 0006              bnew 0x2680
267c: 6000 0132              braw 0x27b0
2680: 558f                   subql #2,%sp
2682: 3f2e ff9c              movew %fp@(-100),%sp@-
2686: 4ead 00aa              jsr %a5@(170)   ; JT[17] -> CODE1:13b2
268a: 3d5f ff98              movew %sp@+,%fp@(-104)
268e: 302e ff98              movew %fp@(-104),%d0
2692: 4640                   notw %d0
2694: 3f00                   movew %d0,%sp@-
2696: 486e fe76              pea %fp@(-394)
269a: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
269e: 486e fe76              pea %fp@(-394)
26a2: 4267                   clrw %sp@-
26a4: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
26a8: 486e fe76              pea %fp@(-394)
26ac: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
26b0: 6700 000c              beqw 0x26be
26b4: 3f3c 0001              movew #1,%sp@-
26b8: a9c8                   TRAP _SysBeep
26ba: 6000 00f4              braw 0x27b0
26be: 3f3c 0001              movew #1,%sp@-
26c2: 1f2d a3fe              moveb %a5@(-23554),%sp@-
26c6: 4ead 0152              jsr %a5@(338)   ; JT[38] -> CODE2:02d8
26ca: 3f3c 0002              movew #2,%sp@-
26ce: 1f2d a424              moveb %a5@(-23516),%sp@-
26d2: 4ead 0152              jsr %a5@(338)   ; JT[38] -> CODE2:02d8
26d6: 422d a205              clrb %a5@(-24059)
26da: 422d a204              clrb %a5@(-24060)
26de: 1b7c 0005 aaff         moveb #5,%a5@(-21761)
26e4: 598f                   subql #4,%sp
26e6: 3f3c 0002              movew #2,%sp@-
26ea: a949                   TRAP _GetMHandle
26ec: 3f3c 0001              movew #1,%sp@-
26f0: a939                   TRAP _EnableItem
26f2: 4a2d a401              tstb %a5@(-23551)
26f6: 57c0                   seq %d0
26f8: 4400                   negb %d0
26fa: 4a2d a427              tstb %a5@(-23513)
26fe: 57c1                   seq %d1
2700: 4401                   negb %d1
2702: 8001                   orb %d1,%d0
2704: c02d a1f1              andb %a5@(-24079),%d0
2708: 6700 0010              beqw 0x271a
270c: 598f                   subql #4,%sp
270e: 3f3c 0002              movew #2,%sp@-
2712: a949                   TRAP _GetMHandle
2714: 3f3c 0002              movew #2,%sp@-
2718: a939                   TRAP _EnableItem
271a: 598f                   subql #4,%sp
271c: 3f3c 0002              movew #2,%sp@-
2720: a949                   TRAP _GetMHandle
2722: 3f3c 0006              movew #6,%sp@-
2726: a939                   TRAP _EnableItem
2728: 0c6d 0008 a202         cmpiw #8,%a5@(-24062)
272e: 6c00 000c              bgew 0x273c
2732: 3d6d a202 ff96         movew %a5@(-24062),%fp@(-106)
2738: 6000 001e              braw 0x2758
273c: 302d a202              movew %a5@(-24062),%d0
2740: 5140                   subqw #8,%d0
2742: 48c0                   extl %d0
2744: 81fc 006e              divsw #110,%d0
2748: 4840                   swap %d0
274a: 5040                   addqw #8,%d0
274c: e348                   lslw #1,%d0
274e: 41ed af3a              lea %a5@(-20678),%a0
2752: 3d70 0000 ff96         movew %a0@(0,%d0:w),%fp@(-106)
2758: 302e ff96              movew %fp@(-106),%d0
275c: 5340                   subqw #1,%d0
275e: 48c0                   extl %d0
2760: 81fc 0008              divsw #8,%d0
2764: 4840                   swap %d0
2766: 3f00                   movew %d0,%sp@-
2768: 4ead 015a              jsr %a5@(346)   ; JT[39] -> CODE2:061a
276c: 302e ff96              movew %fp@(-106),%d0
2770: 5340                   subqw #1,%d0
2772: 48c0                   extl %d0
2774: 81fc 0004              divsw #4,%d0
2778: 48c0                   extl %d0
277a: 81fc 0006              divsw #6,%d0
277e: 4840                   swap %d0
2780: 3f00                   movew %d0,%sp@-
2782: 4ead 0162              jsr %a5@(354)   ; JT[40] -> CODE2:0846
2786: 4a2d a1ea              tstb %a5@(-24086)
278a: 57c0                   seq %d0
278c: 4400                   negb %d0
278e: 4a2d a401              tstb %a5@(-23551)
2792: 56c1                   sne %d1
2794: 4401                   negb %d1
2796: c001                   andb %d1,%d0
2798: 4a2d a1e9              tstb %a5@(-24087)
279c: 57c1                   seq %d1
279e: 4401                   negb %d1
27a0: 4a2d a427              tstb %a5@(-23513)
27a4: 56c2                   sne %d2
27a6: 4402                   negb %d2
27a8: c202                   andb %d2,%d1
27aa: 8001                   orb %d1,%d0
27ac: 1b40 a1e8              moveb %d0,%a5@(-24088)
27b0: 4e5e                   unlk %fp
27b2: 4e75                   rts
27b4: 074d 6573              movepl %a5@(25971),%d3
27b8: 7361                   .short 0x7361
27ba: 6765                   beqs 0x2821
27bc: 0000 0000              orib #0,%d0

; ===== entry JT[118] A5+978 =====
27c0: 4e56 fffa              linkw %fp,#-6
27c4: 598f                   subql #4,%sp
27c6: 3f3c 1388              movew #5000,%sp@-
27ca: 42a7                   clrl %sp@-
27cc: 2f3c ffff ffff         movel #-1,%sp@-
27d2: a97c                   TRAP _GetNewDialog
27d4: 2d5f fffa              movel %sp@+,%fp@(-6)
27d8: 4ead 016a              jsr %a5@(362)   ; JT[41] -> CODE2:2e6a
27dc: 2f2e fffa              movel %fp@(-6),%sp@-
27e0: a873                   TRAP _SetPort
27e2: 2f2e fffa              movel %fp@(-6),%sp@-
27e6: a981                   TRAP _DrawDialog
27e8: 558f                   subql #2,%sp
27ea: a974                   TRAP _Button
27ec: 4a1f                   tstb %sp@+
27ee: 6600 0006              bnew 0x27f6
27f2: 6000 fff4              braw 0x27e8
27f6: 2f2e fffa              movel %fp@(-6),%sp@-
27fa: a983                   TRAP _DisposDialog
27fc: 4e5e                   unlk %fp
27fe: 4e75                   rts
2800: 0000 0000              orib #0,%d0

; ===== entry JT[120] A5+994 =====
2804: 4e56 ffdc              linkw %fp,#-36
2808: 2d6e 0010 fffc         movel %fp@(16),%fp@(-4)
280e: 558f                   subql #2,%sp
2810: 206e 0008              moveal %fp@(8),%a0
2814: 3f28 ffb0              movew %a0@(-80),%sp@-
2818: 486e fffc              pea %fp@(-4)
281c: 2f2e 000c              movel %fp@(12),%sp@-
2820: 4ead 00ba              jsr %a5@(186)   ; JT[19] -> CODE1:13d2
2824: 226e 0008              moveal %fp@(8),%a1
2828: 335f ffae              movew %sp@+,%a1@(-82)
282c: 206e 0008              moveal %fp@(8),%a0
2830: 3028 ffae              movew %a0@(-82),%d0
2834: 4640                   notw %d0
2836: 3f00                   movew %d0,%sp@-
2838: 486e ffdc              pea %fp@(-36)
283c: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
2840: 486e ffdc              pea %fp@(-36)
2844: 4267                   clrw %sp@-
2846: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
284a: 486e ffdc              pea %fp@(-36)
284e: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
2852: 6700 0026              beqw 0x287a
2856: 3f3c 0001              movew #1,%sp@-
285a: a9c8                   TRAP _SysBeep
285c: 558f                   subql #2,%sp
285e: 206e 0008              moveal %fp@(8),%a0
2862: 3f28 ffb0              movew %a0@(-80),%sp@-
2866: 4ead 00aa              jsr %a5@(170)   ; JT[17] -> CODE1:13b2
286a: 226e 0008              moveal %fp@(8),%a1
286e: 335f ffae              movew %sp@+,%a1@(-82)
2872: 422e 0014              clrb %fp@(20)
2876: 6000 0008              braw 0x2880
287a: 1d7c 0001 0014         moveb #1,%fp@(20)
2880: 4e5e                   unlk %fp
2882: 205f                   moveal %sp@+,%a0
2884: 4fef 000c              lea %sp@(12),%sp
2888: 4ed0                   jmp %a0@
288a: 0000 0000              orib #0,%d0

; ===== entry JT[119] A5+986 =====
288e: 4e56 fe8a              linkw %fp,#-374
2892: 3d7c 0032 fffc         movew #50,%fp@(-4)
2898: 3d7c 0032 fffe         movew #50,%fp@(-2)
289e: 2f2e fffc              movel %fp@(-4),%sp@-
28a2: 487a 053e              pea %pc@(0x2de2)
28a6: 486d fe32              pea %a5@(-462)
28aa: 42a7                   clrl %sp@-
28ac: 486e ffb2              pea %fp@(-78)
28b0: 4ead 0032              jsr %a5@(50)   ; JT[2] -> CODE1:20b0
28b4: 4ead 0172              jsr %a5@(370)   ; JT[42] -> CODE2:2f1c
28b8: 4a2e ffb2              tstb %fp@(-78)
28bc: 6600 0006              bnew 0x28c4
28c0: 6000 051c              braw 0x2dde
28c4: 486e ffbc              pea %fp@(-68)
28c8: 486d fe32              pea %a5@(-462)
28cc: 3f3c 00ff              movew #255,%sp@-
28d0: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:011a
28d4: 558f                   subql #2,%sp
28d6: 42a7                   clrl %sp@-
28d8: 3f2e ffb8              movew %fp@(-72),%sp@-
28dc: 4ead 00d2              jsr %a5@(210)   ; JT[22] -> CODE1:1542
28e0: 3d5f ffae              movew %sp@+,%fp@(-82)
28e4: 558f                   subql #2,%sp
28e6: 4267                   clrw %sp@-
28e8: 42a7                   clrl %sp@-
28ea: 486e ffb0              pea %fp@(-80)
28ee: 486e feaa              pea %fp@(-342)
28f2: 4ead 00c2              jsr %a5@(194)   ; JT[20] -> CODE1:149c
28f6: 3d5f ffae              movew %sp@+,%fp@(-82)
28fa: 0cae 0000 36b0         cmpil #14000,%fp@(-342)  [+feaa]
2902: 6c00 0020              bgew 0x2924
2906: 3f3c 0001              movew #1,%sp@-
290a: a9c8                   TRAP _SysBeep
290c: 4ead 03d2              jsr %a5@(978)   ; JT[118] -> CODE6:27c0
2910: 558f                   subql #2,%sp
2912: 42a7                   clrl %sp@-
2914: 3f2d 9fbc              movew %a5@(-24644),%sp@-
2918: 4ead 00d2              jsr %a5@(210)   ; JT[22] -> CODE1:1542
291c: 3d5f ffae              movew %sp@+,%fp@(-82)
2920: 6000 04bc              braw 0x2dde
2924: 558f                   subql #2,%sp
2926: 486e ffbc              pea %fp@(-68)
292a: 3f2e ffb8              movew %fp@(-72),%sp@-
292e: 4ead 00e2              jsr %a5@(226)   ; JT[24] -> CODE1:160e
2932: 3d5f ffae              movew %sp@+,%fp@(-82)
2936: 302e ffae              movew %fp@(-82),%d0
293a: 4640                   notw %d0
293c: 3f00                   movew %d0,%sp@-
293e: 486e fe8a              pea %fp@(-374)
2942: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
2946: 486e fe8a              pea %fp@(-374)
294a: 4267                   clrw %sp@-
294c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
2950: 486e fe8a              pea %fp@(-374)
2954: 3f3c ffd5              movew #-43,%sp@-
2958: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
295c: 486e fe8a              pea %fp@(-374)
2960: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
2964: 6700 000c              beqw 0x2972
2968: 3f3c 0001              movew #1,%sp@-
296c: a9c8                   TRAP _SysBeep
296e: 6000 046e              braw 0x2dde
2972: 558f                   subql #2,%sp
2974: 486e ffbc              pea %fp@(-68)
2978: 3f2e ffb8              movew %fp@(-72),%sp@-
297c: 2f3c 4952 4f4e         movel #1230131022,%sp@-
2982: 2f3c 474e 5347         movel #1196315463,%sp@-
2988: 4ead 00da              jsr %a5@(218)   ; JT[23] -> CODE1:15ca
298c: 3d5f ffae              movew %sp@+,%fp@(-82)
2990: 302e ffae              movew %fp@(-82),%d0
2994: 4640                   notw %d0
2996: 3f00                   movew %d0,%sp@-
2998: 486e fe8a              pea %fp@(-374)
299c: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
29a0: 486e fe8a              pea %fp@(-374)
29a4: 4267                   clrw %sp@-
29a6: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
29aa: 486e fe8a              pea %fp@(-374)
29ae: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
29b2: 6700 000c              beqw 0x29c0
29b6: 3f3c 0001              movew #1,%sp@-
29ba: a9c8                   TRAP _SysBeep
29bc: 6000 0420              braw 0x2dde
29c0: 558f                   subql #2,%sp
29c2: 486e ffbc              pea %fp@(-68)
29c6: 3f2e ffb8              movew %fp@(-72),%sp@-
29ca: 486e ffb0              pea %fp@(-80)
29ce: 4ead 00a2              jsr %a5@(162)   ; JT[16] -> CODE1:1378
29d2: 3d5f ffae              movew %sp@+,%fp@(-82)
29d6: 302e ffae              movew %fp@(-82),%d0
29da: 4640                   notw %d0
29dc: 3f00                   movew %d0,%sp@-
29de: 486e fe8a              pea %fp@(-374)
29e2: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
29e6: 486e fe8a              pea %fp@(-374)
29ea: 4267                   clrw %sp@-
29ec: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
29f0: 486e fe8a              pea %fp@(-374)
29f4: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
29f8: 6700 000c              beqw 0x2a06
29fc: 3f3c 0001              movew #1,%sp@-
2a00: a9c8                   TRAP _SysBeep
2a02: 6000 03da              braw 0x2dde
2a06: 558f                   subql #2,%sp
2a08: 3f2e ffb0              movew %fp@(-80),%sp@-
2a0c: 3f3c 0001              movew #1,%sp@-
2a10: 42a7                   clrl %sp@-
2a12: 4ead 00ea              jsr %a5@(234)   ; JT[25] -> CODE1:17bc
2a16: 3d5f ffae              movew %sp@+,%fp@(-82)
2a1a: 302e ffae              movew %fp@(-82),%d0
2a1e: 4640                   notw %d0
2a20: 3f00                   movew %d0,%sp@-
2a22: 486e fe8a              pea %fp@(-374)
2a26: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
2a2a: 486e fe8a              pea %fp@(-374)
2a2e: 4267                   clrw %sp@-
2a30: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
2a34: 486e fe8a              pea %fp@(-374)
2a38: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
2a3c: 6700 001a              beqw 0x2a58
2a40: 3f3c 0001              movew #1,%sp@-
2a44: a9c8                   TRAP _SysBeep
2a46: 558f                   subql #2,%sp
2a48: 3f2e ffb0              movew %fp@(-80),%sp@-
2a4c: 4ead 00aa              jsr %a5@(170)   ; JT[17] -> CODE1:13b2
2a50: 3d5f ffae              movew %sp@+,%fp@(-82)
2a54: 6000 0388              braw 0x2dde
2a58: 558f                   subql #2,%sp
2a5a: 2f3c 0000 0400         movel #1024,%sp@-
2a60: 486d fa32              pea %a5@(-1486)
2a64: 2f0e                   movel %fp,%sp@-
2a66: 4ead 03e2              jsr %a5@(994)   ; JT[120] -> CODE6:2804
2a6a: 4a1f                   tstb %sp@+
2a6c: 6600 0006              bnew 0x2a74
2a70: 6000 036c              braw 0x2dde
2a74: 558f                   subql #2,%sp
2a76: 2f3c 0000 2400         movel #9216,%sp@-
2a7c: 486d d632              pea %a5@(-10702)
2a80: 2f0e                   movel %fp,%sp@-
2a82: 4ead 03e2              jsr %a5@(994)   ; JT[120] -> CODE6:2804
2a86: 4a1f                   tstb %sp@+
2a88: 6600 0006              bnew 0x2a90
2a8c: 6000 0350              braw 0x2dde
2a90: 558f                   subql #2,%sp
2a92: 2f3c 0000 0c40         movel #3136,%sp@-
2a98: 486d b0ec              pea %a5@(-20244)
2a9c: 2f0e                   movel %fp,%sp@-
2a9e: 4ead 03e2              jsr %a5@(994)   ; JT[120] -> CODE6:2804
2aa2: 4a1f                   tstb %sp@+
2aa4: 6600 0006              bnew 0x2aac
2aa8: 6000 0334              braw 0x2dde
2aac: 558f                   subql #2,%sp
2aae: 2f3c 0000 004c         movel #76,%sp@-
2ab4: 486d a3fe              pea %a5@(-23554)
2ab8: 2f0e                   movel %fp,%sp@-
2aba: 4ead 03e2              jsr %a5@(994)   ; JT[120] -> CODE6:2804
2abe: 4a1f                   tstb %sp@+
2ac0: 6600 0006              bnew 0x2ac8
2ac4: 6000 0318              braw 0x2dde
2ac8: 558f                   subql #2,%sp
2aca: 2f3c 0000 00c0         movel #192,%sp@-
2ad0: 486d b02c              pea %a5@(-20436)
2ad4: 2f0e                   movel %fp,%sp@-
2ad6: 4ead 03e2              jsr %a5@(994)   ; JT[120] -> CODE6:2804
2ada: 4a1f                   tstb %sp@+
2adc: 6600 0006              bnew 0x2ae4
2ae0: 6000 02fc              braw 0x2dde
2ae4: 558f                   subql #2,%sp
2ae6: 2f3c 0000 00f0         movel #240,%sp@-
2aec: 486d af3c              pea %a5@(-20676)
2af0: 2f0e                   movel %fp,%sp@-
2af2: 4ead 03e2              jsr %a5@(994)   ; JT[120] -> CODE6:2804
2af6: 4a1f                   tstb %sp@+
2af8: 6600 0006              bnew 0x2b00
2afc: 6000 02e0              braw 0x2dde
2b00: 558f                   subql #2,%sp
2b02: 2f3c 0000 0004         movel #4,%sp@-
2b08: 486d ab06              pea %a5@(-21754)
2b0c: 2f0e                   movel %fp,%sp@-
2b0e: 4ead 03e2              jsr %a5@(994)   ; JT[120] -> CODE6:2804
2b12: 4a1f                   tstb %sp@+
2b14: 6600 0006              bnew 0x2b1c
2b18: 6000 02c4              braw 0x2dde
2b1c: 558f                   subql #2,%sp
2b1e: 2f3c 0000 0001         movel #1,%sp@-
2b24: 486d ab05              pea %a5@(-21755)
2b28: 2f0e                   movel %fp,%sp@-
2b2a: 4ead 03e2              jsr %a5@(994)   ; JT[120] -> CODE6:2804
2b2e: 4a1f                   tstb %sp@+
2b30: 6600 0006              bnew 0x2b38
2b34: 6000 02a8              braw 0x2dde
2b38: 558f                   subql #2,%sp
2b3a: 2f3c 0000 0001         movel #1,%sp@-
2b40: 486d ab04              pea %a5@(-21756)
2b44: 2f0e                   movel %fp,%sp@-
2b46: 4ead 03e2              jsr %a5@(994)   ; JT[120] -> CODE6:2804
2b4a: 4a1f                   tstb %sp@+
2b4c: 6600 0006              bnew 0x2b54
2b50: 6000 028c              braw 0x2dde
2b54: 558f                   subql #2,%sp
2b56: 2f3c 0000 0004         movel #4,%sp@-
2b5c: 486d ab00              pea %a5@(-21760)
2b60: 2f0e                   movel %fp,%sp@-
2b62: 4ead 03e2              jsr %a5@(994)   ; JT[120] -> CODE6:2804
2b66: 4a1f                   tstb %sp@+
2b68: 6600 0006              bnew 0x2b70
2b6c: 6000 0270              braw 0x2dde
2b70: 558f                   subql #2,%sp
2b72: 2f3c 0000 0001         movel #1,%sp@-
2b78: 486d a211              pea %a5@(-24047)
2b7c: 2f0e                   movel %fp,%sp@-
2b7e: 4ead 03e2              jsr %a5@(994)   ; JT[120] -> CODE6:2804
2b82: 4a1f                   tstb %sp@+
2b84: 6600 0006              bnew 0x2b8c
2b88: 6000 0254              braw 0x2dde
2b8c: 558f                   subql #2,%sp
2b8e: 2f3c 0000 0002         movel #2,%sp@-
2b94: 486d a20e              pea %a5@(-24050)
2b98: 2f0e                   movel %fp,%sp@-
2b9a: 4ead 03e2              jsr %a5@(994)   ; JT[120] -> CODE6:2804
2b9e: 4a1f                   tstb %sp@+
2ba0: 6600 0006              bnew 0x2ba8
2ba4: 6000 0238              braw 0x2dde
2ba8: 558f                   subql #2,%sp
2baa: 2f3c 0000 0002         movel #2,%sp@-
2bb0: 486d a20c              pea %a5@(-24052)
2bb4: 2f0e                   movel %fp,%sp@-
2bb6: 4ead 03e2              jsr %a5@(994)   ; JT[120] -> CODE6:2804
2bba: 4a1f                   tstb %sp@+
2bbc: 6600 0006              bnew 0x2bc4
2bc0: 6000 021c              braw 0x2dde
2bc4: 558f                   subql #2,%sp
2bc6: 2f3c 0000 0002         movel #2,%sp@-
2bcc: 486d a20a              pea %a5@(-24054)
2bd0: 2f0e                   movel %fp,%sp@-
2bd2: 4ead 03e2              jsr %a5@(994)   ; JT[120] -> CODE6:2804
2bd6: 4a1f                   tstb %sp@+
2bd8: 6600 0006              bnew 0x2be0
2bdc: 6000 0200              braw 0x2dde
2be0: 558f                   subql #2,%sp
2be2: 2f3c 0000 0001         movel #1,%sp@-
2be8: 486d a209              pea %a5@(-24055)
2bec: 2f0e                   movel %fp,%sp@-
2bee: 4ead 03e2              jsr %a5@(994)   ; JT[120] -> CODE6:2804
2bf2: 4a1f                   tstb %sp@+
2bf4: 6600 0006              bnew 0x2bfc
2bf8: 6000 01e4              braw 0x2dde
2bfc: 558f                   subql #2,%sp
2bfe: 2f3c 0000 0001         movel #1,%sp@-
2c04: 486d a208              pea %a5@(-24056)
2c08: 2f0e                   movel %fp,%sp@-
2c0a: 4ead 03e2              jsr %a5@(994)   ; JT[120] -> CODE6:2804
2c0e: 4a1f                   tstb %sp@+
2c10: 6600 0006              bnew 0x2c18
2c14: 6000 01c8              braw 0x2dde
2c18: 558f                   subql #2,%sp
2c1a: 2f3c 0000 0001         movel #1,%sp@-
2c20: 486d a207              pea %a5@(-24057)
2c24: 2f0e                   movel %fp,%sp@-
2c26: 4ead 03e2              jsr %a5@(994)   ; JT[120] -> CODE6:2804
2c2a: 4a1f                   tstb %sp@+
2c2c: 6600 0006              bnew 0x2c34
2c30: 6000 01ac              braw 0x2dde
2c34: 558f                   subql #2,%sp
2c36: 2f3c 0000 0001         movel #1,%sp@-
2c3c: 486d a206              pea %a5@(-24058)
2c40: 2f0e                   movel %fp,%sp@-
2c42: 4ead 03e2              jsr %a5@(994)   ; JT[120] -> CODE6:2804
2c46: 4a1f                   tstb %sp@+
2c48: 6600 0006              bnew 0x2c50
2c4c: 6000 0190              braw 0x2dde
2c50: 558f                   subql #2,%sp
2c52: 2f3c 0000 0001         movel #1,%sp@-
2c58: 486d a1ea              pea %a5@(-24086)
2c5c: 2f0e                   movel %fp,%sp@-
2c5e: 4ead 03e2              jsr %a5@(994)   ; JT[120] -> CODE6:2804
2c62: 4a1f                   tstb %sp@+
2c64: 6600 0006              bnew 0x2c6c
2c68: 6000 0174              braw 0x2dde
2c6c: 558f                   subql #2,%sp
2c6e: 2f3c 0000 0001         movel #1,%sp@-
2c74: 486d a1e9              pea %a5@(-24087)
2c78: 2f0e                   movel %fp,%sp@-
2c7a: 4ead 03e2              jsr %a5@(994)   ; JT[120] -> CODE6:2804
2c7e: 4a1f                   tstb %sp@+
2c80: 6600 0006              bnew 0x2c88
2c84: 6000 0158              braw 0x2dde
2c88: 558f                   subql #2,%sp
2c8a: 2f3c 0000 0002         movel #2,%sp@-
2c90: 486d a202              pea %a5@(-24062)
2c94: 2f0e                   movel %fp,%sp@-
2c96: 4ead 03e2              jsr %a5@(994)   ; JT[120] -> CODE6:2804
2c9a: 4a1f                   tstb %sp@+
2c9c: 6600 0006              bnew 0x2ca4
2ca0: 6000 013c              braw 0x2dde
2ca4: 558f                   subql #2,%sp
2ca6: 2f3c 0000 0002         movel #2,%sp@-
2cac: 486d a200              pea %a5@(-24064)
2cb0: 2f0e                   movel %fp,%sp@-
2cb2: 4ead 03e2              jsr %a5@(994)   ; JT[120] -> CODE6:2804
2cb6: 4a1f                   tstb %sp@+
2cb8: 6600 0006              bnew 0x2cc0
2cbc: 6000 0120              braw 0x2dde
2cc0: 558f                   subql #2,%sp
2cc2: 2f3c 0000 0002         movel #2,%sp@-
2cc8: 486d a1fe              pea %a5@(-24066)
2ccc: 2f0e                   movel %fp,%sp@-
2cce: 4ead 03e2              jsr %a5@(994)   ; JT[120] -> CODE6:2804
2cd2: 4a1f                   tstb %sp@+
2cd4: 6600 0006              bnew 0x2cdc
2cd8: 6000 0104              braw 0x2dde
2cdc: 558f                   subql #2,%sp
2cde: 2f3c 0000 0002         movel #2,%sp@-
2ce4: 486d a1fc              pea %a5@(-24068)
2ce8: 2f0e                   movel %fp,%sp@-
2cea: 4ead 03e2              jsr %a5@(994)   ; JT[120] -> CODE6:2804
2cee: 4a1f                   tstb %sp@+
2cf0: 6600 0006              bnew 0x2cf8
2cf4: 6000 00e8              braw 0x2dde
2cf8: 558f                   subql #2,%sp
2cfa: 2f3c 0000 0002         movel #2,%sp@-
2d00: 486d a1fa              pea %a5@(-24070)
2d04: 2f0e                   movel %fp,%sp@-
2d06: 4ead 03e2              jsr %a5@(994)   ; JT[120] -> CODE6:2804
2d0a: 4a1f                   tstb %sp@+
2d0c: 6600 0006              bnew 0x2d14
2d10: 6000 00cc              braw 0x2dde
2d14: 558f                   subql #2,%sp
2d16: 2f3c 0000 0002         movel #2,%sp@-
2d1c: 486d a1f8              pea %a5@(-24072)
2d20: 2f0e                   movel %fp,%sp@-
2d22: 4ead 03e2              jsr %a5@(994)   ; JT[120] -> CODE6:2804
2d26: 4a1f                   tstb %sp@+
2d28: 6600 0006              bnew 0x2d30
2d2c: 6000 00b0              braw 0x2dde
2d30: 558f                   subql #2,%sp
2d32: 2f3c 0000 0002         movel #2,%sp@-
2d38: 486d a1f6              pea %a5@(-24074)
2d3c: 2f0e                   movel %fp,%sp@-
2d3e: 4ead 03e2              jsr %a5@(994)   ; JT[120] -> CODE6:2804
2d42: 4a1f                   tstb %sp@+
2d44: 6600 0006              bnew 0x2d4c
2d48: 6000 0094              braw 0x2dde
2d4c: 558f                   subql #2,%sp
2d4e: 2f3c 0000 0001         movel #1,%sp@-
2d54: 486d a1f5              pea %a5@(-24075)
2d58: 2f0e                   movel %fp,%sp@-
2d5a: 4ead 03e2              jsr %a5@(994)   ; JT[120] -> CODE6:2804
2d5e: 4a1f                   tstb %sp@+
2d60: 6600 0006              bnew 0x2d68
2d64: 6000 0078              braw 0x2dde
2d68: 558f                   subql #2,%sp
2d6a: 2f3c 0000 0001         movel #1,%sp@-
2d70: 486d a1f4              pea %a5@(-24076)
2d74: 2f0e                   movel %fp,%sp@-
2d76: 4ead 03e2              jsr %a5@(994)   ; JT[120] -> CODE6:2804
2d7a: 4a1f                   tstb %sp@+
2d7c: 6600 0006              bnew 0x2d84
2d80: 6000 005c              braw 0x2dde
2d84: 558f                   subql #2,%sp
2d86: 3f2e ffb0              movew %fp@(-80),%sp@-
2d8a: 4ead 00aa              jsr %a5@(170)   ; JT[17] -> CODE1:13b2
2d8e: 3d5f ffae              movew %sp@+,%fp@(-82)
2d92: 558f                   subql #2,%sp
2d94: 42a7                   clrl %sp@-
2d96: 3f2d 9fbc              movew %a5@(-24644),%sp@-
2d9a: 4ead 00d2              jsr %a5@(210)   ; JT[22] -> CODE1:1542
2d9e: 3d5f ffae              movew %sp@+,%fp@(-82)
2da2: 302e ffae              movew %fp@(-82),%d0
2da6: 4640                   notw %d0
2da8: 3f00                   movew %d0,%sp@-
2daa: 486e fe8a              pea %fp@(-374)
2dae: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
2db2: 486e fe8a              pea %fp@(-374)
2db6: 4267                   clrw %sp@-
2db8: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
2dbc: 486e fe8a              pea %fp@(-374)
2dc0: 3f3c ffd5              movew #-43,%sp@-
2dc4: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
2dc8: 486e fe8a              pea %fp@(-374)
2dcc: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
2dd0: 6700 000c              beqw 0x2dde
2dd4: 3f3c 0001              movew #1,%sp@-
2dd8: a9c8                   TRAP _SysBeep
2dda: 6000 0002              braw 0x2dde
2dde: 4e5e                   unlk %fp
2de0: 4e75                   rts
2de2: 0d53                   bchg %d6,%a3@
2de4: 6176                   bsrs 0x2e5c
2de6: 6520                   bcss 0x2e08
2de8: 4761                   .short 0x4761
2dea: 6d65                   blts 0x2e51
2dec: 2041                   moveal %d1,%a0
2dee: 733a                   .short 0x733a
2df0: 0000 0000              orib #0,%d0

; ===== entry JT[121] A5+1002 =====
2df4: 4e56 fef8              linkw %fp,#-264
2df8: 4aae 0008              tstl %fp@(8)
2dfc: 6700 013a              beqw 0x2f38
2e00: 202e 0008              movel %fp@(8),%d0
2e04: 4840                   swap %d0
2e06: 3d40 fffe              movew %d0,%fp@(-2)
2e0a: 202e 0008              movel %fp@(8),%d0
2e0e: 3d40 fffc              movew %d0,%fp@(-4)
2e12: 302e fffe              movew %fp@(-2),%d0
2e16: 0c40 0001              cmpiw #1,%d0
2e1a: 6600 0048              bnew 0x2e64
2e1e: 302e fffc              movew %fp@(-4),%d0
2e22: 0c40 0001              cmpiw #1,%d0
2e26: 6600 000a              bnew 0x2e32
2e2a: 4ead 0342              jsr %a5@(834)   ; JT[100] -> CODE6:0140
2e2e: 6000 0030              braw 0x2e60
2e32: 0c40 0002              cmpiw #2,%d0
2e36: 6600 000a              bnew 0x2e42
2e3a: 4ead 0312              jsr %a5@(786)   ; JT[94] -> CODE6:030a
2e3e: 6000 0020              braw 0x2e60
2e42: 598f                   subql #4,%sp
2e44: 3f3c 0001              movew #1,%sp@-
2e48: a949                   TRAP _GetMHandle
2e4a: 3f2e fffc              movew %fp@(-4),%sp@-
2e4e: 486e fef8              pea %fp@(-264)
2e52: a946                   TRAP _GetItem
2e54: 558f                   subql #2,%sp
2e56: 486e fef8              pea %fp@(-264)
2e5a: a9b6                   TRAP _OpenDeskAcc
2e5c: 3d5f fffa              movew %sp@+,%fp@(-6)
2e60: 6000 00d2              braw 0x2f34
2e64: 0c40 0002              cmpiw #2,%d0
2e68: 6600 0082              bnew 0x2eec
2e6c: 206d a17e              moveal %a5@(-24194),%a0
2e70: 2050                   moveal %a0@,%a0
2e72: 0c68 0004 0020         cmpiw #4,%a0@(32)
2e78: 6700 000a              beqw 0x2e84
2e7c: 4ead 019a              jsr %a5@(410)   ; JT[47] -> CODE2:0a1a
2e80: 6000 0066              braw 0x2ee8
2e84: 302e fffc              movew %fp@(-4),%d0
2e88: 0c40 0001              cmpiw #1,%d0
2e8c: 6600 000c              bnew 0x2e9a
2e90: 1b7c 0005 aaff         moveb #5,%a5@(-21761)
2e96: 6000 0050              braw 0x2ee8
2e9a: 0c40 0002              cmpiw #2,%d0
2e9e: 6600 000a              bnew 0x2eaa
2ea2: 4ead 03b2              jsr %a5@(946)   ; JT[114] -> CODE6:1fb2
2ea6: 6000 0040              braw 0x2ee8
2eaa: 0c40 0004              cmpiw #4,%d0
2eae: 6600 000a              bnew 0x2eba
2eb2: 4ead 03ba              jsr %a5@(954)   ; JT[115] -> CODE6:20ba
2eb6: 6000 0030              braw 0x2ee8
2eba: 0c40 0005              cmpiw #5,%d0
2ebe: 6600 000a              bnew 0x2eca
2ec2: 4ead 03c2              jsr %a5@(962)   ; JT[116] -> CODE6:226c
2ec6: 6000 0020              braw 0x2ee8
2eca: 0c40 0006              cmpiw #6,%d0
2ece: 6600 000a              bnew 0x2eda
2ed2: 4ead 03da              jsr %a5@(986)   ; JT[119] -> CODE6:288e
2ed6: 6000 0010              braw 0x2ee8
2eda: 0c40 0008              cmpiw #8,%d0
2ede: 6600 0008              bnew 0x2ee8
2ee2: 1b7c 0007 aaff         moveb #7,%a5@(-21761)
2ee8: 6000 004a              braw 0x2f34
2eec: 0c40 0003              cmpiw #3,%d0
2ef0: 6600 0042              bnew 0x2f34
2ef4: 302e fffc              movew %fp@(-4),%d0
2ef8: 0c40 0001              cmpiw #1,%d0
2efc: 6600 000a              bnew 0x2f08
2f00: 4ead 036a              jsr %a5@(874)   ; JT[105] -> CODE6:0bb8
2f04: 6000 002e              braw 0x2f34
2f08: 0c40 0002              cmpiw #2,%d0
2f0c: 6600 000a              bnew 0x2f18
2f10: 4ead 035a              jsr %a5@(858)   ; JT[103] -> CODE6:0786
2f14: 6000 001e              braw 0x2f34
2f18: 0c40 0003              cmpiw #3,%d0
2f1c: 6600 000a              bnew 0x2f28
2f20: 4ead 0352              jsr %a5@(850)   ; JT[102] -> CODE6:04bc
2f24: 6000 000e              braw 0x2f34
2f28: 0c40 0004              cmpiw #4,%d0
2f2c: 6600 0006              bnew 0x2f34
2f30: 4ead 034a              jsr %a5@(842)   ; JT[101] -> CODE6:0480
2f34: 4267                   clrw %sp@-
2f36: a938                   TRAP _HiliteMenu
2f38: 3f3c ffff              movew #-1,%sp@-
2f3c: 4267                   clrw %sp@-
2f3e: 201f                   movel %sp@+,%d0
2f40: a032                   TRAP _FlushEvents
2f42: 4e5e                   unlk %fp
2f44: 2e9f                   movel %sp@+,%sp@
2f46: 4e75                   rts
2f48: 0000 0000              orib #0,%d0

; ===== entry JT[122] A5+1010 =====
2f4c: 4e56 ffee              linkw %fp,#-18
2f50: 206e 0008              moveal %fp@(8),%a0
2f54: 43ee fff0              lea %fp@(-16),%a1
2f58: 22d8                   movel %a0@+,%a1@+
2f5a: 22d8                   movel %a0@+,%a1@+
2f5c: 22d8                   movel %a0@+,%a1@+
2f5e: 22d8                   movel %a0@+,%a1@+
2f60: 302e fffe              movew %fp@(-2),%d0
2f64: 0240 0100              andiw #256,%d0
2f68: 4a40                   tstw %d0
2f6a: 6700 001c              beqw 0x2f88
2f6e: 202e fff2              movel %fp@(-14),%d0
2f72: 0280 0000 00ff         andil #255,%d0
2f78: 3d40 ffee              movew %d0,%fp@(-18)
2f7c: 598f                   subql #4,%sp
2f7e: 3f2e ffee              movew %fp@(-18),%sp@-
2f82: a93e                   TRAP _MenuKey
2f84: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE6:2df4
2f88: 4e5e                   unlk %fp
2f8a: 2e9f                   movel %sp@+,%sp@
2f8c: 4e75                   rts
2f8e: 0000 0000              orib #0,%d0

; ===== entry JT[123] A5+1018 =====
2f92: 4e56 ffe4              linkw %fp,#-28
2f96: 206e 0008              moveal %fp@(8),%a0
2f9a: 43ee fff0              lea %fp@(-16),%a1
2f9e: 22d8                   movel %a0@+,%a1@+
2fa0: 22d8                   movel %a0@+,%a1@+
2fa2: 22d8                   movel %a0@+,%a1@+
2fa4: 22d8                   movel %a0@+,%a1@+
2fa6: 2d6e fffa ffe6         movel %fp@(-6),%fp@(-26)
2fac: 558f                   subql #2,%sp
2fae: 2f2e ffe6              movel %fp@(-26),%sp@-
2fb2: 486e ffea              pea %fp@(-22)
2fb6: a92c                   TRAP _FindWindow
2fb8: 3d5f ffe4              movew %sp@+,%fp@(-28)
2fbc: 302e ffe4              movew %fp@(-28),%d0
2fc0: 0c40 0001              cmpiw #1,%d0
2fc4: 6600 0012              bnew 0x2fd8
2fc8: 598f                   subql #4,%sp
2fca: 2f2e ffe6              movel %fp@(-26),%sp@-
2fce: a93d                   TRAP _MenuSelect
2fd0: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE6:2df4
2fd4: 6000 002e              braw 0x3004
2fd8: 0c40 0002              cmpiw #2,%d0
2fdc: 6600 0010              bnew 0x2fee
2fe0: 486e fff0              pea %fp@(-16)
2fe4: 2f2e ffea              movel %fp@(-22),%sp@-
2fe8: a9b3                   TRAP _SystemClick
2fea: 6000 0018              braw 0x3004
2fee: 0c40 0004              cmpiw #4,%d0
2ff2: 6600 0010              bnew 0x3004
2ff6: 2f2e ffea              movel %fp@(-22),%sp@-
2ffa: 2f2e ffe6              movel %fp@(-26),%sp@-
2ffe: 486d a18c              pea %a5@(-24180)
3002: a925                   TRAP _DragWindow
3004: 4e5e                   unlk %fp
3006: 2e9f                   movel %sp@+,%sp@
3008: 4e75                   rts
300a: 0000 0000              orib #0,%d0

; ===== entry JT[124] A5+1026 =====
300e: 4e56 ffe8              linkw %fp,#-24
3012: 206e 0008              moveal %fp@(8),%a0
3016: 43ee fff0              lea %fp@(-16),%a1
301a: 22d8                   movel %a0@+,%a1@+
301c: 22d8                   movel %a0@+,%a1@+
301e: 22d8                   movel %a0@+,%a1@+
3020: 22d8                   movel %a0@+,%a1@+
3022: 2d6e fff2 ffe8         movel %fp@(-14),%fp@(-24)
3028: 202e ffe8              movel %fp@(-24),%d0
302c: b0ad 9fc8              cmpl %a5@(-24632),%d0
3030: 6600 002e              bnew 0x3060
3034: 486e ffec              pea %fp@(-20)
3038: a874                   TRAP _GetPort
303a: 2f2e ffe8              movel %fp@(-24),%sp@-
303e: a873                   TRAP _SetPort
3040: 2f2e ffe8              movel %fp@(-24),%sp@-
3044: a922                   TRAP _BeginUpDate
3046: 4ead 016a              jsr %a5@(362)   ; JT[41] -> CODE2:2e6a
304a: 4ead 0172              jsr %a5@(370)   ; JT[42] -> CODE2:2f1c
304e: 2f2e ffe8              movel %fp@(-24),%sp@-
3052: a923                   TRAP _EndUpDate
3054: 2f2e ffec              movel %fp@(-20),%sp@-
3058: a873                   TRAP _SetPort
305a: 486d ff90              pea %a5@(-112)
305e: a851                   TRAP _SetCursor
3060: 4e5e                   unlk %fp
3062: 2e9f                   movel %sp@+,%sp@
3064: 4e75                   rts
3066: 0000 0000              orib #0,%d0

; ===== entry JT[125] A5+1034 =====
306a: 4e56 ffea              linkw %fp,#-22
306e: 206e 0008              moveal %fp@(8),%a0
3072: 43ee fff0              lea %fp@(-16),%a1
3076: 22d8                   movel %a0@+,%a1@+
3078: 22d8                   movel %a0@+,%a1@+
307a: 22d8                   movel %a0@+,%a1@+
307c: 22d8                   movel %a0@+,%a1@+
307e: 2d6e fff2 ffea         movel %fp@(-14),%fp@(-22)
3084: 302e fffe              movew %fp@(-2),%d0
3088: e208                   lsrb #1,%d0
308a: 55c0                   scs %d0
308c: 4400                   negb %d0
308e: 1d40 ffef              moveb %d0,%fp@(-17)
3092: 4a2e ffef              tstb %fp@(-17)
3096: 6700 000c              beqw 0x30a4
309a: 2f2e ffea              movel %fp@(-22),%sp@-
309e: a873                   TRAP _SetPort
30a0: 6000 0008              braw 0x30aa
30a4: 2f2d 9fc8              movel %a5@(-24632),%sp@-
30a8: a873                   TRAP _SetPort
30aa: 4e5e                   unlk %fp
30ac: 2e9f                   movel %sp@+,%sp@
30ae: 4e75                   rts
30b0: 0000 0000              orib #0,%d0

; ===== entry JT[93] A5+778 =====
30b4: 4e56 ff6a              linkw %fp,#-150
30b8: 0c2d 0001 aaff         cmpib #1,%a5@(-21761)
30be: 57c0                   seq %d0
30c0: 4400                   negb %d0
30c2: 0c2d 0002 aaff         cmpib #2,%a5@(-21761)
30c8: 57c1                   seq %d1
30ca: 4401                   negb %d1
30cc: 8001                   orb %d1,%d0
30ce: 6700 006a              beqw 0x313a
30d2: a9b4                   TRAP _SystemTask
30d4: 558f                   subql #2,%sp
30d6: 3f3c ffff              movew #-1,%sp@-
30da: 486e fff0              pea %fp@(-16)
30de: a970                   TRAP _GetNextEvent
30e0: 4a1f                   tstb %sp@+
30e2: 6700 0052              beqw 0x3136
30e6: 302e fff0              movew %fp@(-16),%d0
30ea: 0c40 0001              cmpiw #1,%d0
30ee: 6600 000e              bnew 0x30fe
30f2: 486e fff0              pea %fp@(-16)
30f6: 4ead 03fa              jsr %a5@(1018)   ; JT[123] -> CODE6:2f92
30fa: 6000 003a              braw 0x3136
30fe: 0c40 0003              cmpiw #3,%d0
3102: 6600 000e              bnew 0x3112
3106: 486e fff0              pea %fp@(-16)
310a: 4ead 03f2              jsr %a5@(1010)   ; JT[122] -> CODE6:2f4c
310e: 6000 0026              braw 0x3136
3112: 0c40 0008              cmpiw #8,%d0
3116: 6600 000e              bnew 0x3126
311a: 486e fff0              pea %fp@(-16)
311e: 4ead 040a              jsr %a5@(1034)   ; JT[125] -> CODE6:306a
3122: 6000 0012              braw 0x3136
3126: 0c40 0006              cmpiw #6,%d0
312a: 6600 000a              bnew 0x3136
312e: 486e fff0              pea %fp@(-16)
3132: 4ead 0402              jsr %a5@(1026)   ; JT[124] -> CODE6:300e
3136: 6000 ff80              braw 0x30b8
313a: 4ead 0322              jsr %a5@(802)   ; JT[96] -> CODE6:0018
313e: 2f2d 9fc8              movel %a5@(-24632),%sp@-
3142: a91f                   TRAP _SelectWindow
3144: 206d 9fc8              moveal %a5@(-24632),%a0
3148: 4868 0010              pea %a0@(16)
314c: 486d ffec              pea %a5@(-20)
3150: a8a5                   TRAP _FillRect
3152: 598f                   subql #4,%sp
3154: 206d a17e              moveal %a5@(-24194),%a0
3158: 2050                   moveal %a0@,%a0
315a: 3f28 0020              movew %a0@(32),%sp@-
315e: aa18                   TRAP _GetCTable
3160: 226d a17e              moveal %a5@(-24194),%a1
3164: 2251                   moveal %a1@,%a1
3166: 235f 002a              movel %sp@+,%a1@(42)
316a: 422d 9fc7              clrb %a5@(-24633)
316e: 4ead 016a              jsr %a5@(362)   ; JT[41] -> CODE2:2e6a
3172: 4e5e                   unlk %fp
3174: 4e75                   rts