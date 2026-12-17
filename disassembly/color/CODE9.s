; CODE 9  size 3738  MacsBug names: 
0004: 0000 0000              orib #0,%d0

; ===== entry JT[165] A5+1354 =====
0008: 4e56 0000              linkw %fp,#0
000c: 4e5e                   unlk %fp
000e: 4e75                   rts

; ===== entry JT[166] A5+1362 =====
0010: 4e56 fff6              linkw %fp,#-10
0014: 48e7 1020              moveml %d3/%a2,%sp@-
0018: 4a6d a1fa              tstw %a5@(-24070)
001c: 6700 0020              beqw 0x3e
0020: 4a6d a1f8              tstw %a5@(-24072)
0024: 6700 000e              beqw 0x34
0028: 422e 000c              clrb %fp@(12)
002c: 6000 0178              braw 0x1a6
0030: 6000 0008              braw 0x3a
0034: 1d7c 0002 ffff         moveb #2,%fp@(-1)
003a: 6000 00a6              braw 0xe2
003e: 4a6d a1f8              tstw %a5@(-24072)
0042: 6700 000c              beqw 0x50
0046: 1d7c 0001 ffff         moveb #1,%fp@(-1)
004c: 6000 0094              braw 0xe2
0050: 302d a41a              movew %a5@(-23526),%d0
0054: 906d ab08              subw %a5@(-21752),%d0
0058: 5640                   addqw #3,%d0
005a: e348                   lslw #1,%d0
005c: 322e 000a              movew %fp@(10),%d1
0060: 926d ab08              subw %a5@(-21752),%d1
0064: 5641                   addqw #3,%d1
0066: e349                   lslw #1,%d1
0068: 41ed abce              lea %a5@(-21554),%a0
006c: 3430 0000              movew %a0@(0,%d0:w),%d2
0070: 41ed abce              lea %a5@(-21554),%a0
0074: 9470 1000              subw %a0@(0,%d1:w),%d2
0078: 4a42                   tstw %d2
007a: 6a02                   bpls 0x7e
007c: 4442                   negw %d2
007e: 302d a418              movew %a5@(-23528),%d0
0082: 906e 0008              subw %fp@(8),%d0
0086: 4a40                   tstw %d0
0088: 6a02                   bpls 0x8c
008a: 4440                   negw %d0
008c: d440                   addw %d0,%d2
008e: 302d a440              movew %a5@(-23488),%d0
0092: 906d ab08              subw %a5@(-21752),%d0
0096: 5640                   addqw #3,%d0
0098: e348                   lslw #1,%d0
009a: 322e 000a              movew %fp@(10),%d1
009e: 926d ab08              subw %a5@(-21752),%d1
00a2: 5641                   addqw #3,%d1
00a4: e349                   lslw #1,%d1
00a6: 41ed abce              lea %a5@(-21554),%a0
00aa: 3630 0000              movew %a0@(0,%d0:w),%d3
00ae: 41ed abce              lea %a5@(-21554),%a0
00b2: 9670 1000              subw %a0@(0,%d1:w),%d3
00b6: 4a43                   tstw %d3
00b8: 6a02                   bpls 0xbc
00ba: 4443                   negw %d3
00bc: 302d a43e              movew %a5@(-23490),%d0
00c0: 906e 0008              subw %fp@(8),%d0
00c4: 4a40                   tstw %d0
00c6: 6a02                   bpls 0xca
00c8: 4440                   negw %d0
00ca: d640                   addw %d0,%d3
00cc: b443                   cmpw %d3,%d2
00ce: 6c00 000c              bgew 0xdc
00d2: 1d7c 0001 ffff         moveb #1,%fp@(-1)
00d8: 6000 0008              braw 0xe2
00dc: 1d7c 0002 ffff         moveb #2,%fp@(-1)
00e2: 422e fffe              clrb %fp@(-2)
00e6: 102e ffff              moveb %fp@(-1),%d0
00ea: 4880                   extw %d0
00ec: c1fc 0026              mulsw #38,%d0
00f0: 45ed a3d8              lea %a5@(-23592),%a2
00f4: 45f2 0000              lea %a2@(0,%d0:w),%a2
00f8: 302a 001c              movew %a2@(28),%d0
00fc: 906d ab08              subw %a5@(-21752),%d0
0100: 5640                   addqw #3,%d0
0102: e348                   lslw #1,%d0
0104: 322e 000a              movew %fp@(10),%d1
0108: 926d ab08              subw %a5@(-21752),%d1
010c: 5641                   addqw #3,%d1
010e: e349                   lslw #1,%d1
0110: 41ed abce              lea %a5@(-21554),%a0
0114: 3430 0000              movew %a0@(0,%d0:w),%d2
0118: 41ed abce              lea %a5@(-21554),%a0
011c: b470 1000              cmpw %a0@(0,%d1:w),%d2
0120: 6f00 0010              blew 0x132
0124: 102e fffe              moveb %fp@(-2),%d0
0128: 4880                   extw %d0
012a: 0040 0008              oriw #8,%d0
012e: 1d40 fffe              moveb %d0,%fp@(-2)
0132: 302a 001c              movew %a2@(28),%d0
0136: 906d ab08              subw %a5@(-21752),%d0
013a: 5640                   addqw #3,%d0
013c: e348                   lslw #1,%d0
013e: 322e 000a              movew %fp@(10),%d1
0142: 926d ab08              subw %a5@(-21752),%d1
0146: 5641                   addqw #3,%d1
0148: e349                   lslw #1,%d1
014a: 41ed abce              lea %a5@(-21554),%a0
014e: 3430 0000              movew %a0@(0,%d0:w),%d2
0152: 41ed abce              lea %a5@(-21554),%a0
0156: b470 1000              cmpw %a0@(0,%d1:w),%d2
015a: 6c00 0010              bgew 0x16c
015e: 102e fffe              moveb %fp@(-2),%d0
0162: 4880                   extw %d0
0164: 0040 0002              oriw #2,%d0
0168: 1d40 fffe              moveb %d0,%fp@(-2)
016c: 302a 001a              movew %a2@(26),%d0
0170: b06e 0008              cmpw %fp@(8),%d0
0174: 6f00 0010              blew 0x186
0178: 102e fffe              moveb %fp@(-2),%d0
017c: 4880                   extw %d0
017e: 0040 0004              oriw #4,%d0
0182: 1d40 fffe              moveb %d0,%fp@(-2)
0186: 302a 001a              movew %a2@(26),%d0
018a: b06e 0008              cmpw %fp@(8),%d0
018e: 6c00 0010              bgew 0x1a0
0192: 102e fffe              moveb %fp@(-2),%d0
0196: 4880                   extw %d0
0198: 0040 0001              oriw #1,%d0
019c: 1d40 fffe              moveb %d0,%fp@(-2)
01a0: 1d6e fffe 000c         moveb %fp@(-2),%fp@(12)
01a6: 4cdf 0408              moveml %sp@+,%d3/%a2
01aa: 4e5e                   unlk %fp
01ac: 2e9f                   movel %sp@+,%sp@
01ae: 4e75                   rts

; ===== entry JT[167] A5+1370 =====
01b0: 4e56 ffdc              linkw %fp,#-36
01b4: 48e7 0020              moveml %a2,%sp@-
01b8: 302e 000a              movew %fp@(10),%d0
01bc: c1fc 000e              mulsw #14,%d0
01c0: 45ed b0de              lea %a5@(-20258),%a2
01c4: 45f2 0000              lea %a2@(0,%d0:w),%a2
01c8: 102a 0001              moveb %a2@(1),%d0
01cc: 4880                   extw %d0
01ce: 5240                   addqw #1,%d0
01d0: 48c0                   extl %d0
01d2: 81fc 0004              divsw #4,%d0
01d6: 4840                   swap %d0
01d8: 1540 0001              moveb %d0,%a2@(1)
01dc: 4a2e 0008              tstb %fp@(8)
01e0: 6700 000c              beqw 0x1ee
01e4: 156e 0008 0008         moveb %fp@(8),%a2@(8)
01ea: 6000 0008              braw 0x1f4
01ee: 1d6a 0008 0008         moveb %a2@(8),%fp@(8)
01f4: 102e 0008              moveb %fp@(8),%d0
01f8: 4880                   extw %d0
01fa: 3f00                   movew %d0,%sp@-
01fc: 486e ffdc              pea %fp@(-36)
0200: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
0204: 486e ffdc              pea %fp@(-36)
0208: 3f3c 0009              movew #9,%sp@-
020c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
0210: 486e ffdc              pea %fp@(-36)
0214: 3f3c 0003              movew #3,%sp@-
0218: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
021c: 486e ffdc              pea %fp@(-36)
0220: 3f3c 000c              movew #12,%sp@-
0224: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
0228: 486e ffdc              pea %fp@(-36)
022c: 3f3c 0006              movew #6,%sp@-
0230: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
0234: 486e ffdc              pea %fp@(-36)
0238: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
023c: 6700 00e2              beqw 0x320
0240: 102e 0008              moveb %fp@(8),%d0
0244: 4880                   extw %d0
0246: c1fc 000c              mulsw #12,%d0
024a: 322a 0006              movew %a2@(6),%d1
024e: 41ed ae6e              lea %a5@(-20882),%a0
0252: d270 0000              addw %a0@(0,%d0:w),%d1
0256: c3fc 0060              mulsw #96,%d1
025a: 102e 0008              moveb %fp@(8),%d0
025e: 4880                   extw %d0
0260: c1fc 000c              mulsw #12,%d0
0264: 342a 0004              movew %a2@(4),%d2
0268: 41ed ae6c              lea %a5@(-20884),%a0
026c: d470 0000              addw %a0@(0,%d0:w),%d2
0270: d242                   addw %d2,%d1
0272: 7000                   moveq #0,%d0
0274: 41ed d632              lea %a5@(-10702),%a0
0278: 1030 1000              moveb %a0@(0,%d1:w),%d0
027c: 3f00                   movew %d0,%sp@-
027e: 486e ffdc              pea %fp@(-36)
0282: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
0286: 486e ffdc              pea %fp@(-36)
028a: 3f3c 0001              movew #1,%sp@-
028e: 3f3c 00fd              movew #253,%sp@-
0292: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
0296: 486e ffdc              pea %fp@(-36)
029a: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
029e: 6700 0010              beqw 0x2b0
02a2: 102e 0008              moveb %fp@(8),%d0
02a6: 4880                   extw %d0
02a8: 0240 0005              andiw #5,%d0
02ac: 1d40 0008              moveb %d0,%fp@(8)
02b0: 102e 0008              moveb %fp@(8),%d0
02b4: 4880                   extw %d0
02b6: c1fc 000c              mulsw #12,%d0
02ba: 322a 0006              movew %a2@(6),%d1
02be: 41ed ae76              lea %a5@(-20874),%a0
02c2: d270 0000              addw %a0@(0,%d0:w),%d1
02c6: c3fc 0060              mulsw #96,%d1
02ca: 102e 0008              moveb %fp@(8),%d0
02ce: 4880                   extw %d0
02d0: c1fc 000c              mulsw #12,%d0
02d4: 342a 0004              movew %a2@(4),%d2
02d8: 41ed ae74              lea %a5@(-20876),%a0
02dc: d470 0000              addw %a0@(0,%d0:w),%d2
02e0: d242                   addw %d2,%d1
02e2: 7000                   moveq #0,%d0
02e4: 41ed d632              lea %a5@(-10702),%a0
02e8: 1030 1000              moveb %a0@(0,%d1:w),%d0
02ec: 3f00                   movew %d0,%sp@-
02ee: 486e ffdc              pea %fp@(-36)
02f2: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
02f6: 486e ffdc              pea %fp@(-36)
02fa: 3f3c 0001              movew #1,%sp@-
02fe: 3f3c 00fd              movew #253,%sp@-
0302: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
0306: 486e ffdc              pea %fp@(-36)
030a: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
030e: 6700 0010              beqw 0x320
0312: 102e 0008              moveb %fp@(8),%d0
0316: 4880                   extw %d0
0318: 0240 000a              andiw #10,%d0
031c: 1d40 0008              moveb %d0,%fp@(8)
0320: 102e 0008              moveb %fp@(8),%d0
0324: 4880                   extw %d0
0326: c1fc 000c              mulsw #12,%d0
032a: 322a 0006              movew %a2@(6),%d1
032e: 41ed ae6e              lea %a5@(-20882),%a0
0332: d270 0000              addw %a0@(0,%d0:w),%d1
0336: e349                   lslw #1,%d1
0338: 41ed abce              lea %a5@(-21554),%a0
033c: 3030 1000              movew %a0@(0,%d1:w),%d0
0340: c1fc 0060              mulsw #96,%d0
0344: 122e 0008              moveb %fp@(8),%d1
0348: 4881                   extw %d1
034a: c3fc 000c              mulsw #12,%d1
034e: 342a 0004              movew %a2@(4),%d2
0352: 41ed ae6c              lea %a5@(-20884),%a0
0356: d470 1000              addw %a0@(0,%d1:w),%d2
035a: e34a                   lslw #1,%d2
035c: 41ed abce              lea %a5@(-21554),%a0
0360: 3230 2000              movew %a0@(0,%d2:w),%d1
0364: d041                   addw %d1,%d0
0366: 7200                   moveq #0,%d1
0368: 41ed d632              lea %a5@(-10702),%a0
036c: 1230 0000              moveb %a0@(0,%d0:w),%d1
0370: 3d41 fffe              movew %d1,%fp@(-2)
0374: 102e 0008              moveb %fp@(8),%d0
0378: 4880                   extw %d0
037a: c1fc 000c              mulsw #12,%d0
037e: 322a 0006              movew %a2@(6),%d1
0382: 41ed ae72              lea %a5@(-20878),%a0
0386: d270 0000              addw %a0@(0,%d0:w),%d1
038a: e349                   lslw #1,%d1
038c: 41ed abce              lea %a5@(-21554),%a0
0390: 3030 1000              movew %a0@(0,%d1:w),%d0
0394: c1fc 0060              mulsw #96,%d0
0398: 122e 0008              moveb %fp@(8),%d1
039c: 4881                   extw %d1
039e: c3fc 000c              mulsw #12,%d1
03a2: 342a 0004              movew %a2@(4),%d2
03a6: 41ed ae70              lea %a5@(-20880),%a0
03aa: d470 1000              addw %a0@(0,%d1:w),%d2
03ae: e34a                   lslw #1,%d2
03b0: 41ed abce              lea %a5@(-21554),%a0
03b4: 3230 2000              movew %a0@(0,%d2:w),%d1
03b8: d041                   addw %d1,%d0
03ba: 7200                   moveq #0,%d1
03bc: 41ed d632              lea %a5@(-10702),%a0
03c0: 1230 0000              moveb %a0@(0,%d0:w),%d1
03c4: 3d41 fffc              movew %d1,%fp@(-4)
03c8: 302e fffc              movew %fp@(-4),%d0
03cc: b06e fffe              cmpw %fp@(-2),%d0
03d0: 6f00 0008              blew 0x3da
03d4: 3d6e fffc fffe         movew %fp@(-4),%fp@(-2)
03da: 102e 0008              moveb %fp@(8),%d0
03de: 4880                   extw %d0
03e0: c1fc 000c              mulsw #12,%d0
03e4: 322a 0006              movew %a2@(6),%d1
03e8: 41ed ae76              lea %a5@(-20874),%a0
03ec: d270 0000              addw %a0@(0,%d0:w),%d1
03f0: e349                   lslw #1,%d1
03f2: 41ed abce              lea %a5@(-21554),%a0
03f6: 3030 1000              movew %a0@(0,%d1:w),%d0
03fa: c1fc 0060              mulsw #96,%d0
03fe: 122e 0008              moveb %fp@(8),%d1
0402: 4881                   extw %d1
0404: c3fc 000c              mulsw #12,%d1
0408: 342a 0004              movew %a2@(4),%d2
040c: 41ed ae74              lea %a5@(-20876),%a0
0410: d470 1000              addw %a0@(0,%d1:w),%d2
0414: e34a                   lslw #1,%d2
0416: 41ed abce              lea %a5@(-21554),%a0
041a: 3230 2000              movew %a0@(0,%d2:w),%d1
041e: d041                   addw %d1,%d0
0420: 7200                   moveq #0,%d1
0422: 41ed d632              lea %a5@(-10702),%a0
0426: 1230 0000              moveb %a0@(0,%d0:w),%d1
042a: 3d41 fffc              movew %d1,%fp@(-4)
042e: 302e fffc              movew %fp@(-4),%d0
0432: b06e fffe              cmpw %fp@(-2),%d0
0436: 6f00 0008              blew 0x440
043a: 3d6e fffc fffe         movew %fp@(-4),%fp@(-2)
0440: 302e fffe              movew %fp@(-2),%d0
0444: 0c40 0000              cmpiw #0,%d0
0448: 6600 001a              bnew 0x464
044c: 486a 0006              pea %a2@(6)
0450: 486a 0004              pea %a2@(4)
0454: 1f2e 0008              moveb %fp@(8),%sp@-
0458: 3f2e 000a              movew %fp@(10),%sp@-
045c: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE7:0246
0460: 6000 00ec              braw 0x54e
0464: 0c40 00fe              cmpiw #254,%d0
0468: 6700 000a              beqw 0x474
046c: 0c40 00ff              cmpiw #255,%d0
0470: 6600 00dc              bnew 0x54e
0474: 1012                   moveb %a2@,%d0
0476: 0c00 0001              cmpib #1,%d0
047a: 6600 0066              bnew 0x4e2
047e: 302e fffe              movew %fp@(-2),%d0
0482: 0440 00fd              subiw #253,%d0
0486: 3f00                   movew %d0,%sp@-
0488: 302a 0002              movew %a2@(2),%d0
048c: c1fc 000a              mulsw #10,%d0
0490: 3f00                   movew %d0,%sp@-
0492: 3f2a 0002              movew %a2@(2),%sp@-
0496: 4ead 0432              jsr %a5@(1074)   ; JT[130] -> CODE7:123a
049a: 3f2e 000a              movew %fp@(10),%sp@-
049e: 4ead 0462              jsr %a5@(1122)   ; JT[136] -> CODE7:1834
04a2: 302e fffe              movew %fp@(-2),%d0
04a6: 0440 00fd              subiw #253,%d0
04aa: c1fc 0026              mulsw #38,%d0
04ae: 322e fffe              movew %fp@(-2),%d1
04b2: 0441 00fd              subiw #253,%d1
04b6: c3fc 0026              mulsw #38,%d1
04ba: 41ed a3fa              lea %a5@(-23558),%a0
04be: 2430 1000              movel %a0@(0,%d1:w),%d2
04c2: 0682 0000 000a         addil #10,%d2
04c8: 43ed a3fa              lea %a5@(-23558),%a1
04cc: 2382 0000              movel %d2,%a1@(0,%d0:w)
04d0: 3f3c 0004              movew #4,%sp@-
04d4: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
04d8: 3b7c 0200 a1f6         movew #512,%a5@(-24074)
04de: 6000 006e              braw 0x54e
04e2: 0c00 0002              cmpib #2,%d0
04e6: 6700 0012              beqw 0x4fa
04ea: 0c00 0005              cmpib #5,%d0
04ee: 6700 000a              beqw 0x4fa
04f2: 0c00 0003              cmpib #3,%d0
04f6: 6600 0012              bnew 0x50a
04fa: 157c 0005 0001         moveb #5,%a2@(1)
0500: 157c 0003 0009         moveb #3,%a2@(9)
0506: 6000 0046              braw 0x54e
050a: 0c00 0006              cmpib #6,%d0
050e: 6600 003e              bnew 0x54e
0512: 302e fffe              movew %fp@(-2),%d0
0516: 0440 00fd              subiw #253,%d0
051a: 3f00                   movew %d0,%sp@-
051c: 3f3c 0008              movew #8,%sp@-
0520: 4267                   clrw %sp@-
0522: 4ead 0432              jsr %a5@(1074)   ; JT[130] -> CODE7:123a
0526: 302a 0002              movew %a2@(2),%d0
052a: 5140                   subqw #8,%d0
052c: 3540 0002              movew %d0,%a2@(2)
0530: 4a6a 0002              tstw %a2@(2)
0534: 6e00 000a              bgtw 0x540
0538: 3f2e 000a              movew %fp@(10),%sp@-
053c: 4ead 0462              jsr %a5@(1122)   ; JT[136] -> CODE7:1834
0540: 3f3c 000b              movew #11,%sp@-
0544: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
0548: 3b7c 0200 a1f6         movew #512,%a5@(-24074)
054e: 4cdf 0400              moveml %sp@+,%a2
0552: 4e5e                   unlk %fp
0554: 2e9f                   movel %sp@+,%sp@
0556: 4e75                   rts

; ===== entry JT[168] A5+1378 =====
0558: 4e56 ffdc              linkw %fp,#-36
055c: 48e7 0020              moveml %a2,%sp@-
0560: 302e 000a              movew %fp@(10),%d0
0564: c1fc 000e              mulsw #14,%d0
0568: 45ed b0de              lea %a5@(-20258),%a2
056c: 45f2 0000              lea %a2@(0,%d0:w),%a2
0570: 102e 0008              moveb %fp@(8),%d0
0574: 4880                   extw %d0
0576: e748                   lslw #3,%d0
0578: 41ed bd2e              lea %a5@(-17106),%a0
057c: 1d70 0000 0008         moveb %a0@(0,%d0:w),%fp@(8)
0582: 4a2e 0008              tstb %fp@(8)
0586: 6700 000c              beqw 0x594
058a: 156e 0008 0008         moveb %fp@(8),%a2@(8)
0590: 6000 0008              braw 0x59a
0594: 1d6a 0008 0008         moveb %a2@(8),%fp@(8)
059a: 102a 0001              moveb %a2@(1),%d0
059e: 4880                   extw %d0
05a0: 5240                   addqw #1,%d0
05a2: 48c0                   extl %d0
05a4: 81fc 0004              divsw #4,%d0
05a8: 4840                   swap %d0
05aa: 1540 0001              moveb %d0,%a2@(1)
05ae: 102e 0008              moveb %fp@(8),%d0
05b2: 4880                   extw %d0
05b4: 3f00                   movew %d0,%sp@-
05b6: 486e ffdc              pea %fp@(-36)
05ba: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
05be: 486e ffdc              pea %fp@(-36)
05c2: 3f3c 0009              movew #9,%sp@-
05c6: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
05ca: 486e ffdc              pea %fp@(-36)
05ce: 3f3c 0003              movew #3,%sp@-
05d2: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
05d6: 486e ffdc              pea %fp@(-36)
05da: 3f3c 000c              movew #12,%sp@-
05de: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
05e2: 486e ffdc              pea %fp@(-36)
05e6: 3f3c 0006              movew #6,%sp@-
05ea: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
05ee: 486e ffdc              pea %fp@(-36)
05f2: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
05f6: 6700 00e2              beqw 0x6da
05fa: 102e 0008              moveb %fp@(8),%d0
05fe: 4880                   extw %d0
0600: c1fc 000c              mulsw #12,%d0
0604: 322a 0006              movew %a2@(6),%d1
0608: 41ed ae6e              lea %a5@(-20882),%a0
060c: d270 0000              addw %a0@(0,%d0:w),%d1
0610: c3fc 0060              mulsw #96,%d1
0614: 102e 0008              moveb %fp@(8),%d0
0618: 4880                   extw %d0
061a: c1fc 000c              mulsw #12,%d0
061e: 342a 0004              movew %a2@(4),%d2
0622: 41ed ae6c              lea %a5@(-20884),%a0
0626: d470 0000              addw %a0@(0,%d0:w),%d2
062a: d242                   addw %d2,%d1
062c: 7000                   moveq #0,%d0
062e: 41ed d632              lea %a5@(-10702),%a0
0632: 1030 1000              moveb %a0@(0,%d1:w),%d0
0636: 3f00                   movew %d0,%sp@-
0638: 486e ffdc              pea %fp@(-36)
063c: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
0640: 486e ffdc              pea %fp@(-36)
0644: 3f3c 0001              movew #1,%sp@-
0648: 3f3c 00fd              movew #253,%sp@-
064c: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
0650: 486e ffdc              pea %fp@(-36)
0654: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
0658: 6700 0010              beqw 0x66a
065c: 102e 0008              moveb %fp@(8),%d0
0660: 4880                   extw %d0
0662: 0240 0005              andiw #5,%d0
0666: 1d40 0008              moveb %d0,%fp@(8)
066a: 102e 0008              moveb %fp@(8),%d0
066e: 4880                   extw %d0
0670: c1fc 000c              mulsw #12,%d0
0674: 322a 0006              movew %a2@(6),%d1
0678: 41ed ae76              lea %a5@(-20874),%a0
067c: d270 0000              addw %a0@(0,%d0:w),%d1
0680: c3fc 0060              mulsw #96,%d1
0684: 102e 0008              moveb %fp@(8),%d0
0688: 4880                   extw %d0
068a: c1fc 000c              mulsw #12,%d0
068e: 342a 0004              movew %a2@(4),%d2
0692: 41ed ae74              lea %a5@(-20876),%a0
0696: d470 0000              addw %a0@(0,%d0:w),%d2
069a: d242                   addw %d2,%d1
069c: 7000                   moveq #0,%d0
069e: 41ed d632              lea %a5@(-10702),%a0
06a2: 1030 1000              moveb %a0@(0,%d1:w),%d0
06a6: 3f00                   movew %d0,%sp@-
06a8: 486e ffdc              pea %fp@(-36)
06ac: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
06b0: 486e ffdc              pea %fp@(-36)
06b4: 3f3c 0001              movew #1,%sp@-
06b8: 3f3c 00fd              movew #253,%sp@-
06bc: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
06c0: 486e ffdc              pea %fp@(-36)
06c4: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
06c8: 6700 0010              beqw 0x6da
06cc: 102e 0008              moveb %fp@(8),%d0
06d0: 4880                   extw %d0
06d2: 0240 000a              andiw #10,%d0
06d6: 1d40 0008              moveb %d0,%fp@(8)
06da: 102e 0008              moveb %fp@(8),%d0
06de: 4880                   extw %d0
06e0: c1fc 000c              mulsw #12,%d0
06e4: 322a 0006              movew %a2@(6),%d1
06e8: 41ed ae6e              lea %a5@(-20882),%a0
06ec: d270 0000              addw %a0@(0,%d0:w),%d1
06f0: e349                   lslw #1,%d1
06f2: 41ed abce              lea %a5@(-21554),%a0
06f6: 3030 1000              movew %a0@(0,%d1:w),%d0
06fa: c1fc 0060              mulsw #96,%d0
06fe: 122e 0008              moveb %fp@(8),%d1
0702: 4881                   extw %d1
0704: c3fc 000c              mulsw #12,%d1
0708: 342a 0004              movew %a2@(4),%d2
070c: 41ed ae6c              lea %a5@(-20884),%a0
0710: d470 1000              addw %a0@(0,%d1:w),%d2
0714: e34a                   lslw #1,%d2
0716: 41ed abce              lea %a5@(-21554),%a0
071a: 3230 2000              movew %a0@(0,%d2:w),%d1
071e: d041                   addw %d1,%d0
0720: 7200                   moveq #0,%d1
0722: 41ed d632              lea %a5@(-10702),%a0
0726: 1230 0000              moveb %a0@(0,%d0:w),%d1
072a: 3d41 fffe              movew %d1,%fp@(-2)
072e: 102e 0008              moveb %fp@(8),%d0
0732: 4880                   extw %d0
0734: c1fc 000c              mulsw #12,%d0
0738: 322a 0006              movew %a2@(6),%d1
073c: 41ed ae72              lea %a5@(-20878),%a0
0740: d270 0000              addw %a0@(0,%d0:w),%d1
0744: e349                   lslw #1,%d1
0746: 41ed abce              lea %a5@(-21554),%a0
074a: 3030 1000              movew %a0@(0,%d1:w),%d0
074e: c1fc 0060              mulsw #96,%d0
0752: 122e 0008              moveb %fp@(8),%d1
0756: 4881                   extw %d1
0758: c3fc 000c              mulsw #12,%d1
075c: 342a 0004              movew %a2@(4),%d2
0760: 41ed ae70              lea %a5@(-20880),%a0
0764: d470 1000              addw %a0@(0,%d1:w),%d2
0768: e34a                   lslw #1,%d2
076a: 41ed abce              lea %a5@(-21554),%a0
076e: 3230 2000              movew %a0@(0,%d2:w),%d1
0772: d041                   addw %d1,%d0
0774: 7200                   moveq #0,%d1
0776: 41ed d632              lea %a5@(-10702),%a0
077a: 1230 0000              moveb %a0@(0,%d0:w),%d1
077e: 3d41 fffc              movew %d1,%fp@(-4)
0782: 302e fffc              movew %fp@(-4),%d0
0786: b06e fffe              cmpw %fp@(-2),%d0
078a: 6f00 0008              blew 0x794
078e: 3d6e fffc fffe         movew %fp@(-4),%fp@(-2)
0794: 102e 0008              moveb %fp@(8),%d0
0798: 4880                   extw %d0
079a: c1fc 000c              mulsw #12,%d0
079e: 322a 0006              movew %a2@(6),%d1
07a2: 41ed ae76              lea %a5@(-20874),%a0
07a6: d270 0000              addw %a0@(0,%d0:w),%d1
07aa: e349                   lslw #1,%d1
07ac: 41ed abce              lea %a5@(-21554),%a0
07b0: 3030 1000              movew %a0@(0,%d1:w),%d0
07b4: c1fc 0060              mulsw #96,%d0
07b8: 122e 0008              moveb %fp@(8),%d1
07bc: 4881                   extw %d1
07be: c3fc 000c              mulsw #12,%d1
07c2: 342a 0004              movew %a2@(4),%d2
07c6: 41ed ae74              lea %a5@(-20876),%a0
07ca: d470 1000              addw %a0@(0,%d1:w),%d2
07ce: e34a                   lslw #1,%d2
07d0: 41ed abce              lea %a5@(-21554),%a0
07d4: 3230 2000              movew %a0@(0,%d2:w),%d1
07d8: d041                   addw %d1,%d0
07da: 7200                   moveq #0,%d1
07dc: 41ed d632              lea %a5@(-10702),%a0
07e0: 1230 0000              moveb %a0@(0,%d0:w),%d1
07e4: 3d41 fffc              movew %d1,%fp@(-4)
07e8: 302e fffc              movew %fp@(-4),%d0
07ec: b06e fffe              cmpw %fp@(-2),%d0
07f0: 6f00 0008              blew 0x7fa
07f4: 3d6e fffc fffe         movew %fp@(-4),%fp@(-2)
07fa: 4a6e fffe              tstw %fp@(-2)
07fe: 6600 0016              bnew 0x816
0802: 486a 0006              pea %a2@(6)
0806: 486a 0004              pea %a2@(4)
080a: 1f2e 0008              moveb %fp@(8),%sp@-
080e: 3f2e 000a              movew %fp@(10),%sp@-
0812: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE7:0246
0816: 4cdf 0400              moveml %sp@+,%a2
081a: 4e5e                   unlk %fp
081c: 2e9f                   movel %sp@+,%sp@
081e: 4e75                   rts

; ===== entry JT[164] A5+1346 =====
0820: 4e56 ffc2              linkw %fp,#-62
0824: 48e7 1020              moveml %d3/%a2,%sp@-
0828: 422e ffe6              clrb %fp@(-26)
082c: 3d7c 0003 ffe2         movew #3,%fp@(-30)
0832: 0c6d 000f a1f2         cmpiw #15,%a5@(-24078)
0838: 6c00 000c              bgew 0x846
083c: 1d7c 0001 ffe6         moveb #1,%fp@(-26)
0842: 6000 0012              braw 0x856
0846: 0c6d 001e a1f2         cmpiw #30,%a5@(-24078)
084c: 6c00 0008              bgew 0x856
0850: 3d7c 0001 ffe2         movew #1,%fp@(-30)
0856: 302e ffe2              movew %fp@(-30),%d0
085a: 48c0                   extl %d0
085c: c0ad ab00              andl %a5@(-21760),%d0
0860: 3d40 ffe4              movew %d0,%fp@(-28)
0864: 426d a1f2              clrw %a5@(-24078)
0868: 2f07                   movel %d7,%sp@-
086a: 7020                   moveq #32,%d0
086c: 3e3c 00e0              movew #224,%d7
0870: 9e40                   subw %d0,%d7
0872: 6d00 061c              bltw 0xe90
0876: 3d40 ffec              movew %d0,%fp@(-20)
087a: 302e ffec              movew %fp@(-20),%d0
087e: c1fc 000e              mulsw #14,%d0
0882: 45ed b0de              lea %a5@(-20258),%a2
0886: 45f2 0000              lea %a2@(0,%d0:w),%a2
088a: 1012                   moveb %a2@,%d0
088c: 4880                   extw %d0
088e: 3f00                   movew %d0,%sp@-
0890: 486e ffc2              pea %fp@(-62)
0894: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
0898: 486e ffc2              pea %fp@(-62)
089c: 3f3c 0001              movew #1,%sp@-
08a0: 3f3c 0006              movew #6,%sp@-
08a4: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
08a8: 486e ffc2              pea %fp@(-62)
08ac: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
08b0: 6700 05d6              beqw 0xe88
08b4: 302a 0006              movew %a2@(6),%d0
08b8: 906d ab08              subw %a5@(-21752),%d0
08bc: 5640                   addqw #3,%d0
08be: e348                   lslw #1,%d0
08c0: 41ed abce              lea %a5@(-21554),%a0
08c4: 0c70 002c 0000         cmpiw #44,%a0@(0,%d0:w)
08ca: 5dc0                   slt %d0
08cc: 4400                   negb %d0
08ce: 322a 0004              movew %a2@(4),%d1
08d2: 926d ab06              subw %a5@(-21754),%d1
08d6: 5441                   addqw #2,%d1
08d8: e349                   lslw #1,%d1
08da: 41ed abce              lea %a5@(-21554),%a0
08de: 0c70 002c 1000         cmpiw #44,%a0@(0,%d1:w)
08e4: 5dc1                   slt %d1
08e6: 4401                   negb %d1
08e8: c001                   andb %d1,%d0
08ea: 6700 059c              beqw 0xe88
08ee: 302d a1f2              movew %a5@(-24078),%d0
08f2: 5240                   addqw #1,%d0
08f4: 3b40 a1f2              movew %d0,%a5@(-24078)
08f8: 302e ffec              movew %fp@(-20),%d0
08fc: c06e ffe2              andw %fp@(-30),%d0
0900: b06e ffe4              cmpw %fp@(-28),%d0
0904: 57c0                   seq %d0
0906: 4400                   negb %d0
0908: 802e ffe6              orb %fp@(-26),%d0
090c: 6700 057a              beqw 0xe88
0910: 102a 0009              moveb %a2@(9),%d0
0914: 0c00 0002              cmpib #2,%d0
0918: 6600 01e6              bnew 0xb00
091c: 1012                   moveb %a2@,%d0
091e: 0c00 0003              cmpib #3,%d0
0922: 6600 004a              bnew 0x96e
0926: 558f                   subql #2,%sp
0928: 3f2a 0006              movew %a2@(6),%sp@-
092c: 3f2a 0004              movew %a2@(4),%sp@-
0930: 4ead 0412              jsr %a5@(1042)   ; JT[126] -> CODE7:0014
0934: 101f                   moveb %sp@+,%d0
0936: 558f                   subql #2,%sp
0938: 2600                   movel %d0,%d3
093a: a861                   TRAP _Random
093c: 301f                   movew %sp@+,%d0
093e: 0240 0003              andiw #3,%d0
0942: 4a40                   tstw %d0
0944: 57c0                   seq %d0
0946: 4400                   negb %d0
0948: c600                   andb %d0,%d3
094a: 6700 001e              beqw 0x96a
094e: 3f2a 0006              movew %a2@(6),%sp@-
0952: 3f2a 0004              movew %a2@(4),%sp@-
0956: 3f2e ffec              movew %fp@(-20),%sp@-
095a: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
095e: 157c 0001 0001         moveb #1,%a2@(1)
0964: 157c 0001 0009         moveb #1,%a2@(9)
096a: 6000 0190              braw 0xafc
096e: 0c00 0004              cmpib #4,%d0
0972: 6600 0124              bnew 0xa98
0976: 4a6d a1fa              tstw %a5@(-24070)
097a: 6700 001c              beqw 0x998
097e: 4a6d a1f8              tstw %a5@(-24072)
0982: 6700 000a              beqw 0x98e
0986: 426e ffea              clrw %fp@(-22)
098a: 6000 0008              braw 0x994
098e: 3d7c 0002 ffea         movew #2,%fp@(-22)
0994: 6000 009e              braw 0xa34
0998: 4a6d a1f8              tstw %a5@(-24072)
099c: 6700 000c              beqw 0x9aa
09a0: 3d7c 0001 ffea         movew #1,%fp@(-22)
09a6: 6000 008c              braw 0xa34
09aa: 302d a41a              movew %a5@(-23526),%d0
09ae: 906d ab08              subw %a5@(-21752),%d0
09b2: e348                   lslw #1,%d0
09b4: 322a 0006              movew %a2@(6),%d1
09b8: 926d ab08              subw %a5@(-21752),%d1
09bc: e349                   lslw #1,%d1
09be: 41ed abce              lea %a5@(-21554),%a0
09c2: 3430 0000              movew %a0@(0,%d0:w),%d2
09c6: 41ed abce              lea %a5@(-21554),%a0
09ca: 9470 1000              subw %a0@(0,%d1:w),%d2
09ce: 4a42                   tstw %d2
09d0: 6a02                   bpls 0x9d4
09d2: 4442                   negw %d2
09d4: 302d a418              movew %a5@(-23528),%d0
09d8: 906a 0004              subw %a2@(4),%d0
09dc: 4a40                   tstw %d0
09de: 6a02                   bpls 0x9e2
09e0: 4440                   negw %d0
09e2: d440                   addw %d0,%d2
09e4: 302d a440              movew %a5@(-23488),%d0
09e8: 906d ab08              subw %a5@(-21752),%d0
09ec: e348                   lslw #1,%d0
09ee: 322a 0006              movew %a2@(6),%d1
09f2: 926d ab08              subw %a5@(-21752),%d1
09f6: e349                   lslw #1,%d1
09f8: 41ed abce              lea %a5@(-21554),%a0
09fc: 3630 0000              movew %a0@(0,%d0:w),%d3
0a00: 41ed abce              lea %a5@(-21554),%a0
0a04: 9670 1000              subw %a0@(0,%d1:w),%d3
0a08: 4a43                   tstw %d3
0a0a: 6a02                   bpls 0xa0e
0a0c: 4443                   negw %d3
0a0e: 302d a43e              movew %a5@(-23490),%d0
0a12: 906a 0004              subw %a2@(4),%d0
0a16: 4a40                   tstw %d0
0a18: 6a02                   bpls 0xa1c
0a1a: 4440                   negw %d0
0a1c: d640                   addw %d0,%d3
0a1e: b443                   cmpw %d3,%d2
0a20: 6c00 000c              bgew 0xa2e
0a24: 3d7c 0001 ffea         movew #1,%fp@(-22)
0a2a: 6000 0008              braw 0xa34
0a2e: 3d7c 0002 ffea         movew #2,%fp@(-22)
0a34: 0c6e 0001 ffea         cmpiw #1,%fp@(-22)
0a3a: 6600 001a              bnew 0xa56
0a3e: 3f2a 0006              movew %a2@(6),%sp@-
0a42: 3f2a 0004              movew %a2@(4),%sp@-
0a46: 1f3c 0006              moveb #6,%sp@-
0a4a: 1f3c 0001              moveb #1,%sp@-
0a4e: 2f2d a418              movel %a5@(-23528),%sp@-
0a52: 4ead 043a              jsr %a5@(1082)   ; JT[131] -> CODE7:133a
0a56: 0c6e 0002 ffea         cmpiw #2,%fp@(-22)
0a5c: 6600 001a              bnew 0xa78
0a60: 3f2a 0006              movew %a2@(6),%sp@-
0a64: 3f2a 0004              movew %a2@(4),%sp@-
0a68: 1f3c 0006              moveb #6,%sp@-
0a6c: 1f3c 0001              moveb #1,%sp@-
0a70: 2f2d a43e              movel %a5@(-23490),%sp@-
0a74: 4ead 043a              jsr %a5@(1082)   ; JT[131] -> CODE7:133a
0a78: 157c 0001 0001         moveb #1,%a2@(1)
0a7e: 157c 0001 0009         moveb #1,%a2@(9)
0a84: 4a6e ffea              tstw %fp@(-22)
0a88: 6700 000a              beqw 0xa94
0a8c: 3f3c 000a              movew #10,%sp@-
0a90: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
0a94: 6000 0066              braw 0xafc
0a98: 0c00 0005              cmpib #5,%d0
0a9c: 6600 005e              bnew 0xafc
0aa0: 102a 0008              moveb %a2@(8),%d0
0aa4: 4880                   extw %d0
0aa6: e548                   lslw #2,%d0
0aa8: 41ed af0a              lea %a5@(-20726),%a0
0aac: 3230 0000              movew %a0@(0,%d0:w),%d1
0ab0: e349                   lslw #1,%d1
0ab2: d26a 0006              addw %a2@(6),%d1
0ab6: e349                   lslw #1,%d1
0ab8: 41ed abce              lea %a5@(-21554),%a0
0abc: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
0ac0: 102a 0008              moveb %a2@(8),%d0
0ac4: 4880                   extw %d0
0ac6: e548                   lslw #2,%d0
0ac8: 41ed af08              lea %a5@(-20728),%a0
0acc: 3230 0000              movew %a0@(0,%d0:w),%d1
0ad0: e349                   lslw #1,%d1
0ad2: d26a 0004              addw %a2@(4),%d1
0ad6: e349                   lslw #1,%d1
0ad8: 41ed abce              lea %a5@(-21554),%a0
0adc: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
0ae0: 1f3c 0005              moveb #5,%sp@-
0ae4: 1f2a 0008              moveb %a2@(8),%sp@-
0ae8: 2f2a 0004              movel %a2@(4),%sp@-
0aec: 4ead 043a              jsr %a5@(1082)   ; JT[131] -> CODE7:133a
0af0: 157c 0001 0001         moveb #1,%a2@(1)
0af6: 157c 0001 0009         moveb #1,%a2@(9)
0afc: 6000 038a              braw 0xe88
0b00: 0c00 0003              cmpib #3,%d0
0b04: 6600 0166              bnew 0xc6c
0b08: 102a 0008              moveb %a2@(8),%d0
0b0c: 4880                   extw %d0
0b0e: c1fc 000c              mulsw #12,%d0
0b12: 322a 0006              movew %a2@(6),%d1
0b16: 41ed ae6e              lea %a5@(-20882),%a0
0b1a: d270 0000              addw %a0@(0,%d0:w),%d1
0b1e: e349                   lslw #1,%d1
0b20: 41ed abce              lea %a5@(-21554),%a0
0b24: 3030 1000              movew %a0@(0,%d1:w),%d0
0b28: c1fc 0060              mulsw #96,%d0
0b2c: 122a 0008              moveb %a2@(8),%d1
0b30: 4881                   extw %d1
0b32: c3fc 000c              mulsw #12,%d1
0b36: 342a 0004              movew %a2@(4),%d2
0b3a: 41ed ae6c              lea %a5@(-20884),%a0
0b3e: d470 1000              addw %a0@(0,%d1:w),%d2
0b42: e34a                   lslw #1,%d2
0b44: 41ed abce              lea %a5@(-21554),%a0
0b48: 3230 2000              movew %a0@(0,%d2:w),%d1
0b4c: d041                   addw %d1,%d0
0b4e: 7200                   moveq #0,%d1
0b50: 41ed d632              lea %a5@(-10702),%a0
0b54: 1230 0000              moveb %a0@(0,%d0:w),%d1
0b58: 3d41 ffea              movew %d1,%fp@(-22)
0b5c: 102a 0008              moveb %a2@(8),%d0
0b60: 4880                   extw %d0
0b62: c1fc 000c              mulsw #12,%d0
0b66: 322a 0006              movew %a2@(6),%d1
0b6a: 41ed ae72              lea %a5@(-20878),%a0
0b6e: d270 0000              addw %a0@(0,%d0:w),%d1
0b72: e349                   lslw #1,%d1
0b74: 41ed abce              lea %a5@(-21554),%a0
0b78: 3030 1000              movew %a0@(0,%d1:w),%d0
0b7c: c1fc 0060              mulsw #96,%d0
0b80: 122a 0008              moveb %a2@(8),%d1
0b84: 4881                   extw %d1
0b86: c3fc 000c              mulsw #12,%d1
0b8a: 342a 0004              movew %a2@(4),%d2
0b8e: 41ed ae70              lea %a5@(-20880),%a0
0b92: d470 1000              addw %a0@(0,%d1:w),%d2
0b96: e34a                   lslw #1,%d2
0b98: 41ed abce              lea %a5@(-21554),%a0
0b9c: 3230 2000              movew %a0@(0,%d2:w),%d1
0ba0: d041                   addw %d1,%d0
0ba2: 7200                   moveq #0,%d1
0ba4: 41ed d632              lea %a5@(-10702),%a0
0ba8: 1230 0000              moveb %a0@(0,%d0:w),%d1
0bac: 3d41 ffe8              movew %d1,%fp@(-24)
0bb0: 302e ffe8              movew %fp@(-24),%d0
0bb4: b06e ffea              cmpw %fp@(-22),%d0
0bb8: 6f00 0008              blew 0xbc2
0bbc: 3d6e ffe8 ffea         movew %fp@(-24),%fp@(-22)
0bc2: 102a 0008              moveb %a2@(8),%d0
0bc6: 4880                   extw %d0
0bc8: c1fc 000c              mulsw #12,%d0
0bcc: 322a 0006              movew %a2@(6),%d1
0bd0: 41ed ae76              lea %a5@(-20874),%a0
0bd4: d270 0000              addw %a0@(0,%d0:w),%d1
0bd8: e349                   lslw #1,%d1
0bda: 41ed abce              lea %a5@(-21554),%a0
0bde: 3030 1000              movew %a0@(0,%d1:w),%d0
0be2: c1fc 0060              mulsw #96,%d0
0be6: 122a 0008              moveb %a2@(8),%d1
0bea: 4881                   extw %d1
0bec: c3fc 000c              mulsw #12,%d1
0bf0: 342a 0004              movew %a2@(4),%d2
0bf4: 41ed ae74              lea %a5@(-20876),%a0
0bf8: d470 1000              addw %a0@(0,%d1:w),%d2
0bfc: e34a                   lslw #1,%d2
0bfe: 41ed abce              lea %a5@(-21554),%a0
0c02: 3230 2000              movew %a0@(0,%d2:w),%d1
0c06: d041                   addw %d1,%d0
0c08: 7200                   moveq #0,%d1
0c0a: 41ed d632              lea %a5@(-10702),%a0
0c0e: 1230 0000              moveb %a0@(0,%d0:w),%d1
0c12: 3d41 ffe8              movew %d1,%fp@(-24)
0c16: 302e ffe8              movew %fp@(-24),%d0
0c1a: b06e ffea              cmpw %fp@(-22),%d0
0c1e: 6f00 0008              blew 0xc28
0c22: 3d6e ffe8 ffea         movew %fp@(-24),%fp@(-22)
0c28: 0c6e 00fd ffea         cmpiw #253,%fp@(-22)
0c2e: 6f00 002c              blew 0xc5c
0c32: 302e ffea              movew %fp@(-22),%d0
0c36: 0440 00fd              subiw #253,%d0
0c3a: 3f00                   movew %d0,%sp@-
0c3c: 302a 0002              movew %a2@(2),%d0
0c40: c1fc 0005              mulsw #5,%d0
0c44: 3f00                   movew %d0,%sp@-
0c46: 3f2a 0002              movew %a2@(2),%sp@-
0c4a: 4ead 0432              jsr %a5@(1074)   ; JT[130] -> CODE7:123a
0c4e: 3f3c 0003              movew #3,%sp@-
0c52: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
0c56: 3b7c 0200 a1f6         movew #512,%a5@(-24074)
0c5c: 157c 0001 0001         moveb #1,%a2@(1)
0c62: 157c 0001 0009         moveb #1,%a2@(9)
0c68: 6000 021e              braw 0xe88
0c6c: 0c00 0001              cmpib #1,%d0
0c70: 6600 0216              bnew 0xe88
0c74: 1012                   moveb %a2@,%d0
0c76: 0c00 0004              cmpib #4,%d0
0c7a: 6600 007e              bnew 0xcfa
0c7e: 558f                   subql #2,%sp
0c80: a861                   TRAP _Random
0c82: 301f                   movew %sp@+,%d0
0c84: 0240 0007              andiw #7,%d0
0c88: 0c40 0000              cmpiw #0,%d0
0c8c: 6600 0012              bnew 0xca0
0c90: 157c 0004 0001         moveb #4,%a2@(1)
0c96: 157c 0002 0009         moveb #2,%a2@(9)
0c9c: 6000 0058              braw 0xcf6
0ca0: 0c40 0001              cmpiw #1,%d0
0ca4: 6d00 0024              bltw 0xcca
0ca8: 0c40 0006              cmpiw #6,%d0
0cac: 6e00 001c              bgtw 0xcca
0cb0: 3f2e ffec              movew %fp@(-20),%sp@-
0cb4: 558f                   subql #2,%sp
0cb6: 3f2a 0006              movew %a2@(6),%sp@-
0cba: 3f2a 0004              movew %a2@(4),%sp@-
0cbe: 4ead 0552              jsr %a5@(1362)   ; JT[166] -> CODE9:0010
0cc2: 4ead 0562              jsr %a5@(1378)   ; JT[168] -> CODE9:0558
0cc6: 6000 002e              braw 0xcf6
0cca: 0c40 0007              cmpiw #7,%d0
0cce: 6600 0026              bnew 0xcf6
0cd2: 3f2e ffec              movew %fp@(-20),%sp@-
0cd6: 558f                   subql #2,%sp
0cd8: 3f2a 0006              movew %a2@(6),%sp@-
0cdc: 3f2a 0004              movew %a2@(4),%sp@-
0ce0: 4ead 0552              jsr %a5@(1362)   ; JT[166] -> CODE9:0010
0ce4: 101f                   moveb %sp@+,%d0
0ce6: 4880                   extw %d0
0ce8: 558f                   subql #2,%sp
0cea: 2600                   movel %d0,%d3
0cec: a861                   TRAP _Random
0cee: c65f                   andw %sp@+,%d3
0cf0: 1f03                   moveb %d3,%sp@-
0cf2: 4ead 0562              jsr %a5@(1378)   ; JT[168] -> CODE9:0558
0cf6: 6000 0190              braw 0xe88
0cfa: 0c00 0005              cmpib #5,%d0
0cfe: 6600 007e              bnew 0xd7e
0d02: 558f                   subql #2,%sp
0d04: a861                   TRAP _Random
0d06: 301f                   movew %sp@+,%d0
0d08: 0240 0007              andiw #7,%d0
0d0c: 0c40 0000              cmpiw #0,%d0
0d10: 6600 0012              bnew 0xd24
0d14: 157c 0004 0001         moveb #4,%a2@(1)
0d1a: 157c 0002 0009         moveb #2,%a2@(9)
0d20: 6000 0058              braw 0xd7a
0d24: 0c40 0001              cmpiw #1,%d0
0d28: 6d00 0024              bltw 0xd4e
0d2c: 0c40 0006              cmpiw #6,%d0
0d30: 6e00 001c              bgtw 0xd4e
0d34: 3f2e ffec              movew %fp@(-20),%sp@-
0d38: 558f                   subql #2,%sp
0d3a: 3f2a 0006              movew %a2@(6),%sp@-
0d3e: 3f2a 0004              movew %a2@(4),%sp@-
0d42: 4ead 0552              jsr %a5@(1362)   ; JT[166] -> CODE9:0010
0d46: 4ead 055a              jsr %a5@(1370)   ; JT[167] -> CODE9:01b0
0d4a: 6000 002e              braw 0xd7a
0d4e: 0c40 0007              cmpiw #7,%d0
0d52: 6600 0026              bnew 0xd7a
0d56: 3f2e ffec              movew %fp@(-20),%sp@-
0d5a: 558f                   subql #2,%sp
0d5c: 3f2a 0006              movew %a2@(6),%sp@-
0d60: 3f2a 0004              movew %a2@(4),%sp@-
0d64: 4ead 0552              jsr %a5@(1362)   ; JT[166] -> CODE9:0010
0d68: 101f                   moveb %sp@+,%d0
0d6a: 4880                   extw %d0
0d6c: 558f                   subql #2,%sp
0d6e: 2600                   movel %d0,%d3
0d70: a861                   TRAP _Random
0d72: c65f                   andw %sp@+,%d3
0d74: 1f03                   moveb %d3,%sp@-
0d76: 4ead 055a              jsr %a5@(1370)   ; JT[167] -> CODE9:01b0
0d7a: 6000 010c              braw 0xe88
0d7e: 0c00 0003              cmpib #3,%d0
0d82: 6600 008c              bnew 0xe10
0d86: 558f                   subql #2,%sp
0d88: a861                   TRAP _Random
0d8a: 301f                   movew %sp@+,%d0
0d8c: 0240 0007              andiw #7,%d0
0d90: 0c40 0000              cmpiw #0,%d0
0d94: 6600 0020              bnew 0xdb6
0d98: 157c 0004 0001         moveb #4,%a2@(1)
0d9e: 157c 0002 0009         moveb #2,%a2@(9)
0da4: 3f2a 0006              movew %a2@(6),%sp@-
0da8: 3f2a 0004              movew %a2@(4),%sp@-
0dac: 4267                   clrw %sp@-
0dae: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
0db2: 6000 0058              braw 0xe0c
0db6: 0c40 0001              cmpiw #1,%d0
0dba: 6d00 0024              bltw 0xde0
0dbe: 0c40 0006              cmpiw #6,%d0
0dc2: 6e00 001c              bgtw 0xde0
0dc6: 3f2e ffec              movew %fp@(-20),%sp@-
0dca: 558f                   subql #2,%sp
0dcc: 3f2a 0006              movew %a2@(6),%sp@-
0dd0: 3f2a 0004              movew %a2@(4),%sp@-
0dd4: 4ead 0552              jsr %a5@(1362)   ; JT[166] -> CODE9:0010
0dd8: 4ead 055a              jsr %a5@(1370)   ; JT[167] -> CODE9:01b0
0ddc: 6000 002e              braw 0xe0c
0de0: 0c40 0007              cmpiw #7,%d0
0de4: 6600 0026              bnew 0xe0c
0de8: 3f2e ffec              movew %fp@(-20),%sp@-
0dec: 558f                   subql #2,%sp
0dee: 3f2a 0006              movew %a2@(6),%sp@-
0df2: 3f2a 0004              movew %a2@(4),%sp@-
0df6: 4ead 0552              jsr %a5@(1362)   ; JT[166] -> CODE9:0010
0dfa: 101f                   moveb %sp@+,%d0
0dfc: 4880                   extw %d0
0dfe: 558f                   subql #2,%sp
0e00: 2600                   movel %d0,%d3
0e02: a861                   TRAP _Random
0e04: c65f                   andw %sp@+,%d3
0e06: 1f03                   moveb %d3,%sp@-
0e08: 4ead 055a              jsr %a5@(1370)   ; JT[167] -> CODE9:01b0
0e0c: 6000 007a              braw 0xe88
0e10: 0c00 0002              cmpib #2,%d0
0e14: 6700 0012              beqw 0xe28
0e18: 0c00 0001              cmpib #1,%d0
0e1c: 6700 000a              beqw 0xe28
0e20: 0c00 0006              cmpib #6,%d0
0e24: 6600 0062              bnew 0xe88
0e28: 558f                   subql #2,%sp
0e2a: a861                   TRAP _Random
0e2c: 301f                   movew %sp@+,%d0
0e2e: 0240 0007              andiw #7,%d0
0e32: 0c40 0000              cmpiw #0,%d0
0e36: 6d00 0024              bltw 0xe5c
0e3a: 0c40 0006              cmpiw #6,%d0
0e3e: 6e00 001c              bgtw 0xe5c
0e42: 3f2e ffec              movew %fp@(-20),%sp@-
0e46: 558f                   subql #2,%sp
0e48: 3f2a 0006              movew %a2@(6),%sp@-
0e4c: 3f2a 0004              movew %a2@(4),%sp@-
0e50: 4ead 0552              jsr %a5@(1362)   ; JT[166] -> CODE9:0010
0e54: 4ead 055a              jsr %a5@(1370)   ; JT[167] -> CODE9:01b0
0e58: 6000 002e              braw 0xe88
0e5c: 0c40 0007              cmpiw #7,%d0
0e60: 6600 0026              bnew 0xe88
0e64: 3f2e ffec              movew %fp@(-20),%sp@-
0e68: 558f                   subql #2,%sp
0e6a: 3f2a 0006              movew %a2@(6),%sp@-
0e6e: 3f2a 0004              movew %a2@(4),%sp@-
0e72: 4ead 0552              jsr %a5@(1362)   ; JT[166] -> CODE9:0010
0e76: 101f                   moveb %sp@+,%d0
0e78: 4880                   extw %d0
0e7a: 558f                   subql #2,%sp
0e7c: 2600                   movel %d0,%d3
0e7e: a861                   TRAP _Random
0e80: c65f                   andw %sp@+,%d3
0e82: 1f03                   moveb %d3,%sp@-
0e84: 4ead 055a              jsr %a5@(1370)   ; JT[167] -> CODE9:01b0
0e88: 526e ffec              addqw #1,%fp@(-20)
0e8c: 51cf f9ec              dbf %d7,0x87a
0e90: 2e1f                   movel %sp@+,%d7
0e92: 4cdf 0408              moveml %sp@+,%d3/%a2
0e96: 4e5e                   unlk %fp
0e98: 4e75                   rts