; CODE 7  size 12730  MacsBug names: 
0004: 0000 0000              orib #0,%d0

; ===== entry JT[96] A5+802 =====
0008: 4e56 0000              linkw %fp,#0
000c: a852                   TRAP _HideCursor
000e: 4ead 0192              jsr %a5@(402)   ; JT[46] -> CODE2:3034
0012: a937                   TRAP _DrawMenuBar
0014: a853                   TRAP _ShowCursor
0016: 4e5e                   unlk %fp
0018: 4e75                   rts
001a: 0000 0000              orib #0,%d0

; ===== entry JT[97] A5+810 =====
001e: 4e56 fffa              linkw %fp,#-6
0022: 2f2d a1d2              movel %a5@(-24110),%sp@-
0026: 42a7                   clrl %sp@-
0028: a921                   TRAP _SendBehind
002a: 598f                   subql #4,%sp
002c: a924                   TRAP _FrontWindow
002e: 2d5f fffc              movel %sp@+,%fp@(-4)
0032: 202e fffc              movel %fp@(-4),%d0
0036: b0ad a1d2              cmpl %a5@(-24110),%d0
003a: 6700 001e              beqw 0x5a
003e: 206e fffc              moveal %fp@(-4),%a0
0042: 3d68 006c fffa         movew %a0@(108),%fp@(-6)
0048: 3f2e fffa              movew %fp@(-6),%sp@-
004c: a9b7                   TRAP _CloseDeskAcc
004e: 598f                   subql #4,%sp
0050: a924                   TRAP _FrontWindow
0052: 2d5f fffc              movel %sp@+,%fp@(-4)
0056: 6000 ffda              braw 0x32
005a: 4e5e                   unlk %fp
005c: 4e75                   rts
005e: 0000 0000              orib #0,%d0

; ===== entry JT[98] A5+818 =====
0062: 4e56 0000              linkw %fp,#0
0066: 4aae 000c              tstl %fp@(12)
006a: 6600 0006              bnew 0x72
006e: 6000 003a              braw 0xaa
0072: 0c6e 0001 000a         cmpiw #1,%fp@(10)
0078: 6f00 0026              blew 0xa0
007c: 206e 000c              moveal %fp@(12),%a0
0080: 2050                   moveal %a0@,%a0
0082: 2d50 000c              movel %a0@,%fp@(12)
0086: 4aae 000c              tstl %fp@(12)
008a: 6600 0006              bnew 0x92
008e: 6000 001a              braw 0xaa
0092: 302e 000a              movew %fp@(10),%d0
0096: 5340                   subqw #1,%d0
0098: 3d40 000a              movew %d0,%fp@(10)
009c: 6000 ffd4              braw 0x72
00a0: 2f2e 000c              movel %fp@(12),%sp@-
00a4: 3f2e 0008              movew %fp@(8),%sp@-
00a8: a963                   TRAP _SetCtlValue
00aa: 4e5e                   unlk %fp
00ac: 205f                   moveal %sp@+,%a0
00ae: 508f                   addql #8,%sp
00b0: 4ed0                   jmp %a0@
00b2: 0000 0000              orib #0,%d0

; ===== entry JT[99] A5+826 =====
00b6: 4e56 0000              linkw %fp,#0
00ba: 4aae 000c              tstl %fp@(12)
00be: 6600 0006              bnew 0xc6
00c2: 6000 003a              braw 0xfe
00c6: 0c6e 0001 000a         cmpiw #1,%fp@(10)
00cc: 6f00 0026              blew 0xf4
00d0: 206e 000c              moveal %fp@(12),%a0
00d4: 2050                   moveal %a0@,%a0
00d6: 2d50 000c              movel %a0@,%fp@(12)
00da: 4aae 000c              tstl %fp@(12)
00de: 6600 0006              bnew 0xe6
00e2: 6000 001a              braw 0xfe
00e6: 302e 000a              movew %fp@(10),%d0
00ea: 5340                   subqw #1,%d0
00ec: 3d40 000a              movew %d0,%fp@(10)
00f0: 6000 ffd4              braw 0xc6
00f4: 2f2e 000c              movel %fp@(12),%sp@-
00f8: 3f2e 0008              movew %fp@(8),%sp@-
00fc: a95d                   TRAP _HiliteControl
00fe: 4e5e                   unlk %fp
0100: 205f                   moveal %sp@+,%a0
0102: 508f                   addql #8,%sp
0104: 4ed0                   jmp %a0@
0106: 0000 0000              orib #0,%d0

; ===== entry JT[100] A5+834 =====
010a: 4e56 fffe              linkw %fp,#-2
010e: 426e fffe              clrw %fp@(-2)
0112: 4aae 0008              tstl %fp@(8)
0116: 6700 0028              beqw 0x140
011a: 302e fffe              movew %fp@(-2),%d0
011e: 5240                   addqw #1,%d0
0120: 3d40 fffe              movew %d0,%fp@(-2)
0124: 2f2e 0008              movel %fp@(8),%sp@-
0128: 302e fffe              movew %fp@(-2),%d0
012c: 48c0                   extl %d0
012e: 2f00                   movel %d0,%sp@-
0130: a95b                   TRAP _SetCRefCon
0132: 206e 0008              moveal %fp@(8),%a0
0136: 2050                   moveal %a0@,%a0
0138: 2d50 0008              movel %a0@,%fp@(8)
013c: 6000 ffd4              braw 0x112
0140: 4e5e                   unlk %fp
0142: 2e9f                   movel %sp@+,%sp@
0144: 4e75                   rts

; ===== entry JT[101] A5+842 =====
0146: 4e56 fee6              linkw %fp,#-282
014a: 48e7 1000              moveml %d3,%sp@-
014e: 598f                   subql #4,%sp
0150: 3f3c 03e9              movew #1001,%sp@-
0154: 42a7                   clrl %sp@-
0156: 2f3c ffff ffff         movel #-1,%sp@-
015c: a97c                   TRAP _GetNewDialog
015e: 2d5f fffa              movel %sp@+,%fp@(-6)
0162: 2f2e fffa              movel %fp@(-6),%sp@-
0166: a873                   TRAP _SetPort
0168: 598f                   subql #4,%sp
016a: 2f3c 5049 4354         movel #1346978644,%sp@-
0170: 3f3c 138b              movew #5003,%sp@-
0174: a9a0                   TRAP _GetResource
0176: 2d5f fff6              movel %sp@+,%fp@(-10)
017a: 598f                   subql #4,%sp
017c: 2f3c 5049 4354         movel #1346978644,%sp@-
0182: 3f3c 138c              movew #5004,%sp@-
0186: a9a0                   TRAP _GetResource
0188: 2d5f fff2              movel %sp@+,%fp@(-14)
018c: 4ead 019a              jsr %a5@(410)   ; JT[47] -> CODE2:2ea0
0190: 558f                   subql #2,%sp
0192: 487a 015a              pea %pc@(0x2ee)
0196: a997                   TRAP _OpenResFile
0198: 3d5f ffea              movew %sp@+,%fp@(-22)
019c: 598f                   subql #4,%sp
019e: 2f3c 4753 4e44         movel #1196641860,%sp@-
01a4: 487a 0156              pea %pc@(0x2fc)
01a8: a9a1                   TRAP _GetNamedResource
01aa: 2d5f ffe6              movel %sp@+,%fp@(-26)
01ae: 4aae ffe6              tstl %fp@(-26)
01b2: 6700 003c              beqw 0x1f0
01b6: 2f2e ffe6              movel %fp@(-26),%sp@-
01ba: 4ead 0072              jsr %a5@(114)   ; JT[10] -> CODE1:0b3c
01be: 206e ffe6              moveal %fp@(-26),%a0
01c2: 2b50 a4f4              movel %a0@,%a5@(-23308)
01c6: 598f                   subql #4,%sp
01c8: 2f2e ffe6              movel %fp@(-26),%sp@-
01cc: 4ead 006a              jsr %a5@(106)   ; JT[9] -> CODE1:0aee
01d0: 2b5f a3fc              movel %sp@+,%a5@(-23556)
01d4: 2b7c 0000 0064         movel #100,%a5@(-23432)  [+a478]
01dc: 2b7c 0000 001e         movel #30,%a5@(-23680)  [+a380]
01e4: 4aad a380              tstl %a5@(-23680)
01e8: 6f00 0006              blew 0x1f0
01ec: 6000 fff6              braw 0x1e4
01f0: 2f2e fff2              movel %fp@(-14),%sp@-
01f4: 206e fffa              moveal %fp@(-6),%a0
01f8: 4868 0010              pea %a0@(16)
01fc: a8f6                   TRAP _DrawPicture
01fe: 422e ffed              clrb %fp@(-19)
0202: 598f                   subql #4,%sp
0204: a975                   TRAP _TickCount
0206: 2d5f ffee              movel %sp@+,%fp@(-18)
020a: 558f                   subql #2,%sp
020c: a974                   TRAP _Button
020e: 4a1f                   tstb %sp@+
0210: 6600 0070              bnew 0x282
0214: 598f                   subql #4,%sp
0216: a975                   TRAP _TickCount
0218: 201f                   movel %sp@+,%d0
021a: b0ae ffee              cmpl %fp@(-18),%d0
021e: 6f00 005e              blew 0x27e
0222: 4a2e ffed              tstb %fp@(-19)
0226: 6700 0032              beqw 0x25a
022a: 2f2e fff2              movel %fp@(-14),%sp@-
022e: 206e fffa              moveal %fp@(-6),%a0
0232: 4868 0010              pea %a0@(16)
0236: a8f6                   TRAP _DrawPicture
0238: 422e ffed              clrb %fp@(-19)
023c: 598f                   subql #4,%sp
023e: a975                   TRAP _TickCount
0240: 201f                   movel %sp@+,%d0
0242: 558f                   subql #2,%sp
0244: 2600                   movel %d0,%d3
0246: a861                   TRAP _Random
0248: 301f                   movew %sp@+,%d0
024a: 0240 00ff              andiw #255,%d0
024e: 48c0                   extl %d0
0250: d680                   addl %d0,%d3
0252: 2d43 ffee              movel %d3,%fp@(-18)
0256: 6000 0026              braw 0x27e
025a: 2f2e fff6              movel %fp@(-10),%sp@-
025e: 206e fffa              moveal %fp@(-6),%a0
0262: 4868 0010              pea %a0@(16)
0266: a8f6                   TRAP _DrawPicture
0268: 598f                   subql #4,%sp
026a: a975                   TRAP _TickCount
026c: 201f                   movel %sp@+,%d0
026e: 0680 0000 0014         addil #20,%d0
0274: 2d40 ffee              movel %d0,%fp@(-18)
0278: 1d7c 0001 ffed         moveb #1,%fp@(-19)
027e: 6000 ff8a              braw 0x20a
0282: 4aad a37c              tstl %a5@(-23684)
0286: 6f00 0036              blew 0x2be
028a: 2b6d a47c a4f0         movel %a5@(-23428),%a5@(-23312)
0290: 2b6d a384 a3f8         movel %a5@(-23676),%a5@(-23560)
0296: 2b7c 0000 006e         movel #110,%a5@(-23436)  [+a474]
029e: 2b7c 0000 001d         movel #29,%a5@(-23680)  [+a380]
02a6: 4aad a380              tstl %a5@(-23680)
02aa: 6f00 0006              blew 0x2b2
02ae: 6000 fff6              braw 0x2a6
02b2: 4aad a37c              tstl %a5@(-23684)
02b6: 6f00 0006              blew 0x2be
02ba: 6000 fff6              braw 0x2b2
02be: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:2ef0
02c2: 2f2e ffe6              movel %fp@(-26),%sp@-
02c6: a9a3                   TRAP _ReleaseResource
02c8: 3f2e ffea              movew %fp@(-22),%sp@-
02cc: a99a                   TRAP _CloseResFile
02ce: 2f2e fff6              movel %fp@(-10),%sp@-
02d2: a9a3                   TRAP _ReleaseResource
02d4: 2f2e fff2              movel %fp@(-14),%sp@-
02d8: a9a3                   TRAP _ReleaseResource
02da: 2f2d a1d2              movel %a5@(-24110),%sp@-
02de: a873                   TRAP _SetPort
02e0: 2f2e fffa              movel %fp@(-6),%sp@-
02e4: a983                   TRAP _DisposDialog
02e6: 4cdf 0008              moveml %sp@+,%d3
02ea: 4e5e                   unlk %fp
02ec: 4e75                   rts
02ee: 0d47                   bchg %d6,%d7
02f0: 6175                   bsrs 0x367
02f2: 6e74                   bgts 0x368
02f4: 6c65                   bges 0x35b
02f6: 742e                   moveq #46,%d2
02f8: 736e                   .short 0x736e
02fa: 6473                   bccs 0x36f
02fc: 0a41 7070              eoriw #28784,%d1
0300: 7265                   moveq #101,%d1
0302: 6e74                   bgts 0x378
0304: 6963                   bvss 0x369
0306: 6500 0000              bcsw 0x308
030a: 0000 4e56              orib #86,%d0
030e: fff0                   .short 0xfff0
0310: 4ead 0182              jsr %a5@(386)   ; JT[44] -> CODE2:31ba
0314: 4ead 019a              jsr %a5@(410)   ; JT[47] -> CODE2:2ea0
0318: 558f                   subql #2,%sp
031a: 487a 0148              pea %pc@(0x464)
031e: a997                   TRAP _OpenResFile
0320: 3d5f fff2              movew %sp@+,%fp@(-14)
0324: 598f                   subql #4,%sp
0326: 2f3c 4753 4e44         movel #1196641860,%sp@-
032c: 487a 0144              pea %pc@(0x472)
0330: a9a1                   TRAP _GetNamedResource
0332: 2d5f fffc              movel %sp@+,%fp@(-4)
0336: 4aae fffc              tstl %fp@(-4)
033a: 6600 0014              bnew 0x350
033e: 598f                   subql #4,%sp
0340: 2f3c 4753 4e44         movel #1196641860,%sp@-
0346: 487a 0130              pea %pc@(0x478)
034a: a9a1                   TRAP _GetNamedResource
034c: 2d5f fffc              movel %sp@+,%fp@(-4)
0350: 4aae fffc              tstl %fp@(-4)
0354: 6700 003c              beqw 0x392
0358: 2f2e fffc              movel %fp@(-4),%sp@-
035c: 4ead 0072              jsr %a5@(114)   ; JT[10] -> CODE1:0b3c
0360: 206e fffc              moveal %fp@(-4),%a0
0364: 2b50 a4f4              movel %a0@,%a5@(-23308)
0368: 598f                   subql #4,%sp
036a: 2f2e fffc              movel %fp@(-4),%sp@-
036e: 4ead 006a              jsr %a5@(106)   ; JT[9] -> CODE1:0aee
0372: 2b5f a3fc              movel %sp@+,%a5@(-23556)
0376: 2b7c 0000 0064         movel #100,%a5@(-23432)  [+a478]
037e: 2b7c 0000 001e         movel #30,%a5@(-23680)  [+a380]
0386: 4aad a380              tstl %a5@(-23680)
038a: 6f00 0006              blew 0x392
038e: 6000 fff6              braw 0x386
0392: a852                   TRAP _HideCursor
0394: 486e fff4              pea %fp@(-12)
0398: 4267                   clrw %sp@-
039a: 4267                   clrw %sp@-
039c: 3f3c 0004              movew #4,%sp@-
03a0: 3f3c 0004              movew #4,%sp@-
03a4: a8a7                   TRAP _SetRect
03a6: 558f                   subql #2,%sp
03a8: a974                   TRAP _Button
03aa: 4a1f                   tstb %sp@+
03ac: 6600 005a              bnew 0x408
03b0: 486e fff4              pea %fp@(-12)
03b4: 3f3c 00ac              movew #172,%sp@-
03b8: 3f3c 0068              movew #104,%sp@-
03bc: a8a8                   TRAP _OffsetRect
03be: 0c6e 01ff fff6         cmpiw #511,%fp@(-10)
03c4: 6f00 000e              blew 0x3d4
03c8: 486e fff4              pea %fp@(-12)
03cc: 3f3c fe00              movew #-512,%sp@-
03d0: 4267                   clrw %sp@-
03d2: a8a8                   TRAP _OffsetRect
03d4: 0c6e 015b fff8         cmpiw #347,%fp@(-8)
03da: 6f00 000e              blew 0x3ea
03de: 486e fff4              pea %fp@(-12)
03e2: 4267                   clrw %sp@-
03e4: 3f3c fea4              movew #-348,%sp@-
03e8: a8a8                   TRAP _OffsetRect
03ea: 486d a1bc              pea %a5@(-24132)
03ee: 206d a1d2              moveal %a5@(-24110),%a0
03f2: 4868 0002              pea %a0@(2)
03f6: 486e fff4              pea %fp@(-12)
03fa: 486e fff4              pea %fp@(-12)
03fe: 4267                   clrw %sp@-
0400: 42a7                   clrl %sp@-
0402: a8ec                   TRAP _CopyBits
0404: 6000 ffa0              braw 0x3a6
0408: 4aad a37c              tstl %a5@(-23684)
040c: 6f00 0036              blew 0x444
0410: 2b6d a47c a4f0         movel %a5@(-23428),%a5@(-23312)
0416: 2b6d a384 a3f8         movel %a5@(-23676),%a5@(-23560)
041c: 2b7c 0000 006e         movel #110,%a5@(-23436)  [+a474]
0424: 2b7c 0000 001d         movel #29,%a5@(-23680)  [+a380]
042c: 4aad a380              tstl %a5@(-23680)
0430: 6f00 0006              blew 0x438
0434: 6000 fff6              braw 0x42c
0438: 4aad a37c              tstl %a5@(-23684)
043c: 6f00 0006              blew 0x444
0440: 6000 fff6              braw 0x438
0444: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:2ef0
0448: 2f2e fffc              movel %fp@(-4),%sp@-
044c: a9a3                   TRAP _ReleaseResource
044e: 3f2e fff2              movew %fp@(-14),%sp@-
0452: a99a                   TRAP _CloseResFile
0454: 4ead 0192              jsr %a5@(402)   ; JT[46] -> CODE2:3034
0458: a937                   TRAP _DrawMenuBar
045a: 4ead 018a              jsr %a5@(394)   ; JT[45] -> CODE2:300a
045e: a853                   TRAP _ShowCursor
0460: 4e5e                   unlk %fp
0462: 4e75                   rts
0464: 0d47                   bchg %d6,%d7
0466: 6175                   bsrs 0x4dd
0468: 6e74                   bgts 0x4de
046a: 6c65                   bges 0x4d1
046c: 742e                   moveq #46,%d2
046e: 736e                   .short 0x736e
0470: 6473                   bccs 0x4e5
0472: 054d 7573              movepl %a5@(30067),%d2
0476: 6963                   bvss 0x4db
0478: 0b42                   bchg %d5,%d2
047a: 7269                   moveq #105,%d1
047c: 6566                   bcss 0x4e4
047e: 204d                   moveal %a5,%a0
0480: 7573                   .short 0x7573
0482: 6963                   bvss 0x4e7
0484: 0000 0000              orib #0,%d0

; ===== entry JT[95] A5+794 =====
0488: 4e56 0000              linkw %fp,#0
048c: 4ead 0162              jsr %a5@(354)   ; JT[40] -> CODE2:3382
0490: 4e5e                   unlk %fp
0492: 4e75                   rts
0494: 0000 0000              orib #0,%d0

; ===== entry JT[102] A5+850 =====
0498: 4e56 fffa              linkw %fp,#-6
049c: 598f                   subql #4,%sp
049e: 3f3c 03ed              movew #1005,%sp@-
04a2: 42a7                   clrl %sp@-
04a4: 2f3c ffff ffff         movel #-1,%sp@-
04aa: a97c                   TRAP _GetNewDialog
04ac: 2d5f fffa              movel %sp@+,%fp@(-6)
04b0: 42a7                   clrl %sp@-
04b2: 486e fffe              pea %fp@(-2)
04b6: a991                   TRAP _ModalDialog
04b8: 0c6e 0001 fffe         cmpiw #1,%fp@(-2)
04be: 6600 fff0              bnew 0x4b0
04c2: 2f2e fffa              movel %fp@(-6),%sp@-
04c6: a983                   TRAP _DisposDialog
04c8: 4e5e                   unlk %fp
04ca: 4e75                   rts
04cc: 0000 0000              orib #0,%d0

; ===== entry JT[103] A5+858 =====
04d0: 4e56 ffc0              linkw %fp,#-64
04d4: 426e fffe              clrw %fp@(-2)
04d8: 3f3c ffff              movew #-1,%sp@-
04dc: 4267                   clrw %sp@-
04de: 201f                   movel %sp@+,%d0
04e0: a032                   TRAP _FlushEvents
04e2: 598f                   subql #4,%sp
04e4: 3f3c 03ec              movew #1004,%sp@-
04e8: 42a7                   clrl %sp@-
04ea: 2f3c ffff ffff         movel #-1,%sp@-
04f0: a97c                   TRAP _GetNewDialog
04f2: 2d5f fffa              movel %sp@+,%fp@(-6)
04f6: 206e fffa              moveal %fp@(-6),%a0
04fa: 2d68 008c fff6         movel %a0@(140),%fp@(-10)
0500: 2f2e fff6              movel %fp@(-10),%sp@-
0504: 4ead 0342              jsr %a5@(834)   ; JT[100] -> CODE7:010a
0508: 2f2e fffa              movel %fp@(-6),%sp@-
050c: a981                   TRAP _DrawDialog
050e: 2f2e fff6              movel %fp@(-10),%sp@-
0512: 3f3c 0001              movew #1,%sp@-
0516: 3f3c 0001              movew #1,%sp@-
051a: 4ead 033a              jsr %a5@(826)   ; JT[99] -> CODE7:00b6
051e: 2f2e fff6              movel %fp@(-10),%sp@-
0522: 3f3c 0001              movew #1,%sp@-
0526: 4267                   clrw %sp@-
0528: 4ead 033a              jsr %a5@(826)   ; JT[99] -> CODE7:00b6
052c: 2f2e fff6              movel %fp@(-10),%sp@-
0530: 3f3c 0002              movew #2,%sp@-
0534: 3f3c 0001              movew #1,%sp@-
0538: 4ead 033a              jsr %a5@(826)   ; JT[99] -> CODE7:00b6
053c: 2f2e fff6              movel %fp@(-10),%sp@-
0540: 3f3c 0002              movew #2,%sp@-
0544: 4267                   clrw %sp@-
0546: 4ead 033a              jsr %a5@(826)   ; JT[99] -> CODE7:00b6
054a: 2f2e fffa              movel %fp@(-6),%sp@-
054e: a873                   TRAP _SetPort
0550: 558f                   subql #2,%sp
0552: 3f3c ffff              movew #-1,%sp@-
0556: 486e ffe2              pea %fp@(-30)
055a: a970                   TRAP _GetNextEvent
055c: 4a1f                   tstb %sp@+
055e: 6600 0006              bnew 0x566
0562: 6000 ffec              braw 0x550
0566: 302e ffe2              movew %fp@(-30),%d0
056a: 0c40 0002              cmpiw #2,%d0
056e: 6600 002e              bnew 0x59e
0572: 486e ffec              pea %fp@(-20)
0576: a871                   TRAP _GlobalToLocal
0578: 558f                   subql #2,%sp
057a: 2f2e ffec              movel %fp@(-20),%sp@-
057e: 2f2e fffa              movel %fp@(-6),%sp@-
0582: 486e fff2              pea %fp@(-14)
0586: a96c                   TRAP _FindControl
0588: 3d5f ffe0              movew %sp@+,%fp@(-32)
058c: 598f                   subql #4,%sp
058e: 2f2e fff2              movel %fp@(-14),%sp@-
0592: a95a                   TRAP _GetCRefCon
0594: 201f                   movel %sp@+,%d0
0596: 3d40 fffe              movew %d0,%fp@(-2)
059a: 6000 007e              braw 0x61a
059e: 0c40 0001              cmpiw #1,%d0
05a2: 6600 0076              bnew 0x61a
05a6: 486e ffec              pea %fp@(-20)
05aa: a871                   TRAP _GlobalToLocal
05ac: 558f                   subql #2,%sp
05ae: 2f2e ffec              movel %fp@(-20),%sp@-
05b2: 2f2e fffa              movel %fp@(-6),%sp@-
05b6: 486e fff2              pea %fp@(-14)
05ba: a96c                   TRAP _FindControl
05bc: 3d5f ffe0              movew %sp@+,%fp@(-32)
05c0: 4aae fff2              tstl %fp@(-14)
05c4: 6700 0054              beqw 0x61a
05c8: 598f                   subql #4,%sp
05ca: 2f2e fff2              movel %fp@(-14),%sp@-
05ce: a95a                   TRAP _GetCRefCon
05d0: 201f                   movel %sp@+,%d0
05d2: 3d40 fffe              movew %d0,%fp@(-2)
05d6: 302e fffe              movew %fp@(-2),%d0
05da: 0c40 0001              cmpiw #1,%d0
05de: 6700 000a              beqw 0x5ea
05e2: 0c40 0002              cmpiw #2,%d0
05e6: 6600 0032              bnew 0x61a
05ea: 2f2e fff6              movel %fp@(-10),%sp@-
05ee: 3f2e fffe              movew %fp@(-2),%sp@-
05f2: 3f3c 0001              movew #1,%sp@-
05f6: 4ead 033a              jsr %a5@(826)   ; JT[99] -> CODE7:00b6
05fa: 558f                   subql #2,%sp
05fc: a973                   TRAP _StillDown
05fe: 4a1f                   tstb %sp@+
0600: 6700 0006              beqw 0x608
0604: 6000 fff4              braw 0x5fa
0608: 2f2e fff6              movel %fp@(-10),%sp@-
060c: 3f2e fffe              movew %fp@(-2),%sp@-
0610: 4267                   clrw %sp@-
0612: 4ead 033a              jsr %a5@(826)   ; JT[99] -> CODE7:00b6
0616: 426e fffe              clrw %fp@(-2)
061a: 3f2e fffe              movew %fp@(-2),%sp@-
061e: 486e ffc0              pea %fp@(-64)
0622: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
0626: 486e ffc0              pea %fp@(-64)
062a: 3f3c 0001              movew #1,%sp@-
062e: 3f3c 0002              movew #2,%sp@-
0632: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
0636: 486e ffc0              pea %fp@(-64)
063a: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
063e: 6700 ff10              beqw 0x550
0642: 2f2d a1d2              movel %a5@(-24110),%sp@-
0646: a873                   TRAP _SetPort
0648: 2f2e fffa              movel %fp@(-6),%sp@-
064c: a983                   TRAP _DisposDialog
064e: 0c6e 0001 fffe         cmpiw #1,%fp@(-2)
0654: 6600 000a              bnew 0x660
0658: 4ead 0322              jsr %a5@(802)   ; JT[96] -> CODE7:0008
065c: 6000 0006              braw 0x664
0660: 4ead 0352              jsr %a5@(850)   ; JT[102] -> CODE7:0498
0664: 4e5e                   unlk %fp
0666: 4e75                   rts
0668: 0000 0000              orib #0,%d0

; ===== entry JT[105] A5+874 =====
066c: 4e56 fffc              linkw %fp,#-4
0670: 2f07                   movel %d7,%sp@-
0672: 7001                   moveq #1,%d0
0674: 7e0a                   moveq #10,%d7
0676: 9e40                   subw %d0,%d7
0678: 6d00 0020              bltw 0x69a
067c: 3d40 fffe              movew %d0,%fp@(-2)
0680: 206e 0008              moveal %fp@(8),%a0
0684: 2f28 fff6              movel %a0@(-10),%sp@-
0688: 3f2e fffe              movew %fp@(-2),%sp@-
068c: 4267                   clrw %sp@-
068e: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE7:0062
0692: 526e fffe              addqw #1,%fp@(-2)
0696: 51cf ffe8              dbf %d7,0x680
069a: 2e1f                   movel %sp@+,%d7
069c: 4a2d a2ed              tstb %a5@(-23827)
06a0: 6700 0086              beqw 0x728
06a4: 206e 0008              moveal %fp@(8),%a0
06a8: 2f28 fff6              movel %a0@(-10),%sp@-
06ac: 3f3c 0001              movew #1,%sp@-
06b0: 4267                   clrw %sp@-
06b2: 4ead 033a              jsr %a5@(826)   ; JT[99] -> CODE7:00b6
06b6: 206e 0008              moveal %fp@(8),%a0
06ba: 2f28 fff6              movel %a0@(-10),%sp@-
06be: 3f3c 0002              movew #2,%sp@-
06c2: 4267                   clrw %sp@-
06c4: 4ead 033a              jsr %a5@(826)   ; JT[99] -> CODE7:00b6
06c8: 206e 0008              moveal %fp@(8),%a0
06cc: 2f28 fff6              movel %a0@(-10),%sp@-
06d0: 3f3c 0003              movew #3,%sp@-
06d4: 4267                   clrw %sp@-
06d6: 4ead 033a              jsr %a5@(826)   ; JT[99] -> CODE7:00b6
06da: 206e 0008              moveal %fp@(8),%a0
06de: 2f28 fff6              movel %a0@(-10),%sp@-
06e2: 3f3c 0004              movew #4,%sp@-
06e6: 4267                   clrw %sp@-
06e8: 4ead 033a              jsr %a5@(826)   ; JT[99] -> CODE7:00b6
06ec: 206e 0008              moveal %fp@(8),%a0
06f0: 2f28 fff6              movel %a0@(-10),%sp@-
06f4: 102d a1e5              moveb %a5@(-24091),%d0
06f8: 4880                   extw %d0
06fa: 7204                   moveq #4,%d1
06fc: 9240                   subw %d0,%d1
06fe: 3f01                   movew %d1,%sp@-
0700: 3f3c 0001              movew #1,%sp@-
0704: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE7:0062
0708: 206e 0008              moveal %fp@(8),%a0
070c: 2f28 fff6              movel %a0@(-10),%sp@-
0710: 102d a1e6              moveb %a5@(-24090),%d0
0714: 4880                   extw %d0
0716: 7208                   moveq #8,%d1
0718: 9240                   subw %d0,%d1
071a: 3f01                   movew %d1,%sp@-
071c: 3f3c 0001              movew #1,%sp@-
0720: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE7:0062
0724: 6000 006e              braw 0x794
0728: 206e 0008              moveal %fp@(8),%a0
072c: 2f28 fff6              movel %a0@(-10),%sp@-
0730: 3f3c 0001              movew #1,%sp@-
0734: 3f3c 00ff              movew #255,%sp@-
0738: 4ead 033a              jsr %a5@(826)   ; JT[99] -> CODE7:00b6
073c: 206e 0008              moveal %fp@(8),%a0
0740: 2f28 fff6              movel %a0@(-10),%sp@-
0744: 3f3c 0002              movew #2,%sp@-
0748: 3f3c 00ff              movew #255,%sp@-
074c: 4ead 033a              jsr %a5@(826)   ; JT[99] -> CODE7:00b6
0750: 206e 0008              moveal %fp@(8),%a0
0754: 2f28 fff6              movel %a0@(-10),%sp@-
0758: 3f3c 0003              movew #3,%sp@-
075c: 3f3c 00ff              movew #255,%sp@-
0760: 4ead 033a              jsr %a5@(826)   ; JT[99] -> CODE7:00b6
0764: 206e 0008              moveal %fp@(8),%a0
0768: 2f28 fff6              movel %a0@(-10),%sp@-
076c: 3f3c 0004              movew #4,%sp@-
0770: 3f3c 00ff              movew #255,%sp@-
0774: 4ead 033a              jsr %a5@(826)   ; JT[99] -> CODE7:00b6
0778: 206e 0008              moveal %fp@(8),%a0
077c: 2f28 fff6              movel %a0@(-10),%sp@-
0780: 102d a1e6              moveb %a5@(-24090),%d0
0784: 4880                   extw %d0
0786: 7208                   moveq #8,%d1
0788: 9240                   subw %d0,%d1
078a: 3f01                   movew %d1,%sp@-
078c: 3f3c 0001              movew #1,%sp@-
0790: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE7:0062
0794: 4e5e                   unlk %fp
0796: 2e9f                   movel %sp@+,%sp@
0798: 4e75                   rts
079a: 0000 0000              orib #0,%d0

; ===== entry JT[104] A5+866 =====
079e: 4e56 ffc0              linkw %fp,#-64
07a2: 426e fffe              clrw %fp@(-2)
07a6: 3f3c ffff              movew #-1,%sp@-
07aa: 4267                   clrw %sp@-
07ac: 201f                   movel %sp@+,%d0
07ae: a032                   TRAP _FlushEvents
07b0: 598f                   subql #4,%sp
07b2: 3f3c 03ea              movew #1002,%sp@-
07b6: 42a7                   clrl %sp@-
07b8: 2f3c ffff ffff         movel #-1,%sp@-
07be: a97c                   TRAP _GetNewDialog
07c0: 2d5f fffa              movel %sp@+,%fp@(-6)
07c4: 206e fffa              moveal %fp@(-6),%a0
07c8: 2d68 008c fff6         movel %a0@(140),%fp@(-10)
07ce: 2f2e fff6              movel %fp@(-10),%sp@-
07d2: 4ead 0342              jsr %a5@(834)   ; JT[100] -> CODE7:010a
07d6: 2f2e fffa              movel %fp@(-6),%sp@-
07da: a873                   TRAP _SetPort
07dc: 2f2e fffa              movel %fp@(-6),%sp@-
07e0: a981                   TRAP _DrawDialog
07e2: 0c2d 0004 a1e5         cmpib #4,%a5@(-24091)
07e8: 57c0                   seq %d0
07ea: 4400                   negb %d0
07ec: c02d a2ed              andb %a5@(-23827),%d0
07f0: 6700 0016              beqw 0x808
07f4: 102d a1e6              moveb %a5@(-24090),%d0
07f8: 4880                   extw %d0
07fa: 5240                   addqw #1,%d0
07fc: 48c0                   extl %d0
07fe: 81fc 0004              divsw #4,%d0
0802: 4840                   swap %d0
0804: 1b40 a1e5              moveb %d0,%a5@(-24091)
0808: 4a2d a2ed              tstb %a5@(-23827)
080c: 6600 0008              bnew 0x816
0810: 1b7c 0004 a1e5         moveb #4,%a5@(-24091)
0816: 2f0e                   movel %fp,%sp@-
0818: 4ead 036a              jsr %a5@(874)   ; JT[105] -> CODE7:066c
081c: 558f                   subql #2,%sp
081e: 3f3c ffff              movew #-1,%sp@-
0822: 486e ffe2              pea %fp@(-30)
0826: a970                   TRAP _GetNextEvent
0828: 4a1f                   tstb %sp@+
082a: 6600 0006              bnew 0x832
082e: 6000 ffec              braw 0x81c
0832: 302e ffe2              movew %fp@(-30),%d0
0836: 0c40 0002              cmpiw #2,%d0
083a: 6600 002e              bnew 0x86a
083e: 486e ffec              pea %fp@(-20)
0842: a871                   TRAP _GlobalToLocal
0844: 558f                   subql #2,%sp
0846: 2f2e ffec              movel %fp@(-20),%sp@-
084a: 2f2e fffa              movel %fp@(-6),%sp@-
084e: 486e fff2              pea %fp@(-14)
0852: a96c                   TRAP _FindControl
0854: 3d5f ffe0              movew %sp@+,%fp@(-32)
0858: 598f                   subql #4,%sp
085a: 2f2e fff2              movel %fp@(-14),%sp@-
085e: a95a                   TRAP _GetCRefCon
0860: 201f                   movel %sp@+,%d0
0862: 3d40 fffe              movew %d0,%fp@(-2)
0866: 6000 01ac              braw 0xa14
086a: 0c40 0001              cmpiw #1,%d0
086e: 6600 01a4              bnew 0xa14
0872: 486e ffec              pea %fp@(-20)
0876: a871                   TRAP _GlobalToLocal
0878: 558f                   subql #2,%sp
087a: 2f2e ffec              movel %fp@(-20),%sp@-
087e: 2f2e fffa              movel %fp@(-6),%sp@-
0882: 486e fff2              pea %fp@(-14)
0886: a96c                   TRAP _FindControl
0888: 3d5f ffe0              movew %sp@+,%fp@(-32)
088c: 4aae fff2              tstl %fp@(-14)
0890: 6700 0182              beqw 0xa14
0894: 598f                   subql #4,%sp
0896: 2f2e fff2              movel %fp@(-14),%sp@-
089a: a95a                   TRAP _GetCRefCon
089c: 201f                   movel %sp@+,%d0
089e: 3d40 fffe              movew %d0,%fp@(-2)
08a2: 302e fffe              movew %fp@(-2),%d0
08a6: 0c40 0008              cmpiw #8,%d0
08aa: 6600 001c              bnew 0x8c8
08ae: 4a2d a1e5              tstb %a5@(-24091)
08b2: 6600 000c              bnew 0x8c0
08b6: 3f3c 0001              movew #1,%sp@-
08ba: a9c8                   TRAP _SysBeep
08bc: 6000 0006              braw 0x8c4
08c0: 422d a1e6              clrb %a5@(-24090)
08c4: 6000 0148              braw 0xa0e
08c8: 0c40 0007              cmpiw #7,%d0
08cc: 6600 0020              bnew 0x8ee
08d0: 0c2d 0001 a1e5         cmpib #1,%a5@(-24091)
08d6: 6600 000c              bnew 0x8e4
08da: 3f3c 0001              movew #1,%sp@-
08de: a9c8                   TRAP _SysBeep
08e0: 6000 0008              braw 0x8ea
08e4: 1b7c 0001 a1e6         moveb #1,%a5@(-24090)
08ea: 6000 0122              braw 0xa0e
08ee: 0c40 0006              cmpiw #6,%d0
08f2: 6600 0020              bnew 0x914
08f6: 0c2d 0002 a1e5         cmpib #2,%a5@(-24091)
08fc: 6600 000c              bnew 0x90a
0900: 3f3c 0001              movew #1,%sp@-
0904: a9c8                   TRAP _SysBeep
0906: 6000 0008              braw 0x910
090a: 1b7c 0002 a1e6         moveb #2,%a5@(-24090)
0910: 6000 00fc              braw 0xa0e
0914: 0c40 0005              cmpiw #5,%d0
0918: 6600 0020              bnew 0x93a
091c: 0c2d 0003 a1e5         cmpib #3,%a5@(-24091)
0922: 6600 000c              bnew 0x930
0926: 3f3c 0001              movew #1,%sp@-
092a: a9c8                   TRAP _SysBeep
092c: 6000 0008              braw 0x936
0930: 1b7c 0003 a1e6         moveb #3,%a5@(-24090)
0936: 6000 00d6              braw 0xa0e
093a: 0c40 0004              cmpiw #4,%d0
093e: 6600 001c              bnew 0x95c
0942: 4a2d a1e6              tstb %a5@(-24090)
0946: 6600 000c              bnew 0x954
094a: 3f3c 0001              movew #1,%sp@-
094e: a9c8                   TRAP _SysBeep
0950: 6000 0006              braw 0x958
0954: 422d a1e5              clrb %a5@(-24091)
0958: 6000 00b4              braw 0xa0e
095c: 0c40 0003              cmpiw #3,%d0
0960: 6600 0020              bnew 0x982
0964: 0c2d 0001 a1e6         cmpib #1,%a5@(-24090)
096a: 6600 000c              bnew 0x978
096e: 3f3c 0001              movew #1,%sp@-
0972: a9c8                   TRAP _SysBeep
0974: 6000 0008              braw 0x97e
0978: 1b7c 0001 a1e5         moveb #1,%a5@(-24091)
097e: 6000 008e              braw 0xa0e
0982: 0c40 0002              cmpiw #2,%d0
0986: 6600 0020              bnew 0x9a8
098a: 0c2d 0002 a1e6         cmpib #2,%a5@(-24090)
0990: 6600 000c              bnew 0x99e
0994: 3f3c 0001              movew #1,%sp@-
0998: a9c8                   TRAP _SysBeep
099a: 6000 0008              braw 0x9a4
099e: 1b7c 0002 a1e5         moveb #2,%a5@(-24091)
09a4: 6000 0068              braw 0xa0e
09a8: 0c40 0001              cmpiw #1,%d0
09ac: 6600 0020              bnew 0x9ce
09b0: 0c2d 0003 a1e6         cmpib #3,%a5@(-24090)
09b6: 6600 000c              bnew 0x9c4
09ba: 3f3c 0001              movew #1,%sp@-
09be: a9c8                   TRAP _SysBeep
09c0: 6000 0008              braw 0x9ca
09c4: 1b7c 0003 a1e5         moveb #3,%a5@(-24091)
09ca: 6000 0042              braw 0xa0e
09ce: 0c40 0009              cmpiw #9,%d0
09d2: 6700 000a              beqw 0x9de
09d6: 0c40 000a              cmpiw #10,%d0
09da: 6600 0032              bnew 0xa0e
09de: 2f2e fff6              movel %fp@(-10),%sp@-
09e2: 3f2e fffe              movew %fp@(-2),%sp@-
09e6: 3f3c 0001              movew #1,%sp@-
09ea: 4ead 033a              jsr %a5@(826)   ; JT[99] -> CODE7:00b6
09ee: 558f                   subql #2,%sp
09f0: a973                   TRAP _StillDown
09f2: 4a1f                   tstb %sp@+
09f4: 6700 0006              beqw 0x9fc
09f8: 6000 fff4              braw 0x9ee
09fc: 2f2e fff6              movel %fp@(-10),%sp@-
0a00: 3f2e fffe              movew %fp@(-2),%sp@-
0a04: 4267                   clrw %sp@-
0a06: 4ead 033a              jsr %a5@(826)   ; JT[99] -> CODE7:00b6
0a0a: 426e fffe              clrw %fp@(-2)
0a0e: 2f0e                   movel %fp,%sp@-
0a10: 4ead 036a              jsr %a5@(874)   ; JT[105] -> CODE7:066c
0a14: 3f2e fffe              movew %fp@(-2),%sp@-
0a18: 486e ffc0              pea %fp@(-64)
0a1c: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
0a20: 486e ffc0              pea %fp@(-64)
0a24: 3f3c 0009              movew #9,%sp@-
0a28: 3f3c 000a              movew #10,%sp@-
0a2c: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
0a30: 486e ffc0              pea %fp@(-64)
0a34: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
0a38: 6700 fde2              beqw 0x81c
0a3c: 2f2d a1d2              movel %a5@(-24110),%sp@-
0a40: a873                   TRAP _SetPort
0a42: 2f2e fffa              movel %fp@(-6),%sp@-
0a46: a983                   TRAP _DisposDialog
0a48: 0c6e 000a fffe         cmpiw #10,%fp@(-2)
0a4e: 6600 000a              bnew 0xa5a
0a52: 4ead 0322              jsr %a5@(802)   ; JT[96] -> CODE7:0008
0a56: 6000 0006              braw 0xa5e
0a5a: 4ead 035a              jsr %a5@(858)   ; JT[103] -> CODE7:04d0
0a5e: 4e5e                   unlk %fp
0a60: 4e75                   rts
0a62: 0000 0000              orib #0,%d0
0a66: 4e56 0000              linkw %fp,#0
0a6a: 2f3c 0000 0002         movel #2,%sp@-
0a70: 3f3c 0001              movew #1,%sp@-
0a74: a93a                   TRAP _DisableItem
0a76: 2f3c 0000 0002         movel #2,%sp@-
0a7c: 3f3c 0002              movew #2,%sp@-
0a80: a93a                   TRAP _DisableItem
0a82: 2f3c 0000 0002         movel #2,%sp@-
0a88: 3f3c 0006              movew #6,%sp@-
0a8c: a93a                   TRAP _DisableItem
0a8e: 4e5e                   unlk %fp
0a90: 4e75                   rts
0a92: 0000 0000              orib #0,%d0

; ===== entry JT[107] A5+890 =====
0a96: 4e56 fffe              linkw %fp,#-2
0a9a: 2f07                   movel %d7,%sp@-
0a9c: 7001                   moveq #1,%d0
0a9e: 7e0c                   moveq #12,%d7
0aa0: 9e40                   subw %d0,%d7
0aa2: 6d00 0020              bltw 0xac4
0aa6: 3d40 fffe              movew %d0,%fp@(-2)
0aaa: 206e 0008              moveal %fp@(8),%a0
0aae: 2f28 ffe6              movel %a0@(-26),%sp@-
0ab2: 3f2e fffe              movew %fp@(-2),%sp@-
0ab6: 4267                   clrw %sp@-
0ab8: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE7:0062
0abc: 526e fffe              addqw #1,%fp@(-2)
0ac0: 51cf ffe8              dbf %d7,0xaaa
0ac4: 2e1f                   movel %sp@+,%d7
0ac6: 4a2d a2ed              tstb %a5@(-23827)
0aca: 6700 00a8              beqw 0xb74
0ace: 206e 0008              moveal %fp@(8),%a0
0ad2: 2f28 ffe6              movel %a0@(-26),%sp@-
0ad6: 3f3c 0001              movew #1,%sp@-
0ada: 4267                   clrw %sp@-
0adc: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE7:0062
0ae0: 206e 0008              moveal %fp@(8),%a0
0ae4: 2f28 ffe6              movel %a0@(-26),%sp@-
0ae8: 3f3c 0002              movew #2,%sp@-
0aec: 3f3c 0001              movew #1,%sp@-
0af0: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE7:0062
0af4: 206e 0008              moveal %fp@(8),%a0
0af8: 2f28 ffe6              movel %a0@(-26),%sp@-
0afc: 3f3c 0007              movew #7,%sp@-
0b00: 4267                   clrw %sp@-
0b02: 4ead 033a              jsr %a5@(826)   ; JT[99] -> CODE7:00b6
0b06: 206e 0008              moveal %fp@(8),%a0
0b0a: 2f28 ffe6              movel %a0@(-26),%sp@-
0b0e: 3f3c 0008              movew #8,%sp@-
0b12: 4267                   clrw %sp@-
0b14: 4ead 033a              jsr %a5@(826)   ; JT[99] -> CODE7:00b6
0b18: 206e 0008              moveal %fp@(8),%a0
0b1c: 2f28 ffe6              movel %a0@(-26),%sp@-
0b20: 3f3c 0009              movew #9,%sp@-
0b24: 4267                   clrw %sp@-
0b26: 4ead 033a              jsr %a5@(826)   ; JT[99] -> CODE7:00b6
0b2a: 206e 0008              moveal %fp@(8),%a0
0b2e: 2f28 ffe6              movel %a0@(-26),%sp@-
0b32: 3f3c 000a              movew #10,%sp@-
0b36: 4267                   clrw %sp@-
0b38: 4ead 033a              jsr %a5@(826)   ; JT[99] -> CODE7:00b6
0b3c: 206e 0008              moveal %fp@(8),%a0
0b40: 2f28 ffe6              movel %a0@(-26),%sp@-
0b44: 102d a4fa              moveb %a5@(-23302),%d0
0b48: 4880                   extw %d0
0b4a: 5640                   addqw #3,%d0
0b4c: 3f00                   movew %d0,%sp@-
0b4e: 3f3c 0001              movew #1,%sp@-
0b52: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE7:0062
0b56: 206e 0008              moveal %fp@(8),%a0
0b5a: 2f28 ffe6              movel %a0@(-26),%sp@-
0b5e: 102d a520              moveb %a5@(-23264),%d0
0b62: 4880                   extw %d0
0b64: 5e40                   addqw #7,%d0
0b66: 3f00                   movew %d0,%sp@-
0b68: 3f3c 0001              movew #1,%sp@-
0b6c: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE7:0062
0b70: 6000 0092              braw 0xc04
0b74: 206e 0008              moveal %fp@(8),%a0
0b78: 2f28 ffe6              movel %a0@(-26),%sp@-
0b7c: 3f3c 0001              movew #1,%sp@-
0b80: 3f3c 0001              movew #1,%sp@-
0b84: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE7:0062
0b88: 206e 0008              moveal %fp@(8),%a0
0b8c: 2f28 ffe6              movel %a0@(-26),%sp@-
0b90: 3f3c 0002              movew #2,%sp@-
0b94: 4267                   clrw %sp@-
0b96: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE7:0062
0b9a: 206e 0008              moveal %fp@(8),%a0
0b9e: 2f28 ffe6              movel %a0@(-26),%sp@-
0ba2: 3f3c 0007              movew #7,%sp@-
0ba6: 3f3c 00ff              movew #255,%sp@-
0baa: 4ead 033a              jsr %a5@(826)   ; JT[99] -> CODE7:00b6
0bae: 206e 0008              moveal %fp@(8),%a0
0bb2: 2f28 ffe6              movel %a0@(-26),%sp@-
0bb6: 3f3c 0008              movew #8,%sp@-
0bba: 3f3c 00ff              movew #255,%sp@-
0bbe: 4ead 033a              jsr %a5@(826)   ; JT[99] -> CODE7:00b6
0bc2: 206e 0008              moveal %fp@(8),%a0
0bc6: 2f28 ffe6              movel %a0@(-26),%sp@-
0bca: 3f3c 0009              movew #9,%sp@-
0bce: 3f3c 00ff              movew #255,%sp@-
0bd2: 4ead 033a              jsr %a5@(826)   ; JT[99] -> CODE7:00b6
0bd6: 206e 0008              moveal %fp@(8),%a0
0bda: 2f28 ffe6              movel %a0@(-26),%sp@-
0bde: 3f3c 000a              movew #10,%sp@-
0be2: 3f3c 00ff              movew #255,%sp@-
0be6: 4ead 033a              jsr %a5@(826)   ; JT[99] -> CODE7:00b6
0bea: 206e 0008              moveal %fp@(8),%a0
0bee: 2f28 ffe6              movel %a0@(-26),%sp@-
0bf2: 102d a4fa              moveb %a5@(-23302),%d0
0bf6: 4880                   extw %d0
0bf8: 5640                   addqw #3,%d0
0bfa: 3f00                   movew %d0,%sp@-
0bfc: 3f3c 0001              movew #1,%sp@-
0c00: 4ead 0332              jsr %a5@(818)   ; JT[98] -> CODE7:0062
0c04: 4e5e                   unlk %fp
0c06: 2e9f                   movel %sp@+,%sp@
0c08: 4e75                   rts

; ===== entry JT[106] A5+882 =====
0c0a: 4e56 ff9c              linkw %fp,#-100
0c0e: 48e7 1000              moveml %d3,%sp@-
0c12: 3f3c ffff              movew #-1,%sp@-
0c16: 4267                   clrw %sp@-
0c18: 201f                   movel %sp@+,%d0
0c1a: a032                   TRAP _FlushEvents
0c1c: 598f                   subql #4,%sp
0c1e: 3f3c 03eb              movew #1003,%sp@-
0c22: 42a7                   clrl %sp@-
0c24: 2f3c ffff ffff         movel #-1,%sp@-
0c2a: a97c                   TRAP _GetNewDialog
0c2c: 2d5f fffa              movel %sp@+,%fp@(-6)
0c30: 2f2e fffa              movel %fp@(-6),%sp@-
0c34: a873                   TRAP _SetPort
0c36: 2f2e fffa              movel %fp@(-6),%sp@-
0c3a: a981                   TRAP _DrawDialog
0c3c: 206e fffa              moveal %fp@(-6),%a0
0c40: 2d68 008c ffe6         movel %a0@(140),%fp@(-26)
0c46: 2f2e ffe6              movel %fp@(-26),%sp@-
0c4a: 4ead 0342              jsr %a5@(834)   ; JT[100] -> CODE7:010a
0c4e: 2f0e                   movel %fp,%sp@-
0c50: 4ead 037a              jsr %a5@(890)   ; JT[107] -> CODE7:0a96
0c54: 426e fffe              clrw %fp@(-2)
0c58: 422e ffdd              clrb %fp@(-35)
0c5c: 558f                   subql #2,%sp
0c5e: 3f3c ffff              movew #-1,%sp@-
0c62: 486e ffea              pea %fp@(-22)
0c66: a970                   TRAP _GetNextEvent
0c68: 4a1f                   tstb %sp@+
0c6a: 6600 0006              bnew 0xc72
0c6e: 6000 ffec              braw 0xc5c
0c72: 302e ffea              movew %fp@(-22),%d0
0c76: 0c40 0002              cmpiw #2,%d0
0c7a: 6600 002e              bnew 0xcaa
0c7e: 486e fff4              pea %fp@(-12)
0c82: a871                   TRAP _GlobalToLocal
0c84: 558f                   subql #2,%sp
0c86: 2f2e fff4              movel %fp@(-12),%sp@-
0c8a: 2f2e fffa              movel %fp@(-6),%sp@-
0c8e: 486e ffe0              pea %fp@(-32)
0c92: a96c                   TRAP _FindControl
0c94: 3d5f ffe4              movew %sp@+,%fp@(-28)
0c98: 598f                   subql #4,%sp
0c9a: 2f2e ffe0              movel %fp@(-32),%sp@-
0c9e: a95a                   TRAP _GetCRefCon
0ca0: 201f                   movel %sp@+,%d0
0ca2: 3d40 fffe              movew %d0,%fp@(-2)
0ca6: 6000 0292              braw 0xf3a
0caa: 0c40 0001              cmpiw #1,%d0
0cae: 6600 028a              bnew 0xf3a
0cb2: 486e fff4              pea %fp@(-12)
0cb6: a871                   TRAP _GlobalToLocal
0cb8: 558f                   subql #2,%sp
0cba: 2f2e fff4              movel %fp@(-12),%sp@-
0cbe: 2f2e fffa              movel %fp@(-6),%sp@-
0cc2: 486e ffe0              pea %fp@(-32)
0cc6: a96c                   TRAP _FindControl
0cc8: 3d5f ffe4              movew %sp@+,%fp@(-28)
0ccc: 598f                   subql #4,%sp
0cce: 2f2e ffe0              movel %fp@(-32),%sp@-
0cd2: a95a                   TRAP _GetCRefCon
0cd4: 201f                   movel %sp@+,%d0
0cd6: 3d40 fffe              movew %d0,%fp@(-2)
0cda: 302e fffe              movew %fp@(-2),%d0
0cde: 0c40 000b              cmpiw #11,%d0
0ce2: 6700 000a              beqw 0xcee
0ce6: 0c40 000c              cmpiw #12,%d0
0cea: 6600 0036              bnew 0xd22
0cee: 2f2e ffe6              movel %fp@(-26),%sp@-
0cf2: 3f2e fffe              movew %fp@(-2),%sp@-
0cf6: 3f3c 0001              movew #1,%sp@-
0cfa: 4ead 033a              jsr %a5@(826)   ; JT[99] -> CODE7:00b6
0cfe: 558f                   subql #2,%sp
0d00: a973                   TRAP _StillDown
0d02: 4a1f                   tstb %sp@+
0d04: 6700 0006              beqw 0xd0c
0d08: 6000 fff4              braw 0xcfe
0d0c: 2f2e ffe6              movel %fp@(-26),%sp@-
0d10: 3f2e fffe              movew %fp@(-2),%sp@-
0d14: 4267                   clrw %sp@-
0d16: 4ead 033a              jsr %a5@(826)   ; JT[99] -> CODE7:00b6
0d1a: 426e fffe              clrw %fp@(-2)
0d1e: 6000 01a2              braw 0xec2
0d22: 0c40 0001              cmpiw #1,%d0
0d26: 6600 0022              bnew 0xd4a
0d2a: 4a2d a2ed              tstb %a5@(-23827)
0d2e: 6700 0016              beqw 0xd46
0d32: 422d a2ed              clrb %a5@(-23827)
0d36: 1b7c 0004 a520         moveb #4,%a5@(-23264)
0d3c: 422d a523              clrb %a5@(-23261)
0d40: 1d7c 0001 ffdd         moveb #1,%fp@(-35)
0d46: 6000 017a              braw 0xec2
0d4a: 0c40 0002              cmpiw #2,%d0
0d4e: 6600 004e              bnew 0xd9e
0d52: 4a2d a2ed              tstb %a5@(-23827)
0d56: 6600 0042              bnew 0xd9a
0d5a: 4a2d a2ed              tstb %a5@(-23827)
0d5e: 57c0                   seq %d0
0d60: 4400                   negb %d0
0d62: 0c2d 0002 abfb         cmpib #2,%a5@(-21509)
0d68: 57c1                   seq %d1
0d6a: 4401                   negb %d1
0d6c: c001                   andb %d1,%d0
0d6e: 6700 0010              beqw 0xd80
0d72: 598f                   subql #4,%sp
0d74: 3f3c 0002              movew #2,%sp@-
0d78: a949                   TRAP _GetMHandle
0d7a: 3f3c 0002              movew #2,%sp@-
0d7e: a939                   TRAP _EnableItem
0d80: 1b7c 0001 a2ed         moveb #1,%a5@(-23827)
0d86: 102d a4fa              moveb %a5@(-23302),%d0
0d8a: 4880                   extw %d0
0d8c: 5240                   addqw #1,%d0
0d8e: 48c0                   extl %d0
0d90: 81fc 0004              divsw #4,%d0
0d94: 4840                   swap %d0
0d96: 1b40 a520              moveb %d0,%a5@(-23264)
0d9a: 6000 0126              braw 0xec2
0d9e: 0c40 0003              cmpiw #3,%d0
0da2: 6600 001c              bnew 0xdc0
0da6: 4a2d a520              tstb %a5@(-23264)
0daa: 6600 000c              bnew 0xdb8
0dae: 3f3c 0001              movew #1,%sp@-
0db2: a9c8                   TRAP _SysBeep
0db4: 6000 0006              braw 0xdbc
0db8: 422d a4fa              clrb %a5@(-23302)
0dbc: 6000 0104              braw 0xec2
0dc0: 0c40 0004              cmpiw #4,%d0
0dc4: 6600 0020              bnew 0xde6
0dc8: 0c2d 0001 a520         cmpib #1,%a5@(-23264)
0dce: 6600 000c              bnew 0xddc
0dd2: 3f3c 0001              movew #1,%sp@-
0dd6: a9c8                   TRAP _SysBeep
0dd8: 6000 0008              braw 0xde2
0ddc: 1b7c 0001 a4fa         moveb #1,%a5@(-23302)
0de2: 6000 00de              braw 0xec2
0de6: 0c40 0005              cmpiw #5,%d0
0dea: 6600 0020              bnew 0xe0c
0dee: 0c2d 0002 a520         cmpib #2,%a5@(-23264)
0df4: 6600 000c              bnew 0xe02
0df8: 3f3c 0001              movew #1,%sp@-
0dfc: a9c8                   TRAP _SysBeep
0dfe: 6000 0008              braw 0xe08
0e02: 1b7c 0002 a4fa         moveb #2,%a5@(-23302)
0e08: 6000 00b8              braw 0xec2
0e0c: 0c40 0006              cmpiw #6,%d0
0e10: 6600 0020              bnew 0xe32
0e14: 0c2d 0003 a520         cmpib #3,%a5@(-23264)
0e1a: 6600 000c              bnew 0xe28
0e1e: 3f3c 0001              movew #1,%sp@-
0e22: a9c8                   TRAP _SysBeep
0e24: 6000 0008              braw 0xe2e
0e28: 1b7c 0003 a4fa         moveb #3,%a5@(-23302)
0e2e: 6000 0092              braw 0xec2
0e32: 0c40 0007              cmpiw #7,%d0
0e36: 6600 001c              bnew 0xe54
0e3a: 4a2d a4fa              tstb %a5@(-23302)
0e3e: 6600 000c              bnew 0xe4c
0e42: 3f3c 0001              movew #1,%sp@-
0e46: a9c8                   TRAP _SysBeep
0e48: 6000 0006              braw 0xe50
0e4c: 422d a520              clrb %a5@(-23264)
0e50: 6000 0070              braw 0xec2
0e54: 0c40 0008              cmpiw #8,%d0
0e58: 6600 0020              bnew 0xe7a
0e5c: 0c2d 0001 a4fa         cmpib #1,%a5@(-23302)
0e62: 6600 000c              bnew 0xe70
0e66: 3f3c 0001              movew #1,%sp@-
0e6a: a9c8                   TRAP _SysBeep
0e6c: 6000 0008              braw 0xe76
0e70: 1b7c 0001 a520         moveb #1,%a5@(-23264)
0e76: 6000 004a              braw 0xec2
0e7a: 0c40 0009              cmpiw #9,%d0
0e7e: 6600 0020              bnew 0xea0
0e82: 0c2d 0002 a4fa         cmpib #2,%a5@(-23302)
0e88: 6600 000c              bnew 0xe96
0e8c: 3f3c 0001              movew #1,%sp@-
0e90: a9c8                   TRAP _SysBeep
0e92: 6000 0008              braw 0xe9c
0e96: 1b7c 0002 a520         moveb #2,%a5@(-23264)
0e9c: 6000 0024              braw 0xec2
0ea0: 0c40 000a              cmpiw #10,%d0
0ea4: 6600 001c              bnew 0xec2
0ea8: 0c2d 0003 a4fa         cmpib #3,%a5@(-23302)
0eae: 6600 000c              bnew 0xebc
0eb2: 3f3c 0001              movew #1,%sp@-
0eb6: a9c8                   TRAP _SysBeep
0eb8: 6000 0008              braw 0xec2
0ebc: 1b7c 0003 a520         moveb #3,%a5@(-23264)
0ec2: 3f2e fffe              movew %fp@(-2),%sp@-
0ec6: 486e ffbc              pea %fp@(-68)
0eca: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
0ece: 486e ffbc              pea %fp@(-68)
0ed2: 3f3c 0003              movew #3,%sp@-
0ed6: 3f3c 0006              movew #6,%sp@-
0eda: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
0ede: 486e ffbc              pea %fp@(-68)
0ee2: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
0ee6: 56c0                   sne %d0
0ee8: 4400                   negb %d0
0eea: 4a2d a4fd              tstb %a5@(-23299)
0eee: 56c1                   sne %d1
0ef0: 4401                   negb %d1
0ef2: c001                   andb %d1,%d0
0ef4: 3f2e fffe              movew %fp@(-2),%sp@-
0ef8: 486e ff9c              pea %fp@(-100)
0efc: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
0f00: 486e ff9c              pea %fp@(-100)
0f04: 3f3c 0007              movew #7,%sp@-
0f08: 3f3c 000a              movew #10,%sp@-
0f0c: 2600                   movel %d0,%d3
0f0e: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
0f12: 486e ff9c              pea %fp@(-100)
0f16: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
0f1a: 56c0                   sne %d0
0f1c: 4400                   negb %d0
0f1e: 4a2d a523              tstb %a5@(-23261)
0f22: 56c1                   sne %d1
0f24: 4401                   negb %d1
0f26: c001                   andb %d1,%d0
0f28: 8600                   orb %d0,%d3
0f2a: 6700 0008              beqw 0xf34
0f2e: 1d7c 0001 ffdd         moveb #1,%fp@(-35)
0f34: 2f0e                   movel %fp,%sp@-
0f36: 4ead 037a              jsr %a5@(890)   ; JT[107] -> CODE7:0a96
0f3a: 3f2e fffe              movew %fp@(-2),%sp@-
0f3e: 486e ffbc              pea %fp@(-68)
0f42: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
0f46: 486e ffbc              pea %fp@(-68)
0f4a: 3f3c 000b              movew #11,%sp@-
0f4e: 3f3c 000c              movew #12,%sp@-
0f52: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
0f56: 486e ffbc              pea %fp@(-68)
0f5a: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
0f5e: 6700 fcfc              beqw 0xc5c
0f62: 2f2d a1d2              movel %a5@(-24110),%sp@-
0f66: a873                   TRAP _SetPort
0f68: 2f2e fffa              movel %fp@(-6),%sp@-
0f6c: a983                   TRAP _DisposDialog
0f6e: 0c6e 000c fffe         cmpiw #12,%fp@(-2)
0f74: 6700 0006              beqw 0xf7c
0f78: 4ead 0362              jsr %a5@(866)   ; JT[104] -> CODE7:079e
0f7c: 4a2e ffdd              tstb %fp@(-35)
0f80: 6700 002c              beqw 0xfae
0f84: 598f                   subql #4,%sp
0f86: 3f3c 0002              movew #2,%sp@-
0f8a: a949                   TRAP _GetMHandle
0f8c: 3f3c 0001              movew #1,%sp@-
0f90: a93a                   TRAP _DisableItem
0f92: 598f                   subql #4,%sp
0f94: 3f3c 0002              movew #2,%sp@-
0f98: a949                   TRAP _GetMHandle
0f9a: 3f3c 0002              movew #2,%sp@-
0f9e: a93a                   TRAP _DisableItem
0fa0: 598f                   subql #4,%sp
0fa2: 3f3c 0002              movew #2,%sp@-
0fa6: a949                   TRAP _GetMHandle
0fa8: 3f3c 0006              movew #6,%sp@-
0fac: a93a                   TRAP _DisableItem
0fae: 4cdf 0008              moveml %sp@+,%d3
0fb2: 4e5e                   unlk %fp
0fb4: 4e75                   rts
0fb6: 0000 0000              orib #0,%d0

; ===== entry JT[108] A5+898 =====
0fba: 4e56 fffe              linkw %fp,#-2
0fbe: 302e 000a              movew %fp@(10),%d0
0fc2: e348                   lslw #1,%d0
0fc4: 41ed fe40              lea %a5@(-448),%a0
0fc8: 3d70 0000 fffe         movew %a0@(0,%d0:w),%fp@(-2)
0fce: 302e 000a              movew %fp@(10),%d0
0fd2: e348                   lslw #1,%d0
0fd4: 322e 0008              movew %fp@(8),%d1
0fd8: e349                   lslw #1,%d1
0fda: 41ed fe40              lea %a5@(-448),%a0
0fde: 43ed fe40              lea %a5@(-448),%a1
0fe2: 33b0 1000 0000         movew %a0@(0,%d1:w),%a1@(0,%d0:w)
0fe8: 302e 0008              movew %fp@(8),%d0
0fec: e348                   lslw #1,%d0
0fee: 43ed fe40              lea %a5@(-448),%a1
0ff2: 33ae fffe 0000         movew %fp@(-2),%a1@(0,%d0:w)
0ff8: 4e5e                   unlk %fp
0ffa: 2e9f                   movel %sp@+,%sp@
0ffc: 4e75                   rts
0ffe: 0000 0000              orib #0,%d0

; ===== entry JT[109] A5+906 =====
1002: 4e56 ff00              linkw %fp,#-256
1006: 0c6e 0001 0008         cmpiw #1,%fp@(8)
100c: 6600 0022              bnew 0x1030
1010: 426d a2f6              clrw %a5@(-23818)
1014: 426d a2fa              clrw %a5@(-23814)
1018: 1b7c 0001 a301         moveb #1,%a5@(-23807)
101e: 4a2d a1e6              tstb %a5@(-24090)
1022: 6600 0008              bnew 0x102c
1026: 1b7c 0001 a1e4         moveb #1,%a5@(-24092)
102c: 6000 003c              braw 0x106a
1030: 426d a2f4              clrw %a5@(-23820)
1034: 426d a2f8              clrw %a5@(-23816)
1038: 1b7c 0001 a300         moveb #1,%a5@(-23808)
103e: 4a2d a1e5              tstb %a5@(-24091)
1042: 6600 0008              bnew 0x104c
1046: 1b7c 0001 a1e4         moveb #1,%a5@(-24092)
104c: 0c2d 0004 a1e5         cmpib #4,%a5@(-24091)
1052: 6600 0016              bnew 0x106a
1056: 102d a1e6              moveb %a5@(-24090),%d0
105a: 4880                   extw %d0
105c: 5240                   addqw #1,%d0
105e: 48c0                   extl %d0
1060: 81fc 0004              divsw #4,%d0
1064: 4840                   swap %d0
1066: 1b40 a1e5              moveb %d0,%a5@(-24091)
106a: 3f2e 0008              movew %fp@(8),%sp@-
106e: 302e 0008              movew %fp@(8),%d0
1072: c1fc 0026              mulsw #38,%d0
1076: 41ed a4d4              lea %a5@(-23340),%a0
107a: 1f30 0000              moveb %a0@(0,%d0:w),%sp@-
107e: 4ead 016a              jsr %a5@(362)   ; JT[41] -> CODE2:2260
1082: 302e 0008              movew %fp@(8),%d0
1086: c1fc 0026              mulsw #38,%d0
108a: 41ed a4d4              lea %a5@(-23340),%a0
108e: 1230 0000              moveb %a0@(0,%d0:w),%d1
1092: 0c01 0000              cmpib #0,%d1
1096: 6600 0124              bnew 0x11bc
109a: 302e 0008              movew %fp@(8),%d0
109e: c1fc 0026              mulsw #38,%d0
10a2: 41ed a4d4              lea %a5@(-23340),%a0
10a6: 4870 0000              pea %a0@(0,%d0:w)
10aa: 487a 0492              pea %pc@(0x153e)
10ae: 486e ff00              pea %fp@(-256)
10b2: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:00ee
10b6: 487a 048a              pea %pc@(0x1542)
10ba: 486e ff00              pea %fp@(-256)
10be: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
10c2: 487a 0482              pea %pc@(0x1546)
10c6: 486e ff00              pea %fp@(-256)
10ca: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
10ce: 487a 047a              pea %pc@(0x154a)
10d2: 486e ff00              pea %fp@(-256)
10d6: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
10da: 487a 0472              pea %pc@(0x154e)
10de: 486e ff00              pea %fp@(-256)
10e2: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
10e6: 487a 046a              pea %pc@(0x1552)
10ea: 486e ff00              pea %fp@(-256)
10ee: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
10f2: 487a 0462              pea %pc@(0x1556)
10f6: 486e ff00              pea %fp@(-256)
10fa: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
10fe: 487a 045a              pea %pc@(0x155a)
1102: 486e ff00              pea %fp@(-256)
1106: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
110a: 487a 0452              pea %pc@(0x155e)
110e: 486e ff00              pea %fp@(-256)
1112: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1116: 487a 044a              pea %pc@(0x1562)
111a: 486e ff00              pea %fp@(-256)
111e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1122: 487a 0442              pea %pc@(0x1566)
1126: 486e ff00              pea %fp@(-256)
112a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
112e: 487a 043c              pea %pc@(0x156c)
1132: 486e ff00              pea %fp@(-256)
1136: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
113a: 487a 0436              pea %pc@(0x1572)
113e: 486e ff00              pea %fp@(-256)
1142: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1146: 487a 0430              pea %pc@(0x1578)
114a: 486e ff00              pea %fp@(-256)
114e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1152: 487a 042a              pea %pc@(0x157e)
1156: 486e ff00              pea %fp@(-256)
115a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
115e: 487a 0424              pea %pc@(0x1584)
1162: 486e ff00              pea %fp@(-256)
1166: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
116a: 487a 041e              pea %pc@(0x158a)
116e: 486e ff00              pea %fp@(-256)
1172: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1176: 487a 0418              pea %pc@(0x1590)
117a: 486e ff00              pea %fp@(-256)
117e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1182: 487a 0412              pea %pc@(0x1596)
1186: 486e ff00              pea %fp@(-256)
118a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
118e: 487a 040c              pea %pc@(0x159c)
1192: 486e ff00              pea %fp@(-256)
1196: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
119a: 487a 0406              pea %pc@(0x15a2)
119e: 486e ff00              pea %fp@(-256)
11a2: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
11a6: 487a 0404              pea %pc@(0x15ac)
11aa: 486e ff00              pea %fp@(-256)
11ae: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
11b2: 486e ff00              pea %fp@(-256)
11b6: a866                   TRAP _StuffHex
11b8: 6000 037c              braw 0x1536
11bc: 0c01 0001              cmpib #1,%d1
11c0: 6600 0124              bnew 0x12e6
11c4: 302e 0008              movew %fp@(8),%d0
11c8: c1fc 0026              mulsw #38,%d0
11cc: 41ed a4d4              lea %a5@(-23340),%a0
11d0: 4870 0000              pea %a0@(0,%d0:w)
11d4: 487a 03e0              pea %pc@(0x15b6)
11d8: 486e ff00              pea %fp@(-256)
11dc: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:00ee
11e0: 487a 03d8              pea %pc@(0x15ba)
11e4: 486e ff00              pea %fp@(-256)
11e8: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
11ec: 487a 03d0              pea %pc@(0x15be)
11f0: 486e ff00              pea %fp@(-256)
11f4: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
11f8: 487a 03c8              pea %pc@(0x15c2)
11fc: 486e ff00              pea %fp@(-256)
1200: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1204: 487a 03c0              pea %pc@(0x15c6)
1208: 486e ff00              pea %fp@(-256)
120c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1210: 487a 03b8              pea %pc@(0x15ca)
1214: 486e ff00              pea %fp@(-256)
1218: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
121c: 487a 03b0              pea %pc@(0x15ce)
1220: 486e ff00              pea %fp@(-256)
1224: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1228: 487a 03a8              pea %pc@(0x15d2)
122c: 486e ff00              pea %fp@(-256)
1230: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1234: 487a 03a0              pea %pc@(0x15d6)
1238: 486e ff00              pea %fp@(-256)
123c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1240: 487a 0398              pea %pc@(0x15da)
1244: 486e ff00              pea %fp@(-256)
1248: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
124c: 487a 0390              pea %pc@(0x15de)
1250: 486e ff00              pea %fp@(-256)
1254: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1258: 487a 038a              pea %pc@(0x15e4)
125c: 486e ff00              pea %fp@(-256)
1260: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1264: 487a 0384              pea %pc@(0x15ea)
1268: 486e ff00              pea %fp@(-256)
126c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1270: 487a 037e              pea %pc@(0x15f0)
1274: 486e ff00              pea %fp@(-256)
1278: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
127c: 487a 0378              pea %pc@(0x15f6)
1280: 486e ff00              pea %fp@(-256)
1284: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1288: 487a 0372              pea %pc@(0x15fc)
128c: 486e ff00              pea %fp@(-256)
1290: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1294: 487a 036c              pea %pc@(0x1602)
1298: 486e ff00              pea %fp@(-256)
129c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
12a0: 487a 0366              pea %pc@(0x1608)
12a4: 486e ff00              pea %fp@(-256)
12a8: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
12ac: 487a 0360              pea %pc@(0x160e)
12b0: 486e ff00              pea %fp@(-256)
12b4: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
12b8: 487a 035a              pea %pc@(0x1614)
12bc: 486e ff00              pea %fp@(-256)
12c0: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
12c4: 487a 0354              pea %pc@(0x161a)
12c8: 486e ff00              pea %fp@(-256)
12cc: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
12d0: 487a 0352              pea %pc@(0x1624)
12d4: 486e ff00              pea %fp@(-256)
12d8: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
12dc: 486e ff00              pea %fp@(-256)
12e0: a866                   TRAP _StuffHex
12e2: 6000 0252              braw 0x1536
12e6: 0c01 0002              cmpib #2,%d1
12ea: 6600 0124              bnew 0x1410
12ee: 302e 0008              movew %fp@(8),%d0
12f2: c1fc 0026              mulsw #38,%d0
12f6: 41ed a4d4              lea %a5@(-23340),%a0
12fa: 4870 0000              pea %a0@(0,%d0:w)
12fe: 487a 032e              pea %pc@(0x162e)
1302: 486e ff00              pea %fp@(-256)
1306: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:00ee
130a: 487a 0326              pea %pc@(0x1632)
130e: 486e ff00              pea %fp@(-256)
1312: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1316: 487a 031e              pea %pc@(0x1636)
131a: 486e ff00              pea %fp@(-256)
131e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1322: 487a 0316              pea %pc@(0x163a)
1326: 486e ff00              pea %fp@(-256)
132a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
132e: 487a 030e              pea %pc@(0x163e)
1332: 486e ff00              pea %fp@(-256)
1336: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
133a: 487a 0306              pea %pc@(0x1642)
133e: 486e ff00              pea %fp@(-256)
1342: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1346: 487a 02fe              pea %pc@(0x1646)
134a: 486e ff00              pea %fp@(-256)
134e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1352: 487a 02f6              pea %pc@(0x164a)
1356: 486e ff00              pea %fp@(-256)
135a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
135e: 487a 02ee              pea %pc@(0x164e)
1362: 486e ff00              pea %fp@(-256)
1366: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
136a: 487a 02e6              pea %pc@(0x1652)
136e: 486e ff00              pea %fp@(-256)
1372: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1376: 487a 02de              pea %pc@(0x1656)
137a: 486e ff00              pea %fp@(-256)
137e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1382: 487a 02d8              pea %pc@(0x165c)
1386: 486e ff00              pea %fp@(-256)
138a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
138e: 487a 02d2              pea %pc@(0x1662)
1392: 486e ff00              pea %fp@(-256)
1396: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
139a: 487a 02cc              pea %pc@(0x1668)
139e: 486e ff00              pea %fp@(-256)
13a2: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
13a6: 487a 02c6              pea %pc@(0x166e)
13aa: 486e ff00              pea %fp@(-256)
13ae: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
13b2: 487a 02c0              pea %pc@(0x1674)
13b6: 486e ff00              pea %fp@(-256)
13ba: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
13be: 487a 02ba              pea %pc@(0x167a)
13c2: 486e ff00              pea %fp@(-256)
13c6: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
13ca: 487a 02b4              pea %pc@(0x1680)
13ce: 486e ff00              pea %fp@(-256)
13d2: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
13d6: 487a 02ae              pea %pc@(0x1686)
13da: 486e ff00              pea %fp@(-256)
13de: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
13e2: 487a 02a8              pea %pc@(0x168c)
13e6: 486e ff00              pea %fp@(-256)
13ea: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
13ee: 487a 02a2              pea %pc@(0x1692)
13f2: 486e ff00              pea %fp@(-256)
13f6: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
13fa: 487a 02a0              pea %pc@(0x169c)
13fe: 486e ff00              pea %fp@(-256)
1402: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1406: 486e ff00              pea %fp@(-256)
140a: a866                   TRAP _StuffHex
140c: 6000 0128              braw 0x1536
1410: 0c01 0003              cmpib #3,%d1
1414: 6600 0120              bnew 0x1536
1418: 302e 0008              movew %fp@(8),%d0
141c: c1fc 0026              mulsw #38,%d0
1420: 41ed a4d4              lea %a5@(-23340),%a0
1424: 4870 0000              pea %a0@(0,%d0:w)
1428: 487a 027c              pea %pc@(0x16a6)
142c: 486e ff00              pea %fp@(-256)
1430: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:00ee
1434: 487a 0274              pea %pc@(0x16aa)
1438: 486e ff00              pea %fp@(-256)
143c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1440: 487a 026c              pea %pc@(0x16ae)
1444: 486e ff00              pea %fp@(-256)
1448: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
144c: 487a 0264              pea %pc@(0x16b2)
1450: 486e ff00              pea %fp@(-256)
1454: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1458: 487a 025c              pea %pc@(0x16b6)
145c: 486e ff00              pea %fp@(-256)
1460: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1464: 487a 0254              pea %pc@(0x16ba)
1468: 486e ff00              pea %fp@(-256)
146c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1470: 487a 024c              pea %pc@(0x16be)
1474: 486e ff00              pea %fp@(-256)
1478: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
147c: 487a 0244              pea %pc@(0x16c2)
1480: 486e ff00              pea %fp@(-256)
1484: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1488: 487a 023c              pea %pc@(0x16c6)
148c: 486e ff00              pea %fp@(-256)
1490: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1494: 487a 0234              pea %pc@(0x16ca)
1498: 486e ff00              pea %fp@(-256)
149c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
14a0: 487a 022c              pea %pc@(0x16ce)
14a4: 486e ff00              pea %fp@(-256)
14a8: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
14ac: 487a 0226              pea %pc@(0x16d4)
14b0: 486e ff00              pea %fp@(-256)
14b4: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
14b8: 487a 0220              pea %pc@(0x16da)
14bc: 486e ff00              pea %fp@(-256)
14c0: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
14c4: 487a 021a              pea %pc@(0x16e0)
14c8: 486e ff00              pea %fp@(-256)
14cc: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
14d0: 487a 0214              pea %pc@(0x16e6)
14d4: 486e ff00              pea %fp@(-256)
14d8: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
14dc: 487a 020e              pea %pc@(0x16ec)
14e0: 486e ff00              pea %fp@(-256)
14e4: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
14e8: 487a 0208              pea %pc@(0x16f2)
14ec: 486e ff00              pea %fp@(-256)
14f0: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
14f4: 487a 0202              pea %pc@(0x16f8)
14f8: 486e ff00              pea %fp@(-256)
14fc: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1500: 487a 01fc              pea %pc@(0x16fe)
1504: 486e ff00              pea %fp@(-256)
1508: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
150c: 487a 01f6              pea %pc@(0x1704)
1510: 486e ff00              pea %fp@(-256)
1514: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1518: 487a 01f0              pea %pc@(0x170a)
151c: 486e ff00              pea %fp@(-256)
1520: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1524: 487a 01ee              pea %pc@(0x1714)
1528: 486e ff00              pea %fp@(-256)
152c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0160
1530: 486e ff00              pea %fp@(-256)
1534: a866                   TRAP _StuffHex
1536: 4e5e                   unlk %fp
1538: 205f                   moveal %sp@+,%a0
153a: 548f                   addql #2,%sp
153c: 4ed0                   jmp %a0@
153e: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
1544: 3100                   movew %d0,%a0@-
1546: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
154c: 3100                   movew %d0,%a0@-
154e: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
1554: 3000                   movew %d0,%d0
1556: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
155c: 3000                   movew %d0,%d0
155e: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
1564: 3000                   movew %d0,%d0
1566: 0430 3030 3100         subib #48,%a0@(0,%d3:w)
156c: 0430 3030 3300         subib #48,%a0@(0,%d3:w:2)
1572: 0430 3030 3400         subib #48,%a0@(0,%d3:w:4)
1578: 0430 3030 3100         subib #48,%a0@(0,%d3:w)
157e: 0430 3030 3100         subib #48,%a0@(0,%d3:w)
1584: 0430 3030 4100         subib #48,%a0@(0,%d4:w)
158a: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
1590: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
1596: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
159c: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
15a2: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
15a8: 3744 3000              movew %d4,%a3@(12288)
15ac: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
15b2: 3030 3000              movew %a0@(0,%d3:w),%d0
15b6: 0230 3100 0230         andib #0,%a0@(30,%d0:w:2)
15bc: 3100                   movew %d0,%a0@-
15be: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
15c4: 3100                   movew %d0,%a0@-
15c6: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
15cc: 3000                   movew %d0,%d0
15ce: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
15d4: 3000                   movew %d0,%d0
15d6: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
15dc: 3000                   movew %d0,%d0
15de: 0430 3030 3300         subib #48,%a0@(0,%d3:w:2)
15e4: 0430 3030 3200         subib #48,%a0@(0,%d3:w:2)
15ea: 0430 3030 3300         subib #48,%a0@(0,%d3:w:2)
15f0: 0430 3030 3100         subib #48,%a0@(0,%d3:w)
15f6: 0430 3030 3100         subib #48,%a0@(0,%d3:w)
15fc: 0430 3030 4100         subib #48,%a0@(0,%d4:w)
1602: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
1608: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
160e: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
1614: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
161a: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
1620: 3744 3000              movew %d4,%a3@(12288)
1624: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
162a: 3030 3000              movew %a0@(0,%d3:w),%d0
162e: 0230 3200 0230         andib #0,%a0@(30,%d0:w:2)
1634: 3100                   movew %d0,%a0@-
1636: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
163c: 3100                   movew %d0,%a0@-
163e: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
1644: 3000                   movew %d0,%d0
1646: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
164c: 3000                   movew %d0,%d0
164e: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
1654: 3000                   movew %d0,%d0
1656: 0430 3030 3200         subib #48,%a0@(0,%d3:w:2)
165c: 0430 3030 3100         subib #48,%a0@(0,%d3:w)
1662: 0430 3030 3300         subib #48,%a0@(0,%d3:w:2)
1668: 0430 3030 3200         subib #48,%a0@(0,%d3:w:2)
166e: 0430 3030 3100         subib #48,%a0@(0,%d3:w)
1674: 0430 3030 4100         subib #48,%a0@(0,%d4:w)
167a: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
1680: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
1686: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
168c: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
1692: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
1698: 3744 3000              movew %d4,%a3@(12288)
169c: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
16a2: 3030 3000              movew %a0@(0,%d3:w),%d0
16a6: 0230 3300 0230         andib #0,%a0@(30,%d0:w:2)
16ac: 3100                   movew %d0,%a0@-
16ae: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
16b4: 3100                   movew %d0,%a0@-
16b6: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
16bc: 3000                   movew %d0,%d0
16be: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
16c4: 3000                   movew %d0,%d0
16c6: 0230 3000 0230         andib #0,%a0@(30,%d0:w:2)
16cc: 3000                   movew %d0,%d0
16ce: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
16d4: 0430 3030 3400         subib #48,%a0@(0,%d3:w:4)
16da: 0430 3030 3300         subib #48,%a0@(0,%d3:w:2)
16e0: 0430 3030 3100         subib #48,%a0@(0,%d3:w)
16e6: 0430 3030 3100         subib #48,%a0@(0,%d3:w)
16ec: 0430 3030 4100         subib #48,%a0@(0,%d4:w)
16f2: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
16f8: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
16fe: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
1704: 0430 3030 3000         subib #48,%a0@(0,%d3:w)
170a: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
1710: 3744 3000              movew %d4,%a3@(12288)
1714: 0830 3030 3030         btst #48,%a0@(30,%d3:w)
171a: 3030 3000              movew %a0@(0,%d3:w),%d0
171e: 0000 0000              orib #0,%d0

; ===== entry JT[110] A5+914 =====
1722: 4e56 0000              linkw %fp,#0
1726: 302e 000c              movew %fp@(12),%d0
172a: c1fc 0060              mulsw #96,%d0
172e: 322e 000a              movew %fp@(10),%d1
1732: d041                   addw %d1,%d0
1734: 322e 0008              movew %fp@(8),%d1
1738: 43ed d63e              lea %a5@(-10690),%a1
173c: 1381 0000              moveb %d1,%a1@(0,%d0:w)
1740: 302e 000c              movew %fp@(12),%d0
1744: c1fc 0060              mulsw #96,%d0
1748: 322e 000a              movew %fp@(10),%d1
174c: 5241                   addqw #1,%d1
174e: e349                   lslw #1,%d1
1750: 41ed acca              lea %a5@(-21302),%a0
1754: 3430 1000              movew %a0@(0,%d1:w),%d2
1758: d042                   addw %d2,%d0
175a: 322e 0008              movew %fp@(8),%d1
175e: 43ed d63e              lea %a5@(-10690),%a1
1762: 1381 0000              moveb %d1,%a1@(0,%d0:w)
1766: 302e 000c              movew %fp@(12),%d0
176a: c1fc 0060              mulsw #96,%d0
176e: 322e 000a              movew %fp@(10),%d1
1772: 5441                   addqw #2,%d1
1774: e349                   lslw #1,%d1
1776: 41ed acca              lea %a5@(-21302),%a0
177a: 3430 1000              movew %a0@(0,%d1:w),%d2
177e: d042                   addw %d2,%d0
1780: 322e 0008              movew %fp@(8),%d1
1784: 43ed d63e              lea %a5@(-10690),%a1
1788: 1381 0000              moveb %d1,%a1@(0,%d0:w)
178c: 302e 000c              movew %fp@(12),%d0
1790: 5240                   addqw #1,%d0
1792: e348                   lslw #1,%d0
1794: 41ed acca              lea %a5@(-21302),%a0
1798: 3230 0000              movew %a0@(0,%d0:w),%d1
179c: c3fc 0060              mulsw #96,%d1
17a0: 302e 000a              movew %fp@(10),%d0
17a4: d240                   addw %d0,%d1
17a6: 302e 0008              movew %fp@(8),%d0
17aa: 43ed d63e              lea %a5@(-10690),%a1
17ae: 1380 1000              moveb %d0,%a1@(0,%d1:w)
17b2: 302e 000c              movew %fp@(12),%d0
17b6: 5240                   addqw #1,%d0
17b8: e348                   lslw #1,%d0
17ba: 41ed acca              lea %a5@(-21302),%a0
17be: 3230 0000              movew %a0@(0,%d0:w),%d1
17c2: c3fc 0060              mulsw #96,%d1
17c6: 302e 000a              movew %fp@(10),%d0
17ca: 5240                   addqw #1,%d0
17cc: e348                   lslw #1,%d0
17ce: 41ed acca              lea %a5@(-21302),%a0
17d2: 3430 0000              movew %a0@(0,%d0:w),%d2
17d6: d242                   addw %d2,%d1
17d8: 302e 0008              movew %fp@(8),%d0
17dc: 43ed d63e              lea %a5@(-10690),%a1
17e0: 1380 1000              moveb %d0,%a1@(0,%d1:w)
17e4: 302e 000c              movew %fp@(12),%d0
17e8: 5240                   addqw #1,%d0
17ea: e348                   lslw #1,%d0
17ec: 41ed acca              lea %a5@(-21302),%a0
17f0: 3230 0000              movew %a0@(0,%d0:w),%d1
17f4: c3fc 0060              mulsw #96,%d1
17f8: 302e 000a              movew %fp@(10),%d0
17fc: 5440                   addqw #2,%d0
17fe: e348                   lslw #1,%d0
1800: 41ed acca              lea %a5@(-21302),%a0
1804: 3430 0000              movew %a0@(0,%d0:w),%d2
1808: d242                   addw %d2,%d1
180a: 302e 0008              movew %fp@(8),%d0
180e: 43ed d63e              lea %a5@(-10690),%a1
1812: 1380 1000              moveb %d0,%a1@(0,%d1:w)
1816: 302e 000c              movew %fp@(12),%d0
181a: 5440                   addqw #2,%d0
181c: e348                   lslw #1,%d0
181e: 41ed acca              lea %a5@(-21302),%a0
1822: 3230 0000              movew %a0@(0,%d0:w),%d1
1826: c3fc 0060              mulsw #96,%d1
182a: 302e 000a              movew %fp@(10),%d0
182e: d240                   addw %d0,%d1
1830: 302e 0008              movew %fp@(8),%d0
1834: 43ed d63e              lea %a5@(-10690),%a1
1838: 1380 1000              moveb %d0,%a1@(0,%d1:w)
183c: 302e 000c              movew %fp@(12),%d0
1840: 5440                   addqw #2,%d0
1842: e348                   lslw #1,%d0
1844: 41ed acca              lea %a5@(-21302),%a0
1848: 3230 0000              movew %a0@(0,%d0:w),%d1
184c: c3fc 0060              mulsw #96,%d1
1850: 302e 000a              movew %fp@(10),%d0
1854: 5240                   addqw #1,%d0
1856: e348                   lslw #1,%d0
1858: 41ed acca              lea %a5@(-21302),%a0
185c: 3430 0000              movew %a0@(0,%d0:w),%d2
1860: d242                   addw %d2,%d1
1862: 302e 0008              movew %fp@(8),%d0
1866: 43ed d63e              lea %a5@(-10690),%a1
186a: 1380 1000              moveb %d0,%a1@(0,%d1:w)
186e: 302e 000c              movew %fp@(12),%d0
1872: 5440                   addqw #2,%d0
1874: e348                   lslw #1,%d0
1876: 41ed acca              lea %a5@(-21302),%a0
187a: 3230 0000              movew %a0@(0,%d0:w),%d1
187e: c3fc 0060              mulsw #96,%d1
1882: 302e 000a              movew %fp@(10),%d0
1886: 5440                   addqw #2,%d0
1888: e348                   lslw #1,%d0
188a: 41ed acca              lea %a5@(-21302),%a0
188e: 3430 0000              movew %a0@(0,%d0:w),%d2
1892: d242                   addw %d2,%d1
1894: 302e 0008              movew %fp@(8),%d0
1898: 43ed d63e              lea %a5@(-10690),%a1
189c: 1380 1000              moveb %d0,%a1@(0,%d1:w)
18a0: 4e5e                   unlk %fp
18a2: 205f                   moveal %sp@+,%a0
18a4: 5c8f                   addql #6,%sp
18a6: 4ed0                   jmp %a0@
18a8: 0000 0000              orib #0,%d0

; ===== entry JT[111] A5+922 =====
18ac: 4e56 ffe0              linkw %fp,#-32
18b0: 422e 000c              clrb %fp@(12)
18b4: 302e 000a              movew %fp@(10),%d0
18b8: c1fc 0060              mulsw #96,%d0
18bc: 322e 0008              movew %fp@(8),%d1
18c0: d041                   addw %d1,%d0
18c2: 7200                   moveq #0,%d1
18c4: 41ed d63e              lea %a5@(-10690),%a0
18c8: 1230 0000              moveb %a0@(0,%d0:w),%d1
18cc: 3f01                   movew %d1,%sp@-
18ce: 486e ffe0              pea %fp@(-32)
18d2: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
18d6: 486e ffe0              pea %fp@(-32)
18da: 3f3c 00fd              movew #253,%sp@-
18de: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
18e2: 486e ffe0              pea %fp@(-32)
18e6: 3f3c 00fa              movew #250,%sp@-
18ea: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
18ee: 486e ffe0              pea %fp@(-32)
18f2: 3f3c 00fb              movew #251,%sp@-
18f6: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
18fa: 486e ffe0              pea %fp@(-32)
18fe: 3f3c 00fc              movew #252,%sp@-
1902: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
1906: 486e ffe0              pea %fp@(-32)
190a: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
190e: 6700 0006              beqw 0x1916
1912: 6000 0136              braw 0x1a4a
1916: 302e 000a              movew %fp@(10),%d0
191a: 5440                   addqw #2,%d0
191c: c1fc 0060              mulsw #96,%d0
1920: 322e 0008              movew %fp@(8),%d1
1924: d041                   addw %d1,%d0
1926: 7200                   moveq #0,%d1
1928: 41ed d63e              lea %a5@(-10690),%a0
192c: 1230 0000              moveb %a0@(0,%d0:w),%d1
1930: 3f01                   movew %d1,%sp@-
1932: 486e ffe0              pea %fp@(-32)
1936: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
193a: 486e ffe0              pea %fp@(-32)
193e: 3f3c 00fd              movew #253,%sp@-
1942: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
1946: 486e ffe0              pea %fp@(-32)
194a: 3f3c 00fa              movew #250,%sp@-
194e: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
1952: 486e ffe0              pea %fp@(-32)
1956: 3f3c 00fb              movew #251,%sp@-
195a: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
195e: 486e ffe0              pea %fp@(-32)
1962: 3f3c 00fc              movew #252,%sp@-
1966: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
196a: 486e ffe0              pea %fp@(-32)
196e: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
1972: 6700 0006              beqw 0x197a
1976: 6000 00d2              braw 0x1a4a
197a: 302e 000a              movew %fp@(10),%d0
197e: c1fc 0060              mulsw #96,%d0
1982: 322e 0008              movew %fp@(8),%d1
1986: 5441                   addqw #2,%d1
1988: d041                   addw %d1,%d0
198a: 7200                   moveq #0,%d1
198c: 41ed d63e              lea %a5@(-10690),%a0
1990: 1230 0000              moveb %a0@(0,%d0:w),%d1
1994: 3f01                   movew %d1,%sp@-
1996: 486e ffe0              pea %fp@(-32)
199a: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
199e: 486e ffe0              pea %fp@(-32)
19a2: 3f3c 00fd              movew #253,%sp@-
19a6: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
19aa: 486e ffe0              pea %fp@(-32)
19ae: 3f3c 00fa              movew #250,%sp@-
19b2: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
19b6: 486e ffe0              pea %fp@(-32)
19ba: 3f3c 00fb              movew #251,%sp@-
19be: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
19c2: 486e ffe0              pea %fp@(-32)
19c6: 3f3c 00fc              movew #252,%sp@-
19ca: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
19ce: 486e ffe0              pea %fp@(-32)
19d2: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
19d6: 6700 0006              beqw 0x19de
19da: 6000 006e              braw 0x1a4a
19de: 302e 000a              movew %fp@(10),%d0
19e2: 5440                   addqw #2,%d0
19e4: c1fc 0060              mulsw #96,%d0
19e8: 322e 0008              movew %fp@(8),%d1
19ec: 5441                   addqw #2,%d1
19ee: d041                   addw %d1,%d0
19f0: 7200                   moveq #0,%d1
19f2: 41ed d63e              lea %a5@(-10690),%a0
19f6: 1230 0000              moveb %a0@(0,%d0:w),%d1
19fa: 3f01                   movew %d1,%sp@-
19fc: 486e ffe0              pea %fp@(-32)
1a00: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
1a04: 486e ffe0              pea %fp@(-32)
1a08: 3f3c 00fd              movew #253,%sp@-
1a0c: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
1a10: 486e ffe0              pea %fp@(-32)
1a14: 3f3c 00fa              movew #250,%sp@-
1a18: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
1a1c: 486e ffe0              pea %fp@(-32)
1a20: 3f3c 00fb              movew #251,%sp@-
1a24: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
1a28: 486e ffe0              pea %fp@(-32)
1a2c: 3f3c 00fc              movew #252,%sp@-
1a30: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
1a34: 486e ffe0              pea %fp@(-32)
1a38: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
1a3c: 6700 0006              beqw 0x1a44
1a40: 6000 0008              braw 0x1a4a
1a44: 1d7c 0001 000c         moveb #1,%fp@(12)
1a4a: 4e5e                   unlk %fp
1a4c: 2e9f                   movel %sp@+,%sp@
1a4e: 4e75                   rts

; ===== entry JT[112] A5+930 =====
1a50: 4e56 0000              linkw %fp,#0
1a54: 48e7 0020              moveml %a2,%sp@-
1a58: 302e 0008              movew %fp@(8),%d0
1a5c: c1fc 000e              mulsw #14,%d0
1a60: 45ed b0ea              lea %a5@(-20246),%a2
1a64: 45f2 0000              lea %a2@(0,%d0:w),%a2
1a68: 3f2a 0006              movew %a2@(6),%sp@-
1a6c: 3f2a 0004              movew %a2@(4),%sp@-
1a70: 4267                   clrw %sp@-
1a72: 4ead 0392              jsr %a5@(914)   ; JT[110] -> CODE7:1722
1a76: 4212                   clrb %a2@
1a78: 4cdf 0400              moveml %sp@+,%a2
1a7c: 4e5e                   unlk %fp
1a7e: 205f                   moveal %sp@+,%a0
1a80: 548f                   addql #2,%sp
1a82: 4ed0                   jmp %a0@
1a84: 0000 0000              orib #0,%d0

; ===== entry JT[113] A5+938 =====
1a88: 4e56 ffdc              linkw %fp,#-36
1a8c: 302e 0008              movew %fp@(8),%d0
1a90: c1fc 0026              mulsw #38,%d0
1a94: 41ed a4f0              lea %a5@(-23312),%a0
1a98: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1a9c: 302e 0008              movew %fp@(8),%d0
1aa0: c1fc 0026              mulsw #38,%d0
1aa4: 41ed a4ee              lea %a5@(-23314),%a0
1aa8: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1aac: 4267                   clrw %sp@-
1aae: 4ead 0392              jsr %a5@(914)   ; JT[110] -> CODE7:1722
1ab2: 302e 0008              movew %fp@(8),%d0
1ab6: c1fc 0026              mulsw #38,%d0
1aba: 41ed a4f0              lea %a5@(-23312),%a0
1abe: 3230 0000              movew %a0@(0,%d0:w),%d1
1ac2: e349                   lslw #1,%d1
1ac4: 41ed ae4c              lea %a5@(-20916),%a0
1ac8: 3030 1000              movew %a0@(0,%d1:w),%d0
1acc: e348                   lslw #1,%d0
1ace: 41ed af0c              lea %a5@(-20724),%a0
1ad2: 3d70 0000 fffe         movew %a0@(0,%d0:w),%fp@(-2)
1ad8: 302e 0008              movew %fp@(8),%d0
1adc: c1fc 0026              mulsw #38,%d0
1ae0: 41ed a4ee              lea %a5@(-23314),%a0
1ae4: 3230 0000              movew %a0@(0,%d0:w),%d1
1ae8: e349                   lslw #1,%d1
1aea: 41ed ae4c              lea %a5@(-20916),%a0
1aee: 3030 1000              movew %a0@(0,%d1:w),%d0
1af2: e348                   lslw #1,%d0
1af4: 41ed af0c              lea %a5@(-20724),%a0
1af8: 3d70 0000 fffc         movew %a0@(0,%d0:w),%fp@(-4)
1afe: 302e 0008              movew %fp@(8),%d0
1b02: c1fc 0026              mulsw #38,%d0
1b06: 41ed a4ee              lea %a5@(-23314),%a0
1b0a: 4870 0000              pea %a0@(0,%d0:w)
1b0e: 3f2e fffe              movew %fp@(-2),%sp@-
1b12: 3f2e fffc              movew %fp@(-4),%sp@-
1b16: a880                   TRAP _SetPt
1b18: 302e fffe              movew %fp@(-2),%d0
1b1c: c1fc 0060              mulsw #96,%d0
1b20: 322e fffc              movew %fp@(-4),%d1
1b24: d041                   addw %d1,%d0
1b26: 7200                   moveq #0,%d1
1b28: 41ed d63e              lea %a5@(-10690),%a0
1b2c: 1230 0000              moveb %a0@(0,%d0:w),%d1
1b30: 3f01                   movew %d1,%sp@-
1b32: 486e ffdc              pea %fp@(-36)
1b36: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
1b3a: 486e ffdc              pea %fp@(-36)
1b3e: 3f3c 0020              movew #32,%sp@-
1b42: 3f3c 00e0              movew #224,%sp@-
1b46: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
1b4a: 486e ffdc              pea %fp@(-36)
1b4e: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
1b52: 6700 0020              beqw 0x1b74
1b56: 302e fffe              movew %fp@(-2),%d0
1b5a: c1fc 0060              mulsw #96,%d0
1b5e: 322e fffc              movew %fp@(-4),%d1
1b62: d041                   addw %d1,%d0
1b64: 7200                   moveq #0,%d1
1b66: 41ed d63e              lea %a5@(-10690),%a0
1b6a: 1230 0000              moveb %a0@(0,%d0:w),%d1
1b6e: 3f01                   movew %d1,%sp@-
1b70: 4ead 03a2              jsr %a5@(930)   ; JT[112] -> CODE7:1a50
1b74: 302e fffe              movew %fp@(-2),%d0
1b78: 5440                   addqw #2,%d0
1b7a: e348                   lslw #1,%d0
1b7c: 41ed acca              lea %a5@(-21302),%a0
1b80: 3230 0000              movew %a0@(0,%d0:w),%d1
1b84: c3fc 0060              mulsw #96,%d1
1b88: 302e fffc              movew %fp@(-4),%d0
1b8c: d240                   addw %d0,%d1
1b8e: 7000                   moveq #0,%d0
1b90: 41ed d63e              lea %a5@(-10690),%a0
1b94: 1030 1000              moveb %a0@(0,%d1:w),%d0
1b98: 3f00                   movew %d0,%sp@-
1b9a: 486e ffdc              pea %fp@(-36)
1b9e: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
1ba2: 486e ffdc              pea %fp@(-36)
1ba6: 3f3c 0020              movew #32,%sp@-
1baa: 3f3c 00e0              movew #224,%sp@-
1bae: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
1bb2: 486e ffdc              pea %fp@(-36)
1bb6: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
1bba: 6700 002c              beqw 0x1be8
1bbe: 302e fffe              movew %fp@(-2),%d0
1bc2: 5440                   addqw #2,%d0
1bc4: e348                   lslw #1,%d0
1bc6: 41ed acca              lea %a5@(-21302),%a0
1bca: 3230 0000              movew %a0@(0,%d0:w),%d1
1bce: c3fc 0060              mulsw #96,%d1
1bd2: 302e fffc              movew %fp@(-4),%d0
1bd6: d240                   addw %d0,%d1
1bd8: 7000                   moveq #0,%d0
1bda: 41ed d63e              lea %a5@(-10690),%a0
1bde: 1030 1000              moveb %a0@(0,%d1:w),%d0
1be2: 3f00                   movew %d0,%sp@-
1be4: 4ead 03a2              jsr %a5@(930)   ; JT[112] -> CODE7:1a50
1be8: 302e fffe              movew %fp@(-2),%d0
1bec: c1fc 0060              mulsw #96,%d0
1bf0: 322e fffc              movew %fp@(-4),%d1
1bf4: 5441                   addqw #2,%d1
1bf6: e349                   lslw #1,%d1
1bf8: 41ed acca              lea %a5@(-21302),%a0
1bfc: 3430 1000              movew %a0@(0,%d1:w),%d2
1c00: d042                   addw %d2,%d0
1c02: 7200                   moveq #0,%d1
1c04: 41ed d63e              lea %a5@(-10690),%a0
1c08: 1230 0000              moveb %a0@(0,%d0:w),%d1
1c0c: 3f01                   movew %d1,%sp@-
1c0e: 486e ffdc              pea %fp@(-36)
1c12: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
1c16: 486e ffdc              pea %fp@(-36)
1c1a: 3f3c 0020              movew #32,%sp@-
1c1e: 3f3c 00e0              movew #224,%sp@-
1c22: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
1c26: 486e ffdc              pea %fp@(-36)
1c2a: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
1c2e: 6700 002c              beqw 0x1c5c
1c32: 302e fffe              movew %fp@(-2),%d0
1c36: c1fc 0060              mulsw #96,%d0
1c3a: 322e fffc              movew %fp@(-4),%d1
1c3e: 5441                   addqw #2,%d1
1c40: e349                   lslw #1,%d1
1c42: 41ed acca              lea %a5@(-21302),%a0
1c46: 3430 1000              movew %a0@(0,%d1:w),%d2
1c4a: d042                   addw %d2,%d0
1c4c: 7200                   moveq #0,%d1
1c4e: 41ed d63e              lea %a5@(-10690),%a0
1c52: 1230 0000              moveb %a0@(0,%d0:w),%d1
1c56: 3f01                   movew %d1,%sp@-
1c58: 4ead 03a2              jsr %a5@(930)   ; JT[112] -> CODE7:1a50
1c5c: 302e fffe              movew %fp@(-2),%d0
1c60: 5440                   addqw #2,%d0
1c62: e348                   lslw #1,%d0
1c64: 41ed acca              lea %a5@(-21302),%a0
1c68: 3230 0000              movew %a0@(0,%d0:w),%d1
1c6c: c3fc 0060              mulsw #96,%d1
1c70: 302e fffc              movew %fp@(-4),%d0
1c74: 5440                   addqw #2,%d0
1c76: e348                   lslw #1,%d0
1c78: 41ed acca              lea %a5@(-21302),%a0
1c7c: 3430 0000              movew %a0@(0,%d0:w),%d2
1c80: d242                   addw %d2,%d1
1c82: 7000                   moveq #0,%d0
1c84: 41ed d63e              lea %a5@(-10690),%a0
1c88: 1030 1000              moveb %a0@(0,%d1:w),%d0
1c8c: 3f00                   movew %d0,%sp@-
1c8e: 486e ffdc              pea %fp@(-36)
1c92: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
1c96: 486e ffdc              pea %fp@(-36)
1c9a: 3f3c 0020              movew #32,%sp@-
1c9e: 3f3c 00e0              movew #224,%sp@-
1ca2: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
1ca6: 486e ffdc              pea %fp@(-36)
1caa: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
1cae: 6700 0038              beqw 0x1ce8
1cb2: 302e fffe              movew %fp@(-2),%d0
1cb6: 5440                   addqw #2,%d0
1cb8: e348                   lslw #1,%d0
1cba: 41ed acca              lea %a5@(-21302),%a0
1cbe: 3230 0000              movew %a0@(0,%d0:w),%d1
1cc2: c3fc 0060              mulsw #96,%d1
1cc6: 302e fffc              movew %fp@(-4),%d0
1cca: 5440                   addqw #2,%d0
1ccc: e348                   lslw #1,%d0
1cce: 41ed acca              lea %a5@(-21302),%a0
1cd2: 3430 0000              movew %a0@(0,%d0:w),%d2
1cd6: d242                   addw %d2,%d1
1cd8: 7000                   moveq #0,%d0
1cda: 41ed d63e              lea %a5@(-10690),%a0
1cde: 1030 1000              moveb %a0@(0,%d1:w),%d0
1ce2: 3f00                   movew %d0,%sp@-
1ce4: 4ead 03a2              jsr %a5@(930)   ; JT[112] -> CODE7:1a50
1ce8: 3f2e fffe              movew %fp@(-2),%sp@-
1cec: 3f2e fffc              movew %fp@(-4),%sp@-
1cf0: 302e 0008              movew %fp@(8),%d0
1cf4: 0640 00fd              addiw #253,%d0
1cf8: 3f00                   movew %d0,%sp@-
1cfa: 4ead 0392              jsr %a5@(914)   ; JT[110] -> CODE7:1722
1cfe: 4e5e                   unlk %fp
1d00: 205f                   moveal %sp@+,%a0
1d02: 548f                   addql #2,%sp
1d04: 4ed0                   jmp %a0@

; ===== entry JT[114] A5+946 =====
1d06: 4e56 ffda              linkw %fp,#-38
1d0a: 48e7 1000              moveml %d3,%sp@-
1d0e: 7003                   moveq #3,%d0
1d10: 906e 0008              subw %fp@(8),%d0
1d14: c1fc 0026              mulsw #38,%d0
1d18: 41ed a4f0              lea %a5@(-23312),%a0
1d1c: 3d70 0000 fffc         movew %a0@(0,%d0:w),%fp@(-4)
1d22: 7003                   moveq #3,%d0
1d24: 906e 0008              subw %fp@(8),%d0
1d28: c1fc 0026              mulsw #38,%d0
1d2c: 41ed a4ee              lea %a5@(-23314),%a0
1d30: 3d70 0000 fffa         movew %a0@(0,%d0:w),%fp@(-6)
1d36: 1d7c 0003 ffff         moveb #3,%fp@(-1)
1d3c: 102e ffff              moveb %fp@(-1),%d0
1d40: 4880                   extw %d0
1d42: 41ed bda0              lea %a5@(-16992),%a0
1d46: 1d70 0000 ffff         moveb %a0@(0,%d0:w),%fp@(-1)
1d4c: 0c2e 0003 ffff         cmpib #3,%fp@(-1)
1d52: 57c0                   seq %d0
1d54: 4400                   negb %d0
1d56: 558f                   subql #2,%sp
1d58: 122e ffff              moveb %fp@(-1),%d1
1d5c: 4881                   extw %d1
1d5e: e549                   lslw #2,%d1
1d60: 41ed b006              lea %a5@(-20474),%a0
1d64: 3430 1000              movew %a0@(0,%d1:w),%d2
1d68: c5fc 0003              mulsw #3,%d2
1d6c: d46e fffc              addw %fp@(-4),%d2
1d70: e34a                   lslw #1,%d2
1d72: 41ed acca              lea %a5@(-21302),%a0
1d76: 3f30 2000              movew %a0@(0,%d2:w),%sp@-
1d7a: 122e ffff              moveb %fp@(-1),%d1
1d7e: 4881                   extw %d1
1d80: e549                   lslw #2,%d1
1d82: 41ed b004              lea %a5@(-20476),%a0
1d86: 3430 1000              movew %a0@(0,%d1:w),%d2
1d8a: c5fc 0003              mulsw #3,%d2
1d8e: d46e fffa              addw %fp@(-6),%d2
1d92: e34a                   lslw #1,%d2
1d94: 41ed acca              lea %a5@(-21302),%a0
1d98: 3f30 2000              movew %a0@(0,%d2:w),%sp@-
1d9c: 2600                   movel %d0,%d3
1d9e: 4ead 039a              jsr %a5@(922)   ; JT[111] -> CODE7:18ac
1da2: 861f                   orb %sp@+,%d3
1da4: 6700 ff96              beqw 0x1d3c
1da8: 102e ffff              moveb %fp@(-1),%d0
1dac: 4880                   extw %d0
1dae: e548                   lslw #2,%d0
1db0: 41ed b006              lea %a5@(-20474),%a0
1db4: 3230 0000              movew %a0@(0,%d0:w),%d1
1db8: c3fc 0003              mulsw #3,%d1
1dbc: d26e fffc              addw %fp@(-4),%d1
1dc0: e349                   lslw #1,%d1
1dc2: 41ed acca              lea %a5@(-21302),%a0
1dc6: 3d70 1000 fffc         movew %a0@(0,%d1:w),%fp@(-4)
1dcc: 102e ffff              moveb %fp@(-1),%d0
1dd0: 4880                   extw %d0
1dd2: e548                   lslw #2,%d0
1dd4: 41ed b004              lea %a5@(-20476),%a0
1dd8: 3230 0000              movew %a0@(0,%d0:w),%d1
1ddc: c3fc 0003              mulsw #3,%d1
1de0: d26e fffa              addw %fp@(-6),%d1
1de4: e349                   lslw #1,%d1
1de6: 41ed acca              lea %a5@(-21302),%a0
1dea: 3d70 1000 fffa         movew %a0@(0,%d1:w),%fp@(-6)
1df0: 302e 0008              movew %fp@(8),%d0
1df4: c1fc 0026              mulsw #38,%d0
1df8: 41ed a4ee              lea %a5@(-23314),%a0
1dfc: 4870 0000              pea %a0@(0,%d0:w)
1e00: 3f2e fffc              movew %fp@(-4),%sp@-
1e04: 3f2e fffa              movew %fp@(-6),%sp@-
1e08: a880                   TRAP _SetPt
1e0a: 302e fffc              movew %fp@(-4),%d0
1e0e: c1fc 0060              mulsw #96,%d0
1e12: 322e fffa              movew %fp@(-6),%d1
1e16: d041                   addw %d1,%d0
1e18: 7200                   moveq #0,%d1
1e1a: 41ed d63e              lea %a5@(-10690),%a0
1e1e: 1230 0000              moveb %a0@(0,%d0:w),%d1
1e22: 3f01                   movew %d1,%sp@-
1e24: 486e ffda              pea %fp@(-38)
1e28: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
1e2c: 486e ffda              pea %fp@(-38)
1e30: 3f3c 0020              movew #32,%sp@-
1e34: 3f3c 00e0              movew #224,%sp@-
1e38: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
1e3c: 486e ffda              pea %fp@(-38)
1e40: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
1e44: 6700 0020              beqw 0x1e66
1e48: 302e fffc              movew %fp@(-4),%d0
1e4c: c1fc 0060              mulsw #96,%d0
1e50: 322e fffa              movew %fp@(-6),%d1
1e54: d041                   addw %d1,%d0
1e56: 7200                   moveq #0,%d1
1e58: 41ed d63e              lea %a5@(-10690),%a0
1e5c: 1230 0000              moveb %a0@(0,%d0:w),%d1
1e60: 3f01                   movew %d1,%sp@-
1e62: 4ead 03a2              jsr %a5@(930)   ; JT[112] -> CODE7:1a50
1e66: 302e fffc              movew %fp@(-4),%d0
1e6a: 5440                   addqw #2,%d0
1e6c: e348                   lslw #1,%d0
1e6e: 41ed acca              lea %a5@(-21302),%a0
1e72: 3230 0000              movew %a0@(0,%d0:w),%d1
1e76: c3fc 0060              mulsw #96,%d1
1e7a: 302e fffa              movew %fp@(-6),%d0
1e7e: d240                   addw %d0,%d1
1e80: 7000                   moveq #0,%d0
1e82: 41ed d63e              lea %a5@(-10690),%a0
1e86: 1030 1000              moveb %a0@(0,%d1:w),%d0
1e8a: 3f00                   movew %d0,%sp@-
1e8c: 486e ffda              pea %fp@(-38)
1e90: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
1e94: 486e ffda              pea %fp@(-38)
1e98: 3f3c 0020              movew #32,%sp@-
1e9c: 3f3c 00e0              movew #224,%sp@-
1ea0: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
1ea4: 486e ffda              pea %fp@(-38)
1ea8: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
1eac: 6700 002c              beqw 0x1eda
1eb0: 302e fffc              movew %fp@(-4),%d0
1eb4: 5440                   addqw #2,%d0
1eb6: e348                   lslw #1,%d0
1eb8: 41ed acca              lea %a5@(-21302),%a0
1ebc: 3230 0000              movew %a0@(0,%d0:w),%d1
1ec0: c3fc 0060              mulsw #96,%d1
1ec4: 302e fffa              movew %fp@(-6),%d0
1ec8: d240                   addw %d0,%d1
1eca: 7000                   moveq #0,%d0
1ecc: 41ed d63e              lea %a5@(-10690),%a0
1ed0: 1030 1000              moveb %a0@(0,%d1:w),%d0
1ed4: 3f00                   movew %d0,%sp@-
1ed6: 4ead 03a2              jsr %a5@(930)   ; JT[112] -> CODE7:1a50
1eda: 302e fffc              movew %fp@(-4),%d0
1ede: c1fc 0060              mulsw #96,%d0
1ee2: 322e fffa              movew %fp@(-6),%d1
1ee6: 5441                   addqw #2,%d1
1ee8: e349                   lslw #1,%d1
1eea: 41ed acca              lea %a5@(-21302),%a0
1eee: 3430 1000              movew %a0@(0,%d1:w),%d2
1ef2: d042                   addw %d2,%d0
1ef4: 7200                   moveq #0,%d1
1ef6: 41ed d63e              lea %a5@(-10690),%a0
1efa: 1230 0000              moveb %a0@(0,%d0:w),%d1
1efe: 3f01                   movew %d1,%sp@-
1f00: 486e ffda              pea %fp@(-38)
1f04: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
1f08: 486e ffda              pea %fp@(-38)
1f0c: 3f3c 0020              movew #32,%sp@-
1f10: 3f3c 00e0              movew #224,%sp@-
1f14: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
1f18: 486e ffda              pea %fp@(-38)
1f1c: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
1f20: 6700 002c              beqw 0x1f4e
1f24: 302e fffc              movew %fp@(-4),%d0
1f28: c1fc 0060              mulsw #96,%d0
1f2c: 322e fffa              movew %fp@(-6),%d1
1f30: 5441                   addqw #2,%d1
1f32: e349                   lslw #1,%d1
1f34: 41ed acca              lea %a5@(-21302),%a0
1f38: 3430 1000              movew %a0@(0,%d1:w),%d2
1f3c: d042                   addw %d2,%d0
1f3e: 7200                   moveq #0,%d1
1f40: 41ed d63e              lea %a5@(-10690),%a0
1f44: 1230 0000              moveb %a0@(0,%d0:w),%d1
1f48: 3f01                   movew %d1,%sp@-
1f4a: 4ead 03a2              jsr %a5@(930)   ; JT[112] -> CODE7:1a50
1f4e: 302e fffc              movew %fp@(-4),%d0
1f52: 5440                   addqw #2,%d0
1f54: e348                   lslw #1,%d0
1f56: 41ed acca              lea %a5@(-21302),%a0
1f5a: 3230 0000              movew %a0@(0,%d0:w),%d1
1f5e: c3fc 0060              mulsw #96,%d1
1f62: 302e fffa              movew %fp@(-6),%d0
1f66: 5440                   addqw #2,%d0
1f68: e348                   lslw #1,%d0
1f6a: 41ed acca              lea %a5@(-21302),%a0
1f6e: 3430 0000              movew %a0@(0,%d0:w),%d2
1f72: d242                   addw %d2,%d1
1f74: 7000                   moveq #0,%d0
1f76: 41ed d63e              lea %a5@(-10690),%a0
1f7a: 1030 1000              moveb %a0@(0,%d1:w),%d0
1f7e: 3f00                   movew %d0,%sp@-
1f80: 486e ffda              pea %fp@(-38)
1f84: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
1f88: 486e ffda              pea %fp@(-38)
1f8c: 3f3c 0020              movew #32,%sp@-
1f90: 3f3c 00e0              movew #224,%sp@-
1f94: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
1f98: 486e ffda              pea %fp@(-38)
1f9c: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
1fa0: 6700 0038              beqw 0x1fda
1fa4: 302e fffc              movew %fp@(-4),%d0
1fa8: 5440                   addqw #2,%d0
1faa: e348                   lslw #1,%d0
1fac: 41ed acca              lea %a5@(-21302),%a0
1fb0: 3230 0000              movew %a0@(0,%d0:w),%d1
1fb4: c3fc 0060              mulsw #96,%d1
1fb8: 302e fffa              movew %fp@(-6),%d0
1fbc: 5440                   addqw #2,%d0
1fbe: e348                   lslw #1,%d0
1fc0: 41ed acca              lea %a5@(-21302),%a0
1fc4: 3430 0000              movew %a0@(0,%d0:w),%d2
1fc8: d242                   addw %d2,%d1
1fca: 7000                   moveq #0,%d0
1fcc: 41ed d63e              lea %a5@(-10690),%a0
1fd0: 1030 1000              moveb %a0@(0,%d1:w),%d0
1fd4: 3f00                   movew %d0,%sp@-
1fd6: 4ead 03a2              jsr %a5@(930)   ; JT[112] -> CODE7:1a50
1fda: 3f2e fffc              movew %fp@(-4),%sp@-
1fde: 3f2e fffa              movew %fp@(-6),%sp@-
1fe2: 302e 0008              movew %fp@(8),%d0
1fe6: 0640 00fd              addiw #253,%d0
1fea: 3f00                   movew %d0,%sp@-
1fec: 4ead 0392              jsr %a5@(914)   ; JT[110] -> CODE7:1722
1ff0: 4cdf 0008              moveml %sp@+,%d3
1ff4: 4e5e                   unlk %fp
1ff6: 205f                   moveal %sp@+,%a0
1ff8: 548f                   addql #2,%sp
1ffa: 4ed0                   jmp %a0@

; ===== entry JT[115] A5+954 =====
1ffc: 4e56 fffe              linkw %fp,#-2
2000: 48e7 0020              moveml %a2,%sp@-
2004: 4ead 032a              jsr %a5@(810)   ; JT[97] -> CODE7:001e
2008: 1b7c 0006 abfb         moveb #6,%a5@(-21509)
200e: 598f                   subql #4,%sp
2010: 3f3c 0002              movew #2,%sp@-
2014: a949                   TRAP _GetMHandle
2016: 3f3c 0002              movew #2,%sp@-
201a: a93a                   TRAP _DisableItem
201c: 4a2d a4fd              tstb %a5@(-23299)
2020: 6600 0058              bnew 0x207a
2024: 45ed a4fa              lea %a5@(-23302),%a2
2028: 0c2d 0004 a1e6         cmpib #4,%a5@(-24090)
202e: 6600 0016              bnew 0x2046
2032: 102d a1e5              moveb %a5@(-24091),%d0
2036: 4880                   extw %d0
2038: 5240                   addqw #1,%d0
203a: 48c0                   extl %d0
203c: 81fc 0004              divsw #4,%d0
2040: 4840                   swap %d0
2042: 1b40 a1e6              moveb %d0,%a5@(-24090)
2046: 3f3c 0001              movew #1,%sp@-
204a: 4ead 038a              jsr %a5@(906)   ; JT[109] -> CODE7:1002
204e: 1b7c 0001 a303         moveb #1,%a5@(-23805)
2054: 157c 0001 0003         moveb #1,%a2@(3)
205a: 157c 0001 0001         moveb #1,%a2@(1)
2060: 156d a522 0002         moveb %a5@(-23262),%a2@(2)
2066: 3f3c 0002              movew #2,%sp@-
206a: 4ead 03aa              jsr %a5@(938)   ; JT[113] -> CODE7:1a88
206e: 3f3c 0001              movew #1,%sp@-
2072: 4ead 03b2              jsr %a5@(946)   ; JT[114] -> CODE7:1d06
2076: 6000 0054              braw 0x20cc
207a: 45ed a520              lea %a5@(-23264),%a2
207e: 0c2d 0004 a1e6         cmpib #4,%a5@(-24090)
2084: 6600 0016              bnew 0x209c
2088: 102d a1e5              moveb %a5@(-24091),%d0
208c: 4880                   extw %d0
208e: 5240                   addqw #1,%d0
2090: 48c0                   extl %d0
2092: 81fc 0004              divsw #4,%d0
2096: 4840                   swap %d0
2098: 1b40 a1e6              moveb %d0,%a5@(-24090)
209c: 3f3c 0002              movew #2,%sp@-
20a0: 4ead 038a              jsr %a5@(906)   ; JT[109] -> CODE7:1002
20a4: 1b7c 0001 a302         moveb #1,%a5@(-23806)
20aa: 157c 0001 0003         moveb #1,%a2@(3)
20b0: 157c 0001 0001         moveb #1,%a2@(1)
20b6: 156d a4fc 0002         moveb %a5@(-23300),%a2@(2)
20bc: 3f3c 0001              movew #1,%sp@-
20c0: 4ead 03aa              jsr %a5@(938)   ; JT[113] -> CODE7:1a88
20c4: 3f3c 0002              movew #2,%sp@-
20c8: 4ead 03b2              jsr %a5@(946)   ; JT[114] -> CODE7:1d06
20cc: 1b7c 0001 a2ed         moveb #1,%a5@(-23827)
20d2: 4a2d a1e6              tstb %a5@(-24090)
20d6: 57c0                   seq %d0
20d8: 4400                   negb %d0
20da: 4a2d a4fd              tstb %a5@(-23299)
20de: 56c1                   sne %d1
20e0: 4401                   negb %d1
20e2: c001                   andb %d1,%d0
20e4: 4a2d a1e5              tstb %a5@(-24091)
20e8: 57c1                   seq %d1
20ea: 4401                   negb %d1
20ec: 4a2d a523              tstb %a5@(-23261)
20f0: 56c2                   sne %d2
20f2: 4402                   negb %d2
20f4: c202                   andb %d2,%d1
20f6: 8001                   orb %d1,%d0
20f8: 1b40 a1e4              moveb %d0,%a5@(-24092)
20fc: 4cdf 0400              moveml %sp@+,%a2
2100: 4e5e                   unlk %fp
2102: 4e75                   rts

; ===== entry JT[116] A5+962 =====
2104: 4e56 fffc              linkw %fp,#-4
2108: 48e7 0020              moveml %a2,%sp@-
210c: 4ead 032a              jsr %a5@(810)   ; JT[97] -> CODE7:001e
2110: 422d abfb              clrb %a5@(-21509)
2114: 422d a303              clrb %a5@(-23805)
2118: 422d a302              clrb %a5@(-23806)
211c: 598f                   subql #4,%sp
211e: 3f3c 0002              movew #2,%sp@-
2122: a949                   TRAP _GetMHandle
2124: 3f3c 0001              movew #1,%sp@-
2128: a939                   TRAP _EnableItem
212a: 598f                   subql #4,%sp
212c: 3f3c 0002              movew #2,%sp@-
2130: a949                   TRAP _GetMHandle
2132: 3f3c 0006              movew #6,%sp@-
2136: a939                   TRAP _EnableItem
2138: 3f3c 0001              movew #1,%sp@-
213c: 4ead 038a              jsr %a5@(906)   ; JT[109] -> CODE7:1002
2140: 4a2d a2ed              tstb %a5@(-23827)
2144: 6700 001c              beqw 0x2162
2148: 3f3c 0002              movew #2,%sp@-
214c: 4ead 038a              jsr %a5@(906)   ; JT[109] -> CODE7:1002
2150: 598f                   subql #4,%sp
2152: 3f3c 0002              movew #2,%sp@-
2156: a949                   TRAP _GetMHandle
2158: 3f3c 0002              movew #2,%sp@-
215c: a93a                   TRAP _DisableItem
215e: 6000 001c              braw 0x217c
2162: 45ed a520              lea %a5@(-23264),%a2
2166: 422a 0003              clrb %a2@(3)
216a: 42aa 0022              clrl %a2@(34)
216e: 42aa 001e              clrl %a2@(30)
2172: 3b7c ffff a2f4         movew #-1,%a5@(-23820)
2178: 422d a300              clrb %a5@(-23808)
217c: 4a2d a1e6              tstb %a5@(-24090)
2180: 57c0                   seq %d0
2182: 4400                   negb %d0
2184: 4a2d a4fd              tstb %a5@(-23299)
2188: 56c1                   sne %d1
218a: 4401                   negb %d1
218c: c001                   andb %d1,%d0
218e: 4a2d a1e5              tstb %a5@(-24091)
2192: 57c1                   seq %d1
2194: 4401                   negb %d1
2196: 4a2d a523              tstb %a5@(-23261)
219a: 56c2                   sne %d2
219c: 4402                   negb %d2
219e: c202                   andb %d2,%d1
21a0: 8001                   orb %d1,%d0
21a2: 1b40 a1e4              moveb %d0,%a5@(-24092)
21a6: 2f07                   movel %d7,%sp@-
21a8: 7001                   moveq #1,%d0
21aa: 7e75                   moveq #117,%d7
21ac: 9e40                   subw %d0,%d7
21ae: 6d00 001e              bltw 0x21ce
21b2: 3d40 fffc              movew %d0,%fp@(-4)
21b6: 302e fffc              movew %fp@(-4),%d0
21ba: e348                   lslw #1,%d0
21bc: 43ed fe40              lea %a5@(-448),%a1
21c0: 33ae fffc 0000         movew %fp@(-4),%a1@(0,%d0:w)
21c6: 526e fffc              addqw #1,%fp@(-4)
21ca: 51cf ffea              dbf %d7,0x21b6
21ce: 2e1f                   movel %sp@+,%d7
21d0: 2f07                   movel %d7,%sp@-
21d2: 7000                   moveq #0,%d0
21d4: 3e3c 03ff              movew #1023,%d7
21d8: 9e40                   subw %d0,%d7
21da: 6d00 0042              bltw 0x221e
21de: 3d40 fffc              movew %d0,%fp@(-4)
21e2: 558f                   subql #2,%sp
21e4: a861                   TRAP _Random
21e6: 301f                   movew %sp@+,%d0
21e8: 4a40                   tstw %d0
21ea: 6a02                   bpls 0x21ee
21ec: 4440                   negw %d0
21ee: 48c0                   extl %d0
21f0: 81fc 006e              divsw #110,%d0
21f4: 4840                   swap %d0
21f6: 5040                   addqw #8,%d0
21f8: 3f00                   movew %d0,%sp@-
21fa: 558f                   subql #2,%sp
21fc: a861                   TRAP _Random
21fe: 301f                   movew %sp@+,%d0
2200: 4a40                   tstw %d0
2202: 6a02                   bpls 0x2206
2204: 4440                   negw %d0
2206: 48c0                   extl %d0
2208: 81fc 006e              divsw #110,%d0
220c: 4840                   swap %d0
220e: 5040                   addqw #8,%d0
2210: 3f00                   movew %d0,%sp@-
2212: 4ead 0382              jsr %a5@(898)   ; JT[108] -> CODE7:0fba
2216: 526e fffc              addqw #1,%fp@(-4)
221a: 51cf ffc6              dbf %d7,0x21e2
221e: 2e1f                   movel %sp@+,%d7
2220: 4cdf 0400              moveml %sp@+,%a2
2224: 4e5e                   unlk %fp
2226: 4e75                   rts
2228: 0000 0000              orib #0,%d0

; ===== entry JT[118] A5+978 =====
222c: 4e56 ffdc              linkw %fp,#-36
2230: 2d6e 0010 fffc         movel %fp@(16),%fp@(-4)
2236: 558f                   subql #2,%sp
2238: 206e 0008              moveal %fp@(8),%a0
223c: 3f28 ff9c              movew %a0@(-100),%sp@-
2240: 486e fffc              pea %fp@(-4)
2244: 2f2e 000c              movel %fp@(12),%sp@-
2248: 4ead 00b2              jsr %a5@(178)   ; JT[18] -> CODE1:13ce
224c: 226e 0008              moveal %fp@(8),%a1
2250: 335f ff98              movew %sp@+,%a1@(-104)
2254: 206e 0008              moveal %fp@(8),%a0
2258: 3028 ff98              movew %a0@(-104),%d0
225c: 4640                   notw %d0
225e: 3f00                   movew %d0,%sp@-
2260: 486e ffdc              pea %fp@(-36)
2264: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
2268: 486e ffdc              pea %fp@(-36)
226c: 4267                   clrw %sp@-
226e: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
2272: 486e ffdc              pea %fp@(-36)
2276: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
227a: 6700 0026              beqw 0x22a2
227e: 3f3c 0001              movew #1,%sp@-
2282: a9c8                   TRAP _SysBeep
2284: 558f                   subql #2,%sp
2286: 206e 0008              moveal %fp@(8),%a0
228a: 3f28 ff9c              movew %a0@(-100),%sp@-
228e: 4ead 00aa              jsr %a5@(170)   ; JT[17] -> CODE1:13b2
2292: 226e 0008              moveal %fp@(8),%a1
2296: 335f ff98              movew %sp@+,%a1@(-104)
229a: 422e 0014              clrb %fp@(20)
229e: 6000 0008              braw 0x22a8
22a2: 1d7c 0001 0014         moveb #1,%fp@(20)
22a8: 4e5e                   unlk %fp
22aa: 205f                   moveal %sp@+,%a0
22ac: 4fef 000c              lea %sp@(12),%sp
22b0: 4ed0                   jmp %a0@
22b2: 0000 0000              orib #0,%d0

; ===== entry JT[117] A5+970 =====
22b6: 4e56 fe74              linkw %fp,#-396
22ba: 4ead 032a              jsr %a5@(810)   ; JT[97] -> CODE7:001e
22be: 3d7c 0032 fffc         movew #50,%fp@(-4)
22c4: 3d7c 0032 fffe         movew #50,%fp@(-2)
22ca: 3d7c 0001 ff9a         movew #1,%fp@(-102)
22d0: 2d7c 474e 5347         movel #1196315463,%fp@(-20)  [+ffec]
22d8: 2f2e fffc              movel %fp@(-4),%sp@-
22dc: 487a 051c              pea %pc@(0x27fa)
22e0: 42a7                   clrl %sp@-
22e2: 3f2e ff9a              movew %fp@(-102),%sp@-
22e6: 486e ffec              pea %fp@(-20)
22ea: 42a7                   clrl %sp@-
22ec: 486e ffa2              pea %fp@(-94)
22f0: 4ead 003a              jsr %a5@(58)   ; JT[3] -> CODE1:20c0
22f4: 4a2e ffa2              tstb %fp@(-94)
22f8: 6600 0006              bnew 0x2300
22fc: 6000 04f8              braw 0x27f6
2300: 486e ffac              pea %fp@(-84)
2304: 486d a1ec              pea %a5@(-24084)
2308: 3f3c 00ff              movew #255,%sp@-
230c: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:011a
2310: 558f                   subql #2,%sp
2312: 486e ffac              pea %fp@(-84)
2316: 3f2e ffa8              movew %fp@(-88),%sp@-
231a: 486e ff9c              pea %fp@(-100)
231e: 4ead 00a2              jsr %a5@(162)   ; JT[16] -> CODE1:1378
2322: 3d5f ff98              movew %sp@+,%fp@(-104)
2326: 302e ff98              movew %fp@(-104),%d0
232a: 4640                   notw %d0
232c: 3f00                   movew %d0,%sp@-
232e: 486e fe74              pea %fp@(-396)
2332: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
2336: 486e fe74              pea %fp@(-396)
233a: 4267                   clrw %sp@-
233c: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
2340: 486e fe74              pea %fp@(-396)
2344: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
2348: 6700 000c              beqw 0x2356
234c: 3f3c 0001              movew #1,%sp@-
2350: a9c8                   TRAP _SysBeep
2352: 6000 04a2              braw 0x27f6
2356: 558f                   subql #2,%sp
2358: 3f2e ff9c              movew %fp@(-100),%sp@-
235c: 3f3c 0001              movew #1,%sp@-
2360: 42a7                   clrl %sp@-
2362: 4ead 00ea              jsr %a5@(234)   ; JT[25] -> CODE1:17bc
2366: 3d5f ff98              movew %sp@+,%fp@(-104)
236a: 302e ff98              movew %fp@(-104),%d0
236e: 4640                   notw %d0
2370: 3f00                   movew %d0,%sp@-
2372: 486e fe74              pea %fp@(-396)
2376: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
237a: 486e fe74              pea %fp@(-396)
237e: 4267                   clrw %sp@-
2380: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
2384: 486e fe74              pea %fp@(-396)
2388: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
238c: 6700 000c              beqw 0x239a
2390: 3f3c 0001              movew #1,%sp@-
2394: a9c8                   TRAP _SysBeep
2396: 6000 045e              braw 0x27f6
239a: 558f                   subql #2,%sp
239c: 2f3c 0000 0400         movel #1024,%sp@-
23a2: 486d fa3e              pea %a5@(-1474)
23a6: 2f0e                   movel %fp,%sp@-
23a8: 4ead 03d2              jsr %a5@(978)   ; JT[118] -> CODE7:222c
23ac: 4a1f                   tstb %sp@+
23ae: 6600 0006              bnew 0x23b6
23b2: 6000 0442              braw 0x27f6
23b6: 558f                   subql #2,%sp
23b8: 2f3c 0000 2400         movel #9216,%sp@-
23be: 486d d63e              pea %a5@(-10690)
23c2: 2f0e                   movel %fp,%sp@-
23c4: 4ead 03d2              jsr %a5@(978)   ; JT[118] -> CODE7:222c
23c8: 4a1f                   tstb %sp@+
23ca: 6600 0006              bnew 0x23d2
23ce: 6000 0426              braw 0x27f6
23d2: 558f                   subql #2,%sp
23d4: 2f3c 0000 0c40         movel #3136,%sp@-
23da: 486d b0f8              pea %a5@(-20232)
23de: 2f0e                   movel %fp,%sp@-
23e0: 4ead 03d2              jsr %a5@(978)   ; JT[118] -> CODE7:222c
23e4: 4a1f                   tstb %sp@+
23e6: 6600 0006              bnew 0x23ee
23ea: 6000 040a              braw 0x27f6
23ee: 558f                   subql #2,%sp
23f0: 2f3c 0000 004c         movel #76,%sp@-
23f6: 486d a4fa              pea %a5@(-23302)
23fa: 2f0e                   movel %fp,%sp@-
23fc: 4ead 03d2              jsr %a5@(978)   ; JT[118] -> CODE7:222c
2400: 4a1f                   tstb %sp@+
2402: 6600 0006              bnew 0x240a
2406: 6000 03ee              braw 0x27f6
240a: 558f                   subql #2,%sp
240c: 2f3c 0000 00c0         movel #192,%sp@-
2412: 486d b038              pea %a5@(-20424)
2416: 2f0e                   movel %fp,%sp@-
2418: 4ead 03d2              jsr %a5@(978)   ; JT[118] -> CODE7:222c
241c: 4a1f                   tstb %sp@+
241e: 6600 0006              bnew 0x2426
2422: 6000 03d2              braw 0x27f6
2426: 558f                   subql #2,%sp
2428: 2f3c 0000 00f0         movel #240,%sp@-
242e: 486d fe42              pea %a5@(-446)
2432: 2f0e                   movel %fp,%sp@-
2434: 4ead 03d2              jsr %a5@(978)   ; JT[118] -> CODE7:222c
2438: 4a1f                   tstb %sp@+
243a: 6600 0006              bnew 0x2442
243e: 6000 03b6              braw 0x27f6
2442: 558f                   subql #2,%sp
2444: 2f3c 0000 0004         movel #4,%sp@-
244a: 486d ac02              pea %a5@(-21502)
244e: 2f0e                   movel %fp,%sp@-
2450: 4ead 03d2              jsr %a5@(978)   ; JT[118] -> CODE7:222c
2454: 4a1f                   tstb %sp@+
2456: 6600 0006              bnew 0x245e
245a: 6000 039a              braw 0x27f6
245e: 558f                   subql #2,%sp
2460: 2f3c 0000 0001         movel #1,%sp@-
2466: 486d ac01              pea %a5@(-21503)
246a: 2f0e                   movel %fp,%sp@-
246c: 4ead 03d2              jsr %a5@(978)   ; JT[118] -> CODE7:222c
2470: 4a1f                   tstb %sp@+
2472: 6600 0006              bnew 0x247a
2476: 6000 037e              braw 0x27f6
247a: 558f                   subql #2,%sp
247c: 2f3c 0000 0001         movel #1,%sp@-
2482: 486d ac00              pea %a5@(-21504)
2486: 2f0e                   movel %fp,%sp@-
2488: 4ead 03d2              jsr %a5@(978)   ; JT[118] -> CODE7:222c
248c: 4a1f                   tstb %sp@+
248e: 6600 0006              bnew 0x2496
2492: 6000 0362              braw 0x27f6
2496: 558f                   subql #2,%sp
2498: 2f3c 0000 0004         movel #4,%sp@-
249e: 486d abfc              pea %a5@(-21508)
24a2: 2f0e                   movel %fp,%sp@-
24a4: 4ead 03d2              jsr %a5@(978)   ; JT[118] -> CODE7:222c
24a8: 4a1f                   tstb %sp@+
24aa: 6600 0006              bnew 0x24b2
24ae: 6000 0346              braw 0x27f6
24b2: 558f                   subql #2,%sp
24b4: 2f3c 0000 0001         movel #1,%sp@-
24ba: 486d a30d              pea %a5@(-23795)
24be: 2f0e                   movel %fp,%sp@-
24c0: 4ead 03d2              jsr %a5@(978)   ; JT[118] -> CODE7:222c
24c4: 4a1f                   tstb %sp@+
24c6: 6600 0006              bnew 0x24ce
24ca: 6000 032a              braw 0x27f6
24ce: 558f                   subql #2,%sp
24d0: 2f3c 0000 0002         movel #2,%sp@-
24d6: 486d a30a              pea %a5@(-23798)
24da: 2f0e                   movel %fp,%sp@-
24dc: 4ead 03d2              jsr %a5@(978)   ; JT[118] -> CODE7:222c
24e0: 4a1f                   tstb %sp@+
24e2: 6600 0006              bnew 0x24ea
24e6: 6000 030e              braw 0x27f6
24ea: 558f                   subql #2,%sp
24ec: 2f3c 0000 0002         movel #2,%sp@-
24f2: 486d a308              pea %a5@(-23800)
24f6: 2f0e                   movel %fp,%sp@-
24f8: 4ead 03d2              jsr %a5@(978)   ; JT[118] -> CODE7:222c
24fc: 4a1f                   tstb %sp@+
24fe: 6600 0006              bnew 0x2506
2502: 6000 02f2              braw 0x27f6
2506: 558f                   subql #2,%sp
2508: 2f3c 0000 0002         movel #2,%sp@-
250e: 486d a306              pea %a5@(-23802)
2512: 2f0e                   movel %fp,%sp@-
2514: 4ead 03d2              jsr %a5@(978)   ; JT[118] -> CODE7:222c
2518: 4a1f                   tstb %sp@+
251a: 6600 0006              bnew 0x2522
251e: 6000 02d6              braw 0x27f6
2522: 558f                   subql #2,%sp
2524: 2f3c 0000 0001         movel #1,%sp@-
252a: 486d a305              pea %a5@(-23803)
252e: 2f0e                   movel %fp,%sp@-
2530: 4ead 03d2              jsr %a5@(978)   ; JT[118] -> CODE7:222c
2534: 4a1f                   tstb %sp@+
2536: 6600 0006              bnew 0x253e
253a: 6000 02ba              braw 0x27f6
253e: 558f                   subql #2,%sp
2540: 2f3c 0000 0001         movel #1,%sp@-
2546: 486d a304              pea %a5@(-23804)
254a: 2f0e                   movel %fp,%sp@-
254c: 4ead 03d2              jsr %a5@(978)   ; JT[118] -> CODE7:222c
2550: 4a1f                   tstb %sp@+
2552: 6600 0006              bnew 0x255a
2556: 6000 029e              braw 0x27f6
255a: 558f                   subql #2,%sp
255c: 2f3c 0000 0001         movel #1,%sp@-
2562: 486d a303              pea %a5@(-23805)
2566: 2f0e                   movel %fp,%sp@-
2568: 4ead 03d2              jsr %a5@(978)   ; JT[118] -> CODE7:222c
256c: 4a1f                   tstb %sp@+
256e: 6600 0006              bnew 0x2576
2572: 6000 0282              braw 0x27f6
2576: 558f                   subql #2,%sp
2578: 2f3c 0000 0001         movel #1,%sp@-
257e: 486d a302              pea %a5@(-23806)
2582: 2f0e                   movel %fp,%sp@-
2584: 4ead 03d2              jsr %a5@(978)   ; JT[118] -> CODE7:222c
2588: 4a1f                   tstb %sp@+
258a: 6600 0006              bnew 0x2592
258e: 6000 0266              braw 0x27f6
2592: 558f                   subql #2,%sp
2594: 2f3c 0000 0001         movel #1,%sp@-
259a: 486d a1e6              pea %a5@(-24090)
259e: 2f0e                   movel %fp,%sp@-
25a0: 4ead 03d2              jsr %a5@(978)   ; JT[118] -> CODE7:222c
25a4: 4a1f                   tstb %sp@+
25a6: 6600 0006              bnew 0x25ae
25aa: 6000 024a              braw 0x27f6
25ae: 558f                   subql #2,%sp
25b0: 2f3c 0000 0001         movel #1,%sp@-
25b6: 486d a1e5              pea %a5@(-24091)
25ba: 2f0e                   movel %fp,%sp@-
25bc: 4ead 03d2              jsr %a5@(978)   ; JT[118] -> CODE7:222c
25c0: 4a1f                   tstb %sp@+
25c2: 6600 0006              bnew 0x25ca
25c6: 6000 022e              braw 0x27f6
25ca: 558f                   subql #2,%sp
25cc: 2f3c 0000 0002         movel #2,%sp@-
25d2: 486d a2fe              pea %a5@(-23810)
25d6: 2f0e                   movel %fp,%sp@-
25d8: 4ead 03d2              jsr %a5@(978)   ; JT[118] -> CODE7:222c
25dc: 4a1f                   tstb %sp@+
25de: 6600 0006              bnew 0x25e6
25e2: 6000 0212              braw 0x27f6
25e6: 558f                   subql #2,%sp
25e8: 2f3c 0000 0002         movel #2,%sp@-
25ee: 486d a2fc              pea %a5@(-23812)
25f2: 2f0e                   movel %fp,%sp@-
25f4: 4ead 03d2              jsr %a5@(978)   ; JT[118] -> CODE7:222c
25f8: 4a1f                   tstb %sp@+
25fa: 6600 0006              bnew 0x2602
25fe: 6000 01f6              braw 0x27f6
2602: 558f                   subql #2,%sp
2604: 2f3c 0000 0002         movel #2,%sp@-
260a: 486d a2fa              pea %a5@(-23814)
260e: 2f0e                   movel %fp,%sp@-
2610: 4ead 03d2              jsr %a5@(978)   ; JT[118] -> CODE7:222c
2614: 4a1f                   tstb %sp@+
2616: 6600 0006              bnew 0x261e
261a: 6000 01da              braw 0x27f6
261e: 558f                   subql #2,%sp
2620: 2f3c 0000 0002         movel #2,%sp@-
2626: 486d a2f8              pea %a5@(-23816)
262a: 2f0e                   movel %fp,%sp@-
262c: 4ead 03d2              jsr %a5@(978)   ; JT[118] -> CODE7:222c
2630: 4a1f                   tstb %sp@+
2632: 6600 0006              bnew 0x263a
2636: 6000 01be              braw 0x27f6
263a: 558f                   subql #2,%sp
263c: 2f3c 0000 0002         movel #2,%sp@-
2642: 486d a2f6              pea %a5@(-23818)
2646: 2f0e                   movel %fp,%sp@-
2648: 4ead 03d2              jsr %a5@(978)   ; JT[118] -> CODE7:222c
264c: 4a1f                   tstb %sp@+
264e: 6600 0006              bnew 0x2656
2652: 6000 01a2              braw 0x27f6
2656: 558f                   subql #2,%sp
2658: 2f3c 0000 0002         movel #2,%sp@-
265e: 486d a2f4              pea %a5@(-23820)
2662: 2f0e                   movel %fp,%sp@-
2664: 4ead 03d2              jsr %a5@(978)   ; JT[118] -> CODE7:222c
2668: 4a1f                   tstb %sp@+
266a: 6600 0006              bnew 0x2672
266e: 6000 0186              braw 0x27f6
2672: 558f                   subql #2,%sp
2674: 2f3c 0000 0002         movel #2,%sp@-
267a: 486d a2f2              pea %a5@(-23822)
267e: 2f0e                   movel %fp,%sp@-
2680: 4ead 03d2              jsr %a5@(978)   ; JT[118] -> CODE7:222c
2684: 4a1f                   tstb %sp@+
2686: 6600 0006              bnew 0x268e
268a: 6000 016a              braw 0x27f6
268e: 558f                   subql #2,%sp
2690: 2f3c 0000 0001         movel #1,%sp@-
2696: 486d a2f1              pea %a5@(-23823)
269a: 2f0e                   movel %fp,%sp@-
269c: 4ead 03d2              jsr %a5@(978)   ; JT[118] -> CODE7:222c
26a0: 4a1f                   tstb %sp@+
26a2: 6600 0006              bnew 0x26aa
26a6: 6000 014e              braw 0x27f6
26aa: 558f                   subql #2,%sp
26ac: 2f3c 0000 0001         movel #1,%sp@-
26b2: 486d a2f0              pea %a5@(-23824)
26b6: 2f0e                   movel %fp,%sp@-
26b8: 4ead 03d2              jsr %a5@(978)   ; JT[118] -> CODE7:222c
26bc: 4a1f                   tstb %sp@+
26be: 6600 0006              bnew 0x26c6
26c2: 6000 0132              braw 0x27f6
26c6: 558f                   subql #2,%sp
26c8: 3f2e ff9c              movew %fp@(-100),%sp@-
26cc: 4ead 00aa              jsr %a5@(170)   ; JT[17] -> CODE1:13b2
26d0: 3d5f ff98              movew %sp@+,%fp@(-104)
26d4: 302e ff98              movew %fp@(-104),%d0
26d8: 4640                   notw %d0
26da: 3f00                   movew %d0,%sp@-
26dc: 486e fe74              pea %fp@(-396)
26e0: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
26e4: 486e fe74              pea %fp@(-396)
26e8: 4267                   clrw %sp@-
26ea: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
26ee: 486e fe74              pea %fp@(-396)
26f2: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
26f6: 6700 000c              beqw 0x2704
26fa: 3f3c 0001              movew #1,%sp@-
26fe: a9c8                   TRAP _SysBeep
2700: 6000 00f4              braw 0x27f6
2704: 3f3c 0001              movew #1,%sp@-
2708: 1f2d a4fa              moveb %a5@(-23302),%sp@-
270c: 4ead 016a              jsr %a5@(362)   ; JT[41] -> CODE2:2260
2710: 3f3c 0002              movew #2,%sp@-
2714: 1f2d a520              moveb %a5@(-23264),%sp@-
2718: 4ead 016a              jsr %a5@(362)   ; JT[41] -> CODE2:2260
271c: 422d a301              clrb %a5@(-23807)
2720: 422d a300              clrb %a5@(-23808)
2724: 1b7c 0005 abfb         moveb #5,%a5@(-21509)
272a: 598f                   subql #4,%sp
272c: 3f3c 0002              movew #2,%sp@-
2730: a949                   TRAP _GetMHandle
2732: 3f3c 0001              movew #1,%sp@-
2736: a939                   TRAP _EnableItem
2738: 4a2d a4fd              tstb %a5@(-23299)
273c: 57c0                   seq %d0
273e: 4400                   negb %d0
2740: 4a2d a523              tstb %a5@(-23261)
2744: 57c1                   seq %d1
2746: 4401                   negb %d1
2748: 8001                   orb %d1,%d0
274a: c02d a2ed              andb %a5@(-23827),%d0
274e: 6700 0010              beqw 0x2760
2752: 598f                   subql #4,%sp
2754: 3f3c 0002              movew #2,%sp@-
2758: a949                   TRAP _GetMHandle
275a: 3f3c 0002              movew #2,%sp@-
275e: a939                   TRAP _EnableItem
2760: 598f                   subql #4,%sp
2762: 3f3c 0002              movew #2,%sp@-
2766: a949                   TRAP _GetMHandle
2768: 3f3c 0006              movew #6,%sp@-
276c: a939                   TRAP _EnableItem
276e: 0c6d 0008 a2fe         cmpiw #8,%a5@(-23810)
2774: 6c00 000c              bgew 0x2782
2778: 3d6d a2fe ff96         movew %a5@(-23810),%fp@(-106)
277e: 6000 001e              braw 0x279e
2782: 302d a2fe              movew %a5@(-23810),%d0
2786: 5140                   subqw #8,%d0
2788: 48c0                   extl %d0
278a: 81fc 006e              divsw #110,%d0
278e: 4840                   swap %d0
2790: 5040                   addqw #8,%d0
2792: e348                   lslw #1,%d0
2794: 41ed fe40              lea %a5@(-448),%a0
2798: 3d70 0000 ff96         movew %a0@(0,%d0:w),%fp@(-106)
279e: 302e ff96              movew %fp@(-106),%d0
27a2: 5340                   subqw #1,%d0
27a4: 48c0                   extl %d0
27a6: 81fc 0008              divsw #8,%d0
27aa: 4840                   swap %d0
27ac: 3f00                   movew %d0,%sp@-
27ae: 4ead 0172              jsr %a5@(370)   ; JT[42] -> CODE2:267a
27b2: 302e ff96              movew %fp@(-106),%d0
27b6: 5340                   subqw #1,%d0
27b8: 48c0                   extl %d0
27ba: 81fc 0004              divsw #4,%d0
27be: 48c0                   extl %d0
27c0: 81fc 0006              divsw #6,%d0
27c4: 4840                   swap %d0
27c6: 3f00                   movew %d0,%sp@-
27c8: 4ead 017a              jsr %a5@(378)   ; JT[43] -> CODE2:27fc
27cc: 4a2d a1e6              tstb %a5@(-24090)
27d0: 57c0                   seq %d0
27d2: 4400                   negb %d0
27d4: 4a2d a4fd              tstb %a5@(-23299)
27d8: 56c1                   sne %d1
27da: 4401                   negb %d1
27dc: c001                   andb %d1,%d0
27de: 4a2d a1e5              tstb %a5@(-24091)
27e2: 57c1                   seq %d1
27e4: 4401                   negb %d1
27e6: 4a2d a523              tstb %a5@(-23261)
27ea: 56c2                   sne %d2
27ec: 4402                   negb %d2
27ee: c202                   andb %d2,%d1
27f0: 8001                   orb %d1,%d0
27f2: 1b40 a1e4              moveb %d0,%a5@(-24092)
27f6: 4e5e                   unlk %fp
27f8: 4e75                   rts
27fa: 074d 6573              movepl %a5@(25971),%d3
27fe: 7361                   .short 0x7361
2800: 6765                   beqs 0x2867
2802: 0000 0000              orib #0,%d0

; ===== entry JT[119] A5+986 =====
2806: 4e56 fffa              linkw %fp,#-6
280a: 598f                   subql #4,%sp
280c: 3f3c 1388              movew #5000,%sp@-
2810: 42a7                   clrl %sp@-
2812: 2f3c ffff ffff         movel #-1,%sp@-
2818: a97c                   TRAP _GetNewDialog
281a: 2d5f fffa              movel %sp@+,%fp@(-6)
281e: 2f2e fffa              movel %fp@(-6),%sp@-
2822: a873                   TRAP _SetPort
2824: 2f2e fffa              movel %fp@(-6),%sp@-
2828: a981                   TRAP _DrawDialog
282a: 558f                   subql #2,%sp
282c: a974                   TRAP _Button
282e: 4a1f                   tstb %sp@+
2830: 6600 0006              bnew 0x2838
2834: 6000 fff4              braw 0x282a
2838: 2f2d a1d2              movel %a5@(-24110),%sp@-
283c: a873                   TRAP _SetPort
283e: 2f2e fffa              movel %fp@(-6),%sp@-
2842: a983                   TRAP _DisposDialog
2844: 4e5e                   unlk %fp
2846: 4e75                   rts
2848: 0000 0000              orib #0,%d0

; ===== entry JT[121] A5+1002 =====
284c: 4e56 ffdc              linkw %fp,#-36
2850: 2d6e 0010 fffc         movel %fp@(16),%fp@(-4)
2856: 558f                   subql #2,%sp
2858: 206e 0008              moveal %fp@(8),%a0
285c: 3f28 ffb0              movew %a0@(-80),%sp@-
2860: 486e fffc              pea %fp@(-4)
2864: 2f2e 000c              movel %fp@(12),%sp@-
2868: 4ead 00ba              jsr %a5@(186)   ; JT[19] -> CODE1:13d2
286c: 226e 0008              moveal %fp@(8),%a1
2870: 335f fea8              movew %sp@+,%a1@(-344)
2874: 206e 0008              moveal %fp@(8),%a0
2878: 3028 fea8              movew %a0@(-344),%d0
287c: 4640                   notw %d0
287e: 3f00                   movew %d0,%sp@-
2880: 486e ffdc              pea %fp@(-36)
2884: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
2888: 486e ffdc              pea %fp@(-36)
288c: 4267                   clrw %sp@-
288e: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
2892: 486e ffdc              pea %fp@(-36)
2896: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
289a: 6700 0026              beqw 0x28c2
289e: 3f3c 0001              movew #1,%sp@-
28a2: a9c8                   TRAP _SysBeep
28a4: 558f                   subql #2,%sp
28a6: 206e 0008              moveal %fp@(8),%a0
28aa: 3f28 ffb0              movew %a0@(-80),%sp@-
28ae: 4ead 00aa              jsr %a5@(170)   ; JT[17] -> CODE1:13b2
28b2: 226e 0008              moveal %fp@(8),%a1
28b6: 335f fea8              movew %sp@+,%a1@(-344)
28ba: 422e 0014              clrb %fp@(20)
28be: 6000 0008              braw 0x28c8
28c2: 1d7c 0001 0014         moveb #1,%fp@(20)
28c8: 4e5e                   unlk %fp
28ca: 205f                   moveal %sp@+,%a0
28cc: 4fef 000c              lea %sp@(12),%sp
28d0: 4ed0                   jmp %a0@
28d2: 0000 0000              orib #0,%d0

; ===== entry JT[120] A5+994 =====
28d6: 4e56 fe88              linkw %fp,#-376
28da: 3d7c 0032 fffc         movew #50,%fp@(-4)
28e0: 3d7c 0032 fffe         movew #50,%fp@(-2)
28e6: 2f2e fffc              movel %fp@(-4),%sp@-
28ea: 487a 053a              pea %pc@(0x2e26)
28ee: 486d a1ec              pea %a5@(-24084)
28f2: 42a7                   clrl %sp@-
28f4: 486e ffb2              pea %fp@(-78)
28f8: 4ead 0032              jsr %a5@(50)   ; JT[2] -> CODE1:20b0
28fc: 4a2e ffb2              tstb %fp@(-78)
2900: 6600 0006              bnew 0x2908
2904: 6000 051c              braw 0x2e22
2908: 486e ffbc              pea %fp@(-68)
290c: 486d a1ec              pea %a5@(-24084)
2910: 3f3c 00ff              movew #255,%sp@-
2914: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:011a
2918: 558f                   subql #2,%sp
291a: 42a7                   clrl %sp@-
291c: 3f2e ffb8              movew %fp@(-72),%sp@-
2920: 4ead 00d2              jsr %a5@(210)   ; JT[22] -> CODE1:1542
2924: 3d5f fea8              movew %sp@+,%fp@(-344)
2928: 558f                   subql #2,%sp
292a: 4267                   clrw %sp@-
292c: 42a7                   clrl %sp@-
292e: 486e ffb0              pea %fp@(-80)
2932: 486e feaa              pea %fp@(-342)
2936: 4ead 00c2              jsr %a5@(194)   ; JT[20] -> CODE1:149c
293a: 3d5f fea8              movew %sp@+,%fp@(-344)
293e: 0cae 0000 36b0         cmpil #14000,%fp@(-342)  [+feaa]
2946: 6c00 0020              bgew 0x2968
294a: 3f3c 0001              movew #1,%sp@-
294e: a9c8                   TRAP _SysBeep
2950: 4ead 03da              jsr %a5@(986)   ; JT[119] -> CODE7:2806
2954: 558f                   subql #2,%sp
2956: 42a7                   clrl %sp@-
2958: 3f2d a1d6              movew %a5@(-24106),%sp@-
295c: 4ead 00d2              jsr %a5@(210)   ; JT[22] -> CODE1:1542
2960: 3d5f fea8              movew %sp@+,%fp@(-344)
2964: 6000 04bc              braw 0x2e22
2968: 558f                   subql #2,%sp
296a: 486e ffbc              pea %fp@(-68)
296e: 3f2e ffb8              movew %fp@(-72),%sp@-
2972: 4ead 00e2              jsr %a5@(226)   ; JT[24] -> CODE1:160e
2976: 3d5f fea8              movew %sp@+,%fp@(-344)
297a: 302e fea8              movew %fp@(-344),%d0
297e: 4640                   notw %d0
2980: 3f00                   movew %d0,%sp@-
2982: 486e fe88              pea %fp@(-376)
2986: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
298a: 486e fe88              pea %fp@(-376)
298e: 4267                   clrw %sp@-
2990: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
2994: 486e fe88              pea %fp@(-376)
2998: 3f3c ffd5              movew #-43,%sp@-
299c: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
29a0: 486e fe88              pea %fp@(-376)
29a4: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
29a8: 6700 000c              beqw 0x29b6
29ac: 3f3c 0001              movew #1,%sp@-
29b0: a9c8                   TRAP _SysBeep
29b2: 6000 046e              braw 0x2e22
29b6: 558f                   subql #2,%sp
29b8: 486e ffbc              pea %fp@(-68)
29bc: 3f2e ffb8              movew %fp@(-72),%sp@-
29c0: 2f3c 4952 4f4e         movel #1230131022,%sp@-
29c6: 2f3c 474e 5347         movel #1196315463,%sp@-
29cc: 4ead 00da              jsr %a5@(218)   ; JT[23] -> CODE1:15ca
29d0: 3d5f fea8              movew %sp@+,%fp@(-344)
29d4: 302e fea8              movew %fp@(-344),%d0
29d8: 4640                   notw %d0
29da: 3f00                   movew %d0,%sp@-
29dc: 486e fe88              pea %fp@(-376)
29e0: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
29e4: 486e fe88              pea %fp@(-376)
29e8: 4267                   clrw %sp@-
29ea: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
29ee: 486e fe88              pea %fp@(-376)
29f2: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
29f6: 6700 000c              beqw 0x2a04
29fa: 3f3c 0001              movew #1,%sp@-
29fe: a9c8                   TRAP _SysBeep
2a00: 6000 0420              braw 0x2e22
2a04: 558f                   subql #2,%sp
2a06: 486e ffbc              pea %fp@(-68)
2a0a: 3f2e ffb8              movew %fp@(-72),%sp@-
2a0e: 486e ffb0              pea %fp@(-80)
2a12: 4ead 00a2              jsr %a5@(162)   ; JT[16] -> CODE1:1378
2a16: 3d5f fea8              movew %sp@+,%fp@(-344)
2a1a: 302e fea8              movew %fp@(-344),%d0
2a1e: 4640                   notw %d0
2a20: 3f00                   movew %d0,%sp@-
2a22: 486e fe88              pea %fp@(-376)
2a26: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
2a2a: 486e fe88              pea %fp@(-376)
2a2e: 4267                   clrw %sp@-
2a30: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
2a34: 486e fe88              pea %fp@(-376)
2a38: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
2a3c: 6700 000c              beqw 0x2a4a
2a40: 3f3c 0001              movew #1,%sp@-
2a44: a9c8                   TRAP _SysBeep
2a46: 6000 03da              braw 0x2e22
2a4a: 558f                   subql #2,%sp
2a4c: 3f2e ffb0              movew %fp@(-80),%sp@-
2a50: 3f3c 0001              movew #1,%sp@-
2a54: 42a7                   clrl %sp@-
2a56: 4ead 00ea              jsr %a5@(234)   ; JT[25] -> CODE1:17bc
2a5a: 3d5f fea8              movew %sp@+,%fp@(-344)
2a5e: 302e fea8              movew %fp@(-344),%d0
2a62: 4640                   notw %d0
2a64: 3f00                   movew %d0,%sp@-
2a66: 486e fe88              pea %fp@(-376)
2a6a: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
2a6e: 486e fe88              pea %fp@(-376)
2a72: 4267                   clrw %sp@-
2a74: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
2a78: 486e fe88              pea %fp@(-376)
2a7c: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
2a80: 6700 001a              beqw 0x2a9c
2a84: 3f3c 0001              movew #1,%sp@-
2a88: a9c8                   TRAP _SysBeep
2a8a: 558f                   subql #2,%sp
2a8c: 3f2e ffb0              movew %fp@(-80),%sp@-
2a90: 4ead 00aa              jsr %a5@(170)   ; JT[17] -> CODE1:13b2
2a94: 3d5f fea8              movew %sp@+,%fp@(-344)
2a98: 6000 0388              braw 0x2e22
2a9c: 558f                   subql #2,%sp
2a9e: 2f3c 0000 0400         movel #1024,%sp@-
2aa4: 486d fa3e              pea %a5@(-1474)
2aa8: 2f0e                   movel %fp,%sp@-
2aaa: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE7:284c
2aae: 4a1f                   tstb %sp@+
2ab0: 6600 0006              bnew 0x2ab8
2ab4: 6000 036c              braw 0x2e22
2ab8: 558f                   subql #2,%sp
2aba: 2f3c 0000 2400         movel #9216,%sp@-
2ac0: 486d d63e              pea %a5@(-10690)
2ac4: 2f0e                   movel %fp,%sp@-
2ac6: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE7:284c
2aca: 4a1f                   tstb %sp@+
2acc: 6600 0006              bnew 0x2ad4
2ad0: 6000 0350              braw 0x2e22
2ad4: 558f                   subql #2,%sp
2ad6: 2f3c 0000 0c40         movel #3136,%sp@-
2adc: 486d b0f8              pea %a5@(-20232)
2ae0: 2f0e                   movel %fp,%sp@-
2ae2: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE7:284c
2ae6: 4a1f                   tstb %sp@+
2ae8: 6600 0006              bnew 0x2af0
2aec: 6000 0334              braw 0x2e22
2af0: 558f                   subql #2,%sp
2af2: 2f3c 0000 004c         movel #76,%sp@-
2af8: 486d a4fa              pea %a5@(-23302)
2afc: 2f0e                   movel %fp,%sp@-
2afe: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE7:284c
2b02: 4a1f                   tstb %sp@+
2b04: 6600 0006              bnew 0x2b0c
2b08: 6000 0318              braw 0x2e22
2b0c: 558f                   subql #2,%sp
2b0e: 2f3c 0000 00c0         movel #192,%sp@-
2b14: 486d b038              pea %a5@(-20424)
2b18: 2f0e                   movel %fp,%sp@-
2b1a: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE7:284c
2b1e: 4a1f                   tstb %sp@+
2b20: 6600 0006              bnew 0x2b28
2b24: 6000 02fc              braw 0x2e22
2b28: 558f                   subql #2,%sp
2b2a: 2f3c 0000 00f0         movel #240,%sp@-
2b30: 486d fe42              pea %a5@(-446)
2b34: 2f0e                   movel %fp,%sp@-
2b36: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE7:284c
2b3a: 4a1f                   tstb %sp@+
2b3c: 6600 0006              bnew 0x2b44
2b40: 6000 02e0              braw 0x2e22
2b44: 558f                   subql #2,%sp
2b46: 2f3c 0000 0004         movel #4,%sp@-
2b4c: 486d ac02              pea %a5@(-21502)
2b50: 2f0e                   movel %fp,%sp@-
2b52: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE7:284c
2b56: 4a1f                   tstb %sp@+
2b58: 6600 0006              bnew 0x2b60
2b5c: 6000 02c4              braw 0x2e22
2b60: 558f                   subql #2,%sp
2b62: 2f3c 0000 0001         movel #1,%sp@-
2b68: 486d ac01              pea %a5@(-21503)
2b6c: 2f0e                   movel %fp,%sp@-
2b6e: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE7:284c
2b72: 4a1f                   tstb %sp@+
2b74: 6600 0006              bnew 0x2b7c
2b78: 6000 02a8              braw 0x2e22
2b7c: 558f                   subql #2,%sp
2b7e: 2f3c 0000 0001         movel #1,%sp@-
2b84: 486d ac00              pea %a5@(-21504)
2b88: 2f0e                   movel %fp,%sp@-
2b8a: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE7:284c
2b8e: 4a1f                   tstb %sp@+
2b90: 6600 0006              bnew 0x2b98
2b94: 6000 028c              braw 0x2e22
2b98: 558f                   subql #2,%sp
2b9a: 2f3c 0000 0004         movel #4,%sp@-
2ba0: 486d abfc              pea %a5@(-21508)
2ba4: 2f0e                   movel %fp,%sp@-
2ba6: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE7:284c
2baa: 4a1f                   tstb %sp@+
2bac: 6600 0006              bnew 0x2bb4
2bb0: 6000 0270              braw 0x2e22
2bb4: 558f                   subql #2,%sp
2bb6: 2f3c 0000 0001         movel #1,%sp@-
2bbc: 486d a30d              pea %a5@(-23795)
2bc0: 2f0e                   movel %fp,%sp@-
2bc2: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE7:284c
2bc6: 4a1f                   tstb %sp@+
2bc8: 6600 0006              bnew 0x2bd0
2bcc: 6000 0254              braw 0x2e22
2bd0: 558f                   subql #2,%sp
2bd2: 2f3c 0000 0002         movel #2,%sp@-
2bd8: 486d a30a              pea %a5@(-23798)
2bdc: 2f0e                   movel %fp,%sp@-
2bde: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE7:284c
2be2: 4a1f                   tstb %sp@+
2be4: 6600 0006              bnew 0x2bec
2be8: 6000 0238              braw 0x2e22
2bec: 558f                   subql #2,%sp
2bee: 2f3c 0000 0002         movel #2,%sp@-
2bf4: 486d a308              pea %a5@(-23800)
2bf8: 2f0e                   movel %fp,%sp@-
2bfa: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE7:284c
2bfe: 4a1f                   tstb %sp@+
2c00: 6600 0006              bnew 0x2c08
2c04: 6000 021c              braw 0x2e22
2c08: 558f                   subql #2,%sp
2c0a: 2f3c 0000 0002         movel #2,%sp@-
2c10: 486d a306              pea %a5@(-23802)
2c14: 2f0e                   movel %fp,%sp@-
2c16: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE7:284c
2c1a: 4a1f                   tstb %sp@+
2c1c: 6600 0006              bnew 0x2c24
2c20: 6000 0200              braw 0x2e22
2c24: 558f                   subql #2,%sp
2c26: 2f3c 0000 0001         movel #1,%sp@-
2c2c: 486d a305              pea %a5@(-23803)
2c30: 2f0e                   movel %fp,%sp@-
2c32: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE7:284c
2c36: 4a1f                   tstb %sp@+
2c38: 6600 0006              bnew 0x2c40
2c3c: 6000 01e4              braw 0x2e22
2c40: 558f                   subql #2,%sp
2c42: 2f3c 0000 0001         movel #1,%sp@-
2c48: 486d a304              pea %a5@(-23804)
2c4c: 2f0e                   movel %fp,%sp@-
2c4e: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE7:284c
2c52: 4a1f                   tstb %sp@+
2c54: 6600 0006              bnew 0x2c5c
2c58: 6000 01c8              braw 0x2e22
2c5c: 558f                   subql #2,%sp
2c5e: 2f3c 0000 0001         movel #1,%sp@-
2c64: 486d a303              pea %a5@(-23805)
2c68: 2f0e                   movel %fp,%sp@-
2c6a: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE7:284c
2c6e: 4a1f                   tstb %sp@+
2c70: 6600 0006              bnew 0x2c78
2c74: 6000 01ac              braw 0x2e22
2c78: 558f                   subql #2,%sp
2c7a: 2f3c 0000 0001         movel #1,%sp@-
2c80: 486d a302              pea %a5@(-23806)
2c84: 2f0e                   movel %fp,%sp@-
2c86: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE7:284c
2c8a: 4a1f                   tstb %sp@+
2c8c: 6600 0006              bnew 0x2c94
2c90: 6000 0190              braw 0x2e22
2c94: 558f                   subql #2,%sp
2c96: 2f3c 0000 0001         movel #1,%sp@-
2c9c: 486d a1e6              pea %a5@(-24090)
2ca0: 2f0e                   movel %fp,%sp@-
2ca2: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE7:284c
2ca6: 4a1f                   tstb %sp@+
2ca8: 6600 0006              bnew 0x2cb0
2cac: 6000 0174              braw 0x2e22
2cb0: 558f                   subql #2,%sp
2cb2: 2f3c 0000 0001         movel #1,%sp@-
2cb8: 486d a1e5              pea %a5@(-24091)
2cbc: 2f0e                   movel %fp,%sp@-
2cbe: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE7:284c
2cc2: 4a1f                   tstb %sp@+
2cc4: 6600 0006              bnew 0x2ccc
2cc8: 6000 0158              braw 0x2e22
2ccc: 558f                   subql #2,%sp
2cce: 2f3c 0000 0002         movel #2,%sp@-
2cd4: 486d a2fe              pea %a5@(-23810)
2cd8: 2f0e                   movel %fp,%sp@-
2cda: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE7:284c
2cde: 4a1f                   tstb %sp@+
2ce0: 6600 0006              bnew 0x2ce8
2ce4: 6000 013c              braw 0x2e22
2ce8: 558f                   subql #2,%sp
2cea: 2f3c 0000 0002         movel #2,%sp@-
2cf0: 486d a2fc              pea %a5@(-23812)
2cf4: 2f0e                   movel %fp,%sp@-
2cf6: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE7:284c
2cfa: 4a1f                   tstb %sp@+
2cfc: 6600 0006              bnew 0x2d04
2d00: 6000 0120              braw 0x2e22
2d04: 558f                   subql #2,%sp
2d06: 2f3c 0000 0002         movel #2,%sp@-
2d0c: 486d a2fa              pea %a5@(-23814)
2d10: 2f0e                   movel %fp,%sp@-
2d12: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE7:284c
2d16: 4a1f                   tstb %sp@+
2d18: 6600 0006              bnew 0x2d20
2d1c: 6000 0104              braw 0x2e22
2d20: 558f                   subql #2,%sp
2d22: 2f3c 0000 0002         movel #2,%sp@-
2d28: 486d a2f8              pea %a5@(-23816)
2d2c: 2f0e                   movel %fp,%sp@-
2d2e: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE7:284c
2d32: 4a1f                   tstb %sp@+
2d34: 6600 0006              bnew 0x2d3c
2d38: 6000 00e8              braw 0x2e22
2d3c: 558f                   subql #2,%sp
2d3e: 2f3c 0000 0002         movel #2,%sp@-
2d44: 486d a2f6              pea %a5@(-23818)
2d48: 2f0e                   movel %fp,%sp@-
2d4a: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE7:284c
2d4e: 4a1f                   tstb %sp@+
2d50: 6600 0006              bnew 0x2d58
2d54: 6000 00cc              braw 0x2e22
2d58: 558f                   subql #2,%sp
2d5a: 2f3c 0000 0002         movel #2,%sp@-
2d60: 486d a2f4              pea %a5@(-23820)
2d64: 2f0e                   movel %fp,%sp@-
2d66: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE7:284c
2d6a: 4a1f                   tstb %sp@+
2d6c: 6600 0006              bnew 0x2d74
2d70: 6000 00b0              braw 0x2e22
2d74: 558f                   subql #2,%sp
2d76: 2f3c 0000 0002         movel #2,%sp@-
2d7c: 486d a2f2              pea %a5@(-23822)
2d80: 2f0e                   movel %fp,%sp@-
2d82: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE7:284c
2d86: 4a1f                   tstb %sp@+
2d88: 6600 0006              bnew 0x2d90
2d8c: 6000 0094              braw 0x2e22
2d90: 558f                   subql #2,%sp
2d92: 2f3c 0000 0001         movel #1,%sp@-
2d98: 486d a2f1              pea %a5@(-23823)
2d9c: 2f0e                   movel %fp,%sp@-
2d9e: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE7:284c
2da2: 4a1f                   tstb %sp@+
2da4: 6600 0006              bnew 0x2dac
2da8: 6000 0078              braw 0x2e22
2dac: 558f                   subql #2,%sp
2dae: 2f3c 0000 0001         movel #1,%sp@-
2db4: 486d a2f0              pea %a5@(-23824)
2db8: 2f0e                   movel %fp,%sp@-
2dba: 4ead 03ea              jsr %a5@(1002)   ; JT[121] -> CODE7:284c
2dbe: 4a1f                   tstb %sp@+
2dc0: 6600 0006              bnew 0x2dc8
2dc4: 6000 005c              braw 0x2e22
2dc8: 558f                   subql #2,%sp
2dca: 3f2e ffb0              movew %fp@(-80),%sp@-
2dce: 4ead 00aa              jsr %a5@(170)   ; JT[17] -> CODE1:13b2
2dd2: 3d5f fea8              movew %sp@+,%fp@(-344)
2dd6: 558f                   subql #2,%sp
2dd8: 42a7                   clrl %sp@-
2dda: 3f2d a1d6              movew %a5@(-24106),%sp@-
2dde: 4ead 00d2              jsr %a5@(210)   ; JT[22] -> CODE1:1542
2de2: 3d5f fea8              movew %sp@+,%fp@(-344)
2de6: 302e fea8              movew %fp@(-344),%d0
2dea: 4640                   notw %d0
2dec: 3f00                   movew %d0,%sp@-
2dee: 486e fe88              pea %fp@(-376)
2df2: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
2df6: 486e fe88              pea %fp@(-376)
2dfa: 4267                   clrw %sp@-
2dfc: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
2e00: 486e fe88              pea %fp@(-376)
2e04: 3f3c ffd5              movew #-43,%sp@-
2e08: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
2e0c: 486e fe88              pea %fp@(-376)
2e10: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
2e14: 6700 000c              beqw 0x2e22
2e18: 3f3c 0001              movew #1,%sp@-
2e1c: a9c8                   TRAP _SysBeep
2e1e: 6000 0002              braw 0x2e22
2e22: 4e5e                   unlk %fp
2e24: 4e75                   rts
2e26: 0d53                   bchg %d6,%a3@
2e28: 6176                   bsrs 0x2ea0
2e2a: 6520                   bcss 0x2e4c
2e2c: 4761                   .short 0x4761
2e2e: 6d65                   blts 0x2e95
2e30: 2041                   moveal %d1,%a0
2e32: 733a                   .short 0x733a
2e34: 0000 0000              orib #0,%d0

; ===== entry JT[122] A5+1010 =====
2e38: 4e56 fef8              linkw %fp,#-264
2e3c: 4aae 0008              tstl %fp@(8)
2e40: 6700 0122              beqw 0x2f64
2e44: 202e 0008              movel %fp@(8),%d0
2e48: 4840                   swap %d0
2e4a: 3d40 fffe              movew %d0,%fp@(-2)
2e4e: 202e 0008              movel %fp@(8),%d0
2e52: 3d40 fffc              movew %d0,%fp@(-4)
2e56: 302e fffe              movew %fp@(-2),%d0
2e5a: 0c40 0001              cmpiw #1,%d0
2e5e: 6600 0048              bnew 0x2ea8
2e62: 302e fffc              movew %fp@(-4),%d0
2e66: 0c40 0001              cmpiw #1,%d0
2e6a: 6600 000a              bnew 0x2e76
2e6e: 4ead 034a              jsr %a5@(842)   ; JT[101] -> CODE7:0146
2e72: 6000 0030              braw 0x2ea4
2e76: 0c40 0002              cmpiw #2,%d0
2e7a: 6600 000a              bnew 0x2e86
2e7e: 4ead 0312              jsr %a5@(786)   ; JT[94] -> CODE7:030c
2e82: 6000 0020              braw 0x2ea4
2e86: 598f                   subql #4,%sp
2e88: 3f3c 0001              movew #1,%sp@-
2e8c: a949                   TRAP _GetMHandle
2e8e: 3f2e fffc              movew %fp@(-4),%sp@-
2e92: 486e fef8              pea %fp@(-264)
2e96: a946                   TRAP _GetItem
2e98: 558f                   subql #2,%sp
2e9a: 486e fef8              pea %fp@(-264)
2e9e: a9b6                   TRAP _OpenDeskAcc
2ea0: 3d5f fffa              movew %sp@+,%fp@(-6)
2ea4: 6000 00ba              braw 0x2f60
2ea8: 0c40 0002              cmpiw #2,%d0
2eac: 6600 006a              bnew 0x2f18
2eb0: 302e fffc              movew %fp@(-4),%d0
2eb4: 0c40 0001              cmpiw #1,%d0
2eb8: 6600 000c              bnew 0x2ec6
2ebc: 1b7c 0005 abfb         moveb #5,%a5@(-21509)
2ec2: 6000 0050              braw 0x2f14
2ec6: 0c40 0002              cmpiw #2,%d0
2eca: 6600 000a              bnew 0x2ed6
2ece: 4ead 03ba              jsr %a5@(954)   ; JT[115] -> CODE7:1ffc
2ed2: 6000 0040              braw 0x2f14
2ed6: 0c40 0004              cmpiw #4,%d0
2eda: 6600 000a              bnew 0x2ee6
2ede: 4ead 03c2              jsr %a5@(962)   ; JT[116] -> CODE7:2104
2ee2: 6000 0030              braw 0x2f14
2ee6: 0c40 0005              cmpiw #5,%d0
2eea: 6600 000a              bnew 0x2ef6
2eee: 4ead 03ca              jsr %a5@(970)   ; JT[117] -> CODE7:22b6
2ef2: 6000 0020              braw 0x2f14
2ef6: 0c40 0006              cmpiw #6,%d0
2efa: 6600 000a              bnew 0x2f06
2efe: 4ead 03e2              jsr %a5@(994)   ; JT[120] -> CODE7:28d6
2f02: 6000 0010              braw 0x2f14
2f06: 0c40 0008              cmpiw #8,%d0
2f0a: 6600 0008              bnew 0x2f14
2f0e: 1b7c 0007 abfb         moveb #7,%a5@(-21509)
2f14: 6000 004a              braw 0x2f60
2f18: 0c40 0003              cmpiw #3,%d0
2f1c: 6600 0042              bnew 0x2f60
2f20: 302e fffc              movew %fp@(-4),%d0
2f24: 0c40 0001              cmpiw #1,%d0
2f28: 6600 000a              bnew 0x2f34
2f2c: 4ead 0372              jsr %a5@(882)   ; JT[106] -> CODE7:0c0a
2f30: 6000 002e              braw 0x2f60
2f34: 0c40 0002              cmpiw #2,%d0
2f38: 6600 000a              bnew 0x2f44
2f3c: 4ead 0362              jsr %a5@(866)   ; JT[104] -> CODE7:079e
2f40: 6000 001e              braw 0x2f60
2f44: 0c40 0003              cmpiw #3,%d0
2f48: 6600 000a              bnew 0x2f54
2f4c: 4ead 035a              jsr %a5@(858)   ; JT[103] -> CODE7:04d0
2f50: 6000 000e              braw 0x2f60
2f54: 0c40 0004              cmpiw #4,%d0
2f58: 6600 0006              bnew 0x2f60
2f5c: 4ead 0352              jsr %a5@(850)   ; JT[102] -> CODE7:0498
2f60: 4267                   clrw %sp@-
2f62: a938                   TRAP _HiliteMenu
2f64: 3f3c ffff              movew #-1,%sp@-
2f68: 4267                   clrw %sp@-
2f6a: 201f                   movel %sp@+,%d0
2f6c: a032                   TRAP _FlushEvents
2f6e: 4e5e                   unlk %fp
2f70: 2e9f                   movel %sp@+,%sp@
2f72: 4e75                   rts
2f74: 0000 0000              orib #0,%d0

; ===== entry JT[123] A5+1018 =====
2f78: 4e56 ffee              linkw %fp,#-18
2f7c: 206e 0008              moveal %fp@(8),%a0
2f80: 43ee fff0              lea %fp@(-16),%a1
2f84: 22d8                   movel %a0@+,%a1@+
2f86: 22d8                   movel %a0@+,%a1@+
2f88: 22d8                   movel %a0@+,%a1@+
2f8a: 22d8                   movel %a0@+,%a1@+
2f8c: 302e fffe              movew %fp@(-2),%d0
2f90: 0240 0100              andiw #256,%d0
2f94: 4a40                   tstw %d0
2f96: 6700 001c              beqw 0x2fb4
2f9a: 202e fff2              movel %fp@(-14),%d0
2f9e: 0280 0000 00ff         andil #255,%d0
2fa4: 3d40 ffee              movew %d0,%fp@(-18)
2fa8: 598f                   subql #4,%sp
2faa: 3f2e ffee              movew %fp@(-18),%sp@-
2fae: a93e                   TRAP _MenuKey
2fb0: 4ead 03f2              jsr %a5@(1010)   ; JT[122] -> CODE7:2e38
2fb4: 4e5e                   unlk %fp
2fb6: 2e9f                   movel %sp@+,%sp@
2fb8: 4e75                   rts
2fba: 0000 0000              orib #0,%d0

; ===== entry JT[124] A5+1026 =====
2fbe: 4e56 ffe4              linkw %fp,#-28
2fc2: 206e 0008              moveal %fp@(8),%a0
2fc6: 43ee fff0              lea %fp@(-16),%a1
2fca: 22d8                   movel %a0@+,%a1@+
2fcc: 22d8                   movel %a0@+,%a1@+
2fce: 22d8                   movel %a0@+,%a1@+
2fd0: 22d8                   movel %a0@+,%a1@+
2fd2: 2d6e fffa ffe6         movel %fp@(-6),%fp@(-26)
2fd8: 558f                   subql #2,%sp
2fda: 2f2e ffe6              movel %fp@(-26),%sp@-
2fde: 486e ffea              pea %fp@(-22)
2fe2: a92c                   TRAP _FindWindow
2fe4: 3d5f ffe4              movew %sp@+,%fp@(-28)
2fe8: 302e ffe4              movew %fp@(-28),%d0
2fec: 0c40 0001              cmpiw #1,%d0
2ff0: 6600 0012              bnew 0x3004
2ff4: 598f                   subql #4,%sp
2ff6: 2f2e ffe6              movel %fp@(-26),%sp@-
2ffa: a93d                   TRAP _MenuSelect
2ffc: 4ead 03f2              jsr %a5@(1010)   ; JT[122] -> CODE7:2e38
3000: 6000 0032              braw 0x3034
3004: 0c40 0002              cmpiw #2,%d0
3008: 6600 0010              bnew 0x301a
300c: 486e fff0              pea %fp@(-16)
3010: 2f2e ffea              movel %fp@(-22),%sp@-
3014: a9b3                   TRAP _SystemClick
3016: 6000 001c              braw 0x3034
301a: 0c40 0004              cmpiw #4,%d0
301e: 6600 0014              bnew 0x3034
3022: 2f2e ffea              movel %fp@(-22),%sp@-
3026: 2f2e ffe6              movel %fp@(-26),%sp@-
302a: 206d fffc              moveal %a5@(-4),%a0
302e: 4868 0010              pea %a0@(16)
3032: a925                   TRAP _DragWindow
3034: 4e5e                   unlk %fp
3036: 2e9f                   movel %sp@+,%sp@
3038: 4e75                   rts
303a: 0000 0000              orib #0,%d0

; ===== entry JT[125] A5+1034 =====
303e: 4e56 ffe8              linkw %fp,#-24
3042: 206e 0008              moveal %fp@(8),%a0
3046: 43ee fff0              lea %fp@(-16),%a1
304a: 22d8                   movel %a0@+,%a1@+
304c: 22d8                   movel %a0@+,%a1@+
304e: 22d8                   movel %a0@+,%a1@+
3050: 22d8                   movel %a0@+,%a1@+
3052: 2d6e fff2 ffe8         movel %fp@(-14),%fp@(-24)
3058: 202e ffe8              movel %fp@(-24),%d0
305c: b0ad a1d2              cmpl %a5@(-24110),%d0
3060: 6600 004a              bnew 0x30ac
3064: 486e ffec              pea %fp@(-20)
3068: a874                   TRAP _GetPort
306a: 2f2e ffe8              movel %fp@(-24),%sp@-
306e: a873                   TRAP _SetPort
3070: 2f2e ffe8              movel %fp@(-24),%sp@-
3074: a922                   TRAP _BeginUpDate
3076: 486d a1bc              pea %a5@(-24132)
307a: 206d a1d2              moveal %a5@(-24110),%a0
307e: 4868 0002              pea %a0@(2)
3082: 486d a1c2              pea %a5@(-24126)
3086: 206d a1d2              moveal %a5@(-24110),%a0
308a: 4868 0010              pea %a0@(16)
308e: 4267                   clrw %sp@-
3090: 206d a1d2              moveal %a5@(-24110),%a0
3094: 2f28 0018              movel %a0@(24),%sp@-
3098: a8ec                   TRAP _CopyBits
309a: 2f2e ffe8              movel %fp@(-24),%sp@-
309e: a923                   TRAP _EndUpDate
30a0: 2f2e ffec              movel %fp@(-20),%sp@-
30a4: a873                   TRAP _SetPort
30a6: 486d ff90              pea %a5@(-112)
30aa: a851                   TRAP _SetCursor
30ac: 4e5e                   unlk %fp
30ae: 2e9f                   movel %sp@+,%sp@
30b0: 4e75                   rts
30b2: 0000 0000              orib #0,%d0

; ===== entry JT[126] A5+1042 =====
30b6: 4e56 ffea              linkw %fp,#-22
30ba: 206e 0008              moveal %fp@(8),%a0
30be: 43ee fff0              lea %fp@(-16),%a1
30c2: 22d8                   movel %a0@+,%a1@+
30c4: 22d8                   movel %a0@+,%a1@+
30c6: 22d8                   movel %a0@+,%a1@+
30c8: 22d8                   movel %a0@+,%a1@+
30ca: 2d6e fff2 ffea         movel %fp@(-14),%fp@(-22)
30d0: 302e fffe              movew %fp@(-2),%d0
30d4: e208                   lsrb #1,%d0
30d6: 55c0                   scs %d0
30d8: 4400                   negb %d0
30da: 1d40 ffef              moveb %d0,%fp@(-17)
30de: 4a2e ffef              tstb %fp@(-17)
30e2: 6700 000c              beqw 0x30f0
30e6: 2f2e ffea              movel %fp@(-22),%sp@-
30ea: a873                   TRAP _SetPort
30ec: 6000 0008              braw 0x30f6
30f0: 2f2d a1d2              movel %a5@(-24110),%sp@-
30f4: a873                   TRAP _SetPort
30f6: 4e5e                   unlk %fp
30f8: 2e9f                   movel %sp@+,%sp@
30fa: 4e75                   rts
30fc: 0000 0000              orib #0,%d0

; ===== entry JT[93] A5+778 =====
3100: 4e56 ff6e              linkw %fp,#-146
3104: 0c2d 0001 abfb         cmpib #1,%a5@(-21509)
310a: 57c0                   seq %d0
310c: 4400                   negb %d0
310e: 0c2d 0002 abfb         cmpib #2,%a5@(-21509)
3114: 57c1                   seq %d1
3116: 4401                   negb %d1
3118: 8001                   orb %d1,%d0
311a: 6700 006a              beqw 0x3186
311e: a9b4                   TRAP _SystemTask
3120: 558f                   subql #2,%sp
3122: 3f3c ffff              movew #-1,%sp@-
3126: 486e fff0              pea %fp@(-16)
312a: a970                   TRAP _GetNextEvent
312c: 4a1f                   tstb %sp@+
312e: 6700 0052              beqw 0x3182
3132: 302e fff0              movew %fp@(-16),%d0
3136: 0c40 0001              cmpiw #1,%d0
313a: 6600 000e              bnew 0x314a
313e: 486e fff0              pea %fp@(-16)
3142: 4ead 0402              jsr %a5@(1026)   ; JT[124] -> CODE7:2fbe
3146: 6000 003a              braw 0x3182
314a: 0c40 0003              cmpiw #3,%d0
314e: 6600 000e              bnew 0x315e
3152: 486e fff0              pea %fp@(-16)
3156: 4ead 03fa              jsr %a5@(1018)   ; JT[123] -> CODE7:2f78
315a: 6000 0026              braw 0x3182
315e: 0c40 0008              cmpiw #8,%d0
3162: 6600 000e              bnew 0x3172
3166: 486e fff0              pea %fp@(-16)
316a: 4ead 0412              jsr %a5@(1042)   ; JT[126] -> CODE7:30b6
316e: 6000 0012              braw 0x3182
3172: 0c40 0006              cmpiw #6,%d0
3176: 6600 000a              bnew 0x3182
317a: 486e fff0              pea %fp@(-16)
317e: 4ead 040a              jsr %a5@(1034)   ; JT[125] -> CODE7:303e
3182: 6000 ff80              braw 0x3104
3186: 4ead 032a              jsr %a5@(810)   ; JT[97] -> CODE7:001e
318a: 2f2d a1d2              movel %a5@(-24110),%sp@-
318e: a91f                   TRAP _SelectWindow
3190: 2f2d a1d2              movel %a5@(-24110),%sp@-
3194: a873                   TRAP _SetPort
3196: 206d a1d2              moveal %a5@(-24110),%a0
319a: 2f28 0018              movel %a0@(24),%sp@-
319e: 206d a1d2              moveal %a5@(-24110),%a0
31a2: 4868 0010              pea %a0@(16)
31a6: a8df                   TRAP _RectRgn
31a8: 206d a1d2              moveal %a5@(-24110),%a0
31ac: 4868 0010              pea %a0@(16)
31b0: 486d ffec              pea %a5@(-20)
31b4: a8a5                   TRAP _FillRect
31b6: 4e5e                   unlk %fp
31b8: 4e75                   rts