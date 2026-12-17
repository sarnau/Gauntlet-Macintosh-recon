; CODE 10  size 11192  MacsBug names: 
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
0024: 41ed fa32              lea %a5@(-1486),%a0
0028: 1230 0000              moveb %a0@(0,%d0:w),%d1
002c: 4881                   extw %d1
002e: 3f01                   movew %d1,%sp@-
0030: 486e ffe0              pea %fp@(-32)
0034: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
0038: 486e ffe0              pea %fp@(-32)
003c: 3f3c 000b              movew #11,%sp@-
0040: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
0044: 486e ffe0              pea %fp@(-32)
0048: 3f3c 000c              movew #12,%sp@-
004c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
0050: 486e ffe0              pea %fp@(-32)
0054: 3f3c 000f              movew #15,%sp@-
0058: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
005c: 486e ffe0              pea %fp@(-32)
0060: 3f3c 000d              movew #13,%sp@-
0064: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
0068: 486e ffe0              pea %fp@(-32)
006c: 3f3c 0010              movew #16,%sp@-
0070: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
0074: 486e ffe0              pea %fp@(-32)
0078: 3f3c 0012              movew #18,%sp@-
007c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
0080: 486e ffe0              pea %fp@(-32)
0084: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
0088: 6700 0094              beqw 0x11e
008c: 3f2e 000e              movew %fp@(14),%sp@-
0090: 3f2e 000c              movew %fp@(12),%sp@-
0094: 4ead 044a              jsr %a5@(1098)   ; JT[133] -> CODE7:15b2
0098: 302e 000e              movew %fp@(14),%d0
009c: e348                   lslw #1,%d0
009e: 41ed ae10              lea %a5@(-20976),%a0
00a2: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
00a6: 302e 000c              movew %fp@(12),%d0
00aa: e348                   lslw #1,%d0
00ac: 41ed ae10              lea %a5@(-20976),%a0
00b0: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
00b4: 4267                   clrw %sp@-
00b6: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
00ba: 302e 000e              movew %fp@(14),%d0
00be: 5240                   addqw #1,%d0
00c0: 0240 001f              andiw #31,%d0
00c4: 3f00                   movew %d0,%sp@-
00c6: 3f2e 000c              movew %fp@(12),%sp@-
00ca: 2f2e 0008              movel %fp@(8),%sp@-
00ce: 4ead 059a              jsr %a5@(1434)   ; JT[175] -> CODE10:0014
00d2: 302e 000e              movew %fp@(14),%d0
00d6: 5340                   subqw #1,%d0
00d8: 0240 001f              andiw #31,%d0
00dc: 3f00                   movew %d0,%sp@-
00de: 3f2e 000c              movew %fp@(12),%sp@-
00e2: 2f2e 0008              movel %fp@(8),%sp@-
00e6: 4ead 059a              jsr %a5@(1434)   ; JT[175] -> CODE10:0014
00ea: 3f2e 000e              movew %fp@(14),%sp@-
00ee: 302e 000c              movew %fp@(12),%d0
00f2: 5240                   addqw #1,%d0
00f4: 0240 001f              andiw #31,%d0
00f8: 3f00                   movew %d0,%sp@-
00fa: 2f2e 0008              movel %fp@(8),%sp@-
00fe: 4ead 059a              jsr %a5@(1434)   ; JT[175] -> CODE10:0014
0102: 3f2e 000e              movew %fp@(14),%sp@-
0106: 302e 000c              movew %fp@(12),%d0
010a: 5340                   subqw #1,%d0
010c: 0240 001f              andiw #31,%d0
0110: 3f00                   movew %d0,%sp@-
0112: 2f2e 0008              movel %fp@(8),%sp@-
0116: 4ead 059a              jsr %a5@(1434)   ; JT[175] -> CODE10:0014
011a: 6000 006c              braw 0x188
011e: 302e 000e              movew %fp@(14),%d0
0122: eb48                   lslw #5,%d0
0124: 322e 000c              movew %fp@(12),%d1
0128: d041                   addw %d1,%d0
012a: 41ed fa32              lea %a5@(-1486),%a0
012e: 1230 0000              moveb %a0@(0,%d0:w),%d1
0132: 4881                   extw %d1
0134: 3f01                   movew %d1,%sp@-
0136: 486e ffe0              pea %fp@(-32)
013a: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
013e: 486e ffe0              pea %fp@(-32)
0142: 3f3c 000b              movew #11,%sp@-
0146: 3f3c 0015              movew #21,%sp@-
014a: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
014e: 486e ffe0              pea %fp@(-32)
0152: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
0156: 6700 0030              beqw 0x188
015a: 3f2e 000e              movew %fp@(14),%sp@-
015e: 3f2e 000c              movew %fp@(12),%sp@-
0162: 4ead 044a              jsr %a5@(1098)   ; JT[133] -> CODE7:15b2
0166: 302e 000e              movew %fp@(14),%d0
016a: e348                   lslw #1,%d0
016c: 41ed ae10              lea %a5@(-20976),%a0
0170: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0174: 302e 000c              movew %fp@(12),%d0
0178: e348                   lslw #1,%d0
017a: 41ed ae10              lea %a5@(-20976),%a0
017e: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0182: 4267                   clrw %sp@-
0184: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
0188: 4e5e                   unlk %fp
018a: 205f                   moveal %sp@+,%a0
018c: 508f                   addql #8,%sp
018e: 4ed0                   jmp %a0@
0190: 0000 0000              orib #0,%d0

; ===== entry JT[174] A5+1426 =====
0194: 4e56 ffe0              linkw %fp,#-32
0198: 302e 000c              movew %fp@(12),%d0
019c: c1fc 0026              mulsw #38,%d0
01a0: 41ed a3ee              lea %a5@(-23570),%a0
01a4: 0c70 0001 0000         cmpiw #1,%a0@(0,%d0:w)
01aa: 6c00 0006              bgew 0x1b2
01ae: 6000 00a8              braw 0x258
01b2: 3f3c 0006              movew #6,%sp@-
01b6: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
01ba: 1f3c 0007              moveb #7,%sp@-
01be: 302e 000c              movew %fp@(12),%d0
01c2: c1fc 0026              mulsw #38,%d0
01c6: 41ed a3ee              lea %a5@(-23570),%a0
01ca: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
01ce: 3f2e 000c              movew %fp@(12),%sp@-
01d2: 4ead 0292              jsr %a5@(658)   ; JT[78] -> CODE5:0e9c
01d6: 302e 000c              movew %fp@(12),%d0
01da: c1fc 0026              mulsw #38,%d0
01de: 322e 000c              movew %fp@(12),%d1
01e2: c3fc 0026              mulsw #38,%d1
01e6: 41ed a3ee              lea %a5@(-23570),%a0
01ea: 3430 1000              movew %a0@(0,%d1:w),%d2
01ee: 5342                   subqw #1,%d2
01f0: 43ed a3ee              lea %a5@(-23570),%a1
01f4: 3382 0000              movew %d2,%a1@(0,%d0:w)
01f8: 302e 000a              movew %fp@(10),%d0
01fc: eb48                   lslw #5,%d0
01fe: 322e 0008              movew %fp@(8),%d1
0202: d041                   addw %d1,%d0
0204: 41ed fa32              lea %a5@(-1486),%a0
0208: 1230 0000              moveb %a0@(0,%d0:w),%d1
020c: 4881                   extw %d1
020e: 3f01                   movew %d1,%sp@-
0210: 486e ffe0              pea %fp@(-32)
0214: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
0218: 486e ffe0              pea %fp@(-32)
021c: 3f3c 000b              movew #11,%sp@-
0220: 3f3c 0015              movew #21,%sp@-
0224: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
0228: 486e ffe0              pea %fp@(-32)
022c: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
0230: 6700 0018              beqw 0x24a
0234: 302e 000a              movew %fp@(10),%d0
0238: eb48                   lslw #5,%d0
023a: 322e 0008              movew %fp@(8),%d1
023e: d041                   addw %d1,%d0
0240: 43ed fa32              lea %a5@(-1486),%a1
0244: 13bc 000b 0000         moveb #11,%a1@(0,%d0:w)
024a: 3f2e 000a              movew %fp@(10),%sp@-
024e: 3f2e 0008              movew %fp@(8),%sp@-
0252: 2f0e                   movel %fp,%sp@-
0254: 4ead 059a              jsr %a5@(1434)   ; JT[175] -> CODE10:0014
0258: 4e5e                   unlk %fp
025a: 205f                   moveal %sp@+,%a0
025c: 5c8f                   addql #6,%sp
025e: 4ed0                   jmp %a0@
0260: 0000 0000              orib #0,%d0

; ===== entry JT[171] A5+1402 =====
0264: 4e56 fffc              linkw %fp,#-4
0268: 3f3c 0006              movew #6,%sp@-
026c: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
0270: 2f07                   movel %d7,%sp@-
0272: 7000                   moveq #0,%d0
0274: 7e1f                   moveq #31,%d7
0276: 9e40                   subw %d0,%d7
0278: 6d00 0118              bltw 0x392
027c: 3d40 fffe              movew %d0,%fp@(-2)
0280: 2f07                   movel %d7,%sp@-
0282: 7000                   moveq #0,%d0
0284: 7e1f                   moveq #31,%d7
0286: 9e40                   subw %d0,%d7
0288: 6d00 00fe              bltw 0x388
028c: 3d40 fffc              movew %d0,%fp@(-4)
0290: 302e fffe              movew %fp@(-2),%d0
0294: e348                   lslw #1,%d0
0296: 41ed ae10              lea %a5@(-20976),%a0
029a: 3230 0000              movew %a0@(0,%d0:w),%d1
029e: c3fc 0060              mulsw #96,%d1
02a2: 302e fffc              movew %fp@(-4),%d0
02a6: e348                   lslw #1,%d0
02a8: 41ed ae10              lea %a5@(-20976),%a0
02ac: 3430 0000              movew %a0@(0,%d0:w),%d2
02b0: d242                   addw %d2,%d1
02b2: 7000                   moveq #0,%d0
02b4: 41ed d632              lea %a5@(-10702),%a0
02b8: 1030 1000              moveb %a0@(0,%d1:w),%d0
02bc: 0c40 00fa              cmpiw #250,%d0
02c0: 6600 0034              bnew 0x2f6
02c4: 3f2e fffe              movew %fp@(-2),%sp@-
02c8: 3f2e fffc              movew %fp@(-4),%sp@-
02cc: 4ead 044a              jsr %a5@(1098)   ; JT[133] -> CODE7:15b2
02d0: 302e fffe              movew %fp@(-2),%d0
02d4: e348                   lslw #1,%d0
02d6: 41ed ae10              lea %a5@(-20976),%a0
02da: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
02de: 302e fffc              movew %fp@(-4),%d0
02e2: e348                   lslw #1,%d0
02e4: 41ed ae10              lea %a5@(-20976),%a0
02e8: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
02ec: 4267                   clrw %sp@-
02ee: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
02f2: 6000 008c              braw 0x380
02f6: 0c40 0007              cmpiw #7,%d0
02fa: 6600 0084              bnew 0x380
02fe: 3f2e fffe              movew %fp@(-2),%sp@-
0302: 3f2e fffc              movew %fp@(-4),%sp@-
0306: 4ead 044a              jsr %a5@(1098)   ; JT[133] -> CODE7:15b2
030a: 302e fffe              movew %fp@(-2),%d0
030e: e348                   lslw #1,%d0
0310: 41ed ae10              lea %a5@(-20976),%a0
0314: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0318: 302e fffc              movew %fp@(-4),%d0
031c: e348                   lslw #1,%d0
031e: 41ed ae10              lea %a5@(-20976),%a0
0322: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0326: 4267                   clrw %sp@-
0328: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
032c: 302e fffe              movew %fp@(-2),%d0
0330: 5240                   addqw #1,%d0
0332: 0240 001f              andiw #31,%d0
0336: e348                   lslw #1,%d0
0338: 41ed ae10              lea %a5@(-20976),%a0
033c: 3230 0000              movew %a0@(0,%d0:w),%d1
0340: 48c1                   extl %d1
0342: 2f01                   movel %d1,%sp@-
0344: 302e fffc              movew %fp@(-4),%d0
0348: e348                   lslw #1,%d0
034a: 41ed ae10              lea %a5@(-20976),%a0
034e: 3230 0000              movew %a0@(0,%d0:w),%d1
0352: 48c1                   extl %d1
0354: 2f01                   movel %d1,%sp@-
0356: 302e fffe              movew %fp@(-2),%d0
035a: 5240                   addqw #1,%d0
035c: 0240 001f              andiw #31,%d0
0360: eb48                   lslw #5,%d0
0362: 322e fffc              movew %fp@(-4),%d1
0366: d041                   addw %d1,%d0
0368: 41ed fa32              lea %a5@(-1486),%a0
036c: 1230 0000              moveb %a0@(0,%d0:w),%d1
0370: 4881                   extw %d1
0372: e549                   lslw #2,%d1
0374: 41ed a9fa              lea %a5@(-22022),%a0
0378: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
037c: 4ead 01fa              jsr %a5@(506)   ; JT[59] -> CODE3:0014
0380: 526e fffc              addqw #1,%fp@(-4)
0384: 51cf ff0a              dbf %d7,0x290
0388: 2e1f                   movel %sp@+,%d7
038a: 526e fffe              addqw #1,%fp@(-2)
038e: 51cf fef0              dbf %d7,0x280
0392: 2e1f                   movel %sp@+,%d7
0394: 4e5e                   unlk %fp
0396: 4e75                   rts
0398: 0000 0000              orib #0,%d0

; ===== entry JT[172] A5+1410 =====
039c: 4e56 ffdc              linkw %fp,#-36
03a0: 3f3c 0006              movew #6,%sp@-
03a4: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
03a8: 2f07                   movel %d7,%sp@-
03aa: 7000                   moveq #0,%d0
03ac: 7e1f                   moveq #31,%d7
03ae: 9e40                   subw %d0,%d7
03b0: 6d00 00ca              bltw 0x47c
03b4: 3d40 fffe              movew %d0,%fp@(-2)
03b8: 2f07                   movel %d7,%sp@-
03ba: 7000                   moveq #0,%d0
03bc: 7e1f                   moveq #31,%d7
03be: 9e40                   subw %d0,%d7
03c0: 6d00 00b0              bltw 0x472
03c4: 3d40 fffc              movew %d0,%fp@(-4)
03c8: 302e fffe              movew %fp@(-2),%d0
03cc: eb48                   lslw #5,%d0
03ce: 322e fffc              movew %fp@(-4),%d1
03d2: d041                   addw %d1,%d0
03d4: 41ed fa32              lea %a5@(-1486),%a0
03d8: 1230 0000              moveb %a0@(0,%d0:w),%d1
03dc: 4881                   extw %d1
03de: 3f01                   movew %d1,%sp@-
03e0: 486e ffdc              pea %fp@(-36)
03e4: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
03e8: 486e ffdc              pea %fp@(-36)
03ec: 3f3c 0016              movew #22,%sp@-
03f0: 3f3c 0038              movew #56,%sp@-
03f4: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
03f8: 486e ffdc              pea %fp@(-36)
03fc: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
0400: 6700 0068              beqw 0x46a
0404: 302e fffe              movew %fp@(-2),%d0
0408: e348                   lslw #1,%d0
040a: 41ed ae10              lea %a5@(-20976),%a0
040e: 3230 0000              movew %a0@(0,%d0:w),%d1
0412: 48c1                   extl %d1
0414: 2f01                   movel %d1,%sp@-
0416: 302e fffc              movew %fp@(-4),%d0
041a: e348                   lslw #1,%d0
041c: 41ed ae10              lea %a5@(-20976),%a0
0420: 3230 0000              movew %a0@(0,%d0:w),%d1
0424: 48c1                   extl %d1
0426: 2f01                   movel %d1,%sp@-
0428: 2f2d aade              movel %a5@(-21794),%sp@-
042c: 4ead 01fa              jsr %a5@(506)   ; JT[59] -> CODE3:0014
0430: 302e fffe              movew %fp@(-2),%d0
0434: eb48                   lslw #5,%d0
0436: 322e fffc              movew %fp@(-4),%d1
043a: d041                   addw %d1,%d0
043c: 43ed fa32              lea %a5@(-1486),%a1
0440: 13bc 0039 0000         moveb #57,%a1@(0,%d0:w)
0446: 302e fffe              movew %fp@(-2),%d0
044a: e348                   lslw #1,%d0
044c: 41ed ae10              lea %a5@(-20976),%a0
0450: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0454: 302e fffc              movew %fp@(-4),%d0
0458: e348                   lslw #1,%d0
045a: 41ed ae10              lea %a5@(-20976),%a0
045e: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0462: 3f3c 00fb              movew #251,%sp@-
0466: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
046a: 526e fffc              addqw #1,%fp@(-4)
046e: 51cf ff58              dbf %d7,0x3c8
0472: 2e1f                   movel %sp@+,%d7
0474: 526e fffe              addqw #1,%fp@(-2)
0478: 51cf ff3e              dbf %d7,0x3b8
047c: 2e1f                   movel %sp@+,%d7
047e: 4e5e                   unlk %fp
0480: 4e75                   rts
0482: 0000 0000              orib #0,%d0

; ===== entry JT[176] A5+1442 =====
0486: 4e56 ffda              linkw %fp,#-38
048a: 3f3c 0006              movew #6,%sp@-
048e: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
0492: 2f07                   movel %d7,%sp@-
0494: 7000                   moveq #0,%d0
0496: 7e1f                   moveq #31,%d7
0498: 9e40                   subw %d0,%d7
049a: 6d00 0490              bltw 0x92c
049e: 3d40 fffe              movew %d0,%fp@(-2)
04a2: 2f07                   movel %d7,%sp@-
04a4: 7000                   moveq #0,%d0
04a6: 7e1f                   moveq #31,%d7
04a8: 9e40                   subw %d0,%d7
04aa: 6d00 0476              bltw 0x922
04ae: 3d40 fffc              movew %d0,%fp@(-4)
04b2: 302e fffe              movew %fp@(-2),%d0
04b6: eb48                   lslw #5,%d0
04b8: 322e fffc              movew %fp@(-4),%d1
04bc: d041                   addw %d1,%d0
04be: 41ed fa32              lea %a5@(-1486),%a0
04c2: 1230 0000              moveb %a0@(0,%d0:w),%d1
04c6: 4881                   extw %d1
04c8: 3f01                   movew %d1,%sp@-
04ca: 486e ffda              pea %fp@(-38)
04ce: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
04d2: 486e ffda              pea %fp@(-38)
04d6: 3f3c 0008              movew #8,%sp@-
04da: 3f3c 000a              movew #10,%sp@-
04de: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
04e2: 486e ffda              pea %fp@(-38)
04e6: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
04ea: 6700 0034              beqw 0x520
04ee: 3f2e fffe              movew %fp@(-2),%sp@-
04f2: 3f2e fffc              movew %fp@(-4),%sp@-
04f6: 4ead 044a              jsr %a5@(1098)   ; JT[133] -> CODE7:15b2
04fa: 302e fffe              movew %fp@(-2),%d0
04fe: e348                   lslw #1,%d0
0500: 41ed ae10              lea %a5@(-20976),%a0
0504: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0508: 302e fffc              movew %fp@(-4),%d0
050c: e348                   lslw #1,%d0
050e: 41ed ae10              lea %a5@(-20976),%a0
0512: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0516: 4267                   clrw %sp@-
0518: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
051c: 6000 03fc              braw 0x91a
0520: 302e fffe              movew %fp@(-2),%d0
0524: eb48                   lslw #5,%d0
0526: 322e fffc              movew %fp@(-4),%d1
052a: d041                   addw %d1,%d0
052c: 41ed fa32              lea %a5@(-1486),%a0
0530: 1230 0000              moveb %a0@(0,%d0:w),%d1
0534: 4881                   extw %d1
0536: 3f01                   movew %d1,%sp@-
0538: 486e ffda              pea %fp@(-38)
053c: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
0540: 486e ffda              pea %fp@(-38)
0544: 3f3c 0029              movew #41,%sp@-
0548: 3f3c 0038              movew #56,%sp@-
054c: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
0550: 486e ffda              pea %fp@(-38)
0554: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
0558: 6700 03c0              beqw 0x91a
055c: 302e fffe              movew %fp@(-2),%d0
0560: eb48                   lslw #5,%d0
0562: 322e fffc              movew %fp@(-4),%d1
0566: d041                   addw %d1,%d0
0568: 41ed fa32              lea %a5@(-1486),%a0
056c: 1230 0000              moveb %a0@(0,%d0:w),%d1
0570: 4881                   extw %d1
0572: 0441 0029              subiw #41,%d1
0576: 3d41 fffa              movew %d1,%fp@(-6)
057a: 302e fffa              movew %fp@(-6),%d0
057e: 0240 0001              andiw #1,%d0
0582: 4a40                   tstw %d0
0584: 6f00 008e              blew 0x614
0588: 302e fffe              movew %fp@(-2),%d0
058c: eb48                   lslw #5,%d0
058e: 322e fffc              movew %fp@(-4),%d1
0592: 5341                   subqw #1,%d1
0594: 0241 001f              andiw #31,%d1
0598: d041                   addw %d1,%d0
059a: 322e fffe              movew %fp@(-2),%d1
059e: eb49                   lslw #5,%d1
05a0: 342e fffc              movew %fp@(-4),%d2
05a4: 5342                   subqw #1,%d2
05a6: 0242 001f              andiw #31,%d2
05aa: d242                   addw %d2,%d1
05ac: 41ed fa32              lea %a5@(-1486),%a0
05b0: 1430 1000              moveb %a0@(0,%d1:w),%d2
05b4: 4882                   extw %d2
05b6: 5942                   subqw #4,%d2
05b8: 43ed fa32              lea %a5@(-1486),%a1
05bc: 1382 0000              moveb %d2,%a1@(0,%d0:w)
05c0: 302e fffe              movew %fp@(-2),%d0
05c4: e348                   lslw #1,%d0
05c6: 41ed ae10              lea %a5@(-20976),%a0
05ca: 3230 0000              movew %a0@(0,%d0:w),%d1
05ce: 48c1                   extl %d1
05d0: 2f01                   movel %d1,%sp@-
05d2: 302e fffc              movew %fp@(-4),%d0
05d6: 5340                   subqw #1,%d0
05d8: 0240 001f              andiw #31,%d0
05dc: e348                   lslw #1,%d0
05de: 41ed ae10              lea %a5@(-20976),%a0
05e2: 3230 0000              movew %a0@(0,%d0:w),%d1
05e6: 48c1                   extl %d1
05e8: 2f01                   movel %d1,%sp@-
05ea: 302e fffe              movew %fp@(-2),%d0
05ee: eb48                   lslw #5,%d0
05f0: 322e fffc              movew %fp@(-4),%d1
05f4: 5341                   subqw #1,%d1
05f6: 0241 001f              andiw #31,%d1
05fa: d041                   addw %d1,%d0
05fc: 41ed fa32              lea %a5@(-1486),%a0
0600: 1230 0000              moveb %a0@(0,%d0:w),%d1
0604: 4881                   extw %d1
0606: e549                   lslw #2,%d1
0608: 41ed a9fa              lea %a5@(-22022),%a0
060c: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
0610: 4ead 01fa              jsr %a5@(506)   ; JT[59] -> CODE3:0014
0614: 302e fffa              movew %fp@(-6),%d0
0618: 0240 0002              andiw #2,%d0
061c: 4a40                   tstw %d0
061e: 6f00 008e              blew 0x6ae
0622: 302e fffe              movew %fp@(-2),%d0
0626: 5340                   subqw #1,%d0
0628: 0240 001f              andiw #31,%d0
062c: eb48                   lslw #5,%d0
062e: 322e fffc              movew %fp@(-4),%d1
0632: d041                   addw %d1,%d0
0634: 322e fffe              movew %fp@(-2),%d1
0638: 5341                   subqw #1,%d1
063a: 0241 001f              andiw #31,%d1
063e: eb49                   lslw #5,%d1
0640: 342e fffc              movew %fp@(-4),%d2
0644: d242                   addw %d2,%d1
0646: 41ed fa32              lea %a5@(-1486),%a0
064a: 1430 1000              moveb %a0@(0,%d1:w),%d2
064e: 4882                   extw %d2
0650: 5142                   subqw #8,%d2
0652: 43ed fa32              lea %a5@(-1486),%a1
0656: 1382 0000              moveb %d2,%a1@(0,%d0:w)
065a: 302e fffe              movew %fp@(-2),%d0
065e: 5340                   subqw #1,%d0
0660: 0240 001f              andiw #31,%d0
0664: e348                   lslw #1,%d0
0666: 41ed ae10              lea %a5@(-20976),%a0
066a: 3230 0000              movew %a0@(0,%d0:w),%d1
066e: 48c1                   extl %d1
0670: 2f01                   movel %d1,%sp@-
0672: 302e fffc              movew %fp@(-4),%d0
0676: e348                   lslw #1,%d0
0678: 41ed ae10              lea %a5@(-20976),%a0
067c: 3230 0000              movew %a0@(0,%d0:w),%d1
0680: 48c1                   extl %d1
0682: 2f01                   movel %d1,%sp@-
0684: 302e fffe              movew %fp@(-2),%d0
0688: 5340                   subqw #1,%d0
068a: 0240 001f              andiw #31,%d0
068e: eb48                   lslw #5,%d0
0690: 322e fffc              movew %fp@(-4),%d1
0694: d041                   addw %d1,%d0
0696: 41ed fa32              lea %a5@(-1486),%a0
069a: 1230 0000              moveb %a0@(0,%d0:w),%d1
069e: 4881                   extw %d1
06a0: e549                   lslw #2,%d1
06a2: 41ed a9fa              lea %a5@(-22022),%a0
06a6: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
06aa: 4ead 01fa              jsr %a5@(506)   ; JT[59] -> CODE3:0014
06ae: 302e fffa              movew %fp@(-6),%d0
06b2: 0240 0004              andiw #4,%d0
06b6: 4a40                   tstw %d0
06b8: 6f00 008e              blew 0x748
06bc: 302e fffe              movew %fp@(-2),%d0
06c0: eb48                   lslw #5,%d0
06c2: 322e fffc              movew %fp@(-4),%d1
06c6: 5241                   addqw #1,%d1
06c8: 0241 001f              andiw #31,%d1
06cc: d041                   addw %d1,%d0
06ce: 322e fffe              movew %fp@(-2),%d1
06d2: eb49                   lslw #5,%d1
06d4: 342e fffc              movew %fp@(-4),%d2
06d8: 5242                   addqw #1,%d2
06da: 0242 001f              andiw #31,%d2
06de: d242                   addw %d2,%d1
06e0: 41ed fa32              lea %a5@(-1486),%a0
06e4: 1430 1000              moveb %a0@(0,%d1:w),%d2
06e8: 4882                   extw %d2
06ea: 5342                   subqw #1,%d2
06ec: 43ed fa32              lea %a5@(-1486),%a1
06f0: 1382 0000              moveb %d2,%a1@(0,%d0:w)
06f4: 302e fffe              movew %fp@(-2),%d0
06f8: e348                   lslw #1,%d0
06fa: 41ed ae10              lea %a5@(-20976),%a0
06fe: 3230 0000              movew %a0@(0,%d0:w),%d1
0702: 48c1                   extl %d1
0704: 2f01                   movel %d1,%sp@-
0706: 302e fffc              movew %fp@(-4),%d0
070a: 5240                   addqw #1,%d0
070c: 0240 001f              andiw #31,%d0
0710: e348                   lslw #1,%d0
0712: 41ed ae10              lea %a5@(-20976),%a0
0716: 3230 0000              movew %a0@(0,%d0:w),%d1
071a: 48c1                   extl %d1
071c: 2f01                   movel %d1,%sp@-
071e: 302e fffe              movew %fp@(-2),%d0
0722: eb48                   lslw #5,%d0
0724: 322e fffc              movew %fp@(-4),%d1
0728: 5241                   addqw #1,%d1
072a: 0241 001f              andiw #31,%d1
072e: d041                   addw %d1,%d0
0730: 41ed fa32              lea %a5@(-1486),%a0
0734: 1230 0000              moveb %a0@(0,%d0:w),%d1
0738: 4881                   extw %d1
073a: e549                   lslw #2,%d1
073c: 41ed a9fa              lea %a5@(-22022),%a0
0740: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
0744: 4ead 01fa              jsr %a5@(506)   ; JT[59] -> CODE3:0014
0748: 302e fffa              movew %fp@(-6),%d0
074c: 0240 0008              andiw #8,%d0
0750: 4a40                   tstw %d0
0752: 6f00 008e              blew 0x7e2
0756: 302e fffe              movew %fp@(-2),%d0
075a: 5240                   addqw #1,%d0
075c: 0240 001f              andiw #31,%d0
0760: eb48                   lslw #5,%d0
0762: 322e fffc              movew %fp@(-4),%d1
0766: d041                   addw %d1,%d0
0768: 322e fffe              movew %fp@(-2),%d1
076c: 5241                   addqw #1,%d1
076e: 0241 001f              andiw #31,%d1
0772: eb49                   lslw #5,%d1
0774: 342e fffc              movew %fp@(-4),%d2
0778: d242                   addw %d2,%d1
077a: 41ed fa32              lea %a5@(-1486),%a0
077e: 1430 1000              moveb %a0@(0,%d1:w),%d2
0782: 4882                   extw %d2
0784: 5542                   subqw #2,%d2
0786: 43ed fa32              lea %a5@(-1486),%a1
078a: 1382 0000              moveb %d2,%a1@(0,%d0:w)
078e: 302e fffe              movew %fp@(-2),%d0
0792: 5240                   addqw #1,%d0
0794: 0240 001f              andiw #31,%d0
0798: e348                   lslw #1,%d0
079a: 41ed ae10              lea %a5@(-20976),%a0
079e: 3230 0000              movew %a0@(0,%d0:w),%d1
07a2: 48c1                   extl %d1
07a4: 2f01                   movel %d1,%sp@-
07a6: 302e fffc              movew %fp@(-4),%d0
07aa: e348                   lslw #1,%d0
07ac: 41ed ae10              lea %a5@(-20976),%a0
07b0: 3230 0000              movew %a0@(0,%d0:w),%d1
07b4: 48c1                   extl %d1
07b6: 2f01                   movel %d1,%sp@-
07b8: 302e fffe              movew %fp@(-2),%d0
07bc: 5240                   addqw #1,%d0
07be: 0240 001f              andiw #31,%d0
07c2: eb48                   lslw #5,%d0
07c4: 322e fffc              movew %fp@(-4),%d1
07c8: d041                   addw %d1,%d0
07ca: 41ed fa32              lea %a5@(-1486),%a0
07ce: 1230 0000              moveb %a0@(0,%d0:w),%d1
07d2: 4881                   extw %d1
07d4: e549                   lslw #2,%d1
07d6: 41ed a9fa              lea %a5@(-22022),%a0
07da: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
07de: 4ead 01fa              jsr %a5@(506)   ; JT[59] -> CODE3:0014
07e2: 3f2e fffe              movew %fp@(-2),%sp@-
07e6: 3f2e fffc              movew %fp@(-4),%sp@-
07ea: 4ead 044a              jsr %a5@(1098)   ; JT[133] -> CODE7:15b2
07ee: 302e fffe              movew %fp@(-2),%d0
07f2: e348                   lslw #1,%d0
07f4: 41ed ae10              lea %a5@(-20976),%a0
07f8: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
07fc: 302e fffc              movew %fp@(-4),%d0
0800: e348                   lslw #1,%d0
0802: 41ed ae10              lea %a5@(-20976),%a0
0806: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
080a: 4267                   clrw %sp@-
080c: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
0810: 302e fffe              movew %fp@(-2),%d0
0814: eb48                   lslw #5,%d0
0816: 322e fffc              movew %fp@(-4),%d1
081a: 5341                   subqw #1,%d1
081c: 0241 001f              andiw #31,%d1
0820: d041                   addw %d1,%d0
0822: 41ed fa32              lea %a5@(-1486),%a0
0826: 1230 0000              moveb %a0@(0,%d0:w),%d1
082a: 4881                   extw %d1
082c: 3f01                   movew %d1,%sp@-
082e: 486e ffda              pea %fp@(-38)
0832: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
0836: 486e ffda              pea %fp@(-38)
083a: 4267                   clrw %sp@-
083c: 3f3c 0007              movew #7,%sp@-
0840: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
0844: 486e ffda              pea %fp@(-38)
0848: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
084c: 6700 0016              beqw 0x864
0850: 3f2e fffe              movew %fp@(-2),%sp@-
0854: 302e fffc              movew %fp@(-4),%d0
0858: 5340                   subqw #1,%d0
085a: 0240 001f              andiw #31,%d0
085e: 3f00                   movew %d0,%sp@-
0860: 4ead 044a              jsr %a5@(1098)   ; JT[133] -> CODE7:15b2
0864: 302e fffe              movew %fp@(-2),%d0
0868: 5240                   addqw #1,%d0
086a: 0240 001f              andiw #31,%d0
086e: eb48                   lslw #5,%d0
0870: 322e fffc              movew %fp@(-4),%d1
0874: 5341                   subqw #1,%d1
0876: 0241 001f              andiw #31,%d1
087a: d041                   addw %d1,%d0
087c: 41ed fa32              lea %a5@(-1486),%a0
0880: 1230 0000              moveb %a0@(0,%d0:w),%d1
0884: 4881                   extw %d1
0886: 3f01                   movew %d1,%sp@-
0888: 486e ffda              pea %fp@(-38)
088c: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
0890: 486e ffda              pea %fp@(-38)
0894: 4267                   clrw %sp@-
0896: 3f3c 0007              movew #7,%sp@-
089a: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
089e: 486e ffda              pea %fp@(-38)
08a2: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
08a6: 6700 001e              beqw 0x8c6
08aa: 302e fffe              movew %fp@(-2),%d0
08ae: 5240                   addqw #1,%d0
08b0: 0240 001f              andiw #31,%d0
08b4: 3f00                   movew %d0,%sp@-
08b6: 302e fffc              movew %fp@(-4),%d0
08ba: 5340                   subqw #1,%d0
08bc: 0240 001f              andiw #31,%d0
08c0: 3f00                   movew %d0,%sp@-
08c2: 4ead 044a              jsr %a5@(1098)   ; JT[133] -> CODE7:15b2
08c6: 302e fffe              movew %fp@(-2),%d0
08ca: 5240                   addqw #1,%d0
08cc: 0240 001f              andiw #31,%d0
08d0: eb48                   lslw #5,%d0
08d2: 322e fffc              movew %fp@(-4),%d1
08d6: d041                   addw %d1,%d0
08d8: 41ed fa32              lea %a5@(-1486),%a0
08dc: 1230 0000              moveb %a0@(0,%d0:w),%d1
08e0: 4881                   extw %d1
08e2: 3f01                   movew %d1,%sp@-
08e4: 486e ffda              pea %fp@(-38)
08e8: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
08ec: 486e ffda              pea %fp@(-38)
08f0: 4267                   clrw %sp@-
08f2: 3f3c 0007              movew #7,%sp@-
08f6: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
08fa: 486e ffda              pea %fp@(-38)
08fe: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
0902: 6700 0016              beqw 0x91a
0906: 302e fffe              movew %fp@(-2),%d0
090a: 5240                   addqw #1,%d0
090c: 0240 001f              andiw #31,%d0
0910: 3f00                   movew %d0,%sp@-
0912: 3f2e fffc              movew %fp@(-4),%sp@-
0916: 4ead 044a              jsr %a5@(1098)   ; JT[133] -> CODE7:15b2
091a: 526e fffc              addqw #1,%fp@(-4)
091e: 51cf fb92              dbf %d7,0x4b2
0922: 2e1f                   movel %sp@+,%d7
0924: 526e fffe              addqw #1,%fp@(-2)
0928: 51cf fb78              dbf %d7,0x4a2
092c: 2e1f                   movel %sp@+,%d7
092e: 4e5e                   unlk %fp
0930: 4e75                   rts

; ===== entry JT[170] A5+1394 =====
0932: 4e56 ffd4              linkw %fp,#-44
0936: 48e7 0020              moveml %a2,%sp@-
093a: 3f3c 0002              movew #2,%sp@-
093e: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
0942: 302d ab08              movew %a5@(-21752),%d0
0946: e348                   lslw #1,%d0
0948: 41ed ad50              lea %a5@(-21168),%a0
094c: 3d70 0000 fffe         movew %a0@(0,%d0:w),%fp@(-2)
0952: 302d ab06              movew %a5@(-21754),%d0
0956: e348                   lslw #1,%d0
0958: 41ed ad50              lea %a5@(-21168),%a0
095c: 3d70 0000 fffc         movew %a0@(0,%d0:w),%fp@(-4)
0962: 2f07                   movel %d7,%sp@-
0964: 302e fffc              movew %fp@(-4),%d0
0968: 0640 000e              addiw #14,%d0
096c: 322e fffc              movew %fp@(-4),%d1
0970: 3e00                   movew %d0,%d7
0972: 9e41                   subw %d1,%d7
0974: 6d00 01d6              bltw 0xb4c
0978: 3d41 fff8              movew %d1,%fp@(-8)
097c: 2f07                   movel %d7,%sp@-
097e: 302e fffe              movew %fp@(-2),%d0
0982: 0640 000e              addiw #14,%d0
0986: 322e fffe              movew %fp@(-2),%d1
098a: 3e00                   movew %d0,%d7
098c: 9e41                   subw %d1,%d7
098e: 6d00 01b2              bltw 0xb42
0992: 3d41 fffa              movew %d1,%fp@(-6)
0996: 302e fffa              movew %fp@(-6),%d0
099a: 0240 001f              andiw #31,%d0
099e: e348                   lslw #1,%d0
09a0: 41ed ae10              lea %a5@(-20976),%a0
09a4: 3230 0000              movew %a0@(0,%d0:w),%d1
09a8: 5241                   addqw #1,%d1
09aa: c3fc 0060              mulsw #96,%d1
09ae: 302e fff8              movew %fp@(-8),%d0
09b2: 0240 001f              andiw #31,%d0
09b6: e348                   lslw #1,%d0
09b8: 41ed ae10              lea %a5@(-20976),%a0
09bc: 3430 0000              movew %a0@(0,%d0:w),%d2
09c0: 5242                   addqw #1,%d2
09c2: d242                   addw %d2,%d1
09c4: 7000                   moveq #0,%d0
09c6: 41ed d632              lea %a5@(-10702),%a0
09ca: 1030 1000              moveb %a0@(0,%d1:w),%d0
09ce: 3d40 fff4              movew %d0,%fp@(-12)
09d2: 3f2e fff4              movew %fp@(-12),%sp@-
09d6: 486e ffd4              pea %fp@(-44)
09da: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
09de: 486e ffd4              pea %fp@(-44)
09e2: 3f3c 0020              movew #32,%sp@-
09e6: 3f3c 00e0              movew #224,%sp@-
09ea: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
09ee: 486e ffd4              pea %fp@(-44)
09f2: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
09f6: 6700 00aa              beqw 0xaa2
09fa: 2f07                   movel %d7,%sp@-
09fc: 7001                   moveq #1,%d0
09fe: 3e2e 0008              movew %fp@(8),%d7
0a02: 9e40                   subw %d0,%d7
0a04: 6d00 009a              bltw 0xaa0
0a08: 3d40 fff6              movew %d0,%fp@(-10)
0a0c: 302e fff4              movew %fp@(-12),%d0
0a10: c1fc 000e              mulsw #14,%d0
0a14: 45ed b0de              lea %a5@(-20258),%a2
0a18: 45f2 0000              lea %a2@(0,%d0:w),%a2
0a1c: 0c12 0006              cmpib #6,%a2@
0a20: 6600 0034              bnew 0xa56
0a24: 3f2e fff4              movew %fp@(-12),%sp@-
0a28: 4ead 0462              jsr %a5@(1122)   ; JT[136] -> CODE7:1834
0a2c: 302e 000a              movew %fp@(10),%d0
0a30: c1fc 0026              mulsw #38,%d0
0a34: 322e 000a              movew %fp@(10),%d1
0a38: c3fc 0026              mulsw #38,%d1
0a3c: 41ed a3fa              lea %a5@(-23558),%a0
0a40: 2430 1000              movel %a0@(0,%d1:w),%d2
0a44: 0682 0000 03e8         addil #1000,%d2
0a4a: 43ed a3fa              lea %a5@(-23558),%a1
0a4e: 2382 0000              movel %d2,%a1@(0,%d0:w)
0a52: 6000 0044              braw 0xa98
0a56: 302a 0002              movew %a2@(2),%d0
0a5a: 5340                   subqw #1,%d0
0a5c: 3540 0002              movew %d0,%a2@(2)
0a60: 0c6a 0001 0002         cmpiw #1,%a2@(2)
0a66: 6c00 000a              bgew 0xa72
0a6a: 3f2e fff4              movew %fp@(-12),%sp@-
0a6e: 4ead 0462              jsr %a5@(1122)   ; JT[136] -> CODE7:1834
0a72: 302e 000a              movew %fp@(10),%d0
0a76: c1fc 0026              mulsw #38,%d0
0a7a: 322e 000a              movew %fp@(10),%d1
0a7e: c3fc 0026              mulsw #38,%d1
0a82: 41ed a3fa              lea %a5@(-23558),%a0
0a86: 2430 1000              movel %a0@(0,%d1:w),%d2
0a8a: 0682 0000 0019         addil #25,%d2
0a90: 43ed a3fa              lea %a5@(-23558),%a1
0a94: 2382 0000              movel %d2,%a1@(0,%d0:w)
0a98: 526e fff6              addqw #1,%fp@(-10)
0a9c: 51cf ff6e              dbf %d7,0xa0c
0aa0: 2e1f                   movel %sp@+,%d7
0aa2: 0c6e 0001 0008         cmpiw #1,%fp@(8)
0aa8: 6f00 0090              blew 0xb3a
0aac: 3f2e fff4              movew %fp@(-12),%sp@-
0ab0: 486e ffd4              pea %fp@(-44)
0ab4: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
0ab8: 486e ffd4              pea %fp@(-44)
0abc: 3f3c 0011              movew #17,%sp@-
0ac0: 3f3c 001f              movew #31,%sp@-
0ac4: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
0ac8: 486e ffd4              pea %fp@(-44)
0acc: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
0ad0: 6700 0068              beqw 0xb3a
0ad4: 2f07                   movel %d7,%sp@-
0ad6: 302e 0008              movew %fp@(8),%d0
0ada: 5340                   subqw #1,%d0
0adc: 7201                   moveq #1,%d1
0ade: 3e00                   movew %d0,%d7
0ae0: 9e41                   subw %d1,%d7
0ae2: 6d00 0054              bltw 0xb38
0ae6: 3d41 fff6              movew %d1,%fp@(-10)
0aea: 302e fffa              movew %fp@(-6),%d0
0aee: e348                   lslw #1,%d0
0af0: 41ed ae10              lea %a5@(-20976),%a0
0af4: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0af8: 302e fff8              movew %fp@(-8),%d0
0afc: e348                   lslw #1,%d0
0afe: 41ed ae10              lea %a5@(-20976),%a0
0b02: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0b06: 4ead 045a              jsr %a5@(1114)   ; JT[135] -> CODE7:171a
0b0a: 302e 000a              movew %fp@(10),%d0
0b0e: c1fc 0026              mulsw #38,%d0
0b12: 322e 000a              movew %fp@(10),%d1
0b16: c3fc 0026              mulsw #38,%d1
0b1a: 41ed a3fa              lea %a5@(-23558),%a0
0b1e: 2430 1000              movel %a0@(0,%d1:w),%d2
0b22: 0682 0000 000a         addil #10,%d2
0b28: 43ed a3fa              lea %a5@(-23558),%a1
0b2c: 2382 0000              movel %d2,%a1@(0,%d0:w)
0b30: 526e fff6              addqw #1,%fp@(-10)
0b34: 51cf ffb4              dbf %d7,0xaea
0b38: 2e1f                   movel %sp@+,%d7
0b3a: 526e fffa              addqw #1,%fp@(-6)
0b3e: 51cf fe56              dbf %d7,0x996
0b42: 2e1f                   movel %sp@+,%d7
0b44: 526e fff8              addqw #1,%fp@(-8)
0b48: 51cf fe32              dbf %d7,0x97c
0b4c: 2e1f                   movel %sp@+,%d7
0b4e: 4ead 023a              jsr %a5@(570)   ; JT[67] -> CODE5:0536
0b52: 3b7c 0180 a1f6         movew #384,%a5@(-24074)
0b58: 4cdf 0400              moveml %sp@+,%a2
0b5c: 4e5e                   unlk %fp
0b5e: 2e9f                   movel %sp@+,%sp@
0b60: 4e75                   rts
0b62: 0000 0000              orib #0,%d0

; ===== entry JT[177] A5+1450 =====
0b66: 4e56 0000              linkw %fp,#0
0b6a: 302e 0008              movew %fp@(8),%d0
0b6e: c1fc 0026              mulsw #38,%d0
0b72: 41ed a3f0              lea %a5@(-23568),%a0
0b76: 4a70 0000              tstw %a0@(0,%d0:w)
0b7a: 6e00 0006              bgtw 0xb82
0b7e: 6000 0058              braw 0xbd8
0b82: 3f2e 0008              movew %fp@(8),%sp@-
0b86: 302e 0008              movew %fp@(8),%d0
0b8a: c1fc 0026              mulsw #38,%d0
0b8e: 41ed a3e4              lea %a5@(-23580),%a0
0b92: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0b96: 4ead 0572              jsr %a5@(1394)   ; JT[170] -> CODE10:0932
0b9a: 1f3c 000a              moveb #10,%sp@-
0b9e: 302e 0008              movew %fp@(8),%d0
0ba2: c1fc 0026              mulsw #38,%d0
0ba6: 41ed a3f0              lea %a5@(-23568),%a0
0baa: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0bae: 3f2e 0008              movew %fp@(8),%sp@-
0bb2: 4ead 0292              jsr %a5@(658)   ; JT[78] -> CODE5:0e9c
0bb6: 302e 0008              movew %fp@(8),%d0
0bba: c1fc 0026              mulsw #38,%d0
0bbe: 322e 0008              movew %fp@(8),%d1
0bc2: c3fc 0026              mulsw #38,%d1
0bc6: 41ed a3f0              lea %a5@(-23568),%a0
0bca: 3430 1000              movew %a0@(0,%d1:w),%d2
0bce: 5342                   subqw #1,%d2
0bd0: 43ed a3f0              lea %a5@(-23568),%a1
0bd4: 3382 0000              movew %d2,%a1@(0,%d0:w)
0bd8: 4e5e                   unlk %fp
0bda: 205f                   moveal %sp@+,%a0
0bdc: 548f                   addql #2,%sp
0bde: 4ed0                   jmp %a0@
0be0: 0000 0000              orib #0,%d0
0be4: 4e56 ffde              linkw %fp,#-34
0be8: 426e 000e              clrw %fp@(14)
0bec: 102e 0008              moveb %fp@(8),%d0
0bf0: 4880                   extw %d0
0bf2: c1fc 000c              mulsw #12,%d0
0bf6: 322e 000c              movew %fp@(12),%d1
0bfa: 41ed ae6e              lea %a5@(-20882),%a0
0bfe: d270 0000              addw %a0@(0,%d0:w),%d1
0c02: e349                   lslw #1,%d1
0c04: 41ed abce              lea %a5@(-21554),%a0
0c08: 3030 1000              movew %a0@(0,%d1:w),%d0
0c0c: c1fc 0060              mulsw #96,%d0
0c10: 122e 0008              moveb %fp@(8),%d1
0c14: 4881                   extw %d1
0c16: c3fc 000c              mulsw #12,%d1
0c1a: 342e 000a              movew %fp@(10),%d2
0c1e: 41ed ae6c              lea %a5@(-20884),%a0
0c22: d470 1000              addw %a0@(0,%d1:w),%d2
0c26: e34a                   lslw #1,%d2
0c28: 41ed abce              lea %a5@(-21554),%a0
0c2c: 3230 2000              movew %a0@(0,%d2:w),%d1
0c30: d041                   addw %d1,%d0
0c32: 7200                   moveq #0,%d1
0c34: 41ed d632              lea %a5@(-10702),%a0
0c38: 1230 0000              moveb %a0@(0,%d0:w),%d1
0c3c: 3d41 fffe              movew %d1,%fp@(-2)
0c40: 3f2e fffe              movew %fp@(-2),%sp@-
0c44: 486e ffde              pea %fp@(-34)
0c48: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
0c4c: 486e ffde              pea %fp@(-34)
0c50: 3f3c 0020              movew #32,%sp@-
0c54: 3f3c 00e0              movew #224,%sp@-
0c58: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
0c5c: 486e ffde              pea %fp@(-34)
0c60: 3f3c 0011              movew #17,%sp@-
0c64: 3f3c 001f              movew #31,%sp@-
0c68: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
0c6c: 486e ffde              pea %fp@(-34)
0c70: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
0c74: 6700 0008              beqw 0xc7e
0c78: 3d6e fffe 000e         movew %fp@(-2),%fp@(14)
0c7e: 102e 0008              moveb %fp@(8),%d0
0c82: 4880                   extw %d0
0c84: c1fc 000c              mulsw #12,%d0
0c88: 322e 000c              movew %fp@(12),%d1
0c8c: 41ed ae72              lea %a5@(-20878),%a0
0c90: d270 0000              addw %a0@(0,%d0:w),%d1
0c94: e349                   lslw #1,%d1
0c96: 41ed abce              lea %a5@(-21554),%a0
0c9a: 3030 1000              movew %a0@(0,%d1:w),%d0
0c9e: c1fc 0060              mulsw #96,%d0
0ca2: 122e 0008              moveb %fp@(8),%d1
0ca6: 4881                   extw %d1
0ca8: c3fc 000c              mulsw #12,%d1
0cac: 342e 000a              movew %fp@(10),%d2
0cb0: 41ed ae70              lea %a5@(-20880),%a0
0cb4: d470 1000              addw %a0@(0,%d1:w),%d2
0cb8: e34a                   lslw #1,%d2
0cba: 41ed abce              lea %a5@(-21554),%a0
0cbe: 3230 2000              movew %a0@(0,%d2:w),%d1
0cc2: d041                   addw %d1,%d0
0cc4: 7200                   moveq #0,%d1
0cc6: 41ed d632              lea %a5@(-10702),%a0
0cca: 1230 0000              moveb %a0@(0,%d0:w),%d1
0cce: 3d41 fffe              movew %d1,%fp@(-2)
0cd2: 3f2e fffe              movew %fp@(-2),%sp@-
0cd6: 486e ffde              pea %fp@(-34)
0cda: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
0cde: 486e ffde              pea %fp@(-34)
0ce2: 3f3c 0020              movew #32,%sp@-
0ce6: 3f3c 00e0              movew #224,%sp@-
0cea: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
0cee: 486e ffde              pea %fp@(-34)
0cf2: 3f3c 0011              movew #17,%sp@-
0cf6: 3f3c 001f              movew #31,%sp@-
0cfa: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
0cfe: 486e ffde              pea %fp@(-34)
0d02: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
0d06: 6700 0008              beqw 0xd10
0d0a: 3d6e fffe 000e         movew %fp@(-2),%fp@(14)
0d10: 102e 0008              moveb %fp@(8),%d0
0d14: 4880                   extw %d0
0d16: c1fc 000c              mulsw #12,%d0
0d1a: 322e 000c              movew %fp@(12),%d1
0d1e: 41ed ae76              lea %a5@(-20874),%a0
0d22: d270 0000              addw %a0@(0,%d0:w),%d1
0d26: e349                   lslw #1,%d1
0d28: 41ed abce              lea %a5@(-21554),%a0
0d2c: 3030 1000              movew %a0@(0,%d1:w),%d0
0d30: c1fc 0060              mulsw #96,%d0
0d34: 122e 0008              moveb %fp@(8),%d1
0d38: 4881                   extw %d1
0d3a: c3fc 000c              mulsw #12,%d1
0d3e: 342e 000a              movew %fp@(10),%d2
0d42: 41ed ae74              lea %a5@(-20876),%a0
0d46: d470 1000              addw %a0@(0,%d1:w),%d2
0d4a: e34a                   lslw #1,%d2
0d4c: 41ed abce              lea %a5@(-21554),%a0
0d50: 3230 2000              movew %a0@(0,%d2:w),%d1
0d54: d041                   addw %d1,%d0
0d56: 7200                   moveq #0,%d1
0d58: 41ed d632              lea %a5@(-10702),%a0
0d5c: 1230 0000              moveb %a0@(0,%d0:w),%d1
0d60: 3d41 fffe              movew %d1,%fp@(-2)
0d64: 3f2e fffe              movew %fp@(-2),%sp@-
0d68: 486e ffde              pea %fp@(-34)
0d6c: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
0d70: 486e ffde              pea %fp@(-34)
0d74: 3f3c 0020              movew #32,%sp@-
0d78: 3f3c 00e0              movew #224,%sp@-
0d7c: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
0d80: 486e ffde              pea %fp@(-34)
0d84: 3f3c 0011              movew #17,%sp@-
0d88: 3f3c 001f              movew #31,%sp@-
0d8c: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
0d90: 486e ffde              pea %fp@(-34)
0d94: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
0d98: 6700 0008              beqw 0xda2
0d9c: 3d6e fffe 000e         movew %fp@(-2),%fp@(14)
0da2: 4e5e                   unlk %fp
0da4: 205f                   moveal %sp@+,%a0
0da6: 5c8f                   addql #6,%sp
0da8: 4ed0                   jmp %a0@

; ===== entry JT[178] A5+1458 =====
0daa: 4e56 ff7c              linkw %fp,#-132
0dae: 48e7 1000              moveml %d3,%sp@-
0db2: 206e 0008              moveal %fp@(8),%a0
0db6: 43ee ff80              lea %fp@(-128),%a1
0dba: 701f                   moveq #31,%d0
0dbc: 22d8                   movel %a0@+,%a1@+
0dbe: 51c8 fffc              dbf %d0,0xdbc
0dc2: 102e 0016              moveb %fp@(22),%d0
0dc6: 0c00 0002              cmpib #2,%d0
0dca: 6600 010a              bnew 0xed6
0dce: 558f                   subql #2,%sp
0dd0: 486e ff80              pea %fp@(-128)
0dd4: 2f3c 0000 0001         movel #1,%sp@-
0dda: a85d                   TRAP _BitTst
0ddc: 4a1f                   tstb %sp@+
0dde: 6700 000a              beqw 0xdea
0de2: 226e 0010              moveal %fp@(16),%a1
0de6: 12bc 0006              moveb #6,%a1@
0dea: 558f                   subql #2,%sp
0dec: 486e ff80              pea %fp@(-128)
0df0: 42a7                   clrl %sp@-
0df2: a85d                   TRAP _BitTst
0df4: 4a1f                   tstb %sp@+
0df6: 6700 000a              beqw 0xe02
0dfa: 226e 0010              moveal %fp@(16),%a1
0dfe: 12bc 0004              moveb #4,%a1@
0e02: 558f                   subql #2,%sp
0e04: 486e ff81              pea %fp@(-127)
0e08: 2f3c 0000 0007         movel #7,%sp@-
0e0e: a85d                   TRAP _BitTst
0e10: 4a1f                   tstb %sp@+
0e12: 6700 000a              beqw 0xe1e
0e16: 226e 0010              moveal %fp@(16),%a1
0e1a: 12bc 000c              moveb #12,%a1@
0e1e: 558f                   subql #2,%sp
0e20: 486e ff80              pea %fp@(-128)
0e24: 2f3c 0000 0007         movel #7,%sp@-
0e2a: a85d                   TRAP _BitTst
0e2c: 4a1f                   tstb %sp@+
0e2e: 6700 000a              beqw 0xe3a
0e32: 226e 0010              moveal %fp@(16),%a1
0e36: 12bc 0002              moveb #2,%a1@
0e3a: 558f                   subql #2,%sp
0e3c: 486e ff80              pea %fp@(-128)
0e40: 2f3c 0000 0005         movel #5,%sp@-
0e46: a85d                   TRAP _BitTst
0e48: 4a1f                   tstb %sp@+
0e4a: 6700 000a              beqw 0xe56
0e4e: 226e 0010              moveal %fp@(16),%a1
0e52: 12bc 0008              moveb #8,%a1@
0e56: 558f                   subql #2,%sp
0e58: 486e ff81              pea %fp@(-127)
0e5c: 2f3c 0000 0003         movel #3,%sp@-
0e62: a85d                   TRAP _BitTst
0e64: 4a1f                   tstb %sp@+
0e66: 6700 000a              beqw 0xe72
0e6a: 226e 0010              moveal %fp@(16),%a1
0e6e: 12bc 0003              moveb #3,%a1@
0e72: 558f                   subql #2,%sp
0e74: 486e ff81              pea %fp@(-127)
0e78: 2f3c 0000 0002         movel #2,%sp@-
0e7e: a85d                   TRAP _BitTst
0e80: 4a1f                   tstb %sp@+
0e82: 6700 000a              beqw 0xe8e
0e86: 226e 0010              moveal %fp@(16),%a1
0e8a: 12bc 0001              moveb #1,%a1@
0e8e: 558f                   subql #2,%sp
0e90: 486e ff81              pea %fp@(-127)
0e94: 2f3c 0000 0001         movel #1,%sp@-
0e9a: a85d                   TRAP _BitTst
0e9c: 4a1f                   tstb %sp@+
0e9e: 6700 000a              beqw 0xeaa
0ea2: 226e 0010              moveal %fp@(16),%a1
0ea6: 12bc 0009              moveb #9,%a1@
0eaa: 558f                   subql #2,%sp
0eac: 486e ff80              pea %fp@(-128)
0eb0: 2f3c 0000 0006         movel #6,%sp@-
0eb6: a85d                   TRAP _BitTst
0eb8: 101f                   moveb %sp@+,%d0
0eba: 558f                   subql #2,%sp
0ebc: 486e ff86              pea %fp@(-122)
0ec0: 2f3c 0000 0006         movel #6,%sp@-
0ec6: 2600                   movel %d0,%d3
0ec8: a85d                   TRAP _BitTst
0eca: 861f                   orb %sp@+,%d3
0ecc: 226e 000c              moveal %fp@(12),%a1
0ed0: 1283                   moveb %d3,%a1@
0ed2: 6000 03cc              braw 0x12a0
0ed6: 0c00 0003              cmpib #3,%d0
0eda: 6600 0106              bnew 0xfe2
0ede: 558f                   subql #2,%sp
0ee0: 486e ff85              pea %fp@(-123)
0ee4: 2f3c 0000 0001         movel #1,%sp@-
0eea: a85d                   TRAP _BitTst
0eec: 4a1f                   tstb %sp@+
0eee: 6700 000a              beqw 0xefa
0ef2: 226e 0010              moveal %fp@(16),%a1
0ef6: 12bc 0006              moveb #6,%a1@
0efa: 558f                   subql #2,%sp
0efc: 486e ff85              pea %fp@(-123)
0f00: 2f3c 0000 0004         movel #4,%sp@-
0f06: a85d                   TRAP _BitTst
0f08: 4a1f                   tstb %sp@+
0f0a: 6700 000a              beqw 0xf16
0f0e: 226e 0010              moveal %fp@(16),%a1
0f12: 12bc 0004              moveb #4,%a1@
0f16: 558f                   subql #2,%sp
0f18: 486e ff85              pea %fp@(-123)
0f1c: 42a7                   clrl %sp@-
0f1e: a85d                   TRAP _BitTst
0f20: 4a1f                   tstb %sp@+
0f22: 6700 000a              beqw 0xf2e
0f26: 226e 0010              moveal %fp@(16),%a1
0f2a: 12bc 000c              moveb #12,%a1@
0f2e: 558f                   subql #2,%sp
0f30: 486e ff84              pea %fp@(-124)
0f34: 2f3c 0000 0001         movel #1,%sp@-
0f3a: a85d                   TRAP _BitTst
0f3c: 4a1f                   tstb %sp@+
0f3e: 6700 000a              beqw 0xf4a
0f42: 226e 0010              moveal %fp@(16),%a1
0f46: 12bc 0002              moveb #2,%a1@
0f4a: 558f                   subql #2,%sp
0f4c: 486e ff84              pea %fp@(-124)
0f50: 2f3c 0000 0002         movel #2,%sp@-
0f56: a85d                   TRAP _BitTst
0f58: 4a1f                   tstb %sp@+
0f5a: 6700 000a              beqw 0xf66
0f5e: 226e 0010              moveal %fp@(16),%a1
0f62: 12bc 0008              moveb #8,%a1@
0f66: 558f                   subql #2,%sp
0f68: 486e ff84              pea %fp@(-124)
0f6c: 2f3c 0000 0007         movel #7,%sp@-
0f72: a85d                   TRAP _BitTst
0f74: 4a1f                   tstb %sp@+
0f76: 6700 000a              beqw 0xf82
0f7a: 226e 0010              moveal %fp@(16),%a1
0f7e: 12bc 0003              moveb #3,%a1@
0f82: 558f                   subql #2,%sp
0f84: 486e ff84              pea %fp@(-124)
0f88: 2f3c 0000 0005         movel #5,%sp@-
0f8e: a85d                   TRAP _BitTst
0f90: 4a1f                   tstb %sp@+
0f92: 6700 000a              beqw 0xf9e
0f96: 226e 0010              moveal %fp@(16),%a1
0f9a: 12bc 0001              moveb #1,%a1@
0f9e: 558f                   subql #2,%sp
0fa0: 486e ff83              pea %fp@(-125)
0fa4: 42a7                   clrl %sp@-
0fa6: a85d                   TRAP _BitTst
0fa8: 4a1f                   tstb %sp@+
0faa: 6700 000a              beqw 0xfb6
0fae: 226e 0010              moveal %fp@(16),%a1
0fb2: 12bc 0009              moveb #9,%a1@
0fb6: 558f                   subql #2,%sp
0fb8: 486e ff85              pea %fp@(-123)
0fbc: 2f3c 0000 0007         movel #7,%sp@-
0fc2: a85d                   TRAP _BitTst
0fc4: 101f                   moveb %sp@+,%d0
0fc6: 558f                   subql #2,%sp
0fc8: 486e ff85              pea %fp@(-123)
0fcc: 2f3c 0000 0006         movel #6,%sp@-
0fd2: 2600                   movel %d0,%d3
0fd4: a85d                   TRAP _BitTst
0fd6: 861f                   orb %sp@+,%d3
0fd8: 226e 000c              moveal %fp@(12),%a1
0fdc: 1283                   moveb %d3,%a1@
0fde: 6000 02c0              braw 0x12a0
0fe2: 0c00 0001              cmpib #1,%d0
0fe6: 6600 010a              bnew 0x10f2
0fea: 558f                   subql #2,%sp
0fec: 486e ff8a              pea %fp@(-118)
0ff0: 2f3c 0000 0004         movel #4,%sp@-
0ff6: a85d                   TRAP _BitTst
0ff8: 4a1f                   tstb %sp@+
0ffa: 6700 000a              beqw 0x1006
0ffe: 226e 0010              moveal %fp@(16),%a1
1002: 12bc 0006              moveb #6,%a1@
1006: 558f                   subql #2,%sp
1008: 486e ff8a              pea %fp@(-118)
100c: 2f3c 0000 0003         movel #3,%sp@-
1012: a85d                   TRAP _BitTst
1014: 4a1f                   tstb %sp@+
1016: 6700 000a              beqw 0x1022
101a: 226e 0010              moveal %fp@(16),%a1
101e: 12bc 0004              moveb #4,%a1@
1022: 558f                   subql #2,%sp
1024: 486e ff8a              pea %fp@(-118)
1028: 2f3c 0000 0002         movel #2,%sp@-
102e: a85d                   TRAP _BitTst
1030: 4a1f                   tstb %sp@+
1032: 6700 000a              beqw 0x103e
1036: 226e 0010              moveal %fp@(16),%a1
103a: 12bc 000c              moveb #12,%a1@
103e: 558f                   subql #2,%sp
1040: 486e ff8a              pea %fp@(-118)
1044: 2f3c 0000 0001         movel #1,%sp@-
104a: a85d                   TRAP _BitTst
104c: 4a1f                   tstb %sp@+
104e: 6700 000a              beqw 0x105a
1052: 226e 0010              moveal %fp@(16),%a1
1056: 12bc 0002              moveb #2,%a1@
105a: 558f                   subql #2,%sp
105c: 486e ff8b              pea %fp@(-117)
1060: 2f3c 0000 0007         movel #7,%sp@-
1066: a85d                   TRAP _BitTst
1068: 4a1f                   tstb %sp@+
106a: 6700 000a              beqw 0x1076
106e: 226e 0010              moveal %fp@(16),%a1
1072: 12bc 0008              moveb #8,%a1@
1076: 558f                   subql #2,%sp
1078: 486e ff8b              pea %fp@(-117)
107c: 2f3c 0000 0006         movel #6,%sp@-
1082: a85d                   TRAP _BitTst
1084: 4a1f                   tstb %sp@+
1086: 6700 000a              beqw 0x1092
108a: 226e 0010              moveal %fp@(16),%a1
108e: 12bc 0003              moveb #3,%a1@
1092: 558f                   subql #2,%sp
1094: 486e ff8b              pea %fp@(-117)
1098: 2f3c 0000 0004         movel #4,%sp@-
109e: a85d                   TRAP _BitTst
10a0: 4a1f                   tstb %sp@+
10a2: 6700 000a              beqw 0x10ae
10a6: 226e 0010              moveal %fp@(16),%a1
10aa: 12bc 0001              moveb #1,%a1@
10ae: 558f                   subql #2,%sp
10b0: 486e ff8b              pea %fp@(-117)
10b4: 2f3c 0000 0003         movel #3,%sp@-
10ba: a85d                   TRAP _BitTst
10bc: 4a1f                   tstb %sp@+
10be: 6700 000a              beqw 0x10ca
10c2: 226e 0010              moveal %fp@(16),%a1
10c6: 12bc 0009              moveb #9,%a1@
10ca: 558f                   subql #2,%sp
10cc: 486e ff8a              pea %fp@(-118)
10d0: 42a7                   clrl %sp@-
10d2: a85d                   TRAP _BitTst
10d4: 101f                   moveb %sp@+,%d0
10d6: 558f                   subql #2,%sp
10d8: 486e ff8a              pea %fp@(-118)
10dc: 2f3c 0000 0005         movel #5,%sp@-
10e2: 2600                   movel %d0,%d3
10e4: a85d                   TRAP _BitTst
10e6: 861f                   orb %sp@+,%d3
10e8: 226e 000c              moveal %fp@(12),%a1
10ec: 1283                   moveb %d3,%a1@
10ee: 6000 01b0              braw 0x12a0
10f2: 0c00 0000              cmpib #0,%d0
10f6: 6600 01a8              bnew 0x12a0
10fa: 206e 0010              moveal %fp@(16),%a0
10fe: 4210                   clrb %a0@
1100: 302d a1ee              movew %a5@(-24082),%d0
1104: 906d ab08              subw %a5@(-21752),%d0
1108: e348                   lslw #1,%d0
110a: 322e 0014              movew %fp@(20),%d1
110e: c3fc 0026              mulsw #38,%d1
1112: 41ed a3f4              lea %a5@(-23564),%a0
1116: 3430 1000              movew %a0@(0,%d1:w),%d2
111a: 946d ab08              subw %a5@(-21752),%d2
111e: e34a                   lslw #1,%d2
1120: 41ed abce              lea %a5@(-21554),%a0
1124: 3230 0000              movew %a0@(0,%d0:w),%d1
1128: 41ed abce              lea %a5@(-21554),%a0
112c: 9270 2000              subw %a0@(0,%d2:w),%d1
1130: 3d41 ff7e              movew %d1,%fp@(-130)
1134: 302d a1ec              movew %a5@(-24084),%d0
1138: 906d ab06              subw %a5@(-21754),%d0
113c: e348                   lslw #1,%d0
113e: 322e 0014              movew %fp@(20),%d1
1142: c3fc 0026              mulsw #38,%d1
1146: 41ed a3f2              lea %a5@(-23566),%a0
114a: 3430 1000              movew %a0@(0,%d1:w),%d2
114e: 946d ab06              subw %a5@(-21754),%d2
1152: e34a                   lslw #1,%d2
1154: 41ed abce              lea %a5@(-21554),%a0
1158: 3230 0000              movew %a0@(0,%d0:w),%d1
115c: 41ed abce              lea %a5@(-21554),%a0
1160: 9270 2000              subw %a0@(0,%d2:w),%d1
1164: 3d41 ff7c              movew %d1,%fp@(-132)
1168: 302e ff7e              movew %fp@(-130),%d0
116c: e348                   lslw #1,%d0
116e: 41ed abce              lea %a5@(-21554),%a0
1172: 3230 0000              movew %a0@(0,%d0:w),%d1
1176: 0c41 0002              cmpiw #2,%d1
117a: 6d00 003e              bltw 0x11ba
117e: 0c41 002f              cmpiw #47,%d1
1182: 6e00 0036              bgtw 0x11ba
1186: 302e ff7e              movew %fp@(-130),%d0
118a: c1fc 0003              mulsw #3,%d0
118e: 4a40                   tstw %d0
1190: 6a02                   bpls 0x1194
1192: 4440                   negw %d0
1194: 322e ff7c              movew %fp@(-132),%d1
1198: 4a41                   tstw %d1
119a: 6a02                   bpls 0x119e
119c: 4441                   negw %d1
119e: b041                   cmpw %d1,%d0
11a0: 6f00 0014              blew 0x11b6
11a4: 206e 0010              moveal %fp@(16),%a0
11a8: 1010                   moveb %a0@,%d0
11aa: 4880                   extw %d0
11ac: 0040 0008              oriw #8,%d0
11b0: 226e 0010              moveal %fp@(16),%a1
11b4: 1280                   moveb %d0,%a1@
11b6: 6000 0042              braw 0x11fa
11ba: 0c41 0030              cmpiw #48,%d1
11be: 6d00 003a              bltw 0x11fa
11c2: 0c41 005e              cmpiw #94,%d1
11c6: 6e00 0032              bgtw 0x11fa
11ca: 302e ff7e              movew %fp@(-130),%d0
11ce: c1fc 0003              mulsw #3,%d0
11d2: 4a40                   tstw %d0
11d4: 6a02                   bpls 0x11d8
11d6: 4440                   negw %d0
11d8: 322e ff7c              movew %fp@(-132),%d1
11dc: 4a41                   tstw %d1
11de: 6a02                   bpls 0x11e2
11e0: 4441                   negw %d1
11e2: b041                   cmpw %d1,%d0
11e4: 6f00 0014              blew 0x11fa
11e8: 206e 0010              moveal %fp@(16),%a0
11ec: 1010                   moveb %a0@,%d0
11ee: 4880                   extw %d0
11f0: 0040 0002              oriw #2,%d0
11f4: 226e 0010              moveal %fp@(16),%a1
11f8: 1280                   moveb %d0,%a1@
11fa: 302e ff7c              movew %fp@(-132),%d0
11fe: e348                   lslw #1,%d0
1200: 41ed abce              lea %a5@(-21554),%a0
1204: 3230 0000              movew %a0@(0,%d0:w),%d1
1208: 0c41 0002              cmpiw #2,%d1
120c: 6d00 0038              bltw 0x1246
1210: 0c41 002f              cmpiw #47,%d1
1214: 6e00 0030              bgtw 0x1246
1218: 302e ff7e              movew %fp@(-130),%d0
121c: 4a40                   tstw %d0
121e: 6a02                   bpls 0x1222
1220: 4440                   negw %d0
1222: 322e ff7c              movew %fp@(-132),%d1
1226: c3fc 0003              mulsw #3,%d1
122a: b041                   cmpw %d1,%d0
122c: 6c00 0014              bgew 0x1242
1230: 206e 0010              moveal %fp@(16),%a0
1234: 1010                   moveb %a0@,%d0
1236: 4880                   extw %d0
1238: 0040 0004              oriw #4,%d0
123c: 226e 0010              moveal %fp@(16),%a1
1240: 1280                   moveb %d0,%a1@
1242: 6000 0042              braw 0x1286
1246: 0c41 0030              cmpiw #48,%d1
124a: 6d00 003a              bltw 0x1286
124e: 0c41 005e              cmpiw #94,%d1
1252: 6e00 0032              bgtw 0x1286
1256: 302e ff7e              movew %fp@(-130),%d0
125a: 4a40                   tstw %d0
125c: 6a02                   bpls 0x1260
125e: 4440                   negw %d0
1260: 322e ff7c              movew %fp@(-132),%d1
1264: c3fc 0003              mulsw #3,%d1
1268: 4a41                   tstw %d1
126a: 6a02                   bpls 0x126e
126c: 4441                   negw %d1
126e: b041                   cmpw %d1,%d0
1270: 6c00 0014              bgew 0x1286
1274: 206e 0010              moveal %fp@(16),%a0
1278: 1010                   moveb %a0@,%d0
127a: 4880                   extw %d0
127c: 0040 0001              oriw #1,%d0
1280: 226e 0010              moveal %fp@(16),%a1
1284: 1280                   moveb %d0,%a1@
1286: 558f                   subql #2,%sp
1288: a974                   TRAP _Button
128a: 4a1f                   tstb %sp@+
128c: 6700 000a              beqw 0x1298
1290: 226e 000c              moveal %fp@(12),%a1
1294: 12bc 0001              moveb #1,%a1@
1298: 206e 0010              moveal %fp@(16),%a0
129c: 1b50 a1eb              moveb %a0@,%a5@(-24085)
12a0: 4cdf 0008              moveml %sp@+,%d3
12a4: 4e5e                   unlk %fp
12a6: 205f                   moveal %sp@+,%a0
12a8: 4fef 0010              lea %sp@(16),%sp
12ac: 4ed0                   jmp %a0@

; ===== entry JT[180] A5+1474 =====
12ae: 4e56 fffe              linkw %fp,#-2
12b2: 48e7 0020              moveml %a2,%sp@-
12b6: 2f07                   movel %d7,%sp@-
12b8: 7001                   moveq #1,%d0
12ba: 7e06                   moveq #6,%d7
12bc: 9e40                   subw %d0,%d7
12be: 6d00 00de              bltw 0x139e
12c2: 3d40 fffe              movew %d0,%fp@(-2)
12c6: 206e 0008              moveal %fp@(8),%a0
12ca: 3028 0008              movew %a0@(8),%d0
12ce: c1fc 0026              mulsw #38,%d0
12d2: 45ed a3d8              lea %a5@(-23592),%a2
12d6: 45f2 0000              lea %a2@(0,%d0:w),%a2
12da: 302e fffe              movew %fp@(-2),%d0
12de: 41ea 0003              lea %a2@(3),%a0
12e2: 4a30 0000              tstb %a0@(0,%d0:w)
12e6: 6700 00ae              beqw 0x1396
12ea: 302e fffe              movew %fp@(-2),%d0
12ee: 0c40 000b              cmpiw #11,%d0
12f2: 6600 0010              bnew 0x1304
12f6: 302a 000a              movew %a2@(10),%d0
12fa: 5340                   subqw #1,%d0
12fc: 3540 000a              movew %d0,%a2@(10)
1300: 6000 006c              braw 0x136e
1304: 0c40 000c              cmpiw #12,%d0
1308: 6600 0010              bnew 0x131a
130c: 302a 000c              movew %a2@(12),%d0
1310: 5340                   subqw #1,%d0
1312: 3540 000c              movew %d0,%a2@(12)
1316: 6000 0056              braw 0x136e
131a: 0c40 000d              cmpiw #13,%d0
131e: 6600 0010              bnew 0x1330
1322: 302a 000e              movew %a2@(14),%d0
1326: 5340                   subqw #1,%d0
1328: 3540 000e              movew %d0,%a2@(14)
132c: 6000 0040              braw 0x136e
1330: 0c40 000e              cmpiw #14,%d0
1334: 6600 0010              bnew 0x1346
1338: 302a 000e              movew %a2@(14),%d0
133c: 5340                   subqw #1,%d0
133e: 3540 0010              movew %d0,%a2@(16)
1342: 6000 002a              braw 0x136e
1346: 0c40 000f              cmpiw #15,%d0
134a: 6600 0010              bnew 0x135c
134e: 302a 0012              movew %a2@(18),%d0
1352: 5340                   subqw #1,%d0
1354: 3540 0012              movew %d0,%a2@(18)
1358: 6000 0014              braw 0x136e
135c: 0c40 0010              cmpiw #16,%d0
1360: 6600 000c              bnew 0x136e
1364: 302a 0014              movew %a2@(20),%d0
1368: 5b40                   subqw #5,%d0
136a: 3540 0014              movew %d0,%a2@(20)
136e: 302e fffe              movew %fp@(-2),%d0
1372: 41ea 0003              lea %a2@(3),%a0
1376: 4230 0000              clrb %a0@(0,%d0:w)
137a: 302e fffe              movew %fp@(-2),%d0
137e: 0640 000a              addiw #10,%d0
1382: 1f00                   moveb %d0,%sp@-
1384: 4267                   clrw %sp@-
1386: 206e 0008              moveal %fp@(8),%a0
138a: 3f28 0008              movew %a0@(8),%sp@-
138e: 4ead 0292              jsr %a5@(658)   ; JT[78] -> CODE5:0e9c
1392: 6000 0010              braw 0x13a4
1396: 526e fffe              addqw #1,%fp@(-2)
139a: 51cf ff2a              dbf %d7,0x12c6
139e: 2e1f                   movel %sp@+,%d7
13a0: 6000 0008              braw 0x13aa
13a4: 2e1f                   movel %sp@+,%d7
13a6: 6000 fff8              braw 0x13a0
13aa: 4cdf 0400              moveml %sp@+,%a2
13ae: 4e5e                   unlk %fp
13b0: 2e9f                   movel %sp@+,%sp@
13b2: 4e75                   rts

; ===== entry JT[179] A5+1466 =====
13b4: 4e56 fffc              linkw %fp,#-4
13b8: 48e7 0020              moveml %a2,%sp@-
13bc: 302e 000c              movew %fp@(12),%d0
13c0: c1fc 0060              mulsw #96,%d0
13c4: 322e 000a              movew %fp@(10),%d1
13c8: d041                   addw %d1,%d0
13ca: 7200                   moveq #0,%d1
13cc: 41ed d632              lea %a5@(-10702),%a0
13d0: 1230 0000              moveb %a0@(0,%d0:w),%d1
13d4: 3d41 fffc              movew %d1,%fp@(-4)
13d8: 302e 0008              movew %fp@(8),%d0
13dc: c1fc 0026              mulsw #38,%d0
13e0: 45ed a3d8              lea %a5@(-23592),%a2
13e4: 45f2 0000              lea %a2@(0,%d0:w),%a2
13e8: 302e fffc              movew %fp@(-4),%d0
13ec: 0c40 0004              cmpiw #4,%d0
13f0: 6700 0012              beqw 0x1404
13f4: 0c40 0005              cmpiw #5,%d0
13f8: 6700 000a              beqw 0x1404
13fc: 0c40 0008              cmpiw #8,%d0
1400: 6600 0060              bnew 0x1462
1404: 302e 000c              movew %fp@(12),%d0
1408: e348                   lslw #1,%d0
140a: 41ed ad50              lea %a5@(-21168),%a0
140e: 3230 0000              movew %a0@(0,%d0:w),%d1
1412: e349                   lslw #1,%d1
1414: 41ed ae10              lea %a5@(-20976),%a0
1418: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
141c: 302e 000a              movew %fp@(10),%d0
1420: e348                   lslw #1,%d0
1422: 41ed ad50              lea %a5@(-21168),%a0
1426: 3230 0000              movew %a0@(0,%d0:w),%d1
142a: e349                   lslw #1,%d1
142c: 41ed ae10              lea %a5@(-20976),%a0
1430: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
1434: 4267                   clrw %sp@-
1436: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
143a: 202a 001e              movel %a2@(30),%d0
143e: 0680 0000 0064         addil #100,%d0
1444: 2540 001e              movel %d0,%a2@(30)
1448: 202a 0022              movel %a2@(34),%d0
144c: 0680 0000 0064         addil #100,%d0
1452: 2540 0022              movel %d0,%a2@(34)
1456: 3f3c 0009              movew #9,%sp@-
145a: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
145e: 6000 03f6              braw 0x1856
1462: 0c40 0009              cmpiw #9,%d0
1466: 6600 0068              bnew 0x14d0
146a: 302e 000c              movew %fp@(12),%d0
146e: e348                   lslw #1,%d0
1470: 41ed ad50              lea %a5@(-21168),%a0
1474: 3230 0000              movew %a0@(0,%d0:w),%d1
1478: e349                   lslw #1,%d1
147a: 41ed ae10              lea %a5@(-20976),%a0
147e: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
1482: 302e 000a              movew %fp@(10),%d0
1486: e348                   lslw #1,%d0
1488: 41ed ad50              lea %a5@(-21168),%a0
148c: 3230 0000              movew %a0@(0,%d0:w),%d1
1490: e349                   lslw #1,%d1
1492: 41ed ae10              lea %a5@(-20976),%a0
1496: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
149a: 4267                   clrw %sp@-
149c: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
14a0: 3f2e 0008              movew %fp@(8),%sp@-
14a4: 3f3c 0064              movew #100,%sp@-
14a8: 4267                   clrw %sp@-
14aa: 4ead 0432              jsr %a5@(1074)   ; JT[130] -> CODE7:123a
14ae: 2f0e                   movel %fp,%sp@-
14b0: 4ead 05c2              jsr %a5@(1474)   ; JT[180] -> CODE10:12ae
14b4: 302e 0008              movew %fp@(8),%d0
14b8: e348                   lslw #1,%d0
14ba: 41ed ae10              lea %a5@(-20976),%a0
14be: 3230 0000              movew %a0@(0,%d0:w),%d1
14c2: 0641 000f              addiw #15,%d1
14c6: 3f01                   movew %d1,%sp@-
14c8: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
14cc: 6000 0388              braw 0x1856
14d0: 0c40 0001              cmpiw #1,%d0
14d4: 6d00 0088              bltw 0x155e
14d8: 0c40 0003              cmpiw #3,%d0
14dc: 6e00 0080              bgtw 0x155e
14e0: 302e 000c              movew %fp@(12),%d0
14e4: e348                   lslw #1,%d0
14e6: 41ed ad50              lea %a5@(-21168),%a0
14ea: 3230 0000              movew %a0@(0,%d0:w),%d1
14ee: e349                   lslw #1,%d1
14f0: 41ed ae10              lea %a5@(-20976),%a0
14f4: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
14f8: 302e 000a              movew %fp@(10),%d0
14fc: e348                   lslw #1,%d0
14fe: 41ed ad50              lea %a5@(-21168),%a0
1502: 3230 0000              movew %a0@(0,%d0:w),%d1
1506: e349                   lslw #1,%d1
1508: 41ed ae10              lea %a5@(-20976),%a0
150c: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
1510: 4267                   clrw %sp@-
1512: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
1516: 4a2d a211              tstb %a5@(-24047)
151a: 6600 0014              bnew 0x1530
151e: 202a 0022              movel %a2@(34),%d0
1522: 0680 0000 0064         addil #100,%d0
1528: 2540 0022              movel %d0,%a2@(34)
152c: 6000 0024              braw 0x1552
1530: 0c6e 0001 0008         cmpiw #1,%fp@(8)
1536: 6600 0010              bnew 0x1548
153a: 302d a20c              movew %a5@(-24052),%d0
153e: 5240                   addqw #1,%d0
1540: 3b40 a20c              movew %d0,%a5@(-24052)
1544: 6000 000c              braw 0x1552
1548: 302d a20a              movew %a5@(-24054),%d0
154c: 5240                   addqw #1,%d0
154e: 3b40 a20a              movew %d0,%a5@(-24054)
1552: 3f3c 0008              movew #8,%sp@-
1556: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
155a: 6000 02fa              braw 0x1856
155e: 0c40 0006              cmpiw #6,%d0
1562: 6600 005e              bnew 0x15c2
1566: 302e 000c              movew %fp@(12),%d0
156a: e348                   lslw #1,%d0
156c: 41ed ad50              lea %a5@(-21168),%a0
1570: 3230 0000              movew %a0@(0,%d0:w),%d1
1574: e349                   lslw #1,%d1
1576: 41ed ae10              lea %a5@(-20976),%a0
157a: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
157e: 302e 000a              movew %fp@(10),%d0
1582: e348                   lslw #1,%d0
1584: 41ed ad50              lea %a5@(-21168),%a0
1588: 3230 0000              movew %a0@(0,%d0:w),%d1
158c: e349                   lslw #1,%d1
158e: 41ed ae10              lea %a5@(-20976),%a0
1592: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
1596: 4267                   clrw %sp@-
1598: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
159c: 0c6e 0001 0008         cmpiw #1,%fp@(8)
15a2: 6600 000c              bnew 0x15b0
15a6: 3b7c 0100 a1fa         movew #256,%a5@(-24070)
15ac: 6000 0008              braw 0x15b6
15b0: 3b7c 0100 a1f8         movew #256,%a5@(-24072)
15b6: 3f3c 0007              movew #7,%sp@-
15ba: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
15be: 6000 0296              braw 0x1856
15c2: 0c40 0007              cmpiw #7,%d0
15c6: 6600 007c              bnew 0x1644
15ca: 302a 0016              movew %a2@(22),%d0
15ce: d06a 0018              addw %a2@(24),%d0
15d2: b06a 0014              cmpw %a2@(20),%d0
15d6: 6c00 0068              bgew 0x1640
15da: 302a 0016              movew %a2@(22),%d0
15de: 5240                   addqw #1,%d0
15e0: 3540 0016              movew %d0,%a2@(22)
15e4: 1f3c 0007              moveb #7,%sp@-
15e8: 3f2a 0016              movew %a2@(22),%sp@-
15ec: 3f2e 0008              movew %fp@(8),%sp@-
15f0: 4ead 028a              jsr %a5@(650)   ; JT[77] -> CODE5:0da6
15f4: 302e 000c              movew %fp@(12),%d0
15f8: e348                   lslw #1,%d0
15fa: 41ed ad50              lea %a5@(-21168),%a0
15fe: 3230 0000              movew %a0@(0,%d0:w),%d1
1602: e349                   lslw #1,%d1
1604: 41ed ae10              lea %a5@(-20976),%a0
1608: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
160c: 302e 000a              movew %fp@(10),%d0
1610: e348                   lslw #1,%d0
1612: 41ed ad50              lea %a5@(-21168),%a0
1616: 3230 0000              movew %a0@(0,%d0:w),%d1
161a: e349                   lslw #1,%d1
161c: 41ed ae10              lea %a5@(-20976),%a0
1620: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
1624: 4267                   clrw %sp@-
1626: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
162a: 202a 0022              movel %a2@(34),%d0
162e: 0680 0000 0064         addil #100,%d0
1634: 2540 0022              movel %d0,%a2@(34)
1638: 3f3c 0007              movew #7,%sp@-
163c: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
1640: 6000 0214              braw 0x1856
1644: 0c40 000a              cmpiw #10,%d0
1648: 6600 007c              bnew 0x16c6
164c: 302a 0016              movew %a2@(22),%d0
1650: d06a 0018              addw %a2@(24),%d0
1654: b06a 0014              cmpw %a2@(20),%d0
1658: 6c00 0068              bgew 0x16c2
165c: 302a 0018              movew %a2@(24),%d0
1660: 5240                   addqw #1,%d0
1662: 3540 0018              movew %d0,%a2@(24)
1666: 1f3c 000a              moveb #10,%sp@-
166a: 3f2a 0018              movew %a2@(24),%sp@-
166e: 3f2e 0008              movew %fp@(8),%sp@-
1672: 4ead 028a              jsr %a5@(650)   ; JT[77] -> CODE5:0da6
1676: 302e 000c              movew %fp@(12),%d0
167a: e348                   lslw #1,%d0
167c: 41ed ad50              lea %a5@(-21168),%a0
1680: 3230 0000              movew %a0@(0,%d0:w),%d1
1684: e349                   lslw #1,%d1
1686: 41ed ae10              lea %a5@(-20976),%a0
168a: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
168e: 302e 000a              movew %fp@(10),%d0
1692: e348                   lslw #1,%d0
1694: 41ed ad50              lea %a5@(-21168),%a0
1698: 3230 0000              movew %a0@(0,%d0:w),%d1
169c: e349                   lslw #1,%d1
169e: 41ed ae10              lea %a5@(-20976),%a0
16a2: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
16a6: 4267                   clrw %sp@-
16a8: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
16ac: 202a 0022              movel %a2@(34),%d0
16b0: 0680 0000 0064         addil #100,%d0
16b6: 2540 0022              movel %d0,%a2@(34)
16ba: 3f3c 0008              movew #8,%sp@-
16be: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
16c2: 6000 0192              braw 0x1856
16c6: 0c40 000b              cmpiw #11,%d0
16ca: 6d00 018a              bltw 0x1856
16ce: 0c40 0010              cmpiw #16,%d0
16d2: 6e00 0182              bgtw 0x1856
16d6: 302e fffc              movew %fp@(-4),%d0
16da: 0440 000a              subiw #10,%d0
16de: 41ea 0003              lea %a2@(3),%a0
16e2: 4a30 0000              tstb %a0@(0,%d0:w)
16e6: 6600 00f8              bnew 0x17e0
16ea: 302e fffc              movew %fp@(-4),%d0
16ee: 0440 000a              subiw #10,%d0
16f2: 43ea 0003              lea %a2@(3),%a1
16f6: 13bc 0001 0000         moveb #1,%a1@(0,%d0:w)
16fc: 302e fffc              movew %fp@(-4),%d0
1700: 1f00                   moveb %d0,%sp@-
1702: 4267                   clrw %sp@-
1704: 3f2e 0008              movew %fp@(8),%sp@-
1708: 4ead 028a              jsr %a5@(650)   ; JT[77] -> CODE5:0da6
170c: 302e 000c              movew %fp@(12),%d0
1710: e348                   lslw #1,%d0
1712: 41ed ad50              lea %a5@(-21168),%a0
1716: 3230 0000              movew %a0@(0,%d0:w),%d1
171a: e349                   lslw #1,%d1
171c: 41ed ae10              lea %a5@(-20976),%a0
1720: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
1724: 302e 000a              movew %fp@(10),%d0
1728: e348                   lslw #1,%d0
172a: 41ed ad50              lea %a5@(-21168),%a0
172e: 3230 0000              movew %a0@(0,%d0:w),%d1
1732: e349                   lslw #1,%d1
1734: 41ed ae10              lea %a5@(-20976),%a0
1738: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
173c: 4267                   clrw %sp@-
173e: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
1742: 202a 0022              movel %a2@(34),%d0
1746: 0680 0000 0064         addil #100,%d0
174c: 2540 0022              movel %d0,%a2@(34)
1750: 302e fffc              movew %fp@(-4),%d0
1754: 0c40 000b              cmpiw #11,%d0
1758: 6600 0010              bnew 0x176a
175c: 302a 000a              movew %a2@(10),%d0
1760: 5240                   addqw #1,%d0
1762: 3540 000a              movew %d0,%a2@(10)
1766: 6000 006c              braw 0x17d4
176a: 0c40 000c              cmpiw #12,%d0
176e: 6600 0010              bnew 0x1780
1772: 302a 000c              movew %a2@(12),%d0
1776: 5240                   addqw #1,%d0
1778: 3540 000c              movew %d0,%a2@(12)
177c: 6000 0056              braw 0x17d4
1780: 0c40 000d              cmpiw #13,%d0
1784: 6600 0010              bnew 0x1796
1788: 302a 000e              movew %a2@(14),%d0
178c: 5240                   addqw #1,%d0
178e: 3540 000e              movew %d0,%a2@(14)
1792: 6000 0040              braw 0x17d4
1796: 0c40 000e              cmpiw #14,%d0
179a: 6600 0010              bnew 0x17ac
179e: 302a 000e              movew %a2@(14),%d0
17a2: 5240                   addqw #1,%d0
17a4: 3540 0010              movew %d0,%a2@(16)
17a8: 6000 002a              braw 0x17d4
17ac: 0c40 000f              cmpiw #15,%d0
17b0: 6600 0010              bnew 0x17c2
17b4: 302a 0012              movew %a2@(18),%d0
17b8: 5240                   addqw #1,%d0
17ba: 3540 0012              movew %d0,%a2@(18)
17be: 6000 0014              braw 0x17d4
17c2: 0c40 0010              cmpiw #16,%d0
17c6: 6600 000c              bnew 0x17d4
17ca: 302a 0014              movew %a2@(20),%d0
17ce: 5a40                   addqw #5,%d0
17d0: 3540 0014              movew %d0,%a2@(20)
17d4: 3f3c 0008              movew #8,%sp@-
17d8: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
17dc: 6000 0078              braw 0x1856
17e0: 302a 0016              movew %a2@(22),%d0
17e4: d06a 0018              addw %a2@(24),%d0
17e8: b06a 0014              cmpw %a2@(20),%d0
17ec: 6c00 0068              bgew 0x1856
17f0: 302a 0018              movew %a2@(24),%d0
17f4: 5240                   addqw #1,%d0
17f6: 3540 0018              movew %d0,%a2@(24)
17fa: 1f3c 000a              moveb #10,%sp@-
17fe: 3f2a 0018              movew %a2@(24),%sp@-
1802: 3f2e 0008              movew %fp@(8),%sp@-
1806: 4ead 028a              jsr %a5@(650)   ; JT[77] -> CODE5:0da6
180a: 302e 000c              movew %fp@(12),%d0
180e: e348                   lslw #1,%d0
1810: 41ed ad50              lea %a5@(-21168),%a0
1814: 3230 0000              movew %a0@(0,%d0:w),%d1
1818: e349                   lslw #1,%d1
181a: 41ed ae10              lea %a5@(-20976),%a0
181e: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
1822: 302e 000a              movew %fp@(10),%d0
1826: e348                   lslw #1,%d0
1828: 41ed ad50              lea %a5@(-21168),%a0
182c: 3230 0000              movew %a0@(0,%d0:w),%d1
1830: e349                   lslw #1,%d1
1832: 41ed ae10              lea %a5@(-20976),%a0
1836: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
183a: 4267                   clrw %sp@-
183c: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
1840: 202a 0022              movel %a2@(34),%d0
1844: 0680 0000 0064         addil #100,%d0
184a: 2540 0022              movel %d0,%a2@(34)
184e: 3f3c 0008              movew #8,%sp@-
1852: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
1856: 4cdf 0400              moveml %sp@+,%a2
185a: 4e5e                   unlk %fp
185c: 205f                   moveal %sp@+,%a0
185e: 5c8f                   addql #6,%sp
1860: 4ed0                   jmp %a0@

; ===== entry JT[181] A5+1482 =====
1862: 4e56 0000              linkw %fp,#0
1866: 48e7 1000              moveml %d3,%sp@-
186a: 302e 0008              movew %fp@(8),%d0
186e: c1fc 000e              mulsw #14,%d0
1872: 41ed b0de              lea %a5@(-20258),%a0
1876: 0c30 0006 0000         cmpib #6,%a0@(0,%d0:w)
187c: 6600 002c              bnew 0x18aa
1880: 302e 000a              movew %fp@(10),%d0
1884: c1fc 0026              mulsw #38,%d0
1888: 322e 000a              movew %fp@(10),%d1
188c: c3fc 0026              mulsw #38,%d1
1890: 41ed a3fa              lea %a5@(-23558),%a0
1894: 2430 1000              movel %a0@(0,%d1:w),%d2
1898: 0682 0000 03e8         addil #1000,%d2
189e: 43ed a3fa              lea %a5@(-23558),%a1
18a2: 2382 0000              movel %d2,%a1@(0,%d0:w)
18a6: 6000 0038              braw 0x18e0
18aa: 302e 000a              movew %fp@(10),%d0
18ae: c1fc 0026              mulsw #38,%d0
18b2: 322e 000a              movew %fp@(10),%d1
18b6: c3fc 0026              mulsw #38,%d1
18ba: 342e 0008              movew %fp@(8),%d2
18be: c5fc 000e              mulsw #14,%d2
18c2: 41ed b0e0              lea %a5@(-20256),%a0
18c6: 3630 2000              movew %a0@(0,%d2:w),%d3
18ca: c7fc 0019              mulsw #25,%d3
18ce: 48c3                   extl %d3
18d0: 41ed a3fa              lea %a5@(-23558),%a0
18d4: d6b0 1000              addl %a0@(0,%d1:w),%d3
18d8: 43ed a3fa              lea %a5@(-23558),%a1
18dc: 2383 0000              movel %d3,%a1@(0,%d0:w)
18e0: 3f2e 0008              movew %fp@(8),%sp@-
18e4: 4ead 0462              jsr %a5@(1122)   ; JT[136] -> CODE7:1834
18e8: 4cdf 0008              moveml %sp@+,%d3
18ec: 4e5e                   unlk %fp
18ee: 2e9f                   movel %sp@+,%sp@
18f0: 4e75                   rts

; ===== entry JT[182] A5+1490 =====
18f2: 4e56 ff68              linkw %fp,#-152
18f6: 48e7 1800              moveml %d3-%d4,%sp@-
18fa: 3d7c 01f4 fff2         movew #500,%fp@(-14)
1900: 302d ab08              movew %a5@(-21752),%d0
1904: e348                   lslw #1,%d0
1906: 41ed ad50              lea %a5@(-21168),%a0
190a: 3d70 0000 fffa         movew %a0@(0,%d0:w),%fp@(-6)
1910: 302d ab06              movew %a5@(-21754),%d0
1914: e348                   lslw #1,%d0
1916: 41ed ad50              lea %a5@(-21168),%a0
191a: 3d70 0000 fff8         movew %a0@(0,%d0:w),%fp@(-8)
1920: 302e 0008              movew %fp@(8),%d0
1924: c1fc 0026              mulsw #38,%d0
1928: 41ed a3f4              lea %a5@(-23564),%a0
192c: 3230 0000              movew %a0@(0,%d0:w),%d1
1930: 926d ab08              subw %a5@(-21752),%d1
1934: 3d41 ffea              movew %d1,%fp@(-22)
1938: 302e 0008              movew %fp@(8),%d0
193c: c1fc 0026              mulsw #38,%d0
1940: 41ed a3f2              lea %a5@(-23566),%a0
1944: 3230 0000              movew %a0@(0,%d0:w),%d1
1948: 926d ab06              subw %a5@(-21754),%d1
194c: 3d41 ffe8              movew %d1,%fp@(-24)
1950: 2f07                   movel %d7,%sp@-
1952: 302e fffa              movew %fp@(-6),%d0
1956: 0640 000e              addiw #14,%d0
195a: 322e fffa              movew %fp@(-6),%d1
195e: 3e00                   movew %d0,%d7
1960: 9e41                   subw %d1,%d7
1962: 6d00 011a              bltw 0x1a7e
1966: 3d41 fffe              movew %d1,%fp@(-2)
196a: 2f07                   movel %d7,%sp@-
196c: 302e fff8              movew %fp@(-8),%d0
1970: 0640 000e              addiw #14,%d0
1974: 322e fff8              movew %fp@(-8),%d1
1978: 3e00                   movew %d0,%d7
197a: 9e41                   subw %d1,%d7
197c: 6d00 00f6              bltw 0x1a74
1980: 3d41 fffc              movew %d1,%fp@(-4)
1984: 302e fffe              movew %fp@(-2),%d0
1988: 0240 001f              andiw #31,%d0
198c: eb48                   lslw #5,%d0
198e: 322e fffc              movew %fp@(-4),%d1
1992: 0241 001f              andiw #31,%d1
1996: d041                   addw %d1,%d0
1998: 41ed fa32              lea %a5@(-1486),%a0
199c: 1230 0000              moveb %a0@(0,%d0:w),%d1
19a0: 4881                   extw %d1
19a2: 3f01                   movew %d1,%sp@-
19a4: 486e ffc8              pea %fp@(-56)
19a8: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
19ac: 486e ffc8              pea %fp@(-56)
19b0: 3f3c 003c              movew #60,%sp@-
19b4: 3f3c 003e              movew #62,%sp@-
19b8: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
19bc: 486e ffc8              pea %fp@(-56)
19c0: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
19c4: 6700 00a6              beqw 0x1a6c
19c8: 302e fffe              movew %fp@(-2),%d0
19cc: 0240 001f              andiw #31,%d0
19d0: e348                   lslw #1,%d0
19d2: 41ed ae10              lea %a5@(-20976),%a0
19d6: 3230 0000              movew %a0@(0,%d0:w),%d1
19da: 926d ab08              subw %a5@(-21752),%d1
19de: 302e ffea              movew %fp@(-22),%d0
19e2: 9041                   subw %d1,%d0
19e4: 4a40                   tstw %d0
19e6: 6a02                   bpls 0x19ea
19e8: 4440                   negw %d0
19ea: 322e fffc              movew %fp@(-4),%d1
19ee: 0241 001f              andiw #31,%d1
19f2: e349                   lslw #1,%d1
19f4: 41ed ae10              lea %a5@(-20976),%a0
19f8: 3430 1000              movew %a0@(0,%d1:w),%d2
19fc: 946d ab06              subw %a5@(-21754),%d2
1a00: 322e ffe8              movew %fp@(-24),%d1
1a04: 9242                   subw %d2,%d1
1a06: 4a41                   tstw %d1
1a08: 6a02                   bpls 0x1a0c
1a0a: 4441                   negw %d1
1a0c: d041                   addw %d1,%d0
1a0e: 3d40 fff0              movew %d0,%fp@(-16)
1a12: 302e fff0              movew %fp@(-16),%d0
1a16: b06e fff2              cmpw %fp@(-14),%d0
1a1a: 5dc0                   slt %d0
1a1c: 4400                   negb %d0
1a1e: 0c6e 0006 fff0         cmpiw #6,%fp@(-16)
1a24: 5ec1                   sgt %d1
1a26: 4401                   negb %d1
1a28: c001                   andb %d1,%d0
1a2a: 322e fff0              movew %fp@(-16),%d1
1a2e: b26e fff2              cmpw %fp@(-14),%d1
1a32: 57c1                   seq %d1
1a34: 4401                   negb %d1
1a36: 558f                   subql #2,%sp
1a38: 2600                   movel %d0,%d3
1a3a: 2801                   movel %d1,%d4
1a3c: a861                   TRAP _Random
1a3e: 301f                   movew %sp@+,%d0
1a40: e208                   lsrb #1,%d0
1a42: 55c0                   scs %d0
1a44: 4400                   negb %d0
1a46: c800                   andb %d0,%d4
1a48: 8604                   orb %d4,%d3
1a4a: 6700 0020              beqw 0x1a6c
1a4e: 3d6e fff0 fff2         movew %fp@(-16),%fp@(-14)
1a54: 302e fffe              movew %fp@(-2),%d0
1a58: 0240 001f              andiw #31,%d0
1a5c: 3d40 fff6              movew %d0,%fp@(-10)
1a60: 302e fffc              movew %fp@(-4),%d0
1a64: 0240 001f              andiw #31,%d0
1a68: 3d40 fff4              movew %d0,%fp@(-12)
1a6c: 526e fffc              addqw #1,%fp@(-4)
1a70: 51cf ff12              dbf %d7,0x1984
1a74: 2e1f                   movel %sp@+,%d7
1a76: 526e fffe              addqw #1,%fp@(-2)
1a7a: 51cf feee              dbf %d7,0x196a
1a7e: 2e1f                   movel %sp@+,%d7
1a80: 0c6e 01f4 fff2         cmpiw #500,%fp@(-14)
1a86: 6600 0006              bnew 0x1a8e
1a8a: 6000 04ee              braw 0x1f7a
1a8e: 558f                   subql #2,%sp
1a90: a861                   TRAP _Random
1a92: 301f                   movew %sp@+,%d0
1a94: 0240 000f              andiw #15,%d0
1a98: 1d40 ffed              moveb %d0,%fp@(-19)
1a9c: 102e ffed              moveb %fp@(-19),%d0
1aa0: 4880                   extw %d0
1aa2: 3f00                   movew %d0,%sp@-
1aa4: 486e ffc8              pea %fp@(-56)
1aa8: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1aac: 486e ffc8              pea %fp@(-56)
1ab0: 3f3c 0001              movew #1,%sp@-
1ab4: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1ab8: 486e ffc8              pea %fp@(-56)
1abc: 3f3c 0002              movew #2,%sp@-
1ac0: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1ac4: 486e ffc8              pea %fp@(-56)
1ac8: 3f3c 0003              movew #3,%sp@-
1acc: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1ad0: 486e ffc8              pea %fp@(-56)
1ad4: 3f3c 0004              movew #4,%sp@-
1ad8: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1adc: 486e ffc8              pea %fp@(-56)
1ae0: 3f3c 0006              movew #6,%sp@-
1ae4: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1ae8: 486e ffc8              pea %fp@(-56)
1aec: 3f3c 0008              movew #8,%sp@-
1af0: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1af4: 486e ffc8              pea %fp@(-56)
1af8: 3f3c 0009              movew #9,%sp@-
1afc: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1b00: 486e ffc8              pea %fp@(-56)
1b04: 3f3c 000c              movew #12,%sp@-
1b08: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1b0c: 486e ffc8              pea %fp@(-56)
1b10: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
1b14: 6700 ff78              beqw 0x1a8e
1b18: 1d6e ffed ffec         moveb %fp@(-19),%fp@(-20)
1b1e: 102e ffec              moveb %fp@(-20),%d0
1b22: 4880                   extw %d0
1b24: 41ed bd94              lea %a5@(-17004),%a0
1b28: 1d70 0000 ffec         moveb %a0@(0,%d0:w),%fp@(-20)
1b2e: 102e ffec              moveb %fp@(-20),%d0
1b32: 4880                   extw %d0
1b34: e548                   lslw #2,%d0
1b36: 322e fff6              movew %fp@(-10),%d1
1b3a: 41ed af0a              lea %a5@(-20726),%a0
1b3e: d270 0000              addw %a0@(0,%d0:w),%d1
1b42: 0241 001f              andiw #31,%d1
1b46: 3d41 fffe              movew %d1,%fp@(-2)
1b4a: 102e ffec              moveb %fp@(-20),%d0
1b4e: 4880                   extw %d0
1b50: e548                   lslw #2,%d0
1b52: 322e fff4              movew %fp@(-12),%d1
1b56: 41ed af08              lea %a5@(-20728),%a0
1b5a: d270 0000              addw %a0@(0,%d0:w),%d1
1b5e: 0241 001f              andiw #31,%d1
1b62: 3d41 fffc              movew %d1,%fp@(-4)
1b66: 302e fffe              movew %fp@(-2),%d0
1b6a: eb48                   lslw #5,%d0
1b6c: 322e fffc              movew %fp@(-4),%d1
1b70: d041                   addw %d1,%d0
1b72: 41ed fa32              lea %a5@(-1486),%a0
1b76: 1230 0000              moveb %a0@(0,%d0:w),%d1
1b7a: 4881                   extw %d1
1b7c: 3f01                   movew %d1,%sp@-
1b7e: 486e ffc8              pea %fp@(-56)
1b82: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1b86: 486e ffc8              pea %fp@(-56)
1b8a: 4267                   clrw %sp@-
1b8c: 3f3c 0007              movew #7,%sp@-
1b90: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
1b94: 486e ffc8              pea %fp@(-56)
1b98: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
1b9c: 56c0                   sne %d0
1b9e: 4400                   negb %d0
1ba0: 558f                   subql #2,%sp
1ba2: 322e fffe              movew %fp@(-2),%d1
1ba6: e349                   lslw #1,%d1
1ba8: 41ed ae10              lea %a5@(-20976),%a0
1bac: 3430 1000              movew %a0@(0,%d1:w),%d2
1bb0: 5242                   addqw #1,%d2
1bb2: e34a                   lslw #1,%d2
1bb4: 41ed abce              lea %a5@(-21554),%a0
1bb8: 3f30 2000              movew %a0@(0,%d2:w),%sp@-
1bbc: 322e fffc              movew %fp@(-4),%d1
1bc0: e349                   lslw #1,%d1
1bc2: 41ed ae10              lea %a5@(-20976),%a0
1bc6: 3430 1000              movew %a0@(0,%d1:w),%d2
1bca: 5242                   addqw #1,%d2
1bcc: e34a                   lslw #1,%d2
1bce: 41ed abce              lea %a5@(-21554),%a0
1bd2: 3f30 2000              movew %a0@(0,%d2:w),%sp@-
1bd6: 2600                   movel %d0,%d3
1bd8: 4ead 0442              jsr %a5@(1090)   ; JT[132] -> CODE7:13c2
1bdc: c61f                   andb %sp@+,%d3
1bde: 6700 038e              beqw 0x1f6e
1be2: 302e fffe              movew %fp@(-2),%d0
1be6: e348                   lslw #1,%d0
1be8: 41ed ae10              lea %a5@(-20976),%a0
1bec: 3d70 0000 ffea         movew %a0@(0,%d0:w),%fp@(-22)
1bf2: 302e fffc              movew %fp@(-4),%d0
1bf6: e348                   lslw #1,%d0
1bf8: 41ed ae10              lea %a5@(-20976),%a0
1bfc: 3d70 0000 ffe8         movew %a0@(0,%d0:w),%fp@(-24)
1c02: 302e ffea              movew %fp@(-22),%d0
1c06: c1fc 0060              mulsw #96,%d0
1c0a: 322e ffe8              movew %fp@(-24),%d1
1c0e: d041                   addw %d1,%d0
1c10: 7200                   moveq #0,%d1
1c12: 41ed d632              lea %a5@(-10702),%a0
1c16: 1230 0000              moveb %a0@(0,%d0:w),%d1
1c1a: 3f01                   movew %d1,%sp@-
1c1c: 486e ffc8              pea %fp@(-56)
1c20: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1c24: 486e ffc8              pea %fp@(-56)
1c28: 3f3c 00fe              movew #254,%sp@-
1c2c: 3f3c 00ff              movew #255,%sp@-
1c30: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
1c34: 486e ffc8              pea %fp@(-56)
1c38: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
1c3c: 56c0                   sne %d0
1c3e: 4400                   negb %d0
1c40: 322e ffea              movew %fp@(-22),%d1
1c44: 5441                   addqw #2,%d1
1c46: c3fc 0060              mulsw #96,%d1
1c4a: 342e ffe8              movew %fp@(-24),%d2
1c4e: d242                   addw %d2,%d1
1c50: 7400                   moveq #0,%d2
1c52: 41ed d632              lea %a5@(-10702),%a0
1c56: 1430 1000              moveb %a0@(0,%d1:w),%d2
1c5a: 3f02                   movew %d2,%sp@-
1c5c: 486e ffa8              pea %fp@(-88)
1c60: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1c64: 486e ffa8              pea %fp@(-88)
1c68: 3f3c 00fe              movew #254,%sp@-
1c6c: 3f3c 00ff              movew #255,%sp@-
1c70: 2600                   movel %d0,%d3
1c72: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
1c76: 486e ffa8              pea %fp@(-88)
1c7a: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
1c7e: 56c0                   sne %d0
1c80: 4400                   negb %d0
1c82: 8600                   orb %d0,%d3
1c84: 302e ffea              movew %fp@(-22),%d0
1c88: c1fc 0060              mulsw #96,%d0
1c8c: 322e ffe8              movew %fp@(-24),%d1
1c90: 5441                   addqw #2,%d1
1c92: d041                   addw %d1,%d0
1c94: 7200                   moveq #0,%d1
1c96: 41ed d632              lea %a5@(-10702),%a0
1c9a: 1230 0000              moveb %a0@(0,%d0:w),%d1
1c9e: 3f01                   movew %d1,%sp@-
1ca0: 486e ff88              pea %fp@(-120)
1ca4: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1ca8: 486e ff88              pea %fp@(-120)
1cac: 3f3c 00fe              movew #254,%sp@-
1cb0: 3f3c 00ff              movew #255,%sp@-
1cb4: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
1cb8: 486e ff88              pea %fp@(-120)
1cbc: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
1cc0: 56c0                   sne %d0
1cc2: 4400                   negb %d0
1cc4: 8600                   orb %d0,%d3
1cc6: 302e ffea              movew %fp@(-22),%d0
1cca: 5440                   addqw #2,%d0
1ccc: c1fc 0060              mulsw #96,%d0
1cd0: 322e ffe8              movew %fp@(-24),%d1
1cd4: 5441                   addqw #2,%d1
1cd6: d041                   addw %d1,%d0
1cd8: 7200                   moveq #0,%d1
1cda: 41ed d632              lea %a5@(-10702),%a0
1cde: 1230 0000              moveb %a0@(0,%d0:w),%d1
1ce2: 3f01                   movew %d1,%sp@-
1ce4: 486e ff68              pea %fp@(-152)
1ce8: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1cec: 486e ff68              pea %fp@(-152)
1cf0: 3f3c 00fe              movew #254,%sp@-
1cf4: 3f3c 00ff              movew #255,%sp@-
1cf8: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
1cfc: 486e ff68              pea %fp@(-152)
1d00: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
1d04: 56c0                   sne %d0
1d06: 4400                   negb %d0
1d08: 8600                   orb %d0,%d3
1d0a: 6700 0006              beqw 0x1d12
1d0e: 6000 026a              braw 0x1f7a
1d12: 302e ffea              movew %fp@(-22),%d0
1d16: c1fc 0060              mulsw #96,%d0
1d1a: 322e ffe8              movew %fp@(-24),%d1
1d1e: d041                   addw %d1,%d0
1d20: 7200                   moveq #0,%d1
1d22: 41ed d632              lea %a5@(-10702),%a0
1d26: 1230 0000              moveb %a0@(0,%d0:w),%d1
1d2a: 3f01                   movew %d1,%sp@-
1d2c: 486e ffc8              pea %fp@(-56)
1d30: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1d34: 486e ffc8              pea %fp@(-56)
1d38: 3f3c 0020              movew #32,%sp@-
1d3c: 3f3c 00e0              movew #224,%sp@-
1d40: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
1d44: 486e ffc8              pea %fp@(-56)
1d48: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
1d4c: 6700 0024              beqw 0x1d72
1d50: 3f2e 0008              movew %fp@(8),%sp@-
1d54: 302e ffea              movew %fp@(-22),%d0
1d58: c1fc 0060              mulsw #96,%d0
1d5c: 322e ffe8              movew %fp@(-24),%d1
1d60: d041                   addw %d1,%d0
1d62: 7200                   moveq #0,%d1
1d64: 41ed d632              lea %a5@(-10702),%a0
1d68: 1230 0000              moveb %a0@(0,%d0:w),%d1
1d6c: 3f01                   movew %d1,%sp@-
1d6e: 4ead 05ca              jsr %a5@(1482)   ; JT[181] -> CODE10:1862
1d72: 302e ffea              movew %fp@(-22),%d0
1d76: 5440                   addqw #2,%d0
1d78: e348                   lslw #1,%d0
1d7a: 41ed abce              lea %a5@(-21554),%a0
1d7e: 3230 0000              movew %a0@(0,%d0:w),%d1
1d82: c3fc 0060              mulsw #96,%d1
1d86: 302e ffe8              movew %fp@(-24),%d0
1d8a: d240                   addw %d0,%d1
1d8c: 7000                   moveq #0,%d0
1d8e: 41ed d632              lea %a5@(-10702),%a0
1d92: 1030 1000              moveb %a0@(0,%d1:w),%d0
1d96: 3f00                   movew %d0,%sp@-
1d98: 486e ffc8              pea %fp@(-56)
1d9c: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1da0: 486e ffc8              pea %fp@(-56)
1da4: 3f3c 0020              movew #32,%sp@-
1da8: 3f3c 00e0              movew #224,%sp@-
1dac: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
1db0: 486e ffc8              pea %fp@(-56)
1db4: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
1db8: 6700 0030              beqw 0x1dea
1dbc: 3f2e 0008              movew %fp@(8),%sp@-
1dc0: 302e ffea              movew %fp@(-22),%d0
1dc4: 5440                   addqw #2,%d0
1dc6: e348                   lslw #1,%d0
1dc8: 41ed abce              lea %a5@(-21554),%a0
1dcc: 3230 0000              movew %a0@(0,%d0:w),%d1
1dd0: c3fc 0060              mulsw #96,%d1
1dd4: 302e ffe8              movew %fp@(-24),%d0
1dd8: d240                   addw %d0,%d1
1dda: 7000                   moveq #0,%d0
1ddc: 41ed d632              lea %a5@(-10702),%a0
1de0: 1030 1000              moveb %a0@(0,%d1:w),%d0
1de4: 3f00                   movew %d0,%sp@-
1de6: 4ead 05ca              jsr %a5@(1482)   ; JT[181] -> CODE10:1862
1dea: 302e ffea              movew %fp@(-22),%d0
1dee: c1fc 0060              mulsw #96,%d0
1df2: 322e ffe8              movew %fp@(-24),%d1
1df6: 5441                   addqw #2,%d1
1df8: e349                   lslw #1,%d1
1dfa: 41ed abce              lea %a5@(-21554),%a0
1dfe: 3430 1000              movew %a0@(0,%d1:w),%d2
1e02: d042                   addw %d2,%d0
1e04: 7200                   moveq #0,%d1
1e06: 41ed d632              lea %a5@(-10702),%a0
1e0a: 1230 0000              moveb %a0@(0,%d0:w),%d1
1e0e: 3f01                   movew %d1,%sp@-
1e10: 486e ffc8              pea %fp@(-56)
1e14: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1e18: 486e ffc8              pea %fp@(-56)
1e1c: 3f3c 0020              movew #32,%sp@-
1e20: 3f3c 00e0              movew #224,%sp@-
1e24: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
1e28: 486e ffc8              pea %fp@(-56)
1e2c: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
1e30: 6700 0030              beqw 0x1e62
1e34: 3f2e 0008              movew %fp@(8),%sp@-
1e38: 302e ffea              movew %fp@(-22),%d0
1e3c: c1fc 0060              mulsw #96,%d0
1e40: 322e ffe8              movew %fp@(-24),%d1
1e44: 5441                   addqw #2,%d1
1e46: e349                   lslw #1,%d1
1e48: 41ed abce              lea %a5@(-21554),%a0
1e4c: 3430 1000              movew %a0@(0,%d1:w),%d2
1e50: d042                   addw %d2,%d0
1e52: 7200                   moveq #0,%d1
1e54: 41ed d632              lea %a5@(-10702),%a0
1e58: 1230 0000              moveb %a0@(0,%d0:w),%d1
1e5c: 3f01                   movew %d1,%sp@-
1e5e: 4ead 05ca              jsr %a5@(1482)   ; JT[181] -> CODE10:1862
1e62: 302e ffea              movew %fp@(-22),%d0
1e66: 5440                   addqw #2,%d0
1e68: e348                   lslw #1,%d0
1e6a: 41ed abce              lea %a5@(-21554),%a0
1e6e: 3230 0000              movew %a0@(0,%d0:w),%d1
1e72: c3fc 0060              mulsw #96,%d1
1e76: 302e ffe8              movew %fp@(-24),%d0
1e7a: 5440                   addqw #2,%d0
1e7c: e348                   lslw #1,%d0
1e7e: 41ed abce              lea %a5@(-21554),%a0
1e82: 3430 0000              movew %a0@(0,%d0:w),%d2
1e86: d242                   addw %d2,%d1
1e88: 7000                   moveq #0,%d0
1e8a: 41ed d632              lea %a5@(-10702),%a0
1e8e: 1030 1000              moveb %a0@(0,%d1:w),%d0
1e92: 3f00                   movew %d0,%sp@-
1e94: 486e ffc8              pea %fp@(-56)
1e98: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1e9c: 486e ffc8              pea %fp@(-56)
1ea0: 3f3c 0020              movew #32,%sp@-
1ea4: 3f3c 00e0              movew #224,%sp@-
1ea8: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
1eac: 486e ffc8              pea %fp@(-56)
1eb0: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
1eb4: 6700 003c              beqw 0x1ef2
1eb8: 3f2e 0008              movew %fp@(8),%sp@-
1ebc: 302e ffea              movew %fp@(-22),%d0
1ec0: 5440                   addqw #2,%d0
1ec2: e348                   lslw #1,%d0
1ec4: 41ed abce              lea %a5@(-21554),%a0
1ec8: 3230 0000              movew %a0@(0,%d0:w),%d1
1ecc: c3fc 0060              mulsw #96,%d1
1ed0: 302e ffe8              movew %fp@(-24),%d0
1ed4: 5440                   addqw #2,%d0
1ed6: e348                   lslw #1,%d0
1ed8: 41ed abce              lea %a5@(-21554),%a0
1edc: 3430 0000              movew %a0@(0,%d0:w),%d2
1ee0: d242                   addw %d2,%d1
1ee2: 7000                   moveq #0,%d0
1ee4: 41ed d632              lea %a5@(-10702),%a0
1ee8: 1030 1000              moveb %a0@(0,%d1:w),%d0
1eec: 3f00                   movew %d0,%sp@-
1eee: 4ead 05ca              jsr %a5@(1482)   ; JT[181] -> CODE10:1862
1ef2: 3f2e ffea              movew %fp@(-22),%sp@-
1ef6: 3f2e ffe8              movew %fp@(-24),%sp@-
1efa: 302e 0008              movew %fp@(8),%d0
1efe: 0640 00fd              addiw #253,%d0
1f02: 3f00                   movew %d0,%sp@-
1f04: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
1f08: 302e 0008              movew %fp@(8),%d0
1f0c: c1fc 0026              mulsw #38,%d0
1f10: 41ed a3f4              lea %a5@(-23564),%a0
1f14: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1f18: 302e 0008              movew %fp@(8),%d0
1f1c: c1fc 0026              mulsw #38,%d0
1f20: 41ed a3f2              lea %a5@(-23566),%a0
1f24: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1f28: 4267                   clrw %sp@-
1f2a: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
1f2e: 302e 0008              movew %fp@(8),%d0
1f32: c1fc 0026              mulsw #38,%d0
1f36: 41ed a3f2              lea %a5@(-23566),%a0
1f3a: 4870 0000              pea %a0@(0,%d0:w)
1f3e: 3f2e ffea              movew %fp@(-22),%sp@-
1f42: 3f2e ffe8              movew %fp@(-24),%sp@-
1f46: a880                   TRAP _SetPt
1f48: 3f3c 000d              movew #13,%sp@-
1f4c: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
1f50: 0c6e 0001 0008         cmpiw #1,%fp@(8)
1f56: 6600 000c              bnew 0x1f64
1f5a: 3b7c 0002 a1fe         movew #2,%a5@(-24066)
1f60: 6000 0008              braw 0x1f6a
1f64: 3b7c 0002 a1fc         movew #2,%a5@(-24068)
1f6a: 6000 000e              braw 0x1f7a
1f6e: 102e ffec              moveb %fp@(-20),%d0
1f72: b02e ffed              cmpb %fp@(-19),%d0
1f76: 6600 fba6              bnew 0x1b1e
1f7a: 4cdf 0018              moveml %sp@+,%d3-%d4
1f7e: 4e5e                   unlk %fp
1f80: 205f                   moveal %sp@+,%a0
1f82: 5c8f                   addql #6,%sp
1f84: 4ed0                   jmp %a0@

; ===== entry JT[183] A5+1498 =====
1f86: 4e56 fffc              linkw %fp,#-4
1f8a: 48e7 0020              moveml %a2,%sp@-
1f8e: 302e 000c              movew %fp@(12),%d0
1f92: e348                   lslw #1,%d0
1f94: 41ed ad50              lea %a5@(-21168),%a0
1f98: 3d70 0000 fffe         movew %a0@(0,%d0:w),%fp@(-2)
1f9e: 302e 000a              movew %fp@(10),%d0
1fa2: e348                   lslw #1,%d0
1fa4: 41ed ad50              lea %a5@(-21168),%a0
1fa8: 3d70 0000 fffc         movew %a0@(0,%d0:w),%fp@(-4)
1fae: 302e fffe              movew %fp@(-2),%d0
1fb2: eb48                   lslw #5,%d0
1fb4: 322e fffc              movew %fp@(-4),%d1
1fb8: d041                   addw %d1,%d0
1fba: 41ed fa32              lea %a5@(-1486),%a0
1fbe: 1230 0000              moveb %a0@(0,%d0:w),%d1
1fc2: 0c01 0039              cmpib #57,%d1
1fc6: 6d00 00be              bltw 0x2086
1fca: 0c01 003b              cmpib #59,%d1
1fce: 6e00 00b6              bgtw 0x2086
1fd2: 302e 0008              movew %fp@(8),%d0
1fd6: c1fc 0026              mulsw #38,%d0
1fda: 45ed a3d8              lea %a5@(-23592),%a2
1fde: 45f2 0000              lea %a2@(0,%d0:w),%a2
1fe2: 302e fffe              movew %fp@(-2),%d0
1fe6: eb48                   lslw #5,%d0
1fe8: 322e fffc              movew %fp@(-4),%d1
1fec: d041                   addw %d1,%d0
1fee: 41ed fa32              lea %a5@(-1486),%a0
1ff2: 0c30 003a 0000         cmpib #58,%a0@(0,%d0:w)
1ff8: 6600 0008              bnew 0x2002
1ffc: 3b7c 0004 a200         movew #4,%a5@(-24064)
2002: 302e fffe              movew %fp@(-2),%d0
2006: eb48                   lslw #5,%d0
2008: 322e fffc              movew %fp@(-4),%d1
200c: d041                   addw %d1,%d0
200e: 41ed fa32              lea %a5@(-1486),%a0
2012: 0c30 003b 0000         cmpib #59,%a0@(0,%d0:w)
2018: 6600 0008              bnew 0x2022
201c: 3b7c 0008 a200         movew #8,%a5@(-24064)
2022: 157c 0004 0003         moveb #4,%a2@(3)
2028: 157c 0003 0001         moveb #3,%a2@(1)
202e: 157c 0009 0002         moveb #9,%a2@(2)
2034: 3f2a 001c              movew %a2@(28),%sp@-
2038: 3f2a 001a              movew %a2@(26),%sp@-
203c: 4267                   clrw %sp@-
203e: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
2042: 486a 001a              pea %a2@(26)
2046: 302e fffe              movew %fp@(-2),%d0
204a: e348                   lslw #1,%d0
204c: 41ed ae10              lea %a5@(-20976),%a0
2050: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
2054: 302e fffc              movew %fp@(-4),%d0
2058: e348                   lslw #1,%d0
205a: 41ed ae10              lea %a5@(-20976),%a0
205e: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
2062: a880                   TRAP _SetPt
2064: 3f2a 001c              movew %a2@(28),%sp@-
2068: 3f2a 001a              movew %a2@(26),%sp@-
206c: 302e 0008              movew %fp@(8),%d0
2070: 0640 00fd              addiw #253,%d0
2074: 3f00                   movew %d0,%sp@-
2076: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
207a: 3f3c 0001              movew #1,%sp@-
207e: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
2082: 6000 003a              braw 0x20be
2086: 0c01 0008              cmpib #8,%d1
208a: 6d00 0012              bltw 0x209e
208e: 0c01 000a              cmpib #10,%d1
2092: 6e00 000a              bgtw 0x209e
2096: 4ead 05a2              jsr %a5@(1442)   ; JT[176] -> CODE10:0486
209a: 6000 0022              braw 0x20be
209e: 0c01 003c              cmpib #60,%d1
20a2: 6d00 001a              bltw 0x20be
20a6: 0c01 003e              cmpib #62,%d1
20aa: 6e00 0012              bgtw 0x20be
20ae: 3f2e 000c              movew %fp@(12),%sp@-
20b2: 3f2e 000a              movew %fp@(10),%sp@-
20b6: 3f2e 0008              movew %fp@(8),%sp@-
20ba: 4ead 05d2              jsr %a5@(1490)   ; JT[182] -> CODE10:18f2
20be: 4cdf 0400              moveml %sp@+,%a2
20c2: 4e5e                   unlk %fp
20c4: 205f                   moveal %sp@+,%a0
20c6: 5c8f                   addql #6,%sp
20c8: 4ed0                   jmp %a0@

; ===== entry JT[184] A5+1506 =====
20ca: 4e56 ffd4              linkw %fp,#-44
20ce: 48e7 0020              moveml %a2,%sp@-
20d2: 302e 000c              movew %fp@(12),%d0
20d6: c1fc 0026              mulsw #38,%d0
20da: 45ed a3d8              lea %a5@(-23592),%a2
20de: 45f2 0000              lea %a2@(0,%d0:w),%a2
20e2: 102a 0003              moveb %a2@(3),%d0
20e6: 0c00 0004              cmpib #4,%d0
20ea: 6600 00ac              bnew 0x2198
20ee: 102a 0001              moveb %a2@(1),%d0
20f2: 0c00 0003              cmpib #3,%d0
20f6: 6600 0026              bnew 0x211e
20fa: 102a 0002              moveb %a2@(2),%d0
20fe: 4880                   extw %d0
2100: 41ed bd94              lea %a5@(-17004),%a0
2104: 1570 0000 0002         moveb %a0@(0,%d0:w),%a2@(2)
210a: 0c2a 0009 0002         cmpib #9,%a2@(2)
2110: 6600 0008              bnew 0x211a
2114: 157c 0006 0001         moveb #6,%a2@(1)
211a: 6000 0078              braw 0x2194
211e: 0c00 0006              cmpib #6,%d0
2122: 6600 0070              bnew 0x2194
2126: 102a 0002              moveb %a2@(2),%d0
212a: 4880                   extw %d0
212c: 41ed bd94              lea %a5@(-17004),%a0
2130: 1570 0000 0002         moveb %a0@(0,%d0:w),%a2@(2)
2136: 0c2a 000c 0002         cmpib #12,%a2@(2)
213c: 6600 0056              bnew 0x2194
2140: 3f2a 001c              movew %a2@(28),%sp@-
2144: 3f2a 001a              movew %a2@(26),%sp@-
2148: 3f3c 00fb              movew #251,%sp@-
214c: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
2150: 0c6e 0001 000c         cmpiw #1,%fp@(12)
2156: 6600 0018              bnew 0x2170
215a: 422d a207              clrb %a5@(-24057)
215e: 4a6d a1fa              tstw %a5@(-24070)
2162: 6600 0008              bnew 0x216c
2166: 3b7c ffff a1fa         movew #-1,%a5@(-24070)
216c: 6000 0014              braw 0x2182
2170: 422d a206              clrb %a5@(-24058)
2174: 4a6d a1f8              tstw %a5@(-24072)
2178: 6600 0008              bnew 0x2182
217c: 3b7c ffff a1f8         movew #-1,%a5@(-24072)
2182: 102d a207              moveb %a5@(-24057),%d0
2186: 802d a206              orb %a5@(-24058),%d0
218a: 6600 0008              bnew 0x2194
218e: 1b7c 0004 aaff         moveb #4,%a5@(-21761)
2194: 6000 072e              braw 0x28c4
2198: 0c00 0003              cmpib #3,%d0
219c: 6600 01e0              bnew 0x237e
21a0: 102a 0001              moveb %a2@(1),%d0
21a4: 4880                   extw %d0
21a6: 5240                   addqw #1,%d0
21a8: 48c0                   extl %d0
21aa: 81fc 0004              divsw #4,%d0
21ae: 4840                   swap %d0
21b0: 1540 0001              moveb %d0,%a2@(1)
21b4: 157c 0001 0003         moveb #1,%a2@(3)
21ba: 2f07                   movel %d7,%sp@-
21bc: 7001                   moveq #1,%d0
21be: 7e03                   moveq #3,%d7
21c0: 9e40                   subw %d0,%d7
21c2: 6d00 01b4              bltw 0x2378
21c6: 3d40 fffa              movew %d0,%fp@(-6)
21ca: 102a 0002              moveb %a2@(2),%d0
21ce: 4880                   extw %d0
21d0: c1fc 000c              mulsw #12,%d0
21d4: 322e fffa              movew %fp@(-6),%d1
21d8: e549                   lslw #2,%d1
21da: d041                   addw %d1,%d0
21dc: 322a 001c              movew %a2@(28),%d1
21e0: 41ed ae6a              lea %a5@(-20886),%a0
21e4: d270 0000              addw %a0@(0,%d0:w),%d1
21e8: e349                   lslw #1,%d1
21ea: 41ed abce              lea %a5@(-21554),%a0
21ee: 3030 1000              movew %a0@(0,%d1:w),%d0
21f2: c1fc 0060              mulsw #96,%d0
21f6: 122a 0002              moveb %a2@(2),%d1
21fa: 4881                   extw %d1
21fc: c3fc 000c              mulsw #12,%d1
2200: 342e fffa              movew %fp@(-6),%d2
2204: e54a                   lslw #2,%d2
2206: d242                   addw %d2,%d1
2208: 342a 001a              movew %a2@(26),%d2
220c: 41ed ae68              lea %a5@(-20888),%a0
2210: d470 1000              addw %a0@(0,%d1:w),%d2
2214: e34a                   lslw #1,%d2
2216: 41ed abce              lea %a5@(-21554),%a0
221a: 3230 2000              movew %a0@(0,%d2:w),%d1
221e: d041                   addw %d1,%d0
2220: 7200                   moveq #0,%d1
2222: 41ed d632              lea %a5@(-10702),%a0
2226: 1230 0000              moveb %a0@(0,%d0:w),%d1
222a: 3d41 fff6              movew %d1,%fp@(-10)
222e: 3f2e fff6              movew %fp@(-10),%sp@-
2232: 486e ffd4              pea %fp@(-44)
2236: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
223a: 486e ffd4              pea %fp@(-44)
223e: 3f3c 0020              movew #32,%sp@-
2242: 3f3c 00e0              movew #224,%sp@-
2246: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
224a: 486e ffd4              pea %fp@(-44)
224e: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
2252: 6700 0088              beqw 0x22dc
2256: 302e fff6              movew %fp@(-10),%d0
225a: c1fc 000e              mulsw #14,%d0
225e: 41ed b0de              lea %a5@(-20258),%a0
2262: 0c30 0006 0000         cmpib #6,%a0@(0,%d0:w)
2268: 6700 006e              beqw 0x22d8
226c: 3f2e fff6              movew %fp@(-10),%sp@-
2270: 4ead 046a              jsr %a5@(1130)   ; JT[137] -> CODE7:1868
2274: 202a 0022              movel %a2@(34),%d0
2278: 0680 0000 0019         addil #25,%d0
227e: 2540 0022              movel %d0,%a2@(34)
2282: 0c6a 0001 0012         cmpiw #1,%a2@(18)
2288: 6f00 0018              blew 0x22a2
228c: 3f2e fff6              movew %fp@(-10),%sp@-
2290: 4ead 046a              jsr %a5@(1130)   ; JT[137] -> CODE7:1868
2294: 202a 0022              movel %a2@(34),%d0
2298: 0680 0000 0019         addil #25,%d0
229e: 2540 0022              movel %d0,%a2@(34)
22a2: 3b7c 0180 a1f6         movew #384,%a5@(-24074)
22a8: 302e fff6              movew %fp@(-10),%d0
22ac: c1fc 000e              mulsw #14,%d0
22b0: 41ed b0e4              lea %a5@(-20252),%a0
22b4: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
22b8: 302e fff6              movew %fp@(-10),%d0
22bc: c1fc 000e              mulsw #14,%d0
22c0: 41ed b0e2              lea %a5@(-20254),%a0
22c4: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
22c8: 1f3c 0007              moveb #7,%sp@-
22cc: 1f3c 0001              moveb #1,%sp@-
22d0: 2f2a 001a              movel %a2@(26),%sp@-
22d4: 4ead 043a              jsr %a5@(1082)   ; JT[131] -> CODE7:133a
22d8: 6000 05ee              braw 0x28c8
22dc: 3f2e fff6              movew %fp@(-10),%sp@-
22e0: 486e ffd4              pea %fp@(-44)
22e4: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
22e8: 486e ffd4              pea %fp@(-44)
22ec: 3f3c 0011              movew #17,%sp@-
22f0: 3f3c 001f              movew #31,%sp@-
22f4: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
22f8: 486e ffd4              pea %fp@(-44)
22fc: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
2300: 6700 006e              beqw 0x2370
2304: 102a 0002              moveb %a2@(2),%d0
2308: 4880                   extw %d0
230a: c1fc 000c              mulsw #12,%d0
230e: 322e fffa              movew %fp@(-6),%d1
2312: e549                   lslw #2,%d1
2314: d041                   addw %d1,%d0
2316: 322a 001c              movew %a2@(28),%d1
231a: 41ed ae6a              lea %a5@(-20886),%a0
231e: d270 0000              addw %a0@(0,%d0:w),%d1
2322: e349                   lslw #1,%d1
2324: 41ed abce              lea %a5@(-21554),%a0
2328: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
232c: 102a 0002              moveb %a2@(2),%d0
2330: 4880                   extw %d0
2332: c1fc 000c              mulsw #12,%d0
2336: 322e fffa              movew %fp@(-6),%d1
233a: e549                   lslw #2,%d1
233c: d041                   addw %d1,%d0
233e: 322a 001a              movew %a2@(26),%d1
2342: 41ed ae68              lea %a5@(-20888),%a0
2346: d270 0000              addw %a0@(0,%d0:w),%d1
234a: e349                   lslw #1,%d1
234c: 41ed abce              lea %a5@(-21554),%a0
2350: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
2354: 4ead 045a              jsr %a5@(1114)   ; JT[135] -> CODE7:171a
2358: 202a 0022              movel %a2@(34),%d0
235c: 0680 0000 000a         addil #10,%d0
2362: 2540 0022              movel %d0,%a2@(34)
2366: 3b7c 0180 a1f6         movew #384,%a5@(-24074)
236c: 6000 0560              braw 0x28ce
2370: 526e fffa              addqw #1,%fp@(-6)
2374: 51cf fe54              dbf %d7,0x21ca
2378: 2e1f                   movel %sp@+,%d7
237a: 6000 0548              braw 0x28c4
237e: 0c00 0002              cmpib #2,%d0
2382: 6600 00c2              bnew 0x2446
2386: 302e 000c              movew %fp@(12),%d0
238a: 0640 000f              addiw #15,%d0
238e: 3f00                   movew %d0,%sp@-
2390: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
2394: 157c 0001 0001         moveb #1,%a2@(1)
239a: 157c 0001 0003         moveb #1,%a2@(3)
23a0: 486a 001c              pea %a2@(28)
23a4: 486a 001a              pea %a2@(26)
23a8: 4227                   clrb %sp@-
23aa: 302e 000c              movew %fp@(12),%d0
23ae: 0640 00fd              addiw #253,%d0
23b2: 3f00                   movew %d0,%sp@-
23b4: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE7:0246
23b8: 302e 000c              movew %fp@(12),%d0
23bc: c1fc 000c              mulsw #12,%d0
23c0: 1212                   moveb %a2@,%d1
23c2: 4881                   extw %d1
23c4: 5241                   addqw #1,%d1
23c6: 43ed b020              lea %a5@(-20448),%a1
23ca: 1381 0000              moveb %d1,%a1@(0,%d0:w)
23ce: 302e 000c              movew %fp@(12),%d0
23d2: c1fc 000c              mulsw #12,%d0
23d6: 41ed b026              lea %a5@(-20442),%a0
23da: 4870 0000              pea %a0@(0,%d0:w)
23de: 102a 0002              moveb %a2@(2),%d0
23e2: 4880                   extw %d0
23e4: e548                   lslw #2,%d0
23e6: 41ed af0a              lea %a5@(-20726),%a0
23ea: 3230 0000              movew %a0@(0,%d0:w),%d1
23ee: e349                   lslw #1,%d1
23f0: d26a 001c              addw %a2@(28),%d1
23f4: e349                   lslw #1,%d1
23f6: 41ed abce              lea %a5@(-21554),%a0
23fa: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
23fe: 102a 0002              moveb %a2@(2),%d0
2402: 4880                   extw %d0
2404: e548                   lslw #2,%d0
2406: 41ed af08              lea %a5@(-20728),%a0
240a: 3230 0000              movew %a0@(0,%d0:w),%d1
240e: e349                   lslw #1,%d1
2410: d26a 001a              addw %a2@(26),%d1
2414: e349                   lslw #1,%d1
2416: 41ed abce              lea %a5@(-21554),%a0
241a: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
241e: a880                   TRAP _SetPt
2420: 302e 000c              movew %fp@(12),%d0
2424: c1fc 000c              mulsw #12,%d0
2428: 43ed b02a              lea %a5@(-20438),%a1
242c: 13aa 0002 0000         moveb %a2@(2),%a1@(0,%d0:w)
2432: 302e 000c              movew %fp@(12),%d0
2436: c1fc 000c              mulsw #12,%d0
243a: 41ed b02b              lea %a5@(-20437),%a0
243e: 4230 0000              clrb %a0@(0,%d0:w)
2442: 6000 0480              braw 0x28c4
2446: 0c00 0001              cmpib #1,%d0
244a: 6600 0478              bnew 0x28c4
244e: 4a2e 0008              tstb %fp@(8)
2452: 6700 0068              beqw 0x24bc
2456: 4a2e 000a              tstb %fp@(10)
245a: 6700 0008              beqw 0x2464
245e: 156e 000a 0002         moveb %fp@(10),%a2@(2)
2464: 302e 000c              movew %fp@(12),%d0
2468: c1fc 000c              mulsw #12,%d0
246c: 41ed b020              lea %a5@(-20448),%a0
2470: 4a30 0000              tstb %a0@(0,%d0:w)
2474: 6600 002a              bnew 0x24a0
2478: 157c 0002 0003         moveb #2,%a2@(3)
247e: 157c 0004 0001         moveb #4,%a2@(1)
2484: 486a 001c              pea %a2@(28)
2488: 486a 001a              pea %a2@(26)
248c: 4227                   clrb %sp@-
248e: 302e 000c              movew %fp@(12),%d0
2492: 0640 00fd              addiw #253,%d0
2496: 3f00                   movew %d0,%sp@-
2498: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE7:0246
249c: 6000 001a              braw 0x24b8
24a0: 486a 001c              pea %a2@(28)
24a4: 486a 001a              pea %a2@(26)
24a8: 4227                   clrb %sp@-
24aa: 302e 000c              movew %fp@(12),%d0
24ae: 0640 00fd              addiw #253,%d0
24b2: 3f00                   movew %d0,%sp@-
24b4: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE7:0246
24b8: 6000 040a              braw 0x28c4
24bc: 4a2e 000a              tstb %fp@(10)
24c0: 6600 001e              bnew 0x24e0
24c4: 486a 001c              pea %a2@(28)
24c8: 486a 001a              pea %a2@(26)
24cc: 4227                   clrb %sp@-
24ce: 302e 000c              movew %fp@(12),%d0
24d2: 0640 00fd              addiw #253,%d0
24d6: 3f00                   movew %d0,%sp@-
24d8: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE7:0246
24dc: 6000 03e6              braw 0x28c4
24e0: 558f                   subql #2,%sp
24e2: 102e 000a              moveb %fp@(10),%d0
24e6: 4880                   extw %d0
24e8: c1fc 000c              mulsw #12,%d0
24ec: 322a 001c              movew %a2@(28),%d1
24f0: 41ed ae72              lea %a5@(-20878),%a0
24f4: d270 0000              addw %a0@(0,%d0:w),%d1
24f8: 3f01                   movew %d1,%sp@-
24fa: 102e 000a              moveb %fp@(10),%d0
24fe: 4880                   extw %d0
2500: c1fc 000c              mulsw #12,%d0
2504: 322a 001a              movew %a2@(26),%d1
2508: 41ed ae70              lea %a5@(-20880),%a0
250c: d270 0000              addw %a0@(0,%d0:w),%d1
2510: 3f01                   movew %d1,%sp@-
2512: 4ead 0442              jsr %a5@(1090)   ; JT[132] -> CODE7:13c2
2516: 4a1f                   tstb %sp@+
2518: 6700 03aa              beqw 0x28c4
251c: 156e 000a 0002         moveb %fp@(10),%a2@(2)
2522: 102a 0001              moveb %a2@(1),%d0
2526: 4880                   extw %d0
2528: 5240                   addqw #1,%d0
252a: 48c0                   extl %d0
252c: 81fc 0004              divsw #4,%d0
2530: 4840                   swap %d0
2532: 1540 0001              moveb %d0,%a2@(1)
2536: 102e 000a              moveb %fp@(10),%d0
253a: 4880                   extw %d0
253c: 3f00                   movew %d0,%sp@-
253e: 486e ffd4              pea %fp@(-44)
2542: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
2546: 486e ffd4              pea %fp@(-44)
254a: 3f3c 0009              movew #9,%sp@-
254e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
2552: 486e ffd4              pea %fp@(-44)
2556: 3f3c 0003              movew #3,%sp@-
255a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
255e: 486e ffd4              pea %fp@(-44)
2562: 3f3c 000c              movew #12,%sp@-
2566: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
256a: 486e ffd4              pea %fp@(-44)
256e: 3f3c 0006              movew #6,%sp@-
2572: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
2576: 486e ffd4              pea %fp@(-44)
257a: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
257e: 6700 011a              beqw 0x269a
2582: 102e 000a              moveb %fp@(10),%d0
2586: 4880                   extw %d0
2588: c1fc 000c              mulsw #12,%d0
258c: 322a 001c              movew %a2@(28),%d1
2590: 41ed ae6e              lea %a5@(-20882),%a0
2594: d270 0000              addw %a0@(0,%d0:w),%d1
2598: e349                   lslw #1,%d1
259a: 41ed abce              lea %a5@(-21554),%a0
259e: 3030 1000              movew %a0@(0,%d1:w),%d0
25a2: c1fc 0060              mulsw #96,%d0
25a6: 122e 000a              moveb %fp@(10),%d1
25aa: 4881                   extw %d1
25ac: c3fc 000c              mulsw #12,%d1
25b0: 342a 001a              movew %a2@(26),%d2
25b4: 41ed ae6c              lea %a5@(-20884),%a0
25b8: d470 1000              addw %a0@(0,%d1:w),%d2
25bc: e34a                   lslw #1,%d2
25be: 41ed abce              lea %a5@(-21554),%a0
25c2: 3230 2000              movew %a0@(0,%d2:w),%d1
25c6: d041                   addw %d1,%d0
25c8: 7200                   moveq #0,%d1
25ca: 41ed d632              lea %a5@(-10702),%a0
25ce: 1230 0000              moveb %a0@(0,%d0:w),%d1
25d2: 3f01                   movew %d1,%sp@-
25d4: 486e ffd4              pea %fp@(-44)
25d8: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
25dc: 486e ffd4              pea %fp@(-44)
25e0: 3f3c 00fd              movew #253,%sp@-
25e4: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
25e8: 486e ffd4              pea %fp@(-44)
25ec: 3f3c 00fc              movew #252,%sp@-
25f0: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
25f4: 486e ffd4              pea %fp@(-44)
25f8: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
25fc: 6700 0010              beqw 0x260e
2600: 102e 000a              moveb %fp@(10),%d0
2604: 4880                   extw %d0
2606: 0240 0005              andiw #5,%d0
260a: 1d40 000a              moveb %d0,%fp@(10)
260e: 102e 000a              moveb %fp@(10),%d0
2612: 4880                   extw %d0
2614: c1fc 000c              mulsw #12,%d0
2618: 322a 001c              movew %a2@(28),%d1
261c: 41ed ae76              lea %a5@(-20874),%a0
2620: d270 0000              addw %a0@(0,%d0:w),%d1
2624: e349                   lslw #1,%d1
2626: 41ed abce              lea %a5@(-21554),%a0
262a: 3030 1000              movew %a0@(0,%d1:w),%d0
262e: c1fc 0060              mulsw #96,%d0
2632: 122e 000a              moveb %fp@(10),%d1
2636: 4881                   extw %d1
2638: c3fc 000c              mulsw #12,%d1
263c: 342a 001a              movew %a2@(26),%d2
2640: 41ed ae74              lea %a5@(-20876),%a0
2644: d470 1000              addw %a0@(0,%d1:w),%d2
2648: e34a                   lslw #1,%d2
264a: 41ed abce              lea %a5@(-21554),%a0
264e: 3230 2000              movew %a0@(0,%d2:w),%d1
2652: d041                   addw %d1,%d0
2654: 7200                   moveq #0,%d1
2656: 41ed d632              lea %a5@(-10702),%a0
265a: 1230 0000              moveb %a0@(0,%d0:w),%d1
265e: 3f01                   movew %d1,%sp@-
2660: 486e ffd4              pea %fp@(-44)
2664: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
2668: 486e ffd4              pea %fp@(-44)
266c: 3f3c 00fd              movew #253,%sp@-
2670: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
2674: 486e ffd4              pea %fp@(-44)
2678: 3f3c 00fc              movew #252,%sp@-
267c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
2680: 486e ffd4              pea %fp@(-44)
2684: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
2688: 6700 0010              beqw 0x269a
268c: 102e 000a              moveb %fp@(10),%d0
2690: 4880                   extw %d0
2692: 0240 000a              andiw #10,%d0
2696: 1d40 000a              moveb %d0,%fp@(10)
269a: 2f07                   movel %d7,%sp@-
269c: 7001                   moveq #1,%d0
269e: 7e03                   moveq #3,%d7
26a0: 9e40                   subw %d0,%d7
26a2: 6d00 0204              bltw 0x28a8
26a6: 3d40 fffa              movew %d0,%fp@(-6)
26aa: 102e 000a              moveb %fp@(10),%d0
26ae: 4880                   extw %d0
26b0: c1fc 000c              mulsw #12,%d0
26b4: 322e fffa              movew %fp@(-6),%d1
26b8: e549                   lslw #2,%d1
26ba: d041                   addw %d1,%d0
26bc: 322a 001c              movew %a2@(28),%d1
26c0: 41ed ae6a              lea %a5@(-20886),%a0
26c4: d270 0000              addw %a0@(0,%d0:w),%d1
26c8: e349                   lslw #1,%d1
26ca: 41ed abce              lea %a5@(-21554),%a0
26ce: 3d70 1000 fffe         movew %a0@(0,%d1:w),%fp@(-2)
26d4: 102e 000a              moveb %fp@(10),%d0
26d8: 4880                   extw %d0
26da: c1fc 000c              mulsw #12,%d0
26de: 322e fffa              movew %fp@(-6),%d1
26e2: e549                   lslw #2,%d1
26e4: d041                   addw %d1,%d0
26e6: 322a 001a              movew %a2@(26),%d1
26ea: 41ed ae68              lea %a5@(-20888),%a0
26ee: d270 0000              addw %a0@(0,%d0:w),%d1
26f2: e349                   lslw #1,%d1
26f4: 41ed abce              lea %a5@(-21554),%a0
26f8: 3d70 1000 fffc         movew %a0@(0,%d1:w),%fp@(-4)
26fe: 302e fffe              movew %fp@(-2),%d0
2702: c1fc 0060              mulsw #96,%d0
2706: 322e fffc              movew %fp@(-4),%d1
270a: d041                   addw %d1,%d0
270c: 7200                   moveq #0,%d1
270e: 41ed d632              lea %a5@(-10702),%a0
2712: 1230 0000              moveb %a0@(0,%d0:w),%d1
2716: 3d41 fff6              movew %d1,%fp@(-10)
271a: 302e fff6              movew %fp@(-10),%d0
271e: 0c40 0020              cmpiw #32,%d0
2722: 6d00 0084              bltw 0x27a8
2726: 0c40 00e0              cmpiw #224,%d0
272a: 6e00 007c              bgtw 0x27a8
272e: 302e fff6              movew %fp@(-10),%d0
2732: c1fc 000e              mulsw #14,%d0
2736: 41ed b0de              lea %a5@(-20258),%a0
273a: 0c30 0001 0000         cmpib #1,%a0@(0,%d0:w)
2740: 6600 0058              bnew 0x279a
2744: 3f2e 000c              movew %fp@(12),%sp@-
2748: 302e fff6              movew %fp@(-10),%d0
274c: c1fc 000e              mulsw #14,%d0
2750: 41ed b0e0              lea %a5@(-20256),%a0
2754: 3230 0000              movew %a0@(0,%d0:w),%d1
2758: c3fc 000a              mulsw #10,%d1
275c: 3f01                   movew %d1,%sp@-
275e: 302e fff6              movew %fp@(-10),%d0
2762: c1fc 000e              mulsw #14,%d0
2766: 41ed b0e0              lea %a5@(-20256),%a0
276a: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
276e: 4ead 0432              jsr %a5@(1074)   ; JT[130] -> CODE7:123a
2772: 3f2e fff6              movew %fp@(-10),%sp@-
2776: 4ead 0462              jsr %a5@(1122)   ; JT[136] -> CODE7:1834
277a: 202a 0022              movel %a2@(34),%d0
277e: 0680 0000 000a         addil #10,%d0
2784: 2540 0022              movel %d0,%a2@(34)
2788: 3f3c 0004              movew #4,%sp@-
278c: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
2790: 3b7c 0180 a1f6         movew #384,%a5@(-24074)
2796: 6000 0008              braw 0x27a0
279a: 157c 0003 0003         moveb #3,%a2@(3)
27a0: 6000 0132              braw 0x28d4
27a4: 6000 00fa              braw 0x28a0
27a8: 0c40 0011              cmpiw #17,%d0
27ac: 6d00 0052              bltw 0x2800
27b0: 0c40 001f              cmpiw #31,%d0
27b4: 6e00 004a              bgtw 0x2800
27b8: 1012                   moveb %a2@,%d0
27ba: 4880                   extw %d0
27bc: 3f00                   movew %d0,%sp@-
27be: 486e ffd4              pea %fp@(-44)
27c2: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
27c6: 486e ffd4              pea %fp@(-44)
27ca: 3f3c 0001              movew #1,%sp@-
27ce: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
27d2: 486e ffd4              pea %fp@(-44)
27d6: 3f3c 0002              movew #2,%sp@-
27da: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
27de: 486e ffd4              pea %fp@(-44)
27e2: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
27e6: 6700 0010              beqw 0x27f8
27ea: 157c 0003 0003         moveb #3,%a2@(3)
27f0: 6000 00e8              braw 0x28da
27f4: 6000 0006              braw 0x27fc
27f8: 6000 00e6              braw 0x28e0
27fc: 6000 00a2              braw 0x28a0
2800: 0c40 0001              cmpiw #1,%d0
2804: 6d00 0022              bltw 0x2828
2808: 0c40 0010              cmpiw #16,%d0
280c: 6e00 001a              bgtw 0x2828
2810: 3f2e fffe              movew %fp@(-2),%sp@-
2814: 3f2e fffc              movew %fp@(-4),%sp@-
2818: 3f2e 000c              movew %fp@(12),%sp@-
281c: 4ead 05ba              jsr %a5@(1466)   ; JT[179] -> CODE10:13b4
2820: 6000 00c4              braw 0x28e6
2824: 6000 007a              braw 0x28a0
2828: 0c40 00fb              cmpiw #251,%d0
282c: 6600 001a              bnew 0x2848
2830: 3f2e fffe              movew %fp@(-2),%sp@-
2834: 3f2e fffc              movew %fp@(-4),%sp@-
2838: 3f2e 000c              movew %fp@(12),%sp@-
283c: 4ead 05da              jsr %a5@(1498)   ; JT[183] -> CODE10:1f86
2840: 6000 00aa              braw 0x28ec
2844: 6000 005a              braw 0x28a0
2848: 0c40 00fa              cmpiw #250,%d0
284c: 6600 002e              bnew 0x287c
2850: 3f2e 000c              movew %fp@(12),%sp@-
2854: 302e fffe              movew %fp@(-2),%d0
2858: e348                   lslw #1,%d0
285a: 41ed ad50              lea %a5@(-21168),%a0
285e: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
2862: 302e fffc              movew %fp@(-4),%d0
2866: e348                   lslw #1,%d0
2868: 41ed ad50              lea %a5@(-21168),%a0
286c: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
2870: 4ead 0592              jsr %a5@(1426)   ; JT[174] -> CODE10:0194
2874: 6000 007c              braw 0x28f2
2878: 6000 0026              braw 0x28a0
287c: 0c40 00fd              cmpiw #253,%d0
2880: 6700 001a              beqw 0x289c
2884: 0c40 00fc              cmpiw #252,%d0
2888: 6700 0012              beqw 0x289c
288c: 0c40 00fe              cmpiw #254,%d0
2890: 6700 000a              beqw 0x289c
2894: 0c40 00ff              cmpiw #255,%d0
2898: 6600 0006              bnew 0x28a0
289c: 6000 005a              braw 0x28f8
28a0: 526e fffa              addqw #1,%fp@(-6)
28a4: 51cf fe04              dbf %d7,0x26aa
28a8: 2e1f                   movel %sp@+,%d7
28aa: 486a 001c              pea %a2@(28)
28ae: 486a 001a              pea %a2@(26)
28b2: 1f2e 000a              moveb %fp@(10),%sp@-
28b6: 302e 000c              movew %fp@(12),%d0
28ba: 0640 00fd              addiw #253,%d0
28be: 3f00                   movew %d0,%sp@-
28c0: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE7:0246
28c4: 6000 0038              braw 0x28fe
28c8: 2e1f                   movel %sp@+,%d7
28ca: 6000 fff8              braw 0x28c4
28ce: 2e1f                   movel %sp@+,%d7
28d0: 6000 fff2              braw 0x28c4
28d4: 2e1f                   movel %sp@+,%d7
28d6: 6000 ffec              braw 0x28c4
28da: 2e1f                   movel %sp@+,%d7
28dc: 6000 ffe6              braw 0x28c4
28e0: 2e1f                   movel %sp@+,%d7
28e2: 6000 ffe0              braw 0x28c4
28e6: 2e1f                   movel %sp@+,%d7
28e8: 6000 ffda              braw 0x28c4
28ec: 2e1f                   movel %sp@+,%d7
28ee: 6000 ffd4              braw 0x28c4
28f2: 2e1f                   movel %sp@+,%d7
28f4: 6000 ffce              braw 0x28c4
28f8: 2e1f                   movel %sp@+,%d7
28fa: 6000 ffc8              braw 0x28c4
28fe: 4cdf 0400              moveml %sp@+,%a2
2902: 4e5e                   unlk %fp
2904: 205f                   moveal %sp@+,%a0
2906: 5c8f                   addql #6,%sp
2908: 4ed0                   jmp %a0@

; ===== entry JT[169] A5+1386 =====
290a: 4e56 ff32              linkw %fp,#-206
290e: 48e7 1020              moveml %d3/%a2,%sp@-
2912: 422e ffff              clrb %fp@(-1)
2916: 422e fffd              clrb %fp@(-3)
291a: 422e fffe              clrb %fp@(-2)
291e: 422e fffc              clrb %fp@(-4)
2922: 486e ff72              pea %fp@(-142)
2926: a976                   TRAP _GetKeys
2928: 0c2e 0001 fffb         cmpib #1,%fp@(-5)
292e: 6600 000a              bnew 0x293a
2932: 422e fffb              clrb %fp@(-5)
2936: 6000 0014              braw 0x294c
293a: 558f                   subql #2,%sp
293c: 486e ff76              pea %fp@(-138)
2940: 2f3c 0000 0003         movel #3,%sp@-
2946: a85d                   TRAP _BitTst
2948: 1d5f fffb              moveb %sp@+,%fp@(-5)
294c: 0c2e 0001 fffa         cmpib #1,%fp@(-6)
2952: 6600 000a              bnew 0x295e
2956: 422e fffa              clrb %fp@(-6)
295a: 6000 0014              braw 0x2970
295e: 558f                   subql #2,%sp
2960: 486e ff78              pea %fp@(-136)
2964: 2f3c 0000 0007         movel #7,%sp@-
296a: a85d                   TRAP _BitTst
296c: 1d5f fffa              moveb %sp@+,%fp@(-6)
2970: 558f                   subql #2,%sp
2972: 486e ff78              pea %fp@(-136)
2976: 2f3c 0000 0005         movel #5,%sp@-
297c: a85d                   TRAP _BitTst
297e: 4a1f                   tstb %sp@+
2980: 6700 0008              beqw 0x298a
2984: 1b7c 0002 aaff         moveb #2,%a5@(-21761)
298a: 558f                   subql #2,%sp
298c: 486e ff78              pea %fp@(-136)
2990: 2f3c 0000 0002         movel #2,%sp@-
2996: a85d                   TRAP _BitTst
2998: 4a1f                   tstb %sp@+
299a: 6700 0008              beqw 0x29a4
299e: 1b7c 0002 aaff         moveb #2,%a5@(-21761)
29a4: 4a2d a207              tstb %a5@(-24057)
29a8: 6700 001a              beqw 0x29c4
29ac: 1f2d a1ea              moveb %a5@(-24086),%sp@-
29b0: 3f3c 0001              movew #1,%sp@-
29b4: 486e ffff              pea %fp@(-1)
29b8: 486e fffd              pea %fp@(-3)
29bc: 486e ff72              pea %fp@(-142)
29c0: 4ead 05b2              jsr %a5@(1458)   ; JT[178] -> CODE10:0daa
29c4: 4a2d a206              tstb %a5@(-24058)
29c8: 6700 001a              beqw 0x29e4
29cc: 1f2d a1e9              moveb %a5@(-24087),%sp@-
29d0: 3f3c 0002              movew #2,%sp@-
29d4: 486e fffe              pea %fp@(-2)
29d8: 486e fffc              pea %fp@(-4)
29dc: 486e ff72              pea %fp@(-142)
29e0: 4ead 05b2              jsr %a5@(1458)   ; JT[178] -> CODE10:0daa
29e4: 4a6d a1fe              tstw %a5@(-24066)
29e8: 57c0                   seq %d0
29ea: 4400                   negb %d0
29ec: c02d a207              andb %a5@(-24057),%d0
29f0: 6700 00c6              beqw 0x2ab8
29f4: 45ed a3fe              lea %a5@(-23554),%a2
29f8: 3f3c 0001              movew #1,%sp@-
29fc: 1f2e ffff              moveb %fp@(-1),%sp@-
2a00: 1f2e fffd              moveb %fp@(-3),%sp@-
2a04: 4ead 05e2              jsr %a5@(1506)   ; JT[184] -> CODE10:20ca
2a08: 0c2a 0003 0003         cmpib #3,%a2@(3)
2a0e: 6600 0008              bnew 0x2a18
2a12: 157c 0001 0003         moveb #1,%a2@(3)
2a18: 3f3c 0001              movew #1,%sp@-
2a1c: 1f2e ffff              moveb %fp@(-1),%sp@-
2a20: 1f2e fffd              moveb %fp@(-3),%sp@-
2a24: 4ead 05e2              jsr %a5@(1506)   ; JT[184] -> CODE10:20ca
2a28: 102a 0003              moveb %a2@(3),%d0
2a2c: 4880                   extw %d0
2a2e: 3f00                   movew %d0,%sp@-
2a30: 486e ff52              pea %fp@(-174)
2a34: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
2a38: 486e ff52              pea %fp@(-174)
2a3c: 3f3c 0001              movew #1,%sp@-
2a40: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
2a44: 486e ff52              pea %fp@(-174)
2a48: 3f3c 0003              movew #3,%sp@-
2a4c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
2a50: 486e ff52              pea %fp@(-174)
2a54: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
2a58: 56c0                   sne %d0
2a5a: 4400                   negb %d0
2a5c: 122a 0001              moveb %a2@(1),%d1
2a60: 4881                   extw %d1
2a62: 3f01                   movew %d1,%sp@-
2a64: 486e ff32              pea %fp@(-206)
2a68: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
2a6c: 486e ff32              pea %fp@(-206)
2a70: 3f3c 0001              movew #1,%sp@-
2a74: 2600                   movel %d0,%d3
2a76: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
2a7a: 486e ff32              pea %fp@(-206)
2a7e: 3f3c 0003              movew #3,%sp@-
2a82: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
2a86: 486e ff32              pea %fp@(-206)
2a8a: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
2a8e: 56c0                   sne %d0
2a90: 4400                   negb %d0
2a92: c600                   andb %d0,%d3
2a94: 6700 000e              beqw 0x2aa4
2a98: 102a 0001              moveb %a2@(1),%d0
2a9c: 4880                   extw %d0
2a9e: 5340                   subqw #1,%d0
2aa0: 1540 0001              moveb %d0,%a2@(1)
2aa4: 4a2e fffb              tstb %fp@(-5)
2aa8: 6700 000a              beqw 0x2ab4
2aac: 3f3c 0001              movew #1,%sp@-
2ab0: 4ead 05aa              jsr %a5@(1450)   ; JT[177] -> CODE10:0b66
2ab4: 6000 0014              braw 0x2aca
2ab8: 4a2d a207              tstb %a5@(-24057)
2abc: 6700 000c              beqw 0x2aca
2ac0: 302d a1fe              movew %a5@(-24066),%d0
2ac4: 5340                   subqw #1,%d0
2ac6: 3b40 a1fe              movew %d0,%a5@(-24066)
2aca: 4a6d a1fc              tstw %a5@(-24068)
2ace: 57c0                   seq %d0
2ad0: 4400                   negb %d0
2ad2: c02d a206              andb %a5@(-24058),%d0
2ad6: 6700 00c6              beqw 0x2b9e
2ada: 45ed a424              lea %a5@(-23516),%a2
2ade: 3f3c 0002              movew #2,%sp@-
2ae2: 1f2e fffe              moveb %fp@(-2),%sp@-
2ae6: 1f2e fffc              moveb %fp@(-4),%sp@-
2aea: 4ead 05e2              jsr %a5@(1506)   ; JT[184] -> CODE10:20ca
2aee: 0c2a 0003 0003         cmpib #3,%a2@(3)
2af4: 6600 0008              bnew 0x2afe
2af8: 157c 0001 0003         moveb #1,%a2@(3)
2afe: 3f3c 0002              movew #2,%sp@-
2b02: 1f2e fffe              moveb %fp@(-2),%sp@-
2b06: 1f2e fffc              moveb %fp@(-4),%sp@-
2b0a: 4ead 05e2              jsr %a5@(1506)   ; JT[184] -> CODE10:20ca
2b0e: 102a 0003              moveb %a2@(3),%d0
2b12: 4880                   extw %d0
2b14: 3f00                   movew %d0,%sp@-
2b16: 486e ff52              pea %fp@(-174)
2b1a: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
2b1e: 486e ff52              pea %fp@(-174)
2b22: 3f3c 0001              movew #1,%sp@-
2b26: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
2b2a: 486e ff52              pea %fp@(-174)
2b2e: 3f3c 0003              movew #3,%sp@-
2b32: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
2b36: 486e ff52              pea %fp@(-174)
2b3a: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
2b3e: 56c0                   sne %d0
2b40: 4400                   negb %d0
2b42: 122a 0001              moveb %a2@(1),%d1
2b46: 4881                   extw %d1
2b48: 3f01                   movew %d1,%sp@-
2b4a: 486e ff32              pea %fp@(-206)
2b4e: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
2b52: 486e ff32              pea %fp@(-206)
2b56: 3f3c 0001              movew #1,%sp@-
2b5a: 2600                   movel %d0,%d3
2b5c: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
2b60: 486e ff32              pea %fp@(-206)
2b64: 3f3c 0003              movew #3,%sp@-
2b68: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
2b6c: 486e ff32              pea %fp@(-206)
2b70: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
2b74: 56c0                   sne %d0
2b76: 4400                   negb %d0
2b78: c600                   andb %d0,%d3
2b7a: 6700 000e              beqw 0x2b8a
2b7e: 102a 0001              moveb %a2@(1),%d0
2b82: 4880                   extw %d0
2b84: 5340                   subqw #1,%d0
2b86: 1540 0001              moveb %d0,%a2@(1)
2b8a: 4a2e fffa              tstb %fp@(-6)
2b8e: 6700 000a              beqw 0x2b9a
2b92: 3f3c 0002              movew #2,%sp@-
2b96: 4ead 05aa              jsr %a5@(1450)   ; JT[177] -> CODE10:0b66
2b9a: 6000 0014              braw 0x2bb0
2b9e: 4a2d a206              tstb %a5@(-24058)
2ba2: 6700 000c              beqw 0x2bb0
2ba6: 302d a1fc              movew %a5@(-24068),%d0
2baa: 5340                   subqw #1,%d0
2bac: 3b40 a1fc              movew %d0,%a5@(-24068)
2bb0: 4cdf 0408              moveml %sp@+,%d3/%a2
2bb4: 4e5e                   unlk %fp
2bb6: 4e75                   rts