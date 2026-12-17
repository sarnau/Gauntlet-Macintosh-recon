; CODE 12  size 8068  MacsBug names: 
0004: 0000 0000              orib #0,%d0

; ===== entry JT[186] A5+1522 =====
0008: 4e56 0000              linkw %fp,#0
000c: 4ead 0222              jsr %a5@(546)   ; JT[64] -> CODE4:0008
0010: 4ead 0212              jsr %a5@(530)   ; JT[62] -> CODE3:0008
0014: 4ead 0232              jsr %a5@(562)   ; JT[66] -> CODE5:0008
0018: 4ead 02c2              jsr %a5@(706)   ; JT[84] -> CODE6:0008
001c: 4ead 049a              jsr %a5@(1178)   ; JT[143] -> CODE8:0008
0020: 4ead 054a              jsr %a5@(1354)   ; JT[165] -> CODE10:0008
0024: 4ead 04c2              jsr %a5@(1218)   ; JT[148] -> CODE9:0008
0028: 4ead 058a              jsr %a5@(1418)   ; JT[173] -> CODE11:0008
002c: 4e5e                   unlk %fp
002e: 4e75                   rts
0030: 0000 0000              orib #0,%d0

; ===== entry JT[187] A5+1530 =====
0034: 4e56 fff8              linkw %fp,#-8
0038: 4a2d a302              tstb %a5@(-23806)
003c: 57c0                   seq %d0
003e: 4400                   negb %d0
0040: c02d a303              andb %a5@(-23805),%d0
0044: 6700 0008              beqw 0x4e
0048: 2d6d a514 fffc         movel %a5@(-23276),%fp@(-4)
004e: 4a2d a303              tstb %a5@(-23805)
0052: 57c0                   seq %d0
0054: 4400                   negb %d0
0056: c02d a302              andb %a5@(-23806),%d0
005a: 6700 0008              beqw 0x64
005e: 2d6d a53a fffc         movel %a5@(-23238),%fp@(-4)
0064: 102d a303              moveb %a5@(-23805),%d0
0068: c02d a302              andb %a5@(-23806),%d0
006c: 6700 0028              beqw 0x96
0070: 486e fffc              pea %fp@(-4)
0074: 302d a516              movew %a5@(-23274),%d0
0078: d06d a53c              addw %a5@(-23236),%d0
007c: 48c0                   extl %d0
007e: 81fc 0002              divsw #2,%d0
0082: 3f00                   movew %d0,%sp@-
0084: 302d a514              movew %a5@(-23276),%d0
0088: d06d a53a              addw %a5@(-23238),%d0
008c: 48c0                   extl %d0
008e: 81fc 0002              divsw #2,%d0
0092: 3f00                   movew %d0,%sp@-
0094: a880                   TRAP _SetPt
0096: 486e fffc              pea %fp@(-4)
009a: 302e fffe              movew %fp@(-2),%d0
009e: 906d ac04              subw %a5@(-21500),%d0
00a2: 5240                   addqw #1,%d0
00a4: e348                   lslw #1,%d0
00a6: 41ed acca              lea %a5@(-21302),%a0
00aa: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
00ae: 302e fffc              movew %fp@(-4),%d0
00b2: 906d ac02              subw %a5@(-21502),%d0
00b6: 5240                   addqw #1,%d0
00b8: e348                   lslw #1,%d0
00ba: 41ed acca              lea %a5@(-21302),%a0
00be: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
00c2: a880                   TRAP _SetPt
00c4: 302e fffe              movew %fp@(-2),%d0
00c8: 0c40 0000              cmpiw #0,%d0
00cc: 6d00 0014              bltw 0xe2
00d0: 0c40 000e              cmpiw #14,%d0
00d4: 6e00 000c              bgtw 0xe2
00d8: 3d7c fffe fffa         movew #-2,%fp@(-6)
00de: 6000 0054              braw 0x134
00e2: 0c40 000f              cmpiw #15,%d0
00e6: 6d00 0014              bltw 0xfc
00ea: 0c40 0013              cmpiw #19,%d0
00ee: 6e00 000c              bgtw 0xfc
00f2: 3d7c ffff fffa         movew #-1,%fp@(-6)
00f8: 6000 003a              braw 0x134
00fc: 0c40 0016              cmpiw #22,%d0
0100: 6d00 0014              bltw 0x116
0104: 0c40 001a              cmpiw #26,%d0
0108: 6e00 000c              bgtw 0x116
010c: 3d7c 0001 fffa         movew #1,%fp@(-6)
0112: 6000 0020              braw 0x134
0116: 0c40 001b              cmpiw #27,%d0
011a: 6d00 0014              bltw 0x130
011e: 0c40 0029              cmpiw #41,%d0
0122: 6e00 000c              bgtw 0x130
0126: 3d7c 0002 fffa         movew #2,%fp@(-6)
012c: 6000 0006              braw 0x134
0130: 426e fffa              clrw %fp@(-6)
0134: 4a2d ac00              tstb %a5@(-21504)
0138: 6700 0034              beqw 0x16e
013c: 302d ac04              movew %a5@(-21500),%d0
0140: d06e fffa              addw %fp@(-6),%d0
0144: 4a40                   tstw %d0
0146: 6c00 000c              bgew 0x154
014a: 302d ac04              movew %a5@(-21500),%d0
014e: 4440                   negw %d0
0150: 3d40 fffa              movew %d0,%fp@(-6)
0154: 302d ac04              movew %a5@(-21500),%d0
0158: d06e fffa              addw %fp@(-6),%d0
015c: 0c40 0039              cmpiw #57,%d0
0160: 6f00 000c              blew 0x16e
0164: 7039                   moveq #57,%d0
0166: 906d ac04              subw %a5@(-21500),%d0
016a: 3d40 fffa              movew %d0,%fp@(-6)
016e: 302d ac04              movew %a5@(-21500),%d0
0172: d06e fffa              addw %fp@(-6),%d0
0176: e348                   lslw #1,%d0
0178: 41ed acca              lea %a5@(-21302),%a0
017c: 3b70 0000 ac04         movew %a0@(0,%d0:w),%a5@(-21500)
0182: 302e fffc              movew %fp@(-4),%d0
0186: 0c40 0000              cmpiw #0,%d0
018a: 6d00 0014              bltw 0x1a0
018e: 0c40 000e              cmpiw #14,%d0
0192: 6e00 000c              bgtw 0x1a0
0196: 3d7c fffe fff8         movew #-2,%fp@(-8)
019c: 6000 0054              braw 0x1f2
01a0: 0c40 000f              cmpiw #15,%d0
01a4: 6d00 0014              bltw 0x1ba
01a8: 0c40 0013              cmpiw #19,%d0
01ac: 6e00 000c              bgtw 0x1ba
01b0: 3d7c ffff fff8         movew #-1,%fp@(-8)
01b6: 6000 003a              braw 0x1f2
01ba: 0c40 0016              cmpiw #22,%d0
01be: 6d00 0014              bltw 0x1d4
01c2: 0c40 001a              cmpiw #26,%d0
01c6: 6e00 000c              bgtw 0x1d4
01ca: 3d7c 0001 fff8         movew #1,%fp@(-8)
01d0: 6000 0020              braw 0x1f2
01d4: 0c40 001b              cmpiw #27,%d0
01d8: 6d00 0014              bltw 0x1ee
01dc: 0c40 0029              cmpiw #41,%d0
01e0: 6e00 000c              bgtw 0x1ee
01e4: 3d7c 0002 fff8         movew #2,%fp@(-8)
01ea: 6000 0006              braw 0x1f2
01ee: 426e fff8              clrw %fp@(-8)
01f2: 302d ac02              movew %a5@(-21502),%d0
01f6: d06e fff8              addw %fp@(-8),%d0
01fa: 4a40                   tstw %d0
01fc: 6c00 000c              bgew 0x20a
0200: 302d ac02              movew %a5@(-21502),%d0
0204: 4440                   negw %d0
0206: 3d40 fff8              movew %d0,%fp@(-8)
020a: 302d ac02              movew %a5@(-21502),%d0
020e: d06e fff8              addw %fp@(-8),%d0
0212: 0c40 0039              cmpiw #57,%d0
0216: 6f00 000c              blew 0x224
021a: 7039                   moveq #57,%d0
021c: 906d ac02              subw %a5@(-21502),%d0
0220: 3d40 fff8              movew %d0,%fp@(-8)
0224: 302d ac02              movew %a5@(-21502),%d0
0228: d06e fff8              addw %fp@(-8),%d0
022c: e348                   lslw #1,%d0
022e: 41ed acca              lea %a5@(-21302),%a0
0232: 3b70 0000 ac02         movew %a0@(0,%d0:w),%a5@(-21502)
0238: 3f2e fffa              movew %fp@(-6),%sp@-
023c: 3f2e fff8              movew %fp@(-8),%sp@-
0240: 4ead 022a              jsr %a5@(554)   ; JT[65] -> CODE5:001c
0244: 4e5e                   unlk %fp
0246: 4e75                   rts
0248: 0000 0000              orib #0,%d0

; ===== entry JT[188] A5+1538 =====
024c: 4e56 ffd8              linkw %fp,#-40
0250: 558f                   subql #2,%sp
0252: a861                   TRAP _Random
0254: 301f                   movew %sp@+,%d0
0256: 0240 000f              andiw #15,%d0
025a: 1d40 ffff              moveb %d0,%fp@(-1)
025e: 102e ffff              moveb %fp@(-1),%d0
0262: 4880                   extw %d0
0264: 3f00                   movew %d0,%sp@-
0266: 486e ffd8              pea %fp@(-40)
026a: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
026e: 486e ffd8              pea %fp@(-40)
0272: 3f3c 0001              movew #1,%sp@-
0276: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
027a: 486e ffd8              pea %fp@(-40)
027e: 3f3c 0002              movew #2,%sp@-
0282: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0286: 486e ffd8              pea %fp@(-40)
028a: 3f3c 0003              movew #3,%sp@-
028e: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
0292: 486e ffd8              pea %fp@(-40)
0296: 3f3c 0004              movew #4,%sp@-
029a: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
029e: 486e ffd8              pea %fp@(-40)
02a2: 3f3c 0006              movew #6,%sp@-
02a6: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
02aa: 486e ffd8              pea %fp@(-40)
02ae: 3f3c 0008              movew #8,%sp@-
02b2: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
02b6: 486e ffd8              pea %fp@(-40)
02ba: 3f3c 0009              movew #9,%sp@-
02be: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
02c2: 486e ffd8              pea %fp@(-40)
02c6: 3f3c 000c              movew #12,%sp@-
02ca: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
02ce: 486e ffd8              pea %fp@(-40)
02d2: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
02d6: 6700 ff78              beqw 0x250
02da: 302e 0008              movew %fp@(8),%d0
02de: 0440 0011              subiw #17,%d0
02e2: 5640                   addqw #3,%d0
02e4: 3d40 fffc              movew %d0,%fp@(-4)
02e8: 558f                   subql #2,%sp
02ea: 102e ffff              moveb %fp@(-1),%d0
02ee: 4880                   extw %d0
02f0: e548                   lslw #2,%d0
02f2: 322e 000c              movew %fp@(12),%d1
02f6: 41ed b006              lea %a5@(-20474),%a0
02fa: d270 0000              addw %a0@(0,%d0:w),%d1
02fe: 0241 001f              andiw #31,%d1
0302: e349                   lslw #1,%d1
0304: 41ed af0c              lea %a5@(-20724),%a0
0308: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
030c: 102e ffff              moveb %fp@(-1),%d0
0310: 4880                   extw %d0
0312: e548                   lslw #2,%d0
0314: 322e 000a              movew %fp@(10),%d1
0318: 41ed b004              lea %a5@(-20476),%a0
031c: d270 0000              addw %a0@(0,%d0:w),%d1
0320: 0241 001f              andiw #31,%d1
0324: e349                   lslw #1,%d1
0326: 41ed af0c              lea %a5@(-20724),%a0
032a: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
032e: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE8:0014
0332: 4a1f                   tstb %sp@+
0334: 6700 006a              beqw 0x3a0
0338: 102e ffff              moveb %fp@(-1),%d0
033c: 4880                   extw %d0
033e: e548                   lslw #2,%d0
0340: 322e 000c              movew %fp@(12),%d1
0344: 41ed b006              lea %a5@(-20474),%a0
0348: d270 0000              addw %a0@(0,%d0:w),%d1
034c: 0241 001f              andiw #31,%d1
0350: e349                   lslw #1,%d1
0352: 41ed af0c              lea %a5@(-20724),%a0
0356: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
035a: 102e ffff              moveb %fp@(-1),%d0
035e: 4880                   extw %d0
0360: e548                   lslw #2,%d0
0362: 322e 000a              movew %fp@(10),%d1
0366: 41ed b004              lea %a5@(-20476),%a0
036a: d270 0000              addw %a0@(0,%d0:w),%d1
036e: 0241 001f              andiw #31,%d1
0372: e349                   lslw #1,%d1
0374: 41ed af0c              lea %a5@(-20724),%a0
0378: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
037c: 302e fffc              movew %fp@(-4),%d0
0380: e348                   lslw #1,%d0
0382: 41ed ae4c              lea %a5@(-20916),%a0
0386: 3230 0000              movew %a0@(0,%d0:w),%d1
038a: 1f01                   moveb %d1,%sp@-
038c: 302e fffc              movew %fp@(-4),%d0
0390: 48c0                   extl %d0
0392: 81fc 0003              divsw #3,%d0
0396: 4840                   swap %d0
0398: 5240                   addqw #1,%d0
039a: 3f00                   movew %d0,%sp@-
039c: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE8:18e6
03a0: 4e5e                   unlk %fp
03a2: 205f                   moveal %sp@+,%a0
03a4: 5c8f                   addql #6,%sp
03a6: 4ed0                   jmp %a0@
03a8: 0000 0000              orib #0,%d0

; ===== entry JT[189] A5+1546 =====
03ac: 4e56 0000              linkw %fp,#0
03b0: 0c6e 0001 0008         cmpiw #1,%fp@(8)
03b6: 6600 000c              bnew 0x3c4
03ba: 3b7c 001e a2fa         movew #30,%a5@(-23814)
03c0: 6000 0008              braw 0x3ca
03c4: 3b7c 001e a2f8         movew #30,%a5@(-23816)
03ca: 4e5e                   unlk %fp
03cc: 205f                   moveal %sp@+,%a0
03ce: 548f                   addql #2,%sp
03d0: 4ed0                   jmp %a0@

; ===== entry JT[190] A5+1554 =====
03d2: 4e56 ffc8              linkw %fp,#-56
03d6: 48e7 0030              moveml %a2-%a3,%sp@-
03da: 2f07                   movel %d7,%sp@-
03dc: 7001                   moveq #1,%d0
03de: 7e02                   moveq #2,%d7
03e0: 9e40                   subw %d0,%d7
03e2: 6d00 06f0              bltw 0xad4
03e6: 3d40 ffec              movew %d0,%fp@(-20)
03ea: 302e ffec              movew %fp@(-20),%d0
03ee: c1fc 000c              mulsw #12,%d0
03f2: 45ed b02c              lea %a5@(-20436),%a2
03f6: 45f2 0000              lea %a2@(0,%d0:w),%a2
03fa: 4a12                   tstb %a2@
03fc: 5ec0                   sgt %d0
03fe: 4400                   negb %d0
0400: 0c12 0007              cmpib #7,%a2@
0404: 5fc1                   sle %d1
0406: 4401                   negb %d1
0408: c001                   andb %d1,%d0
040a: 6700 06c0              beqw 0xacc
040e: 302a 0008              movew %a2@(8),%d0
0412: e348                   lslw #1,%d0
0414: 41ed ae4c              lea %a5@(-20916),%a0
0418: 3d70 0000 fff4         movew %a0@(0,%d0:w),%fp@(-12)
041e: 302e fff4              movew %fp@(-12),%d0
0422: 5240                   addqw #1,%d0
0424: 0240 001f              andiw #31,%d0
0428: 3d40 fff0              movew %d0,%fp@(-16)
042c: 302a 0006              movew %a2@(6),%d0
0430: 5340                   subqw #1,%d0
0432: e348                   lslw #1,%d0
0434: 41ed acca              lea %a5@(-21302),%a0
0438: 3230 0000              movew %a0@(0,%d0:w),%d1
043c: e349                   lslw #1,%d1
043e: 41ed ae4c              lea %a5@(-20916),%a0
0442: 3d70 1000 fff2         movew %a0@(0,%d1:w),%fp@(-14)
0448: 302e fff2              movew %fp@(-14),%d0
044c: 5240                   addqw #1,%d0
044e: 0240 001f              andiw #31,%d0
0452: 3d40 ffee              movew %d0,%fp@(-18)
0456: 302e fff4              movew %fp@(-12),%d0
045a: e348                   lslw #1,%d0
045c: 41ed af0c              lea %a5@(-20724),%a0
0460: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0464: 302e fff2              movew %fp@(-14),%d0
0468: e348                   lslw #1,%d0
046a: 41ed af0c              lea %a5@(-20724),%a0
046e: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0472: 302e fff4              movew %fp@(-12),%d0
0476: eb48                   lslw #5,%d0
0478: 322e fff2              movew %fp@(-14),%d1
047c: d041                   addw %d1,%d0
047e: 41ed fa3e              lea %a5@(-1474),%a0
0482: 1230 0000              moveb %a0@(0,%d0:w),%d1
0486: 4881                   extw %d1
0488: e549                   lslw #2,%d1
048a: 41ed aaf6              lea %a5@(-21770),%a0
048e: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
0492: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
0496: 302e fff0              movew %fp@(-16),%d0
049a: e348                   lslw #1,%d0
049c: 41ed af0c              lea %a5@(-20724),%a0
04a0: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
04a4: 302e fff2              movew %fp@(-14),%d0
04a8: e348                   lslw #1,%d0
04aa: 41ed af0c              lea %a5@(-20724),%a0
04ae: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
04b2: 302e fff0              movew %fp@(-16),%d0
04b6: eb48                   lslw #5,%d0
04b8: 322e fff2              movew %fp@(-14),%d1
04bc: d041                   addw %d1,%d0
04be: 41ed fa3e              lea %a5@(-1474),%a0
04c2: 1230 0000              moveb %a0@(0,%d0:w),%d1
04c6: 4881                   extw %d1
04c8: e549                   lslw #2,%d1
04ca: 41ed aaf6              lea %a5@(-21770),%a0
04ce: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
04d2: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
04d6: 302e fff4              movew %fp@(-12),%d0
04da: e348                   lslw #1,%d0
04dc: 41ed af0c              lea %a5@(-20724),%a0
04e0: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
04e4: 302e ffee              movew %fp@(-18),%d0
04e8: e348                   lslw #1,%d0
04ea: 41ed af0c              lea %a5@(-20724),%a0
04ee: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
04f2: 302e fff4              movew %fp@(-12),%d0
04f6: eb48                   lslw #5,%d0
04f8: 322e ffee              movew %fp@(-18),%d1
04fc: d041                   addw %d1,%d0
04fe: 41ed fa3e              lea %a5@(-1474),%a0
0502: 1230 0000              moveb %a0@(0,%d0:w),%d1
0506: 4881                   extw %d1
0508: e549                   lslw #2,%d1
050a: 41ed aaf6              lea %a5@(-21770),%a0
050e: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
0512: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
0516: 302e fff0              movew %fp@(-16),%d0
051a: e348                   lslw #1,%d0
051c: 41ed af0c              lea %a5@(-20724),%a0
0520: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0524: 302e ffee              movew %fp@(-18),%d0
0528: e348                   lslw #1,%d0
052a: 41ed af0c              lea %a5@(-20724),%a0
052e: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0532: 302e fff0              movew %fp@(-16),%d0
0536: eb48                   lslw #5,%d0
0538: 322e ffee              movew %fp@(-18),%d1
053c: d041                   addw %d1,%d0
053e: 41ed fa3e              lea %a5@(-1474),%a0
0542: 1230 0000              moveb %a0@(0,%d0:w),%d1
0546: 4881                   extw %d1
0548: e549                   lslw #2,%d1
054a: 41ed aaf6              lea %a5@(-21770),%a0
054e: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
0552: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
0556: 0c12 0007              cmpib #7,%a2@
055a: 6600 0004              bnew 0x560
055e: 4212                   clrb %a2@
0560: 302a 0008              movew %a2@(8),%d0
0564: 5240                   addqw #1,%d0
0566: e348                   lslw #1,%d0
0568: 41ed acca              lea %a5@(-21302),%a0
056c: 3d70 0000 fffe         movew %a0@(0,%d0:w),%fp@(-2)
0572: 302a 0006              movew %a2@(6),%d0
0576: 5240                   addqw #1,%d0
0578: e348                   lslw #1,%d0
057a: 41ed acca              lea %a5@(-21302),%a0
057e: 3d70 0000 fffc         movew %a0@(0,%d0:w),%fp@(-4)
0584: 558f                   subql #2,%sp
0586: 3f2e fffe              movew %fp@(-2),%sp@-
058a: 3f2e fffc              movew %fp@(-4),%sp@-
058e: 4ead 044a              jsr %a5@(1098)   ; JT[133] -> CODE8:13e6
0592: 4a1f                   tstb %sp@+
0594: 6600 0004              bnew 0x59a
0598: 4212                   clrb %a2@
059a: 102a 000b              moveb %a2@(11),%d0
059e: 4880                   extw %d0
05a0: 5240                   addqw #1,%d0
05a2: 48c0                   extl %d0
05a4: 81fc 0004              divsw #4,%d0
05a8: 4840                   swap %d0
05aa: 1540 000b              moveb %d0,%a2@(11)
05ae: 2f07                   movel %d7,%sp@-
05b0: 302e ffec              movew %fp@(-20),%d0
05b4: c1fc 0026              mulsw #38,%d0
05b8: 41ed a4e2              lea %a5@(-23326),%a0
05bc: 3230 0000              movew %a0@(0,%d0:w),%d1
05c0: e349                   lslw #1,%d1
05c2: 7001                   moveq #1,%d0
05c4: 3e01                   movew %d1,%d7
05c6: 9e40                   subw %d0,%d7
05c8: 6d00 04da              bltw 0xaa4
05cc: 3d40 fffa              movew %d0,%fp@(-6)
05d0: 1012                   moveb %a2@,%d0
05d2: 4880                   extw %d0
05d4: 3f00                   movew %d0,%sp@-
05d6: 486e ffc8              pea %fp@(-56)
05da: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
05de: 486e ffc8              pea %fp@(-56)
05e2: 3f3c 0001              movew #1,%sp@-
05e6: 3f3c 0004              movew #4,%sp@-
05ea: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
05ee: 486e ffc8              pea %fp@(-56)
05f2: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
05f6: 6700 04a4              beqw 0xa9c
05fa: 102a 000a              moveb %a2@(10),%d0
05fe: 4880                   extw %d0
0600: e548                   lslw #2,%d0
0602: 322e fffe              movew %fp@(-2),%d1
0606: 41ed b006              lea %a5@(-20474),%a0
060a: d270 0000              addw %a0@(0,%d0:w),%d1
060e: e349                   lslw #1,%d1
0610: 41ed acca              lea %a5@(-21302),%a0
0614: 3d70 1000 fffe         movew %a0@(0,%d1:w),%fp@(-2)
061a: 102a 000a              moveb %a2@(10),%d0
061e: 4880                   extw %d0
0620: e548                   lslw #2,%d0
0622: 322e fffc              movew %fp@(-4),%d1
0626: 41ed b004              lea %a5@(-20476),%a0
062a: d270 0000              addw %a0@(0,%d0:w),%d1
062e: e349                   lslw #1,%d1
0630: 41ed acca              lea %a5@(-21302),%a0
0634: 3d70 1000 fffc         movew %a0@(0,%d1:w),%fp@(-4)
063a: 302e fffe              movew %fp@(-2),%d0
063e: c1fc 0060              mulsw #96,%d0
0642: 322e fffc              movew %fp@(-4),%d1
0646: d041                   addw %d1,%d0
0648: 7200                   moveq #0,%d1
064a: 41ed d63e              lea %a5@(-10690),%a0
064e: 1230 0000              moveb %a0@(0,%d0:w),%d1
0652: 3d41 ffe8              movew %d1,%fp@(-24)
0656: 302e ffe8              movew %fp@(-24),%d0
065a: 0c40 0020              cmpiw #32,%d0
065e: 6d00 005a              bltw 0x6ba
0662: 0c40 00e0              cmpiw #224,%d0
0666: 6e00 0052              bgtw 0x6ba
066a: 302e ffe8              movew %fp@(-24),%d0
066e: c1fc 000e              mulsw #14,%d0
0672: 47ed b0ea              lea %a5@(-20246),%a3
0676: 47f3 0000              lea %a3@(0,%d0:w),%a3
067a: 0c13 0006              cmpib #6,%a3@
067e: 6700 002c              beqw 0x6ac
0682: 302e ffec              movew %fp@(-20),%d0
0686: c1fc 0026              mulsw #38,%d0
068a: 322b 0002              movew %a3@(2),%d1
068e: 41ed a4e4              lea %a5@(-23324),%a0
0692: 9270 0000              subw %a0@(0,%d0:w),%d1
0696: 3741 0002              movew %d1,%a3@(2)
069a: 0c6b 0001 0002         cmpiw #1,%a3@(2)
06a0: 6c00 000a              bgew 0x6ac
06a4: 3f2e ffe8              movew %fp@(-24),%sp@-
06a8: 4ead 046a              jsr %a5@(1130)   ; JT[137] -> CODE8:185c
06ac: 14bc 0007              moveb #7,%a2@
06b0: 3b7c 0180 a2f2         movew #384,%a5@(-23822)
06b6: 6000 03e4              braw 0xa9c
06ba: 0c40 0011              cmpiw #17,%d0
06be: 6d00 0046              bltw 0x706
06c2: 0c40 001f              cmpiw #31,%d0
06c6: 6e00 003e              bgtw 0x706
06ca: 3f2e fffe              movew %fp@(-2),%sp@-
06ce: 3f2e fffc              movew %fp@(-4),%sp@-
06d2: 4ead 0462              jsr %a5@(1122)   ; JT[136] -> CODE8:1742
06d6: 302e ffec              movew %fp@(-20),%d0
06da: c1fc 0026              mulsw #38,%d0
06de: 41ed a4e4              lea %a5@(-23324),%a0
06e2: 0c70 0001 0000         cmpiw #1,%a0@(0,%d0:w)
06e8: 6f00 000e              blew 0x6f8
06ec: 3f2e fffe              movew %fp@(-2),%sp@-
06f0: 3f2e fffc              movew %fp@(-4),%sp@-
06f4: 4ead 0462              jsr %a5@(1122)   ; JT[136] -> CODE8:1742
06f8: 14bc 0007              moveb #7,%a2@
06fc: 3b7c 0180 a2f2         movew #384,%a5@(-23822)
0702: 6000 0398              braw 0xa9c
0706: 0c40 0008              cmpiw #8,%d0
070a: 6d00 0092              bltw 0x79e
070e: 0c40 0009              cmpiw #9,%d0
0712: 6e00 008a              bgtw 0x79e
0716: 302e fffe              movew %fp@(-2),%d0
071a: e348                   lslw #1,%d0
071c: 41ed ae4c              lea %a5@(-20916),%a0
0720: 3230 0000              movew %a0@(0,%d0:w),%d1
0724: e349                   lslw #1,%d1
0726: 41ed af0c              lea %a5@(-20724),%a0
072a: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
072e: 302e fffc              movew %fp@(-4),%d0
0732: e348                   lslw #1,%d0
0734: 41ed ae4c              lea %a5@(-20916),%a0
0738: 3230 0000              movew %a0@(0,%d0:w),%d1
073c: e349                   lslw #1,%d1
073e: 41ed af0c              lea %a5@(-20724),%a0
0742: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
0746: 4267                   clrw %sp@-
0748: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
074c: 302e fffe              movew %fp@(-2),%d0
0750: e348                   lslw #1,%d0
0752: 41ed ae4c              lea %a5@(-20916),%a0
0756: 3230 0000              movew %a0@(0,%d0:w),%d1
075a: e349                   lslw #1,%d1
075c: 41ed af0c              lea %a5@(-20724),%a0
0760: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
0764: 302e fffc              movew %fp@(-4),%d0
0768: e348                   lslw #1,%d0
076a: 41ed ae4c              lea %a5@(-20916),%a0
076e: 3230 0000              movew %a0@(0,%d0:w),%d1
0772: e349                   lslw #1,%d1
0774: 41ed af0c              lea %a5@(-20724),%a0
0778: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
077c: 4ead 024a              jsr %a5@(586)   ; JT[69] -> CODE6:0374
0780: 14bc 0007              moveb #7,%a2@
0784: 0c6e 0008 ffe8         cmpiw #8,%fp@(-24)
078a: 6600 000e              bnew 0x79a
078e: 3f2e ffec              movew %fp@(-20),%sp@-
0792: 3f3c 0005              movew #5,%sp@-
0796: 4ead 0492              jsr %a5@(1170)   ; JT[142] -> CODE8:19fe
079a: 6000 0300              braw 0xa9c
079e: 0c40 000a              cmpiw #10,%d0
07a2: 6d00 0088              bltw 0x82c
07a6: 0c40 0010              cmpiw #16,%d0
07aa: 6e00 0080              bgtw 0x82c
07ae: 302e fffe              movew %fp@(-2),%d0
07b2: e348                   lslw #1,%d0
07b4: 41ed ae4c              lea %a5@(-20916),%a0
07b8: 3230 0000              movew %a0@(0,%d0:w),%d1
07bc: e349                   lslw #1,%d1
07be: 41ed af0c              lea %a5@(-20724),%a0
07c2: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
07c6: 302e fffc              movew %fp@(-4),%d0
07ca: e348                   lslw #1,%d0
07cc: 41ed ae4c              lea %a5@(-20916),%a0
07d0: 3230 0000              movew %a0@(0,%d0:w),%d1
07d4: e349                   lslw #1,%d1
07d6: 41ed af0c              lea %a5@(-20724),%a0
07da: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
07de: 4267                   clrw %sp@-
07e0: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
07e4: 302e fffe              movew %fp@(-2),%d0
07e8: e348                   lslw #1,%d0
07ea: 41ed ae4c              lea %a5@(-20916),%a0
07ee: 3230 0000              movew %a0@(0,%d0:w),%d1
07f2: e349                   lslw #1,%d1
07f4: 41ed af0c              lea %a5@(-20724),%a0
07f8: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
07fc: 302e fffc              movew %fp@(-4),%d0
0800: e348                   lslw #1,%d0
0802: 41ed ae4c              lea %a5@(-20916),%a0
0806: 3230 0000              movew %a0@(0,%d0:w),%d1
080a: e349                   lslw #1,%d1
080c: 41ed af0c              lea %a5@(-20724),%a0
0810: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
0814: 4ead 024a              jsr %a5@(586)   ; JT[69] -> CODE6:0374
0818: 14bc 0007              moveb #7,%a2@
081c: 3f2e ffec              movew %fp@(-20),%sp@-
0820: 3f3c 0001              movew #1,%sp@-
0824: 4ead 0572              jsr %a5@(1394)   ; JT[170] -> CODE11:08de
0828: 6000 0272              braw 0xa9c
082c: 0c40 0001              cmpiw #1,%d0
0830: 6d00 000a              bltw 0x83c
0834: 0c40 0003              cmpiw #3,%d0
0838: 6f00 0012              blew 0x84c
083c: 0c40 00fd              cmpiw #253,%d0
0840: 6700 000a              beqw 0x84c
0844: 0c40 00fa              cmpiw #250,%d0
0848: 6600 000a              bnew 0x854
084c: 14bc 0007              moveb #7,%a2@
0850: 6000 024a              braw 0xa9c
0854: 0c40 00fc              cmpiw #252,%d0
0858: 6600 01c2              bnew 0xa1c
085c: 14bc 0007              moveb #7,%a2@
0860: 302e fffe              movew %fp@(-2),%d0
0864: e348                   lslw #1,%d0
0866: 41ed ae4c              lea %a5@(-20916),%a0
086a: 3d70 0000 fff4         movew %a0@(0,%d0:w),%fp@(-12)
0870: 302e fffc              movew %fp@(-4),%d0
0874: e348                   lslw #1,%d0
0876: 41ed ae4c              lea %a5@(-20916),%a0
087a: 3d70 0000 fff2         movew %a0@(0,%d0:w),%fp@(-14)
0880: 302e fff4              movew %fp@(-12),%d0
0884: eb48                   lslw #5,%d0
0886: 322e fff2              movew %fp@(-14),%d1
088a: d041                   addw %d1,%d0
088c: 41ed fa3e              lea %a5@(-1474),%a0
0890: 1230 0000              moveb %a0@(0,%d0:w),%d1
0894: 0c01 0027              cmpib #39,%d1
0898: 6600 001c              bnew 0x8b6
089c: 302e fff4              movew %fp@(-12),%d0
08a0: eb48                   lslw #5,%d0
08a2: 322e fff2              movew %fp@(-14),%d1
08a6: d041                   addw %d1,%d0
08a8: 43ed fa3e              lea %a5@(-1474),%a1
08ac: 13bc 0026 0000         moveb #38,%a1@(0,%d0:w)
08b2: 6000 0164              braw 0xa18
08b6: 0c01 0028              cmpib #40,%d1
08ba: 6600 001c              bnew 0x8d8
08be: 302e fff4              movew %fp@(-12),%d0
08c2: eb48                   lslw #5,%d0
08c4: 322e fff2              movew %fp@(-14),%d1
08c8: d041                   addw %d1,%d0
08ca: 43ed fa3e              lea %a5@(-1474),%a1
08ce: 13bc 0027 0000         moveb #39,%a1@(0,%d0:w)
08d4: 6000 0142              braw 0xa18
08d8: 0c01 0026              cmpib #38,%d1
08dc: 6600 013a              bnew 0xa18
08e0: 3f2e fff4              movew %fp@(-12),%sp@-
08e4: 3f2e fff2              movew %fp@(-14),%sp@-
08e8: 4ead 0452              jsr %a5@(1106)   ; JT[134] -> CODE8:15d6
08ec: 302e fff4              movew %fp@(-12),%d0
08f0: e348                   lslw #1,%d0
08f2: 41ed af0c              lea %a5@(-20724),%a0
08f6: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
08fa: 302e fff2              movew %fp@(-14),%d0
08fe: e348                   lslw #1,%d0
0900: 41ed af0c              lea %a5@(-20724),%a0
0904: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0908: 4267                   clrw %sp@-
090a: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
090e: 302e fff4              movew %fp@(-12),%d0
0912: 5240                   addqw #1,%d0
0914: 0240 001f              andiw #31,%d0
0918: eb48                   lslw #5,%d0
091a: 322e fff2              movew %fp@(-14),%d1
091e: d041                   addw %d1,%d0
0920: 41ed fa3e              lea %a5@(-1474),%a0
0924: 1230 0000              moveb %a0@(0,%d0:w),%d1
0928: 4881                   extw %d1
092a: 3f01                   movew %d1,%sp@-
092c: 486e ffc8              pea %fp@(-56)
0930: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
0934: 486e ffc8              pea %fp@(-56)
0938: 4267                   clrw %sp@-
093a: 3f3c 0007              movew #7,%sp@-
093e: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
0942: 486e ffc8              pea %fp@(-56)
0946: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
094a: 6700 0016              beqw 0x962
094e: 302e fff4              movew %fp@(-12),%d0
0952: 5240                   addqw #1,%d0
0954: 0240 001f              andiw #31,%d0
0958: 3f00                   movew %d0,%sp@-
095a: 3f2e fff2              movew %fp@(-14),%sp@-
095e: 4ead 0452              jsr %a5@(1106)   ; JT[134] -> CODE8:15d6
0962: 302e fff4              movew %fp@(-12),%d0
0966: 5240                   addqw #1,%d0
0968: 0240 001f              andiw #31,%d0
096c: eb48                   lslw #5,%d0
096e: 322e fff2              movew %fp@(-14),%d1
0972: 5341                   subqw #1,%d1
0974: 0241 001f              andiw #31,%d1
0978: d041                   addw %d1,%d0
097a: 41ed fa3e              lea %a5@(-1474),%a0
097e: 1230 0000              moveb %a0@(0,%d0:w),%d1
0982: 4881                   extw %d1
0984: 3f01                   movew %d1,%sp@-
0986: 486e ffc8              pea %fp@(-56)
098a: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
098e: 486e ffc8              pea %fp@(-56)
0992: 4267                   clrw %sp@-
0994: 3f3c 0007              movew #7,%sp@-
0998: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
099c: 486e ffc8              pea %fp@(-56)
09a0: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
09a4: 6700 001e              beqw 0x9c4
09a8: 302e fff4              movew %fp@(-12),%d0
09ac: 5240                   addqw #1,%d0
09ae: 0240 001f              andiw #31,%d0
09b2: 3f00                   movew %d0,%sp@-
09b4: 302e fff2              movew %fp@(-14),%d0
09b8: 5340                   subqw #1,%d0
09ba: 0240 001f              andiw #31,%d0
09be: 3f00                   movew %d0,%sp@-
09c0: 4ead 0452              jsr %a5@(1106)   ; JT[134] -> CODE8:15d6
09c4: 302e fff4              movew %fp@(-12),%d0
09c8: eb48                   lslw #5,%d0
09ca: 322e fff2              movew %fp@(-14),%d1
09ce: 5341                   subqw #1,%d1
09d0: 0241 001f              andiw #31,%d1
09d4: d041                   addw %d1,%d0
09d6: 41ed fa3e              lea %a5@(-1474),%a0
09da: 1230 0000              moveb %a0@(0,%d0:w),%d1
09de: 4881                   extw %d1
09e0: 3f01                   movew %d1,%sp@-
09e2: 486e ffc8              pea %fp@(-56)
09e6: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
09ea: 486e ffc8              pea %fp@(-56)
09ee: 4267                   clrw %sp@-
09f0: 3f3c 0007              movew #7,%sp@-
09f4: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
09f8: 486e ffc8              pea %fp@(-56)
09fc: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
0a00: 6700 0016              beqw 0xa18
0a04: 3f2e fff4              movew %fp@(-12),%sp@-
0a08: 302e fff2              movew %fp@(-14),%d0
0a0c: 5340                   subqw #1,%d0
0a0e: 0240 001f              andiw #31,%d0
0a12: 3f00                   movew %d0,%sp@-
0a14: 4ead 0452              jsr %a5@(1106)   ; JT[134] -> CODE8:15d6
0a18: 6000 0082              braw 0xa9c
0a1c: 0c40 00fe              cmpiw #254,%d0
0a20: 6700 000a              beqw 0xa2c
0a24: 0c40 00ff              cmpiw #255,%d0
0a28: 6600 0072              bnew 0xa9c
0a2c: 0c12 0005              cmpib #5,%a2@
0a30: 6600 001c              bnew 0xa4e
0a34: 302e ffe8              movew %fp@(-24),%d0
0a38: 0440 00fd              subiw #253,%d0
0a3c: 3f00                   movew %d0,%sp@-
0a3e: 3f3c 000a              movew #10,%sp@-
0a42: 3f3c 0001              movew #1,%sp@-
0a46: 4ead 043a              jsr %a5@(1082)   ; JT[131] -> CODE8:125e
0a4a: 6000 003a              braw 0xa86
0a4e: 4a2d a304              tstb %a5@(-23804)
0a52: 6700 0014              beqw 0xa68
0a56: 302e ffe8              movew %fp@(-24),%d0
0a5a: 0440 00fd              subiw #253,%d0
0a5e: 3f00                   movew %d0,%sp@-
0a60: 4ead 060a              jsr %a5@(1546)   ; JT[189] -> CODE12:03ac
0a64: 6000 0020              braw 0xa86
0a68: 4a2d a305              tstb %a5@(-23803)
0a6c: 6700 0018              beqw 0xa86
0a70: 302e ffe8              movew %fp@(-24),%d0
0a74: 0440 00fd              subiw #253,%d0
0a78: 3f00                   movew %d0,%sp@-
0a7a: 3f3c 0014              movew #20,%sp@-
0a7e: 3f3c 0002              movew #2,%sp@-
0a82: 4ead 043a              jsr %a5@(1082)   ; JT[131] -> CODE8:125e
0a86: 14bc 0007              moveb #7,%a2@
0a8a: 3f3c 0003              movew #3,%sp@-
0a8e: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
0a92: 3b7c 0180 a2f2         movew #384,%a5@(-23822)
0a98: 6000 0002              braw 0xa9c
0a9c: 526e fffa              addqw #1,%fp@(-6)
0aa0: 51cf fb2e              dbf %d7,0x5d0
0aa4: 2e1f                   movel %sp@+,%d7
0aa6: 486a 0006              pea %a2@(6)
0aaa: 302e fffe              movew %fp@(-2),%d0
0aae: 5340                   subqw #1,%d0
0ab0: e348                   lslw #1,%d0
0ab2: 41ed acca              lea %a5@(-21302),%a0
0ab6: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0aba: 302e fffc              movew %fp@(-4),%d0
0abe: 5340                   subqw #1,%d0
0ac0: e348                   lslw #1,%d0
0ac2: 41ed acca              lea %a5@(-21302),%a0
0ac6: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0aca: a880                   TRAP _SetPt
0acc: 526e ffec              addqw #1,%fp@(-20)
0ad0: 51cf f918              dbf %d7,0x3ea
0ad4: 2e1f                   movel %sp@+,%d7
0ad6: 2f07                   movel %d7,%sp@-
0ad8: 7003                   moveq #3,%d0
0ada: 7e10                   moveq #16,%d7
0adc: 9e40                   subw %d0,%d7
0ade: 6d00 0868              bltw 0x1348
0ae2: 3d40 ffec              movew %d0,%fp@(-20)
0ae6: 302e ffec              movew %fp@(-20),%d0
0aea: c1fc 000c              mulsw #12,%d0
0aee: 45ed b02c              lea %a5@(-20436),%a2
0af2: 45f2 0000              lea %a2@(0,%d0:w),%a2
0af6: 4a12                   tstb %a2@
0af8: 5ec0                   sgt %d0
0afa: 4400                   negb %d0
0afc: 0c12 0007              cmpib #7,%a2@
0b00: 5fc1                   sle %d1
0b02: 4401                   negb %d1
0b04: c001                   andb %d1,%d0
0b06: 6700 0838              beqw 0x1340
0b0a: 302a 0008              movew %a2@(8),%d0
0b0e: e348                   lslw #1,%d0
0b10: 41ed ae4c              lea %a5@(-20916),%a0
0b14: 3d70 0000 fff4         movew %a0@(0,%d0:w),%fp@(-12)
0b1a: 302e fff4              movew %fp@(-12),%d0
0b1e: 5240                   addqw #1,%d0
0b20: 0240 001f              andiw #31,%d0
0b24: 3d40 fff0              movew %d0,%fp@(-16)
0b28: 302a 0006              movew %a2@(6),%d0
0b2c: 5340                   subqw #1,%d0
0b2e: e348                   lslw #1,%d0
0b30: 41ed acca              lea %a5@(-21302),%a0
0b34: 3230 0000              movew %a0@(0,%d0:w),%d1
0b38: e349                   lslw #1,%d1
0b3a: 41ed ae4c              lea %a5@(-20916),%a0
0b3e: 3d70 1000 fff2         movew %a0@(0,%d1:w),%fp@(-14)
0b44: 302e fff2              movew %fp@(-14),%d0
0b48: 5240                   addqw #1,%d0
0b4a: 0240 001f              andiw #31,%d0
0b4e: 3d40 ffee              movew %d0,%fp@(-18)
0b52: 302e fff4              movew %fp@(-12),%d0
0b56: e348                   lslw #1,%d0
0b58: 41ed af0c              lea %a5@(-20724),%a0
0b5c: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0b60: 302e fff2              movew %fp@(-14),%d0
0b64: e348                   lslw #1,%d0
0b66: 41ed af0c              lea %a5@(-20724),%a0
0b6a: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0b6e: 302e fff4              movew %fp@(-12),%d0
0b72: eb48                   lslw #5,%d0
0b74: 322e fff2              movew %fp@(-14),%d1
0b78: d041                   addw %d1,%d0
0b7a: 41ed fa3e              lea %a5@(-1474),%a0
0b7e: 1230 0000              moveb %a0@(0,%d0:w),%d1
0b82: 4881                   extw %d1
0b84: e549                   lslw #2,%d1
0b86: 41ed aaf6              lea %a5@(-21770),%a0
0b8a: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
0b8e: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
0b92: 302e fff0              movew %fp@(-16),%d0
0b96: e348                   lslw #1,%d0
0b98: 41ed af0c              lea %a5@(-20724),%a0
0b9c: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0ba0: 302e fff2              movew %fp@(-14),%d0
0ba4: e348                   lslw #1,%d0
0ba6: 41ed af0c              lea %a5@(-20724),%a0
0baa: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0bae: 302e fff0              movew %fp@(-16),%d0
0bb2: eb48                   lslw #5,%d0
0bb4: 322e fff2              movew %fp@(-14),%d1
0bb8: d041                   addw %d1,%d0
0bba: 41ed fa3e              lea %a5@(-1474),%a0
0bbe: 1230 0000              moveb %a0@(0,%d0:w),%d1
0bc2: 4881                   extw %d1
0bc4: e549                   lslw #2,%d1
0bc6: 41ed aaf6              lea %a5@(-21770),%a0
0bca: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
0bce: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
0bd2: 302e fff4              movew %fp@(-12),%d0
0bd6: e348                   lslw #1,%d0
0bd8: 41ed af0c              lea %a5@(-20724),%a0
0bdc: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0be0: 302e ffee              movew %fp@(-18),%d0
0be4: e348                   lslw #1,%d0
0be6: 41ed af0c              lea %a5@(-20724),%a0
0bea: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0bee: 302e fff4              movew %fp@(-12),%d0
0bf2: eb48                   lslw #5,%d0
0bf4: 322e ffee              movew %fp@(-18),%d1
0bf8: d041                   addw %d1,%d0
0bfa: 41ed fa3e              lea %a5@(-1474),%a0
0bfe: 1230 0000              moveb %a0@(0,%d0:w),%d1
0c02: 4881                   extw %d1
0c04: e549                   lslw #2,%d1
0c06: 41ed aaf6              lea %a5@(-21770),%a0
0c0a: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
0c0e: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
0c12: 302e fff0              movew %fp@(-16),%d0
0c16: e348                   lslw #1,%d0
0c18: 41ed af0c              lea %a5@(-20724),%a0
0c1c: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0c20: 302e ffee              movew %fp@(-18),%d0
0c24: e348                   lslw #1,%d0
0c26: 41ed af0c              lea %a5@(-20724),%a0
0c2a: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0c2e: 302e fff0              movew %fp@(-16),%d0
0c32: eb48                   lslw #5,%d0
0c34: 322e ffee              movew %fp@(-18),%d1
0c38: d041                   addw %d1,%d0
0c3a: 41ed fa3e              lea %a5@(-1474),%a0
0c3e: 1230 0000              moveb %a0@(0,%d0:w),%d1
0c42: 4881                   extw %d1
0c44: e549                   lslw #2,%d1
0c46: 41ed aaf6              lea %a5@(-21770),%a0
0c4a: 2f30 1000              movel %a0@(0,%d1:w),%sp@-
0c4e: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
0c52: 0c12 0007              cmpib #7,%a2@
0c56: 6600 0004              bnew 0xc5c
0c5a: 4212                   clrb %a2@
0c5c: 0c12 0006              cmpib #6,%a2@
0c60: 6600 0234              bnew 0xe96
0c64: 302a 0004              movew %a2@(4),%d0
0c68: 906a 0008              subw %a2@(8),%d0
0c6c: 3d40 fffe              movew %d0,%fp@(-2)
0c70: 302e fffe              movew %fp@(-2),%d0
0c74: 4a40                   tstw %d0
0c76: 6a02                   bpls 0xc7a
0c78: 4440                   negw %d0
0c7a: 0c40 0030              cmpiw #48,%d0
0c7e: 6f00 000c              blew 0xc8c
0c82: 302e fffe              movew %fp@(-2),%d0
0c86: 4440                   negw %d0
0c88: 3d40 fffe              movew %d0,%fp@(-2)
0c8c: 302a 0002              movew %a2@(2),%d0
0c90: 906a 0006              subw %a2@(6),%d0
0c94: 3d40 fffc              movew %d0,%fp@(-4)
0c98: 302e fffe              movew %fp@(-2),%d0
0c9c: 4a40                   tstw %d0
0c9e: 6a02                   bpls 0xca2
0ca0: 4440                   negw %d0
0ca2: 322e fffc              movew %fp@(-4),%d1
0ca6: 4a41                   tstw %d1
0ca8: 6a02                   bpls 0xcac
0caa: 4441                   negw %d1
0cac: d041                   addw %d1,%d0
0cae: 0c40 0005              cmpiw #5,%d0
0cb2: 6c00 008a              bgew 0xd3e
0cb6: 14bc 0007              moveb #7,%a2@
0cba: 302a 0004              movew %a2@(4),%d0
0cbe: c1fc 0060              mulsw #96,%d0
0cc2: 322a 0002              movew %a2@(2),%d1
0cc6: d041                   addw %d1,%d0
0cc8: 7200                   moveq #0,%d1
0cca: 41ed d63e              lea %a5@(-10690),%a0
0cce: 1230 0000              moveb %a0@(0,%d0:w),%d1
0cd2: 3d41 ffe8              movew %d1,%fp@(-24)
0cd6: 3f2e ffe8              movew %fp@(-24),%sp@-
0cda: 486e ffc8              pea %fp@(-56)
0cde: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
0ce2: 486e ffc8              pea %fp@(-56)
0ce6: 3f3c 00fe              movew #254,%sp@-
0cea: 3f3c 00ff              movew #255,%sp@-
0cee: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
0cf2: 486e ffc8              pea %fp@(-56)
0cf6: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
0cfa: 6700 003e              beqw 0xd3a
0cfe: 0c6e 00fe ffe8         cmpiw #254,%fp@(-24)
0d04: 6600 0016              bnew 0xd1c
0d08: 3f3c 0001              movew #1,%sp@-
0d0c: 3f3c 000a              movew #10,%sp@-
0d10: 3f3c 0001              movew #1,%sp@-
0d14: 4ead 043a              jsr %a5@(1082)   ; JT[131] -> CODE8:125e
0d18: 6000 0012              braw 0xd2c
0d1c: 3f3c 0002              movew #2,%sp@-
0d20: 3f3c 000a              movew #10,%sp@-
0d24: 3f3c 0001              movew #1,%sp@-
0d28: 4ead 043a              jsr %a5@(1082)   ; JT[131] -> CODE8:125e
0d2c: 3f3c 0003              movew #3,%sp@-
0d30: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
0d34: 3b7c 0180 a2f2         movew #384,%a5@(-23822)
0d3a: 6000 015a              braw 0xe96
0d3e: 302e fffe              movew %fp@(-2),%d0
0d42: 4a40                   tstw %d0
0d44: 6a02                   bpls 0xd48
0d46: 4440                   negw %d0
0d48: 3d40 fff8              movew %d0,%fp@(-8)
0d4c: 0c6e 0030 fff8         cmpiw #48,%fp@(-8)
0d52: 6f00 000c              blew 0xd60
0d56: 7060                   moveq #96,%d0
0d58: 906e fff8              subw %fp@(-8),%d0
0d5c: 3d40 fff8              movew %d0,%fp@(-8)
0d60: 302e fffc              movew %fp@(-4),%d0
0d64: 4a40                   tstw %d0
0d66: 6a02                   bpls 0xd6a
0d68: 4440                   negw %d0
0d6a: d06e fff8              addw %fp@(-8),%d0
0d6e: 3d40 fff6              movew %d0,%fp@(-10)
0d72: 4a6e fffe              tstw %fp@(-2)
0d76: 6c00 000c              bgew 0xd84
0d7a: 3d7c ffff fffe         movew #-1,%fp@(-2)
0d80: 6000 0008              braw 0xd8a
0d84: 3d7c 0001 fffe         movew #1,%fp@(-2)
0d8a: 4a6e fffc              tstw %fp@(-4)
0d8e: 6c00 000c              bgew 0xd9c
0d92: 3d7c ffff fffc         movew #-1,%fp@(-4)
0d98: 6000 0008              braw 0xda2
0d9c: 3d7c 0001 fffc         movew #1,%fp@(-4)
0da2: 2f07                   movel %d7,%sp@-
0da4: 7001                   moveq #1,%d0
0da6: 7e06                   moveq #6,%d7
0da8: 9e40                   subw %d0,%d7
0daa: 6d00 0056              bltw 0xe02
0dae: 3d40 fffa              movew %d0,%fp@(-6)
0db2: 558f                   subql #2,%sp
0db4: a861                   TRAP _Random
0db6: 301f                   movew %sp@+,%d0
0db8: 4a40                   tstw %d0
0dba: 6a02                   bpls 0xdbe
0dbc: 4440                   negw %d0
0dbe: 48c0                   extl %d0
0dc0: 81ee fff6              divsw %fp@(-10),%d0
0dc4: 4840                   swap %d0
0dc6: b06e fff8              cmpw %fp@(-8),%d0
0dca: 6c00 001a              bgew 0xde6
0dce: 302a 0008              movew %a2@(8),%d0
0dd2: d06e fffe              addw %fp@(-2),%d0
0dd6: e348                   lslw #1,%d0
0dd8: 41ed acca              lea %a5@(-21302),%a0
0ddc: 3570 0000 0008         movew %a0@(0,%d0:w),%a2@(8)
0de2: 6000 0016              braw 0xdfa
0de6: 302a 0006              movew %a2@(6),%d0
0dea: d06e fffc              addw %fp@(-4),%d0
0dee: e348                   lslw #1,%d0
0df0: 41ed acca              lea %a5@(-21302),%a0
0df4: 3570 0000 0006         movew %a0@(0,%d0:w),%a2@(6)
0dfa: 526e fffa              addqw #1,%fp@(-6)
0dfe: 51cf ffb2              dbf %d7,0xdb2
0e02: 2e1f                   movel %sp@+,%d7
0e04: 302e fff6              movew %fp@(-10),%d0
0e08: 0c40 0005              cmpiw #5,%d0
0e0c: 6d00 0014              bltw 0xe22
0e10: 0c40 0008              cmpiw #8,%d0
0e14: 6e00 000c              bgtw 0xe22
0e18: 157c 0001 000a         moveb #1,%a2@(10)
0e1e: 6000 0076              braw 0xe96
0e22: 0c40 0009              cmpiw #9,%d0
0e26: 6d00 0014              bltw 0xe3c
0e2a: 0c40 000c              cmpiw #12,%d0
0e2e: 6e00 000c              bgtw 0xe3c
0e32: 157c 0002 000a         moveb #2,%a2@(10)
0e38: 6000 005c              braw 0xe96
0e3c: 0c40 000d              cmpiw #13,%d0
0e40: 6d00 0014              bltw 0xe56
0e44: 0c40 0010              cmpiw #16,%d0
0e48: 6e00 000c              bgtw 0xe56
0e4c: 157c 0003 000a         moveb #3,%a2@(10)
0e52: 6000 0042              braw 0xe96
0e56: 0c40 0011              cmpiw #17,%d0
0e5a: 6d00 0014              bltw 0xe70
0e5e: 0c40 0014              cmpiw #20,%d0
0e62: 6e00 000c              bgtw 0xe70
0e66: 157c 0004 000a         moveb #4,%a2@(10)
0e6c: 6000 0028              braw 0xe96
0e70: 0c2a 0006 000a         cmpib #6,%a2@(10)
0e76: 6c00 000e              bgew 0xe86
0e7a: 102a 000a              moveb %a2@(10),%d0
0e7e: 4880                   extw %d0
0e80: 5240                   addqw #1,%d0
0e82: 1540 000a              moveb %d0,%a2@(10)
0e86: 0c2a 0005 000a         cmpib #5,%a2@(10)
0e8c: 6600 0008              bnew 0xe96
0e90: 157c 0006 000a         moveb #6,%a2@(10)
0e96: 1012                   moveb %a2@,%d0
0e98: 4880                   extw %d0
0e9a: 3f00                   movew %d0,%sp@-
0e9c: 486e ffc8              pea %fp@(-56)
0ea0: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
0ea4: 486e ffc8              pea %fp@(-56)
0ea8: 3f3c 0001              movew #1,%sp@-
0eac: 3f3c 0005              movew #5,%sp@-
0eb0: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
0eb4: 486e ffc8              pea %fp@(-56)
0eb8: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
0ebc: 6700 0482              beqw 0x1340
0ec0: 302a 0008              movew %a2@(8),%d0
0ec4: 5240                   addqw #1,%d0
0ec6: e348                   lslw #1,%d0
0ec8: 41ed acca              lea %a5@(-21302),%a0
0ecc: 3d70 0000 fffe         movew %a0@(0,%d0:w),%fp@(-2)
0ed2: 302a 0006              movew %a2@(6),%d0
0ed6: 5240                   addqw #1,%d0
0ed8: e348                   lslw #1,%d0
0eda: 41ed acca              lea %a5@(-21302),%a0
0ede: 3d70 0000 fffc         movew %a0@(0,%d0:w),%fp@(-4)
0ee4: 558f                   subql #2,%sp
0ee6: 3f2e fffe              movew %fp@(-2),%sp@-
0eea: 3f2e fffc              movew %fp@(-4),%sp@-
0eee: 4ead 044a              jsr %a5@(1098)   ; JT[133] -> CODE8:13e6
0ef2: 4a1f                   tstb %sp@+
0ef4: 6600 0004              bnew 0xefa
0ef8: 4212                   clrb %a2@
0efa: 102a 000b              moveb %a2@(11),%d0
0efe: 4880                   extw %d0
0f00: 5240                   addqw #1,%d0
0f02: 48c0                   extl %d0
0f04: 81fc 0004              divsw #4,%d0
0f08: 4840                   swap %d0
0f0a: 1540 000b              moveb %d0,%a2@(11)
0f0e: 2f07                   movel %d7,%sp@-
0f10: 7001                   moveq #1,%d0
0f12: 7e05                   moveq #5,%d7
0f14: 9e40                   subw %d0,%d7
0f16: 6d00 0400              bltw 0x1318
0f1a: 3d40 fffa              movew %d0,%fp@(-6)
0f1e: 0c12 0007              cmpib #7,%a2@
0f22: 6700 03ec              beqw 0x1310
0f26: 102a 000a              moveb %a2@(10),%d0
0f2a: 4880                   extw %d0
0f2c: e548                   lslw #2,%d0
0f2e: 322e fffe              movew %fp@(-2),%d1
0f32: 41ed b006              lea %a5@(-20474),%a0
0f36: d270 0000              addw %a0@(0,%d0:w),%d1
0f3a: e349                   lslw #1,%d1
0f3c: 41ed acca              lea %a5@(-21302),%a0
0f40: 3d70 1000 fffe         movew %a0@(0,%d1:w),%fp@(-2)
0f46: 102a 000a              moveb %a2@(10),%d0
0f4a: 4880                   extw %d0
0f4c: e548                   lslw #2,%d0
0f4e: 322e fffc              movew %fp@(-4),%d1
0f52: 41ed b004              lea %a5@(-20476),%a0
0f56: d270 0000              addw %a0@(0,%d0:w),%d1
0f5a: e349                   lslw #1,%d1
0f5c: 41ed acca              lea %a5@(-21302),%a0
0f60: 3d70 1000 fffc         movew %a0@(0,%d1:w),%fp@(-4)
0f66: 302e fffe              movew %fp@(-2),%d0
0f6a: c1fc 0060              mulsw #96,%d0
0f6e: 322e fffc              movew %fp@(-4),%d1
0f72: d041                   addw %d1,%d0
0f74: 7200                   moveq #0,%d1
0f76: 41ed d63e              lea %a5@(-10690),%a0
0f7a: 1230 0000              moveb %a0@(0,%d0:w),%d1
0f7e: 3d41 ffe8              movew %d1,%fp@(-24)
0f82: 302e ffe8              movew %fp@(-24),%d0
0f86: 0c40 0020              cmpiw #32,%d0
0f8a: 6d00 0030              bltw 0xfbc
0f8e: 0c40 00e0              cmpiw #224,%d0
0f92: 6e00 0028              bgtw 0xfbc
0f96: 302e ffe8              movew %fp@(-24),%d0
0f9a: c1fc 000e              mulsw #14,%d0
0f9e: 41ed b0ea              lea %a5@(-20246),%a0
0fa2: 0c30 0006 0000         cmpib #6,%a0@(0,%d0:w)
0fa8: 6700 000a              beqw 0xfb4
0fac: 3f2e ffe8              movew %fp@(-24),%sp@-
0fb0: 4ead 0472              jsr %a5@(1138)   ; JT[138] -> CODE8:189c
0fb4: 14bc 0007              moveb #7,%a2@
0fb8: 6000 0356              braw 0x1310
0fbc: 0c40 0011              cmpiw #17,%d0
0fc0: 6d00 001e              bltw 0xfe0
0fc4: 0c40 001f              cmpiw #31,%d0
0fc8: 6e00 0016              bgtw 0xfe0
0fcc: 3f2e fffe              movew %fp@(-2),%sp@-
0fd0: 3f2e fffc              movew %fp@(-4),%sp@-
0fd4: 4ead 0462              jsr %a5@(1122)   ; JT[136] -> CODE8:1742
0fd8: 14bc 0007              moveb #7,%a2@
0fdc: 6000 0332              braw 0x1310
0fe0: 0c40 0008              cmpiw #8,%d0
0fe4: 6d00 007c              bltw 0x1062
0fe8: 0c40 0009              cmpiw #9,%d0
0fec: 6e00 0074              bgtw 0x1062
0ff0: 302e fffe              movew %fp@(-2),%d0
0ff4: e348                   lslw #1,%d0
0ff6: 41ed ae4c              lea %a5@(-20916),%a0
0ffa: 3230 0000              movew %a0@(0,%d0:w),%d1
0ffe: e349                   lslw #1,%d1
1000: 41ed af0c              lea %a5@(-20724),%a0
1004: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
1008: 302e fffc              movew %fp@(-4),%d0
100c: e348                   lslw #1,%d0
100e: 41ed ae4c              lea %a5@(-20916),%a0
1012: 3230 0000              movew %a0@(0,%d0:w),%d1
1016: e349                   lslw #1,%d1
1018: 41ed af0c              lea %a5@(-20724),%a0
101c: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
1020: 4267                   clrw %sp@-
1022: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
1026: 302e fffe              movew %fp@(-2),%d0
102a: e348                   lslw #1,%d0
102c: 41ed ae4c              lea %a5@(-20916),%a0
1030: 3230 0000              movew %a0@(0,%d0:w),%d1
1034: e349                   lslw #1,%d1
1036: 41ed af0c              lea %a5@(-20724),%a0
103a: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
103e: 302e fffc              movew %fp@(-4),%d0
1042: e348                   lslw #1,%d0
1044: 41ed ae4c              lea %a5@(-20916),%a0
1048: 3230 0000              movew %a0@(0,%d0:w),%d1
104c: e349                   lslw #1,%d1
104e: 41ed af0c              lea %a5@(-20724),%a0
1052: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
1056: 4ead 024a              jsr %a5@(586)   ; JT[69] -> CODE6:0374
105a: 14bc 0007              moveb #7,%a2@
105e: 6000 02b0              braw 0x1310
1062: 0c40 000a              cmpiw #10,%d0
1066: 6d00 007c              bltw 0x10e4
106a: 0c40 0010              cmpiw #16,%d0
106e: 6e00 0074              bgtw 0x10e4
1072: 302e fffe              movew %fp@(-2),%d0
1076: e348                   lslw #1,%d0
1078: 41ed ae4c              lea %a5@(-20916),%a0
107c: 3230 0000              movew %a0@(0,%d0:w),%d1
1080: e349                   lslw #1,%d1
1082: 41ed af0c              lea %a5@(-20724),%a0
1086: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
108a: 302e fffc              movew %fp@(-4),%d0
108e: e348                   lslw #1,%d0
1090: 41ed ae4c              lea %a5@(-20916),%a0
1094: 3230 0000              movew %a0@(0,%d0:w),%d1
1098: e349                   lslw #1,%d1
109a: 41ed af0c              lea %a5@(-20724),%a0
109e: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
10a2: 4267                   clrw %sp@-
10a4: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
10a8: 302e fffe              movew %fp@(-2),%d0
10ac: e348                   lslw #1,%d0
10ae: 41ed ae4c              lea %a5@(-20916),%a0
10b2: 3230 0000              movew %a0@(0,%d0:w),%d1
10b6: e349                   lslw #1,%d1
10b8: 41ed af0c              lea %a5@(-20724),%a0
10bc: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
10c0: 302e fffc              movew %fp@(-4),%d0
10c4: e348                   lslw #1,%d0
10c6: 41ed ae4c              lea %a5@(-20916),%a0
10ca: 3230 0000              movew %a0@(0,%d0:w),%d1
10ce: e349                   lslw #1,%d1
10d0: 41ed af0c              lea %a5@(-20724),%a0
10d4: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
10d8: 4ead 024a              jsr %a5@(586)   ; JT[69] -> CODE6:0374
10dc: 14bc 0007              moveb #7,%a2@
10e0: 6000 022e              braw 0x1310
10e4: 0c40 0001              cmpiw #1,%d0
10e8: 6d00 000a              bltw 0x10f4
10ec: 0c40 0003              cmpiw #3,%d0
10f0: 6f00 0012              blew 0x1104
10f4: 0c40 00fd              cmpiw #253,%d0
10f8: 6700 000a              beqw 0x1104
10fc: 0c40 00fa              cmpiw #250,%d0
1100: 6600 000a              bnew 0x110c
1104: 14bc 0007              moveb #7,%a2@
1108: 6000 0206              braw 0x1310
110c: 0c40 00fc              cmpiw #252,%d0
1110: 6600 01c2              bnew 0x12d4
1114: 14bc 0007              moveb #7,%a2@
1118: 302e fffe              movew %fp@(-2),%d0
111c: e348                   lslw #1,%d0
111e: 41ed ae4c              lea %a5@(-20916),%a0
1122: 3d70 0000 fff4         movew %a0@(0,%d0:w),%fp@(-12)
1128: 302e fffc              movew %fp@(-4),%d0
112c: e348                   lslw #1,%d0
112e: 41ed ae4c              lea %a5@(-20916),%a0
1132: 3d70 0000 fff2         movew %a0@(0,%d0:w),%fp@(-14)
1138: 302e fff4              movew %fp@(-12),%d0
113c: eb48                   lslw #5,%d0
113e: 322e fff2              movew %fp@(-14),%d1
1142: d041                   addw %d1,%d0
1144: 41ed fa3e              lea %a5@(-1474),%a0
1148: 1230 0000              moveb %a0@(0,%d0:w),%d1
114c: 0c01 0027              cmpib #39,%d1
1150: 6600 001c              bnew 0x116e
1154: 302e fff4              movew %fp@(-12),%d0
1158: eb48                   lslw #5,%d0
115a: 322e fff2              movew %fp@(-14),%d1
115e: d041                   addw %d1,%d0
1160: 43ed fa3e              lea %a5@(-1474),%a1
1164: 13bc 0026 0000         moveb #38,%a1@(0,%d0:w)
116a: 6000 0164              braw 0x12d0
116e: 0c01 0028              cmpib #40,%d1
1172: 6600 001c              bnew 0x1190
1176: 302e fff4              movew %fp@(-12),%d0
117a: eb48                   lslw #5,%d0
117c: 322e fff2              movew %fp@(-14),%d1
1180: d041                   addw %d1,%d0
1182: 43ed fa3e              lea %a5@(-1474),%a1
1186: 13bc 0027 0000         moveb #39,%a1@(0,%d0:w)
118c: 6000 0142              braw 0x12d0
1190: 0c01 0026              cmpib #38,%d1
1194: 6600 013a              bnew 0x12d0
1198: 3f2e fff4              movew %fp@(-12),%sp@-
119c: 3f2e fff2              movew %fp@(-14),%sp@-
11a0: 4ead 0452              jsr %a5@(1106)   ; JT[134] -> CODE8:15d6
11a4: 302e fff4              movew %fp@(-12),%d0
11a8: e348                   lslw #1,%d0
11aa: 41ed af0c              lea %a5@(-20724),%a0
11ae: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
11b2: 302e fff2              movew %fp@(-14),%d0
11b6: e348                   lslw #1,%d0
11b8: 41ed af0c              lea %a5@(-20724),%a0
11bc: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
11c0: 4267                   clrw %sp@-
11c2: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
11c6: 302e fff4              movew %fp@(-12),%d0
11ca: 5240                   addqw #1,%d0
11cc: 0240 001f              andiw #31,%d0
11d0: eb48                   lslw #5,%d0
11d2: 322e fff2              movew %fp@(-14),%d1
11d6: d041                   addw %d1,%d0
11d8: 41ed fa3e              lea %a5@(-1474),%a0
11dc: 1230 0000              moveb %a0@(0,%d0:w),%d1
11e0: 4881                   extw %d1
11e2: 3f01                   movew %d1,%sp@-
11e4: 486e ffc8              pea %fp@(-56)
11e8: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
11ec: 486e ffc8              pea %fp@(-56)
11f0: 4267                   clrw %sp@-
11f2: 3f3c 0007              movew #7,%sp@-
11f6: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
11fa: 486e ffc8              pea %fp@(-56)
11fe: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
1202: 6700 0016              beqw 0x121a
1206: 302e fff4              movew %fp@(-12),%d0
120a: 5240                   addqw #1,%d0
120c: 0240 001f              andiw #31,%d0
1210: 3f00                   movew %d0,%sp@-
1212: 3f2e fff2              movew %fp@(-14),%sp@-
1216: 4ead 0452              jsr %a5@(1106)   ; JT[134] -> CODE8:15d6
121a: 302e fff4              movew %fp@(-12),%d0
121e: 5240                   addqw #1,%d0
1220: 0240 001f              andiw #31,%d0
1224: eb48                   lslw #5,%d0
1226: 322e fff2              movew %fp@(-14),%d1
122a: 5341                   subqw #1,%d1
122c: 0241 001f              andiw #31,%d1
1230: d041                   addw %d1,%d0
1232: 41ed fa3e              lea %a5@(-1474),%a0
1236: 1230 0000              moveb %a0@(0,%d0:w),%d1
123a: 4881                   extw %d1
123c: 3f01                   movew %d1,%sp@-
123e: 486e ffc8              pea %fp@(-56)
1242: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
1246: 486e ffc8              pea %fp@(-56)
124a: 4267                   clrw %sp@-
124c: 3f3c 0007              movew #7,%sp@-
1250: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
1254: 486e ffc8              pea %fp@(-56)
1258: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
125c: 6700 001e              beqw 0x127c
1260: 302e fff4              movew %fp@(-12),%d0
1264: 5240                   addqw #1,%d0
1266: 0240 001f              andiw #31,%d0
126a: 3f00                   movew %d0,%sp@-
126c: 302e fff2              movew %fp@(-14),%d0
1270: 5340                   subqw #1,%d0
1272: 0240 001f              andiw #31,%d0
1276: 3f00                   movew %d0,%sp@-
1278: 4ead 0452              jsr %a5@(1106)   ; JT[134] -> CODE8:15d6
127c: 302e fff4              movew %fp@(-12),%d0
1280: eb48                   lslw #5,%d0
1282: 322e fff2              movew %fp@(-14),%d1
1286: 5341                   subqw #1,%d1
1288: 0241 001f              andiw #31,%d1
128c: d041                   addw %d1,%d0
128e: 41ed fa3e              lea %a5@(-1474),%a0
1292: 1230 0000              moveb %a0@(0,%d0:w),%d1
1296: 4881                   extw %d1
1298: 3f01                   movew %d1,%sp@-
129a: 486e ffc8              pea %fp@(-56)
129e: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
12a2: 486e ffc8              pea %fp@(-56)
12a6: 4267                   clrw %sp@-
12a8: 3f3c 0007              movew #7,%sp@-
12ac: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
12b0: 486e ffc8              pea %fp@(-56)
12b4: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
12b8: 6700 0016              beqw 0x12d0
12bc: 3f2e fff4              movew %fp@(-12),%sp@-
12c0: 302e fff2              movew %fp@(-14),%d0
12c4: 5340                   subqw #1,%d0
12c6: 0240 001f              andiw #31,%d0
12ca: 3f00                   movew %d0,%sp@-
12cc: 4ead 0452              jsr %a5@(1106)   ; JT[134] -> CODE8:15d6
12d0: 6000 003e              braw 0x1310
12d4: 0c40 00fe              cmpiw #254,%d0
12d8: 6700 000a              beqw 0x12e4
12dc: 0c40 00ff              cmpiw #255,%d0
12e0: 6600 002e              bnew 0x1310
12e4: 302e ffe8              movew %fp@(-24),%d0
12e8: 0440 00fd              subiw #253,%d0
12ec: 3f00                   movew %d0,%sp@-
12ee: 3f3c 000a              movew #10,%sp@-
12f2: 3f3c 0001              movew #1,%sp@-
12f6: 4ead 043a              jsr %a5@(1082)   ; JT[131] -> CODE8:125e
12fa: 14bc 0007              moveb #7,%a2@
12fe: 3f3c 0003              movew #3,%sp@-
1302: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
1306: 3b7c 0100 a2f2         movew #256,%a5@(-23822)
130c: 6000 0002              braw 0x1310
1310: 526e fffa              addqw #1,%fp@(-6)
1314: 51cf fc08              dbf %d7,0xf1e
1318: 2e1f                   movel %sp@+,%d7
131a: 486a 0006              pea %a2@(6)
131e: 302e fffe              movew %fp@(-2),%d0
1322: 5340                   subqw #1,%d0
1324: e348                   lslw #1,%d0
1326: 41ed acca              lea %a5@(-21302),%a0
132a: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
132e: 302e fffc              movew %fp@(-4),%d0
1332: 5340                   subqw #1,%d0
1334: e348                   lslw #1,%d0
1336: 41ed acca              lea %a5@(-21302),%a0
133a: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
133e: a880                   TRAP _SetPt
1340: 526e ffec              addqw #1,%fp@(-20)
1344: 51cf f7a0              dbf %d7,0xae6
1348: 2e1f                   movel %sp@+,%d7
134a: 4cdf 0c00              moveml %sp@+,%a2-%a3
134e: 4e5e                   unlk %fp
1350: 4e75                   rts

; ===== entry JT[191] A5+1562 =====
1352: 4e56 fffa              linkw %fp,#-6
1356: 48e7 1000              moveml %d3,%sp@-
135a: 558f                   subql #2,%sp
135c: 487a 00be              pea %pc@(0x141c)
1360: a997                   TRAP _OpenResFile
1362: 3d5f fffe              movew %sp@+,%fp@(-2)
1366: 598f                   subql #4,%sp
1368: 2f3c 4753 4e44         movel #1196641860,%sp@-
136e: 487a 00ba              pea %pc@(0x142a)
1372: a9a1                   TRAP _GetNamedResource
1374: 2d5f fffa              movel %sp@+,%fp@(-6)
1378: 4aae fffa              tstl %fp@(-6)
137c: 6700 003c              beqw 0x13ba
1380: 2f2e fffa              movel %fp@(-6),%sp@-
1384: 4ead 0072              jsr %a5@(114)   ; JT[10] -> CODE1:0b3c
1388: 206e fffa              moveal %fp@(-6),%a0
138c: 2b50 a4f4              movel %a0@,%a5@(-23308)
1390: 598f                   subql #4,%sp
1392: 2f2e fffa              movel %fp@(-6),%sp@-
1396: 4ead 006a              jsr %a5@(106)   ; JT[9] -> CODE1:0aee
139a: 2b5f a3fc              movel %sp@+,%a5@(-23556)
139e: 2b7c 0000 006e         movel #110,%a5@(-23432)  [+a478]
13a6: 3f3c 001e              movew #30,%sp@-
13aa: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
13ae: 4aad a380              tstl %a5@(-23680)
13b2: 6700 0006              beqw 0x13ba
13b6: 6000 fff6              braw 0x13ae
13ba: 4aad a37c              tstl %a5@(-23684)
13be: 5ec0                   sgt %d0
13c0: 4400                   negb %d0
13c2: 558f                   subql #2,%sp
13c4: 2600                   movel %d0,%d3
13c6: a974                   TRAP _Button
13c8: 4a1f                   tstb %sp@+
13ca: 57c0                   seq %d0
13cc: 4400                   negb %d0
13ce: c600                   andb %d0,%d3
13d0: 6700 0006              beqw 0x13d8
13d4: 6000 ffe4              braw 0x13ba
13d8: 4aad a37c              tstl %a5@(-23684)
13dc: 6f00 002a              blew 0x1408
13e0: 2b6d a47c a4f0         movel %a5@(-23428),%a5@(-23312)
13e6: 2b6d a384 a3f8         movel %a5@(-23676),%a5@(-23560)
13ec: 2b7c 0000 0078         movel #120,%a5@(-23436)  [+a474]
13f4: 2b7c 0000 001d         movel #29,%a5@(-23680)  [+a380]
13fc: 4aad a380              tstl %a5@(-23680)
1400: 6700 0006              beqw 0x1408
1404: 6000 fff6              braw 0x13fc
1408: 2f2e fffa              movel %fp@(-6),%sp@-
140c: a9a3                   TRAP _ReleaseResource
140e: 3f2e fffe              movew %fp@(-2),%sp@-
1412: a99a                   TRAP _CloseResFile
1414: 4cdf 0008              moveml %sp@+,%d3
1418: 4e5e                   unlk %fp
141a: 4e75                   rts
141c: 0d47                   bchg %d6,%d7
141e: 6175                   bsrs 0x1495
1420: 6e74                   bgts 0x1496
1422: 6c65                   bges 0x1489
1424: 742e                   moveq #46,%d2
1426: 736e                   .short 0x736e
1428: 6473                   bccs 0x149d
142a: 0b42                   bchg %d5,%d2
142c: 7269                   moveq #105,%d1
142e: 6566                   bcss 0x1496
1430: 204d                   moveal %a5,%a0
1432: 7573                   .short 0x7573
1434: 6963                   bvss 0x1499
1436: 0000 0000              orib #0,%d0

; ===== entry JT[192] A5+1570 =====
143a: 4e56 fffe              linkw %fp,#-2
143e: 558f                   subql #2,%sp
1440: 486d a30e              pea %a5@(-23794)
1444: 4ead 0092              jsr %a5@(146)   ; JT[14] -> CODE1:0ba4
1448: 3d5f fffe              movew %sp@+,%fp@(-2)
144c: 3b7c 0001 a318         movew #1,%a5@(-23784)
1452: 558f                   subql #2,%sp
1454: 486d a30e              pea %a5@(-23794)
1458: 4ead 008a              jsr %a5@(138)   ; JT[13] -> CODE1:0b9a
145c: 3d5f fffe              movew %sp@+,%fp@(-2)
1460: 4e5e                   unlk %fp
1462: 4e75                   rts

; ===== entry JT[185] A5+1514 =====
1464: 4e56 fec6              linkw %fp,#-314
1468: 48e7 1020              moveml %d3/%a2,%sp@-
146c: 4ead 02b2              jsr %a5@(690)   ; JT[82] -> CODE6:2a28
1470: 102d abfb              moveb %a5@(-21509),%d0
1474: 4880                   extw %d0
1476: 3f00                   movew %d0,%sp@-
1478: 486e fec6              pea %fp@(-314)
147c: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
1480: 486e fec6              pea %fp@(-314)
1484: 3f3c 0004              movew #4,%sp@-
1488: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
148c: 486e fec6              pea %fp@(-314)
1490: 4267                   clrw %sp@-
1492: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
1496: 486e fec6              pea %fp@(-314)
149a: 3f3c 0005              movew #5,%sp@-
149e: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
14a2: 486e fec6              pea %fp@(-314)
14a6: 3f3c 0006              movew #6,%sp@-
14aa: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
14ae: 486e fec6              pea %fp@(-314)
14b2: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
14b6: 6700 0ac0              beqw 0x1f78
14ba: 0c2d 0004 abfb         cmpib #4,%a5@(-21509)
14c0: 6600 00f6              bnew 0x15b8
14c4: 302d a2fe              movew %a5@(-23810),%d0
14c8: b06d a30a              cmpw %a5@(-23798),%d0
14cc: 6600 0008              bnew 0x14d6
14d0: 1b7c 0001 a30d         moveb #1,%a5@(-23795)
14d6: 422d a2f0              clrb %a5@(-23824)
14da: 422d a305              clrb %a5@(-23803)
14de: 422d a304              clrb %a5@(-23804)
14e2: 0c6d 0007 a2fe         cmpiw #7,%a5@(-23810)
14e8: 6f00 0040              blew 0x152a
14ec: 558f                   subql #2,%sp
14ee: a861                   TRAP _Random
14f0: 301f                   movew %sp@+,%d0
14f2: 0240 0003              andiw #3,%d0
14f6: 4a40                   tstw %d0
14f8: 57c0                   seq %d0
14fa: 4400                   negb %d0
14fc: 1b40 a2f0              moveb %d0,%a5@(-23824)
1500: 558f                   subql #2,%sp
1502: a861                   TRAP _Random
1504: 301f                   movew %sp@+,%d0
1506: 0240 0003              andiw #3,%d0
150a: 0c40 0000              cmpiw #0,%d0
150e: 6600 000c              bnew 0x151c
1512: 1b7c 0001 a305         moveb #1,%a5@(-23803)
1518: 6000 0010              braw 0x152a
151c: 0c40 0001              cmpiw #1,%d0
1520: 6600 0008              bnew 0x152a
1524: 1b7c 0001 a304         moveb #1,%a5@(-23804)
152a: 4a2d a30d              tstb %a5@(-23795)
152e: 6700 0040              beqw 0x1570
1532: 4ead 0292              jsr %a5@(658)   ; JT[78] -> CODE6:1846
1536: 4ead 04ba              jsr %a5@(1210)   ; JT[147] -> CODE9:1f7a
153a: 3b7c 001e a1d8         movew #30,%a5@(-24104)
1540: 302d a2fe              movew %a5@(-23810),%d0
1544: 5840                   addqw #4,%d0
1546: 558f                   subql #2,%sp
1548: 2600                   movel %d0,%d3
154a: a861                   TRAP _Random
154c: 301f                   movew %sp@+,%d0
154e: 0240 0003              andiw #3,%d0
1552: d640                   addw %d0,%d3
1554: 3b43 a30a              movew %d3,%a5@(-23798)
1558: 426d a308              clrw %a5@(-23800)
155c: 426d a306              clrw %a5@(-23802)
1560: 2b7c 0000 0001         movel #1,%a5@(-21508)  [+abfc]
1568: 4ead 061a              jsr %a5@(1562)   ; JT[191] -> CODE12:1352
156c: 6000 004a              braw 0x15b8
1570: 486d 021a              pea %a5@(538)
1574: a9f1                   TRAP _UnloadSeg
1576: 486d 020a              pea %a5@(522)
157a: a9f1                   TRAP _UnloadSeg
157c: 3f2d a2fc              movew %a5@(-23812),%sp@-
1580: 4ead 028a              jsr %a5@(650)   ; JT[77] -> CODE6:161e
1584: 3b6d a2fc a2fe         movew %a5@(-23812),%a5@(-23810)
158a: 3f2d a2fe              movew %a5@(-23810),%sp@-
158e: 4ead 04b2              jsr %a5@(1202)   ; JT[146] -> CODE9:1c42
1592: 486d 04b2              pea %a5@(1202)
1596: a9f1                   TRAP _UnloadSeg
1598: 302d a2fe              movew %a5@(-23810),%d0
159c: 5240                   addqw #1,%d0
159e: 3b40 a2fc              movew %d0,%a5@(-23812)
15a2: 2b7c 0000 0001         movel #1,%a5@(-21508)  [+abfc]
15aa: 422d a2f1              clrb %a5@(-23823)
15ae: 3b7c 0180 a2f2         movew #384,%a5@(-23822)
15b4: 4ead 061a              jsr %a5@(1562)   ; JT[191] -> CODE12:1352
15b8: 4a2d abfb              tstb %a5@(-21509)
15bc: 6600 0072              bnew 0x1630
15c0: 486d 021a              pea %a5@(538)
15c4: a9f1                   TRAP _UnloadSeg
15c6: 486d 020a              pea %a5@(522)
15ca: a9f1                   TRAP _UnloadSeg
15cc: 422d a305              clrb %a5@(-23803)
15d0: 422d a304              clrb %a5@(-23804)
15d4: 422d a2f0              clrb %a5@(-23824)
15d8: 3b7c 0001 a2fc         movew #1,%a5@(-23812)
15de: 3f2d a2fc              movew %a5@(-23812),%sp@-
15e2: 4ead 028a              jsr %a5@(650)   ; JT[77] -> CODE6:161e
15e6: 3b6d a2fc a2fe         movew %a5@(-23812),%a5@(-23810)
15ec: 3f2d a2fe              movew %a5@(-23810),%sp@-
15f0: 4ead 04b2              jsr %a5@(1202)   ; JT[146] -> CODE9:1c42
15f4: 486d 04b2              pea %a5@(1202)
15f8: a9f1                   TRAP _UnloadSeg
15fa: 302d a2fe              movew %a5@(-23810),%d0
15fe: 5240                   addqw #1,%d0
1600: 3b40 a2fc              movew %d0,%a5@(-23812)
1604: 2b7c 0000 0001         movel #1,%a5@(-21508)  [+abfc]
160c: 422d a2f1              clrb %a5@(-23823)
1610: 3b7c 0180 a2f2         movew #384,%a5@(-23822)
1616: 558f                   subql #2,%sp
1618: a861                   TRAP _Random
161a: 301f                   movew %sp@+,%d0
161c: 0240 0003              andiw #3,%d0
1620: 0640 000b              addiw #11,%d0
1624: 3b40 a30a              movew %d0,%a5@(-23798)
1628: 422d a30d              clrb %a5@(-23795)
162c: 4ead 061a              jsr %a5@(1562)   ; JT[191] -> CODE12:1352
1630: 0c2d 0005 abfb         cmpib #5,%a5@(-21509)
1636: 6700 005e              beqw 0x1696
163a: 4a2d a4fd              tstb %a5@(-23299)
163e: 6700 0028              beqw 0x1668
1642: 1b7c 0001 a4fd         moveb #1,%a5@(-23299)
1648: 1b7c 0001 a4fb         moveb #1,%a5@(-23301)
164e: 1b7c 0004 a4fc         moveb #4,%a5@(-23300)
1654: 1b7c 0001 a303         moveb #1,%a5@(-23805)
165a: 0c6d ffff a2f6         cmpiw #-1,%a5@(-23818)
1660: 6600 0006              bnew 0x1668
1664: 426d a2f6              clrw %a5@(-23818)
1668: 4a2d a523              tstb %a5@(-23261)
166c: 6700 0028              beqw 0x1696
1670: 1b7c 0001 a523         moveb #1,%a5@(-23261)
1676: 1b7c 0001 a521         moveb #1,%a5@(-23263)
167c: 1b7c 0004 a522         moveb #4,%a5@(-23262)
1682: 1b7c 0001 a302         moveb #1,%a5@(-23806)
1688: 0c6d ffff a2f4         cmpiw #-1,%a5@(-23820)
168e: 6600 0006              bnew 0x1696
1692: 426d a2f4              clrw %a5@(-23820)
1696: 4ead 02ca              jsr %a5@(714)   ; JT[85] -> CODE6:001c
169a: 4ead 0262              jsr %a5@(610)   ; JT[72] -> CODE6:05a8
169e: 4ead 026a              jsr %a5@(618)   ; JT[73] -> CODE6:0668
16a2: 4ead 02d2              jsr %a5@(722)   ; JT[86] -> CODE6:008a
16a6: 102d abfb              moveb %a5@(-21509),%d0
16aa: 4880                   extw %d0
16ac: 3f00                   movew %d0,%sp@-
16ae: 486e fec6              pea %fp@(-314)
16b2: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
16b6: 486e fec6              pea %fp@(-314)
16ba: 4267                   clrw %sp@-
16bc: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
16c0: 486e fec6              pea %fp@(-314)
16c4: 3f3c 0006              movew #6,%sp@-
16c8: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
16cc: 486e fec6              pea %fp@(-314)
16d0: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
16d4: 6700 00cc              beqw 0x17a2
16d8: 4a2d a301              tstb %a5@(-23807)
16dc: 6700 004c              beqw 0x172a
16e0: 3f3c 0001              movew #1,%sp@-
16e4: 3f3c 0001              movew #1,%sp@-
16e8: 4ead 0492              jsr %a5@(1170)   ; JT[142] -> CODE8:19fe
16ec: 4ead 048a              jsr %a5@(1162)   ; JT[141] -> CODE8:1a4c
16f0: 598f                   subql #4,%sp
16f2: a975                   TRAP _TickCount
16f4: 201f                   movel %sp@+,%d0
16f6: 5c80                   addql #6,%d0
16f8: 2d40 fffc              movel %d0,%fp@(-4)
16fc: 598f                   subql #4,%sp
16fe: a975                   TRAP _TickCount
1700: 202e fffc              movel %fp@(-4),%d0
1704: b09f                   cmpl %sp@+,%d0
1706: 6f00 0006              blew 0x170e
170a: 6000 fff0              braw 0x16fc
170e: 4a6d a1a8              tstw %a5@(-24152)
1712: 6f00 000a              blew 0x171e
1716: 4ead 048a              jsr %a5@(1162)   ; JT[141] -> CODE8:1a4c
171a: 6000 fff2              braw 0x170e
171e: 4aad a37c              tstl %a5@(-23684)
1722: 6f00 0006              blew 0x172a
1726: 6000 fff6              braw 0x171e
172a: 4a2d a300              tstb %a5@(-23808)
172e: 6700 006a              beqw 0x179a
1732: 598f                   subql #4,%sp
1734: a975                   TRAP _TickCount
1736: 201f                   movel %sp@+,%d0
1738: 0680 0000 0064         addil #100,%d0
173e: 2d40 fffc              movel %d0,%fp@(-4)
1742: 4a2d a301              tstb %a5@(-23807)
1746: 6700 0014              beqw 0x175c
174a: 598f                   subql #4,%sp
174c: a975                   TRAP _TickCount
174e: 202e fffc              movel %fp@(-4),%d0
1752: b09f                   cmpl %sp@+,%d0
1754: 6f00 0006              blew 0x175c
1758: 6000 fff0              braw 0x174a
175c: 3f3c 0002              movew #2,%sp@-
1760: 3f3c 0001              movew #1,%sp@-
1764: 4ead 0492              jsr %a5@(1170)   ; JT[142] -> CODE8:19fe
1768: 4ead 048a              jsr %a5@(1162)   ; JT[141] -> CODE8:1a4c
176c: 598f                   subql #4,%sp
176e: a975                   TRAP _TickCount
1770: 201f                   movel %sp@+,%d0
1772: 5c80                   addql #6,%d0
1774: 2d40 fffc              movel %d0,%fp@(-4)
1778: 598f                   subql #4,%sp
177a: a975                   TRAP _TickCount
177c: 202e fffc              movel %fp@(-4),%d0
1780: b09f                   cmpl %sp@+,%d0
1782: 6f00 0006              blew 0x178a
1786: 6000 fff0              braw 0x1778
178a: 4a6d a1a8              tstw %a5@(-24152)
178e: 6f00 000a              blew 0x179a
1792: 4ead 048a              jsr %a5@(1162)   ; JT[141] -> CODE8:1a4c
1796: 6000 fff2              braw 0x178a
179a: 422d a301              clrb %a5@(-23807)
179e: 422d a300              clrb %a5@(-23808)
17a2: 1b7c 0003 abfb         moveb #3,%a5@(-21509)
17a8: 4ead 0622              jsr %a5@(1570)   ; JT[192] -> CODE12:143a
17ac: 598f                   subql #4,%sp
17ae: a975                   TRAP _TickCount
17b0: 201f                   movel %sp@+,%d0
17b2: 0680 0000 001e         addil #30,%d0
17b8: 2d40 fee8              movel %d0,%fp@(-280)
17bc: 598f                   subql #4,%sp
17be: a975                   TRAP _TickCount
17c0: 201f                   movel %sp@+,%d0
17c2: 0680 0000 001e         addil #30,%d0
17c8: 2d40 fffc              movel %d0,%fp@(-4)
17cc: 0c2d 0003 abfb         cmpib #3,%a5@(-21509)
17d2: 6600 06fe              bnew 0x1ed2
17d6: 598f                   subql #4,%sp
17d8: a975                   TRAP _TickCount
17da: 201f                   movel %sp@+,%d0
17dc: 5c80                   addql #6,%d0
17de: 2d40 fffc              movel %d0,%fp@(-4)
17e2: 202d abfc              movel %a5@(-21508),%d0
17e6: 720c                   moveq #12,%d1
17e8: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:0060
17ec: 4a80                   tstl %d0
17ee: 6600 0056              bnew 0x1846
17f2: 4a2d a303              tstb %a5@(-23805)
17f6: 6700 0024              beqw 0x181c
17fa: 3f3c 0001              movew #1,%sp@-
17fe: 3f3c 0001              movew #1,%sp@-
1802: 4267                   clrw %sp@-
1804: 4ead 043a              jsr %a5@(1082)   ; JT[131] -> CODE8:125e
1808: 0cad 0000 0064         cmpil #100,%a5@(-23272)  [+a518]
1810: 6c00 000a              bgew 0x181c
1814: 3f3c 000e              movew #14,%sp@-
1818: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
181c: 4a2d a302              tstb %a5@(-23806)
1820: 6700 0024              beqw 0x1846
1824: 3f3c 0002              movew #2,%sp@-
1828: 3f3c 0001              movew #1,%sp@-
182c: 4267                   clrw %sp@-
182e: 4ead 043a              jsr %a5@(1082)   ; JT[131] -> CODE8:125e
1832: 0cad 0000 0064         cmpil #100,%a5@(-23234)  [+a53e]
183a: 6c00 000a              bgew 0x1846
183e: 3f3c 000e              movew #14,%sp@-
1842: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
1846: 4ead 05fa              jsr %a5@(1530)   ; JT[187] -> CODE12:0034
184a: 4aad a518              tstl %a5@(-23272)
184e: 57c0                   seq %d0
1850: 4400                   negb %d0
1852: 4a2d a4fd              tstb %a5@(-23299)
1856: 56c1                   sne %d1
1858: 4401                   negb %d1
185a: c001                   andb %d1,%d0
185c: 6700 000a              beqw 0x1868
1860: 3f3c 0001              movew #1,%sp@-
1864: 4ead 0432              jsr %a5@(1074)   ; JT[130] -> CODE8:1132
1868: 4aad a53e              tstl %a5@(-23234)
186c: 57c0                   seq %d0
186e: 4400                   negb %d0
1870: 4a2d a523              tstb %a5@(-23261)
1874: 56c1                   sne %d1
1876: 4401                   negb %d1
1878: c001                   andb %d1,%d0
187a: 6700 000a              beqw 0x1886
187e: 3f3c 0002              movew #2,%sp@-
1882: 4ead 0432              jsr %a5@(1074)   ; JT[130] -> CODE8:1132
1886: 4ead 0542              jsr %a5@(1346)   ; JT[164] -> CODE10:0820
188a: 4ead 0612              jsr %a5@(1554)   ; JT[190] -> CODE12:03d2
188e: 4ead 056a              jsr %a5@(1386)   ; JT[169] -> CODE11:2a4e
1892: 302d ac04              movew %a5@(-21500),%d0
1896: e348                   lslw #1,%d0
1898: 41ed ae4c              lea %a5@(-20916),%a0
189c: 3d70 0000 fef6         movew %a0@(0,%d0:w),%fp@(-266)
18a2: 302d ac02              movew %a5@(-21502),%d0
18a6: e348                   lslw #1,%d0
18a8: 41ed ae4c              lea %a5@(-20916),%a0
18ac: 3d70 0000 fef8         movew %a0@(0,%d0:w),%fp@(-264)
18b2: 202d abfc              movel %a5@(-21508),%d0
18b6: 7204                   moveq #4,%d1
18b8: 4ead 0112              jsr %a5@(274)   ; JT[30] -> CODE1:0060
18bc: 3d40 feee              movew %d0,%fp@(-274)
18c0: 0c6e 0003 feee         cmpiw #3,%fp@(-274)
18c6: 6600 0008              bnew 0x18d0
18ca: 3d7c 0001 feee         movew #1,%fp@(-274)
18d0: 4a2d a1e4              tstb %a5@(-24092)
18d4: 6700 0006              beqw 0x18dc
18d8: 4ead 025a              jsr %a5@(602)   ; JT[71] -> CODE6:0588
18dc: 2f07                   movel %d7,%sp@-
18de: 302e fef8              movew %fp@(-264),%d0
18e2: 0640 000e              addiw #14,%d0
18e6: 322e fef8              movew %fp@(-264),%d1
18ea: 3e00                   movew %d0,%d7
18ec: 9e41                   subw %d1,%d7
18ee: 6d00 0402              bltw 0x1cf2
18f2: 3d41 fef2              movew %d1,%fp@(-270)
18f6: 2f07                   movel %d7,%sp@-
18f8: 302e fef6              movew %fp@(-266),%d0
18fc: 0640 000e              addiw #14,%d0
1900: 3e2e fef6              movew %fp@(-266),%d7
1904: 9e40                   subw %d0,%d7
1906: 6e00 03e0              bgtw 0x1ce8
190a: 3d40 fef4              movew %d0,%fp@(-268)
190e: 4447                   negw %d7
1910: 302e fef4              movew %fp@(-268),%d0
1914: 0240 001f              andiw #31,%d0
1918: e348                   lslw #1,%d0
191a: 41ed af0c              lea %a5@(-20724),%a0
191e: 3230 0000              movew %a0@(0,%d0:w),%d1
1922: c3fc 0060              mulsw #96,%d1
1926: 302e fef2              movew %fp@(-270),%d0
192a: 0240 001f              andiw #31,%d0
192e: e348                   lslw #1,%d0
1930: 41ed af0c              lea %a5@(-20724),%a0
1934: 3430 0000              movew %a0@(0,%d0:w),%d2
1938: d242                   addw %d2,%d1
193a: 7000                   moveq #0,%d0
193c: 41ed d63e              lea %a5@(-10690),%a0
1940: 1030 1000              moveb %a0@(0,%d1:w),%d0
1944: 3d40 feec              movew %d0,%fp@(-276)
1948: 302e feec              movew %fp@(-276),%d0
194c: 0c40 0001              cmpiw #1,%d0
1950: 6d00 0086              bltw 0x19d8
1954: 0c40 0003              cmpiw #3,%d0
1958: 6e00 007e              bgtw 0x19d8
195c: 302e fef4              movew %fp@(-268),%d0
1960: 0240 001f              andiw #31,%d0
1964: e348                   lslw #1,%d0
1966: 41ed af0c              lea %a5@(-20724),%a0
196a: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
196e: 302e fef2              movew %fp@(-270),%d0
1972: 0240 001f              andiw #31,%d0
1976: e348                   lslw #1,%d0
1978: 41ed af0c              lea %a5@(-20724),%a0
197c: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1980: 302e feee              movew %fp@(-274),%d0
1984: 5240                   addqw #1,%d0
1986: 3f00                   movew %d0,%sp@-
1988: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
198c: 302e fef4              movew %fp@(-268),%d0
1990: 0240 001f              andiw #31,%d0
1994: e348                   lslw #1,%d0
1996: 41ed af0c              lea %a5@(-20724),%a0
199a: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
199e: 302e fef2              movew %fp@(-270),%d0
19a2: 0240 001f              andiw #31,%d0
19a6: e348                   lslw #1,%d0
19a8: 41ed af0c              lea %a5@(-20724),%a0
19ac: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
19b0: 302e feec              movew %fp@(-276),%d0
19b4: 4880                   extw %d0
19b6: e548                   lslw #2,%d0
19b8: 41ed be2e              lea %a5@(-16850),%a0
19bc: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
19c0: 302e feec              movew %fp@(-276),%d0
19c4: 4880                   extw %d0
19c6: e548                   lslw #2,%d0
19c8: 41ed bdae              lea %a5@(-16978),%a0
19cc: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
19d0: 4ead 021a              jsr %a5@(538)   ; JT[63] -> CODE4:001c
19d4: 6000 030a              braw 0x1ce0
19d8: 0c40 0004              cmpiw #4,%d0
19dc: 6d00 0056              bltw 0x1a34
19e0: 0c40 0010              cmpiw #16,%d0
19e4: 6e00 004e              bgtw 0x1a34
19e8: 302e fef4              movew %fp@(-268),%d0
19ec: 0240 001f              andiw #31,%d0
19f0: e348                   lslw #1,%d0
19f2: 41ed af0c              lea %a5@(-20724),%a0
19f6: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
19fa: 302e fef2              movew %fp@(-270),%d0
19fe: 0240 001f              andiw #31,%d0
1a02: e348                   lslw #1,%d0
1a04: 41ed af0c              lea %a5@(-20724),%a0
1a08: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1a0c: 302e feec              movew %fp@(-276),%d0
1a10: 4880                   extw %d0
1a12: e548                   lslw #2,%d0
1a14: 41ed be2e              lea %a5@(-16850),%a0
1a18: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
1a1c: 302e feec              movew %fp@(-276),%d0
1a20: 4880                   extw %d0
1a22: e548                   lslw #2,%d0
1a24: 41ed bdae              lea %a5@(-16978),%a0
1a28: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
1a2c: 4ead 021a              jsr %a5@(538)   ; JT[63] -> CODE4:001c
1a30: 6000 02ae              braw 0x1ce0
1a34: 0c40 0011              cmpiw #17,%d0
1a38: 6d00 007a              bltw 0x1ab4
1a3c: 0c40 001f              cmpiw #31,%d0
1a40: 6e00 0072              bgtw 0x1ab4
1a44: 558f                   subql #2,%sp
1a46: a861                   TRAP _Random
1a48: 301f                   movew %sp@+,%d0
1a4a: 48c0                   extl %d0
1a4c: 81fc 000c              divsw #12,%d0
1a50: 4840                   swap %d0
1a52: 4a40                   tstw %d0
1a54: 6600 0012              bnew 0x1a68
1a58: 3f2e fef4              movew %fp@(-268),%sp@-
1a5c: 3f2e fef2              movew %fp@(-270),%sp@-
1a60: 3f2e feec              movew %fp@(-276),%sp@-
1a64: 4ead 0602              jsr %a5@(1538)   ; JT[188] -> CODE12:024c
1a68: 302e fef4              movew %fp@(-268),%d0
1a6c: 0240 001f              andiw #31,%d0
1a70: e348                   lslw #1,%d0
1a72: 41ed af0c              lea %a5@(-20724),%a0
1a76: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1a7a: 302e fef2              movew %fp@(-270),%d0
1a7e: 0240 001f              andiw #31,%d0
1a82: e348                   lslw #1,%d0
1a84: 41ed af0c              lea %a5@(-20724),%a0
1a88: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1a8c: 302e feec              movew %fp@(-276),%d0
1a90: 4880                   extw %d0
1a92: e548                   lslw #2,%d0
1a94: 41ed be2e              lea %a5@(-16850),%a0
1a98: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
1a9c: 302e feec              movew %fp@(-276),%d0
1aa0: 4880                   extw %d0
1aa2: e548                   lslw #2,%d0
1aa4: 41ed bdae              lea %a5@(-16978),%a0
1aa8: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
1aac: 4ead 021a              jsr %a5@(538)   ; JT[63] -> CODE4:001c
1ab0: 6000 022e              braw 0x1ce0
1ab4: 0c40 00fb              cmpiw #251,%d0
1ab8: 6600 00f2              bnew 0x1bac
1abc: 302e fef4              movew %fp@(-268),%d0
1ac0: 0240 001f              andiw #31,%d0
1ac4: eb48                   lslw #5,%d0
1ac6: 322e fef2              movew %fp@(-270),%d1
1aca: 0241 001f              andiw #31,%d1
1ace: d041                   addw %d1,%d0
1ad0: 41ed fa3e              lea %a5@(-1474),%a0
1ad4: 1230 0000              moveb %a0@(0,%d0:w),%d1
1ad8: 0c01 003c              cmpib #60,%d1
1adc: 6d00 0066              bltw 0x1b44
1ae0: 0c01 003e              cmpib #62,%d1
1ae4: 6e00 005e              bgtw 0x1b44
1ae8: 302e fef4              movew %fp@(-268),%d0
1aec: eb48                   lslw #5,%d0
1aee: 322e fef2              movew %fp@(-270),%d1
1af2: d041                   addw %d1,%d0
1af4: 322e feee              movew %fp@(-274),%d1
1af8: 0641 003c              addiw #60,%d1
1afc: 43ed fa3e              lea %a5@(-1474),%a1
1b00: 1381 0000              moveb %d1,%a1@(0,%d0:w)
1b04: 302e fef4              movew %fp@(-268),%d0
1b08: 0240 001f              andiw #31,%d0
1b0c: e348                   lslw #1,%d0
1b0e: 41ed af0c              lea %a5@(-20724),%a0
1b12: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1b16: 302e fef2              movew %fp@(-270),%d0
1b1a: 0240 001f              andiw #31,%d0
1b1e: e348                   lslw #1,%d0
1b20: 41ed af0c              lea %a5@(-20724),%a0
1b24: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1b28: 302e feee              movew %fp@(-274),%d0
1b2c: 0640 003c              addiw #60,%d0
1b30: 4880                   extw %d0
1b32: e548                   lslw #2,%d0
1b34: 41ed aaf6              lea %a5@(-21770),%a0
1b38: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
1b3c: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
1b40: 6000 0066              braw 0x1ba8
1b44: 0c01 0008              cmpib #8,%d1
1b48: 6d00 005e              bltw 0x1ba8
1b4c: 0c01 000a              cmpib #10,%d1
1b50: 6e00 0056              bgtw 0x1ba8
1b54: 302e fef4              movew %fp@(-268),%d0
1b58: eb48                   lslw #5,%d0
1b5a: 322e fef2              movew %fp@(-270),%d1
1b5e: d041                   addw %d1,%d0
1b60: 322e feee              movew %fp@(-274),%d1
1b64: 5041                   addqw #8,%d1
1b66: 43ed fa3e              lea %a5@(-1474),%a1
1b6a: 1381 0000              moveb %d1,%a1@(0,%d0:w)
1b6e: 302e fef4              movew %fp@(-268),%d0
1b72: 0240 001f              andiw #31,%d0
1b76: e348                   lslw #1,%d0
1b78: 41ed af0c              lea %a5@(-20724),%a0
1b7c: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1b80: 302e fef2              movew %fp@(-270),%d0
1b84: 0240 001f              andiw #31,%d0
1b88: e348                   lslw #1,%d0
1b8a: 41ed af0c              lea %a5@(-20724),%a0
1b8e: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
1b92: 302e feee              movew %fp@(-274),%d0
1b96: 5040                   addqw #8,%d0
1b98: 4880                   extw %d0
1b9a: e548                   lslw #2,%d0
1b9c: 41ed aaf6              lea %a5@(-21770),%a0
1ba0: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
1ba4: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
1ba8: 6000 0136              braw 0x1ce0
1bac: 0c40 0020              cmpiw #32,%d0
1bb0: 6d00 0076              bltw 0x1c28
1bb4: 0c40 00e0              cmpiw #224,%d0
1bb8: 6e00 006e              bgtw 0x1c28
1bbc: 302e feec              movew %fp@(-276),%d0
1bc0: c1fc 000e              mulsw #14,%d0
1bc4: 45ed b0ea              lea %a5@(-20246),%a2
1bc8: 45f2 0000              lea %a2@(0,%d0:w),%a2
1bcc: 3f2a 0006              movew %a2@(6),%sp@-
1bd0: 3f2a 0004              movew %a2@(4),%sp@-
1bd4: 1012                   moveb %a2@,%d0
1bd6: 4880                   extw %d0
1bd8: c1fc 016c              mulsw #364,%d0
1bdc: 122a 0008              moveb %a2@(8),%d1
1be0: 4881                   extw %d1
1be2: c3fc 001c              mulsw #28,%d1
1be6: d041                   addw %d1,%d0
1be8: 122a 0001              moveb %a2@(1),%d1
1bec: 4881                   extw %d1
1bee: e549                   lslw #2,%d1
1bf0: d041                   addw %d1,%d0
1bf2: 41ed c8a2              lea %a5@(-14174),%a0
1bf6: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
1bfa: 1012                   moveb %a2@,%d0
1bfc: 4880                   extw %d0
1bfe: c1fc 016c              mulsw #364,%d0
1c02: 122a 0008              moveb %a2@(8),%d1
1c06: 4881                   extw %d1
1c08: c3fc 001c              mulsw #28,%d1
1c0c: d041                   addw %d1,%d0
1c0e: 122a 0001              moveb %a2@(1),%d1
1c12: 4881                   extw %d1
1c14: e549                   lslw #2,%d1
1c16: d041                   addw %d1,%d0
1c18: 41ed beae              lea %a5@(-16722),%a0
1c1c: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
1c20: 4ead 021a              jsr %a5@(538)   ; JT[63] -> CODE4:001c
1c24: 6000 00ba              braw 0x1ce0
1c28: 0c40 00fe              cmpiw #254,%d0
1c2c: 6600 0058              bnew 0x1c86
1c30: 302d a2f6              movew %a5@(-23818),%d0
1c34: e208                   lsrb #1,%d0
1c36: 6500 004a              bcsw 0x1c82
1c3a: 45ed a4fa              lea %a5@(-23302),%a2
1c3e: 3f2a 001c              movew %a2@(28),%sp@-
1c42: 3f2a 001a              movew %a2@(26),%sp@-
1c46: 102a 0002              moveb %a2@(2),%d0
1c4a: 4880                   extw %d0
1c4c: c1fc 001c              mulsw #28,%d0
1c50: 122a 0001              moveb %a2@(1),%d1
1c54: 4881                   extw %d1
1c56: e549                   lslw #2,%d1
1c58: d041                   addw %d1,%d0
1c5a: 41ed a81e              lea %a5@(-22498),%a0
1c5e: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
1c62: 102a 0002              moveb %a2@(2),%d0
1c66: 4880                   extw %d0
1c68: c1fc 001c              mulsw #28,%d0
1c6c: 122a 0001              moveb %a2@(1),%d1
1c70: 4881                   extw %d1
1c72: e549                   lslw #2,%d1
1c74: d041                   addw %d1,%d0
1c76: 41ed a546              lea %a5@(-23226),%a0
1c7a: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
1c7e: 4ead 021a              jsr %a5@(538)   ; JT[63] -> CODE4:001c
1c82: 6000 005c              braw 0x1ce0
1c86: 0c40 00ff              cmpiw #255,%d0
1c8a: 6600 0054              bnew 0x1ce0
1c8e: 302d a2f4              movew %a5@(-23820),%d0
1c92: e208                   lsrb #1,%d0
1c94: 6500 004a              bcsw 0x1ce0
1c98: 45ed a520              lea %a5@(-23264),%a2
1c9c: 3f2a 001c              movew %a2@(28),%sp@-
1ca0: 3f2a 001a              movew %a2@(26),%sp@-
1ca4: 102a 0002              moveb %a2@(2),%d0
1ca8: 4880                   extw %d0
1caa: c1fc 001c              mulsw #28,%d0
1cae: 122a 0001              moveb %a2@(1),%d1
1cb2: 4881                   extw %d1
1cb4: e549                   lslw #2,%d1
1cb6: d041                   addw %d1,%d0
1cb8: 41ed a98a              lea %a5@(-22134),%a0
1cbc: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
1cc0: 102a 0002              moveb %a2@(2),%d0
1cc4: 4880                   extw %d0
1cc6: c1fc 001c              mulsw #28,%d0
1cca: 122a 0001              moveb %a2@(1),%d1
1cce: 4881                   extw %d1
1cd0: e549                   lslw #2,%d1
1cd2: d041                   addw %d1,%d0
1cd4: 41ed a6b2              lea %a5@(-22862),%a0
1cd8: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
1cdc: 4ead 021a              jsr %a5@(538)   ; JT[63] -> CODE4:001c
1ce0: 536e fef4              subqw #1,%fp@(-268)
1ce4: 51cf fc2a              dbf %d7,0x1910
1ce8: 2e1f                   movel %sp@+,%d7
1cea: 526e fef2              addqw #1,%fp@(-270)
1cee: 51cf fc06              dbf %d7,0x18f6
1cf2: 2e1f                   movel %sp@+,%d7
1cf4: 2f07                   movel %d7,%sp@-
1cf6: 7001                   moveq #1,%d0
1cf8: 7e10                   moveq #16,%d7
1cfa: 9e40                   subw %d0,%d7
1cfc: 6d00 00e0              bltw 0x1dde
1d00: 3d40 fef4              movew %d0,%fp@(-268)
1d04: 302e fef4              movew %fp@(-268),%d0
1d08: c1fc 000c              mulsw #12,%d0
1d0c: 45ed b02c              lea %a5@(-20436),%a2
1d10: 45f2 0000              lea %a2@(0,%d0:w),%a2
1d14: 1012                   moveb %a2@,%d0
1d16: 0c00 0000              cmpib #0,%d0
1d1a: 6600 0006              bnew 0x1d22
1d1e: 6000 00b6              braw 0x1dd6
1d22: 0c00 0003              cmpib #3,%d0
1d26: 6600 006e              bnew 0x1d96
1d2a: 3f2a 0008              movew %a2@(8),%sp@-
1d2e: 3f2a 0006              movew %a2@(6),%sp@-
1d32: 1012                   moveb %a2@,%d0
1d34: 4880                   extw %d0
1d36: c1fc 0034              mulsw #52,%d0
1d3a: 122a 000a              moveb %a2@(10),%d1
1d3e: 4881                   extw %d1
1d40: e749                   lslw #3,%d1
1d42: 142a 000b              moveb %a2@(11),%d2
1d46: 4882                   extw %d2
1d48: d242                   addw %d2,%d1
1d4a: 41ed bd38              lea %a5@(-17096),%a0
1d4e: 1430 1000              moveb %a0@(0,%d1:w),%d2
1d52: 4882                   extw %d2
1d54: e54a                   lslw #2,%d2
1d56: d042                   addw %d2,%d0
1d58: 41ed d436              lea %a5@(-11210),%a0
1d5c: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
1d60: 1012                   moveb %a2@,%d0
1d62: 4880                   extw %d0
1d64: c1fc 0034              mulsw #52,%d0
1d68: 122a 000a              moveb %a2@(10),%d1
1d6c: 4881                   extw %d1
1d6e: e749                   lslw #3,%d1
1d70: 142a 000b              moveb %a2@(11),%d2
1d74: 4882                   extw %d2
1d76: d242                   addw %d2,%d1
1d78: 41ed bd38              lea %a5@(-17096),%a0
1d7c: 1430 1000              moveb %a0@(0,%d1:w),%d2
1d80: 4882                   extw %d2
1d82: e54a                   lslw #2,%d2
1d84: d042                   addw %d2,%d0
1d86: 41ed d296              lea %a5@(-11626),%a0
1d8a: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
1d8e: 4ead 021a              jsr %a5@(538)   ; JT[63] -> CODE4:001c
1d92: 6000 0042              braw 0x1dd6
1d96: 3f2a 0008              movew %a2@(8),%sp@-
1d9a: 3f2a 0006              movew %a2@(6),%sp@-
1d9e: 1012                   moveb %a2@,%d0
1da0: 4880                   extw %d0
1da2: c1fc 0034              mulsw #52,%d0
1da6: 122a 000a              moveb %a2@(10),%d1
1daa: 4881                   extw %d1
1dac: e549                   lslw #2,%d1
1dae: d041                   addw %d1,%d0
1db0: 41ed d436              lea %a5@(-11210),%a0
1db4: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
1db8: 1012                   moveb %a2@,%d0
1dba: 4880                   extw %d0
1dbc: c1fc 0034              mulsw #52,%d0
1dc0: 122a 000a              moveb %a2@(10),%d1
1dc4: 4881                   extw %d1
1dc6: e549                   lslw #2,%d1
1dc8: d041                   addw %d1,%d0
1dca: 41ed d296              lea %a5@(-11626),%a0
1dce: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
1dd2: 4ead 021a              jsr %a5@(538)   ; JT[63] -> CODE4:001c
1dd6: 526e fef4              addqw #1,%fp@(-268)
1dda: 51cf ff28              dbf %d7,0x1d04
1dde: 2e1f                   movel %sp@+,%d7
1de0: 0c2d 0003 abfb         cmpib #3,%a5@(-21509)
1de6: 57c0                   seq %d0
1de8: 4400                   negb %d0
1dea: c02d a1e4              andb %a5@(-24092),%d0
1dee: 6700 0006              beqw 0x1df6
1df2: 4ead 0252              jsr %a5@(594)   ; JT[70] -> CODE6:04e0
1df6: 202d abfc              movel %a5@(-21508),%d0
1dfa: 5280                   addql #1,%d0
1dfc: 2b40 abfc              movel %d0,%a5@(-21508)
1e00: 4a2d a30d              tstb %a5@(-23795)
1e04: 6700 004e              beqw 0x1e54
1e08: 598f                   subql #4,%sp
1e0a: a975                   TRAP _TickCount
1e0c: 202e fee8              movel %fp@(-280),%d0
1e10: b09f                   cmpl %sp@+,%d0
1e12: 6e00 0024              bgtw 0x1e38
1e16: 302d a1d8              movew %a5@(-24104),%d0
1e1a: 5340                   subqw #1,%d0
1e1c: 3b40 a1d8              movew %d0,%a5@(-24104)
1e20: 598f                   subql #4,%sp
1e22: a975                   TRAP _TickCount
1e24: 201f                   movel %sp@+,%d0
1e26: 0680 0000 003c         addil #60,%d0
1e2c: 2d40 fee8              movel %d0,%fp@(-280)
1e30: 3f3c 000f              movew #15,%sp@-
1e34: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
1e38: 3f2d a1d8              movew %a5@(-24104),%sp@-
1e3c: 4ead 027a              jsr %a5@(634)   ; JT[75] -> CODE6:1402
1e40: 0c6d 0001 a1d8         cmpiw #1,%a5@(-24104)
1e46: 6c00 0008              bgew 0x1e50
1e4a: 1b7c 0004 abfb         moveb #4,%a5@(-21509)
1e50: 6000 003a              braw 0x1e8c
1e54: 302d a2f2              movew %a5@(-23822),%d0
1e58: 5340                   subqw #1,%d0
1e5a: 3b40 a2f2              movew %d0,%a5@(-23822)
1e5e: 0c6d 00c0 a2f2         cmpiw #192,%a5@(-23822)
1e64: 57c0                   seq %d0
1e66: 4400                   negb %d0
1e68: 4a2d a2f1              tstb %a5@(-23823)
1e6c: 57c1                   seq %d1
1e6e: 4401                   negb %d1
1e70: c001                   andb %d1,%d0
1e72: 6700 000c              beqw 0x1e80
1e76: 4ead 057a              jsr %a5@(1402)   ; JT[171] -> CODE11:0264
1e7a: 1b7c 0001 a2f1         moveb #1,%a5@(-23823)
1e80: 4a6d a2f2              tstw %a5@(-23822)
1e84: 6600 0006              bnew 0x1e8c
1e88: 4ead 0582              jsr %a5@(1410)   ; JT[172] -> CODE11:0370
1e8c: 4a6d a2f6              tstw %a5@(-23818)
1e90: 6f00 000c              blew 0x1e9e
1e94: 302d a2f6              movew %a5@(-23818),%d0
1e98: 5340                   subqw #1,%d0
1e9a: 3b40 a2f6              movew %d0,%a5@(-23818)
1e9e: 4a6d a2f4              tstw %a5@(-23820)
1ea2: 6f00 000c              blew 0x1eb0
1ea6: 302d a2f4              movew %a5@(-23820),%d0
1eaa: 5340                   subqw #1,%d0
1eac: 3b40 a2f4              movew %d0,%a5@(-23820)
1eb0: 4ead 0272              jsr %a5@(626)   ; JT[74] -> CODE6:13a6
1eb4: 598f                   subql #4,%sp
1eb6: a975                   TRAP _TickCount
1eb8: 202e fffc              movel %fp@(-4),%d0
1ebc: b09f                   cmpl %sp@+,%d0
1ebe: 6f00 0006              blew 0x1ec6
1ec2: 6000 fff0              braw 0x1eb4
1ec6: 4ead 02da              jsr %a5@(730)   ; JT[87] -> CODE6:2a90
1eca: 4ead 048a              jsr %a5@(1162)   ; JT[141] -> CODE8:1a4c
1ece: 6000 f8fc              braw 0x17cc
1ed2: 4ead 0262              jsr %a5@(610)   ; JT[72] -> CODE6:05a8
1ed6: 4ead 026a              jsr %a5@(618)   ; JT[73] -> CODE6:0668
1eda: 4ead 02d2              jsr %a5@(722)   ; JT[86] -> CODE6:008a
1ede: 0c2d 0004 abfb         cmpib #4,%a5@(-21509)
1ee4: 57c0                   seq %d0
1ee6: 4400                   negb %d0
1ee8: c02d a30d              andb %a5@(-23795),%d0
1eec: 6700 0086              beqw 0x1f74
1ef0: 4ead 0282              jsr %a5@(642)   ; JT[76] -> CODE6:1432
1ef4: 598f                   subql #4,%sp
1ef6: a975                   TRAP _TickCount
1ef8: 201f                   movel %sp@+,%d0
1efa: 0680 0000 00b4         addil #180,%d0
1f00: 2d40 fffc              movel %d0,%fp@(-4)
1f04: 4ead 029a              jsr %a5@(666)   ; JT[79] -> CODE6:1a18
1f08: 4a2d a303              tstb %a5@(-23805)
1f0c: 6700 000a              beqw 0x1f18
1f10: 422d a303              clrb %a5@(-23805)
1f14: 6000 0014              braw 0x1f2a
1f18: 302d a308              movew %a5@(-23800),%d0
1f1c: c1fc 0064              mulsw #100,%d0
1f20: 48c0                   extl %d0
1f22: d0ad a51c              addl %a5@(-23268),%d0
1f26: 2b40 a51c              movel %d0,%a5@(-23268)
1f2a: 4a2d a302              tstb %a5@(-23806)
1f2e: 6700 000a              beqw 0x1f3a
1f32: 422d a302              clrb %a5@(-23806)
1f36: 6000 0014              braw 0x1f4c
1f3a: 302d a306              movew %a5@(-23802),%d0
1f3e: c1fc 0064              mulsw #100,%d0
1f42: 48c0                   extl %d0
1f44: d0ad a542              addl %a5@(-23230),%d0
1f48: 2b40 a542              movel %d0,%a5@(-23230)
1f4c: 422d a30d              clrb %a5@(-23795)
1f50: 598f                   subql #4,%sp
1f52: a975                   TRAP _TickCount
1f54: 202e fffc              movel %fp@(-4),%d0
1f58: b09f                   cmpl %sp@+,%d0
1f5a: 5ec0                   sgt %d0
1f5c: 4400                   negb %d0
1f5e: 558f                   subql #2,%sp
1f60: 2600                   movel %d0,%d3
1f62: a974                   TRAP _Button
1f64: 4a1f                   tstb %sp@+
1f66: 57c0                   seq %d0
1f68: 4400                   negb %d0
1f6a: c600                   andb %d0,%d3
1f6c: 6700 0006              beqw 0x1f74
1f70: 6000 ffde              braw 0x1f50
1f74: 6000 f4fa              braw 0x1470
1f78: 4ead 02ba              jsr %a5@(698)   ; JT[83] -> CODE6:2a54
1f7c: 4cdf 0408              moveml %sp@+,%d3/%a2
1f80: 4e5e                   unlk %fp
1f82: 4e75                   rts