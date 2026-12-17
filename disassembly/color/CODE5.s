; CODE 5  size 5948  MacsBug names: 
0004: 0000 0000              orib #0,%d0

; ===== entry JT[82] A5+690 =====
0008: 4e56 0000              linkw %fp,#0
000c: 4e5e                   unlk %fp
000e: 4e75                   rts
0010: 0000 0000              orib #0,%d0

; ===== entry JT[83] A5+698 =====
0014: 4e56 0000              linkw %fp,#0
0018: 206d 9fc8              moveal %a5@(-24632),%a0
001c: 4868 0002              pea %a0@(2)
0020: 486d a112              pea %a5@(-24302)
0024: 206d 9fc8              moveal %a5@(-24632),%a0
0028: 4868 0010              pea %a0@(16)
002c: 486d a120              pea %a5@(-24288)
0030: 4267                   clrw %sp@-
0032: 42a7                   clrl %sp@-
0034: a8ec                   TRAP _CopyBits
0036: 4e5e                   unlk %fp
0038: 4e75                   rts
003a: 0000 0000              orib #0,%d0

; ===== entry JT[63] A5+538 =====
003e: 4e56 0000              linkw %fp,#0
0042: 486d a112              pea %a5@(-24302)
0046: 206d 9fc8              moveal %a5@(-24632),%a0
004a: 4868 0002              pea %a0@(2)
004e: 486d a120              pea %a5@(-24288)
0052: 206d 9fc8              moveal %a5@(-24632),%a0
0056: 4868 0010              pea %a0@(16)
005a: 4267                   clrw %sp@-
005c: 42a7                   clrl %sp@-
005e: a8ec                   TRAP _CopyBits
0060: 4e5e                   unlk %fp
0062: 4e75                   rts
0064: 0000 0000              orib #0,%d0

; ===== entry JT[64] A5+546 =====
0068: 4e56 fff0              linkw %fp,#-16
006c: 558f                   subql #2,%sp
006e: 487a 01d0              pea %pc@(0x240)
0072: a997                   TRAP _OpenResFile
0074: 3d5f fffa              movew %sp@+,%fp@(-6)
0078: 302e 0008              movew %fp@(8),%d0
007c: 0c40 0000              cmpiw #0,%d0
0080: 6600 0018              bnew 0x9a
0084: 598f                   subql #4,%sp
0086: 2f3c 6d61 7073         movel #1835102323,%sp@-
008c: 487a 01c2              pea %pc@(0x250)
0090: a9a1                   TRAP _GetNamedResource
0092: 2d5f fffc              movel %sp@+,%fp@(-4)
0096: 6000 00d0              braw 0x168
009a: 0c40 0001              cmpiw #1,%d0
009e: 6600 0018              bnew 0xb8
00a2: 598f                   subql #4,%sp
00a4: 2f3c 6d61 7073         movel #1835102323,%sp@-
00aa: 487a 01ac              pea %pc@(0x258)
00ae: a9a1                   TRAP _GetNamedResource
00b0: 2d5f fffc              movel %sp@+,%fp@(-4)
00b4: 6000 00b2              braw 0x168
00b8: 0c40 0002              cmpiw #2,%d0
00bc: 6600 0018              bnew 0xd6
00c0: 598f                   subql #4,%sp
00c2: 2f3c 6d61 7073         movel #1835102323,%sp@-
00c8: 487a 0196              pea %pc@(0x260)
00cc: a9a1                   TRAP _GetNamedResource
00ce: 2d5f fffc              movel %sp@+,%fp@(-4)
00d2: 6000 0094              braw 0x168
00d6: 0c40 0003              cmpiw #3,%d0
00da: 6600 0018              bnew 0xf4
00de: 598f                   subql #4,%sp
00e0: 2f3c 6d61 7073         movel #1835102323,%sp@-
00e6: 487a 0180              pea %pc@(0x268)
00ea: a9a1                   TRAP _GetNamedResource
00ec: 2d5f fffc              movel %sp@+,%fp@(-4)
00f0: 6000 0076              braw 0x168
00f4: 0c40 0004              cmpiw #4,%d0
00f8: 6600 0018              bnew 0x112
00fc: 598f                   subql #4,%sp
00fe: 2f3c 6d61 7073         movel #1835102323,%sp@-
0104: 487a 016a              pea %pc@(0x270)
0108: a9a1                   TRAP _GetNamedResource
010a: 2d5f fffc              movel %sp@+,%fp@(-4)
010e: 6000 0058              braw 0x168
0112: 0c40 0005              cmpiw #5,%d0
0116: 6600 0018              bnew 0x130
011a: 598f                   subql #4,%sp
011c: 2f3c 6d61 7073         movel #1835102323,%sp@-
0122: 487a 0154              pea %pc@(0x278)
0126: a9a1                   TRAP _GetNamedResource
0128: 2d5f fffc              movel %sp@+,%fp@(-4)
012c: 6000 003a              braw 0x168
0130: 0c40 0006              cmpiw #6,%d0
0134: 6600 0018              bnew 0x14e
0138: 598f                   subql #4,%sp
013a: 2f3c 6d61 7073         movel #1835102323,%sp@-
0140: 487a 013e              pea %pc@(0x280)
0144: a9a1                   TRAP _GetNamedResource
0146: 2d5f fffc              movel %sp@+,%fp@(-4)
014a: 6000 001c              braw 0x168
014e: 0c40 0007              cmpiw #7,%d0
0152: 6600 0014              bnew 0x168
0156: 598f                   subql #4,%sp
0158: 2f3c 6d61 7073         movel #1835102323,%sp@-
015e: 487a 0128              pea %pc@(0x288)
0162: a9a1                   TRAP _GetNamedResource
0164: 2d5f fffc              movel %sp@+,%fp@(-4)
0168: 2f2e fffc              movel %fp@(-4),%sp@-
016c: 4ead 006a              jsr %a5@(106)   ; JT[9] -> CODE1:0b3c
0170: 206e fffc              moveal %fp@(-4),%a0
0174: 2f10                   movel %a0@,%sp@-
0176: 2f2d a9fa              movel %a5@(-22022),%sp@-
017a: 2f3c 0000 18c0         movel #6336,%sp@-
0180: 4ead 0072              jsr %a5@(114)   ; JT[10] -> CODE1:0b7a
0184: 2f2e fffc              movel %fp@(-4),%sp@-
0188: a9a3                   TRAP _ReleaseResource
018a: 3f2e fffa              movew %fp@(-6),%sp@-
018e: a99a                   TRAP _CloseResFile
0190: 2d6d a9fa fff6         movel %a5@(-22022),%fp@(-10)
0196: 7008                   moveq #8,%d0
0198: 906e 0008              subw %fp@(8),%d0
019c: 3d40 fff0              movew %d0,%fp@(-16)
01a0: 302e fff0              movew %fp@(-16),%d0
01a4: e948                   lslw #4,%d0
01a6: d06e fff0              addw %fp@(-16),%d0
01aa: 3d40 fff0              movew %d0,%fp@(-16)
01ae: 2f07                   movel %d7,%sp@-
01b0: 7000                   moveq #0,%d0
01b2: 3e3c 18bf              movew #6335,%d7
01b6: 9e40                   subw %d0,%d7
01b8: 6d00 007c              bltw 0x236
01bc: 3d40 fff4              movew %d0,%fp@(-12)
01c0: 302e fff4              movew %fp@(-12),%d0
01c4: 7200                   moveq #0,%d1
01c6: 206e fff6              moveal %fp@(-10),%a0
01ca: 1230 0000              moveb %a0@(0,%d0:w),%d1
01ce: 3d41 fff2              movew %d1,%fp@(-14)
01d2: 302e fff2              movew %fp@(-14),%d0
01d6: 0240 000f              andiw #15,%d0
01da: 0c40 0004              cmpiw #4,%d0
01de: 6600 0018              bnew 0x1f8
01e2: 302e fff0              movew %fp@(-16),%d0
01e6: 0240 000f              andiw #15,%d0
01ea: 322e fff2              movew %fp@(-14),%d1
01ee: 0241 00f0              andiw #240,%d1
01f2: d041                   addw %d1,%d0
01f4: 3d40 fff2              movew %d0,%fp@(-14)
01f8: 302e fff2              movew %fp@(-14),%d0
01fc: 0240 00f0              andiw #240,%d0
0200: 0c40 0040              cmpiw #64,%d0
0204: 6600 0018              bnew 0x21e
0208: 302e fff0              movew %fp@(-16),%d0
020c: 0240 00f0              andiw #240,%d0
0210: 322e fff2              movew %fp@(-14),%d1
0214: 0241 000f              andiw #15,%d1
0218: d041                   addw %d1,%d0
021a: 3d40 fff2              movew %d0,%fp@(-14)
021e: 302e fff4              movew %fp@(-12),%d0
0222: 322e fff2              movew %fp@(-14),%d1
0226: 226e fff6              moveal %fp@(-10),%a1
022a: 1381 0000              moveb %d1,%a1@(0,%d0:w)
022e: 526e fff4              addqw #1,%fp@(-12)
0232: 51cf ff8c              dbf %d7,0x1c0
0236: 2e1f                   movel %sp@+,%d7
0238: 4e5e                   unlk %fp
023a: 205f                   moveal %sp@+,%a0
023c: 548f                   addql #2,%sp
023e: 4ed0                   jmp %a0@
0240: 0f4d 3247              movepl %a5@(12871),%d7
0244: 6175                   bsrs 0x2bb
0246: 6e74                   bgts 0x2bc
0248: 6c65                   bges 0x2af
024a: 742e                   moveq #46,%d2
024c: 6d61                   blts 0x2af
024e: 7073                   moveq #115,%d0
0250: 0646 6c6f              addiw #27759,%d6
0254: 6f72                   bles 0x2c8
0256: 3000                   movew %d0,%d0
0258: 0646 6c6f              addiw #27759,%d6
025c: 6f72                   bles 0x2d0
025e: 3100                   movew %d0,%a0@-
0260: 0646 6c6f              addiw #27759,%d6
0264: 6f72                   bles 0x2d8
0266: 3200                   movew %d0,%d1
0268: 0646 6c6f              addiw #27759,%d6
026c: 6f72                   bles 0x2e0
026e: 3300                   movew %d0,%a1@-
0270: 0646 6c6f              addiw #27759,%d6
0274: 6f72                   bles 0x2e8
0276: 3400                   movew %d0,%d2
0278: 0646 6c6f              addiw #27759,%d6
027c: 6f72                   bles 0x2f0
027e: 3500                   movew %d0,%a2@-
0280: 0646 6c6f              addiw #27759,%d6
0284: 6f72                   bles 0x2f8
0286: 3600                   movew %d0,%d3
0288: 0646 6c6f              addiw #27759,%d6
028c: 6f72                   bles 0x300
028e: 3700                   movew %d0,%a3@-
0290: 0000 0000              orib #0,%d0

; ===== entry JT[65] A5+554 =====
0294: 4e56 fff0              linkw %fp,#-16
0298: 558f                   subql #2,%sp
029a: 487a 0194              pea %pc@(0x430)
029e: a997                   TRAP _OpenResFile
02a0: 3d5f fffa              movew %sp@+,%fp@(-6)
02a4: 302e 0008              movew %fp@(8),%d0
02a8: 0c40 0000              cmpiw #0,%d0
02ac: 6600 0018              bnew 0x2c6
02b0: 598f                   subql #4,%sp
02b2: 2f3c 6d61 7073         movel #1835102323,%sp@-
02b8: 487a 0186              pea %pc@(0x440)
02bc: a9a1                   TRAP _GetNamedResource
02be: 2d5f fffc              movel %sp@+,%fp@(-4)
02c2: 6000 0094              braw 0x358
02c6: 0c40 0001              cmpiw #1,%d0
02ca: 6600 0018              bnew 0x2e4
02ce: 598f                   subql #4,%sp
02d0: 2f3c 6d61 7073         movel #1835102323,%sp@-
02d6: 487a 016e              pea %pc@(0x446)
02da: a9a1                   TRAP _GetNamedResource
02dc: 2d5f fffc              movel %sp@+,%fp@(-4)
02e0: 6000 0076              braw 0x358
02e4: 0c40 0002              cmpiw #2,%d0
02e8: 6600 0018              bnew 0x302
02ec: 598f                   subql #4,%sp
02ee: 2f3c 6d61 7073         movel #1835102323,%sp@-
02f4: 487a 0156              pea %pc@(0x44c)
02f8: a9a1                   TRAP _GetNamedResource
02fa: 2d5f fffc              movel %sp@+,%fp@(-4)
02fe: 6000 0058              braw 0x358
0302: 0c40 0003              cmpiw #3,%d0
0306: 6600 0018              bnew 0x320
030a: 598f                   subql #4,%sp
030c: 2f3c 6d61 7073         movel #1835102323,%sp@-
0312: 487a 013e              pea %pc@(0x452)
0316: a9a1                   TRAP _GetNamedResource
0318: 2d5f fffc              movel %sp@+,%fp@(-4)
031c: 6000 003a              braw 0x358
0320: 0c40 0004              cmpiw #4,%d0
0324: 6600 0018              bnew 0x33e
0328: 598f                   subql #4,%sp
032a: 2f3c 6d61 7073         movel #1835102323,%sp@-
0330: 487a 0126              pea %pc@(0x458)
0334: a9a1                   TRAP _GetNamedResource
0336: 2d5f fffc              movel %sp@+,%fp@(-4)
033a: 6000 001c              braw 0x358
033e: 0c40 0005              cmpiw #5,%d0
0342: 6600 0014              bnew 0x358
0346: 598f                   subql #4,%sp
0348: 2f3c 6d61 7073         movel #1835102323,%sp@-
034e: 487a 010e              pea %pc@(0x45e)
0352: a9a1                   TRAP _GetNamedResource
0354: 2d5f fffc              movel %sp@+,%fp@(-4)
0358: 2f2e fffc              movel %fp@(-4),%sp@-
035c: 4ead 006a              jsr %a5@(106)   ; JT[9] -> CODE1:0b3c
0360: 206e fffc              moveal %fp@(-4),%a0
0364: 2f10                   movel %a0@,%sp@-
0366: 2f2d aa52              movel %a5@(-21934),%sp@-
036a: 2f3c 0000 1560         movel #5472,%sp@-
0370: 4ead 0072              jsr %a5@(114)   ; JT[10] -> CODE1:0b7a
0374: 2f2e fffc              movel %fp@(-4),%sp@-
0378: a9a3                   TRAP _ReleaseResource
037a: 3f2e fffa              movew %fp@(-6),%sp@-
037e: a99a                   TRAP _CloseResFile
0380: 2d6d aa52 fff6         movel %a5@(-21934),%fp@(-10)
0386: 302e 0008              movew %fp@(8),%d0
038a: 0640 0009              addiw #9,%d0
038e: 3d40 fff0              movew %d0,%fp@(-16)
0392: 302e fff0              movew %fp@(-16),%d0
0396: c1fc 0011              mulsw #17,%d0
039a: 3d40 fff0              movew %d0,%fp@(-16)
039e: 2f07                   movel %d7,%sp@-
03a0: 7000                   moveq #0,%d0
03a2: 3e3c 155f              movew #5471,%d7
03a6: 9e40                   subw %d0,%d7
03a8: 6d00 007c              bltw 0x426
03ac: 3d40 fff4              movew %d0,%fp@(-12)
03b0: 302e fff4              movew %fp@(-12),%d0
03b4: 7200                   moveq #0,%d1
03b6: 206e fff6              moveal %fp@(-10),%a0
03ba: 1230 0000              moveb %a0@(0,%d0:w),%d1
03be: 3d41 fff2              movew %d1,%fp@(-14)
03c2: 302e fff2              movew %fp@(-14),%d0
03c6: 0240 000f              andiw #15,%d0
03ca: 0c40 000a              cmpiw #10,%d0
03ce: 6600 0018              bnew 0x3e8
03d2: 302e fff0              movew %fp@(-16),%d0
03d6: 0240 000f              andiw #15,%d0
03da: 322e fff2              movew %fp@(-14),%d1
03de: 0241 00f0              andiw #240,%d1
03e2: 8041                   orw %d1,%d0
03e4: 3d40 fff2              movew %d0,%fp@(-14)
03e8: 302e fff2              movew %fp@(-14),%d0
03ec: 0240 00f0              andiw #240,%d0
03f0: 0c40 00a0              cmpiw #160,%d0
03f4: 6600 0018              bnew 0x40e
03f8: 302e fff0              movew %fp@(-16),%d0
03fc: 0240 00f0              andiw #240,%d0
0400: 322e fff2              movew %fp@(-14),%d1
0404: 0241 000f              andiw #15,%d1
0408: 8041                   orw %d1,%d0
040a: 3d40 fff2              movew %d0,%fp@(-14)
040e: 302e fff4              movew %fp@(-12),%d0
0412: 322e fff2              movew %fp@(-14),%d1
0416: 226e fff6              moveal %fp@(-10),%a1
041a: 1381 0000              moveb %d1,%a1@(0,%d0:w)
041e: 526e fff4              addqw #1,%fp@(-12)
0422: 51cf ff8c              dbf %d7,0x3b0
0426: 2e1f                   movel %sp@+,%d7
0428: 4e5e                   unlk %fp
042a: 205f                   moveal %sp@+,%a0
042c: 548f                   addql #2,%sp
042e: 4ed0                   jmp %a0@
0430: 0f4d 3247              movepl %a5@(12871),%d7
0434: 6175                   bsrs 0x4ab
0436: 6e74                   bgts 0x4ac
0438: 6c65                   bges 0x49f
043a: 742e                   moveq #46,%d2
043c: 6d61                   blts 0x49f
043e: 7073                   moveq #115,%d0
0440: 0557                   bchg %d2,%sp@
0442: 616c                   bsrs 0x4b0
0444: 6c30                   bges 0x476
0446: 0557                   bchg %d2,%sp@
0448: 616c                   bsrs 0x4b6
044a: 6c31                   bges 0x47d
044c: 0557                   bchg %d2,%sp@
044e: 616c                   bsrs 0x4bc
0450: 6c32                   bges 0x484
0452: 0557                   bchg %d2,%sp@
0454: 616c                   bsrs 0x4c2
0456: 6c33                   bges 0x48b
0458: 0557                   bchg %d2,%sp@
045a: 616c                   bsrs 0x4c8
045c: 6c34                   bges 0x492
045e: 0557                   bchg %d2,%sp@
0460: 616c                   bsrs 0x4ce
0462: 6c35                   bges 0x499
0464: 0000 0000              orib #0,%d0

; ===== entry JT[66] A5+562 =====
0468: 4e56 fffc              linkw %fp,#-4
046c: 302d a1ee              movew %a5@(-24082),%d0
0470: c1fc 0005              mulsw #5,%d0
0474: 48c0                   extl %d0
0476: 81fc 004e              divsw #78,%d0
047a: d06d ab08              addw %a5@(-21752),%d0
047e: 5340                   subqw #1,%d0
0480: 3d40 fffe              movew %d0,%fp@(-2)
0484: 302d a1ec              movew %a5@(-24084),%d0
0488: c1fc 0007              mulsw #7,%d0
048c: 48c0                   extl %d0
048e: 81fc 0052              divsw #82,%d0
0492: d06d ab06              addw %a5@(-21754),%d0
0496: 3d40 fffc              movew %d0,%fp@(-4)
049a: 486d a1ec              pea %a5@(-24084)
049e: a972                   TRAP _GetMouse
04a0: 4a2d a1ea              tstb %a5@(-24086)
04a4: 6600 0036              bnew 0x4dc
04a8: 302d a1ee              movew %a5@(-24082),%d0
04ac: c1fc 0007              mulsw #7,%d0
04b0: 48c0                   extl %d0
04b2: 81fc 0280              divsw #640,%d0
04b6: d06d a41a              addw %a5@(-23526),%d0
04ba: 5740                   subqw #3,%d0
04bc: 3d40 fffe              movew %d0,%fp@(-2)
04c0: 302d a1ec              movew %a5@(-24084),%d0
04c4: c1fc 0007              mulsw #7,%d0
04c8: 48c0                   extl %d0
04ca: 81fc 0200              divsw #512,%d0
04ce: d06d a418              addw %a5@(-23528),%d0
04d2: 5740                   subqw #3,%d0
04d4: 3d40 fffc              movew %d0,%fp@(-4)
04d8: 6000 0032              braw 0x50c
04dc: 302d a1ee              movew %a5@(-24082),%d0
04e0: c1fc 0007              mulsw #7,%d0
04e4: 48c0                   extl %d0
04e6: 81fc 0280              divsw #640,%d0
04ea: d06d a440              addw %a5@(-23488),%d0
04ee: 5740                   subqw #3,%d0
04f0: 3d40 fffe              movew %d0,%fp@(-2)
04f4: 302d a1ec              movew %a5@(-24084),%d0
04f8: c1fc 0007              mulsw #7,%d0
04fc: 48c0                   extl %d0
04fe: 81fc 0200              divsw #512,%d0
0502: d06d a43e              addw %a5@(-23490),%d0
0506: 5740                   subqw #3,%d0
0508: 3d40 fffc              movew %d0,%fp@(-4)
050c: 486d a1ec              pea %a5@(-24084)
0510: 3f2e fffe              movew %fp@(-2),%sp@-
0514: 3f2e fffc              movew %fp@(-4),%sp@-
0518: a880                   TRAP _SetPt
051a: 3f2e fffe              movew %fp@(-2),%sp@-
051e: 3f2e fffc              movew %fp@(-4),%sp@-
0522: 2f2d d5fe              movel %a5@(-10754),%sp@-
0526: 2f2d d5ca              movel %a5@(-10806),%sp@-
052a: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE4:0014
052e: 4e5e                   unlk %fp
0530: 4e75                   rts
0532: 0000 0000              orib #0,%d0

; ===== entry JT[67] A5+570 =====
0536: 4e56 fff8              linkw %fp,#-8
053a: 302d ab08              movew %a5@(-21752),%d0
053e: e348                   lslw #1,%d0
0540: 41ed ad50              lea %a5@(-21168),%a0
0544: 3d70 0000 fffe         movew %a0@(0,%d0:w),%fp@(-2)
054a: 302d ab06              movew %a5@(-21754),%d0
054e: e348                   lslw #1,%d0
0550: 41ed ad50              lea %a5@(-21168),%a0
0554: 3d70 0000 fffc         movew %a0@(0,%d0:w),%fp@(-4)
055a: 2f07                   movel %d7,%sp@-
055c: 302e fffc              movew %fp@(-4),%d0
0560: 0640 000e              addiw #14,%d0
0564: 322e fffc              movew %fp@(-4),%d1
0568: 3e00                   movew %d0,%d7
056a: 9e41                   subw %d1,%d7
056c: 6d00 0082              bltw 0x5f0
0570: 3d41 fff8              movew %d1,%fp@(-8)
0574: 2f07                   movel %d7,%sp@-
0576: 302e fffe              movew %fp@(-2),%d0
057a: 0640 000e              addiw #14,%d0
057e: 3e2e fffe              movew %fp@(-2),%d7
0582: 9e40                   subw %d0,%d7
0584: 6e00 0060              bgtw 0x5e6
0588: 3d40 fffa              movew %d0,%fp@(-6)
058c: 4447                   negw %d7
058e: 302e fffa              movew %fp@(-6),%d0
0592: e348                   lslw #1,%d0
0594: 41ed ae10              lea %a5@(-20976),%a0
0598: 3230 0000              movew %a0@(0,%d0:w),%d1
059c: 48c1                   extl %d1
059e: 2f01                   movel %d1,%sp@-
05a0: 302e fff8              movew %fp@(-8),%d0
05a4: e348                   lslw #1,%d0
05a6: 41ed ae10              lea %a5@(-20976),%a0
05aa: 3230 0000              movew %a0@(0,%d0:w),%d1
05ae: 48c1                   extl %d1
05b0: 2f01                   movel %d1,%sp@-
05b2: 302e fffa              movew %fp@(-6),%d0
05b6: 0240 001f              andiw #31,%d0
05ba: eb48                   lslw #5,%d0
05bc: 322e fff8              movew %fp@(-8),%d1
05c0: 0241 001f              andiw #31,%d1
05c4: d041                   addw %d1,%d0
05c6: 41ed fa32              lea %a5@(-1486),%a0
05ca: 1230 0000              moveb %a0@(0,%d0:w),%d1
05ce: 4881                   extw %d1
05d0: e549                   lslw #2,%d1
05d2: 41ed a9fa              lea %a5@(-22022),%a0
05d6: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
05da: 4ead 01fa              jsr %a5@(506)   ; JT[59] -> CODE3:0014
05de: 536e fffa              subqw #1,%fp@(-6)
05e2: 51cf ffaa              dbf %d7,0x58e
05e6: 2e1f                   movel %sp@+,%d7
05e8: 526e fff8              addqw #1,%fp@(-8)
05ec: 51cf ff86              dbf %d7,0x574
05f0: 2e1f                   movel %sp@+,%d7
05f2: 4e5e                   unlk %fp
05f4: 4e75                   rts

; ===== entry JT[68] A5+578 =====
05f6: 4e56 fff6              linkw %fp,#-10
05fa: 48e7 0020              moveml %a2,%sp@-
05fe: 302d ab08              movew %a5@(-21752),%d0
0602: e348                   lslw #1,%d0
0604: 41ed ad50              lea %a5@(-21168),%a0
0608: 3d70 0000 fffe         movew %a0@(0,%d0:w),%fp@(-2)
060e: 302d ab06              movew %a5@(-21754),%d0
0612: e348                   lslw #1,%d0
0614: 41ed ad50              lea %a5@(-21168),%a0
0618: 3d70 0000 fffc         movew %a0@(0,%d0:w),%fp@(-4)
061e: 2f07                   movel %d7,%sp@-
0620: 302e fffc              movew %fp@(-4),%d0
0624: 0640 000e              addiw #14,%d0
0628: 322e fffc              movew %fp@(-4),%d1
062c: 3e00                   movew %d0,%d7
062e: 9e41                   subw %d1,%d7
0630: 6d00 01ea              bltw 0x81c
0634: 3d41 fff8              movew %d1,%fp@(-8)
0638: 2f07                   movel %d7,%sp@-
063a: 302e fffe              movew %fp@(-2),%d0
063e: 0640 000e              addiw #14,%d0
0642: 3e2e fffe              movew %fp@(-2),%d7
0646: 9e40                   subw %d0,%d7
0648: 6e00 01c8              bgtw 0x812
064c: 3d40 fffa              movew %d0,%fp@(-6)
0650: 4447                   negw %d7
0652: 302e fffa              movew %fp@(-6),%d0
0656: 0240 001f              andiw #31,%d0
065a: e348                   lslw #1,%d0
065c: 41ed ae10              lea %a5@(-20976),%a0
0660: 3230 0000              movew %a0@(0,%d0:w),%d1
0664: c3fc 0060              mulsw #96,%d1
0668: 302e fff8              movew %fp@(-8),%d0
066c: 0240 001f              andiw #31,%d0
0670: e348                   lslw #1,%d0
0672: 41ed ae10              lea %a5@(-20976),%a0
0676: 3430 0000              movew %a0@(0,%d0:w),%d2
067a: d242                   addw %d2,%d1
067c: 7000                   moveq #0,%d0
067e: 41ed d632              lea %a5@(-10702),%a0
0682: 1030 1000              moveb %a0@(0,%d1:w),%d0
0686: 3d40 fff6              movew %d0,%fp@(-10)
068a: 302e fff6              movew %fp@(-10),%d0
068e: 0c40 0001              cmpiw #1,%d0
0692: 6d00 0056              bltw 0x6ea
0696: 0c40 001f              cmpiw #31,%d0
069a: 6e00 004e              bgtw 0x6ea
069e: 302e fffa              movew %fp@(-6),%d0
06a2: 0240 001f              andiw #31,%d0
06a6: e348                   lslw #1,%d0
06a8: 41ed ae10              lea %a5@(-20976),%a0
06ac: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
06b0: 302e fff8              movew %fp@(-8),%d0
06b4: 0240 001f              andiw #31,%d0
06b8: e348                   lslw #1,%d0
06ba: 41ed ae10              lea %a5@(-20976),%a0
06be: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
06c2: 302e fff6              movew %fp@(-10),%d0
06c6: 4880                   extw %d0
06c8: e548                   lslw #2,%d0
06ca: 41ed be22              lea %a5@(-16862),%a0
06ce: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
06d2: 302e fff6              movew %fp@(-10),%d0
06d6: 4880                   extw %d0
06d8: e548                   lslw #2,%d0
06da: 41ed bda2              lea %a5@(-16990),%a0
06de: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
06e2: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE4:0014
06e6: 6000 0122              braw 0x80a
06ea: 0c40 0020              cmpiw #32,%d0
06ee: 6d00 0076              bltw 0x766
06f2: 0c40 00e0              cmpiw #224,%d0
06f6: 6e00 006e              bgtw 0x766
06fa: 302e fff6              movew %fp@(-10),%d0
06fe: c1fc 000e              mulsw #14,%d0
0702: 45ed b0de              lea %a5@(-20258),%a2
0706: 45f2 0000              lea %a2@(0,%d0:w),%a2
070a: 3f2a 0006              movew %a2@(6),%sp@-
070e: 3f2a 0004              movew %a2@(4),%sp@-
0712: 1012                   moveb %a2@,%d0
0714: 4880                   extw %d0
0716: c1fc 016c              mulsw #364,%d0
071a: 122a 0008              moveb %a2@(8),%d1
071e: 4881                   extw %d1
0720: c3fc 001c              mulsw #28,%d1
0724: d041                   addw %d1,%d0
0726: 122a 0001              moveb %a2@(1),%d1
072a: 4881                   extw %d1
072c: e549                   lslw #2,%d1
072e: d041                   addw %d1,%d0
0730: 41ed c896              lea %a5@(-14186),%a0
0734: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
0738: 1012                   moveb %a2@,%d0
073a: 4880                   extw %d0
073c: c1fc 016c              mulsw #364,%d0
0740: 122a 0008              moveb %a2@(8),%d1
0744: 4881                   extw %d1
0746: c3fc 001c              mulsw #28,%d1
074a: d041                   addw %d1,%d0
074c: 122a 0001              moveb %a2@(1),%d1
0750: 4881                   extw %d1
0752: e549                   lslw #2,%d1
0754: d041                   addw %d1,%d0
0756: 41ed bea2              lea %a5@(-16734),%a0
075a: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
075e: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE4:0014
0762: 6000 00a6              braw 0x80a
0766: 0c40 00fe              cmpiw #254,%d0
076a: 6600 004e              bnew 0x7ba
076e: 45ed a3fe              lea %a5@(-23554),%a2
0772: 3f2a 001c              movew %a2@(28),%sp@-
0776: 3f2a 001a              movew %a2@(26),%sp@-
077a: 102a 0002              moveb %a2@(2),%d0
077e: 4880                   extw %d0
0780: c1fc 001c              mulsw #28,%d0
0784: 122a 0001              moveb %a2@(1),%d1
0788: 4881                   extw %d1
078a: e549                   lslw #2,%d1
078c: d041                   addw %d1,%d0
078e: 41ed a722              lea %a5@(-22750),%a0
0792: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
0796: 102a 0002              moveb %a2@(2),%d0
079a: 4880                   extw %d0
079c: c1fc 001c              mulsw #28,%d0
07a0: 122a 0001              moveb %a2@(1),%d1
07a4: 4881                   extw %d1
07a6: e549                   lslw #2,%d1
07a8: d041                   addw %d1,%d0
07aa: 41ed a44a              lea %a5@(-23478),%a0
07ae: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
07b2: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE4:0014
07b6: 6000 0052              braw 0x80a
07ba: 0c40 00ff              cmpiw #255,%d0
07be: 6600 004a              bnew 0x80a
07c2: 45ed a424              lea %a5@(-23516),%a2
07c6: 3f2a 001c              movew %a2@(28),%sp@-
07ca: 3f2a 001a              movew %a2@(26),%sp@-
07ce: 102a 0002              moveb %a2@(2),%d0
07d2: 4880                   extw %d0
07d4: c1fc 001c              mulsw #28,%d0
07d8: 122a 0001              moveb %a2@(1),%d1
07dc: 4881                   extw %d1
07de: e549                   lslw #2,%d1
07e0: d041                   addw %d1,%d0
07e2: 41ed a88e              lea %a5@(-22386),%a0
07e6: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
07ea: 102a 0002              moveb %a2@(2),%d0
07ee: 4880                   extw %d0
07f0: c1fc 001c              mulsw #28,%d0
07f4: 122a 0001              moveb %a2@(1),%d1
07f8: 4881                   extw %d1
07fa: e549                   lslw #2,%d1
07fc: d041                   addw %d1,%d0
07fe: 41ed a5b6              lea %a5@(-23114),%a0
0802: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
0806: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE4:0014
080a: 536e fffa              subqw #1,%fp@(-6)
080e: 51cf fe42              dbf %d7,0x652
0812: 2e1f                   movel %sp@+,%d7
0814: 526e fff8              addqw #1,%fp@(-8)
0818: 51cf fe1e              dbf %d7,0x638
081c: 2e1f                   movel %sp@+,%d7
081e: 4cdf 0400              moveml %sp@+,%a2
0822: 4e5e                   unlk %fp
0824: 4e75                   rts
0826: 0000 0000              orib #0,%d0

; ===== entry JT[84] A5+706 =====
082a: 4e56 fff8              linkw %fp,#-8
082e: 4a2e 0008              tstb %fp@(8)
0832: 6700 0028              beqw 0x85c
0836: 486e fff8              pea %fp@(-8)
083a: 3f2e 000c              movew %fp@(12),%sp@-
083e: 3f2e 000a              movew %fp@(10),%sp@-
0842: 302e 000c              movew %fp@(12),%d0
0846: 0640 0010              addiw #16,%d0
084a: 3f00                   movew %d0,%sp@-
084c: 302e 000a              movew %fp@(10),%d0
0850: 0640 0010              addiw #16,%d0
0854: 3f00                   movew %d0,%sp@-
0856: a8a7                   TRAP _SetRect
0858: 6000 0024              braw 0x87e
085c: 486e fff8              pea %fp@(-8)
0860: 3f2e 000c              movew %fp@(12),%sp@-
0864: 3f2e 000a              movew %fp@(10),%sp@-
0868: 302e 000c              movew %fp@(12),%d0
086c: 0640 000c              addiw #12,%d0
0870: 3f00                   movew %d0,%sp@-
0872: 302e 000a              movew %fp@(10),%d0
0876: 0640 0010              addiw #16,%d0
087a: 3f00                   movew %d0,%sp@-
087c: a8a7                   TRAP _SetRect
087e: 486d a110              pea %a5@(-24304)
0882: a873                   TRAP _SetPort
0884: 486e fff8              pea %fp@(-8)
0888: 486d ffec              pea %a5@(-20)
088c: a8a5                   TRAP _FillRect
088e: 4e5e                   unlk %fp
0890: 205f                   moveal %sp@+,%a0
0892: 5c8f                   addql #6,%sp
0894: 4ed0                   jmp %a0@
0896: 0000 0000              orib #0,%d0

; ===== entry JT[85] A5+714 =====
089a: 4e56 fff0              linkw %fp,#-16
089e: 226d 9fce              moveal %a5@(-24626),%a1
08a2: 2251                   moveal %a1@,%a1
08a4: 22ae 0008              movel %fp@(8),%a1@
08a8: 486e fff8              pea %fp@(-8)
08ac: 4267                   clrw %sp@-
08ae: 4267                   clrw %sp@-
08b0: 3f3c 0010              movew #16,%sp@-
08b4: 3f3c 0010              movew #16,%sp@-
08b8: a8a7                   TRAP _SetRect
08ba: 486e fff0              pea %fp@(-16)
08be: 3f2e 000e              movew %fp@(14),%sp@-
08c2: 3f2e 000c              movew %fp@(12),%sp@-
08c6: 302e 000e              movew %fp@(14),%d0
08ca: 0640 0010              addiw #16,%d0
08ce: 3f00                   movew %d0,%sp@-
08d0: 302e 000c              movew %fp@(12),%d0
08d4: 0640 0010              addiw #16,%d0
08d8: 3f00                   movew %d0,%sp@-
08da: a8a7                   TRAP _SetRect
08dc: 486d 9fce              pea %a5@(-24626)
08e0: 486d a112              pea %a5@(-24302)
08e4: 486e fff8              pea %fp@(-8)
08e8: 486e fff0              pea %fp@(-16)
08ec: 4267                   clrw %sp@-
08ee: 42a7                   clrl %sp@-
08f0: a8ec                   TRAP _CopyBits
08f2: 4e5e                   unlk %fp
08f4: 205f                   moveal %sp@+,%a0
08f6: 508f                   addql #8,%sp
08f8: 4ed0                   jmp %a0@
08fa: 0000 0000              orib #0,%d0

; ===== entry JT[86] A5+722 =====
08fe: 4e56 fff0              linkw %fp,#-16
0902: 226d 9fce              moveal %a5@(-24626),%a1
0906: 2251                   moveal %a1@,%a1
0908: 22ae 0008              movel %fp@(8),%a1@
090c: 486e fff8              pea %fp@(-8)
0910: 4267                   clrw %sp@-
0912: 4267                   clrw %sp@-
0914: 3f3c 000c              movew #12,%sp@-
0918: 3f3c 0010              movew #16,%sp@-
091c: a8a7                   TRAP _SetRect
091e: 486e fff0              pea %fp@(-16)
0922: 3f2e 000e              movew %fp@(14),%sp@-
0926: 3f2e 000c              movew %fp@(12),%sp@-
092a: 302e 000e              movew %fp@(14),%d0
092e: 0640 000c              addiw #12,%d0
0932: 3f00                   movew %d0,%sp@-
0934: 302e 000c              movew %fp@(12),%d0
0938: 0640 0010              addiw #16,%d0
093c: 3f00                   movew %d0,%sp@-
093e: a8a7                   TRAP _SetRect
0940: 486d 9fce              pea %a5@(-24626)
0944: 486d a112              pea %a5@(-24302)
0948: 486e fff8              pea %fp@(-8)
094c: 486e fff0              pea %fp@(-16)
0950: 4267                   clrw %sp@-
0952: 42a7                   clrl %sp@-
0954: a8ec                   TRAP _CopyBits
0956: 4e5e                   unlk %fp
0958: 205f                   moveal %sp@+,%a0
095a: 508f                   addql #8,%sp
095c: 4ed0                   jmp %a0@
095e: 0000 0000              orib #0,%d0

; ===== entry JT[87] A5+730 =====
0962: 4e56 fff4              linkw %fp,#-12
0966: 598f                   subql #4,%sp
0968: 2f3c 5049 4354         movel #1346978644,%sp@-
096e: 3f2e 000c              movew %fp@(12),%sp@-
0972: a9a0                   TRAP _GetResource
0974: 2d5f fff4              movel %sp@+,%fp@(-12)
0978: 206e fff4              moveal %fp@(-12),%a0
097c: 2050                   moveal %a0@,%a0
097e: 41e8 0002              lea %a0@(2),%a0
0982: 43ee fff8              lea %fp@(-8),%a1
0986: 22d8                   movel %a0@+,%a1@+
0988: 22d8                   movel %a0@+,%a1@+
098a: 486e fff8              pea %fp@(-8)
098e: 302e 000a              movew %fp@(10),%d0
0992: 906e fffa              subw %fp@(-6),%d0
0996: 3f00                   movew %d0,%sp@-
0998: 302e 0008              movew %fp@(8),%d0
099c: 906e fff8              subw %fp@(-8),%d0
09a0: 3f00                   movew %d0,%sp@-
09a2: a8a8                   TRAP _OffsetRect
09a4: 2f2e fff4              movel %fp@(-12),%sp@-
09a8: 486e fff8              pea %fp@(-8)
09ac: a8f6                   TRAP _DrawPicture
09ae: 2f2e fff4              movel %fp@(-12),%sp@-
09b2: a9a3                   TRAP _ReleaseResource
09b4: 4e5e                   unlk %fp
09b6: 205f                   moveal %sp@+,%a0
09b8: 5c8f                   addql #6,%sp
09ba: 4ed0                   jmp %a0@
09bc: 0000 0000              orib #0,%d0

; ===== entry JT[88] A5+738 =====
09c0: 4e56 0000              linkw %fp,#0
09c4: 0cae 0000 000a         cmpil #10,%fp@(8)  [+0008]
09cc: 6f00 0024              blew 0x9f2
09d0: 302e 000e              movew %fp@(14),%d0
09d4: 0640 0010              addiw #16,%d0
09d8: 3f00                   movew %d0,%sp@-
09da: 3f2e 000c              movew %fp@(12),%sp@-
09de: 202e 0008              movel %fp@(8),%d0
09e2: 720a                   moveq #10,%d1
09e4: 4ead 00fa              jsr %a5@(250)   ; JT[27] -> CODE1:0020
09e8: 2f00                   movel %d0,%sp@-
09ea: 4ead 02e2              jsr %a5@(738)   ; JT[88] -> CODE5:09c0
09ee: 6000 0020              braw 0xa10
09f2: 3f2e 000e              movew %fp@(14),%sp@-
09f6: 3f2e 000c              movew %fp@(12),%sp@-
09fa: 202e 0008              movel %fp@(8),%d0
09fe: 720a                   moveq #10,%d1
0a00: 4ead 0102              jsr %a5@(258)   ; JT[28] -> CODE1:0060
0a04: ef88                   lsll #7,%d0
0a06: d0ad aaf6              addl %a5@(-21770),%d0
0a0a: 2f00                   movel %d0,%sp@-
0a0c: 4ead 02ca              jsr %a5@(714)   ; JT[85] -> CODE5:089a
0a10: 4e5e                   unlk %fp
0a12: 205f                   moveal %sp@+,%a0
0a14: 508f                   addql #8,%sp
0a16: 4ed0                   jmp %a0@
0a18: 0000 0000              orib #0,%d0

; ===== entry JT[89] A5+746 =====
0a1c: 4e56 fffc              linkw %fp,#-4
0a20: 302e 000e              movew %fp@(14),%d0
0a24: 0640 0010              addiw #16,%d0
0a28: 3f00                   movew %d0,%sp@-
0a2a: 3f2e 000c              movew %fp@(12),%sp@-
0a2e: 202e 0008              movel %fp@(8),%d0
0a32: 720a                   moveq #10,%d1
0a34: 4ead 0102              jsr %a5@(258)   ; JT[28] -> CODE1:0060
0a38: ef88                   lsll #7,%d0
0a3a: d0ad aaf6              addl %a5@(-21770),%d0
0a3e: 2f00                   movel %d0,%sp@-
0a40: 4ead 02ca              jsr %a5@(714)   ; JT[85] -> CODE5:089a
0a44: 202e 0008              movel %fp@(8),%d0
0a48: 720a                   moveq #10,%d1
0a4a: 4ead 00fa              jsr %a5@(250)   ; JT[27] -> CODE1:0020
0a4e: 2d40 fffc              movel %d0,%fp@(-4)
0a52: 3f2e 000e              movew %fp@(14),%sp@-
0a56: 3f2e 000c              movew %fp@(12),%sp@-
0a5a: 202e fffc              movel %fp@(-4),%d0
0a5e: 720a                   moveq #10,%d1
0a60: 4ead 0102              jsr %a5@(258)   ; JT[28] -> CODE1:0060
0a64: ef88                   lsll #7,%d0
0a66: d0ad aaf6              addl %a5@(-21770),%d0
0a6a: 2f00                   movel %d0,%sp@-
0a6c: 4ead 02ca              jsr %a5@(714)   ; JT[85] -> CODE5:089a
0a70: 4e5e                   unlk %fp
0a72: 205f                   moveal %sp@+,%a0
0a74: 508f                   addql #8,%sp
0a76: 4ed0                   jmp %a0@
0a78: 0000 0000              orib #0,%d0

; ===== entry JT[90] A5+754 =====
0a7c: 4e56 fffc              linkw %fp,#-4
0a80: 302e 000e              movew %fp@(14),%d0
0a84: 0640 0030              addiw #48,%d0
0a88: 3f00                   movew %d0,%sp@-
0a8a: 3f2e 000c              movew %fp@(12),%sp@-
0a8e: 202e 0008              movel %fp@(8),%d0
0a92: 720a                   moveq #10,%d1
0a94: 4ead 0102              jsr %a5@(258)   ; JT[28] -> CODE1:0060
0a98: ef88                   lsll #7,%d0
0a9a: d0ad aaf6              addl %a5@(-21770),%d0
0a9e: 2f00                   movel %d0,%sp@-
0aa0: 4ead 02ca              jsr %a5@(714)   ; JT[85] -> CODE5:089a
0aa4: 202e 0008              movel %fp@(8),%d0
0aa8: 720a                   moveq #10,%d1
0aaa: 4ead 00fa              jsr %a5@(250)   ; JT[27] -> CODE1:0020
0aae: 2d40 fffc              movel %d0,%fp@(-4)
0ab2: 302e 000e              movew %fp@(14),%d0
0ab6: 0640 0020              addiw #32,%d0
0aba: 3f00                   movew %d0,%sp@-
0abc: 3f2e 000c              movew %fp@(12),%sp@-
0ac0: 202e fffc              movel %fp@(-4),%d0
0ac4: 720a                   moveq #10,%d1
0ac6: 4ead 0102              jsr %a5@(258)   ; JT[28] -> CODE1:0060
0aca: ef88                   lsll #7,%d0
0acc: d0ad aaf6              addl %a5@(-21770),%d0
0ad0: 2f00                   movel %d0,%sp@-
0ad2: 4ead 02ca              jsr %a5@(714)   ; JT[85] -> CODE5:089a
0ad6: 202e fffc              movel %fp@(-4),%d0
0ada: 720a                   moveq #10,%d1
0adc: 4ead 00fa              jsr %a5@(250)   ; JT[27] -> CODE1:0020
0ae0: 2d40 fffc              movel %d0,%fp@(-4)
0ae4: 302e 000e              movew %fp@(14),%d0
0ae8: 0640 0010              addiw #16,%d0
0aec: 3f00                   movew %d0,%sp@-
0aee: 3f2e 000c              movew %fp@(12),%sp@-
0af2: 202e fffc              movel %fp@(-4),%d0
0af6: 720a                   moveq #10,%d1
0af8: 4ead 0102              jsr %a5@(258)   ; JT[28] -> CODE1:0060
0afc: ef88                   lsll #7,%d0
0afe: d0ad aaf6              addl %a5@(-21770),%d0
0b02: 2f00                   movel %d0,%sp@-
0b04: 4ead 02ca              jsr %a5@(714)   ; JT[85] -> CODE5:089a
0b08: 202e fffc              movel %fp@(-4),%d0
0b0c: 720a                   moveq #10,%d1
0b0e: 4ead 00fa              jsr %a5@(250)   ; JT[27] -> CODE1:0020
0b12: 2d40 fffc              movel %d0,%fp@(-4)
0b16: 3f2e 000e              movew %fp@(14),%sp@-
0b1a: 3f2e 000c              movew %fp@(12),%sp@-
0b1e: 202e fffc              movel %fp@(-4),%d0
0b22: 720a                   moveq #10,%d1
0b24: 4ead 0102              jsr %a5@(258)   ; JT[28] -> CODE1:0060
0b28: ef88                   lsll #7,%d0
0b2a: d0ad aaf6              addl %a5@(-21770),%d0
0b2e: 2f00                   movel %d0,%sp@-
0b30: 4ead 02ca              jsr %a5@(714)   ; JT[85] -> CODE5:089a
0b34: 4e5e                   unlk %fp
0b36: 205f                   moveal %sp@+,%a0
0b38: 508f                   addql #8,%sp
0b3a: 4ed0                   jmp %a0@
0b3c: 0000 0000              orib #0,%d0

; ===== entry JT[91] A5+762 =====
0b40: 4e56 fffc              linkw %fp,#-4
0b44: 302e 000e              movew %fp@(14),%d0
0b48: 0640 0050              addiw #80,%d0
0b4c: 3f00                   movew %d0,%sp@-
0b4e: 3f2e 000c              movew %fp@(12),%sp@-
0b52: 202e 0008              movel %fp@(8),%d0
0b56: 720a                   moveq #10,%d1
0b58: 4ead 0102              jsr %a5@(258)   ; JT[28] -> CODE1:0060
0b5c: ef88                   lsll #7,%d0
0b5e: d0ad aaf6              addl %a5@(-21770),%d0
0b62: 2f00                   movel %d0,%sp@-
0b64: 4ead 02ca              jsr %a5@(714)   ; JT[85] -> CODE5:089a
0b68: 202e 0008              movel %fp@(8),%d0
0b6c: 720a                   moveq #10,%d1
0b6e: 4ead 00fa              jsr %a5@(250)   ; JT[27] -> CODE1:0020
0b72: 2d40 fffc              movel %d0,%fp@(-4)
0b76: 302e 000e              movew %fp@(14),%d0
0b7a: 0640 0040              addiw #64,%d0
0b7e: 3f00                   movew %d0,%sp@-
0b80: 3f2e 000c              movew %fp@(12),%sp@-
0b84: 202e fffc              movel %fp@(-4),%d0
0b88: 720a                   moveq #10,%d1
0b8a: 4ead 0102              jsr %a5@(258)   ; JT[28] -> CODE1:0060
0b8e: ef88                   lsll #7,%d0
0b90: d0ad aaf6              addl %a5@(-21770),%d0
0b94: 2f00                   movel %d0,%sp@-
0b96: 4ead 02ca              jsr %a5@(714)   ; JT[85] -> CODE5:089a
0b9a: 202e fffc              movel %fp@(-4),%d0
0b9e: 720a                   moveq #10,%d1
0ba0: 4ead 00fa              jsr %a5@(250)   ; JT[27] -> CODE1:0020
0ba4: 2d40 fffc              movel %d0,%fp@(-4)
0ba8: 302e 000e              movew %fp@(14),%d0
0bac: 0640 0030              addiw #48,%d0
0bb0: 3f00                   movew %d0,%sp@-
0bb2: 3f2e 000c              movew %fp@(12),%sp@-
0bb6: 202e fffc              movel %fp@(-4),%d0
0bba: 720a                   moveq #10,%d1
0bbc: 4ead 0102              jsr %a5@(258)   ; JT[28] -> CODE1:0060
0bc0: ef88                   lsll #7,%d0
0bc2: d0ad aaf6              addl %a5@(-21770),%d0
0bc6: 2f00                   movel %d0,%sp@-
0bc8: 4ead 02ca              jsr %a5@(714)   ; JT[85] -> CODE5:089a
0bcc: 202e fffc              movel %fp@(-4),%d0
0bd0: 720a                   moveq #10,%d1
0bd2: 4ead 00fa              jsr %a5@(250)   ; JT[27] -> CODE1:0020
0bd6: 2d40 fffc              movel %d0,%fp@(-4)
0bda: 302e 000e              movew %fp@(14),%d0
0bde: 0640 0020              addiw #32,%d0
0be2: 3f00                   movew %d0,%sp@-
0be4: 3f2e 000c              movew %fp@(12),%sp@-
0be8: 202e fffc              movel %fp@(-4),%d0
0bec: 720a                   moveq #10,%d1
0bee: 4ead 0102              jsr %a5@(258)   ; JT[28] -> CODE1:0060
0bf2: ef88                   lsll #7,%d0
0bf4: d0ad aaf6              addl %a5@(-21770),%d0
0bf8: 2f00                   movel %d0,%sp@-
0bfa: 4ead 02ca              jsr %a5@(714)   ; JT[85] -> CODE5:089a
0bfe: 202e fffc              movel %fp@(-4),%d0
0c02: 720a                   moveq #10,%d1
0c04: 4ead 00fa              jsr %a5@(250)   ; JT[27] -> CODE1:0020
0c08: 2d40 fffc              movel %d0,%fp@(-4)
0c0c: 302e 000e              movew %fp@(14),%d0
0c10: 0640 0010              addiw #16,%d0
0c14: 3f00                   movew %d0,%sp@-
0c16: 3f2e 000c              movew %fp@(12),%sp@-
0c1a: 202e fffc              movel %fp@(-4),%d0
0c1e: 720a                   moveq #10,%d1
0c20: 4ead 0102              jsr %a5@(258)   ; JT[28] -> CODE1:0060
0c24: ef88                   lsll #7,%d0
0c26: d0ad aaf6              addl %a5@(-21770),%d0
0c2a: 2f00                   movel %d0,%sp@-
0c2c: 4ead 02ca              jsr %a5@(714)   ; JT[85] -> CODE5:089a
0c30: 202e fffc              movel %fp@(-4),%d0
0c34: 720a                   moveq #10,%d1
0c36: 4ead 00fa              jsr %a5@(250)   ; JT[27] -> CODE1:0020
0c3a: 2d40 fffc              movel %d0,%fp@(-4)
0c3e: 3f2e 000e              movew %fp@(14),%sp@-
0c42: 3f2e 000c              movew %fp@(12),%sp@-
0c46: 202e fffc              movel %fp@(-4),%d0
0c4a: 720a                   moveq #10,%d1
0c4c: 4ead 0102              jsr %a5@(258)   ; JT[28] -> CODE1:0060
0c50: ef88                   lsll #7,%d0
0c52: d0ad aaf6              addl %a5@(-21770),%d0
0c56: 2f00                   movel %d0,%sp@-
0c58: 4ead 02ca              jsr %a5@(714)   ; JT[85] -> CODE5:089a
0c5c: 4e5e                   unlk %fp
0c5e: 205f                   moveal %sp@+,%a0
0c60: 508f                   addql #8,%sp
0c62: 4ed0                   jmp %a0@
0c64: 0000 0000              orib #0,%d0

; ===== entry JT[69] A5+586 =====
0c68: 4e56 0000              linkw %fp,#0
0c6c: 4a2d a401              tstb %a5@(-23551)
0c70: 6700 0022              beqw 0xc94
0c74: 3f3c 01a0              movew #416,%sp@-
0c78: 3f3c 0080              movew #128,%sp@-
0c7c: 2f2d a420              movel %a5@(-23520),%sp@-
0c80: 4ead 02fa              jsr %a5@(762)   ; JT[91] -> CODE5:0b40
0c84: 3f3c 01c0              movew #448,%sp@-
0c88: 3f3c 0099              movew #153,%sp@-
0c8c: 2f2d a41c              movel %a5@(-23524),%sp@-
0c90: 4ead 02f2              jsr %a5@(754)   ; JT[90] -> CODE5:0a7c
0c94: 4a2d a427              tstb %a5@(-23513)
0c98: 6700 0022              beqw 0xcbc
0c9c: 3f3c 01a0              movew #416,%sp@-
0ca0: 3f3c 00fd              movew #253,%sp@-
0ca4: 2f2d a446              movel %a5@(-23482),%sp@-
0ca8: 4ead 02fa              jsr %a5@(762)   ; JT[91] -> CODE5:0b40
0cac: 3f3c 01c0              movew #448,%sp@-
0cb0: 3f3c 0116              movew #278,%sp@-
0cb4: 2f2d a442              movel %a5@(-23486),%sp@-
0cb8: 4ead 02f2              jsr %a5@(754)   ; JT[90] -> CODE5:0a7c
0cbc: 4e5e                   unlk %fp
0cbe: 4e75                   rts
0cc0: 0000 0000              orib #0,%d0

; ===== entry JT[70] A5+594 =====
0cc4: 4e56 0000              linkw %fp,#0
0cc8: 4a6e 0008              tstw %fp@(8)
0ccc: 6c00 0006              bgew 0xcd4
0cd0: 6000 0014              braw 0xce6
0cd4: 3f3c 0198              movew #408,%sp@-
0cd8: 4267                   clrw %sp@-
0cda: 302e 0008              movew %fp@(8),%d0
0cde: 48c0                   extl %d0
0ce0: 2f00                   movel %d0,%sp@-
0ce2: 4ead 02ea              jsr %a5@(746)   ; JT[89] -> CODE5:0a1c
0ce6: 4e5e                   unlk %fp
0ce8: 205f                   moveal %sp@+,%a0
0cea: 548f                   addql #2,%sp
0cec: 4ed0                   jmp %a0@
0cee: 0000 0000              orib #0,%d0

; ===== entry JT[71] A5+602 =====
0cf2: 4e56 0000              linkw %fp,#0
0cf6: 486d a110              pea %a5@(-24304)
0cfa: a873                   TRAP _SetPort
0cfc: 4ead 0262              jsr %a5@(610)   ; JT[72] -> CODE5:0d52
0d00: 3f3c 2330              movew #9008,%sp@-
0d04: 3f3c 0180              movew #384,%sp@-
0d08: 3f3c 0140              movew #320,%sp@-
0d0c: 4ead 02da              jsr %a5@(730)   ; JT[87] -> CODE5:0962
0d10: 0c6e 0064 0008         cmpiw #100,%fp@(8)
0d16: 6c00 001a              bgew 0xd32
0d1a: 3f3c 01c0              movew #448,%sp@-
0d1e: 3f3c 0144              movew #324,%sp@-
0d22: 302e 0008              movew %fp@(8),%d0
0d26: 48c0                   extl %d0
0d28: 2f00                   movel %d0,%sp@-
0d2a: 4ead 02ea              jsr %a5@(746)   ; JT[89] -> CODE5:0a1c
0d2e: 6000 0016              braw 0xd46
0d32: 3f3c 01c0              movew #448,%sp@-
0d36: 3f3c 0144              movew #324,%sp@-
0d3a: 302e 0008              movew %fp@(8),%d0
0d3e: 48c0                   extl %d0
0d40: 2f00                   movel %d0,%sp@-
0d42: 4ead 02f2              jsr %a5@(754)   ; JT[90] -> CODE5:0a7c
0d46: 4e5e                   unlk %fp
0d48: 205f                   moveal %sp@+,%a0
0d4a: 548f                   addql #2,%sp
0d4c: 4ed0                   jmp %a0@
0d4e: 0000 0000              orib #0,%d0

; ===== entry JT[72] A5+610 =====
0d52: 4e56 fff8              linkw %fp,#-8
0d56: 486e fff8              pea %fp@(-8)
0d5a: 3f3c 0150              movew #336,%sp@-
0d5e: 3f3c 0140              movew #320,%sp@-
0d62: 3f3c 0200              movew #512,%sp@-
0d66: 3f3c 0156              movew #342,%sp@-
0d6a: a8a7                   TRAP _SetRect
0d6c: 486e fff8              pea %fp@(-8)
0d70: 486d ffec              pea %a5@(-20)
0d74: a8a5                   TRAP _FillRect
0d76: 4e5e                   unlk %fp
0d78: 4e75                   rts
0d7a: 0000 0000              orib #0,%d0

; ===== entry JT[73] A5+618 =====
0d7e: 4e56 0000              linkw %fp,#0
0d82: 3f3c 0198              movew #408,%sp@-
0d86: 4267                   clrw %sp@-
0d88: 1f3c 0001              moveb #1,%sp@-
0d8c: 4ead 02c2              jsr %a5@(706)   ; JT[84] -> CODE5:082a
0d90: 3f3c 01a8              movew #424,%sp@-
0d94: 4267                   clrw %sp@-
0d96: 1f3c 0001              moveb #1,%sp@-
0d9a: 4ead 02c2              jsr %a5@(706)   ; JT[84] -> CODE5:082a
0d9e: 4e5e                   unlk %fp
0da0: 4e75                   rts
0da2: 0000 0000              orib #0,%d0

; ===== entry JT[77] A5+650 =====
0da6: 4e56 fffc              linkw %fp,#-4
0daa: 0c6e 0001 0008         cmpiw #1,%fp@(8)
0db0: 6600 000c              bnew 0xdbe
0db4: 3d7c 0064 fffc         movew #100,%fp@(-4)
0dba: 6000 0008              braw 0xdc4
0dbe: 3d7c 00e1 fffc         movew #225,%fp@(-4)
0dc4: 102e 000c              moveb %fp@(12),%d0
0dc8: 0c00 0007              cmpib #7,%d0
0dcc: 6600 0026              bnew 0xdf4
0dd0: 302e 000a              movew %fp@(10),%d0
0dd4: c1fc 000c              mulsw #12,%d0
0dd8: 0640 0144              addiw #324,%d0
0ddc: 3f00                   movew %d0,%sp@-
0dde: 302e fffc              movew %fp@(-4),%d0
0de2: 0640 004b              addiw #75,%d0
0de6: 3f00                   movew %d0,%sp@-
0de8: 2f2d aafa              movel %a5@(-21766),%sp@-
0dec: 4ead 02d2              jsr %a5@(722)   ; JT[86] -> CODE5:08fe
0df0: 6000 009e              braw 0xe90
0df4: 0c00 000a              cmpib #10,%d0
0df8: 6600 0030              bnew 0xe2a
0dfc: 302e 000a              movew %fp@(10),%d0
0e00: c1fc 000c              mulsw #12,%d0
0e04: 323c 0200              movew #512,%d1
0e08: 9240                   subw %d0,%d1
0e0a: 3f01                   movew %d1,%sp@-
0e0c: 302e fffc              movew %fp@(-4),%d0
0e10: 0640 004b              addiw #75,%d0
0e14: 3f00                   movew %d0,%sp@-
0e16: 202d aafa              movel %a5@(-21766),%d0
0e1a: 0680 0000 0100         addil #256,%d0
0e20: 2f00                   movel %d0,%sp@-
0e22: 4ead 02d2              jsr %a5@(722)   ; JT[86] -> CODE5:08fe
0e26: 6000 0068              braw 0xe90
0e2a: 0c00 000b              cmpib #11,%d0
0e2e: 6700 002a              beqw 0xe5a
0e32: 0c00 000c              cmpib #12,%d0
0e36: 6700 0022              beqw 0xe5a
0e3a: 0c00 000d              cmpib #13,%d0
0e3e: 6700 001a              beqw 0xe5a
0e42: 0c00 000e              cmpib #14,%d0
0e46: 6700 0012              beqw 0xe5a
0e4a: 0c00 000f              cmpib #15,%d0
0e4e: 6700 000a              beqw 0xe5a
0e52: 0c00 0010              cmpib #16,%d0
0e56: 6600 0038              bnew 0xe90
0e5a: 102e 000c              moveb %fp@(12),%d0
0e5e: 4880                   extw %d0
0e60: 0440 000b              subiw #11,%d0
0e64: eb48                   lslw #5,%d0
0e66: 323c 01f0              movew #496,%d1
0e6a: 9240                   subw %d0,%d1
0e6c: 3f01                   movew %d1,%sp@-
0e6e: 302e fffc              movew %fp@(-4),%d0
0e72: 5640                   addqw #3,%d0
0e74: 3f00                   movew %d0,%sp@-
0e76: 102e 000c              moveb %fp@(12),%d0
0e7a: 4880                   extw %d0
0e7c: 5840                   addqw #4,%d0
0e7e: 0440 000b              subiw #11,%d0
0e82: ef48                   lslw #7,%d0
0e84: 48c0                   extl %d0
0e86: d0ad aafa              addl %a5@(-21766),%d0
0e8a: 2f00                   movel %d0,%sp@-
0e8c: 4ead 02ca              jsr %a5@(714)   ; JT[85] -> CODE5:089a
0e90: 4e5e                   unlk %fp
0e92: 205f                   moveal %sp@+,%a0
0e94: 5c8f                   addql #6,%sp
0e96: 4ed0                   jmp %a0@
0e98: 0000 0000              orib #0,%d0

; ===== entry JT[78] A5+658 =====
0e9c: 4e56 fffc              linkw %fp,#-4
0ea0: 0c6e 0001 0008         cmpiw #1,%fp@(8)
0ea6: 6600 000c              bnew 0xeb4
0eaa: 3d7c 0064 fffc         movew #100,%fp@(-4)
0eb0: 6000 0008              braw 0xeba
0eb4: 3d7c 00e1 fffc         movew #225,%fp@(-4)
0eba: 102e 000c              moveb %fp@(12),%d0
0ebe: 0c00 0007              cmpib #7,%d0
0ec2: 6600 0024              bnew 0xee8
0ec6: 302e 000a              movew %fp@(10),%d0
0eca: c1fc 000c              mulsw #12,%d0
0ece: 0640 0144              addiw #324,%d0
0ed2: 3f00                   movew %d0,%sp@-
0ed4: 302e fffc              movew %fp@(-4),%d0
0ed8: 0640 004b              addiw #75,%d0
0edc: 3f00                   movew %d0,%sp@-
0ede: 4227                   clrb %sp@-
0ee0: 4ead 02c2              jsr %a5@(706)   ; JT[84] -> CODE5:082a
0ee4: 6000 0082              braw 0xf68
0ee8: 0c00 000a              cmpib #10,%d0
0eec: 6600 0026              bnew 0xf14
0ef0: 302e 000a              movew %fp@(10),%d0
0ef4: c1fc 000c              mulsw #12,%d0
0ef8: 323c 0200              movew #512,%d1
0efc: 9240                   subw %d0,%d1
0efe: 3f01                   movew %d1,%sp@-
0f00: 302e fffc              movew %fp@(-4),%d0
0f04: 0640 004b              addiw #75,%d0
0f08: 3f00                   movew %d0,%sp@-
0f0a: 4227                   clrb %sp@-
0f0c: 4ead 02c2              jsr %a5@(706)   ; JT[84] -> CODE5:082a
0f10: 6000 0056              braw 0xf68
0f14: 0c00 000b              cmpib #11,%d0
0f18: 6700 002a              beqw 0xf44
0f1c: 0c00 000c              cmpib #12,%d0
0f20: 6700 0022              beqw 0xf44
0f24: 0c00 000d              cmpib #13,%d0
0f28: 6700 001a              beqw 0xf44
0f2c: 0c00 000e              cmpib #14,%d0
0f30: 6700 0012              beqw 0xf44
0f34: 0c00 000f              cmpib #15,%d0
0f38: 6700 000a              beqw 0xf44
0f3c: 0c00 0010              cmpib #16,%d0
0f40: 6600 0026              bnew 0xf68
0f44: 102e 000c              moveb %fp@(12),%d0
0f48: 4880                   extw %d0
0f4a: 0440 000b              subiw #11,%d0
0f4e: eb48                   lslw #5,%d0
0f50: 323c 01f0              movew #496,%d1
0f54: 9240                   subw %d0,%d1
0f56: 3f01                   movew %d1,%sp@-
0f58: 302e fffc              movew %fp@(-4),%d0
0f5c: 5640                   addqw #3,%d0
0f5e: 3f00                   movew %d0,%sp@-
0f60: 1f3c 0001              moveb #1,%sp@-
0f64: 4ead 02c2              jsr %a5@(706)   ; JT[84] -> CODE5:082a
0f68: 4e5e                   unlk %fp
0f6a: 205f                   moveal %sp@+,%a0
0f6c: 5c8f                   addql #6,%sp
0f6e: 4ed0                   jmp %a0@
0f70: 0000 0000              orib #0,%d0
0f74: 4e56 0000              linkw %fp,#0
0f78: 4e5e                   unlk %fp
0f7a: 4e75                   rts
0f7c: 0000 0000              orib #0,%d0

; ===== entry JT[74] A5+626 =====
0f80: 4e56 fdf2              linkw %fp,#-526
0f84: 486d a110              pea %a5@(-24304)
0f88: a873                   TRAP _SetPort
0f8a: 486e fef4              pea %fp@(-268)
0f8e: 4267                   clrw %sp@-
0f90: 4267                   clrw %sp@-
0f92: 3f3c 0150              movew #336,%sp@-
0f96: 3f3c 0150              movew #336,%sp@-
0f9a: a8a7                   TRAP _SetRect
0f9c: 486e fef4              pea %fp@(-268)
0fa0: 486d fff4              pea %a5@(-12)
0fa4: a8a5                   TRAP _FillRect
0fa6: 487a 0124              pea %pc@(0x10cc)
0faa: 486e fef2              pea %fp@(-270)
0fae: a900                   TRAP _GetFNum
0fb0: 3f2e fef2              movew %fp@(-270),%sp@-
0fb4: a887                   TRAP _TextFont
0fb6: 3f3c 0024              movew #36,%sp@-
0fba: a88a                   TRAP _TextSize
0fbc: 302e 0008              movew %fp@(8),%d0
0fc0: 48c0                   extl %d0
0fc2: 2f00                   movel %d0,%sp@-
0fc4: 486e ff00              pea %fp@(-256)
0fc8: 4ead 0042              jsr %a5@(66)   ; JT[4] -> CODE1:217e
0fcc: 487a 0106              pea %pc@(0x10d4)
0fd0: 486e fdf2              pea %fp@(-526)
0fd4: 4ead 010a              jsr %a5@(266)   ; JT[29] -> CODE1:00ee
0fd8: 486e ff00              pea %fp@(-256)
0fdc: 486e fdf2              pea %fp@(-526)
0fe0: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
0fe4: 486e fdf2              pea %fp@(-526)
0fe8: 486e ff00              pea %fp@(-256)
0fec: 3f3c 00ff              movew #255,%sp@-
0ff0: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:011a
0ff4: 3f3c 0050              movew #80,%sp@-
0ff8: 3f3c 0078              movew #120,%sp@-
0ffc: a893                   TRAP _MoveTo
0ffe: 486e ff00              pea %fp@(-256)
1002: a884                   TRAP _DrawString
1004: 3f3c 0012              movew #18,%sp@-
1008: a88a                   TRAP _TextSize
100a: 4a2d a1f4              tstb %a5@(-24076)
100e: 6700 0022              beqw 0x1032
1012: 487a 00c8              pea %pc@(0x10dc)
1016: 486e ff00              pea %fp@(-256)
101a: 3f3c 00ff              movew #255,%sp@-
101e: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:011a
1022: 3f3c 003c              movew #60,%sp@-
1026: 3f3c 00b4              movew #180,%sp@-
102a: a893                   TRAP _MoveTo
102c: 486e ff00              pea %fp@(-256)
1030: a884                   TRAP _DrawString
1032: 102d a1f1              moveb %a5@(-24079),%d0
1036: c02d a209              andb %a5@(-24055),%d0
103a: 6700 0038              beqw 0x1074
103e: 487a 00b4              pea %pc@(0x10f4)
1042: 486e ff00              pea %fp@(-256)
1046: 3f3c 00ff              movew #255,%sp@-
104a: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:011a
104e: 4a2d a1f4              tstb %a5@(-24076)
1052: 6700 0010              beqw 0x1064
1056: 3f3c 0014              movew #20,%sp@-
105a: 3f3c 00d2              movew #210,%sp@-
105e: a893                   TRAP _MoveTo
1060: 6000 000c              braw 0x106e
1064: 3f3c 0014              movew #20,%sp@-
1068: 3f3c 00b4              movew #180,%sp@-
106c: a893                   TRAP _MoveTo
106e: 486e ff00              pea %fp@(-256)
1072: a884                   TRAP _DrawString
1074: 102d a1f1              moveb %a5@(-24079),%d0
1078: c02d a208              andb %a5@(-24056),%d0
107c: 6700 0038              beqw 0x10b6
1080: 487a 0090              pea %pc@(0x1112)
1084: 486e ff00              pea %fp@(-256)
1088: 3f3c 00ff              movew #255,%sp@-
108c: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:011a
1090: 4a2d a1f4              tstb %a5@(-24076)
1094: 6700 0010              beqw 0x10a6
1098: 3f3c 0014              movew #20,%sp@-
109c: 3f3c 00d2              movew #210,%sp@-
10a0: a893                   TRAP _MoveTo
10a2: 6000 000c              braw 0x10b0
10a6: 3f3c 0014              movew #20,%sp@-
10aa: 3f3c 00b4              movew #180,%sp@-
10ae: a893                   TRAP _MoveTo
10b0: 486e ff00              pea %fp@(-256)
10b4: a884                   TRAP _DrawString
10b6: 4267                   clrw %sp@-
10b8: a887                   TRAP _TextFont
10ba: 3f3c 000c              movew #12,%sp@-
10be: a88a                   TRAP _TextSize
10c0: 4ead 021a              jsr %a5@(538)   ; JT[63] -> CODE5:003e
10c4: 4e5e                   unlk %fp
10c6: 205f                   moveal %sp@+,%a0
10c8: 548f                   addql #2,%sp
10ca: 4ed0                   jmp %a0@
10cc: 064c                   .short 0x064c
10ce: 6f6e                   bles 0x113e
10d0: 646f                   bccs 0x1141
10d2: 6e00 064c              bgtw 0x1720
10d6: 6576                   bcss 0x114e
10d8: 656c                   bcss 0x1146
10da: 2000                   movel %d0,%d0
10dc: 1646                   .short 0x1646
10de: 696e                   bvss 0x114e
10e0: 6420                   bccs 0x1102
10e2: 7468                   moveq #104,%d2
10e4: 6520                   bcss 0x1106
10e6: 4869 6464              pea %a1@(25700)
10ea: 656e                   bcss 0x115a
10ec: 2050                   moveal %a0@,%a0
10ee: 6f74                   bles 0x1164
10f0: 696f                   bvss 0x1161
10f2: 6e00 1c53              bgtw 0x2d47
10f6: 686f                   bvcs 0x1167
10f8: 7473                   moveq #115,%d2
10fa: 204e                   moveal %fp,%a0
10fc: 6f77                   bles 0x1175
10fe: 2048                   moveal %a0,%a0
1100: 7572                   .short 0x7572
1102: 7420                   moveq #32,%d2
1104: 4f74                   .short 0x4f74
1106: 6865                   bvcs 0x116d
1108: 7220                   moveq #32,%d1
110a: 506c 6179              addqw #8,%a4@(24953)
110e: 6572                   bcss 0x1182
1110: 7300                   .short 0x7300
1112: 1c53                   .short 0x1c53
1114: 686f                   bvcs 0x1185
1116: 7473                   moveq #115,%d2
1118: 204e                   moveal %fp,%a0
111a: 6f77                   bles 0x1193
111c: 2053                   moveal %a3@,%a0
111e: 7475                   moveq #117,%d2
1120: 6e20                   bgts 0x1142
1122: 4f74                   .short 0x4f74
1124: 6865                   bvcs 0x118b
1126: 7220                   moveq #32,%d1
1128: 506c 6179              addqw #8,%a4@(24953)
112c: 6572                   bcss 0x11a0
112e: 7300                   .short 0x7300
1130: 0000 0000              orib #0,%d0

; ===== entry JT[75] A5+634 =====
1134: 4e56 fef2              linkw %fp,#-270
1138: 486d a110              pea %a5@(-24304)
113c: a873                   TRAP _SetPort
113e: 486e fef4              pea %fp@(-268)
1142: 4267                   clrw %sp@-
1144: 4267                   clrw %sp@-
1146: 3f3c 0150              movew #336,%sp@-
114a: 3f3c 0150              movew #336,%sp@-
114e: a8a7                   TRAP _SetRect
1150: 486e fef4              pea %fp@(-268)
1154: 486d fff4              pea %a5@(-12)
1158: a8a5                   TRAP _FillRect
115a: 487a 0118              pea %pc@(0x1274)
115e: 486e fef2              pea %fp@(-270)
1162: a900                   TRAP _GetFNum
1164: 3f2e fef2              movew %fp@(-270),%sp@-
1168: a887                   TRAP _TextFont
116a: 3f3c 0024              movew #36,%sp@-
116e: a88a                   TRAP _TextSize
1170: 487a 010a              pea %pc@(0x127c)
1174: 486e ff00              pea %fp@(-256)
1178: 3f3c 00ff              movew #255,%sp@-
117c: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:011a
1180: 3f3c 0050              movew #80,%sp@-
1184: 3f3c 0064              movew #100,%sp@-
1188: a893                   TRAP _MoveTo
118a: 486e ff00              pea %fp@(-256)
118e: a884                   TRAP _DrawString
1190: 487a 00f4              pea %pc@(0x1286)
1194: 486e ff00              pea %fp@(-256)
1198: 3f3c 00ff              movew #255,%sp@-
119c: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:011a
11a0: 3f3c 0078              movew #120,%sp@-
11a4: 3f3c 00a0              movew #160,%sp@-
11a8: a893                   TRAP _MoveTo
11aa: 486e ff00              pea %fp@(-256)
11ae: a884                   TRAP _DrawString
11b0: 3f3c 0012              movew #18,%sp@-
11b4: a88a                   TRAP _TextSize
11b6: 4a2d a1f4              tstb %a5@(-24076)
11ba: 6700 0022              beqw 0x11de
11be: 487a 00cc              pea %pc@(0x128c)
11c2: 486e ff00              pea %fp@(-256)
11c6: 3f3c 00ff              movew #255,%sp@-
11ca: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:011a
11ce: 3f3c 003c              movew #60,%sp@-
11d2: 3f3c 00dc              movew #220,%sp@-
11d6: a893                   TRAP _MoveTo
11d8: 486e ff00              pea %fp@(-256)
11dc: a884                   TRAP _DrawString
11de: 102d a1f1              moveb %a5@(-24079),%d0
11e2: c02d a209              andb %a5@(-24055),%d0
11e6: 6700 0038              beqw 0x1220
11ea: 487a 00b8              pea %pc@(0x12a4)
11ee: 486e ff00              pea %fp@(-256)
11f2: 3f3c 00ff              movew #255,%sp@-
11f6: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:011a
11fa: 4a2d a1f4              tstb %a5@(-24076)
11fe: 6700 0010              beqw 0x1210
1202: 3f3c 0014              movew #20,%sp@-
1206: 3f3c 00fa              movew #250,%sp@-
120a: a893                   TRAP _MoveTo
120c: 6000 000c              braw 0x121a
1210: 3f3c 0014              movew #20,%sp@-
1214: 3f3c 00dc              movew #220,%sp@-
1218: a893                   TRAP _MoveTo
121a: 486e ff00              pea %fp@(-256)
121e: a884                   TRAP _DrawString
1220: 102d a1f1              moveb %a5@(-24079),%d0
1224: c02d a208              andb %a5@(-24056),%d0
1228: 6700 0038              beqw 0x1262
122c: 487a 0094              pea %pc@(0x12c2)
1230: 486e ff00              pea %fp@(-256)
1234: 3f3c 00ff              movew #255,%sp@-
1238: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:011a
123c: 4a2d a1f4              tstb %a5@(-24076)
1240: 6700 0010              beqw 0x1252
1244: 3f3c 0014              movew #20,%sp@-
1248: 3f3c 00fa              movew #250,%sp@-
124c: a893                   TRAP _MoveTo
124e: 6000 000c              braw 0x125c
1252: 3f3c 0014              movew #20,%sp@-
1256: 3f3c 00dc              movew #220,%sp@-
125a: a893                   TRAP _MoveTo
125c: 486e ff00              pea %fp@(-256)
1260: a884                   TRAP _DrawString
1262: 4267                   clrw %sp@-
1264: a887                   TRAP _TextFont
1266: 3f3c 000c              movew #12,%sp@-
126a: a88a                   TRAP _TextSize
126c: 4ead 021a              jsr %a5@(538)   ; JT[63] -> CODE5:003e
1270: 4e5e                   unlk %fp
1272: 4e75                   rts
1274: 064c                   .short 0x064c
1276: 6f6e                   bles 0x12e6
1278: 646f                   bccs 0x12e9
127a: 6e00 0854              bgtw 0x1ad0
127e: 7265                   moveq #101,%d1
1280: 6173                   bsrs 0x12f5
1282: 7572                   .short 0x7572
1284: 6500 054c              bcsw 0x17d2
1288: 6576                   bcss 0x1300
128a: 656c                   bcss 0x12f8
128c: 1646                   .short 0x1646
128e: 696e                   bvss 0x12fe
1290: 6420                   bccs 0x12b2
1292: 7468                   moveq #104,%d2
1294: 6520                   bcss 0x12b6
1296: 4869 6464              pea %a1@(25700)
129a: 656e                   bcss 0x130a
129c: 2050                   moveal %a0@,%a0
129e: 6f74                   bles 0x1314
12a0: 696f                   bvss 0x1311
12a2: 6e00 1c53              bgtw 0x2ef7
12a6: 686f                   bvcs 0x1317
12a8: 7473                   moveq #115,%d2
12aa: 204e                   moveal %fp,%a0
12ac: 6f77                   bles 0x1325
12ae: 2048                   moveal %a0,%a0
12b0: 7572                   .short 0x7572
12b2: 7420                   moveq #32,%d2
12b4: 4f74                   .short 0x4f74
12b6: 6865                   bvcs 0x131d
12b8: 7220                   moveq #32,%d1
12ba: 506c 6179              addqw #8,%a4@(24953)
12be: 6572                   bcss 0x1332
12c0: 7300                   .short 0x7300
12c2: 1c53                   .short 0x1c53
12c4: 686f                   bvcs 0x1335
12c6: 7473                   moveq #115,%d2
12c8: 204e                   moveal %fp,%a0
12ca: 6f77                   bles 0x1343
12cc: 2053                   moveal %a3@,%a0
12ce: 7475                   moveq #117,%d2
12d0: 6e20                   bgts 0x12f2
12d2: 4f74                   .short 0x4f74
12d4: 6865                   bvcs 0x133b
12d6: 7220                   moveq #32,%d1
12d8: 506c 6179              addqw #8,%a4@(24953)
12dc: 6572                   bcss 0x1350
12de: 7300                   .short 0x7300
12e0: 0000 0000              orib #0,%d0

; ===== entry JT[76] A5+642 =====
12e4: 4e56 fcf2              linkw %fp,#-782
12e8: 486d a110              pea %a5@(-24304)
12ec: a873                   TRAP _SetPort
12ee: 486e fdf4              pea %fp@(-524)
12f2: 4267                   clrw %sp@-
12f4: 4267                   clrw %sp@-
12f6: 3f3c 0150              movew #336,%sp@-
12fa: 3f3c 0150              movew #336,%sp@-
12fe: a8a7                   TRAP _SetRect
1300: 486e fdf4              pea %fp@(-524)
1304: 486d fff4              pea %a5@(-12)
1308: a8a5                   TRAP _FillRect
130a: 487a 0156              pea %pc@(0x1462)
130e: 486e fdf2              pea %fp@(-526)
1312: a900                   TRAP _GetFNum
1314: 3f2e fdf2              movew %fp@(-526),%sp@-
1318: a887                   TRAP _TextFont
131a: 3f3c 0012              movew #18,%sp@-
131e: a88a                   TRAP _TextSize
1320: 4a2d a401              tstb %a5@(-23551)
1324: 6700 0092              beqw 0x13b8
1328: 4a2d a207              tstb %a5@(-24057)
132c: 6600 006a              bnew 0x1398
1330: 302d a20c              movew %a5@(-24052),%d0
1334: 48c0                   extl %d0
1336: 2f00                   movel %d0,%sp@-
1338: 486e ff00              pea %fp@(-256)
133c: 4ead 0042              jsr %a5@(66)   ; JT[4] -> CODE1:217e
1340: 302d a20c              movew %a5@(-24052),%d0
1344: c1fc 0064              mulsw #100,%d0
1348: 48c0                   extl %d0
134a: 2f00                   movel %d0,%sp@-
134c: 486e fe00              pea %fp@(-512)
1350: 4ead 0042              jsr %a5@(66)   ; JT[4] -> CODE1:217e
1354: 487a 0114              pea %pc@(0x146a)
1358: 486e fcf2              pea %fp@(-782)
135c: 4ead 010a              jsr %a5@(266)   ; JT[29] -> CODE1:00ee
1360: 486e ff00              pea %fp@(-256)
1364: 486e fcf2              pea %fp@(-782)
1368: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
136c: 487a 0110              pea %pc@(0x147e)
1370: 486e fcf2              pea %fp@(-782)
1374: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1378: 486e fe00              pea %fp@(-512)
137c: 486e fcf2              pea %fp@(-782)
1380: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1384: 486e fcf2              pea %fp@(-782)
1388: 486e ff00              pea %fp@(-256)
138c: 3f3c 00ff              movew #255,%sp@-
1390: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:011a
1394: 6000 0012              braw 0x13a8
1398: 487a 00ea              pea %pc@(0x1484)
139c: 486e ff00              pea %fp@(-256)
13a0: 3f3c 00ff              movew #255,%sp@-
13a4: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:011a
13a8: 3f3c 0014              movew #20,%sp@-
13ac: 3f3c 0064              movew #100,%sp@-
13b0: a893                   TRAP _MoveTo
13b2: 486e ff00              pea %fp@(-256)
13b6: a884                   TRAP _DrawString
13b8: 4a2d a427              tstb %a5@(-23513)
13bc: 6700 0092              beqw 0x1450
13c0: 4a2d a206              tstb %a5@(-24058)
13c4: 6600 006a              bnew 0x1430
13c8: 302d a20a              movew %a5@(-24054),%d0
13cc: 48c0                   extl %d0
13ce: 2f00                   movel %d0,%sp@-
13d0: 486e ff00              pea %fp@(-256)
13d4: 4ead 0042              jsr %a5@(66)   ; JT[4] -> CODE1:217e
13d8: 302d a20a              movew %a5@(-24054),%d0
13dc: c1fc 0064              mulsw #100,%d0
13e0: 48c0                   extl %d0
13e2: 2f00                   movel %d0,%sp@-
13e4: 486e fe00              pea %fp@(-512)
13e8: 4ead 0042              jsr %a5@(66)   ; JT[4] -> CODE1:217e
13ec: 487a 00ac              pea %pc@(0x149a)
13f0: 486e fcf2              pea %fp@(-782)
13f4: 4ead 010a              jsr %a5@(266)   ; JT[29] -> CODE1:00ee
13f8: 486e ff00              pea %fp@(-256)
13fc: 486e fcf2              pea %fp@(-782)
1400: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1404: 487a 00a8              pea %pc@(0x14ae)
1408: 486e fcf2              pea %fp@(-782)
140c: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
1410: 486e fe00              pea %fp@(-512)
1414: 486e fcf2              pea %fp@(-782)
1418: 4ead 011a              jsr %a5@(282)   ; JT[31] -> CODE1:0160
141c: 486e fcf2              pea %fp@(-782)
1420: 486e ff00              pea %fp@(-256)
1424: 3f3c 00ff              movew #255,%sp@-
1428: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:011a
142c: 6000 0012              braw 0x1440
1430: 487a 0082              pea %pc@(0x14b4)
1434: 486e ff00              pea %fp@(-256)
1438: 3f3c 00ff              movew #255,%sp@-
143c: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:011a
1440: 3f3c 0014              movew #20,%sp@-
1444: 3f3c 00a0              movew #160,%sp@-
1448: a893                   TRAP _MoveTo
144a: 486e ff00              pea %fp@(-256)
144e: a884                   TRAP _DrawString
1450: 4267                   clrw %sp@-
1452: a887                   TRAP _TextFont
1454: 3f3c 000c              movew #12,%sp@-
1458: a88a                   TRAP _TextSize
145a: 4ead 021a              jsr %a5@(538)   ; JT[63] -> CODE5:003e
145e: 4e5e                   unlk %fp
1460: 4e75                   rts
1462: 064c                   .short 0x064c
1464: 6f6e                   bles 0x14d4
1466: 646f                   bccs 0x14d7
1468: 6e00 1250              bgtw 0x26ba
146c: 6c61                   bges 0x14cf
146e: 7965                   .short 0x7965
1470: 7220                   moveq #32,%d1
1472: 4f6e                   .short 0x4f6e
1474: 6520                   bcss 0x1496
1476: 426f 6e75              clrw %sp@(28277)
147a: 733a                   .short 0x733a
147c: 2000                   movel %d0,%d0
147e: 0578 3130              bchg %d2,0x3130
1482: 303d                   .short 0x303d
1484: 1550 6c61              moveb %a0@,%a2@(27745)
1488: 7965                   .short 0x7965
148a: 7220                   moveq #32,%d1
148c: 4f6e                   .short 0x4f6e
148e: 6520                   bcss 0x14b0
1490: 2d20                   movel %a0@-,%fp@-
1492: 4e6f                   movel %usp,%sp
1494: 2042                   moveal %d2,%a0
1496: 6f6e                   bles 0x1506
1498: 7573                   .short 0x7573
149a: 1250                   .short 0x1250
149c: 6c61                   bges 0x14ff
149e: 7965                   .short 0x7965
14a0: 7220                   moveq #32,%d1
14a2: 5477 6f20 426f         addqw #2,%sp@(426f,%d6:l:8)
14a8: 6e75                   bgts 0x151f
14aa: 733a                   .short 0x733a
14ac: 2000                   movel %d0,%d0
14ae: 0578 3130              bchg %d2,0x3130
14b2: 303d                   .short 0x303d
14b4: 1550 6c61              moveb %a0@,%a2@(27745)
14b8: 7965                   .short 0x7965
14ba: 7220                   moveq #32,%d1
14bc: 5477 6f20 2d20         addqw #2,%sp@(2d20,%d6:l:8)
14c2: 4e6f                   movel %usp,%sp
14c4: 2042                   moveal %d2,%a0
14c6: 6f6e                   bles 0x1536
14c8: 7573                   .short 0x7573
14ca: 0000 0000              orib #0,%d0

; ===== entry JT[92] A5+770 =====
14ce: 4e56 fffe              linkw %fp,#-2
14d2: 486d a110              pea %a5@(-24304)
14d6: a873                   TRAP _SetPort
14d8: 486d a120              pea %a5@(-24288)
14dc: 486d ffec              pea %a5@(-20)
14e0: a8a5                   TRAP _FillRect
14e2: 3f3c 232c              movew #9004,%sp@-
14e6: 3f3c 0150              movew #336,%sp@-
14ea: 3f3c 0014              movew #20,%sp@-
14ee: 4ead 02da              jsr %a5@(730)   ; JT[87] -> CODE5:0962
14f2: 4a2d a401              tstb %a5@(-23551)
14f6: 6700 00d0              beqw 0x15c8
14fa: 102d a3fe              moveb %a5@(-23554),%d0
14fe: 4880                   extw %d0
1500: 0640 2328              addiw #9000,%d0
1504: 3f00                   movew %d0,%sp@-
1506: 3f3c 0150              movew #336,%sp@-
150a: 3f3c 0050              movew #80,%sp@-
150e: 4ead 02da              jsr %a5@(730)   ; JT[87] -> CODE5:0962
1512: 3f3c 232e              movew #9006,%sp@-
1516: 3f3c 0150              movew #336,%sp@-
151a: 3f3c 007d              movew #125,%sp@-
151e: 4ead 02da              jsr %a5@(730)   ; JT[87] -> CODE5:0962
1522: 3f3c 232f              movew #9007,%sp@-
1526: 3f3c 0150              movew #336,%sp@-
152a: 3f3c 0096              movew #150,%sp@-
152e: 4ead 02da              jsr %a5@(730)   ; JT[87] -> CODE5:0962
1532: 2f07                   movel %d7,%sp@-
1534: 7001                   moveq #1,%d0
1536: 3e2d a414              movew %a5@(-23532),%d7
153a: 9e40                   subw %d0,%d7
153c: 6d00 001e              bltw 0x155c
1540: 3d40 fffe              movew %d0,%fp@(-2)
1544: 1f3c 0007              moveb #7,%sp@-
1548: 3f2e fffe              movew %fp@(-2),%sp@-
154c: 3f3c 0001              movew #1,%sp@-
1550: 4ead 028a              jsr %a5@(650)   ; JT[77] -> CODE5:0da6
1554: 526e fffe              addqw #1,%fp@(-2)
1558: 51cf ffea              dbf %d7,0x1544
155c: 2e1f                   movel %sp@+,%d7
155e: 2f07                   movel %d7,%sp@-
1560: 7001                   moveq #1,%d0
1562: 3e2d a416              movew %a5@(-23530),%d7
1566: 9e40                   subw %d0,%d7
1568: 6d00 001e              bltw 0x1588
156c: 3d40 fffe              movew %d0,%fp@(-2)
1570: 1f3c 000a              moveb #10,%sp@-
1574: 3f2e fffe              movew %fp@(-2),%sp@-
1578: 3f3c 0001              movew #1,%sp@-
157c: 4ead 028a              jsr %a5@(650)   ; JT[77] -> CODE5:0da6
1580: 526e fffe              addqw #1,%fp@(-2)
1584: 51cf ffea              dbf %d7,0x1570
1588: 2e1f                   movel %sp@+,%d7
158a: 2f07                   movel %d7,%sp@-
158c: 7001                   moveq #1,%d0
158e: 7e06                   moveq #6,%d7
1590: 9e40                   subw %d0,%d7
1592: 6d00 0032              bltw 0x15c6
1596: 3d40 fffe              movew %d0,%fp@(-2)
159a: 302e fffe              movew %fp@(-2),%d0
159e: 41ed a401              lea %a5@(-23551),%a0
15a2: 4a30 0000              tstb %a0@(0,%d0:w)
15a6: 6700 0016              beqw 0x15be
15aa: 302e fffe              movew %fp@(-2),%d0
15ae: 0640 000a              addiw #10,%d0
15b2: 1f00                   moveb %d0,%sp@-
15b4: 4267                   clrw %sp@-
15b6: 3f3c 0001              movew #1,%sp@-
15ba: 4ead 028a              jsr %a5@(650)   ; JT[77] -> CODE5:0da6
15be: 526e fffe              addqw #1,%fp@(-2)
15c2: 51cf ffd6              dbf %d7,0x159a
15c6: 2e1f                   movel %sp@+,%d7
15c8: 4a2d a427              tstb %a5@(-23513)
15cc: 6700 00d0              beqw 0x169e
15d0: 102d a424              moveb %a5@(-23516),%d0
15d4: 4880                   extw %d0
15d6: 0640 2328              addiw #9000,%d0
15da: 3f00                   movew %d0,%sp@-
15dc: 3f3c 0150              movew #336,%sp@-
15e0: 3f3c 00cd              movew #205,%sp@-
15e4: 4ead 02da              jsr %a5@(730)   ; JT[87] -> CODE5:0962
15e8: 3f3c 232e              movew #9006,%sp@-
15ec: 3f3c 0150              movew #336,%sp@-
15f0: 3f3c 00fa              movew #250,%sp@-
15f4: 4ead 02da              jsr %a5@(730)   ; JT[87] -> CODE5:0962
15f8: 3f3c 232f              movew #9007,%sp@-
15fc: 3f3c 0150              movew #336,%sp@-
1600: 3f3c 0113              movew #275,%sp@-
1604: 4ead 02da              jsr %a5@(730)   ; JT[87] -> CODE5:0962
1608: 2f07                   movel %d7,%sp@-
160a: 7001                   moveq #1,%d0
160c: 3e2d a43a              movew %a5@(-23494),%d7
1610: 9e40                   subw %d0,%d7
1612: 6d00 001e              bltw 0x1632
1616: 3d40 fffe              movew %d0,%fp@(-2)
161a: 1f3c 0007              moveb #7,%sp@-
161e: 3f2e fffe              movew %fp@(-2),%sp@-
1622: 3f3c 0002              movew #2,%sp@-
1626: 4ead 028a              jsr %a5@(650)   ; JT[77] -> CODE5:0da6
162a: 526e fffe              addqw #1,%fp@(-2)
162e: 51cf ffea              dbf %d7,0x161a
1632: 2e1f                   movel %sp@+,%d7
1634: 2f07                   movel %d7,%sp@-
1636: 7001                   moveq #1,%d0
1638: 3e2d a43c              movew %a5@(-23492),%d7
163c: 9e40                   subw %d0,%d7
163e: 6d00 001e              bltw 0x165e
1642: 3d40 fffe              movew %d0,%fp@(-2)
1646: 1f3c 000a              moveb #10,%sp@-
164a: 3f2e fffe              movew %fp@(-2),%sp@-
164e: 3f3c 0002              movew #2,%sp@-
1652: 4ead 028a              jsr %a5@(650)   ; JT[77] -> CODE5:0da6
1656: 526e fffe              addqw #1,%fp@(-2)
165a: 51cf ffea              dbf %d7,0x1646
165e: 2e1f                   movel %sp@+,%d7
1660: 2f07                   movel %d7,%sp@-
1662: 7001                   moveq #1,%d0
1664: 7e06                   moveq #6,%d7
1666: 9e40                   subw %d0,%d7
1668: 6d00 0032              bltw 0x169c
166c: 3d40 fffe              movew %d0,%fp@(-2)
1670: 302e fffe              movew %fp@(-2),%d0
1674: 41ed a427              lea %a5@(-23513),%a0
1678: 4a30 0000              tstb %a0@(0,%d0:w)
167c: 6700 0016              beqw 0x1694
1680: 302e fffe              movew %fp@(-2),%d0
1684: 0640 000a              addiw #10,%d0
1688: 1f00                   moveb %d0,%sp@-
168a: 4267                   clrw %sp@-
168c: 3f3c 0002              movew #2,%sp@-
1690: 4ead 028a              jsr %a5@(650)   ; JT[77] -> CODE5:0da6
1694: 526e fffe              addqw #1,%fp@(-2)
1698: 51cf ffd6              dbf %d7,0x1670
169c: 2e1f                   movel %sp@+,%d7
169e: 4ead 021a              jsr %a5@(538)   ; JT[63] -> CODE5:003e
16a2: 4e5e                   unlk %fp
16a4: 4e75                   rts
16a6: 0000 0000              orib #0,%d0

; ===== entry JT[79] A5+666 =====
16aa: 4e56 fffe              linkw %fp,#-2
16ae: a852                   TRAP _HideCursor
16b0: 3f3c 008a              movew #138,%sp@-
16b4: 31df 0144              movew %sp@+,0x144
16b8: 3f3c ffff              movew #-1,%sp@-
16bc: 4267                   clrw %sp@-
16be: 201f                   movel %sp@+,%d0
16c0: a032                   TRAP _FlushEvents
16c2: 4ead 0302              jsr %a5@(770)   ; JT[92] -> CODE5:14ce
16c6: 4e5e                   unlk %fp
16c8: 4e75                   rts
16ca: 0000 0000              orib #0,%d0

; ===== entry JT[80] A5+674 =====
16ce: 4e56 fffa              linkw %fp,#-6
16d2: 4ead 02ba              jsr %a5@(698)   ; JT[83] -> CODE5:0014
16d6: a853                   TRAP _ShowCursor
16d8: 3f3c ffff              movew #-1,%sp@-
16dc: 4267                   clrw %sp@-
16de: 201f                   movel %sp@+,%d0
16e0: a032                   TRAP _FlushEvents
16e2: 3f3c ffff              movew #-1,%sp@-
16e6: 31df 0144              movew %sp@+,0x144
16ea: 4267                   clrw %sp@-
16ec: a887                   TRAP _TextFont
16ee: a937                   TRAP _DrawMenuBar
16f0: 2d7c 0000 08d0         movel #2256,%fp@(-6)  [+fffa]
16f8: 206e fffa              moveal %fp@(-6),%a0
16fc: 4a90                   tstl %a0@
16fe: 6c00 0008              bgew 0x1708
1702: a853                   TRAP _ShowCursor
1704: 6000 fff2              braw 0x16f8
1708: 4e5e                   unlk %fp
170a: 4e75                   rts
170c: 0000 0000              orib #0,%d0

; ===== entry JT[81] A5+682 =====
1710: 4e56 fffc              linkw %fp,#-4
1714: 486d a110              pea %a5@(-24304)
1718: a873                   TRAP _SetPort
171a: 486d a112              pea %a5@(-24302)
171e: 206d 9fc8              moveal %a5@(-24632),%a0
1722: 4868 0002              pea %a0@(2)
1726: 486d a120              pea %a5@(-24288)
172a: 206d 9fc8              moveal %a5@(-24632),%a0
172e: 4868 0010              pea %a0@(16)
1732: 4267                   clrw %sp@-
1734: 42a7                   clrl %sp@-
1736: a8ec                   TRAP _CopyBits
1738: 4e5e                   unlk %fp
173a: 4e75                   rts