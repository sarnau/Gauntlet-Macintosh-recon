; CODE 7  size 6750  MacsBug names: 
0004: 0000 0000              orib #0,%d0

; ===== entry JT[142] A5+1170 =====
0008: 4e56 0000              linkw %fp,#0
000c: 4e5e                   unlk %fp
000e: 4e75                   rts
0010: 0000 0000              orib #0,%d0

; ===== entry JT[126] A5+1042 =====
0014: 4e56 0000              linkw %fp,#0
0018: 422e 000c              clrb %fp@(12)
001c: 302e 000a              movew %fp@(10),%d0
0020: c1fc 0060              mulsw #96,%d0
0024: 322e 0008              movew %fp@(8),%d1
0028: d041                   addw %d1,%d0
002a: 7200                   moveq #0,%d1
002c: 41ed d632              lea %a5@(-10702),%a0
0030: 1230 0000              moveb %a0@(0,%d0:w),%d1
0034: 4a41                   tstw %d1
0036: 6f00 0006              blew 0x3e
003a: 6000 0076              braw 0xb2
003e: 302e 000a              movew %fp@(10),%d0
0042: 5440                   addqw #2,%d0
0044: c1fc 0060              mulsw #96,%d0
0048: 322e 0008              movew %fp@(8),%d1
004c: d041                   addw %d1,%d0
004e: 7200                   moveq #0,%d1
0050: 41ed d632              lea %a5@(-10702),%a0
0054: 1230 0000              moveb %a0@(0,%d0:w),%d1
0058: 4a41                   tstw %d1
005a: 6f00 0006              blew 0x62
005e: 6000 0052              braw 0xb2
0062: 302e 000a              movew %fp@(10),%d0
0066: c1fc 0060              mulsw #96,%d0
006a: 322e 0008              movew %fp@(8),%d1
006e: 5441                   addqw #2,%d1
0070: d041                   addw %d1,%d0
0072: 7200                   moveq #0,%d1
0074: 41ed d632              lea %a5@(-10702),%a0
0078: 1230 0000              moveb %a0@(0,%d0:w),%d1
007c: 4a41                   tstw %d1
007e: 6f00 0006              blew 0x86
0082: 6000 002e              braw 0xb2
0086: 302e 000a              movew %fp@(10),%d0
008a: 5440                   addqw #2,%d0
008c: c1fc 0060              mulsw #96,%d0
0090: 322e 0008              movew %fp@(8),%d1
0094: 5441                   addqw #2,%d1
0096: d041                   addw %d1,%d0
0098: 7200                   moveq #0,%d1
009a: 41ed d632              lea %a5@(-10702),%a0
009e: 1230 0000              moveb %a0@(0,%d0:w),%d1
00a2: 4a41                   tstw %d1
00a4: 6f00 0006              blew 0xac
00a8: 6000 0008              braw 0xb2
00ac: 1d7c 0001 000c         moveb #1,%fp@(12)
00b2: 4e5e                   unlk %fp
00b4: 2e9f                   movel %sp@+,%sp@
00b6: 4e75                   rts
00b8: 0000 0000              orib #0,%d0

; ===== entry JT[127] A5+1050 =====
00bc: 4e56 0000              linkw %fp,#0
00c0: 302e 000c              movew %fp@(12),%d0
00c4: c1fc 0060              mulsw #96,%d0
00c8: 322e 000a              movew %fp@(10),%d1
00cc: d041                   addw %d1,%d0
00ce: 322e 0008              movew %fp@(8),%d1
00d2: 43ed d632              lea %a5@(-10702),%a1
00d6: 1381 0000              moveb %d1,%a1@(0,%d0:w)
00da: 302e 000c              movew %fp@(12),%d0
00de: c1fc 0060              mulsw #96,%d0
00e2: 322e 000a              movew %fp@(10),%d1
00e6: 5241                   addqw #1,%d1
00e8: e349                   lslw #1,%d1
00ea: 41ed abce              lea %a5@(-21554),%a0
00ee: 3430 1000              movew %a0@(0,%d1:w),%d2
00f2: d042                   addw %d2,%d0
00f4: 322e 0008              movew %fp@(8),%d1
00f8: 43ed d632              lea %a5@(-10702),%a1
00fc: 1381 0000              moveb %d1,%a1@(0,%d0:w)
0100: 302e 000c              movew %fp@(12),%d0
0104: c1fc 0060              mulsw #96,%d0
0108: 322e 000a              movew %fp@(10),%d1
010c: 5441                   addqw #2,%d1
010e: e349                   lslw #1,%d1
0110: 41ed abce              lea %a5@(-21554),%a0
0114: 3430 1000              movew %a0@(0,%d1:w),%d2
0118: d042                   addw %d2,%d0
011a: 322e 0008              movew %fp@(8),%d1
011e: 43ed d632              lea %a5@(-10702),%a1
0122: 1381 0000              moveb %d1,%a1@(0,%d0:w)
0126: 302e 000c              movew %fp@(12),%d0
012a: 5240                   addqw #1,%d0
012c: e348                   lslw #1,%d0
012e: 41ed abce              lea %a5@(-21554),%a0
0132: 3230 0000              movew %a0@(0,%d0:w),%d1
0136: c3fc 0060              mulsw #96,%d1
013a: 302e 000a              movew %fp@(10),%d0
013e: d240                   addw %d0,%d1
0140: 302e 0008              movew %fp@(8),%d0
0144: 43ed d632              lea %a5@(-10702),%a1
0148: 1380 1000              moveb %d0,%a1@(0,%d1:w)
014c: 302e 000c              movew %fp@(12),%d0
0150: 5240                   addqw #1,%d0
0152: e348                   lslw #1,%d0
0154: 41ed abce              lea %a5@(-21554),%a0
0158: 3230 0000              movew %a0@(0,%d0:w),%d1
015c: c3fc 0060              mulsw #96,%d1
0160: 302e 000a              movew %fp@(10),%d0
0164: 5240                   addqw #1,%d0
0166: e348                   lslw #1,%d0
0168: 41ed abce              lea %a5@(-21554),%a0
016c: 3430 0000              movew %a0@(0,%d0:w),%d2
0170: d242                   addw %d2,%d1
0172: 302e 0008              movew %fp@(8),%d0
0176: 43ed d632              lea %a5@(-10702),%a1
017a: 1380 1000              moveb %d0,%a1@(0,%d1:w)
017e: 302e 000c              movew %fp@(12),%d0
0182: 5240                   addqw #1,%d0
0184: e348                   lslw #1,%d0
0186: 41ed abce              lea %a5@(-21554),%a0
018a: 3230 0000              movew %a0@(0,%d0:w),%d1
018e: c3fc 0060              mulsw #96,%d1
0192: 302e 000a              movew %fp@(10),%d0
0196: 5440                   addqw #2,%d0
0198: e348                   lslw #1,%d0
019a: 41ed abce              lea %a5@(-21554),%a0
019e: 3430 0000              movew %a0@(0,%d0:w),%d2
01a2: d242                   addw %d2,%d1
01a4: 302e 0008              movew %fp@(8),%d0
01a8: 43ed d632              lea %a5@(-10702),%a1
01ac: 1380 1000              moveb %d0,%a1@(0,%d1:w)
01b0: 302e 000c              movew %fp@(12),%d0
01b4: 5440                   addqw #2,%d0
01b6: e348                   lslw #1,%d0
01b8: 41ed abce              lea %a5@(-21554),%a0
01bc: 3230 0000              movew %a0@(0,%d0:w),%d1
01c0: c3fc 0060              mulsw #96,%d1
01c4: 302e 000a              movew %fp@(10),%d0
01c8: d240                   addw %d0,%d1
01ca: 302e 0008              movew %fp@(8),%d0
01ce: 43ed d632              lea %a5@(-10702),%a1
01d2: 1380 1000              moveb %d0,%a1@(0,%d1:w)
01d6: 302e 000c              movew %fp@(12),%d0
01da: 5440                   addqw #2,%d0
01dc: e348                   lslw #1,%d0
01de: 41ed abce              lea %a5@(-21554),%a0
01e2: 3230 0000              movew %a0@(0,%d0:w),%d1
01e6: c3fc 0060              mulsw #96,%d1
01ea: 302e 000a              movew %fp@(10),%d0
01ee: 5240                   addqw #1,%d0
01f0: e348                   lslw #1,%d0
01f2: 41ed abce              lea %a5@(-21554),%a0
01f6: 3430 0000              movew %a0@(0,%d0:w),%d2
01fa: d242                   addw %d2,%d1
01fc: 302e 0008              movew %fp@(8),%d0
0200: 43ed d632              lea %a5@(-10702),%a1
0204: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0208: 302e 000c              movew %fp@(12),%d0
020c: 5440                   addqw #2,%d0
020e: e348                   lslw #1,%d0
0210: 41ed abce              lea %a5@(-21554),%a0
0214: 3230 0000              movew %a0@(0,%d0:w),%d1
0218: c3fc 0060              mulsw #96,%d1
021c: 302e 000a              movew %fp@(10),%d0
0220: 5440                   addqw #2,%d0
0222: e348                   lslw #1,%d0
0224: 41ed abce              lea %a5@(-21554),%a0
0228: 3430 0000              movew %a0@(0,%d0:w),%d2
022c: d242                   addw %d2,%d1
022e: 302e 0008              movew %fp@(8),%d0
0232: 43ed d632              lea %a5@(-10702),%a1
0236: 1380 1000              moveb %d0,%a1@(0,%d1:w)
023a: 4e5e                   unlk %fp
023c: 205f                   moveal %sp@+,%a0
023e: 5c8f                   addql #6,%sp
0240: 4ed0                   jmp %a0@
0242: 0000 0000              orib #0,%d0

; ===== entry JT[128] A5+1058 =====
0246: 4e56 0000              linkw %fp,#0
024a: 102e 000a              moveb %fp@(10),%d0
024e: 0c00 0000              cmpib #0,%d0
0252: 6600 0006              bnew 0x25a
0256: 6000 0bea              braw 0xe42
025a: 0c00 0001              cmpib #1,%d0
025e: 6600 012c              bnew 0x38c
0262: 206e 0010              moveal %fp@(16),%a0
0266: 3010                   movew %a0@,%d0
0268: c1fc 0060              mulsw #96,%d0
026c: 206e 000c              moveal %fp@(12),%a0
0270: 3210                   movew %a0@,%d1
0272: 5441                   addqw #2,%d1
0274: e349                   lslw #1,%d1
0276: 41ed abce              lea %a5@(-21554),%a0
027a: 3430 1000              movew %a0@(0,%d1:w),%d2
027e: d042                   addw %d2,%d0
0280: 41ed d632              lea %a5@(-10702),%a0
0284: 4230 0000              clrb %a0@(0,%d0:w)
0288: 206e 0010              moveal %fp@(16),%a0
028c: 3010                   movew %a0@,%d0
028e: 5240                   addqw #1,%d0
0290: e348                   lslw #1,%d0
0292: 41ed abce              lea %a5@(-21554),%a0
0296: 3230 0000              movew %a0@(0,%d0:w),%d1
029a: c3fc 0060              mulsw #96,%d1
029e: 206e 000c              moveal %fp@(12),%a0
02a2: 3010                   movew %a0@,%d0
02a4: 5440                   addqw #2,%d0
02a6: e348                   lslw #1,%d0
02a8: 41ed abce              lea %a5@(-21554),%a0
02ac: 3430 0000              movew %a0@(0,%d0:w),%d2
02b0: d242                   addw %d2,%d1
02b2: 41ed d632              lea %a5@(-10702),%a0
02b6: 4230 1000              clrb %a0@(0,%d1:w)
02ba: 206e 0010              moveal %fp@(16),%a0
02be: 3010                   movew %a0@,%d0
02c0: 5440                   addqw #2,%d0
02c2: e348                   lslw #1,%d0
02c4: 41ed abce              lea %a5@(-21554),%a0
02c8: 3230 0000              movew %a0@(0,%d0:w),%d1
02cc: c3fc 0060              mulsw #96,%d1
02d0: 206e 000c              moveal %fp@(12),%a0
02d4: 3010                   movew %a0@,%d0
02d6: 5440                   addqw #2,%d0
02d8: e348                   lslw #1,%d0
02da: 41ed abce              lea %a5@(-21554),%a0
02de: 3430 0000              movew %a0@(0,%d0:w),%d2
02e2: d242                   addw %d2,%d1
02e4: 41ed d632              lea %a5@(-10702),%a0
02e8: 4230 1000              clrb %a0@(0,%d1:w)
02ec: 206e 0010              moveal %fp@(16),%a0
02f0: 3010                   movew %a0@,%d0
02f2: c1fc 0060              mulsw #96,%d0
02f6: 206e 000c              moveal %fp@(12),%a0
02fa: 3210                   movew %a0@,%d1
02fc: 0641 005f              addiw #95,%d1
0300: e349                   lslw #1,%d1
0302: 41ed abce              lea %a5@(-21554),%a0
0306: 3430 1000              movew %a0@(0,%d1:w),%d2
030a: d042                   addw %d2,%d0
030c: 322e 0008              movew %fp@(8),%d1
0310: 43ed d632              lea %a5@(-10702),%a1
0314: 1381 0000              moveb %d1,%a1@(0,%d0:w)
0318: 206e 0010              moveal %fp@(16),%a0
031c: 3010                   movew %a0@,%d0
031e: 5240                   addqw #1,%d0
0320: e348                   lslw #1,%d0
0322: 41ed abce              lea %a5@(-21554),%a0
0326: 3230 0000              movew %a0@(0,%d0:w),%d1
032a: c3fc 0060              mulsw #96,%d1
032e: 206e 000c              moveal %fp@(12),%a0
0332: 3010                   movew %a0@,%d0
0334: 0640 005f              addiw #95,%d0
0338: e348                   lslw #1,%d0
033a: 41ed abce              lea %a5@(-21554),%a0
033e: 3430 0000              movew %a0@(0,%d0:w),%d2
0342: d242                   addw %d2,%d1
0344: 302e 0008              movew %fp@(8),%d0
0348: 43ed d632              lea %a5@(-10702),%a1
034c: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0350: 206e 0010              moveal %fp@(16),%a0
0354: 3010                   movew %a0@,%d0
0356: 5440                   addqw #2,%d0
0358: e348                   lslw #1,%d0
035a: 41ed abce              lea %a5@(-21554),%a0
035e: 3230 0000              movew %a0@(0,%d0:w),%d1
0362: c3fc 0060              mulsw #96,%d1
0366: 206e 000c              moveal %fp@(12),%a0
036a: 3010                   movew %a0@,%d0
036c: 0640 005f              addiw #95,%d0
0370: e348                   lslw #1,%d0
0372: 41ed abce              lea %a5@(-21554),%a0
0376: 3430 0000              movew %a0@(0,%d0:w),%d2
037a: d242                   addw %d2,%d1
037c: 302e 0008              movew %fp@(8),%d0
0380: 43ed d632              lea %a5@(-10702),%a1
0384: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0388: 6000 0ab8              braw 0xe42
038c: 0c00 0004              cmpib #4,%d0
0390: 6600 0102              bnew 0x494
0394: 206e 0010              moveal %fp@(16),%a0
0398: 3010                   movew %a0@,%d0
039a: c1fc 0060              mulsw #96,%d0
039e: 206e 000c              moveal %fp@(12),%a0
03a2: 3210                   movew %a0@,%d1
03a4: d041                   addw %d1,%d0
03a6: 41ed d632              lea %a5@(-10702),%a0
03aa: 4230 0000              clrb %a0@(0,%d0:w)
03ae: 206e 0010              moveal %fp@(16),%a0
03b2: 3010                   movew %a0@,%d0
03b4: 5240                   addqw #1,%d0
03b6: e348                   lslw #1,%d0
03b8: 41ed abce              lea %a5@(-21554),%a0
03bc: 3230 0000              movew %a0@(0,%d0:w),%d1
03c0: c3fc 0060              mulsw #96,%d1
03c4: 206e 000c              moveal %fp@(12),%a0
03c8: 3010                   movew %a0@,%d0
03ca: d240                   addw %d0,%d1
03cc: 41ed d632              lea %a5@(-10702),%a0
03d0: 4230 1000              clrb %a0@(0,%d1:w)
03d4: 206e 0010              moveal %fp@(16),%a0
03d8: 3010                   movew %a0@,%d0
03da: 5440                   addqw #2,%d0
03dc: e348                   lslw #1,%d0
03de: 41ed abce              lea %a5@(-21554),%a0
03e2: 3230 0000              movew %a0@(0,%d0:w),%d1
03e6: c3fc 0060              mulsw #96,%d1
03ea: 206e 000c              moveal %fp@(12),%a0
03ee: 3010                   movew %a0@,%d0
03f0: d240                   addw %d0,%d1
03f2: 41ed d632              lea %a5@(-10702),%a0
03f6: 4230 1000              clrb %a0@(0,%d1:w)
03fa: 206e 0010              moveal %fp@(16),%a0
03fe: 3010                   movew %a0@,%d0
0400: c1fc 0060              mulsw #96,%d0
0404: 206e 000c              moveal %fp@(12),%a0
0408: 3210                   movew %a0@,%d1
040a: 5641                   addqw #3,%d1
040c: e349                   lslw #1,%d1
040e: 41ed abce              lea %a5@(-21554),%a0
0412: 3430 1000              movew %a0@(0,%d1:w),%d2
0416: d042                   addw %d2,%d0
0418: 322e 0008              movew %fp@(8),%d1
041c: 43ed d632              lea %a5@(-10702),%a1
0420: 1381 0000              moveb %d1,%a1@(0,%d0:w)
0424: 206e 0010              moveal %fp@(16),%a0
0428: 3010                   movew %a0@,%d0
042a: 5240                   addqw #1,%d0
042c: e348                   lslw #1,%d0
042e: 41ed abce              lea %a5@(-21554),%a0
0432: 3230 0000              movew %a0@(0,%d0:w),%d1
0436: c3fc 0060              mulsw #96,%d1
043a: 206e 000c              moveal %fp@(12),%a0
043e: 3010                   movew %a0@,%d0
0440: 5640                   addqw #3,%d0
0442: e348                   lslw #1,%d0
0444: 41ed abce              lea %a5@(-21554),%a0
0448: 3430 0000              movew %a0@(0,%d0:w),%d2
044c: d242                   addw %d2,%d1
044e: 302e 0008              movew %fp@(8),%d0
0452: 43ed d632              lea %a5@(-10702),%a1
0456: 1380 1000              moveb %d0,%a1@(0,%d1:w)
045a: 206e 0010              moveal %fp@(16),%a0
045e: 3010                   movew %a0@,%d0
0460: 5440                   addqw #2,%d0
0462: e348                   lslw #1,%d0
0464: 41ed abce              lea %a5@(-21554),%a0
0468: 3230 0000              movew %a0@(0,%d0:w),%d1
046c: c3fc 0060              mulsw #96,%d1
0470: 206e 000c              moveal %fp@(12),%a0
0474: 3010                   movew %a0@,%d0
0476: 5640                   addqw #3,%d0
0478: e348                   lslw #1,%d0
047a: 41ed abce              lea %a5@(-21554),%a0
047e: 3430 0000              movew %a0@(0,%d0:w),%d2
0482: d242                   addw %d2,%d1
0484: 302e 0008              movew %fp@(8),%d0
0488: 43ed d632              lea %a5@(-10702),%a1
048c: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0490: 6000 09b0              braw 0xe42
0494: 0c00 0008              cmpib #8,%d0
0498: 6600 0102              bnew 0x59c
049c: 206e 0010              moveal %fp@(16),%a0
04a0: 3010                   movew %a0@,%d0
04a2: c1fc 0060              mulsw #96,%d0
04a6: 206e 000c              moveal %fp@(12),%a0
04aa: 3210                   movew %a0@,%d1
04ac: d041                   addw %d1,%d0
04ae: 41ed d632              lea %a5@(-10702),%a0
04b2: 4230 0000              clrb %a0@(0,%d0:w)
04b6: 206e 0010              moveal %fp@(16),%a0
04ba: 3010                   movew %a0@,%d0
04bc: c1fc 0060              mulsw #96,%d0
04c0: 206e 000c              moveal %fp@(12),%a0
04c4: 3210                   movew %a0@,%d1
04c6: 5241                   addqw #1,%d1
04c8: e349                   lslw #1,%d1
04ca: 41ed abce              lea %a5@(-21554),%a0
04ce: 3430 1000              movew %a0@(0,%d1:w),%d2
04d2: d042                   addw %d2,%d0
04d4: 41ed d632              lea %a5@(-10702),%a0
04d8: 4230 0000              clrb %a0@(0,%d0:w)
04dc: 206e 0010              moveal %fp@(16),%a0
04e0: 3010                   movew %a0@,%d0
04e2: c1fc 0060              mulsw #96,%d0
04e6: 206e 000c              moveal %fp@(12),%a0
04ea: 3210                   movew %a0@,%d1
04ec: 5441                   addqw #2,%d1
04ee: e349                   lslw #1,%d1
04f0: 41ed abce              lea %a5@(-21554),%a0
04f4: 3430 1000              movew %a0@(0,%d1:w),%d2
04f8: d042                   addw %d2,%d0
04fa: 41ed d632              lea %a5@(-10702),%a0
04fe: 4230 0000              clrb %a0@(0,%d0:w)
0502: 206e 0010              moveal %fp@(16),%a0
0506: 3010                   movew %a0@,%d0
0508: 5640                   addqw #3,%d0
050a: e348                   lslw #1,%d0
050c: 41ed abce              lea %a5@(-21554),%a0
0510: 3230 0000              movew %a0@(0,%d0:w),%d1
0514: c3fc 0060              mulsw #96,%d1
0518: 206e 000c              moveal %fp@(12),%a0
051c: 3010                   movew %a0@,%d0
051e: d240                   addw %d0,%d1
0520: 302e 0008              movew %fp@(8),%d0
0524: 43ed d632              lea %a5@(-10702),%a1
0528: 1380 1000              moveb %d0,%a1@(0,%d1:w)
052c: 206e 0010              moveal %fp@(16),%a0
0530: 3010                   movew %a0@,%d0
0532: 5640                   addqw #3,%d0
0534: e348                   lslw #1,%d0
0536: 41ed abce              lea %a5@(-21554),%a0
053a: 3230 0000              movew %a0@(0,%d0:w),%d1
053e: c3fc 0060              mulsw #96,%d1
0542: 206e 000c              moveal %fp@(12),%a0
0546: 3010                   movew %a0@,%d0
0548: 5240                   addqw #1,%d0
054a: e348                   lslw #1,%d0
054c: 41ed abce              lea %a5@(-21554),%a0
0550: 3430 0000              movew %a0@(0,%d0:w),%d2
0554: d242                   addw %d2,%d1
0556: 302e 0008              movew %fp@(8),%d0
055a: 43ed d632              lea %a5@(-10702),%a1
055e: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0562: 206e 0010              moveal %fp@(16),%a0
0566: 3010                   movew %a0@,%d0
0568: 5640                   addqw #3,%d0
056a: e348                   lslw #1,%d0
056c: 41ed abce              lea %a5@(-21554),%a0
0570: 3230 0000              movew %a0@(0,%d0:w),%d1
0574: c3fc 0060              mulsw #96,%d1
0578: 206e 000c              moveal %fp@(12),%a0
057c: 3010                   movew %a0@,%d0
057e: 5440                   addqw #2,%d0
0580: e348                   lslw #1,%d0
0582: 41ed abce              lea %a5@(-21554),%a0
0586: 3430 0000              movew %a0@(0,%d0:w),%d2
058a: d242                   addw %d2,%d1
058c: 302e 0008              movew %fp@(8),%d0
0590: 43ed d632              lea %a5@(-10702),%a1
0594: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0598: 6000 08a8              braw 0xe42
059c: 0c00 0002              cmpib #2,%d0
05a0: 6600 012c              bnew 0x6ce
05a4: 206e 0010              moveal %fp@(16),%a0
05a8: 3010                   movew %a0@,%d0
05aa: 5440                   addqw #2,%d0
05ac: e348                   lslw #1,%d0
05ae: 41ed abce              lea %a5@(-21554),%a0
05b2: 3230 0000              movew %a0@(0,%d0:w),%d1
05b6: c3fc 0060              mulsw #96,%d1
05ba: 206e 000c              moveal %fp@(12),%a0
05be: 3010                   movew %a0@,%d0
05c0: d240                   addw %d0,%d1
05c2: 41ed d632              lea %a5@(-10702),%a0
05c6: 4230 1000              clrb %a0@(0,%d1:w)
05ca: 206e 0010              moveal %fp@(16),%a0
05ce: 3010                   movew %a0@,%d0
05d0: 5440                   addqw #2,%d0
05d2: e348                   lslw #1,%d0
05d4: 41ed abce              lea %a5@(-21554),%a0
05d8: 3230 0000              movew %a0@(0,%d0:w),%d1
05dc: c3fc 0060              mulsw #96,%d1
05e0: 206e 000c              moveal %fp@(12),%a0
05e4: 3010                   movew %a0@,%d0
05e6: 5240                   addqw #1,%d0
05e8: e348                   lslw #1,%d0
05ea: 41ed abce              lea %a5@(-21554),%a0
05ee: 3430 0000              movew %a0@(0,%d0:w),%d2
05f2: d242                   addw %d2,%d1
05f4: 41ed d632              lea %a5@(-10702),%a0
05f8: 4230 1000              clrb %a0@(0,%d1:w)
05fc: 206e 0010              moveal %fp@(16),%a0
0600: 3010                   movew %a0@,%d0
0602: 5440                   addqw #2,%d0
0604: e348                   lslw #1,%d0
0606: 41ed abce              lea %a5@(-21554),%a0
060a: 3230 0000              movew %a0@(0,%d0:w),%d1
060e: c3fc 0060              mulsw #96,%d1
0612: 206e 000c              moveal %fp@(12),%a0
0616: 3010                   movew %a0@,%d0
0618: 5440                   addqw #2,%d0
061a: e348                   lslw #1,%d0
061c: 41ed abce              lea %a5@(-21554),%a0
0620: 3430 0000              movew %a0@(0,%d0:w),%d2
0624: d242                   addw %d2,%d1
0626: 41ed d632              lea %a5@(-10702),%a0
062a: 4230 1000              clrb %a0@(0,%d1:w)
062e: 206e 0010              moveal %fp@(16),%a0
0632: 3010                   movew %a0@,%d0
0634: 0640 005f              addiw #95,%d0
0638: e348                   lslw #1,%d0
063a: 41ed abce              lea %a5@(-21554),%a0
063e: 3230 0000              movew %a0@(0,%d0:w),%d1
0642: c3fc 0060              mulsw #96,%d1
0646: 206e 000c              moveal %fp@(12),%a0
064a: 3010                   movew %a0@,%d0
064c: d240                   addw %d0,%d1
064e: 302e 0008              movew %fp@(8),%d0
0652: 43ed d632              lea %a5@(-10702),%a1
0656: 1380 1000              moveb %d0,%a1@(0,%d1:w)
065a: 206e 0010              moveal %fp@(16),%a0
065e: 3010                   movew %a0@,%d0
0660: 0640 005f              addiw #95,%d0
0664: e348                   lslw #1,%d0
0666: 41ed abce              lea %a5@(-21554),%a0
066a: 3230 0000              movew %a0@(0,%d0:w),%d1
066e: c3fc 0060              mulsw #96,%d1
0672: 206e 000c              moveal %fp@(12),%a0
0676: 3010                   movew %a0@,%d0
0678: 5240                   addqw #1,%d0
067a: e348                   lslw #1,%d0
067c: 41ed abce              lea %a5@(-21554),%a0
0680: 3430 0000              movew %a0@(0,%d0:w),%d2
0684: d242                   addw %d2,%d1
0686: 302e 0008              movew %fp@(8),%d0
068a: 43ed d632              lea %a5@(-10702),%a1
068e: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0692: 206e 0010              moveal %fp@(16),%a0
0696: 3010                   movew %a0@,%d0
0698: 0640 005f              addiw #95,%d0
069c: e348                   lslw #1,%d0
069e: 41ed abce              lea %a5@(-21554),%a0
06a2: 3230 0000              movew %a0@(0,%d0:w),%d1
06a6: c3fc 0060              mulsw #96,%d1
06aa: 206e 000c              moveal %fp@(12),%a0
06ae: 3010                   movew %a0@,%d0
06b0: 5440                   addqw #2,%d0
06b2: e348                   lslw #1,%d0
06b4: 41ed abce              lea %a5@(-21554),%a0
06b8: 3430 0000              movew %a0@(0,%d0:w),%d2
06bc: d242                   addw %d2,%d1
06be: 302e 0008              movew %fp@(8),%d0
06c2: 43ed d632              lea %a5@(-10702),%a1
06c6: 1380 1000              moveb %d0,%a1@(0,%d1:w)
06ca: 6000 0776              braw 0xe42
06ce: 0c00 0009              cmpib #9,%d0
06d2: 6600 01d8              bnew 0x8ac
06d6: 206e 0010              moveal %fp@(16),%a0
06da: 3010                   movew %a0@,%d0
06dc: 5240                   addqw #1,%d0
06de: e348                   lslw #1,%d0
06e0: 41ed abce              lea %a5@(-21554),%a0
06e4: 3230 0000              movew %a0@(0,%d0:w),%d1
06e8: c3fc 0060              mulsw #96,%d1
06ec: 206e 000c              moveal %fp@(12),%a0
06f0: 3010                   movew %a0@,%d0
06f2: 5440                   addqw #2,%d0
06f4: e348                   lslw #1,%d0
06f6: 41ed abce              lea %a5@(-21554),%a0
06fa: 3430 0000              movew %a0@(0,%d0:w),%d2
06fe: d242                   addw %d2,%d1
0700: 41ed d632              lea %a5@(-10702),%a0
0704: 4230 1000              clrb %a0@(0,%d1:w)
0708: 206e 0010              moveal %fp@(16),%a0
070c: 3010                   movew %a0@,%d0
070e: 5440                   addqw #2,%d0
0710: e348                   lslw #1,%d0
0712: 41ed abce              lea %a5@(-21554),%a0
0716: 3230 0000              movew %a0@(0,%d0:w),%d1
071a: c3fc 0060              mulsw #96,%d1
071e: 206e 000c              moveal %fp@(12),%a0
0722: 3010                   movew %a0@,%d0
0724: 5440                   addqw #2,%d0
0726: e348                   lslw #1,%d0
0728: 41ed abce              lea %a5@(-21554),%a0
072c: 3430 0000              movew %a0@(0,%d0:w),%d2
0730: d242                   addw %d2,%d1
0732: 41ed d632              lea %a5@(-10702),%a0
0736: 4230 1000              clrb %a0@(0,%d1:w)
073a: 206e 0010              moveal %fp@(16),%a0
073e: 3010                   movew %a0@,%d0
0740: c1fc 0060              mulsw #96,%d0
0744: 206e 000c              moveal %fp@(12),%a0
0748: 3210                   movew %a0@,%d1
074a: d041                   addw %d1,%d0
074c: 41ed d632              lea %a5@(-10702),%a0
0750: 4230 0000              clrb %a0@(0,%d0:w)
0754: 206e 0010              moveal %fp@(16),%a0
0758: 3010                   movew %a0@,%d0
075a: c1fc 0060              mulsw #96,%d0
075e: 206e 000c              moveal %fp@(12),%a0
0762: 3210                   movew %a0@,%d1
0764: 5241                   addqw #1,%d1
0766: e349                   lslw #1,%d1
0768: 41ed abce              lea %a5@(-21554),%a0
076c: 3430 1000              movew %a0@(0,%d1:w),%d2
0770: d042                   addw %d2,%d0
0772: 41ed d632              lea %a5@(-10702),%a0
0776: 4230 0000              clrb %a0@(0,%d0:w)
077a: 206e 0010              moveal %fp@(16),%a0
077e: 3010                   movew %a0@,%d0
0780: c1fc 0060              mulsw #96,%d0
0784: 206e 000c              moveal %fp@(12),%a0
0788: 3210                   movew %a0@,%d1
078a: 5441                   addqw #2,%d1
078c: e349                   lslw #1,%d1
078e: 41ed abce              lea %a5@(-21554),%a0
0792: 3430 1000              movew %a0@(0,%d1:w),%d2
0796: d042                   addw %d2,%d0
0798: 41ed d632              lea %a5@(-10702),%a0
079c: 4230 0000              clrb %a0@(0,%d0:w)
07a0: 206e 0010              moveal %fp@(16),%a0
07a4: 3010                   movew %a0@,%d0
07a6: 5240                   addqw #1,%d0
07a8: e348                   lslw #1,%d0
07aa: 41ed abce              lea %a5@(-21554),%a0
07ae: 3230 0000              movew %a0@(0,%d0:w),%d1
07b2: c3fc 0060              mulsw #96,%d1
07b6: 206e 000c              moveal %fp@(12),%a0
07ba: 3010                   movew %a0@,%d0
07bc: 0640 005f              addiw #95,%d0
07c0: e348                   lslw #1,%d0
07c2: 41ed abce              lea %a5@(-21554),%a0
07c6: 3430 0000              movew %a0@(0,%d0:w),%d2
07ca: d242                   addw %d2,%d1
07cc: 302e 0008              movew %fp@(8),%d0
07d0: 43ed d632              lea %a5@(-10702),%a1
07d4: 1380 1000              moveb %d0,%a1@(0,%d1:w)
07d8: 206e 0010              moveal %fp@(16),%a0
07dc: 3010                   movew %a0@,%d0
07de: 5440                   addqw #2,%d0
07e0: e348                   lslw #1,%d0
07e2: 41ed abce              lea %a5@(-21554),%a0
07e6: 3230 0000              movew %a0@(0,%d0:w),%d1
07ea: c3fc 0060              mulsw #96,%d1
07ee: 206e 000c              moveal %fp@(12),%a0
07f2: 3010                   movew %a0@,%d0
07f4: 0640 005f              addiw #95,%d0
07f8: e348                   lslw #1,%d0
07fa: 41ed abce              lea %a5@(-21554),%a0
07fe: 3430 0000              movew %a0@(0,%d0:w),%d2
0802: d242                   addw %d2,%d1
0804: 302e 0008              movew %fp@(8),%d0
0808: 43ed d632              lea %a5@(-10702),%a1
080c: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0810: 206e 0010              moveal %fp@(16),%a0
0814: 3010                   movew %a0@,%d0
0816: 5640                   addqw #3,%d0
0818: e348                   lslw #1,%d0
081a: 41ed abce              lea %a5@(-21554),%a0
081e: 3230 0000              movew %a0@(0,%d0:w),%d1
0822: c3fc 0060              mulsw #96,%d1
0826: 206e 000c              moveal %fp@(12),%a0
082a: 3010                   movew %a0@,%d0
082c: 0640 005f              addiw #95,%d0
0830: e348                   lslw #1,%d0
0832: 41ed abce              lea %a5@(-21554),%a0
0836: 3430 0000              movew %a0@(0,%d0:w),%d2
083a: d242                   addw %d2,%d1
083c: 302e 0008              movew %fp@(8),%d0
0840: 43ed d632              lea %a5@(-10702),%a1
0844: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0848: 206e 0010              moveal %fp@(16),%a0
084c: 3010                   movew %a0@,%d0
084e: 5640                   addqw #3,%d0
0850: e348                   lslw #1,%d0
0852: 41ed abce              lea %a5@(-21554),%a0
0856: 3230 0000              movew %a0@(0,%d0:w),%d1
085a: c3fc 0060              mulsw #96,%d1
085e: 206e 000c              moveal %fp@(12),%a0
0862: 3010                   movew %a0@,%d0
0864: d240                   addw %d0,%d1
0866: 302e 0008              movew %fp@(8),%d0
086a: 43ed d632              lea %a5@(-10702),%a1
086e: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0872: 206e 0010              moveal %fp@(16),%a0
0876: 3010                   movew %a0@,%d0
0878: 5640                   addqw #3,%d0
087a: e348                   lslw #1,%d0
087c: 41ed abce              lea %a5@(-21554),%a0
0880: 3230 0000              movew %a0@(0,%d0:w),%d1
0884: c3fc 0060              mulsw #96,%d1
0888: 206e 000c              moveal %fp@(12),%a0
088c: 3010                   movew %a0@,%d0
088e: 5240                   addqw #1,%d0
0890: e348                   lslw #1,%d0
0892: 41ed abce              lea %a5@(-21554),%a0
0896: 3430 0000              movew %a0@(0,%d0:w),%d2
089a: d242                   addw %d2,%d1
089c: 302e 0008              movew %fp@(8),%d0
08a0: 43ed d632              lea %a5@(-10702),%a1
08a4: 1380 1000              moveb %d0,%a1@(0,%d1:w)
08a8: 6000 0598              braw 0xe42
08ac: 0c00 0003              cmpib #3,%d0
08b0: 6600 01ea              bnew 0xa9c
08b4: 206e 0010              moveal %fp@(16),%a0
08b8: 3010                   movew %a0@,%d0
08ba: c1fc 0060              mulsw #96,%d0
08be: 206e 000c              moveal %fp@(12),%a0
08c2: 3210                   movew %a0@,%d1
08c4: 5441                   addqw #2,%d1
08c6: e349                   lslw #1,%d1
08c8: 41ed abce              lea %a5@(-21554),%a0
08cc: 3430 1000              movew %a0@(0,%d1:w),%d2
08d0: d042                   addw %d2,%d0
08d2: 41ed d632              lea %a5@(-10702),%a0
08d6: 4230 0000              clrb %a0@(0,%d0:w)
08da: 206e 0010              moveal %fp@(16),%a0
08de: 3010                   movew %a0@,%d0
08e0: 5240                   addqw #1,%d0
08e2: e348                   lslw #1,%d0
08e4: 41ed abce              lea %a5@(-21554),%a0
08e8: 3230 0000              movew %a0@(0,%d0:w),%d1
08ec: c3fc 0060              mulsw #96,%d1
08f0: 206e 000c              moveal %fp@(12),%a0
08f4: 3010                   movew %a0@,%d0
08f6: 5440                   addqw #2,%d0
08f8: e348                   lslw #1,%d0
08fa: 41ed abce              lea %a5@(-21554),%a0
08fe: 3430 0000              movew %a0@(0,%d0:w),%d2
0902: d242                   addw %d2,%d1
0904: 41ed d632              lea %a5@(-10702),%a0
0908: 4230 1000              clrb %a0@(0,%d1:w)
090c: 206e 0010              moveal %fp@(16),%a0
0910: 3010                   movew %a0@,%d0
0912: 5440                   addqw #2,%d0
0914: e348                   lslw #1,%d0
0916: 41ed abce              lea %a5@(-21554),%a0
091a: 3230 0000              movew %a0@(0,%d0:w),%d1
091e: c3fc 0060              mulsw #96,%d1
0922: 206e 000c              moveal %fp@(12),%a0
0926: 3010                   movew %a0@,%d0
0928: 5440                   addqw #2,%d0
092a: e348                   lslw #1,%d0
092c: 41ed abce              lea %a5@(-21554),%a0
0930: 3430 0000              movew %a0@(0,%d0:w),%d2
0934: d242                   addw %d2,%d1
0936: 41ed d632              lea %a5@(-10702),%a0
093a: 4230 1000              clrb %a0@(0,%d1:w)
093e: 206e 0010              moveal %fp@(16),%a0
0942: 3010                   movew %a0@,%d0
0944: 5440                   addqw #2,%d0
0946: e348                   lslw #1,%d0
0948: 41ed abce              lea %a5@(-21554),%a0
094c: 3230 0000              movew %a0@(0,%d0:w),%d1
0950: c3fc 0060              mulsw #96,%d1
0954: 206e 000c              moveal %fp@(12),%a0
0958: 3010                   movew %a0@,%d0
095a: d240                   addw %d0,%d1
095c: 41ed d632              lea %a5@(-10702),%a0
0960: 4230 1000              clrb %a0@(0,%d1:w)
0964: 206e 0010              moveal %fp@(16),%a0
0968: 3010                   movew %a0@,%d0
096a: 5440                   addqw #2,%d0
096c: e348                   lslw #1,%d0
096e: 41ed abce              lea %a5@(-21554),%a0
0972: 3230 0000              movew %a0@(0,%d0:w),%d1
0976: c3fc 0060              mulsw #96,%d1
097a: 206e 000c              moveal %fp@(12),%a0
097e: 3010                   movew %a0@,%d0
0980: 5240                   addqw #1,%d0
0982: e348                   lslw #1,%d0
0984: 41ed abce              lea %a5@(-21554),%a0
0988: 3430 0000              movew %a0@(0,%d0:w),%d2
098c: d242                   addw %d2,%d1
098e: 41ed d632              lea %a5@(-10702),%a0
0992: 4230 1000              clrb %a0@(0,%d1:w)
0996: 206e 0010              moveal %fp@(16),%a0
099a: 3010                   movew %a0@,%d0
099c: 5240                   addqw #1,%d0
099e: e348                   lslw #1,%d0
09a0: 41ed abce              lea %a5@(-21554),%a0
09a4: 3230 0000              movew %a0@(0,%d0:w),%d1
09a8: c3fc 0060              mulsw #96,%d1
09ac: 206e 000c              moveal %fp@(12),%a0
09b0: 3010                   movew %a0@,%d0
09b2: 0640 005f              addiw #95,%d0
09b6: e348                   lslw #1,%d0
09b8: 41ed abce              lea %a5@(-21554),%a0
09bc: 3430 0000              movew %a0@(0,%d0:w),%d2
09c0: d242                   addw %d2,%d1
09c2: 302e 0008              movew %fp@(8),%d0
09c6: 43ed d632              lea %a5@(-10702),%a1
09ca: 1380 1000              moveb %d0,%a1@(0,%d1:w)
09ce: 206e 0010              moveal %fp@(16),%a0
09d2: 3010                   movew %a0@,%d0
09d4: c1fc 0060              mulsw #96,%d0
09d8: 206e 000c              moveal %fp@(12),%a0
09dc: 3210                   movew %a0@,%d1
09de: 0641 005f              addiw #95,%d1
09e2: e349                   lslw #1,%d1
09e4: 41ed abce              lea %a5@(-21554),%a0
09e8: 3430 1000              movew %a0@(0,%d1:w),%d2
09ec: d042                   addw %d2,%d0
09ee: 322e 0008              movew %fp@(8),%d1
09f2: 43ed d632              lea %a5@(-10702),%a1
09f6: 1381 0000              moveb %d1,%a1@(0,%d0:w)
09fa: 206e 0010              moveal %fp@(16),%a0
09fe: 3010                   movew %a0@,%d0
0a00: 0640 005f              addiw #95,%d0
0a04: e348                   lslw #1,%d0
0a06: 41ed abce              lea %a5@(-21554),%a0
0a0a: 3230 0000              movew %a0@(0,%d0:w),%d1
0a0e: c3fc 0060              mulsw #96,%d1
0a12: 206e 000c              moveal %fp@(12),%a0
0a16: 3010                   movew %a0@,%d0
0a18: 0640 005f              addiw #95,%d0
0a1c: e348                   lslw #1,%d0
0a1e: 41ed abce              lea %a5@(-21554),%a0
0a22: 3430 0000              movew %a0@(0,%d0:w),%d2
0a26: d242                   addw %d2,%d1
0a28: 302e 0008              movew %fp@(8),%d0
0a2c: 43ed d632              lea %a5@(-10702),%a1
0a30: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0a34: 206e 0010              moveal %fp@(16),%a0
0a38: 3010                   movew %a0@,%d0
0a3a: 0640 005f              addiw #95,%d0
0a3e: e348                   lslw #1,%d0
0a40: 41ed abce              lea %a5@(-21554),%a0
0a44: 3230 0000              movew %a0@(0,%d0:w),%d1
0a48: c3fc 0060              mulsw #96,%d1
0a4c: 206e 000c              moveal %fp@(12),%a0
0a50: 3010                   movew %a0@,%d0
0a52: d240                   addw %d0,%d1
0a54: 302e 0008              movew %fp@(8),%d0
0a58: 43ed d632              lea %a5@(-10702),%a1
0a5c: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0a60: 206e 0010              moveal %fp@(16),%a0
0a64: 3010                   movew %a0@,%d0
0a66: 0640 005f              addiw #95,%d0
0a6a: e348                   lslw #1,%d0
0a6c: 41ed abce              lea %a5@(-21554),%a0
0a70: 3230 0000              movew %a0@(0,%d0:w),%d1
0a74: c3fc 0060              mulsw #96,%d1
0a78: 206e 000c              moveal %fp@(12),%a0
0a7c: 3010                   movew %a0@,%d0
0a7e: 5240                   addqw #1,%d0
0a80: e348                   lslw #1,%d0
0a82: 41ed abce              lea %a5@(-21554),%a0
0a86: 3430 0000              movew %a0@(0,%d0:w),%d2
0a8a: d242                   addw %d2,%d1
0a8c: 302e 0008              movew %fp@(8),%d0
0a90: 43ed d632              lea %a5@(-10702),%a1
0a94: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0a98: 6000 03a8              braw 0xe42
0a9c: 0c00 0006              cmpib #6,%d0
0aa0: 6600 01d8              bnew 0xc7a
0aa4: 206e 0010              moveal %fp@(16),%a0
0aa8: 3010                   movew %a0@,%d0
0aaa: c1fc 0060              mulsw #96,%d0
0aae: 206e 000c              moveal %fp@(12),%a0
0ab2: 3210                   movew %a0@,%d1
0ab4: d041                   addw %d1,%d0
0ab6: 41ed d632              lea %a5@(-10702),%a0
0aba: 4230 0000              clrb %a0@(0,%d0:w)
0abe: 206e 0010              moveal %fp@(16),%a0
0ac2: 3010                   movew %a0@,%d0
0ac4: 5240                   addqw #1,%d0
0ac6: e348                   lslw #1,%d0
0ac8: 41ed abce              lea %a5@(-21554),%a0
0acc: 3230 0000              movew %a0@(0,%d0:w),%d1
0ad0: c3fc 0060              mulsw #96,%d1
0ad4: 206e 000c              moveal %fp@(12),%a0
0ad8: 3010                   movew %a0@,%d0
0ada: d240                   addw %d0,%d1
0adc: 41ed d632              lea %a5@(-10702),%a0
0ae0: 4230 1000              clrb %a0@(0,%d1:w)
0ae4: 206e 0010              moveal %fp@(16),%a0
0ae8: 3010                   movew %a0@,%d0
0aea: 5440                   addqw #2,%d0
0aec: e348                   lslw #1,%d0
0aee: 41ed abce              lea %a5@(-21554),%a0
0af2: 3230 0000              movew %a0@(0,%d0:w),%d1
0af6: c3fc 0060              mulsw #96,%d1
0afa: 206e 000c              moveal %fp@(12),%a0
0afe: 3010                   movew %a0@,%d0
0b00: d240                   addw %d0,%d1
0b02: 41ed d632              lea %a5@(-10702),%a0
0b06: 4230 1000              clrb %a0@(0,%d1:w)
0b0a: 206e 0010              moveal %fp@(16),%a0
0b0e: 3010                   movew %a0@,%d0
0b10: 5440                   addqw #2,%d0
0b12: e348                   lslw #1,%d0
0b14: 41ed abce              lea %a5@(-21554),%a0
0b18: 3230 0000              movew %a0@(0,%d0:w),%d1
0b1c: c3fc 0060              mulsw #96,%d1
0b20: 206e 000c              moveal %fp@(12),%a0
0b24: 3010                   movew %a0@,%d0
0b26: 5240                   addqw #1,%d0
0b28: e348                   lslw #1,%d0
0b2a: 41ed abce              lea %a5@(-21554),%a0
0b2e: 3430 0000              movew %a0@(0,%d0:w),%d2
0b32: d242                   addw %d2,%d1
0b34: 41ed d632              lea %a5@(-10702),%a0
0b38: 4230 1000              clrb %a0@(0,%d1:w)
0b3c: 206e 0010              moveal %fp@(16),%a0
0b40: 3010                   movew %a0@,%d0
0b42: 5440                   addqw #2,%d0
0b44: e348                   lslw #1,%d0
0b46: 41ed abce              lea %a5@(-21554),%a0
0b4a: 3230 0000              movew %a0@(0,%d0:w),%d1
0b4e: c3fc 0060              mulsw #96,%d1
0b52: 206e 000c              moveal %fp@(12),%a0
0b56: 3010                   movew %a0@,%d0
0b58: 5440                   addqw #2,%d0
0b5a: e348                   lslw #1,%d0
0b5c: 41ed abce              lea %a5@(-21554),%a0
0b60: 3430 0000              movew %a0@(0,%d0:w),%d2
0b64: d242                   addw %d2,%d1
0b66: 41ed d632              lea %a5@(-10702),%a0
0b6a: 4230 1000              clrb %a0@(0,%d1:w)
0b6e: 206e 0010              moveal %fp@(16),%a0
0b72: 3010                   movew %a0@,%d0
0b74: 0640 005f              addiw #95,%d0
0b78: e348                   lslw #1,%d0
0b7a: 41ed abce              lea %a5@(-21554),%a0
0b7e: 3230 0000              movew %a0@(0,%d0:w),%d1
0b82: c3fc 0060              mulsw #96,%d1
0b86: 206e 000c              moveal %fp@(12),%a0
0b8a: 3010                   movew %a0@,%d0
0b8c: 5240                   addqw #1,%d0
0b8e: e348                   lslw #1,%d0
0b90: 41ed abce              lea %a5@(-21554),%a0
0b94: 3430 0000              movew %a0@(0,%d0:w),%d2
0b98: d242                   addw %d2,%d1
0b9a: 302e 0008              movew %fp@(8),%d0
0b9e: 43ed d632              lea %a5@(-10702),%a1
0ba2: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0ba6: 206e 0010              moveal %fp@(16),%a0
0baa: 3010                   movew %a0@,%d0
0bac: 0640 005f              addiw #95,%d0
0bb0: e348                   lslw #1,%d0
0bb2: 41ed abce              lea %a5@(-21554),%a0
0bb6: 3230 0000              movew %a0@(0,%d0:w),%d1
0bba: c3fc 0060              mulsw #96,%d1
0bbe: 206e 000c              moveal %fp@(12),%a0
0bc2: 3010                   movew %a0@,%d0
0bc4: 5440                   addqw #2,%d0
0bc6: e348                   lslw #1,%d0
0bc8: 41ed abce              lea %a5@(-21554),%a0
0bcc: 3430 0000              movew %a0@(0,%d0:w),%d2
0bd0: d242                   addw %d2,%d1
0bd2: 302e 0008              movew %fp@(8),%d0
0bd6: 43ed d632              lea %a5@(-10702),%a1
0bda: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0bde: 206e 0010              moveal %fp@(16),%a0
0be2: 3010                   movew %a0@,%d0
0be4: 0640 005f              addiw #95,%d0
0be8: e348                   lslw #1,%d0
0bea: 41ed abce              lea %a5@(-21554),%a0
0bee: 3230 0000              movew %a0@(0,%d0:w),%d1
0bf2: c3fc 0060              mulsw #96,%d1
0bf6: 206e 000c              moveal %fp@(12),%a0
0bfa: 3010                   movew %a0@,%d0
0bfc: 5640                   addqw #3,%d0
0bfe: e348                   lslw #1,%d0
0c00: 41ed abce              lea %a5@(-21554),%a0
0c04: 3430 0000              movew %a0@(0,%d0:w),%d2
0c08: d242                   addw %d2,%d1
0c0a: 302e 0008              movew %fp@(8),%d0
0c0e: 43ed d632              lea %a5@(-10702),%a1
0c12: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0c16: 206e 0010              moveal %fp@(16),%a0
0c1a: 3010                   movew %a0@,%d0
0c1c: c1fc 0060              mulsw #96,%d0
0c20: 206e 000c              moveal %fp@(12),%a0
0c24: 3210                   movew %a0@,%d1
0c26: 5641                   addqw #3,%d1
0c28: e349                   lslw #1,%d1
0c2a: 41ed abce              lea %a5@(-21554),%a0
0c2e: 3430 1000              movew %a0@(0,%d1:w),%d2
0c32: d042                   addw %d2,%d0
0c34: 322e 0008              movew %fp@(8),%d1
0c38: 43ed d632              lea %a5@(-10702),%a1
0c3c: 1381 0000              moveb %d1,%a1@(0,%d0:w)
0c40: 206e 0010              moveal %fp@(16),%a0
0c44: 3010                   movew %a0@,%d0
0c46: 5240                   addqw #1,%d0
0c48: e348                   lslw #1,%d0
0c4a: 41ed abce              lea %a5@(-21554),%a0
0c4e: 3230 0000              movew %a0@(0,%d0:w),%d1
0c52: c3fc 0060              mulsw #96,%d1
0c56: 206e 000c              moveal %fp@(12),%a0
0c5a: 3010                   movew %a0@,%d0
0c5c: 5640                   addqw #3,%d0
0c5e: e348                   lslw #1,%d0
0c60: 41ed abce              lea %a5@(-21554),%a0
0c64: 3430 0000              movew %a0@(0,%d0:w),%d2
0c68: d242                   addw %d2,%d1
0c6a: 302e 0008              movew %fp@(8),%d0
0c6e: 43ed d632              lea %a5@(-10702),%a1
0c72: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0c76: 6000 01ca              braw 0xe42
0c7a: 0c00 000c              cmpib #12,%d0
0c7e: 6600 01c2              bnew 0xe42
0c82: 206e 0010              moveal %fp@(16),%a0
0c86: 3010                   movew %a0@,%d0
0c88: c1fc 0060              mulsw #96,%d0
0c8c: 206e 000c              moveal %fp@(12),%a0
0c90: 3210                   movew %a0@,%d1
0c92: d041                   addw %d1,%d0
0c94: 41ed d632              lea %a5@(-10702),%a0
0c98: 4230 0000              clrb %a0@(0,%d0:w)
0c9c: 206e 0010              moveal %fp@(16),%a0
0ca0: 3010                   movew %a0@,%d0
0ca2: 5240                   addqw #1,%d0
0ca4: e348                   lslw #1,%d0
0ca6: 41ed abce              lea %a5@(-21554),%a0
0caa: 3230 0000              movew %a0@(0,%d0:w),%d1
0cae: c3fc 0060              mulsw #96,%d1
0cb2: 206e 000c              moveal %fp@(12),%a0
0cb6: 3010                   movew %a0@,%d0
0cb8: d240                   addw %d0,%d1
0cba: 41ed d632              lea %a5@(-10702),%a0
0cbe: 4230 1000              clrb %a0@(0,%d1:w)
0cc2: 206e 0010              moveal %fp@(16),%a0
0cc6: 3010                   movew %a0@,%d0
0cc8: 5440                   addqw #2,%d0
0cca: e348                   lslw #1,%d0
0ccc: 41ed abce              lea %a5@(-21554),%a0
0cd0: 3230 0000              movew %a0@(0,%d0:w),%d1
0cd4: c3fc 0060              mulsw #96,%d1
0cd8: 206e 000c              moveal %fp@(12),%a0
0cdc: 3010                   movew %a0@,%d0
0cde: d240                   addw %d0,%d1
0ce0: 41ed d632              lea %a5@(-10702),%a0
0ce4: 4230 1000              clrb %a0@(0,%d1:w)
0ce8: 206e 0010              moveal %fp@(16),%a0
0cec: 3010                   movew %a0@,%d0
0cee: c1fc 0060              mulsw #96,%d0
0cf2: 206e 000c              moveal %fp@(12),%a0
0cf6: 3210                   movew %a0@,%d1
0cf8: 5241                   addqw #1,%d1
0cfa: e349                   lslw #1,%d1
0cfc: 41ed abce              lea %a5@(-21554),%a0
0d00: 3430 1000              movew %a0@(0,%d1:w),%d2
0d04: d042                   addw %d2,%d0
0d06: 41ed d632              lea %a5@(-10702),%a0
0d0a: 4230 0000              clrb %a0@(0,%d0:w)
0d0e: 206e 0010              moveal %fp@(16),%a0
0d12: 3010                   movew %a0@,%d0
0d14: c1fc 0060              mulsw #96,%d0
0d18: 206e 000c              moveal %fp@(12),%a0
0d1c: 3210                   movew %a0@,%d1
0d1e: 5441                   addqw #2,%d1
0d20: e349                   lslw #1,%d1
0d22: 41ed abce              lea %a5@(-21554),%a0
0d26: 3430 1000              movew %a0@(0,%d1:w),%d2
0d2a: d042                   addw %d2,%d0
0d2c: 41ed d632              lea %a5@(-10702),%a0
0d30: 4230 0000              clrb %a0@(0,%d0:w)
0d34: 206e 0010              moveal %fp@(16),%a0
0d38: 3010                   movew %a0@,%d0
0d3a: 5640                   addqw #3,%d0
0d3c: e348                   lslw #1,%d0
0d3e: 41ed abce              lea %a5@(-21554),%a0
0d42: 3230 0000              movew %a0@(0,%d0:w),%d1
0d46: c3fc 0060              mulsw #96,%d1
0d4a: 206e 000c              moveal %fp@(12),%a0
0d4e: 3010                   movew %a0@,%d0
0d50: 5640                   addqw #3,%d0
0d52: e348                   lslw #1,%d0
0d54: 41ed abce              lea %a5@(-21554),%a0
0d58: 3430 0000              movew %a0@(0,%d0:w),%d2
0d5c: d242                   addw %d2,%d1
0d5e: 302e 0008              movew %fp@(8),%d0
0d62: 43ed d632              lea %a5@(-10702),%a1
0d66: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0d6a: 206e 0010              moveal %fp@(16),%a0
0d6e: 3010                   movew %a0@,%d0
0d70: 5440                   addqw #2,%d0
0d72: e348                   lslw #1,%d0
0d74: 41ed abce              lea %a5@(-21554),%a0
0d78: 3230 0000              movew %a0@(0,%d0:w),%d1
0d7c: c3fc 0060              mulsw #96,%d1
0d80: 206e 000c              moveal %fp@(12),%a0
0d84: 3010                   movew %a0@,%d0
0d86: 5640                   addqw #3,%d0
0d88: e348                   lslw #1,%d0
0d8a: 41ed abce              lea %a5@(-21554),%a0
0d8e: 3430 0000              movew %a0@(0,%d0:w),%d2
0d92: d242                   addw %d2,%d1
0d94: 302e 0008              movew %fp@(8),%d0
0d98: 43ed d632              lea %a5@(-10702),%a1
0d9c: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0da0: 206e 0010              moveal %fp@(16),%a0
0da4: 3010                   movew %a0@,%d0
0da6: 5240                   addqw #1,%d0
0da8: e348                   lslw #1,%d0
0daa: 41ed abce              lea %a5@(-21554),%a0
0dae: 3230 0000              movew %a0@(0,%d0:w),%d1
0db2: c3fc 0060              mulsw #96,%d1
0db6: 206e 000c              moveal %fp@(12),%a0
0dba: 3010                   movew %a0@,%d0
0dbc: 5640                   addqw #3,%d0
0dbe: e348                   lslw #1,%d0
0dc0: 41ed abce              lea %a5@(-21554),%a0
0dc4: 3430 0000              movew %a0@(0,%d0:w),%d2
0dc8: d242                   addw %d2,%d1
0dca: 302e 0008              movew %fp@(8),%d0
0dce: 43ed d632              lea %a5@(-10702),%a1
0dd2: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0dd6: 206e 0010              moveal %fp@(16),%a0
0dda: 3010                   movew %a0@,%d0
0ddc: 5640                   addqw #3,%d0
0dde: e348                   lslw #1,%d0
0de0: 41ed abce              lea %a5@(-21554),%a0
0de4: 3230 0000              movew %a0@(0,%d0:w),%d1
0de8: c3fc 0060              mulsw #96,%d1
0dec: 206e 000c              moveal %fp@(12),%a0
0df0: 3010                   movew %a0@,%d0
0df2: 5440                   addqw #2,%d0
0df4: e348                   lslw #1,%d0
0df6: 41ed abce              lea %a5@(-21554),%a0
0dfa: 3430 0000              movew %a0@(0,%d0:w),%d2
0dfe: d242                   addw %d2,%d1
0e00: 302e 0008              movew %fp@(8),%d0
0e04: 43ed d632              lea %a5@(-10702),%a1
0e08: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0e0c: 206e 0010              moveal %fp@(16),%a0
0e10: 3010                   movew %a0@,%d0
0e12: 5640                   addqw #3,%d0
0e14: e348                   lslw #1,%d0
0e16: 41ed abce              lea %a5@(-21554),%a0
0e1a: 3230 0000              movew %a0@(0,%d0:w),%d1
0e1e: c3fc 0060              mulsw #96,%d1
0e22: 206e 000c              moveal %fp@(12),%a0
0e26: 3010                   movew %a0@,%d0
0e28: 5240                   addqw #1,%d0
0e2a: e348                   lslw #1,%d0
0e2c: 41ed abce              lea %a5@(-21554),%a0
0e30: 3430 0000              movew %a0@(0,%d0:w),%d2
0e34: d242                   addw %d2,%d1
0e36: 302e 0008              movew %fp@(8),%d0
0e3a: 43ed d632              lea %a5@(-10702),%a1
0e3e: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0e42: 102e 000a              moveb %fp@(10),%d0
0e46: 4880                   extw %d0
0e48: e548                   lslw #2,%d0
0e4a: 206e 000c              moveal %fp@(12),%a0
0e4e: 3210                   movew %a0@,%d1
0e50: 41ed af08              lea %a5@(-20728),%a0
0e54: d270 0000              addw %a0@(0,%d0:w),%d1
0e58: e349                   lslw #1,%d1
0e5a: 41ed abce              lea %a5@(-21554),%a0
0e5e: 226e 000c              moveal %fp@(12),%a1
0e62: 32b0 1000              movew %a0@(0,%d1:w),%a1@
0e66: 102e 000a              moveb %fp@(10),%d0
0e6a: 4880                   extw %d0
0e6c: e548                   lslw #2,%d0
0e6e: 206e 0010              moveal %fp@(16),%a0
0e72: 3210                   movew %a0@,%d1
0e74: 41ed af0a              lea %a5@(-20726),%a0
0e78: d270 0000              addw %a0@(0,%d0:w),%d1
0e7c: e349                   lslw #1,%d1
0e7e: 41ed abce              lea %a5@(-21554),%a0
0e82: 226e 0010              moveal %fp@(16),%a1
0e86: 32b0 1000              movew %a0@(0,%d1:w),%a1@
0e8a: 4e5e                   unlk %fp
0e8c: 205f                   moveal %sp@+,%a0
0e8e: 4fef 000c              lea %sp@(12),%sp
0e92: 4ed0                   jmp %a0@
0e94: 0000 0000              orib #0,%d0

; ===== entry JT[143] A5+1178 =====
0e98: 4e56 ffdc              linkw %fp,#-36
0e9c: 302e 000a              movew %fp@(10),%d0
0ea0: c1fc 0026              mulsw #38,%d0
0ea4: 41ed a3f4              lea %a5@(-23564),%a0
0ea8: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0eac: 302e 000a              movew %fp@(10),%d0
0eb0: c1fc 0026              mulsw #38,%d0
0eb4: 41ed a3f2              lea %a5@(-23566),%a0
0eb8: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0ebc: 4267                   clrw %sp@-
0ebe: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
0ec2: 302e 000a              movew %fp@(10),%d0
0ec6: c1fc 0026              mulsw #38,%d0
0eca: 41ed a3f4              lea %a5@(-23564),%a0
0ece: 3230 0000              movew %a0@(0,%d0:w),%d1
0ed2: e349                   lslw #1,%d1
0ed4: 41ed ad50              lea %a5@(-21168),%a0
0ed8: 3030 1000              movew %a0@(0,%d1:w),%d0
0edc: e348                   lslw #1,%d0
0ede: 41ed ae10              lea %a5@(-20976),%a0
0ee2: 3d70 0000 fffe         movew %a0@(0,%d0:w),%fp@(-2)
0ee8: 302e 000a              movew %fp@(10),%d0
0eec: c1fc 0026              mulsw #38,%d0
0ef0: 41ed a3f2              lea %a5@(-23566),%a0
0ef4: 3230 0000              movew %a0@(0,%d0:w),%d1
0ef8: e349                   lslw #1,%d1
0efa: 41ed ad50              lea %a5@(-21168),%a0
0efe: 3030 1000              movew %a0@(0,%d1:w),%d0
0f02: e348                   lslw #1,%d0
0f04: 41ed ae10              lea %a5@(-20976),%a0
0f08: 3d70 0000 fffc         movew %a0@(0,%d0:w),%fp@(-4)
0f0e: 302e 000a              movew %fp@(10),%d0
0f12: c1fc 0026              mulsw #38,%d0
0f16: 41ed a3f2              lea %a5@(-23566),%a0
0f1a: 4870 0000              pea %a0@(0,%d0:w)
0f1e: 3f2e fffe              movew %fp@(-2),%sp@-
0f22: 3f2e fffc              movew %fp@(-4),%sp@-
0f26: a880                   TRAP _SetPt
0f28: 302e fffe              movew %fp@(-2),%d0
0f2c: c1fc 0060              mulsw #96,%d0
0f30: 322e fffc              movew %fp@(-4),%d1
0f34: d041                   addw %d1,%d0
0f36: 7200                   moveq #0,%d1
0f38: 41ed d632              lea %a5@(-10702),%a0
0f3c: 1230 0000              moveb %a0@(0,%d0:w),%d1
0f40: 3f01                   movew %d1,%sp@-
0f42: 486e ffdc              pea %fp@(-36)
0f46: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
0f4a: 486e ffdc              pea %fp@(-36)
0f4e: 3f3c 0020              movew #32,%sp@-
0f52: 3f3c 00e0              movew #224,%sp@-
0f56: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
0f5a: 486e ffdc              pea %fp@(-36)
0f5e: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
0f62: 6700 0020              beqw 0xf84
0f66: 302e fffe              movew %fp@(-2),%d0
0f6a: c1fc 0060              mulsw #96,%d0
0f6e: 322e fffc              movew %fp@(-4),%d1
0f72: d041                   addw %d1,%d0
0f74: 7200                   moveq #0,%d1
0f76: 41ed d632              lea %a5@(-10702),%a0
0f7a: 1230 0000              moveb %a0@(0,%d0:w),%d1
0f7e: 3f01                   movew %d1,%sp@-
0f80: 4ead 0462              jsr %a5@(1122)   ; JT[136] -> CODE7:1834
0f84: 302e fffe              movew %fp@(-2),%d0
0f88: 5440                   addqw #2,%d0
0f8a: e348                   lslw #1,%d0
0f8c: 41ed abce              lea %a5@(-21554),%a0
0f90: 3230 0000              movew %a0@(0,%d0:w),%d1
0f94: c3fc 0060              mulsw #96,%d1
0f98: 302e fffc              movew %fp@(-4),%d0
0f9c: d240                   addw %d0,%d1
0f9e: 7000                   moveq #0,%d0
0fa0: 41ed d632              lea %a5@(-10702),%a0
0fa4: 1030 1000              moveb %a0@(0,%d1:w),%d0
0fa8: 3f00                   movew %d0,%sp@-
0faa: 486e ffdc              pea %fp@(-36)
0fae: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
0fb2: 486e ffdc              pea %fp@(-36)
0fb6: 3f3c 0020              movew #32,%sp@-
0fba: 3f3c 00e0              movew #224,%sp@-
0fbe: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
0fc2: 486e ffdc              pea %fp@(-36)
0fc6: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
0fca: 6700 002c              beqw 0xff8
0fce: 302e fffe              movew %fp@(-2),%d0
0fd2: 5440                   addqw #2,%d0
0fd4: e348                   lslw #1,%d0
0fd6: 41ed abce              lea %a5@(-21554),%a0
0fda: 3230 0000              movew %a0@(0,%d0:w),%d1
0fde: c3fc 0060              mulsw #96,%d1
0fe2: 302e fffc              movew %fp@(-4),%d0
0fe6: d240                   addw %d0,%d1
0fe8: 7000                   moveq #0,%d0
0fea: 41ed d632              lea %a5@(-10702),%a0
0fee: 1030 1000              moveb %a0@(0,%d1:w),%d0
0ff2: 3f00                   movew %d0,%sp@-
0ff4: 4ead 0462              jsr %a5@(1122)   ; JT[136] -> CODE7:1834
0ff8: 302e fffe              movew %fp@(-2),%d0
0ffc: c1fc 0060              mulsw #96,%d0
1000: 322e fffc              movew %fp@(-4),%d1
1004: 5441                   addqw #2,%d1
1006: e349                   lslw #1,%d1
1008: 41ed abce              lea %a5@(-21554),%a0
100c: 3430 1000              movew %a0@(0,%d1:w),%d2
1010: d042                   addw %d2,%d0
1012: 7200                   moveq #0,%d1
1014: 41ed d632              lea %a5@(-10702),%a0
1018: 1230 0000              moveb %a0@(0,%d0:w),%d1
101c: 3f01                   movew %d1,%sp@-
101e: 486e ffdc              pea %fp@(-36)
1022: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1026: 486e ffdc              pea %fp@(-36)
102a: 3f3c 0020              movew #32,%sp@-
102e: 3f3c 00e0              movew #224,%sp@-
1032: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
1036: 486e ffdc              pea %fp@(-36)
103a: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
103e: 6700 002c              beqw 0x106c
1042: 302e fffe              movew %fp@(-2),%d0
1046: c1fc 0060              mulsw #96,%d0
104a: 322e fffc              movew %fp@(-4),%d1
104e: 5441                   addqw #2,%d1
1050: e349                   lslw #1,%d1
1052: 41ed abce              lea %a5@(-21554),%a0
1056: 3430 1000              movew %a0@(0,%d1:w),%d2
105a: d042                   addw %d2,%d0
105c: 7200                   moveq #0,%d1
105e: 41ed d632              lea %a5@(-10702),%a0
1062: 1230 0000              moveb %a0@(0,%d0:w),%d1
1066: 3f01                   movew %d1,%sp@-
1068: 4ead 0462              jsr %a5@(1122)   ; JT[136] -> CODE7:1834
106c: 302e fffe              movew %fp@(-2),%d0
1070: 5440                   addqw #2,%d0
1072: e348                   lslw #1,%d0
1074: 41ed abce              lea %a5@(-21554),%a0
1078: 3230 0000              movew %a0@(0,%d0:w),%d1
107c: c3fc 0060              mulsw #96,%d1
1080: 302e fffc              movew %fp@(-4),%d0
1084: 5440                   addqw #2,%d0
1086: e348                   lslw #1,%d0
1088: 41ed abce              lea %a5@(-21554),%a0
108c: 3430 0000              movew %a0@(0,%d0:w),%d2
1090: d242                   addw %d2,%d1
1092: 7000                   moveq #0,%d0
1094: 41ed d632              lea %a5@(-10702),%a0
1098: 1030 1000              moveb %a0@(0,%d1:w),%d0
109c: 3f00                   movew %d0,%sp@-
109e: 486e ffdc              pea %fp@(-36)
10a2: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
10a6: 486e ffdc              pea %fp@(-36)
10aa: 3f3c 0020              movew #32,%sp@-
10ae: 3f3c 00e0              movew #224,%sp@-
10b2: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
10b6: 486e ffdc              pea %fp@(-36)
10ba: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
10be: 6700 0038              beqw 0x10f8
10c2: 302e fffe              movew %fp@(-2),%d0
10c6: 5440                   addqw #2,%d0
10c8: e348                   lslw #1,%d0
10ca: 41ed abce              lea %a5@(-21554),%a0
10ce: 3230 0000              movew %a0@(0,%d0:w),%d1
10d2: c3fc 0060              mulsw #96,%d1
10d6: 302e fffc              movew %fp@(-4),%d0
10da: 5440                   addqw #2,%d0
10dc: e348                   lslw #1,%d0
10de: 41ed abce              lea %a5@(-21554),%a0
10e2: 3430 0000              movew %a0@(0,%d0:w),%d2
10e6: d242                   addw %d2,%d1
10e8: 7000                   moveq #0,%d0
10ea: 41ed d632              lea %a5@(-10702),%a0
10ee: 1030 1000              moveb %a0@(0,%d1:w),%d0
10f2: 3f00                   movew %d0,%sp@-
10f4: 4ead 0462              jsr %a5@(1122)   ; JT[136] -> CODE7:1834
10f8: 3f2e fffe              movew %fp@(-2),%sp@-
10fc: 3f2e fffc              movew %fp@(-4),%sp@-
1100: 3f2e 0008              movew %fp@(8),%sp@-
1104: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
1108: 4e5e                   unlk %fp
110a: 2e9f                   movel %sp@+,%sp@
110c: 4e75                   rts

; ===== entry JT[129] A5+1066 =====
110e: 4e56 fffe              linkw %fp,#-2
1112: 48e7 0020              moveml %a2,%sp@-
1116: 302e 0008              movew %fp@(8),%d0
111a: c1fc 0026              mulsw #38,%d0
111e: 45ed a3d8              lea %a5@(-23592),%a2
1122: 45f2 0000              lea %a2@(0,%d0:w),%a2
1126: 3f3c 000c              movew #12,%sp@-
112a: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
112e: 42aa 001e              clrl %a2@(30)
1132: 4ead 024a              jsr %a5@(586)   ; JT[69] -> CODE5:0c68
1136: 422a 0003              clrb %a2@(3)
113a: 0c6e 0001 0008         cmpiw #1,%fp@(8)
1140: 6600 001c              bnew 0x115e
1144: 422d a207              clrb %a5@(-24057)
1148: 3b7c ffff a1fa         movew #-1,%a5@(-24070)
114e: 4a2d a1ea              tstb %a5@(-24086)
1152: 6600 0006              bnew 0x115a
1156: 422d a1e8              clrb %a5@(-24088)
115a: 6000 0018              braw 0x1174
115e: 422d a206              clrb %a5@(-24058)
1162: 3b7c ffff a1f8         movew #-1,%a5@(-24072)
1168: 4a2d a1e9              tstb %a5@(-24087)
116c: 6600 0006              bnew 0x1174
1170: 422d a1e8              clrb %a5@(-24088)
1174: 7003                   moveq #3,%d0
1176: 906e 0008              subw %fp@(8),%d0
117a: c1fc 0026              mulsw #38,%d0
117e: 41ed a3db              lea %a5@(-23589),%a0
1182: 4a30 0000              tstb %a0@(0,%d0:w)
1186: 6700 0018              beqw 0x11a0
118a: 7003                   moveq #3,%d0
118c: 906e 0008              subw %fp@(8),%d0
1190: 3f00                   movew %d0,%sp@-
1192: 303c 0100              movew #256,%d0
1196: 906e 0008              subw %fp@(8),%d0
119a: 3f00                   movew %d0,%sp@-
119c: 4ead 049a              jsr %a5@(1178)   ; JT[143] -> CODE7:0e98
11a0: 4a6a 0016              tstw %a2@(22)
11a4: 6f00 0012              blew 0x11b8
11a8: 3f2e 0008              movew %fp@(8),%sp@-
11ac: 3f3c 0007              movew #7,%sp@-
11b0: 4ead 049a              jsr %a5@(1178)   ; JT[143] -> CODE7:0e98
11b4: 6000 000e              braw 0x11c4
11b8: 3f2e 0008              movew %fp@(8),%sp@-
11bc: 3f3c 0013              movew #19,%sp@-
11c0: 4ead 049a              jsr %a5@(1178)   ; JT[143] -> CODE7:0e98
11c4: 4a2d a401              tstb %a5@(-23551)
11c8: 57c0                   seq %d0
11ca: 4400                   negb %d0
11cc: 4a2d a427              tstb %a5@(-23513)
11d0: 57c1                   seq %d1
11d2: 4401                   negb %d1
11d4: c001                   andb %d1,%d0
11d6: 6700 0036              beqw 0x120e
11da: 1b7c 0001 aaff         moveb #1,%a5@(-21761)
11e0: 598f                   subql #4,%sp
11e2: 3f3c 0002              movew #2,%sp@-
11e6: a949                   TRAP _GetMHandle
11e8: 3f3c 0001              movew #1,%sp@-
11ec: a93a                   TRAP _DisableItem
11ee: 598f                   subql #4,%sp
11f0: 3f3c 0002              movew #2,%sp@-
11f4: a949                   TRAP _GetMHandle
11f6: 3f3c 0002              movew #2,%sp@-
11fa: a93a                   TRAP _DisableItem
11fc: 598f                   subql #4,%sp
11fe: 3f3c 0002              movew #2,%sp@-
1202: a949                   TRAP _GetMHandle
1204: 3f3c 0006              movew #6,%sp@-
1208: a93a                   TRAP _DisableItem
120a: 6000 0022              braw 0x122e
120e: 598f                   subql #4,%sp
1210: 3f3c 0002              movew #2,%sp@-
1214: a949                   TRAP _GetMHandle
1216: 3f3c 0002              movew #2,%sp@-
121a: a939                   TRAP _EnableItem
121c: 102d a207              moveb %a5@(-24057),%d0
1220: 802d a206              orb %a5@(-24058),%d0
1224: 6600 0008              bnew 0x122e
1228: 1b7c 0004 aaff         moveb #4,%a5@(-21761)
122e: 4cdf 0400              moveml %sp@+,%a2
1232: 4e5e                   unlk %fp
1234: 205f                   moveal %sp@+,%a0
1236: 548f                   addql #2,%sp
1238: 4ed0                   jmp %a0@

; ===== entry JT[130] A5+1074 =====
123a: 4e56 0000              linkw %fp,#0
123e: 48e7 1020              moveml %d3/%a2,%sp@-
1242: 0c6e 0001 000a         cmpiw #1,%fp@(10)
1248: 5ec0                   sgt %d0
124a: 4400                   negb %d0
124c: 558f                   subql #2,%sp
124e: 2600                   movel %d0,%d3
1250: a861                   TRAP _Random
1252: 301f                   movew %sp@+,%d0
1254: 0240 0007              andiw #7,%d0
1258: 4a40                   tstw %d0
125a: 57c0                   seq %d0
125c: 4400                   negb %d0
125e: c600                   andb %d0,%d3
1260: 6700 0032              beqw 0x1294
1264: 302e 000c              movew %fp@(12),%d0
1268: e348                   lslw #1,%d0
126a: 41ed ae10              lea %a5@(-20976),%a0
126e: 3230 0000              movew %a0@(0,%d0:w),%d1
1272: 0641 000f              addiw #15,%d1
1276: 558f                   subql #2,%sp
1278: 2601                   movel %d1,%d3
127a: a861                   TRAP _Random
127c: 301f                   movew %sp@+,%d0
127e: 4a40                   tstw %d0
1280: 6a02                   bpls 0x1284
1282: 4440                   negw %d0
1284: 48c0                   extl %d0
1286: 81fc 0002              divsw #2,%d0
128a: 4840                   swap %d0
128c: d640                   addw %d0,%d3
128e: 3f03                   movew %d3,%sp@-
1290: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
1294: 302e 000c              movew %fp@(12),%d0
1298: c1fc 0026              mulsw #38,%d0
129c: 45ed a3d8              lea %a5@(-23592),%a2
12a0: 45f2 0000              lea %a2@(0,%d0:w),%a2
12a4: 302a 000a              movew %a2@(10),%d0
12a8: c1ee 0008              mulsw %fp@(8),%d0
12ac: 322e 000a              movew %fp@(10),%d1
12b0: 9240                   subw %d0,%d1
12b2: 3d41 000a              movew %d1,%fp@(10)
12b6: 4a6e 000a              tstw %fp@(10)
12ba: 6c00 0006              bgew 0x12c2
12be: 6000 006e              braw 0x132e
12c2: 302e 000a              movew %fp@(10),%d0
12c6: 48c0                   extl %d0
12c8: b0aa 001e              cmpl %a2@(30),%d0
12cc: 6f00 000a              blew 0x12d8
12d0: 42aa 001e              clrl %a2@(30)
12d4: 6000 0012              braw 0x12e8
12d8: 302e 000a              movew %fp@(10),%d0
12dc: 48c0                   extl %d0
12de: 222a 001e              movel %a2@(30),%d1
12e2: 9280                   subl %d0,%d1
12e4: 2541 001e              movel %d1,%a2@(30)
12e8: 0caa 0000 0190         cmpil #400,%a2@(30)  [+001e]
12f0: 5dc0                   slt %d0
12f2: 4400                   negb %d0
12f4: 322e 000a              movew %fp@(10),%d1
12f8: 48c1                   extl %d1
12fa: d2aa 001e              addl %a2@(30),%d1
12fe: 0c81 0000 018f         cmpil #399,%d1
1304: 5ec1                   sgt %d1
1306: 4401                   negb %d1
1308: c001                   andb %d1,%d0
130a: 6700 0022              beqw 0x132e
130e: 3f2e 000c              movew %fp@(12),%sp@-
1312: 558f                   subql #2,%sp
1314: a861                   TRAP _Random
1316: 301f                   movew %sp@+,%d0
1318: 4a40                   tstw %d0
131a: 6a02                   bpls 0x131e
131c: 4440                   negw %d0
131e: 48c0                   extl %d0
1320: 81fc 0003              divsw #3,%d0
1324: 4840                   swap %d0
1326: 5440                   addqw #2,%d0
1328: 3f00                   movew %d0,%sp@-
132a: 4ead 048a              jsr %a5@(1162)   ; JT[141] -> CODE7:19ca
132e: 4cdf 0408              moveml %sp@+,%d3/%a2
1332: 4e5e                   unlk %fp
1334: 205f                   moveal %sp@+,%a0
1336: 5c8f                   addql #6,%sp
1338: 4ed0                   jmp %a0@

; ===== entry JT[131] A5+1082 =====
133a: 4e56 fffe              linkw %fp,#-2
133e: 48e7 0020              moveml %a2,%sp@-
1342: 2f07                   movel %d7,%sp@-
1344: 7003                   moveq #3,%d0
1346: 7e10                   moveq #16,%d7
1348: 9e40                   subw %d0,%d7
134a: 6d00 0058              bltw 0x13a4
134e: 3d40 fffe              movew %d0,%fp@(-2)
1352: 302e fffe              movew %fp@(-2),%d0
1356: c1fc 000c              mulsw #12,%d0
135a: 41ed b020              lea %a5@(-20448),%a0
135e: 4a30 0000              tstb %a0@(0,%d0:w)
1362: 6600 0038              bnew 0x139c
1366: 302e fffe              movew %fp@(-2),%d0
136a: c1fc 000c              mulsw #12,%d0
136e: 45ed b020              lea %a5@(-20448),%a2
1372: 45f2 0000              lea %a2@(0,%d0:w),%a2
1376: 14ae 000e              moveb %fp@(14),%a2@
137a: 486a 0006              pea %a2@(6)
137e: 3f2e 0012              movew %fp@(18),%sp@-
1382: 3f2e 0010              movew %fp@(16),%sp@-
1386: a880                   TRAP _SetPt
1388: 156e 000c 000a         moveb %fp@(12),%a2@(10)
138e: 422a 000b              clrb %a2@(11)
1392: 256e 0008 0002         movel %fp@(8),%a2@(2)
1398: 6000 0010              braw 0x13aa
139c: 526e fffe              addqw #1,%fp@(-2)
13a0: 51cf ffb0              dbf %d7,0x1352
13a4: 2e1f                   movel %sp@+,%d7
13a6: 6000 0008              braw 0x13b0
13aa: 2e1f                   movel %sp@+,%d7
13ac: 6000 fff8              braw 0x13a6
13b0: 4cdf 0400              moveml %sp@+,%a2
13b4: 4e5e                   unlk %fp
13b6: 205f                   moveal %sp@+,%a0
13b8: 4fef 000c              lea %sp@(12),%sp
13bc: 4ed0                   jmp %a0@
13be: 0000 0000              orib #0,%d0

; ===== entry JT[132] A5+1090 =====
13c2: 4e56 fffc              linkw %fp,#-4
13c6: 302e 000a              movew %fp@(10),%d0
13ca: 906d ab08              subw %a5@(-21752),%d0
13ce: e348                   lslw #1,%d0
13d0: 41ed abce              lea %a5@(-21554),%a0
13d4: 3d70 0000 fffe         movew %a0@(0,%d0:w),%fp@(-2)
13da: 302e 0008              movew %fp@(8),%d0
13de: 906d ab06              subw %a5@(-21754),%d0
13e2: e348                   lslw #1,%d0
13e4: 41ed abce              lea %a5@(-21554),%a0
13e8: 3d70 0000 fffc         movew %a0@(0,%d0:w),%fp@(-4)
13ee: 0c6e 002a fffe         cmpiw #42,%fp@(-2)
13f4: 5dc0                   slt %d0
13f6: 4400                   negb %d0
13f8: 0c6e 002a fffc         cmpiw #42,%fp@(-4)
13fe: 5dc1                   slt %d1
1400: 4401                   negb %d1
1402: c001                   andb %d1,%d0
1404: 1d40 000c              moveb %d0,%fp@(12)
1408: 4e5e                   unlk %fp
140a: 2e9f                   movel %sp@+,%sp@
140c: 4e75                   rts
140e: 0000 0000              orib #0,%d0

; ===== entry JT[144] A5+1186 =====
1412: 4e56 0000              linkw %fp,#0
1416: 0c6e 00fd 000a         cmpiw #253,%fp@(10)
141c: 6f00 000c              blew 0x142a
1420: 3d6e 000a 000c         movew %fp@(10),%fp@(12)
1426: 6000 0056              braw 0x147e
142a: 0c6e 00fd 0008         cmpiw #253,%fp@(8)
1430: 6f00 000c              blew 0x143e
1434: 3d6e 0008 000c         movew %fp@(8),%fp@(12)
143a: 6000 0042              braw 0x147e
143e: 4a6e 0008              tstw %fp@(8)
1442: 6600 000c              bnew 0x1450
1446: 3d6e 000a 000c         movew %fp@(10),%fp@(12)
144c: 6000 0030              braw 0x147e
1450: 4a6e 000a              tstw %fp@(10)
1454: 6600 000c              bnew 0x1462
1458: 3d6e 0008 000c         movew %fp@(8),%fp@(12)
145e: 6000 001e              braw 0x147e
1462: 302e 000a              movew %fp@(10),%d0
1466: b06e 0008              cmpw %fp@(8),%d0
146a: 6c00 000c              bgew 0x1478
146e: 3d6e 000a 000c         movew %fp@(10),%fp@(12)
1474: 6000 0008              braw 0x147e
1478: 3d6e 0008 000c         movew %fp@(8),%fp@(12)
147e: 4e5e                   unlk %fp
1480: 2e9f                   movel %sp@+,%sp@
1482: 4e75                   rts
1484: 0000 0000              orib #0,%d0
1488: 4e56 fffe              linkw %fp,#-2
148c: 102e 0008              moveb %fp@(8),%d0
1490: 4880                   extw %d0
1492: c1fc 000c              mulsw #12,%d0
1496: 322e 000c              movew %fp@(12),%d1
149a: 41ed ae6e              lea %a5@(-20882),%a0
149e: d270 0000              addw %a0@(0,%d0:w),%d1
14a2: e349                   lslw #1,%d1
14a4: 41ed abce              lea %a5@(-21554),%a0
14a8: 3030 1000              movew %a0@(0,%d1:w),%d0
14ac: c1fc 0060              mulsw #96,%d0
14b0: 122e 0008              moveb %fp@(8),%d1
14b4: 4881                   extw %d1
14b6: c3fc 000c              mulsw #12,%d1
14ba: 342e 000a              movew %fp@(10),%d2
14be: 41ed ae6c              lea %a5@(-20884),%a0
14c2: d470 1000              addw %a0@(0,%d1:w),%d2
14c6: e34a                   lslw #1,%d2
14c8: 41ed abce              lea %a5@(-21554),%a0
14cc: 3230 2000              movew %a0@(0,%d2:w),%d1
14d0: d041                   addw %d1,%d0
14d2: 7200                   moveq #0,%d1
14d4: 41ed d632              lea %a5@(-10702),%a0
14d8: 1230 0000              moveb %a0@(0,%d0:w),%d1
14dc: 3d41 fffe              movew %d1,%fp@(-2)
14e0: 558f                   subql #2,%sp
14e2: 3f2e fffe              movew %fp@(-2),%sp@-
14e6: 102e 0008              moveb %fp@(8),%d0
14ea: 4880                   extw %d0
14ec: c1fc 000c              mulsw #12,%d0
14f0: 322e 000c              movew %fp@(12),%d1
14f4: 41ed ae72              lea %a5@(-20878),%a0
14f8: d270 0000              addw %a0@(0,%d0:w),%d1
14fc: e349                   lslw #1,%d1
14fe: 41ed abce              lea %a5@(-21554),%a0
1502: 3030 1000              movew %a0@(0,%d1:w),%d0
1506: c1fc 0060              mulsw #96,%d0
150a: 122e 0008              moveb %fp@(8),%d1
150e: 4881                   extw %d1
1510: c3fc 000c              mulsw #12,%d1
1514: 342e 000a              movew %fp@(10),%d2
1518: 41ed ae70              lea %a5@(-20880),%a0
151c: d470 1000              addw %a0@(0,%d1:w),%d2
1520: e34a                   lslw #1,%d2
1522: 41ed abce              lea %a5@(-21554),%a0
1526: 3230 2000              movew %a0@(0,%d2:w),%d1
152a: d041                   addw %d1,%d0
152c: 7200                   moveq #0,%d1
152e: 41ed d632              lea %a5@(-10702),%a0
1532: 1230 0000              moveb %a0@(0,%d0:w),%d1
1536: 3f01                   movew %d1,%sp@-
1538: 4ead 04a2              jsr %a5@(1186)   ; JT[144] -> CODE7:1412
153c: 3d5f fffe              movew %sp@+,%fp@(-2)
1540: 558f                   subql #2,%sp
1542: 3f2e fffe              movew %fp@(-2),%sp@-
1546: 102e 0008              moveb %fp@(8),%d0
154a: 4880                   extw %d0
154c: c1fc 000c              mulsw #12,%d0
1550: 322e 000c              movew %fp@(12),%d1
1554: 41ed ae76              lea %a5@(-20874),%a0
1558: d270 0000              addw %a0@(0,%d0:w),%d1
155c: e349                   lslw #1,%d1
155e: 41ed abce              lea %a5@(-21554),%a0
1562: 3030 1000              movew %a0@(0,%d1:w),%d0
1566: c1fc 0060              mulsw #96,%d0
156a: 122e 0008              moveb %fp@(8),%d1
156e: 4881                   extw %d1
1570: c3fc 000c              mulsw #12,%d1
1574: 342e 000a              movew %fp@(10),%d2
1578: 41ed ae74              lea %a5@(-20876),%a0
157c: d470 1000              addw %a0@(0,%d1:w),%d2
1580: e34a                   lslw #1,%d2
1582: 41ed abce              lea %a5@(-21554),%a0
1586: 3230 2000              movew %a0@(0,%d2:w),%d1
158a: d041                   addw %d1,%d0
158c: 7200                   moveq #0,%d1
158e: 41ed d632              lea %a5@(-10702),%a0
1592: 1230 0000              moveb %a0@(0,%d0:w),%d1
1596: 3f01                   movew %d1,%sp@-
1598: 4ead 04a2              jsr %a5@(1186)   ; JT[144] -> CODE7:1412
159c: 3d5f fffe              movew %sp@+,%fp@(-2)
15a0: 3d6e fffe 000e         movew %fp@(-2),%fp@(14)
15a6: 4e5e                   unlk %fp
15a8: 205f                   moveal %sp@+,%a0
15aa: 5c8f                   addql #6,%sp
15ac: 4ed0                   jmp %a0@
15ae: 0000 0000              orib #0,%d0

; ===== entry JT[133] A5+1098 =====
15b2: 4e56 ffde              linkw %fp,#-34
15b6: 426e fffe              clrw %fp@(-2)
15ba: 302e 000a              movew %fp@(10),%d0
15be: 5340                   subqw #1,%d0
15c0: 0240 001f              andiw #31,%d0
15c4: eb48                   lslw #5,%d0
15c6: 322e 0008              movew %fp@(8),%d1
15ca: d041                   addw %d1,%d0
15cc: 41ed fa32              lea %a5@(-1486),%a0
15d0: 1230 0000              moveb %a0@(0,%d0:w),%d1
15d4: 4881                   extw %d1
15d6: 3f01                   movew %d1,%sp@-
15d8: 486e ffde              pea %fp@(-34)
15dc: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
15e0: 486e ffde              pea %fp@(-34)
15e4: 3f3c 0016              movew #22,%sp@-
15e8: 3f3c 0038              movew #56,%sp@-
15ec: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
15f0: 486e ffde              pea %fp@(-34)
15f4: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
15f8: 6700 000c              beqw 0x1606
15fc: 302e fffe              movew %fp@(-2),%d0
1600: 5240                   addqw #1,%d0
1602: 3d40 fffe              movew %d0,%fp@(-2)
1606: 302e 000a              movew %fp@(10),%d0
160a: 5340                   subqw #1,%d0
160c: 0240 001f              andiw #31,%d0
1610: eb48                   lslw #5,%d0
1612: 322e 0008              movew %fp@(8),%d1
1616: 5241                   addqw #1,%d1
1618: 0241 001f              andiw #31,%d1
161c: d041                   addw %d1,%d0
161e: 41ed fa32              lea %a5@(-1486),%a0
1622: 1230 0000              moveb %a0@(0,%d0:w),%d1
1626: 4881                   extw %d1
1628: 3f01                   movew %d1,%sp@-
162a: 486e ffde              pea %fp@(-34)
162e: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1632: 486e ffde              pea %fp@(-34)
1636: 3f3c 0016              movew #22,%sp@-
163a: 3f3c 0038              movew #56,%sp@-
163e: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
1642: 486e ffde              pea %fp@(-34)
1646: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
164a: 6700 000c              beqw 0x1658
164e: 302e fffe              movew %fp@(-2),%d0
1652: 5440                   addqw #2,%d0
1654: 3d40 fffe              movew %d0,%fp@(-2)
1658: 302e 000a              movew %fp@(10),%d0
165c: eb48                   lslw #5,%d0
165e: 322e 0008              movew %fp@(8),%d1
1662: 5241                   addqw #1,%d1
1664: 0241 001f              andiw #31,%d1
1668: d041                   addw %d1,%d0
166a: 41ed fa32              lea %a5@(-1486),%a0
166e: 1230 0000              moveb %a0@(0,%d0:w),%d1
1672: 4881                   extw %d1
1674: 3f01                   movew %d1,%sp@-
1676: 486e ffde              pea %fp@(-34)
167a: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
167e: 486e ffde              pea %fp@(-34)
1682: 3f3c 0016              movew #22,%sp@-
1686: 3f3c 0038              movew #56,%sp@-
168a: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
168e: 486e ffde              pea %fp@(-34)
1692: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
1696: 6700 000c              beqw 0x16a4
169a: 302e fffe              movew %fp@(-2),%d0
169e: 5840                   addqw #4,%d0
16a0: 3d40 fffe              movew %d0,%fp@(-2)
16a4: 302e 000a              movew %fp@(10),%d0
16a8: eb48                   lslw #5,%d0
16aa: 322e 0008              movew %fp@(8),%d1
16ae: d041                   addw %d1,%d0
16b0: 322e fffe              movew %fp@(-2),%d1
16b4: 43ed fa32              lea %a5@(-1486),%a1
16b8: 1381 0000              moveb %d1,%a1@(0,%d0:w)
16bc: 302e 000a              movew %fp@(10),%d0
16c0: e348                   lslw #1,%d0
16c2: 41ed ae10              lea %a5@(-20976),%a0
16c6: 3230 0000              movew %a0@(0,%d0:w),%d1
16ca: 48c1                   extl %d1
16cc: 2f01                   movel %d1,%sp@-
16ce: 302e 0008              movew %fp@(8),%d0
16d2: e348                   lslw #1,%d0
16d4: 41ed ae10              lea %a5@(-20976),%a0
16d8: 3230 0000              movew %a0@(0,%d0:w),%d1
16dc: 48c1                   extl %d1
16de: 2f01                   movel %d1,%sp@-
16e0: 302e fffe              movew %fp@(-2),%d0
16e4: 4880                   extw %d0
16e6: e548                   lslw #2,%d0
16e8: 41ed a9fa              lea %a5@(-22022),%a0
16ec: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
16f0: 4ead 01fa              jsr %a5@(506)   ; JT[59] -> CODE3:0014
16f4: 4e5e                   unlk %fp
16f6: 2e9f                   movel %sp@+,%sp@
16f8: 4e75                   rts
16fa: 0000 0000              orib #0,%d0

; ===== entry JT[134] A5+1106 =====
16fe: 4e56 0000              linkw %fp,#0
1702: 3f2e 000a              movew %fp@(10),%sp@-
1706: 3f2e 0008              movew %fp@(8),%sp@-
170a: 4267                   clrw %sp@-
170c: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
1710: 4e5e                   unlk %fp
1712: 2e9f                   movel %sp@+,%sp@
1714: 4e75                   rts
1716: 0000 0000              orib #0,%d0

; ===== entry JT[135] A5+1114 =====
171a: 4e56 ffde              linkw %fp,#-34
171e: 302e 000a              movew %fp@(10),%d0
1722: c1fc 0060              mulsw #96,%d0
1726: 322e 0008              movew %fp@(8),%d1
172a: d041                   addw %d1,%d0
172c: 7200                   moveq #0,%d1
172e: 41ed d632              lea %a5@(-10702),%a0
1732: 1230 0000              moveb %a0@(0,%d0:w),%d1
1736: 3d41 fffe              movew %d1,%fp@(-2)
173a: 3f2e fffe              movew %fp@(-2),%sp@-
173e: 486e ffde              pea %fp@(-34)
1742: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1746: 486e ffde              pea %fp@(-34)
174a: 3f3c 0011              movew #17,%sp@-
174e: 3f3c 001f              movew #31,%sp@-
1752: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:0312
1756: 486e ffde              pea %fp@(-34)
175a: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
175e: 6600 0006              bnew 0x1766
1762: 6000 00ca              braw 0x182e
1766: 3f2e fffe              movew %fp@(-2),%sp@-
176a: 486e ffde              pea %fp@(-34)
176e: 4ead 0122              jsr %a5@(290)   ; JT[32] -> CODE1:02ea
1772: 486e ffde              pea %fp@(-34)
1776: 3f3c 0011              movew #17,%sp@-
177a: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
177e: 486e ffde              pea %fp@(-34)
1782: 3f3c 0014              movew #20,%sp@-
1786: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
178a: 486e ffde              pea %fp@(-34)
178e: 3f3c 0017              movew #23,%sp@-
1792: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
1796: 486e ffde              pea %fp@(-34)
179a: 3f3c 001a              movew #26,%sp@-
179e: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
17a2: 486e ffde              pea %fp@(-34)
17a6: 3f3c 001d              movew #29,%sp@-
17aa: 4ead 012a              jsr %a5@(298)   ; JT[33] -> CODE1:0300
17ae: 486e ffde              pea %fp@(-34)
17b2: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:03c6
17b6: 6700 003a              beqw 0x17f2
17ba: 302e 000a              movew %fp@(10),%d0
17be: e348                   lslw #1,%d0
17c0: 41ed ad50              lea %a5@(-21168),%a0
17c4: 3230 0000              movew %a0@(0,%d0:w),%d1
17c8: e349                   lslw #1,%d1
17ca: 41ed ae10              lea %a5@(-20976),%a0
17ce: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
17d2: 302e 0008              movew %fp@(8),%d0
17d6: e348                   lslw #1,%d0
17d8: 41ed ad50              lea %a5@(-21168),%a0
17dc: 3230 0000              movew %a0@(0,%d0:w),%d1
17e0: e349                   lslw #1,%d1
17e2: 41ed ae10              lea %a5@(-20976),%a0
17e6: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
17ea: 4ead 0452              jsr %a5@(1106)   ; JT[134] -> CODE7:16fe
17ee: 6000 003e              braw 0x182e
17f2: 302e 000a              movew %fp@(10),%d0
17f6: e348                   lslw #1,%d0
17f8: 41ed ad50              lea %a5@(-21168),%a0
17fc: 3230 0000              movew %a0@(0,%d0:w),%d1
1800: e349                   lslw #1,%d1
1802: 41ed ae10              lea %a5@(-20976),%a0
1806: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
180a: 302e 0008              movew %fp@(8),%d0
180e: e348                   lslw #1,%d0
1810: 41ed ad50              lea %a5@(-21168),%a0
1814: 3230 0000              movew %a0@(0,%d0:w),%d1
1818: e349                   lslw #1,%d1
181a: 41ed ae10              lea %a5@(-20976),%a0
181e: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
1822: 302e fffe              movew %fp@(-2),%d0
1826: 5340                   subqw #1,%d0
1828: 3f00                   movew %d0,%sp@-
182a: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
182e: 4e5e                   unlk %fp
1830: 2e9f                   movel %sp@+,%sp@
1832: 4e75                   rts

; ===== entry JT[136] A5+1122 =====
1834: 4e56 0000              linkw %fp,#0
1838: 48e7 0020              moveml %a2,%sp@-
183c: 302e 0008              movew %fp@(8),%d0
1840: c1fc 000e              mulsw #14,%d0
1844: 45ed b0de              lea %a5@(-20258),%a2
1848: 45f2 0000              lea %a2@(0,%d0:w),%a2
184c: 3f2a 0006              movew %a2@(6),%sp@-
1850: 3f2a 0004              movew %a2@(4),%sp@-
1854: 4267                   clrw %sp@-
1856: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
185a: 4212                   clrb %a2@
185c: 4cdf 0400              moveml %sp@+,%a2
1860: 4e5e                   unlk %fp
1862: 205f                   moveal %sp@+,%a0
1864: 548f                   addql #2,%sp
1866: 4ed0                   jmp %a0@

; ===== entry JT[137] A5+1130 =====
1868: 4e56 0000              linkw %fp,#0
186c: 48e7 0020              moveml %a2,%sp@-
1870: 302e 0008              movew %fp@(8),%d0
1874: c1fc 000e              mulsw #14,%d0
1878: 45ed b0de              lea %a5@(-20258),%a2
187c: 45f2 0000              lea %a2@(0,%d0:w),%a2
1880: 4a12                   tstb %a2@
1882: 6600 0006              bnew 0x188a
1886: 6000 001e              braw 0x18a6
188a: 302a 0002              movew %a2@(2),%d0
188e: 5340                   subqw #1,%d0
1890: 3540 0002              movew %d0,%a2@(2)
1894: 0c6a 0001 0002         cmpiw #1,%a2@(2)
189a: 6c00 000a              bgew 0x18a6
189e: 3f2e 0008              movew %fp@(8),%sp@-
18a2: 4ead 0462              jsr %a5@(1122)   ; JT[136] -> CODE7:1834
18a6: 4cdf 0400              moveml %sp@+,%a2
18aa: 4e5e                   unlk %fp
18ac: 205f                   moveal %sp@+,%a0
18ae: 548f                   addql #2,%sp
18b0: 4ed0                   jmp %a0@

; ===== entry JT[138] A5+1138 =====
18b2: 4e56 fffe              linkw %fp,#-2
18b6: 48e7 0020              moveml %a2,%sp@-
18ba: 2f07                   movel %d7,%sp@-
18bc: 7020                   moveq #32,%d0
18be: 3e3c 00e0              movew #224,%d7
18c2: 9e40                   subw %d0,%d7
18c4: 6d00 0086              bltw 0x194c
18c8: 3d40 fffe              movew %d0,%fp@(-2)
18cc: 302e fffe              movew %fp@(-2),%d0
18d0: c1fc 000e              mulsw #14,%d0
18d4: 41ed b0de              lea %a5@(-20258),%a0
18d8: 4a30 0000              tstb %a0@(0,%d0:w)
18dc: 6600 0066              bnew 0x1944
18e0: 302e fffe              movew %fp@(-2),%d0
18e4: c1fc 000e              mulsw #14,%d0
18e8: 45ed b0de              lea %a5@(-20258),%a2
18ec: 45f2 0000              lea %a2@(0,%d0:w),%a2
18f0: 3f2e 000e              movew %fp@(14),%sp@-
18f4: 3f2e 000c              movew %fp@(12),%sp@-
18f8: 3f2e fffe              movew %fp@(-2),%sp@-
18fc: 4ead 041a              jsr %a5@(1050)   ; JT[127] -> CODE7:00bc
1900: 14ae 000a              moveb %fp@(10),%a2@
1904: 157c 0001 0001         moveb #1,%a2@(1)
190a: 356e 0008 0002         movew %fp@(8),%a2@(2)
1910: 0c2e 0006 000a         cmpib #6,%fp@(10)
1916: 6600 0008              bnew 0x1920
191a: 357c 00c8 0002         movew #200,%a2@(2)
1920: 486a 0004              pea %a2@(4)
1924: 3f2e 000e              movew %fp@(14),%sp@-
1928: 3f2e 000c              movew %fp@(12),%sp@-
192c: a880                   TRAP _SetPt
192e: 157c 0004 0008         moveb #4,%a2@(8)
1934: 157c 0001 0009         moveb #1,%a2@(9)
193a: 256d ab00 000a         movel %a5@(-21760),%a2@(10)
1940: 6000 0010              braw 0x1952
1944: 526e fffe              addqw #1,%fp@(-2)
1948: 51cf ff82              dbf %d7,0x18cc
194c: 2e1f                   movel %sp@+,%d7
194e: 6000 0008              braw 0x1958
1952: 2e1f                   movel %sp@+,%d7
1954: 6000 fff8              braw 0x194e
1958: 4cdf 0400              moveml %sp@+,%a2
195c: 4e5e                   unlk %fp
195e: 205f                   moveal %sp@+,%a0
1960: 508f                   addql #8,%sp
1962: 4ed0                   jmp %a0@
1964: 0000 0000              orib #0,%d0

; ===== entry JT[139] A5+1146 =====
1968: 4e56 0000              linkw %fp,#0
196c: 302e 0008              movew %fp@(8),%d0
1970: e548                   lslw #2,%d0
1972: 41ed a380              lea %a5@(-23680),%a0
1976: 4ab0 0000              tstl %a0@(0,%d0:w)
197a: 6700 0042              beqw 0x19be
197e: 302e 0008              movew %fp@(8),%d0
1982: e548                   lslw #2,%d0
1984: 222d a284              movel %a5@(-23932),%d1
1988: e549                   lslw #2,%d1
198a: 41ed a304              lea %a5@(-23804),%a0
198e: 2430 0000              movel %a0@(0,%d0:w),%d2
1992: 41ed a304              lea %a5@(-23804),%a0
1996: b4b0 1000              cmpl %a0@(0,%d1:w),%d2
199a: 6f00 0022              blew 0x19be
199e: 302e 0008              movew %fp@(8),%d0
19a2: e548                   lslw #2,%d0
19a4: 41ed a304              lea %a5@(-23804),%a0
19a8: 2230 0000              movel %a0@(0,%d0:w),%d1
19ac: b2ad a280              cmpl %a5@(-23936),%d1
19b0: 6f00 000c              blew 0x19be
19b4: 302e 0008              movew %fp@(8),%d0
19b8: 48c0                   extl %d0
19ba: 2b40 a284              movel %d0,%a5@(-23932)
19be: 4e5e                   unlk %fp
19c0: 205f                   moveal %sp@+,%a0
19c2: 548f                   addql #2,%sp
19c4: 4ed0                   jmp %a0@
19c6: 0000 0000              orib #0,%d0

; ===== entry JT[141] A5+1162 =====
19ca: 4e56 0000              linkw %fp,#0
19ce: 0c6e 0001 0008         cmpiw #1,%fp@(8)
19d4: 6600 001c              bnew 0x19f2
19d8: 3b7c 0018 9fb8         movew #24,%a5@(-24648)
19de: 302e 000a              movew %fp@(10),%d0
19e2: c1fc 0003              mulsw #3,%d0
19e6: 0640 0011              addiw #17,%d0
19ea: 3b40 9fb6              movew %d0,%a5@(-24650)
19ee: 6000 001e              braw 0x1a0e
19f2: 302e 000a              movew %fp@(10),%d0
19f6: c1fc 0003              mulsw #3,%d0
19fa: 0640 0011              addiw #17,%d0
19fe: 3b40 9fb8              movew %d0,%a5@(-24648)
1a02: 302e 0008              movew %fp@(8),%d0
1a06: 0640 0017              addiw #23,%d0
1a0a: 3b40 9fb6              movew %d0,%a5@(-24650)
1a0e: 4e5e                   unlk %fp
1a10: 2e9f                   movel %sp@+,%sp@
1a12: 4e75                   rts
1a14: 0000 0000              orib #0,%d0

; ===== entry JT[140] A5+1154 =====
1a18: 4e56 fffa              linkw %fp,#-6
1a1c: 4a6d 9fb8              tstw %a5@(-24648)
1a20: 6f00 0012              blew 0x1a34
1a24: 3f2d 9fb8              movew %a5@(-24648),%sp@-
1a28: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
1a2c: 426d 9fb8              clrw %a5@(-24648)
1a30: 6000 0028              braw 0x1a5a
1a34: 4a6d 9fb6              tstw %a5@(-24650)
1a38: 5ec0                   sgt %d0
1a3a: 4400                   negb %d0
1a3c: 0cad 0000 0096         cmpil #150,%a5@(-23936)  [+a280]
1a44: 5dc1                   slt %d1
1a46: 4401                   negb %d1
1a48: c001                   andb %d1,%d0
1a4a: 6700 000e              beqw 0x1a5a
1a4e: 3f2d 9fb6              movew %a5@(-24650),%sp@-
1a52: 4ead 047a              jsr %a5@(1146)   ; JT[139] -> CODE7:1968
1a56: 426d 9fb6              clrw %a5@(-24650)
1a5a: 4e5e                   unlk %fp
1a5c: 4e75                   rts