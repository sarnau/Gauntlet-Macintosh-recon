; CODE 8  size 6802  MacsBug names: 
0004: 0000 0000              orib #0,%d0

; ===== entry JT[143] A5+1178 =====
0008: 4e56 0000              linkw %fp,#0
000c: 4e5e                   unlk %fp
000e: 4e75                   rts
0010: 0000 0000              orib #0,%d0

; ===== entry JT[127] A5+1050 =====
0014: 4e56 0000              linkw %fp,#0
0018: 422e 000c              clrb %fp@(12)
001c: 302e 000a              movew %fp@(10),%d0
0020: c1fc 0060              mulsw #96,%d0
0024: 322e 0008              movew %fp@(8),%d1
0028: d041                   addw %d1,%d0
002a: 7200                   moveq #0,%d1
002c: 41ed d63e              lea %a5@(-10690),%a0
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
0050: 41ed d63e              lea %a5@(-10690),%a0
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
0074: 41ed d63e              lea %a5@(-10690),%a0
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
009a: 41ed d63e              lea %a5@(-10690),%a0
009e: 1230 0000              moveb %a0@(0,%d0:w),%d1
00a2: 4a41                   tstw %d1
00a4: 6f00 0006              blew 0xac
00a8: 6000 0008              braw 0xb2
00ac: 1d7c 0001 000c         moveb #1,%fp@(12)
00b2: 4e5e                   unlk %fp
00b4: 2e9f                   movel %sp@+,%sp@
00b6: 4e75                   rts
00b8: 0000 0000              orib #0,%d0

; ===== entry JT[128] A5+1058 =====
00bc: 4e56 0000              linkw %fp,#0
00c0: 302e 000c              movew %fp@(12),%d0
00c4: c1fc 0060              mulsw #96,%d0
00c8: 322e 000a              movew %fp@(10),%d1
00cc: d041                   addw %d1,%d0
00ce: 322e 0008              movew %fp@(8),%d1
00d2: 43ed d63e              lea %a5@(-10690),%a1
00d6: 1381 0000              moveb %d1,%a1@(0,%d0:w)
00da: 302e 000c              movew %fp@(12),%d0
00de: c1fc 0060              mulsw #96,%d0
00e2: 322e 000a              movew %fp@(10),%d1
00e6: 5241                   addqw #1,%d1
00e8: e349                   lslw #1,%d1
00ea: 41ed acca              lea %a5@(-21302),%a0
00ee: 3430 1000              movew %a0@(0,%d1:w),%d2
00f2: d042                   addw %d2,%d0
00f4: 322e 0008              movew %fp@(8),%d1
00f8: 43ed d63e              lea %a5@(-10690),%a1
00fc: 1381 0000              moveb %d1,%a1@(0,%d0:w)
0100: 302e 000c              movew %fp@(12),%d0
0104: c1fc 0060              mulsw #96,%d0
0108: 322e 000a              movew %fp@(10),%d1
010c: 5441                   addqw #2,%d1
010e: e349                   lslw #1,%d1
0110: 41ed acca              lea %a5@(-21302),%a0
0114: 3430 1000              movew %a0@(0,%d1:w),%d2
0118: d042                   addw %d2,%d0
011a: 322e 0008              movew %fp@(8),%d1
011e: 43ed d63e              lea %a5@(-10690),%a1
0122: 1381 0000              moveb %d1,%a1@(0,%d0:w)
0126: 302e 000c              movew %fp@(12),%d0
012a: 5240                   addqw #1,%d0
012c: e348                   lslw #1,%d0
012e: 41ed acca              lea %a5@(-21302),%a0
0132: 3230 0000              movew %a0@(0,%d0:w),%d1
0136: c3fc 0060              mulsw #96,%d1
013a: 302e 000a              movew %fp@(10),%d0
013e: d240                   addw %d0,%d1
0140: 302e 0008              movew %fp@(8),%d0
0144: 43ed d63e              lea %a5@(-10690),%a1
0148: 1380 1000              moveb %d0,%a1@(0,%d1:w)
014c: 302e 000c              movew %fp@(12),%d0
0150: 5240                   addqw #1,%d0
0152: e348                   lslw #1,%d0
0154: 41ed acca              lea %a5@(-21302),%a0
0158: 3230 0000              movew %a0@(0,%d0:w),%d1
015c: c3fc 0060              mulsw #96,%d1
0160: 302e 000a              movew %fp@(10),%d0
0164: 5240                   addqw #1,%d0
0166: e348                   lslw #1,%d0
0168: 41ed acca              lea %a5@(-21302),%a0
016c: 3430 0000              movew %a0@(0,%d0:w),%d2
0170: d242                   addw %d2,%d1
0172: 302e 0008              movew %fp@(8),%d0
0176: 43ed d63e              lea %a5@(-10690),%a1
017a: 1380 1000              moveb %d0,%a1@(0,%d1:w)
017e: 302e 000c              movew %fp@(12),%d0
0182: 5240                   addqw #1,%d0
0184: e348                   lslw #1,%d0
0186: 41ed acca              lea %a5@(-21302),%a0
018a: 3230 0000              movew %a0@(0,%d0:w),%d1
018e: c3fc 0060              mulsw #96,%d1
0192: 302e 000a              movew %fp@(10),%d0
0196: 5440                   addqw #2,%d0
0198: e348                   lslw #1,%d0
019a: 41ed acca              lea %a5@(-21302),%a0
019e: 3430 0000              movew %a0@(0,%d0:w),%d2
01a2: d242                   addw %d2,%d1
01a4: 302e 0008              movew %fp@(8),%d0
01a8: 43ed d63e              lea %a5@(-10690),%a1
01ac: 1380 1000              moveb %d0,%a1@(0,%d1:w)
01b0: 302e 000c              movew %fp@(12),%d0
01b4: 5440                   addqw #2,%d0
01b6: e348                   lslw #1,%d0
01b8: 41ed acca              lea %a5@(-21302),%a0
01bc: 3230 0000              movew %a0@(0,%d0:w),%d1
01c0: c3fc 0060              mulsw #96,%d1
01c4: 302e 000a              movew %fp@(10),%d0
01c8: d240                   addw %d0,%d1
01ca: 302e 0008              movew %fp@(8),%d0
01ce: 43ed d63e              lea %a5@(-10690),%a1
01d2: 1380 1000              moveb %d0,%a1@(0,%d1:w)
01d6: 302e 000c              movew %fp@(12),%d0
01da: 5440                   addqw #2,%d0
01dc: e348                   lslw #1,%d0
01de: 41ed acca              lea %a5@(-21302),%a0
01e2: 3230 0000              movew %a0@(0,%d0:w),%d1
01e6: c3fc 0060              mulsw #96,%d1
01ea: 302e 000a              movew %fp@(10),%d0
01ee: 5240                   addqw #1,%d0
01f0: e348                   lslw #1,%d0
01f2: 41ed acca              lea %a5@(-21302),%a0
01f6: 3430 0000              movew %a0@(0,%d0:w),%d2
01fa: d242                   addw %d2,%d1
01fc: 302e 0008              movew %fp@(8),%d0
0200: 43ed d63e              lea %a5@(-10690),%a1
0204: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0208: 302e 000c              movew %fp@(12),%d0
020c: 5440                   addqw #2,%d0
020e: e348                   lslw #1,%d0
0210: 41ed acca              lea %a5@(-21302),%a0
0214: 3230 0000              movew %a0@(0,%d0:w),%d1
0218: c3fc 0060              mulsw #96,%d1
021c: 302e 000a              movew %fp@(10),%d0
0220: 5440                   addqw #2,%d0
0222: e348                   lslw #1,%d0
0224: 41ed acca              lea %a5@(-21302),%a0
0228: 3430 0000              movew %a0@(0,%d0:w),%d2
022c: d242                   addw %d2,%d1
022e: 302e 0008              movew %fp@(8),%d0
0232: 43ed d63e              lea %a5@(-10690),%a1
0236: 1380 1000              moveb %d0,%a1@(0,%d1:w)
023a: 4e5e                   unlk %fp
023c: 205f                   moveal %sp@+,%a0
023e: 5c8f                   addql #6,%sp
0240: 4ed0                   jmp %a0@
0242: 0000 0000              orib #0,%d0

; ===== entry JT[129] A5+1066 =====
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
0276: 41ed acca              lea %a5@(-21302),%a0
027a: 3430 1000              movew %a0@(0,%d1:w),%d2
027e: d042                   addw %d2,%d0
0280: 41ed d63e              lea %a5@(-10690),%a0
0284: 4230 0000              clrb %a0@(0,%d0:w)
0288: 206e 0010              moveal %fp@(16),%a0
028c: 3010                   movew %a0@,%d0
028e: 5240                   addqw #1,%d0
0290: e348                   lslw #1,%d0
0292: 41ed acca              lea %a5@(-21302),%a0
0296: 3230 0000              movew %a0@(0,%d0:w),%d1
029a: c3fc 0060              mulsw #96,%d1
029e: 206e 000c              moveal %fp@(12),%a0
02a2: 3010                   movew %a0@,%d0
02a4: 5440                   addqw #2,%d0
02a6: e348                   lslw #1,%d0
02a8: 41ed acca              lea %a5@(-21302),%a0
02ac: 3430 0000              movew %a0@(0,%d0:w),%d2
02b0: d242                   addw %d2,%d1
02b2: 41ed d63e              lea %a5@(-10690),%a0
02b6: 4230 1000              clrb %a0@(0,%d1:w)
02ba: 206e 0010              moveal %fp@(16),%a0
02be: 3010                   movew %a0@,%d0
02c0: 5440                   addqw #2,%d0
02c2: e348                   lslw #1,%d0
02c4: 41ed acca              lea %a5@(-21302),%a0
02c8: 3230 0000              movew %a0@(0,%d0:w),%d1
02cc: c3fc 0060              mulsw #96,%d1
02d0: 206e 000c              moveal %fp@(12),%a0
02d4: 3010                   movew %a0@,%d0
02d6: 5440                   addqw #2,%d0
02d8: e348                   lslw #1,%d0
02da: 41ed acca              lea %a5@(-21302),%a0
02de: 3430 0000              movew %a0@(0,%d0:w),%d2
02e2: d242                   addw %d2,%d1
02e4: 41ed d63e              lea %a5@(-10690),%a0
02e8: 4230 1000              clrb %a0@(0,%d1:w)
02ec: 206e 0010              moveal %fp@(16),%a0
02f0: 3010                   movew %a0@,%d0
02f2: c1fc 0060              mulsw #96,%d0
02f6: 206e 000c              moveal %fp@(12),%a0
02fa: 3210                   movew %a0@,%d1
02fc: 0641 005f              addiw #95,%d1
0300: e349                   lslw #1,%d1
0302: 41ed acca              lea %a5@(-21302),%a0
0306: 3430 1000              movew %a0@(0,%d1:w),%d2
030a: d042                   addw %d2,%d0
030c: 322e 0008              movew %fp@(8),%d1
0310: 43ed d63e              lea %a5@(-10690),%a1
0314: 1381 0000              moveb %d1,%a1@(0,%d0:w)
0318: 206e 0010              moveal %fp@(16),%a0
031c: 3010                   movew %a0@,%d0
031e: 5240                   addqw #1,%d0
0320: e348                   lslw #1,%d0
0322: 41ed acca              lea %a5@(-21302),%a0
0326: 3230 0000              movew %a0@(0,%d0:w),%d1
032a: c3fc 0060              mulsw #96,%d1
032e: 206e 000c              moveal %fp@(12),%a0
0332: 3010                   movew %a0@,%d0
0334: 0640 005f              addiw #95,%d0
0338: e348                   lslw #1,%d0
033a: 41ed acca              lea %a5@(-21302),%a0
033e: 3430 0000              movew %a0@(0,%d0:w),%d2
0342: d242                   addw %d2,%d1
0344: 302e 0008              movew %fp@(8),%d0
0348: 43ed d63e              lea %a5@(-10690),%a1
034c: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0350: 206e 0010              moveal %fp@(16),%a0
0354: 3010                   movew %a0@,%d0
0356: 5440                   addqw #2,%d0
0358: e348                   lslw #1,%d0
035a: 41ed acca              lea %a5@(-21302),%a0
035e: 3230 0000              movew %a0@(0,%d0:w),%d1
0362: c3fc 0060              mulsw #96,%d1
0366: 206e 000c              moveal %fp@(12),%a0
036a: 3010                   movew %a0@,%d0
036c: 0640 005f              addiw #95,%d0
0370: e348                   lslw #1,%d0
0372: 41ed acca              lea %a5@(-21302),%a0
0376: 3430 0000              movew %a0@(0,%d0:w),%d2
037a: d242                   addw %d2,%d1
037c: 302e 0008              movew %fp@(8),%d0
0380: 43ed d63e              lea %a5@(-10690),%a1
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
03a6: 41ed d63e              lea %a5@(-10690),%a0
03aa: 4230 0000              clrb %a0@(0,%d0:w)
03ae: 206e 0010              moveal %fp@(16),%a0
03b2: 3010                   movew %a0@,%d0
03b4: 5240                   addqw #1,%d0
03b6: e348                   lslw #1,%d0
03b8: 41ed acca              lea %a5@(-21302),%a0
03bc: 3230 0000              movew %a0@(0,%d0:w),%d1
03c0: c3fc 0060              mulsw #96,%d1
03c4: 206e 000c              moveal %fp@(12),%a0
03c8: 3010                   movew %a0@,%d0
03ca: d240                   addw %d0,%d1
03cc: 41ed d63e              lea %a5@(-10690),%a0
03d0: 4230 1000              clrb %a0@(0,%d1:w)
03d4: 206e 0010              moveal %fp@(16),%a0
03d8: 3010                   movew %a0@,%d0
03da: 5440                   addqw #2,%d0
03dc: e348                   lslw #1,%d0
03de: 41ed acca              lea %a5@(-21302),%a0
03e2: 3230 0000              movew %a0@(0,%d0:w),%d1
03e6: c3fc 0060              mulsw #96,%d1
03ea: 206e 000c              moveal %fp@(12),%a0
03ee: 3010                   movew %a0@,%d0
03f0: d240                   addw %d0,%d1
03f2: 41ed d63e              lea %a5@(-10690),%a0
03f6: 4230 1000              clrb %a0@(0,%d1:w)
03fa: 206e 0010              moveal %fp@(16),%a0
03fe: 3010                   movew %a0@,%d0
0400: c1fc 0060              mulsw #96,%d0
0404: 206e 000c              moveal %fp@(12),%a0
0408: 3210                   movew %a0@,%d1
040a: 5641                   addqw #3,%d1
040c: e349                   lslw #1,%d1
040e: 41ed acca              lea %a5@(-21302),%a0
0412: 3430 1000              movew %a0@(0,%d1:w),%d2
0416: d042                   addw %d2,%d0
0418: 322e 0008              movew %fp@(8),%d1
041c: 43ed d63e              lea %a5@(-10690),%a1
0420: 1381 0000              moveb %d1,%a1@(0,%d0:w)
0424: 206e 0010              moveal %fp@(16),%a0
0428: 3010                   movew %a0@,%d0
042a: 5240                   addqw #1,%d0
042c: e348                   lslw #1,%d0
042e: 41ed acca              lea %a5@(-21302),%a0
0432: 3230 0000              movew %a0@(0,%d0:w),%d1
0436: c3fc 0060              mulsw #96,%d1
043a: 206e 000c              moveal %fp@(12),%a0
043e: 3010                   movew %a0@,%d0
0440: 5640                   addqw #3,%d0
0442: e348                   lslw #1,%d0
0444: 41ed acca              lea %a5@(-21302),%a0
0448: 3430 0000              movew %a0@(0,%d0:w),%d2
044c: d242                   addw %d2,%d1
044e: 302e 0008              movew %fp@(8),%d0
0452: 43ed d63e              lea %a5@(-10690),%a1
0456: 1380 1000              moveb %d0,%a1@(0,%d1:w)
045a: 206e 0010              moveal %fp@(16),%a0
045e: 3010                   movew %a0@,%d0
0460: 5440                   addqw #2,%d0
0462: e348                   lslw #1,%d0
0464: 41ed acca              lea %a5@(-21302),%a0
0468: 3230 0000              movew %a0@(0,%d0:w),%d1
046c: c3fc 0060              mulsw #96,%d1
0470: 206e 000c              moveal %fp@(12),%a0
0474: 3010                   movew %a0@,%d0
0476: 5640                   addqw #3,%d0
0478: e348                   lslw #1,%d0
047a: 41ed acca              lea %a5@(-21302),%a0
047e: 3430 0000              movew %a0@(0,%d0:w),%d2
0482: d242                   addw %d2,%d1
0484: 302e 0008              movew %fp@(8),%d0
0488: 43ed d63e              lea %a5@(-10690),%a1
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
04ae: 41ed d63e              lea %a5@(-10690),%a0
04b2: 4230 0000              clrb %a0@(0,%d0:w)
04b6: 206e 0010              moveal %fp@(16),%a0
04ba: 3010                   movew %a0@,%d0
04bc: c1fc 0060              mulsw #96,%d0
04c0: 206e 000c              moveal %fp@(12),%a0
04c4: 3210                   movew %a0@,%d1
04c6: 5241                   addqw #1,%d1
04c8: e349                   lslw #1,%d1
04ca: 41ed acca              lea %a5@(-21302),%a0
04ce: 3430 1000              movew %a0@(0,%d1:w),%d2
04d2: d042                   addw %d2,%d0
04d4: 41ed d63e              lea %a5@(-10690),%a0
04d8: 4230 0000              clrb %a0@(0,%d0:w)
04dc: 206e 0010              moveal %fp@(16),%a0
04e0: 3010                   movew %a0@,%d0
04e2: c1fc 0060              mulsw #96,%d0
04e6: 206e 000c              moveal %fp@(12),%a0
04ea: 3210                   movew %a0@,%d1
04ec: 5441                   addqw #2,%d1
04ee: e349                   lslw #1,%d1
04f0: 41ed acca              lea %a5@(-21302),%a0
04f4: 3430 1000              movew %a0@(0,%d1:w),%d2
04f8: d042                   addw %d2,%d0
04fa: 41ed d63e              lea %a5@(-10690),%a0
04fe: 4230 0000              clrb %a0@(0,%d0:w)
0502: 206e 0010              moveal %fp@(16),%a0
0506: 3010                   movew %a0@,%d0
0508: 5640                   addqw #3,%d0
050a: e348                   lslw #1,%d0
050c: 41ed acca              lea %a5@(-21302),%a0
0510: 3230 0000              movew %a0@(0,%d0:w),%d1
0514: c3fc 0060              mulsw #96,%d1
0518: 206e 000c              moveal %fp@(12),%a0
051c: 3010                   movew %a0@,%d0
051e: d240                   addw %d0,%d1
0520: 302e 0008              movew %fp@(8),%d0
0524: 43ed d63e              lea %a5@(-10690),%a1
0528: 1380 1000              moveb %d0,%a1@(0,%d1:w)
052c: 206e 0010              moveal %fp@(16),%a0
0530: 3010                   movew %a0@,%d0
0532: 5640                   addqw #3,%d0
0534: e348                   lslw #1,%d0
0536: 41ed acca              lea %a5@(-21302),%a0
053a: 3230 0000              movew %a0@(0,%d0:w),%d1
053e: c3fc 0060              mulsw #96,%d1
0542: 206e 000c              moveal %fp@(12),%a0
0546: 3010                   movew %a0@,%d0
0548: 5240                   addqw #1,%d0
054a: e348                   lslw #1,%d0
054c: 41ed acca              lea %a5@(-21302),%a0
0550: 3430 0000              movew %a0@(0,%d0:w),%d2
0554: d242                   addw %d2,%d1
0556: 302e 0008              movew %fp@(8),%d0
055a: 43ed d63e              lea %a5@(-10690),%a1
055e: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0562: 206e 0010              moveal %fp@(16),%a0
0566: 3010                   movew %a0@,%d0
0568: 5640                   addqw #3,%d0
056a: e348                   lslw #1,%d0
056c: 41ed acca              lea %a5@(-21302),%a0
0570: 3230 0000              movew %a0@(0,%d0:w),%d1
0574: c3fc 0060              mulsw #96,%d1
0578: 206e 000c              moveal %fp@(12),%a0
057c: 3010                   movew %a0@,%d0
057e: 5440                   addqw #2,%d0
0580: e348                   lslw #1,%d0
0582: 41ed acca              lea %a5@(-21302),%a0
0586: 3430 0000              movew %a0@(0,%d0:w),%d2
058a: d242                   addw %d2,%d1
058c: 302e 0008              movew %fp@(8),%d0
0590: 43ed d63e              lea %a5@(-10690),%a1
0594: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0598: 6000 08a8              braw 0xe42
059c: 0c00 0002              cmpib #2,%d0
05a0: 6600 012c              bnew 0x6ce
05a4: 206e 0010              moveal %fp@(16),%a0
05a8: 3010                   movew %a0@,%d0
05aa: 5440                   addqw #2,%d0
05ac: e348                   lslw #1,%d0
05ae: 41ed acca              lea %a5@(-21302),%a0
05b2: 3230 0000              movew %a0@(0,%d0:w),%d1
05b6: c3fc 0060              mulsw #96,%d1
05ba: 206e 000c              moveal %fp@(12),%a0
05be: 3010                   movew %a0@,%d0
05c0: d240                   addw %d0,%d1
05c2: 41ed d63e              lea %a5@(-10690),%a0
05c6: 4230 1000              clrb %a0@(0,%d1:w)
05ca: 206e 0010              moveal %fp@(16),%a0
05ce: 3010                   movew %a0@,%d0
05d0: 5440                   addqw #2,%d0
05d2: e348                   lslw #1,%d0
05d4: 41ed acca              lea %a5@(-21302),%a0
05d8: 3230 0000              movew %a0@(0,%d0:w),%d1
05dc: c3fc 0060              mulsw #96,%d1
05e0: 206e 000c              moveal %fp@(12),%a0
05e4: 3010                   movew %a0@,%d0
05e6: 5240                   addqw #1,%d0
05e8: e348                   lslw #1,%d0
05ea: 41ed acca              lea %a5@(-21302),%a0
05ee: 3430 0000              movew %a0@(0,%d0:w),%d2
05f2: d242                   addw %d2,%d1
05f4: 41ed d63e              lea %a5@(-10690),%a0
05f8: 4230 1000              clrb %a0@(0,%d1:w)
05fc: 206e 0010              moveal %fp@(16),%a0
0600: 3010                   movew %a0@,%d0
0602: 5440                   addqw #2,%d0
0604: e348                   lslw #1,%d0
0606: 41ed acca              lea %a5@(-21302),%a0
060a: 3230 0000              movew %a0@(0,%d0:w),%d1
060e: c3fc 0060              mulsw #96,%d1
0612: 206e 000c              moveal %fp@(12),%a0
0616: 3010                   movew %a0@,%d0
0618: 5440                   addqw #2,%d0
061a: e348                   lslw #1,%d0
061c: 41ed acca              lea %a5@(-21302),%a0
0620: 3430 0000              movew %a0@(0,%d0:w),%d2
0624: d242                   addw %d2,%d1
0626: 41ed d63e              lea %a5@(-10690),%a0
062a: 4230 1000              clrb %a0@(0,%d1:w)
062e: 206e 0010              moveal %fp@(16),%a0
0632: 3010                   movew %a0@,%d0
0634: 0640 005f              addiw #95,%d0
0638: e348                   lslw #1,%d0
063a: 41ed acca              lea %a5@(-21302),%a0
063e: 3230 0000              movew %a0@(0,%d0:w),%d1
0642: c3fc 0060              mulsw #96,%d1
0646: 206e 000c              moveal %fp@(12),%a0
064a: 3010                   movew %a0@,%d0
064c: d240                   addw %d0,%d1
064e: 302e 0008              movew %fp@(8),%d0
0652: 43ed d63e              lea %a5@(-10690),%a1
0656: 1380 1000              moveb %d0,%a1@(0,%d1:w)
065a: 206e 0010              moveal %fp@(16),%a0
065e: 3010                   movew %a0@,%d0
0660: 0640 005f              addiw #95,%d0
0664: e348                   lslw #1,%d0
0666: 41ed acca              lea %a5@(-21302),%a0
066a: 3230 0000              movew %a0@(0,%d0:w),%d1
066e: c3fc 0060              mulsw #96,%d1
0672: 206e 000c              moveal %fp@(12),%a0
0676: 3010                   movew %a0@,%d0
0678: 5240                   addqw #1,%d0
067a: e348                   lslw #1,%d0
067c: 41ed acca              lea %a5@(-21302),%a0
0680: 3430 0000              movew %a0@(0,%d0:w),%d2
0684: d242                   addw %d2,%d1
0686: 302e 0008              movew %fp@(8),%d0
068a: 43ed d63e              lea %a5@(-10690),%a1
068e: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0692: 206e 0010              moveal %fp@(16),%a0
0696: 3010                   movew %a0@,%d0
0698: 0640 005f              addiw #95,%d0
069c: e348                   lslw #1,%d0
069e: 41ed acca              lea %a5@(-21302),%a0
06a2: 3230 0000              movew %a0@(0,%d0:w),%d1
06a6: c3fc 0060              mulsw #96,%d1
06aa: 206e 000c              moveal %fp@(12),%a0
06ae: 3010                   movew %a0@,%d0
06b0: 5440                   addqw #2,%d0
06b2: e348                   lslw #1,%d0
06b4: 41ed acca              lea %a5@(-21302),%a0
06b8: 3430 0000              movew %a0@(0,%d0:w),%d2
06bc: d242                   addw %d2,%d1
06be: 302e 0008              movew %fp@(8),%d0
06c2: 43ed d63e              lea %a5@(-10690),%a1
06c6: 1380 1000              moveb %d0,%a1@(0,%d1:w)
06ca: 6000 0776              braw 0xe42
06ce: 0c00 0009              cmpib #9,%d0
06d2: 6600 01d8              bnew 0x8ac
06d6: 206e 0010              moveal %fp@(16),%a0
06da: 3010                   movew %a0@,%d0
06dc: 5240                   addqw #1,%d0
06de: e348                   lslw #1,%d0
06e0: 41ed acca              lea %a5@(-21302),%a0
06e4: 3230 0000              movew %a0@(0,%d0:w),%d1
06e8: c3fc 0060              mulsw #96,%d1
06ec: 206e 000c              moveal %fp@(12),%a0
06f0: 3010                   movew %a0@,%d0
06f2: 5440                   addqw #2,%d0
06f4: e348                   lslw #1,%d0
06f6: 41ed acca              lea %a5@(-21302),%a0
06fa: 3430 0000              movew %a0@(0,%d0:w),%d2
06fe: d242                   addw %d2,%d1
0700: 41ed d63e              lea %a5@(-10690),%a0
0704: 4230 1000              clrb %a0@(0,%d1:w)
0708: 206e 0010              moveal %fp@(16),%a0
070c: 3010                   movew %a0@,%d0
070e: 5440                   addqw #2,%d0
0710: e348                   lslw #1,%d0
0712: 41ed acca              lea %a5@(-21302),%a0
0716: 3230 0000              movew %a0@(0,%d0:w),%d1
071a: c3fc 0060              mulsw #96,%d1
071e: 206e 000c              moveal %fp@(12),%a0
0722: 3010                   movew %a0@,%d0
0724: 5440                   addqw #2,%d0
0726: e348                   lslw #1,%d0
0728: 41ed acca              lea %a5@(-21302),%a0
072c: 3430 0000              movew %a0@(0,%d0:w),%d2
0730: d242                   addw %d2,%d1
0732: 41ed d63e              lea %a5@(-10690),%a0
0736: 4230 1000              clrb %a0@(0,%d1:w)
073a: 206e 0010              moveal %fp@(16),%a0
073e: 3010                   movew %a0@,%d0
0740: c1fc 0060              mulsw #96,%d0
0744: 206e 000c              moveal %fp@(12),%a0
0748: 3210                   movew %a0@,%d1
074a: d041                   addw %d1,%d0
074c: 41ed d63e              lea %a5@(-10690),%a0
0750: 4230 0000              clrb %a0@(0,%d0:w)
0754: 206e 0010              moveal %fp@(16),%a0
0758: 3010                   movew %a0@,%d0
075a: c1fc 0060              mulsw #96,%d0
075e: 206e 000c              moveal %fp@(12),%a0
0762: 3210                   movew %a0@,%d1
0764: 5241                   addqw #1,%d1
0766: e349                   lslw #1,%d1
0768: 41ed acca              lea %a5@(-21302),%a0
076c: 3430 1000              movew %a0@(0,%d1:w),%d2
0770: d042                   addw %d2,%d0
0772: 41ed d63e              lea %a5@(-10690),%a0
0776: 4230 0000              clrb %a0@(0,%d0:w)
077a: 206e 0010              moveal %fp@(16),%a0
077e: 3010                   movew %a0@,%d0
0780: c1fc 0060              mulsw #96,%d0
0784: 206e 000c              moveal %fp@(12),%a0
0788: 3210                   movew %a0@,%d1
078a: 5441                   addqw #2,%d1
078c: e349                   lslw #1,%d1
078e: 41ed acca              lea %a5@(-21302),%a0
0792: 3430 1000              movew %a0@(0,%d1:w),%d2
0796: d042                   addw %d2,%d0
0798: 41ed d63e              lea %a5@(-10690),%a0
079c: 4230 0000              clrb %a0@(0,%d0:w)
07a0: 206e 0010              moveal %fp@(16),%a0
07a4: 3010                   movew %a0@,%d0
07a6: 5240                   addqw #1,%d0
07a8: e348                   lslw #1,%d0
07aa: 41ed acca              lea %a5@(-21302),%a0
07ae: 3230 0000              movew %a0@(0,%d0:w),%d1
07b2: c3fc 0060              mulsw #96,%d1
07b6: 206e 000c              moveal %fp@(12),%a0
07ba: 3010                   movew %a0@,%d0
07bc: 0640 005f              addiw #95,%d0
07c0: e348                   lslw #1,%d0
07c2: 41ed acca              lea %a5@(-21302),%a0
07c6: 3430 0000              movew %a0@(0,%d0:w),%d2
07ca: d242                   addw %d2,%d1
07cc: 302e 0008              movew %fp@(8),%d0
07d0: 43ed d63e              lea %a5@(-10690),%a1
07d4: 1380 1000              moveb %d0,%a1@(0,%d1:w)
07d8: 206e 0010              moveal %fp@(16),%a0
07dc: 3010                   movew %a0@,%d0
07de: 5440                   addqw #2,%d0
07e0: e348                   lslw #1,%d0
07e2: 41ed acca              lea %a5@(-21302),%a0
07e6: 3230 0000              movew %a0@(0,%d0:w),%d1
07ea: c3fc 0060              mulsw #96,%d1
07ee: 206e 000c              moveal %fp@(12),%a0
07f2: 3010                   movew %a0@,%d0
07f4: 0640 005f              addiw #95,%d0
07f8: e348                   lslw #1,%d0
07fa: 41ed acca              lea %a5@(-21302),%a0
07fe: 3430 0000              movew %a0@(0,%d0:w),%d2
0802: d242                   addw %d2,%d1
0804: 302e 0008              movew %fp@(8),%d0
0808: 43ed d63e              lea %a5@(-10690),%a1
080c: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0810: 206e 0010              moveal %fp@(16),%a0
0814: 3010                   movew %a0@,%d0
0816: 5640                   addqw #3,%d0
0818: e348                   lslw #1,%d0
081a: 41ed acca              lea %a5@(-21302),%a0
081e: 3230 0000              movew %a0@(0,%d0:w),%d1
0822: c3fc 0060              mulsw #96,%d1
0826: 206e 000c              moveal %fp@(12),%a0
082a: 3010                   movew %a0@,%d0
082c: 0640 005f              addiw #95,%d0
0830: e348                   lslw #1,%d0
0832: 41ed acca              lea %a5@(-21302),%a0
0836: 3430 0000              movew %a0@(0,%d0:w),%d2
083a: d242                   addw %d2,%d1
083c: 302e 0008              movew %fp@(8),%d0
0840: 43ed d63e              lea %a5@(-10690),%a1
0844: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0848: 206e 0010              moveal %fp@(16),%a0
084c: 3010                   movew %a0@,%d0
084e: 5640                   addqw #3,%d0
0850: e348                   lslw #1,%d0
0852: 41ed acca              lea %a5@(-21302),%a0
0856: 3230 0000              movew %a0@(0,%d0:w),%d1
085a: c3fc 0060              mulsw #96,%d1
085e: 206e 000c              moveal %fp@(12),%a0
0862: 3010                   movew %a0@,%d0
0864: d240                   addw %d0,%d1
0866: 302e 0008              movew %fp@(8),%d0
086a: 43ed d63e              lea %a5@(-10690),%a1
086e: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0872: 206e 0010              moveal %fp@(16),%a0
0876: 3010                   movew %a0@,%d0
0878: 5640                   addqw #3,%d0
087a: e348                   lslw #1,%d0
087c: 41ed acca              lea %a5@(-21302),%a0
0880: 3230 0000              movew %a0@(0,%d0:w),%d1
0884: c3fc 0060              mulsw #96,%d1
0888: 206e 000c              moveal %fp@(12),%a0
088c: 3010                   movew %a0@,%d0
088e: 5240                   addqw #1,%d0
0890: e348                   lslw #1,%d0
0892: 41ed acca              lea %a5@(-21302),%a0
0896: 3430 0000              movew %a0@(0,%d0:w),%d2
089a: d242                   addw %d2,%d1
089c: 302e 0008              movew %fp@(8),%d0
08a0: 43ed d63e              lea %a5@(-10690),%a1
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
08c8: 41ed acca              lea %a5@(-21302),%a0
08cc: 3430 1000              movew %a0@(0,%d1:w),%d2
08d0: d042                   addw %d2,%d0
08d2: 41ed d63e              lea %a5@(-10690),%a0
08d6: 4230 0000              clrb %a0@(0,%d0:w)
08da: 206e 0010              moveal %fp@(16),%a0
08de: 3010                   movew %a0@,%d0
08e0: 5240                   addqw #1,%d0
08e2: e348                   lslw #1,%d0
08e4: 41ed acca              lea %a5@(-21302),%a0
08e8: 3230 0000              movew %a0@(0,%d0:w),%d1
08ec: c3fc 0060              mulsw #96,%d1
08f0: 206e 000c              moveal %fp@(12),%a0
08f4: 3010                   movew %a0@,%d0
08f6: 5440                   addqw #2,%d0
08f8: e348                   lslw #1,%d0
08fa: 41ed acca              lea %a5@(-21302),%a0
08fe: 3430 0000              movew %a0@(0,%d0:w),%d2
0902: d242                   addw %d2,%d1
0904: 41ed d63e              lea %a5@(-10690),%a0
0908: 4230 1000              clrb %a0@(0,%d1:w)
090c: 206e 0010              moveal %fp@(16),%a0
0910: 3010                   movew %a0@,%d0
0912: 5440                   addqw #2,%d0
0914: e348                   lslw #1,%d0
0916: 41ed acca              lea %a5@(-21302),%a0
091a: 3230 0000              movew %a0@(0,%d0:w),%d1
091e: c3fc 0060              mulsw #96,%d1
0922: 206e 000c              moveal %fp@(12),%a0
0926: 3010                   movew %a0@,%d0
0928: 5440                   addqw #2,%d0
092a: e348                   lslw #1,%d0
092c: 41ed acca              lea %a5@(-21302),%a0
0930: 3430 0000              movew %a0@(0,%d0:w),%d2
0934: d242                   addw %d2,%d1
0936: 41ed d63e              lea %a5@(-10690),%a0
093a: 4230 1000              clrb %a0@(0,%d1:w)
093e: 206e 0010              moveal %fp@(16),%a0
0942: 3010                   movew %a0@,%d0
0944: 5440                   addqw #2,%d0
0946: e348                   lslw #1,%d0
0948: 41ed acca              lea %a5@(-21302),%a0
094c: 3230 0000              movew %a0@(0,%d0:w),%d1
0950: c3fc 0060              mulsw #96,%d1
0954: 206e 000c              moveal %fp@(12),%a0
0958: 3010                   movew %a0@,%d0
095a: d240                   addw %d0,%d1
095c: 41ed d63e              lea %a5@(-10690),%a0
0960: 4230 1000              clrb %a0@(0,%d1:w)
0964: 206e 0010              moveal %fp@(16),%a0
0968: 3010                   movew %a0@,%d0
096a: 5440                   addqw #2,%d0
096c: e348                   lslw #1,%d0
096e: 41ed acca              lea %a5@(-21302),%a0
0972: 3230 0000              movew %a0@(0,%d0:w),%d1
0976: c3fc 0060              mulsw #96,%d1
097a: 206e 000c              moveal %fp@(12),%a0
097e: 3010                   movew %a0@,%d0
0980: 5240                   addqw #1,%d0
0982: e348                   lslw #1,%d0
0984: 41ed acca              lea %a5@(-21302),%a0
0988: 3430 0000              movew %a0@(0,%d0:w),%d2
098c: d242                   addw %d2,%d1
098e: 41ed d63e              lea %a5@(-10690),%a0
0992: 4230 1000              clrb %a0@(0,%d1:w)
0996: 206e 0010              moveal %fp@(16),%a0
099a: 3010                   movew %a0@,%d0
099c: 5240                   addqw #1,%d0
099e: e348                   lslw #1,%d0
09a0: 41ed acca              lea %a5@(-21302),%a0
09a4: 3230 0000              movew %a0@(0,%d0:w),%d1
09a8: c3fc 0060              mulsw #96,%d1
09ac: 206e 000c              moveal %fp@(12),%a0
09b0: 3010                   movew %a0@,%d0
09b2: 0640 005f              addiw #95,%d0
09b6: e348                   lslw #1,%d0
09b8: 41ed acca              lea %a5@(-21302),%a0
09bc: 3430 0000              movew %a0@(0,%d0:w),%d2
09c0: d242                   addw %d2,%d1
09c2: 302e 0008              movew %fp@(8),%d0
09c6: 43ed d63e              lea %a5@(-10690),%a1
09ca: 1380 1000              moveb %d0,%a1@(0,%d1:w)
09ce: 206e 0010              moveal %fp@(16),%a0
09d2: 3010                   movew %a0@,%d0
09d4: c1fc 0060              mulsw #96,%d0
09d8: 206e 000c              moveal %fp@(12),%a0
09dc: 3210                   movew %a0@,%d1
09de: 0641 005f              addiw #95,%d1
09e2: e349                   lslw #1,%d1
09e4: 41ed acca              lea %a5@(-21302),%a0
09e8: 3430 1000              movew %a0@(0,%d1:w),%d2
09ec: d042                   addw %d2,%d0
09ee: 322e 0008              movew %fp@(8),%d1
09f2: 43ed d63e              lea %a5@(-10690),%a1
09f6: 1381 0000              moveb %d1,%a1@(0,%d0:w)
09fa: 206e 0010              moveal %fp@(16),%a0
09fe: 3010                   movew %a0@,%d0
0a00: 0640 005f              addiw #95,%d0
0a04: e348                   lslw #1,%d0
0a06: 41ed acca              lea %a5@(-21302),%a0
0a0a: 3230 0000              movew %a0@(0,%d0:w),%d1
0a0e: c3fc 0060              mulsw #96,%d1
0a12: 206e 000c              moveal %fp@(12),%a0
0a16: 3010                   movew %a0@,%d0
0a18: 0640 005f              addiw #95,%d0
0a1c: e348                   lslw #1,%d0
0a1e: 41ed acca              lea %a5@(-21302),%a0
0a22: 3430 0000              movew %a0@(0,%d0:w),%d2
0a26: d242                   addw %d2,%d1
0a28: 302e 0008              movew %fp@(8),%d0
0a2c: 43ed d63e              lea %a5@(-10690),%a1
0a30: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0a34: 206e 0010              moveal %fp@(16),%a0
0a38: 3010                   movew %a0@,%d0
0a3a: 0640 005f              addiw #95,%d0
0a3e: e348                   lslw #1,%d0
0a40: 41ed acca              lea %a5@(-21302),%a0
0a44: 3230 0000              movew %a0@(0,%d0:w),%d1
0a48: c3fc 0060              mulsw #96,%d1
0a4c: 206e 000c              moveal %fp@(12),%a0
0a50: 3010                   movew %a0@,%d0
0a52: d240                   addw %d0,%d1
0a54: 302e 0008              movew %fp@(8),%d0
0a58: 43ed d63e              lea %a5@(-10690),%a1
0a5c: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0a60: 206e 0010              moveal %fp@(16),%a0
0a64: 3010                   movew %a0@,%d0
0a66: 0640 005f              addiw #95,%d0
0a6a: e348                   lslw #1,%d0
0a6c: 41ed acca              lea %a5@(-21302),%a0
0a70: 3230 0000              movew %a0@(0,%d0:w),%d1
0a74: c3fc 0060              mulsw #96,%d1
0a78: 206e 000c              moveal %fp@(12),%a0
0a7c: 3010                   movew %a0@,%d0
0a7e: 5240                   addqw #1,%d0
0a80: e348                   lslw #1,%d0
0a82: 41ed acca              lea %a5@(-21302),%a0
0a86: 3430 0000              movew %a0@(0,%d0:w),%d2
0a8a: d242                   addw %d2,%d1
0a8c: 302e 0008              movew %fp@(8),%d0
0a90: 43ed d63e              lea %a5@(-10690),%a1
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
0ab6: 41ed d63e              lea %a5@(-10690),%a0
0aba: 4230 0000              clrb %a0@(0,%d0:w)
0abe: 206e 0010              moveal %fp@(16),%a0
0ac2: 3010                   movew %a0@,%d0
0ac4: 5240                   addqw #1,%d0
0ac6: e348                   lslw #1,%d0
0ac8: 41ed acca              lea %a5@(-21302),%a0
0acc: 3230 0000              movew %a0@(0,%d0:w),%d1
0ad0: c3fc 0060              mulsw #96,%d1
0ad4: 206e 000c              moveal %fp@(12),%a0
0ad8: 3010                   movew %a0@,%d0
0ada: d240                   addw %d0,%d1
0adc: 41ed d63e              lea %a5@(-10690),%a0
0ae0: 4230 1000              clrb %a0@(0,%d1:w)
0ae4: 206e 0010              moveal %fp@(16),%a0
0ae8: 3010                   movew %a0@,%d0
0aea: 5440                   addqw #2,%d0
0aec: e348                   lslw #1,%d0
0aee: 41ed acca              lea %a5@(-21302),%a0
0af2: 3230 0000              movew %a0@(0,%d0:w),%d1
0af6: c3fc 0060              mulsw #96,%d1
0afa: 206e 000c              moveal %fp@(12),%a0
0afe: 3010                   movew %a0@,%d0
0b00: d240                   addw %d0,%d1
0b02: 41ed d63e              lea %a5@(-10690),%a0
0b06: 4230 1000              clrb %a0@(0,%d1:w)
0b0a: 206e 0010              moveal %fp@(16),%a0
0b0e: 3010                   movew %a0@,%d0
0b10: 5440                   addqw #2,%d0
0b12: e348                   lslw #1,%d0
0b14: 41ed acca              lea %a5@(-21302),%a0
0b18: 3230 0000              movew %a0@(0,%d0:w),%d1
0b1c: c3fc 0060              mulsw #96,%d1
0b20: 206e 000c              moveal %fp@(12),%a0
0b24: 3010                   movew %a0@,%d0
0b26: 5240                   addqw #1,%d0
0b28: e348                   lslw #1,%d0
0b2a: 41ed acca              lea %a5@(-21302),%a0
0b2e: 3430 0000              movew %a0@(0,%d0:w),%d2
0b32: d242                   addw %d2,%d1
0b34: 41ed d63e              lea %a5@(-10690),%a0
0b38: 4230 1000              clrb %a0@(0,%d1:w)
0b3c: 206e 0010              moveal %fp@(16),%a0
0b40: 3010                   movew %a0@,%d0
0b42: 5440                   addqw #2,%d0
0b44: e348                   lslw #1,%d0
0b46: 41ed acca              lea %a5@(-21302),%a0
0b4a: 3230 0000              movew %a0@(0,%d0:w),%d1
0b4e: c3fc 0060              mulsw #96,%d1
0b52: 206e 000c              moveal %fp@(12),%a0
0b56: 3010                   movew %a0@,%d0
0b58: 5440                   addqw #2,%d0
0b5a: e348                   lslw #1,%d0
0b5c: 41ed acca              lea %a5@(-21302),%a0
0b60: 3430 0000              movew %a0@(0,%d0:w),%d2
0b64: d242                   addw %d2,%d1
0b66: 41ed d63e              lea %a5@(-10690),%a0
0b6a: 4230 1000              clrb %a0@(0,%d1:w)
0b6e: 206e 0010              moveal %fp@(16),%a0
0b72: 3010                   movew %a0@,%d0
0b74: 0640 005f              addiw #95,%d0
0b78: e348                   lslw #1,%d0
0b7a: 41ed acca              lea %a5@(-21302),%a0
0b7e: 3230 0000              movew %a0@(0,%d0:w),%d1
0b82: c3fc 0060              mulsw #96,%d1
0b86: 206e 000c              moveal %fp@(12),%a0
0b8a: 3010                   movew %a0@,%d0
0b8c: 5240                   addqw #1,%d0
0b8e: e348                   lslw #1,%d0
0b90: 41ed acca              lea %a5@(-21302),%a0
0b94: 3430 0000              movew %a0@(0,%d0:w),%d2
0b98: d242                   addw %d2,%d1
0b9a: 302e 0008              movew %fp@(8),%d0
0b9e: 43ed d63e              lea %a5@(-10690),%a1
0ba2: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0ba6: 206e 0010              moveal %fp@(16),%a0
0baa: 3010                   movew %a0@,%d0
0bac: 0640 005f              addiw #95,%d0
0bb0: e348                   lslw #1,%d0
0bb2: 41ed acca              lea %a5@(-21302),%a0
0bb6: 3230 0000              movew %a0@(0,%d0:w),%d1
0bba: c3fc 0060              mulsw #96,%d1
0bbe: 206e 000c              moveal %fp@(12),%a0
0bc2: 3010                   movew %a0@,%d0
0bc4: 5440                   addqw #2,%d0
0bc6: e348                   lslw #1,%d0
0bc8: 41ed acca              lea %a5@(-21302),%a0
0bcc: 3430 0000              movew %a0@(0,%d0:w),%d2
0bd0: d242                   addw %d2,%d1
0bd2: 302e 0008              movew %fp@(8),%d0
0bd6: 43ed d63e              lea %a5@(-10690),%a1
0bda: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0bde: 206e 0010              moveal %fp@(16),%a0
0be2: 3010                   movew %a0@,%d0
0be4: 0640 005f              addiw #95,%d0
0be8: e348                   lslw #1,%d0
0bea: 41ed acca              lea %a5@(-21302),%a0
0bee: 3230 0000              movew %a0@(0,%d0:w),%d1
0bf2: c3fc 0060              mulsw #96,%d1
0bf6: 206e 000c              moveal %fp@(12),%a0
0bfa: 3010                   movew %a0@,%d0
0bfc: 5640                   addqw #3,%d0
0bfe: e348                   lslw #1,%d0
0c00: 41ed acca              lea %a5@(-21302),%a0
0c04: 3430 0000              movew %a0@(0,%d0:w),%d2
0c08: d242                   addw %d2,%d1
0c0a: 302e 0008              movew %fp@(8),%d0
0c0e: 43ed d63e              lea %a5@(-10690),%a1
0c12: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0c16: 206e 0010              moveal %fp@(16),%a0
0c1a: 3010                   movew %a0@,%d0
0c1c: c1fc 0060              mulsw #96,%d0
0c20: 206e 000c              moveal %fp@(12),%a0
0c24: 3210                   movew %a0@,%d1
0c26: 5641                   addqw #3,%d1
0c28: e349                   lslw #1,%d1
0c2a: 41ed acca              lea %a5@(-21302),%a0
0c2e: 3430 1000              movew %a0@(0,%d1:w),%d2
0c32: d042                   addw %d2,%d0
0c34: 322e 0008              movew %fp@(8),%d1
0c38: 43ed d63e              lea %a5@(-10690),%a1
0c3c: 1381 0000              moveb %d1,%a1@(0,%d0:w)
0c40: 206e 0010              moveal %fp@(16),%a0
0c44: 3010                   movew %a0@,%d0
0c46: 5240                   addqw #1,%d0
0c48: e348                   lslw #1,%d0
0c4a: 41ed acca              lea %a5@(-21302),%a0
0c4e: 3230 0000              movew %a0@(0,%d0:w),%d1
0c52: c3fc 0060              mulsw #96,%d1
0c56: 206e 000c              moveal %fp@(12),%a0
0c5a: 3010                   movew %a0@,%d0
0c5c: 5640                   addqw #3,%d0
0c5e: e348                   lslw #1,%d0
0c60: 41ed acca              lea %a5@(-21302),%a0
0c64: 3430 0000              movew %a0@(0,%d0:w),%d2
0c68: d242                   addw %d2,%d1
0c6a: 302e 0008              movew %fp@(8),%d0
0c6e: 43ed d63e              lea %a5@(-10690),%a1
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
0c94: 41ed d63e              lea %a5@(-10690),%a0
0c98: 4230 0000              clrb %a0@(0,%d0:w)
0c9c: 206e 0010              moveal %fp@(16),%a0
0ca0: 3010                   movew %a0@,%d0
0ca2: 5240                   addqw #1,%d0
0ca4: e348                   lslw #1,%d0
0ca6: 41ed acca              lea %a5@(-21302),%a0
0caa: 3230 0000              movew %a0@(0,%d0:w),%d1
0cae: c3fc 0060              mulsw #96,%d1
0cb2: 206e 000c              moveal %fp@(12),%a0
0cb6: 3010                   movew %a0@,%d0
0cb8: d240                   addw %d0,%d1
0cba: 41ed d63e              lea %a5@(-10690),%a0
0cbe: 4230 1000              clrb %a0@(0,%d1:w)
0cc2: 206e 0010              moveal %fp@(16),%a0
0cc6: 3010                   movew %a0@,%d0
0cc8: 5440                   addqw #2,%d0
0cca: e348                   lslw #1,%d0
0ccc: 41ed acca              lea %a5@(-21302),%a0
0cd0: 3230 0000              movew %a0@(0,%d0:w),%d1
0cd4: c3fc 0060              mulsw #96,%d1
0cd8: 206e 000c              moveal %fp@(12),%a0
0cdc: 3010                   movew %a0@,%d0
0cde: d240                   addw %d0,%d1
0ce0: 41ed d63e              lea %a5@(-10690),%a0
0ce4: 4230 1000              clrb %a0@(0,%d1:w)
0ce8: 206e 0010              moveal %fp@(16),%a0
0cec: 3010                   movew %a0@,%d0
0cee: c1fc 0060              mulsw #96,%d0
0cf2: 206e 000c              moveal %fp@(12),%a0
0cf6: 3210                   movew %a0@,%d1
0cf8: 5241                   addqw #1,%d1
0cfa: e349                   lslw #1,%d1
0cfc: 41ed acca              lea %a5@(-21302),%a0
0d00: 3430 1000              movew %a0@(0,%d1:w),%d2
0d04: d042                   addw %d2,%d0
0d06: 41ed d63e              lea %a5@(-10690),%a0
0d0a: 4230 0000              clrb %a0@(0,%d0:w)
0d0e: 206e 0010              moveal %fp@(16),%a0
0d12: 3010                   movew %a0@,%d0
0d14: c1fc 0060              mulsw #96,%d0
0d18: 206e 000c              moveal %fp@(12),%a0
0d1c: 3210                   movew %a0@,%d1
0d1e: 5441                   addqw #2,%d1
0d20: e349                   lslw #1,%d1
0d22: 41ed acca              lea %a5@(-21302),%a0
0d26: 3430 1000              movew %a0@(0,%d1:w),%d2
0d2a: d042                   addw %d2,%d0
0d2c: 41ed d63e              lea %a5@(-10690),%a0
0d30: 4230 0000              clrb %a0@(0,%d0:w)
0d34: 206e 0010              moveal %fp@(16),%a0
0d38: 3010                   movew %a0@,%d0
0d3a: 5640                   addqw #3,%d0
0d3c: e348                   lslw #1,%d0
0d3e: 41ed acca              lea %a5@(-21302),%a0
0d42: 3230 0000              movew %a0@(0,%d0:w),%d1
0d46: c3fc 0060              mulsw #96,%d1
0d4a: 206e 000c              moveal %fp@(12),%a0
0d4e: 3010                   movew %a0@,%d0
0d50: 5640                   addqw #3,%d0
0d52: e348                   lslw #1,%d0
0d54: 41ed acca              lea %a5@(-21302),%a0
0d58: 3430 0000              movew %a0@(0,%d0:w),%d2
0d5c: d242                   addw %d2,%d1
0d5e: 302e 0008              movew %fp@(8),%d0
0d62: 43ed d63e              lea %a5@(-10690),%a1
0d66: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0d6a: 206e 0010              moveal %fp@(16),%a0
0d6e: 3010                   movew %a0@,%d0
0d70: 5440                   addqw #2,%d0
0d72: e348                   lslw #1,%d0
0d74: 41ed acca              lea %a5@(-21302),%a0
0d78: 3230 0000              movew %a0@(0,%d0:w),%d1
0d7c: c3fc 0060              mulsw #96,%d1
0d80: 206e 000c              moveal %fp@(12),%a0
0d84: 3010                   movew %a0@,%d0
0d86: 5640                   addqw #3,%d0
0d88: e348                   lslw #1,%d0
0d8a: 41ed acca              lea %a5@(-21302),%a0
0d8e: 3430 0000              movew %a0@(0,%d0:w),%d2
0d92: d242                   addw %d2,%d1
0d94: 302e 0008              movew %fp@(8),%d0
0d98: 43ed d63e              lea %a5@(-10690),%a1
0d9c: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0da0: 206e 0010              moveal %fp@(16),%a0
0da4: 3010                   movew %a0@,%d0
0da6: 5240                   addqw #1,%d0
0da8: e348                   lslw #1,%d0
0daa: 41ed acca              lea %a5@(-21302),%a0
0dae: 3230 0000              movew %a0@(0,%d0:w),%d1
0db2: c3fc 0060              mulsw #96,%d1
0db6: 206e 000c              moveal %fp@(12),%a0
0dba: 3010                   movew %a0@,%d0
0dbc: 5640                   addqw #3,%d0
0dbe: e348                   lslw #1,%d0
0dc0: 41ed acca              lea %a5@(-21302),%a0
0dc4: 3430 0000              movew %a0@(0,%d0:w),%d2
0dc8: d242                   addw %d2,%d1
0dca: 302e 0008              movew %fp@(8),%d0
0dce: 43ed d63e              lea %a5@(-10690),%a1
0dd2: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0dd6: 206e 0010              moveal %fp@(16),%a0
0dda: 3010                   movew %a0@,%d0
0ddc: 5640                   addqw #3,%d0
0dde: e348                   lslw #1,%d0
0de0: 41ed acca              lea %a5@(-21302),%a0
0de4: 3230 0000              movew %a0@(0,%d0:w),%d1
0de8: c3fc 0060              mulsw #96,%d1
0dec: 206e 000c              moveal %fp@(12),%a0
0df0: 3010                   movew %a0@,%d0
0df2: 5440                   addqw #2,%d0
0df4: e348                   lslw #1,%d0
0df6: 41ed acca              lea %a5@(-21302),%a0
0dfa: 3430 0000              movew %a0@(0,%d0:w),%d2
0dfe: d242                   addw %d2,%d1
0e00: 302e 0008              movew %fp@(8),%d0
0e04: 43ed d63e              lea %a5@(-10690),%a1
0e08: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0e0c: 206e 0010              moveal %fp@(16),%a0
0e10: 3010                   movew %a0@,%d0
0e12: 5640                   addqw #3,%d0
0e14: e348                   lslw #1,%d0
0e16: 41ed acca              lea %a5@(-21302),%a0
0e1a: 3230 0000              movew %a0@(0,%d0:w),%d1
0e1e: c3fc 0060              mulsw #96,%d1
0e22: 206e 000c              moveal %fp@(12),%a0
0e26: 3010                   movew %a0@,%d0
0e28: 5240                   addqw #1,%d0
0e2a: e348                   lslw #1,%d0
0e2c: 41ed acca              lea %a5@(-21302),%a0
0e30: 3430 0000              movew %a0@(0,%d0:w),%d2
0e34: d242                   addw %d2,%d1
0e36: 302e 0008              movew %fp@(8),%d0
0e3a: 43ed d63e              lea %a5@(-10690),%a1
0e3e: 1380 1000              moveb %d0,%a1@(0,%d1:w)
0e42: 102e 000a              moveb %fp@(10),%d0
0e46: 4880                   extw %d0
0e48: e548                   lslw #2,%d0
0e4a: 206e 000c              moveal %fp@(12),%a0
0e4e: 3210                   movew %a0@,%d1
0e50: 41ed b004              lea %a5@(-20476),%a0
0e54: d270 0000              addw %a0@(0,%d0:w),%d1
0e58: e349                   lslw #1,%d1
0e5a: 41ed acca              lea %a5@(-21302),%a0
0e5e: 226e 000c              moveal %fp@(12),%a1
0e62: 32b0 1000              movew %a0@(0,%d1:w),%a1@
0e66: 102e 000a              moveb %fp@(10),%d0
0e6a: 4880                   extw %d0
0e6c: e548                   lslw #2,%d0
0e6e: 206e 0010              moveal %fp@(16),%a0
0e72: 3210                   movew %a0@,%d1
0e74: 41ed b006              lea %a5@(-20474),%a0
0e78: d270 0000              addw %a0@(0,%d0:w),%d1
0e7c: e349                   lslw #1,%d1
0e7e: 41ed acca              lea %a5@(-21302),%a0
0e82: 226e 0010              moveal %fp@(16),%a1
0e86: 32b0 1000              movew %a0@(0,%d1:w),%a1@
0e8a: 4e5e                   unlk %fp
0e8c: 205f                   moveal %sp@+,%a0
0e8e: 4fef 000c              lea %sp@(12),%sp
0e92: 4ed0                   jmp %a0@
0e94: 0000 0000              orib #0,%d0

; ===== entry JT[144] A5+1186 =====
0e98: 4e56 ffdc              linkw %fp,#-36
0e9c: 302e 000a              movew %fp@(10),%d0
0ea0: c1fc 0026              mulsw #38,%d0
0ea4: 41ed a4f0              lea %a5@(-23312),%a0
0ea8: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0eac: 302e 000a              movew %fp@(10),%d0
0eb0: c1fc 0026              mulsw #38,%d0
0eb4: 41ed a4ee              lea %a5@(-23314),%a0
0eb8: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0ebc: 4267                   clrw %sp@-
0ebe: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
0ec2: 302e 000a              movew %fp@(10),%d0
0ec6: c1fc 0026              mulsw #38,%d0
0eca: 41ed a4f0              lea %a5@(-23312),%a0
0ece: 3230 0000              movew %a0@(0,%d0:w),%d1
0ed2: e349                   lslw #1,%d1
0ed4: 41ed ae4c              lea %a5@(-20916),%a0
0ed8: 3030 1000              movew %a0@(0,%d1:w),%d0
0edc: e348                   lslw #1,%d0
0ede: 41ed af0c              lea %a5@(-20724),%a0
0ee2: 3d70 0000 fffe         movew %a0@(0,%d0:w),%fp@(-2)
0ee8: 302e 000a              movew %fp@(10),%d0
0eec: c1fc 0026              mulsw #38,%d0
0ef0: 41ed a4ee              lea %a5@(-23314),%a0
0ef4: 3230 0000              movew %a0@(0,%d0:w),%d1
0ef8: e349                   lslw #1,%d1
0efa: 41ed ae4c              lea %a5@(-20916),%a0
0efe: 3030 1000              movew %a0@(0,%d1:w),%d0
0f02: e348                   lslw #1,%d0
0f04: 41ed af0c              lea %a5@(-20724),%a0
0f08: 3d70 0000 fffc         movew %a0@(0,%d0:w),%fp@(-4)
0f0e: 302e 000a              movew %fp@(10),%d0
0f12: c1fc 0026              mulsw #38,%d0
0f16: 41ed a4f0              lea %a5@(-23312),%a0
0f1a: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0f1e: 302e 000a              movew %fp@(10),%d0
0f22: c1fc 0026              mulsw #38,%d0
0f26: 41ed a4ee              lea %a5@(-23314),%a0
0f2a: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
0f2e: 4ead 024a              jsr %a5@(586)   ; JT[69] -> CODE6:0374
0f32: 302e 000a              movew %fp@(10),%d0
0f36: c1fc 0026              mulsw #38,%d0
0f3a: 41ed a4ee              lea %a5@(-23314),%a0
0f3e: 4870 0000              pea %a0@(0,%d0:w)
0f42: 3f2e fffe              movew %fp@(-2),%sp@-
0f46: 3f2e fffc              movew %fp@(-4),%sp@-
0f4a: a880                   TRAP _SetPt
0f4c: 302e fffe              movew %fp@(-2),%d0
0f50: c1fc 0060              mulsw #96,%d0
0f54: 322e fffc              movew %fp@(-4),%d1
0f58: d041                   addw %d1,%d0
0f5a: 7200                   moveq #0,%d1
0f5c: 41ed d63e              lea %a5@(-10690),%a0
0f60: 1230 0000              moveb %a0@(0,%d0:w),%d1
0f64: 3f01                   movew %d1,%sp@-
0f66: 486e ffdc              pea %fp@(-36)
0f6a: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
0f6e: 486e ffdc              pea %fp@(-36)
0f72: 3f3c 0020              movew #32,%sp@-
0f76: 3f3c 00e0              movew #224,%sp@-
0f7a: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
0f7e: 486e ffdc              pea %fp@(-36)
0f82: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
0f86: 6700 0020              beqw 0xfa8
0f8a: 302e fffe              movew %fp@(-2),%d0
0f8e: c1fc 0060              mulsw #96,%d0
0f92: 322e fffc              movew %fp@(-4),%d1
0f96: d041                   addw %d1,%d0
0f98: 7200                   moveq #0,%d1
0f9a: 41ed d63e              lea %a5@(-10690),%a0
0f9e: 1230 0000              moveb %a0@(0,%d0:w),%d1
0fa2: 3f01                   movew %d1,%sp@-
0fa4: 4ead 046a              jsr %a5@(1130)   ; JT[137] -> CODE8:185c
0fa8: 302e fffe              movew %fp@(-2),%d0
0fac: 5440                   addqw #2,%d0
0fae: e348                   lslw #1,%d0
0fb0: 41ed acca              lea %a5@(-21302),%a0
0fb4: 3230 0000              movew %a0@(0,%d0:w),%d1
0fb8: c3fc 0060              mulsw #96,%d1
0fbc: 302e fffc              movew %fp@(-4),%d0
0fc0: d240                   addw %d0,%d1
0fc2: 7000                   moveq #0,%d0
0fc4: 41ed d63e              lea %a5@(-10690),%a0
0fc8: 1030 1000              moveb %a0@(0,%d1:w),%d0
0fcc: 3f00                   movew %d0,%sp@-
0fce: 486e ffdc              pea %fp@(-36)
0fd2: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
0fd6: 486e ffdc              pea %fp@(-36)
0fda: 3f3c 0020              movew #32,%sp@-
0fde: 3f3c 00e0              movew #224,%sp@-
0fe2: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
0fe6: 486e ffdc              pea %fp@(-36)
0fea: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
0fee: 6700 002c              beqw 0x101c
0ff2: 302e fffe              movew %fp@(-2),%d0
0ff6: 5440                   addqw #2,%d0
0ff8: e348                   lslw #1,%d0
0ffa: 41ed acca              lea %a5@(-21302),%a0
0ffe: 3230 0000              movew %a0@(0,%d0:w),%d1
1002: c3fc 0060              mulsw #96,%d1
1006: 302e fffc              movew %fp@(-4),%d0
100a: d240                   addw %d0,%d1
100c: 7000                   moveq #0,%d0
100e: 41ed d63e              lea %a5@(-10690),%a0
1012: 1030 1000              moveb %a0@(0,%d1:w),%d0
1016: 3f00                   movew %d0,%sp@-
1018: 4ead 046a              jsr %a5@(1130)   ; JT[137] -> CODE8:185c
101c: 302e fffe              movew %fp@(-2),%d0
1020: c1fc 0060              mulsw #96,%d0
1024: 322e fffc              movew %fp@(-4),%d1
1028: 5441                   addqw #2,%d1
102a: e349                   lslw #1,%d1
102c: 41ed acca              lea %a5@(-21302),%a0
1030: 3430 1000              movew %a0@(0,%d1:w),%d2
1034: d042                   addw %d2,%d0
1036: 7200                   moveq #0,%d1
1038: 41ed d63e              lea %a5@(-10690),%a0
103c: 1230 0000              moveb %a0@(0,%d0:w),%d1
1040: 3f01                   movew %d1,%sp@-
1042: 486e ffdc              pea %fp@(-36)
1046: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
104a: 486e ffdc              pea %fp@(-36)
104e: 3f3c 0020              movew #32,%sp@-
1052: 3f3c 00e0              movew #224,%sp@-
1056: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
105a: 486e ffdc              pea %fp@(-36)
105e: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
1062: 6700 002c              beqw 0x1090
1066: 302e fffe              movew %fp@(-2),%d0
106a: c1fc 0060              mulsw #96,%d0
106e: 322e fffc              movew %fp@(-4),%d1
1072: 5441                   addqw #2,%d1
1074: e349                   lslw #1,%d1
1076: 41ed acca              lea %a5@(-21302),%a0
107a: 3430 1000              movew %a0@(0,%d1:w),%d2
107e: d042                   addw %d2,%d0
1080: 7200                   moveq #0,%d1
1082: 41ed d63e              lea %a5@(-10690),%a0
1086: 1230 0000              moveb %a0@(0,%d0:w),%d1
108a: 3f01                   movew %d1,%sp@-
108c: 4ead 046a              jsr %a5@(1130)   ; JT[137] -> CODE8:185c
1090: 302e fffe              movew %fp@(-2),%d0
1094: 5440                   addqw #2,%d0
1096: e348                   lslw #1,%d0
1098: 41ed acca              lea %a5@(-21302),%a0
109c: 3230 0000              movew %a0@(0,%d0:w),%d1
10a0: c3fc 0060              mulsw #96,%d1
10a4: 302e fffc              movew %fp@(-4),%d0
10a8: 5440                   addqw #2,%d0
10aa: e348                   lslw #1,%d0
10ac: 41ed acca              lea %a5@(-21302),%a0
10b0: 3430 0000              movew %a0@(0,%d0:w),%d2
10b4: d242                   addw %d2,%d1
10b6: 7000                   moveq #0,%d0
10b8: 41ed d63e              lea %a5@(-10690),%a0
10bc: 1030 1000              moveb %a0@(0,%d1:w),%d0
10c0: 3f00                   movew %d0,%sp@-
10c2: 486e ffdc              pea %fp@(-36)
10c6: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
10ca: 486e ffdc              pea %fp@(-36)
10ce: 3f3c 0020              movew #32,%sp@-
10d2: 3f3c 00e0              movew #224,%sp@-
10d6: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
10da: 486e ffdc              pea %fp@(-36)
10de: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
10e2: 6700 0038              beqw 0x111c
10e6: 302e fffe              movew %fp@(-2),%d0
10ea: 5440                   addqw #2,%d0
10ec: e348                   lslw #1,%d0
10ee: 41ed acca              lea %a5@(-21302),%a0
10f2: 3230 0000              movew %a0@(0,%d0:w),%d1
10f6: c3fc 0060              mulsw #96,%d1
10fa: 302e fffc              movew %fp@(-4),%d0
10fe: 5440                   addqw #2,%d0
1100: e348                   lslw #1,%d0
1102: 41ed acca              lea %a5@(-21302),%a0
1106: 3430 0000              movew %a0@(0,%d0:w),%d2
110a: d242                   addw %d2,%d1
110c: 7000                   moveq #0,%d0
110e: 41ed d63e              lea %a5@(-10690),%a0
1112: 1030 1000              moveb %a0@(0,%d1:w),%d0
1116: 3f00                   movew %d0,%sp@-
1118: 4ead 046a              jsr %a5@(1130)   ; JT[137] -> CODE8:185c
111c: 3f2e fffe              movew %fp@(-2),%sp@-
1120: 3f2e fffc              movew %fp@(-4),%sp@-
1124: 3f2e 0008              movew %fp@(8),%sp@-
1128: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
112c: 4e5e                   unlk %fp
112e: 2e9f                   movel %sp@+,%sp@
1130: 4e75                   rts

; ===== entry JT[130] A5+1074 =====
1132: 4e56 fffe              linkw %fp,#-2
1136: 48e7 0020              moveml %a2,%sp@-
113a: 302e 0008              movew %fp@(8),%d0
113e: c1fc 0026              mulsw #38,%d0
1142: 45ed a4d4              lea %a5@(-23340),%a2
1146: 45f2 0000              lea %a2@(0,%d0:w),%a2
114a: 3f3c 000c              movew #12,%sp@-
114e: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
1152: 42aa 001e              clrl %a2@(30)
1156: 4ead 0272              jsr %a5@(626)   ; JT[74] -> CODE6:13a6
115a: 422a 0003              clrb %a2@(3)
115e: 0c6e 0001 0008         cmpiw #1,%fp@(8)
1164: 6600 001c              bnew 0x1182
1168: 422d a303              clrb %a5@(-23805)
116c: 3b7c ffff a2f6         movew #-1,%a5@(-23818)
1172: 4a2d a1e6              tstb %a5@(-24090)
1176: 6600 0006              bnew 0x117e
117a: 422d a1e4              clrb %a5@(-24092)
117e: 6000 0018              braw 0x1198
1182: 422d a302              clrb %a5@(-23806)
1186: 3b7c ffff a2f4         movew #-1,%a5@(-23820)
118c: 4a2d a1e5              tstb %a5@(-24091)
1190: 6600 0006              bnew 0x1198
1194: 422d a1e4              clrb %a5@(-24092)
1198: 7003                   moveq #3,%d0
119a: 906e 0008              subw %fp@(8),%d0
119e: c1fc 0026              mulsw #38,%d0
11a2: 41ed a4d7              lea %a5@(-23337),%a0
11a6: 4a30 0000              tstb %a0@(0,%d0:w)
11aa: 6700 0018              beqw 0x11c4
11ae: 7003                   moveq #3,%d0
11b0: 906e 0008              subw %fp@(8),%d0
11b4: 3f00                   movew %d0,%sp@-
11b6: 303c 0100              movew #256,%d0
11ba: 906e 0008              subw %fp@(8),%d0
11be: 3f00                   movew %d0,%sp@-
11c0: 4ead 04a2              jsr %a5@(1186)   ; JT[144] -> CODE8:0e98
11c4: 4a6a 0016              tstw %a2@(22)
11c8: 6f00 0012              blew 0x11dc
11cc: 3f2e 0008              movew %fp@(8),%sp@-
11d0: 3f3c 0007              movew #7,%sp@-
11d4: 4ead 04a2              jsr %a5@(1186)   ; JT[144] -> CODE8:0e98
11d8: 6000 000e              braw 0x11e8
11dc: 3f2e 0008              movew %fp@(8),%sp@-
11e0: 3f3c 0013              movew #19,%sp@-
11e4: 4ead 04a2              jsr %a5@(1186)   ; JT[144] -> CODE8:0e98
11e8: 4a2d a4fd              tstb %a5@(-23299)
11ec: 57c0                   seq %d0
11ee: 4400                   negb %d0
11f0: 4a2d a523              tstb %a5@(-23261)
11f4: 57c1                   seq %d1
11f6: 4401                   negb %d1
11f8: c001                   andb %d1,%d0
11fa: 6700 0036              beqw 0x1232
11fe: 1b7c 0001 abfb         moveb #1,%a5@(-21509)
1204: 598f                   subql #4,%sp
1206: 3f3c 0002              movew #2,%sp@-
120a: a949                   TRAP _GetMHandle
120c: 3f3c 0001              movew #1,%sp@-
1210: a93a                   TRAP _DisableItem
1212: 598f                   subql #4,%sp
1214: 3f3c 0002              movew #2,%sp@-
1218: a949                   TRAP _GetMHandle
121a: 3f3c 0002              movew #2,%sp@-
121e: a93a                   TRAP _DisableItem
1220: 598f                   subql #4,%sp
1222: 3f3c 0002              movew #2,%sp@-
1226: a949                   TRAP _GetMHandle
1228: 3f3c 0006              movew #6,%sp@-
122c: a93a                   TRAP _DisableItem
122e: 6000 0022              braw 0x1252
1232: 598f                   subql #4,%sp
1234: 3f3c 0002              movew #2,%sp@-
1238: a949                   TRAP _GetMHandle
123a: 3f3c 0002              movew #2,%sp@-
123e: a939                   TRAP _EnableItem
1240: 102d a303              moveb %a5@(-23805),%d0
1244: 802d a302              orb %a5@(-23806),%d0
1248: 6600 0008              bnew 0x1252
124c: 1b7c 0004 abfb         moveb #4,%a5@(-21509)
1252: 4cdf 0400              moveml %sp@+,%a2
1256: 4e5e                   unlk %fp
1258: 205f                   moveal %sp@+,%a0
125a: 548f                   addql #2,%sp
125c: 4ed0                   jmp %a0@

; ===== entry JT[131] A5+1082 =====
125e: 4e56 0000              linkw %fp,#0
1262: 48e7 1020              moveml %d3/%a2,%sp@-
1266: 0c6e 0001 000a         cmpiw #1,%fp@(10)
126c: 5ec0                   sgt %d0
126e: 4400                   negb %d0
1270: 558f                   subql #2,%sp
1272: 2600                   movel %d0,%d3
1274: a861                   TRAP _Random
1276: 301f                   movew %sp@+,%d0
1278: 0240 0007              andiw #7,%d0
127c: 4a40                   tstw %d0
127e: 57c0                   seq %d0
1280: 4400                   negb %d0
1282: c600                   andb %d0,%d3
1284: 6700 0032              beqw 0x12b8
1288: 302e 000c              movew %fp@(12),%d0
128c: e348                   lslw #1,%d0
128e: 41ed af0c              lea %a5@(-20724),%a0
1292: 3230 0000              movew %a0@(0,%d0:w),%d1
1296: 0641 000f              addiw #15,%d1
129a: 558f                   subql #2,%sp
129c: 2601                   movel %d1,%d3
129e: a861                   TRAP _Random
12a0: 301f                   movew %sp@+,%d0
12a2: 4a40                   tstw %d0
12a4: 6a02                   bpls 0x12a8
12a6: 4440                   negw %d0
12a8: 48c0                   extl %d0
12aa: 81fc 0002              divsw #2,%d0
12ae: 4840                   swap %d0
12b0: d640                   addw %d0,%d3
12b2: 3f03                   movew %d3,%sp@-
12b4: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
12b8: 302e 000c              movew %fp@(12),%d0
12bc: c1fc 0026              mulsw #38,%d0
12c0: 45ed a4d4              lea %a5@(-23340),%a2
12c4: 45f2 0000              lea %a2@(0,%d0:w),%a2
12c8: 302a 000a              movew %a2@(10),%d0
12cc: c1ee 0008              mulsw %fp@(8),%d0
12d0: 322e 000a              movew %fp@(10),%d1
12d4: 9240                   subw %d0,%d1
12d6: 3d41 000a              movew %d1,%fp@(10)
12da: 4a6e 000a              tstw %fp@(10)
12de: 6c00 0006              bgew 0x12e6
12e2: 6000 006e              braw 0x1352
12e6: 302e 000a              movew %fp@(10),%d0
12ea: 48c0                   extl %d0
12ec: b0aa 001e              cmpl %a2@(30),%d0
12f0: 6f00 000a              blew 0x12fc
12f4: 42aa 001e              clrl %a2@(30)
12f8: 6000 0012              braw 0x130c
12fc: 302e 000a              movew %fp@(10),%d0
1300: 48c0                   extl %d0
1302: 222a 001e              movel %a2@(30),%d1
1306: 9280                   subl %d0,%d1
1308: 2541 001e              movel %d1,%a2@(30)
130c: 0caa 0000 0190         cmpil #400,%a2@(30)  [+001e]
1314: 5dc0                   slt %d0
1316: 4400                   negb %d0
1318: 322e 000a              movew %fp@(10),%d1
131c: 48c1                   extl %d1
131e: d2aa 001e              addl %a2@(30),%d1
1322: 0c81 0000 018f         cmpil #399,%d1
1328: 5ec1                   sgt %d1
132a: 4401                   negb %d1
132c: c001                   andb %d1,%d0
132e: 6700 0022              beqw 0x1352
1332: 3f2e 000c              movew %fp@(12),%sp@-
1336: 558f                   subql #2,%sp
1338: a861                   TRAP _Random
133a: 301f                   movew %sp@+,%d0
133c: 4a40                   tstw %d0
133e: 6a02                   bpls 0x1342
1340: 4440                   negw %d0
1342: 48c0                   extl %d0
1344: 81fc 0003              divsw #3,%d0
1348: 4840                   swap %d0
134a: 5440                   addqw #2,%d0
134c: 3f00                   movew %d0,%sp@-
134e: 4ead 0492              jsr %a5@(1170)   ; JT[142] -> CODE8:19fe
1352: 4cdf 0408              moveml %sp@+,%d3/%a2
1356: 4e5e                   unlk %fp
1358: 205f                   moveal %sp@+,%a0
135a: 5c8f                   addql #6,%sp
135c: 4ed0                   jmp %a0@

; ===== entry JT[132] A5+1090 =====
135e: 4e56 fffe              linkw %fp,#-2
1362: 48e7 0020              moveml %a2,%sp@-
1366: 2f07                   movel %d7,%sp@-
1368: 7003                   moveq #3,%d0
136a: 7e10                   moveq #16,%d7
136c: 9e40                   subw %d0,%d7
136e: 6d00 0058              bltw 0x13c8
1372: 3d40 fffe              movew %d0,%fp@(-2)
1376: 302e fffe              movew %fp@(-2),%d0
137a: c1fc 000c              mulsw #12,%d0
137e: 41ed b02c              lea %a5@(-20436),%a0
1382: 4a30 0000              tstb %a0@(0,%d0:w)
1386: 6600 0038              bnew 0x13c0
138a: 302e fffe              movew %fp@(-2),%d0
138e: c1fc 000c              mulsw #12,%d0
1392: 45ed b02c              lea %a5@(-20436),%a2
1396: 45f2 0000              lea %a2@(0,%d0:w),%a2
139a: 14ae 000e              moveb %fp@(14),%a2@
139e: 486a 0006              pea %a2@(6)
13a2: 3f2e 0012              movew %fp@(18),%sp@-
13a6: 3f2e 0010              movew %fp@(16),%sp@-
13aa: a880                   TRAP _SetPt
13ac: 156e 000c 000a         moveb %fp@(12),%a2@(10)
13b2: 422a 000b              clrb %a2@(11)
13b6: 256e 0008 0002         movel %fp@(8),%a2@(2)
13bc: 6000 0010              braw 0x13ce
13c0: 526e fffe              addqw #1,%fp@(-2)
13c4: 51cf ffb0              dbf %d7,0x1376
13c8: 2e1f                   movel %sp@+,%d7
13ca: 6000 0008              braw 0x13d4
13ce: 2e1f                   movel %sp@+,%d7
13d0: 6000 fff8              braw 0x13ca
13d4: 4cdf 0400              moveml %sp@+,%a2
13d8: 4e5e                   unlk %fp
13da: 205f                   moveal %sp@+,%a0
13dc: 4fef 000c              lea %sp@(12),%sp
13e0: 4ed0                   jmp %a0@
13e2: 0000 0000              orib #0,%d0

; ===== entry JT[133] A5+1098 =====
13e6: 4e56 fffc              linkw %fp,#-4
13ea: 302e 000a              movew %fp@(10),%d0
13ee: 906d ac04              subw %a5@(-21500),%d0
13f2: e348                   lslw #1,%d0
13f4: 41ed acca              lea %a5@(-21302),%a0
13f8: 3d70 0000 fffe         movew %a0@(0,%d0:w),%fp@(-2)
13fe: 302e 0008              movew %fp@(8),%d0
1402: 906d ac02              subw %a5@(-21502),%d0
1406: e348                   lslw #1,%d0
1408: 41ed acca              lea %a5@(-21302),%a0
140c: 3d70 0000 fffc         movew %a0@(0,%d0:w),%fp@(-4)
1412: 0c6e 002a fffe         cmpiw #42,%fp@(-2)
1418: 5dc0                   slt %d0
141a: 4400                   negb %d0
141c: 0c6e 002a fffc         cmpiw #42,%fp@(-4)
1422: 5dc1                   slt %d1
1424: 4401                   negb %d1
1426: c001                   andb %d1,%d0
1428: 1d40 000c              moveb %d0,%fp@(12)
142c: 4e5e                   unlk %fp
142e: 2e9f                   movel %sp@+,%sp@
1430: 4e75                   rts
1432: 0000 0000              orib #0,%d0

; ===== entry JT[145] A5+1194 =====
1436: 4e56 0000              linkw %fp,#0
143a: 0c6e 00fd 000a         cmpiw #253,%fp@(10)
1440: 6f00 000c              blew 0x144e
1444: 3d6e 000a 000c         movew %fp@(10),%fp@(12)
144a: 6000 0056              braw 0x14a2
144e: 0c6e 00fd 0008         cmpiw #253,%fp@(8)
1454: 6f00 000c              blew 0x1462
1458: 3d6e 0008 000c         movew %fp@(8),%fp@(12)
145e: 6000 0042              braw 0x14a2
1462: 4a6e 0008              tstw %fp@(8)
1466: 6600 000c              bnew 0x1474
146a: 3d6e 000a 000c         movew %fp@(10),%fp@(12)
1470: 6000 0030              braw 0x14a2
1474: 4a6e 000a              tstw %fp@(10)
1478: 6600 000c              bnew 0x1486
147c: 3d6e 0008 000c         movew %fp@(8),%fp@(12)
1482: 6000 001e              braw 0x14a2
1486: 302e 000a              movew %fp@(10),%d0
148a: b06e 0008              cmpw %fp@(8),%d0
148e: 6c00 000c              bgew 0x149c
1492: 3d6e 000a 000c         movew %fp@(10),%fp@(12)
1498: 6000 0008              braw 0x14a2
149c: 3d6e 0008 000c         movew %fp@(8),%fp@(12)
14a2: 4e5e                   unlk %fp
14a4: 2e9f                   movel %sp@+,%sp@
14a6: 4e75                   rts
14a8: 0000 0000              orib #0,%d0
14ac: 4e56 fffe              linkw %fp,#-2
14b0: 102e 0008              moveb %fp@(8),%d0
14b4: 4880                   extw %d0
14b6: c1fc 000c              mulsw #12,%d0
14ba: 322e 000c              movew %fp@(12),%d1
14be: 41ed af6a              lea %a5@(-20630),%a0
14c2: d270 0000              addw %a0@(0,%d0:w),%d1
14c6: e349                   lslw #1,%d1
14c8: 41ed acca              lea %a5@(-21302),%a0
14cc: 3030 1000              movew %a0@(0,%d1:w),%d0
14d0: c1fc 0060              mulsw #96,%d0
14d4: 122e 0008              moveb %fp@(8),%d1
14d8: 4881                   extw %d1
14da: c3fc 000c              mulsw #12,%d1
14de: 342e 000a              movew %fp@(10),%d2
14e2: 41ed af68              lea %a5@(-20632),%a0
14e6: d470 1000              addw %a0@(0,%d1:w),%d2
14ea: e34a                   lslw #1,%d2
14ec: 41ed acca              lea %a5@(-21302),%a0
14f0: 3230 2000              movew %a0@(0,%d2:w),%d1
14f4: d041                   addw %d1,%d0
14f6: 7200                   moveq #0,%d1
14f8: 41ed d63e              lea %a5@(-10690),%a0
14fc: 1230 0000              moveb %a0@(0,%d0:w),%d1
1500: 3d41 fffe              movew %d1,%fp@(-2)
1504: 558f                   subql #2,%sp
1506: 3f2e fffe              movew %fp@(-2),%sp@-
150a: 102e 0008              moveb %fp@(8),%d0
150e: 4880                   extw %d0
1510: c1fc 000c              mulsw #12,%d0
1514: 322e 000c              movew %fp@(12),%d1
1518: 41ed af6e              lea %a5@(-20626),%a0
151c: d270 0000              addw %a0@(0,%d0:w),%d1
1520: e349                   lslw #1,%d1
1522: 41ed acca              lea %a5@(-21302),%a0
1526: 3030 1000              movew %a0@(0,%d1:w),%d0
152a: c1fc 0060              mulsw #96,%d0
152e: 122e 0008              moveb %fp@(8),%d1
1532: 4881                   extw %d1
1534: c3fc 000c              mulsw #12,%d1
1538: 342e 000a              movew %fp@(10),%d2
153c: 41ed af6c              lea %a5@(-20628),%a0
1540: d470 1000              addw %a0@(0,%d1:w),%d2
1544: e34a                   lslw #1,%d2
1546: 41ed acca              lea %a5@(-21302),%a0
154a: 3230 2000              movew %a0@(0,%d2:w),%d1
154e: d041                   addw %d1,%d0
1550: 7200                   moveq #0,%d1
1552: 41ed d63e              lea %a5@(-10690),%a0
1556: 1230 0000              moveb %a0@(0,%d0:w),%d1
155a: 3f01                   movew %d1,%sp@-
155c: 4ead 04aa              jsr %a5@(1194)   ; JT[145] -> CODE8:1436
1560: 3d5f fffe              movew %sp@+,%fp@(-2)
1564: 558f                   subql #2,%sp
1566: 3f2e fffe              movew %fp@(-2),%sp@-
156a: 102e 0008              moveb %fp@(8),%d0
156e: 4880                   extw %d0
1570: c1fc 000c              mulsw #12,%d0
1574: 322e 000c              movew %fp@(12),%d1
1578: 41ed af72              lea %a5@(-20622),%a0
157c: d270 0000              addw %a0@(0,%d0:w),%d1
1580: e349                   lslw #1,%d1
1582: 41ed acca              lea %a5@(-21302),%a0
1586: 3030 1000              movew %a0@(0,%d1:w),%d0
158a: c1fc 0060              mulsw #96,%d0
158e: 122e 0008              moveb %fp@(8),%d1
1592: 4881                   extw %d1
1594: c3fc 000c              mulsw #12,%d1
1598: 342e 000a              movew %fp@(10),%d2
159c: 41ed af70              lea %a5@(-20624),%a0
15a0: d470 1000              addw %a0@(0,%d1:w),%d2
15a4: e34a                   lslw #1,%d2
15a6: 41ed acca              lea %a5@(-21302),%a0
15aa: 3230 2000              movew %a0@(0,%d2:w),%d1
15ae: d041                   addw %d1,%d0
15b0: 7200                   moveq #0,%d1
15b2: 41ed d63e              lea %a5@(-10690),%a0
15b6: 1230 0000              moveb %a0@(0,%d0:w),%d1
15ba: 3f01                   movew %d1,%sp@-
15bc: 4ead 04aa              jsr %a5@(1194)   ; JT[145] -> CODE8:1436
15c0: 3d5f fffe              movew %sp@+,%fp@(-2)
15c4: 3d6e fffe 000e         movew %fp@(-2),%fp@(14)
15ca: 4e5e                   unlk %fp
15cc: 205f                   moveal %sp@+,%a0
15ce: 5c8f                   addql #6,%sp
15d0: 4ed0                   jmp %a0@
15d2: 0000 0000              orib #0,%d0

; ===== entry JT[134] A5+1106 =====
15d6: 4e56 ffde              linkw %fp,#-34
15da: 426e fffe              clrw %fp@(-2)
15de: 302e 000a              movew %fp@(10),%d0
15e2: 5340                   subqw #1,%d0
15e4: 0240 001f              andiw #31,%d0
15e8: eb48                   lslw #5,%d0
15ea: 322e 0008              movew %fp@(8),%d1
15ee: d041                   addw %d1,%d0
15f0: 41ed fa3e              lea %a5@(-1474),%a0
15f4: 1230 0000              moveb %a0@(0,%d0:w),%d1
15f8: 4881                   extw %d1
15fa: 3f01                   movew %d1,%sp@-
15fc: 486e ffde              pea %fp@(-34)
1600: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
1604: 486e ffde              pea %fp@(-34)
1608: 3f3c 0016              movew #22,%sp@-
160c: 3f3c 0038              movew #56,%sp@-
1610: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
1614: 486e ffde              pea %fp@(-34)
1618: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
161c: 6700 000c              beqw 0x162a
1620: 302e fffe              movew %fp@(-2),%d0
1624: 5240                   addqw #1,%d0
1626: 3d40 fffe              movew %d0,%fp@(-2)
162a: 302e 000a              movew %fp@(10),%d0
162e: 5340                   subqw #1,%d0
1630: 0240 001f              andiw #31,%d0
1634: eb48                   lslw #5,%d0
1636: 322e 0008              movew %fp@(8),%d1
163a: 5241                   addqw #1,%d1
163c: 0241 001f              andiw #31,%d1
1640: d041                   addw %d1,%d0
1642: 41ed fa3e              lea %a5@(-1474),%a0
1646: 1230 0000              moveb %a0@(0,%d0:w),%d1
164a: 4881                   extw %d1
164c: 3f01                   movew %d1,%sp@-
164e: 486e ffde              pea %fp@(-34)
1652: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
1656: 486e ffde              pea %fp@(-34)
165a: 3f3c 0016              movew #22,%sp@-
165e: 3f3c 0038              movew #56,%sp@-
1662: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
1666: 486e ffde              pea %fp@(-34)
166a: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
166e: 6700 000c              beqw 0x167c
1672: 302e fffe              movew %fp@(-2),%d0
1676: 5440                   addqw #2,%d0
1678: 3d40 fffe              movew %d0,%fp@(-2)
167c: 302e 000a              movew %fp@(10),%d0
1680: eb48                   lslw #5,%d0
1682: 322e 0008              movew %fp@(8),%d1
1686: 5241                   addqw #1,%d1
1688: 0241 001f              andiw #31,%d1
168c: d041                   addw %d1,%d0
168e: 41ed fa3e              lea %a5@(-1474),%a0
1692: 1230 0000              moveb %a0@(0,%d0:w),%d1
1696: 4881                   extw %d1
1698: 3f01                   movew %d1,%sp@-
169a: 486e ffde              pea %fp@(-34)
169e: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
16a2: 486e ffde              pea %fp@(-34)
16a6: 3f3c 0016              movew #22,%sp@-
16aa: 3f3c 0038              movew #56,%sp@-
16ae: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
16b2: 486e ffde              pea %fp@(-34)
16b6: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
16ba: 6700 000c              beqw 0x16c8
16be: 302e fffe              movew %fp@(-2),%d0
16c2: 5840                   addqw #4,%d0
16c4: 3d40 fffe              movew %d0,%fp@(-2)
16c8: 302e 000a              movew %fp@(10),%d0
16cc: eb48                   lslw #5,%d0
16ce: 322e 0008              movew %fp@(8),%d1
16d2: d041                   addw %d1,%d0
16d4: 322e fffe              movew %fp@(-2),%d1
16d8: 43ed fa3e              lea %a5@(-1474),%a1
16dc: 1381 0000              moveb %d1,%a1@(0,%d0:w)
16e0: 302e 000a              movew %fp@(10),%d0
16e4: e348                   lslw #1,%d0
16e6: 41ed af0c              lea %a5@(-20724),%a0
16ea: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
16ee: 302e 0008              movew %fp@(8),%d0
16f2: e348                   lslw #1,%d0
16f4: 41ed af0c              lea %a5@(-20724),%a0
16f8: 3f30 0000              movew %a0@(0,%d0:w),%sp@-
16fc: 302e fffe              movew %fp@(-2),%d0
1700: 4880                   extw %d0
1702: e548                   lslw #2,%d0
1704: 41ed aaf6              lea %a5@(-21770),%a0
1708: 2f30 0000              movel %a0@(0,%d0:w),%sp@-
170c: 4ead 020a              jsr %a5@(522)   ; JT[61] -> CODE3:001c
1710: 4e5e                   unlk %fp
1712: 2e9f                   movel %sp@+,%sp@
1714: 4e75                   rts
1716: 0000 0000              orib #0,%d0

; ===== entry JT[135] A5+1114 =====
171a: 4e56 0000              linkw %fp,#0
171e: 3f2e 000a              movew %fp@(10),%sp@-
1722: 3f2e 0008              movew %fp@(8),%sp@-
1726: 4ead 024a              jsr %a5@(586)   ; JT[69] -> CODE6:0374
172a: 3f2e 000a              movew %fp@(10),%sp@-
172e: 3f2e 0008              movew %fp@(8),%sp@-
1732: 4267                   clrw %sp@-
1734: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
1738: 4e5e                   unlk %fp
173a: 2e9f                   movel %sp@+,%sp@
173c: 4e75                   rts
173e: 0000 0000              orib #0,%d0

; ===== entry JT[136] A5+1122 =====
1742: 4e56 ffde              linkw %fp,#-34
1746: 302e 000a              movew %fp@(10),%d0
174a: c1fc 0060              mulsw #96,%d0
174e: 322e 0008              movew %fp@(8),%d1
1752: d041                   addw %d1,%d0
1754: 7200                   moveq #0,%d1
1756: 41ed d63e              lea %a5@(-10690),%a0
175a: 1230 0000              moveb %a0@(0,%d0:w),%d1
175e: 3d41 fffe              movew %d1,%fp@(-2)
1762: 3f2e fffe              movew %fp@(-2),%sp@-
1766: 486e ffde              pea %fp@(-34)
176a: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
176e: 486e ffde              pea %fp@(-34)
1772: 3f3c 0011              movew #17,%sp@-
1776: 3f3c 001f              movew #31,%sp@-
177a: 4ead 0142              jsr %a5@(322)   ; JT[36] -> CODE1:0312
177e: 486e ffde              pea %fp@(-34)
1782: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
1786: 6600 0006              bnew 0x178e
178a: 6000 00ca              braw 0x1856
178e: 3f2e fffe              movew %fp@(-2),%sp@-
1792: 486e ffde              pea %fp@(-34)
1796: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
179a: 486e ffde              pea %fp@(-34)
179e: 3f3c 0011              movew #17,%sp@-
17a2: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
17a6: 486e ffde              pea %fp@(-34)
17aa: 3f3c 0014              movew #20,%sp@-
17ae: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
17b2: 486e ffde              pea %fp@(-34)
17b6: 3f3c 0017              movew #23,%sp@-
17ba: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
17be: 486e ffde              pea %fp@(-34)
17c2: 3f3c 001a              movew #26,%sp@-
17c6: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
17ca: 486e ffde              pea %fp@(-34)
17ce: 3f3c 001d              movew #29,%sp@-
17d2: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
17d6: 486e ffde              pea %fp@(-34)
17da: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
17de: 6700 003a              beqw 0x181a
17e2: 302e 000a              movew %fp@(10),%d0
17e6: e348                   lslw #1,%d0
17e8: 41ed ae4c              lea %a5@(-20916),%a0
17ec: 3230 0000              movew %a0@(0,%d0:w),%d1
17f0: e349                   lslw #1,%d1
17f2: 41ed af0c              lea %a5@(-20724),%a0
17f6: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
17fa: 302e 0008              movew %fp@(8),%d0
17fe: e348                   lslw #1,%d0
1800: 41ed ae4c              lea %a5@(-20916),%a0
1804: 3230 0000              movew %a0@(0,%d0:w),%d1
1808: e349                   lslw #1,%d1
180a: 41ed af0c              lea %a5@(-20724),%a0
180e: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
1812: 4ead 045a              jsr %a5@(1114)   ; JT[135] -> CODE8:171a
1816: 6000 003e              braw 0x1856
181a: 302e 000a              movew %fp@(10),%d0
181e: e348                   lslw #1,%d0
1820: 41ed ae4c              lea %a5@(-20916),%a0
1824: 3230 0000              movew %a0@(0,%d0:w),%d1
1828: e349                   lslw #1,%d1
182a: 41ed af0c              lea %a5@(-20724),%a0
182e: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
1832: 302e 0008              movew %fp@(8),%d0
1836: e348                   lslw #1,%d0
1838: 41ed ae4c              lea %a5@(-20916),%a0
183c: 3230 0000              movew %a0@(0,%d0:w),%d1
1840: e349                   lslw #1,%d1
1842: 41ed af0c              lea %a5@(-20724),%a0
1846: 3f30 1000              movew %a0@(0,%d1:w),%sp@-
184a: 302e fffe              movew %fp@(-2),%d0
184e: 5340                   subqw #1,%d0
1850: 3f00                   movew %d0,%sp@-
1852: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
1856: 4e5e                   unlk %fp
1858: 2e9f                   movel %sp@+,%sp@
185a: 4e75                   rts

; ===== entry JT[137] A5+1130 =====
185c: 4e56 0000              linkw %fp,#0
1860: 48e7 0020              moveml %a2,%sp@-
1864: 302e 0008              movew %fp@(8),%d0
1868: c1fc 000e              mulsw #14,%d0
186c: 45ed b0ea              lea %a5@(-20246),%a2
1870: 45f2 0000              lea %a2@(0,%d0:w),%a2
1874: 3f2a 0006              movew %a2@(6),%sp@-
1878: 3f2a 0004              movew %a2@(4),%sp@-
187c: 4ead 024a              jsr %a5@(586)   ; JT[69] -> CODE6:0374
1880: 3f2a 0006              movew %a2@(6),%sp@-
1884: 3f2a 0004              movew %a2@(4),%sp@-
1888: 4267                   clrw %sp@-
188a: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
188e: 4212                   clrb %a2@
1890: 4cdf 0400              moveml %sp@+,%a2
1894: 4e5e                   unlk %fp
1896: 205f                   moveal %sp@+,%a0
1898: 548f                   addql #2,%sp
189a: 4ed0                   jmp %a0@

; ===== entry JT[138] A5+1138 =====
189c: 4e56 0000              linkw %fp,#0
18a0: 48e7 0020              moveml %a2,%sp@-
18a4: 302e 0008              movew %fp@(8),%d0
18a8: c1fc 000e              mulsw #14,%d0
18ac: 45ed b0ea              lea %a5@(-20246),%a2
18b0: 45f2 0000              lea %a2@(0,%d0:w),%a2
18b4: 4a12                   tstb %a2@
18b6: 6600 0006              bnew 0x18be
18ba: 6000 001e              braw 0x18da
18be: 302a 0002              movew %a2@(2),%d0
18c2: 5340                   subqw #1,%d0
18c4: 3540 0002              movew %d0,%a2@(2)
18c8: 0c6a 0001 0002         cmpiw #1,%a2@(2)
18ce: 6c00 000a              bgew 0x18da
18d2: 3f2e 0008              movew %fp@(8),%sp@-
18d6: 4ead 046a              jsr %a5@(1130)   ; JT[137] -> CODE8:185c
18da: 4cdf 0400              moveml %sp@+,%a2
18de: 4e5e                   unlk %fp
18e0: 205f                   moveal %sp@+,%a0
18e2: 548f                   addql #2,%sp
18e4: 4ed0                   jmp %a0@

; ===== entry JT[139] A5+1146 =====
18e6: 4e56 fffe              linkw %fp,#-2
18ea: 48e7 0020              moveml %a2,%sp@-
18ee: 2f07                   movel %d7,%sp@-
18f0: 7020                   moveq #32,%d0
18f2: 3e3c 00e0              movew #224,%d7
18f6: 9e40                   subw %d0,%d7
18f8: 6d00 0086              bltw 0x1980
18fc: 3d40 fffe              movew %d0,%fp@(-2)
1900: 302e fffe              movew %fp@(-2),%d0
1904: c1fc 000e              mulsw #14,%d0
1908: 41ed b0ea              lea %a5@(-20246),%a0
190c: 4a30 0000              tstb %a0@(0,%d0:w)
1910: 6600 0066              bnew 0x1978
1914: 302e fffe              movew %fp@(-2),%d0
1918: c1fc 000e              mulsw #14,%d0
191c: 45ed b0ea              lea %a5@(-20246),%a2
1920: 45f2 0000              lea %a2@(0,%d0:w),%a2
1924: 3f2e 000e              movew %fp@(14),%sp@-
1928: 3f2e 000c              movew %fp@(12),%sp@-
192c: 3f2e fffe              movew %fp@(-2),%sp@-
1930: 4ead 0422              jsr %a5@(1058)   ; JT[128] -> CODE8:00bc
1934: 14ae 000a              moveb %fp@(10),%a2@
1938: 157c 0001 0001         moveb #1,%a2@(1)
193e: 356e 0008 0002         movew %fp@(8),%a2@(2)
1944: 0c2e 0006 000a         cmpib #6,%fp@(10)
194a: 6600 0008              bnew 0x1954
194e: 357c 00c8 0002         movew #200,%a2@(2)
1954: 486a 0004              pea %a2@(4)
1958: 3f2e 000e              movew %fp@(14),%sp@-
195c: 3f2e 000c              movew %fp@(12),%sp@-
1960: a880                   TRAP _SetPt
1962: 157c 0004 0008         moveb #4,%a2@(8)
1968: 157c 0001 0009         moveb #1,%a2@(9)
196e: 256d abfc 000a         movel %a5@(-21508),%a2@(10)
1974: 6000 0010              braw 0x1986
1978: 526e fffe              addqw #1,%fp@(-2)
197c: 51cf ff82              dbf %d7,0x1900
1980: 2e1f                   movel %sp@+,%d7
1982: 6000 0008              braw 0x198c
1986: 2e1f                   movel %sp@+,%d7
1988: 6000 fff8              braw 0x1982
198c: 4cdf 0400              moveml %sp@+,%a2
1990: 4e5e                   unlk %fp
1992: 205f                   moveal %sp@+,%a0
1994: 508f                   addql #8,%sp
1996: 4ed0                   jmp %a0@
1998: 0000 0000              orib #0,%d0

; ===== entry JT[140] A5+1154 =====
199c: 4e56 0000              linkw %fp,#0
19a0: 302e 0008              movew %fp@(8),%d0
19a4: e548                   lslw #2,%d0
19a6: 41ed a47c              lea %a5@(-23428),%a0
19aa: 4ab0 0000              tstl %a0@(0,%d0:w)
19ae: 6700 0042              beqw 0x19f2
19b2: 302e 0008              movew %fp@(8),%d0
19b6: e548                   lslw #2,%d0
19b8: 222d a380              movel %a5@(-23680),%d1
19bc: e549                   lslw #2,%d1
19be: 41ed a400              lea %a5@(-23552),%a0
19c2: 2430 0000              movel %a0@(0,%d0:w),%d2
19c6: 41ed a400              lea %a5@(-23552),%a0
19ca: b4b0 1000              cmpl %a0@(0,%d1:w),%d2
19ce: 6f00 0022              blew 0x19f2
19d2: 302e 0008              movew %fp@(8),%d0
19d6: e548                   lslw #2,%d0
19d8: 41ed a400              lea %a5@(-23552),%a0
19dc: 2230 0000              movel %a0@(0,%d0:w),%d1
19e0: b2ad a37c              cmpl %a5@(-23684),%d1
19e4: 6f00 000c              blew 0x19f2
19e8: 302e 0008              movew %fp@(8),%d0
19ec: 48c0                   extl %d0
19ee: 2b40 a380              movel %d0,%a5@(-23680)
19f2: 4e5e                   unlk %fp
19f4: 205f                   moveal %sp@+,%a0
19f6: 548f                   addql #2,%sp
19f8: 4ed0                   jmp %a0@
19fa: 0000 0000              orib #0,%d0

; ===== entry JT[142] A5+1170 =====
19fe: 4e56 0000              linkw %fp,#0
1a02: 0c6e 0001 0008         cmpiw #1,%fp@(8)
1a08: 6600 001c              bnew 0x1a26
1a0c: 3b7c 0018 a1aa         movew #24,%a5@(-24150)
1a12: 302e 000a              movew %fp@(10),%d0
1a16: c1fc 0003              mulsw #3,%d0
1a1a: 0640 0011              addiw #17,%d0
1a1e: 3b40 a1a8              movew %d0,%a5@(-24152)
1a22: 6000 001e              braw 0x1a42
1a26: 302e 000a              movew %fp@(10),%d0
1a2a: c1fc 0003              mulsw #3,%d0
1a2e: 0640 0011              addiw #17,%d0
1a32: 3b40 a1aa              movew %d0,%a5@(-24150)
1a36: 302e 0008              movew %fp@(8),%d0
1a3a: 0640 0017              addiw #23,%d0
1a3e: 3b40 a1a8              movew %d0,%a5@(-24152)
1a42: 4e5e                   unlk %fp
1a44: 2e9f                   movel %sp@+,%sp@
1a46: 4e75                   rts
1a48: 0000 0000              orib #0,%d0

; ===== entry JT[141] A5+1162 =====
1a4c: 4e56 fff6              linkw %fp,#-10
1a50: 4a6d a1aa              tstw %a5@(-24150)
1a54: 6f00 0012              blew 0x1a68
1a58: 3f2d a1aa              movew %a5@(-24150),%sp@-
1a5c: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
1a60: 426d a1aa              clrw %a5@(-24150)
1a64: 6000 0028              braw 0x1a8e
1a68: 4a6d a1a8              tstw %a5@(-24152)
1a6c: 5ec0                   sgt %d0
1a6e: 4400                   negb %d0
1a70: 0cad 0000 0096         cmpil #150,%a5@(-23684)  [+a37c]
1a78: 5dc1                   slt %d1
1a7a: 4401                   negb %d1
1a7c: c001                   andb %d1,%d0
1a7e: 6700 000e              beqw 0x1a8e
1a82: 3f2d a1a8              movew %a5@(-24152),%sp@-
1a86: 4ead 0482              jsr %a5@(1154)   ; JT[140] -> CODE8:199c
1a8a: 426d a1a8              clrw %a5@(-24152)
1a8e: 4e5e                   unlk %fp
1a90: 4e75                   rts