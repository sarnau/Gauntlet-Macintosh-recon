; CODE 10  size 4066  MacsBug names: 
0004: 0000 0000              orib #0,%d0

; ===== entry JT[165] A5+1354 =====
0008: 4e56 0000              linkw %fp,#0
000c: 4e5e                   unlk %fp
000e: 4e75                   rts

; ===== entry JT[166] A5+1362 =====
0010: 4e56 fff6              linkw %fp,#-10
0014: 48e7 1020              moveml %d3/%a2,%sp@-
0018: 4a6d a2f6              tstw %a5@(-23818)
001c: 6700 0020              beqw 0x3e
0020: 4a6d a2f4              tstw %a5@(-23820)
0024: 6700 000e              beqw 0x34
0028: 422e 000c              clrb %fp@(12)
002c: 6000 0178              braw 0x1a6
0030: 6000 0008              braw 0x3a
0034: 1d7c 0002 ffff         moveb #2,%fp@(-1)
003a: 6000 00a6              braw 0xe2
003e: 4a6d a2f4              tstw %a5@(-23820)
0042: 6700 000c              beqw 0x50
0046: 1d7c 0001 ffff         moveb #1,%fp@(-1)
004c: 6000 0094              braw 0xe2
0050: 302d a516              movew %a5@(-23274),%d0
0054: 906d ac04              subw %a5@(-21500),%d0
0058: 5640                   addqw #3,%d0
005a: e348                   lslw #1,%d0
005c: 322e 000a              movew %fp@(10),%d1
0060: 926d ac04              subw %a5@(-21500),%d1
0064: 5641                   addqw #3,%d1
0066: e349                   lslw #1,%d1
0068: 41ed acca              lea %a5@(-21302),%a0
006c: 3430 0000              movew %a0@(0,%d0:w),%d2
0070: 41ed acca              lea %a5@(-21302),%a0
0074: 9470 1000              subw %a0@(0,%d1:w),%d2
0078: 4a42                   tstw %d2
007a: 6a02                   bpls 0x7e
007c: 4442                   negw %d2
007e: 302d a514              movew %a5@(-23276),%d0
0082: 906e 0008              subw %fp@(8),%d0
0086: 4a40                   tstw %d0
0088: 6a02                   bpls 0x8c
008a: 4440                   negw %d0
008c: d440                   addw %d0,%d2
008e: 302d a53c              movew %a5@(-23236),%d0
0092: 906d ac04              subw %a5@(-21500),%d0
0096: 5640                   addqw #3,%d0
0098: e348                   lslw #1,%d0
009a: 322e 000a              movew %fp@(10),%d1
009e: 926d ac04              subw %a5@(-21500),%d1
00a2: 5641                   addqw #3,%d1
00a4: e349                   lslw #1,%d1
00a6: 41ed acca              lea %a5@(-21302),%a0
00aa: 3630 0000              movew %a0@(0,%d0:w),%d3
00ae: 41ed acca              lea %a5@(-21302),%a0
00b2: 9670 1000              subw %a0@(0,%d1:w),%d3
00b6: 4a43                   tstw %d3
00b8: 6a02                   bpls 0xbc
00ba: 4443                   negw %d3
00bc: 302d a53a              movew %a5@(-23238),%d0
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
00f0: 45ed a4d4              lea %a5@(-23340),%a2
00f4: 45f2 0000              lea %a2@(0,%d0:w),%a2
00f8: 302a 001c              movew %a2@(28),%d0
00fc: 906d ac04              subw %a5@(-21500),%d0
0100: 5640                   addqw #3,%d0
0102: e348                   lslw #1,%d0
0104: 322e 000a              movew %fp@(10),%d1
0108: 926d ac04              subw %a5@(-21500),%d1
010c: 5641                   addqw #3,%d1
010e: e349                   lslw #1,%d1
0110: 41ed acca              lea %a5@(-21302),%a0
0114: 3430 0000              movew %a0@(0,%d0:w),%d2
0118: 41ed acca              lea %a5@(-21302),%a0
011c: b470 1000              cmpw %a0@(0,%d1:w),%d2
0120: 6f00 0010              blew 0x132
0124: 102e fffe              moveb %fp@(-2),%d0
0128: 4880                   extw %d0
012a: 0040 0008              oriw #8,%d0
012e: 1d40 fffe              moveb %d0,%fp@(-2)
0132: 302a 001c              movew %a2@(28),%d0
0136: 906d ac04              subw %a5@(-21500),%d0
013a: 5640                   addqw #3,%d0
013c: e348                   lslw #1,%d0
013e: 322e 000a              movew %fp@(10),%d1
0142: 926d ac04              subw %a5@(-21500),%d1
0146: 5641                   addqw #3,%d1
0148: e349                   lslw #1,%d1
014a: 41ed acca              lea %a5@(-21302),%a0
014e: 3430 0000              movew %a0@(0,%d0:w),%d2
0152: 41ed acca              lea %a5@(-21302),%a0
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
01c0: 45ed b0ea              lea %a5@(-20246),%a2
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
0200: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
0204: 486e ffdc              pea %fp@(-36)
0208: 3f3c 0009              movew #9,%sp@-
020c: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0210: 486e ffdc              pea %fp@(-36)
0214: 3f3c 0003              movew #3,%sp@-
0218: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
021c: 486e ffdc              pea %fp@(-36)
0220: 3f3c 000c              movew #12,%sp@-
0224: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0228: 486e ffdc              pea %fp@(-36)
022c: 3f3c 0006              movew #6,%sp@-
0230: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0234: 486e ffdc              pea %fp@(-36)
0238: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
023c: 6700 00e2              beqw 0x320
0240: 102e 0008              moveb %fp@(8),%d0
0244: 4880                   extw %d0
0246: c1fc 000c              mulsw #12,%d0
024a: 322a 0006              movew %a2@(6),%d1
024e: 41ed af6a              lea %a5@(-20630),%a0
0252: d270 0000              addw %a0@(0,%d0:w),%d1
0256: c3fc 0060              mulsw #96,%d1
025a: 102e 0008              moveb %fp@(8),%d0
025e: 4880                   extw %d0
0260: c1fc 000c              mulsw #12,%d0
0264: 342a 0004              movew %a2@(4),%d2
0268: 41ed af68              lea %a5@(-20632),%a0
026c: d470 0000              addw %a0@(0,%d0:w),%d2
0270: d242                   addw %d2,%d1
0272: 7000                   moveq #0,%d0
0274: 41ed d63e              lea %a5@(-10690),%a0
0278: 1030 1000              moveb %a0@(0,%d1:w),%d0
027c: 3f00                   movew %d0,%sp@-
027e: 486e ffdc              pea %fp@(-36)
0282: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
0286: 486e ffdc              pea %fp@(-36)
028a: 3f3c 0001              movew #1,%sp@-
028e: 3f3c 00fd              movew #253,%sp@-
0292: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
0296: 486e ffdc              pea %fp@(-36)
029a: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
029e: 6700 0010              beqw 0x2b0
02a2: 102e 0008              moveb %fp@(8),%d0
02a6: 4880                   extw %d0
02a8: 0240 0005              andiw #5,%d0
02ac: 1d40 0008              moveb %d0,%fp@(8)
02b0: 102e 0008              moveb %fp@(8),%d0
02b4: 4880                   extw %d0
02b6: c1fc 000c              mulsw #12,%d0
02ba: 322a 0006              movew %a2@(6),%d1
02be: 41ed af72              lea %a5@(-20622),%a0
02c2: d270 0000              addw %a0@(0,%d0:w),%d1
02c6: c3fc 0060              mulsw #96,%d1
02ca: 102e 0008              moveb %fp@(8),%d0
02ce: 4880                   extw %d0
02d0: c1fc 000c              mulsw #12,%d0
02d4: 342a 0004              movew %a2@(4),%d2
02d8: 41ed af70              lea %a5@(-20624),%a0
02dc: d470 0000              addw %a0@(0,%d0:w),%d2
02e0: d242                   addw %d2,%d1
02e2: 7000                   moveq #0,%d0
02e4: 41ed d63e              lea %a5@(-10690),%a0
02e8: 1030 1000              moveb %a0@(0,%d1:w),%d0
02ec: 3f00                   movew %d0,%sp@-
02ee: 486e ffdc              pea %fp@(-36)
02f2: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
02f6: 486e ffdc              pea %fp@(-36)
02fa: 3f3c 0001              movew #1,%sp@-
02fe: 3f3c 00fd              movew #253,%sp@-
0302: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
0306: 486e ffdc              pea %fp@(-36)
030a: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
030e: 6700 0010              beqw 0x320
0312: 102e 0008              moveb %fp@(8),%d0
0316: 4880                   extw %d0
0318: 0240 000a              andiw #10,%d0
031c: 1d40 0008              moveb %d0,%fp@(8)
0320: 102e 0008              moveb %fp@(8),%d0
0324: 4880                   extw %d0
0326: c1fc 000c              mulsw #12,%d0
032a: 322a 0006              movew %a2@(6),%d1
032e: 41ed af6a              lea %a5@(-20630),%a0
0332: d270 0000              addw %a0@(0,%d0:w),%d1
0336: e349                   lslw #1,%d1
0338: 41ed acca              lea %a5@(-21302),%a0
033c: 3030 1000              movew %a0@(0,%d1:w),%d0
0340: c1fc 0060              mulsw #96,%d0
0344: 122e 0008              moveb %fp@(8),%d1
0348: 4881                   extw %d1
034a: c3fc 000c              mulsw #12,%d1
034e: 342a 0004              movew %a2@(4),%d2
0352: 41ed af68              lea %a5@(-20632),%a0
0356: d470 1000              addw %a0@(0,%d1:w),%d2
035a: e34a                   lslw #1,%d2
035c: 41ed acca              lea %a5@(-21302),%a0
0360: 3230 2000              movew %a0@(0,%d2:w),%d1
0364: d041                   addw %d1,%d0
0366: 7200                   moveq #0,%d1
0368: 41ed d63e              lea %a5@(-10690),%a0
036c: 1230 0000              moveb %a0@(0,%d0:w),%d1
0370: 3d41 fffe              movew %d1,%fp@(-2)
0374: 102e 0008              moveb %fp@(8),%d0
0378: 4880                   extw %d0
037a: c1fc 000c              mulsw #12,%d0
037e: 322a 0006              movew %a2@(6),%d1
0382: 41ed af6e              lea %a5@(-20626),%a0
0386: d270 0000              addw %a0@(0,%d0:w),%d1
038a: e349                   lslw #1,%d1
038c: 41ed acca              lea %a5@(-21302),%a0
0390: 3030 1000              movew %a0@(0,%d1:w),%d0
0394: c1fc 0060              mulsw #96,%d0
0398: 122e 0008              moveb %fp@(8),%d1
039c: 4881                   extw %d1
039e: c3fc 000c              mulsw #12,%d1
03a2: 342a 0004              movew %a2@(4),%d2
03a6: 41ed af6c              lea %a5@(-20628),%a0
03aa: d470 1000              addw %a0@(0,%d1:w),%d2
03ae: e34a                   lslw #1,%d2
03b0: 41ed acca              lea %a5@(-21302),%a0
03b4: 3230 2000              movew %a0@(0,%d2:w),%d1
03b8: d041                   addw %d1,%d0
03ba: 7200                   moveq #0,%d1
03bc: 41ed d63e              lea %a5@(-10690),%a0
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
03e8: 41ed af72              lea %a5@(-20622),%a0
03ec: d270 0000              addw %a0@(0,%d0:w),%d1
03f0: e349                   lslw #1,%d1
03f2: 41ed acca              lea %a5@(-21302),%a0
03f6: 3030 1000              movew %a0@(0,%d1:w),%d0
03fa: c1fc 0060              mulsw #96,%d0
03fe: 122e 0008              moveb %fp@(8),%d1
0402: 4881                   extw %d1
0404: c3fc 000c              mulsw #12,%d1
0408: 342a 0004              movew %a2@(4),%d2
040c: 41ed af70              lea %a5@(-20624),%a0
0410: d470 1000              addw %a0@(0,%d1:w),%d2
0414: e34a                   lslw #1,%d2
0416: 41ed acca              lea %a5@(-21302),%a0
041a: 3230 2000              movew %a0@(0,%d2:w),%d1
041e: d041                   addw %d1,%d0
0420: 7200                   moveq #0,%d1
0422: 41ed d63e              lea %a5@(-10690),%a0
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
045c: 4ead 042a              jsr %a5@(1066)   ; JT[129] -> CODE8:0246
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
0496: 4ead 043a              jsr %a5@(1082)   ; JT[131] -> CODE8:125e
049a: 3f2e 000a              movew %fp@(10),%sp@-
049e: 4ead 046a              jsr %a5@(1130)   ; JT[137] -> CODE8:185c
04a2: 302e fffe              movew %fp@(-2),%d0
04a6: 0440 00fd              subiw #253,%d0
04aa: c1fc 0026              mulsw #38,%d0
04ae: 322e fffe              movew %fp@(-2),%d1
04b2: 0441 00fd              subiw #253,%d1
04b6: c3fc 0026              mulsw #38,%d1
04ba: 41ed a4f6              lea %a5@(-23306),%a0
04be: 2430 1000              movel %a0@(0,%d1:w),%d2
04c2: 0682 0000 000a         addil #10,%d2
04c8: 43ed a4f6              lea %a5@(-23306),%a1
04cc: 2382 0000              movel %d2,%a1@(0,%d0:w)
04d0: 3f3c 0004              movew #4,%sp@-
04d4: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
04d8: 3b7c 0180 a2f2         movew #384,%a5@(-23822)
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
0522: 4ead 043a              jsr %a5@(1082)   ; JT[131] -> CODE8:125e
0526: 302a 0002              movew %a2@(2),%d0
052a: 5140                   subqw #8,%d0
052c: 3540 0002              movew %d0,%a2@(2)
0530: 4a6a 0002              tstw %a2@(2)
0534: 6e00 000a              bgtw 0x540
0538: 3f2e 000a              movew %fp@(10),%sp@-
053c: 4ead 046a              jsr %a5@(1130)   ; JT[137] -> CODE8:185c
0540: 3f3c 000b              movew #11,%sp@-
0544: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
0548: 3b7c 0180 a2f2         movew #384,%a5@(-23822)
054e: 4cdf 0400              moveml %sp@+,%a2
0552: 4e5e                   unlk %fp
0554: 2e9f                   movel %sp@+,%sp@
0556: 4e75                   rts

; ===== entry JT[168] A5+1378 =====
0558: 4e56 ffdc              linkw %fp,#-36
055c: 48e7 0020              moveml %a2,%sp@-
0560: 302e 000a              movew %fp@(10),%d0
0564: c1fc 000e              mulsw #14,%d0
0568: 45ed b0ea              lea %a5@(-20246),%a2
056c: 45f2 0000              lea %a2@(0,%d0:w),%a2
0570: 102e 0008              moveb %fp@(8),%d0
0574: 4880                   extw %d0
0576: e748                   lslw #3,%d0
0578: 41ed bd3a              lea %a5@(-17094),%a0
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
05ba: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
05be: 486e ffdc              pea %fp@(-36)
05c2: 3f3c 0009              movew #9,%sp@-
05c6: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
05ca: 486e ffdc              pea %fp@(-36)
05ce: 3f3c 0003              movew #3,%sp@-
05d2: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
05d6: 486e ffdc              pea %fp@(-36)
05da: 3f3c 000c              movew #12,%sp@-
05de: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
05e2: 486e ffdc              pea %fp@(-36)
05e6: 3f3c 0006              movew #6,%sp@-
05ea: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
05ee: 486e ffdc              pea %fp@(-36)
05f2: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
05f6: 6700 00e2              beqw 0x6da
05fa: 102e 0008              moveb %fp@(8),%d0
05fe: 4880                   extw %d0
0600: c1fc 000c              mulsw #12,%d0
0604: 322a 0006              movew %a2@(6),%d1
0608: 41ed af6a              lea %a5@(-20630),%a0
060c: d270 0000              addw %a0@(0,%d0:w),%d1
0610: c3fc 0060              mulsw #96,%d1
0614: 102e 0008              moveb %fp@(8),%d0
0618: 4880                   extw %d0
061a: c1fc 000c              mulsw #12,%d0
061e: 342a 0004              movew %a2@(4),%d2
0622: 41ed af68              lea %a5@(-20632),%a0
0626: d470 0000              addw %a0@(0,%d0:w),%d2
062a: d242                   addw %d2,%d1
062c: 7000                   moveq #0,%d0
062e: 41ed d63e              lea %a5@(-10690),%a0
0632: 1030 1000              moveb %a0@(0,%d1:w),%d0
0636: 3f00                   movew %d0,%sp@-
0638: 486e ffdc              pea %fp@(-36)
063c: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
0640: 486e ffdc              pea %fp@(-36)
0644: 3f3c 0001              movew #1,%sp@-
0648: 3f3c 00fd              movew #253,%sp@-
064c: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
0650: 486e ffdc              pea %fp@(-36)
0654: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
0658: 6700 0010              beqw 0x66a
065c: 102e 0008              moveb %fp@(8),%d0
0660: 4880                   extw %d0
0662: 0240 0005              andiw #5,%d0
0666: 1d40 0008              moveb %d0,%fp@(8)
066a: 102e 0008              moveb %fp@(8),%d0
066e: 4880                   extw %d0
0670: c1fc 000c              mulsw #12,%d0
0674: 322a 0006              movew %a2@(6),%d1
0678: 41ed af72              lea %a5@(-20622),%a0
067c: d270 0000              addw %a0@(0,%d0:w),%d1
0680: c3fc 0060              mulsw #96,%d1
0684: 102e 0008              moveb %fp@(8),%d0
0688: 4880                   extw %d0
068a: c1fc 000c              mulsw #12,%d0
068e: 342a 0004              movew %a2@(4),%d2
0692: 41ed af70              lea %a5@(-20624),%a0
0696: d470 0000              addw %a0@(0,%d0:w),%d2
069a: d242                   addw %d2,%d1
069c: 7000                   moveq #0,%d0
069e: 41ed d63e              lea %a5@(-10690),%a0
06a2: 1030 1000              moveb %a0@(0,%d1:w),%d0
06a6: 3f00                   movew %d0,%sp@-
06a8: 486e ffdc              pea %fp@(-36)
06ac: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
06b0: 486e ffdc              pea %fp@(-36)
06b4: 3f3c 0001              movew #1,%sp@-
06b8: 3f3c 00fd              movew #253,%sp@-
06bc: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
06c0: 486e ffdc              pea %fp@(-36)
06c4: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
06c8: 6700 0010              beqw 0x6da
06cc: 102e 0008              moveb %fp@(8),%d0
06d0: 4880                   extw %d0
06d2: 0240 000a              andiw #10,%d0
06d6: 1d40 0008              moveb %d0,%fp@(8)
06da: 102e 0008              moveb %fp@(8),%d0
06de: 4880                   extw %d0
06e0: c1fc 000c              mulsw #12,%d0
06e4: 322a 0006              movew %a2@(6),%d1
06e8: 41ed af6a              lea %a5@(-20630),%a0
06ec: d270 0000              addw %a0@(0,%d0:w),%d1
06f0: e349                   lslw #1,%d1
06f2: 41ed acca              lea %a5@(-21302),%a0
06f6: 3030 1000              movew %a0@(0,%d1:w),%d0
06fa: c1fc 0060              mulsw #96,%d0
06fe: 122e 0008              moveb %fp@(8),%d1
0702: 4881                   extw %d1
0704: c3fc 000c              mulsw #12,%d1
0708: 342a 0004              movew %a2@(4),%d2
070c: 41ed af68              lea %a5@(-20632),%a0
0710: d470 1000              addw %a0@(0,%d1:w),%d2
0714: e34a                   lslw #1,%d2
0716: 41ed acca              lea %a5@(-21302),%a0
071a: 3230 2000              movew %a0@(0,%d2:w),%d1
071e: d041                   addw %d1,%d0
0720: 7200                   moveq #0,%d1
0722: 41ed d63e              lea %a5@(-10690),%a0
0726: 1230 0000              moveb %a0@(0,%d0:w),%d1
072a: 3d41 fffe              movew %d1,%fp@(-2)
072e: 102e 0008              moveb %fp@(8),%d0
0732: 4880                   extw %d0
0734: c1fc 000c              mulsw #12,%d0
0738: 322a 0006              movew %a2@(6),%d1
073c: 41ed af6e              lea %a5@(-20626),%a0
0740: d270 0000              addw %a0@(0,%d0:w),%d1
0744: e349                   lslw #1,%d1
0746: 41ed acca              lea %a5@(-21302),%a0
074a: 3030 1000              movew %a0@(0,%d1:w),%d0
074e: c1fc 0060              mulsw #96,%d0
0752: 122e 0008              moveb %fp@(8),%d1
0756: 4881                   extw %d1
0758: c3fc 000c              mulsw #12,%d1
075c: 342a 0004              movew %a2@(4),%d2
0760: 41ed af6c              lea %a5@(-20628),%a0
0764: d470 1000              addw %a0@(0,%d1:w),%d2
0768: e34a                   lslw #1,%d2
076a: 41ed acca              lea %a5@(-21302),%a0
076e: 3230 2000              movew %a0@(0,%d2:w),%d1
0772: d041                   addw %d1,%d0
0774: 7200                   moveq #0,%d1
0776: 41ed d63e              lea %a5@(-10690),%a0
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
07a2: 41ed af72              lea %a5@(-20622),%a0
07a6: d270 0000              addw %a0@(0,%d0:w),%d1
07aa: e349                   lslw #1,%d1
07ac: 41ed acca              lea %a5@(-21302),%a0
07b0: 3030 1000              movew %a0@(0,%d1:w),%d0
07b4: c1fc 0060              mulsw #96,%d0
07b8: 122e 0008              moveb %fp@(8),%d1
07bc: 4881                   extw %d1
07be: c3fc 000c              mulsw #12,%d1
07c2: 342a 0004              movew %a2@(4),%d2
07c6: 41ed af70              lea %a5@(-20624),%a0
07ca: d470 1000              addw %a0@(0,%d1:w),%d2
07ce: e34a                   lslw #1,%d2
07d0: 41ed acca              lea %a5@(-21302),%a0
07d4: 3230 2000              movew %a0@(0,%d2:w),%d1
07d8: d041                   addw %d1,%d0
07da: 7200                   moveq #0,%d1
07dc: 41ed d63e              lea %a5@(-10690),%a0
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
0812: 4ead 042a              jsr %a5@(1066)   ; JT[129] -> CODE8:0246
0816: 4cdf 0400              moveml %sp@+,%a2
081a: 4e5e                   unlk %fp
081c: 2e9f                   movel %sp@+,%sp@
081e: 4e75                   rts

; ===== entry JT[164] A5+1346 =====
0820: 4e56 ffc2              linkw %fp,#-62
0824: 48e7 1020              moveml %d3/%a2,%sp@-
0828: 422e ffe6              clrb %fp@(-26)
082c: 3d7c 0003 ffe2         movew #3,%fp@(-30)
0832: 0c6d 000f a2ee         cmpiw #15,%a5@(-23826)
0838: 6c00 000c              bgew 0x846
083c: 1d7c 0001 ffe6         moveb #1,%fp@(-26)
0842: 6000 0012              braw 0x856
0846: 0c6d 001e a2ee         cmpiw #30,%a5@(-23826)
084c: 6c00 0008              bgew 0x856
0850: 3d7c 0001 ffe2         movew #1,%fp@(-30)
0856: 302e ffe2              movew %fp@(-30),%d0
085a: 48c0                   extl %d0
085c: c0ad abfc              andl %a5@(-21508),%d0
0860: 3d40 ffe4              movew %d0,%fp@(-28)
0864: 426d a2ee              clrw %a5@(-23826)
0868: 2f07                   movel %d7,%sp@-
086a: 7020                   moveq #32,%d0
086c: 3e3c 00e0              movew #224,%d7
0870: 9e40                   subw %d0,%d7
0872: 6d00 0764              bltw 0xfd8
0876: 3d40 ffec              movew %d0,%fp@(-20)
087a: 302e ffec              movew %fp@(-20),%d0
087e: c1fc 000e              mulsw #14,%d0
0882: 45ed b0ea              lea %a5@(-20246),%a2
0886: 45f2 0000              lea %a2@(0,%d0:w),%a2
088a: 1012                   moveb %a2@,%d0
088c: 4880                   extw %d0
088e: 3f00                   movew %d0,%sp@-
0890: 486e ffc2              pea %fp@(-62)
0894: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
0898: 486e ffc2              pea %fp@(-62)
089c: 3f3c 0001              movew #1,%sp@-
08a0: 3f3c 0006              movew #6,%sp@-
08a4: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
08a8: 486e ffc2              pea %fp@(-62)
08ac: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
08b0: 6700 071e              beqw 0xfd0
08b4: 302a 0006              movew %a2@(6),%d0
08b8: 906d ac04              subw %a5@(-21500),%d0
08bc: 5640                   addqw #3,%d0
08be: e348                   lslw #1,%d0
08c0: 41ed acca              lea %a5@(-21302),%a0
08c4: 0c70 002c 0000         cmpiw #44,%a0@(0,%d0:w)
08ca: 5dc0                   slt %d0
08cc: 4400                   negb %d0
08ce: 322a 0004              movew %a2@(4),%d1
08d2: 926d ac02              subw %a5@(-21502),%d1
08d6: 5441                   addqw #2,%d1
08d8: e349                   lslw #1,%d1
08da: 41ed acca              lea %a5@(-21302),%a0
08de: 0c70 002c 1000         cmpiw #44,%a0@(0,%d1:w)
08e4: 5dc1                   slt %d1
08e6: 4401                   negb %d1
08e8: c001                   andb %d1,%d0
08ea: 6700 06e4              beqw 0xfd0
08ee: 302d a2ee              movew %a5@(-23826),%d0
08f2: 5240                   addqw #1,%d0
08f4: 3b40 a2ee              movew %d0,%a5@(-23826)
08f8: 302e ffec              movew %fp@(-20),%d0
08fc: c06e ffe2              andw %fp@(-30),%d0
0900: b06e ffe4              cmpw %fp@(-28),%d0
0904: 57c0                   seq %d0
0906: 4400                   negb %d0
0908: 802e ffe6              orb %fp@(-26),%d0
090c: 6700 06c2              beqw 0xfd0
0910: 302a 0006              movew %a2@(6),%d0
0914: e348                   lslw #1,%d0
0916: 41ed ae4c              lea %a5@(-20916),%a0
091a: 3d70 0000 fffe         movew %a0@(0,%d0:w),%fp@(-2)
0920: 302e fffe              movew %fp@(-2),%d0
0924: 5240                   addqw #1,%d0
0926: 0240 001f              andiw #31,%d0
092a: 3d40 fffa              movew %d0,%fp@(-6)
092e: 302a 0004              movew %a2@(4),%d0
0932: 5340                   subqw #1,%d0
0934: e348                   lslw #1,%d0
0936: 41ed acca              lea %a5@(-21302),%a0
093a: 3230 0000              movew %a0@(0,%d0:w),%d1
093e: e349                   lslw #1,%d1
0940: 41ed ae4c              lea %a5@(-20916),%a0
0944: 3d70 1000 fffc         movew %a0@(0,%d1:w),%fp@(-4)
094a: 302e fffc              movew %fp@(-4),%d0
094e: 5240                   addqw #1,%d0
0950: 0240 001f              andiw #31,%d0
0954: 3d40 fff8              movew %d0,%fp@(-8)
0958: 302e fffe              movew %fp@(-2),%d0
095c: e348                   lslw #1,%d0
095e: 41ed af0c              lea %a5@(-20724),%a0
0962: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0966: 302e fffc              movew %fp@(-4),%d0
096a: e348                   lslw #1,%d0
096c: 41ed af0c              lea %a5@(-20724),%a0
0970: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0974: 302e fffe              movew %fp@(-2),%d0
0978: eb48                   lslw #5,%d0
097a: 322e fffc              movew %fp@(-4),%d1
097e: d041                   addw %d1,%d0
0980: 41ed fa3e              lea %a5@(-1474),%a0
0984: 1230 0000              moveb %a0@(0,%d0:w),%d1
0988: 4881                   extw %d1
098a: e549                   lslw #2,%d1
098c: 41ed aaf6              lea %a5@(-21770),%a0
0990: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
0994: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
0998: 302e fffa              movew %fp@(-6),%d0
099c: e348                   lslw #1,%d0
099e: 41ed af0c              lea %a5@(-20724),%a0
09a2: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
09a6: 302e fffc              movew %fp@(-4),%d0
09aa: e348                   lslw #1,%d0
09ac: 41ed af0c              lea %a5@(-20724),%a0
09b0: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
09b4: 302e fffa              movew %fp@(-6),%d0
09b8: eb48                   lslw #5,%d0
09ba: 322e fffc              movew %fp@(-4),%d1
09be: d041                   addw %d1,%d0
09c0: 41ed fa3e              lea %a5@(-1474),%a0
09c4: 1230 0000              moveb %a0@(0,%d0:w),%d1
09c8: 4881                   extw %d1
09ca: e549                   lslw #2,%d1
09cc: 41ed aaf6              lea %a5@(-21770),%a0
09d0: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
09d4: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
09d8: 302e fffe              movew %fp@(-2),%d0
09dc: e348                   lslw #1,%d0
09de: 41ed af0c              lea %a5@(-20724),%a0
09e2: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
09e6: 302e fff8              movew %fp@(-8),%d0
09ea: e348                   lslw #1,%d0
09ec: 41ed af0c              lea %a5@(-20724),%a0
09f0: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
09f4: 302e fffe              movew %fp@(-2),%d0
09f8: eb48                   lslw #5,%d0
09fa: 322e fff8              movew %fp@(-8),%d1
09fe: d041                   addw %d1,%d0
0a00: 41ed fa3e              lea %a5@(-1474),%a0
0a04: 1230 0000              moveb %a0@(0,%d0:w),%d1
0a08: 4881                   extw %d1
0a0a: e549                   lslw #2,%d1
0a0c: 41ed aaf6              lea %a5@(-21770),%a0
0a10: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
0a14: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
0a18: 302e fffa              movew %fp@(-6),%d0
0a1c: e348                   lslw #1,%d0
0a1e: 41ed af0c              lea %a5@(-20724),%a0
0a22: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0a26: 302e fff8              movew %fp@(-8),%d0
0a2a: e348                   lslw #1,%d0
0a2c: 41ed af0c              lea %a5@(-20724),%a0
0a30: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0a34: 302e fffa              movew %fp@(-6),%d0
0a38: eb48                   lslw #5,%d0
0a3a: 322e fff8              movew %fp@(-8),%d1
0a3e: d041                   addw %d1,%d0
0a40: 41ed fa3e              lea %a5@(-1474),%a0
0a44: 1230 0000              moveb %a0@(0,%d0:w),%d1
0a48: 4881                   extw %d1
0a4a: e549                   lslw #2,%d1
0a4c: 41ed aaf6              lea %a5@(-21770),%a0
0a50: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
0a54: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
0a58: 102a 0009              moveb %a2@(9),%d0
0a5c: 0c00 0002              cmpib #2,%d0
0a60: 6600 01e6              bnew 0xc48
0a64: 1012                   moveb %a2@,%d0
0a66: 0c00 0003              cmpib #3,%d0
0a6a: 6600 004a              bnew 0xab6
0a6e: 558f                   subql #2,%sp
0a70: 3f2a 0006              movew %a2@(6),%sp@-
0a74: 3f2a 0004              movew %a2@(4),%sp@-
0a78: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE8:0014
0a7c: 101f                   moveb %sp@+,%d0
0a7e: 558f                   subql #2,%sp
0a80: 2600                   movel %d0,%d3
0a82: a861                   TRAP _Random
0a84: 301f                   movew %sp@+,%d0
0a86: 0240 0003              andiw #3,%d0
0a8a: 4a40                   tstw %d0
0a8c: 57c0                   seq %d0
0a8e: 4400                   negb %d0
0a90: c600                   andb %d0,%d3
0a92: 6700 001e              beqw 0xab2
0a96: 3f2a 0006              movew %a2@(6),%sp@-
0a9a: 3f2a 0004              movew %a2@(4),%sp@-
0a9e: 3f2e ffec              movew %fp@(-20),%sp@-
0aa2: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
0aa6: 157c 0001 0001         moveb #1,%a2@(1)
0aac: 157c 0001 0009         moveb #1,%a2@(9)
0ab2: 6000 0190              braw 0xc44
0ab6: 0c00 0004              cmpib #4,%d0
0aba: 6600 0124              bnew 0xbe0
0abe: 4a6d a2f6              tstw %a5@(-23818)
0ac2: 6700 001c              beqw 0xae0
0ac6: 4a6d a2f4              tstw %a5@(-23820)
0aca: 6700 000a              beqw 0xad6
0ace: 426e ffea              clrw %fp@(-22)
0ad2: 6000 0008              braw 0xadc
0ad6: 3d7c 0002 ffea         movew #2,%fp@(-22)
0adc: 6000 009e              braw 0xb7c
0ae0: 4a6d a2f4              tstw %a5@(-23820)
0ae4: 6700 000c              beqw 0xaf2
0ae8: 3d7c 0001 ffea         movew #1,%fp@(-22)
0aee: 6000 008c              braw 0xb7c
0af2: 302d a516              movew %a5@(-23274),%d0
0af6: 906d ac04              subw %a5@(-21500),%d0
0afa: e348                   lslw #1,%d0
0afc: 322a 0006              movew %a2@(6),%d1
0b00: 926d ac04              subw %a5@(-21500),%d1
0b04: e349                   lslw #1,%d1
0b06: 41ed acca              lea %a5@(-21302),%a0
0b0a: 3430 0000              movew %a0@(0,%d0:w),%d2
0b0e: 41ed acca              lea %a5@(-21302),%a0
0b12: 9470 1000              subw %a0@(0,%d1:w),%d2
0b16: 4a42                   tstw %d2
0b18: 6a02                   bpls 0xb1c
0b1a: 4442                   negw %d2
0b1c: 302d a514              movew %a5@(-23276),%d0
0b20: 906a 0004              subw %a2@(4),%d0
0b24: 4a40                   tstw %d0
0b26: 6a02                   bpls 0xb2a
0b28: 4440                   negw %d0
0b2a: d440                   addw %d0,%d2
0b2c: 302d a53c              movew %a5@(-23236),%d0
0b30: 906d ac04              subw %a5@(-21500),%d0
0b34: e348                   lslw #1,%d0
0b36: 322a 0006              movew %a2@(6),%d1
0b3a: 926d ac04              subw %a5@(-21500),%d1
0b3e: e349                   lslw #1,%d1
0b40: 41ed acca              lea %a5@(-21302),%a0
0b44: 3630 0000              movew %a0@(0,%d0:w),%d3
0b48: 41ed acca              lea %a5@(-21302),%a0
0b4c: 9670 1000              subw %a0@(0,%d1:w),%d3
0b50: 4a43                   tstw %d3
0b52: 6a02                   bpls 0xb56
0b54: 4443                   negw %d3
0b56: 302d a53a              movew %a5@(-23238),%d0
0b5a: 906a 0004              subw %a2@(4),%d0
0b5e: 4a40                   tstw %d0
0b60: 6a02                   bpls 0xb64
0b62: 4440                   negw %d0
0b64: d640                   addw %d0,%d3
0b66: b443                   cmpw %d3,%d2
0b68: 6c00 000c              bgew 0xb76
0b6c: 3d7c 0001 ffea         movew #1,%fp@(-22)
0b72: 6000 0008              braw 0xb7c
0b76: 3d7c 0002 ffea         movew #2,%fp@(-22)
0b7c: 0c6e 0001 ffea         cmpiw #1,%fp@(-22)
0b82: 6600 001a              bnew 0xb9e
0b86: 3f2a 0006              movew %a2@(6),%sp@-
0b8a: 3f2a 0004              movew %a2@(4),%sp@-
0b8e: 1f3c 0006              moveb #6,%sp@-
0b92: 1f3c 0001              moveb #1,%sp@-
0b96: 2f2d a514              movel %a5@(-23276),%sp@-
0b9a: 4ead 0442              jsr %a5@(1090)   ; JT[132] -> CODE8:135e
0b9e: 0c6e 0002 ffea         cmpiw #2,%fp@(-22)
0ba4: 6600 001a              bnew 0xbc0
0ba8: 3f2a 0006              movew %a2@(6),%sp@-
0bac: 3f2a 0004              movew %a2@(4),%sp@-
0bb0: 1f3c 0006              moveb #6,%sp@-
0bb4: 1f3c 0001              moveb #1,%sp@-
0bb8: 2f2d a53a              movel %a5@(-23238),%sp@-
0bbc: 4ead 0442              jsr %a5@(1090)   ; JT[132] -> CODE8:135e
0bc0: 157c 0001 0001         moveb #1,%a2@(1)
0bc6: 157c 0001 0009         moveb #1,%a2@(9)
0bcc: 4a6e ffea              tstw %fp@(-22)
0bd0: 6700 000a              beqw 0xbdc
0bd4: 3f3c 000a              movew #10,%sp@-
0bd8: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
0bdc: 6000 0066              braw 0xc44
0be0: 0c00 0005              cmpib #5,%d0
0be4: 6600 005e              bnew 0xc44
0be8: 102a 0008              moveb %a2@(8),%d0
0bec: 4880                   extw %d0
0bee: e548                   lslw #2,%d0
0bf0: 41ed b006              lea %a5@(-20474),%a0
0bf4: 3230 0000              movew %a0@(0,%d0:w),%d1
0bf8: e349                   lslw #1,%d1
0bfa: d26a 0006              addw %a2@(6),%d1
0bfe: e349                   lslw #1,%d1
0c00: 41ed acca              lea %a5@(-21302),%a0
0c04: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
0c08: 102a 0008              moveb %a2@(8),%d0
0c0c: 4880                   extw %d0
0c0e: e548                   lslw #2,%d0
0c10: 41ed b004              lea %a5@(-20476),%a0
0c14: 3230 0000              movew %a0@(0,%d0:w),%d1
0c18: e349                   lslw #1,%d1
0c1a: d26a 0004              addw %a2@(4),%d1
0c1e: e349                   lslw #1,%d1
0c20: 41ed acca              lea %a5@(-21302),%a0
0c24: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
0c28: 1f3c 0005              moveb #5,%sp@-
0c2c: 1f2a 0008              moveb %a2@(8),%sp@-
0c30: 2f2a 0004              movel %a2@(4),%sp@-
0c34: 4ead 0442              jsr %a5@(1090)   ; JT[132] -> CODE8:135e
0c38: 157c 0001 0001         moveb #1,%a2@(1)
0c3e: 157c 0001 0009         moveb #1,%a2@(9)
0c44: 6000 038a              braw 0xfd0
0c48: 0c00 0003              cmpib #3,%d0
0c4c: 6600 0166              bnew 0xdb4
0c50: 102a 0008              moveb %a2@(8),%d0
0c54: 4880                   extw %d0
0c56: c1fc 000c              mulsw #12,%d0
0c5a: 322a 0006              movew %a2@(6),%d1
0c5e: 41ed af6a              lea %a5@(-20630),%a0
0c62: d270 0000              addw %a0@(0,%d0:w),%d1
0c66: e349                   lslw #1,%d1
0c68: 41ed acca              lea %a5@(-21302),%a0
0c6c: 3030 1000              movew %a0@(0,%d1:w),%d0
0c70: c1fc 0060              mulsw #96,%d0
0c74: 122a 0008              moveb %a2@(8),%d1
0c78: 4881                   extw %d1
0c7a: c3fc 000c              mulsw #12,%d1
0c7e: 342a 0004              movew %a2@(4),%d2
0c82: 41ed af68              lea %a5@(-20632),%a0
0c86: d470 1000              addw %a0@(0,%d1:w),%d2
0c8a: e34a                   lslw #1,%d2
0c8c: 41ed acca              lea %a5@(-21302),%a0
0c90: 3230 2000              movew %a0@(0,%d2:w),%d1
0c94: d041                   addw %d1,%d0
0c96: 7200                   moveq #0,%d1
0c98: 41ed d63e              lea %a5@(-10690),%a0
0c9c: 1230 0000              moveb %a0@(0,%d0:w),%d1
0ca0: 3d41 ffea              movew %d1,%fp@(-22)
0ca4: 102a 0008              moveb %a2@(8),%d0
0ca8: 4880                   extw %d0
0caa: c1fc 000c              mulsw #12,%d0
0cae: 322a 0006              movew %a2@(6),%d1
0cb2: 41ed af6e              lea %a5@(-20626),%a0
0cb6: d270 0000              addw %a0@(0,%d0:w),%d1
0cba: e349                   lslw #1,%d1
0cbc: 41ed acca              lea %a5@(-21302),%a0
0cc0: 3030 1000              movew %a0@(0,%d1:w),%d0
0cc4: c1fc 0060              mulsw #96,%d0
0cc8: 122a 0008              moveb %a2@(8),%d1
0ccc: 4881                   extw %d1
0cce: c3fc 000c              mulsw #12,%d1
0cd2: 342a 0004              movew %a2@(4),%d2
0cd6: 41ed af6c              lea %a5@(-20628),%a0
0cda: d470 1000              addw %a0@(0,%d1:w),%d2
0cde: e34a                   lslw #1,%d2
0ce0: 41ed acca              lea %a5@(-21302),%a0
0ce4: 3230 2000              movew %a0@(0,%d2:w),%d1
0ce8: d041                   addw %d1,%d0
0cea: 7200                   moveq #0,%d1
0cec: 41ed d63e              lea %a5@(-10690),%a0
0cf0: 1230 0000              moveb %a0@(0,%d0:w),%d1
0cf4: 3d41 ffe8              movew %d1,%fp@(-24)
0cf8: 302e ffe8              movew %fp@(-24),%d0
0cfc: b06e ffea              cmpw %fp@(-22),%d0
0d00: 6f00 0008              blew 0xd0a
0d04: 3d6e ffe8 ffea         movew %fp@(-24),%fp@(-22)
0d0a: 102a 0008              moveb %a2@(8),%d0
0d0e: 4880                   extw %d0
0d10: c1fc 000c              mulsw #12,%d0
0d14: 322a 0006              movew %a2@(6),%d1
0d18: 41ed af72              lea %a5@(-20622),%a0
0d1c: d270 0000              addw %a0@(0,%d0:w),%d1
0d20: e349                   lslw #1,%d1
0d22: 41ed acca              lea %a5@(-21302),%a0
0d26: 3030 1000              movew %a0@(0,%d1:w),%d0
0d2a: c1fc 0060              mulsw #96,%d0
0d2e: 122a 0008              moveb %a2@(8),%d1
0d32: 4881                   extw %d1
0d34: c3fc 000c              mulsw #12,%d1
0d38: 342a 0004              movew %a2@(4),%d2
0d3c: 41ed af70              lea %a5@(-20624),%a0
0d40: d470 1000              addw %a0@(0,%d1:w),%d2
0d44: e34a                   lslw #1,%d2
0d46: 41ed acca              lea %a5@(-21302),%a0
0d4a: 3230 2000              movew %a0@(0,%d2:w),%d1
0d4e: d041                   addw %d1,%d0
0d50: 7200                   moveq #0,%d1
0d52: 41ed d63e              lea %a5@(-10690),%a0
0d56: 1230 0000              moveb %a0@(0,%d0:w),%d1
0d5a: 3d41 ffe8              movew %d1,%fp@(-24)
0d5e: 302e ffe8              movew %fp@(-24),%d0
0d62: b06e ffea              cmpw %fp@(-22),%d0
0d66: 6f00 0008              blew 0xd70
0d6a: 3d6e ffe8 ffea         movew %fp@(-24),%fp@(-22)
0d70: 0c6e 00fd ffea         cmpiw #253,%fp@(-22)
0d76: 6f00 002c              blew 0xda4
0d7a: 302e ffea              movew %fp@(-22),%d0
0d7e: 0440 00fd              subiw #253,%d0
0d82: 3f00                   movew %d0,%sp@-
0d84: 302a 0002              movew %a2@(2),%d0
0d88: c1fc 0005              mulsw #5,%d0
0d8c: 3f00                   movew %d0,%sp@-
0d8e: 3f2a 0002              movew %a2@(2),%sp@-
0d92: 4ead 043a              jsr %a5@(1082)   ; JT[131] -> CODE8:125e
0d96: 3f3c 0003              movew #3,%sp@-
0d9a: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
0d9e: 3b7c 0180 a2f2         movew #384,%a5@(-23822)
0da4: 157c 0001 0001         moveb #1,%a2@(1)
0daa: 157c 0001 0009         moveb #1,%a2@(9)
0db0: 6000 021e              braw 0xfd0
0db4: 0c00 0001              cmpib #1,%d0
0db8: 6600 0216              bnew 0xfd0
0dbc: 1012                   moveb %a2@,%d0
0dbe: 0c00 0004              cmpib #4,%d0
0dc2: 6600 007e              bnew 0xe42
0dc6: 558f                   subql #2,%sp
0dc8: a861                   TRAP _Random
0dca: 301f                   movew %sp@+,%d0
0dcc: 0240 0007              andiw #7,%d0
0dd0: 0c40 0000              cmpiw #0,%d0
0dd4: 6600 0012              bnew 0xde8
0dd8: 157c 0004 0001         moveb #4,%a2@(1)
0dde: 157c 0002 0009         moveb #2,%a2@(9)
0de4: 6000 0058              braw 0xe3e
0de8: 0c40 0001              cmpiw #1,%d0
0dec: 6d00 0024              bltw 0xe12
0df0: 0c40 0006              cmpiw #6,%d0
0df4: 6e00 001c              bgtw 0xe12
0df8: 3f2e ffec              movew %fp@(-20),%sp@-
0dfc: 558f                   subql #2,%sp
0dfe: 3f2a 0006              movew %a2@(6),%sp@-
0e02: 3f2a 0004              movew %a2@(4),%sp@-
0e06: 4ead 0552              jsr %a5@(1362)   ; JT[166] -> CODE10:0010
0e0a: 4ead 0562              jsr %a5@(1378)   ; JT[168] -> CODE10:0558
0e0e: 6000 002e              braw 0xe3e
0e12: 0c40 0007              cmpiw #7,%d0
0e16: 6600 0026              bnew 0xe3e
0e1a: 3f2e ffec              movew %fp@(-20),%sp@-
0e1e: 558f                   subql #2,%sp
0e20: 3f2a 0006              movew %a2@(6),%sp@-
0e24: 3f2a 0004              movew %a2@(4),%sp@-
0e28: 4ead 0552              jsr %a5@(1362)   ; JT[166] -> CODE10:0010
0e2c: 101f                   moveb %sp@+,%d0
0e2e: 4880                   extw %d0
0e30: 558f                   subql #2,%sp
0e32: 2600                   movel %d0,%d3
0e34: a861                   TRAP _Random
0e36: c65f                   andw %sp@+,%d3
0e38: 1f03                   moveb %d3,%sp@-
0e3a: 4ead 0562              jsr %a5@(1378)   ; JT[168] -> CODE10:0558
0e3e: 6000 0190              braw 0xfd0
0e42: 0c00 0005              cmpib #5,%d0
0e46: 6600 007e              bnew 0xec6
0e4a: 558f                   subql #2,%sp
0e4c: a861                   TRAP _Random
0e4e: 301f                   movew %sp@+,%d0
0e50: 0240 0007              andiw #7,%d0
0e54: 0c40 0000              cmpiw #0,%d0
0e58: 6600 0012              bnew 0xe6c
0e5c: 157c 0004 0001         moveb #4,%a2@(1)
0e62: 157c 0002 0009         moveb #2,%a2@(9)
0e68: 6000 0058              braw 0xec2
0e6c: 0c40 0001              cmpiw #1,%d0
0e70: 6d00 0024              bltw 0xe96
0e74: 0c40 0006              cmpiw #6,%d0
0e78: 6e00 001c              bgtw 0xe96
0e7c: 3f2e ffec              movew %fp@(-20),%sp@-
0e80: 558f                   subql #2,%sp
0e82: 3f2a 0006              movew %a2@(6),%sp@-
0e86: 3f2a 0004              movew %a2@(4),%sp@-
0e8a: 4ead 0552              jsr %a5@(1362)   ; JT[166] -> CODE10:0010
0e8e: 4ead 055a              jsr %a5@(1370)   ; JT[167] -> CODE10:01b0
0e92: 6000 002e              braw 0xec2
0e96: 0c40 0007              cmpiw #7,%d0
0e9a: 6600 0026              bnew 0xec2
0e9e: 3f2e ffec              movew %fp@(-20),%sp@-
0ea2: 558f                   subql #2,%sp
0ea4: 3f2a 0006              movew %a2@(6),%sp@-
0ea8: 3f2a 0004              movew %a2@(4),%sp@-
0eac: 4ead 0552              jsr %a5@(1362)   ; JT[166] -> CODE10:0010
0eb0: 101f                   moveb %sp@+,%d0
0eb2: 4880                   extw %d0
0eb4: 558f                   subql #2,%sp
0eb6: 2600                   movel %d0,%d3
0eb8: a861                   TRAP _Random
0eba: c65f                   andw %sp@+,%d3
0ebc: 1f03                   moveb %d3,%sp@-
0ebe: 4ead 055a              jsr %a5@(1370)   ; JT[167] -> CODE10:01b0
0ec2: 6000 010c              braw 0xfd0
0ec6: 0c00 0003              cmpib #3,%d0
0eca: 6600 008c              bnew 0xf58
0ece: 558f                   subql #2,%sp
0ed0: a861                   TRAP _Random
0ed2: 301f                   movew %sp@+,%d0
0ed4: 0240 0007              andiw #7,%d0
0ed8: 0c40 0000              cmpiw #0,%d0
0edc: 6600 0020              bnew 0xefe
0ee0: 157c 0004 0001         moveb #4,%a2@(1)
0ee6: 157c 0002 0009         moveb #2,%a2@(9)
0eec: 3f2a 0006              movew %a2@(6),%sp@-
0ef0: 3f2a 0004              movew %a2@(4),%sp@-
0ef4: 4267                   clrw %sp@-
0ef6: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
0efa: 6000 0058              braw 0xf54
0efe: 0c40 0001              cmpiw #1,%d0
0f02: 6d00 0024              bltw 0xf28
0f06: 0c40 0006              cmpiw #6,%d0
0f0a: 6e00 001c              bgtw 0xf28
0f0e: 3f2e ffec              movew %fp@(-20),%sp@-
0f12: 558f                   subql #2,%sp
0f14: 3f2a 0006              movew %a2@(6),%sp@-
0f18: 3f2a 0004              movew %a2@(4),%sp@-
0f1c: 4ead 0552              jsr %a5@(1362)   ; JT[166] -> CODE10:0010
0f20: 4ead 055a              jsr %a5@(1370)   ; JT[167] -> CODE10:01b0
0f24: 6000 002e              braw 0xf54
0f28: 0c40 0007              cmpiw #7,%d0
0f2c: 6600 0026              bnew 0xf54
0f30: 3f2e ffec              movew %fp@(-20),%sp@-
0f34: 558f                   subql #2,%sp
0f36: 3f2a 0006              movew %a2@(6),%sp@-
0f3a: 3f2a 0004              movew %a2@(4),%sp@-
0f3e: 4ead 0552              jsr %a5@(1362)   ; JT[166] -> CODE10:0010
0f42: 101f                   moveb %sp@+,%d0
0f44: 4880                   extw %d0
0f46: 558f                   subql #2,%sp
0f48: 2600                   movel %d0,%d3
0f4a: a861                   TRAP _Random
0f4c: c65f                   andw %sp@+,%d3
0f4e: 1f03                   moveb %d3,%sp@-
0f50: 4ead 055a              jsr %a5@(1370)   ; JT[167] -> CODE10:01b0
0f54: 6000 007a              braw 0xfd0
0f58: 0c00 0002              cmpib #2,%d0
0f5c: 6700 0012              beqw 0xf70
0f60: 0c00 0001              cmpib #1,%d0
0f64: 6700 000a              beqw 0xf70
0f68: 0c00 0006              cmpib #6,%d0
0f6c: 6600 0062              bnew 0xfd0
0f70: 558f                   subql #2,%sp
0f72: a861                   TRAP _Random
0f74: 301f                   movew %sp@+,%d0
0f76: 0240 0007              andiw #7,%d0
0f7a: 0c40 0000              cmpiw #0,%d0
0f7e: 6d00 0024              bltw 0xfa4
0f82: 0c40 0006              cmpiw #6,%d0
0f86: 6e00 001c              bgtw 0xfa4
0f8a: 3f2e ffec              movew %fp@(-20),%sp@-
0f8e: 558f                   subql #2,%sp
0f90: 3f2a 0006              movew %a2@(6),%sp@-
0f94: 3f2a 0004              movew %a2@(4),%sp@-
0f98: 4ead 0552              jsr %a5@(1362)   ; JT[166] -> CODE10:0010
0f9c: 4ead 055a              jsr %a5@(1370)   ; JT[167] -> CODE10:01b0
0fa0: 6000 002e              braw 0xfd0
0fa4: 0c40 0007              cmpiw #7,%d0
0fa8: 6600 0026              bnew 0xfd0
0fac: 3f2e ffec              movew %fp@(-20),%sp@-
0fb0: 558f                   subql #2,%sp
0fb2: 3f2a 0006              movew %a2@(6),%sp@-
0fb6: 3f2a 0004              movew %a2@(4),%sp@-
0fba: 4ead 0552              jsr %a5@(1362)   ; JT[166] -> CODE10:0010
0fbe: 101f                   moveb %sp@+,%d0
0fc0: 4880                   extw %d0
0fc2: 558f                   subql #2,%sp
0fc4: 2600                   movel %d0,%d3
0fc6: a861                   TRAP _Random
0fc8: c65f                   andw %sp@+,%d3
0fca: 1f03                   moveb %d3,%sp@-
0fcc: 4ead 055a              jsr %a5@(1370)   ; JT[167] -> CODE10:01b0
0fd0: 526e ffec              addqw #1,%fp@(-20)
0fd4: 51cf f8a4              dbf %d7,0x87a
0fd8: 2e1f                   movel %sp@+,%d7
0fda: 4cdf 0408              moveml %sp@+,%d3/%a2
0fde: 4e5e                   unlk %fp
0fe0: 4e75                   rts