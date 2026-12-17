; CODE 11  size 11540  MacsBug names: 
0004: 0000 0000              orib #0,%d0

; ===== entry JT[173] A5+1418 =====
0008: 4e56 0000              linkw %fp,#0
000c: 4e5e                   unlk %fp
000e: 4e75                   rts
0010: 0000 0000              orib #0,%d0

; ===== entry JT[175] A5+1434 =====
0014: 4e56 ffe0              linkw %fp,#-32
0018: 302e 000e              movew %fp@(14),%d0
001c: eb48                   lslw #5,%d0
001e: 322e 000c              movew %fp@(12),%d1
0022: d041                   addw %d1,%d0
0024: 41ed fa3e              lea %a5@(-1474),%a0
0028: 1230 0000              moveb %a0@(0,%d0:w),%d1
002c: 4881                   extw %d1
002e: 3f01                   movew %d1,%sp@-
0030: 486e ffe0              pea %fp@(-32)
0034: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
0038: 486e ffe0              pea %fp@(-32)
003c: 3f3c 000b              movew #11,%sp@-
0040: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0044: 486e ffe0              pea %fp@(-32)
0048: 3f3c 000c              movew #12,%sp@-
004c: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0050: 486e ffe0              pea %fp@(-32)
0054: 3f3c 000f              movew #15,%sp@-
0058: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
005c: 486e ffe0              pea %fp@(-32)
0060: 3f3c 000d              movew #13,%sp@-
0064: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0068: 486e ffe0              pea %fp@(-32)
006c: 3f3c 0010              movew #16,%sp@-
0070: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0074: 486e ffe0              pea %fp@(-32)
0078: 3f3c 0012              movew #18,%sp@-
007c: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0080: 486e ffe0              pea %fp@(-32)
0084: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
0088: 6700 0094              beqw 0x11e
008c: 3f2e 000e              movew %fp@(14),%sp@-
0090: 3f2e 000c              movew %fp@(12),%sp@-
0094: 4ead 0452              jsr %a5@(1106)   ; JT[134] -> CODE8:15d6
0098: 302e 000e              movew %fp@(14),%d0
009c: e348                   lslw #1,%d0
009e: 41ed af0c              lea %a5@(-20724),%a0
00a2: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
00a6: 302e 000c              movew %fp@(12),%d0
00aa: e348                   lslw #1,%d0
00ac: 41ed af0c              lea %a5@(-20724),%a0
00b0: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
00b4: 4267                   clrw %sp@-
00b6: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
00ba: 302e 000e              movew %fp@(14),%d0
00be: 5240                   addqw #1,%d0
00c0: 0240 001f              andiw #31,%d0
00c4: 3f00                   movew %d0,%sp@-
00c6: 3f2e 000c              movew %fp@(12),%sp@-
00ca: 2f2e 0008              movel %fp@(8),%sp@-
00ce: 4ead 059a              jsr %a5@(1434)   ; JT[175] -> CODE11:0014
00d2: 302e 000e              movew %fp@(14),%d0
00d6: 5340                   subqw #1,%d0
00d8: 0240 001f              andiw #31,%d0
00dc: 3f00                   movew %d0,%sp@-
00de: 3f2e 000c              movew %fp@(12),%sp@-
00e2: 2f2e 0008              movel %fp@(8),%sp@-
00e6: 4ead 059a              jsr %a5@(1434)   ; JT[175] -> CODE11:0014
00ea: 3f2e 000e              movew %fp@(14),%sp@-
00ee: 302e 000c              movew %fp@(12),%d0
00f2: 5240                   addqw #1,%d0
00f4: 0240 001f              andiw #31,%d0
00f8: 3f00                   movew %d0,%sp@-
00fa: 2f2e 0008              movel %fp@(8),%sp@-
00fe: 4ead 059a              jsr %a5@(1434)   ; JT[175] -> CODE11:0014
0102: 3f2e 000e              movew %fp@(14),%sp@-
0106: 302e 000c              movew %fp@(12),%d0
010a: 5340                   subqw #1,%d0
010c: 0240 001f              andiw #31,%d0
0110: 3f00                   movew %d0,%sp@-
0112: 2f2e 0008              movel %fp@(8),%sp@-
0116: 4ead 059a              jsr %a5@(1434)   ; JT[175] -> CODE11:0014
011a: 6000 006c              braw 0x188
011e: 302e 000e              movew %fp@(14),%d0
0122: eb48                   lslw #5,%d0
0124: 322e 000c              movew %fp@(12),%d1
0128: d041                   addw %d1,%d0
012a: 41ed fa3e              lea %a5@(-1474),%a0
012e: 1230 0000              moveb %a0@(0,%d0:w),%d1
0132: 4881                   extw %d1
0134: 3f01                   movew %d1,%sp@-
0136: 486e ffe0              pea %fp@(-32)
013a: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
013e: 486e ffe0              pea %fp@(-32)
0142: 3f3c 000b              movew #11,%sp@-
0146: 3f3c 0015              movew #21,%sp@-
014a: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
014e: 486e ffe0              pea %fp@(-32)
0152: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
0156: 6700 0030              beqw 0x188
015a: 3f2e 000e              movew %fp@(14),%sp@-
015e: 3f2e 000c              movew %fp@(12),%sp@-
0162: 4ead 0452              jsr %a5@(1106)   ; JT[134] -> CODE8:15d6
0166: 302e 000e              movew %fp@(14),%d0
016a: e348                   lslw #1,%d0
016c: 41ed af0c              lea %a5@(-20724),%a0
0170: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0174: 302e 000c              movew %fp@(12),%d0
0178: e348                   lslw #1,%d0
017a: 41ed af0c              lea %a5@(-20724),%a0
017e: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0182: 4267                   clrw %sp@-
0184: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
0188: 4e5e                   unlk %fp
018a: 205f                   moveal %sp@+,%a0
018c: 508f                   addql #8,%sp
018e: 4ed0                   jmp %a0@
0190: 0000 0000              orib #0,%d0

; ===== entry JT[174] A5+1426 =====
0194: 4e56 ffe0              linkw %fp,#-32
0198: 302e 000c              movew %fp@(12),%d0
019c: c1fc 0026              mulsw #38,%d0
01a0: 41ed a4ea              lea %a5@(-23318),%a0
01a4: 0c70 0001 0000         cmpiw #1,%a0@(0,%d0:w)
01aa: 6c00 0006              bgew 0x1b2
01ae: 6000 00a8              braw 0x258
01b2: 3f3c 0006              movew #6,%sp@-
01b6: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
01ba: 1f3c 0007              moveb #7,%sp@-
01be: 302e 000c              movew %fp@(12),%d0
01c2: c1fc 0026              mulsw #38,%d0
01c6: 41ed a4ea              lea %a5@(-23318),%a0
01ca: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
01ce: 3f2e 000c              movew %fp@(12),%sp@-
01d2: 4ead 02aa              jsr %a5@(682)   ; JT[81] -> CODE6:2298
01d6: 302e 000c              movew %fp@(12),%d0
01da: c1fc 0026              mulsw #38,%d0
01de: 322e 000c              movew %fp@(12),%d1
01e2: c3fc 0026              mulsw #38,%d1
01e6: 41ed a4ea              lea %a5@(-23318),%a0
01ea: 3430 1000              movew %a0@(0,%d1:w),%d2
01ee: 5342                   subqw #1,%d2
01f0: 43ed a4ea              lea %a5@(-23318),%a1
01f4: 3382 0000              movew %d2,%a1@(0,%d0:w)
01f8: 302e 000a              movew %fp@(10),%d0
01fc: eb48                   lslw #5,%d0
01fe: 322e 0008              movew %fp@(8),%d1
0202: d041                   addw %d1,%d0
0204: 41ed fa3e              lea %a5@(-1474),%a0
0208: 1230 0000              moveb %a0@(0,%d0:w),%d1
020c: 4881                   extw %d1
020e: 3f01                   movew %d1,%sp@-
0210: 486e ffe0              pea %fp@(-32)
0214: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
0218: 486e ffe0              pea %fp@(-32)
021c: 3f3c 000b              movew #11,%sp@-
0220: 3f3c 0015              movew #21,%sp@-
0224: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
0228: 486e ffe0              pea %fp@(-32)
022c: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
0230: 6700 0018              beqw 0x24a
0234: 302e 000a              movew %fp@(10),%d0
0238: eb48                   lslw #5,%d0
023a: 322e 0008              movew %fp@(8),%d1
023e: d041                   addw %d1,%d0
0240: 43ed fa3e              lea %a5@(-1474),%a1
0244: 13bc 000b 0000         moveb #11,%a1@(0,%d0:w)
024a: 3f2e 000a              movew %fp@(10),%sp@-
024e: 3f2e 0008              movew %fp@(8),%sp@-
0252: 2f0e                   movel %fp,%sp@-
0254: 4ead 059a              jsr %a5@(1434)   ; JT[175] -> CODE11:0014
0258: 4e5e                   unlk %fp
025a: 205f                   moveal %sp@+,%a0
025c: 5c8f                   addql #6,%sp
025e: 4ed0                   jmp %a0@
0260: 0000 0000              orib #0,%d0

; ===== entry JT[171] A5+1402 =====
0264: 4e56 ffdc              linkw %fp,#-36
0268: 3f3c 0006              movew #6,%sp@-
026c: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
0270: 2f07                   movel %d7,%sp@-
0272: 7000                   moveq #0,%d0
0274: 7e1f                   moveq #31,%d7
0276: 9e40                   subw %d0,%d7
0278: 6d00 00ec              bltw 0x366
027c: 3d40 fffe              movew %d0,%fp@(-2)
0280: 2f07                   movel %d7,%sp@-
0282: 7000                   moveq #0,%d0
0284: 7e1f                   moveq #31,%d7
0286: 9e40                   subw %d0,%d7
0288: 6d00 00d2              bltw 0x35c
028c: 3d40 fffc              movew %d0,%fp@(-4)
0290: 302e fffe              movew %fp@(-2),%d0
0294: eb48                   lslw #5,%d0
0296: 322e fffc              movew %fp@(-4),%d1
029a: d041                   addw %d1,%d0
029c: 41ed fa3e              lea %a5@(-1474),%a0
02a0: 1230 0000              moveb %a0@(0,%d0:w),%d1
02a4: 4881                   extw %d1
02a6: 3f01                   movew %d1,%sp@-
02a8: 486e ffdc              pea %fp@(-36)
02ac: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
02b0: 486e ffdc              pea %fp@(-36)
02b4: 3f3c 000b              movew #11,%sp@-
02b8: 3f3c 0015              movew #21,%sp@-
02bc: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
02c0: 486e ffdc              pea %fp@(-36)
02c4: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
02c8: 6700 000e              beqw 0x2d8
02cc: 3f2e fffe              movew %fp@(-2),%sp@-
02d0: 3f2e fffc              movew %fp@(-4),%sp@-
02d4: 4ead 0452              jsr %a5@(1106)   ; JT[134] -> CODE8:15d6
02d8: 302e fffe              movew %fp@(-2),%d0
02dc: e348                   lslw #1,%d0
02de: 41ed af0c              lea %a5@(-20724),%a0
02e2: 3230 0000              movew %a0@(0,%d0:w),%d1
02e6: c3fc 0060              mulsw #96,%d1
02ea: 302e fffc              movew %fp@(-4),%d0
02ee: e348                   lslw #1,%d0
02f0: 41ed af0c              lea %a5@(-20724),%a0
02f4: 3430 0000              movew %a0@(0,%d0:w),%d2
02f8: d242                   addw %d2,%d1
02fa: 7000                   moveq #0,%d0
02fc: 41ed d63e              lea %a5@(-10690),%a0
0300: 1030 1000              moveb %a0@(0,%d1:w),%d0
0304: 3f00                   movew %d0,%sp@-
0306: 486e ffdc              pea %fp@(-36)
030a: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
030e: 486e ffdc              pea %fp@(-36)
0312: 3f3c 0007              movew #7,%sp@-
0316: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
031a: 486e ffdc              pea %fp@(-36)
031e: 3f3c 00fa              movew #250,%sp@-
0322: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0326: 486e ffdc              pea %fp@(-36)
032a: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
032e: 6700 0024              beqw 0x354
0332: 302e fffe              movew %fp@(-2),%d0
0336: e348                   lslw #1,%d0
0338: 41ed af0c              lea %a5@(-20724),%a0
033c: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0340: 302e fffc              movew %fp@(-4),%d0
0344: e348                   lslw #1,%d0
0346: 41ed af0c              lea %a5@(-20724),%a0
034a: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
034e: 4267                   clrw %sp@-
0350: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
0354: 526e fffc              addqw #1,%fp@(-4)
0358: 51cf ff36              dbf %d7,0x290
035c: 2e1f                   movel %sp@+,%d7
035e: 526e fffe              addqw #1,%fp@(-2)
0362: 51cf ff1c              dbf %d7,0x280
0366: 2e1f                   movel %sp@+,%d7
0368: 4e5e                   unlk %fp
036a: 4e75                   rts
036c: 0000 0000              orib #0,%d0

; ===== entry JT[172] A5+1410 =====
0370: 4e56 ffdc              linkw %fp,#-36
0374: 3f3c 0006              movew #6,%sp@-
0378: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
037c: 2f07                   movel %d7,%sp@-
037e: 7000                   moveq #0,%d0
0380: 7e1f                   moveq #31,%d7
0382: 9e40                   subw %d0,%d7
0384: 6d00 00c2              bltw 0x448
0388: 3d40 fffe              movew %d0,%fp@(-2)
038c: 2f07                   movel %d7,%sp@-
038e: 7000                   moveq #0,%d0
0390: 7e1f                   moveq #31,%d7
0392: 9e40                   subw %d0,%d7
0394: 6d00 00a8              bltw 0x43e
0398: 3d40 fffc              movew %d0,%fp@(-4)
039c: 302e fffe              movew %fp@(-2),%d0
03a0: eb48                   lslw #5,%d0
03a2: 322e fffc              movew %fp@(-4),%d1
03a6: d041                   addw %d1,%d0
03a8: 41ed fa3e              lea %a5@(-1474),%a0
03ac: 1230 0000              moveb %a0@(0,%d0:w),%d1
03b0: 4881                   extw %d1
03b2: 3f01                   movew %d1,%sp@-
03b4: 486e ffdc              pea %fp@(-36)
03b8: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
03bc: 486e ffdc              pea %fp@(-36)
03c0: 3f3c 0016              movew #22,%sp@-
03c4: 3f3c 0038              movew #56,%sp@-
03c8: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
03cc: 486e ffdc              pea %fp@(-36)
03d0: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
03d4: 6700 0060              beqw 0x436
03d8: 302e fffe              movew %fp@(-2),%d0
03dc: e348                   lslw #1,%d0
03de: 41ed af0c              lea %a5@(-20724),%a0
03e2: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
03e6: 302e fffc              movew %fp@(-4),%d0
03ea: e348                   lslw #1,%d0
03ec: 41ed af0c              lea %a5@(-20724),%a0
03f0: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
03f4: 2f2d abda              movel %a5@(-21542),%sp@-
03f8: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
03fc: 302e fffe              movew %fp@(-2),%d0
0400: eb48                   lslw #5,%d0
0402: 322e fffc              movew %fp@(-4),%d1
0406: d041                   addw %d1,%d0
0408: 43ed fa3e              lea %a5@(-1474),%a1
040c: 13bc 0039 0000         moveb #57,%a1@(0,%d0:w)
0412: 302e fffe              movew %fp@(-2),%d0
0416: e348                   lslw #1,%d0
0418: 41ed af0c              lea %a5@(-20724),%a0
041c: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0420: 302e fffc              movew %fp@(-4),%d0
0424: e348                   lslw #1,%d0
0426: 41ed af0c              lea %a5@(-20724),%a0
042a: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
042e: 3f3c 00fb              movew #251,%sp@-
0432: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
0436: 526e fffc              addqw #1,%fp@(-4)
043a: 51cf ff60              dbf %d7,0x39c
043e: 2e1f                   movel %sp@+,%d7
0440: 526e fffe              addqw #1,%fp@(-2)
0444: 51cf ff46              dbf %d7,0x38c
0448: 2e1f                   movel %sp@+,%d7
044a: 4e5e                   unlk %fp
044c: 4e75                   rts
044e: 0000 0000              orib #0,%d0

; ===== entry JT[176] A5+1442 =====
0452: 4e56 ffda              linkw %fp,#-38
0456: 3f3c 0006              movew #6,%sp@-
045a: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
045e: 2f07                   movel %d7,%sp@-
0460: 7000                   moveq #0,%d0
0462: 7e1f                   moveq #31,%d7
0464: 9e40                   subw %d0,%d7
0466: 6d00 0470              bltw 0x8d8
046a: 3d40 fffe              movew %d0,%fp@(-2)
046e: 2f07                   movel %d7,%sp@-
0470: 7000                   moveq #0,%d0
0472: 7e1f                   moveq #31,%d7
0474: 9e40                   subw %d0,%d7
0476: 6d00 0456              bltw 0x8ce
047a: 3d40 fffc              movew %d0,%fp@(-4)
047e: 302e fffe              movew %fp@(-2),%d0
0482: eb48                   lslw #5,%d0
0484: 322e fffc              movew %fp@(-4),%d1
0488: d041                   addw %d1,%d0
048a: 41ed fa3e              lea %a5@(-1474),%a0
048e: 1230 0000              moveb %a0@(0,%d0:w),%d1
0492: 4881                   extw %d1
0494: 3f01                   movew %d1,%sp@-
0496: 486e ffda              pea %fp@(-38)
049a: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
049e: 486e ffda              pea %fp@(-38)
04a2: 3f3c 0008              movew #8,%sp@-
04a6: 3f3c 000a              movew #10,%sp@-
04aa: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
04ae: 486e ffda              pea %fp@(-38)
04b2: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
04b6: 6700 0034              beqw 0x4ec
04ba: 3f2e fffe              movew %fp@(-2),%sp@-
04be: 3f2e fffc              movew %fp@(-4),%sp@-
04c2: 4ead 0452              jsr %a5@(1106)   ; JT[134] -> CODE8:15d6
04c6: 302e fffe              movew %fp@(-2),%d0
04ca: e348                   lslw #1,%d0
04cc: 41ed af0c              lea %a5@(-20724),%a0
04d0: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
04d4: 302e fffc              movew %fp@(-4),%d0
04d8: e348                   lslw #1,%d0
04da: 41ed af0c              lea %a5@(-20724),%a0
04de: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
04e2: 4267                   clrw %sp@-
04e4: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
04e8: 6000 03dc              braw 0x8c6
04ec: 302e fffe              movew %fp@(-2),%d0
04f0: eb48                   lslw #5,%d0
04f2: 322e fffc              movew %fp@(-4),%d1
04f6: d041                   addw %d1,%d0
04f8: 41ed fa3e              lea %a5@(-1474),%a0
04fc: 1230 0000              moveb %a0@(0,%d0:w),%d1
0500: 4881                   extw %d1
0502: 3f01                   movew %d1,%sp@-
0504: 486e ffda              pea %fp@(-38)
0508: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
050c: 486e ffda              pea %fp@(-38)
0510: 3f3c 0029              movew #41,%sp@-
0514: 3f3c 0038              movew #56,%sp@-
0518: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
051c: 486e ffda              pea %fp@(-38)
0520: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
0524: 6700 03a0              beqw 0x8c6
0528: 302e fffe              movew %fp@(-2),%d0
052c: eb48                   lslw #5,%d0
052e: 322e fffc              movew %fp@(-4),%d1
0532: d041                   addw %d1,%d0
0534: 41ed fa3e              lea %a5@(-1474),%a0
0538: 1230 0000              moveb %a0@(0,%d0:w),%d1
053c: 4881                   extw %d1
053e: 0441 0029              subiw #41,%d1
0542: 3d41 fffa              movew %d1,%fp@(-6)
0546: 302e fffa              movew %fp@(-6),%d0
054a: 0240 0001              andiw #1,%d0
054e: 4a40                   tstw %d0
0550: 6f00 0086              blew 0x5d8
0554: 302e fffe              movew %fp@(-2),%d0
0558: eb48                   lslw #5,%d0
055a: 322e fffc              movew %fp@(-4),%d1
055e: 5341                   subqw #1,%d1
0560: 0241 001f              andiw #31,%d1
0564: d041                   addw %d1,%d0
0566: 322e fffe              movew %fp@(-2),%d1
056a: eb49                   lslw #5,%d1
056c: 342e fffc              movew %fp@(-4),%d2
0570: 5342                   subqw #1,%d2
0572: 0242 001f              andiw #31,%d2
0576: d242                   addw %d2,%d1
0578: 41ed fa3e              lea %a5@(-1474),%a0
057c: 1430 1000              moveb %a0@(0,%d1:w),%d2
0580: 4882                   extw %d2
0582: 5942                   subqw #4,%d2
0584: 43ed fa3e              lea %a5@(-1474),%a1
0588: 1382 0000              moveb %d2,%a1@(0,%d0:w)
058c: 302e fffe              movew %fp@(-2),%d0
0590: e348                   lslw #1,%d0
0592: 41ed af0c              lea %a5@(-20724),%a0
0596: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
059a: 302e fffc              movew %fp@(-4),%d0
059e: 5340                   subqw #1,%d0
05a0: 0240 001f              andiw #31,%d0
05a4: e348                   lslw #1,%d0
05a6: 41ed af0c              lea %a5@(-20724),%a0
05aa: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
05ae: 302e fffe              movew %fp@(-2),%d0
05b2: eb48                   lslw #5,%d0
05b4: 322e fffc              movew %fp@(-4),%d1
05b8: 5341                   subqw #1,%d1
05ba: 0241 001f              andiw #31,%d1
05be: d041                   addw %d1,%d0
05c0: 41ed fa3e              lea %a5@(-1474),%a0
05c4: 1230 0000              moveb %a0@(0,%d0:w),%d1
05c8: 4881                   extw %d1
05ca: e549                   lslw #2,%d1
05cc: 41ed aaf6              lea %a5@(-21770),%a0
05d0: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
05d4: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
05d8: 302e fffa              movew %fp@(-6),%d0
05dc: 0240 0002              andiw #2,%d0
05e0: 4a40                   tstw %d0
05e2: 6f00 0086              blew 0x66a
05e6: 302e fffe              movew %fp@(-2),%d0
05ea: 5340                   subqw #1,%d0
05ec: 0240 001f              andiw #31,%d0
05f0: eb48                   lslw #5,%d0
05f2: 322e fffc              movew %fp@(-4),%d1
05f6: d041                   addw %d1,%d0
05f8: 322e fffe              movew %fp@(-2),%d1
05fc: 5341                   subqw #1,%d1
05fe: 0241 001f              andiw #31,%d1
0602: eb49                   lslw #5,%d1
0604: 342e fffc              movew %fp@(-4),%d2
0608: d242                   addw %d2,%d1
060a: 41ed fa3e              lea %a5@(-1474),%a0
060e: 1430 1000              moveb %a0@(0,%d1:w),%d2
0612: 4882                   extw %d2
0614: 5142                   subqw #8,%d2
0616: 43ed fa3e              lea %a5@(-1474),%a1
061a: 1382 0000              moveb %d2,%a1@(0,%d0:w)
061e: 302e fffe              movew %fp@(-2),%d0
0622: 5340                   subqw #1,%d0
0624: 0240 001f              andiw #31,%d0
0628: e348                   lslw #1,%d0
062a: 41ed af0c              lea %a5@(-20724),%a0
062e: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0632: 302e fffc              movew %fp@(-4),%d0
0636: e348                   lslw #1,%d0
0638: 41ed af0c              lea %a5@(-20724),%a0
063c: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0640: 302e fffe              movew %fp@(-2),%d0
0644: 5340                   subqw #1,%d0
0646: 0240 001f              andiw #31,%d0
064a: eb48                   lslw #5,%d0
064c: 322e fffc              movew %fp@(-4),%d1
0650: d041                   addw %d1,%d0
0652: 41ed fa3e              lea %a5@(-1474),%a0
0656: 1230 0000              moveb %a0@(0,%d0:w),%d1
065a: 4881                   extw %d1
065c: e549                   lslw #2,%d1
065e: 41ed aaf6              lea %a5@(-21770),%a0
0662: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
0666: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
066a: 302e fffa              movew %fp@(-6),%d0
066e: 0240 0004              andiw #4,%d0
0672: 4a40                   tstw %d0
0674: 6f00 0086              blew 0x6fc
0678: 302e fffe              movew %fp@(-2),%d0
067c: eb48                   lslw #5,%d0
067e: 322e fffc              movew %fp@(-4),%d1
0682: 5241                   addqw #1,%d1
0684: 0241 001f              andiw #31,%d1
0688: d041                   addw %d1,%d0
068a: 322e fffe              movew %fp@(-2),%d1
068e: eb49                   lslw #5,%d1
0690: 342e fffc              movew %fp@(-4),%d2
0694: 5242                   addqw #1,%d2
0696: 0242 001f              andiw #31,%d2
069a: d242                   addw %d2,%d1
069c: 41ed fa3e              lea %a5@(-1474),%a0
06a0: 1430 1000              moveb %a0@(0,%d1:w),%d2
06a4: 4882                   extw %d2
06a6: 5342                   subqw #1,%d2
06a8: 43ed fa3e              lea %a5@(-1474),%a1
06ac: 1382 0000              moveb %d2,%a1@(0,%d0:w)
06b0: 302e fffe              movew %fp@(-2),%d0
06b4: e348                   lslw #1,%d0
06b6: 41ed af0c              lea %a5@(-20724),%a0
06ba: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
06be: 302e fffc              movew %fp@(-4),%d0
06c2: 5240                   addqw #1,%d0
06c4: 0240 001f              andiw #31,%d0
06c8: e348                   lslw #1,%d0
06ca: 41ed af0c              lea %a5@(-20724),%a0
06ce: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
06d2: 302e fffe              movew %fp@(-2),%d0
06d6: eb48                   lslw #5,%d0
06d8: 322e fffc              movew %fp@(-4),%d1
06dc: 5241                   addqw #1,%d1
06de: 0241 001f              andiw #31,%d1
06e2: d041                   addw %d1,%d0
06e4: 41ed fa3e              lea %a5@(-1474),%a0
06e8: 1230 0000              moveb %a0@(0,%d0:w),%d1
06ec: 4881                   extw %d1
06ee: e549                   lslw #2,%d1
06f0: 41ed aaf6              lea %a5@(-21770),%a0
06f4: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
06f8: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
06fc: 302e fffa              movew %fp@(-6),%d0
0700: 0240 0008              andiw #8,%d0
0704: 4a40                   tstw %d0
0706: 6f00 0086              blew 0x78e
070a: 302e fffe              movew %fp@(-2),%d0
070e: 5240                   addqw #1,%d0
0710: 0240 001f              andiw #31,%d0
0714: eb48                   lslw #5,%d0
0716: 322e fffc              movew %fp@(-4),%d1
071a: d041                   addw %d1,%d0
071c: 322e fffe              movew %fp@(-2),%d1
0720: 5241                   addqw #1,%d1
0722: 0241 001f              andiw #31,%d1
0726: eb49                   lslw #5,%d1
0728: 342e fffc              movew %fp@(-4),%d2
072c: d242                   addw %d2,%d1
072e: 41ed fa3e              lea %a5@(-1474),%a0
0732: 1430 1000              moveb %a0@(0,%d1:w),%d2
0736: 4882                   extw %d2
0738: 5542                   subqw #2,%d2
073a: 43ed fa3e              lea %a5@(-1474),%a1
073e: 1382 0000              moveb %d2,%a1@(0,%d0:w)
0742: 302e fffe              movew %fp@(-2),%d0
0746: 5240                   addqw #1,%d0
0748: 0240 001f              andiw #31,%d0
074c: e348                   lslw #1,%d0
074e: 41ed af0c              lea %a5@(-20724),%a0
0752: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0756: 302e fffc              movew %fp@(-4),%d0
075a: e348                   lslw #1,%d0
075c: 41ed af0c              lea %a5@(-20724),%a0
0760: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0764: 302e fffe              movew %fp@(-2),%d0
0768: 5240                   addqw #1,%d0
076a: 0240 001f              andiw #31,%d0
076e: eb48                   lslw #5,%d0
0770: 322e fffc              movew %fp@(-4),%d1
0774: d041                   addw %d1,%d0
0776: 41ed fa3e              lea %a5@(-1474),%a0
077a: 1230 0000              moveb %a0@(0,%d0:w),%d1
077e: 4881                   extw %d1
0780: e549                   lslw #2,%d1
0782: 41ed aaf6              lea %a5@(-21770),%a0
0786: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
078a: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
078e: 3f2e fffe              movew %fp@(-2),%sp@-
0792: 3f2e fffc              movew %fp@(-4),%sp@-
0796: 4ead 0452              jsr %a5@(1106)   ; JT[134] -> CODE8:15d6
079a: 302e fffe              movew %fp@(-2),%d0
079e: e348                   lslw #1,%d0
07a0: 41ed af0c              lea %a5@(-20724),%a0
07a4: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
07a8: 302e fffc              movew %fp@(-4),%d0
07ac: e348                   lslw #1,%d0
07ae: 41ed af0c              lea %a5@(-20724),%a0
07b2: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
07b6: 4267                   clrw %sp@-
07b8: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
07bc: 302e fffe              movew %fp@(-2),%d0
07c0: eb48                   lslw #5,%d0
07c2: 322e fffc              movew %fp@(-4),%d1
07c6: 5341                   subqw #1,%d1
07c8: 0241 001f              andiw #31,%d1
07cc: d041                   addw %d1,%d0
07ce: 41ed fa3e              lea %a5@(-1474),%a0
07d2: 1230 0000              moveb %a0@(0,%d0:w),%d1
07d6: 4881                   extw %d1
07d8: 3f01                   movew %d1,%sp@-
07da: 486e ffda              pea %fp@(-38)
07de: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
07e2: 486e ffda              pea %fp@(-38)
07e6: 4267                   clrw %sp@-
07e8: 3f3c 0007              movew #7,%sp@-
07ec: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
07f0: 486e ffda              pea %fp@(-38)
07f4: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
07f8: 6700 0016              beqw 0x810
07fc: 3f2e fffe              movew %fp@(-2),%sp@-
0800: 302e fffc              movew %fp@(-4),%d0
0804: 5340                   subqw #1,%d0
0806: 0240 001f              andiw #31,%d0
080a: 3f00                   movew %d0,%sp@-
080c: 4ead 0452              jsr %a5@(1106)   ; JT[134] -> CODE8:15d6
0810: 302e fffe              movew %fp@(-2),%d0
0814: 5240                   addqw #1,%d0
0816: 0240 001f              andiw #31,%d0
081a: eb48                   lslw #5,%d0
081c: 322e fffc              movew %fp@(-4),%d1
0820: 5341                   subqw #1,%d1
0822: 0241 001f              andiw #31,%d1
0826: d041                   addw %d1,%d0
0828: 41ed fa3e              lea %a5@(-1474),%a0
082c: 1230 0000              moveb %a0@(0,%d0:w),%d1
0830: 4881                   extw %d1
0832: 3f01                   movew %d1,%sp@-
0834: 486e ffda              pea %fp@(-38)
0838: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
083c: 486e ffda              pea %fp@(-38)
0840: 4267                   clrw %sp@-
0842: 3f3c 0007              movew #7,%sp@-
0846: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
084a: 486e ffda              pea %fp@(-38)
084e: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
0852: 6700 001e              beqw 0x872
0856: 302e fffe              movew %fp@(-2),%d0
085a: 5240                   addqw #1,%d0
085c: 0240 001f              andiw #31,%d0
0860: 3f00                   movew %d0,%sp@-
0862: 302e fffc              movew %fp@(-4),%d0
0866: 5340                   subqw #1,%d0
0868: 0240 001f              andiw #31,%d0
086c: 3f00                   movew %d0,%sp@-
086e: 4ead 0452              jsr %a5@(1106)   ; JT[134] -> CODE8:15d6
0872: 302e fffe              movew %fp@(-2),%d0
0876: 5240                   addqw #1,%d0
0878: 0240 001f              andiw #31,%d0
087c: eb48                   lslw #5,%d0
087e: 322e fffc              movew %fp@(-4),%d1
0882: d041                   addw %d1,%d0
0884: 41ed fa3e              lea %a5@(-1474),%a0
0888: 1230 0000              moveb %a0@(0,%d0:w),%d1
088c: 4881                   extw %d1
088e: 3f01                   movew %d1,%sp@-
0890: 486e ffda              pea %fp@(-38)
0894: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
0898: 486e ffda              pea %fp@(-38)
089c: 4267                   clrw %sp@-
089e: 3f3c 0007              movew #7,%sp@-
08a2: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
08a6: 486e ffda              pea %fp@(-38)
08aa: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
08ae: 6700 0016              beqw 0x8c6
08b2: 302e fffe              movew %fp@(-2),%d0
08b6: 5240                   addqw #1,%d0
08b8: 0240 001f              andiw #31,%d0
08bc: 3f00                   movew %d0,%sp@-
08be: 3f2e fffc              movew %fp@(-4),%sp@-
08c2: 4ead 0452              jsr %a5@(1106)   ; JT[134] -> CODE8:15d6
08c6: 526e fffc              addqw #1,%fp@(-4)
08ca: 51cf fbb2              dbf %d7,0x47e
08ce: 2e1f                   movel %sp@+,%d7
08d0: 526e fffe              addqw #1,%fp@(-2)
08d4: 51cf fb98              dbf %d7,0x46e
08d8: 2e1f                   movel %sp@+,%d7
08da: 4e5e                   unlk %fp
08dc: 4e75                   rts

; ===== entry JT[170] A5+1394 =====
08de: 4e56 ffd4              linkw %fp,#-44
08e2: 48e7 0020              moveml %a2,%sp@-
08e6: 3f3c 0002              movew #2,%sp@-
08ea: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
08ee: 302d ac04              movew %a5@(-21500),%d0
08f2: e348                   lslw #1,%d0
08f4: 41ed ae4c              lea %a5@(-20916),%a0
08f8: 3d70 0000 fffe         movew %a0@(0,%d0:w),%fp@(-2)
08fe: 302d ac02              movew %a5@(-21502),%d0
0902: e348                   lslw #1,%d0
0904: 41ed ae4c              lea %a5@(-20916),%a0
0908: 3d70 0000 fffc         movew %a0@(0,%d0:w),%fp@(-4)
090e: 2f07                   movel %d7,%sp@-
0910: 302e fffc              movew %fp@(-4),%d0
0914: 0640 000e              addiw #14,%d0
0918: 322e fffc              movew %fp@(-4),%d1
091c: 3e00                   movew %d0,%d7
091e: 9e41                   subw %d1,%d7
0920: 6d00 01d6              bltw 0xaf8
0924: 3d41 fff8              movew %d1,%fp@(-8)
0928: 2f07                   movel %d7,%sp@-
092a: 302e fffe              movew %fp@(-2),%d0
092e: 0640 000e              addiw #14,%d0
0932: 322e fffe              movew %fp@(-2),%d1
0936: 3e00                   movew %d0,%d7
0938: 9e41                   subw %d1,%d7
093a: 6d00 01b2              bltw 0xaee
093e: 3d41 fffa              movew %d1,%fp@(-6)
0942: 302e fffa              movew %fp@(-6),%d0
0946: 0240 001f              andiw #31,%d0
094a: e348                   lslw #1,%d0
094c: 41ed af0c              lea %a5@(-20724),%a0
0950: 3230 0000              movew %a0@(0,%d0:w),%d1
0954: 5241                   addqw #1,%d1
0956: c3fc 0060              mulsw #96,%d1
095a: 302e fff8              movew %fp@(-8),%d0
095e: 0240 001f              andiw #31,%d0
0962: e348                   lslw #1,%d0
0964: 41ed af0c              lea %a5@(-20724),%a0
0968: 3430 0000              movew %a0@(0,%d0:w),%d2
096c: 5242                   addqw #1,%d2
096e: d242                   addw %d2,%d1
0970: 7000                   moveq #0,%d0
0972: 41ed d63e              lea %a5@(-10690),%a0
0976: 1030 1000              moveb %a0@(0,%d1:w),%d0
097a: 3d40 fff4              movew %d0,%fp@(-12)
097e: 3f2e fff4              movew %fp@(-12),%sp@-
0982: 486e ffd4              pea %fp@(-44)
0986: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
098a: 486e ffd4              pea %fp@(-44)
098e: 3f3c 0020              movew #32,%sp@-
0992: 3f3c 00e0              movew #224,%sp@-
0996: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
099a: 486e ffd4              pea %fp@(-44)
099e: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
09a2: 6700 00aa              beqw 0xa4e
09a6: 2f07                   movel %d7,%sp@-
09a8: 7001                   moveq #1,%d0
09aa: 3e2e 0008              movew %fp@(8),%d7
09ae: 9e40                   subw %d0,%d7
09b0: 6d00 009a              bltw 0xa4c
09b4: 3d40 fff6              movew %d0,%fp@(-10)
09b8: 302e fff4              movew %fp@(-12),%d0
09bc: c1fc 000e              mulsw #14,%d0
09c0: 45ed b0ea              lea %a5@(-20246),%a2
09c4: 45f2 0000              lea %a2@(0,%d0:w),%a2
09c8: 0c12 0006              cmpib #6,%a2@
09cc: 6600 0034              bnew 0xa02
09d0: 3f2e fff4              movew %fp@(-12),%sp@-
09d4: 4ead 046a              jsr %a5@(1130)   ; JT[137] -> CODE8:185c
09d8: 302e 000a              movew %fp@(10),%d0
09dc: c1fc 0026              mulsw #38,%d0
09e0: 322e 000a              movew %fp@(10),%d1
09e4: c3fc 0026              mulsw #38,%d1
09e8: 41ed a4f6              lea %a5@(-23306),%a0
09ec: 2430 1000              movel %a0@(0,%d1:w),%d2
09f0: 0682 0000 03e8         addil #1000,%d2
09f6: 43ed a4f6              lea %a5@(-23306),%a1
09fa: 2382 0000              movel %d2,%a1@(0,%d0:w)
09fe: 6000 0044              braw 0xa44
0a02: 302a 0002              movew %a2@(2),%d0
0a06: 5340                   subqw #1,%d0
0a08: 3540 0002              movew %d0,%a2@(2)
0a0c: 0c6a 0001 0002         cmpiw #1,%a2@(2)
0a12: 6c00 000a              bgew 0xa1e
0a16: 3f2e fff4              movew %fp@(-12),%sp@-
0a1a: 4ead 046a              jsr %a5@(1130)   ; JT[137] -> CODE8:185c
0a1e: 302e 000a              movew %fp@(10),%d0
0a22: c1fc 0026              mulsw #38,%d0
0a26: 322e 000a              movew %fp@(10),%d1
0a2a: c3fc 0026              mulsw #38,%d1
0a2e: 41ed a4f6              lea %a5@(-23306),%a0
0a32: 2430 1000              movel %a0@(0,%d1:w),%d2
0a36: 0682 0000 0019         addil #25,%d2
0a3c: 43ed a4f6              lea %a5@(-23306),%a1
0a40: 2382 0000              movel %d2,%a1@(0,%d0:w)
0a44: 526e fff6              addqw #1,%fp@(-10)
0a48: 51cf ff6e              dbf %d7,0x9b8
0a4c: 2e1f                   movel %sp@+,%d7
0a4e: 0c6e 0001 0008         cmpiw #1,%fp@(8)
0a54: 6f00 0090              blew 0xae6
0a58: 3f2e fff4              movew %fp@(-12),%sp@-
0a5c: 486e ffd4              pea %fp@(-44)
0a60: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
0a64: 486e ffd4              pea %fp@(-44)
0a68: 3f3c 0011              movew #17,%sp@-
0a6c: 3f3c 001f              movew #31,%sp@-
0a70: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
0a74: 486e ffd4              pea %fp@(-44)
0a78: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
0a7c: 6700 0068              beqw 0xae6
0a80: 2f07                   movel %d7,%sp@-
0a82: 302e 0008              movew %fp@(8),%d0
0a86: 5340                   subqw #1,%d0
0a88: 7201                   moveq #1,%d1
0a8a: 3e00                   movew %d0,%d7
0a8c: 9e41                   subw %d1,%d7
0a8e: 6d00 0054              bltw 0xae4
0a92: 3d41 fff6              movew %d1,%fp@(-10)
0a96: 302e fffa              movew %fp@(-6),%d0
0a9a: e348                   lslw #1,%d0
0a9c: 41ed af0c              lea %a5@(-20724),%a0
0aa0: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0aa4: 302e fff8              movew %fp@(-8),%d0
0aa8: e348                   lslw #1,%d0
0aaa: 41ed af0c              lea %a5@(-20724),%a0
0aae: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0ab2: 4ead 0462              jsr %a5@(1122)   ; JT[136] -> CODE8:1742
0ab6: 302e 000a              movew %fp@(10),%d0
0aba: c1fc 0026              mulsw #38,%d0
0abe: 322e 000a              movew %fp@(10),%d1
0ac2: c3fc 0026              mulsw #38,%d1
0ac6: 41ed a4f6              lea %a5@(-23306),%a0
0aca: 2430 1000              movel %a0@(0,%d1:w),%d2
0ace: 0682 0000 000a         addil #10,%d2
0ad4: 43ed a4f6              lea %a5@(-23306),%a1
0ad8: 2382 0000              movel %d2,%a1@(0,%d0:w)
0adc: 526e fff6              addqw #1,%fp@(-10)
0ae0: 51cf ffb4              dbf %d7,0xa96
0ae4: 2e1f                   movel %sp@+,%d7
0ae6: 526e fffa              addqw #1,%fp@(-6)
0aea: 51cf fe56              dbf %d7,0x942
0aee: 2e1f                   movel %sp@+,%d7
0af0: 526e fff8              addqw #1,%fp@(-8)
0af4: 51cf fe32              dbf %d7,0x928
0af8: 2e1f                   movel %sp@+,%d7
0afa: 4ead 0262              jsr %a5@(610)   ; JT[72] -> CODE6:05a8
0afe: 3b7c 0180 a2f2         movew #384,%a5@(-23822)
0b04: 4cdf 0400              moveml %sp@+,%a2
0b08: 4e5e                   unlk %fp
0b0a: 2e9f                   movel %sp@+,%sp@
0b0c: 4e75                   rts
0b0e: 0000 0000              orib #0,%d0

; ===== entry JT[177] A5+1450 =====
0b12: 4e56 0000              linkw %fp,#0
0b16: 302e 0008              movew %fp@(8),%d0
0b1a: c1fc 0026              mulsw #38,%d0
0b1e: 41ed a4ec              lea %a5@(-23316),%a0
0b22: 4a70 0000              tstw %a0@(0,%d0:w)
0b26: 6e00 0006              bgtw 0xb2e
0b2a: 6000 0058              braw 0xb84
0b2e: 3f2e 0008              movew %fp@(8),%sp@-
0b32: 302e 0008              movew %fp@(8),%d0
0b36: c1fc 0026              mulsw #38,%d0
0b3a: 41ed a4e0              lea %a5@(-23328),%a0
0b3e: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0b42: 4ead 0572              jsr %a5@(1394)   ; JT[170] -> CODE11:08de
0b46: 1f3c 000a              moveb #10,%sp@-
0b4a: 302e 0008              movew %fp@(8),%d0
0b4e: c1fc 0026              mulsw #38,%d0
0b52: 41ed a4ec              lea %a5@(-23316),%a0
0b56: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0b5a: 3f2e 0008              movew %fp@(8),%sp@-
0b5e: 4ead 02aa              jsr %a5@(682)   ; JT[81] -> CODE6:2298
0b62: 302e 0008              movew %fp@(8),%d0
0b66: c1fc 0026              mulsw #38,%d0
0b6a: 322e 0008              movew %fp@(8),%d1
0b6e: c3fc 0026              mulsw #38,%d1
0b72: 41ed a4ec              lea %a5@(-23316),%a0
0b76: 3430 1000              movew %a0@(0,%d1:w),%d2
0b7a: 5342                   subqw #1,%d2
0b7c: 43ed a4ec              lea %a5@(-23316),%a1
0b80: 3382 0000              movew %d2,%a1@(0,%d0:w)
0b84: 4e5e                   unlk %fp
0b86: 205f                   moveal %sp@+,%a0
0b88: 548f                   addql #2,%sp
0b8a: 4ed0                   jmp %a0@
0b8c: 0000 0000              orib #0,%d0
0b90: 4e56 ffde              linkw %fp,#-34
0b94: 426e 000e              clrw %fp@(14)
0b98: 102e 0008              moveb %fp@(8),%d0
0b9c: 4880                   extw %d0
0b9e: c1fc 000c              mulsw #12,%d0
0ba2: 322e 000c              movew %fp@(12),%d1
0ba6: 41ed af6a              lea %a5@(-20630),%a0
0baa: d270 0000              addw %a0@(0,%d0:w),%d1
0bae: e349                   lslw #1,%d1
0bb0: 41ed acca              lea %a5@(-21302),%a0
0bb4: 3030 1000              movew %a0@(0,%d1:w),%d0
0bb8: c1fc 0060              mulsw #96,%d0
0bbc: 122e 0008              moveb %fp@(8),%d1
0bc0: 4881                   extw %d1
0bc2: c3fc 000c              mulsw #12,%d1
0bc6: 342e 000a              movew %fp@(10),%d2
0bca: 41ed af68              lea %a5@(-20632),%a0
0bce: d470 1000              addw %a0@(0,%d1:w),%d2
0bd2: e34a                   lslw #1,%d2
0bd4: 41ed acca              lea %a5@(-21302),%a0
0bd8: 3230 2000              movew %a0@(0,%d2:w),%d1
0bdc: d041                   addw %d1,%d0
0bde: 7200                   moveq #0,%d1
0be0: 41ed d63e              lea %a5@(-10690),%a0
0be4: 1230 0000              moveb %a0@(0,%d0:w),%d1
0be8: 3d41 fffe              movew %d1,%fp@(-2)
0bec: 3f2e fffe              movew %fp@(-2),%sp@-
0bf0: 486e ffde              pea %fp@(-34)
0bf4: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
0bf8: 486e ffde              pea %fp@(-34)
0bfc: 3f3c 0020              movew #32,%sp@-
0c00: 3f3c 00e0              movew #224,%sp@-
0c04: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
0c08: 486e ffde              pea %fp@(-34)
0c0c: 3f3c 0011              movew #17,%sp@-
0c10: 3f3c 001f              movew #31,%sp@-
0c14: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
0c18: 486e ffde              pea %fp@(-34)
0c1c: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
0c20: 6700 0008              beqw 0xc2a
0c24: 3d6e fffe 000e         movew %fp@(-2),%fp@(14)
0c2a: 102e 0008              moveb %fp@(8),%d0
0c2e: 4880                   extw %d0
0c30: c1fc 000c              mulsw #12,%d0
0c34: 322e 000c              movew %fp@(12),%d1
0c38: 41ed af6e              lea %a5@(-20626),%a0
0c3c: d270 0000              addw %a0@(0,%d0:w),%d1
0c40: e349                   lslw #1,%d1
0c42: 41ed acca              lea %a5@(-21302),%a0
0c46: 3030 1000              movew %a0@(0,%d1:w),%d0
0c4a: c1fc 0060              mulsw #96,%d0
0c4e: 122e 0008              moveb %fp@(8),%d1
0c52: 4881                   extw %d1
0c54: c3fc 000c              mulsw #12,%d1
0c58: 342e 000a              movew %fp@(10),%d2
0c5c: 41ed af6c              lea %a5@(-20628),%a0
0c60: d470 1000              addw %a0@(0,%d1:w),%d2
0c64: e34a                   lslw #1,%d2
0c66: 41ed acca              lea %a5@(-21302),%a0
0c6a: 3230 2000              movew %a0@(0,%d2:w),%d1
0c6e: d041                   addw %d1,%d0
0c70: 7200                   moveq #0,%d1
0c72: 41ed d63e              lea %a5@(-10690),%a0
0c76: 1230 0000              moveb %a0@(0,%d0:w),%d1
0c7a: 3d41 fffe              movew %d1,%fp@(-2)
0c7e: 3f2e fffe              movew %fp@(-2),%sp@-
0c82: 486e ffde              pea %fp@(-34)
0c86: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
0c8a: 486e ffde              pea %fp@(-34)
0c8e: 3f3c 0020              movew #32,%sp@-
0c92: 3f3c 00e0              movew #224,%sp@-
0c96: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
0c9a: 486e ffde              pea %fp@(-34)
0c9e: 3f3c 0011              movew #17,%sp@-
0ca2: 3f3c 001f              movew #31,%sp@-
0ca6: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
0caa: 486e ffde              pea %fp@(-34)
0cae: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
0cb2: 6700 0008              beqw 0xcbc
0cb6: 3d6e fffe 000e         movew %fp@(-2),%fp@(14)
0cbc: 102e 0008              moveb %fp@(8),%d0
0cc0: 4880                   extw %d0
0cc2: c1fc 000c              mulsw #12,%d0
0cc6: 322e 000c              movew %fp@(12),%d1
0cca: 41ed af72              lea %a5@(-20622),%a0
0cce: d270 0000              addw %a0@(0,%d0:w),%d1
0cd2: e349                   lslw #1,%d1
0cd4: 41ed acca              lea %a5@(-21302),%a0
0cd8: 3030 1000              movew %a0@(0,%d1:w),%d0
0cdc: c1fc 0060              mulsw #96,%d0
0ce0: 122e 0008              moveb %fp@(8),%d1
0ce4: 4881                   extw %d1
0ce6: c3fc 000c              mulsw #12,%d1
0cea: 342e 000a              movew %fp@(10),%d2
0cee: 41ed af70              lea %a5@(-20624),%a0
0cf2: d470 1000              addw %a0@(0,%d1:w),%d2
0cf6: e34a                   lslw #1,%d2
0cf8: 41ed acca              lea %a5@(-21302),%a0
0cfc: 3230 2000              movew %a0@(0,%d2:w),%d1
0d00: d041                   addw %d1,%d0
0d02: 7200                   moveq #0,%d1
0d04: 41ed d63e              lea %a5@(-10690),%a0
0d08: 1230 0000              moveb %a0@(0,%d0:w),%d1
0d0c: 3d41 fffe              movew %d1,%fp@(-2)
0d10: 3f2e fffe              movew %fp@(-2),%sp@-
0d14: 486e ffde              pea %fp@(-34)
0d18: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
0d1c: 486e ffde              pea %fp@(-34)
0d20: 3f3c 0020              movew #32,%sp@-
0d24: 3f3c 00e0              movew #224,%sp@-
0d28: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
0d2c: 486e ffde              pea %fp@(-34)
0d30: 3f3c 0011              movew #17,%sp@-
0d34: 3f3c 001f              movew #31,%sp@-
0d38: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
0d3c: 486e ffde              pea %fp@(-34)
0d40: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
0d44: 6700 0008              beqw 0xd4e
0d48: 3d6e fffe 000e         movew %fp@(-2),%fp@(14)
0d4e: 4e5e                   unlk %fp
0d50: 205f                   moveal %sp@+,%a0
0d52: 5c8f                   addql #6,%sp
0d54: 4ed0                   jmp %a0@

; ===== entry JT[178] A5+1458 =====
0d56: 4e56 ff7c              linkw %fp,#-132
0d5a: 48e7 1000              moveml %d3,%sp@-
0d5e: 206e 0008              moveal %fp@(8),%a0
0d62: 43ee ff80              lea %fp@(-128),%a1
0d66: 701f                   moveq #31,%d0
0d68: 22d8                   movel %a0@+,%a1@+
0d6a: 51c8 fffc              dbf %d0,0xd68
0d6e: 102e 0016              moveb %fp@(22),%d0
0d72: 0c00 0002              cmpib #2,%d0
0d76: 6600 010a              bnew 0xe82
0d7a: 558f                   subql #2,%sp
0d7c: 486e ff80              pea %fp@(-128)
0d80: 2f3c 0000 0001         movel #1,%sp@-
0d86: a85d                   TRAP _BitTst
0d88: 4a1f                   tstb %sp@+
0d8a: 6700 000a              beqw 0xd96
0d8e: 226e 0010              moveal %fp@(16),%a1
0d92: 12bc 0006              moveb #6,%a1@
0d96: 558f                   subql #2,%sp
0d98: 486e ff80              pea %fp@(-128)
0d9c: 42a7                   clrl %sp@-
0d9e: a85d                   TRAP _BitTst
0da0: 4a1f                   tstb %sp@+
0da2: 6700 000a              beqw 0xdae
0da6: 226e 0010              moveal %fp@(16),%a1
0daa: 12bc 0004              moveb #4,%a1@
0dae: 558f                   subql #2,%sp
0db0: 486e ff81              pea %fp@(-127)
0db4: 2f3c 0000 0007         movel #7,%sp@-
0dba: a85d                   TRAP _BitTst
0dbc: 4a1f                   tstb %sp@+
0dbe: 6700 000a              beqw 0xdca
0dc2: 226e 0010              moveal %fp@(16),%a1
0dc6: 12bc 000c              moveb #12,%a1@
0dca: 558f                   subql #2,%sp
0dcc: 486e ff80              pea %fp@(-128)
0dd0: 2f3c 0000 0007         movel #7,%sp@-
0dd6: a85d                   TRAP _BitTst
0dd8: 4a1f                   tstb %sp@+
0dda: 6700 000a              beqw 0xde6
0dde: 226e 0010              moveal %fp@(16),%a1
0de2: 12bc 0002              moveb #2,%a1@
0de6: 558f                   subql #2,%sp
0de8: 486e ff80              pea %fp@(-128)
0dec: 2f3c 0000 0005         movel #5,%sp@-
0df2: a85d                   TRAP _BitTst
0df4: 4a1f                   tstb %sp@+
0df6: 6700 000a              beqw 0xe02
0dfa: 226e 0010              moveal %fp@(16),%a1
0dfe: 12bc 0008              moveb #8,%a1@
0e02: 558f                   subql #2,%sp
0e04: 486e ff81              pea %fp@(-127)
0e08: 2f3c 0000 0003         movel #3,%sp@-
0e0e: a85d                   TRAP _BitTst
0e10: 4a1f                   tstb %sp@+
0e12: 6700 000a              beqw 0xe1e
0e16: 226e 0010              moveal %fp@(16),%a1
0e1a: 12bc 0003              moveb #3,%a1@
0e1e: 558f                   subql #2,%sp
0e20: 486e ff81              pea %fp@(-127)
0e24: 2f3c 0000 0002         movel #2,%sp@-
0e2a: a85d                   TRAP _BitTst
0e2c: 4a1f                   tstb %sp@+
0e2e: 6700 000a              beqw 0xe3a
0e32: 226e 0010              moveal %fp@(16),%a1
0e36: 12bc 0001              moveb #1,%a1@
0e3a: 558f                   subql #2,%sp
0e3c: 486e ff81              pea %fp@(-127)
0e40: 2f3c 0000 0001         movel #1,%sp@-
0e46: a85d                   TRAP _BitTst
0e48: 4a1f                   tstb %sp@+
0e4a: 6700 000a              beqw 0xe56
0e4e: 226e 0010              moveal %fp@(16),%a1
0e52: 12bc 0009              moveb #9,%a1@
0e56: 558f                   subql #2,%sp
0e58: 486e ff80              pea %fp@(-128)
0e5c: 2f3c 0000 0006         movel #6,%sp@-
0e62: a85d                   TRAP _BitTst
0e64: 101f                   moveb %sp@+,%d0
0e66: 558f                   subql #2,%sp
0e68: 486e ff86              pea %fp@(-122)
0e6c: 2f3c 0000 0006         movel #6,%sp@-
0e72: 2600                   movel %d0,%d3
0e74: a85d                   TRAP _BitTst
0e76: 861f                   orb %sp@+,%d3
0e78: 226e 000c              moveal %fp@(12),%a1
0e7c: 1283                   moveb %d3,%a1@
0e7e: 6000 03c4              braw 0x1244
0e82: 0c00 0003              cmpib #3,%d0
0e86: 6600 0106              bnew 0xf8e
0e8a: 558f                   subql #2,%sp
0e8c: 486e ff85              pea %fp@(-123)
0e90: 2f3c 0000 0001         movel #1,%sp@-
0e96: a85d                   TRAP _BitTst
0e98: 4a1f                   tstb %sp@+
0e9a: 6700 000a              beqw 0xea6
0e9e: 226e 0010              moveal %fp@(16),%a1
0ea2: 12bc 0006              moveb #6,%a1@
0ea6: 558f                   subql #2,%sp
0ea8: 486e ff85              pea %fp@(-123)
0eac: 2f3c 0000 0004         movel #4,%sp@-
0eb2: a85d                   TRAP _BitTst
0eb4: 4a1f                   tstb %sp@+
0eb6: 6700 000a              beqw 0xec2
0eba: 226e 0010              moveal %fp@(16),%a1
0ebe: 12bc 0004              moveb #4,%a1@
0ec2: 558f                   subql #2,%sp
0ec4: 486e ff85              pea %fp@(-123)
0ec8: 42a7                   clrl %sp@-
0eca: a85d                   TRAP _BitTst
0ecc: 4a1f                   tstb %sp@+
0ece: 6700 000a              beqw 0xeda
0ed2: 226e 0010              moveal %fp@(16),%a1
0ed6: 12bc 000c              moveb #12,%a1@
0eda: 558f                   subql #2,%sp
0edc: 486e ff84              pea %fp@(-124)
0ee0: 2f3c 0000 0001         movel #1,%sp@-
0ee6: a85d                   TRAP _BitTst
0ee8: 4a1f                   tstb %sp@+
0eea: 6700 000a              beqw 0xef6
0eee: 226e 0010              moveal %fp@(16),%a1
0ef2: 12bc 0002              moveb #2,%a1@
0ef6: 558f                   subql #2,%sp
0ef8: 486e ff84              pea %fp@(-124)
0efc: 2f3c 0000 0002         movel #2,%sp@-
0f02: a85d                   TRAP _BitTst
0f04: 4a1f                   tstb %sp@+
0f06: 6700 000a              beqw 0xf12
0f0a: 226e 0010              moveal %fp@(16),%a1
0f0e: 12bc 0008              moveb #8,%a1@
0f12: 558f                   subql #2,%sp
0f14: 486e ff84              pea %fp@(-124)
0f18: 2f3c 0000 0007         movel #7,%sp@-
0f1e: a85d                   TRAP _BitTst
0f20: 4a1f                   tstb %sp@+
0f22: 6700 000a              beqw 0xf2e
0f26: 226e 0010              moveal %fp@(16),%a1
0f2a: 12bc 0003              moveb #3,%a1@
0f2e: 558f                   subql #2,%sp
0f30: 486e ff84              pea %fp@(-124)
0f34: 2f3c 0000 0005         movel #5,%sp@-
0f3a: a85d                   TRAP _BitTst
0f3c: 4a1f                   tstb %sp@+
0f3e: 6700 000a              beqw 0xf4a
0f42: 226e 0010              moveal %fp@(16),%a1
0f46: 12bc 0001              moveb #1,%a1@
0f4a: 558f                   subql #2,%sp
0f4c: 486e ff83              pea %fp@(-125)
0f50: 42a7                   clrl %sp@-
0f52: a85d                   TRAP _BitTst
0f54: 4a1f                   tstb %sp@+
0f56: 6700 000a              beqw 0xf62
0f5a: 226e 0010              moveal %fp@(16),%a1
0f5e: 12bc 0009              moveb #9,%a1@
0f62: 558f                   subql #2,%sp
0f64: 486e ff85              pea %fp@(-123)
0f68: 2f3c 0000 0007         movel #7,%sp@-
0f6e: a85d                   TRAP _BitTst
0f70: 101f                   moveb %sp@+,%d0
0f72: 558f                   subql #2,%sp
0f74: 486e ff85              pea %fp@(-123)
0f78: 2f3c 0000 0006         movel #6,%sp@-
0f7e: 2600                   movel %d0,%d3
0f80: a85d                   TRAP _BitTst
0f82: 861f                   orb %sp@+,%d3
0f84: 226e 000c              moveal %fp@(12),%a1
0f88: 1283                   moveb %d3,%a1@
0f8a: 6000 02b8              braw 0x1244
0f8e: 0c00 0001              cmpib #1,%d0
0f92: 6600 010a              bnew 0x109e
0f96: 558f                   subql #2,%sp
0f98: 486e ff8a              pea %fp@(-118)
0f9c: 2f3c 0000 0004         movel #4,%sp@-
0fa2: a85d                   TRAP _BitTst
0fa4: 4a1f                   tstb %sp@+
0fa6: 6700 000a              beqw 0xfb2
0faa: 226e 0010              moveal %fp@(16),%a1
0fae: 12bc 0006              moveb #6,%a1@
0fb2: 558f                   subql #2,%sp
0fb4: 486e ff8a              pea %fp@(-118)
0fb8: 2f3c 0000 0003         movel #3,%sp@-
0fbe: a85d                   TRAP _BitTst
0fc0: 4a1f                   tstb %sp@+
0fc2: 6700 000a              beqw 0xfce
0fc6: 226e 0010              moveal %fp@(16),%a1
0fca: 12bc 0004              moveb #4,%a1@
0fce: 558f                   subql #2,%sp
0fd0: 486e ff8a              pea %fp@(-118)
0fd4: 2f3c 0000 0002         movel #2,%sp@-
0fda: a85d                   TRAP _BitTst
0fdc: 4a1f                   tstb %sp@+
0fde: 6700 000a              beqw 0xfea
0fe2: 226e 0010              moveal %fp@(16),%a1
0fe6: 12bc 000c              moveb #12,%a1@
0fea: 558f                   subql #2,%sp
0fec: 486e ff8a              pea %fp@(-118)
0ff0: 2f3c 0000 0001         movel #1,%sp@-
0ff6: a85d                   TRAP _BitTst
0ff8: 4a1f                   tstb %sp@+
0ffa: 6700 000a              beqw 0x1006
0ffe: 226e 0010              moveal %fp@(16),%a1
1002: 12bc 0002              moveb #2,%a1@
1006: 558f                   subql #2,%sp
1008: 486e ff8b              pea %fp@(-117)
100c: 2f3c 0000 0007         movel #7,%sp@-
1012: a85d                   TRAP _BitTst
1014: 4a1f                   tstb %sp@+
1016: 6700 000a              beqw 0x1022
101a: 226e 0010              moveal %fp@(16),%a1
101e: 12bc 0008              moveb #8,%a1@
1022: 558f                   subql #2,%sp
1024: 486e ff8b              pea %fp@(-117)
1028: 2f3c 0000 0006         movel #6,%sp@-
102e: a85d                   TRAP _BitTst
1030: 4a1f                   tstb %sp@+
1032: 6700 000a              beqw 0x103e
1036: 226e 0010              moveal %fp@(16),%a1
103a: 12bc 0003              moveb #3,%a1@
103e: 558f                   subql #2,%sp
1040: 486e ff8b              pea %fp@(-117)
1044: 2f3c 0000 0004         movel #4,%sp@-
104a: a85d                   TRAP _BitTst
104c: 4a1f                   tstb %sp@+
104e: 6700 000a              beqw 0x105a
1052: 226e 0010              moveal %fp@(16),%a1
1056: 12bc 0001              moveb #1,%a1@
105a: 558f                   subql #2,%sp
105c: 486e ff8b              pea %fp@(-117)
1060: 2f3c 0000 0003         movel #3,%sp@-
1066: a85d                   TRAP _BitTst
1068: 4a1f                   tstb %sp@+
106a: 6700 000a              beqw 0x1076
106e: 226e 0010              moveal %fp@(16),%a1
1072: 12bc 0009              moveb #9,%a1@
1076: 558f                   subql #2,%sp
1078: 486e ff8a              pea %fp@(-118)
107c: 42a7                   clrl %sp@-
107e: a85d                   TRAP _BitTst
1080: 101f                   moveb %sp@+,%d0
1082: 558f                   subql #2,%sp
1084: 486e ff8a              pea %fp@(-118)
1088: 2f3c 0000 0005         movel #5,%sp@-
108e: 2600                   movel %d0,%d3
1090: a85d                   TRAP _BitTst
1092: 861f                   orb %sp@+,%d3
1094: 226e 000c              moveal %fp@(12),%a1
1098: 1283                   moveb %d3,%a1@
109a: 6000 01a8              braw 0x1244
109e: 0c00 0000              cmpib #0,%d0
10a2: 6600 01a0              bnew 0x1244
10a6: 206e 0010              moveal %fp@(16),%a0
10aa: 4210                   clrb %a0@
10ac: 302d a1ea              movew %a5@(-24086),%d0
10b0: 906d ac04              subw %a5@(-21500),%d0
10b4: e348                   lslw #1,%d0
10b6: 322e 0014              movew %fp@(20),%d1
10ba: c3fc 0026              mulsw #38,%d1
10be: 41ed a4f0              lea %a5@(-23312),%a0
10c2: 3430 1000              movew %a0@(0,%d1:w),%d2
10c6: 946d ac04              subw %a5@(-21500),%d2
10ca: e34a                   lslw #1,%d2
10cc: 41ed acca              lea %a5@(-21302),%a0
10d0: 3230 0000              movew %a0@(0,%d0:w),%d1
10d4: 41ed acca              lea %a5@(-21302),%a0
10d8: 9270 2000              subw %a0@(0,%d2:w),%d1
10dc: 3d41 ff7e              movew %d1,%fp@(-130)
10e0: 302d a1e8              movew %a5@(-24088),%d0
10e4: 906d ac02              subw %a5@(-21502),%d0
10e8: e348                   lslw #1,%d0
10ea: 322e 0014              movew %fp@(20),%d1
10ee: c3fc 0026              mulsw #38,%d1
10f2: 41ed a4ee              lea %a5@(-23314),%a0
10f6: 3430 1000              movew %a0@(0,%d1:w),%d2
10fa: 946d ac02              subw %a5@(-21502),%d2
10fe: e34a                   lslw #1,%d2
1100: 41ed acca              lea %a5@(-21302),%a0
1104: 3230 0000              movew %a0@(0,%d0:w),%d1
1108: 41ed acca              lea %a5@(-21302),%a0
110c: 9270 2000              subw %a0@(0,%d2:w),%d1
1110: 3d41 ff7c              movew %d1,%fp@(-132)
1114: 302e ff7e              movew %fp@(-130),%d0
1118: e348                   lslw #1,%d0
111a: 41ed acca              lea %a5@(-21302),%a0
111e: 3230 0000              movew %a0@(0,%d0:w),%d1
1122: 0c41 0002              cmpiw #2,%d1
1126: 6d00 003e              bltw 0x1166
112a: 0c41 002f              cmpiw #47,%d1
112e: 6e00 0036              bgtw 0x1166
1132: 302e ff7e              movew %fp@(-130),%d0
1136: c1fc 0003              mulsw #3,%d0
113a: 4a40                   tstw %d0
113c: 6a02                   bpls 0x1140
113e: 4440                   negw %d0
1140: 322e ff7c              movew %fp@(-132),%d1
1144: 4a41                   tstw %d1
1146: 6a02                   bpls 0x114a
1148: 4441                   negw %d1
114a: b041                   cmpw %d1,%d0
114c: 6f00 0014              blew 0x1162
1150: 206e 0010              moveal %fp@(16),%a0
1154: 1010                   moveb %a0@,%d0
1156: 4880                   extw %d0
1158: 0040 0008              oriw #8,%d0
115c: 226e 0010              moveal %fp@(16),%a1
1160: 1280                   moveb %d0,%a1@
1162: 6000 0042              braw 0x11a6
1166: 0c41 0030              cmpiw #48,%d1
116a: 6d00 003a              bltw 0x11a6
116e: 0c41 005e              cmpiw #94,%d1
1172: 6e00 0032              bgtw 0x11a6
1176: 302e ff7e              movew %fp@(-130),%d0
117a: c1fc 0003              mulsw #3,%d0
117e: 4a40                   tstw %d0
1180: 6a02                   bpls 0x1184
1182: 4440                   negw %d0
1184: 322e ff7c              movew %fp@(-132),%d1
1188: 4a41                   tstw %d1
118a: 6a02                   bpls 0x118e
118c: 4441                   negw %d1
118e: b041                   cmpw %d1,%d0
1190: 6f00 0014              blew 0x11a6
1194: 206e 0010              moveal %fp@(16),%a0
1198: 1010                   moveb %a0@,%d0
119a: 4880                   extw %d0
119c: 0040 0002              oriw #2,%d0
11a0: 226e 0010              moveal %fp@(16),%a1
11a4: 1280                   moveb %d0,%a1@
11a6: 302e ff7c              movew %fp@(-132),%d0
11aa: e348                   lslw #1,%d0
11ac: 41ed acca              lea %a5@(-21302),%a0
11b0: 3230 0000              movew %a0@(0,%d0:w),%d1
11b4: 0c41 0002              cmpiw #2,%d1
11b8: 6d00 0038              bltw 0x11f2
11bc: 0c41 002f              cmpiw #47,%d1
11c0: 6e00 0030              bgtw 0x11f2
11c4: 302e ff7e              movew %fp@(-130),%d0
11c8: 4a40                   tstw %d0
11ca: 6a02                   bpls 0x11ce
11cc: 4440                   negw %d0
11ce: 322e ff7c              movew %fp@(-132),%d1
11d2: c3fc 0003              mulsw #3,%d1
11d6: b041                   cmpw %d1,%d0
11d8: 6c00 0014              bgew 0x11ee
11dc: 206e 0010              moveal %fp@(16),%a0
11e0: 1010                   moveb %a0@,%d0
11e2: 4880                   extw %d0
11e4: 0040 0004              oriw #4,%d0
11e8: 226e 0010              moveal %fp@(16),%a1
11ec: 1280                   moveb %d0,%a1@
11ee: 6000 0042              braw 0x1232
11f2: 0c41 0030              cmpiw #48,%d1
11f6: 6d00 003a              bltw 0x1232
11fa: 0c41 005e              cmpiw #94,%d1
11fe: 6e00 0032              bgtw 0x1232
1202: 302e ff7e              movew %fp@(-130),%d0
1206: 4a40                   tstw %d0
1208: 6a02                   bpls 0x120c
120a: 4440                   negw %d0
120c: 322e ff7c              movew %fp@(-132),%d1
1210: c3fc 0003              mulsw #3,%d1
1214: 4a41                   tstw %d1
1216: 6a02                   bpls 0x121a
1218: 4441                   negw %d1
121a: b041                   cmpw %d1,%d0
121c: 6c00 0014              bgew 0x1232
1220: 206e 0010              moveal %fp@(16),%a0
1224: 1010                   moveb %a0@,%d0
1226: 4880                   extw %d0
1228: 0040 0001              oriw #1,%d0
122c: 226e 0010              moveal %fp@(16),%a1
1230: 1280                   moveb %d0,%a1@
1232: 558f                   subql #2,%sp
1234: a974                   TRAP _Button
1236: 4a1f                   tstb %sp@+
1238: 6700 000a              beqw 0x1244
123c: 226e 000c              moveal %fp@(12),%a1
1240: 12bc 0001              moveb #1,%a1@
1244: 4cdf 0008              moveml %sp@+,%d3
1248: 4e5e                   unlk %fp
124a: 205f                   moveal %sp@+,%a0
124c: 4fef 0010              lea %sp@(16),%sp
1250: 4ed0                   jmp %a0@

; ===== entry JT[180] A5+1474 =====
1252: 4e56 fffe              linkw %fp,#-2
1256: 48e7 0020              moveml %a2,%sp@-
125a: 2f07                   movel %d7,%sp@-
125c: 7001                   moveq #1,%d0
125e: 7e06                   moveq #6,%d7
1260: 9e40                   subw %d0,%d7
1262: 6d00 00de              bltw 0x1342
1266: 3d40 fffe              movew %d0,%fp@(-2)
126a: 206e 0008              moveal %fp@(8),%a0
126e: 3028 0008              movew %a0@(8),%d0
1272: c1fc 0026              mulsw #38,%d0
1276: 45ed a4d4              lea %a5@(-23340),%a2
127a: 45f2 0000              lea %a2@(0,%d0:w),%a2
127e: 302e fffe              movew %fp@(-2),%d0
1282: 41ea 0003              lea %a2@(3),%a0
1286: 4a30 0000              tstb %a0@(0,%d0:w)
128a: 6700 00ae              beqw 0x133a
128e: 302e fffe              movew %fp@(-2),%d0
1292: 0c40 000b              cmpiw #11,%d0
1296: 6600 0010              bnew 0x12a8
129a: 302a 000a              movew %a2@(10),%d0
129e: 5340                   subqw #1,%d0
12a0: 3540 000a              movew %d0,%a2@(10)
12a4: 6000 006c              braw 0x1312
12a8: 0c40 000c              cmpiw #12,%d0
12ac: 6600 0010              bnew 0x12be
12b0: 302a 000c              movew %a2@(12),%d0
12b4: 5340                   subqw #1,%d0
12b6: 3540 000c              movew %d0,%a2@(12)
12ba: 6000 0056              braw 0x1312
12be: 0c40 000d              cmpiw #13,%d0
12c2: 6600 0010              bnew 0x12d4
12c6: 302a 000e              movew %a2@(14),%d0
12ca: 5340                   subqw #1,%d0
12cc: 3540 000e              movew %d0,%a2@(14)
12d0: 6000 0040              braw 0x1312
12d4: 0c40 000e              cmpiw #14,%d0
12d8: 6600 0010              bnew 0x12ea
12dc: 302a 000e              movew %a2@(14),%d0
12e0: 5340                   subqw #1,%d0
12e2: 3540 0010              movew %d0,%a2@(16)
12e6: 6000 002a              braw 0x1312
12ea: 0c40 000f              cmpiw #15,%d0
12ee: 6600 0010              bnew 0x1300
12f2: 302a 0012              movew %a2@(18),%d0
12f6: 5340                   subqw #1,%d0
12f8: 3540 0012              movew %d0,%a2@(18)
12fc: 6000 0014              braw 0x1312
1300: 0c40 0010              cmpiw #16,%d0
1304: 6600 000c              bnew 0x1312
1308: 302a 0014              movew %a2@(20),%d0
130c: 5b40                   subqw #5,%d0
130e: 3540 0014              movew %d0,%a2@(20)
1312: 302e fffe              movew %fp@(-2),%d0
1316: 41ea 0003              lea %a2@(3),%a0
131a: 4230 0000              clrb %a0@(0,%d0:w)
131e: 302e fffe              movew %fp@(-2),%d0
1322: 0640 000a              addiw #10,%d0
1326: 1f00                   moveb %d0,%sp@-
1328: 4267                   clrw %sp@-
132a: 206e 0008              moveal %fp@(8),%a0
132e: 3f28 0008              movew %a0@(8),%sp@-
1332: 4ead 02aa              jsr %a5@(682)   ; JT[81] -> CODE6:2298
1336: 6000 0010              braw 0x1348
133a: 526e fffe              addqw #1,%fp@(-2)
133e: 51cf ff2a              dbf %d7,0x126a
1342: 2e1f                   movel %sp@+,%d7
1344: 6000 0008              braw 0x134e
1348: 2e1f                   movel %sp@+,%d7
134a: 6000 fff8              braw 0x1344
134e: 4cdf 0400              moveml %sp@+,%a2
1352: 4e5e                   unlk %fp
1354: 2e9f                   movel %sp@+,%sp@
1356: 4e75                   rts

; ===== entry JT[179] A5+1466 =====
1358: 4e56 fffc              linkw %fp,#-4
135c: 48e7 0020              moveml %a2,%sp@-
1360: 302e 000c              movew %fp@(12),%d0
1364: c1fc 0060              mulsw #96,%d0
1368: 322e 000a              movew %fp@(10),%d1
136c: d041                   addw %d1,%d0
136e: 7200                   moveq #0,%d1
1370: 41ed d63e              lea %a5@(-10690),%a0
1374: 1230 0000              moveb %a0@(0,%d0:w),%d1
1378: 3d41 fffc              movew %d1,%fp@(-4)
137c: 302e 0008              movew %fp@(8),%d0
1380: c1fc 0026              mulsw #38,%d0
1384: 45ed a4d4              lea %a5@(-23340),%a2
1388: 45f2 0000              lea %a2@(0,%d0:w),%a2
138c: 302e fffc              movew %fp@(-4),%d0
1390: 0c40 0004              cmpiw #4,%d0
1394: 6700 0012              beqw 0x13a8
1398: 0c40 0005              cmpiw #5,%d0
139c: 6700 000a              beqw 0x13a8
13a0: 0c40 0008              cmpiw #8,%d0
13a4: 6600 0094              bnew 0x143a
13a8: 302e 000c              movew %fp@(12),%d0
13ac: e348                   lslw #1,%d0
13ae: 41ed ae4c              lea %a5@(-20916),%a0
13b2: 3230 0000              movew %a0@(0,%d0:w),%d1
13b6: e349                   lslw #1,%d1
13b8: 41ed af0c              lea %a5@(-20724),%a0
13bc: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
13c0: 302e 000a              movew %fp@(10),%d0
13c4: e348                   lslw #1,%d0
13c6: 41ed ae4c              lea %a5@(-20916),%a0
13ca: 3230 0000              movew %a0@(0,%d0:w),%d1
13ce: e349                   lslw #1,%d1
13d0: 41ed af0c              lea %a5@(-20724),%a0
13d4: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
13d8: 4ead 024a              jsr %a5@(586)   ; JT[69] -> CODE6:0374
13dc: 302e 000c              movew %fp@(12),%d0
13e0: e348                   lslw #1,%d0
13e2: 41ed ae4c              lea %a5@(-20916),%a0
13e6: 3230 0000              movew %a0@(0,%d0:w),%d1
13ea: e349                   lslw #1,%d1
13ec: 41ed af0c              lea %a5@(-20724),%a0
13f0: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
13f4: 302e 000a              movew %fp@(10),%d0
13f8: e348                   lslw #1,%d0
13fa: 41ed ae4c              lea %a5@(-20916),%a0
13fe: 3230 0000              movew %a0@(0,%d0:w),%d1
1402: e349                   lslw #1,%d1
1404: 41ed af0c              lea %a5@(-20724),%a0
1408: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
140c: 4267                   clrw %sp@-
140e: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
1412: 202a 001e              movel %a2@(30),%d0
1416: 0680 0000 0064         addil #100,%d0
141c: 2540 001e              movel %d0,%a2@(30)
1420: 202a 0022              movel %a2@(34),%d0
1424: 0680 0000 0064         addil #100,%d0
142a: 2540 0022              movel %d0,%a2@(34)
142e: 3f3c 0009              movew #9,%sp@-
1432: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
1436: 6000 0562              braw 0x199a
143a: 0c40 0009              cmpiw #9,%d0
143e: 6600 009c              bnew 0x14dc
1442: 302e 000c              movew %fp@(12),%d0
1446: e348                   lslw #1,%d0
1448: 41ed ae4c              lea %a5@(-20916),%a0
144c: 3230 0000              movew %a0@(0,%d0:w),%d1
1450: e349                   lslw #1,%d1
1452: 41ed af0c              lea %a5@(-20724),%a0
1456: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
145a: 302e 000a              movew %fp@(10),%d0
145e: e348                   lslw #1,%d0
1460: 41ed ae4c              lea %a5@(-20916),%a0
1464: 3230 0000              movew %a0@(0,%d0:w),%d1
1468: e349                   lslw #1,%d1
146a: 41ed af0c              lea %a5@(-20724),%a0
146e: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
1472: 4ead 024a              jsr %a5@(586)   ; JT[69] -> CODE6:0374
1476: 302e 000c              movew %fp@(12),%d0
147a: e348                   lslw #1,%d0
147c: 41ed ae4c              lea %a5@(-20916),%a0
1480: 3230 0000              movew %a0@(0,%d0:w),%d1
1484: e349                   lslw #1,%d1
1486: 41ed af0c              lea %a5@(-20724),%a0
148a: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
148e: 302e 000a              movew %fp@(10),%d0
1492: e348                   lslw #1,%d0
1494: 41ed ae4c              lea %a5@(-20916),%a0
1498: 3230 0000              movew %a0@(0,%d0:w),%d1
149c: e349                   lslw #1,%d1
149e: 41ed af0c              lea %a5@(-20724),%a0
14a2: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
14a6: 4267                   clrw %sp@-
14a8: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
14ac: 3f2e 0008              movew %fp@(8),%sp@-
14b0: 3f3c 0064              movew #100,%sp@-
14b4: 4267                   clrw %sp@-
14b6: 4ead 043a              jsr %a5@(1082)   ; JT[131] -> CODE8:125e
14ba: 2f0e                   movel %fp,%sp@-
14bc: 4ead 05c2              jsr %a5@(1474)   ; JT[180] -> CODE11:1252
14c0: 302e 0008              movew %fp@(8),%d0
14c4: e348                   lslw #1,%d0
14c6: 41ed af0c              lea %a5@(-20724),%a0
14ca: 3230 0000              movew %a0@(0,%d0:w),%d1
14ce: 0641 000f              addiw #15,%d1
14d2: 3f01                   movew %d1,%sp@-
14d4: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
14d8: 6000 04c0              braw 0x199a
14dc: 0c40 0001              cmpiw #1,%d0
14e0: 6d00 00bc              bltw 0x159e
14e4: 0c40 0003              cmpiw #3,%d0
14e8: 6e00 00b4              bgtw 0x159e
14ec: 302e 000c              movew %fp@(12),%d0
14f0: e348                   lslw #1,%d0
14f2: 41ed ae4c              lea %a5@(-20916),%a0
14f6: 3230 0000              movew %a0@(0,%d0:w),%d1
14fa: e349                   lslw #1,%d1
14fc: 41ed af0c              lea %a5@(-20724),%a0
1500: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
1504: 302e 000a              movew %fp@(10),%d0
1508: e348                   lslw #1,%d0
150a: 41ed ae4c              lea %a5@(-20916),%a0
150e: 3230 0000              movew %a0@(0,%d0:w),%d1
1512: e349                   lslw #1,%d1
1514: 41ed af0c              lea %a5@(-20724),%a0
1518: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
151c: 4ead 024a              jsr %a5@(586)   ; JT[69] -> CODE6:0374
1520: 302e 000c              movew %fp@(12),%d0
1524: e348                   lslw #1,%d0
1526: 41ed ae4c              lea %a5@(-20916),%a0
152a: 3230 0000              movew %a0@(0,%d0:w),%d1
152e: e349                   lslw #1,%d1
1530: 41ed af0c              lea %a5@(-20724),%a0
1534: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
1538: 302e 000a              movew %fp@(10),%d0
153c: e348                   lslw #1,%d0
153e: 41ed ae4c              lea %a5@(-20916),%a0
1542: 3230 0000              movew %a0@(0,%d0:w),%d1
1546: e349                   lslw #1,%d1
1548: 41ed af0c              lea %a5@(-20724),%a0
154c: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
1550: 4267                   clrw %sp@-
1552: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
1556: 4a2d a30d              tstb %a5@(-23795)
155a: 6600 0014              bnew 0x1570
155e: 202a 0022              movel %a2@(34),%d0
1562: 0680 0000 0064         addil #100,%d0
1568: 2540 0022              movel %d0,%a2@(34)
156c: 6000 0024              braw 0x1592
1570: 0c6e 0001 0008         cmpiw #1,%fp@(8)
1576: 6600 0010              bnew 0x1588
157a: 302d a308              movew %a5@(-23800),%d0
157e: 5240                   addqw #1,%d0
1580: 3b40 a308              movew %d0,%a5@(-23800)
1584: 6000 000c              braw 0x1592
1588: 302d a306              movew %a5@(-23802),%d0
158c: 5240                   addqw #1,%d0
158e: 3b40 a306              movew %d0,%a5@(-23802)
1592: 3f3c 0008              movew #8,%sp@-
1596: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
159a: 6000 03fe              braw 0x199a
159e: 0c40 0006              cmpiw #6,%d0
15a2: 6600 0092              bnew 0x1636
15a6: 302e 000c              movew %fp@(12),%d0
15aa: e348                   lslw #1,%d0
15ac: 41ed ae4c              lea %a5@(-20916),%a0
15b0: 3230 0000              movew %a0@(0,%d0:w),%d1
15b4: e349                   lslw #1,%d1
15b6: 41ed af0c              lea %a5@(-20724),%a0
15ba: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
15be: 302e 000a              movew %fp@(10),%d0
15c2: e348                   lslw #1,%d0
15c4: 41ed ae4c              lea %a5@(-20916),%a0
15c8: 3230 0000              movew %a0@(0,%d0:w),%d1
15cc: e349                   lslw #1,%d1
15ce: 41ed af0c              lea %a5@(-20724),%a0
15d2: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
15d6: 4ead 024a              jsr %a5@(586)   ; JT[69] -> CODE6:0374
15da: 302e 000c              movew %fp@(12),%d0
15de: e348                   lslw #1,%d0
15e0: 41ed ae4c              lea %a5@(-20916),%a0
15e4: 3230 0000              movew %a0@(0,%d0:w),%d1
15e8: e349                   lslw #1,%d1
15ea: 41ed af0c              lea %a5@(-20724),%a0
15ee: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
15f2: 302e 000a              movew %fp@(10),%d0
15f6: e348                   lslw #1,%d0
15f8: 41ed ae4c              lea %a5@(-20916),%a0
15fc: 3230 0000              movew %a0@(0,%d0:w),%d1
1600: e349                   lslw #1,%d1
1602: 41ed af0c              lea %a5@(-20724),%a0
1606: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
160a: 4267                   clrw %sp@-
160c: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
1610: 0c6e 0001 0008         cmpiw #1,%fp@(8)
1616: 6600 000c              bnew 0x1624
161a: 3b7c 0100 a2f6         movew #256,%a5@(-23818)
1620: 6000 0008              braw 0x162a
1624: 3b7c 0100 a2f4         movew #256,%a5@(-23820)
162a: 3f3c 0007              movew #7,%sp@-
162e: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
1632: 6000 0366              braw 0x199a
1636: 0c40 0007              cmpiw #7,%d0
163a: 6600 00b0              bnew 0x16ec
163e: 302a 0016              movew %a2@(22),%d0
1642: d06a 0018              addw %a2@(24),%d0
1646: b06a 0014              cmpw %a2@(20),%d0
164a: 6c00 009c              bgew 0x16e8
164e: 302a 0016              movew %a2@(22),%d0
1652: 5240                   addqw #1,%d0
1654: 3540 0016              movew %d0,%a2@(22)
1658: 1f3c 0007              moveb #7,%sp@-
165c: 3f2a 0016              movew %a2@(22),%sp@-
1660: 3f2e 0008              movew %fp@(8),%sp@-
1664: 4ead 02a2              jsr %a5@(674)   ; JT[80] -> CODE6:1c22
1668: 302e 000c              movew %fp@(12),%d0
166c: e348                   lslw #1,%d0
166e: 41ed ae4c              lea %a5@(-20916),%a0
1672: 3230 0000              movew %a0@(0,%d0:w),%d1
1676: e349                   lslw #1,%d1
1678: 41ed af0c              lea %a5@(-20724),%a0
167c: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
1680: 302e 000a              movew %fp@(10),%d0
1684: e348                   lslw #1,%d0
1686: 41ed ae4c              lea %a5@(-20916),%a0
168a: 3230 0000              movew %a0@(0,%d0:w),%d1
168e: e349                   lslw #1,%d1
1690: 41ed af0c              lea %a5@(-20724),%a0
1694: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
1698: 4ead 024a              jsr %a5@(586)   ; JT[69] -> CODE6:0374
169c: 302e 000c              movew %fp@(12),%d0
16a0: e348                   lslw #1,%d0
16a2: 41ed ae4c              lea %a5@(-20916),%a0
16a6: 3230 0000              movew %a0@(0,%d0:w),%d1
16aa: e349                   lslw #1,%d1
16ac: 41ed af0c              lea %a5@(-20724),%a0
16b0: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
16b4: 302e 000a              movew %fp@(10),%d0
16b8: e348                   lslw #1,%d0
16ba: 41ed ae4c              lea %a5@(-20916),%a0
16be: 3230 0000              movew %a0@(0,%d0:w),%d1
16c2: e349                   lslw #1,%d1
16c4: 41ed af0c              lea %a5@(-20724),%a0
16c8: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
16cc: 4267                   clrw %sp@-
16ce: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
16d2: 202a 0022              movel %a2@(34),%d0
16d6: 0680 0000 0064         addil #100,%d0
16dc: 2540 0022              movel %d0,%a2@(34)
16e0: 3f3c 0007              movew #7,%sp@-
16e4: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
16e8: 6000 02b0              braw 0x199a
16ec: 0c40 000a              cmpiw #10,%d0
16f0: 6600 00b0              bnew 0x17a2
16f4: 302a 0016              movew %a2@(22),%d0
16f8: d06a 0018              addw %a2@(24),%d0
16fc: b06a 0014              cmpw %a2@(20),%d0
1700: 6c00 009c              bgew 0x179e
1704: 302a 0018              movew %a2@(24),%d0
1708: 5240                   addqw #1,%d0
170a: 3540 0018              movew %d0,%a2@(24)
170e: 1f3c 000a              moveb #10,%sp@-
1712: 3f2a 0018              movew %a2@(24),%sp@-
1716: 3f2e 0008              movew %fp@(8),%sp@-
171a: 4ead 02a2              jsr %a5@(674)   ; JT[80] -> CODE6:1c22
171e: 302e 000c              movew %fp@(12),%d0
1722: e348                   lslw #1,%d0
1724: 41ed ae4c              lea %a5@(-20916),%a0
1728: 3230 0000              movew %a0@(0,%d0:w),%d1
172c: e349                   lslw #1,%d1
172e: 41ed af0c              lea %a5@(-20724),%a0
1732: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
1736: 302e 000a              movew %fp@(10),%d0
173a: e348                   lslw #1,%d0
173c: 41ed ae4c              lea %a5@(-20916),%a0
1740: 3230 0000              movew %a0@(0,%d0:w),%d1
1744: e349                   lslw #1,%d1
1746: 41ed af0c              lea %a5@(-20724),%a0
174a: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
174e: 4ead 024a              jsr %a5@(586)   ; JT[69] -> CODE6:0374
1752: 302e 000c              movew %fp@(12),%d0
1756: e348                   lslw #1,%d0
1758: 41ed ae4c              lea %a5@(-20916),%a0
175c: 3230 0000              movew %a0@(0,%d0:w),%d1
1760: e349                   lslw #1,%d1
1762: 41ed af0c              lea %a5@(-20724),%a0
1766: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
176a: 302e 000a              movew %fp@(10),%d0
176e: e348                   lslw #1,%d0
1770: 41ed ae4c              lea %a5@(-20916),%a0
1774: 3230 0000              movew %a0@(0,%d0:w),%d1
1778: e349                   lslw #1,%d1
177a: 41ed af0c              lea %a5@(-20724),%a0
177e: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
1782: 4267                   clrw %sp@-
1784: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
1788: 202a 0022              movel %a2@(34),%d0
178c: 0680 0000 0064         addil #100,%d0
1792: 2540 0022              movel %d0,%a2@(34)
1796: 3f3c 0008              movew #8,%sp@-
179a: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
179e: 6000 01fa              braw 0x199a
17a2: 0c40 000b              cmpiw #11,%d0
17a6: 6d00 01f2              bltw 0x199a
17aa: 0c40 0010              cmpiw #16,%d0
17ae: 6e00 01ea              bgtw 0x199a
17b2: 302e fffc              movew %fp@(-4),%d0
17b6: 0440 000a              subiw #10,%d0
17ba: 41ea 0003              lea %a2@(3),%a0
17be: 4a30 0000              tstb %a0@(0,%d0:w)
17c2: 6600 012c              bnew 0x18f0
17c6: 302e fffc              movew %fp@(-4),%d0
17ca: 0440 000a              subiw #10,%d0
17ce: 43ea 0003              lea %a2@(3),%a1
17d2: 13bc 0001 0000         moveb #1,%a1@(0,%d0:w)
17d8: 302e fffc              movew %fp@(-4),%d0
17dc: 1f00                   moveb %d0,%sp@-
17de: 4267                   clrw %sp@-
17e0: 3f2e 0008              movew %fp@(8),%sp@-
17e4: 4ead 02a2              jsr %a5@(674)   ; JT[80] -> CODE6:1c22
17e8: 302e 000c              movew %fp@(12),%d0
17ec: e348                   lslw #1,%d0
17ee: 41ed ae4c              lea %a5@(-20916),%a0
17f2: 3230 0000              movew %a0@(0,%d0:w),%d1
17f6: e349                   lslw #1,%d1
17f8: 41ed af0c              lea %a5@(-20724),%a0
17fc: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
1800: 302e 000a              movew %fp@(10),%d0
1804: e348                   lslw #1,%d0
1806: 41ed ae4c              lea %a5@(-20916),%a0
180a: 3230 0000              movew %a0@(0,%d0:w),%d1
180e: e349                   lslw #1,%d1
1810: 41ed af0c              lea %a5@(-20724),%a0
1814: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
1818: 4ead 024a              jsr %a5@(586)   ; JT[69] -> CODE6:0374
181c: 302e 000c              movew %fp@(12),%d0
1820: e348                   lslw #1,%d0
1822: 41ed ae4c              lea %a5@(-20916),%a0
1826: 3230 0000              movew %a0@(0,%d0:w),%d1
182a: e349                   lslw #1,%d1
182c: 41ed af0c              lea %a5@(-20724),%a0
1830: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
1834: 302e 000a              movew %fp@(10),%d0
1838: e348                   lslw #1,%d0
183a: 41ed ae4c              lea %a5@(-20916),%a0
183e: 3230 0000              movew %a0@(0,%d0:w),%d1
1842: e349                   lslw #1,%d1
1844: 41ed af0c              lea %a5@(-20724),%a0
1848: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
184c: 4267                   clrw %sp@-
184e: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
1852: 202a 0022              movel %a2@(34),%d0
1856: 0680 0000 0064         addil #100,%d0
185c: 2540 0022              movel %d0,%a2@(34)
1860: 302e fffc              movew %fp@(-4),%d0
1864: 0c40 000b              cmpiw #11,%d0
1868: 6600 0010              bnew 0x187a
186c: 302a 000a              movew %a2@(10),%d0
1870: 5240                   addqw #1,%d0
1872: 3540 000a              movew %d0,%a2@(10)
1876: 6000 006c              braw 0x18e4
187a: 0c40 000c              cmpiw #12,%d0
187e: 6600 0010              bnew 0x1890
1882: 302a 000c              movew %a2@(12),%d0
1886: 5240                   addqw #1,%d0
1888: 3540 000c              movew %d0,%a2@(12)
188c: 6000 0056              braw 0x18e4
1890: 0c40 000d              cmpiw #13,%d0
1894: 6600 0010              bnew 0x18a6
1898: 302a 000e              movew %a2@(14),%d0
189c: 5240                   addqw #1,%d0
189e: 3540 000e              movew %d0,%a2@(14)
18a2: 6000 0040              braw 0x18e4
18a6: 0c40 000e              cmpiw #14,%d0
18aa: 6600 0010              bnew 0x18bc
18ae: 302a 000e              movew %a2@(14),%d0
18b2: 5240                   addqw #1,%d0
18b4: 3540 0010              movew %d0,%a2@(16)
18b8: 6000 002a              braw 0x18e4
18bc: 0c40 000f              cmpiw #15,%d0
18c0: 6600 0010              bnew 0x18d2
18c4: 302a 0012              movew %a2@(18),%d0
18c8: 5240                   addqw #1,%d0
18ca: 3540 0012              movew %d0,%a2@(18)
18ce: 6000 0014              braw 0x18e4
18d2: 0c40 0010              cmpiw #16,%d0
18d6: 6600 000c              bnew 0x18e4
18da: 302a 0014              movew %a2@(20),%d0
18de: 5a40                   addqw #5,%d0
18e0: 3540 0014              movew %d0,%a2@(20)
18e4: 3f3c 0008              movew #8,%sp@-
18e8: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
18ec: 6000 00ac              braw 0x199a
18f0: 302a 0016              movew %a2@(22),%d0
18f4: d06a 0018              addw %a2@(24),%d0
18f8: b06a 0014              cmpw %a2@(20),%d0
18fc: 6c00 009c              bgew 0x199a
1900: 302a 0018              movew %a2@(24),%d0
1904: 5240                   addqw #1,%d0
1906: 3540 0018              movew %d0,%a2@(24)
190a: 1f3c 000a              moveb #10,%sp@-
190e: 3f2a 0018              movew %a2@(24),%sp@-
1912: 3f2e 0008              movew %fp@(8),%sp@-
1916: 4ead 02a2              jsr %a5@(674)   ; JT[80] -> CODE6:1c22
191a: 302e 000c              movew %fp@(12),%d0
191e: e348                   lslw #1,%d0
1920: 41ed ae4c              lea %a5@(-20916),%a0
1924: 3230 0000              movew %a0@(0,%d0:w),%d1
1928: e349                   lslw #1,%d1
192a: 41ed af0c              lea %a5@(-20724),%a0
192e: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
1932: 302e 000a              movew %fp@(10),%d0
1936: e348                   lslw #1,%d0
1938: 41ed ae4c              lea %a5@(-20916),%a0
193c: 3230 0000              movew %a0@(0,%d0:w),%d1
1940: e349                   lslw #1,%d1
1942: 41ed af0c              lea %a5@(-20724),%a0
1946: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
194a: 4ead 024a              jsr %a5@(586)   ; JT[69] -> CODE6:0374
194e: 302e 000c              movew %fp@(12),%d0
1952: e348                   lslw #1,%d0
1954: 41ed ae4c              lea %a5@(-20916),%a0
1958: 3230 0000              movew %a0@(0,%d0:w),%d1
195c: e349                   lslw #1,%d1
195e: 41ed af0c              lea %a5@(-20724),%a0
1962: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
1966: 302e 000a              movew %fp@(10),%d0
196a: e348                   lslw #1,%d0
196c: 41ed ae4c              lea %a5@(-20916),%a0
1970: 3230 0000              movew %a0@(0,%d0:w),%d1
1974: e349                   lslw #1,%d1
1976: 41ed af0c              lea %a5@(-20724),%a0
197a: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
197e: 4267                   clrw %sp@-
1980: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
1984: 202a 0022              movel %a2@(34),%d0
1988: 0680 0000 0064         addil #100,%d0
198e: 2540 0022              movel %d0,%a2@(34)
1992: 3f3c 0008              movew #8,%sp@-
1996: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
199a: 4cdf 0400              moveml %sp@+,%a2
199e: 4e5e                   unlk %fp
19a0: 205f                   moveal %sp@+,%a0
19a2: 5c8f                   addql #6,%sp
19a4: 4ed0                   jmp %a0@

; ===== entry JT[181] A5+1482 =====
19a6: 4e56 0000              linkw %fp,#0
19aa: 48e7 1000              moveml %d3,%sp@-
19ae: 302e 0008              movew %fp@(8),%d0
19b2: c1fc 000e              mulsw #14,%d0
19b6: 41ed b0ea              lea %a5@(-20246),%a0
19ba: 0c30 0006 0000         cmpib #6,%a0@(0,%d0:w)
19c0: 6600 002c              bnew 0x19ee
19c4: 302e 000a              movew %fp@(10),%d0
19c8: c1fc 0026              mulsw #38,%d0
19cc: 322e 000a              movew %fp@(10),%d1
19d0: c3fc 0026              mulsw #38,%d1
19d4: 41ed a4f6              lea %a5@(-23306),%a0
19d8: 2430 1000              movel %a0@(0,%d1:w),%d2
19dc: 0682 0000 03e8         addil #1000,%d2
19e2: 43ed a4f6              lea %a5@(-23306),%a1
19e6: 2382 0000              movel %d2,%a1@(0,%d0:w)
19ea: 6000 0038              braw 0x1a24
19ee: 302e 000a              movew %fp@(10),%d0
19f2: c1fc 0026              mulsw #38,%d0
19f6: 322e 000a              movew %fp@(10),%d1
19fa: c3fc 0026              mulsw #38,%d1
19fe: 342e 0008              movew %fp@(8),%d2
1a02: c5fc 000e              mulsw #14,%d2
1a06: 41ed b0ec              lea %a5@(-20244),%a0
1a0a: 3630 2000              movew %a0@(0,%d2:w),%d3
1a0e: c7fc 0019              mulsw #25,%d3
1a12: 48c3                   extl %d3
1a14: 41ed a4f6              lea %a5@(-23306),%a0
1a18: d6b0 1000              addl %a0@(0,%d1:w),%d3
1a1c: 43ed a4f6              lea %a5@(-23306),%a1
1a20: 2383 0000              movel %d3,%a1@(0,%d0:w)
1a24: 3f2e 0008              movew %fp@(8),%sp@-
1a28: 4ead 046a              jsr %a5@(1130)   ; JT[137] -> CODE8:185c
1a2c: 4cdf 0008              moveml %sp@+,%d3
1a30: 4e5e                   unlk %fp
1a32: 2e9f                   movel %sp@+,%sp@
1a34: 4e75                   rts

; ===== entry JT[182] A5+1490 =====
1a36: 4e56 ff68              linkw %fp,#-152
1a3a: 48e7 1800              moveml %d3-%d4,%sp@-
1a3e: 3d7c 01f4 fff2         movew #500,%fp@(-14)
1a44: 302d ac04              movew %a5@(-21500),%d0
1a48: e348                   lslw #1,%d0
1a4a: 41ed ae4c              lea %a5@(-20916),%a0
1a4e: 3d70 0000 fffa         movew %a0@(0,%d0:w),%fp@(-6)
1a54: 302d ac02              movew %a5@(-21502),%d0
1a58: e348                   lslw #1,%d0
1a5a: 41ed ae4c              lea %a5@(-20916),%a0
1a5e: 3d70 0000 fff8         movew %a0@(0,%d0:w),%fp@(-8)
1a64: 302e 0008              movew %fp@(8),%d0
1a68: c1fc 0026              mulsw #38,%d0
1a6c: 41ed a4f0              lea %a5@(-23312),%a0
1a70: 3230 0000              movew %a0@(0,%d0:w),%d1
1a74: 926d ac04              subw %a5@(-21500),%d1
1a78: 3d41 ffea              movew %d1,%fp@(-22)
1a7c: 302e 0008              movew %fp@(8),%d0
1a80: c1fc 0026              mulsw #38,%d0
1a84: 41ed a4ee              lea %a5@(-23314),%a0
1a88: 3230 0000              movew %a0@(0,%d0:w),%d1
1a8c: 926d ac02              subw %a5@(-21502),%d1
1a90: 3d41 ffe8              movew %d1,%fp@(-24)
1a94: 2f07                   movel %d7,%sp@-
1a96: 302e fffa              movew %fp@(-6),%d0
1a9a: 0640 000e              addiw #14,%d0
1a9e: 322e fffa              movew %fp@(-6),%d1
1aa2: 3e00                   movew %d0,%d7
1aa4: 9e41                   subw %d1,%d7
1aa6: 6d00 011a              bltw 0x1bc2
1aaa: 3d41 fffe              movew %d1,%fp@(-2)
1aae: 2f07                   movel %d7,%sp@-
1ab0: 302e fff8              movew %fp@(-8),%d0
1ab4: 0640 000e              addiw #14,%d0
1ab8: 322e fff8              movew %fp@(-8),%d1
1abc: 3e00                   movew %d0,%d7
1abe: 9e41                   subw %d1,%d7
1ac0: 6d00 00f6              bltw 0x1bb8
1ac4: 3d41 fffc              movew %d1,%fp@(-4)
1ac8: 302e fffe              movew %fp@(-2),%d0
1acc: 0240 001f              andiw #31,%d0
1ad0: eb48                   lslw #5,%d0
1ad2: 322e fffc              movew %fp@(-4),%d1
1ad6: 0241 001f              andiw #31,%d1
1ada: d041                   addw %d1,%d0
1adc: 41ed fa3e              lea %a5@(-1474),%a0
1ae0: 1230 0000              moveb %a0@(0,%d0:w),%d1
1ae4: 4881                   extw %d1
1ae6: 3f01                   movew %d1,%sp@-
1ae8: 486e ffc8              pea %fp@(-56)
1aec: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
1af0: 486e ffc8              pea %fp@(-56)
1af4: 3f3c 003c              movew #60,%sp@-
1af8: 3f3c 003e              movew #62,%sp@-
1afc: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
1b00: 486e ffc8              pea %fp@(-56)
1b04: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
1b08: 6700 00a6              beqw 0x1bb0
1b0c: 302e fffe              movew %fp@(-2),%d0
1b10: 0240 001f              andiw #31,%d0
1b14: e348                   lslw #1,%d0
1b16: 41ed af0c              lea %a5@(-20724),%a0
1b1a: 3230 0000              movew %a0@(0,%d0:w),%d1
1b1e: 926d ac04              subw %a5@(-21500),%d1
1b22: 302e ffea              movew %fp@(-22),%d0
1b26: 9041                   subw %d1,%d0
1b28: 4a40                   tstw %d0
1b2a: 6a02                   bpls 0x1b2e
1b2c: 4440                   negw %d0
1b2e: 322e fffc              movew %fp@(-4),%d1
1b32: 0241 001f              andiw #31,%d1
1b36: e349                   lslw #1,%d1
1b38: 41ed af0c              lea %a5@(-20724),%a0
1b3c: 3430 1000              movew %a0@(0,%d1:w),%d2
1b40: 946d ac02              subw %a5@(-21502),%d2
1b44: 322e ffe8              movew %fp@(-24),%d1
1b48: 9242                   subw %d2,%d1
1b4a: 4a41                   tstw %d1
1b4c: 6a02                   bpls 0x1b50
1b4e: 4441                   negw %d1
1b50: d041                   addw %d1,%d0
1b52: 3d40 fff0              movew %d0,%fp@(-16)
1b56: 0c6e 0006 fff0         cmpiw #6,%fp@(-16)
1b5c: 5ec0                   sgt %d0
1b5e: 4400                   negb %d0
1b60: 322e fff0              movew %fp@(-16),%d1
1b64: b26e fff2              cmpw %fp@(-14),%d1
1b68: 5dc1                   slt %d1
1b6a: 4401                   negb %d1
1b6c: c001                   andb %d1,%d0
1b6e: 322e fff0              movew %fp@(-16),%d1
1b72: b26e fff2              cmpw %fp@(-14),%d1
1b76: 57c1                   seq %d1
1b78: 4401                   negb %d1
1b7a: 558f                   subql #2,%sp
1b7c: 2600                   movel %d0,%d3
1b7e: 2801                   movel %d1,%d4
1b80: a861                   TRAP _Random
1b82: 301f                   movew %sp@+,%d0
1b84: e208                   lsrb #1,%d0
1b86: 55c0                   scs %d0
1b88: 4400                   negb %d0
1b8a: c800                   andb %d0,%d4
1b8c: 8604                   orb %d4,%d3
1b8e: 6700 0020              beqw 0x1bb0
1b92: 3d6e fff0 fff2         movew %fp@(-16),%fp@(-14)
1b98: 302e fffe              movew %fp@(-2),%d0
1b9c: 0240 001f              andiw #31,%d0
1ba0: 3d40 fff6              movew %d0,%fp@(-10)
1ba4: 302e fffc              movew %fp@(-4),%d0
1ba8: 0240 001f              andiw #31,%d0
1bac: 3d40 fff4              movew %d0,%fp@(-12)
1bb0: 526e fffc              addqw #1,%fp@(-4)
1bb4: 51cf ff12              dbf %d7,0x1ac8
1bb8: 2e1f                   movel %sp@+,%d7
1bba: 526e fffe              addqw #1,%fp@(-2)
1bbe: 51cf feee              dbf %d7,0x1aae
1bc2: 2e1f                   movel %sp@+,%d7
1bc4: 0c6e 01f4 fff2         cmpiw #500,%fp@(-14)
1bca: 6600 0006              bnew 0x1bd2
1bce: 6000 04ee              braw 0x20be
1bd2: 558f                   subql #2,%sp
1bd4: a861                   TRAP _Random
1bd6: 301f                   movew %sp@+,%d0
1bd8: 0240 000f              andiw #15,%d0
1bdc: 1d40 ffed              moveb %d0,%fp@(-19)
1be0: 102e ffed              moveb %fp@(-19),%d0
1be4: 4880                   extw %d0
1be6: 3f00                   movew %d0,%sp@-
1be8: 486e ffc8              pea %fp@(-56)
1bec: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
1bf0: 486e ffc8              pea %fp@(-56)
1bf4: 3f3c 0001              movew #1,%sp@-
1bf8: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
1bfc: 486e ffc8              pea %fp@(-56)
1c00: 3f3c 0002              movew #2,%sp@-
1c04: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
1c08: 486e ffc8              pea %fp@(-56)
1c0c: 3f3c 0003              movew #3,%sp@-
1c10: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
1c14: 486e ffc8              pea %fp@(-56)
1c18: 3f3c 0004              movew #4,%sp@-
1c1c: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
1c20: 486e ffc8              pea %fp@(-56)
1c24: 3f3c 0006              movew #6,%sp@-
1c28: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
1c2c: 486e ffc8              pea %fp@(-56)
1c30: 3f3c 0008              movew #8,%sp@-
1c34: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
1c38: 486e ffc8              pea %fp@(-56)
1c3c: 3f3c 0009              movew #9,%sp@-
1c40: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
1c44: 486e ffc8              pea %fp@(-56)
1c48: 3f3c 000c              movew #12,%sp@-
1c4c: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
1c50: 486e ffc8              pea %fp@(-56)
1c54: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
1c58: 6700 ff78              beqw 0x1bd2
1c5c: 1d6e ffed ffec         moveb %fp@(-19),%fp@(-20)
1c62: 102e ffec              moveb %fp@(-20),%d0
1c66: 4880                   extw %d0
1c68: 41ed bda0              lea %a5@(-16992),%a0
1c6c: 1d70 0000 ffec         moveb %a0@(0,%d0:w),%fp@(-20)
1c72: 102e ffec              moveb %fp@(-20),%d0
1c76: 4880                   extw %d0
1c78: e548                   lslw #2,%d0
1c7a: 322e fff6              movew %fp@(-10),%d1
1c7e: 41ed b006              lea %a5@(-20474),%a0
1c82: d270 0000              addw %a0@(0,%d0:w),%d1
1c86: 0241 001f              andiw #31,%d1
1c8a: 3d41 fffe              movew %d1,%fp@(-2)
1c8e: 102e ffec              moveb %fp@(-20),%d0
1c92: 4880                   extw %d0
1c94: e548                   lslw #2,%d0
1c96: 322e fff4              movew %fp@(-12),%d1
1c9a: 41ed b004              lea %a5@(-20476),%a0
1c9e: d270 0000              addw %a0@(0,%d0:w),%d1
1ca2: 0241 001f              andiw #31,%d1
1ca6: 3d41 fffc              movew %d1,%fp@(-4)
1caa: 302e fffe              movew %fp@(-2),%d0
1cae: eb48                   lslw #5,%d0
1cb0: 322e fffc              movew %fp@(-4),%d1
1cb4: d041                   addw %d1,%d0
1cb6: 41ed fa3e              lea %a5@(-1474),%a0
1cba: 1230 0000              moveb %a0@(0,%d0:w),%d1
1cbe: 4881                   extw %d1
1cc0: 3f01                   movew %d1,%sp@-
1cc2: 486e ffc8              pea %fp@(-56)
1cc6: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
1cca: 486e ffc8              pea %fp@(-56)
1cce: 4267                   clrw %sp@-
1cd0: 3f3c 0007              movew #7,%sp@-
1cd4: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
1cd8: 486e ffc8              pea %fp@(-56)
1cdc: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
1ce0: 56c0                   sne %d0
1ce2: 4400                   negb %d0
1ce4: 558f                   subql #2,%sp
1ce6: 322e fffe              movew %fp@(-2),%d1
1cea: e349                   lslw #1,%d1
1cec: 41ed af0c              lea %a5@(-20724),%a0
1cf0: 3430 1000              movew %a0@(0,%d1:w),%d2
1cf4: 5242                   addqw #1,%d2
1cf6: e34a                   lslw #1,%d2
1cf8: 41ed acca              lea %a5@(-21302),%a0
1cfc: 3f30 2000              movew %a0@(0,%d2:w),%sp@-
1d00: 322e fffc              movew %fp@(-4),%d1
1d04: e349                   lslw #1,%d1
1d06: 41ed af0c              lea %a5@(-20724),%a0
1d0a: 3430 1000              movew %a0@(0,%d1:w),%d2
1d0e: 5242                   addqw #1,%d2
1d10: e34a                   lslw #1,%d2
1d12: 41ed acca              lea %a5@(-21302),%a0
1d16: 3f30 2000              movew %a0@(0,%d2:w),%sp@-
1d1a: 2600                   movel %d0,%d3
1d1c: 4ead 044a              jsr %a5@(1098)   ; JT[133] -> CODE8:13e6
1d20: c61f                   andb %sp@+,%d3
1d22: 6700 038e              beqw 0x20b2
1d26: 302e fffe              movew %fp@(-2),%d0
1d2a: e348                   lslw #1,%d0
1d2c: 41ed af0c              lea %a5@(-20724),%a0
1d30: 3d70 0000 ffea         movew %a0@(0,%d0:w),%fp@(-22)
1d36: 302e fffc              movew %fp@(-4),%d0
1d3a: e348                   lslw #1,%d0
1d3c: 41ed af0c              lea %a5@(-20724),%a0
1d40: 3d70 0000 ffe8         movew %a0@(0,%d0:w),%fp@(-24)
1d46: 302e ffea              movew %fp@(-22),%d0
1d4a: c1fc 0060              mulsw #96,%d0
1d4e: 322e ffe8              movew %fp@(-24),%d1
1d52: d041                   addw %d1,%d0
1d54: 7200                   moveq #0,%d1
1d56: 41ed d63e              lea %a5@(-10690),%a0
1d5a: 1230 0000              moveb %a0@(0,%d0:w),%d1
1d5e: 3f01                   movew %d1,%sp@-
1d60: 486e ffc8              pea %fp@(-56)
1d64: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
1d68: 486e ffc8              pea %fp@(-56)
1d6c: 3f3c 00fe              movew #254,%sp@-
1d70: 3f3c 00ff              movew #255,%sp@-
1d74: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
1d78: 486e ffc8              pea %fp@(-56)
1d7c: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
1d80: 56c0                   sne %d0
1d82: 4400                   negb %d0
1d84: 322e ffea              movew %fp@(-22),%d1
1d88: 5441                   addqw #2,%d1
1d8a: c3fc 0060              mulsw #96,%d1
1d8e: 342e ffe8              movew %fp@(-24),%d2
1d92: d242                   addw %d2,%d1
1d94: 7400                   moveq #0,%d2
1d96: 41ed d63e              lea %a5@(-10690),%a0
1d9a: 1430 1000              moveb %a0@(0,%d1:w),%d2
1d9e: 3f02                   movew %d2,%sp@-
1da0: 486e ffa8              pea %fp@(-88)
1da4: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
1da8: 486e ffa8              pea %fp@(-88)
1dac: 3f3c 00fe              movew #254,%sp@-
1db0: 3f3c 00ff              movew #255,%sp@-
1db4: 2600                   movel %d0,%d3
1db6: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
1dba: 486e ffa8              pea %fp@(-88)
1dbe: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
1dc2: 56c0                   sne %d0
1dc4: 4400                   negb %d0
1dc6: 8600                   orb %d0,%d3
1dc8: 302e ffea              movew %fp@(-22),%d0
1dcc: c1fc 0060              mulsw #96,%d0
1dd0: 322e ffe8              movew %fp@(-24),%d1
1dd4: 5441                   addqw #2,%d1
1dd6: d041                   addw %d1,%d0
1dd8: 7200                   moveq #0,%d1
1dda: 41ed d63e              lea %a5@(-10690),%a0
1dde: 1230 0000              moveb %a0@(0,%d0:w),%d1
1de2: 3f01                   movew %d1,%sp@-
1de4: 486e ff88              pea %fp@(-120)
1de8: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
1dec: 486e ff88              pea %fp@(-120)
1df0: 3f3c 00fe              movew #254,%sp@-
1df4: 3f3c 00ff              movew #255,%sp@-
1df8: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
1dfc: 486e ff88              pea %fp@(-120)
1e00: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
1e04: 56c0                   sne %d0
1e06: 4400                   negb %d0
1e08: 8600                   orb %d0,%d3
1e0a: 302e ffea              movew %fp@(-22),%d0
1e0e: 5440                   addqw #2,%d0
1e10: c1fc 0060              mulsw #96,%d0
1e14: 322e ffe8              movew %fp@(-24),%d1
1e18: 5441                   addqw #2,%d1
1e1a: d041                   addw %d1,%d0
1e1c: 7200                   moveq #0,%d1
1e1e: 41ed d63e              lea %a5@(-10690),%a0
1e22: 1230 0000              moveb %a0@(0,%d0:w),%d1
1e26: 3f01                   movew %d1,%sp@-
1e28: 486e ff68              pea %fp@(-152)
1e2c: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
1e30: 486e ff68              pea %fp@(-152)
1e34: 3f3c 00fe              movew #254,%sp@-
1e38: 3f3c 00ff              movew #255,%sp@-
1e3c: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
1e40: 486e ff68              pea %fp@(-152)
1e44: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
1e48: 56c0                   sne %d0
1e4a: 4400                   negb %d0
1e4c: 8600                   orb %d0,%d3
1e4e: 6700 0006              beqw 0x1e56
1e52: 6000 026a              braw 0x20be
1e56: 302e ffea              movew %fp@(-22),%d0
1e5a: c1fc 0060              mulsw #96,%d0
1e5e: 322e ffe8              movew %fp@(-24),%d1
1e62: d041                   addw %d1,%d0
1e64: 7200                   moveq #0,%d1
1e66: 41ed d63e              lea %a5@(-10690),%a0
1e6a: 1230 0000              moveb %a0@(0,%d0:w),%d1
1e6e: 3f01                   movew %d1,%sp@-
1e70: 486e ffc8              pea %fp@(-56)
1e74: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
1e78: 486e ffc8              pea %fp@(-56)
1e7c: 3f3c 0020              movew #32,%sp@-
1e80: 3f3c 00e0              movew #224,%sp@-
1e84: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
1e88: 486e ffc8              pea %fp@(-56)
1e8c: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
1e90: 6700 0024              beqw 0x1eb6
1e94: 3f2e 0008              movew %fp@(8),%sp@-
1e98: 302e ffea              movew %fp@(-22),%d0
1e9c: c1fc 0060              mulsw #96,%d0
1ea0: 322e ffe8              movew %fp@(-24),%d1
1ea4: d041                   addw %d1,%d0
1ea6: 7200                   moveq #0,%d1
1ea8: 41ed d63e              lea %a5@(-10690),%a0
1eac: 1230 0000              moveb %a0@(0,%d0:w),%d1
1eb0: 3f01                   movew %d1,%sp@-
1eb2: 4ead 05ca              jsr %a5@(1482)   ; JT[181] -> CODE11:19a6
1eb6: 302e ffea              movew %fp@(-22),%d0
1eba: 5440                   addqw #2,%d0
1ebc: e348                   lslw #1,%d0
1ebe: 41ed acca              lea %a5@(-21302),%a0
1ec2: 3230 0000              movew %a0@(0,%d0:w),%d1
1ec6: c3fc 0060              mulsw #96,%d1
1eca: 302e ffe8              movew %fp@(-24),%d0
1ece: d240                   addw %d0,%d1
1ed0: 7000                   moveq #0,%d0
1ed2: 41ed d63e              lea %a5@(-10690),%a0
1ed6: 1030 1000              moveb %a0@(0,%d1:w),%d0
1eda: 3f00                   movew %d0,%sp@-
1edc: 486e ffc8              pea %fp@(-56)
1ee0: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
1ee4: 486e ffc8              pea %fp@(-56)
1ee8: 3f3c 0020              movew #32,%sp@-
1eec: 3f3c 00e0              movew #224,%sp@-
1ef0: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
1ef4: 486e ffc8              pea %fp@(-56)
1ef8: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
1efc: 6700 0030              beqw 0x1f2e
1f00: 3f2e 0008              movew %fp@(8),%sp@-
1f04: 302e ffea              movew %fp@(-22),%d0
1f08: 5440                   addqw #2,%d0
1f0a: e348                   lslw #1,%d0
1f0c: 41ed acca              lea %a5@(-21302),%a0
1f10: 3230 0000              movew %a0@(0,%d0:w),%d1
1f14: c3fc 0060              mulsw #96,%d1
1f18: 302e ffe8              movew %fp@(-24),%d0
1f1c: d240                   addw %d0,%d1
1f1e: 7000                   moveq #0,%d0
1f20: 41ed d63e              lea %a5@(-10690),%a0
1f24: 1030 1000              moveb %a0@(0,%d1:w),%d0
1f28: 3f00                   movew %d0,%sp@-
1f2a: 4ead 05ca              jsr %a5@(1482)   ; JT[181] -> CODE11:19a6
1f2e: 302e ffea              movew %fp@(-22),%d0
1f32: c1fc 0060              mulsw #96,%d0
1f36: 322e ffe8              movew %fp@(-24),%d1
1f3a: 5441                   addqw #2,%d1
1f3c: e349                   lslw #1,%d1
1f3e: 41ed acca              lea %a5@(-21302),%a0
1f42: 3430 1000              movew %a0@(0,%d1:w),%d2
1f46: d042                   addw %d2,%d0
1f48: 7200                   moveq #0,%d1
1f4a: 41ed d63e              lea %a5@(-10690),%a0
1f4e: 1230 0000              moveb %a0@(0,%d0:w),%d1
1f52: 3f01                   movew %d1,%sp@-
1f54: 486e ffc8              pea %fp@(-56)
1f58: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
1f5c: 486e ffc8              pea %fp@(-56)
1f60: 3f3c 0020              movew #32,%sp@-
1f64: 3f3c 00e0              movew #224,%sp@-
1f68: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
1f6c: 486e ffc8              pea %fp@(-56)
1f70: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
1f74: 6700 0030              beqw 0x1fa6
1f78: 3f2e 0008              movew %fp@(8),%sp@-
1f7c: 302e ffea              movew %fp@(-22),%d0
1f80: c1fc 0060              mulsw #96,%d0
1f84: 322e ffe8              movew %fp@(-24),%d1
1f88: 5441                   addqw #2,%d1
1f8a: e349                   lslw #1,%d1
1f8c: 41ed acca              lea %a5@(-21302),%a0
1f90: 3430 1000              movew %a0@(0,%d1:w),%d2
1f94: d042                   addw %d2,%d0
1f96: 7200                   moveq #0,%d1
1f98: 41ed d63e              lea %a5@(-10690),%a0
1f9c: 1230 0000              moveb %a0@(0,%d0:w),%d1
1fa0: 3f01                   movew %d1,%sp@-
1fa2: 4ead 05ca              jsr %a5@(1482)   ; JT[181] -> CODE11:19a6
1fa6: 302e ffea              movew %fp@(-22),%d0
1faa: 5440                   addqw #2,%d0
1fac: e348                   lslw #1,%d0
1fae: 41ed acca              lea %a5@(-21302),%a0
1fb2: 3230 0000              movew %a0@(0,%d0:w),%d1
1fb6: c3fc 0060              mulsw #96,%d1
1fba: 302e ffe8              movew %fp@(-24),%d0
1fbe: 5440                   addqw #2,%d0
1fc0: e348                   lslw #1,%d0
1fc2: 41ed acca              lea %a5@(-21302),%a0
1fc6: 3430 0000              movew %a0@(0,%d0:w),%d2
1fca: d242                   addw %d2,%d1
1fcc: 7000                   moveq #0,%d0
1fce: 41ed d63e              lea %a5@(-10690),%a0
1fd2: 1030 1000              moveb %a0@(0,%d1:w),%d0
1fd6: 3f00                   movew %d0,%sp@-
1fd8: 486e ffc8              pea %fp@(-56)
1fdc: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
1fe0: 486e ffc8              pea %fp@(-56)
1fe4: 3f3c 0020              movew #32,%sp@-
1fe8: 3f3c 00e0              movew #224,%sp@-
1fec: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
1ff0: 486e ffc8              pea %fp@(-56)
1ff4: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
1ff8: 6700 003c              beqw 0x2036
1ffc: 3f2e 0008              movew %fp@(8),%sp@-
2000: 302e ffea              movew %fp@(-22),%d0
2004: 5440                   addqw #2,%d0
2006: e348                   lslw #1,%d0
2008: 41ed acca              lea %a5@(-21302),%a0
200c: 3230 0000              movew %a0@(0,%d0:w),%d1
2010: c3fc 0060              mulsw #96,%d1
2014: 302e ffe8              movew %fp@(-24),%d0
2018: 5440                   addqw #2,%d0
201a: e348                   lslw #1,%d0
201c: 41ed acca              lea %a5@(-21302),%a0
2020: 3430 0000              movew %a0@(0,%d0:w),%d2
2024: d242                   addw %d2,%d1
2026: 7000                   moveq #0,%d0
2028: 41ed d63e              lea %a5@(-10690),%a0
202c: 1030 1000              moveb %a0@(0,%d1:w),%d0
2030: 3f00                   movew %d0,%sp@-
2032: 4ead 05ca              jsr %a5@(1482)   ; JT[181] -> CODE11:19a6
2036: 3f2e ffea              movew %fp@(-22),%sp@-
203a: 3f2e ffe8              movew %fp@(-24),%sp@-
203e: 302e 0008              movew %fp@(8),%d0
2042: 0640 00fd              addiw #253,%d0
2046: 3f00                   movew %d0,%sp@-
2048: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
204c: 302e 0008              movew %fp@(8),%d0
2050: c1fc 0026              mulsw #38,%d0
2054: 41ed a4f0              lea %a5@(-23312),%a0
2058: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
205c: 302e 0008              movew %fp@(8),%d0
2060: c1fc 0026              mulsw #38,%d0
2064: 41ed a4ee              lea %a5@(-23314),%a0
2068: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
206c: 4267                   clrw %sp@-
206e: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
2072: 302e 0008              movew %fp@(8),%d0
2076: c1fc 0026              mulsw #38,%d0
207a: 41ed a4ee              lea %a5@(-23314),%a0
207e: 4870 0000              pea %a0@(0,%d0:w)
2082: 3f2e ffea              movew %fp@(-22),%sp@-
2086: 3f2e ffe8              movew %fp@(-24),%sp@-
208a: a880                   TRAP _SetPt
208c: 3f3c 000d              movew #13,%sp@-
2090: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
2094: 0c6e 0001 0008         cmpiw #1,%fp@(8)
209a: 6600 000c              bnew 0x20a8
209e: 3b7c 0002 a2fa         movew #2,%a5@(-23814)
20a4: 6000 0008              braw 0x20ae
20a8: 3b7c 0002 a2f8         movew #2,%a5@(-23816)
20ae: 6000 000e              braw 0x20be
20b2: 102e ffec              moveb %fp@(-20),%d0
20b6: b02e ffed              cmpb %fp@(-19),%d0
20ba: 6600 fba6              bnew 0x1c62
20be: 4cdf 0018              moveml %sp@+,%d3-%d4
20c2: 4e5e                   unlk %fp
20c4: 205f                   moveal %sp@+,%a0
20c6: 5c8f                   addql #6,%sp
20c8: 4ed0                   jmp %a0@

; ===== entry JT[183] A5+1498 =====
20ca: 4e56 fffc              linkw %fp,#-4
20ce: 48e7 0020              moveml %a2,%sp@-
20d2: 302e 000c              movew %fp@(12),%d0
20d6: e348                   lslw #1,%d0
20d8: 41ed ae4c              lea %a5@(-20916),%a0
20dc: 3d70 0000 fffe         movew %a0@(0,%d0:w),%fp@(-2)
20e2: 302e 000a              movew %fp@(10),%d0
20e6: e348                   lslw #1,%d0
20e8: 41ed ae4c              lea %a5@(-20916),%a0
20ec: 3d70 0000 fffc         movew %a0@(0,%d0:w),%fp@(-4)
20f2: 302e fffe              movew %fp@(-2),%d0
20f6: eb48                   lslw #5,%d0
20f8: 322e fffc              movew %fp@(-4),%d1
20fc: d041                   addw %d1,%d0
20fe: 41ed fa3e              lea %a5@(-1474),%a0
2102: 1230 0000              moveb %a0@(0,%d0:w),%d1
2106: 0c01 0039              cmpib #57,%d1
210a: 6d00 00be              bltw 0x21ca
210e: 0c01 003b              cmpib #59,%d1
2112: 6e00 00b6              bgtw 0x21ca
2116: 302e 0008              movew %fp@(8),%d0
211a: c1fc 0026              mulsw #38,%d0
211e: 45ed a4d4              lea %a5@(-23340),%a2
2122: 45f2 0000              lea %a2@(0,%d0:w),%a2
2126: 302e fffe              movew %fp@(-2),%d0
212a: eb48                   lslw #5,%d0
212c: 322e fffc              movew %fp@(-4),%d1
2130: d041                   addw %d1,%d0
2132: 41ed fa3e              lea %a5@(-1474),%a0
2136: 0c30 003a 0000         cmpib #58,%a0@(0,%d0:w)
213c: 6600 0008              bnew 0x2146
2140: 3b7c 0004 a2fc         movew #4,%a5@(-23812)
2146: 302e fffe              movew %fp@(-2),%d0
214a: eb48                   lslw #5,%d0
214c: 322e fffc              movew %fp@(-4),%d1
2150: d041                   addw %d1,%d0
2152: 41ed fa3e              lea %a5@(-1474),%a0
2156: 0c30 003b 0000         cmpib #59,%a0@(0,%d0:w)
215c: 6600 0008              bnew 0x2166
2160: 3b7c 0008 a2fc         movew #8,%a5@(-23812)
2166: 157c 0004 0003         moveb #4,%a2@(3)
216c: 157c 0003 0001         moveb #3,%a2@(1)
2172: 157c 0009 0002         moveb #9,%a2@(2)
2178: 3f2a 001c              movew %a2@(28),%sp@-
217c: 3f2a 001a              movew %a2@(26),%sp@-
2180: 4267                   clrw %sp@-
2182: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
2186: 486a 001a              pea %a2@(26)
218a: 302e fffe              movew %fp@(-2),%d0
218e: e348                   lslw #1,%d0
2190: 41ed af0c              lea %a5@(-20724),%a0
2194: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
2198: 302e fffc              movew %fp@(-4),%d0
219c: e348                   lslw #1,%d0
219e: 41ed af0c              lea %a5@(-20724),%a0
21a2: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
21a6: a880                   TRAP _SetPt
21a8: 3f2a 001c              movew %a2@(28),%sp@-
21ac: 3f2a 001a              movew %a2@(26),%sp@-
21b0: 302e 0008              movew %fp@(8),%d0
21b4: 0640 00fd              addiw #253,%d0
21b8: 3f00                   movew %d0,%sp@-
21ba: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
21be: 3f3c 0001              movew #1,%sp@-
21c2: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
21c6: 6000 003a              braw 0x2202
21ca: 0c01 0008              cmpib #8,%d1
21ce: 6d00 0012              bltw 0x21e2
21d2: 0c01 000a              cmpib #10,%d1
21d6: 6e00 000a              bgtw 0x21e2
21da: 4ead 05a2              jsr %a5@(1442)   ; JT[176] -> CODE11:0452
21de: 6000 0022              braw 0x2202
21e2: 0c01 003c              cmpib #60,%d1
21e6: 6d00 001a              bltw 0x2202
21ea: 0c01 003e              cmpib #62,%d1
21ee: 6e00 0012              bgtw 0x2202
21f2: 3f2e 000c              movew %fp@(12),%sp@-
21f6: 3f2e 000a              movew %fp@(10),%sp@-
21fa: 3f2e 0008              movew %fp@(8),%sp@-
21fe: 4ead 05d2              jsr %a5@(1490)   ; JT[182] -> CODE11:1a36
2202: 4cdf 0400              moveml %sp@+,%a2
2206: 4e5e                   unlk %fp
2208: 205f                   moveal %sp@+,%a0
220a: 5c8f                   addql #6,%sp
220c: 4ed0                   jmp %a0@

; ===== entry JT[184] A5+1506 =====
220e: 4e56 ffd4              linkw %fp,#-44
2212: 48e7 0020              moveml %a2,%sp@-
2216: 302e 000c              movew %fp@(12),%d0
221a: c1fc 0026              mulsw #38,%d0
221e: 45ed a4d4              lea %a5@(-23340),%a2
2222: 45f2 0000              lea %a2@(0,%d0:w),%a2
2226: 102a 0003              moveb %a2@(3),%d0
222a: 0c00 0004              cmpib #4,%d0
222e: 6600 00ac              bnew 0x22dc
2232: 102a 0001              moveb %a2@(1),%d0
2236: 0c00 0003              cmpib #3,%d0
223a: 6600 0026              bnew 0x2262
223e: 102a 0002              moveb %a2@(2),%d0
2242: 4880                   extw %d0
2244: 41ed bda0              lea %a5@(-16992),%a0
2248: 1570 0000 0002         moveb %a0@(0,%d0:w),%a2@(2)
224e: 0c2a 0009 0002         cmpib #9,%a2@(2)
2254: 6600 0008              bnew 0x225e
2258: 157c 0006 0001         moveb #6,%a2@(1)
225e: 6000 0078              braw 0x22d8
2262: 0c00 0006              cmpib #6,%d0
2266: 6600 0070              bnew 0x22d8
226a: 102a 0002              moveb %a2@(2),%d0
226e: 4880                   extw %d0
2270: 41ed bda0              lea %a5@(-16992),%a0
2274: 1570 0000 0002         moveb %a0@(0,%d0:w),%a2@(2)
227a: 0c2a 000c 0002         cmpib #12,%a2@(2)
2280: 6600 0056              bnew 0x22d8
2284: 3f2a 001c              movew %a2@(28),%sp@-
2288: 3f2a 001a              movew %a2@(26),%sp@-
228c: 3f3c 00fb              movew #251,%sp@-
2290: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
2294: 0c6e 0001 000c         cmpiw #1,%fp@(12)
229a: 6600 0018              bnew 0x22b4
229e: 422d a303              clrb %a5@(-23805)
22a2: 4a6d a2f6              tstw %a5@(-23818)
22a6: 6600 0008              bnew 0x22b0
22aa: 3b7c ffff a2f6         movew #-1,%a5@(-23818)
22b0: 6000 0014              braw 0x22c6
22b4: 422d a302              clrb %a5@(-23806)
22b8: 4a6d a2f4              tstw %a5@(-23820)
22bc: 6600 0008              bnew 0x22c6
22c0: 3b7c ffff a2f4         movew #-1,%a5@(-23820)
22c6: 102d a303              moveb %a5@(-23805),%d0
22ca: 802d a302              orb %a5@(-23806),%d0
22ce: 6600 0008              bnew 0x22d8
22d2: 1b7c 0004 abfb         moveb #4,%a5@(-21509)
22d8: 6000 072e              braw 0x2a08
22dc: 0c00 0003              cmpib #3,%d0
22e0: 6600 01e0              bnew 0x24c2
22e4: 102a 0001              moveb %a2@(1),%d0
22e8: 4880                   extw %d0
22ea: 5240                   addqw #1,%d0
22ec: 48c0                   extl %d0
22ee: 81fc 0004              divsw #4,%d0
22f2: 4840                   swap %d0
22f4: 1540 0001              moveb %d0,%a2@(1)
22f8: 157c 0001 0003         moveb #1,%a2@(3)
22fe: 2f07                   movel %d7,%sp@-
2300: 7001                   moveq #1,%d0
2302: 7e03                   moveq #3,%d7
2304: 9e40                   subw %d0,%d7
2306: 6d00 01b4              bltw 0x24bc
230a: 3d40 fffa              movew %d0,%fp@(-6)
230e: 102a 0002              moveb %a2@(2),%d0
2312: 4880                   extw %d0
2314: c1fc 000c              mulsw #12,%d0
2318: 322e fffa              movew %fp@(-6),%d1
231c: e549                   lslw #2,%d1
231e: d041                   addw %d1,%d0
2320: 322a 001c              movew %a2@(28),%d1
2324: 41ed af66              lea %a5@(-20634),%a0
2328: d270 0000              addw %a0@(0,%d0:w),%d1
232c: e349                   lslw #1,%d1
232e: 41ed acca              lea %a5@(-21302),%a0
2332: 3030 1000              movew %a0@(0,%d1:w),%d0
2336: c1fc 0060              mulsw #96,%d0
233a: 122a 0002              moveb %a2@(2),%d1
233e: 4881                   extw %d1
2340: c3fc 000c              mulsw #12,%d1
2344: 342e fffa              movew %fp@(-6),%d2
2348: e54a                   lslw #2,%d2
234a: d242                   addw %d2,%d1
234c: 342a 001a              movew %a2@(26),%d2
2350: 41ed af64              lea %a5@(-20636),%a0
2354: d470 1000              addw %a0@(0,%d1:w),%d2
2358: e34a                   lslw #1,%d2
235a: 41ed acca              lea %a5@(-21302),%a0
235e: 3230 2000              movew %a0@(0,%d2:w),%d1
2362: d041                   addw %d1,%d0
2364: 7200                   moveq #0,%d1
2366: 41ed d63e              lea %a5@(-10690),%a0
236a: 1230 0000              moveb %a0@(0,%d0:w),%d1
236e: 3d41 fff6              movew %d1,%fp@(-10)
2372: 3f2e fff6              movew %fp@(-10),%sp@-
2376: 486e ffd4              pea %fp@(-44)
237a: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
237e: 486e ffd4              pea %fp@(-44)
2382: 3f3c 0020              movew #32,%sp@-
2386: 3f3c 00e0              movew #224,%sp@-
238a: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
238e: 486e ffd4              pea %fp@(-44)
2392: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
2396: 6700 0088              beqw 0x2420
239a: 302e fff6              movew %fp@(-10),%d0
239e: c1fc 000e              mulsw #14,%d0
23a2: 41ed b0ea              lea %a5@(-20246),%a0
23a6: 0c30 0006 0000         cmpib #6,%a0@(0,%d0:w)
23ac: 6700 006e              beqw 0x241c
23b0: 3f2e fff6              movew %fp@(-10),%sp@-
23b4: 4ead 0472              jsr %a5@(1138)   ; JT[138] -> CODE8:189c
23b8: 202a 0022              movel %a2@(34),%d0
23bc: 0680 0000 0019         addil #25,%d0
23c2: 2540 0022              movel %d0,%a2@(34)
23c6: 0c6a 0001 0012         cmpiw #1,%a2@(18)
23cc: 6f00 0018              blew 0x23e6
23d0: 3f2e fff6              movew %fp@(-10),%sp@-
23d4: 4ead 0472              jsr %a5@(1138)   ; JT[138] -> CODE8:189c
23d8: 202a 0022              movel %a2@(34),%d0
23dc: 0680 0000 0019         addil #25,%d0
23e2: 2540 0022              movel %d0,%a2@(34)
23e6: 3b7c 0180 a2f2         movew #384,%a5@(-23822)
23ec: 302e fff6              movew %fp@(-10),%d0
23f0: c1fc 000e              mulsw #14,%d0
23f4: 41ed b0f0              lea %a5@(-20240),%a0
23f8: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
23fc: 302e fff6              movew %fp@(-10),%d0
2400: c1fc 000e              mulsw #14,%d0
2404: 41ed b0ee              lea %a5@(-20242),%a0
2408: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
240c: 1f3c 0007              moveb #7,%sp@-
2410: 1f3c 0001              moveb #1,%sp@-
2414: 2f2a 001a              movel %a2@(26),%sp@-
2418: 4ead 0442              jsr %a5@(1090)   ; JT[132] -> CODE8:135e
241c: 6000 05ee              braw 0x2a0c
2420: 3f2e fff6              movew %fp@(-10),%sp@-
2424: 486e ffd4              pea %fp@(-44)
2428: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
242c: 486e ffd4              pea %fp@(-44)
2430: 3f3c 0011              movew #17,%sp@-
2434: 3f3c 001f              movew #31,%sp@-
2438: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
243c: 486e ffd4              pea %fp@(-44)
2440: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
2444: 6700 006e              beqw 0x24b4
2448: 102a 0002              moveb %a2@(2),%d0
244c: 4880                   extw %d0
244e: c1fc 000c              mulsw #12,%d0
2452: 322e fffa              movew %fp@(-6),%d1
2456: e549                   lslw #2,%d1
2458: d041                   addw %d1,%d0
245a: 322a 001c              movew %a2@(28),%d1
245e: 41ed af66              lea %a5@(-20634),%a0
2462: d270 0000              addw %a0@(0,%d0:w),%d1
2466: e349                   lslw #1,%d1
2468: 41ed acca              lea %a5@(-21302),%a0
246c: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
2470: 102a 0002              moveb %a2@(2),%d0
2474: 4880                   extw %d0
2476: c1fc 000c              mulsw #12,%d0
247a: 322e fffa              movew %fp@(-6),%d1
247e: e549                   lslw #2,%d1
2480: d041                   addw %d1,%d0
2482: 322a 001a              movew %a2@(26),%d1
2486: 41ed af64              lea %a5@(-20636),%a0
248a: d270 0000              addw %a0@(0,%d0:w),%d1
248e: e349                   lslw #1,%d1
2490: 41ed acca              lea %a5@(-21302),%a0
2494: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
2498: 4ead 0462              jsr %a5@(1122)   ; JT[136] -> CODE8:1742
249c: 202a 0022              movel %a2@(34),%d0
24a0: 0680 0000 000a         addil #10,%d0
24a6: 2540 0022              movel %d0,%a2@(34)
24aa: 3b7c 0180 a2f2         movew #384,%a5@(-23822)
24b0: 6000 0560              braw 0x2a12
24b4: 526e fffa              addqw #1,%fp@(-6)
24b8: 51cf fe54              dbf %d7,0x230e
24bc: 2e1f                   movel %sp@+,%d7
24be: 6000 0548              braw 0x2a08
24c2: 0c00 0002              cmpib #2,%d0
24c6: 6600 00c2              bnew 0x258a
24ca: 302e 000c              movew %fp@(12),%d0
24ce: 0640 000f              addiw #15,%d0
24d2: 3f00                   movew %d0,%sp@-
24d4: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
24d8: 157c 0001 0001         moveb #1,%a2@(1)
24de: 157c 0001 0003         moveb #1,%a2@(3)
24e4: 486a 001c              pea %a2@(28)
24e8: 486a 001a              pea %a2@(26)
24ec: 4227                   clrb %sp@-
24ee: 302e 000c              movew %fp@(12),%d0
24f2: 0640 00fd              addiw #253,%d0
24f6: 3f00                   movew %d0,%sp@-
24f8: 4ead 042a              jsr %a5@(1066)   ; JT[129] -> CODE8:0246
24fc: 302e 000c              movew %fp@(12),%d0
2500: c1fc 000c              mulsw #12,%d0
2504: 1212                   moveb %a2@,%d1
2506: 4881                   extw %d1
2508: 5241                   addqw #1,%d1
250a: 43ed b02c              lea %a5@(-20436),%a1
250e: 1381 0000              moveb %d1,%a1@(0,%d0:w)
2512: 302e 000c              movew %fp@(12),%d0
2516: c1fc 000c              mulsw #12,%d0
251a: 41ed b032              lea %a5@(-20430),%a0
251e: 4870 0000              pea %a0@(0,%d0:w)
2522: 102a 0002              moveb %a2@(2),%d0
2526: 4880                   extw %d0
2528: e548                   lslw #2,%d0
252a: 41ed b006              lea %a5@(-20474),%a0
252e: 3230 0000              movew %a0@(0,%d0:w),%d1
2532: e349                   lslw #1,%d1
2534: d26a 001c              addw %a2@(28),%d1
2538: e349                   lslw #1,%d1
253a: 41ed acca              lea %a5@(-21302),%a0
253e: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
2542: 102a 0002              moveb %a2@(2),%d0
2546: 4880                   extw %d0
2548: e548                   lslw #2,%d0
254a: 41ed b004              lea %a5@(-20476),%a0
254e: 3230 0000              movew %a0@(0,%d0:w),%d1
2552: e349                   lslw #1,%d1
2554: d26a 001a              addw %a2@(26),%d1
2558: e349                   lslw #1,%d1
255a: 41ed acca              lea %a5@(-21302),%a0
255e: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
2562: a880                   TRAP _SetPt
2564: 302e 000c              movew %fp@(12),%d0
2568: c1fc 000c              mulsw #12,%d0
256c: 43ed b036              lea %a5@(-20426),%a1
2570: 13aa 0002 0000         moveb %a2@(2),%a1@(0,%d0:w)
2576: 302e 000c              movew %fp@(12),%d0
257a: c1fc 000c              mulsw #12,%d0
257e: 41ed b037              lea %a5@(-20425),%a0
2582: 4230 0000              clrb %a0@(0,%d0:w)
2586: 6000 0480              braw 0x2a08
258a: 0c00 0001              cmpib #1,%d0
258e: 6600 0478              bnew 0x2a08
2592: 4a2e 0008              tstb %fp@(8)
2596: 6700 0068              beqw 0x2600
259a: 4a2e 000a              tstb %fp@(10)
259e: 6700 0008              beqw 0x25a8
25a2: 156e 000a 0002         moveb %fp@(10),%a2@(2)
25a8: 302e 000c              movew %fp@(12),%d0
25ac: c1fc 000c              mulsw #12,%d0
25b0: 41ed b02c              lea %a5@(-20436),%a0
25b4: 4a30 0000              tstb %a0@(0,%d0:w)
25b8: 6600 002a              bnew 0x25e4
25bc: 157c 0002 0003         moveb #2,%a2@(3)
25c2: 157c 0004 0001         moveb #4,%a2@(1)
25c8: 486a 001c              pea %a2@(28)
25cc: 486a 001a              pea %a2@(26)
25d0: 4227                   clrb %sp@-
25d2: 302e 000c              movew %fp@(12),%d0
25d6: 0640 00fd              addiw #253,%d0
25da: 3f00                   movew %d0,%sp@-
25dc: 4ead 042a              jsr %a5@(1066)   ; JT[129] -> CODE8:0246
25e0: 6000 001a              braw 0x25fc
25e4: 486a 001c              pea %a2@(28)
25e8: 486a 001a              pea %a2@(26)
25ec: 4227                   clrb %sp@-
25ee: 302e 000c              movew %fp@(12),%d0
25f2: 0640 00fd              addiw #253,%d0
25f6: 3f00                   movew %d0,%sp@-
25f8: 4ead 042a              jsr %a5@(1066)   ; JT[129] -> CODE8:0246
25fc: 6000 040a              braw 0x2a08
2600: 4a2e 000a              tstb %fp@(10)
2604: 6600 001e              bnew 0x2624
2608: 486a 001c              pea %a2@(28)
260c: 486a 001a              pea %a2@(26)
2610: 4227                   clrb %sp@-
2612: 302e 000c              movew %fp@(12),%d0
2616: 0640 00fd              addiw #253,%d0
261a: 3f00                   movew %d0,%sp@-
261c: 4ead 042a              jsr %a5@(1066)   ; JT[129] -> CODE8:0246
2620: 6000 03e6              braw 0x2a08
2624: 558f                   subql #2,%sp
2626: 102e 000a              moveb %fp@(10),%d0
262a: 4880                   extw %d0
262c: c1fc 000c              mulsw #12,%d0
2630: 322a 001c              movew %a2@(28),%d1
2634: 41ed af6e              lea %a5@(-20626),%a0
2638: d270 0000              addw %a0@(0,%d0:w),%d1
263c: 3f01                   movew %d1,%sp@-
263e: 102e 000a              moveb %fp@(10),%d0
2642: 4880                   extw %d0
2644: c1fc 000c              mulsw #12,%d0
2648: 322a 001a              movew %a2@(26),%d1
264c: 41ed af6c              lea %a5@(-20628),%a0
2650: d270 0000              addw %a0@(0,%d0:w),%d1
2654: 3f01                   movew %d1,%sp@-
2656: 4ead 044a              jsr %a5@(1098)   ; JT[133] -> CODE8:13e6
265a: 4a1f                   tstb %sp@+
265c: 6700 03aa              beqw 0x2a08
2660: 156e 000a 0002         moveb %fp@(10),%a2@(2)
2666: 102a 0001              moveb %a2@(1),%d0
266a: 4880                   extw %d0
266c: 5240                   addqw #1,%d0
266e: 48c0                   extl %d0
2670: 81fc 0004              divsw #4,%d0
2674: 4840                   swap %d0
2676: 1540 0001              moveb %d0,%a2@(1)
267a: 102e 000a              moveb %fp@(10),%d0
267e: 4880                   extw %d0
2680: 3f00                   movew %d0,%sp@-
2682: 486e ffd4              pea %fp@(-44)
2686: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
268a: 486e ffd4              pea %fp@(-44)
268e: 3f3c 0009              movew #9,%sp@-
2692: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
2696: 486e ffd4              pea %fp@(-44)
269a: 3f3c 0003              movew #3,%sp@-
269e: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
26a2: 486e ffd4              pea %fp@(-44)
26a6: 3f3c 000c              movew #12,%sp@-
26aa: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
26ae: 486e ffd4              pea %fp@(-44)
26b2: 3f3c 0006              movew #6,%sp@-
26b6: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
26ba: 486e ffd4              pea %fp@(-44)
26be: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
26c2: 6700 011a              beqw 0x27de
26c6: 102e 000a              moveb %fp@(10),%d0
26ca: 4880                   extw %d0
26cc: c1fc 000c              mulsw #12,%d0
26d0: 322a 001c              movew %a2@(28),%d1
26d4: 41ed af6a              lea %a5@(-20630),%a0
26d8: d270 0000              addw %a0@(0,%d0:w),%d1
26dc: e349                   lslw #1,%d1
26de: 41ed acca              lea %a5@(-21302),%a0
26e2: 3030 1000              movew %a0@(0,%d1:w),%d0
26e6: c1fc 0060              mulsw #96,%d0
26ea: 122e 000a              moveb %fp@(10),%d1
26ee: 4881                   extw %d1
26f0: c3fc 000c              mulsw #12,%d1
26f4: 342a 001a              movew %a2@(26),%d2
26f8: 41ed af68              lea %a5@(-20632),%a0
26fc: d470 1000              addw %a0@(0,%d1:w),%d2
2700: e34a                   lslw #1,%d2
2702: 41ed acca              lea %a5@(-21302),%a0
2706: 3230 2000              movew %a0@(0,%d2:w),%d1
270a: d041                   addw %d1,%d0
270c: 7200                   moveq #0,%d1
270e: 41ed d63e              lea %a5@(-10690),%a0
2712: 1230 0000              moveb %a0@(0,%d0:w),%d1
2716: 3f01                   movew %d1,%sp@-
2718: 486e ffd4              pea %fp@(-44)
271c: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
2720: 486e ffd4              pea %fp@(-44)
2724: 3f3c 00fd              movew #253,%sp@-
2728: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
272c: 486e ffd4              pea %fp@(-44)
2730: 3f3c 00fc              movew #252,%sp@-
2734: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
2738: 486e ffd4              pea %fp@(-44)
273c: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
2740: 6700 0010              beqw 0x2752
2744: 102e 000a              moveb %fp@(10),%d0
2748: 4880                   extw %d0
274a: 0240 0005              andiw #5,%d0
274e: 1d40 000a              moveb %d0,%fp@(10)
2752: 102e 000a              moveb %fp@(10),%d0
2756: 4880                   extw %d0
2758: c1fc 000c              mulsw #12,%d0
275c: 322a 001c              movew %a2@(28),%d1
2760: 41ed af72              lea %a5@(-20622),%a0
2764: d270 0000              addw %a0@(0,%d0:w),%d1
2768: e349                   lslw #1,%d1
276a: 41ed acca              lea %a5@(-21302),%a0
276e: 3030 1000              movew %a0@(0,%d1:w),%d0
2772: c1fc 0060              mulsw #96,%d0
2776: 122e 000a              moveb %fp@(10),%d1
277a: 4881                   extw %d1
277c: c3fc 000c              mulsw #12,%d1
2780: 342a 001a              movew %a2@(26),%d2
2784: 41ed af70              lea %a5@(-20624),%a0
2788: d470 1000              addw %a0@(0,%d1:w),%d2
278c: e34a                   lslw #1,%d2
278e: 41ed acca              lea %a5@(-21302),%a0
2792: 3230 2000              movew %a0@(0,%d2:w),%d1
2796: d041                   addw %d1,%d0
2798: 7200                   moveq #0,%d1
279a: 41ed d63e              lea %a5@(-10690),%a0
279e: 1230 0000              moveb %a0@(0,%d0:w),%d1
27a2: 3f01                   movew %d1,%sp@-
27a4: 486e ffd4              pea %fp@(-44)
27a8: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
27ac: 486e ffd4              pea %fp@(-44)
27b0: 3f3c 00fd              movew #253,%sp@-
27b4: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
27b8: 486e ffd4              pea %fp@(-44)
27bc: 3f3c 00fc              movew #252,%sp@-
27c0: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
27c4: 486e ffd4              pea %fp@(-44)
27c8: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
27cc: 6700 0010              beqw 0x27de
27d0: 102e 000a              moveb %fp@(10),%d0
27d4: 4880                   extw %d0
27d6: 0240 000a              andiw #10,%d0
27da: 1d40 000a              moveb %d0,%fp@(10)
27de: 2f07                   movel %d7,%sp@-
27e0: 7001                   moveq #1,%d0
27e2: 7e03                   moveq #3,%d7
27e4: 9e40                   subw %d0,%d7
27e6: 6d00 0204              bltw 0x29ec
27ea: 3d40 fffa              movew %d0,%fp@(-6)
27ee: 102e 000a              moveb %fp@(10),%d0
27f2: 4880                   extw %d0
27f4: c1fc 000c              mulsw #12,%d0
27f8: 322e fffa              movew %fp@(-6),%d1
27fc: e549                   lslw #2,%d1
27fe: d041                   addw %d1,%d0
2800: 322a 001c              movew %a2@(28),%d1
2804: 41ed af66              lea %a5@(-20634),%a0
2808: d270 0000              addw %a0@(0,%d0:w),%d1
280c: e349                   lslw #1,%d1
280e: 41ed acca              lea %a5@(-21302),%a0
2812: 3d70 1000 fffe         movew %a0@(0,%d1:w),%fp@(-2)
2818: 102e 000a              moveb %fp@(10),%d0
281c: 4880                   extw %d0
281e: c1fc 000c              mulsw #12,%d0
2822: 322e fffa              movew %fp@(-6),%d1
2826: e549                   lslw #2,%d1
2828: d041                   addw %d1,%d0
282a: 322a 001a              movew %a2@(26),%d1
282e: 41ed af64              lea %a5@(-20636),%a0
2832: d270 0000              addw %a0@(0,%d0:w),%d1
2836: e349                   lslw #1,%d1
2838: 41ed acca              lea %a5@(-21302),%a0
283c: 3d70 1000 fffc         movew %a0@(0,%d1:w),%fp@(-4)
2842: 302e fffe              movew %fp@(-2),%d0
2846: c1fc 0060              mulsw #96,%d0
284a: 322e fffc              movew %fp@(-4),%d1
284e: d041                   addw %d1,%d0
2850: 7200                   moveq #0,%d1
2852: 41ed d63e              lea %a5@(-10690),%a0
2856: 1230 0000              moveb %a0@(0,%d0:w),%d1
285a: 3d41 fff6              movew %d1,%fp@(-10)
285e: 302e fff6              movew %fp@(-10),%d0
2862: 0c40 0020              cmpiw #32,%d0
2866: 6d00 0084              bltw 0x28ec
286a: 0c40 00e0              cmpiw #224,%d0
286e: 6e00 007c              bgtw 0x28ec
2872: 302e fff6              movew %fp@(-10),%d0
2876: c1fc 000e              mulsw #14,%d0
287a: 41ed b0ea              lea %a5@(-20246),%a0
287e: 0c30 0001 0000         cmpib #1,%a0@(0,%d0:w)
2884: 6600 0058              bnew 0x28de
2888: 3f2e 000c              movew %fp@(12),%sp@-
288c: 302e fff6              movew %fp@(-10),%d0
2890: c1fc 000e              mulsw #14,%d0
2894: 41ed b0ec              lea %a5@(-20244),%a0
2898: 3230 0000              movew %a0@(0,%d0:w),%d1
289c: c3fc 000a              mulsw #10,%d1
28a0: 3f01                   movew %d1,%sp@-
28a2: 302e fff6              movew %fp@(-10),%d0
28a6: c1fc 000e              mulsw #14,%d0
28aa: 41ed b0ec              lea %a5@(-20244),%a0
28ae: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
28b2: 4ead 043a              jsr %a5@(1082)   ; JT[131] -> CODE8:125e
28b6: 3f2e fff6              movew %fp@(-10),%sp@-
28ba: 4ead 046a              jsr %a5@(1130)   ; JT[137] -> CODE8:185c
28be: 202a 0022              movel %a2@(34),%d0
28c2: 0680 0000 000a         addil #10,%d0
28c8: 2540 0022              movel %d0,%a2@(34)
28cc: 3f3c 0004              movew #4,%sp@-
28d0: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
28d4: 3b7c 0180 a2f2         movew #384,%a5@(-23822)
28da: 6000 0008              braw 0x28e4
28de: 157c 0003 0003         moveb #3,%a2@(3)
28e4: 6000 0132              braw 0x2a18
28e8: 6000 00fa              braw 0x29e4
28ec: 0c40 0011              cmpiw #17,%d0
28f0: 6d00 0052              bltw 0x2944
28f4: 0c40 001f              cmpiw #31,%d0
28f8: 6e00 004a              bgtw 0x2944
28fc: 1012                   moveb %a2@,%d0
28fe: 4880                   extw %d0
2900: 3f00                   movew %d0,%sp@-
2902: 486e ffd4              pea %fp@(-44)
2906: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
290a: 486e ffd4              pea %fp@(-44)
290e: 3f3c 0001              movew #1,%sp@-
2912: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
2916: 486e ffd4              pea %fp@(-44)
291a: 3f3c 0002              movew #2,%sp@-
291e: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
2922: 486e ffd4              pea %fp@(-44)
2926: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
292a: 6700 0010              beqw 0x293c
292e: 157c 0003 0003         moveb #3,%a2@(3)
2934: 6000 00e8              braw 0x2a1e
2938: 6000 0006              braw 0x2940
293c: 6000 00e6              braw 0x2a24
2940: 6000 00a2              braw 0x29e4
2944: 0c40 0001              cmpiw #1,%d0
2948: 6d00 0022              bltw 0x296c
294c: 0c40 0010              cmpiw #16,%d0
2950: 6e00 001a              bgtw 0x296c
2954: 3f2e fffe              movew %fp@(-2),%sp@-
2958: 3f2e fffc              movew %fp@(-4),%sp@-
295c: 3f2e 000c              movew %fp@(12),%sp@-
2960: 4ead 05ba              jsr %a5@(1466)   ; JT[179] -> CODE11:1358
2964: 6000 00c4              braw 0x2a2a
2968: 6000 007a              braw 0x29e4
296c: 0c40 00fb              cmpiw #251,%d0
2970: 6600 001a              bnew 0x298c
2974: 3f2e fffe              movew %fp@(-2),%sp@-
2978: 3f2e fffc              movew %fp@(-4),%sp@-
297c: 3f2e 000c              movew %fp@(12),%sp@-
2980: 4ead 05da              jsr %a5@(1498)   ; JT[183] -> CODE11:20ca
2984: 6000 00aa              braw 0x2a30
2988: 6000 005a              braw 0x29e4
298c: 0c40 00fa              cmpiw #250,%d0
2990: 6600 002e              bnew 0x29c0
2994: 3f2e 000c              movew %fp@(12),%sp@-
2998: 302e fffe              movew %fp@(-2),%d0
299c: e348                   lslw #1,%d0
299e: 41ed ae4c              lea %a5@(-20916),%a0
29a2: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
29a6: 302e fffc              movew %fp@(-4),%d0
29aa: e348                   lslw #1,%d0
29ac: 41ed ae4c              lea %a5@(-20916),%a0
29b0: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
29b4: 4ead 0592              jsr %a5@(1426)   ; JT[174] -> CODE11:0194
29b8: 6000 007c              braw 0x2a36
29bc: 6000 0026              braw 0x29e4
29c0: 0c40 00fd              cmpiw #253,%d0
29c4: 6700 001a              beqw 0x29e0
29c8: 0c40 00fc              cmpiw #252,%d0
29cc: 6700 0012              beqw 0x29e0
29d0: 0c40 00fe              cmpiw #254,%d0
29d4: 6700 000a              beqw 0x29e0
29d8: 0c40 00ff              cmpiw #255,%d0
29dc: 6600 0006              bnew 0x29e4
29e0: 6000 005a              braw 0x2a3c
29e4: 526e fffa              addqw #1,%fp@(-6)
29e8: 51cf fe04              dbf %d7,0x27ee
29ec: 2e1f                   movel %sp@+,%d7
29ee: 486a 001c              pea %a2@(28)
29f2: 486a 001a              pea %a2@(26)
29f6: 1f2e 000a              moveb %fp@(10),%sp@-
29fa: 302e 000c              movew %fp@(12),%d0
29fe: 0640 00fd              addiw #253,%d0
2a02: 3f00                   movew %d0,%sp@-
2a04: 4ead 042a              jsr %a5@(1066)   ; JT[129] -> CODE8:0246
2a08: 6000 0038              braw 0x2a42
2a0c: 2e1f                   movel %sp@+,%d7
2a0e: 6000 fff8              braw 0x2a08
2a12: 2e1f                   movel %sp@+,%d7
2a14: 6000 fff2              braw 0x2a08
2a18: 2e1f                   movel %sp@+,%d7
2a1a: 6000 ffec              braw 0x2a08
2a1e: 2e1f                   movel %sp@+,%d7
2a20: 6000 ffe6              braw 0x2a08
2a24: 2e1f                   movel %sp@+,%d7
2a26: 6000 ffe0              braw 0x2a08
2a2a: 2e1f                   movel %sp@+,%d7
2a2c: 6000 ffda              braw 0x2a08
2a30: 2e1f                   movel %sp@+,%d7
2a32: 6000 ffd4              braw 0x2a08
2a36: 2e1f                   movel %sp@+,%d7
2a38: 6000 ffce              braw 0x2a08
2a3c: 2e1f                   movel %sp@+,%d7
2a3e: 6000 ffc8              braw 0x2a08
2a42: 4cdf 0400              moveml %sp@+,%a2
2a46: 4e5e                   unlk %fp
2a48: 205f                   moveal %sp@+,%a0
2a4a: 5c8f                   addql #6,%sp
2a4c: 4ed0                   jmp %a0@

; ===== entry JT[169] A5+1386 =====
2a4e: 4e56 ff32              linkw %fp,#-206
2a52: 48e7 1020              moveml %d3/%a2,%sp@-
2a56: 422e ffff              clrb %fp@(-1)
2a5a: 422e fffd              clrb %fp@(-3)
2a5e: 422e fffe              clrb %fp@(-2)
2a62: 422e fffc              clrb %fp@(-4)
2a66: 486e ff72              pea %fp@(-142)
2a6a: a976                   TRAP _GetKeys
2a6c: 0c2e 0001 fffb         cmpib #1,%fp@(-5)
2a72: 6600 000a              bnew 0x2a7e
2a76: 422e fffb              clrb %fp@(-5)
2a7a: 6000 0014              braw 0x2a90
2a7e: 558f                   subql #2,%sp
2a80: 486e ff76              pea %fp@(-138)
2a84: 2f3c 0000 0003         movel #3,%sp@-
2a8a: a85d                   TRAP _BitTst
2a8c: 1d5f fffb              moveb %sp@+,%fp@(-5)
2a90: 0c2e 0001 fffa         cmpib #1,%fp@(-6)
2a96: 6600 000a              bnew 0x2aa2
2a9a: 422e fffa              clrb %fp@(-6)
2a9e: 6000 0014              braw 0x2ab4
2aa2: 558f                   subql #2,%sp
2aa4: 486e ff78              pea %fp@(-136)
2aa8: 2f3c 0000 0007         movel #7,%sp@-
2aae: a85d                   TRAP _BitTst
2ab0: 1d5f fffa              moveb %sp@+,%fp@(-6)
2ab4: 558f                   subql #2,%sp
2ab6: 486e ff78              pea %fp@(-136)
2aba: 2f3c 0000 0005         movel #5,%sp@-
2ac0: a85d                   TRAP _BitTst
2ac2: 4a1f                   tstb %sp@+
2ac4: 6700 0008              beqw 0x2ace
2ac8: 1b7c 0002 abfb         moveb #2,%a5@(-21509)
2ace: 558f                   subql #2,%sp
2ad0: 486e ff78              pea %fp@(-136)
2ad4: 2f3c 0000 0002         movel #2,%sp@-
2ada: a85d                   TRAP _BitTst
2adc: 4a1f                   tstb %sp@+
2ade: 6700 0008              beqw 0x2ae8
2ae2: 1b7c 0002 abfb         moveb #2,%a5@(-21509)
2ae8: 4a2d a303              tstb %a5@(-23805)
2aec: 6700 001a              beqw 0x2b08
2af0: 1f2d a1e6              moveb %a5@(-24090),%sp@-
2af4: 3f3c 0001              movew #1,%sp@-
2af8: 486e ffff              pea %fp@(-1)
2afc: 486e fffd              pea %fp@(-3)
2b00: 486e ff72              pea %fp@(-142)
2b04: 4ead 05b2              jsr %a5@(1458)   ; JT[178] -> CODE11:0d56
2b08: 4a2d a302              tstb %a5@(-23806)
2b0c: 6700 001a              beqw 0x2b28
2b10: 1f2d a1e5              moveb %a5@(-24091),%sp@-
2b14: 3f3c 0002              movew #2,%sp@-
2b18: 486e fffe              pea %fp@(-2)
2b1c: 486e fffc              pea %fp@(-4)
2b20: 486e ff72              pea %fp@(-142)
2b24: 4ead 05b2              jsr %a5@(1458)   ; JT[178] -> CODE11:0d56
2b28: 4a6d a2fa              tstw %a5@(-23814)
2b2c: 57c0                   seq %d0
2b2e: 4400                   negb %d0
2b30: c02d a303              andb %a5@(-23805),%d0
2b34: 6700 00d2              beqw 0x2c08
2b38: 45ed a4fa              lea %a5@(-23302),%a2
2b3c: 3f2a 001c              movew %a2@(28),%sp@-
2b40: 3f2a 001a              movew %a2@(26),%sp@-
2b44: 4ead 024a              jsr %a5@(586)   ; JT[69] -> CODE6:0374
2b48: 3f3c 0001              movew #1,%sp@-
2b4c: 1f2e ffff              moveb %fp@(-1),%sp@-
2b50: 1f2e fffd              moveb %fp@(-3),%sp@-
2b54: 4ead 05e2              jsr %a5@(1506)   ; JT[184] -> CODE11:220e
2b58: 0c2a 0003 0003         cmpib #3,%a2@(3)
2b5e: 6600 0008              bnew 0x2b68
2b62: 157c 0001 0003         moveb #1,%a2@(3)
2b68: 3f3c 0001              movew #1,%sp@-
2b6c: 1f2e ffff              moveb %fp@(-1),%sp@-
2b70: 1f2e fffd              moveb %fp@(-3),%sp@-
2b74: 4ead 05e2              jsr %a5@(1506)   ; JT[184] -> CODE11:220e
2b78: 102a 0003              moveb %a2@(3),%d0
2b7c: 4880                   extw %d0
2b7e: 3f00                   movew %d0,%sp@-
2b80: 486e ff52              pea %fp@(-174)
2b84: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
2b88: 486e ff52              pea %fp@(-174)
2b8c: 3f3c 0001              movew #1,%sp@-
2b90: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
2b94: 486e ff52              pea %fp@(-174)
2b98: 3f3c 0003              movew #3,%sp@-
2b9c: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
2ba0: 486e ff52              pea %fp@(-174)
2ba4: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
2ba8: 56c0                   sne %d0
2baa: 4400                   negb %d0
2bac: 122a 0001              moveb %a2@(1),%d1
2bb0: 4881                   extw %d1
2bb2: 3f01                   movew %d1,%sp@-
2bb4: 486e ff32              pea %fp@(-206)
2bb8: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
2bbc: 486e ff32              pea %fp@(-206)
2bc0: 3f3c 0001              movew #1,%sp@-
2bc4: 2600                   movel %d0,%d3
2bc6: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
2bca: 486e ff32              pea %fp@(-206)
2bce: 3f3c 0003              movew #3,%sp@-
2bd2: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
2bd6: 486e ff32              pea %fp@(-206)
2bda: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
2bde: 56c0                   sne %d0
2be0: 4400                   negb %d0
2be2: c600                   andb %d0,%d3
2be4: 6700 000e              beqw 0x2bf4
2be8: 102a 0001              moveb %a2@(1),%d0
2bec: 4880                   extw %d0
2bee: 5340                   subqw #1,%d0
2bf0: 1540 0001              moveb %d0,%a2@(1)
2bf4: 4a2e fffb              tstb %fp@(-5)
2bf8: 6700 000a              beqw 0x2c04
2bfc: 3f3c 0001              movew #1,%sp@-
2c00: 4ead 05aa              jsr %a5@(1450)   ; JT[177] -> CODE11:0b12
2c04: 6000 0014              braw 0x2c1a
2c08: 4a2d a303              tstb %a5@(-23805)
2c0c: 6700 000c              beqw 0x2c1a
2c10: 302d a2fa              movew %a5@(-23814),%d0
2c14: 5340                   subqw #1,%d0
2c16: 3b40 a2fa              movew %d0,%a5@(-23814)
2c1a: 4a6d a2f8              tstw %a5@(-23816)
2c1e: 57c0                   seq %d0
2c20: 4400                   negb %d0
2c22: c02d a302              andb %a5@(-23806),%d0
2c26: 6700 00d2              beqw 0x2cfa
2c2a: 45ed a520              lea %a5@(-23264),%a2
2c2e: 3f2a 001c              movew %a2@(28),%sp@-
2c32: 3f2a 001a              movew %a2@(26),%sp@-
2c36: 4ead 024a              jsr %a5@(586)   ; JT[69] -> CODE6:0374
2c3a: 3f3c 0002              movew #2,%sp@-
2c3e: 1f2e fffe              moveb %fp@(-2),%sp@-
2c42: 1f2e fffc              moveb %fp@(-4),%sp@-
2c46: 4ead 05e2              jsr %a5@(1506)   ; JT[184] -> CODE11:220e
2c4a: 0c2a 0003 0003         cmpib #3,%a2@(3)
2c50: 6600 0008              bnew 0x2c5a
2c54: 157c 0001 0003         moveb #1,%a2@(3)
2c5a: 3f3c 0002              movew #2,%sp@-
2c5e: 1f2e fffe              moveb %fp@(-2),%sp@-
2c62: 1f2e fffc              moveb %fp@(-4),%sp@-
2c66: 4ead 05e2              jsr %a5@(1506)   ; JT[184] -> CODE11:220e
2c6a: 102a 0003              moveb %a2@(3),%d0
2c6e: 4880                   extw %d0
2c70: 3f00                   movew %d0,%sp@-
2c72: 486e ff52              pea %fp@(-174)
2c76: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
2c7a: 486e ff52              pea %fp@(-174)
2c7e: 3f3c 0001              movew #1,%sp@-
2c82: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
2c86: 486e ff52              pea %fp@(-174)
2c8a: 3f3c 0003              movew #3,%sp@-
2c8e: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
2c92: 486e ff52              pea %fp@(-174)
2c96: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
2c9a: 56c0                   sne %d0
2c9c: 4400                   negb %d0
2c9e: 122a 0001              moveb %a2@(1),%d1
2ca2: 4881                   extw %d1
2ca4: 3f01                   movew %d1,%sp@-
2ca6: 486e ff32              pea %fp@(-206)
2caa: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
2cae: 486e ff32              pea %fp@(-206)
2cb2: 3f3c 0001              movew #1,%sp@-
2cb6: 2600                   movel %d0,%d3
2cb8: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
2cbc: 486e ff32              pea %fp@(-206)
2cc0: 3f3c 0003              movew #3,%sp@-
2cc4: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
2cc8: 486e ff32              pea %fp@(-206)
2ccc: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
2cd0: 56c0                   sne %d0
2cd2: 4400                   negb %d0
2cd4: c600                   andb %d0,%d3
2cd6: 6700 000e              beqw 0x2ce6
2cda: 102a 0001              moveb %a2@(1),%d0
2cde: 4880                   extw %d0
2ce0: 5340                   subqw #1,%d0
2ce2: 1540 0001              moveb %d0,%a2@(1)
2ce6: 4a2e fffa              tstb %fp@(-6)
2cea: 6700 000a              beqw 0x2cf6
2cee: 3f3c 0002              movew #2,%sp@-
2cf2: 4ead 05aa              jsr %a5@(1450)   ; JT[177] -> CODE11:0b12
2cf6: 6000 0014              braw 0x2d0c
2cfa: 4a2d a302              tstb %a5@(-23806)
2cfe: 6700 000c              beqw 0x2d0c
2d02: 302d a2f8              movew %a5@(-23816),%d0
2d06: 5340                   subqw #1,%d0
2d08: 3b40 a2f8              movew %d0,%a5@(-23816)
2d0c: 4cdf 0408              moveml %sp@+,%d3/%a2
2d10: 4e5e                   unlk %fp
2d12: 4e75                   rts