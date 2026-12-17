; CODE 4  size 26658  MacsBug names: 0010(fn ends)=LOADSPRI
0004: 0000 0000              orib #0,%d0

; ===== entry JT[64] A5+546 =====
0008: 4e56 0000              linkw %fp,#0
000c: 4e5e                   unlk %fp
000e: 4e75                   rts
0010: cc4f                   .short 0xcc4f
0012: 4144                   .short 0x4144
0014: 5350                   subqw #1,%a0@
0016: 5249                   addqw #1,%a1
0018: 0000 0000              orib #0,%d0

; ===== entry JT[63] A5+538 =====
001c: 4e56 0000              linkw %fp,#0
0020: 302e 0012              movew %fp@(18),%d0
0024: 906d ac04              subw %a5@(-21500),%d0
0028: 0640 0060              addiw #96,%d0
002c: e348                   lslw #1,%d0
002e: 41ed acca              lea %a5@(-21302),%a0
0032: 3d70 0000 0012         movew %a0@(0,%d0:w),%fp@(18)
0038: 302e 0010              movew %fp@(16),%d0
003c: 906d ac02              subw %a5@(-21502),%d0
0040: 0640 0060              addiw #96,%d0
0044: e348                   lslw #1,%d0
0046: 41ed acca              lea %a5@(-21302),%a0
004a: 3d70 0000 0010         movew %a0@(0,%d0:w),%fp@(16)
0050: 302e 0012              movew %fp@(18),%d0
0054: 0c40 0000              cmpiw #0,%d0
0058: 6d00 1402              bltw 0x145c
005c: 0c40 0026              cmpiw #38,%d0
0060: 6e00 13fa              bgtw 0x145c
0064: 302e 0010              movew %fp@(16),%d0
0068: 0c40 0001              cmpiw #1,%d0
006c: 6d00 04ca              bltw 0x538
0070: 0c40 0027              cmpiw #39,%d0
0074: 6e00 04c2              bgtw 0x538
0078: 302e 0010              movew %fp@(16),%d0
007c: 5340                   subqw #1,%d0
007e: 7209                   moveq #9,%d1
0080: e368                   lslw %d1,%d0
0082: 48c0                   extl %d0
0084: d0ad a1ce              addl %a5@(-24114),%d0
0088: 322e 0012              movew %fp@(18),%d1
008c: 48c1                   extl %d1
008e: d081                   addl %d1,%d0
0090: 2f00                   movel %d0,%sp@-
0092: 2f2e 000c              movel %fp@(12),%sp@-
0096: 2f2e 0008              movel %fp@(8),%sp@-
009a: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
009e: 246f 0010              moveal %sp@(16),%a2
00a2: 226f 0014              moveal %sp@(20),%a1
00a6: 206f 0018              moveal %sp@(24),%a0
00aa: 1010                   moveb %a0@,%d0
00ac: c01a                   andb %a2@+,%d0
00ae: 8019                   orb %a1@+,%d0
00b0: 10c0                   moveb %d0,%a0@+
00b2: 1010                   moveb %a0@,%d0
00b4: c01a                   andb %a2@+,%d0
00b6: 8019                   orb %a1@+,%d0
00b8: 10c0                   moveb %d0,%a0@+
00ba: 1010                   moveb %a0@,%d0
00bc: c01a                   andb %a2@+,%d0
00be: 8019                   orb %a1@+,%d0
00c0: 10c0                   moveb %d0,%a0@+
00c2: 1010                   moveb %a0@,%d0
00c4: c01a                   andb %a2@+,%d0
00c6: 8019                   orb %a1@+,%d0
00c8: 10c0                   moveb %d0,%a0@+
00ca: d0fc 003c              addaw #60,%a0
00ce: 1010                   moveb %a0@,%d0
00d0: c01a                   andb %a2@+,%d0
00d2: 8019                   orb %a1@+,%d0
00d4: 10c0                   moveb %d0,%a0@+
00d6: 1010                   moveb %a0@,%d0
00d8: c01a                   andb %a2@+,%d0
00da: 8019                   orb %a1@+,%d0
00dc: 10c0                   moveb %d0,%a0@+
00de: 1010                   moveb %a0@,%d0
00e0: c01a                   andb %a2@+,%d0
00e2: 8019                   orb %a1@+,%d0
00e4: 10c0                   moveb %d0,%a0@+
00e6: 1010                   moveb %a0@,%d0
00e8: c01a                   andb %a2@+,%d0
00ea: 8019                   orb %a1@+,%d0
00ec: 10c0                   moveb %d0,%a0@+
00ee: d0fc 003c              addaw #60,%a0
00f2: 1010                   moveb %a0@,%d0
00f4: c01a                   andb %a2@+,%d0
00f6: 8019                   orb %a1@+,%d0
00f8: 10c0                   moveb %d0,%a0@+
00fa: 1010                   moveb %a0@,%d0
00fc: c01a                   andb %a2@+,%d0
00fe: 8019                   orb %a1@+,%d0
0100: 10c0                   moveb %d0,%a0@+
0102: 1010                   moveb %a0@,%d0
0104: c01a                   andb %a2@+,%d0
0106: 8019                   orb %a1@+,%d0
0108: 10c0                   moveb %d0,%a0@+
010a: 1010                   moveb %a0@,%d0
010c: c01a                   andb %a2@+,%d0
010e: 8019                   orb %a1@+,%d0
0110: 10c0                   moveb %d0,%a0@+
0112: d0fc 003c              addaw #60,%a0
0116: 1010                   moveb %a0@,%d0
0118: c01a                   andb %a2@+,%d0
011a: 8019                   orb %a1@+,%d0
011c: 10c0                   moveb %d0,%a0@+
011e: 1010                   moveb %a0@,%d0
0120: c01a                   andb %a2@+,%d0
0122: 8019                   orb %a1@+,%d0
0124: 10c0                   moveb %d0,%a0@+
0126: 1010                   moveb %a0@,%d0
0128: c01a                   andb %a2@+,%d0
012a: 8019                   orb %a1@+,%d0
012c: 10c0                   moveb %d0,%a0@+
012e: 1010                   moveb %a0@,%d0
0130: c01a                   andb %a2@+,%d0
0132: 8019                   orb %a1@+,%d0
0134: 10c0                   moveb %d0,%a0@+
0136: d0fc 003c              addaw #60,%a0
013a: 1010                   moveb %a0@,%d0
013c: c01a                   andb %a2@+,%d0
013e: 8019                   orb %a1@+,%d0
0140: 10c0                   moveb %d0,%a0@+
0142: 1010                   moveb %a0@,%d0
0144: c01a                   andb %a2@+,%d0
0146: 8019                   orb %a1@+,%d0
0148: 10c0                   moveb %d0,%a0@+
014a: 1010                   moveb %a0@,%d0
014c: c01a                   andb %a2@+,%d0
014e: 8019                   orb %a1@+,%d0
0150: 10c0                   moveb %d0,%a0@+
0152: 1010                   moveb %a0@,%d0
0154: c01a                   andb %a2@+,%d0
0156: 8019                   orb %a1@+,%d0
0158: 10c0                   moveb %d0,%a0@+
015a: d0fc 003c              addaw #60,%a0
015e: 1010                   moveb %a0@,%d0
0160: c01a                   andb %a2@+,%d0
0162: 8019                   orb %a1@+,%d0
0164: 10c0                   moveb %d0,%a0@+
0166: 1010                   moveb %a0@,%d0
0168: c01a                   andb %a2@+,%d0
016a: 8019                   orb %a1@+,%d0
016c: 10c0                   moveb %d0,%a0@+
016e: 1010                   moveb %a0@,%d0
0170: c01a                   andb %a2@+,%d0
0172: 8019                   orb %a1@+,%d0
0174: 10c0                   moveb %d0,%a0@+
0176: 1010                   moveb %a0@,%d0
0178: c01a                   andb %a2@+,%d0
017a: 8019                   orb %a1@+,%d0
017c: 10c0                   moveb %d0,%a0@+
017e: d0fc 003c              addaw #60,%a0
0182: 1010                   moveb %a0@,%d0
0184: c01a                   andb %a2@+,%d0
0186: 8019                   orb %a1@+,%d0
0188: 10c0                   moveb %d0,%a0@+
018a: 1010                   moveb %a0@,%d0
018c: c01a                   andb %a2@+,%d0
018e: 8019                   orb %a1@+,%d0
0190: 10c0                   moveb %d0,%a0@+
0192: 1010                   moveb %a0@,%d0
0194: c01a                   andb %a2@+,%d0
0196: 8019                   orb %a1@+,%d0
0198: 10c0                   moveb %d0,%a0@+
019a: 1010                   moveb %a0@,%d0
019c: c01a                   andb %a2@+,%d0
019e: 8019                   orb %a1@+,%d0
01a0: 10c0                   moveb %d0,%a0@+
01a2: d0fc 003c              addaw #60,%a0
01a6: 1010                   moveb %a0@,%d0
01a8: c01a                   andb %a2@+,%d0
01aa: 8019                   orb %a1@+,%d0
01ac: 10c0                   moveb %d0,%a0@+
01ae: 1010                   moveb %a0@,%d0
01b0: c01a                   andb %a2@+,%d0
01b2: 8019                   orb %a1@+,%d0
01b4: 10c0                   moveb %d0,%a0@+
01b6: 1010                   moveb %a0@,%d0
01b8: c01a                   andb %a2@+,%d0
01ba: 8019                   orb %a1@+,%d0
01bc: 10c0                   moveb %d0,%a0@+
01be: 1010                   moveb %a0@,%d0
01c0: c01a                   andb %a2@+,%d0
01c2: 8019                   orb %a1@+,%d0
01c4: 10c0                   moveb %d0,%a0@+
01c6: d0fc 003c              addaw #60,%a0
01ca: 1010                   moveb %a0@,%d0
01cc: c01a                   andb %a2@+,%d0
01ce: 8019                   orb %a1@+,%d0
01d0: 10c0                   moveb %d0,%a0@+
01d2: 1010                   moveb %a0@,%d0
01d4: c01a                   andb %a2@+,%d0
01d6: 8019                   orb %a1@+,%d0
01d8: 10c0                   moveb %d0,%a0@+
01da: 1010                   moveb %a0@,%d0
01dc: c01a                   andb %a2@+,%d0
01de: 8019                   orb %a1@+,%d0
01e0: 10c0                   moveb %d0,%a0@+
01e2: 1010                   moveb %a0@,%d0
01e4: c01a                   andb %a2@+,%d0
01e6: 8019                   orb %a1@+,%d0
01e8: 10c0                   moveb %d0,%a0@+
01ea: d0fc 003c              addaw #60,%a0
01ee: 1010                   moveb %a0@,%d0
01f0: c01a                   andb %a2@+,%d0
01f2: 8019                   orb %a1@+,%d0
01f4: 10c0                   moveb %d0,%a0@+
01f6: 1010                   moveb %a0@,%d0
01f8: c01a                   andb %a2@+,%d0
01fa: 8019                   orb %a1@+,%d0
01fc: 10c0                   moveb %d0,%a0@+
01fe: 1010                   moveb %a0@,%d0
0200: c01a                   andb %a2@+,%d0
0202: 8019                   orb %a1@+,%d0
0204: 10c0                   moveb %d0,%a0@+
0206: 1010                   moveb %a0@,%d0
0208: c01a                   andb %a2@+,%d0
020a: 8019                   orb %a1@+,%d0
020c: 10c0                   moveb %d0,%a0@+
020e: d0fc 003c              addaw #60,%a0
0212: 1010                   moveb %a0@,%d0
0214: c01a                   andb %a2@+,%d0
0216: 8019                   orb %a1@+,%d0
0218: 10c0                   moveb %d0,%a0@+
021a: 1010                   moveb %a0@,%d0
021c: c01a                   andb %a2@+,%d0
021e: 8019                   orb %a1@+,%d0
0220: 10c0                   moveb %d0,%a0@+
0222: 1010                   moveb %a0@,%d0
0224: c01a                   andb %a2@+,%d0
0226: 8019                   orb %a1@+,%d0
0228: 10c0                   moveb %d0,%a0@+
022a: 1010                   moveb %a0@,%d0
022c: c01a                   andb %a2@+,%d0
022e: 8019                   orb %a1@+,%d0
0230: 10c0                   moveb %d0,%a0@+
0232: d0fc 003c              addaw #60,%a0
0236: 1010                   moveb %a0@,%d0
0238: c01a                   andb %a2@+,%d0
023a: 8019                   orb %a1@+,%d0
023c: 10c0                   moveb %d0,%a0@+
023e: 1010                   moveb %a0@,%d0
0240: c01a                   andb %a2@+,%d0
0242: 8019                   orb %a1@+,%d0
0244: 10c0                   moveb %d0,%a0@+
0246: 1010                   moveb %a0@,%d0
0248: c01a                   andb %a2@+,%d0
024a: 8019                   orb %a1@+,%d0
024c: 10c0                   moveb %d0,%a0@+
024e: 1010                   moveb %a0@,%d0
0250: c01a                   andb %a2@+,%d0
0252: 8019                   orb %a1@+,%d0
0254: 10c0                   moveb %d0,%a0@+
0256: d0fc 003c              addaw #60,%a0
025a: 1010                   moveb %a0@,%d0
025c: c01a                   andb %a2@+,%d0
025e: 8019                   orb %a1@+,%d0
0260: 10c0                   moveb %d0,%a0@+
0262: 1010                   moveb %a0@,%d0
0264: c01a                   andb %a2@+,%d0
0266: 8019                   orb %a1@+,%d0
0268: 10c0                   moveb %d0,%a0@+
026a: 1010                   moveb %a0@,%d0
026c: c01a                   andb %a2@+,%d0
026e: 8019                   orb %a1@+,%d0
0270: 10c0                   moveb %d0,%a0@+
0272: 1010                   moveb %a0@,%d0
0274: c01a                   andb %a2@+,%d0
0276: 8019                   orb %a1@+,%d0
0278: 10c0                   moveb %d0,%a0@+
027a: d0fc 003c              addaw #60,%a0
027e: 1010                   moveb %a0@,%d0
0280: c01a                   andb %a2@+,%d0
0282: 8019                   orb %a1@+,%d0
0284: 10c0                   moveb %d0,%a0@+
0286: 1010                   moveb %a0@,%d0
0288: c01a                   andb %a2@+,%d0
028a: 8019                   orb %a1@+,%d0
028c: 10c0                   moveb %d0,%a0@+
028e: 1010                   moveb %a0@,%d0
0290: c01a                   andb %a2@+,%d0
0292: 8019                   orb %a1@+,%d0
0294: 10c0                   moveb %d0,%a0@+
0296: 1010                   moveb %a0@,%d0
0298: c01a                   andb %a2@+,%d0
029a: 8019                   orb %a1@+,%d0
029c: 10c0                   moveb %d0,%a0@+
029e: d0fc 003c              addaw #60,%a0
02a2: 1010                   moveb %a0@,%d0
02a4: c01a                   andb %a2@+,%d0
02a6: 8019                   orb %a1@+,%d0
02a8: 10c0                   moveb %d0,%a0@+
02aa: 1010                   moveb %a0@,%d0
02ac: c01a                   andb %a2@+,%d0
02ae: 8019                   orb %a1@+,%d0
02b0: 10c0                   moveb %d0,%a0@+
02b2: 1010                   moveb %a0@,%d0
02b4: c01a                   andb %a2@+,%d0
02b6: 8019                   orb %a1@+,%d0
02b8: 10c0                   moveb %d0,%a0@+
02ba: 1010                   moveb %a0@,%d0
02bc: c01a                   andb %a2@+,%d0
02be: 8019                   orb %a1@+,%d0
02c0: 10c0                   moveb %d0,%a0@+
02c2: d0fc 003c              addaw #60,%a0
02c6: 1010                   moveb %a0@,%d0
02c8: c01a                   andb %a2@+,%d0
02ca: 8019                   orb %a1@+,%d0
02cc: 10c0                   moveb %d0,%a0@+
02ce: 1010                   moveb %a0@,%d0
02d0: c01a                   andb %a2@+,%d0
02d2: 8019                   orb %a1@+,%d0
02d4: 10c0                   moveb %d0,%a0@+
02d6: 1010                   moveb %a0@,%d0
02d8: c01a                   andb %a2@+,%d0
02da: 8019                   orb %a1@+,%d0
02dc: 10c0                   moveb %d0,%a0@+
02de: 1010                   moveb %a0@,%d0
02e0: c01a                   andb %a2@+,%d0
02e2: 8019                   orb %a1@+,%d0
02e4: 10c0                   moveb %d0,%a0@+
02e6: d0fc 003c              addaw #60,%a0
02ea: 1010                   moveb %a0@,%d0
02ec: c01a                   andb %a2@+,%d0
02ee: 8019                   orb %a1@+,%d0
02f0: 10c0                   moveb %d0,%a0@+
02f2: 1010                   moveb %a0@,%d0
02f4: c01a                   andb %a2@+,%d0
02f6: 8019                   orb %a1@+,%d0
02f8: 10c0                   moveb %d0,%a0@+
02fa: 1010                   moveb %a0@,%d0
02fc: c01a                   andb %a2@+,%d0
02fe: 8019                   orb %a1@+,%d0
0300: 10c0                   moveb %d0,%a0@+
0302: 1010                   moveb %a0@,%d0
0304: c01a                   andb %a2@+,%d0
0306: 8019                   orb %a1@+,%d0
0308: 10c0                   moveb %d0,%a0@+
030a: d0fc 003c              addaw #60,%a0
030e: 1010                   moveb %a0@,%d0
0310: c01a                   andb %a2@+,%d0
0312: 8019                   orb %a1@+,%d0
0314: 10c0                   moveb %d0,%a0@+
0316: 1010                   moveb %a0@,%d0
0318: c01a                   andb %a2@+,%d0
031a: 8019                   orb %a1@+,%d0
031c: 10c0                   moveb %d0,%a0@+
031e: 1010                   moveb %a0@,%d0
0320: c01a                   andb %a2@+,%d0
0322: 8019                   orb %a1@+,%d0
0324: 10c0                   moveb %d0,%a0@+
0326: 1010                   moveb %a0@,%d0
0328: c01a                   andb %a2@+,%d0
032a: 8019                   orb %a1@+,%d0
032c: 10c0                   moveb %d0,%a0@+
032e: d0fc 003c              addaw #60,%a0
0332: 1010                   moveb %a0@,%d0
0334: c01a                   andb %a2@+,%d0
0336: 8019                   orb %a1@+,%d0
0338: 10c0                   moveb %d0,%a0@+
033a: 1010                   moveb %a0@,%d0
033c: c01a                   andb %a2@+,%d0
033e: 8019                   orb %a1@+,%d0
0340: 10c0                   moveb %d0,%a0@+
0342: 1010                   moveb %a0@,%d0
0344: c01a                   andb %a2@+,%d0
0346: 8019                   orb %a1@+,%d0
0348: 10c0                   moveb %d0,%a0@+
034a: 1010                   moveb %a0@,%d0
034c: c01a                   andb %a2@+,%d0
034e: 8019                   orb %a1@+,%d0
0350: 10c0                   moveb %d0,%a0@+
0352: d0fc 003c              addaw #60,%a0
0356: 1010                   moveb %a0@,%d0
0358: c01a                   andb %a2@+,%d0
035a: 8019                   orb %a1@+,%d0
035c: 10c0                   moveb %d0,%a0@+
035e: 1010                   moveb %a0@,%d0
0360: c01a                   andb %a2@+,%d0
0362: 8019                   orb %a1@+,%d0
0364: 10c0                   moveb %d0,%a0@+
0366: 1010                   moveb %a0@,%d0
0368: c01a                   andb %a2@+,%d0
036a: 8019                   orb %a1@+,%d0
036c: 10c0                   moveb %d0,%a0@+
036e: 1010                   moveb %a0@,%d0
0370: c01a                   andb %a2@+,%d0
0372: 8019                   orb %a1@+,%d0
0374: 10c0                   moveb %d0,%a0@+
0376: d0fc 003c              addaw #60,%a0
037a: 1010                   moveb %a0@,%d0
037c: c01a                   andb %a2@+,%d0
037e: 8019                   orb %a1@+,%d0
0380: 10c0                   moveb %d0,%a0@+
0382: 1010                   moveb %a0@,%d0
0384: c01a                   andb %a2@+,%d0
0386: 8019                   orb %a1@+,%d0
0388: 10c0                   moveb %d0,%a0@+
038a: 1010                   moveb %a0@,%d0
038c: c01a                   andb %a2@+,%d0
038e: 8019                   orb %a1@+,%d0
0390: 10c0                   moveb %d0,%a0@+
0392: 1010                   moveb %a0@,%d0
0394: c01a                   andb %a2@+,%d0
0396: 8019                   orb %a1@+,%d0
0398: 10c0                   moveb %d0,%a0@+
039a: d0fc 003c              addaw #60,%a0
039e: 1010                   moveb %a0@,%d0
03a0: c01a                   andb %a2@+,%d0
03a2: 8019                   orb %a1@+,%d0
03a4: 10c0                   moveb %d0,%a0@+
03a6: 1010                   moveb %a0@,%d0
03a8: c01a                   andb %a2@+,%d0
03aa: 8019                   orb %a1@+,%d0
03ac: 10c0                   moveb %d0,%a0@+
03ae: 1010                   moveb %a0@,%d0
03b0: c01a                   andb %a2@+,%d0
03b2: 8019                   orb %a1@+,%d0
03b4: 10c0                   moveb %d0,%a0@+
03b6: 1010                   moveb %a0@,%d0
03b8: c01a                   andb %a2@+,%d0
03ba: 8019                   orb %a1@+,%d0
03bc: 10c0                   moveb %d0,%a0@+
03be: d0fc 003c              addaw #60,%a0
03c2: 1010                   moveb %a0@,%d0
03c4: c01a                   andb %a2@+,%d0
03c6: 8019                   orb %a1@+,%d0
03c8: 10c0                   moveb %d0,%a0@+
03ca: 1010                   moveb %a0@,%d0
03cc: c01a                   andb %a2@+,%d0
03ce: 8019                   orb %a1@+,%d0
03d0: 10c0                   moveb %d0,%a0@+
03d2: 1010                   moveb %a0@,%d0
03d4: c01a                   andb %a2@+,%d0
03d6: 8019                   orb %a1@+,%d0
03d8: 10c0                   moveb %d0,%a0@+
03da: 1010                   moveb %a0@,%d0
03dc: c01a                   andb %a2@+,%d0
03de: 8019                   orb %a1@+,%d0
03e0: 10c0                   moveb %d0,%a0@+
03e2: d0fc 003c              addaw #60,%a0
03e6: 1010                   moveb %a0@,%d0
03e8: c01a                   andb %a2@+,%d0
03ea: 8019                   orb %a1@+,%d0
03ec: 10c0                   moveb %d0,%a0@+
03ee: 1010                   moveb %a0@,%d0
03f0: c01a                   andb %a2@+,%d0
03f2: 8019                   orb %a1@+,%d0
03f4: 10c0                   moveb %d0,%a0@+
03f6: 1010                   moveb %a0@,%d0
03f8: c01a                   andb %a2@+,%d0
03fa: 8019                   orb %a1@+,%d0
03fc: 10c0                   moveb %d0,%a0@+
03fe: 1010                   moveb %a0@,%d0
0400: c01a                   andb %a2@+,%d0
0402: 8019                   orb %a1@+,%d0
0404: 10c0                   moveb %d0,%a0@+
0406: d0fc 003c              addaw #60,%a0
040a: 1010                   moveb %a0@,%d0
040c: c01a                   andb %a2@+,%d0
040e: 8019                   orb %a1@+,%d0
0410: 10c0                   moveb %d0,%a0@+
0412: 1010                   moveb %a0@,%d0
0414: c01a                   andb %a2@+,%d0
0416: 8019                   orb %a1@+,%d0
0418: 10c0                   moveb %d0,%a0@+
041a: 1010                   moveb %a0@,%d0
041c: c01a                   andb %a2@+,%d0
041e: 8019                   orb %a1@+,%d0
0420: 10c0                   moveb %d0,%a0@+
0422: 1010                   moveb %a0@,%d0
0424: c01a                   andb %a2@+,%d0
0426: 8019                   orb %a1@+,%d0
0428: 10c0                   moveb %d0,%a0@+
042a: d0fc 003c              addaw #60,%a0
042e: 1010                   moveb %a0@,%d0
0430: c01a                   andb %a2@+,%d0
0432: 8019                   orb %a1@+,%d0
0434: 10c0                   moveb %d0,%a0@+
0436: 1010                   moveb %a0@,%d0
0438: c01a                   andb %a2@+,%d0
043a: 8019                   orb %a1@+,%d0
043c: 10c0                   moveb %d0,%a0@+
043e: 1010                   moveb %a0@,%d0
0440: c01a                   andb %a2@+,%d0
0442: 8019                   orb %a1@+,%d0
0444: 10c0                   moveb %d0,%a0@+
0446: 1010                   moveb %a0@,%d0
0448: c01a                   andb %a2@+,%d0
044a: 8019                   orb %a1@+,%d0
044c: 10c0                   moveb %d0,%a0@+
044e: d0fc 003c              addaw #60,%a0
0452: 1010                   moveb %a0@,%d0
0454: c01a                   andb %a2@+,%d0
0456: 8019                   orb %a1@+,%d0
0458: 10c0                   moveb %d0,%a0@+
045a: 1010                   moveb %a0@,%d0
045c: c01a                   andb %a2@+,%d0
045e: 8019                   orb %a1@+,%d0
0460: 10c0                   moveb %d0,%a0@+
0462: 1010                   moveb %a0@,%d0
0464: c01a                   andb %a2@+,%d0
0466: 8019                   orb %a1@+,%d0
0468: 10c0                   moveb %d0,%a0@+
046a: 1010                   moveb %a0@,%d0
046c: c01a                   andb %a2@+,%d0
046e: 8019                   orb %a1@+,%d0
0470: 10c0                   moveb %d0,%a0@+
0472: d0fc 003c              addaw #60,%a0
0476: 1010                   moveb %a0@,%d0
0478: c01a                   andb %a2@+,%d0
047a: 8019                   orb %a1@+,%d0
047c: 10c0                   moveb %d0,%a0@+
047e: 1010                   moveb %a0@,%d0
0480: c01a                   andb %a2@+,%d0
0482: 8019                   orb %a1@+,%d0
0484: 10c0                   moveb %d0,%a0@+
0486: 1010                   moveb %a0@,%d0
0488: c01a                   andb %a2@+,%d0
048a: 8019                   orb %a1@+,%d0
048c: 10c0                   moveb %d0,%a0@+
048e: 1010                   moveb %a0@,%d0
0490: c01a                   andb %a2@+,%d0
0492: 8019                   orb %a1@+,%d0
0494: 10c0                   moveb %d0,%a0@+
0496: d0fc 003c              addaw #60,%a0
049a: 1010                   moveb %a0@,%d0
049c: c01a                   andb %a2@+,%d0
049e: 8019                   orb %a1@+,%d0
04a0: 10c0                   moveb %d0,%a0@+
04a2: 1010                   moveb %a0@,%d0
04a4: c01a                   andb %a2@+,%d0
04a6: 8019                   orb %a1@+,%d0
04a8: 10c0                   moveb %d0,%a0@+
04aa: 1010                   moveb %a0@,%d0
04ac: c01a                   andb %a2@+,%d0
04ae: 8019                   orb %a1@+,%d0
04b0: 10c0                   moveb %d0,%a0@+
04b2: 1010                   moveb %a0@,%d0
04b4: c01a                   andb %a2@+,%d0
04b6: 8019                   orb %a1@+,%d0
04b8: 10c0                   moveb %d0,%a0@+
04ba: d0fc 003c              addaw #60,%a0
04be: 1010                   moveb %a0@,%d0
04c0: c01a                   andb %a2@+,%d0
04c2: 8019                   orb %a1@+,%d0
04c4: 10c0                   moveb %d0,%a0@+
04c6: 1010                   moveb %a0@,%d0
04c8: c01a                   andb %a2@+,%d0
04ca: 8019                   orb %a1@+,%d0
04cc: 10c0                   moveb %d0,%a0@+
04ce: 1010                   moveb %a0@,%d0
04d0: c01a                   andb %a2@+,%d0
04d2: 8019                   orb %a1@+,%d0
04d4: 10c0                   moveb %d0,%a0@+
04d6: 1010                   moveb %a0@,%d0
04d8: c01a                   andb %a2@+,%d0
04da: 8019                   orb %a1@+,%d0
04dc: 10c0                   moveb %d0,%a0@+
04de: d0fc 003c              addaw #60,%a0
04e2: 1010                   moveb %a0@,%d0
04e4: c01a                   andb %a2@+,%d0
04e6: 8019                   orb %a1@+,%d0
04e8: 10c0                   moveb %d0,%a0@+
04ea: 1010                   moveb %a0@,%d0
04ec: c01a                   andb %a2@+,%d0
04ee: 8019                   orb %a1@+,%d0
04f0: 10c0                   moveb %d0,%a0@+
04f2: 1010                   moveb %a0@,%d0
04f4: c01a                   andb %a2@+,%d0
04f6: 8019                   orb %a1@+,%d0
04f8: 10c0                   moveb %d0,%a0@+
04fa: 1010                   moveb %a0@,%d0
04fc: c01a                   andb %a2@+,%d0
04fe: 8019                   orb %a1@+,%d0
0500: 10c0                   moveb %d0,%a0@+
0502: d0fc 003c              addaw #60,%a0
0506: 1010                   moveb %a0@,%d0
0508: c01a                   andb %a2@+,%d0
050a: 8019                   orb %a1@+,%d0
050c: 10c0                   moveb %d0,%a0@+
050e: 1010                   moveb %a0@,%d0
0510: c01a                   andb %a2@+,%d0
0512: 8019                   orb %a1@+,%d0
0514: 10c0                   moveb %d0,%a0@+
0516: 1010                   moveb %a0@,%d0
0518: c01a                   andb %a2@+,%d0
051a: 8019                   orb %a1@+,%d0
051c: 10c0                   moveb %d0,%a0@+
051e: 1010                   moveb %a0@,%d0
0520: c01a                   andb %a2@+,%d0
0522: 8019                   orb %a1@+,%d0
0524: 10c0                   moveb %d0,%a0@+
0526: d0fc 003c              addaw #60,%a0
052a: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
052e: dffc 0000 000c         addal #12,%sp
0534: 6000 0f22              braw 0x1458
0538: 0c40 005e              cmpiw #94,%d0
053c: 6600 0164              bnew 0x6a2
0540: 302e 0012              movew %fp@(18),%d0
0544: 48c0                   extl %d0
0546: d0ad a1ce              addl %a5@(-24114),%d0
054a: 2f00                   movel %d0,%sp@-
054c: 202e 000c              movel %fp@(12),%d0
0550: 0680 0000 0060         addil #96,%d0
0556: 2f00                   movel %d0,%sp@-
0558: 202e 0008              movel %fp@(8),%d0
055c: 0680 0000 0060         addil #96,%d0
0562: 2f00                   movel %d0,%sp@-
0564: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
0568: 246f 0010              moveal %sp@(16),%a2
056c: 226f 0014              moveal %sp@(20),%a1
0570: 206f 0018              moveal %sp@(24),%a0
0574: 1010                   moveb %a0@,%d0
0576: c01a                   andb %a2@+,%d0
0578: 8019                   orb %a1@+,%d0
057a: 10c0                   moveb %d0,%a0@+
057c: 1010                   moveb %a0@,%d0
057e: c01a                   andb %a2@+,%d0
0580: 8019                   orb %a1@+,%d0
0582: 10c0                   moveb %d0,%a0@+
0584: 1010                   moveb %a0@,%d0
0586: c01a                   andb %a2@+,%d0
0588: 8019                   orb %a1@+,%d0
058a: 10c0                   moveb %d0,%a0@+
058c: 1010                   moveb %a0@,%d0
058e: c01a                   andb %a2@+,%d0
0590: 8019                   orb %a1@+,%d0
0592: 10c0                   moveb %d0,%a0@+
0594: d0fc 003c              addaw #60,%a0
0598: 1010                   moveb %a0@,%d0
059a: c01a                   andb %a2@+,%d0
059c: 8019                   orb %a1@+,%d0
059e: 10c0                   moveb %d0,%a0@+
05a0: 1010                   moveb %a0@,%d0
05a2: c01a                   andb %a2@+,%d0
05a4: 8019                   orb %a1@+,%d0
05a6: 10c0                   moveb %d0,%a0@+
05a8: 1010                   moveb %a0@,%d0
05aa: c01a                   andb %a2@+,%d0
05ac: 8019                   orb %a1@+,%d0
05ae: 10c0                   moveb %d0,%a0@+
05b0: 1010                   moveb %a0@,%d0
05b2: c01a                   andb %a2@+,%d0
05b4: 8019                   orb %a1@+,%d0
05b6: 10c0                   moveb %d0,%a0@+
05b8: d0fc 003c              addaw #60,%a0
05bc: 1010                   moveb %a0@,%d0
05be: c01a                   andb %a2@+,%d0
05c0: 8019                   orb %a1@+,%d0
05c2: 10c0                   moveb %d0,%a0@+
05c4: 1010                   moveb %a0@,%d0
05c6: c01a                   andb %a2@+,%d0
05c8: 8019                   orb %a1@+,%d0
05ca: 10c0                   moveb %d0,%a0@+
05cc: 1010                   moveb %a0@,%d0
05ce: c01a                   andb %a2@+,%d0
05d0: 8019                   orb %a1@+,%d0
05d2: 10c0                   moveb %d0,%a0@+
05d4: 1010                   moveb %a0@,%d0
05d6: c01a                   andb %a2@+,%d0
05d8: 8019                   orb %a1@+,%d0
05da: 10c0                   moveb %d0,%a0@+
05dc: d0fc 003c              addaw #60,%a0
05e0: 1010                   moveb %a0@,%d0
05e2: c01a                   andb %a2@+,%d0
05e4: 8019                   orb %a1@+,%d0
05e6: 10c0                   moveb %d0,%a0@+
05e8: 1010                   moveb %a0@,%d0
05ea: c01a                   andb %a2@+,%d0
05ec: 8019                   orb %a1@+,%d0
05ee: 10c0                   moveb %d0,%a0@+
05f0: 1010                   moveb %a0@,%d0
05f2: c01a                   andb %a2@+,%d0
05f4: 8019                   orb %a1@+,%d0
05f6: 10c0                   moveb %d0,%a0@+
05f8: 1010                   moveb %a0@,%d0
05fa: c01a                   andb %a2@+,%d0
05fc: 8019                   orb %a1@+,%d0
05fe: 10c0                   moveb %d0,%a0@+
0600: d0fc 003c              addaw #60,%a0
0604: 1010                   moveb %a0@,%d0
0606: c01a                   andb %a2@+,%d0
0608: 8019                   orb %a1@+,%d0
060a: 10c0                   moveb %d0,%a0@+
060c: 1010                   moveb %a0@,%d0
060e: c01a                   andb %a2@+,%d0
0610: 8019                   orb %a1@+,%d0
0612: 10c0                   moveb %d0,%a0@+
0614: 1010                   moveb %a0@,%d0
0616: c01a                   andb %a2@+,%d0
0618: 8019                   orb %a1@+,%d0
061a: 10c0                   moveb %d0,%a0@+
061c: 1010                   moveb %a0@,%d0
061e: c01a                   andb %a2@+,%d0
0620: 8019                   orb %a1@+,%d0
0622: 10c0                   moveb %d0,%a0@+
0624: d0fc 003c              addaw #60,%a0
0628: 1010                   moveb %a0@,%d0
062a: c01a                   andb %a2@+,%d0
062c: 8019                   orb %a1@+,%d0
062e: 10c0                   moveb %d0,%a0@+
0630: 1010                   moveb %a0@,%d0
0632: c01a                   andb %a2@+,%d0
0634: 8019                   orb %a1@+,%d0
0636: 10c0                   moveb %d0,%a0@+
0638: 1010                   moveb %a0@,%d0
063a: c01a                   andb %a2@+,%d0
063c: 8019                   orb %a1@+,%d0
063e: 10c0                   moveb %d0,%a0@+
0640: 1010                   moveb %a0@,%d0
0642: c01a                   andb %a2@+,%d0
0644: 8019                   orb %a1@+,%d0
0646: 10c0                   moveb %d0,%a0@+
0648: d0fc 003c              addaw #60,%a0
064c: 1010                   moveb %a0@,%d0
064e: c01a                   andb %a2@+,%d0
0650: 8019                   orb %a1@+,%d0
0652: 10c0                   moveb %d0,%a0@+
0654: 1010                   moveb %a0@,%d0
0656: c01a                   andb %a2@+,%d0
0658: 8019                   orb %a1@+,%d0
065a: 10c0                   moveb %d0,%a0@+
065c: 1010                   moveb %a0@,%d0
065e: c01a                   andb %a2@+,%d0
0660: 8019                   orb %a1@+,%d0
0662: 10c0                   moveb %d0,%a0@+
0664: 1010                   moveb %a0@,%d0
0666: c01a                   andb %a2@+,%d0
0668: 8019                   orb %a1@+,%d0
066a: 10c0                   moveb %d0,%a0@+
066c: d0fc 003c              addaw #60,%a0
0670: 1010                   moveb %a0@,%d0
0672: c01a                   andb %a2@+,%d0
0674: 8019                   orb %a1@+,%d0
0676: 10c0                   moveb %d0,%a0@+
0678: 1010                   moveb %a0@,%d0
067a: c01a                   andb %a2@+,%d0
067c: 8019                   orb %a1@+,%d0
067e: 10c0                   moveb %d0,%a0@+
0680: 1010                   moveb %a0@,%d0
0682: c01a                   andb %a2@+,%d0
0684: 8019                   orb %a1@+,%d0
0686: 10c0                   moveb %d0,%a0@+
0688: 1010                   moveb %a0@,%d0
068a: c01a                   andb %a2@+,%d0
068c: 8019                   orb %a1@+,%d0
068e: 10c0                   moveb %d0,%a0@+
0690: d0fc 003c              addaw #60,%a0
0694: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
0698: dffc 0000 000c         addal #12,%sp
069e: 6000 0db8              braw 0x1458
06a2: 0c40 005f              cmpiw #95,%d0
06a6: 6600 0284              bnew 0x92c
06aa: 302e 0012              movew %fp@(18),%d0
06ae: 48c0                   extl %d0
06b0: d0ad a1ce              addl %a5@(-24114),%d0
06b4: 2f00                   movel %d0,%sp@-
06b6: 202e 000c              movel %fp@(12),%d0
06ba: 0680 0000 0040         addil #64,%d0
06c0: 2f00                   movel %d0,%sp@-
06c2: 202e 0008              movel %fp@(8),%d0
06c6: 0680 0000 0040         addil #64,%d0
06cc: 2f00                   movel %d0,%sp@-
06ce: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
06d2: 246f 0010              moveal %sp@(16),%a2
06d6: 226f 0014              moveal %sp@(20),%a1
06da: 206f 0018              moveal %sp@(24),%a0
06de: 1010                   moveb %a0@,%d0
06e0: c01a                   andb %a2@+,%d0
06e2: 8019                   orb %a1@+,%d0
06e4: 10c0                   moveb %d0,%a0@+
06e6: 1010                   moveb %a0@,%d0
06e8: c01a                   andb %a2@+,%d0
06ea: 8019                   orb %a1@+,%d0
06ec: 10c0                   moveb %d0,%a0@+
06ee: 1010                   moveb %a0@,%d0
06f0: c01a                   andb %a2@+,%d0
06f2: 8019                   orb %a1@+,%d0
06f4: 10c0                   moveb %d0,%a0@+
06f6: 1010                   moveb %a0@,%d0
06f8: c01a                   andb %a2@+,%d0
06fa: 8019                   orb %a1@+,%d0
06fc: 10c0                   moveb %d0,%a0@+
06fe: d0fc 003c              addaw #60,%a0
0702: 1010                   moveb %a0@,%d0
0704: c01a                   andb %a2@+,%d0
0706: 8019                   orb %a1@+,%d0
0708: 10c0                   moveb %d0,%a0@+
070a: 1010                   moveb %a0@,%d0
070c: c01a                   andb %a2@+,%d0
070e: 8019                   orb %a1@+,%d0
0710: 10c0                   moveb %d0,%a0@+
0712: 1010                   moveb %a0@,%d0
0714: c01a                   andb %a2@+,%d0
0716: 8019                   orb %a1@+,%d0
0718: 10c0                   moveb %d0,%a0@+
071a: 1010                   moveb %a0@,%d0
071c: c01a                   andb %a2@+,%d0
071e: 8019                   orb %a1@+,%d0
0720: 10c0                   moveb %d0,%a0@+
0722: d0fc 003c              addaw #60,%a0
0726: 1010                   moveb %a0@,%d0
0728: c01a                   andb %a2@+,%d0
072a: 8019                   orb %a1@+,%d0
072c: 10c0                   moveb %d0,%a0@+
072e: 1010                   moveb %a0@,%d0
0730: c01a                   andb %a2@+,%d0
0732: 8019                   orb %a1@+,%d0
0734: 10c0                   moveb %d0,%a0@+
0736: 1010                   moveb %a0@,%d0
0738: c01a                   andb %a2@+,%d0
073a: 8019                   orb %a1@+,%d0
073c: 10c0                   moveb %d0,%a0@+
073e: 1010                   moveb %a0@,%d0
0740: c01a                   andb %a2@+,%d0
0742: 8019                   orb %a1@+,%d0
0744: 10c0                   moveb %d0,%a0@+
0746: d0fc 003c              addaw #60,%a0
074a: 1010                   moveb %a0@,%d0
074c: c01a                   andb %a2@+,%d0
074e: 8019                   orb %a1@+,%d0
0750: 10c0                   moveb %d0,%a0@+
0752: 1010                   moveb %a0@,%d0
0754: c01a                   andb %a2@+,%d0
0756: 8019                   orb %a1@+,%d0
0758: 10c0                   moveb %d0,%a0@+
075a: 1010                   moveb %a0@,%d0
075c: c01a                   andb %a2@+,%d0
075e: 8019                   orb %a1@+,%d0
0760: 10c0                   moveb %d0,%a0@+
0762: 1010                   moveb %a0@,%d0
0764: c01a                   andb %a2@+,%d0
0766: 8019                   orb %a1@+,%d0
0768: 10c0                   moveb %d0,%a0@+
076a: d0fc 003c              addaw #60,%a0
076e: 1010                   moveb %a0@,%d0
0770: c01a                   andb %a2@+,%d0
0772: 8019                   orb %a1@+,%d0
0774: 10c0                   moveb %d0,%a0@+
0776: 1010                   moveb %a0@,%d0
0778: c01a                   andb %a2@+,%d0
077a: 8019                   orb %a1@+,%d0
077c: 10c0                   moveb %d0,%a0@+
077e: 1010                   moveb %a0@,%d0
0780: c01a                   andb %a2@+,%d0
0782: 8019                   orb %a1@+,%d0
0784: 10c0                   moveb %d0,%a0@+
0786: 1010                   moveb %a0@,%d0
0788: c01a                   andb %a2@+,%d0
078a: 8019                   orb %a1@+,%d0
078c: 10c0                   moveb %d0,%a0@+
078e: d0fc 003c              addaw #60,%a0
0792: 1010                   moveb %a0@,%d0
0794: c01a                   andb %a2@+,%d0
0796: 8019                   orb %a1@+,%d0
0798: 10c0                   moveb %d0,%a0@+
079a: 1010                   moveb %a0@,%d0
079c: c01a                   andb %a2@+,%d0
079e: 8019                   orb %a1@+,%d0
07a0: 10c0                   moveb %d0,%a0@+
07a2: 1010                   moveb %a0@,%d0
07a4: c01a                   andb %a2@+,%d0
07a6: 8019                   orb %a1@+,%d0
07a8: 10c0                   moveb %d0,%a0@+
07aa: 1010                   moveb %a0@,%d0
07ac: c01a                   andb %a2@+,%d0
07ae: 8019                   orb %a1@+,%d0
07b0: 10c0                   moveb %d0,%a0@+
07b2: d0fc 003c              addaw #60,%a0
07b6: 1010                   moveb %a0@,%d0
07b8: c01a                   andb %a2@+,%d0
07ba: 8019                   orb %a1@+,%d0
07bc: 10c0                   moveb %d0,%a0@+
07be: 1010                   moveb %a0@,%d0
07c0: c01a                   andb %a2@+,%d0
07c2: 8019                   orb %a1@+,%d0
07c4: 10c0                   moveb %d0,%a0@+
07c6: 1010                   moveb %a0@,%d0
07c8: c01a                   andb %a2@+,%d0
07ca: 8019                   orb %a1@+,%d0
07cc: 10c0                   moveb %d0,%a0@+
07ce: 1010                   moveb %a0@,%d0
07d0: c01a                   andb %a2@+,%d0
07d2: 8019                   orb %a1@+,%d0
07d4: 10c0                   moveb %d0,%a0@+
07d6: d0fc 003c              addaw #60,%a0
07da: 1010                   moveb %a0@,%d0
07dc: c01a                   andb %a2@+,%d0
07de: 8019                   orb %a1@+,%d0
07e0: 10c0                   moveb %d0,%a0@+
07e2: 1010                   moveb %a0@,%d0
07e4: c01a                   andb %a2@+,%d0
07e6: 8019                   orb %a1@+,%d0
07e8: 10c0                   moveb %d0,%a0@+
07ea: 1010                   moveb %a0@,%d0
07ec: c01a                   andb %a2@+,%d0
07ee: 8019                   orb %a1@+,%d0
07f0: 10c0                   moveb %d0,%a0@+
07f2: 1010                   moveb %a0@,%d0
07f4: c01a                   andb %a2@+,%d0
07f6: 8019                   orb %a1@+,%d0
07f8: 10c0                   moveb %d0,%a0@+
07fa: d0fc 003c              addaw #60,%a0
07fe: 1010                   moveb %a0@,%d0
0800: c01a                   andb %a2@+,%d0
0802: 8019                   orb %a1@+,%d0
0804: 10c0                   moveb %d0,%a0@+
0806: 1010                   moveb %a0@,%d0
0808: c01a                   andb %a2@+,%d0
080a: 8019                   orb %a1@+,%d0
080c: 10c0                   moveb %d0,%a0@+
080e: 1010                   moveb %a0@,%d0
0810: c01a                   andb %a2@+,%d0
0812: 8019                   orb %a1@+,%d0
0814: 10c0                   moveb %d0,%a0@+
0816: 1010                   moveb %a0@,%d0
0818: c01a                   andb %a2@+,%d0
081a: 8019                   orb %a1@+,%d0
081c: 10c0                   moveb %d0,%a0@+
081e: d0fc 003c              addaw #60,%a0
0822: 1010                   moveb %a0@,%d0
0824: c01a                   andb %a2@+,%d0
0826: 8019                   orb %a1@+,%d0
0828: 10c0                   moveb %d0,%a0@+
082a: 1010                   moveb %a0@,%d0
082c: c01a                   andb %a2@+,%d0
082e: 8019                   orb %a1@+,%d0
0830: 10c0                   moveb %d0,%a0@+
0832: 1010                   moveb %a0@,%d0
0834: c01a                   andb %a2@+,%d0
0836: 8019                   orb %a1@+,%d0
0838: 10c0                   moveb %d0,%a0@+
083a: 1010                   moveb %a0@,%d0
083c: c01a                   andb %a2@+,%d0
083e: 8019                   orb %a1@+,%d0
0840: 10c0                   moveb %d0,%a0@+
0842: d0fc 003c              addaw #60,%a0
0846: 1010                   moveb %a0@,%d0
0848: c01a                   andb %a2@+,%d0
084a: 8019                   orb %a1@+,%d0
084c: 10c0                   moveb %d0,%a0@+
084e: 1010                   moveb %a0@,%d0
0850: c01a                   andb %a2@+,%d0
0852: 8019                   orb %a1@+,%d0
0854: 10c0                   moveb %d0,%a0@+
0856: 1010                   moveb %a0@,%d0
0858: c01a                   andb %a2@+,%d0
085a: 8019                   orb %a1@+,%d0
085c: 10c0                   moveb %d0,%a0@+
085e: 1010                   moveb %a0@,%d0
0860: c01a                   andb %a2@+,%d0
0862: 8019                   orb %a1@+,%d0
0864: 10c0                   moveb %d0,%a0@+
0866: d0fc 003c              addaw #60,%a0
086a: 1010                   moveb %a0@,%d0
086c: c01a                   andb %a2@+,%d0
086e: 8019                   orb %a1@+,%d0
0870: 10c0                   moveb %d0,%a0@+
0872: 1010                   moveb %a0@,%d0
0874: c01a                   andb %a2@+,%d0
0876: 8019                   orb %a1@+,%d0
0878: 10c0                   moveb %d0,%a0@+
087a: 1010                   moveb %a0@,%d0
087c: c01a                   andb %a2@+,%d0
087e: 8019                   orb %a1@+,%d0
0880: 10c0                   moveb %d0,%a0@+
0882: 1010                   moveb %a0@,%d0
0884: c01a                   andb %a2@+,%d0
0886: 8019                   orb %a1@+,%d0
0888: 10c0                   moveb %d0,%a0@+
088a: d0fc 003c              addaw #60,%a0
088e: 1010                   moveb %a0@,%d0
0890: c01a                   andb %a2@+,%d0
0892: 8019                   orb %a1@+,%d0
0894: 10c0                   moveb %d0,%a0@+
0896: 1010                   moveb %a0@,%d0
0898: c01a                   andb %a2@+,%d0
089a: 8019                   orb %a1@+,%d0
089c: 10c0                   moveb %d0,%a0@+
089e: 1010                   moveb %a0@,%d0
08a0: c01a                   andb %a2@+,%d0
08a2: 8019                   orb %a1@+,%d0
08a4: 10c0                   moveb %d0,%a0@+
08a6: 1010                   moveb %a0@,%d0
08a8: c01a                   andb %a2@+,%d0
08aa: 8019                   orb %a1@+,%d0
08ac: 10c0                   moveb %d0,%a0@+
08ae: d0fc 003c              addaw #60,%a0
08b2: 1010                   moveb %a0@,%d0
08b4: c01a                   andb %a2@+,%d0
08b6: 8019                   orb %a1@+,%d0
08b8: 10c0                   moveb %d0,%a0@+
08ba: 1010                   moveb %a0@,%d0
08bc: c01a                   andb %a2@+,%d0
08be: 8019                   orb %a1@+,%d0
08c0: 10c0                   moveb %d0,%a0@+
08c2: 1010                   moveb %a0@,%d0
08c4: c01a                   andb %a2@+,%d0
08c6: 8019                   orb %a1@+,%d0
08c8: 10c0                   moveb %d0,%a0@+
08ca: 1010                   moveb %a0@,%d0
08cc: c01a                   andb %a2@+,%d0
08ce: 8019                   orb %a1@+,%d0
08d0: 10c0                   moveb %d0,%a0@+
08d2: d0fc 003c              addaw #60,%a0
08d6: 1010                   moveb %a0@,%d0
08d8: c01a                   andb %a2@+,%d0
08da: 8019                   orb %a1@+,%d0
08dc: 10c0                   moveb %d0,%a0@+
08de: 1010                   moveb %a0@,%d0
08e0: c01a                   andb %a2@+,%d0
08e2: 8019                   orb %a1@+,%d0
08e4: 10c0                   moveb %d0,%a0@+
08e6: 1010                   moveb %a0@,%d0
08e8: c01a                   andb %a2@+,%d0
08ea: 8019                   orb %a1@+,%d0
08ec: 10c0                   moveb %d0,%a0@+
08ee: 1010                   moveb %a0@,%d0
08f0: c01a                   andb %a2@+,%d0
08f2: 8019                   orb %a1@+,%d0
08f4: 10c0                   moveb %d0,%a0@+
08f6: d0fc 003c              addaw #60,%a0
08fa: 1010                   moveb %a0@,%d0
08fc: c01a                   andb %a2@+,%d0
08fe: 8019                   orb %a1@+,%d0
0900: 10c0                   moveb %d0,%a0@+
0902: 1010                   moveb %a0@,%d0
0904: c01a                   andb %a2@+,%d0
0906: 8019                   orb %a1@+,%d0
0908: 10c0                   moveb %d0,%a0@+
090a: 1010                   moveb %a0@,%d0
090c: c01a                   andb %a2@+,%d0
090e: 8019                   orb %a1@+,%d0
0910: 10c0                   moveb %d0,%a0@+
0912: 1010                   moveb %a0@,%d0
0914: c01a                   andb %a2@+,%d0
0916: 8019                   orb %a1@+,%d0
0918: 10c0                   moveb %d0,%a0@+
091a: d0fc 003c              addaw #60,%a0
091e: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
0922: dffc 0000 000c         addal #12,%sp
0928: 6000 0b2e              braw 0x1458
092c: 0c40 0000              cmpiw #0,%d0
0930: 6600 03a4              bnew 0xcd6
0934: 302e 0012              movew %fp@(18),%d0
0938: 48c0                   extl %d0
093a: d0ad a1ce              addl %a5@(-24114),%d0
093e: 2f00                   movel %d0,%sp@-
0940: 202e 000c              movel %fp@(12),%d0
0944: 0680 0000 0020         addil #32,%d0
094a: 2f00                   movel %d0,%sp@-
094c: 202e 0008              movel %fp@(8),%d0
0950: 0680 0000 0020         addil #32,%d0
0956: 2f00                   movel %d0,%sp@-
0958: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
095c: 246f 0010              moveal %sp@(16),%a2
0960: 226f 0014              moveal %sp@(20),%a1
0964: 206f 0018              moveal %sp@(24),%a0
0968: 1010                   moveb %a0@,%d0
096a: c01a                   andb %a2@+,%d0
096c: 8019                   orb %a1@+,%d0
096e: 10c0                   moveb %d0,%a0@+
0970: 1010                   moveb %a0@,%d0
0972: c01a                   andb %a2@+,%d0
0974: 8019                   orb %a1@+,%d0
0976: 10c0                   moveb %d0,%a0@+
0978: 1010                   moveb %a0@,%d0
097a: c01a                   andb %a2@+,%d0
097c: 8019                   orb %a1@+,%d0
097e: 10c0                   moveb %d0,%a0@+
0980: 1010                   moveb %a0@,%d0
0982: c01a                   andb %a2@+,%d0
0984: 8019                   orb %a1@+,%d0
0986: 10c0                   moveb %d0,%a0@+
0988: d0fc 003c              addaw #60,%a0
098c: 1010                   moveb %a0@,%d0
098e: c01a                   andb %a2@+,%d0
0990: 8019                   orb %a1@+,%d0
0992: 10c0                   moveb %d0,%a0@+
0994: 1010                   moveb %a0@,%d0
0996: c01a                   andb %a2@+,%d0
0998: 8019                   orb %a1@+,%d0
099a: 10c0                   moveb %d0,%a0@+
099c: 1010                   moveb %a0@,%d0
099e: c01a                   andb %a2@+,%d0
09a0: 8019                   orb %a1@+,%d0
09a2: 10c0                   moveb %d0,%a0@+
09a4: 1010                   moveb %a0@,%d0
09a6: c01a                   andb %a2@+,%d0
09a8: 8019                   orb %a1@+,%d0
09aa: 10c0                   moveb %d0,%a0@+
09ac: d0fc 003c              addaw #60,%a0
09b0: 1010                   moveb %a0@,%d0
09b2: c01a                   andb %a2@+,%d0
09b4: 8019                   orb %a1@+,%d0
09b6: 10c0                   moveb %d0,%a0@+
09b8: 1010                   moveb %a0@,%d0
09ba: c01a                   andb %a2@+,%d0
09bc: 8019                   orb %a1@+,%d0
09be: 10c0                   moveb %d0,%a0@+
09c0: 1010                   moveb %a0@,%d0
09c2: c01a                   andb %a2@+,%d0
09c4: 8019                   orb %a1@+,%d0
09c6: 10c0                   moveb %d0,%a0@+
09c8: 1010                   moveb %a0@,%d0
09ca: c01a                   andb %a2@+,%d0
09cc: 8019                   orb %a1@+,%d0
09ce: 10c0                   moveb %d0,%a0@+
09d0: d0fc 003c              addaw #60,%a0
09d4: 1010                   moveb %a0@,%d0
09d6: c01a                   andb %a2@+,%d0
09d8: 8019                   orb %a1@+,%d0
09da: 10c0                   moveb %d0,%a0@+
09dc: 1010                   moveb %a0@,%d0
09de: c01a                   andb %a2@+,%d0
09e0: 8019                   orb %a1@+,%d0
09e2: 10c0                   moveb %d0,%a0@+
09e4: 1010                   moveb %a0@,%d0
09e6: c01a                   andb %a2@+,%d0
09e8: 8019                   orb %a1@+,%d0
09ea: 10c0                   moveb %d0,%a0@+
09ec: 1010                   moveb %a0@,%d0
09ee: c01a                   andb %a2@+,%d0
09f0: 8019                   orb %a1@+,%d0
09f2: 10c0                   moveb %d0,%a0@+
09f4: d0fc 003c              addaw #60,%a0
09f8: 1010                   moveb %a0@,%d0
09fa: c01a                   andb %a2@+,%d0
09fc: 8019                   orb %a1@+,%d0
09fe: 10c0                   moveb %d0,%a0@+
0a00: 1010                   moveb %a0@,%d0
0a02: c01a                   andb %a2@+,%d0
0a04: 8019                   orb %a1@+,%d0
0a06: 10c0                   moveb %d0,%a0@+
0a08: 1010                   moveb %a0@,%d0
0a0a: c01a                   andb %a2@+,%d0
0a0c: 8019                   orb %a1@+,%d0
0a0e: 10c0                   moveb %d0,%a0@+
0a10: 1010                   moveb %a0@,%d0
0a12: c01a                   andb %a2@+,%d0
0a14: 8019                   orb %a1@+,%d0
0a16: 10c0                   moveb %d0,%a0@+
0a18: d0fc 003c              addaw #60,%a0
0a1c: 1010                   moveb %a0@,%d0
0a1e: c01a                   andb %a2@+,%d0
0a20: 8019                   orb %a1@+,%d0
0a22: 10c0                   moveb %d0,%a0@+
0a24: 1010                   moveb %a0@,%d0
0a26: c01a                   andb %a2@+,%d0
0a28: 8019                   orb %a1@+,%d0
0a2a: 10c0                   moveb %d0,%a0@+
0a2c: 1010                   moveb %a0@,%d0
0a2e: c01a                   andb %a2@+,%d0
0a30: 8019                   orb %a1@+,%d0
0a32: 10c0                   moveb %d0,%a0@+
0a34: 1010                   moveb %a0@,%d0
0a36: c01a                   andb %a2@+,%d0
0a38: 8019                   orb %a1@+,%d0
0a3a: 10c0                   moveb %d0,%a0@+
0a3c: d0fc 003c              addaw #60,%a0
0a40: 1010                   moveb %a0@,%d0
0a42: c01a                   andb %a2@+,%d0
0a44: 8019                   orb %a1@+,%d0
0a46: 10c0                   moveb %d0,%a0@+
0a48: 1010                   moveb %a0@,%d0
0a4a: c01a                   andb %a2@+,%d0
0a4c: 8019                   orb %a1@+,%d0
0a4e: 10c0                   moveb %d0,%a0@+
0a50: 1010                   moveb %a0@,%d0
0a52: c01a                   andb %a2@+,%d0
0a54: 8019                   orb %a1@+,%d0
0a56: 10c0                   moveb %d0,%a0@+
0a58: 1010                   moveb %a0@,%d0
0a5a: c01a                   andb %a2@+,%d0
0a5c: 8019                   orb %a1@+,%d0
0a5e: 10c0                   moveb %d0,%a0@+
0a60: d0fc 003c              addaw #60,%a0
0a64: 1010                   moveb %a0@,%d0
0a66: c01a                   andb %a2@+,%d0
0a68: 8019                   orb %a1@+,%d0
0a6a: 10c0                   moveb %d0,%a0@+
0a6c: 1010                   moveb %a0@,%d0
0a6e: c01a                   andb %a2@+,%d0
0a70: 8019                   orb %a1@+,%d0
0a72: 10c0                   moveb %d0,%a0@+
0a74: 1010                   moveb %a0@,%d0
0a76: c01a                   andb %a2@+,%d0
0a78: 8019                   orb %a1@+,%d0
0a7a: 10c0                   moveb %d0,%a0@+
0a7c: 1010                   moveb %a0@,%d0
0a7e: c01a                   andb %a2@+,%d0
0a80: 8019                   orb %a1@+,%d0
0a82: 10c0                   moveb %d0,%a0@+
0a84: d0fc 003c              addaw #60,%a0
0a88: 1010                   moveb %a0@,%d0
0a8a: c01a                   andb %a2@+,%d0
0a8c: 8019                   orb %a1@+,%d0
0a8e: 10c0                   moveb %d0,%a0@+
0a90: 1010                   moveb %a0@,%d0
0a92: c01a                   andb %a2@+,%d0
0a94: 8019                   orb %a1@+,%d0
0a96: 10c0                   moveb %d0,%a0@+
0a98: 1010                   moveb %a0@,%d0
0a9a: c01a                   andb %a2@+,%d0
0a9c: 8019                   orb %a1@+,%d0
0a9e: 10c0                   moveb %d0,%a0@+
0aa0: 1010                   moveb %a0@,%d0
0aa2: c01a                   andb %a2@+,%d0
0aa4: 8019                   orb %a1@+,%d0
0aa6: 10c0                   moveb %d0,%a0@+
0aa8: d0fc 003c              addaw #60,%a0
0aac: 1010                   moveb %a0@,%d0
0aae: c01a                   andb %a2@+,%d0
0ab0: 8019                   orb %a1@+,%d0
0ab2: 10c0                   moveb %d0,%a0@+
0ab4: 1010                   moveb %a0@,%d0
0ab6: c01a                   andb %a2@+,%d0
0ab8: 8019                   orb %a1@+,%d0
0aba: 10c0                   moveb %d0,%a0@+
0abc: 1010                   moveb %a0@,%d0
0abe: c01a                   andb %a2@+,%d0
0ac0: 8019                   orb %a1@+,%d0
0ac2: 10c0                   moveb %d0,%a0@+
0ac4: 1010                   moveb %a0@,%d0
0ac6: c01a                   andb %a2@+,%d0
0ac8: 8019                   orb %a1@+,%d0
0aca: 10c0                   moveb %d0,%a0@+
0acc: d0fc 003c              addaw #60,%a0
0ad0: 1010                   moveb %a0@,%d0
0ad2: c01a                   andb %a2@+,%d0
0ad4: 8019                   orb %a1@+,%d0
0ad6: 10c0                   moveb %d0,%a0@+
0ad8: 1010                   moveb %a0@,%d0
0ada: c01a                   andb %a2@+,%d0
0adc: 8019                   orb %a1@+,%d0
0ade: 10c0                   moveb %d0,%a0@+
0ae0: 1010                   moveb %a0@,%d0
0ae2: c01a                   andb %a2@+,%d0
0ae4: 8019                   orb %a1@+,%d0
0ae6: 10c0                   moveb %d0,%a0@+
0ae8: 1010                   moveb %a0@,%d0
0aea: c01a                   andb %a2@+,%d0
0aec: 8019                   orb %a1@+,%d0
0aee: 10c0                   moveb %d0,%a0@+
0af0: d0fc 003c              addaw #60,%a0
0af4: 1010                   moveb %a0@,%d0
0af6: c01a                   andb %a2@+,%d0
0af8: 8019                   orb %a1@+,%d0
0afa: 10c0                   moveb %d0,%a0@+
0afc: 1010                   moveb %a0@,%d0
0afe: c01a                   andb %a2@+,%d0
0b00: 8019                   orb %a1@+,%d0
0b02: 10c0                   moveb %d0,%a0@+
0b04: 1010                   moveb %a0@,%d0
0b06: c01a                   andb %a2@+,%d0
0b08: 8019                   orb %a1@+,%d0
0b0a: 10c0                   moveb %d0,%a0@+
0b0c: 1010                   moveb %a0@,%d0
0b0e: c01a                   andb %a2@+,%d0
0b10: 8019                   orb %a1@+,%d0
0b12: 10c0                   moveb %d0,%a0@+
0b14: d0fc 003c              addaw #60,%a0
0b18: 1010                   moveb %a0@,%d0
0b1a: c01a                   andb %a2@+,%d0
0b1c: 8019                   orb %a1@+,%d0
0b1e: 10c0                   moveb %d0,%a0@+
0b20: 1010                   moveb %a0@,%d0
0b22: c01a                   andb %a2@+,%d0
0b24: 8019                   orb %a1@+,%d0
0b26: 10c0                   moveb %d0,%a0@+
0b28: 1010                   moveb %a0@,%d0
0b2a: c01a                   andb %a2@+,%d0
0b2c: 8019                   orb %a1@+,%d0
0b2e: 10c0                   moveb %d0,%a0@+
0b30: 1010                   moveb %a0@,%d0
0b32: c01a                   andb %a2@+,%d0
0b34: 8019                   orb %a1@+,%d0
0b36: 10c0                   moveb %d0,%a0@+
0b38: d0fc 003c              addaw #60,%a0
0b3c: 1010                   moveb %a0@,%d0
0b3e: c01a                   andb %a2@+,%d0
0b40: 8019                   orb %a1@+,%d0
0b42: 10c0                   moveb %d0,%a0@+
0b44: 1010                   moveb %a0@,%d0
0b46: c01a                   andb %a2@+,%d0
0b48: 8019                   orb %a1@+,%d0
0b4a: 10c0                   moveb %d0,%a0@+
0b4c: 1010                   moveb %a0@,%d0
0b4e: c01a                   andb %a2@+,%d0
0b50: 8019                   orb %a1@+,%d0
0b52: 10c0                   moveb %d0,%a0@+
0b54: 1010                   moveb %a0@,%d0
0b56: c01a                   andb %a2@+,%d0
0b58: 8019                   orb %a1@+,%d0
0b5a: 10c0                   moveb %d0,%a0@+
0b5c: d0fc 003c              addaw #60,%a0
0b60: 1010                   moveb %a0@,%d0
0b62: c01a                   andb %a2@+,%d0
0b64: 8019                   orb %a1@+,%d0
0b66: 10c0                   moveb %d0,%a0@+
0b68: 1010                   moveb %a0@,%d0
0b6a: c01a                   andb %a2@+,%d0
0b6c: 8019                   orb %a1@+,%d0
0b6e: 10c0                   moveb %d0,%a0@+
0b70: 1010                   moveb %a0@,%d0
0b72: c01a                   andb %a2@+,%d0
0b74: 8019                   orb %a1@+,%d0
0b76: 10c0                   moveb %d0,%a0@+
0b78: 1010                   moveb %a0@,%d0
0b7a: c01a                   andb %a2@+,%d0
0b7c: 8019                   orb %a1@+,%d0
0b7e: 10c0                   moveb %d0,%a0@+
0b80: d0fc 003c              addaw #60,%a0
0b84: 1010                   moveb %a0@,%d0
0b86: c01a                   andb %a2@+,%d0
0b88: 8019                   orb %a1@+,%d0
0b8a: 10c0                   moveb %d0,%a0@+
0b8c: 1010                   moveb %a0@,%d0
0b8e: c01a                   andb %a2@+,%d0
0b90: 8019                   orb %a1@+,%d0
0b92: 10c0                   moveb %d0,%a0@+
0b94: 1010                   moveb %a0@,%d0
0b96: c01a                   andb %a2@+,%d0
0b98: 8019                   orb %a1@+,%d0
0b9a: 10c0                   moveb %d0,%a0@+
0b9c: 1010                   moveb %a0@,%d0
0b9e: c01a                   andb %a2@+,%d0
0ba0: 8019                   orb %a1@+,%d0
0ba2: 10c0                   moveb %d0,%a0@+
0ba4: d0fc 003c              addaw #60,%a0
0ba8: 1010                   moveb %a0@,%d0
0baa: c01a                   andb %a2@+,%d0
0bac: 8019                   orb %a1@+,%d0
0bae: 10c0                   moveb %d0,%a0@+
0bb0: 1010                   moveb %a0@,%d0
0bb2: c01a                   andb %a2@+,%d0
0bb4: 8019                   orb %a1@+,%d0
0bb6: 10c0                   moveb %d0,%a0@+
0bb8: 1010                   moveb %a0@,%d0
0bba: c01a                   andb %a2@+,%d0
0bbc: 8019                   orb %a1@+,%d0
0bbe: 10c0                   moveb %d0,%a0@+
0bc0: 1010                   moveb %a0@,%d0
0bc2: c01a                   andb %a2@+,%d0
0bc4: 8019                   orb %a1@+,%d0
0bc6: 10c0                   moveb %d0,%a0@+
0bc8: d0fc 003c              addaw #60,%a0
0bcc: 1010                   moveb %a0@,%d0
0bce: c01a                   andb %a2@+,%d0
0bd0: 8019                   orb %a1@+,%d0
0bd2: 10c0                   moveb %d0,%a0@+
0bd4: 1010                   moveb %a0@,%d0
0bd6: c01a                   andb %a2@+,%d0
0bd8: 8019                   orb %a1@+,%d0
0bda: 10c0                   moveb %d0,%a0@+
0bdc: 1010                   moveb %a0@,%d0
0bde: c01a                   andb %a2@+,%d0
0be0: 8019                   orb %a1@+,%d0
0be2: 10c0                   moveb %d0,%a0@+
0be4: 1010                   moveb %a0@,%d0
0be6: c01a                   andb %a2@+,%d0
0be8: 8019                   orb %a1@+,%d0
0bea: 10c0                   moveb %d0,%a0@+
0bec: d0fc 003c              addaw #60,%a0
0bf0: 1010                   moveb %a0@,%d0
0bf2: c01a                   andb %a2@+,%d0
0bf4: 8019                   orb %a1@+,%d0
0bf6: 10c0                   moveb %d0,%a0@+
0bf8: 1010                   moveb %a0@,%d0
0bfa: c01a                   andb %a2@+,%d0
0bfc: 8019                   orb %a1@+,%d0
0bfe: 10c0                   moveb %d0,%a0@+
0c00: 1010                   moveb %a0@,%d0
0c02: c01a                   andb %a2@+,%d0
0c04: 8019                   orb %a1@+,%d0
0c06: 10c0                   moveb %d0,%a0@+
0c08: 1010                   moveb %a0@,%d0
0c0a: c01a                   andb %a2@+,%d0
0c0c: 8019                   orb %a1@+,%d0
0c0e: 10c0                   moveb %d0,%a0@+
0c10: d0fc 003c              addaw #60,%a0
0c14: 1010                   moveb %a0@,%d0
0c16: c01a                   andb %a2@+,%d0
0c18: 8019                   orb %a1@+,%d0
0c1a: 10c0                   moveb %d0,%a0@+
0c1c: 1010                   moveb %a0@,%d0
0c1e: c01a                   andb %a2@+,%d0
0c20: 8019                   orb %a1@+,%d0
0c22: 10c0                   moveb %d0,%a0@+
0c24: 1010                   moveb %a0@,%d0
0c26: c01a                   andb %a2@+,%d0
0c28: 8019                   orb %a1@+,%d0
0c2a: 10c0                   moveb %d0,%a0@+
0c2c: 1010                   moveb %a0@,%d0
0c2e: c01a                   andb %a2@+,%d0
0c30: 8019                   orb %a1@+,%d0
0c32: 10c0                   moveb %d0,%a0@+
0c34: d0fc 003c              addaw #60,%a0
0c38: 1010                   moveb %a0@,%d0
0c3a: c01a                   andb %a2@+,%d0
0c3c: 8019                   orb %a1@+,%d0
0c3e: 10c0                   moveb %d0,%a0@+
0c40: 1010                   moveb %a0@,%d0
0c42: c01a                   andb %a2@+,%d0
0c44: 8019                   orb %a1@+,%d0
0c46: 10c0                   moveb %d0,%a0@+
0c48: 1010                   moveb %a0@,%d0
0c4a: c01a                   andb %a2@+,%d0
0c4c: 8019                   orb %a1@+,%d0
0c4e: 10c0                   moveb %d0,%a0@+
0c50: 1010                   moveb %a0@,%d0
0c52: c01a                   andb %a2@+,%d0
0c54: 8019                   orb %a1@+,%d0
0c56: 10c0                   moveb %d0,%a0@+
0c58: d0fc 003c              addaw #60,%a0
0c5c: 1010                   moveb %a0@,%d0
0c5e: c01a                   andb %a2@+,%d0
0c60: 8019                   orb %a1@+,%d0
0c62: 10c0                   moveb %d0,%a0@+
0c64: 1010                   moveb %a0@,%d0
0c66: c01a                   andb %a2@+,%d0
0c68: 8019                   orb %a1@+,%d0
0c6a: 10c0                   moveb %d0,%a0@+
0c6c: 1010                   moveb %a0@,%d0
0c6e: c01a                   andb %a2@+,%d0
0c70: 8019                   orb %a1@+,%d0
0c72: 10c0                   moveb %d0,%a0@+
0c74: 1010                   moveb %a0@,%d0
0c76: c01a                   andb %a2@+,%d0
0c78: 8019                   orb %a1@+,%d0
0c7a: 10c0                   moveb %d0,%a0@+
0c7c: d0fc 003c              addaw #60,%a0
0c80: 1010                   moveb %a0@,%d0
0c82: c01a                   andb %a2@+,%d0
0c84: 8019                   orb %a1@+,%d0
0c86: 10c0                   moveb %d0,%a0@+
0c88: 1010                   moveb %a0@,%d0
0c8a: c01a                   andb %a2@+,%d0
0c8c: 8019                   orb %a1@+,%d0
0c8e: 10c0                   moveb %d0,%a0@+
0c90: 1010                   moveb %a0@,%d0
0c92: c01a                   andb %a2@+,%d0
0c94: 8019                   orb %a1@+,%d0
0c96: 10c0                   moveb %d0,%a0@+
0c98: 1010                   moveb %a0@,%d0
0c9a: c01a                   andb %a2@+,%d0
0c9c: 8019                   orb %a1@+,%d0
0c9e: 10c0                   moveb %d0,%a0@+
0ca0: d0fc 003c              addaw #60,%a0
0ca4: 1010                   moveb %a0@,%d0
0ca6: c01a                   andb %a2@+,%d0
0ca8: 8019                   orb %a1@+,%d0
0caa: 10c0                   moveb %d0,%a0@+
0cac: 1010                   moveb %a0@,%d0
0cae: c01a                   andb %a2@+,%d0
0cb0: 8019                   orb %a1@+,%d0
0cb2: 10c0                   moveb %d0,%a0@+
0cb4: 1010                   moveb %a0@,%d0
0cb6: c01a                   andb %a2@+,%d0
0cb8: 8019                   orb %a1@+,%d0
0cba: 10c0                   moveb %d0,%a0@+
0cbc: 1010                   moveb %a0@,%d0
0cbe: c01a                   andb %a2@+,%d0
0cc0: 8019                   orb %a1@+,%d0
0cc2: 10c0                   moveb %d0,%a0@+
0cc4: d0fc 003c              addaw #60,%a0
0cc8: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
0ccc: dffc 0000 000c         addal #12,%sp
0cd2: 6000 0784              braw 0x1458
0cd6: 0c40 0028              cmpiw #40,%d0
0cda: 6600 039c              bnew 0x1078
0cde: 202d a1ce              movel %a5@(-24114),%d0
0ce2: 0680 0000 4e00         addil #19968,%d0
0ce8: 322e 0012              movew %fp@(18),%d1
0cec: 48c1                   extl %d1
0cee: d081                   addl %d1,%d0
0cf0: 2f00                   movel %d0,%sp@-
0cf2: 2f2e 000c              movel %fp@(12),%sp@-
0cf6: 2f2e 0008              movel %fp@(8),%sp@-
0cfa: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
0cfe: 246f 0010              moveal %sp@(16),%a2
0d02: 226f 0014              moveal %sp@(20),%a1
0d06: 206f 0018              moveal %sp@(24),%a0
0d0a: 1010                   moveb %a0@,%d0
0d0c: c01a                   andb %a2@+,%d0
0d0e: 8019                   orb %a1@+,%d0
0d10: 10c0                   moveb %d0,%a0@+
0d12: 1010                   moveb %a0@,%d0
0d14: c01a                   andb %a2@+,%d0
0d16: 8019                   orb %a1@+,%d0
0d18: 10c0                   moveb %d0,%a0@+
0d1a: 1010                   moveb %a0@,%d0
0d1c: c01a                   andb %a2@+,%d0
0d1e: 8019                   orb %a1@+,%d0
0d20: 10c0                   moveb %d0,%a0@+
0d22: 1010                   moveb %a0@,%d0
0d24: c01a                   andb %a2@+,%d0
0d26: 8019                   orb %a1@+,%d0
0d28: 10c0                   moveb %d0,%a0@+
0d2a: d0fc 003c              addaw #60,%a0
0d2e: 1010                   moveb %a0@,%d0
0d30: c01a                   andb %a2@+,%d0
0d32: 8019                   orb %a1@+,%d0
0d34: 10c0                   moveb %d0,%a0@+
0d36: 1010                   moveb %a0@,%d0
0d38: c01a                   andb %a2@+,%d0
0d3a: 8019                   orb %a1@+,%d0
0d3c: 10c0                   moveb %d0,%a0@+
0d3e: 1010                   moveb %a0@,%d0
0d40: c01a                   andb %a2@+,%d0
0d42: 8019                   orb %a1@+,%d0
0d44: 10c0                   moveb %d0,%a0@+
0d46: 1010                   moveb %a0@,%d0
0d48: c01a                   andb %a2@+,%d0
0d4a: 8019                   orb %a1@+,%d0
0d4c: 10c0                   moveb %d0,%a0@+
0d4e: d0fc 003c              addaw #60,%a0
0d52: 1010                   moveb %a0@,%d0
0d54: c01a                   andb %a2@+,%d0
0d56: 8019                   orb %a1@+,%d0
0d58: 10c0                   moveb %d0,%a0@+
0d5a: 1010                   moveb %a0@,%d0
0d5c: c01a                   andb %a2@+,%d0
0d5e: 8019                   orb %a1@+,%d0
0d60: 10c0                   moveb %d0,%a0@+
0d62: 1010                   moveb %a0@,%d0
0d64: c01a                   andb %a2@+,%d0
0d66: 8019                   orb %a1@+,%d0
0d68: 10c0                   moveb %d0,%a0@+
0d6a: 1010                   moveb %a0@,%d0
0d6c: c01a                   andb %a2@+,%d0
0d6e: 8019                   orb %a1@+,%d0
0d70: 10c0                   moveb %d0,%a0@+
0d72: d0fc 003c              addaw #60,%a0
0d76: 1010                   moveb %a0@,%d0
0d78: c01a                   andb %a2@+,%d0
0d7a: 8019                   orb %a1@+,%d0
0d7c: 10c0                   moveb %d0,%a0@+
0d7e: 1010                   moveb %a0@,%d0
0d80: c01a                   andb %a2@+,%d0
0d82: 8019                   orb %a1@+,%d0
0d84: 10c0                   moveb %d0,%a0@+
0d86: 1010                   moveb %a0@,%d0
0d88: c01a                   andb %a2@+,%d0
0d8a: 8019                   orb %a1@+,%d0
0d8c: 10c0                   moveb %d0,%a0@+
0d8e: 1010                   moveb %a0@,%d0
0d90: c01a                   andb %a2@+,%d0
0d92: 8019                   orb %a1@+,%d0
0d94: 10c0                   moveb %d0,%a0@+
0d96: d0fc 003c              addaw #60,%a0
0d9a: 1010                   moveb %a0@,%d0
0d9c: c01a                   andb %a2@+,%d0
0d9e: 8019                   orb %a1@+,%d0
0da0: 10c0                   moveb %d0,%a0@+
0da2: 1010                   moveb %a0@,%d0
0da4: c01a                   andb %a2@+,%d0
0da6: 8019                   orb %a1@+,%d0
0da8: 10c0                   moveb %d0,%a0@+
0daa: 1010                   moveb %a0@,%d0
0dac: c01a                   andb %a2@+,%d0
0dae: 8019                   orb %a1@+,%d0
0db0: 10c0                   moveb %d0,%a0@+
0db2: 1010                   moveb %a0@,%d0
0db4: c01a                   andb %a2@+,%d0
0db6: 8019                   orb %a1@+,%d0
0db8: 10c0                   moveb %d0,%a0@+
0dba: d0fc 003c              addaw #60,%a0
0dbe: 1010                   moveb %a0@,%d0
0dc0: c01a                   andb %a2@+,%d0
0dc2: 8019                   orb %a1@+,%d0
0dc4: 10c0                   moveb %d0,%a0@+
0dc6: 1010                   moveb %a0@,%d0
0dc8: c01a                   andb %a2@+,%d0
0dca: 8019                   orb %a1@+,%d0
0dcc: 10c0                   moveb %d0,%a0@+
0dce: 1010                   moveb %a0@,%d0
0dd0: c01a                   andb %a2@+,%d0
0dd2: 8019                   orb %a1@+,%d0
0dd4: 10c0                   moveb %d0,%a0@+
0dd6: 1010                   moveb %a0@,%d0
0dd8: c01a                   andb %a2@+,%d0
0dda: 8019                   orb %a1@+,%d0
0ddc: 10c0                   moveb %d0,%a0@+
0dde: d0fc 003c              addaw #60,%a0
0de2: 1010                   moveb %a0@,%d0
0de4: c01a                   andb %a2@+,%d0
0de6: 8019                   orb %a1@+,%d0
0de8: 10c0                   moveb %d0,%a0@+
0dea: 1010                   moveb %a0@,%d0
0dec: c01a                   andb %a2@+,%d0
0dee: 8019                   orb %a1@+,%d0
0df0: 10c0                   moveb %d0,%a0@+
0df2: 1010                   moveb %a0@,%d0
0df4: c01a                   andb %a2@+,%d0
0df6: 8019                   orb %a1@+,%d0
0df8: 10c0                   moveb %d0,%a0@+
0dfa: 1010                   moveb %a0@,%d0
0dfc: c01a                   andb %a2@+,%d0
0dfe: 8019                   orb %a1@+,%d0
0e00: 10c0                   moveb %d0,%a0@+
0e02: d0fc 003c              addaw #60,%a0
0e06: 1010                   moveb %a0@,%d0
0e08: c01a                   andb %a2@+,%d0
0e0a: 8019                   orb %a1@+,%d0
0e0c: 10c0                   moveb %d0,%a0@+
0e0e: 1010                   moveb %a0@,%d0
0e10: c01a                   andb %a2@+,%d0
0e12: 8019                   orb %a1@+,%d0
0e14: 10c0                   moveb %d0,%a0@+
0e16: 1010                   moveb %a0@,%d0
0e18: c01a                   andb %a2@+,%d0
0e1a: 8019                   orb %a1@+,%d0
0e1c: 10c0                   moveb %d0,%a0@+
0e1e: 1010                   moveb %a0@,%d0
0e20: c01a                   andb %a2@+,%d0
0e22: 8019                   orb %a1@+,%d0
0e24: 10c0                   moveb %d0,%a0@+
0e26: d0fc 003c              addaw #60,%a0
0e2a: 1010                   moveb %a0@,%d0
0e2c: c01a                   andb %a2@+,%d0
0e2e: 8019                   orb %a1@+,%d0
0e30: 10c0                   moveb %d0,%a0@+
0e32: 1010                   moveb %a0@,%d0
0e34: c01a                   andb %a2@+,%d0
0e36: 8019                   orb %a1@+,%d0
0e38: 10c0                   moveb %d0,%a0@+
0e3a: 1010                   moveb %a0@,%d0
0e3c: c01a                   andb %a2@+,%d0
0e3e: 8019                   orb %a1@+,%d0
0e40: 10c0                   moveb %d0,%a0@+
0e42: 1010                   moveb %a0@,%d0
0e44: c01a                   andb %a2@+,%d0
0e46: 8019                   orb %a1@+,%d0
0e48: 10c0                   moveb %d0,%a0@+
0e4a: d0fc 003c              addaw #60,%a0
0e4e: 1010                   moveb %a0@,%d0
0e50: c01a                   andb %a2@+,%d0
0e52: 8019                   orb %a1@+,%d0
0e54: 10c0                   moveb %d0,%a0@+
0e56: 1010                   moveb %a0@,%d0
0e58: c01a                   andb %a2@+,%d0
0e5a: 8019                   orb %a1@+,%d0
0e5c: 10c0                   moveb %d0,%a0@+
0e5e: 1010                   moveb %a0@,%d0
0e60: c01a                   andb %a2@+,%d0
0e62: 8019                   orb %a1@+,%d0
0e64: 10c0                   moveb %d0,%a0@+
0e66: 1010                   moveb %a0@,%d0
0e68: c01a                   andb %a2@+,%d0
0e6a: 8019                   orb %a1@+,%d0
0e6c: 10c0                   moveb %d0,%a0@+
0e6e: d0fc 003c              addaw #60,%a0
0e72: 1010                   moveb %a0@,%d0
0e74: c01a                   andb %a2@+,%d0
0e76: 8019                   orb %a1@+,%d0
0e78: 10c0                   moveb %d0,%a0@+
0e7a: 1010                   moveb %a0@,%d0
0e7c: c01a                   andb %a2@+,%d0
0e7e: 8019                   orb %a1@+,%d0
0e80: 10c0                   moveb %d0,%a0@+
0e82: 1010                   moveb %a0@,%d0
0e84: c01a                   andb %a2@+,%d0
0e86: 8019                   orb %a1@+,%d0
0e88: 10c0                   moveb %d0,%a0@+
0e8a: 1010                   moveb %a0@,%d0
0e8c: c01a                   andb %a2@+,%d0
0e8e: 8019                   orb %a1@+,%d0
0e90: 10c0                   moveb %d0,%a0@+
0e92: d0fc 003c              addaw #60,%a0
0e96: 1010                   moveb %a0@,%d0
0e98: c01a                   andb %a2@+,%d0
0e9a: 8019                   orb %a1@+,%d0
0e9c: 10c0                   moveb %d0,%a0@+
0e9e: 1010                   moveb %a0@,%d0
0ea0: c01a                   andb %a2@+,%d0
0ea2: 8019                   orb %a1@+,%d0
0ea4: 10c0                   moveb %d0,%a0@+
0ea6: 1010                   moveb %a0@,%d0
0ea8: c01a                   andb %a2@+,%d0
0eaa: 8019                   orb %a1@+,%d0
0eac: 10c0                   moveb %d0,%a0@+
0eae: 1010                   moveb %a0@,%d0
0eb0: c01a                   andb %a2@+,%d0
0eb2: 8019                   orb %a1@+,%d0
0eb4: 10c0                   moveb %d0,%a0@+
0eb6: d0fc 003c              addaw #60,%a0
0eba: 1010                   moveb %a0@,%d0
0ebc: c01a                   andb %a2@+,%d0
0ebe: 8019                   orb %a1@+,%d0
0ec0: 10c0                   moveb %d0,%a0@+
0ec2: 1010                   moveb %a0@,%d0
0ec4: c01a                   andb %a2@+,%d0
0ec6: 8019                   orb %a1@+,%d0
0ec8: 10c0                   moveb %d0,%a0@+
0eca: 1010                   moveb %a0@,%d0
0ecc: c01a                   andb %a2@+,%d0
0ece: 8019                   orb %a1@+,%d0
0ed0: 10c0                   moveb %d0,%a0@+
0ed2: 1010                   moveb %a0@,%d0
0ed4: c01a                   andb %a2@+,%d0
0ed6: 8019                   orb %a1@+,%d0
0ed8: 10c0                   moveb %d0,%a0@+
0eda: d0fc 003c              addaw #60,%a0
0ede: 1010                   moveb %a0@,%d0
0ee0: c01a                   andb %a2@+,%d0
0ee2: 8019                   orb %a1@+,%d0
0ee4: 10c0                   moveb %d0,%a0@+
0ee6: 1010                   moveb %a0@,%d0
0ee8: c01a                   andb %a2@+,%d0
0eea: 8019                   orb %a1@+,%d0
0eec: 10c0                   moveb %d0,%a0@+
0eee: 1010                   moveb %a0@,%d0
0ef0: c01a                   andb %a2@+,%d0
0ef2: 8019                   orb %a1@+,%d0
0ef4: 10c0                   moveb %d0,%a0@+
0ef6: 1010                   moveb %a0@,%d0
0ef8: c01a                   andb %a2@+,%d0
0efa: 8019                   orb %a1@+,%d0
0efc: 10c0                   moveb %d0,%a0@+
0efe: d0fc 003c              addaw #60,%a0
0f02: 1010                   moveb %a0@,%d0
0f04: c01a                   andb %a2@+,%d0
0f06: 8019                   orb %a1@+,%d0
0f08: 10c0                   moveb %d0,%a0@+
0f0a: 1010                   moveb %a0@,%d0
0f0c: c01a                   andb %a2@+,%d0
0f0e: 8019                   orb %a1@+,%d0
0f10: 10c0                   moveb %d0,%a0@+
0f12: 1010                   moveb %a0@,%d0
0f14: c01a                   andb %a2@+,%d0
0f16: 8019                   orb %a1@+,%d0
0f18: 10c0                   moveb %d0,%a0@+
0f1a: 1010                   moveb %a0@,%d0
0f1c: c01a                   andb %a2@+,%d0
0f1e: 8019                   orb %a1@+,%d0
0f20: 10c0                   moveb %d0,%a0@+
0f22: d0fc 003c              addaw #60,%a0
0f26: 1010                   moveb %a0@,%d0
0f28: c01a                   andb %a2@+,%d0
0f2a: 8019                   orb %a1@+,%d0
0f2c: 10c0                   moveb %d0,%a0@+
0f2e: 1010                   moveb %a0@,%d0
0f30: c01a                   andb %a2@+,%d0
0f32: 8019                   orb %a1@+,%d0
0f34: 10c0                   moveb %d0,%a0@+
0f36: 1010                   moveb %a0@,%d0
0f38: c01a                   andb %a2@+,%d0
0f3a: 8019                   orb %a1@+,%d0
0f3c: 10c0                   moveb %d0,%a0@+
0f3e: 1010                   moveb %a0@,%d0
0f40: c01a                   andb %a2@+,%d0
0f42: 8019                   orb %a1@+,%d0
0f44: 10c0                   moveb %d0,%a0@+
0f46: d0fc 003c              addaw #60,%a0
0f4a: 1010                   moveb %a0@,%d0
0f4c: c01a                   andb %a2@+,%d0
0f4e: 8019                   orb %a1@+,%d0
0f50: 10c0                   moveb %d0,%a0@+
0f52: 1010                   moveb %a0@,%d0
0f54: c01a                   andb %a2@+,%d0
0f56: 8019                   orb %a1@+,%d0
0f58: 10c0                   moveb %d0,%a0@+
0f5a: 1010                   moveb %a0@,%d0
0f5c: c01a                   andb %a2@+,%d0
0f5e: 8019                   orb %a1@+,%d0
0f60: 10c0                   moveb %d0,%a0@+
0f62: 1010                   moveb %a0@,%d0
0f64: c01a                   andb %a2@+,%d0
0f66: 8019                   orb %a1@+,%d0
0f68: 10c0                   moveb %d0,%a0@+
0f6a: d0fc 003c              addaw #60,%a0
0f6e: 1010                   moveb %a0@,%d0
0f70: c01a                   andb %a2@+,%d0
0f72: 8019                   orb %a1@+,%d0
0f74: 10c0                   moveb %d0,%a0@+
0f76: 1010                   moveb %a0@,%d0
0f78: c01a                   andb %a2@+,%d0
0f7a: 8019                   orb %a1@+,%d0
0f7c: 10c0                   moveb %d0,%a0@+
0f7e: 1010                   moveb %a0@,%d0
0f80: c01a                   andb %a2@+,%d0
0f82: 8019                   orb %a1@+,%d0
0f84: 10c0                   moveb %d0,%a0@+
0f86: 1010                   moveb %a0@,%d0
0f88: c01a                   andb %a2@+,%d0
0f8a: 8019                   orb %a1@+,%d0
0f8c: 10c0                   moveb %d0,%a0@+
0f8e: d0fc 003c              addaw #60,%a0
0f92: 1010                   moveb %a0@,%d0
0f94: c01a                   andb %a2@+,%d0
0f96: 8019                   orb %a1@+,%d0
0f98: 10c0                   moveb %d0,%a0@+
0f9a: 1010                   moveb %a0@,%d0
0f9c: c01a                   andb %a2@+,%d0
0f9e: 8019                   orb %a1@+,%d0
0fa0: 10c0                   moveb %d0,%a0@+
0fa2: 1010                   moveb %a0@,%d0
0fa4: c01a                   andb %a2@+,%d0
0fa6: 8019                   orb %a1@+,%d0
0fa8: 10c0                   moveb %d0,%a0@+
0faa: 1010                   moveb %a0@,%d0
0fac: c01a                   andb %a2@+,%d0
0fae: 8019                   orb %a1@+,%d0
0fb0: 10c0                   moveb %d0,%a0@+
0fb2: d0fc 003c              addaw #60,%a0
0fb6: 1010                   moveb %a0@,%d0
0fb8: c01a                   andb %a2@+,%d0
0fba: 8019                   orb %a1@+,%d0
0fbc: 10c0                   moveb %d0,%a0@+
0fbe: 1010                   moveb %a0@,%d0
0fc0: c01a                   andb %a2@+,%d0
0fc2: 8019                   orb %a1@+,%d0
0fc4: 10c0                   moveb %d0,%a0@+
0fc6: 1010                   moveb %a0@,%d0
0fc8: c01a                   andb %a2@+,%d0
0fca: 8019                   orb %a1@+,%d0
0fcc: 10c0                   moveb %d0,%a0@+
0fce: 1010                   moveb %a0@,%d0
0fd0: c01a                   andb %a2@+,%d0
0fd2: 8019                   orb %a1@+,%d0
0fd4: 10c0                   moveb %d0,%a0@+
0fd6: d0fc 003c              addaw #60,%a0
0fda: 1010                   moveb %a0@,%d0
0fdc: c01a                   andb %a2@+,%d0
0fde: 8019                   orb %a1@+,%d0
0fe0: 10c0                   moveb %d0,%a0@+
0fe2: 1010                   moveb %a0@,%d0
0fe4: c01a                   andb %a2@+,%d0
0fe6: 8019                   orb %a1@+,%d0
0fe8: 10c0                   moveb %d0,%a0@+
0fea: 1010                   moveb %a0@,%d0
0fec: c01a                   andb %a2@+,%d0
0fee: 8019                   orb %a1@+,%d0
0ff0: 10c0                   moveb %d0,%a0@+
0ff2: 1010                   moveb %a0@,%d0
0ff4: c01a                   andb %a2@+,%d0
0ff6: 8019                   orb %a1@+,%d0
0ff8: 10c0                   moveb %d0,%a0@+
0ffa: d0fc 003c              addaw #60,%a0
0ffe: 1010                   moveb %a0@,%d0
1000: c01a                   andb %a2@+,%d0
1002: 8019                   orb %a1@+,%d0
1004: 10c0                   moveb %d0,%a0@+
1006: 1010                   moveb %a0@,%d0
1008: c01a                   andb %a2@+,%d0
100a: 8019                   orb %a1@+,%d0
100c: 10c0                   moveb %d0,%a0@+
100e: 1010                   moveb %a0@,%d0
1010: c01a                   andb %a2@+,%d0
1012: 8019                   orb %a1@+,%d0
1014: 10c0                   moveb %d0,%a0@+
1016: 1010                   moveb %a0@,%d0
1018: c01a                   andb %a2@+,%d0
101a: 8019                   orb %a1@+,%d0
101c: 10c0                   moveb %d0,%a0@+
101e: d0fc 003c              addaw #60,%a0
1022: 1010                   moveb %a0@,%d0
1024: c01a                   andb %a2@+,%d0
1026: 8019                   orb %a1@+,%d0
1028: 10c0                   moveb %d0,%a0@+
102a: 1010                   moveb %a0@,%d0
102c: c01a                   andb %a2@+,%d0
102e: 8019                   orb %a1@+,%d0
1030: 10c0                   moveb %d0,%a0@+
1032: 1010                   moveb %a0@,%d0
1034: c01a                   andb %a2@+,%d0
1036: 8019                   orb %a1@+,%d0
1038: 10c0                   moveb %d0,%a0@+
103a: 1010                   moveb %a0@,%d0
103c: c01a                   andb %a2@+,%d0
103e: 8019                   orb %a1@+,%d0
1040: 10c0                   moveb %d0,%a0@+
1042: d0fc 003c              addaw #60,%a0
1046: 1010                   moveb %a0@,%d0
1048: c01a                   andb %a2@+,%d0
104a: 8019                   orb %a1@+,%d0
104c: 10c0                   moveb %d0,%a0@+
104e: 1010                   moveb %a0@,%d0
1050: c01a                   andb %a2@+,%d0
1052: 8019                   orb %a1@+,%d0
1054: 10c0                   moveb %d0,%a0@+
1056: 1010                   moveb %a0@,%d0
1058: c01a                   andb %a2@+,%d0
105a: 8019                   orb %a1@+,%d0
105c: 10c0                   moveb %d0,%a0@+
105e: 1010                   moveb %a0@,%d0
1060: c01a                   andb %a2@+,%d0
1062: 8019                   orb %a1@+,%d0
1064: 10c0                   moveb %d0,%a0@+
1066: d0fc 003c              addaw #60,%a0
106a: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
106e: dffc 0000 000c         addal #12,%sp
1074: 6000 03e2              braw 0x1458
1078: 0c40 0029              cmpiw #41,%d0
107c: 6600 027c              bnew 0x12fa
1080: 202d a1ce              movel %a5@(-24114),%d0
1084: 0680 0000 5000         addil #20480,%d0
108a: 322e 0012              movew %fp@(18),%d1
108e: 48c1                   extl %d1
1090: d081                   addl %d1,%d0
1092: 2f00                   movel %d0,%sp@-
1094: 2f2e 000c              movel %fp@(12),%sp@-
1098: 2f2e 0008              movel %fp@(8),%sp@-
109c: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
10a0: 246f 0010              moveal %sp@(16),%a2
10a4: 226f 0014              moveal %sp@(20),%a1
10a8: 206f 0018              moveal %sp@(24),%a0
10ac: 1010                   moveb %a0@,%d0
10ae: c01a                   andb %a2@+,%d0
10b0: 8019                   orb %a1@+,%d0
10b2: 10c0                   moveb %d0,%a0@+
10b4: 1010                   moveb %a0@,%d0
10b6: c01a                   andb %a2@+,%d0
10b8: 8019                   orb %a1@+,%d0
10ba: 10c0                   moveb %d0,%a0@+
10bc: 1010                   moveb %a0@,%d0
10be: c01a                   andb %a2@+,%d0
10c0: 8019                   orb %a1@+,%d0
10c2: 10c0                   moveb %d0,%a0@+
10c4: 1010                   moveb %a0@,%d0
10c6: c01a                   andb %a2@+,%d0
10c8: 8019                   orb %a1@+,%d0
10ca: 10c0                   moveb %d0,%a0@+
10cc: d0fc 003c              addaw #60,%a0
10d0: 1010                   moveb %a0@,%d0
10d2: c01a                   andb %a2@+,%d0
10d4: 8019                   orb %a1@+,%d0
10d6: 10c0                   moveb %d0,%a0@+
10d8: 1010                   moveb %a0@,%d0
10da: c01a                   andb %a2@+,%d0
10dc: 8019                   orb %a1@+,%d0
10de: 10c0                   moveb %d0,%a0@+
10e0: 1010                   moveb %a0@,%d0
10e2: c01a                   andb %a2@+,%d0
10e4: 8019                   orb %a1@+,%d0
10e6: 10c0                   moveb %d0,%a0@+
10e8: 1010                   moveb %a0@,%d0
10ea: c01a                   andb %a2@+,%d0
10ec: 8019                   orb %a1@+,%d0
10ee: 10c0                   moveb %d0,%a0@+
10f0: d0fc 003c              addaw #60,%a0
10f4: 1010                   moveb %a0@,%d0
10f6: c01a                   andb %a2@+,%d0
10f8: 8019                   orb %a1@+,%d0
10fa: 10c0                   moveb %d0,%a0@+
10fc: 1010                   moveb %a0@,%d0
10fe: c01a                   andb %a2@+,%d0
1100: 8019                   orb %a1@+,%d0
1102: 10c0                   moveb %d0,%a0@+
1104: 1010                   moveb %a0@,%d0
1106: c01a                   andb %a2@+,%d0
1108: 8019                   orb %a1@+,%d0
110a: 10c0                   moveb %d0,%a0@+
110c: 1010                   moveb %a0@,%d0
110e: c01a                   andb %a2@+,%d0
1110: 8019                   orb %a1@+,%d0
1112: 10c0                   moveb %d0,%a0@+
1114: d0fc 003c              addaw #60,%a0
1118: 1010                   moveb %a0@,%d0
111a: c01a                   andb %a2@+,%d0
111c: 8019                   orb %a1@+,%d0
111e: 10c0                   moveb %d0,%a0@+
1120: 1010                   moveb %a0@,%d0
1122: c01a                   andb %a2@+,%d0
1124: 8019                   orb %a1@+,%d0
1126: 10c0                   moveb %d0,%a0@+
1128: 1010                   moveb %a0@,%d0
112a: c01a                   andb %a2@+,%d0
112c: 8019                   orb %a1@+,%d0
112e: 10c0                   moveb %d0,%a0@+
1130: 1010                   moveb %a0@,%d0
1132: c01a                   andb %a2@+,%d0
1134: 8019                   orb %a1@+,%d0
1136: 10c0                   moveb %d0,%a0@+
1138: d0fc 003c              addaw #60,%a0
113c: 1010                   moveb %a0@,%d0
113e: c01a                   andb %a2@+,%d0
1140: 8019                   orb %a1@+,%d0
1142: 10c0                   moveb %d0,%a0@+
1144: 1010                   moveb %a0@,%d0
1146: c01a                   andb %a2@+,%d0
1148: 8019                   orb %a1@+,%d0
114a: 10c0                   moveb %d0,%a0@+
114c: 1010                   moveb %a0@,%d0
114e: c01a                   andb %a2@+,%d0
1150: 8019                   orb %a1@+,%d0
1152: 10c0                   moveb %d0,%a0@+
1154: 1010                   moveb %a0@,%d0
1156: c01a                   andb %a2@+,%d0
1158: 8019                   orb %a1@+,%d0
115a: 10c0                   moveb %d0,%a0@+
115c: d0fc 003c              addaw #60,%a0
1160: 1010                   moveb %a0@,%d0
1162: c01a                   andb %a2@+,%d0
1164: 8019                   orb %a1@+,%d0
1166: 10c0                   moveb %d0,%a0@+
1168: 1010                   moveb %a0@,%d0
116a: c01a                   andb %a2@+,%d0
116c: 8019                   orb %a1@+,%d0
116e: 10c0                   moveb %d0,%a0@+
1170: 1010                   moveb %a0@,%d0
1172: c01a                   andb %a2@+,%d0
1174: 8019                   orb %a1@+,%d0
1176: 10c0                   moveb %d0,%a0@+
1178: 1010                   moveb %a0@,%d0
117a: c01a                   andb %a2@+,%d0
117c: 8019                   orb %a1@+,%d0
117e: 10c0                   moveb %d0,%a0@+
1180: d0fc 003c              addaw #60,%a0
1184: 1010                   moveb %a0@,%d0
1186: c01a                   andb %a2@+,%d0
1188: 8019                   orb %a1@+,%d0
118a: 10c0                   moveb %d0,%a0@+
118c: 1010                   moveb %a0@,%d0
118e: c01a                   andb %a2@+,%d0
1190: 8019                   orb %a1@+,%d0
1192: 10c0                   moveb %d0,%a0@+
1194: 1010                   moveb %a0@,%d0
1196: c01a                   andb %a2@+,%d0
1198: 8019                   orb %a1@+,%d0
119a: 10c0                   moveb %d0,%a0@+
119c: 1010                   moveb %a0@,%d0
119e: c01a                   andb %a2@+,%d0
11a0: 8019                   orb %a1@+,%d0
11a2: 10c0                   moveb %d0,%a0@+
11a4: d0fc 003c              addaw #60,%a0
11a8: 1010                   moveb %a0@,%d0
11aa: c01a                   andb %a2@+,%d0
11ac: 8019                   orb %a1@+,%d0
11ae: 10c0                   moveb %d0,%a0@+
11b0: 1010                   moveb %a0@,%d0
11b2: c01a                   andb %a2@+,%d0
11b4: 8019                   orb %a1@+,%d0
11b6: 10c0                   moveb %d0,%a0@+
11b8: 1010                   moveb %a0@,%d0
11ba: c01a                   andb %a2@+,%d0
11bc: 8019                   orb %a1@+,%d0
11be: 10c0                   moveb %d0,%a0@+
11c0: 1010                   moveb %a0@,%d0
11c2: c01a                   andb %a2@+,%d0
11c4: 8019                   orb %a1@+,%d0
11c6: 10c0                   moveb %d0,%a0@+
11c8: d0fc 003c              addaw #60,%a0
11cc: 1010                   moveb %a0@,%d0
11ce: c01a                   andb %a2@+,%d0
11d0: 8019                   orb %a1@+,%d0
11d2: 10c0                   moveb %d0,%a0@+
11d4: 1010                   moveb %a0@,%d0
11d6: c01a                   andb %a2@+,%d0
11d8: 8019                   orb %a1@+,%d0
11da: 10c0                   moveb %d0,%a0@+
11dc: 1010                   moveb %a0@,%d0
11de: c01a                   andb %a2@+,%d0
11e0: 8019                   orb %a1@+,%d0
11e2: 10c0                   moveb %d0,%a0@+
11e4: 1010                   moveb %a0@,%d0
11e6: c01a                   andb %a2@+,%d0
11e8: 8019                   orb %a1@+,%d0
11ea: 10c0                   moveb %d0,%a0@+
11ec: d0fc 003c              addaw #60,%a0
11f0: 1010                   moveb %a0@,%d0
11f2: c01a                   andb %a2@+,%d0
11f4: 8019                   orb %a1@+,%d0
11f6: 10c0                   moveb %d0,%a0@+
11f8: 1010                   moveb %a0@,%d0
11fa: c01a                   andb %a2@+,%d0
11fc: 8019                   orb %a1@+,%d0
11fe: 10c0                   moveb %d0,%a0@+
1200: 1010                   moveb %a0@,%d0
1202: c01a                   andb %a2@+,%d0
1204: 8019                   orb %a1@+,%d0
1206: 10c0                   moveb %d0,%a0@+
1208: 1010                   moveb %a0@,%d0
120a: c01a                   andb %a2@+,%d0
120c: 8019                   orb %a1@+,%d0
120e: 10c0                   moveb %d0,%a0@+
1210: d0fc 003c              addaw #60,%a0
1214: 1010                   moveb %a0@,%d0
1216: c01a                   andb %a2@+,%d0
1218: 8019                   orb %a1@+,%d0
121a: 10c0                   moveb %d0,%a0@+
121c: 1010                   moveb %a0@,%d0
121e: c01a                   andb %a2@+,%d0
1220: 8019                   orb %a1@+,%d0
1222: 10c0                   moveb %d0,%a0@+
1224: 1010                   moveb %a0@,%d0
1226: c01a                   andb %a2@+,%d0
1228: 8019                   orb %a1@+,%d0
122a: 10c0                   moveb %d0,%a0@+
122c: 1010                   moveb %a0@,%d0
122e: c01a                   andb %a2@+,%d0
1230: 8019                   orb %a1@+,%d0
1232: 10c0                   moveb %d0,%a0@+
1234: d0fc 003c              addaw #60,%a0
1238: 1010                   moveb %a0@,%d0
123a: c01a                   andb %a2@+,%d0
123c: 8019                   orb %a1@+,%d0
123e: 10c0                   moveb %d0,%a0@+
1240: 1010                   moveb %a0@,%d0
1242: c01a                   andb %a2@+,%d0
1244: 8019                   orb %a1@+,%d0
1246: 10c0                   moveb %d0,%a0@+
1248: 1010                   moveb %a0@,%d0
124a: c01a                   andb %a2@+,%d0
124c: 8019                   orb %a1@+,%d0
124e: 10c0                   moveb %d0,%a0@+
1250: 1010                   moveb %a0@,%d0
1252: c01a                   andb %a2@+,%d0
1254: 8019                   orb %a1@+,%d0
1256: 10c0                   moveb %d0,%a0@+
1258: d0fc 003c              addaw #60,%a0
125c: 1010                   moveb %a0@,%d0
125e: c01a                   andb %a2@+,%d0
1260: 8019                   orb %a1@+,%d0
1262: 10c0                   moveb %d0,%a0@+
1264: 1010                   moveb %a0@,%d0
1266: c01a                   andb %a2@+,%d0
1268: 8019                   orb %a1@+,%d0
126a: 10c0                   moveb %d0,%a0@+
126c: 1010                   moveb %a0@,%d0
126e: c01a                   andb %a2@+,%d0
1270: 8019                   orb %a1@+,%d0
1272: 10c0                   moveb %d0,%a0@+
1274: 1010                   moveb %a0@,%d0
1276: c01a                   andb %a2@+,%d0
1278: 8019                   orb %a1@+,%d0
127a: 10c0                   moveb %d0,%a0@+
127c: d0fc 003c              addaw #60,%a0
1280: 1010                   moveb %a0@,%d0
1282: c01a                   andb %a2@+,%d0
1284: 8019                   orb %a1@+,%d0
1286: 10c0                   moveb %d0,%a0@+
1288: 1010                   moveb %a0@,%d0
128a: c01a                   andb %a2@+,%d0
128c: 8019                   orb %a1@+,%d0
128e: 10c0                   moveb %d0,%a0@+
1290: 1010                   moveb %a0@,%d0
1292: c01a                   andb %a2@+,%d0
1294: 8019                   orb %a1@+,%d0
1296: 10c0                   moveb %d0,%a0@+
1298: 1010                   moveb %a0@,%d0
129a: c01a                   andb %a2@+,%d0
129c: 8019                   orb %a1@+,%d0
129e: 10c0                   moveb %d0,%a0@+
12a0: d0fc 003c              addaw #60,%a0
12a4: 1010                   moveb %a0@,%d0
12a6: c01a                   andb %a2@+,%d0
12a8: 8019                   orb %a1@+,%d0
12aa: 10c0                   moveb %d0,%a0@+
12ac: 1010                   moveb %a0@,%d0
12ae: c01a                   andb %a2@+,%d0
12b0: 8019                   orb %a1@+,%d0
12b2: 10c0                   moveb %d0,%a0@+
12b4: 1010                   moveb %a0@,%d0
12b6: c01a                   andb %a2@+,%d0
12b8: 8019                   orb %a1@+,%d0
12ba: 10c0                   moveb %d0,%a0@+
12bc: 1010                   moveb %a0@,%d0
12be: c01a                   andb %a2@+,%d0
12c0: 8019                   orb %a1@+,%d0
12c2: 10c0                   moveb %d0,%a0@+
12c4: d0fc 003c              addaw #60,%a0
12c8: 1010                   moveb %a0@,%d0
12ca: c01a                   andb %a2@+,%d0
12cc: 8019                   orb %a1@+,%d0
12ce: 10c0                   moveb %d0,%a0@+
12d0: 1010                   moveb %a0@,%d0
12d2: c01a                   andb %a2@+,%d0
12d4: 8019                   orb %a1@+,%d0
12d6: 10c0                   moveb %d0,%a0@+
12d8: 1010                   moveb %a0@,%d0
12da: c01a                   andb %a2@+,%d0
12dc: 8019                   orb %a1@+,%d0
12de: 10c0                   moveb %d0,%a0@+
12e0: 1010                   moveb %a0@,%d0
12e2: c01a                   andb %a2@+,%d0
12e4: 8019                   orb %a1@+,%d0
12e6: 10c0                   moveb %d0,%a0@+
12e8: d0fc 003c              addaw #60,%a0
12ec: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
12f0: dffc 0000 000c         addal #12,%sp
12f6: 6000 0160              braw 0x1458
12fa: 0c40 002a              cmpiw #42,%d0
12fe: 6600 0158              bnew 0x1458
1302: 202d a1ce              movel %a5@(-24114),%d0
1306: 0680 0000 5200         addil #20992,%d0
130c: 322e 0012              movew %fp@(18),%d1
1310: 48c1                   extl %d1
1312: d081                   addl %d1,%d0
1314: 2f00                   movel %d0,%sp@-
1316: 2f2e 000c              movel %fp@(12),%sp@-
131a: 2f2e 0008              movel %fp@(8),%sp@-
131e: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
1322: 246f 0010              moveal %sp@(16),%a2
1326: 226f 0014              moveal %sp@(20),%a1
132a: 206f 0018              moveal %sp@(24),%a0
132e: 1010                   moveb %a0@,%d0
1330: c01a                   andb %a2@+,%d0
1332: 8019                   orb %a1@+,%d0
1334: 10c0                   moveb %d0,%a0@+
1336: 1010                   moveb %a0@,%d0
1338: c01a                   andb %a2@+,%d0
133a: 8019                   orb %a1@+,%d0
133c: 10c0                   moveb %d0,%a0@+
133e: 1010                   moveb %a0@,%d0
1340: c01a                   andb %a2@+,%d0
1342: 8019                   orb %a1@+,%d0
1344: 10c0                   moveb %d0,%a0@+
1346: 1010                   moveb %a0@,%d0
1348: c01a                   andb %a2@+,%d0
134a: 8019                   orb %a1@+,%d0
134c: 10c0                   moveb %d0,%a0@+
134e: d0fc 003c              addaw #60,%a0
1352: 1010                   moveb %a0@,%d0
1354: c01a                   andb %a2@+,%d0
1356: 8019                   orb %a1@+,%d0
1358: 10c0                   moveb %d0,%a0@+
135a: 1010                   moveb %a0@,%d0
135c: c01a                   andb %a2@+,%d0
135e: 8019                   orb %a1@+,%d0
1360: 10c0                   moveb %d0,%a0@+
1362: 1010                   moveb %a0@,%d0
1364: c01a                   andb %a2@+,%d0
1366: 8019                   orb %a1@+,%d0
1368: 10c0                   moveb %d0,%a0@+
136a: 1010                   moveb %a0@,%d0
136c: c01a                   andb %a2@+,%d0
136e: 8019                   orb %a1@+,%d0
1370: 10c0                   moveb %d0,%a0@+
1372: d0fc 003c              addaw #60,%a0
1376: 1010                   moveb %a0@,%d0
1378: c01a                   andb %a2@+,%d0
137a: 8019                   orb %a1@+,%d0
137c: 10c0                   moveb %d0,%a0@+
137e: 1010                   moveb %a0@,%d0
1380: c01a                   andb %a2@+,%d0
1382: 8019                   orb %a1@+,%d0
1384: 10c0                   moveb %d0,%a0@+
1386: 1010                   moveb %a0@,%d0
1388: c01a                   andb %a2@+,%d0
138a: 8019                   orb %a1@+,%d0
138c: 10c0                   moveb %d0,%a0@+
138e: 1010                   moveb %a0@,%d0
1390: c01a                   andb %a2@+,%d0
1392: 8019                   orb %a1@+,%d0
1394: 10c0                   moveb %d0,%a0@+
1396: d0fc 003c              addaw #60,%a0
139a: 1010                   moveb %a0@,%d0
139c: c01a                   andb %a2@+,%d0
139e: 8019                   orb %a1@+,%d0
13a0: 10c0                   moveb %d0,%a0@+
13a2: 1010                   moveb %a0@,%d0
13a4: c01a                   andb %a2@+,%d0
13a6: 8019                   orb %a1@+,%d0
13a8: 10c0                   moveb %d0,%a0@+
13aa: 1010                   moveb %a0@,%d0
13ac: c01a                   andb %a2@+,%d0
13ae: 8019                   orb %a1@+,%d0
13b0: 10c0                   moveb %d0,%a0@+
13b2: 1010                   moveb %a0@,%d0
13b4: c01a                   andb %a2@+,%d0
13b6: 8019                   orb %a1@+,%d0
13b8: 10c0                   moveb %d0,%a0@+
13ba: d0fc 003c              addaw #60,%a0
13be: 1010                   moveb %a0@,%d0
13c0: c01a                   andb %a2@+,%d0
13c2: 8019                   orb %a1@+,%d0
13c4: 10c0                   moveb %d0,%a0@+
13c6: 1010                   moveb %a0@,%d0
13c8: c01a                   andb %a2@+,%d0
13ca: 8019                   orb %a1@+,%d0
13cc: 10c0                   moveb %d0,%a0@+
13ce: 1010                   moveb %a0@,%d0
13d0: c01a                   andb %a2@+,%d0
13d2: 8019                   orb %a1@+,%d0
13d4: 10c0                   moveb %d0,%a0@+
13d6: 1010                   moveb %a0@,%d0
13d8: c01a                   andb %a2@+,%d0
13da: 8019                   orb %a1@+,%d0
13dc: 10c0                   moveb %d0,%a0@+
13de: d0fc 003c              addaw #60,%a0
13e2: 1010                   moveb %a0@,%d0
13e4: c01a                   andb %a2@+,%d0
13e6: 8019                   orb %a1@+,%d0
13e8: 10c0                   moveb %d0,%a0@+
13ea: 1010                   moveb %a0@,%d0
13ec: c01a                   andb %a2@+,%d0
13ee: 8019                   orb %a1@+,%d0
13f0: 10c0                   moveb %d0,%a0@+
13f2: 1010                   moveb %a0@,%d0
13f4: c01a                   andb %a2@+,%d0
13f6: 8019                   orb %a1@+,%d0
13f8: 10c0                   moveb %d0,%a0@+
13fa: 1010                   moveb %a0@,%d0
13fc: c01a                   andb %a2@+,%d0
13fe: 8019                   orb %a1@+,%d0
1400: 10c0                   moveb %d0,%a0@+
1402: d0fc 003c              addaw #60,%a0
1406: 1010                   moveb %a0@,%d0
1408: c01a                   andb %a2@+,%d0
140a: 8019                   orb %a1@+,%d0
140c: 10c0                   moveb %d0,%a0@+
140e: 1010                   moveb %a0@,%d0
1410: c01a                   andb %a2@+,%d0
1412: 8019                   orb %a1@+,%d0
1414: 10c0                   moveb %d0,%a0@+
1416: 1010                   moveb %a0@,%d0
1418: c01a                   andb %a2@+,%d0
141a: 8019                   orb %a1@+,%d0
141c: 10c0                   moveb %d0,%a0@+
141e: 1010                   moveb %a0@,%d0
1420: c01a                   andb %a2@+,%d0
1422: 8019                   orb %a1@+,%d0
1424: 10c0                   moveb %d0,%a0@+
1426: d0fc 003c              addaw #60,%a0
142a: 1010                   moveb %a0@,%d0
142c: c01a                   andb %a2@+,%d0
142e: 8019                   orb %a1@+,%d0
1430: 10c0                   moveb %d0,%a0@+
1432: 1010                   moveb %a0@,%d0
1434: c01a                   andb %a2@+,%d0
1436: 8019                   orb %a1@+,%d0
1438: 10c0                   moveb %d0,%a0@+
143a: 1010                   moveb %a0@,%d0
143c: c01a                   andb %a2@+,%d0
143e: 8019                   orb %a1@+,%d0
1440: 10c0                   moveb %d0,%a0@+
1442: 1010                   moveb %a0@,%d0
1444: c01a                   andb %a2@+,%d0
1446: 8019                   orb %a1@+,%d0
1448: 10c0                   moveb %d0,%a0@+
144a: d0fc 003c              addaw #60,%a0
144e: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
1452: dffc 0000 000c         addal #12,%sp
1458: 6000 53b6              braw 0x6810
145c: 0c40 005d              cmpiw #93,%d0
1460: 6600 09e2              bnew 0x1e44
1464: 302e 0010              movew %fp@(16),%d0
1468: 0c40 0001              cmpiw #1,%d0
146c: 6d00 024a              bltw 0x16b8
1470: 0c40 0027              cmpiw #39,%d0
1474: 6e00 0242              bgtw 0x16b8
1478: 302e 0010              movew %fp@(16),%d0
147c: 5340                   subqw #1,%d0
147e: 7209                   moveq #9,%d1
1480: e368                   lslw %d1,%d0
1482: 48c0                   extl %d0
1484: d0ad a1ce              addl %a5@(-24114),%d0
1488: 2f00                   movel %d0,%sp@-
148a: 202e 000c              movel %fp@(12),%d0
148e: 5680                   addql #3,%d0
1490: 2f00                   movel %d0,%sp@-
1492: 202e 0008              movel %fp@(8),%d0
1496: 5680                   addql #3,%d0
1498: 2f00                   movel %d0,%sp@-
149a: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
149e: 246f 0010              moveal %sp@(16),%a2
14a2: 226f 0014              moveal %sp@(20),%a1
14a6: 206f 0018              moveal %sp@(24),%a0
14aa: 1010                   moveb %a0@,%d0
14ac: c01a                   andb %a2@+,%d0
14ae: 8019                   orb %a1@+,%d0
14b0: 10c0                   moveb %d0,%a0@+
14b2: 5689                   addql #3,%a1
14b4: 568a                   addql #3,%a2
14b6: d0fc 003f              addaw #63,%a0
14ba: 1010                   moveb %a0@,%d0
14bc: c01a                   andb %a2@+,%d0
14be: 8019                   orb %a1@+,%d0
14c0: 10c0                   moveb %d0,%a0@+
14c2: 5689                   addql #3,%a1
14c4: 568a                   addql #3,%a2
14c6: d0fc 003f              addaw #63,%a0
14ca: 1010                   moveb %a0@,%d0
14cc: c01a                   andb %a2@+,%d0
14ce: 8019                   orb %a1@+,%d0
14d0: 10c0                   moveb %d0,%a0@+
14d2: 5689                   addql #3,%a1
14d4: 568a                   addql #3,%a2
14d6: d0fc 003f              addaw #63,%a0
14da: 1010                   moveb %a0@,%d0
14dc: c01a                   andb %a2@+,%d0
14de: 8019                   orb %a1@+,%d0
14e0: 10c0                   moveb %d0,%a0@+
14e2: 5689                   addql #3,%a1
14e4: 568a                   addql #3,%a2
14e6: d0fc 003f              addaw #63,%a0
14ea: 1010                   moveb %a0@,%d0
14ec: c01a                   andb %a2@+,%d0
14ee: 8019                   orb %a1@+,%d0
14f0: 10c0                   moveb %d0,%a0@+
14f2: 5689                   addql #3,%a1
14f4: 568a                   addql #3,%a2
14f6: d0fc 003f              addaw #63,%a0
14fa: 1010                   moveb %a0@,%d0
14fc: c01a                   andb %a2@+,%d0
14fe: 8019                   orb %a1@+,%d0
1500: 10c0                   moveb %d0,%a0@+
1502: 5689                   addql #3,%a1
1504: 568a                   addql #3,%a2
1506: d0fc 003f              addaw #63,%a0
150a: 1010                   moveb %a0@,%d0
150c: c01a                   andb %a2@+,%d0
150e: 8019                   orb %a1@+,%d0
1510: 10c0                   moveb %d0,%a0@+
1512: 5689                   addql #3,%a1
1514: 568a                   addql #3,%a2
1516: d0fc 003f              addaw #63,%a0
151a: 1010                   moveb %a0@,%d0
151c: c01a                   andb %a2@+,%d0
151e: 8019                   orb %a1@+,%d0
1520: 10c0                   moveb %d0,%a0@+
1522: 5689                   addql #3,%a1
1524: 568a                   addql #3,%a2
1526: d0fc 003f              addaw #63,%a0
152a: 1010                   moveb %a0@,%d0
152c: c01a                   andb %a2@+,%d0
152e: 8019                   orb %a1@+,%d0
1530: 10c0                   moveb %d0,%a0@+
1532: 5689                   addql #3,%a1
1534: 568a                   addql #3,%a2
1536: d0fc 003f              addaw #63,%a0
153a: 1010                   moveb %a0@,%d0
153c: c01a                   andb %a2@+,%d0
153e: 8019                   orb %a1@+,%d0
1540: 10c0                   moveb %d0,%a0@+
1542: 5689                   addql #3,%a1
1544: 568a                   addql #3,%a2
1546: d0fc 003f              addaw #63,%a0
154a: 1010                   moveb %a0@,%d0
154c: c01a                   andb %a2@+,%d0
154e: 8019                   orb %a1@+,%d0
1550: 10c0                   moveb %d0,%a0@+
1552: 5689                   addql #3,%a1
1554: 568a                   addql #3,%a2
1556: d0fc 003f              addaw #63,%a0
155a: 1010                   moveb %a0@,%d0
155c: c01a                   andb %a2@+,%d0
155e: 8019                   orb %a1@+,%d0
1560: 10c0                   moveb %d0,%a0@+
1562: 5689                   addql #3,%a1
1564: 568a                   addql #3,%a2
1566: d0fc 003f              addaw #63,%a0
156a: 1010                   moveb %a0@,%d0
156c: c01a                   andb %a2@+,%d0
156e: 8019                   orb %a1@+,%d0
1570: 10c0                   moveb %d0,%a0@+
1572: 5689                   addql #3,%a1
1574: 568a                   addql #3,%a2
1576: d0fc 003f              addaw #63,%a0
157a: 1010                   moveb %a0@,%d0
157c: c01a                   andb %a2@+,%d0
157e: 8019                   orb %a1@+,%d0
1580: 10c0                   moveb %d0,%a0@+
1582: 5689                   addql #3,%a1
1584: 568a                   addql #3,%a2
1586: d0fc 003f              addaw #63,%a0
158a: 1010                   moveb %a0@,%d0
158c: c01a                   andb %a2@+,%d0
158e: 8019                   orb %a1@+,%d0
1590: 10c0                   moveb %d0,%a0@+
1592: 5689                   addql #3,%a1
1594: 568a                   addql #3,%a2
1596: d0fc 003f              addaw #63,%a0
159a: 1010                   moveb %a0@,%d0
159c: c01a                   andb %a2@+,%d0
159e: 8019                   orb %a1@+,%d0
15a0: 10c0                   moveb %d0,%a0@+
15a2: 5689                   addql #3,%a1
15a4: 568a                   addql #3,%a2
15a6: d0fc 003f              addaw #63,%a0
15aa: 1010                   moveb %a0@,%d0
15ac: c01a                   andb %a2@+,%d0
15ae: 8019                   orb %a1@+,%d0
15b0: 10c0                   moveb %d0,%a0@+
15b2: 5689                   addql #3,%a1
15b4: 568a                   addql #3,%a2
15b6: d0fc 003f              addaw #63,%a0
15ba: 1010                   moveb %a0@,%d0
15bc: c01a                   andb %a2@+,%d0
15be: 8019                   orb %a1@+,%d0
15c0: 10c0                   moveb %d0,%a0@+
15c2: 5689                   addql #3,%a1
15c4: 568a                   addql #3,%a2
15c6: d0fc 003f              addaw #63,%a0
15ca: 1010                   moveb %a0@,%d0
15cc: c01a                   andb %a2@+,%d0
15ce: 8019                   orb %a1@+,%d0
15d0: 10c0                   moveb %d0,%a0@+
15d2: 5689                   addql #3,%a1
15d4: 568a                   addql #3,%a2
15d6: d0fc 003f              addaw #63,%a0
15da: 1010                   moveb %a0@,%d0
15dc: c01a                   andb %a2@+,%d0
15de: 8019                   orb %a1@+,%d0
15e0: 10c0                   moveb %d0,%a0@+
15e2: 5689                   addql #3,%a1
15e4: 568a                   addql #3,%a2
15e6: d0fc 003f              addaw #63,%a0
15ea: 1010                   moveb %a0@,%d0
15ec: c01a                   andb %a2@+,%d0
15ee: 8019                   orb %a1@+,%d0
15f0: 10c0                   moveb %d0,%a0@+
15f2: 5689                   addql #3,%a1
15f4: 568a                   addql #3,%a2
15f6: d0fc 003f              addaw #63,%a0
15fa: 1010                   moveb %a0@,%d0
15fc: c01a                   andb %a2@+,%d0
15fe: 8019                   orb %a1@+,%d0
1600: 10c0                   moveb %d0,%a0@+
1602: 5689                   addql #3,%a1
1604: 568a                   addql #3,%a2
1606: d0fc 003f              addaw #63,%a0
160a: 1010                   moveb %a0@,%d0
160c: c01a                   andb %a2@+,%d0
160e: 8019                   orb %a1@+,%d0
1610: 10c0                   moveb %d0,%a0@+
1612: 5689                   addql #3,%a1
1614: 568a                   addql #3,%a2
1616: d0fc 003f              addaw #63,%a0
161a: 1010                   moveb %a0@,%d0
161c: c01a                   andb %a2@+,%d0
161e: 8019                   orb %a1@+,%d0
1620: 10c0                   moveb %d0,%a0@+
1622: 5689                   addql #3,%a1
1624: 568a                   addql #3,%a2
1626: d0fc 003f              addaw #63,%a0
162a: 1010                   moveb %a0@,%d0
162c: c01a                   andb %a2@+,%d0
162e: 8019                   orb %a1@+,%d0
1630: 10c0                   moveb %d0,%a0@+
1632: 5689                   addql #3,%a1
1634: 568a                   addql #3,%a2
1636: d0fc 003f              addaw #63,%a0
163a: 1010                   moveb %a0@,%d0
163c: c01a                   andb %a2@+,%d0
163e: 8019                   orb %a1@+,%d0
1640: 10c0                   moveb %d0,%a0@+
1642: 5689                   addql #3,%a1
1644: 568a                   addql #3,%a2
1646: d0fc 003f              addaw #63,%a0
164a: 1010                   moveb %a0@,%d0
164c: c01a                   andb %a2@+,%d0
164e: 8019                   orb %a1@+,%d0
1650: 10c0                   moveb %d0,%a0@+
1652: 5689                   addql #3,%a1
1654: 568a                   addql #3,%a2
1656: d0fc 003f              addaw #63,%a0
165a: 1010                   moveb %a0@,%d0
165c: c01a                   andb %a2@+,%d0
165e: 8019                   orb %a1@+,%d0
1660: 10c0                   moveb %d0,%a0@+
1662: 5689                   addql #3,%a1
1664: 568a                   addql #3,%a2
1666: d0fc 003f              addaw #63,%a0
166a: 1010                   moveb %a0@,%d0
166c: c01a                   andb %a2@+,%d0
166e: 8019                   orb %a1@+,%d0
1670: 10c0                   moveb %d0,%a0@+
1672: 5689                   addql #3,%a1
1674: 568a                   addql #3,%a2
1676: d0fc 003f              addaw #63,%a0
167a: 1010                   moveb %a0@,%d0
167c: c01a                   andb %a2@+,%d0
167e: 8019                   orb %a1@+,%d0
1680: 10c0                   moveb %d0,%a0@+
1682: 5689                   addql #3,%a1
1684: 568a                   addql #3,%a2
1686: d0fc 003f              addaw #63,%a0
168a: 1010                   moveb %a0@,%d0
168c: c01a                   andb %a2@+,%d0
168e: 8019                   orb %a1@+,%d0
1690: 10c0                   moveb %d0,%a0@+
1692: 5689                   addql #3,%a1
1694: 568a                   addql #3,%a2
1696: d0fc 003f              addaw #63,%a0
169a: 1010                   moveb %a0@,%d0
169c: c01a                   andb %a2@+,%d0
169e: 8019                   orb %a1@+,%d0
16a0: 10c0                   moveb %d0,%a0@+
16a2: 5689                   addql #3,%a1
16a4: 568a                   addql #3,%a2
16a6: d0fc 003f              addaw #63,%a0
16aa: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
16ae: dffc 0000 000c         addal #12,%sp
16b4: 6000 078a              braw 0x1e40
16b8: 0c40 005e              cmpiw #94,%d0
16bc: 6600 00c0              bnew 0x177e
16c0: 2f2d a1ce              movel %a5@(-24114),%sp@-
16c4: 202e 000c              movel %fp@(12),%d0
16c8: 0680 0000 0060         addil #96,%d0
16ce: 5680                   addql #3,%d0
16d0: 2f00                   movel %d0,%sp@-
16d2: 202e 0008              movel %fp@(8),%d0
16d6: 0680 0000 0060         addil #96,%d0
16dc: 5680                   addql #3,%d0
16de: 2f00                   movel %d0,%sp@-
16e0: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
16e4: 246f 0010              moveal %sp@(16),%a2
16e8: 226f 0014              moveal %sp@(20),%a1
16ec: 206f 0018              moveal %sp@(24),%a0
16f0: 1010                   moveb %a0@,%d0
16f2: c01a                   andb %a2@+,%d0
16f4: 8019                   orb %a1@+,%d0
16f6: 10c0                   moveb %d0,%a0@+
16f8: 5689                   addql #3,%a1
16fa: 568a                   addql #3,%a2
16fc: d0fc 003f              addaw #63,%a0
1700: 1010                   moveb %a0@,%d0
1702: c01a                   andb %a2@+,%d0
1704: 8019                   orb %a1@+,%d0
1706: 10c0                   moveb %d0,%a0@+
1708: 5689                   addql #3,%a1
170a: 568a                   addql #3,%a2
170c: d0fc 003f              addaw #63,%a0
1710: 1010                   moveb %a0@,%d0
1712: c01a                   andb %a2@+,%d0
1714: 8019                   orb %a1@+,%d0
1716: 10c0                   moveb %d0,%a0@+
1718: 5689                   addql #3,%a1
171a: 568a                   addql #3,%a2
171c: d0fc 003f              addaw #63,%a0
1720: 1010                   moveb %a0@,%d0
1722: c01a                   andb %a2@+,%d0
1724: 8019                   orb %a1@+,%d0
1726: 10c0                   moveb %d0,%a0@+
1728: 5689                   addql #3,%a1
172a: 568a                   addql #3,%a2
172c: d0fc 003f              addaw #63,%a0
1730: 1010                   moveb %a0@,%d0
1732: c01a                   andb %a2@+,%d0
1734: 8019                   orb %a1@+,%d0
1736: 10c0                   moveb %d0,%a0@+
1738: 5689                   addql #3,%a1
173a: 568a                   addql #3,%a2
173c: d0fc 003f              addaw #63,%a0
1740: 1010                   moveb %a0@,%d0
1742: c01a                   andb %a2@+,%d0
1744: 8019                   orb %a1@+,%d0
1746: 10c0                   moveb %d0,%a0@+
1748: 5689                   addql #3,%a1
174a: 568a                   addql #3,%a2
174c: d0fc 003f              addaw #63,%a0
1750: 1010                   moveb %a0@,%d0
1752: c01a                   andb %a2@+,%d0
1754: 8019                   orb %a1@+,%d0
1756: 10c0                   moveb %d0,%a0@+
1758: 5689                   addql #3,%a1
175a: 568a                   addql #3,%a2
175c: d0fc 003f              addaw #63,%a0
1760: 1010                   moveb %a0@,%d0
1762: c01a                   andb %a2@+,%d0
1764: 8019                   orb %a1@+,%d0
1766: 10c0                   moveb %d0,%a0@+
1768: 5689                   addql #3,%a1
176a: 568a                   addql #3,%a2
176c: d0fc 003f              addaw #63,%a0
1770: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
1774: dffc 0000 000c         addal #12,%sp
177a: 6000 06c4              braw 0x1e40
177e: 0c40 005f              cmpiw #95,%d0
1782: 6600 0140              bnew 0x18c4
1786: 2f2d a1ce              movel %a5@(-24114),%sp@-
178a: 202e 000c              movel %fp@(12),%d0
178e: 0680 0000 0040         addil #64,%d0
1794: 5680                   addql #3,%d0
1796: 2f00                   movel %d0,%sp@-
1798: 202e 0008              movel %fp@(8),%d0
179c: 0680 0000 0040         addil #64,%d0
17a2: 5680                   addql #3,%d0
17a4: 2f00                   movel %d0,%sp@-
17a6: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
17aa: 246f 0010              moveal %sp@(16),%a2
17ae: 226f 0014              moveal %sp@(20),%a1
17b2: 206f 0018              moveal %sp@(24),%a0
17b6: 1010                   moveb %a0@,%d0
17b8: c01a                   andb %a2@+,%d0
17ba: 8019                   orb %a1@+,%d0
17bc: 10c0                   moveb %d0,%a0@+
17be: 5689                   addql #3,%a1
17c0: 568a                   addql #3,%a2
17c2: d0fc 003f              addaw #63,%a0
17c6: 1010                   moveb %a0@,%d0
17c8: c01a                   andb %a2@+,%d0
17ca: 8019                   orb %a1@+,%d0
17cc: 10c0                   moveb %d0,%a0@+
17ce: 5689                   addql #3,%a1
17d0: 568a                   addql #3,%a2
17d2: d0fc 003f              addaw #63,%a0
17d6: 1010                   moveb %a0@,%d0
17d8: c01a                   andb %a2@+,%d0
17da: 8019                   orb %a1@+,%d0
17dc: 10c0                   moveb %d0,%a0@+
17de: 5689                   addql #3,%a1
17e0: 568a                   addql #3,%a2
17e2: d0fc 003f              addaw #63,%a0
17e6: 1010                   moveb %a0@,%d0
17e8: c01a                   andb %a2@+,%d0
17ea: 8019                   orb %a1@+,%d0
17ec: 10c0                   moveb %d0,%a0@+
17ee: 5689                   addql #3,%a1
17f0: 568a                   addql #3,%a2
17f2: d0fc 003f              addaw #63,%a0
17f6: 1010                   moveb %a0@,%d0
17f8: c01a                   andb %a2@+,%d0
17fa: 8019                   orb %a1@+,%d0
17fc: 10c0                   moveb %d0,%a0@+
17fe: 5689                   addql #3,%a1
1800: 568a                   addql #3,%a2
1802: d0fc 003f              addaw #63,%a0
1806: 1010                   moveb %a0@,%d0
1808: c01a                   andb %a2@+,%d0
180a: 8019                   orb %a1@+,%d0
180c: 10c0                   moveb %d0,%a0@+
180e: 5689                   addql #3,%a1
1810: 568a                   addql #3,%a2
1812: d0fc 003f              addaw #63,%a0
1816: 1010                   moveb %a0@,%d0
1818: c01a                   andb %a2@+,%d0
181a: 8019                   orb %a1@+,%d0
181c: 10c0                   moveb %d0,%a0@+
181e: 5689                   addql #3,%a1
1820: 568a                   addql #3,%a2
1822: d0fc 003f              addaw #63,%a0
1826: 1010                   moveb %a0@,%d0
1828: c01a                   andb %a2@+,%d0
182a: 8019                   orb %a1@+,%d0
182c: 10c0                   moveb %d0,%a0@+
182e: 5689                   addql #3,%a1
1830: 568a                   addql #3,%a2
1832: d0fc 003f              addaw #63,%a0
1836: 1010                   moveb %a0@,%d0
1838: c01a                   andb %a2@+,%d0
183a: 8019                   orb %a1@+,%d0
183c: 10c0                   moveb %d0,%a0@+
183e: 5689                   addql #3,%a1
1840: 568a                   addql #3,%a2
1842: d0fc 003f              addaw #63,%a0
1846: 1010                   moveb %a0@,%d0
1848: c01a                   andb %a2@+,%d0
184a: 8019                   orb %a1@+,%d0
184c: 10c0                   moveb %d0,%a0@+
184e: 5689                   addql #3,%a1
1850: 568a                   addql #3,%a2
1852: d0fc 003f              addaw #63,%a0
1856: 1010                   moveb %a0@,%d0
1858: c01a                   andb %a2@+,%d0
185a: 8019                   orb %a1@+,%d0
185c: 10c0                   moveb %d0,%a0@+
185e: 5689                   addql #3,%a1
1860: 568a                   addql #3,%a2
1862: d0fc 003f              addaw #63,%a0
1866: 1010                   moveb %a0@,%d0
1868: c01a                   andb %a2@+,%d0
186a: 8019                   orb %a1@+,%d0
186c: 10c0                   moveb %d0,%a0@+
186e: 5689                   addql #3,%a1
1870: 568a                   addql #3,%a2
1872: d0fc 003f              addaw #63,%a0
1876: 1010                   moveb %a0@,%d0
1878: c01a                   andb %a2@+,%d0
187a: 8019                   orb %a1@+,%d0
187c: 10c0                   moveb %d0,%a0@+
187e: 5689                   addql #3,%a1
1880: 568a                   addql #3,%a2
1882: d0fc 003f              addaw #63,%a0
1886: 1010                   moveb %a0@,%d0
1888: c01a                   andb %a2@+,%d0
188a: 8019                   orb %a1@+,%d0
188c: 10c0                   moveb %d0,%a0@+
188e: 5689                   addql #3,%a1
1890: 568a                   addql #3,%a2
1892: d0fc 003f              addaw #63,%a0
1896: 1010                   moveb %a0@,%d0
1898: c01a                   andb %a2@+,%d0
189a: 8019                   orb %a1@+,%d0
189c: 10c0                   moveb %d0,%a0@+
189e: 5689                   addql #3,%a1
18a0: 568a                   addql #3,%a2
18a2: d0fc 003f              addaw #63,%a0
18a6: 1010                   moveb %a0@,%d0
18a8: c01a                   andb %a2@+,%d0
18aa: 8019                   orb %a1@+,%d0
18ac: 10c0                   moveb %d0,%a0@+
18ae: 5689                   addql #3,%a1
18b0: 568a                   addql #3,%a2
18b2: d0fc 003f              addaw #63,%a0
18b6: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
18ba: dffc 0000 000c         addal #12,%sp
18c0: 6000 057e              braw 0x1e40
18c4: 0c40 0000              cmpiw #0,%d0
18c8: 6600 01c0              bnew 0x1a8a
18cc: 2f2d a1ce              movel %a5@(-24114),%sp@-
18d0: 202e 000c              movel %fp@(12),%d0
18d4: 0680 0000 0020         addil #32,%d0
18da: 5680                   addql #3,%d0
18dc: 2f00                   movel %d0,%sp@-
18de: 202e 0008              movel %fp@(8),%d0
18e2: 0680 0000 0020         addil #32,%d0
18e8: 5680                   addql #3,%d0
18ea: 2f00                   movel %d0,%sp@-
18ec: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
18f0: 246f 0010              moveal %sp@(16),%a2
18f4: 226f 0014              moveal %sp@(20),%a1
18f8: 206f 0018              moveal %sp@(24),%a0
18fc: 1010                   moveb %a0@,%d0
18fe: c01a                   andb %a2@+,%d0
1900: 8019                   orb %a1@+,%d0
1902: 10c0                   moveb %d0,%a0@+
1904: 5689                   addql #3,%a1
1906: 568a                   addql #3,%a2
1908: d0fc 003f              addaw #63,%a0
190c: 1010                   moveb %a0@,%d0
190e: c01a                   andb %a2@+,%d0
1910: 8019                   orb %a1@+,%d0
1912: 10c0                   moveb %d0,%a0@+
1914: 5689                   addql #3,%a1
1916: 568a                   addql #3,%a2
1918: d0fc 003f              addaw #63,%a0
191c: 1010                   moveb %a0@,%d0
191e: c01a                   andb %a2@+,%d0
1920: 8019                   orb %a1@+,%d0
1922: 10c0                   moveb %d0,%a0@+
1924: 5689                   addql #3,%a1
1926: 568a                   addql #3,%a2
1928: d0fc 003f              addaw #63,%a0
192c: 1010                   moveb %a0@,%d0
192e: c01a                   andb %a2@+,%d0
1930: 8019                   orb %a1@+,%d0
1932: 10c0                   moveb %d0,%a0@+
1934: 5689                   addql #3,%a1
1936: 568a                   addql #3,%a2
1938: d0fc 003f              addaw #63,%a0
193c: 1010                   moveb %a0@,%d0
193e: c01a                   andb %a2@+,%d0
1940: 8019                   orb %a1@+,%d0
1942: 10c0                   moveb %d0,%a0@+
1944: 5689                   addql #3,%a1
1946: 568a                   addql #3,%a2
1948: d0fc 003f              addaw #63,%a0
194c: 1010                   moveb %a0@,%d0
194e: c01a                   andb %a2@+,%d0
1950: 8019                   orb %a1@+,%d0
1952: 10c0                   moveb %d0,%a0@+
1954: 5689                   addql #3,%a1
1956: 568a                   addql #3,%a2
1958: d0fc 003f              addaw #63,%a0
195c: 1010                   moveb %a0@,%d0
195e: c01a                   andb %a2@+,%d0
1960: 8019                   orb %a1@+,%d0
1962: 10c0                   moveb %d0,%a0@+
1964: 5689                   addql #3,%a1
1966: 568a                   addql #3,%a2
1968: d0fc 003f              addaw #63,%a0
196c: 1010                   moveb %a0@,%d0
196e: c01a                   andb %a2@+,%d0
1970: 8019                   orb %a1@+,%d0
1972: 10c0                   moveb %d0,%a0@+
1974: 5689                   addql #3,%a1
1976: 568a                   addql #3,%a2
1978: d0fc 003f              addaw #63,%a0
197c: 1010                   moveb %a0@,%d0
197e: c01a                   andb %a2@+,%d0
1980: 8019                   orb %a1@+,%d0
1982: 10c0                   moveb %d0,%a0@+
1984: 5689                   addql #3,%a1
1986: 568a                   addql #3,%a2
1988: d0fc 003f              addaw #63,%a0
198c: 1010                   moveb %a0@,%d0
198e: c01a                   andb %a2@+,%d0
1990: 8019                   orb %a1@+,%d0
1992: 10c0                   moveb %d0,%a0@+
1994: 5689                   addql #3,%a1
1996: 568a                   addql #3,%a2
1998: d0fc 003f              addaw #63,%a0
199c: 1010                   moveb %a0@,%d0
199e: c01a                   andb %a2@+,%d0
19a0: 8019                   orb %a1@+,%d0
19a2: 10c0                   moveb %d0,%a0@+
19a4: 5689                   addql #3,%a1
19a6: 568a                   addql #3,%a2
19a8: d0fc 003f              addaw #63,%a0
19ac: 1010                   moveb %a0@,%d0
19ae: c01a                   andb %a2@+,%d0
19b0: 8019                   orb %a1@+,%d0
19b2: 10c0                   moveb %d0,%a0@+
19b4: 5689                   addql #3,%a1
19b6: 568a                   addql #3,%a2
19b8: d0fc 003f              addaw #63,%a0
19bc: 1010                   moveb %a0@,%d0
19be: c01a                   andb %a2@+,%d0
19c0: 8019                   orb %a1@+,%d0
19c2: 10c0                   moveb %d0,%a0@+
19c4: 5689                   addql #3,%a1
19c6: 568a                   addql #3,%a2
19c8: d0fc 003f              addaw #63,%a0
19cc: 1010                   moveb %a0@,%d0
19ce: c01a                   andb %a2@+,%d0
19d0: 8019                   orb %a1@+,%d0
19d2: 10c0                   moveb %d0,%a0@+
19d4: 5689                   addql #3,%a1
19d6: 568a                   addql #3,%a2
19d8: d0fc 003f              addaw #63,%a0
19dc: 1010                   moveb %a0@,%d0
19de: c01a                   andb %a2@+,%d0
19e0: 8019                   orb %a1@+,%d0
19e2: 10c0                   moveb %d0,%a0@+
19e4: 5689                   addql #3,%a1
19e6: 568a                   addql #3,%a2
19e8: d0fc 003f              addaw #63,%a0
19ec: 1010                   moveb %a0@,%d0
19ee: c01a                   andb %a2@+,%d0
19f0: 8019                   orb %a1@+,%d0
19f2: 10c0                   moveb %d0,%a0@+
19f4: 5689                   addql #3,%a1
19f6: 568a                   addql #3,%a2
19f8: d0fc 003f              addaw #63,%a0
19fc: 1010                   moveb %a0@,%d0
19fe: c01a                   andb %a2@+,%d0
1a00: 8019                   orb %a1@+,%d0
1a02: 10c0                   moveb %d0,%a0@+
1a04: 5689                   addql #3,%a1
1a06: 568a                   addql #3,%a2
1a08: d0fc 003f              addaw #63,%a0
1a0c: 1010                   moveb %a0@,%d0
1a0e: c01a                   andb %a2@+,%d0
1a10: 8019                   orb %a1@+,%d0
1a12: 10c0                   moveb %d0,%a0@+
1a14: 5689                   addql #3,%a1
1a16: 568a                   addql #3,%a2
1a18: d0fc 003f              addaw #63,%a0
1a1c: 1010                   moveb %a0@,%d0
1a1e: c01a                   andb %a2@+,%d0
1a20: 8019                   orb %a1@+,%d0
1a22: 10c0                   moveb %d0,%a0@+
1a24: 5689                   addql #3,%a1
1a26: 568a                   addql #3,%a2
1a28: d0fc 003f              addaw #63,%a0
1a2c: 1010                   moveb %a0@,%d0
1a2e: c01a                   andb %a2@+,%d0
1a30: 8019                   orb %a1@+,%d0
1a32: 10c0                   moveb %d0,%a0@+
1a34: 5689                   addql #3,%a1
1a36: 568a                   addql #3,%a2
1a38: d0fc 003f              addaw #63,%a0
1a3c: 1010                   moveb %a0@,%d0
1a3e: c01a                   andb %a2@+,%d0
1a40: 8019                   orb %a1@+,%d0
1a42: 10c0                   moveb %d0,%a0@+
1a44: 5689                   addql #3,%a1
1a46: 568a                   addql #3,%a2
1a48: d0fc 003f              addaw #63,%a0
1a4c: 1010                   moveb %a0@,%d0
1a4e: c01a                   andb %a2@+,%d0
1a50: 8019                   orb %a1@+,%d0
1a52: 10c0                   moveb %d0,%a0@+
1a54: 5689                   addql #3,%a1
1a56: 568a                   addql #3,%a2
1a58: d0fc 003f              addaw #63,%a0
1a5c: 1010                   moveb %a0@,%d0
1a5e: c01a                   andb %a2@+,%d0
1a60: 8019                   orb %a1@+,%d0
1a62: 10c0                   moveb %d0,%a0@+
1a64: 5689                   addql #3,%a1
1a66: 568a                   addql #3,%a2
1a68: d0fc 003f              addaw #63,%a0
1a6c: 1010                   moveb %a0@,%d0
1a6e: c01a                   andb %a2@+,%d0
1a70: 8019                   orb %a1@+,%d0
1a72: 10c0                   moveb %d0,%a0@+
1a74: 5689                   addql #3,%a1
1a76: 568a                   addql #3,%a2
1a78: d0fc 003f              addaw #63,%a0
1a7c: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
1a80: dffc 0000 000c         addal #12,%sp
1a86: 6000 03b8              braw 0x1e40
1a8a: 0c40 0028              cmpiw #40,%d0
1a8e: 6600 01bc              bnew 0x1c4c
1a92: 202d a1ce              movel %a5@(-24114),%d0
1a96: 0680 0000 4e00         addil #19968,%d0
1a9c: 2f00                   movel %d0,%sp@-
1a9e: 202e 000c              movel %fp@(12),%d0
1aa2: 5680                   addql #3,%d0
1aa4: 2f00                   movel %d0,%sp@-
1aa6: 202e 0008              movel %fp@(8),%d0
1aaa: 5680                   addql #3,%d0
1aac: 2f00                   movel %d0,%sp@-
1aae: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
1ab2: 246f 0010              moveal %sp@(16),%a2
1ab6: 226f 0014              moveal %sp@(20),%a1
1aba: 206f 0018              moveal %sp@(24),%a0
1abe: 1010                   moveb %a0@,%d0
1ac0: c01a                   andb %a2@+,%d0
1ac2: 8019                   orb %a1@+,%d0
1ac4: 10c0                   moveb %d0,%a0@+
1ac6: 5689                   addql #3,%a1
1ac8: 568a                   addql #3,%a2
1aca: d0fc 003f              addaw #63,%a0
1ace: 1010                   moveb %a0@,%d0
1ad0: c01a                   andb %a2@+,%d0
1ad2: 8019                   orb %a1@+,%d0
1ad4: 10c0                   moveb %d0,%a0@+
1ad6: 5689                   addql #3,%a1
1ad8: 568a                   addql #3,%a2
1ada: d0fc 003f              addaw #63,%a0
1ade: 1010                   moveb %a0@,%d0
1ae0: c01a                   andb %a2@+,%d0
1ae2: 8019                   orb %a1@+,%d0
1ae4: 10c0                   moveb %d0,%a0@+
1ae6: 5689                   addql #3,%a1
1ae8: 568a                   addql #3,%a2
1aea: d0fc 003f              addaw #63,%a0
1aee: 1010                   moveb %a0@,%d0
1af0: c01a                   andb %a2@+,%d0
1af2: 8019                   orb %a1@+,%d0
1af4: 10c0                   moveb %d0,%a0@+
1af6: 5689                   addql #3,%a1
1af8: 568a                   addql #3,%a2
1afa: d0fc 003f              addaw #63,%a0
1afe: 1010                   moveb %a0@,%d0
1b00: c01a                   andb %a2@+,%d0
1b02: 8019                   orb %a1@+,%d0
1b04: 10c0                   moveb %d0,%a0@+
1b06: 5689                   addql #3,%a1
1b08: 568a                   addql #3,%a2
1b0a: d0fc 003f              addaw #63,%a0
1b0e: 1010                   moveb %a0@,%d0
1b10: c01a                   andb %a2@+,%d0
1b12: 8019                   orb %a1@+,%d0
1b14: 10c0                   moveb %d0,%a0@+
1b16: 5689                   addql #3,%a1
1b18: 568a                   addql #3,%a2
1b1a: d0fc 003f              addaw #63,%a0
1b1e: 1010                   moveb %a0@,%d0
1b20: c01a                   andb %a2@+,%d0
1b22: 8019                   orb %a1@+,%d0
1b24: 10c0                   moveb %d0,%a0@+
1b26: 5689                   addql #3,%a1
1b28: 568a                   addql #3,%a2
1b2a: d0fc 003f              addaw #63,%a0
1b2e: 1010                   moveb %a0@,%d0
1b30: c01a                   andb %a2@+,%d0
1b32: 8019                   orb %a1@+,%d0
1b34: 10c0                   moveb %d0,%a0@+
1b36: 5689                   addql #3,%a1
1b38: 568a                   addql #3,%a2
1b3a: d0fc 003f              addaw #63,%a0
1b3e: 1010                   moveb %a0@,%d0
1b40: c01a                   andb %a2@+,%d0
1b42: 8019                   orb %a1@+,%d0
1b44: 10c0                   moveb %d0,%a0@+
1b46: 5689                   addql #3,%a1
1b48: 568a                   addql #3,%a2
1b4a: d0fc 003f              addaw #63,%a0
1b4e: 1010                   moveb %a0@,%d0
1b50: c01a                   andb %a2@+,%d0
1b52: 8019                   orb %a1@+,%d0
1b54: 10c0                   moveb %d0,%a0@+
1b56: 5689                   addql #3,%a1
1b58: 568a                   addql #3,%a2
1b5a: d0fc 003f              addaw #63,%a0
1b5e: 1010                   moveb %a0@,%d0
1b60: c01a                   andb %a2@+,%d0
1b62: 8019                   orb %a1@+,%d0
1b64: 10c0                   moveb %d0,%a0@+
1b66: 5689                   addql #3,%a1
1b68: 568a                   addql #3,%a2
1b6a: d0fc 003f              addaw #63,%a0
1b6e: 1010                   moveb %a0@,%d0
1b70: c01a                   andb %a2@+,%d0
1b72: 8019                   orb %a1@+,%d0
1b74: 10c0                   moveb %d0,%a0@+
1b76: 5689                   addql #3,%a1
1b78: 568a                   addql #3,%a2
1b7a: d0fc 003f              addaw #63,%a0
1b7e: 1010                   moveb %a0@,%d0
1b80: c01a                   andb %a2@+,%d0
1b82: 8019                   orb %a1@+,%d0
1b84: 10c0                   moveb %d0,%a0@+
1b86: 5689                   addql #3,%a1
1b88: 568a                   addql #3,%a2
1b8a: d0fc 003f              addaw #63,%a0
1b8e: 1010                   moveb %a0@,%d0
1b90: c01a                   andb %a2@+,%d0
1b92: 8019                   orb %a1@+,%d0
1b94: 10c0                   moveb %d0,%a0@+
1b96: 5689                   addql #3,%a1
1b98: 568a                   addql #3,%a2
1b9a: d0fc 003f              addaw #63,%a0
1b9e: 1010                   moveb %a0@,%d0
1ba0: c01a                   andb %a2@+,%d0
1ba2: 8019                   orb %a1@+,%d0
1ba4: 10c0                   moveb %d0,%a0@+
1ba6: 5689                   addql #3,%a1
1ba8: 568a                   addql #3,%a2
1baa: d0fc 003f              addaw #63,%a0
1bae: 1010                   moveb %a0@,%d0
1bb0: c01a                   andb %a2@+,%d0
1bb2: 8019                   orb %a1@+,%d0
1bb4: 10c0                   moveb %d0,%a0@+
1bb6: 5689                   addql #3,%a1
1bb8: 568a                   addql #3,%a2
1bba: d0fc 003f              addaw #63,%a0
1bbe: 1010                   moveb %a0@,%d0
1bc0: c01a                   andb %a2@+,%d0
1bc2: 8019                   orb %a1@+,%d0
1bc4: 10c0                   moveb %d0,%a0@+
1bc6: 5689                   addql #3,%a1
1bc8: 568a                   addql #3,%a2
1bca: d0fc 003f              addaw #63,%a0
1bce: 1010                   moveb %a0@,%d0
1bd0: c01a                   andb %a2@+,%d0
1bd2: 8019                   orb %a1@+,%d0
1bd4: 10c0                   moveb %d0,%a0@+
1bd6: 5689                   addql #3,%a1
1bd8: 568a                   addql #3,%a2
1bda: d0fc 003f              addaw #63,%a0
1bde: 1010                   moveb %a0@,%d0
1be0: c01a                   andb %a2@+,%d0
1be2: 8019                   orb %a1@+,%d0
1be4: 10c0                   moveb %d0,%a0@+
1be6: 5689                   addql #3,%a1
1be8: 568a                   addql #3,%a2
1bea: d0fc 003f              addaw #63,%a0
1bee: 1010                   moveb %a0@,%d0
1bf0: c01a                   andb %a2@+,%d0
1bf2: 8019                   orb %a1@+,%d0
1bf4: 10c0                   moveb %d0,%a0@+
1bf6: 5689                   addql #3,%a1
1bf8: 568a                   addql #3,%a2
1bfa: d0fc 003f              addaw #63,%a0
1bfe: 1010                   moveb %a0@,%d0
1c00: c01a                   andb %a2@+,%d0
1c02: 8019                   orb %a1@+,%d0
1c04: 10c0                   moveb %d0,%a0@+
1c06: 5689                   addql #3,%a1
1c08: 568a                   addql #3,%a2
1c0a: d0fc 003f              addaw #63,%a0
1c0e: 1010                   moveb %a0@,%d0
1c10: c01a                   andb %a2@+,%d0
1c12: 8019                   orb %a1@+,%d0
1c14: 10c0                   moveb %d0,%a0@+
1c16: 5689                   addql #3,%a1
1c18: 568a                   addql #3,%a2
1c1a: d0fc 003f              addaw #63,%a0
1c1e: 1010                   moveb %a0@,%d0
1c20: c01a                   andb %a2@+,%d0
1c22: 8019                   orb %a1@+,%d0
1c24: 10c0                   moveb %d0,%a0@+
1c26: 5689                   addql #3,%a1
1c28: 568a                   addql #3,%a2
1c2a: d0fc 003f              addaw #63,%a0
1c2e: 1010                   moveb %a0@,%d0
1c30: c01a                   andb %a2@+,%d0
1c32: 8019                   orb %a1@+,%d0
1c34: 10c0                   moveb %d0,%a0@+
1c36: 5689                   addql #3,%a1
1c38: 568a                   addql #3,%a2
1c3a: d0fc 003f              addaw #63,%a0
1c3e: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
1c42: dffc 0000 000c         addal #12,%sp
1c48: 6000 01f6              braw 0x1e40
1c4c: 0c40 0029              cmpiw #41,%d0
1c50: 6600 0136              bnew 0x1d88
1c54: 2f3c 0000 5000         movel #20480,%sp@-
1c5a: 202e 000c              movel %fp@(12),%d0
1c5e: 5680                   addql #3,%d0
1c60: 2f00                   movel %d0,%sp@-
1c62: 202e 0008              movel %fp@(8),%d0
1c66: 5680                   addql #3,%d0
1c68: 2f00                   movel %d0,%sp@-
1c6a: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
1c6e: 246f 0010              moveal %sp@(16),%a2
1c72: 226f 0014              moveal %sp@(20),%a1
1c76: 206f 0018              moveal %sp@(24),%a0
1c7a: 1010                   moveb %a0@,%d0
1c7c: c01a                   andb %a2@+,%d0
1c7e: 8019                   orb %a1@+,%d0
1c80: 10c0                   moveb %d0,%a0@+
1c82: 5689                   addql #3,%a1
1c84: 568a                   addql #3,%a2
1c86: d0fc 003f              addaw #63,%a0
1c8a: 1010                   moveb %a0@,%d0
1c8c: c01a                   andb %a2@+,%d0
1c8e: 8019                   orb %a1@+,%d0
1c90: 10c0                   moveb %d0,%a0@+
1c92: 5689                   addql #3,%a1
1c94: 568a                   addql #3,%a2
1c96: d0fc 003f              addaw #63,%a0
1c9a: 1010                   moveb %a0@,%d0
1c9c: c01a                   andb %a2@+,%d0
1c9e: 8019                   orb %a1@+,%d0
1ca0: 10c0                   moveb %d0,%a0@+
1ca2: 5689                   addql #3,%a1
1ca4: 568a                   addql #3,%a2
1ca6: d0fc 003f              addaw #63,%a0
1caa: 1010                   moveb %a0@,%d0
1cac: c01a                   andb %a2@+,%d0
1cae: 8019                   orb %a1@+,%d0
1cb0: 10c0                   moveb %d0,%a0@+
1cb2: 5689                   addql #3,%a1
1cb4: 568a                   addql #3,%a2
1cb6: d0fc 003f              addaw #63,%a0
1cba: 1010                   moveb %a0@,%d0
1cbc: c01a                   andb %a2@+,%d0
1cbe: 8019                   orb %a1@+,%d0
1cc0: 10c0                   moveb %d0,%a0@+
1cc2: 5689                   addql #3,%a1
1cc4: 568a                   addql #3,%a2
1cc6: d0fc 003f              addaw #63,%a0
1cca: 1010                   moveb %a0@,%d0
1ccc: c01a                   andb %a2@+,%d0
1cce: 8019                   orb %a1@+,%d0
1cd0: 10c0                   moveb %d0,%a0@+
1cd2: 5689                   addql #3,%a1
1cd4: 568a                   addql #3,%a2
1cd6: d0fc 003f              addaw #63,%a0
1cda: 1010                   moveb %a0@,%d0
1cdc: c01a                   andb %a2@+,%d0
1cde: 8019                   orb %a1@+,%d0
1ce0: 10c0                   moveb %d0,%a0@+
1ce2: 5689                   addql #3,%a1
1ce4: 568a                   addql #3,%a2
1ce6: d0fc 003f              addaw #63,%a0
1cea: 1010                   moveb %a0@,%d0
1cec: c01a                   andb %a2@+,%d0
1cee: 8019                   orb %a1@+,%d0
1cf0: 10c0                   moveb %d0,%a0@+
1cf2: 5689                   addql #3,%a1
1cf4: 568a                   addql #3,%a2
1cf6: d0fc 003f              addaw #63,%a0
1cfa: 1010                   moveb %a0@,%d0
1cfc: c01a                   andb %a2@+,%d0
1cfe: 8019                   orb %a1@+,%d0
1d00: 10c0                   moveb %d0,%a0@+
1d02: 5689                   addql #3,%a1
1d04: 568a                   addql #3,%a2
1d06: d0fc 003f              addaw #63,%a0
1d0a: 1010                   moveb %a0@,%d0
1d0c: c01a                   andb %a2@+,%d0
1d0e: 8019                   orb %a1@+,%d0
1d10: 10c0                   moveb %d0,%a0@+
1d12: 5689                   addql #3,%a1
1d14: 568a                   addql #3,%a2
1d16: d0fc 003f              addaw #63,%a0
1d1a: 1010                   moveb %a0@,%d0
1d1c: c01a                   andb %a2@+,%d0
1d1e: 8019                   orb %a1@+,%d0
1d20: 10c0                   moveb %d0,%a0@+
1d22: 5689                   addql #3,%a1
1d24: 568a                   addql #3,%a2
1d26: d0fc 003f              addaw #63,%a0
1d2a: 1010                   moveb %a0@,%d0
1d2c: c01a                   andb %a2@+,%d0
1d2e: 8019                   orb %a1@+,%d0
1d30: 10c0                   moveb %d0,%a0@+
1d32: 5689                   addql #3,%a1
1d34: 568a                   addql #3,%a2
1d36: d0fc 003f              addaw #63,%a0
1d3a: 1010                   moveb %a0@,%d0
1d3c: c01a                   andb %a2@+,%d0
1d3e: 8019                   orb %a1@+,%d0
1d40: 10c0                   moveb %d0,%a0@+
1d42: 5689                   addql #3,%a1
1d44: 568a                   addql #3,%a2
1d46: d0fc 003f              addaw #63,%a0
1d4a: 1010                   moveb %a0@,%d0
1d4c: c01a                   andb %a2@+,%d0
1d4e: 8019                   orb %a1@+,%d0
1d50: 10c0                   moveb %d0,%a0@+
1d52: 5689                   addql #3,%a1
1d54: 568a                   addql #3,%a2
1d56: d0fc 003f              addaw #63,%a0
1d5a: 1010                   moveb %a0@,%d0
1d5c: c01a                   andb %a2@+,%d0
1d5e: 8019                   orb %a1@+,%d0
1d60: 10c0                   moveb %d0,%a0@+
1d62: 5689                   addql #3,%a1
1d64: 568a                   addql #3,%a2
1d66: d0fc 003f              addaw #63,%a0
1d6a: 1010                   moveb %a0@,%d0
1d6c: c01a                   andb %a2@+,%d0
1d6e: 8019                   orb %a1@+,%d0
1d70: 10c0                   moveb %d0,%a0@+
1d72: 5689                   addql #3,%a1
1d74: 568a                   addql #3,%a2
1d76: d0fc 003f              addaw #63,%a0
1d7a: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
1d7e: dffc 0000 000c         addal #12,%sp
1d84: 6000 00ba              braw 0x1e40
1d88: 0c40 002a              cmpiw #42,%d0
1d8c: 6600 00b2              bnew 0x1e40
1d90: 2f3c 0000 5200         movel #20992,%sp@-
1d96: 202e 000c              movel %fp@(12),%d0
1d9a: 5680                   addql #3,%d0
1d9c: 2f00                   movel %d0,%sp@-
1d9e: 202e 0008              movel %fp@(8),%d0
1da2: 5680                   addql #3,%d0
1da4: 2f00                   movel %d0,%sp@-
1da6: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
1daa: 246f 0010              moveal %sp@(16),%a2
1dae: 226f 0014              moveal %sp@(20),%a1
1db2: 206f 0018              moveal %sp@(24),%a0
1db6: 1010                   moveb %a0@,%d0
1db8: c01a                   andb %a2@+,%d0
1dba: 8019                   orb %a1@+,%d0
1dbc: 10c0                   moveb %d0,%a0@+
1dbe: 5689                   addql #3,%a1
1dc0: 568a                   addql #3,%a2
1dc2: d0fc 003f              addaw #63,%a0
1dc6: 1010                   moveb %a0@,%d0
1dc8: c01a                   andb %a2@+,%d0
1dca: 8019                   orb %a1@+,%d0
1dcc: 10c0                   moveb %d0,%a0@+
1dce: 5689                   addql #3,%a1
1dd0: 568a                   addql #3,%a2
1dd2: d0fc 003f              addaw #63,%a0
1dd6: 1010                   moveb %a0@,%d0
1dd8: c01a                   andb %a2@+,%d0
1dda: 8019                   orb %a1@+,%d0
1ddc: 10c0                   moveb %d0,%a0@+
1dde: 5689                   addql #3,%a1
1de0: 568a                   addql #3,%a2
1de2: d0fc 003f              addaw #63,%a0
1de6: 1010                   moveb %a0@,%d0
1de8: c01a                   andb %a2@+,%d0
1dea: 8019                   orb %a1@+,%d0
1dec: 10c0                   moveb %d0,%a0@+
1dee: 5689                   addql #3,%a1
1df0: 568a                   addql #3,%a2
1df2: d0fc 003f              addaw #63,%a0
1df6: 1010                   moveb %a0@,%d0
1df8: c01a                   andb %a2@+,%d0
1dfa: 8019                   orb %a1@+,%d0
1dfc: 10c0                   moveb %d0,%a0@+
1dfe: 5689                   addql #3,%a1
1e00: 568a                   addql #3,%a2
1e02: d0fc 003f              addaw #63,%a0
1e06: 1010                   moveb %a0@,%d0
1e08: c01a                   andb %a2@+,%d0
1e0a: 8019                   orb %a1@+,%d0
1e0c: 10c0                   moveb %d0,%a0@+
1e0e: 5689                   addql #3,%a1
1e10: 568a                   addql #3,%a2
1e12: d0fc 003f              addaw #63,%a0
1e16: 1010                   moveb %a0@,%d0
1e18: c01a                   andb %a2@+,%d0
1e1a: 8019                   orb %a1@+,%d0
1e1c: 10c0                   moveb %d0,%a0@+
1e1e: 5689                   addql #3,%a1
1e20: 568a                   addql #3,%a2
1e22: d0fc 003f              addaw #63,%a0
1e26: 1010                   moveb %a0@,%d0
1e28: c01a                   andb %a2@+,%d0
1e2a: 8019                   orb %a1@+,%d0
1e2c: 10c0                   moveb %d0,%a0@+
1e2e: 5689                   addql #3,%a1
1e30: 568a                   addql #3,%a2
1e32: d0fc 003f              addaw #63,%a0
1e36: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
1e3a: dffc 0000 000c         addal #12,%sp
1e40: 6000 49ce              braw 0x6810
1e44: 0c40 005e              cmpiw #94,%d0
1e48: 6600 0dee              bnew 0x2c38
1e4c: 302e 0010              movew %fp@(16),%d0
1e50: 0c40 0001              cmpiw #1,%d0
1e54: 6d00 034a              bltw 0x21a0
1e58: 0c40 0027              cmpiw #39,%d0
1e5c: 6e00 0342              bgtw 0x21a0
1e60: 302e 0010              movew %fp@(16),%d0
1e64: 5340                   subqw #1,%d0
1e66: 7209                   moveq #9,%d1
1e68: e368                   lslw %d1,%d0
1e6a: 48c0                   extl %d0
1e6c: d0ad a1ce              addl %a5@(-24114),%d0
1e70: 2f00                   movel %d0,%sp@-
1e72: 202e 000c              movel %fp@(12),%d0
1e76: 5480                   addql #2,%d0
1e78: 2f00                   movel %d0,%sp@-
1e7a: 202e 0008              movel %fp@(8),%d0
1e7e: 5480                   addql #2,%d0
1e80: 2f00                   movel %d0,%sp@-
1e82: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
1e86: 246f 0010              moveal %sp@(16),%a2
1e8a: 226f 0014              moveal %sp@(20),%a1
1e8e: 206f 0018              moveal %sp@(24),%a0
1e92: 1010                   moveb %a0@,%d0
1e94: c01a                   andb %a2@+,%d0
1e96: 8019                   orb %a1@+,%d0
1e98: 10c0                   moveb %d0,%a0@+
1e9a: 1010                   moveb %a0@,%d0
1e9c: c01a                   andb %a2@+,%d0
1e9e: 8019                   orb %a1@+,%d0
1ea0: 10c0                   moveb %d0,%a0@+
1ea2: 5489                   addql #2,%a1
1ea4: 548a                   addql #2,%a2
1ea6: d0fc 003e              addaw #62,%a0
1eaa: 1010                   moveb %a0@,%d0
1eac: c01a                   andb %a2@+,%d0
1eae: 8019                   orb %a1@+,%d0
1eb0: 10c0                   moveb %d0,%a0@+
1eb2: 1010                   moveb %a0@,%d0
1eb4: c01a                   andb %a2@+,%d0
1eb6: 8019                   orb %a1@+,%d0
1eb8: 10c0                   moveb %d0,%a0@+
1eba: 5489                   addql #2,%a1
1ebc: 548a                   addql #2,%a2
1ebe: d0fc 003e              addaw #62,%a0
1ec2: 1010                   moveb %a0@,%d0
1ec4: c01a                   andb %a2@+,%d0
1ec6: 8019                   orb %a1@+,%d0
1ec8: 10c0                   moveb %d0,%a0@+
1eca: 1010                   moveb %a0@,%d0
1ecc: c01a                   andb %a2@+,%d0
1ece: 8019                   orb %a1@+,%d0
1ed0: 10c0                   moveb %d0,%a0@+
1ed2: 5489                   addql #2,%a1
1ed4: 548a                   addql #2,%a2
1ed6: d0fc 003e              addaw #62,%a0
1eda: 1010                   moveb %a0@,%d0
1edc: c01a                   andb %a2@+,%d0
1ede: 8019                   orb %a1@+,%d0
1ee0: 10c0                   moveb %d0,%a0@+
1ee2: 1010                   moveb %a0@,%d0
1ee4: c01a                   andb %a2@+,%d0
1ee6: 8019                   orb %a1@+,%d0
1ee8: 10c0                   moveb %d0,%a0@+
1eea: 5489                   addql #2,%a1
1eec: 548a                   addql #2,%a2
1eee: d0fc 003e              addaw #62,%a0
1ef2: 1010                   moveb %a0@,%d0
1ef4: c01a                   andb %a2@+,%d0
1ef6: 8019                   orb %a1@+,%d0
1ef8: 10c0                   moveb %d0,%a0@+
1efa: 1010                   moveb %a0@,%d0
1efc: c01a                   andb %a2@+,%d0
1efe: 8019                   orb %a1@+,%d0
1f00: 10c0                   moveb %d0,%a0@+
1f02: 5489                   addql #2,%a1
1f04: 548a                   addql #2,%a2
1f06: d0fc 003e              addaw #62,%a0
1f0a: 1010                   moveb %a0@,%d0
1f0c: c01a                   andb %a2@+,%d0
1f0e: 8019                   orb %a1@+,%d0
1f10: 10c0                   moveb %d0,%a0@+
1f12: 1010                   moveb %a0@,%d0
1f14: c01a                   andb %a2@+,%d0
1f16: 8019                   orb %a1@+,%d0
1f18: 10c0                   moveb %d0,%a0@+
1f1a: 5489                   addql #2,%a1
1f1c: 548a                   addql #2,%a2
1f1e: d0fc 003e              addaw #62,%a0
1f22: 1010                   moveb %a0@,%d0
1f24: c01a                   andb %a2@+,%d0
1f26: 8019                   orb %a1@+,%d0
1f28: 10c0                   moveb %d0,%a0@+
1f2a: 1010                   moveb %a0@,%d0
1f2c: c01a                   andb %a2@+,%d0
1f2e: 8019                   orb %a1@+,%d0
1f30: 10c0                   moveb %d0,%a0@+
1f32: 5489                   addql #2,%a1
1f34: 548a                   addql #2,%a2
1f36: d0fc 003e              addaw #62,%a0
1f3a: 1010                   moveb %a0@,%d0
1f3c: c01a                   andb %a2@+,%d0
1f3e: 8019                   orb %a1@+,%d0
1f40: 10c0                   moveb %d0,%a0@+
1f42: 1010                   moveb %a0@,%d0
1f44: c01a                   andb %a2@+,%d0
1f46: 8019                   orb %a1@+,%d0
1f48: 10c0                   moveb %d0,%a0@+
1f4a: 5489                   addql #2,%a1
1f4c: 548a                   addql #2,%a2
1f4e: d0fc 003e              addaw #62,%a0
1f52: 1010                   moveb %a0@,%d0
1f54: c01a                   andb %a2@+,%d0
1f56: 8019                   orb %a1@+,%d0
1f58: 10c0                   moveb %d0,%a0@+
1f5a: 1010                   moveb %a0@,%d0
1f5c: c01a                   andb %a2@+,%d0
1f5e: 8019                   orb %a1@+,%d0
1f60: 10c0                   moveb %d0,%a0@+
1f62: 5489                   addql #2,%a1
1f64: 548a                   addql #2,%a2
1f66: d0fc 003e              addaw #62,%a0
1f6a: 1010                   moveb %a0@,%d0
1f6c: c01a                   andb %a2@+,%d0
1f6e: 8019                   orb %a1@+,%d0
1f70: 10c0                   moveb %d0,%a0@+
1f72: 1010                   moveb %a0@,%d0
1f74: c01a                   andb %a2@+,%d0
1f76: 8019                   orb %a1@+,%d0
1f78: 10c0                   moveb %d0,%a0@+
1f7a: 5489                   addql #2,%a1
1f7c: 548a                   addql #2,%a2
1f7e: d0fc 003e              addaw #62,%a0
1f82: 1010                   moveb %a0@,%d0
1f84: c01a                   andb %a2@+,%d0
1f86: 8019                   orb %a1@+,%d0
1f88: 10c0                   moveb %d0,%a0@+
1f8a: 1010                   moveb %a0@,%d0
1f8c: c01a                   andb %a2@+,%d0
1f8e: 8019                   orb %a1@+,%d0
1f90: 10c0                   moveb %d0,%a0@+
1f92: 5489                   addql #2,%a1
1f94: 548a                   addql #2,%a2
1f96: d0fc 003e              addaw #62,%a0
1f9a: 1010                   moveb %a0@,%d0
1f9c: c01a                   andb %a2@+,%d0
1f9e: 8019                   orb %a1@+,%d0
1fa0: 10c0                   moveb %d0,%a0@+
1fa2: 1010                   moveb %a0@,%d0
1fa4: c01a                   andb %a2@+,%d0
1fa6: 8019                   orb %a1@+,%d0
1fa8: 10c0                   moveb %d0,%a0@+
1faa: 5489                   addql #2,%a1
1fac: 548a                   addql #2,%a2
1fae: d0fc 003e              addaw #62,%a0
1fb2: 1010                   moveb %a0@,%d0
1fb4: c01a                   andb %a2@+,%d0
1fb6: 8019                   orb %a1@+,%d0
1fb8: 10c0                   moveb %d0,%a0@+
1fba: 1010                   moveb %a0@,%d0
1fbc: c01a                   andb %a2@+,%d0
1fbe: 8019                   orb %a1@+,%d0
1fc0: 10c0                   moveb %d0,%a0@+
1fc2: 5489                   addql #2,%a1
1fc4: 548a                   addql #2,%a2
1fc6: d0fc 003e              addaw #62,%a0
1fca: 1010                   moveb %a0@,%d0
1fcc: c01a                   andb %a2@+,%d0
1fce: 8019                   orb %a1@+,%d0
1fd0: 10c0                   moveb %d0,%a0@+
1fd2: 1010                   moveb %a0@,%d0
1fd4: c01a                   andb %a2@+,%d0
1fd6: 8019                   orb %a1@+,%d0
1fd8: 10c0                   moveb %d0,%a0@+
1fda: 5489                   addql #2,%a1
1fdc: 548a                   addql #2,%a2
1fde: d0fc 003e              addaw #62,%a0
1fe2: 1010                   moveb %a0@,%d0
1fe4: c01a                   andb %a2@+,%d0
1fe6: 8019                   orb %a1@+,%d0
1fe8: 10c0                   moveb %d0,%a0@+
1fea: 1010                   moveb %a0@,%d0
1fec: c01a                   andb %a2@+,%d0
1fee: 8019                   orb %a1@+,%d0
1ff0: 10c0                   moveb %d0,%a0@+
1ff2: 5489                   addql #2,%a1
1ff4: 548a                   addql #2,%a2
1ff6: d0fc 003e              addaw #62,%a0
1ffa: 1010                   moveb %a0@,%d0
1ffc: c01a                   andb %a2@+,%d0
1ffe: 8019                   orb %a1@+,%d0
2000: 10c0                   moveb %d0,%a0@+
2002: 1010                   moveb %a0@,%d0
2004: c01a                   andb %a2@+,%d0
2006: 8019                   orb %a1@+,%d0
2008: 10c0                   moveb %d0,%a0@+
200a: 5489                   addql #2,%a1
200c: 548a                   addql #2,%a2
200e: d0fc 003e              addaw #62,%a0
2012: 1010                   moveb %a0@,%d0
2014: c01a                   andb %a2@+,%d0
2016: 8019                   orb %a1@+,%d0
2018: 10c0                   moveb %d0,%a0@+
201a: 1010                   moveb %a0@,%d0
201c: c01a                   andb %a2@+,%d0
201e: 8019                   orb %a1@+,%d0
2020: 10c0                   moveb %d0,%a0@+
2022: 5489                   addql #2,%a1
2024: 548a                   addql #2,%a2
2026: d0fc 003e              addaw #62,%a0
202a: 1010                   moveb %a0@,%d0
202c: c01a                   andb %a2@+,%d0
202e: 8019                   orb %a1@+,%d0
2030: 10c0                   moveb %d0,%a0@+
2032: 1010                   moveb %a0@,%d0
2034: c01a                   andb %a2@+,%d0
2036: 8019                   orb %a1@+,%d0
2038: 10c0                   moveb %d0,%a0@+
203a: 5489                   addql #2,%a1
203c: 548a                   addql #2,%a2
203e: d0fc 003e              addaw #62,%a0
2042: 1010                   moveb %a0@,%d0
2044: c01a                   andb %a2@+,%d0
2046: 8019                   orb %a1@+,%d0
2048: 10c0                   moveb %d0,%a0@+
204a: 1010                   moveb %a0@,%d0
204c: c01a                   andb %a2@+,%d0
204e: 8019                   orb %a1@+,%d0
2050: 10c0                   moveb %d0,%a0@+
2052: 5489                   addql #2,%a1
2054: 548a                   addql #2,%a2
2056: d0fc 003e              addaw #62,%a0
205a: 1010                   moveb %a0@,%d0
205c: c01a                   andb %a2@+,%d0
205e: 8019                   orb %a1@+,%d0
2060: 10c0                   moveb %d0,%a0@+
2062: 1010                   moveb %a0@,%d0
2064: c01a                   andb %a2@+,%d0
2066: 8019                   orb %a1@+,%d0
2068: 10c0                   moveb %d0,%a0@+
206a: 5489                   addql #2,%a1
206c: 548a                   addql #2,%a2
206e: d0fc 003e              addaw #62,%a0
2072: 1010                   moveb %a0@,%d0
2074: c01a                   andb %a2@+,%d0
2076: 8019                   orb %a1@+,%d0
2078: 10c0                   moveb %d0,%a0@+
207a: 1010                   moveb %a0@,%d0
207c: c01a                   andb %a2@+,%d0
207e: 8019                   orb %a1@+,%d0
2080: 10c0                   moveb %d0,%a0@+
2082: 5489                   addql #2,%a1
2084: 548a                   addql #2,%a2
2086: d0fc 003e              addaw #62,%a0
208a: 1010                   moveb %a0@,%d0
208c: c01a                   andb %a2@+,%d0
208e: 8019                   orb %a1@+,%d0
2090: 10c0                   moveb %d0,%a0@+
2092: 1010                   moveb %a0@,%d0
2094: c01a                   andb %a2@+,%d0
2096: 8019                   orb %a1@+,%d0
2098: 10c0                   moveb %d0,%a0@+
209a: 5489                   addql #2,%a1
209c: 548a                   addql #2,%a2
209e: d0fc 003e              addaw #62,%a0
20a2: 1010                   moveb %a0@,%d0
20a4: c01a                   andb %a2@+,%d0
20a6: 8019                   orb %a1@+,%d0
20a8: 10c0                   moveb %d0,%a0@+
20aa: 1010                   moveb %a0@,%d0
20ac: c01a                   andb %a2@+,%d0
20ae: 8019                   orb %a1@+,%d0
20b0: 10c0                   moveb %d0,%a0@+
20b2: 5489                   addql #2,%a1
20b4: 548a                   addql #2,%a2
20b6: d0fc 003e              addaw #62,%a0
20ba: 1010                   moveb %a0@,%d0
20bc: c01a                   andb %a2@+,%d0
20be: 8019                   orb %a1@+,%d0
20c0: 10c0                   moveb %d0,%a0@+
20c2: 1010                   moveb %a0@,%d0
20c4: c01a                   andb %a2@+,%d0
20c6: 8019                   orb %a1@+,%d0
20c8: 10c0                   moveb %d0,%a0@+
20ca: 5489                   addql #2,%a1
20cc: 548a                   addql #2,%a2
20ce: d0fc 003e              addaw #62,%a0
20d2: 1010                   moveb %a0@,%d0
20d4: c01a                   andb %a2@+,%d0
20d6: 8019                   orb %a1@+,%d0
20d8: 10c0                   moveb %d0,%a0@+
20da: 1010                   moveb %a0@,%d0
20dc: c01a                   andb %a2@+,%d0
20de: 8019                   orb %a1@+,%d0
20e0: 10c0                   moveb %d0,%a0@+
20e2: 5489                   addql #2,%a1
20e4: 548a                   addql #2,%a2
20e6: d0fc 003e              addaw #62,%a0
20ea: 1010                   moveb %a0@,%d0
20ec: c01a                   andb %a2@+,%d0
20ee: 8019                   orb %a1@+,%d0
20f0: 10c0                   moveb %d0,%a0@+
20f2: 1010                   moveb %a0@,%d0
20f4: c01a                   andb %a2@+,%d0
20f6: 8019                   orb %a1@+,%d0
20f8: 10c0                   moveb %d0,%a0@+
20fa: 5489                   addql #2,%a1
20fc: 548a                   addql #2,%a2
20fe: d0fc 003e              addaw #62,%a0
2102: 1010                   moveb %a0@,%d0
2104: c01a                   andb %a2@+,%d0
2106: 8019                   orb %a1@+,%d0
2108: 10c0                   moveb %d0,%a0@+
210a: 1010                   moveb %a0@,%d0
210c: c01a                   andb %a2@+,%d0
210e: 8019                   orb %a1@+,%d0
2110: 10c0                   moveb %d0,%a0@+
2112: 5489                   addql #2,%a1
2114: 548a                   addql #2,%a2
2116: d0fc 003e              addaw #62,%a0
211a: 1010                   moveb %a0@,%d0
211c: c01a                   andb %a2@+,%d0
211e: 8019                   orb %a1@+,%d0
2120: 10c0                   moveb %d0,%a0@+
2122: 1010                   moveb %a0@,%d0
2124: c01a                   andb %a2@+,%d0
2126: 8019                   orb %a1@+,%d0
2128: 10c0                   moveb %d0,%a0@+
212a: 5489                   addql #2,%a1
212c: 548a                   addql #2,%a2
212e: d0fc 003e              addaw #62,%a0
2132: 1010                   moveb %a0@,%d0
2134: c01a                   andb %a2@+,%d0
2136: 8019                   orb %a1@+,%d0
2138: 10c0                   moveb %d0,%a0@+
213a: 1010                   moveb %a0@,%d0
213c: c01a                   andb %a2@+,%d0
213e: 8019                   orb %a1@+,%d0
2140: 10c0                   moveb %d0,%a0@+
2142: 5489                   addql #2,%a1
2144: 548a                   addql #2,%a2
2146: d0fc 003e              addaw #62,%a0
214a: 1010                   moveb %a0@,%d0
214c: c01a                   andb %a2@+,%d0
214e: 8019                   orb %a1@+,%d0
2150: 10c0                   moveb %d0,%a0@+
2152: 1010                   moveb %a0@,%d0
2154: c01a                   andb %a2@+,%d0
2156: 8019                   orb %a1@+,%d0
2158: 10c0                   moveb %d0,%a0@+
215a: 5489                   addql #2,%a1
215c: 548a                   addql #2,%a2
215e: d0fc 003e              addaw #62,%a0
2162: 1010                   moveb %a0@,%d0
2164: c01a                   andb %a2@+,%d0
2166: 8019                   orb %a1@+,%d0
2168: 10c0                   moveb %d0,%a0@+
216a: 1010                   moveb %a0@,%d0
216c: c01a                   andb %a2@+,%d0
216e: 8019                   orb %a1@+,%d0
2170: 10c0                   moveb %d0,%a0@+
2172: 5489                   addql #2,%a1
2174: 548a                   addql #2,%a2
2176: d0fc 003e              addaw #62,%a0
217a: 1010                   moveb %a0@,%d0
217c: c01a                   andb %a2@+,%d0
217e: 8019                   orb %a1@+,%d0
2180: 10c0                   moveb %d0,%a0@+
2182: 1010                   moveb %a0@,%d0
2184: c01a                   andb %a2@+,%d0
2186: 8019                   orb %a1@+,%d0
2188: 10c0                   moveb %d0,%a0@+
218a: 5489                   addql #2,%a1
218c: 548a                   addql #2,%a2
218e: d0fc 003e              addaw #62,%a0
2192: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
2196: dffc 0000 000c         addal #12,%sp
219c: 6000 0a96              braw 0x2c34
21a0: 0c40 005e              cmpiw #94,%d0
21a4: 6600 0100              bnew 0x22a6
21a8: 2f2d a1ce              movel %a5@(-24114),%sp@-
21ac: 202e 000c              movel %fp@(12),%d0
21b0: 0680 0000 0060         addil #96,%d0
21b6: 5480                   addql #2,%d0
21b8: 2f00                   movel %d0,%sp@-
21ba: 202e 0008              movel %fp@(8),%d0
21be: 0680 0000 0060         addil #96,%d0
21c4: 5480                   addql #2,%d0
21c6: 2f00                   movel %d0,%sp@-
21c8: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
21cc: 246f 0010              moveal %sp@(16),%a2
21d0: 226f 0014              moveal %sp@(20),%a1
21d4: 206f 0018              moveal %sp@(24),%a0
21d8: 1010                   moveb %a0@,%d0
21da: c01a                   andb %a2@+,%d0
21dc: 8019                   orb %a1@+,%d0
21de: 10c0                   moveb %d0,%a0@+
21e0: 1010                   moveb %a0@,%d0
21e2: c01a                   andb %a2@+,%d0
21e4: 8019                   orb %a1@+,%d0
21e6: 10c0                   moveb %d0,%a0@+
21e8: 5489                   addql #2,%a1
21ea: 548a                   addql #2,%a2
21ec: d0fc 003e              addaw #62,%a0
21f0: 1010                   moveb %a0@,%d0
21f2: c01a                   andb %a2@+,%d0
21f4: 8019                   orb %a1@+,%d0
21f6: 10c0                   moveb %d0,%a0@+
21f8: 1010                   moveb %a0@,%d0
21fa: c01a                   andb %a2@+,%d0
21fc: 8019                   orb %a1@+,%d0
21fe: 10c0                   moveb %d0,%a0@+
2200: 5489                   addql #2,%a1
2202: 548a                   addql #2,%a2
2204: d0fc 003e              addaw #62,%a0
2208: 1010                   moveb %a0@,%d0
220a: c01a                   andb %a2@+,%d0
220c: 8019                   orb %a1@+,%d0
220e: 10c0                   moveb %d0,%a0@+
2210: 1010                   moveb %a0@,%d0
2212: c01a                   andb %a2@+,%d0
2214: 8019                   orb %a1@+,%d0
2216: 10c0                   moveb %d0,%a0@+
2218: 5489                   addql #2,%a1
221a: 548a                   addql #2,%a2
221c: d0fc 003e              addaw #62,%a0
2220: 1010                   moveb %a0@,%d0
2222: c01a                   andb %a2@+,%d0
2224: 8019                   orb %a1@+,%d0
2226: 10c0                   moveb %d0,%a0@+
2228: 1010                   moveb %a0@,%d0
222a: c01a                   andb %a2@+,%d0
222c: 8019                   orb %a1@+,%d0
222e: 10c0                   moveb %d0,%a0@+
2230: 5489                   addql #2,%a1
2232: 548a                   addql #2,%a2
2234: d0fc 003e              addaw #62,%a0
2238: 1010                   moveb %a0@,%d0
223a: c01a                   andb %a2@+,%d0
223c: 8019                   orb %a1@+,%d0
223e: 10c0                   moveb %d0,%a0@+
2240: 1010                   moveb %a0@,%d0
2242: c01a                   andb %a2@+,%d0
2244: 8019                   orb %a1@+,%d0
2246: 10c0                   moveb %d0,%a0@+
2248: 5489                   addql #2,%a1
224a: 548a                   addql #2,%a2
224c: d0fc 003e              addaw #62,%a0
2250: 1010                   moveb %a0@,%d0
2252: c01a                   andb %a2@+,%d0
2254: 8019                   orb %a1@+,%d0
2256: 10c0                   moveb %d0,%a0@+
2258: 1010                   moveb %a0@,%d0
225a: c01a                   andb %a2@+,%d0
225c: 8019                   orb %a1@+,%d0
225e: 10c0                   moveb %d0,%a0@+
2260: 5489                   addql #2,%a1
2262: 548a                   addql #2,%a2
2264: d0fc 003e              addaw #62,%a0
2268: 1010                   moveb %a0@,%d0
226a: c01a                   andb %a2@+,%d0
226c: 8019                   orb %a1@+,%d0
226e: 10c0                   moveb %d0,%a0@+
2270: 1010                   moveb %a0@,%d0
2272: c01a                   andb %a2@+,%d0
2274: 8019                   orb %a1@+,%d0
2276: 10c0                   moveb %d0,%a0@+
2278: 5489                   addql #2,%a1
227a: 548a                   addql #2,%a2
227c: d0fc 003e              addaw #62,%a0
2280: 1010                   moveb %a0@,%d0
2282: c01a                   andb %a2@+,%d0
2284: 8019                   orb %a1@+,%d0
2286: 10c0                   moveb %d0,%a0@+
2288: 1010                   moveb %a0@,%d0
228a: c01a                   andb %a2@+,%d0
228c: 8019                   orb %a1@+,%d0
228e: 10c0                   moveb %d0,%a0@+
2290: 5489                   addql #2,%a1
2292: 548a                   addql #2,%a2
2294: d0fc 003e              addaw #62,%a0
2298: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
229c: dffc 0000 000c         addal #12,%sp
22a2: 6000 0990              braw 0x2c34
22a6: 0c40 005f              cmpiw #95,%d0
22aa: 6600 01c0              bnew 0x246c
22ae: 2f2d a1ce              movel %a5@(-24114),%sp@-
22b2: 202e 000c              movel %fp@(12),%d0
22b6: 0680 0000 0040         addil #64,%d0
22bc: 5480                   addql #2,%d0
22be: 2f00                   movel %d0,%sp@-
22c0: 202e 0008              movel %fp@(8),%d0
22c4: 0680 0000 0040         addil #64,%d0
22ca: 5480                   addql #2,%d0
22cc: 2f00                   movel %d0,%sp@-
22ce: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
22d2: 246f 0010              moveal %sp@(16),%a2
22d6: 226f 0014              moveal %sp@(20),%a1
22da: 206f 0018              moveal %sp@(24),%a0
22de: 1010                   moveb %a0@,%d0
22e0: c01a                   andb %a2@+,%d0
22e2: 8019                   orb %a1@+,%d0
22e4: 10c0                   moveb %d0,%a0@+
22e6: 1010                   moveb %a0@,%d0
22e8: c01a                   andb %a2@+,%d0
22ea: 8019                   orb %a1@+,%d0
22ec: 10c0                   moveb %d0,%a0@+
22ee: 5489                   addql #2,%a1
22f0: 548a                   addql #2,%a2
22f2: d0fc 003e              addaw #62,%a0
22f6: 1010                   moveb %a0@,%d0
22f8: c01a                   andb %a2@+,%d0
22fa: 8019                   orb %a1@+,%d0
22fc: 10c0                   moveb %d0,%a0@+
22fe: 1010                   moveb %a0@,%d0
2300: c01a                   andb %a2@+,%d0
2302: 8019                   orb %a1@+,%d0
2304: 10c0                   moveb %d0,%a0@+
2306: 5489                   addql #2,%a1
2308: 548a                   addql #2,%a2
230a: d0fc 003e              addaw #62,%a0
230e: 1010                   moveb %a0@,%d0
2310: c01a                   andb %a2@+,%d0
2312: 8019                   orb %a1@+,%d0
2314: 10c0                   moveb %d0,%a0@+
2316: 1010                   moveb %a0@,%d0
2318: c01a                   andb %a2@+,%d0
231a: 8019                   orb %a1@+,%d0
231c: 10c0                   moveb %d0,%a0@+
231e: 5489                   addql #2,%a1
2320: 548a                   addql #2,%a2
2322: d0fc 003e              addaw #62,%a0
2326: 1010                   moveb %a0@,%d0
2328: c01a                   andb %a2@+,%d0
232a: 8019                   orb %a1@+,%d0
232c: 10c0                   moveb %d0,%a0@+
232e: 1010                   moveb %a0@,%d0
2330: c01a                   andb %a2@+,%d0
2332: 8019                   orb %a1@+,%d0
2334: 10c0                   moveb %d0,%a0@+
2336: 5489                   addql #2,%a1
2338: 548a                   addql #2,%a2
233a: d0fc 003e              addaw #62,%a0
233e: 1010                   moveb %a0@,%d0
2340: c01a                   andb %a2@+,%d0
2342: 8019                   orb %a1@+,%d0
2344: 10c0                   moveb %d0,%a0@+
2346: 1010                   moveb %a0@,%d0
2348: c01a                   andb %a2@+,%d0
234a: 8019                   orb %a1@+,%d0
234c: 10c0                   moveb %d0,%a0@+
234e: 5489                   addql #2,%a1
2350: 548a                   addql #2,%a2
2352: d0fc 003e              addaw #62,%a0
2356: 1010                   moveb %a0@,%d0
2358: c01a                   andb %a2@+,%d0
235a: 8019                   orb %a1@+,%d0
235c: 10c0                   moveb %d0,%a0@+
235e: 1010                   moveb %a0@,%d0
2360: c01a                   andb %a2@+,%d0
2362: 8019                   orb %a1@+,%d0
2364: 10c0                   moveb %d0,%a0@+
2366: 5489                   addql #2,%a1
2368: 548a                   addql #2,%a2
236a: d0fc 003e              addaw #62,%a0
236e: 1010                   moveb %a0@,%d0
2370: c01a                   andb %a2@+,%d0
2372: 8019                   orb %a1@+,%d0
2374: 10c0                   moveb %d0,%a0@+
2376: 1010                   moveb %a0@,%d0
2378: c01a                   andb %a2@+,%d0
237a: 8019                   orb %a1@+,%d0
237c: 10c0                   moveb %d0,%a0@+
237e: 5489                   addql #2,%a1
2380: 548a                   addql #2,%a2
2382: d0fc 003e              addaw #62,%a0
2386: 1010                   moveb %a0@,%d0
2388: c01a                   andb %a2@+,%d0
238a: 8019                   orb %a1@+,%d0
238c: 10c0                   moveb %d0,%a0@+
238e: 1010                   moveb %a0@,%d0
2390: c01a                   andb %a2@+,%d0
2392: 8019                   orb %a1@+,%d0
2394: 10c0                   moveb %d0,%a0@+
2396: 5489                   addql #2,%a1
2398: 548a                   addql #2,%a2
239a: d0fc 003e              addaw #62,%a0
239e: 1010                   moveb %a0@,%d0
23a0: c01a                   andb %a2@+,%d0
23a2: 8019                   orb %a1@+,%d0
23a4: 10c0                   moveb %d0,%a0@+
23a6: 1010                   moveb %a0@,%d0
23a8: c01a                   andb %a2@+,%d0
23aa: 8019                   orb %a1@+,%d0
23ac: 10c0                   moveb %d0,%a0@+
23ae: 5489                   addql #2,%a1
23b0: 548a                   addql #2,%a2
23b2: d0fc 003e              addaw #62,%a0
23b6: 1010                   moveb %a0@,%d0
23b8: c01a                   andb %a2@+,%d0
23ba: 8019                   orb %a1@+,%d0
23bc: 10c0                   moveb %d0,%a0@+
23be: 1010                   moveb %a0@,%d0
23c0: c01a                   andb %a2@+,%d0
23c2: 8019                   orb %a1@+,%d0
23c4: 10c0                   moveb %d0,%a0@+
23c6: 5489                   addql #2,%a1
23c8: 548a                   addql #2,%a2
23ca: d0fc 003e              addaw #62,%a0
23ce: 1010                   moveb %a0@,%d0
23d0: c01a                   andb %a2@+,%d0
23d2: 8019                   orb %a1@+,%d0
23d4: 10c0                   moveb %d0,%a0@+
23d6: 1010                   moveb %a0@,%d0
23d8: c01a                   andb %a2@+,%d0
23da: 8019                   orb %a1@+,%d0
23dc: 10c0                   moveb %d0,%a0@+
23de: 5489                   addql #2,%a1
23e0: 548a                   addql #2,%a2
23e2: d0fc 003e              addaw #62,%a0
23e6: 1010                   moveb %a0@,%d0
23e8: c01a                   andb %a2@+,%d0
23ea: 8019                   orb %a1@+,%d0
23ec: 10c0                   moveb %d0,%a0@+
23ee: 1010                   moveb %a0@,%d0
23f0: c01a                   andb %a2@+,%d0
23f2: 8019                   orb %a1@+,%d0
23f4: 10c0                   moveb %d0,%a0@+
23f6: 5489                   addql #2,%a1
23f8: 548a                   addql #2,%a2
23fa: d0fc 003e              addaw #62,%a0
23fe: 1010                   moveb %a0@,%d0
2400: c01a                   andb %a2@+,%d0
2402: 8019                   orb %a1@+,%d0
2404: 10c0                   moveb %d0,%a0@+
2406: 1010                   moveb %a0@,%d0
2408: c01a                   andb %a2@+,%d0
240a: 8019                   orb %a1@+,%d0
240c: 10c0                   moveb %d0,%a0@+
240e: 5489                   addql #2,%a1
2410: 548a                   addql #2,%a2
2412: d0fc 003e              addaw #62,%a0
2416: 1010                   moveb %a0@,%d0
2418: c01a                   andb %a2@+,%d0
241a: 8019                   orb %a1@+,%d0
241c: 10c0                   moveb %d0,%a0@+
241e: 1010                   moveb %a0@,%d0
2420: c01a                   andb %a2@+,%d0
2422: 8019                   orb %a1@+,%d0
2424: 10c0                   moveb %d0,%a0@+
2426: 5489                   addql #2,%a1
2428: 548a                   addql #2,%a2
242a: d0fc 003e              addaw #62,%a0
242e: 1010                   moveb %a0@,%d0
2430: c01a                   andb %a2@+,%d0
2432: 8019                   orb %a1@+,%d0
2434: 10c0                   moveb %d0,%a0@+
2436: 1010                   moveb %a0@,%d0
2438: c01a                   andb %a2@+,%d0
243a: 8019                   orb %a1@+,%d0
243c: 10c0                   moveb %d0,%a0@+
243e: 5489                   addql #2,%a1
2440: 548a                   addql #2,%a2
2442: d0fc 003e              addaw #62,%a0
2446: 1010                   moveb %a0@,%d0
2448: c01a                   andb %a2@+,%d0
244a: 8019                   orb %a1@+,%d0
244c: 10c0                   moveb %d0,%a0@+
244e: 1010                   moveb %a0@,%d0
2450: c01a                   andb %a2@+,%d0
2452: 8019                   orb %a1@+,%d0
2454: 10c0                   moveb %d0,%a0@+
2456: 5489                   addql #2,%a1
2458: 548a                   addql #2,%a2
245a: d0fc 003e              addaw #62,%a0
245e: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
2462: dffc 0000 000c         addal #12,%sp
2468: 6000 07ca              braw 0x2c34
246c: 0c40 0000              cmpiw #0,%d0
2470: 6600 0280              bnew 0x26f2
2474: 2f2d a1ce              movel %a5@(-24114),%sp@-
2478: 202e 000c              movel %fp@(12),%d0
247c: 0680 0000 0020         addil #32,%d0
2482: 5480                   addql #2,%d0
2484: 2f00                   movel %d0,%sp@-
2486: 202e 0008              movel %fp@(8),%d0
248a: 0680 0000 0020         addil #32,%d0
2490: 5480                   addql #2,%d0
2492: 2f00                   movel %d0,%sp@-
2494: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
2498: 246f 0010              moveal %sp@(16),%a2
249c: 226f 0014              moveal %sp@(20),%a1
24a0: 206f 0018              moveal %sp@(24),%a0
24a4: 1010                   moveb %a0@,%d0
24a6: c01a                   andb %a2@+,%d0
24a8: 8019                   orb %a1@+,%d0
24aa: 10c0                   moveb %d0,%a0@+
24ac: 1010                   moveb %a0@,%d0
24ae: c01a                   andb %a2@+,%d0
24b0: 8019                   orb %a1@+,%d0
24b2: 10c0                   moveb %d0,%a0@+
24b4: 5489                   addql #2,%a1
24b6: 548a                   addql #2,%a2
24b8: d0fc 003e              addaw #62,%a0
24bc: 1010                   moveb %a0@,%d0
24be: c01a                   andb %a2@+,%d0
24c0: 8019                   orb %a1@+,%d0
24c2: 10c0                   moveb %d0,%a0@+
24c4: 1010                   moveb %a0@,%d0
24c6: c01a                   andb %a2@+,%d0
24c8: 8019                   orb %a1@+,%d0
24ca: 10c0                   moveb %d0,%a0@+
24cc: 5489                   addql #2,%a1
24ce: 548a                   addql #2,%a2
24d0: d0fc 003e              addaw #62,%a0
24d4: 1010                   moveb %a0@,%d0
24d6: c01a                   andb %a2@+,%d0
24d8: 8019                   orb %a1@+,%d0
24da: 10c0                   moveb %d0,%a0@+
24dc: 1010                   moveb %a0@,%d0
24de: c01a                   andb %a2@+,%d0
24e0: 8019                   orb %a1@+,%d0
24e2: 10c0                   moveb %d0,%a0@+
24e4: 5489                   addql #2,%a1
24e6: 548a                   addql #2,%a2
24e8: d0fc 003e              addaw #62,%a0
24ec: 1010                   moveb %a0@,%d0
24ee: c01a                   andb %a2@+,%d0
24f0: 8019                   orb %a1@+,%d0
24f2: 10c0                   moveb %d0,%a0@+
24f4: 1010                   moveb %a0@,%d0
24f6: c01a                   andb %a2@+,%d0
24f8: 8019                   orb %a1@+,%d0
24fa: 10c0                   moveb %d0,%a0@+
24fc: 5489                   addql #2,%a1
24fe: 548a                   addql #2,%a2
2500: d0fc 003e              addaw #62,%a0
2504: 1010                   moveb %a0@,%d0
2506: c01a                   andb %a2@+,%d0
2508: 8019                   orb %a1@+,%d0
250a: 10c0                   moveb %d0,%a0@+
250c: 1010                   moveb %a0@,%d0
250e: c01a                   andb %a2@+,%d0
2510: 8019                   orb %a1@+,%d0
2512: 10c0                   moveb %d0,%a0@+
2514: 5489                   addql #2,%a1
2516: 548a                   addql #2,%a2
2518: d0fc 003e              addaw #62,%a0
251c: 1010                   moveb %a0@,%d0
251e: c01a                   andb %a2@+,%d0
2520: 8019                   orb %a1@+,%d0
2522: 10c0                   moveb %d0,%a0@+
2524: 1010                   moveb %a0@,%d0
2526: c01a                   andb %a2@+,%d0
2528: 8019                   orb %a1@+,%d0
252a: 10c0                   moveb %d0,%a0@+
252c: 5489                   addql #2,%a1
252e: 548a                   addql #2,%a2
2530: d0fc 003e              addaw #62,%a0
2534: 1010                   moveb %a0@,%d0
2536: c01a                   andb %a2@+,%d0
2538: 8019                   orb %a1@+,%d0
253a: 10c0                   moveb %d0,%a0@+
253c: 1010                   moveb %a0@,%d0
253e: c01a                   andb %a2@+,%d0
2540: 8019                   orb %a1@+,%d0
2542: 10c0                   moveb %d0,%a0@+
2544: 5489                   addql #2,%a1
2546: 548a                   addql #2,%a2
2548: d0fc 003e              addaw #62,%a0
254c: 1010                   moveb %a0@,%d0
254e: c01a                   andb %a2@+,%d0
2550: 8019                   orb %a1@+,%d0
2552: 10c0                   moveb %d0,%a0@+
2554: 1010                   moveb %a0@,%d0
2556: c01a                   andb %a2@+,%d0
2558: 8019                   orb %a1@+,%d0
255a: 10c0                   moveb %d0,%a0@+
255c: 5489                   addql #2,%a1
255e: 548a                   addql #2,%a2
2560: d0fc 003e              addaw #62,%a0
2564: 1010                   moveb %a0@,%d0
2566: c01a                   andb %a2@+,%d0
2568: 8019                   orb %a1@+,%d0
256a: 10c0                   moveb %d0,%a0@+
256c: 1010                   moveb %a0@,%d0
256e: c01a                   andb %a2@+,%d0
2570: 8019                   orb %a1@+,%d0
2572: 10c0                   moveb %d0,%a0@+
2574: 5489                   addql #2,%a1
2576: 548a                   addql #2,%a2
2578: d0fc 003e              addaw #62,%a0
257c: 1010                   moveb %a0@,%d0
257e: c01a                   andb %a2@+,%d0
2580: 8019                   orb %a1@+,%d0
2582: 10c0                   moveb %d0,%a0@+
2584: 1010                   moveb %a0@,%d0
2586: c01a                   andb %a2@+,%d0
2588: 8019                   orb %a1@+,%d0
258a: 10c0                   moveb %d0,%a0@+
258c: 5489                   addql #2,%a1
258e: 548a                   addql #2,%a2
2590: d0fc 003e              addaw #62,%a0
2594: 1010                   moveb %a0@,%d0
2596: c01a                   andb %a2@+,%d0
2598: 8019                   orb %a1@+,%d0
259a: 10c0                   moveb %d0,%a0@+
259c: 1010                   moveb %a0@,%d0
259e: c01a                   andb %a2@+,%d0
25a0: 8019                   orb %a1@+,%d0
25a2: 10c0                   moveb %d0,%a0@+
25a4: 5489                   addql #2,%a1
25a6: 548a                   addql #2,%a2
25a8: d0fc 003e              addaw #62,%a0
25ac: 1010                   moveb %a0@,%d0
25ae: c01a                   andb %a2@+,%d0
25b0: 8019                   orb %a1@+,%d0
25b2: 10c0                   moveb %d0,%a0@+
25b4: 1010                   moveb %a0@,%d0
25b6: c01a                   andb %a2@+,%d0
25b8: 8019                   orb %a1@+,%d0
25ba: 10c0                   moveb %d0,%a0@+
25bc: 5489                   addql #2,%a1
25be: 548a                   addql #2,%a2
25c0: d0fc 003e              addaw #62,%a0
25c4: 1010                   moveb %a0@,%d0
25c6: c01a                   andb %a2@+,%d0
25c8: 8019                   orb %a1@+,%d0
25ca: 10c0                   moveb %d0,%a0@+
25cc: 1010                   moveb %a0@,%d0
25ce: c01a                   andb %a2@+,%d0
25d0: 8019                   orb %a1@+,%d0
25d2: 10c0                   moveb %d0,%a0@+
25d4: 5489                   addql #2,%a1
25d6: 548a                   addql #2,%a2
25d8: d0fc 003e              addaw #62,%a0
25dc: 1010                   moveb %a0@,%d0
25de: c01a                   andb %a2@+,%d0
25e0: 8019                   orb %a1@+,%d0
25e2: 10c0                   moveb %d0,%a0@+
25e4: 1010                   moveb %a0@,%d0
25e6: c01a                   andb %a2@+,%d0
25e8: 8019                   orb %a1@+,%d0
25ea: 10c0                   moveb %d0,%a0@+
25ec: 5489                   addql #2,%a1
25ee: 548a                   addql #2,%a2
25f0: d0fc 003e              addaw #62,%a0
25f4: 1010                   moveb %a0@,%d0
25f6: c01a                   andb %a2@+,%d0
25f8: 8019                   orb %a1@+,%d0
25fa: 10c0                   moveb %d0,%a0@+
25fc: 1010                   moveb %a0@,%d0
25fe: c01a                   andb %a2@+,%d0
2600: 8019                   orb %a1@+,%d0
2602: 10c0                   moveb %d0,%a0@+
2604: 5489                   addql #2,%a1
2606: 548a                   addql #2,%a2
2608: d0fc 003e              addaw #62,%a0
260c: 1010                   moveb %a0@,%d0
260e: c01a                   andb %a2@+,%d0
2610: 8019                   orb %a1@+,%d0
2612: 10c0                   moveb %d0,%a0@+
2614: 1010                   moveb %a0@,%d0
2616: c01a                   andb %a2@+,%d0
2618: 8019                   orb %a1@+,%d0
261a: 10c0                   moveb %d0,%a0@+
261c: 5489                   addql #2,%a1
261e: 548a                   addql #2,%a2
2620: d0fc 003e              addaw #62,%a0
2624: 1010                   moveb %a0@,%d0
2626: c01a                   andb %a2@+,%d0
2628: 8019                   orb %a1@+,%d0
262a: 10c0                   moveb %d0,%a0@+
262c: 1010                   moveb %a0@,%d0
262e: c01a                   andb %a2@+,%d0
2630: 8019                   orb %a1@+,%d0
2632: 10c0                   moveb %d0,%a0@+
2634: 5489                   addql #2,%a1
2636: 548a                   addql #2,%a2
2638: d0fc 003e              addaw #62,%a0
263c: 1010                   moveb %a0@,%d0
263e: c01a                   andb %a2@+,%d0
2640: 8019                   orb %a1@+,%d0
2642: 10c0                   moveb %d0,%a0@+
2644: 1010                   moveb %a0@,%d0
2646: c01a                   andb %a2@+,%d0
2648: 8019                   orb %a1@+,%d0
264a: 10c0                   moveb %d0,%a0@+
264c: 5489                   addql #2,%a1
264e: 548a                   addql #2,%a2
2650: d0fc 003e              addaw #62,%a0
2654: 1010                   moveb %a0@,%d0
2656: c01a                   andb %a2@+,%d0
2658: 8019                   orb %a1@+,%d0
265a: 10c0                   moveb %d0,%a0@+
265c: 1010                   moveb %a0@,%d0
265e: c01a                   andb %a2@+,%d0
2660: 8019                   orb %a1@+,%d0
2662: 10c0                   moveb %d0,%a0@+
2664: 5489                   addql #2,%a1
2666: 548a                   addql #2,%a2
2668: d0fc 003e              addaw #62,%a0
266c: 1010                   moveb %a0@,%d0
266e: c01a                   andb %a2@+,%d0
2670: 8019                   orb %a1@+,%d0
2672: 10c0                   moveb %d0,%a0@+
2674: 1010                   moveb %a0@,%d0
2676: c01a                   andb %a2@+,%d0
2678: 8019                   orb %a1@+,%d0
267a: 10c0                   moveb %d0,%a0@+
267c: 5489                   addql #2,%a1
267e: 548a                   addql #2,%a2
2680: d0fc 003e              addaw #62,%a0
2684: 1010                   moveb %a0@,%d0
2686: c01a                   andb %a2@+,%d0
2688: 8019                   orb %a1@+,%d0
268a: 10c0                   moveb %d0,%a0@+
268c: 1010                   moveb %a0@,%d0
268e: c01a                   andb %a2@+,%d0
2690: 8019                   orb %a1@+,%d0
2692: 10c0                   moveb %d0,%a0@+
2694: 5489                   addql #2,%a1
2696: 548a                   addql #2,%a2
2698: d0fc 003e              addaw #62,%a0
269c: 1010                   moveb %a0@,%d0
269e: c01a                   andb %a2@+,%d0
26a0: 8019                   orb %a1@+,%d0
26a2: 10c0                   moveb %d0,%a0@+
26a4: 1010                   moveb %a0@,%d0
26a6: c01a                   andb %a2@+,%d0
26a8: 8019                   orb %a1@+,%d0
26aa: 10c0                   moveb %d0,%a0@+
26ac: 5489                   addql #2,%a1
26ae: 548a                   addql #2,%a2
26b0: d0fc 003e              addaw #62,%a0
26b4: 1010                   moveb %a0@,%d0
26b6: c01a                   andb %a2@+,%d0
26b8: 8019                   orb %a1@+,%d0
26ba: 10c0                   moveb %d0,%a0@+
26bc: 1010                   moveb %a0@,%d0
26be: c01a                   andb %a2@+,%d0
26c0: 8019                   orb %a1@+,%d0
26c2: 10c0                   moveb %d0,%a0@+
26c4: 5489                   addql #2,%a1
26c6: 548a                   addql #2,%a2
26c8: d0fc 003e              addaw #62,%a0
26cc: 1010                   moveb %a0@,%d0
26ce: c01a                   andb %a2@+,%d0
26d0: 8019                   orb %a1@+,%d0
26d2: 10c0                   moveb %d0,%a0@+
26d4: 1010                   moveb %a0@,%d0
26d6: c01a                   andb %a2@+,%d0
26d8: 8019                   orb %a1@+,%d0
26da: 10c0                   moveb %d0,%a0@+
26dc: 5489                   addql #2,%a1
26de: 548a                   addql #2,%a2
26e0: d0fc 003e              addaw #62,%a0
26e4: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
26e8: dffc 0000 000c         addal #12,%sp
26ee: 6000 0544              braw 0x2c34
26f2: 0c40 0028              cmpiw #40,%d0
26f6: 6600 027c              bnew 0x2974
26fa: 202d a1ce              movel %a5@(-24114),%d0
26fe: 0680 0000 4e00         addil #19968,%d0
2704: 2f00                   movel %d0,%sp@-
2706: 202e 000c              movel %fp@(12),%d0
270a: 5480                   addql #2,%d0
270c: 2f00                   movel %d0,%sp@-
270e: 202e 0008              movel %fp@(8),%d0
2712: 5480                   addql #2,%d0
2714: 2f00                   movel %d0,%sp@-
2716: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
271a: 246f 0010              moveal %sp@(16),%a2
271e: 226f 0014              moveal %sp@(20),%a1
2722: 206f 0018              moveal %sp@(24),%a0
2726: 1010                   moveb %a0@,%d0
2728: c01a                   andb %a2@+,%d0
272a: 8019                   orb %a1@+,%d0
272c: 10c0                   moveb %d0,%a0@+
272e: 1010                   moveb %a0@,%d0
2730: c01a                   andb %a2@+,%d0
2732: 8019                   orb %a1@+,%d0
2734: 10c0                   moveb %d0,%a0@+
2736: 5489                   addql #2,%a1
2738: 548a                   addql #2,%a2
273a: d0fc 003e              addaw #62,%a0
273e: 1010                   moveb %a0@,%d0
2740: c01a                   andb %a2@+,%d0
2742: 8019                   orb %a1@+,%d0
2744: 10c0                   moveb %d0,%a0@+
2746: 1010                   moveb %a0@,%d0
2748: c01a                   andb %a2@+,%d0
274a: 8019                   orb %a1@+,%d0
274c: 10c0                   moveb %d0,%a0@+
274e: 5489                   addql #2,%a1
2750: 548a                   addql #2,%a2
2752: d0fc 003e              addaw #62,%a0
2756: 1010                   moveb %a0@,%d0
2758: c01a                   andb %a2@+,%d0
275a: 8019                   orb %a1@+,%d0
275c: 10c0                   moveb %d0,%a0@+
275e: 1010                   moveb %a0@,%d0
2760: c01a                   andb %a2@+,%d0
2762: 8019                   orb %a1@+,%d0
2764: 10c0                   moveb %d0,%a0@+
2766: 5489                   addql #2,%a1
2768: 548a                   addql #2,%a2
276a: d0fc 003e              addaw #62,%a0
276e: 1010                   moveb %a0@,%d0
2770: c01a                   andb %a2@+,%d0
2772: 8019                   orb %a1@+,%d0
2774: 10c0                   moveb %d0,%a0@+
2776: 1010                   moveb %a0@,%d0
2778: c01a                   andb %a2@+,%d0
277a: 8019                   orb %a1@+,%d0
277c: 10c0                   moveb %d0,%a0@+
277e: 5489                   addql #2,%a1
2780: 548a                   addql #2,%a2
2782: d0fc 003e              addaw #62,%a0
2786: 1010                   moveb %a0@,%d0
2788: c01a                   andb %a2@+,%d0
278a: 8019                   orb %a1@+,%d0
278c: 10c0                   moveb %d0,%a0@+
278e: 1010                   moveb %a0@,%d0
2790: c01a                   andb %a2@+,%d0
2792: 8019                   orb %a1@+,%d0
2794: 10c0                   moveb %d0,%a0@+
2796: 5489                   addql #2,%a1
2798: 548a                   addql #2,%a2
279a: d0fc 003e              addaw #62,%a0
279e: 1010                   moveb %a0@,%d0
27a0: c01a                   andb %a2@+,%d0
27a2: 8019                   orb %a1@+,%d0
27a4: 10c0                   moveb %d0,%a0@+
27a6: 1010                   moveb %a0@,%d0
27a8: c01a                   andb %a2@+,%d0
27aa: 8019                   orb %a1@+,%d0
27ac: 10c0                   moveb %d0,%a0@+
27ae: 5489                   addql #2,%a1
27b0: 548a                   addql #2,%a2
27b2: d0fc 003e              addaw #62,%a0
27b6: 1010                   moveb %a0@,%d0
27b8: c01a                   andb %a2@+,%d0
27ba: 8019                   orb %a1@+,%d0
27bc: 10c0                   moveb %d0,%a0@+
27be: 1010                   moveb %a0@,%d0
27c0: c01a                   andb %a2@+,%d0
27c2: 8019                   orb %a1@+,%d0
27c4: 10c0                   moveb %d0,%a0@+
27c6: 5489                   addql #2,%a1
27c8: 548a                   addql #2,%a2
27ca: d0fc 003e              addaw #62,%a0
27ce: 1010                   moveb %a0@,%d0
27d0: c01a                   andb %a2@+,%d0
27d2: 8019                   orb %a1@+,%d0
27d4: 10c0                   moveb %d0,%a0@+
27d6: 1010                   moveb %a0@,%d0
27d8: c01a                   andb %a2@+,%d0
27da: 8019                   orb %a1@+,%d0
27dc: 10c0                   moveb %d0,%a0@+
27de: 5489                   addql #2,%a1
27e0: 548a                   addql #2,%a2
27e2: d0fc 003e              addaw #62,%a0
27e6: 1010                   moveb %a0@,%d0
27e8: c01a                   andb %a2@+,%d0
27ea: 8019                   orb %a1@+,%d0
27ec: 10c0                   moveb %d0,%a0@+
27ee: 1010                   moveb %a0@,%d0
27f0: c01a                   andb %a2@+,%d0
27f2: 8019                   orb %a1@+,%d0
27f4: 10c0                   moveb %d0,%a0@+
27f6: 5489                   addql #2,%a1
27f8: 548a                   addql #2,%a2
27fa: d0fc 003e              addaw #62,%a0
27fe: 1010                   moveb %a0@,%d0
2800: c01a                   andb %a2@+,%d0
2802: 8019                   orb %a1@+,%d0
2804: 10c0                   moveb %d0,%a0@+
2806: 1010                   moveb %a0@,%d0
2808: c01a                   andb %a2@+,%d0
280a: 8019                   orb %a1@+,%d0
280c: 10c0                   moveb %d0,%a0@+
280e: 5489                   addql #2,%a1
2810: 548a                   addql #2,%a2
2812: d0fc 003e              addaw #62,%a0
2816: 1010                   moveb %a0@,%d0
2818: c01a                   andb %a2@+,%d0
281a: 8019                   orb %a1@+,%d0
281c: 10c0                   moveb %d0,%a0@+
281e: 1010                   moveb %a0@,%d0
2820: c01a                   andb %a2@+,%d0
2822: 8019                   orb %a1@+,%d0
2824: 10c0                   moveb %d0,%a0@+
2826: 5489                   addql #2,%a1
2828: 548a                   addql #2,%a2
282a: d0fc 003e              addaw #62,%a0
282e: 1010                   moveb %a0@,%d0
2830: c01a                   andb %a2@+,%d0
2832: 8019                   orb %a1@+,%d0
2834: 10c0                   moveb %d0,%a0@+
2836: 1010                   moveb %a0@,%d0
2838: c01a                   andb %a2@+,%d0
283a: 8019                   orb %a1@+,%d0
283c: 10c0                   moveb %d0,%a0@+
283e: 5489                   addql #2,%a1
2840: 548a                   addql #2,%a2
2842: d0fc 003e              addaw #62,%a0
2846: 1010                   moveb %a0@,%d0
2848: c01a                   andb %a2@+,%d0
284a: 8019                   orb %a1@+,%d0
284c: 10c0                   moveb %d0,%a0@+
284e: 1010                   moveb %a0@,%d0
2850: c01a                   andb %a2@+,%d0
2852: 8019                   orb %a1@+,%d0
2854: 10c0                   moveb %d0,%a0@+
2856: 5489                   addql #2,%a1
2858: 548a                   addql #2,%a2
285a: d0fc 003e              addaw #62,%a0
285e: 1010                   moveb %a0@,%d0
2860: c01a                   andb %a2@+,%d0
2862: 8019                   orb %a1@+,%d0
2864: 10c0                   moveb %d0,%a0@+
2866: 1010                   moveb %a0@,%d0
2868: c01a                   andb %a2@+,%d0
286a: 8019                   orb %a1@+,%d0
286c: 10c0                   moveb %d0,%a0@+
286e: 5489                   addql #2,%a1
2870: 548a                   addql #2,%a2
2872: d0fc 003e              addaw #62,%a0
2876: 1010                   moveb %a0@,%d0
2878: c01a                   andb %a2@+,%d0
287a: 8019                   orb %a1@+,%d0
287c: 10c0                   moveb %d0,%a0@+
287e: 1010                   moveb %a0@,%d0
2880: c01a                   andb %a2@+,%d0
2882: 8019                   orb %a1@+,%d0
2884: 10c0                   moveb %d0,%a0@+
2886: 5489                   addql #2,%a1
2888: 548a                   addql #2,%a2
288a: d0fc 003e              addaw #62,%a0
288e: 1010                   moveb %a0@,%d0
2890: c01a                   andb %a2@+,%d0
2892: 8019                   orb %a1@+,%d0
2894: 10c0                   moveb %d0,%a0@+
2896: 1010                   moveb %a0@,%d0
2898: c01a                   andb %a2@+,%d0
289a: 8019                   orb %a1@+,%d0
289c: 10c0                   moveb %d0,%a0@+
289e: 5489                   addql #2,%a1
28a0: 548a                   addql #2,%a2
28a2: d0fc 003e              addaw #62,%a0
28a6: 1010                   moveb %a0@,%d0
28a8: c01a                   andb %a2@+,%d0
28aa: 8019                   orb %a1@+,%d0
28ac: 10c0                   moveb %d0,%a0@+
28ae: 1010                   moveb %a0@,%d0
28b0: c01a                   andb %a2@+,%d0
28b2: 8019                   orb %a1@+,%d0
28b4: 10c0                   moveb %d0,%a0@+
28b6: 5489                   addql #2,%a1
28b8: 548a                   addql #2,%a2
28ba: d0fc 003e              addaw #62,%a0
28be: 1010                   moveb %a0@,%d0
28c0: c01a                   andb %a2@+,%d0
28c2: 8019                   orb %a1@+,%d0
28c4: 10c0                   moveb %d0,%a0@+
28c6: 1010                   moveb %a0@,%d0
28c8: c01a                   andb %a2@+,%d0
28ca: 8019                   orb %a1@+,%d0
28cc: 10c0                   moveb %d0,%a0@+
28ce: 5489                   addql #2,%a1
28d0: 548a                   addql #2,%a2
28d2: d0fc 003e              addaw #62,%a0
28d6: 1010                   moveb %a0@,%d0
28d8: c01a                   andb %a2@+,%d0
28da: 8019                   orb %a1@+,%d0
28dc: 10c0                   moveb %d0,%a0@+
28de: 1010                   moveb %a0@,%d0
28e0: c01a                   andb %a2@+,%d0
28e2: 8019                   orb %a1@+,%d0
28e4: 10c0                   moveb %d0,%a0@+
28e6: 5489                   addql #2,%a1
28e8: 548a                   addql #2,%a2
28ea: d0fc 003e              addaw #62,%a0
28ee: 1010                   moveb %a0@,%d0
28f0: c01a                   andb %a2@+,%d0
28f2: 8019                   orb %a1@+,%d0
28f4: 10c0                   moveb %d0,%a0@+
28f6: 1010                   moveb %a0@,%d0
28f8: c01a                   andb %a2@+,%d0
28fa: 8019                   orb %a1@+,%d0
28fc: 10c0                   moveb %d0,%a0@+
28fe: 5489                   addql #2,%a1
2900: 548a                   addql #2,%a2
2902: d0fc 003e              addaw #62,%a0
2906: 1010                   moveb %a0@,%d0
2908: c01a                   andb %a2@+,%d0
290a: 8019                   orb %a1@+,%d0
290c: 10c0                   moveb %d0,%a0@+
290e: 1010                   moveb %a0@,%d0
2910: c01a                   andb %a2@+,%d0
2912: 8019                   orb %a1@+,%d0
2914: 10c0                   moveb %d0,%a0@+
2916: 5489                   addql #2,%a1
2918: 548a                   addql #2,%a2
291a: d0fc 003e              addaw #62,%a0
291e: 1010                   moveb %a0@,%d0
2920: c01a                   andb %a2@+,%d0
2922: 8019                   orb %a1@+,%d0
2924: 10c0                   moveb %d0,%a0@+
2926: 1010                   moveb %a0@,%d0
2928: c01a                   andb %a2@+,%d0
292a: 8019                   orb %a1@+,%d0
292c: 10c0                   moveb %d0,%a0@+
292e: 5489                   addql #2,%a1
2930: 548a                   addql #2,%a2
2932: d0fc 003e              addaw #62,%a0
2936: 1010                   moveb %a0@,%d0
2938: c01a                   andb %a2@+,%d0
293a: 8019                   orb %a1@+,%d0
293c: 10c0                   moveb %d0,%a0@+
293e: 1010                   moveb %a0@,%d0
2940: c01a                   andb %a2@+,%d0
2942: 8019                   orb %a1@+,%d0
2944: 10c0                   moveb %d0,%a0@+
2946: 5489                   addql #2,%a1
2948: 548a                   addql #2,%a2
294a: d0fc 003e              addaw #62,%a0
294e: 1010                   moveb %a0@,%d0
2950: c01a                   andb %a2@+,%d0
2952: 8019                   orb %a1@+,%d0
2954: 10c0                   moveb %d0,%a0@+
2956: 1010                   moveb %a0@,%d0
2958: c01a                   andb %a2@+,%d0
295a: 8019                   orb %a1@+,%d0
295c: 10c0                   moveb %d0,%a0@+
295e: 5489                   addql #2,%a1
2960: 548a                   addql #2,%a2
2962: d0fc 003e              addaw #62,%a0
2966: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
296a: dffc 0000 000c         addal #12,%sp
2970: 6000 02c2              braw 0x2c34
2974: 0c40 0029              cmpiw #41,%d0
2978: 6600 01bc              bnew 0x2b36
297c: 202d a1ce              movel %a5@(-24114),%d0
2980: 0680 0000 5000         addil #20480,%d0
2986: 2f00                   movel %d0,%sp@-
2988: 202e 000c              movel %fp@(12),%d0
298c: 5480                   addql #2,%d0
298e: 2f00                   movel %d0,%sp@-
2990: 202e 0008              movel %fp@(8),%d0
2994: 5480                   addql #2,%d0
2996: 2f00                   movel %d0,%sp@-
2998: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
299c: 246f 0010              moveal %sp@(16),%a2
29a0: 226f 0014              moveal %sp@(20),%a1
29a4: 206f 0018              moveal %sp@(24),%a0
29a8: 1010                   moveb %a0@,%d0
29aa: c01a                   andb %a2@+,%d0
29ac: 8019                   orb %a1@+,%d0
29ae: 10c0                   moveb %d0,%a0@+
29b0: 1010                   moveb %a0@,%d0
29b2: c01a                   andb %a2@+,%d0
29b4: 8019                   orb %a1@+,%d0
29b6: 10c0                   moveb %d0,%a0@+
29b8: 5489                   addql #2,%a1
29ba: 548a                   addql #2,%a2
29bc: d0fc 003e              addaw #62,%a0
29c0: 1010                   moveb %a0@,%d0
29c2: c01a                   andb %a2@+,%d0
29c4: 8019                   orb %a1@+,%d0
29c6: 10c0                   moveb %d0,%a0@+
29c8: 1010                   moveb %a0@,%d0
29ca: c01a                   andb %a2@+,%d0
29cc: 8019                   orb %a1@+,%d0
29ce: 10c0                   moveb %d0,%a0@+
29d0: 5489                   addql #2,%a1
29d2: 548a                   addql #2,%a2
29d4: d0fc 003e              addaw #62,%a0
29d8: 1010                   moveb %a0@,%d0
29da: c01a                   andb %a2@+,%d0
29dc: 8019                   orb %a1@+,%d0
29de: 10c0                   moveb %d0,%a0@+
29e0: 1010                   moveb %a0@,%d0
29e2: c01a                   andb %a2@+,%d0
29e4: 8019                   orb %a1@+,%d0
29e6: 10c0                   moveb %d0,%a0@+
29e8: 5489                   addql #2,%a1
29ea: 548a                   addql #2,%a2
29ec: d0fc 003e              addaw #62,%a0
29f0: 1010                   moveb %a0@,%d0
29f2: c01a                   andb %a2@+,%d0
29f4: 8019                   orb %a1@+,%d0
29f6: 10c0                   moveb %d0,%a0@+
29f8: 1010                   moveb %a0@,%d0
29fa: c01a                   andb %a2@+,%d0
29fc: 8019                   orb %a1@+,%d0
29fe: 10c0                   moveb %d0,%a0@+
2a00: 5489                   addql #2,%a1
2a02: 548a                   addql #2,%a2
2a04: d0fc 003e              addaw #62,%a0
2a08: 1010                   moveb %a0@,%d0
2a0a: c01a                   andb %a2@+,%d0
2a0c: 8019                   orb %a1@+,%d0
2a0e: 10c0                   moveb %d0,%a0@+
2a10: 1010                   moveb %a0@,%d0
2a12: c01a                   andb %a2@+,%d0
2a14: 8019                   orb %a1@+,%d0
2a16: 10c0                   moveb %d0,%a0@+
2a18: 5489                   addql #2,%a1
2a1a: 548a                   addql #2,%a2
2a1c: d0fc 003e              addaw #62,%a0
2a20: 1010                   moveb %a0@,%d0
2a22: c01a                   andb %a2@+,%d0
2a24: 8019                   orb %a1@+,%d0
2a26: 10c0                   moveb %d0,%a0@+
2a28: 1010                   moveb %a0@,%d0
2a2a: c01a                   andb %a2@+,%d0
2a2c: 8019                   orb %a1@+,%d0
2a2e: 10c0                   moveb %d0,%a0@+
2a30: 5489                   addql #2,%a1
2a32: 548a                   addql #2,%a2
2a34: d0fc 003e              addaw #62,%a0
2a38: 1010                   moveb %a0@,%d0
2a3a: c01a                   andb %a2@+,%d0
2a3c: 8019                   orb %a1@+,%d0
2a3e: 10c0                   moveb %d0,%a0@+
2a40: 1010                   moveb %a0@,%d0
2a42: c01a                   andb %a2@+,%d0
2a44: 8019                   orb %a1@+,%d0
2a46: 10c0                   moveb %d0,%a0@+
2a48: 5489                   addql #2,%a1
2a4a: 548a                   addql #2,%a2
2a4c: d0fc 003e              addaw #62,%a0
2a50: 1010                   moveb %a0@,%d0
2a52: c01a                   andb %a2@+,%d0
2a54: 8019                   orb %a1@+,%d0
2a56: 10c0                   moveb %d0,%a0@+
2a58: 1010                   moveb %a0@,%d0
2a5a: c01a                   andb %a2@+,%d0
2a5c: 8019                   orb %a1@+,%d0
2a5e: 10c0                   moveb %d0,%a0@+
2a60: 5489                   addql #2,%a1
2a62: 548a                   addql #2,%a2
2a64: d0fc 003e              addaw #62,%a0
2a68: 1010                   moveb %a0@,%d0
2a6a: c01a                   andb %a2@+,%d0
2a6c: 8019                   orb %a1@+,%d0
2a6e: 10c0                   moveb %d0,%a0@+
2a70: 1010                   moveb %a0@,%d0
2a72: c01a                   andb %a2@+,%d0
2a74: 8019                   orb %a1@+,%d0
2a76: 10c0                   moveb %d0,%a0@+
2a78: 5489                   addql #2,%a1
2a7a: 548a                   addql #2,%a2
2a7c: d0fc 003e              addaw #62,%a0
2a80: 1010                   moveb %a0@,%d0
2a82: c01a                   andb %a2@+,%d0
2a84: 8019                   orb %a1@+,%d0
2a86: 10c0                   moveb %d0,%a0@+
2a88: 1010                   moveb %a0@,%d0
2a8a: c01a                   andb %a2@+,%d0
2a8c: 8019                   orb %a1@+,%d0
2a8e: 10c0                   moveb %d0,%a0@+
2a90: 5489                   addql #2,%a1
2a92: 548a                   addql #2,%a2
2a94: d0fc 003e              addaw #62,%a0
2a98: 1010                   moveb %a0@,%d0
2a9a: c01a                   andb %a2@+,%d0
2a9c: 8019                   orb %a1@+,%d0
2a9e: 10c0                   moveb %d0,%a0@+
2aa0: 1010                   moveb %a0@,%d0
2aa2: c01a                   andb %a2@+,%d0
2aa4: 8019                   orb %a1@+,%d0
2aa6: 10c0                   moveb %d0,%a0@+
2aa8: 5489                   addql #2,%a1
2aaa: 548a                   addql #2,%a2
2aac: d0fc 003e              addaw #62,%a0
2ab0: 1010                   moveb %a0@,%d0
2ab2: c01a                   andb %a2@+,%d0
2ab4: 8019                   orb %a1@+,%d0
2ab6: 10c0                   moveb %d0,%a0@+
2ab8: 1010                   moveb %a0@,%d0
2aba: c01a                   andb %a2@+,%d0
2abc: 8019                   orb %a1@+,%d0
2abe: 10c0                   moveb %d0,%a0@+
2ac0: 5489                   addql #2,%a1
2ac2: 548a                   addql #2,%a2
2ac4: d0fc 003e              addaw #62,%a0
2ac8: 1010                   moveb %a0@,%d0
2aca: c01a                   andb %a2@+,%d0
2acc: 8019                   orb %a1@+,%d0
2ace: 10c0                   moveb %d0,%a0@+
2ad0: 1010                   moveb %a0@,%d0
2ad2: c01a                   andb %a2@+,%d0
2ad4: 8019                   orb %a1@+,%d0
2ad6: 10c0                   moveb %d0,%a0@+
2ad8: 5489                   addql #2,%a1
2ada: 548a                   addql #2,%a2
2adc: d0fc 003e              addaw #62,%a0
2ae0: 1010                   moveb %a0@,%d0
2ae2: c01a                   andb %a2@+,%d0
2ae4: 8019                   orb %a1@+,%d0
2ae6: 10c0                   moveb %d0,%a0@+
2ae8: 1010                   moveb %a0@,%d0
2aea: c01a                   andb %a2@+,%d0
2aec: 8019                   orb %a1@+,%d0
2aee: 10c0                   moveb %d0,%a0@+
2af0: 5489                   addql #2,%a1
2af2: 548a                   addql #2,%a2
2af4: d0fc 003e              addaw #62,%a0
2af8: 1010                   moveb %a0@,%d0
2afa: c01a                   andb %a2@+,%d0
2afc: 8019                   orb %a1@+,%d0
2afe: 10c0                   moveb %d0,%a0@+
2b00: 1010                   moveb %a0@,%d0
2b02: c01a                   andb %a2@+,%d0
2b04: 8019                   orb %a1@+,%d0
2b06: 10c0                   moveb %d0,%a0@+
2b08: 5489                   addql #2,%a1
2b0a: 548a                   addql #2,%a2
2b0c: d0fc 003e              addaw #62,%a0
2b10: 1010                   moveb %a0@,%d0
2b12: c01a                   andb %a2@+,%d0
2b14: 8019                   orb %a1@+,%d0
2b16: 10c0                   moveb %d0,%a0@+
2b18: 1010                   moveb %a0@,%d0
2b1a: c01a                   andb %a2@+,%d0
2b1c: 8019                   orb %a1@+,%d0
2b1e: 10c0                   moveb %d0,%a0@+
2b20: 5489                   addql #2,%a1
2b22: 548a                   addql #2,%a2
2b24: d0fc 003e              addaw #62,%a0
2b28: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
2b2c: dffc 0000 000c         addal #12,%sp
2b32: 6000 0100              braw 0x2c34
2b36: 0c40 002a              cmpiw #42,%d0
2b3a: 6600 00f8              bnew 0x2c34
2b3e: 202d a1ce              movel %a5@(-24114),%d0
2b42: 0680 0000 5200         addil #20992,%d0
2b48: 2f00                   movel %d0,%sp@-
2b4a: 202e 000c              movel %fp@(12),%d0
2b4e: 5480                   addql #2,%d0
2b50: 2f00                   movel %d0,%sp@-
2b52: 202e 0008              movel %fp@(8),%d0
2b56: 5480                   addql #2,%d0
2b58: 2f00                   movel %d0,%sp@-
2b5a: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
2b5e: 246f 0010              moveal %sp@(16),%a2
2b62: 226f 0014              moveal %sp@(20),%a1
2b66: 206f 0018              moveal %sp@(24),%a0
2b6a: 1010                   moveb %a0@,%d0
2b6c: c01a                   andb %a2@+,%d0
2b6e: 8019                   orb %a1@+,%d0
2b70: 10c0                   moveb %d0,%a0@+
2b72: 1010                   moveb %a0@,%d0
2b74: c01a                   andb %a2@+,%d0
2b76: 8019                   orb %a1@+,%d0
2b78: 10c0                   moveb %d0,%a0@+
2b7a: 5489                   addql #2,%a1
2b7c: 548a                   addql #2,%a2
2b7e: d0fc 003e              addaw #62,%a0
2b82: 1010                   moveb %a0@,%d0
2b84: c01a                   andb %a2@+,%d0
2b86: 8019                   orb %a1@+,%d0
2b88: 10c0                   moveb %d0,%a0@+
2b8a: 1010                   moveb %a0@,%d0
2b8c: c01a                   andb %a2@+,%d0
2b8e: 8019                   orb %a1@+,%d0
2b90: 10c0                   moveb %d0,%a0@+
2b92: 5489                   addql #2,%a1
2b94: 548a                   addql #2,%a2
2b96: d0fc 003e              addaw #62,%a0
2b9a: 1010                   moveb %a0@,%d0
2b9c: c01a                   andb %a2@+,%d0
2b9e: 8019                   orb %a1@+,%d0
2ba0: 10c0                   moveb %d0,%a0@+
2ba2: 1010                   moveb %a0@,%d0
2ba4: c01a                   andb %a2@+,%d0
2ba6: 8019                   orb %a1@+,%d0
2ba8: 10c0                   moveb %d0,%a0@+
2baa: 5489                   addql #2,%a1
2bac: 548a                   addql #2,%a2
2bae: d0fc 003e              addaw #62,%a0
2bb2: 1010                   moveb %a0@,%d0
2bb4: c01a                   andb %a2@+,%d0
2bb6: 8019                   orb %a1@+,%d0
2bb8: 10c0                   moveb %d0,%a0@+
2bba: 1010                   moveb %a0@,%d0
2bbc: c01a                   andb %a2@+,%d0
2bbe: 8019                   orb %a1@+,%d0
2bc0: 10c0                   moveb %d0,%a0@+
2bc2: 5489                   addql #2,%a1
2bc4: 548a                   addql #2,%a2
2bc6: d0fc 003e              addaw #62,%a0
2bca: 1010                   moveb %a0@,%d0
2bcc: c01a                   andb %a2@+,%d0
2bce: 8019                   orb %a1@+,%d0
2bd0: 10c0                   moveb %d0,%a0@+
2bd2: 1010                   moveb %a0@,%d0
2bd4: c01a                   andb %a2@+,%d0
2bd6: 8019                   orb %a1@+,%d0
2bd8: 10c0                   moveb %d0,%a0@+
2bda: 5489                   addql #2,%a1
2bdc: 548a                   addql #2,%a2
2bde: d0fc 003e              addaw #62,%a0
2be2: 1010                   moveb %a0@,%d0
2be4: c01a                   andb %a2@+,%d0
2be6: 8019                   orb %a1@+,%d0
2be8: 10c0                   moveb %d0,%a0@+
2bea: 1010                   moveb %a0@,%d0
2bec: c01a                   andb %a2@+,%d0
2bee: 8019                   orb %a1@+,%d0
2bf0: 10c0                   moveb %d0,%a0@+
2bf2: 5489                   addql #2,%a1
2bf4: 548a                   addql #2,%a2
2bf6: d0fc 003e              addaw #62,%a0
2bfa: 1010                   moveb %a0@,%d0
2bfc: c01a                   andb %a2@+,%d0
2bfe: 8019                   orb %a1@+,%d0
2c00: 10c0                   moveb %d0,%a0@+
2c02: 1010                   moveb %a0@,%d0
2c04: c01a                   andb %a2@+,%d0
2c06: 8019                   orb %a1@+,%d0
2c08: 10c0                   moveb %d0,%a0@+
2c0a: 5489                   addql #2,%a1
2c0c: 548a                   addql #2,%a2
2c0e: d0fc 003e              addaw #62,%a0
2c12: 1010                   moveb %a0@,%d0
2c14: c01a                   andb %a2@+,%d0
2c16: 8019                   orb %a1@+,%d0
2c18: 10c0                   moveb %d0,%a0@+
2c1a: 1010                   moveb %a0@,%d0
2c1c: c01a                   andb %a2@+,%d0
2c1e: 8019                   orb %a1@+,%d0
2c20: 10c0                   moveb %d0,%a0@+
2c22: 5489                   addql #2,%a1
2c24: 548a                   addql #2,%a2
2c26: d0fc 003e              addaw #62,%a0
2c2a: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
2c2e: dffc 0000 000c         addal #12,%sp
2c34: 6000 3bda              braw 0x6810
2c38: 0c40 005f              cmpiw #95,%d0
2c3c: 6600 11ee              bnew 0x3e2c
2c40: 302e 0010              movew %fp@(16),%d0
2c44: 0c40 0001              cmpiw #1,%d0
2c48: 6d00 044a              bltw 0x3094
2c4c: 0c40 0027              cmpiw #39,%d0
2c50: 6e00 0442              bgtw 0x3094
2c54: 302e 0010              movew %fp@(16),%d0
2c58: 5340                   subqw #1,%d0
2c5a: 7209                   moveq #9,%d1
2c5c: e368                   lslw %d1,%d0
2c5e: 48c0                   extl %d0
2c60: d0ad a1ce              addl %a5@(-24114),%d0
2c64: 2f00                   movel %d0,%sp@-
2c66: 202e 000c              movel %fp@(12),%d0
2c6a: 5280                   addql #1,%d0
2c6c: 2f00                   movel %d0,%sp@-
2c6e: 202e 0008              movel %fp@(8),%d0
2c72: 5280                   addql #1,%d0
2c74: 2f00                   movel %d0,%sp@-
2c76: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
2c7a: 246f 0010              moveal %sp@(16),%a2
2c7e: 226f 0014              moveal %sp@(20),%a1
2c82: 206f 0018              moveal %sp@(24),%a0
2c86: 1010                   moveb %a0@,%d0
2c88: c01a                   andb %a2@+,%d0
2c8a: 8019                   orb %a1@+,%d0
2c8c: 10c0                   moveb %d0,%a0@+
2c8e: 1010                   moveb %a0@,%d0
2c90: c01a                   andb %a2@+,%d0
2c92: 8019                   orb %a1@+,%d0
2c94: 10c0                   moveb %d0,%a0@+
2c96: 1010                   moveb %a0@,%d0
2c98: c01a                   andb %a2@+,%d0
2c9a: 8019                   orb %a1@+,%d0
2c9c: 10c0                   moveb %d0,%a0@+
2c9e: 5289                   addql #1,%a1
2ca0: 528a                   addql #1,%a2
2ca2: d0fc 003d              addaw #61,%a0
2ca6: 1010                   moveb %a0@,%d0
2ca8: c01a                   andb %a2@+,%d0
2caa: 8019                   orb %a1@+,%d0
2cac: 10c0                   moveb %d0,%a0@+
2cae: 1010                   moveb %a0@,%d0
2cb0: c01a                   andb %a2@+,%d0
2cb2: 8019                   orb %a1@+,%d0
2cb4: 10c0                   moveb %d0,%a0@+
2cb6: 1010                   moveb %a0@,%d0
2cb8: c01a                   andb %a2@+,%d0
2cba: 8019                   orb %a1@+,%d0
2cbc: 10c0                   moveb %d0,%a0@+
2cbe: 5289                   addql #1,%a1
2cc0: 528a                   addql #1,%a2
2cc2: d0fc 003d              addaw #61,%a0
2cc6: 1010                   moveb %a0@,%d0
2cc8: c01a                   andb %a2@+,%d0
2cca: 8019                   orb %a1@+,%d0
2ccc: 10c0                   moveb %d0,%a0@+
2cce: 1010                   moveb %a0@,%d0
2cd0: c01a                   andb %a2@+,%d0
2cd2: 8019                   orb %a1@+,%d0
2cd4: 10c0                   moveb %d0,%a0@+
2cd6: 1010                   moveb %a0@,%d0
2cd8: c01a                   andb %a2@+,%d0
2cda: 8019                   orb %a1@+,%d0
2cdc: 10c0                   moveb %d0,%a0@+
2cde: 5289                   addql #1,%a1
2ce0: 528a                   addql #1,%a2
2ce2: d0fc 003d              addaw #61,%a0
2ce6: 1010                   moveb %a0@,%d0
2ce8: c01a                   andb %a2@+,%d0
2cea: 8019                   orb %a1@+,%d0
2cec: 10c0                   moveb %d0,%a0@+
2cee: 1010                   moveb %a0@,%d0
2cf0: c01a                   andb %a2@+,%d0
2cf2: 8019                   orb %a1@+,%d0
2cf4: 10c0                   moveb %d0,%a0@+
2cf6: 1010                   moveb %a0@,%d0
2cf8: c01a                   andb %a2@+,%d0
2cfa: 8019                   orb %a1@+,%d0
2cfc: 10c0                   moveb %d0,%a0@+
2cfe: 5289                   addql #1,%a1
2d00: 528a                   addql #1,%a2
2d02: d0fc 003d              addaw #61,%a0
2d06: 1010                   moveb %a0@,%d0
2d08: c01a                   andb %a2@+,%d0
2d0a: 8019                   orb %a1@+,%d0
2d0c: 10c0                   moveb %d0,%a0@+
2d0e: 1010                   moveb %a0@,%d0
2d10: c01a                   andb %a2@+,%d0
2d12: 8019                   orb %a1@+,%d0
2d14: 10c0                   moveb %d0,%a0@+
2d16: 1010                   moveb %a0@,%d0
2d18: c01a                   andb %a2@+,%d0
2d1a: 8019                   orb %a1@+,%d0
2d1c: 10c0                   moveb %d0,%a0@+
2d1e: 5289                   addql #1,%a1
2d20: 528a                   addql #1,%a2
2d22: d0fc 003d              addaw #61,%a0
2d26: 1010                   moveb %a0@,%d0
2d28: c01a                   andb %a2@+,%d0
2d2a: 8019                   orb %a1@+,%d0
2d2c: 10c0                   moveb %d0,%a0@+
2d2e: 1010                   moveb %a0@,%d0
2d30: c01a                   andb %a2@+,%d0
2d32: 8019                   orb %a1@+,%d0
2d34: 10c0                   moveb %d0,%a0@+
2d36: 1010                   moveb %a0@,%d0
2d38: c01a                   andb %a2@+,%d0
2d3a: 8019                   orb %a1@+,%d0
2d3c: 10c0                   moveb %d0,%a0@+
2d3e: 5289                   addql #1,%a1
2d40: 528a                   addql #1,%a2
2d42: d0fc 003d              addaw #61,%a0
2d46: 1010                   moveb %a0@,%d0
2d48: c01a                   andb %a2@+,%d0
2d4a: 8019                   orb %a1@+,%d0
2d4c: 10c0                   moveb %d0,%a0@+
2d4e: 1010                   moveb %a0@,%d0
2d50: c01a                   andb %a2@+,%d0
2d52: 8019                   orb %a1@+,%d0
2d54: 10c0                   moveb %d0,%a0@+
2d56: 1010                   moveb %a0@,%d0
2d58: c01a                   andb %a2@+,%d0
2d5a: 8019                   orb %a1@+,%d0
2d5c: 10c0                   moveb %d0,%a0@+
2d5e: 5289                   addql #1,%a1
2d60: 528a                   addql #1,%a2
2d62: d0fc 003d              addaw #61,%a0
2d66: 1010                   moveb %a0@,%d0
2d68: c01a                   andb %a2@+,%d0
2d6a: 8019                   orb %a1@+,%d0
2d6c: 10c0                   moveb %d0,%a0@+
2d6e: 1010                   moveb %a0@,%d0
2d70: c01a                   andb %a2@+,%d0
2d72: 8019                   orb %a1@+,%d0
2d74: 10c0                   moveb %d0,%a0@+
2d76: 1010                   moveb %a0@,%d0
2d78: c01a                   andb %a2@+,%d0
2d7a: 8019                   orb %a1@+,%d0
2d7c: 10c0                   moveb %d0,%a0@+
2d7e: 5289                   addql #1,%a1
2d80: 528a                   addql #1,%a2
2d82: d0fc 003d              addaw #61,%a0
2d86: 1010                   moveb %a0@,%d0
2d88: c01a                   andb %a2@+,%d0
2d8a: 8019                   orb %a1@+,%d0
2d8c: 10c0                   moveb %d0,%a0@+
2d8e: 1010                   moveb %a0@,%d0
2d90: c01a                   andb %a2@+,%d0
2d92: 8019                   orb %a1@+,%d0
2d94: 10c0                   moveb %d0,%a0@+
2d96: 1010                   moveb %a0@,%d0
2d98: c01a                   andb %a2@+,%d0
2d9a: 8019                   orb %a1@+,%d0
2d9c: 10c0                   moveb %d0,%a0@+
2d9e: 5289                   addql #1,%a1
2da0: 528a                   addql #1,%a2
2da2: d0fc 003d              addaw #61,%a0
2da6: 1010                   moveb %a0@,%d0
2da8: c01a                   andb %a2@+,%d0
2daa: 8019                   orb %a1@+,%d0
2dac: 10c0                   moveb %d0,%a0@+
2dae: 1010                   moveb %a0@,%d0
2db0: c01a                   andb %a2@+,%d0
2db2: 8019                   orb %a1@+,%d0
2db4: 10c0                   moveb %d0,%a0@+
2db6: 1010                   moveb %a0@,%d0
2db8: c01a                   andb %a2@+,%d0
2dba: 8019                   orb %a1@+,%d0
2dbc: 10c0                   moveb %d0,%a0@+
2dbe: 5289                   addql #1,%a1
2dc0: 528a                   addql #1,%a2
2dc2: d0fc 003d              addaw #61,%a0
2dc6: 1010                   moveb %a0@,%d0
2dc8: c01a                   andb %a2@+,%d0
2dca: 8019                   orb %a1@+,%d0
2dcc: 10c0                   moveb %d0,%a0@+
2dce: 1010                   moveb %a0@,%d0
2dd0: c01a                   andb %a2@+,%d0
2dd2: 8019                   orb %a1@+,%d0
2dd4: 10c0                   moveb %d0,%a0@+
2dd6: 1010                   moveb %a0@,%d0
2dd8: c01a                   andb %a2@+,%d0
2dda: 8019                   orb %a1@+,%d0
2ddc: 10c0                   moveb %d0,%a0@+
2dde: 5289                   addql #1,%a1
2de0: 528a                   addql #1,%a2
2de2: d0fc 003d              addaw #61,%a0
2de6: 1010                   moveb %a0@,%d0
2de8: c01a                   andb %a2@+,%d0
2dea: 8019                   orb %a1@+,%d0
2dec: 10c0                   moveb %d0,%a0@+
2dee: 1010                   moveb %a0@,%d0
2df0: c01a                   andb %a2@+,%d0
2df2: 8019                   orb %a1@+,%d0
2df4: 10c0                   moveb %d0,%a0@+
2df6: 1010                   moveb %a0@,%d0
2df8: c01a                   andb %a2@+,%d0
2dfa: 8019                   orb %a1@+,%d0
2dfc: 10c0                   moveb %d0,%a0@+
2dfe: 5289                   addql #1,%a1
2e00: 528a                   addql #1,%a2
2e02: d0fc 003d              addaw #61,%a0
2e06: 1010                   moveb %a0@,%d0
2e08: c01a                   andb %a2@+,%d0
2e0a: 8019                   orb %a1@+,%d0
2e0c: 10c0                   moveb %d0,%a0@+
2e0e: 1010                   moveb %a0@,%d0
2e10: c01a                   andb %a2@+,%d0
2e12: 8019                   orb %a1@+,%d0
2e14: 10c0                   moveb %d0,%a0@+
2e16: 1010                   moveb %a0@,%d0
2e18: c01a                   andb %a2@+,%d0
2e1a: 8019                   orb %a1@+,%d0
2e1c: 10c0                   moveb %d0,%a0@+
2e1e: 5289                   addql #1,%a1
2e20: 528a                   addql #1,%a2
2e22: d0fc 003d              addaw #61,%a0
2e26: 1010                   moveb %a0@,%d0
2e28: c01a                   andb %a2@+,%d0
2e2a: 8019                   orb %a1@+,%d0
2e2c: 10c0                   moveb %d0,%a0@+
2e2e: 1010                   moveb %a0@,%d0
2e30: c01a                   andb %a2@+,%d0
2e32: 8019                   orb %a1@+,%d0
2e34: 10c0                   moveb %d0,%a0@+
2e36: 1010                   moveb %a0@,%d0
2e38: c01a                   andb %a2@+,%d0
2e3a: 8019                   orb %a1@+,%d0
2e3c: 10c0                   moveb %d0,%a0@+
2e3e: 5289                   addql #1,%a1
2e40: 528a                   addql #1,%a2
2e42: d0fc 003d              addaw #61,%a0
2e46: 1010                   moveb %a0@,%d0
2e48: c01a                   andb %a2@+,%d0
2e4a: 8019                   orb %a1@+,%d0
2e4c: 10c0                   moveb %d0,%a0@+
2e4e: 1010                   moveb %a0@,%d0
2e50: c01a                   andb %a2@+,%d0
2e52: 8019                   orb %a1@+,%d0
2e54: 10c0                   moveb %d0,%a0@+
2e56: 1010                   moveb %a0@,%d0
2e58: c01a                   andb %a2@+,%d0
2e5a: 8019                   orb %a1@+,%d0
2e5c: 10c0                   moveb %d0,%a0@+
2e5e: 5289                   addql #1,%a1
2e60: 528a                   addql #1,%a2
2e62: d0fc 003d              addaw #61,%a0
2e66: 1010                   moveb %a0@,%d0
2e68: c01a                   andb %a2@+,%d0
2e6a: 8019                   orb %a1@+,%d0
2e6c: 10c0                   moveb %d0,%a0@+
2e6e: 1010                   moveb %a0@,%d0
2e70: c01a                   andb %a2@+,%d0
2e72: 8019                   orb %a1@+,%d0
2e74: 10c0                   moveb %d0,%a0@+
2e76: 1010                   moveb %a0@,%d0
2e78: c01a                   andb %a2@+,%d0
2e7a: 8019                   orb %a1@+,%d0
2e7c: 10c0                   moveb %d0,%a0@+
2e7e: 5289                   addql #1,%a1
2e80: 528a                   addql #1,%a2
2e82: d0fc 003d              addaw #61,%a0
2e86: 1010                   moveb %a0@,%d0
2e88: c01a                   andb %a2@+,%d0
2e8a: 8019                   orb %a1@+,%d0
2e8c: 10c0                   moveb %d0,%a0@+
2e8e: 1010                   moveb %a0@,%d0
2e90: c01a                   andb %a2@+,%d0
2e92: 8019                   orb %a1@+,%d0
2e94: 10c0                   moveb %d0,%a0@+
2e96: 1010                   moveb %a0@,%d0
2e98: c01a                   andb %a2@+,%d0
2e9a: 8019                   orb %a1@+,%d0
2e9c: 10c0                   moveb %d0,%a0@+
2e9e: 5289                   addql #1,%a1
2ea0: 528a                   addql #1,%a2
2ea2: d0fc 003d              addaw #61,%a0
2ea6: 1010                   moveb %a0@,%d0
2ea8: c01a                   andb %a2@+,%d0
2eaa: 8019                   orb %a1@+,%d0
2eac: 10c0                   moveb %d0,%a0@+
2eae: 1010                   moveb %a0@,%d0
2eb0: c01a                   andb %a2@+,%d0
2eb2: 8019                   orb %a1@+,%d0
2eb4: 10c0                   moveb %d0,%a0@+
2eb6: 1010                   moveb %a0@,%d0
2eb8: c01a                   andb %a2@+,%d0
2eba: 8019                   orb %a1@+,%d0
2ebc: 10c0                   moveb %d0,%a0@+
2ebe: 5289                   addql #1,%a1
2ec0: 528a                   addql #1,%a2
2ec2: d0fc 003d              addaw #61,%a0
2ec6: 1010                   moveb %a0@,%d0
2ec8: c01a                   andb %a2@+,%d0
2eca: 8019                   orb %a1@+,%d0
2ecc: 10c0                   moveb %d0,%a0@+
2ece: 1010                   moveb %a0@,%d0
2ed0: c01a                   andb %a2@+,%d0
2ed2: 8019                   orb %a1@+,%d0
2ed4: 10c0                   moveb %d0,%a0@+
2ed6: 1010                   moveb %a0@,%d0
2ed8: c01a                   andb %a2@+,%d0
2eda: 8019                   orb %a1@+,%d0
2edc: 10c0                   moveb %d0,%a0@+
2ede: 5289                   addql #1,%a1
2ee0: 528a                   addql #1,%a2
2ee2: d0fc 003d              addaw #61,%a0
2ee6: 1010                   moveb %a0@,%d0
2ee8: c01a                   andb %a2@+,%d0
2eea: 8019                   orb %a1@+,%d0
2eec: 10c0                   moveb %d0,%a0@+
2eee: 1010                   moveb %a0@,%d0
2ef0: c01a                   andb %a2@+,%d0
2ef2: 8019                   orb %a1@+,%d0
2ef4: 10c0                   moveb %d0,%a0@+
2ef6: 1010                   moveb %a0@,%d0
2ef8: c01a                   andb %a2@+,%d0
2efa: 8019                   orb %a1@+,%d0
2efc: 10c0                   moveb %d0,%a0@+
2efe: 5289                   addql #1,%a1
2f00: 528a                   addql #1,%a2
2f02: d0fc 003d              addaw #61,%a0
2f06: 1010                   moveb %a0@,%d0
2f08: c01a                   andb %a2@+,%d0
2f0a: 8019                   orb %a1@+,%d0
2f0c: 10c0                   moveb %d0,%a0@+
2f0e: 1010                   moveb %a0@,%d0
2f10: c01a                   andb %a2@+,%d0
2f12: 8019                   orb %a1@+,%d0
2f14: 10c0                   moveb %d0,%a0@+
2f16: 1010                   moveb %a0@,%d0
2f18: c01a                   andb %a2@+,%d0
2f1a: 8019                   orb %a1@+,%d0
2f1c: 10c0                   moveb %d0,%a0@+
2f1e: 5289                   addql #1,%a1
2f20: 528a                   addql #1,%a2
2f22: d0fc 003d              addaw #61,%a0
2f26: 1010                   moveb %a0@,%d0
2f28: c01a                   andb %a2@+,%d0
2f2a: 8019                   orb %a1@+,%d0
2f2c: 10c0                   moveb %d0,%a0@+
2f2e: 1010                   moveb %a0@,%d0
2f30: c01a                   andb %a2@+,%d0
2f32: 8019                   orb %a1@+,%d0
2f34: 10c0                   moveb %d0,%a0@+
2f36: 1010                   moveb %a0@,%d0
2f38: c01a                   andb %a2@+,%d0
2f3a: 8019                   orb %a1@+,%d0
2f3c: 10c0                   moveb %d0,%a0@+
2f3e: 5289                   addql #1,%a1
2f40: 528a                   addql #1,%a2
2f42: d0fc 003d              addaw #61,%a0
2f46: 1010                   moveb %a0@,%d0
2f48: c01a                   andb %a2@+,%d0
2f4a: 8019                   orb %a1@+,%d0
2f4c: 10c0                   moveb %d0,%a0@+
2f4e: 1010                   moveb %a0@,%d0
2f50: c01a                   andb %a2@+,%d0
2f52: 8019                   orb %a1@+,%d0
2f54: 10c0                   moveb %d0,%a0@+
2f56: 1010                   moveb %a0@,%d0
2f58: c01a                   andb %a2@+,%d0
2f5a: 8019                   orb %a1@+,%d0
2f5c: 10c0                   moveb %d0,%a0@+
2f5e: 5289                   addql #1,%a1
2f60: 528a                   addql #1,%a2
2f62: d0fc 003d              addaw #61,%a0
2f66: 1010                   moveb %a0@,%d0
2f68: c01a                   andb %a2@+,%d0
2f6a: 8019                   orb %a1@+,%d0
2f6c: 10c0                   moveb %d0,%a0@+
2f6e: 1010                   moveb %a0@,%d0
2f70: c01a                   andb %a2@+,%d0
2f72: 8019                   orb %a1@+,%d0
2f74: 10c0                   moveb %d0,%a0@+
2f76: 1010                   moveb %a0@,%d0
2f78: c01a                   andb %a2@+,%d0
2f7a: 8019                   orb %a1@+,%d0
2f7c: 10c0                   moveb %d0,%a0@+
2f7e: 5289                   addql #1,%a1
2f80: 528a                   addql #1,%a2
2f82: d0fc 003d              addaw #61,%a0
2f86: 1010                   moveb %a0@,%d0
2f88: c01a                   andb %a2@+,%d0
2f8a: 8019                   orb %a1@+,%d0
2f8c: 10c0                   moveb %d0,%a0@+
2f8e: 1010                   moveb %a0@,%d0
2f90: c01a                   andb %a2@+,%d0
2f92: 8019                   orb %a1@+,%d0
2f94: 10c0                   moveb %d0,%a0@+
2f96: 1010                   moveb %a0@,%d0
2f98: c01a                   andb %a2@+,%d0
2f9a: 8019                   orb %a1@+,%d0
2f9c: 10c0                   moveb %d0,%a0@+
2f9e: 5289                   addql #1,%a1
2fa0: 528a                   addql #1,%a2
2fa2: d0fc 003d              addaw #61,%a0
2fa6: 1010                   moveb %a0@,%d0
2fa8: c01a                   andb %a2@+,%d0
2faa: 8019                   orb %a1@+,%d0
2fac: 10c0                   moveb %d0,%a0@+
2fae: 1010                   moveb %a0@,%d0
2fb0: c01a                   andb %a2@+,%d0
2fb2: 8019                   orb %a1@+,%d0
2fb4: 10c0                   moveb %d0,%a0@+
2fb6: 1010                   moveb %a0@,%d0
2fb8: c01a                   andb %a2@+,%d0
2fba: 8019                   orb %a1@+,%d0
2fbc: 10c0                   moveb %d0,%a0@+
2fbe: 5289                   addql #1,%a1
2fc0: 528a                   addql #1,%a2
2fc2: d0fc 003d              addaw #61,%a0
2fc6: 1010                   moveb %a0@,%d0
2fc8: c01a                   andb %a2@+,%d0
2fca: 8019                   orb %a1@+,%d0
2fcc: 10c0                   moveb %d0,%a0@+
2fce: 1010                   moveb %a0@,%d0
2fd0: c01a                   andb %a2@+,%d0
2fd2: 8019                   orb %a1@+,%d0
2fd4: 10c0                   moveb %d0,%a0@+
2fd6: 1010                   moveb %a0@,%d0
2fd8: c01a                   andb %a2@+,%d0
2fda: 8019                   orb %a1@+,%d0
2fdc: 10c0                   moveb %d0,%a0@+
2fde: 5289                   addql #1,%a1
2fe0: 528a                   addql #1,%a2
2fe2: d0fc 003d              addaw #61,%a0
2fe6: 1010                   moveb %a0@,%d0
2fe8: c01a                   andb %a2@+,%d0
2fea: 8019                   orb %a1@+,%d0
2fec: 10c0                   moveb %d0,%a0@+
2fee: 1010                   moveb %a0@,%d0
2ff0: c01a                   andb %a2@+,%d0
2ff2: 8019                   orb %a1@+,%d0
2ff4: 10c0                   moveb %d0,%a0@+
2ff6: 1010                   moveb %a0@,%d0
2ff8: c01a                   andb %a2@+,%d0
2ffa: 8019                   orb %a1@+,%d0
2ffc: 10c0                   moveb %d0,%a0@+
2ffe: 5289                   addql #1,%a1
3000: 528a                   addql #1,%a2
3002: d0fc 003d              addaw #61,%a0
3006: 1010                   moveb %a0@,%d0
3008: c01a                   andb %a2@+,%d0
300a: 8019                   orb %a1@+,%d0
300c: 10c0                   moveb %d0,%a0@+
300e: 1010                   moveb %a0@,%d0
3010: c01a                   andb %a2@+,%d0
3012: 8019                   orb %a1@+,%d0
3014: 10c0                   moveb %d0,%a0@+
3016: 1010                   moveb %a0@,%d0
3018: c01a                   andb %a2@+,%d0
301a: 8019                   orb %a1@+,%d0
301c: 10c0                   moveb %d0,%a0@+
301e: 5289                   addql #1,%a1
3020: 528a                   addql #1,%a2
3022: d0fc 003d              addaw #61,%a0
3026: 1010                   moveb %a0@,%d0
3028: c01a                   andb %a2@+,%d0
302a: 8019                   orb %a1@+,%d0
302c: 10c0                   moveb %d0,%a0@+
302e: 1010                   moveb %a0@,%d0
3030: c01a                   andb %a2@+,%d0
3032: 8019                   orb %a1@+,%d0
3034: 10c0                   moveb %d0,%a0@+
3036: 1010                   moveb %a0@,%d0
3038: c01a                   andb %a2@+,%d0
303a: 8019                   orb %a1@+,%d0
303c: 10c0                   moveb %d0,%a0@+
303e: 5289                   addql #1,%a1
3040: 528a                   addql #1,%a2
3042: d0fc 003d              addaw #61,%a0
3046: 1010                   moveb %a0@,%d0
3048: c01a                   andb %a2@+,%d0
304a: 8019                   orb %a1@+,%d0
304c: 10c0                   moveb %d0,%a0@+
304e: 1010                   moveb %a0@,%d0
3050: c01a                   andb %a2@+,%d0
3052: 8019                   orb %a1@+,%d0
3054: 10c0                   moveb %d0,%a0@+
3056: 1010                   moveb %a0@,%d0
3058: c01a                   andb %a2@+,%d0
305a: 8019                   orb %a1@+,%d0
305c: 10c0                   moveb %d0,%a0@+
305e: 5289                   addql #1,%a1
3060: 528a                   addql #1,%a2
3062: d0fc 003d              addaw #61,%a0
3066: 1010                   moveb %a0@,%d0
3068: c01a                   andb %a2@+,%d0
306a: 8019                   orb %a1@+,%d0
306c: 10c0                   moveb %d0,%a0@+
306e: 1010                   moveb %a0@,%d0
3070: c01a                   andb %a2@+,%d0
3072: 8019                   orb %a1@+,%d0
3074: 10c0                   moveb %d0,%a0@+
3076: 1010                   moveb %a0@,%d0
3078: c01a                   andb %a2@+,%d0
307a: 8019                   orb %a1@+,%d0
307c: 10c0                   moveb %d0,%a0@+
307e: 5289                   addql #1,%a1
3080: 528a                   addql #1,%a2
3082: d0fc 003d              addaw #61,%a0
3086: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
308a: dffc 0000 000c         addal #12,%sp
3090: 6000 0d96              braw 0x3e28
3094: 0c40 005e              cmpiw #94,%d0
3098: 6600 0140              bnew 0x31da
309c: 2f2d a1ce              movel %a5@(-24114),%sp@-
30a0: 202e 000c              movel %fp@(12),%d0
30a4: 0680 0000 0060         addil #96,%d0
30aa: 5280                   addql #1,%d0
30ac: 2f00                   movel %d0,%sp@-
30ae: 202e 0008              movel %fp@(8),%d0
30b2: 0680 0000 0060         addil #96,%d0
30b8: 5280                   addql #1,%d0
30ba: 2f00                   movel %d0,%sp@-
30bc: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
30c0: 246f 0010              moveal %sp@(16),%a2
30c4: 226f 0014              moveal %sp@(20),%a1
30c8: 206f 0018              moveal %sp@(24),%a0
30cc: 1010                   moveb %a0@,%d0
30ce: c01a                   andb %a2@+,%d0
30d0: 8019                   orb %a1@+,%d0
30d2: 10c0                   moveb %d0,%a0@+
30d4: 1010                   moveb %a0@,%d0
30d6: c01a                   andb %a2@+,%d0
30d8: 8019                   orb %a1@+,%d0
30da: 10c0                   moveb %d0,%a0@+
30dc: 1010                   moveb %a0@,%d0
30de: c01a                   andb %a2@+,%d0
30e0: 8019                   orb %a1@+,%d0
30e2: 10c0                   moveb %d0,%a0@+
30e4: 5289                   addql #1,%a1
30e6: 528a                   addql #1,%a2
30e8: d0fc 003d              addaw #61,%a0
30ec: 1010                   moveb %a0@,%d0
30ee: c01a                   andb %a2@+,%d0
30f0: 8019                   orb %a1@+,%d0
30f2: 10c0                   moveb %d0,%a0@+
30f4: 1010                   moveb %a0@,%d0
30f6: c01a                   andb %a2@+,%d0
30f8: 8019                   orb %a1@+,%d0
30fa: 10c0                   moveb %d0,%a0@+
30fc: 1010                   moveb %a0@,%d0
30fe: c01a                   andb %a2@+,%d0
3100: 8019                   orb %a1@+,%d0
3102: 10c0                   moveb %d0,%a0@+
3104: 5289                   addql #1,%a1
3106: 528a                   addql #1,%a2
3108: d0fc 003d              addaw #61,%a0
310c: 1010                   moveb %a0@,%d0
310e: c01a                   andb %a2@+,%d0
3110: 8019                   orb %a1@+,%d0
3112: 10c0                   moveb %d0,%a0@+
3114: 1010                   moveb %a0@,%d0
3116: c01a                   andb %a2@+,%d0
3118: 8019                   orb %a1@+,%d0
311a: 10c0                   moveb %d0,%a0@+
311c: 1010                   moveb %a0@,%d0
311e: c01a                   andb %a2@+,%d0
3120: 8019                   orb %a1@+,%d0
3122: 10c0                   moveb %d0,%a0@+
3124: 5289                   addql #1,%a1
3126: 528a                   addql #1,%a2
3128: d0fc 003d              addaw #61,%a0
312c: 1010                   moveb %a0@,%d0
312e: c01a                   andb %a2@+,%d0
3130: 8019                   orb %a1@+,%d0
3132: 10c0                   moveb %d0,%a0@+
3134: 1010                   moveb %a0@,%d0
3136: c01a                   andb %a2@+,%d0
3138: 8019                   orb %a1@+,%d0
313a: 10c0                   moveb %d0,%a0@+
313c: 1010                   moveb %a0@,%d0
313e: c01a                   andb %a2@+,%d0
3140: 8019                   orb %a1@+,%d0
3142: 10c0                   moveb %d0,%a0@+
3144: 5289                   addql #1,%a1
3146: 528a                   addql #1,%a2
3148: d0fc 003d              addaw #61,%a0
314c: 1010                   moveb %a0@,%d0
314e: c01a                   andb %a2@+,%d0
3150: 8019                   orb %a1@+,%d0
3152: 10c0                   moveb %d0,%a0@+
3154: 1010                   moveb %a0@,%d0
3156: c01a                   andb %a2@+,%d0
3158: 8019                   orb %a1@+,%d0
315a: 10c0                   moveb %d0,%a0@+
315c: 1010                   moveb %a0@,%d0
315e: c01a                   andb %a2@+,%d0
3160: 8019                   orb %a1@+,%d0
3162: 10c0                   moveb %d0,%a0@+
3164: 5289                   addql #1,%a1
3166: 528a                   addql #1,%a2
3168: d0fc 003d              addaw #61,%a0
316c: 1010                   moveb %a0@,%d0
316e: c01a                   andb %a2@+,%d0
3170: 8019                   orb %a1@+,%d0
3172: 10c0                   moveb %d0,%a0@+
3174: 1010                   moveb %a0@,%d0
3176: c01a                   andb %a2@+,%d0
3178: 8019                   orb %a1@+,%d0
317a: 10c0                   moveb %d0,%a0@+
317c: 1010                   moveb %a0@,%d0
317e: c01a                   andb %a2@+,%d0
3180: 8019                   orb %a1@+,%d0
3182: 10c0                   moveb %d0,%a0@+
3184: 5289                   addql #1,%a1
3186: 528a                   addql #1,%a2
3188: d0fc 003d              addaw #61,%a0
318c: 1010                   moveb %a0@,%d0
318e: c01a                   andb %a2@+,%d0
3190: 8019                   orb %a1@+,%d0
3192: 10c0                   moveb %d0,%a0@+
3194: 1010                   moveb %a0@,%d0
3196: c01a                   andb %a2@+,%d0
3198: 8019                   orb %a1@+,%d0
319a: 10c0                   moveb %d0,%a0@+
319c: 1010                   moveb %a0@,%d0
319e: c01a                   andb %a2@+,%d0
31a0: 8019                   orb %a1@+,%d0
31a2: 10c0                   moveb %d0,%a0@+
31a4: 5289                   addql #1,%a1
31a6: 528a                   addql #1,%a2
31a8: d0fc 003d              addaw #61,%a0
31ac: 1010                   moveb %a0@,%d0
31ae: c01a                   andb %a2@+,%d0
31b0: 8019                   orb %a1@+,%d0
31b2: 10c0                   moveb %d0,%a0@+
31b4: 1010                   moveb %a0@,%d0
31b6: c01a                   andb %a2@+,%d0
31b8: 8019                   orb %a1@+,%d0
31ba: 10c0                   moveb %d0,%a0@+
31bc: 1010                   moveb %a0@,%d0
31be: c01a                   andb %a2@+,%d0
31c0: 8019                   orb %a1@+,%d0
31c2: 10c0                   moveb %d0,%a0@+
31c4: 5289                   addql #1,%a1
31c6: 528a                   addql #1,%a2
31c8: d0fc 003d              addaw #61,%a0
31cc: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
31d0: dffc 0000 000c         addal #12,%sp
31d6: 6000 0c50              braw 0x3e28
31da: 0c40 005f              cmpiw #95,%d0
31de: 6600 0240              bnew 0x3420
31e2: 2f2d a1ce              movel %a5@(-24114),%sp@-
31e6: 202e 000c              movel %fp@(12),%d0
31ea: 0680 0000 0040         addil #64,%d0
31f0: 5280                   addql #1,%d0
31f2: 2f00                   movel %d0,%sp@-
31f4: 202e 0008              movel %fp@(8),%d0
31f8: 0680 0000 0040         addil #64,%d0
31fe: 5280                   addql #1,%d0
3200: 2f00                   movel %d0,%sp@-
3202: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
3206: 246f 0010              moveal %sp@(16),%a2
320a: 226f 0014              moveal %sp@(20),%a1
320e: 206f 0018              moveal %sp@(24),%a0
3212: 1010                   moveb %a0@,%d0
3214: c01a                   andb %a2@+,%d0
3216: 8019                   orb %a1@+,%d0
3218: 10c0                   moveb %d0,%a0@+
321a: 1010                   moveb %a0@,%d0
321c: c01a                   andb %a2@+,%d0
321e: 8019                   orb %a1@+,%d0
3220: 10c0                   moveb %d0,%a0@+
3222: 1010                   moveb %a0@,%d0
3224: c01a                   andb %a2@+,%d0
3226: 8019                   orb %a1@+,%d0
3228: 10c0                   moveb %d0,%a0@+
322a: 5289                   addql #1,%a1
322c: 528a                   addql #1,%a2
322e: d0fc 003d              addaw #61,%a0
3232: 1010                   moveb %a0@,%d0
3234: c01a                   andb %a2@+,%d0
3236: 8019                   orb %a1@+,%d0
3238: 10c0                   moveb %d0,%a0@+
323a: 1010                   moveb %a0@,%d0
323c: c01a                   andb %a2@+,%d0
323e: 8019                   orb %a1@+,%d0
3240: 10c0                   moveb %d0,%a0@+
3242: 1010                   moveb %a0@,%d0
3244: c01a                   andb %a2@+,%d0
3246: 8019                   orb %a1@+,%d0
3248: 10c0                   moveb %d0,%a0@+
324a: 5289                   addql #1,%a1
324c: 528a                   addql #1,%a2
324e: d0fc 003d              addaw #61,%a0
3252: 1010                   moveb %a0@,%d0
3254: c01a                   andb %a2@+,%d0
3256: 8019                   orb %a1@+,%d0
3258: 10c0                   moveb %d0,%a0@+
325a: 1010                   moveb %a0@,%d0
325c: c01a                   andb %a2@+,%d0
325e: 8019                   orb %a1@+,%d0
3260: 10c0                   moveb %d0,%a0@+
3262: 1010                   moveb %a0@,%d0
3264: c01a                   andb %a2@+,%d0
3266: 8019                   orb %a1@+,%d0
3268: 10c0                   moveb %d0,%a0@+
326a: 5289                   addql #1,%a1
326c: 528a                   addql #1,%a2
326e: d0fc 003d              addaw #61,%a0
3272: 1010                   moveb %a0@,%d0
3274: c01a                   andb %a2@+,%d0
3276: 8019                   orb %a1@+,%d0
3278: 10c0                   moveb %d0,%a0@+
327a: 1010                   moveb %a0@,%d0
327c: c01a                   andb %a2@+,%d0
327e: 8019                   orb %a1@+,%d0
3280: 10c0                   moveb %d0,%a0@+
3282: 1010                   moveb %a0@,%d0
3284: c01a                   andb %a2@+,%d0
3286: 8019                   orb %a1@+,%d0
3288: 10c0                   moveb %d0,%a0@+
328a: 5289                   addql #1,%a1
328c: 528a                   addql #1,%a2
328e: d0fc 003d              addaw #61,%a0
3292: 1010                   moveb %a0@,%d0
3294: c01a                   andb %a2@+,%d0
3296: 8019                   orb %a1@+,%d0
3298: 10c0                   moveb %d0,%a0@+
329a: 1010                   moveb %a0@,%d0
329c: c01a                   andb %a2@+,%d0
329e: 8019                   orb %a1@+,%d0
32a0: 10c0                   moveb %d0,%a0@+
32a2: 1010                   moveb %a0@,%d0
32a4: c01a                   andb %a2@+,%d0
32a6: 8019                   orb %a1@+,%d0
32a8: 10c0                   moveb %d0,%a0@+
32aa: 5289                   addql #1,%a1
32ac: 528a                   addql #1,%a2
32ae: d0fc 003d              addaw #61,%a0
32b2: 1010                   moveb %a0@,%d0
32b4: c01a                   andb %a2@+,%d0
32b6: 8019                   orb %a1@+,%d0
32b8: 10c0                   moveb %d0,%a0@+
32ba: 1010                   moveb %a0@,%d0
32bc: c01a                   andb %a2@+,%d0
32be: 8019                   orb %a1@+,%d0
32c0: 10c0                   moveb %d0,%a0@+
32c2: 1010                   moveb %a0@,%d0
32c4: c01a                   andb %a2@+,%d0
32c6: 8019                   orb %a1@+,%d0
32c8: 10c0                   moveb %d0,%a0@+
32ca: 5289                   addql #1,%a1
32cc: 528a                   addql #1,%a2
32ce: d0fc 003d              addaw #61,%a0
32d2: 1010                   moveb %a0@,%d0
32d4: c01a                   andb %a2@+,%d0
32d6: 8019                   orb %a1@+,%d0
32d8: 10c0                   moveb %d0,%a0@+
32da: 1010                   moveb %a0@,%d0
32dc: c01a                   andb %a2@+,%d0
32de: 8019                   orb %a1@+,%d0
32e0: 10c0                   moveb %d0,%a0@+
32e2: 1010                   moveb %a0@,%d0
32e4: c01a                   andb %a2@+,%d0
32e6: 8019                   orb %a1@+,%d0
32e8: 10c0                   moveb %d0,%a0@+
32ea: 5289                   addql #1,%a1
32ec: 528a                   addql #1,%a2
32ee: d0fc 003d              addaw #61,%a0
32f2: 1010                   moveb %a0@,%d0
32f4: c01a                   andb %a2@+,%d0
32f6: 8019                   orb %a1@+,%d0
32f8: 10c0                   moveb %d0,%a0@+
32fa: 1010                   moveb %a0@,%d0
32fc: c01a                   andb %a2@+,%d0
32fe: 8019                   orb %a1@+,%d0
3300: 10c0                   moveb %d0,%a0@+
3302: 1010                   moveb %a0@,%d0
3304: c01a                   andb %a2@+,%d0
3306: 8019                   orb %a1@+,%d0
3308: 10c0                   moveb %d0,%a0@+
330a: 5289                   addql #1,%a1
330c: 528a                   addql #1,%a2
330e: d0fc 003d              addaw #61,%a0
3312: 1010                   moveb %a0@,%d0
3314: c01a                   andb %a2@+,%d0
3316: 8019                   orb %a1@+,%d0
3318: 10c0                   moveb %d0,%a0@+
331a: 1010                   moveb %a0@,%d0
331c: c01a                   andb %a2@+,%d0
331e: 8019                   orb %a1@+,%d0
3320: 10c0                   moveb %d0,%a0@+
3322: 1010                   moveb %a0@,%d0
3324: c01a                   andb %a2@+,%d0
3326: 8019                   orb %a1@+,%d0
3328: 10c0                   moveb %d0,%a0@+
332a: 5289                   addql #1,%a1
332c: 528a                   addql #1,%a2
332e: d0fc 003d              addaw #61,%a0
3332: 1010                   moveb %a0@,%d0
3334: c01a                   andb %a2@+,%d0
3336: 8019                   orb %a1@+,%d0
3338: 10c0                   moveb %d0,%a0@+
333a: 1010                   moveb %a0@,%d0
333c: c01a                   andb %a2@+,%d0
333e: 8019                   orb %a1@+,%d0
3340: 10c0                   moveb %d0,%a0@+
3342: 1010                   moveb %a0@,%d0
3344: c01a                   andb %a2@+,%d0
3346: 8019                   orb %a1@+,%d0
3348: 10c0                   moveb %d0,%a0@+
334a: 5289                   addql #1,%a1
334c: 528a                   addql #1,%a2
334e: d0fc 003d              addaw #61,%a0
3352: 1010                   moveb %a0@,%d0
3354: c01a                   andb %a2@+,%d0
3356: 8019                   orb %a1@+,%d0
3358: 10c0                   moveb %d0,%a0@+
335a: 1010                   moveb %a0@,%d0
335c: c01a                   andb %a2@+,%d0
335e: 8019                   orb %a1@+,%d0
3360: 10c0                   moveb %d0,%a0@+
3362: 1010                   moveb %a0@,%d0
3364: c01a                   andb %a2@+,%d0
3366: 8019                   orb %a1@+,%d0
3368: 10c0                   moveb %d0,%a0@+
336a: 5289                   addql #1,%a1
336c: 528a                   addql #1,%a2
336e: d0fc 003d              addaw #61,%a0
3372: 1010                   moveb %a0@,%d0
3374: c01a                   andb %a2@+,%d0
3376: 8019                   orb %a1@+,%d0
3378: 10c0                   moveb %d0,%a0@+
337a: 1010                   moveb %a0@,%d0
337c: c01a                   andb %a2@+,%d0
337e: 8019                   orb %a1@+,%d0
3380: 10c0                   moveb %d0,%a0@+
3382: 1010                   moveb %a0@,%d0
3384: c01a                   andb %a2@+,%d0
3386: 8019                   orb %a1@+,%d0
3388: 10c0                   moveb %d0,%a0@+
338a: 5289                   addql #1,%a1
338c: 528a                   addql #1,%a2
338e: d0fc 003d              addaw #61,%a0
3392: 1010                   moveb %a0@,%d0
3394: c01a                   andb %a2@+,%d0
3396: 8019                   orb %a1@+,%d0
3398: 10c0                   moveb %d0,%a0@+
339a: 1010                   moveb %a0@,%d0
339c: c01a                   andb %a2@+,%d0
339e: 8019                   orb %a1@+,%d0
33a0: 10c0                   moveb %d0,%a0@+
33a2: 1010                   moveb %a0@,%d0
33a4: c01a                   andb %a2@+,%d0
33a6: 8019                   orb %a1@+,%d0
33a8: 10c0                   moveb %d0,%a0@+
33aa: 5289                   addql #1,%a1
33ac: 528a                   addql #1,%a2
33ae: d0fc 003d              addaw #61,%a0
33b2: 1010                   moveb %a0@,%d0
33b4: c01a                   andb %a2@+,%d0
33b6: 8019                   orb %a1@+,%d0
33b8: 10c0                   moveb %d0,%a0@+
33ba: 1010                   moveb %a0@,%d0
33bc: c01a                   andb %a2@+,%d0
33be: 8019                   orb %a1@+,%d0
33c0: 10c0                   moveb %d0,%a0@+
33c2: 1010                   moveb %a0@,%d0
33c4: c01a                   andb %a2@+,%d0
33c6: 8019                   orb %a1@+,%d0
33c8: 10c0                   moveb %d0,%a0@+
33ca: 5289                   addql #1,%a1
33cc: 528a                   addql #1,%a2
33ce: d0fc 003d              addaw #61,%a0
33d2: 1010                   moveb %a0@,%d0
33d4: c01a                   andb %a2@+,%d0
33d6: 8019                   orb %a1@+,%d0
33d8: 10c0                   moveb %d0,%a0@+
33da: 1010                   moveb %a0@,%d0
33dc: c01a                   andb %a2@+,%d0
33de: 8019                   orb %a1@+,%d0
33e0: 10c0                   moveb %d0,%a0@+
33e2: 1010                   moveb %a0@,%d0
33e4: c01a                   andb %a2@+,%d0
33e6: 8019                   orb %a1@+,%d0
33e8: 10c0                   moveb %d0,%a0@+
33ea: 5289                   addql #1,%a1
33ec: 528a                   addql #1,%a2
33ee: d0fc 003d              addaw #61,%a0
33f2: 1010                   moveb %a0@,%d0
33f4: c01a                   andb %a2@+,%d0
33f6: 8019                   orb %a1@+,%d0
33f8: 10c0                   moveb %d0,%a0@+
33fa: 1010                   moveb %a0@,%d0
33fc: c01a                   andb %a2@+,%d0
33fe: 8019                   orb %a1@+,%d0
3400: 10c0                   moveb %d0,%a0@+
3402: 1010                   moveb %a0@,%d0
3404: c01a                   andb %a2@+,%d0
3406: 8019                   orb %a1@+,%d0
3408: 10c0                   moveb %d0,%a0@+
340a: 5289                   addql #1,%a1
340c: 528a                   addql #1,%a2
340e: d0fc 003d              addaw #61,%a0
3412: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
3416: dffc 0000 000c         addal #12,%sp
341c: 6000 0a0a              braw 0x3e28
3420: 0c40 0000              cmpiw #0,%d0
3424: 6600 0340              bnew 0x3766
3428: 2f2d a1ce              movel %a5@(-24114),%sp@-
342c: 202e 000c              movel %fp@(12),%d0
3430: 0680 0000 0020         addil #32,%d0
3436: 5280                   addql #1,%d0
3438: 2f00                   movel %d0,%sp@-
343a: 202e 0008              movel %fp@(8),%d0
343e: 0680 0000 0020         addil #32,%d0
3444: 5280                   addql #1,%d0
3446: 2f00                   movel %d0,%sp@-
3448: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
344c: 246f 0010              moveal %sp@(16),%a2
3450: 226f 0014              moveal %sp@(20),%a1
3454: 206f 0018              moveal %sp@(24),%a0
3458: 1010                   moveb %a0@,%d0
345a: c01a                   andb %a2@+,%d0
345c: 8019                   orb %a1@+,%d0
345e: 10c0                   moveb %d0,%a0@+
3460: 1010                   moveb %a0@,%d0
3462: c01a                   andb %a2@+,%d0
3464: 8019                   orb %a1@+,%d0
3466: 10c0                   moveb %d0,%a0@+
3468: 1010                   moveb %a0@,%d0
346a: c01a                   andb %a2@+,%d0
346c: 8019                   orb %a1@+,%d0
346e: 10c0                   moveb %d0,%a0@+
3470: 5289                   addql #1,%a1
3472: 528a                   addql #1,%a2
3474: d0fc 003d              addaw #61,%a0
3478: 1010                   moveb %a0@,%d0
347a: c01a                   andb %a2@+,%d0
347c: 8019                   orb %a1@+,%d0
347e: 10c0                   moveb %d0,%a0@+
3480: 1010                   moveb %a0@,%d0
3482: c01a                   andb %a2@+,%d0
3484: 8019                   orb %a1@+,%d0
3486: 10c0                   moveb %d0,%a0@+
3488: 1010                   moveb %a0@,%d0
348a: c01a                   andb %a2@+,%d0
348c: 8019                   orb %a1@+,%d0
348e: 10c0                   moveb %d0,%a0@+
3490: 5289                   addql #1,%a1
3492: 528a                   addql #1,%a2
3494: d0fc 003d              addaw #61,%a0
3498: 1010                   moveb %a0@,%d0
349a: c01a                   andb %a2@+,%d0
349c: 8019                   orb %a1@+,%d0
349e: 10c0                   moveb %d0,%a0@+
34a0: 1010                   moveb %a0@,%d0
34a2: c01a                   andb %a2@+,%d0
34a4: 8019                   orb %a1@+,%d0
34a6: 10c0                   moveb %d0,%a0@+
34a8: 1010                   moveb %a0@,%d0
34aa: c01a                   andb %a2@+,%d0
34ac: 8019                   orb %a1@+,%d0
34ae: 10c0                   moveb %d0,%a0@+
34b0: 5289                   addql #1,%a1
34b2: 528a                   addql #1,%a2
34b4: d0fc 003d              addaw #61,%a0
34b8: 1010                   moveb %a0@,%d0
34ba: c01a                   andb %a2@+,%d0
34bc: 8019                   orb %a1@+,%d0
34be: 10c0                   moveb %d0,%a0@+
34c0: 1010                   moveb %a0@,%d0
34c2: c01a                   andb %a2@+,%d0
34c4: 8019                   orb %a1@+,%d0
34c6: 10c0                   moveb %d0,%a0@+
34c8: 1010                   moveb %a0@,%d0
34ca: c01a                   andb %a2@+,%d0
34cc: 8019                   orb %a1@+,%d0
34ce: 10c0                   moveb %d0,%a0@+
34d0: 5289                   addql #1,%a1
34d2: 528a                   addql #1,%a2
34d4: d0fc 003d              addaw #61,%a0
34d8: 1010                   moveb %a0@,%d0
34da: c01a                   andb %a2@+,%d0
34dc: 8019                   orb %a1@+,%d0
34de: 10c0                   moveb %d0,%a0@+
34e0: 1010                   moveb %a0@,%d0
34e2: c01a                   andb %a2@+,%d0
34e4: 8019                   orb %a1@+,%d0
34e6: 10c0                   moveb %d0,%a0@+
34e8: 1010                   moveb %a0@,%d0
34ea: c01a                   andb %a2@+,%d0
34ec: 8019                   orb %a1@+,%d0
34ee: 10c0                   moveb %d0,%a0@+
34f0: 5289                   addql #1,%a1
34f2: 528a                   addql #1,%a2
34f4: d0fc 003d              addaw #61,%a0
34f8: 1010                   moveb %a0@,%d0
34fa: c01a                   andb %a2@+,%d0
34fc: 8019                   orb %a1@+,%d0
34fe: 10c0                   moveb %d0,%a0@+
3500: 1010                   moveb %a0@,%d0
3502: c01a                   andb %a2@+,%d0
3504: 8019                   orb %a1@+,%d0
3506: 10c0                   moveb %d0,%a0@+
3508: 1010                   moveb %a0@,%d0
350a: c01a                   andb %a2@+,%d0
350c: 8019                   orb %a1@+,%d0
350e: 10c0                   moveb %d0,%a0@+
3510: 5289                   addql #1,%a1
3512: 528a                   addql #1,%a2
3514: d0fc 003d              addaw #61,%a0
3518: 1010                   moveb %a0@,%d0
351a: c01a                   andb %a2@+,%d0
351c: 8019                   orb %a1@+,%d0
351e: 10c0                   moveb %d0,%a0@+
3520: 1010                   moveb %a0@,%d0
3522: c01a                   andb %a2@+,%d0
3524: 8019                   orb %a1@+,%d0
3526: 10c0                   moveb %d0,%a0@+
3528: 1010                   moveb %a0@,%d0
352a: c01a                   andb %a2@+,%d0
352c: 8019                   orb %a1@+,%d0
352e: 10c0                   moveb %d0,%a0@+
3530: 5289                   addql #1,%a1
3532: 528a                   addql #1,%a2
3534: d0fc 003d              addaw #61,%a0
3538: 1010                   moveb %a0@,%d0
353a: c01a                   andb %a2@+,%d0
353c: 8019                   orb %a1@+,%d0
353e: 10c0                   moveb %d0,%a0@+
3540: 1010                   moveb %a0@,%d0
3542: c01a                   andb %a2@+,%d0
3544: 8019                   orb %a1@+,%d0
3546: 10c0                   moveb %d0,%a0@+
3548: 1010                   moveb %a0@,%d0
354a: c01a                   andb %a2@+,%d0
354c: 8019                   orb %a1@+,%d0
354e: 10c0                   moveb %d0,%a0@+
3550: 5289                   addql #1,%a1
3552: 528a                   addql #1,%a2
3554: d0fc 003d              addaw #61,%a0
3558: 1010                   moveb %a0@,%d0
355a: c01a                   andb %a2@+,%d0
355c: 8019                   orb %a1@+,%d0
355e: 10c0                   moveb %d0,%a0@+
3560: 1010                   moveb %a0@,%d0
3562: c01a                   andb %a2@+,%d0
3564: 8019                   orb %a1@+,%d0
3566: 10c0                   moveb %d0,%a0@+
3568: 1010                   moveb %a0@,%d0
356a: c01a                   andb %a2@+,%d0
356c: 8019                   orb %a1@+,%d0
356e: 10c0                   moveb %d0,%a0@+
3570: 5289                   addql #1,%a1
3572: 528a                   addql #1,%a2
3574: d0fc 003d              addaw #61,%a0
3578: 1010                   moveb %a0@,%d0
357a: c01a                   andb %a2@+,%d0
357c: 8019                   orb %a1@+,%d0
357e: 10c0                   moveb %d0,%a0@+
3580: 1010                   moveb %a0@,%d0
3582: c01a                   andb %a2@+,%d0
3584: 8019                   orb %a1@+,%d0
3586: 10c0                   moveb %d0,%a0@+
3588: 1010                   moveb %a0@,%d0
358a: c01a                   andb %a2@+,%d0
358c: 8019                   orb %a1@+,%d0
358e: 10c0                   moveb %d0,%a0@+
3590: 5289                   addql #1,%a1
3592: 528a                   addql #1,%a2
3594: d0fc 003d              addaw #61,%a0
3598: 1010                   moveb %a0@,%d0
359a: c01a                   andb %a2@+,%d0
359c: 8019                   orb %a1@+,%d0
359e: 10c0                   moveb %d0,%a0@+
35a0: 1010                   moveb %a0@,%d0
35a2: c01a                   andb %a2@+,%d0
35a4: 8019                   orb %a1@+,%d0
35a6: 10c0                   moveb %d0,%a0@+
35a8: 1010                   moveb %a0@,%d0
35aa: c01a                   andb %a2@+,%d0
35ac: 8019                   orb %a1@+,%d0
35ae: 10c0                   moveb %d0,%a0@+
35b0: 5289                   addql #1,%a1
35b2: 528a                   addql #1,%a2
35b4: d0fc 003d              addaw #61,%a0
35b8: 1010                   moveb %a0@,%d0
35ba: c01a                   andb %a2@+,%d0
35bc: 8019                   orb %a1@+,%d0
35be: 10c0                   moveb %d0,%a0@+
35c0: 1010                   moveb %a0@,%d0
35c2: c01a                   andb %a2@+,%d0
35c4: 8019                   orb %a1@+,%d0
35c6: 10c0                   moveb %d0,%a0@+
35c8: 1010                   moveb %a0@,%d0
35ca: c01a                   andb %a2@+,%d0
35cc: 8019                   orb %a1@+,%d0
35ce: 10c0                   moveb %d0,%a0@+
35d0: 5289                   addql #1,%a1
35d2: 528a                   addql #1,%a2
35d4: d0fc 003d              addaw #61,%a0
35d8: 1010                   moveb %a0@,%d0
35da: c01a                   andb %a2@+,%d0
35dc: 8019                   orb %a1@+,%d0
35de: 10c0                   moveb %d0,%a0@+
35e0: 1010                   moveb %a0@,%d0
35e2: c01a                   andb %a2@+,%d0
35e4: 8019                   orb %a1@+,%d0
35e6: 10c0                   moveb %d0,%a0@+
35e8: 1010                   moveb %a0@,%d0
35ea: c01a                   andb %a2@+,%d0
35ec: 8019                   orb %a1@+,%d0
35ee: 10c0                   moveb %d0,%a0@+
35f0: 5289                   addql #1,%a1
35f2: 528a                   addql #1,%a2
35f4: d0fc 003d              addaw #61,%a0
35f8: 1010                   moveb %a0@,%d0
35fa: c01a                   andb %a2@+,%d0
35fc: 8019                   orb %a1@+,%d0
35fe: 10c0                   moveb %d0,%a0@+
3600: 1010                   moveb %a0@,%d0
3602: c01a                   andb %a2@+,%d0
3604: 8019                   orb %a1@+,%d0
3606: 10c0                   moveb %d0,%a0@+
3608: 1010                   moveb %a0@,%d0
360a: c01a                   andb %a2@+,%d0
360c: 8019                   orb %a1@+,%d0
360e: 10c0                   moveb %d0,%a0@+
3610: 5289                   addql #1,%a1
3612: 528a                   addql #1,%a2
3614: d0fc 003d              addaw #61,%a0
3618: 1010                   moveb %a0@,%d0
361a: c01a                   andb %a2@+,%d0
361c: 8019                   orb %a1@+,%d0
361e: 10c0                   moveb %d0,%a0@+
3620: 1010                   moveb %a0@,%d0
3622: c01a                   andb %a2@+,%d0
3624: 8019                   orb %a1@+,%d0
3626: 10c0                   moveb %d0,%a0@+
3628: 1010                   moveb %a0@,%d0
362a: c01a                   andb %a2@+,%d0
362c: 8019                   orb %a1@+,%d0
362e: 10c0                   moveb %d0,%a0@+
3630: 5289                   addql #1,%a1
3632: 528a                   addql #1,%a2
3634: d0fc 003d              addaw #61,%a0
3638: 1010                   moveb %a0@,%d0
363a: c01a                   andb %a2@+,%d0
363c: 8019                   orb %a1@+,%d0
363e: 10c0                   moveb %d0,%a0@+
3640: 1010                   moveb %a0@,%d0
3642: c01a                   andb %a2@+,%d0
3644: 8019                   orb %a1@+,%d0
3646: 10c0                   moveb %d0,%a0@+
3648: 1010                   moveb %a0@,%d0
364a: c01a                   andb %a2@+,%d0
364c: 8019                   orb %a1@+,%d0
364e: 10c0                   moveb %d0,%a0@+
3650: 5289                   addql #1,%a1
3652: 528a                   addql #1,%a2
3654: d0fc 003d              addaw #61,%a0
3658: 1010                   moveb %a0@,%d0
365a: c01a                   andb %a2@+,%d0
365c: 8019                   orb %a1@+,%d0
365e: 10c0                   moveb %d0,%a0@+
3660: 1010                   moveb %a0@,%d0
3662: c01a                   andb %a2@+,%d0
3664: 8019                   orb %a1@+,%d0
3666: 10c0                   moveb %d0,%a0@+
3668: 1010                   moveb %a0@,%d0
366a: c01a                   andb %a2@+,%d0
366c: 8019                   orb %a1@+,%d0
366e: 10c0                   moveb %d0,%a0@+
3670: 5289                   addql #1,%a1
3672: 528a                   addql #1,%a2
3674: d0fc 003d              addaw #61,%a0
3678: 1010                   moveb %a0@,%d0
367a: c01a                   andb %a2@+,%d0
367c: 8019                   orb %a1@+,%d0
367e: 10c0                   moveb %d0,%a0@+
3680: 1010                   moveb %a0@,%d0
3682: c01a                   andb %a2@+,%d0
3684: 8019                   orb %a1@+,%d0
3686: 10c0                   moveb %d0,%a0@+
3688: 1010                   moveb %a0@,%d0
368a: c01a                   andb %a2@+,%d0
368c: 8019                   orb %a1@+,%d0
368e: 10c0                   moveb %d0,%a0@+
3690: 5289                   addql #1,%a1
3692: 528a                   addql #1,%a2
3694: d0fc 003d              addaw #61,%a0
3698: 1010                   moveb %a0@,%d0
369a: c01a                   andb %a2@+,%d0
369c: 8019                   orb %a1@+,%d0
369e: 10c0                   moveb %d0,%a0@+
36a0: 1010                   moveb %a0@,%d0
36a2: c01a                   andb %a2@+,%d0
36a4: 8019                   orb %a1@+,%d0
36a6: 10c0                   moveb %d0,%a0@+
36a8: 1010                   moveb %a0@,%d0
36aa: c01a                   andb %a2@+,%d0
36ac: 8019                   orb %a1@+,%d0
36ae: 10c0                   moveb %d0,%a0@+
36b0: 5289                   addql #1,%a1
36b2: 528a                   addql #1,%a2
36b4: d0fc 003d              addaw #61,%a0
36b8: 1010                   moveb %a0@,%d0
36ba: c01a                   andb %a2@+,%d0
36bc: 8019                   orb %a1@+,%d0
36be: 10c0                   moveb %d0,%a0@+
36c0: 1010                   moveb %a0@,%d0
36c2: c01a                   andb %a2@+,%d0
36c4: 8019                   orb %a1@+,%d0
36c6: 10c0                   moveb %d0,%a0@+
36c8: 1010                   moveb %a0@,%d0
36ca: c01a                   andb %a2@+,%d0
36cc: 8019                   orb %a1@+,%d0
36ce: 10c0                   moveb %d0,%a0@+
36d0: 5289                   addql #1,%a1
36d2: 528a                   addql #1,%a2
36d4: d0fc 003d              addaw #61,%a0
36d8: 1010                   moveb %a0@,%d0
36da: c01a                   andb %a2@+,%d0
36dc: 8019                   orb %a1@+,%d0
36de: 10c0                   moveb %d0,%a0@+
36e0: 1010                   moveb %a0@,%d0
36e2: c01a                   andb %a2@+,%d0
36e4: 8019                   orb %a1@+,%d0
36e6: 10c0                   moveb %d0,%a0@+
36e8: 1010                   moveb %a0@,%d0
36ea: c01a                   andb %a2@+,%d0
36ec: 8019                   orb %a1@+,%d0
36ee: 10c0                   moveb %d0,%a0@+
36f0: 5289                   addql #1,%a1
36f2: 528a                   addql #1,%a2
36f4: d0fc 003d              addaw #61,%a0
36f8: 1010                   moveb %a0@,%d0
36fa: c01a                   andb %a2@+,%d0
36fc: 8019                   orb %a1@+,%d0
36fe: 10c0                   moveb %d0,%a0@+
3700: 1010                   moveb %a0@,%d0
3702: c01a                   andb %a2@+,%d0
3704: 8019                   orb %a1@+,%d0
3706: 10c0                   moveb %d0,%a0@+
3708: 1010                   moveb %a0@,%d0
370a: c01a                   andb %a2@+,%d0
370c: 8019                   orb %a1@+,%d0
370e: 10c0                   moveb %d0,%a0@+
3710: 5289                   addql #1,%a1
3712: 528a                   addql #1,%a2
3714: d0fc 003d              addaw #61,%a0
3718: 1010                   moveb %a0@,%d0
371a: c01a                   andb %a2@+,%d0
371c: 8019                   orb %a1@+,%d0
371e: 10c0                   moveb %d0,%a0@+
3720: 1010                   moveb %a0@,%d0
3722: c01a                   andb %a2@+,%d0
3724: 8019                   orb %a1@+,%d0
3726: 10c0                   moveb %d0,%a0@+
3728: 1010                   moveb %a0@,%d0
372a: c01a                   andb %a2@+,%d0
372c: 8019                   orb %a1@+,%d0
372e: 10c0                   moveb %d0,%a0@+
3730: 5289                   addql #1,%a1
3732: 528a                   addql #1,%a2
3734: d0fc 003d              addaw #61,%a0
3738: 1010                   moveb %a0@,%d0
373a: c01a                   andb %a2@+,%d0
373c: 8019                   orb %a1@+,%d0
373e: 10c0                   moveb %d0,%a0@+
3740: 1010                   moveb %a0@,%d0
3742: c01a                   andb %a2@+,%d0
3744: 8019                   orb %a1@+,%d0
3746: 10c0                   moveb %d0,%a0@+
3748: 1010                   moveb %a0@,%d0
374a: c01a                   andb %a2@+,%d0
374c: 8019                   orb %a1@+,%d0
374e: 10c0                   moveb %d0,%a0@+
3750: 5289                   addql #1,%a1
3752: 528a                   addql #1,%a2
3754: d0fc 003d              addaw #61,%a0
3758: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
375c: dffc 0000 000c         addal #12,%sp
3762: 6000 06c4              braw 0x3e28
3766: 0c40 0028              cmpiw #40,%d0
376a: 6600 033c              bnew 0x3aa8
376e: 202d a1ce              movel %a5@(-24114),%d0
3772: 0680 0000 4e00         addil #19968,%d0
3778: 2f00                   movel %d0,%sp@-
377a: 202e 000c              movel %fp@(12),%d0
377e: 5280                   addql #1,%d0
3780: 2f00                   movel %d0,%sp@-
3782: 202e 0008              movel %fp@(8),%d0
3786: 5280                   addql #1,%d0
3788: 2f00                   movel %d0,%sp@-
378a: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
378e: 246f 0010              moveal %sp@(16),%a2
3792: 226f 0014              moveal %sp@(20),%a1
3796: 206f 0018              moveal %sp@(24),%a0
379a: 1010                   moveb %a0@,%d0
379c: c01a                   andb %a2@+,%d0
379e: 8019                   orb %a1@+,%d0
37a0: 10c0                   moveb %d0,%a0@+
37a2: 1010                   moveb %a0@,%d0
37a4: c01a                   andb %a2@+,%d0
37a6: 8019                   orb %a1@+,%d0
37a8: 10c0                   moveb %d0,%a0@+
37aa: 1010                   moveb %a0@,%d0
37ac: c01a                   andb %a2@+,%d0
37ae: 8019                   orb %a1@+,%d0
37b0: 10c0                   moveb %d0,%a0@+
37b2: 5289                   addql #1,%a1
37b4: 528a                   addql #1,%a2
37b6: d0fc 003d              addaw #61,%a0
37ba: 1010                   moveb %a0@,%d0
37bc: c01a                   andb %a2@+,%d0
37be: 8019                   orb %a1@+,%d0
37c0: 10c0                   moveb %d0,%a0@+
37c2: 1010                   moveb %a0@,%d0
37c4: c01a                   andb %a2@+,%d0
37c6: 8019                   orb %a1@+,%d0
37c8: 10c0                   moveb %d0,%a0@+
37ca: 1010                   moveb %a0@,%d0
37cc: c01a                   andb %a2@+,%d0
37ce: 8019                   orb %a1@+,%d0
37d0: 10c0                   moveb %d0,%a0@+
37d2: 5289                   addql #1,%a1
37d4: 528a                   addql #1,%a2
37d6: d0fc 003d              addaw #61,%a0
37da: 1010                   moveb %a0@,%d0
37dc: c01a                   andb %a2@+,%d0
37de: 8019                   orb %a1@+,%d0
37e0: 10c0                   moveb %d0,%a0@+
37e2: 1010                   moveb %a0@,%d0
37e4: c01a                   andb %a2@+,%d0
37e6: 8019                   orb %a1@+,%d0
37e8: 10c0                   moveb %d0,%a0@+
37ea: 1010                   moveb %a0@,%d0
37ec: c01a                   andb %a2@+,%d0
37ee: 8019                   orb %a1@+,%d0
37f0: 10c0                   moveb %d0,%a0@+
37f2: 5289                   addql #1,%a1
37f4: 528a                   addql #1,%a2
37f6: d0fc 003d              addaw #61,%a0
37fa: 1010                   moveb %a0@,%d0
37fc: c01a                   andb %a2@+,%d0
37fe: 8019                   orb %a1@+,%d0
3800: 10c0                   moveb %d0,%a0@+
3802: 1010                   moveb %a0@,%d0
3804: c01a                   andb %a2@+,%d0
3806: 8019                   orb %a1@+,%d0
3808: 10c0                   moveb %d0,%a0@+
380a: 1010                   moveb %a0@,%d0
380c: c01a                   andb %a2@+,%d0
380e: 8019                   orb %a1@+,%d0
3810: 10c0                   moveb %d0,%a0@+
3812: 5289                   addql #1,%a1
3814: 528a                   addql #1,%a2
3816: d0fc 003d              addaw #61,%a0
381a: 1010                   moveb %a0@,%d0
381c: c01a                   andb %a2@+,%d0
381e: 8019                   orb %a1@+,%d0
3820: 10c0                   moveb %d0,%a0@+
3822: 1010                   moveb %a0@,%d0
3824: c01a                   andb %a2@+,%d0
3826: 8019                   orb %a1@+,%d0
3828: 10c0                   moveb %d0,%a0@+
382a: 1010                   moveb %a0@,%d0
382c: c01a                   andb %a2@+,%d0
382e: 8019                   orb %a1@+,%d0
3830: 10c0                   moveb %d0,%a0@+
3832: 5289                   addql #1,%a1
3834: 528a                   addql #1,%a2
3836: d0fc 003d              addaw #61,%a0
383a: 1010                   moveb %a0@,%d0
383c: c01a                   andb %a2@+,%d0
383e: 8019                   orb %a1@+,%d0
3840: 10c0                   moveb %d0,%a0@+
3842: 1010                   moveb %a0@,%d0
3844: c01a                   andb %a2@+,%d0
3846: 8019                   orb %a1@+,%d0
3848: 10c0                   moveb %d0,%a0@+
384a: 1010                   moveb %a0@,%d0
384c: c01a                   andb %a2@+,%d0
384e: 8019                   orb %a1@+,%d0
3850: 10c0                   moveb %d0,%a0@+
3852: 5289                   addql #1,%a1
3854: 528a                   addql #1,%a2
3856: d0fc 003d              addaw #61,%a0
385a: 1010                   moveb %a0@,%d0
385c: c01a                   andb %a2@+,%d0
385e: 8019                   orb %a1@+,%d0
3860: 10c0                   moveb %d0,%a0@+
3862: 1010                   moveb %a0@,%d0
3864: c01a                   andb %a2@+,%d0
3866: 8019                   orb %a1@+,%d0
3868: 10c0                   moveb %d0,%a0@+
386a: 1010                   moveb %a0@,%d0
386c: c01a                   andb %a2@+,%d0
386e: 8019                   orb %a1@+,%d0
3870: 10c0                   moveb %d0,%a0@+
3872: 5289                   addql #1,%a1
3874: 528a                   addql #1,%a2
3876: d0fc 003d              addaw #61,%a0
387a: 1010                   moveb %a0@,%d0
387c: c01a                   andb %a2@+,%d0
387e: 8019                   orb %a1@+,%d0
3880: 10c0                   moveb %d0,%a0@+
3882: 1010                   moveb %a0@,%d0
3884: c01a                   andb %a2@+,%d0
3886: 8019                   orb %a1@+,%d0
3888: 10c0                   moveb %d0,%a0@+
388a: 1010                   moveb %a0@,%d0
388c: c01a                   andb %a2@+,%d0
388e: 8019                   orb %a1@+,%d0
3890: 10c0                   moveb %d0,%a0@+
3892: 5289                   addql #1,%a1
3894: 528a                   addql #1,%a2
3896: d0fc 003d              addaw #61,%a0
389a: 1010                   moveb %a0@,%d0
389c: c01a                   andb %a2@+,%d0
389e: 8019                   orb %a1@+,%d0
38a0: 10c0                   moveb %d0,%a0@+
38a2: 1010                   moveb %a0@,%d0
38a4: c01a                   andb %a2@+,%d0
38a6: 8019                   orb %a1@+,%d0
38a8: 10c0                   moveb %d0,%a0@+
38aa: 1010                   moveb %a0@,%d0
38ac: c01a                   andb %a2@+,%d0
38ae: 8019                   orb %a1@+,%d0
38b0: 10c0                   moveb %d0,%a0@+
38b2: 5289                   addql #1,%a1
38b4: 528a                   addql #1,%a2
38b6: d0fc 003d              addaw #61,%a0
38ba: 1010                   moveb %a0@,%d0
38bc: c01a                   andb %a2@+,%d0
38be: 8019                   orb %a1@+,%d0
38c0: 10c0                   moveb %d0,%a0@+
38c2: 1010                   moveb %a0@,%d0
38c4: c01a                   andb %a2@+,%d0
38c6: 8019                   orb %a1@+,%d0
38c8: 10c0                   moveb %d0,%a0@+
38ca: 1010                   moveb %a0@,%d0
38cc: c01a                   andb %a2@+,%d0
38ce: 8019                   orb %a1@+,%d0
38d0: 10c0                   moveb %d0,%a0@+
38d2: 5289                   addql #1,%a1
38d4: 528a                   addql #1,%a2
38d6: d0fc 003d              addaw #61,%a0
38da: 1010                   moveb %a0@,%d0
38dc: c01a                   andb %a2@+,%d0
38de: 8019                   orb %a1@+,%d0
38e0: 10c0                   moveb %d0,%a0@+
38e2: 1010                   moveb %a0@,%d0
38e4: c01a                   andb %a2@+,%d0
38e6: 8019                   orb %a1@+,%d0
38e8: 10c0                   moveb %d0,%a0@+
38ea: 1010                   moveb %a0@,%d0
38ec: c01a                   andb %a2@+,%d0
38ee: 8019                   orb %a1@+,%d0
38f0: 10c0                   moveb %d0,%a0@+
38f2: 5289                   addql #1,%a1
38f4: 528a                   addql #1,%a2
38f6: d0fc 003d              addaw #61,%a0
38fa: 1010                   moveb %a0@,%d0
38fc: c01a                   andb %a2@+,%d0
38fe: 8019                   orb %a1@+,%d0
3900: 10c0                   moveb %d0,%a0@+
3902: 1010                   moveb %a0@,%d0
3904: c01a                   andb %a2@+,%d0
3906: 8019                   orb %a1@+,%d0
3908: 10c0                   moveb %d0,%a0@+
390a: 1010                   moveb %a0@,%d0
390c: c01a                   andb %a2@+,%d0
390e: 8019                   orb %a1@+,%d0
3910: 10c0                   moveb %d0,%a0@+
3912: 5289                   addql #1,%a1
3914: 528a                   addql #1,%a2
3916: d0fc 003d              addaw #61,%a0
391a: 1010                   moveb %a0@,%d0
391c: c01a                   andb %a2@+,%d0
391e: 8019                   orb %a1@+,%d0
3920: 10c0                   moveb %d0,%a0@+
3922: 1010                   moveb %a0@,%d0
3924: c01a                   andb %a2@+,%d0
3926: 8019                   orb %a1@+,%d0
3928: 10c0                   moveb %d0,%a0@+
392a: 1010                   moveb %a0@,%d0
392c: c01a                   andb %a2@+,%d0
392e: 8019                   orb %a1@+,%d0
3930: 10c0                   moveb %d0,%a0@+
3932: 5289                   addql #1,%a1
3934: 528a                   addql #1,%a2
3936: d0fc 003d              addaw #61,%a0
393a: 1010                   moveb %a0@,%d0
393c: c01a                   andb %a2@+,%d0
393e: 8019                   orb %a1@+,%d0
3940: 10c0                   moveb %d0,%a0@+
3942: 1010                   moveb %a0@,%d0
3944: c01a                   andb %a2@+,%d0
3946: 8019                   orb %a1@+,%d0
3948: 10c0                   moveb %d0,%a0@+
394a: 1010                   moveb %a0@,%d0
394c: c01a                   andb %a2@+,%d0
394e: 8019                   orb %a1@+,%d0
3950: 10c0                   moveb %d0,%a0@+
3952: 5289                   addql #1,%a1
3954: 528a                   addql #1,%a2
3956: d0fc 003d              addaw #61,%a0
395a: 1010                   moveb %a0@,%d0
395c: c01a                   andb %a2@+,%d0
395e: 8019                   orb %a1@+,%d0
3960: 10c0                   moveb %d0,%a0@+
3962: 1010                   moveb %a0@,%d0
3964: c01a                   andb %a2@+,%d0
3966: 8019                   orb %a1@+,%d0
3968: 10c0                   moveb %d0,%a0@+
396a: 1010                   moveb %a0@,%d0
396c: c01a                   andb %a2@+,%d0
396e: 8019                   orb %a1@+,%d0
3970: 10c0                   moveb %d0,%a0@+
3972: 5289                   addql #1,%a1
3974: 528a                   addql #1,%a2
3976: d0fc 003d              addaw #61,%a0
397a: 1010                   moveb %a0@,%d0
397c: c01a                   andb %a2@+,%d0
397e: 8019                   orb %a1@+,%d0
3980: 10c0                   moveb %d0,%a0@+
3982: 1010                   moveb %a0@,%d0
3984: c01a                   andb %a2@+,%d0
3986: 8019                   orb %a1@+,%d0
3988: 10c0                   moveb %d0,%a0@+
398a: 1010                   moveb %a0@,%d0
398c: c01a                   andb %a2@+,%d0
398e: 8019                   orb %a1@+,%d0
3990: 10c0                   moveb %d0,%a0@+
3992: 5289                   addql #1,%a1
3994: 528a                   addql #1,%a2
3996: d0fc 003d              addaw #61,%a0
399a: 1010                   moveb %a0@,%d0
399c: c01a                   andb %a2@+,%d0
399e: 8019                   orb %a1@+,%d0
39a0: 10c0                   moveb %d0,%a0@+
39a2: 1010                   moveb %a0@,%d0
39a4: c01a                   andb %a2@+,%d0
39a6: 8019                   orb %a1@+,%d0
39a8: 10c0                   moveb %d0,%a0@+
39aa: 1010                   moveb %a0@,%d0
39ac: c01a                   andb %a2@+,%d0
39ae: 8019                   orb %a1@+,%d0
39b0: 10c0                   moveb %d0,%a0@+
39b2: 5289                   addql #1,%a1
39b4: 528a                   addql #1,%a2
39b6: d0fc 003d              addaw #61,%a0
39ba: 1010                   moveb %a0@,%d0
39bc: c01a                   andb %a2@+,%d0
39be: 8019                   orb %a1@+,%d0
39c0: 10c0                   moveb %d0,%a0@+
39c2: 1010                   moveb %a0@,%d0
39c4: c01a                   andb %a2@+,%d0
39c6: 8019                   orb %a1@+,%d0
39c8: 10c0                   moveb %d0,%a0@+
39ca: 1010                   moveb %a0@,%d0
39cc: c01a                   andb %a2@+,%d0
39ce: 8019                   orb %a1@+,%d0
39d0: 10c0                   moveb %d0,%a0@+
39d2: 5289                   addql #1,%a1
39d4: 528a                   addql #1,%a2
39d6: d0fc 003d              addaw #61,%a0
39da: 1010                   moveb %a0@,%d0
39dc: c01a                   andb %a2@+,%d0
39de: 8019                   orb %a1@+,%d0
39e0: 10c0                   moveb %d0,%a0@+
39e2: 1010                   moveb %a0@,%d0
39e4: c01a                   andb %a2@+,%d0
39e6: 8019                   orb %a1@+,%d0
39e8: 10c0                   moveb %d0,%a0@+
39ea: 1010                   moveb %a0@,%d0
39ec: c01a                   andb %a2@+,%d0
39ee: 8019                   orb %a1@+,%d0
39f0: 10c0                   moveb %d0,%a0@+
39f2: 5289                   addql #1,%a1
39f4: 528a                   addql #1,%a2
39f6: d0fc 003d              addaw #61,%a0
39fa: 1010                   moveb %a0@,%d0
39fc: c01a                   andb %a2@+,%d0
39fe: 8019                   orb %a1@+,%d0
3a00: 10c0                   moveb %d0,%a0@+
3a02: 1010                   moveb %a0@,%d0
3a04: c01a                   andb %a2@+,%d0
3a06: 8019                   orb %a1@+,%d0
3a08: 10c0                   moveb %d0,%a0@+
3a0a: 1010                   moveb %a0@,%d0
3a0c: c01a                   andb %a2@+,%d0
3a0e: 8019                   orb %a1@+,%d0
3a10: 10c0                   moveb %d0,%a0@+
3a12: 5289                   addql #1,%a1
3a14: 528a                   addql #1,%a2
3a16: d0fc 003d              addaw #61,%a0
3a1a: 1010                   moveb %a0@,%d0
3a1c: c01a                   andb %a2@+,%d0
3a1e: 8019                   orb %a1@+,%d0
3a20: 10c0                   moveb %d0,%a0@+
3a22: 1010                   moveb %a0@,%d0
3a24: c01a                   andb %a2@+,%d0
3a26: 8019                   orb %a1@+,%d0
3a28: 10c0                   moveb %d0,%a0@+
3a2a: 1010                   moveb %a0@,%d0
3a2c: c01a                   andb %a2@+,%d0
3a2e: 8019                   orb %a1@+,%d0
3a30: 10c0                   moveb %d0,%a0@+
3a32: 5289                   addql #1,%a1
3a34: 528a                   addql #1,%a2
3a36: d0fc 003d              addaw #61,%a0
3a3a: 1010                   moveb %a0@,%d0
3a3c: c01a                   andb %a2@+,%d0
3a3e: 8019                   orb %a1@+,%d0
3a40: 10c0                   moveb %d0,%a0@+
3a42: 1010                   moveb %a0@,%d0
3a44: c01a                   andb %a2@+,%d0
3a46: 8019                   orb %a1@+,%d0
3a48: 10c0                   moveb %d0,%a0@+
3a4a: 1010                   moveb %a0@,%d0
3a4c: c01a                   andb %a2@+,%d0
3a4e: 8019                   orb %a1@+,%d0
3a50: 10c0                   moveb %d0,%a0@+
3a52: 5289                   addql #1,%a1
3a54: 528a                   addql #1,%a2
3a56: d0fc 003d              addaw #61,%a0
3a5a: 1010                   moveb %a0@,%d0
3a5c: c01a                   andb %a2@+,%d0
3a5e: 8019                   orb %a1@+,%d0
3a60: 10c0                   moveb %d0,%a0@+
3a62: 1010                   moveb %a0@,%d0
3a64: c01a                   andb %a2@+,%d0
3a66: 8019                   orb %a1@+,%d0
3a68: 10c0                   moveb %d0,%a0@+
3a6a: 1010                   moveb %a0@,%d0
3a6c: c01a                   andb %a2@+,%d0
3a6e: 8019                   orb %a1@+,%d0
3a70: 10c0                   moveb %d0,%a0@+
3a72: 5289                   addql #1,%a1
3a74: 528a                   addql #1,%a2
3a76: d0fc 003d              addaw #61,%a0
3a7a: 1010                   moveb %a0@,%d0
3a7c: c01a                   andb %a2@+,%d0
3a7e: 8019                   orb %a1@+,%d0
3a80: 10c0                   moveb %d0,%a0@+
3a82: 1010                   moveb %a0@,%d0
3a84: c01a                   andb %a2@+,%d0
3a86: 8019                   orb %a1@+,%d0
3a88: 10c0                   moveb %d0,%a0@+
3a8a: 1010                   moveb %a0@,%d0
3a8c: c01a                   andb %a2@+,%d0
3a8e: 8019                   orb %a1@+,%d0
3a90: 10c0                   moveb %d0,%a0@+
3a92: 5289                   addql #1,%a1
3a94: 528a                   addql #1,%a2
3a96: d0fc 003d              addaw #61,%a0
3a9a: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
3a9e: dffc 0000 000c         addal #12,%sp
3aa4: 6000 0382              braw 0x3e28
3aa8: 0c40 0029              cmpiw #41,%d0
3aac: 6600 023c              bnew 0x3cea
3ab0: 202d a1ce              movel %a5@(-24114),%d0
3ab4: 0680 0000 5000         addil #20480,%d0
3aba: 2f00                   movel %d0,%sp@-
3abc: 202e 000c              movel %fp@(12),%d0
3ac0: 5280                   addql #1,%d0
3ac2: 2f00                   movel %d0,%sp@-
3ac4: 202e 0008              movel %fp@(8),%d0
3ac8: 5280                   addql #1,%d0
3aca: 2f00                   movel %d0,%sp@-
3acc: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
3ad0: 246f 0010              moveal %sp@(16),%a2
3ad4: 226f 0014              moveal %sp@(20),%a1
3ad8: 206f 0018              moveal %sp@(24),%a0
3adc: 1010                   moveb %a0@,%d0
3ade: c01a                   andb %a2@+,%d0
3ae0: 8019                   orb %a1@+,%d0
3ae2: 10c0                   moveb %d0,%a0@+
3ae4: 1010                   moveb %a0@,%d0
3ae6: c01a                   andb %a2@+,%d0
3ae8: 8019                   orb %a1@+,%d0
3aea: 10c0                   moveb %d0,%a0@+
3aec: 1010                   moveb %a0@,%d0
3aee: c01a                   andb %a2@+,%d0
3af0: 8019                   orb %a1@+,%d0
3af2: 10c0                   moveb %d0,%a0@+
3af4: 5289                   addql #1,%a1
3af6: 528a                   addql #1,%a2
3af8: d0fc 003d              addaw #61,%a0
3afc: 1010                   moveb %a0@,%d0
3afe: c01a                   andb %a2@+,%d0
3b00: 8019                   orb %a1@+,%d0
3b02: 10c0                   moveb %d0,%a0@+
3b04: 1010                   moveb %a0@,%d0
3b06: c01a                   andb %a2@+,%d0
3b08: 8019                   orb %a1@+,%d0
3b0a: 10c0                   moveb %d0,%a0@+
3b0c: 1010                   moveb %a0@,%d0
3b0e: c01a                   andb %a2@+,%d0
3b10: 8019                   orb %a1@+,%d0
3b12: 10c0                   moveb %d0,%a0@+
3b14: 5289                   addql #1,%a1
3b16: 528a                   addql #1,%a2
3b18: d0fc 003d              addaw #61,%a0
3b1c: 1010                   moveb %a0@,%d0
3b1e: c01a                   andb %a2@+,%d0
3b20: 8019                   orb %a1@+,%d0
3b22: 10c0                   moveb %d0,%a0@+
3b24: 1010                   moveb %a0@,%d0
3b26: c01a                   andb %a2@+,%d0
3b28: 8019                   orb %a1@+,%d0
3b2a: 10c0                   moveb %d0,%a0@+
3b2c: 1010                   moveb %a0@,%d0
3b2e: c01a                   andb %a2@+,%d0
3b30: 8019                   orb %a1@+,%d0
3b32: 10c0                   moveb %d0,%a0@+
3b34: 5289                   addql #1,%a1
3b36: 528a                   addql #1,%a2
3b38: d0fc 003d              addaw #61,%a0
3b3c: 1010                   moveb %a0@,%d0
3b3e: c01a                   andb %a2@+,%d0
3b40: 8019                   orb %a1@+,%d0
3b42: 10c0                   moveb %d0,%a0@+
3b44: 1010                   moveb %a0@,%d0
3b46: c01a                   andb %a2@+,%d0
3b48: 8019                   orb %a1@+,%d0
3b4a: 10c0                   moveb %d0,%a0@+
3b4c: 1010                   moveb %a0@,%d0
3b4e: c01a                   andb %a2@+,%d0
3b50: 8019                   orb %a1@+,%d0
3b52: 10c0                   moveb %d0,%a0@+
3b54: 5289                   addql #1,%a1
3b56: 528a                   addql #1,%a2
3b58: d0fc 003d              addaw #61,%a0
3b5c: 1010                   moveb %a0@,%d0
3b5e: c01a                   andb %a2@+,%d0
3b60: 8019                   orb %a1@+,%d0
3b62: 10c0                   moveb %d0,%a0@+
3b64: 1010                   moveb %a0@,%d0
3b66: c01a                   andb %a2@+,%d0
3b68: 8019                   orb %a1@+,%d0
3b6a: 10c0                   moveb %d0,%a0@+
3b6c: 1010                   moveb %a0@,%d0
3b6e: c01a                   andb %a2@+,%d0
3b70: 8019                   orb %a1@+,%d0
3b72: 10c0                   moveb %d0,%a0@+
3b74: 5289                   addql #1,%a1
3b76: 528a                   addql #1,%a2
3b78: d0fc 003d              addaw #61,%a0
3b7c: 1010                   moveb %a0@,%d0
3b7e: c01a                   andb %a2@+,%d0
3b80: 8019                   orb %a1@+,%d0
3b82: 10c0                   moveb %d0,%a0@+
3b84: 1010                   moveb %a0@,%d0
3b86: c01a                   andb %a2@+,%d0
3b88: 8019                   orb %a1@+,%d0
3b8a: 10c0                   moveb %d0,%a0@+
3b8c: 1010                   moveb %a0@,%d0
3b8e: c01a                   andb %a2@+,%d0
3b90: 8019                   orb %a1@+,%d0
3b92: 10c0                   moveb %d0,%a0@+
3b94: 5289                   addql #1,%a1
3b96: 528a                   addql #1,%a2
3b98: d0fc 003d              addaw #61,%a0
3b9c: 1010                   moveb %a0@,%d0
3b9e: c01a                   andb %a2@+,%d0
3ba0: 8019                   orb %a1@+,%d0
3ba2: 10c0                   moveb %d0,%a0@+
3ba4: 1010                   moveb %a0@,%d0
3ba6: c01a                   andb %a2@+,%d0
3ba8: 8019                   orb %a1@+,%d0
3baa: 10c0                   moveb %d0,%a0@+
3bac: 1010                   moveb %a0@,%d0
3bae: c01a                   andb %a2@+,%d0
3bb0: 8019                   orb %a1@+,%d0
3bb2: 10c0                   moveb %d0,%a0@+
3bb4: 5289                   addql #1,%a1
3bb6: 528a                   addql #1,%a2
3bb8: d0fc 003d              addaw #61,%a0
3bbc: 1010                   moveb %a0@,%d0
3bbe: c01a                   andb %a2@+,%d0
3bc0: 8019                   orb %a1@+,%d0
3bc2: 10c0                   moveb %d0,%a0@+
3bc4: 1010                   moveb %a0@,%d0
3bc6: c01a                   andb %a2@+,%d0
3bc8: 8019                   orb %a1@+,%d0
3bca: 10c0                   moveb %d0,%a0@+
3bcc: 1010                   moveb %a0@,%d0
3bce: c01a                   andb %a2@+,%d0
3bd0: 8019                   orb %a1@+,%d0
3bd2: 10c0                   moveb %d0,%a0@+
3bd4: 5289                   addql #1,%a1
3bd6: 528a                   addql #1,%a2
3bd8: d0fc 003d              addaw #61,%a0
3bdc: 1010                   moveb %a0@,%d0
3bde: c01a                   andb %a2@+,%d0
3be0: 8019                   orb %a1@+,%d0
3be2: 10c0                   moveb %d0,%a0@+
3be4: 1010                   moveb %a0@,%d0
3be6: c01a                   andb %a2@+,%d0
3be8: 8019                   orb %a1@+,%d0
3bea: 10c0                   moveb %d0,%a0@+
3bec: 1010                   moveb %a0@,%d0
3bee: c01a                   andb %a2@+,%d0
3bf0: 8019                   orb %a1@+,%d0
3bf2: 10c0                   moveb %d0,%a0@+
3bf4: 5289                   addql #1,%a1
3bf6: 528a                   addql #1,%a2
3bf8: d0fc 003d              addaw #61,%a0
3bfc: 1010                   moveb %a0@,%d0
3bfe: c01a                   andb %a2@+,%d0
3c00: 8019                   orb %a1@+,%d0
3c02: 10c0                   moveb %d0,%a0@+
3c04: 1010                   moveb %a0@,%d0
3c06: c01a                   andb %a2@+,%d0
3c08: 8019                   orb %a1@+,%d0
3c0a: 10c0                   moveb %d0,%a0@+
3c0c: 1010                   moveb %a0@,%d0
3c0e: c01a                   andb %a2@+,%d0
3c10: 8019                   orb %a1@+,%d0
3c12: 10c0                   moveb %d0,%a0@+
3c14: 5289                   addql #1,%a1
3c16: 528a                   addql #1,%a2
3c18: d0fc 003d              addaw #61,%a0
3c1c: 1010                   moveb %a0@,%d0
3c1e: c01a                   andb %a2@+,%d0
3c20: 8019                   orb %a1@+,%d0
3c22: 10c0                   moveb %d0,%a0@+
3c24: 1010                   moveb %a0@,%d0
3c26: c01a                   andb %a2@+,%d0
3c28: 8019                   orb %a1@+,%d0
3c2a: 10c0                   moveb %d0,%a0@+
3c2c: 1010                   moveb %a0@,%d0
3c2e: c01a                   andb %a2@+,%d0
3c30: 8019                   orb %a1@+,%d0
3c32: 10c0                   moveb %d0,%a0@+
3c34: 5289                   addql #1,%a1
3c36: 528a                   addql #1,%a2
3c38: d0fc 003d              addaw #61,%a0
3c3c: 1010                   moveb %a0@,%d0
3c3e: c01a                   andb %a2@+,%d0
3c40: 8019                   orb %a1@+,%d0
3c42: 10c0                   moveb %d0,%a0@+
3c44: 1010                   moveb %a0@,%d0
3c46: c01a                   andb %a2@+,%d0
3c48: 8019                   orb %a1@+,%d0
3c4a: 10c0                   moveb %d0,%a0@+
3c4c: 1010                   moveb %a0@,%d0
3c4e: c01a                   andb %a2@+,%d0
3c50: 8019                   orb %a1@+,%d0
3c52: 10c0                   moveb %d0,%a0@+
3c54: 5289                   addql #1,%a1
3c56: 528a                   addql #1,%a2
3c58: d0fc 003d              addaw #61,%a0
3c5c: 1010                   moveb %a0@,%d0
3c5e: c01a                   andb %a2@+,%d0
3c60: 8019                   orb %a1@+,%d0
3c62: 10c0                   moveb %d0,%a0@+
3c64: 1010                   moveb %a0@,%d0
3c66: c01a                   andb %a2@+,%d0
3c68: 8019                   orb %a1@+,%d0
3c6a: 10c0                   moveb %d0,%a0@+
3c6c: 1010                   moveb %a0@,%d0
3c6e: c01a                   andb %a2@+,%d0
3c70: 8019                   orb %a1@+,%d0
3c72: 10c0                   moveb %d0,%a0@+
3c74: 5289                   addql #1,%a1
3c76: 528a                   addql #1,%a2
3c78: d0fc 003d              addaw #61,%a0
3c7c: 1010                   moveb %a0@,%d0
3c7e: c01a                   andb %a2@+,%d0
3c80: 8019                   orb %a1@+,%d0
3c82: 10c0                   moveb %d0,%a0@+
3c84: 1010                   moveb %a0@,%d0
3c86: c01a                   andb %a2@+,%d0
3c88: 8019                   orb %a1@+,%d0
3c8a: 10c0                   moveb %d0,%a0@+
3c8c: 1010                   moveb %a0@,%d0
3c8e: c01a                   andb %a2@+,%d0
3c90: 8019                   orb %a1@+,%d0
3c92: 10c0                   moveb %d0,%a0@+
3c94: 5289                   addql #1,%a1
3c96: 528a                   addql #1,%a2
3c98: d0fc 003d              addaw #61,%a0
3c9c: 1010                   moveb %a0@,%d0
3c9e: c01a                   andb %a2@+,%d0
3ca0: 8019                   orb %a1@+,%d0
3ca2: 10c0                   moveb %d0,%a0@+
3ca4: 1010                   moveb %a0@,%d0
3ca6: c01a                   andb %a2@+,%d0
3ca8: 8019                   orb %a1@+,%d0
3caa: 10c0                   moveb %d0,%a0@+
3cac: 1010                   moveb %a0@,%d0
3cae: c01a                   andb %a2@+,%d0
3cb0: 8019                   orb %a1@+,%d0
3cb2: 10c0                   moveb %d0,%a0@+
3cb4: 5289                   addql #1,%a1
3cb6: 528a                   addql #1,%a2
3cb8: d0fc 003d              addaw #61,%a0
3cbc: 1010                   moveb %a0@,%d0
3cbe: c01a                   andb %a2@+,%d0
3cc0: 8019                   orb %a1@+,%d0
3cc2: 10c0                   moveb %d0,%a0@+
3cc4: 1010                   moveb %a0@,%d0
3cc6: c01a                   andb %a2@+,%d0
3cc8: 8019                   orb %a1@+,%d0
3cca: 10c0                   moveb %d0,%a0@+
3ccc: 1010                   moveb %a0@,%d0
3cce: c01a                   andb %a2@+,%d0
3cd0: 8019                   orb %a1@+,%d0
3cd2: 10c0                   moveb %d0,%a0@+
3cd4: 5289                   addql #1,%a1
3cd6: 528a                   addql #1,%a2
3cd8: d0fc 003d              addaw #61,%a0
3cdc: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
3ce0: dffc 0000 000c         addal #12,%sp
3ce6: 6000 0140              braw 0x3e28
3cea: 0c40 002a              cmpiw #42,%d0
3cee: 6600 0138              bnew 0x3e28
3cf2: 202d a1ce              movel %a5@(-24114),%d0
3cf6: 0680 0000 5200         addil #20992,%d0
3cfc: 2f00                   movel %d0,%sp@-
3cfe: 202e 000c              movel %fp@(12),%d0
3d02: 5280                   addql #1,%d0
3d04: 2f00                   movel %d0,%sp@-
3d06: 202e 0008              movel %fp@(8),%d0
3d0a: 5280                   addql #1,%d0
3d0c: 2f00                   movel %d0,%sp@-
3d0e: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
3d12: 246f 0010              moveal %sp@(16),%a2
3d16: 226f 0014              moveal %sp@(20),%a1
3d1a: 206f 0018              moveal %sp@(24),%a0
3d1e: 1010                   moveb %a0@,%d0
3d20: c01a                   andb %a2@+,%d0
3d22: 8019                   orb %a1@+,%d0
3d24: 10c0                   moveb %d0,%a0@+
3d26: 1010                   moveb %a0@,%d0
3d28: c01a                   andb %a2@+,%d0
3d2a: 8019                   orb %a1@+,%d0
3d2c: 10c0                   moveb %d0,%a0@+
3d2e: 1010                   moveb %a0@,%d0
3d30: c01a                   andb %a2@+,%d0
3d32: 8019                   orb %a1@+,%d0
3d34: 10c0                   moveb %d0,%a0@+
3d36: 5289                   addql #1,%a1
3d38: 528a                   addql #1,%a2
3d3a: d0fc 003d              addaw #61,%a0
3d3e: 1010                   moveb %a0@,%d0
3d40: c01a                   andb %a2@+,%d0
3d42: 8019                   orb %a1@+,%d0
3d44: 10c0                   moveb %d0,%a0@+
3d46: 1010                   moveb %a0@,%d0
3d48: c01a                   andb %a2@+,%d0
3d4a: 8019                   orb %a1@+,%d0
3d4c: 10c0                   moveb %d0,%a0@+
3d4e: 1010                   moveb %a0@,%d0
3d50: c01a                   andb %a2@+,%d0
3d52: 8019                   orb %a1@+,%d0
3d54: 10c0                   moveb %d0,%a0@+
3d56: 5289                   addql #1,%a1
3d58: 528a                   addql #1,%a2
3d5a: d0fc 003d              addaw #61,%a0
3d5e: 1010                   moveb %a0@,%d0
3d60: c01a                   andb %a2@+,%d0
3d62: 8019                   orb %a1@+,%d0
3d64: 10c0                   moveb %d0,%a0@+
3d66: 1010                   moveb %a0@,%d0
3d68: c01a                   andb %a2@+,%d0
3d6a: 8019                   orb %a1@+,%d0
3d6c: 10c0                   moveb %d0,%a0@+
3d6e: 1010                   moveb %a0@,%d0
3d70: c01a                   andb %a2@+,%d0
3d72: 8019                   orb %a1@+,%d0
3d74: 10c0                   moveb %d0,%a0@+
3d76: 5289                   addql #1,%a1
3d78: 528a                   addql #1,%a2
3d7a: d0fc 003d              addaw #61,%a0
3d7e: 1010                   moveb %a0@,%d0
3d80: c01a                   andb %a2@+,%d0
3d82: 8019                   orb %a1@+,%d0
3d84: 10c0                   moveb %d0,%a0@+
3d86: 1010                   moveb %a0@,%d0
3d88: c01a                   andb %a2@+,%d0
3d8a: 8019                   orb %a1@+,%d0
3d8c: 10c0                   moveb %d0,%a0@+
3d8e: 1010                   moveb %a0@,%d0
3d90: c01a                   andb %a2@+,%d0
3d92: 8019                   orb %a1@+,%d0
3d94: 10c0                   moveb %d0,%a0@+
3d96: 5289                   addql #1,%a1
3d98: 528a                   addql #1,%a2
3d9a: d0fc 003d              addaw #61,%a0
3d9e: 1010                   moveb %a0@,%d0
3da0: c01a                   andb %a2@+,%d0
3da2: 8019                   orb %a1@+,%d0
3da4: 10c0                   moveb %d0,%a0@+
3da6: 1010                   moveb %a0@,%d0
3da8: c01a                   andb %a2@+,%d0
3daa: 8019                   orb %a1@+,%d0
3dac: 10c0                   moveb %d0,%a0@+
3dae: 1010                   moveb %a0@,%d0
3db0: c01a                   andb %a2@+,%d0
3db2: 8019                   orb %a1@+,%d0
3db4: 10c0                   moveb %d0,%a0@+
3db6: 5289                   addql #1,%a1
3db8: 528a                   addql #1,%a2
3dba: d0fc 003d              addaw #61,%a0
3dbe: 1010                   moveb %a0@,%d0
3dc0: c01a                   andb %a2@+,%d0
3dc2: 8019                   orb %a1@+,%d0
3dc4: 10c0                   moveb %d0,%a0@+
3dc6: 1010                   moveb %a0@,%d0
3dc8: c01a                   andb %a2@+,%d0
3dca: 8019                   orb %a1@+,%d0
3dcc: 10c0                   moveb %d0,%a0@+
3dce: 1010                   moveb %a0@,%d0
3dd0: c01a                   andb %a2@+,%d0
3dd2: 8019                   orb %a1@+,%d0
3dd4: 10c0                   moveb %d0,%a0@+
3dd6: 5289                   addql #1,%a1
3dd8: 528a                   addql #1,%a2
3dda: d0fc 003d              addaw #61,%a0
3dde: 1010                   moveb %a0@,%d0
3de0: c01a                   andb %a2@+,%d0
3de2: 8019                   orb %a1@+,%d0
3de4: 10c0                   moveb %d0,%a0@+
3de6: 1010                   moveb %a0@,%d0
3de8: c01a                   andb %a2@+,%d0
3dea: 8019                   orb %a1@+,%d0
3dec: 10c0                   moveb %d0,%a0@+
3dee: 1010                   moveb %a0@,%d0
3df0: c01a                   andb %a2@+,%d0
3df2: 8019                   orb %a1@+,%d0
3df4: 10c0                   moveb %d0,%a0@+
3df6: 5289                   addql #1,%a1
3df8: 528a                   addql #1,%a2
3dfa: d0fc 003d              addaw #61,%a0
3dfe: 1010                   moveb %a0@,%d0
3e00: c01a                   andb %a2@+,%d0
3e02: 8019                   orb %a1@+,%d0
3e04: 10c0                   moveb %d0,%a0@+
3e06: 1010                   moveb %a0@,%d0
3e08: c01a                   andb %a2@+,%d0
3e0a: 8019                   orb %a1@+,%d0
3e0c: 10c0                   moveb %d0,%a0@+
3e0e: 1010                   moveb %a0@,%d0
3e10: c01a                   andb %a2@+,%d0
3e12: 8019                   orb %a1@+,%d0
3e14: 10c0                   moveb %d0,%a0@+
3e16: 5289                   addql #1,%a1
3e18: 528a                   addql #1,%a2
3e1a: d0fc 003d              addaw #61,%a0
3e1e: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
3e22: dffc 0000 000c         addal #12,%sp
3e28: 6000 29e6              braw 0x6810
3e2c: 0c40 0027              cmpiw #39,%d0
3e30: 6600 11f2              bnew 0x5024
3e34: 302e 0010              movew %fp@(16),%d0
3e38: 0c40 0001              cmpiw #1,%d0
3e3c: 6d00 0448              bltw 0x4286
3e40: 0c40 0027              cmpiw #39,%d0
3e44: 6e00 0440              bgtw 0x4286
3e48: 302e 0010              movew %fp@(16),%d0
3e4c: 5340                   subqw #1,%d0
3e4e: 7209                   moveq #9,%d1
3e50: e368                   lslw %d1,%d0
3e52: 48c0                   extl %d0
3e54: d0ad a1ce              addl %a5@(-24114),%d0
3e58: 0680 0000 0027         addil #39,%d0
3e5e: 2f00                   movel %d0,%sp@-
3e60: 2f2e 000c              movel %fp@(12),%sp@-
3e64: 2f2e 0008              movel %fp@(8),%sp@-
3e68: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
3e6c: 246f 0010              moveal %sp@(16),%a2
3e70: 226f 0014              moveal %sp@(20),%a1
3e74: 206f 0018              moveal %sp@(24),%a0
3e78: 1010                   moveb %a0@,%d0
3e7a: c01a                   andb %a2@+,%d0
3e7c: 8019                   orb %a1@+,%d0
3e7e: 10c0                   moveb %d0,%a0@+
3e80: 1010                   moveb %a0@,%d0
3e82: c01a                   andb %a2@+,%d0
3e84: 8019                   orb %a1@+,%d0
3e86: 10c0                   moveb %d0,%a0@+
3e88: 1010                   moveb %a0@,%d0
3e8a: c01a                   andb %a2@+,%d0
3e8c: 8019                   orb %a1@+,%d0
3e8e: 10c0                   moveb %d0,%a0@+
3e90: 5289                   addql #1,%a1
3e92: 528a                   addql #1,%a2
3e94: d0fc 003d              addaw #61,%a0
3e98: 1010                   moveb %a0@,%d0
3e9a: c01a                   andb %a2@+,%d0
3e9c: 8019                   orb %a1@+,%d0
3e9e: 10c0                   moveb %d0,%a0@+
3ea0: 1010                   moveb %a0@,%d0
3ea2: c01a                   andb %a2@+,%d0
3ea4: 8019                   orb %a1@+,%d0
3ea6: 10c0                   moveb %d0,%a0@+
3ea8: 1010                   moveb %a0@,%d0
3eaa: c01a                   andb %a2@+,%d0
3eac: 8019                   orb %a1@+,%d0
3eae: 10c0                   moveb %d0,%a0@+
3eb0: 5289                   addql #1,%a1
3eb2: 528a                   addql #1,%a2
3eb4: d0fc 003d              addaw #61,%a0
3eb8: 1010                   moveb %a0@,%d0
3eba: c01a                   andb %a2@+,%d0
3ebc: 8019                   orb %a1@+,%d0
3ebe: 10c0                   moveb %d0,%a0@+
3ec0: 1010                   moveb %a0@,%d0
3ec2: c01a                   andb %a2@+,%d0
3ec4: 8019                   orb %a1@+,%d0
3ec6: 10c0                   moveb %d0,%a0@+
3ec8: 1010                   moveb %a0@,%d0
3eca: c01a                   andb %a2@+,%d0
3ecc: 8019                   orb %a1@+,%d0
3ece: 10c0                   moveb %d0,%a0@+
3ed0: 5289                   addql #1,%a1
3ed2: 528a                   addql #1,%a2
3ed4: d0fc 003d              addaw #61,%a0
3ed8: 1010                   moveb %a0@,%d0
3eda: c01a                   andb %a2@+,%d0
3edc: 8019                   orb %a1@+,%d0
3ede: 10c0                   moveb %d0,%a0@+
3ee0: 1010                   moveb %a0@,%d0
3ee2: c01a                   andb %a2@+,%d0
3ee4: 8019                   orb %a1@+,%d0
3ee6: 10c0                   moveb %d0,%a0@+
3ee8: 1010                   moveb %a0@,%d0
3eea: c01a                   andb %a2@+,%d0
3eec: 8019                   orb %a1@+,%d0
3eee: 10c0                   moveb %d0,%a0@+
3ef0: 5289                   addql #1,%a1
3ef2: 528a                   addql #1,%a2
3ef4: d0fc 003d              addaw #61,%a0
3ef8: 1010                   moveb %a0@,%d0
3efa: c01a                   andb %a2@+,%d0
3efc: 8019                   orb %a1@+,%d0
3efe: 10c0                   moveb %d0,%a0@+
3f00: 1010                   moveb %a0@,%d0
3f02: c01a                   andb %a2@+,%d0
3f04: 8019                   orb %a1@+,%d0
3f06: 10c0                   moveb %d0,%a0@+
3f08: 1010                   moveb %a0@,%d0
3f0a: c01a                   andb %a2@+,%d0
3f0c: 8019                   orb %a1@+,%d0
3f0e: 10c0                   moveb %d0,%a0@+
3f10: 5289                   addql #1,%a1
3f12: 528a                   addql #1,%a2
3f14: d0fc 003d              addaw #61,%a0
3f18: 1010                   moveb %a0@,%d0
3f1a: c01a                   andb %a2@+,%d0
3f1c: 8019                   orb %a1@+,%d0
3f1e: 10c0                   moveb %d0,%a0@+
3f20: 1010                   moveb %a0@,%d0
3f22: c01a                   andb %a2@+,%d0
3f24: 8019                   orb %a1@+,%d0
3f26: 10c0                   moveb %d0,%a0@+
3f28: 1010                   moveb %a0@,%d0
3f2a: c01a                   andb %a2@+,%d0
3f2c: 8019                   orb %a1@+,%d0
3f2e: 10c0                   moveb %d0,%a0@+
3f30: 5289                   addql #1,%a1
3f32: 528a                   addql #1,%a2
3f34: d0fc 003d              addaw #61,%a0
3f38: 1010                   moveb %a0@,%d0
3f3a: c01a                   andb %a2@+,%d0
3f3c: 8019                   orb %a1@+,%d0
3f3e: 10c0                   moveb %d0,%a0@+
3f40: 1010                   moveb %a0@,%d0
3f42: c01a                   andb %a2@+,%d0
3f44: 8019                   orb %a1@+,%d0
3f46: 10c0                   moveb %d0,%a0@+
3f48: 1010                   moveb %a0@,%d0
3f4a: c01a                   andb %a2@+,%d0
3f4c: 8019                   orb %a1@+,%d0
3f4e: 10c0                   moveb %d0,%a0@+
3f50: 5289                   addql #1,%a1
3f52: 528a                   addql #1,%a2
3f54: d0fc 003d              addaw #61,%a0
3f58: 1010                   moveb %a0@,%d0
3f5a: c01a                   andb %a2@+,%d0
3f5c: 8019                   orb %a1@+,%d0
3f5e: 10c0                   moveb %d0,%a0@+
3f60: 1010                   moveb %a0@,%d0
3f62: c01a                   andb %a2@+,%d0
3f64: 8019                   orb %a1@+,%d0
3f66: 10c0                   moveb %d0,%a0@+
3f68: 1010                   moveb %a0@,%d0
3f6a: c01a                   andb %a2@+,%d0
3f6c: 8019                   orb %a1@+,%d0
3f6e: 10c0                   moveb %d0,%a0@+
3f70: 5289                   addql #1,%a1
3f72: 528a                   addql #1,%a2
3f74: d0fc 003d              addaw #61,%a0
3f78: 1010                   moveb %a0@,%d0
3f7a: c01a                   andb %a2@+,%d0
3f7c: 8019                   orb %a1@+,%d0
3f7e: 10c0                   moveb %d0,%a0@+
3f80: 1010                   moveb %a0@,%d0
3f82: c01a                   andb %a2@+,%d0
3f84: 8019                   orb %a1@+,%d0
3f86: 10c0                   moveb %d0,%a0@+
3f88: 1010                   moveb %a0@,%d0
3f8a: c01a                   andb %a2@+,%d0
3f8c: 8019                   orb %a1@+,%d0
3f8e: 10c0                   moveb %d0,%a0@+
3f90: 5289                   addql #1,%a1
3f92: 528a                   addql #1,%a2
3f94: d0fc 003d              addaw #61,%a0
3f98: 1010                   moveb %a0@,%d0
3f9a: c01a                   andb %a2@+,%d0
3f9c: 8019                   orb %a1@+,%d0
3f9e: 10c0                   moveb %d0,%a0@+
3fa0: 1010                   moveb %a0@,%d0
3fa2: c01a                   andb %a2@+,%d0
3fa4: 8019                   orb %a1@+,%d0
3fa6: 10c0                   moveb %d0,%a0@+
3fa8: 1010                   moveb %a0@,%d0
3faa: c01a                   andb %a2@+,%d0
3fac: 8019                   orb %a1@+,%d0
3fae: 10c0                   moveb %d0,%a0@+
3fb0: 5289                   addql #1,%a1
3fb2: 528a                   addql #1,%a2
3fb4: d0fc 003d              addaw #61,%a0
3fb8: 1010                   moveb %a0@,%d0
3fba: c01a                   andb %a2@+,%d0
3fbc: 8019                   orb %a1@+,%d0
3fbe: 10c0                   moveb %d0,%a0@+
3fc0: 1010                   moveb %a0@,%d0
3fc2: c01a                   andb %a2@+,%d0
3fc4: 8019                   orb %a1@+,%d0
3fc6: 10c0                   moveb %d0,%a0@+
3fc8: 1010                   moveb %a0@,%d0
3fca: c01a                   andb %a2@+,%d0
3fcc: 8019                   orb %a1@+,%d0
3fce: 10c0                   moveb %d0,%a0@+
3fd0: 5289                   addql #1,%a1
3fd2: 528a                   addql #1,%a2
3fd4: d0fc 003d              addaw #61,%a0
3fd8: 1010                   moveb %a0@,%d0
3fda: c01a                   andb %a2@+,%d0
3fdc: 8019                   orb %a1@+,%d0
3fde: 10c0                   moveb %d0,%a0@+
3fe0: 1010                   moveb %a0@,%d0
3fe2: c01a                   andb %a2@+,%d0
3fe4: 8019                   orb %a1@+,%d0
3fe6: 10c0                   moveb %d0,%a0@+
3fe8: 1010                   moveb %a0@,%d0
3fea: c01a                   andb %a2@+,%d0
3fec: 8019                   orb %a1@+,%d0
3fee: 10c0                   moveb %d0,%a0@+
3ff0: 5289                   addql #1,%a1
3ff2: 528a                   addql #1,%a2
3ff4: d0fc 003d              addaw #61,%a0
3ff8: 1010                   moveb %a0@,%d0
3ffa: c01a                   andb %a2@+,%d0
3ffc: 8019                   orb %a1@+,%d0
3ffe: 10c0                   moveb %d0,%a0@+
4000: 1010                   moveb %a0@,%d0
4002: c01a                   andb %a2@+,%d0
4004: 8019                   orb %a1@+,%d0
4006: 10c0                   moveb %d0,%a0@+
4008: 1010                   moveb %a0@,%d0
400a: c01a                   andb %a2@+,%d0
400c: 8019                   orb %a1@+,%d0
400e: 10c0                   moveb %d0,%a0@+
4010: 5289                   addql #1,%a1
4012: 528a                   addql #1,%a2
4014: d0fc 003d              addaw #61,%a0
4018: 1010                   moveb %a0@,%d0
401a: c01a                   andb %a2@+,%d0
401c: 8019                   orb %a1@+,%d0
401e: 10c0                   moveb %d0,%a0@+
4020: 1010                   moveb %a0@,%d0
4022: c01a                   andb %a2@+,%d0
4024: 8019                   orb %a1@+,%d0
4026: 10c0                   moveb %d0,%a0@+
4028: 1010                   moveb %a0@,%d0
402a: c01a                   andb %a2@+,%d0
402c: 8019                   orb %a1@+,%d0
402e: 10c0                   moveb %d0,%a0@+
4030: 5289                   addql #1,%a1
4032: 528a                   addql #1,%a2
4034: d0fc 003d              addaw #61,%a0
4038: 1010                   moveb %a0@,%d0
403a: c01a                   andb %a2@+,%d0
403c: 8019                   orb %a1@+,%d0
403e: 10c0                   moveb %d0,%a0@+
4040: 1010                   moveb %a0@,%d0
4042: c01a                   andb %a2@+,%d0
4044: 8019                   orb %a1@+,%d0
4046: 10c0                   moveb %d0,%a0@+
4048: 1010                   moveb %a0@,%d0
404a: c01a                   andb %a2@+,%d0
404c: 8019                   orb %a1@+,%d0
404e: 10c0                   moveb %d0,%a0@+
4050: 5289                   addql #1,%a1
4052: 528a                   addql #1,%a2
4054: d0fc 003d              addaw #61,%a0
4058: 1010                   moveb %a0@,%d0
405a: c01a                   andb %a2@+,%d0
405c: 8019                   orb %a1@+,%d0
405e: 10c0                   moveb %d0,%a0@+
4060: 1010                   moveb %a0@,%d0
4062: c01a                   andb %a2@+,%d0
4064: 8019                   orb %a1@+,%d0
4066: 10c0                   moveb %d0,%a0@+
4068: 1010                   moveb %a0@,%d0
406a: c01a                   andb %a2@+,%d0
406c: 8019                   orb %a1@+,%d0
406e: 10c0                   moveb %d0,%a0@+
4070: 5289                   addql #1,%a1
4072: 528a                   addql #1,%a2
4074: d0fc 003d              addaw #61,%a0
4078: 1010                   moveb %a0@,%d0
407a: c01a                   andb %a2@+,%d0
407c: 8019                   orb %a1@+,%d0
407e: 10c0                   moveb %d0,%a0@+
4080: 1010                   moveb %a0@,%d0
4082: c01a                   andb %a2@+,%d0
4084: 8019                   orb %a1@+,%d0
4086: 10c0                   moveb %d0,%a0@+
4088: 1010                   moveb %a0@,%d0
408a: c01a                   andb %a2@+,%d0
408c: 8019                   orb %a1@+,%d0
408e: 10c0                   moveb %d0,%a0@+
4090: 5289                   addql #1,%a1
4092: 528a                   addql #1,%a2
4094: d0fc 003d              addaw #61,%a0
4098: 1010                   moveb %a0@,%d0
409a: c01a                   andb %a2@+,%d0
409c: 8019                   orb %a1@+,%d0
409e: 10c0                   moveb %d0,%a0@+
40a0: 1010                   moveb %a0@,%d0
40a2: c01a                   andb %a2@+,%d0
40a4: 8019                   orb %a1@+,%d0
40a6: 10c0                   moveb %d0,%a0@+
40a8: 1010                   moveb %a0@,%d0
40aa: c01a                   andb %a2@+,%d0
40ac: 8019                   orb %a1@+,%d0
40ae: 10c0                   moveb %d0,%a0@+
40b0: 5289                   addql #1,%a1
40b2: 528a                   addql #1,%a2
40b4: d0fc 003d              addaw #61,%a0
40b8: 1010                   moveb %a0@,%d0
40ba: c01a                   andb %a2@+,%d0
40bc: 8019                   orb %a1@+,%d0
40be: 10c0                   moveb %d0,%a0@+
40c0: 1010                   moveb %a0@,%d0
40c2: c01a                   andb %a2@+,%d0
40c4: 8019                   orb %a1@+,%d0
40c6: 10c0                   moveb %d0,%a0@+
40c8: 1010                   moveb %a0@,%d0
40ca: c01a                   andb %a2@+,%d0
40cc: 8019                   orb %a1@+,%d0
40ce: 10c0                   moveb %d0,%a0@+
40d0: 5289                   addql #1,%a1
40d2: 528a                   addql #1,%a2
40d4: d0fc 003d              addaw #61,%a0
40d8: 1010                   moveb %a0@,%d0
40da: c01a                   andb %a2@+,%d0
40dc: 8019                   orb %a1@+,%d0
40de: 10c0                   moveb %d0,%a0@+
40e0: 1010                   moveb %a0@,%d0
40e2: c01a                   andb %a2@+,%d0
40e4: 8019                   orb %a1@+,%d0
40e6: 10c0                   moveb %d0,%a0@+
40e8: 1010                   moveb %a0@,%d0
40ea: c01a                   andb %a2@+,%d0
40ec: 8019                   orb %a1@+,%d0
40ee: 10c0                   moveb %d0,%a0@+
40f0: 5289                   addql #1,%a1
40f2: 528a                   addql #1,%a2
40f4: d0fc 003d              addaw #61,%a0
40f8: 1010                   moveb %a0@,%d0
40fa: c01a                   andb %a2@+,%d0
40fc: 8019                   orb %a1@+,%d0
40fe: 10c0                   moveb %d0,%a0@+
4100: 1010                   moveb %a0@,%d0
4102: c01a                   andb %a2@+,%d0
4104: 8019                   orb %a1@+,%d0
4106: 10c0                   moveb %d0,%a0@+
4108: 1010                   moveb %a0@,%d0
410a: c01a                   andb %a2@+,%d0
410c: 8019                   orb %a1@+,%d0
410e: 10c0                   moveb %d0,%a0@+
4110: 5289                   addql #1,%a1
4112: 528a                   addql #1,%a2
4114: d0fc 003d              addaw #61,%a0
4118: 1010                   moveb %a0@,%d0
411a: c01a                   andb %a2@+,%d0
411c: 8019                   orb %a1@+,%d0
411e: 10c0                   moveb %d0,%a0@+
4120: 1010                   moveb %a0@,%d0
4122: c01a                   andb %a2@+,%d0
4124: 8019                   orb %a1@+,%d0
4126: 10c0                   moveb %d0,%a0@+
4128: 1010                   moveb %a0@,%d0
412a: c01a                   andb %a2@+,%d0
412c: 8019                   orb %a1@+,%d0
412e: 10c0                   moveb %d0,%a0@+
4130: 5289                   addql #1,%a1
4132: 528a                   addql #1,%a2
4134: d0fc 003d              addaw #61,%a0
4138: 1010                   moveb %a0@,%d0
413a: c01a                   andb %a2@+,%d0
413c: 8019                   orb %a1@+,%d0
413e: 10c0                   moveb %d0,%a0@+
4140: 1010                   moveb %a0@,%d0
4142: c01a                   andb %a2@+,%d0
4144: 8019                   orb %a1@+,%d0
4146: 10c0                   moveb %d0,%a0@+
4148: 1010                   moveb %a0@,%d0
414a: c01a                   andb %a2@+,%d0
414c: 8019                   orb %a1@+,%d0
414e: 10c0                   moveb %d0,%a0@+
4150: 5289                   addql #1,%a1
4152: 528a                   addql #1,%a2
4154: d0fc 003d              addaw #61,%a0
4158: 1010                   moveb %a0@,%d0
415a: c01a                   andb %a2@+,%d0
415c: 8019                   orb %a1@+,%d0
415e: 10c0                   moveb %d0,%a0@+
4160: 1010                   moveb %a0@,%d0
4162: c01a                   andb %a2@+,%d0
4164: 8019                   orb %a1@+,%d0
4166: 10c0                   moveb %d0,%a0@+
4168: 1010                   moveb %a0@,%d0
416a: c01a                   andb %a2@+,%d0
416c: 8019                   orb %a1@+,%d0
416e: 10c0                   moveb %d0,%a0@+
4170: 5289                   addql #1,%a1
4172: 528a                   addql #1,%a2
4174: d0fc 003d              addaw #61,%a0
4178: 1010                   moveb %a0@,%d0
417a: c01a                   andb %a2@+,%d0
417c: 8019                   orb %a1@+,%d0
417e: 10c0                   moveb %d0,%a0@+
4180: 1010                   moveb %a0@,%d0
4182: c01a                   andb %a2@+,%d0
4184: 8019                   orb %a1@+,%d0
4186: 10c0                   moveb %d0,%a0@+
4188: 1010                   moveb %a0@,%d0
418a: c01a                   andb %a2@+,%d0
418c: 8019                   orb %a1@+,%d0
418e: 10c0                   moveb %d0,%a0@+
4190: 5289                   addql #1,%a1
4192: 528a                   addql #1,%a2
4194: d0fc 003d              addaw #61,%a0
4198: 1010                   moveb %a0@,%d0
419a: c01a                   andb %a2@+,%d0
419c: 8019                   orb %a1@+,%d0
419e: 10c0                   moveb %d0,%a0@+
41a0: 1010                   moveb %a0@,%d0
41a2: c01a                   andb %a2@+,%d0
41a4: 8019                   orb %a1@+,%d0
41a6: 10c0                   moveb %d0,%a0@+
41a8: 1010                   moveb %a0@,%d0
41aa: c01a                   andb %a2@+,%d0
41ac: 8019                   orb %a1@+,%d0
41ae: 10c0                   moveb %d0,%a0@+
41b0: 5289                   addql #1,%a1
41b2: 528a                   addql #1,%a2
41b4: d0fc 003d              addaw #61,%a0
41b8: 1010                   moveb %a0@,%d0
41ba: c01a                   andb %a2@+,%d0
41bc: 8019                   orb %a1@+,%d0
41be: 10c0                   moveb %d0,%a0@+
41c0: 1010                   moveb %a0@,%d0
41c2: c01a                   andb %a2@+,%d0
41c4: 8019                   orb %a1@+,%d0
41c6: 10c0                   moveb %d0,%a0@+
41c8: 1010                   moveb %a0@,%d0
41ca: c01a                   andb %a2@+,%d0
41cc: 8019                   orb %a1@+,%d0
41ce: 10c0                   moveb %d0,%a0@+
41d0: 5289                   addql #1,%a1
41d2: 528a                   addql #1,%a2
41d4: d0fc 003d              addaw #61,%a0
41d8: 1010                   moveb %a0@,%d0
41da: c01a                   andb %a2@+,%d0
41dc: 8019                   orb %a1@+,%d0
41de: 10c0                   moveb %d0,%a0@+
41e0: 1010                   moveb %a0@,%d0
41e2: c01a                   andb %a2@+,%d0
41e4: 8019                   orb %a1@+,%d0
41e6: 10c0                   moveb %d0,%a0@+
41e8: 1010                   moveb %a0@,%d0
41ea: c01a                   andb %a2@+,%d0
41ec: 8019                   orb %a1@+,%d0
41ee: 10c0                   moveb %d0,%a0@+
41f0: 5289                   addql #1,%a1
41f2: 528a                   addql #1,%a2
41f4: d0fc 003d              addaw #61,%a0
41f8: 1010                   moveb %a0@,%d0
41fa: c01a                   andb %a2@+,%d0
41fc: 8019                   orb %a1@+,%d0
41fe: 10c0                   moveb %d0,%a0@+
4200: 1010                   moveb %a0@,%d0
4202: c01a                   andb %a2@+,%d0
4204: 8019                   orb %a1@+,%d0
4206: 10c0                   moveb %d0,%a0@+
4208: 1010                   moveb %a0@,%d0
420a: c01a                   andb %a2@+,%d0
420c: 8019                   orb %a1@+,%d0
420e: 10c0                   moveb %d0,%a0@+
4210: 5289                   addql #1,%a1
4212: 528a                   addql #1,%a2
4214: d0fc 003d              addaw #61,%a0
4218: 1010                   moveb %a0@,%d0
421a: c01a                   andb %a2@+,%d0
421c: 8019                   orb %a1@+,%d0
421e: 10c0                   moveb %d0,%a0@+
4220: 1010                   moveb %a0@,%d0
4222: c01a                   andb %a2@+,%d0
4224: 8019                   orb %a1@+,%d0
4226: 10c0                   moveb %d0,%a0@+
4228: 1010                   moveb %a0@,%d0
422a: c01a                   andb %a2@+,%d0
422c: 8019                   orb %a1@+,%d0
422e: 10c0                   moveb %d0,%a0@+
4230: 5289                   addql #1,%a1
4232: 528a                   addql #1,%a2
4234: d0fc 003d              addaw #61,%a0
4238: 1010                   moveb %a0@,%d0
423a: c01a                   andb %a2@+,%d0
423c: 8019                   orb %a1@+,%d0
423e: 10c0                   moveb %d0,%a0@+
4240: 1010                   moveb %a0@,%d0
4242: c01a                   andb %a2@+,%d0
4244: 8019                   orb %a1@+,%d0
4246: 10c0                   moveb %d0,%a0@+
4248: 1010                   moveb %a0@,%d0
424a: c01a                   andb %a2@+,%d0
424c: 8019                   orb %a1@+,%d0
424e: 10c0                   moveb %d0,%a0@+
4250: 5289                   addql #1,%a1
4252: 528a                   addql #1,%a2
4254: d0fc 003d              addaw #61,%a0
4258: 1010                   moveb %a0@,%d0
425a: c01a                   andb %a2@+,%d0
425c: 8019                   orb %a1@+,%d0
425e: 10c0                   moveb %d0,%a0@+
4260: 1010                   moveb %a0@,%d0
4262: c01a                   andb %a2@+,%d0
4264: 8019                   orb %a1@+,%d0
4266: 10c0                   moveb %d0,%a0@+
4268: 1010                   moveb %a0@,%d0
426a: c01a                   andb %a2@+,%d0
426c: 8019                   orb %a1@+,%d0
426e: 10c0                   moveb %d0,%a0@+
4270: 5289                   addql #1,%a1
4272: 528a                   addql #1,%a2
4274: d0fc 003d              addaw #61,%a0
4278: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
427c: dffc 0000 000c         addal #12,%sp
4282: 6000 0d9c              braw 0x5020
4286: 0c40 005e              cmpiw #94,%d0
428a: 6600 0144              bnew 0x43d0
428e: 202d a1ce              movel %a5@(-24114),%d0
4292: 0680 0000 0027         addil #39,%d0
4298: 2f00                   movel %d0,%sp@-
429a: 202e 000c              movel %fp@(12),%d0
429e: 0680 0000 0060         addil #96,%d0
42a4: 2f00                   movel %d0,%sp@-
42a6: 202e 0008              movel %fp@(8),%d0
42aa: 0680 0000 0060         addil #96,%d0
42b0: 2f00                   movel %d0,%sp@-
42b2: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
42b6: 246f 0010              moveal %sp@(16),%a2
42ba: 226f 0014              moveal %sp@(20),%a1
42be: 206f 0018              moveal %sp@(24),%a0
42c2: 1010                   moveb %a0@,%d0
42c4: c01a                   andb %a2@+,%d0
42c6: 8019                   orb %a1@+,%d0
42c8: 10c0                   moveb %d0,%a0@+
42ca: 1010                   moveb %a0@,%d0
42cc: c01a                   andb %a2@+,%d0
42ce: 8019                   orb %a1@+,%d0
42d0: 10c0                   moveb %d0,%a0@+
42d2: 1010                   moveb %a0@,%d0
42d4: c01a                   andb %a2@+,%d0
42d6: 8019                   orb %a1@+,%d0
42d8: 10c0                   moveb %d0,%a0@+
42da: 5289                   addql #1,%a1
42dc: 528a                   addql #1,%a2
42de: d0fc 003d              addaw #61,%a0
42e2: 1010                   moveb %a0@,%d0
42e4: c01a                   andb %a2@+,%d0
42e6: 8019                   orb %a1@+,%d0
42e8: 10c0                   moveb %d0,%a0@+
42ea: 1010                   moveb %a0@,%d0
42ec: c01a                   andb %a2@+,%d0
42ee: 8019                   orb %a1@+,%d0
42f0: 10c0                   moveb %d0,%a0@+
42f2: 1010                   moveb %a0@,%d0
42f4: c01a                   andb %a2@+,%d0
42f6: 8019                   orb %a1@+,%d0
42f8: 10c0                   moveb %d0,%a0@+
42fa: 5289                   addql #1,%a1
42fc: 528a                   addql #1,%a2
42fe: d0fc 003d              addaw #61,%a0
4302: 1010                   moveb %a0@,%d0
4304: c01a                   andb %a2@+,%d0
4306: 8019                   orb %a1@+,%d0
4308: 10c0                   moveb %d0,%a0@+
430a: 1010                   moveb %a0@,%d0
430c: c01a                   andb %a2@+,%d0
430e: 8019                   orb %a1@+,%d0
4310: 10c0                   moveb %d0,%a0@+
4312: 1010                   moveb %a0@,%d0
4314: c01a                   andb %a2@+,%d0
4316: 8019                   orb %a1@+,%d0
4318: 10c0                   moveb %d0,%a0@+
431a: 5289                   addql #1,%a1
431c: 528a                   addql #1,%a2
431e: d0fc 003d              addaw #61,%a0
4322: 1010                   moveb %a0@,%d0
4324: c01a                   andb %a2@+,%d0
4326: 8019                   orb %a1@+,%d0
4328: 10c0                   moveb %d0,%a0@+
432a: 1010                   moveb %a0@,%d0
432c: c01a                   andb %a2@+,%d0
432e: 8019                   orb %a1@+,%d0
4330: 10c0                   moveb %d0,%a0@+
4332: 1010                   moveb %a0@,%d0
4334: c01a                   andb %a2@+,%d0
4336: 8019                   orb %a1@+,%d0
4338: 10c0                   moveb %d0,%a0@+
433a: 5289                   addql #1,%a1
433c: 528a                   addql #1,%a2
433e: d0fc 003d              addaw #61,%a0
4342: 1010                   moveb %a0@,%d0
4344: c01a                   andb %a2@+,%d0
4346: 8019                   orb %a1@+,%d0
4348: 10c0                   moveb %d0,%a0@+
434a: 1010                   moveb %a0@,%d0
434c: c01a                   andb %a2@+,%d0
434e: 8019                   orb %a1@+,%d0
4350: 10c0                   moveb %d0,%a0@+
4352: 1010                   moveb %a0@,%d0
4354: c01a                   andb %a2@+,%d0
4356: 8019                   orb %a1@+,%d0
4358: 10c0                   moveb %d0,%a0@+
435a: 5289                   addql #1,%a1
435c: 528a                   addql #1,%a2
435e: d0fc 003d              addaw #61,%a0
4362: 1010                   moveb %a0@,%d0
4364: c01a                   andb %a2@+,%d0
4366: 8019                   orb %a1@+,%d0
4368: 10c0                   moveb %d0,%a0@+
436a: 1010                   moveb %a0@,%d0
436c: c01a                   andb %a2@+,%d0
436e: 8019                   orb %a1@+,%d0
4370: 10c0                   moveb %d0,%a0@+
4372: 1010                   moveb %a0@,%d0
4374: c01a                   andb %a2@+,%d0
4376: 8019                   orb %a1@+,%d0
4378: 10c0                   moveb %d0,%a0@+
437a: 5289                   addql #1,%a1
437c: 528a                   addql #1,%a2
437e: d0fc 003d              addaw #61,%a0
4382: 1010                   moveb %a0@,%d0
4384: c01a                   andb %a2@+,%d0
4386: 8019                   orb %a1@+,%d0
4388: 10c0                   moveb %d0,%a0@+
438a: 1010                   moveb %a0@,%d0
438c: c01a                   andb %a2@+,%d0
438e: 8019                   orb %a1@+,%d0
4390: 10c0                   moveb %d0,%a0@+
4392: 1010                   moveb %a0@,%d0
4394: c01a                   andb %a2@+,%d0
4396: 8019                   orb %a1@+,%d0
4398: 10c0                   moveb %d0,%a0@+
439a: 5289                   addql #1,%a1
439c: 528a                   addql #1,%a2
439e: d0fc 003d              addaw #61,%a0
43a2: 1010                   moveb %a0@,%d0
43a4: c01a                   andb %a2@+,%d0
43a6: 8019                   orb %a1@+,%d0
43a8: 10c0                   moveb %d0,%a0@+
43aa: 1010                   moveb %a0@,%d0
43ac: c01a                   andb %a2@+,%d0
43ae: 8019                   orb %a1@+,%d0
43b0: 10c0                   moveb %d0,%a0@+
43b2: 1010                   moveb %a0@,%d0
43b4: c01a                   andb %a2@+,%d0
43b6: 8019                   orb %a1@+,%d0
43b8: 10c0                   moveb %d0,%a0@+
43ba: 5289                   addql #1,%a1
43bc: 528a                   addql #1,%a2
43be: d0fc 003d              addaw #61,%a0
43c2: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
43c6: dffc 0000 000c         addal #12,%sp
43cc: 6000 0c52              braw 0x5020
43d0: 0c40 005f              cmpiw #95,%d0
43d4: 6600 0244              bnew 0x461a
43d8: 202d a1ce              movel %a5@(-24114),%d0
43dc: 0680 0000 0027         addil #39,%d0
43e2: 2f00                   movel %d0,%sp@-
43e4: 202e 000c              movel %fp@(12),%d0
43e8: 0680 0000 0040         addil #64,%d0
43ee: 2f00                   movel %d0,%sp@-
43f0: 202e 0008              movel %fp@(8),%d0
43f4: 0680 0000 0040         addil #64,%d0
43fa: 2f00                   movel %d0,%sp@-
43fc: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
4400: 246f 0010              moveal %sp@(16),%a2
4404: 226f 0014              moveal %sp@(20),%a1
4408: 206f 0018              moveal %sp@(24),%a0
440c: 1010                   moveb %a0@,%d0
440e: c01a                   andb %a2@+,%d0
4410: 8019                   orb %a1@+,%d0
4412: 10c0                   moveb %d0,%a0@+
4414: 1010                   moveb %a0@,%d0
4416: c01a                   andb %a2@+,%d0
4418: 8019                   orb %a1@+,%d0
441a: 10c0                   moveb %d0,%a0@+
441c: 1010                   moveb %a0@,%d0
441e: c01a                   andb %a2@+,%d0
4420: 8019                   orb %a1@+,%d0
4422: 10c0                   moveb %d0,%a0@+
4424: 5289                   addql #1,%a1
4426: 528a                   addql #1,%a2
4428: d0fc 003d              addaw #61,%a0
442c: 1010                   moveb %a0@,%d0
442e: c01a                   andb %a2@+,%d0
4430: 8019                   orb %a1@+,%d0
4432: 10c0                   moveb %d0,%a0@+
4434: 1010                   moveb %a0@,%d0
4436: c01a                   andb %a2@+,%d0
4438: 8019                   orb %a1@+,%d0
443a: 10c0                   moveb %d0,%a0@+
443c: 1010                   moveb %a0@,%d0
443e: c01a                   andb %a2@+,%d0
4440: 8019                   orb %a1@+,%d0
4442: 10c0                   moveb %d0,%a0@+
4444: 5289                   addql #1,%a1
4446: 528a                   addql #1,%a2
4448: d0fc 003d              addaw #61,%a0
444c: 1010                   moveb %a0@,%d0
444e: c01a                   andb %a2@+,%d0
4450: 8019                   orb %a1@+,%d0
4452: 10c0                   moveb %d0,%a0@+
4454: 1010                   moveb %a0@,%d0
4456: c01a                   andb %a2@+,%d0
4458: 8019                   orb %a1@+,%d0
445a: 10c0                   moveb %d0,%a0@+
445c: 1010                   moveb %a0@,%d0
445e: c01a                   andb %a2@+,%d0
4460: 8019                   orb %a1@+,%d0
4462: 10c0                   moveb %d0,%a0@+
4464: 5289                   addql #1,%a1
4466: 528a                   addql #1,%a2
4468: d0fc 003d              addaw #61,%a0
446c: 1010                   moveb %a0@,%d0
446e: c01a                   andb %a2@+,%d0
4470: 8019                   orb %a1@+,%d0
4472: 10c0                   moveb %d0,%a0@+
4474: 1010                   moveb %a0@,%d0
4476: c01a                   andb %a2@+,%d0
4478: 8019                   orb %a1@+,%d0
447a: 10c0                   moveb %d0,%a0@+
447c: 1010                   moveb %a0@,%d0
447e: c01a                   andb %a2@+,%d0
4480: 8019                   orb %a1@+,%d0
4482: 10c0                   moveb %d0,%a0@+
4484: 5289                   addql #1,%a1
4486: 528a                   addql #1,%a2
4488: d0fc 003d              addaw #61,%a0
448c: 1010                   moveb %a0@,%d0
448e: c01a                   andb %a2@+,%d0
4490: 8019                   orb %a1@+,%d0
4492: 10c0                   moveb %d0,%a0@+
4494: 1010                   moveb %a0@,%d0
4496: c01a                   andb %a2@+,%d0
4498: 8019                   orb %a1@+,%d0
449a: 10c0                   moveb %d0,%a0@+
449c: 1010                   moveb %a0@,%d0
449e: c01a                   andb %a2@+,%d0
44a0: 8019                   orb %a1@+,%d0
44a2: 10c0                   moveb %d0,%a0@+
44a4: 5289                   addql #1,%a1
44a6: 528a                   addql #1,%a2
44a8: d0fc 003d              addaw #61,%a0
44ac: 1010                   moveb %a0@,%d0
44ae: c01a                   andb %a2@+,%d0
44b0: 8019                   orb %a1@+,%d0
44b2: 10c0                   moveb %d0,%a0@+
44b4: 1010                   moveb %a0@,%d0
44b6: c01a                   andb %a2@+,%d0
44b8: 8019                   orb %a1@+,%d0
44ba: 10c0                   moveb %d0,%a0@+
44bc: 1010                   moveb %a0@,%d0
44be: c01a                   andb %a2@+,%d0
44c0: 8019                   orb %a1@+,%d0
44c2: 10c0                   moveb %d0,%a0@+
44c4: 5289                   addql #1,%a1
44c6: 528a                   addql #1,%a2
44c8: d0fc 003d              addaw #61,%a0
44cc: 1010                   moveb %a0@,%d0
44ce: c01a                   andb %a2@+,%d0
44d0: 8019                   orb %a1@+,%d0
44d2: 10c0                   moveb %d0,%a0@+
44d4: 1010                   moveb %a0@,%d0
44d6: c01a                   andb %a2@+,%d0
44d8: 8019                   orb %a1@+,%d0
44da: 10c0                   moveb %d0,%a0@+
44dc: 1010                   moveb %a0@,%d0
44de: c01a                   andb %a2@+,%d0
44e0: 8019                   orb %a1@+,%d0
44e2: 10c0                   moveb %d0,%a0@+
44e4: 5289                   addql #1,%a1
44e6: 528a                   addql #1,%a2
44e8: d0fc 003d              addaw #61,%a0
44ec: 1010                   moveb %a0@,%d0
44ee: c01a                   andb %a2@+,%d0
44f0: 8019                   orb %a1@+,%d0
44f2: 10c0                   moveb %d0,%a0@+
44f4: 1010                   moveb %a0@,%d0
44f6: c01a                   andb %a2@+,%d0
44f8: 8019                   orb %a1@+,%d0
44fa: 10c0                   moveb %d0,%a0@+
44fc: 1010                   moveb %a0@,%d0
44fe: c01a                   andb %a2@+,%d0
4500: 8019                   orb %a1@+,%d0
4502: 10c0                   moveb %d0,%a0@+
4504: 5289                   addql #1,%a1
4506: 528a                   addql #1,%a2
4508: d0fc 003d              addaw #61,%a0
450c: 1010                   moveb %a0@,%d0
450e: c01a                   andb %a2@+,%d0
4510: 8019                   orb %a1@+,%d0
4512: 10c0                   moveb %d0,%a0@+
4514: 1010                   moveb %a0@,%d0
4516: c01a                   andb %a2@+,%d0
4518: 8019                   orb %a1@+,%d0
451a: 10c0                   moveb %d0,%a0@+
451c: 1010                   moveb %a0@,%d0
451e: c01a                   andb %a2@+,%d0
4520: 8019                   orb %a1@+,%d0
4522: 10c0                   moveb %d0,%a0@+
4524: 5289                   addql #1,%a1
4526: 528a                   addql #1,%a2
4528: d0fc 003d              addaw #61,%a0
452c: 1010                   moveb %a0@,%d0
452e: c01a                   andb %a2@+,%d0
4530: 8019                   orb %a1@+,%d0
4532: 10c0                   moveb %d0,%a0@+
4534: 1010                   moveb %a0@,%d0
4536: c01a                   andb %a2@+,%d0
4538: 8019                   orb %a1@+,%d0
453a: 10c0                   moveb %d0,%a0@+
453c: 1010                   moveb %a0@,%d0
453e: c01a                   andb %a2@+,%d0
4540: 8019                   orb %a1@+,%d0
4542: 10c0                   moveb %d0,%a0@+
4544: 5289                   addql #1,%a1
4546: 528a                   addql #1,%a2
4548: d0fc 003d              addaw #61,%a0
454c: 1010                   moveb %a0@,%d0
454e: c01a                   andb %a2@+,%d0
4550: 8019                   orb %a1@+,%d0
4552: 10c0                   moveb %d0,%a0@+
4554: 1010                   moveb %a0@,%d0
4556: c01a                   andb %a2@+,%d0
4558: 8019                   orb %a1@+,%d0
455a: 10c0                   moveb %d0,%a0@+
455c: 1010                   moveb %a0@,%d0
455e: c01a                   andb %a2@+,%d0
4560: 8019                   orb %a1@+,%d0
4562: 10c0                   moveb %d0,%a0@+
4564: 5289                   addql #1,%a1
4566: 528a                   addql #1,%a2
4568: d0fc 003d              addaw #61,%a0
456c: 1010                   moveb %a0@,%d0
456e: c01a                   andb %a2@+,%d0
4570: 8019                   orb %a1@+,%d0
4572: 10c0                   moveb %d0,%a0@+
4574: 1010                   moveb %a0@,%d0
4576: c01a                   andb %a2@+,%d0
4578: 8019                   orb %a1@+,%d0
457a: 10c0                   moveb %d0,%a0@+
457c: 1010                   moveb %a0@,%d0
457e: c01a                   andb %a2@+,%d0
4580: 8019                   orb %a1@+,%d0
4582: 10c0                   moveb %d0,%a0@+
4584: 5289                   addql #1,%a1
4586: 528a                   addql #1,%a2
4588: d0fc 003d              addaw #61,%a0
458c: 1010                   moveb %a0@,%d0
458e: c01a                   andb %a2@+,%d0
4590: 8019                   orb %a1@+,%d0
4592: 10c0                   moveb %d0,%a0@+
4594: 1010                   moveb %a0@,%d0
4596: c01a                   andb %a2@+,%d0
4598: 8019                   orb %a1@+,%d0
459a: 10c0                   moveb %d0,%a0@+
459c: 1010                   moveb %a0@,%d0
459e: c01a                   andb %a2@+,%d0
45a0: 8019                   orb %a1@+,%d0
45a2: 10c0                   moveb %d0,%a0@+
45a4: 5289                   addql #1,%a1
45a6: 528a                   addql #1,%a2
45a8: d0fc 003d              addaw #61,%a0
45ac: 1010                   moveb %a0@,%d0
45ae: c01a                   andb %a2@+,%d0
45b0: 8019                   orb %a1@+,%d0
45b2: 10c0                   moveb %d0,%a0@+
45b4: 1010                   moveb %a0@,%d0
45b6: c01a                   andb %a2@+,%d0
45b8: 8019                   orb %a1@+,%d0
45ba: 10c0                   moveb %d0,%a0@+
45bc: 1010                   moveb %a0@,%d0
45be: c01a                   andb %a2@+,%d0
45c0: 8019                   orb %a1@+,%d0
45c2: 10c0                   moveb %d0,%a0@+
45c4: 5289                   addql #1,%a1
45c6: 528a                   addql #1,%a2
45c8: d0fc 003d              addaw #61,%a0
45cc: 1010                   moveb %a0@,%d0
45ce: c01a                   andb %a2@+,%d0
45d0: 8019                   orb %a1@+,%d0
45d2: 10c0                   moveb %d0,%a0@+
45d4: 1010                   moveb %a0@,%d0
45d6: c01a                   andb %a2@+,%d0
45d8: 8019                   orb %a1@+,%d0
45da: 10c0                   moveb %d0,%a0@+
45dc: 1010                   moveb %a0@,%d0
45de: c01a                   andb %a2@+,%d0
45e0: 8019                   orb %a1@+,%d0
45e2: 10c0                   moveb %d0,%a0@+
45e4: 5289                   addql #1,%a1
45e6: 528a                   addql #1,%a2
45e8: d0fc 003d              addaw #61,%a0
45ec: 1010                   moveb %a0@,%d0
45ee: c01a                   andb %a2@+,%d0
45f0: 8019                   orb %a1@+,%d0
45f2: 10c0                   moveb %d0,%a0@+
45f4: 1010                   moveb %a0@,%d0
45f6: c01a                   andb %a2@+,%d0
45f8: 8019                   orb %a1@+,%d0
45fa: 10c0                   moveb %d0,%a0@+
45fc: 1010                   moveb %a0@,%d0
45fe: c01a                   andb %a2@+,%d0
4600: 8019                   orb %a1@+,%d0
4602: 10c0                   moveb %d0,%a0@+
4604: 5289                   addql #1,%a1
4606: 528a                   addql #1,%a2
4608: d0fc 003d              addaw #61,%a0
460c: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
4610: dffc 0000 000c         addal #12,%sp
4616: 6000 0a08              braw 0x5020
461a: 0c40 0000              cmpiw #0,%d0
461e: 6600 0344              bnew 0x4964
4622: 202d a1ce              movel %a5@(-24114),%d0
4626: 0680 0000 0027         addil #39,%d0
462c: 2f00                   movel %d0,%sp@-
462e: 202e 000c              movel %fp@(12),%d0
4632: 0680 0000 0020         addil #32,%d0
4638: 2f00                   movel %d0,%sp@-
463a: 202e 0008              movel %fp@(8),%d0
463e: 0680 0000 0020         addil #32,%d0
4644: 2f00                   movel %d0,%sp@-
4646: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
464a: 246f 0010              moveal %sp@(16),%a2
464e: 226f 0014              moveal %sp@(20),%a1
4652: 206f 0018              moveal %sp@(24),%a0
4656: 1010                   moveb %a0@,%d0
4658: c01a                   andb %a2@+,%d0
465a: 8019                   orb %a1@+,%d0
465c: 10c0                   moveb %d0,%a0@+
465e: 1010                   moveb %a0@,%d0
4660: c01a                   andb %a2@+,%d0
4662: 8019                   orb %a1@+,%d0
4664: 10c0                   moveb %d0,%a0@+
4666: 1010                   moveb %a0@,%d0
4668: c01a                   andb %a2@+,%d0
466a: 8019                   orb %a1@+,%d0
466c: 10c0                   moveb %d0,%a0@+
466e: 5289                   addql #1,%a1
4670: 528a                   addql #1,%a2
4672: d0fc 003d              addaw #61,%a0
4676: 1010                   moveb %a0@,%d0
4678: c01a                   andb %a2@+,%d0
467a: 8019                   orb %a1@+,%d0
467c: 10c0                   moveb %d0,%a0@+
467e: 1010                   moveb %a0@,%d0
4680: c01a                   andb %a2@+,%d0
4682: 8019                   orb %a1@+,%d0
4684: 10c0                   moveb %d0,%a0@+
4686: 1010                   moveb %a0@,%d0
4688: c01a                   andb %a2@+,%d0
468a: 8019                   orb %a1@+,%d0
468c: 10c0                   moveb %d0,%a0@+
468e: 5289                   addql #1,%a1
4690: 528a                   addql #1,%a2
4692: d0fc 003d              addaw #61,%a0
4696: 1010                   moveb %a0@,%d0
4698: c01a                   andb %a2@+,%d0
469a: 8019                   orb %a1@+,%d0
469c: 10c0                   moveb %d0,%a0@+
469e: 1010                   moveb %a0@,%d0
46a0: c01a                   andb %a2@+,%d0
46a2: 8019                   orb %a1@+,%d0
46a4: 10c0                   moveb %d0,%a0@+
46a6: 1010                   moveb %a0@,%d0
46a8: c01a                   andb %a2@+,%d0
46aa: 8019                   orb %a1@+,%d0
46ac: 10c0                   moveb %d0,%a0@+
46ae: 5289                   addql #1,%a1
46b0: 528a                   addql #1,%a2
46b2: d0fc 003d              addaw #61,%a0
46b6: 1010                   moveb %a0@,%d0
46b8: c01a                   andb %a2@+,%d0
46ba: 8019                   orb %a1@+,%d0
46bc: 10c0                   moveb %d0,%a0@+
46be: 1010                   moveb %a0@,%d0
46c0: c01a                   andb %a2@+,%d0
46c2: 8019                   orb %a1@+,%d0
46c4: 10c0                   moveb %d0,%a0@+
46c6: 1010                   moveb %a0@,%d0
46c8: c01a                   andb %a2@+,%d0
46ca: 8019                   orb %a1@+,%d0
46cc: 10c0                   moveb %d0,%a0@+
46ce: 5289                   addql #1,%a1
46d0: 528a                   addql #1,%a2
46d2: d0fc 003d              addaw #61,%a0
46d6: 1010                   moveb %a0@,%d0
46d8: c01a                   andb %a2@+,%d0
46da: 8019                   orb %a1@+,%d0
46dc: 10c0                   moveb %d0,%a0@+
46de: 1010                   moveb %a0@,%d0
46e0: c01a                   andb %a2@+,%d0
46e2: 8019                   orb %a1@+,%d0
46e4: 10c0                   moveb %d0,%a0@+
46e6: 1010                   moveb %a0@,%d0
46e8: c01a                   andb %a2@+,%d0
46ea: 8019                   orb %a1@+,%d0
46ec: 10c0                   moveb %d0,%a0@+
46ee: 5289                   addql #1,%a1
46f0: 528a                   addql #1,%a2
46f2: d0fc 003d              addaw #61,%a0
46f6: 1010                   moveb %a0@,%d0
46f8: c01a                   andb %a2@+,%d0
46fa: 8019                   orb %a1@+,%d0
46fc: 10c0                   moveb %d0,%a0@+
46fe: 1010                   moveb %a0@,%d0
4700: c01a                   andb %a2@+,%d0
4702: 8019                   orb %a1@+,%d0
4704: 10c0                   moveb %d0,%a0@+
4706: 1010                   moveb %a0@,%d0
4708: c01a                   andb %a2@+,%d0
470a: 8019                   orb %a1@+,%d0
470c: 10c0                   moveb %d0,%a0@+
470e: 5289                   addql #1,%a1
4710: 528a                   addql #1,%a2
4712: d0fc 003d              addaw #61,%a0
4716: 1010                   moveb %a0@,%d0
4718: c01a                   andb %a2@+,%d0
471a: 8019                   orb %a1@+,%d0
471c: 10c0                   moveb %d0,%a0@+
471e: 1010                   moveb %a0@,%d0
4720: c01a                   andb %a2@+,%d0
4722: 8019                   orb %a1@+,%d0
4724: 10c0                   moveb %d0,%a0@+
4726: 1010                   moveb %a0@,%d0
4728: c01a                   andb %a2@+,%d0
472a: 8019                   orb %a1@+,%d0
472c: 10c0                   moveb %d0,%a0@+
472e: 5289                   addql #1,%a1
4730: 528a                   addql #1,%a2
4732: d0fc 003d              addaw #61,%a0
4736: 1010                   moveb %a0@,%d0
4738: c01a                   andb %a2@+,%d0
473a: 8019                   orb %a1@+,%d0
473c: 10c0                   moveb %d0,%a0@+
473e: 1010                   moveb %a0@,%d0
4740: c01a                   andb %a2@+,%d0
4742: 8019                   orb %a1@+,%d0
4744: 10c0                   moveb %d0,%a0@+
4746: 1010                   moveb %a0@,%d0
4748: c01a                   andb %a2@+,%d0
474a: 8019                   orb %a1@+,%d0
474c: 10c0                   moveb %d0,%a0@+
474e: 5289                   addql #1,%a1
4750: 528a                   addql #1,%a2
4752: d0fc 003d              addaw #61,%a0
4756: 1010                   moveb %a0@,%d0
4758: c01a                   andb %a2@+,%d0
475a: 8019                   orb %a1@+,%d0
475c: 10c0                   moveb %d0,%a0@+
475e: 1010                   moveb %a0@,%d0
4760: c01a                   andb %a2@+,%d0
4762: 8019                   orb %a1@+,%d0
4764: 10c0                   moveb %d0,%a0@+
4766: 1010                   moveb %a0@,%d0
4768: c01a                   andb %a2@+,%d0
476a: 8019                   orb %a1@+,%d0
476c: 10c0                   moveb %d0,%a0@+
476e: 5289                   addql #1,%a1
4770: 528a                   addql #1,%a2
4772: d0fc 003d              addaw #61,%a0
4776: 1010                   moveb %a0@,%d0
4778: c01a                   andb %a2@+,%d0
477a: 8019                   orb %a1@+,%d0
477c: 10c0                   moveb %d0,%a0@+
477e: 1010                   moveb %a0@,%d0
4780: c01a                   andb %a2@+,%d0
4782: 8019                   orb %a1@+,%d0
4784: 10c0                   moveb %d0,%a0@+
4786: 1010                   moveb %a0@,%d0
4788: c01a                   andb %a2@+,%d0
478a: 8019                   orb %a1@+,%d0
478c: 10c0                   moveb %d0,%a0@+
478e: 5289                   addql #1,%a1
4790: 528a                   addql #1,%a2
4792: d0fc 003d              addaw #61,%a0
4796: 1010                   moveb %a0@,%d0
4798: c01a                   andb %a2@+,%d0
479a: 8019                   orb %a1@+,%d0
479c: 10c0                   moveb %d0,%a0@+
479e: 1010                   moveb %a0@,%d0
47a0: c01a                   andb %a2@+,%d0
47a2: 8019                   orb %a1@+,%d0
47a4: 10c0                   moveb %d0,%a0@+
47a6: 1010                   moveb %a0@,%d0
47a8: c01a                   andb %a2@+,%d0
47aa: 8019                   orb %a1@+,%d0
47ac: 10c0                   moveb %d0,%a0@+
47ae: 5289                   addql #1,%a1
47b0: 528a                   addql #1,%a2
47b2: d0fc 003d              addaw #61,%a0
47b6: 1010                   moveb %a0@,%d0
47b8: c01a                   andb %a2@+,%d0
47ba: 8019                   orb %a1@+,%d0
47bc: 10c0                   moveb %d0,%a0@+
47be: 1010                   moveb %a0@,%d0
47c0: c01a                   andb %a2@+,%d0
47c2: 8019                   orb %a1@+,%d0
47c4: 10c0                   moveb %d0,%a0@+
47c6: 1010                   moveb %a0@,%d0
47c8: c01a                   andb %a2@+,%d0
47ca: 8019                   orb %a1@+,%d0
47cc: 10c0                   moveb %d0,%a0@+
47ce: 5289                   addql #1,%a1
47d0: 528a                   addql #1,%a2
47d2: d0fc 003d              addaw #61,%a0
47d6: 1010                   moveb %a0@,%d0
47d8: c01a                   andb %a2@+,%d0
47da: 8019                   orb %a1@+,%d0
47dc: 10c0                   moveb %d0,%a0@+
47de: 1010                   moveb %a0@,%d0
47e0: c01a                   andb %a2@+,%d0
47e2: 8019                   orb %a1@+,%d0
47e4: 10c0                   moveb %d0,%a0@+
47e6: 1010                   moveb %a0@,%d0
47e8: c01a                   andb %a2@+,%d0
47ea: 8019                   orb %a1@+,%d0
47ec: 10c0                   moveb %d0,%a0@+
47ee: 5289                   addql #1,%a1
47f0: 528a                   addql #1,%a2
47f2: d0fc 003d              addaw #61,%a0
47f6: 1010                   moveb %a0@,%d0
47f8: c01a                   andb %a2@+,%d0
47fa: 8019                   orb %a1@+,%d0
47fc: 10c0                   moveb %d0,%a0@+
47fe: 1010                   moveb %a0@,%d0
4800: c01a                   andb %a2@+,%d0
4802: 8019                   orb %a1@+,%d0
4804: 10c0                   moveb %d0,%a0@+
4806: 1010                   moveb %a0@,%d0
4808: c01a                   andb %a2@+,%d0
480a: 8019                   orb %a1@+,%d0
480c: 10c0                   moveb %d0,%a0@+
480e: 5289                   addql #1,%a1
4810: 528a                   addql #1,%a2
4812: d0fc 003d              addaw #61,%a0
4816: 1010                   moveb %a0@,%d0
4818: c01a                   andb %a2@+,%d0
481a: 8019                   orb %a1@+,%d0
481c: 10c0                   moveb %d0,%a0@+
481e: 1010                   moveb %a0@,%d0
4820: c01a                   andb %a2@+,%d0
4822: 8019                   orb %a1@+,%d0
4824: 10c0                   moveb %d0,%a0@+
4826: 1010                   moveb %a0@,%d0
4828: c01a                   andb %a2@+,%d0
482a: 8019                   orb %a1@+,%d0
482c: 10c0                   moveb %d0,%a0@+
482e: 5289                   addql #1,%a1
4830: 528a                   addql #1,%a2
4832: d0fc 003d              addaw #61,%a0
4836: 1010                   moveb %a0@,%d0
4838: c01a                   andb %a2@+,%d0
483a: 8019                   orb %a1@+,%d0
483c: 10c0                   moveb %d0,%a0@+
483e: 1010                   moveb %a0@,%d0
4840: c01a                   andb %a2@+,%d0
4842: 8019                   orb %a1@+,%d0
4844: 10c0                   moveb %d0,%a0@+
4846: 1010                   moveb %a0@,%d0
4848: c01a                   andb %a2@+,%d0
484a: 8019                   orb %a1@+,%d0
484c: 10c0                   moveb %d0,%a0@+
484e: 5289                   addql #1,%a1
4850: 528a                   addql #1,%a2
4852: d0fc 003d              addaw #61,%a0
4856: 1010                   moveb %a0@,%d0
4858: c01a                   andb %a2@+,%d0
485a: 8019                   orb %a1@+,%d0
485c: 10c0                   moveb %d0,%a0@+
485e: 1010                   moveb %a0@,%d0
4860: c01a                   andb %a2@+,%d0
4862: 8019                   orb %a1@+,%d0
4864: 10c0                   moveb %d0,%a0@+
4866: 1010                   moveb %a0@,%d0
4868: c01a                   andb %a2@+,%d0
486a: 8019                   orb %a1@+,%d0
486c: 10c0                   moveb %d0,%a0@+
486e: 5289                   addql #1,%a1
4870: 528a                   addql #1,%a2
4872: d0fc 003d              addaw #61,%a0
4876: 1010                   moveb %a0@,%d0
4878: c01a                   andb %a2@+,%d0
487a: 8019                   orb %a1@+,%d0
487c: 10c0                   moveb %d0,%a0@+
487e: 1010                   moveb %a0@,%d0
4880: c01a                   andb %a2@+,%d0
4882: 8019                   orb %a1@+,%d0
4884: 10c0                   moveb %d0,%a0@+
4886: 1010                   moveb %a0@,%d0
4888: c01a                   andb %a2@+,%d0
488a: 8019                   orb %a1@+,%d0
488c: 10c0                   moveb %d0,%a0@+
488e: 5289                   addql #1,%a1
4890: 528a                   addql #1,%a2
4892: d0fc 003d              addaw #61,%a0
4896: 1010                   moveb %a0@,%d0
4898: c01a                   andb %a2@+,%d0
489a: 8019                   orb %a1@+,%d0
489c: 10c0                   moveb %d0,%a0@+
489e: 1010                   moveb %a0@,%d0
48a0: c01a                   andb %a2@+,%d0
48a2: 8019                   orb %a1@+,%d0
48a4: 10c0                   moveb %d0,%a0@+
48a6: 1010                   moveb %a0@,%d0
48a8: c01a                   andb %a2@+,%d0
48aa: 8019                   orb %a1@+,%d0
48ac: 10c0                   moveb %d0,%a0@+
48ae: 5289                   addql #1,%a1
48b0: 528a                   addql #1,%a2
48b2: d0fc 003d              addaw #61,%a0
48b6: 1010                   moveb %a0@,%d0
48b8: c01a                   andb %a2@+,%d0
48ba: 8019                   orb %a1@+,%d0
48bc: 10c0                   moveb %d0,%a0@+
48be: 1010                   moveb %a0@,%d0
48c0: c01a                   andb %a2@+,%d0
48c2: 8019                   orb %a1@+,%d0
48c4: 10c0                   moveb %d0,%a0@+
48c6: 1010                   moveb %a0@,%d0
48c8: c01a                   andb %a2@+,%d0
48ca: 8019                   orb %a1@+,%d0
48cc: 10c0                   moveb %d0,%a0@+
48ce: 5289                   addql #1,%a1
48d0: 528a                   addql #1,%a2
48d2: d0fc 003d              addaw #61,%a0
48d6: 1010                   moveb %a0@,%d0
48d8: c01a                   andb %a2@+,%d0
48da: 8019                   orb %a1@+,%d0
48dc: 10c0                   moveb %d0,%a0@+
48de: 1010                   moveb %a0@,%d0
48e0: c01a                   andb %a2@+,%d0
48e2: 8019                   orb %a1@+,%d0
48e4: 10c0                   moveb %d0,%a0@+
48e6: 1010                   moveb %a0@,%d0
48e8: c01a                   andb %a2@+,%d0
48ea: 8019                   orb %a1@+,%d0
48ec: 10c0                   moveb %d0,%a0@+
48ee: 5289                   addql #1,%a1
48f0: 528a                   addql #1,%a2
48f2: d0fc 003d              addaw #61,%a0
48f6: 1010                   moveb %a0@,%d0
48f8: c01a                   andb %a2@+,%d0
48fa: 8019                   orb %a1@+,%d0
48fc: 10c0                   moveb %d0,%a0@+
48fe: 1010                   moveb %a0@,%d0
4900: c01a                   andb %a2@+,%d0
4902: 8019                   orb %a1@+,%d0
4904: 10c0                   moveb %d0,%a0@+
4906: 1010                   moveb %a0@,%d0
4908: c01a                   andb %a2@+,%d0
490a: 8019                   orb %a1@+,%d0
490c: 10c0                   moveb %d0,%a0@+
490e: 5289                   addql #1,%a1
4910: 528a                   addql #1,%a2
4912: d0fc 003d              addaw #61,%a0
4916: 1010                   moveb %a0@,%d0
4918: c01a                   andb %a2@+,%d0
491a: 8019                   orb %a1@+,%d0
491c: 10c0                   moveb %d0,%a0@+
491e: 1010                   moveb %a0@,%d0
4920: c01a                   andb %a2@+,%d0
4922: 8019                   orb %a1@+,%d0
4924: 10c0                   moveb %d0,%a0@+
4926: 1010                   moveb %a0@,%d0
4928: c01a                   andb %a2@+,%d0
492a: 8019                   orb %a1@+,%d0
492c: 10c0                   moveb %d0,%a0@+
492e: 5289                   addql #1,%a1
4930: 528a                   addql #1,%a2
4932: d0fc 003d              addaw #61,%a0
4936: 1010                   moveb %a0@,%d0
4938: c01a                   andb %a2@+,%d0
493a: 8019                   orb %a1@+,%d0
493c: 10c0                   moveb %d0,%a0@+
493e: 1010                   moveb %a0@,%d0
4940: c01a                   andb %a2@+,%d0
4942: 8019                   orb %a1@+,%d0
4944: 10c0                   moveb %d0,%a0@+
4946: 1010                   moveb %a0@,%d0
4948: c01a                   andb %a2@+,%d0
494a: 8019                   orb %a1@+,%d0
494c: 10c0                   moveb %d0,%a0@+
494e: 5289                   addql #1,%a1
4950: 528a                   addql #1,%a2
4952: d0fc 003d              addaw #61,%a0
4956: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
495a: dffc 0000 000c         addal #12,%sp
4960: 6000 06be              braw 0x5020
4964: 0c40 0028              cmpiw #40,%d0
4968: 6600 033a              bnew 0x4ca4
496c: 202d a1ce              movel %a5@(-24114),%d0
4970: 0680 0000 4e00         addil #19968,%d0
4976: 0680 0000 0027         addil #39,%d0
497c: 2f00                   movel %d0,%sp@-
497e: 2f2e 000c              movel %fp@(12),%sp@-
4982: 2f2e 0008              movel %fp@(8),%sp@-
4986: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
498a: 246f 0010              moveal %sp@(16),%a2
498e: 226f 0014              moveal %sp@(20),%a1
4992: 206f 0018              moveal %sp@(24),%a0
4996: 1010                   moveb %a0@,%d0
4998: c01a                   andb %a2@+,%d0
499a: 8019                   orb %a1@+,%d0
499c: 10c0                   moveb %d0,%a0@+
499e: 1010                   moveb %a0@,%d0
49a0: c01a                   andb %a2@+,%d0
49a2: 8019                   orb %a1@+,%d0
49a4: 10c0                   moveb %d0,%a0@+
49a6: 1010                   moveb %a0@,%d0
49a8: c01a                   andb %a2@+,%d0
49aa: 8019                   orb %a1@+,%d0
49ac: 10c0                   moveb %d0,%a0@+
49ae: 5289                   addql #1,%a1
49b0: 528a                   addql #1,%a2
49b2: d0fc 003d              addaw #61,%a0
49b6: 1010                   moveb %a0@,%d0
49b8: c01a                   andb %a2@+,%d0
49ba: 8019                   orb %a1@+,%d0
49bc: 10c0                   moveb %d0,%a0@+
49be: 1010                   moveb %a0@,%d0
49c0: c01a                   andb %a2@+,%d0
49c2: 8019                   orb %a1@+,%d0
49c4: 10c0                   moveb %d0,%a0@+
49c6: 1010                   moveb %a0@,%d0
49c8: c01a                   andb %a2@+,%d0
49ca: 8019                   orb %a1@+,%d0
49cc: 10c0                   moveb %d0,%a0@+
49ce: 5289                   addql #1,%a1
49d0: 528a                   addql #1,%a2
49d2: d0fc 003d              addaw #61,%a0
49d6: 1010                   moveb %a0@,%d0
49d8: c01a                   andb %a2@+,%d0
49da: 8019                   orb %a1@+,%d0
49dc: 10c0                   moveb %d0,%a0@+
49de: 1010                   moveb %a0@,%d0
49e0: c01a                   andb %a2@+,%d0
49e2: 8019                   orb %a1@+,%d0
49e4: 10c0                   moveb %d0,%a0@+
49e6: 1010                   moveb %a0@,%d0
49e8: c01a                   andb %a2@+,%d0
49ea: 8019                   orb %a1@+,%d0
49ec: 10c0                   moveb %d0,%a0@+
49ee: 5289                   addql #1,%a1
49f0: 528a                   addql #1,%a2
49f2: d0fc 003d              addaw #61,%a0
49f6: 1010                   moveb %a0@,%d0
49f8: c01a                   andb %a2@+,%d0
49fa: 8019                   orb %a1@+,%d0
49fc: 10c0                   moveb %d0,%a0@+
49fe: 1010                   moveb %a0@,%d0
4a00: c01a                   andb %a2@+,%d0
4a02: 8019                   orb %a1@+,%d0
4a04: 10c0                   moveb %d0,%a0@+
4a06: 1010                   moveb %a0@,%d0
4a08: c01a                   andb %a2@+,%d0
4a0a: 8019                   orb %a1@+,%d0
4a0c: 10c0                   moveb %d0,%a0@+
4a0e: 5289                   addql #1,%a1
4a10: 528a                   addql #1,%a2
4a12: d0fc 003d              addaw #61,%a0
4a16: 1010                   moveb %a0@,%d0
4a18: c01a                   andb %a2@+,%d0
4a1a: 8019                   orb %a1@+,%d0
4a1c: 10c0                   moveb %d0,%a0@+
4a1e: 1010                   moveb %a0@,%d0
4a20: c01a                   andb %a2@+,%d0
4a22: 8019                   orb %a1@+,%d0
4a24: 10c0                   moveb %d0,%a0@+
4a26: 1010                   moveb %a0@,%d0
4a28: c01a                   andb %a2@+,%d0
4a2a: 8019                   orb %a1@+,%d0
4a2c: 10c0                   moveb %d0,%a0@+
4a2e: 5289                   addql #1,%a1
4a30: 528a                   addql #1,%a2
4a32: d0fc 003d              addaw #61,%a0
4a36: 1010                   moveb %a0@,%d0
4a38: c01a                   andb %a2@+,%d0
4a3a: 8019                   orb %a1@+,%d0
4a3c: 10c0                   moveb %d0,%a0@+
4a3e: 1010                   moveb %a0@,%d0
4a40: c01a                   andb %a2@+,%d0
4a42: 8019                   orb %a1@+,%d0
4a44: 10c0                   moveb %d0,%a0@+
4a46: 1010                   moveb %a0@,%d0
4a48: c01a                   andb %a2@+,%d0
4a4a: 8019                   orb %a1@+,%d0
4a4c: 10c0                   moveb %d0,%a0@+
4a4e: 5289                   addql #1,%a1
4a50: 528a                   addql #1,%a2
4a52: d0fc 003d              addaw #61,%a0
4a56: 1010                   moveb %a0@,%d0
4a58: c01a                   andb %a2@+,%d0
4a5a: 8019                   orb %a1@+,%d0
4a5c: 10c0                   moveb %d0,%a0@+
4a5e: 1010                   moveb %a0@,%d0
4a60: c01a                   andb %a2@+,%d0
4a62: 8019                   orb %a1@+,%d0
4a64: 10c0                   moveb %d0,%a0@+
4a66: 1010                   moveb %a0@,%d0
4a68: c01a                   andb %a2@+,%d0
4a6a: 8019                   orb %a1@+,%d0
4a6c: 10c0                   moveb %d0,%a0@+
4a6e: 5289                   addql #1,%a1
4a70: 528a                   addql #1,%a2
4a72: d0fc 003d              addaw #61,%a0
4a76: 1010                   moveb %a0@,%d0
4a78: c01a                   andb %a2@+,%d0
4a7a: 8019                   orb %a1@+,%d0
4a7c: 10c0                   moveb %d0,%a0@+
4a7e: 1010                   moveb %a0@,%d0
4a80: c01a                   andb %a2@+,%d0
4a82: 8019                   orb %a1@+,%d0
4a84: 10c0                   moveb %d0,%a0@+
4a86: 1010                   moveb %a0@,%d0
4a88: c01a                   andb %a2@+,%d0
4a8a: 8019                   orb %a1@+,%d0
4a8c: 10c0                   moveb %d0,%a0@+
4a8e: 5289                   addql #1,%a1
4a90: 528a                   addql #1,%a2
4a92: d0fc 003d              addaw #61,%a0
4a96: 1010                   moveb %a0@,%d0
4a98: c01a                   andb %a2@+,%d0
4a9a: 8019                   orb %a1@+,%d0
4a9c: 10c0                   moveb %d0,%a0@+
4a9e: 1010                   moveb %a0@,%d0
4aa0: c01a                   andb %a2@+,%d0
4aa2: 8019                   orb %a1@+,%d0
4aa4: 10c0                   moveb %d0,%a0@+
4aa6: 1010                   moveb %a0@,%d0
4aa8: c01a                   andb %a2@+,%d0
4aaa: 8019                   orb %a1@+,%d0
4aac: 10c0                   moveb %d0,%a0@+
4aae: 5289                   addql #1,%a1
4ab0: 528a                   addql #1,%a2
4ab2: d0fc 003d              addaw #61,%a0
4ab6: 1010                   moveb %a0@,%d0
4ab8: c01a                   andb %a2@+,%d0
4aba: 8019                   orb %a1@+,%d0
4abc: 10c0                   moveb %d0,%a0@+
4abe: 1010                   moveb %a0@,%d0
4ac0: c01a                   andb %a2@+,%d0
4ac2: 8019                   orb %a1@+,%d0
4ac4: 10c0                   moveb %d0,%a0@+
4ac6: 1010                   moveb %a0@,%d0
4ac8: c01a                   andb %a2@+,%d0
4aca: 8019                   orb %a1@+,%d0
4acc: 10c0                   moveb %d0,%a0@+
4ace: 5289                   addql #1,%a1
4ad0: 528a                   addql #1,%a2
4ad2: d0fc 003d              addaw #61,%a0
4ad6: 1010                   moveb %a0@,%d0
4ad8: c01a                   andb %a2@+,%d0
4ada: 8019                   orb %a1@+,%d0
4adc: 10c0                   moveb %d0,%a0@+
4ade: 1010                   moveb %a0@,%d0
4ae0: c01a                   andb %a2@+,%d0
4ae2: 8019                   orb %a1@+,%d0
4ae4: 10c0                   moveb %d0,%a0@+
4ae6: 1010                   moveb %a0@,%d0
4ae8: c01a                   andb %a2@+,%d0
4aea: 8019                   orb %a1@+,%d0
4aec: 10c0                   moveb %d0,%a0@+
4aee: 5289                   addql #1,%a1
4af0: 528a                   addql #1,%a2
4af2: d0fc 003d              addaw #61,%a0
4af6: 1010                   moveb %a0@,%d0
4af8: c01a                   andb %a2@+,%d0
4afa: 8019                   orb %a1@+,%d0
4afc: 10c0                   moveb %d0,%a0@+
4afe: 1010                   moveb %a0@,%d0
4b00: c01a                   andb %a2@+,%d0
4b02: 8019                   orb %a1@+,%d0
4b04: 10c0                   moveb %d0,%a0@+
4b06: 1010                   moveb %a0@,%d0
4b08: c01a                   andb %a2@+,%d0
4b0a: 8019                   orb %a1@+,%d0
4b0c: 10c0                   moveb %d0,%a0@+
4b0e: 5289                   addql #1,%a1
4b10: 528a                   addql #1,%a2
4b12: d0fc 003d              addaw #61,%a0
4b16: 1010                   moveb %a0@,%d0
4b18: c01a                   andb %a2@+,%d0
4b1a: 8019                   orb %a1@+,%d0
4b1c: 10c0                   moveb %d0,%a0@+
4b1e: 1010                   moveb %a0@,%d0
4b20: c01a                   andb %a2@+,%d0
4b22: 8019                   orb %a1@+,%d0
4b24: 10c0                   moveb %d0,%a0@+
4b26: 1010                   moveb %a0@,%d0
4b28: c01a                   andb %a2@+,%d0
4b2a: 8019                   orb %a1@+,%d0
4b2c: 10c0                   moveb %d0,%a0@+
4b2e: 5289                   addql #1,%a1
4b30: 528a                   addql #1,%a2
4b32: d0fc 003d              addaw #61,%a0
4b36: 1010                   moveb %a0@,%d0
4b38: c01a                   andb %a2@+,%d0
4b3a: 8019                   orb %a1@+,%d0
4b3c: 10c0                   moveb %d0,%a0@+
4b3e: 1010                   moveb %a0@,%d0
4b40: c01a                   andb %a2@+,%d0
4b42: 8019                   orb %a1@+,%d0
4b44: 10c0                   moveb %d0,%a0@+
4b46: 1010                   moveb %a0@,%d0
4b48: c01a                   andb %a2@+,%d0
4b4a: 8019                   orb %a1@+,%d0
4b4c: 10c0                   moveb %d0,%a0@+
4b4e: 5289                   addql #1,%a1
4b50: 528a                   addql #1,%a2
4b52: d0fc 003d              addaw #61,%a0
4b56: 1010                   moveb %a0@,%d0
4b58: c01a                   andb %a2@+,%d0
4b5a: 8019                   orb %a1@+,%d0
4b5c: 10c0                   moveb %d0,%a0@+
4b5e: 1010                   moveb %a0@,%d0
4b60: c01a                   andb %a2@+,%d0
4b62: 8019                   orb %a1@+,%d0
4b64: 10c0                   moveb %d0,%a0@+
4b66: 1010                   moveb %a0@,%d0
4b68: c01a                   andb %a2@+,%d0
4b6a: 8019                   orb %a1@+,%d0
4b6c: 10c0                   moveb %d0,%a0@+
4b6e: 5289                   addql #1,%a1
4b70: 528a                   addql #1,%a2
4b72: d0fc 003d              addaw #61,%a0
4b76: 1010                   moveb %a0@,%d0
4b78: c01a                   andb %a2@+,%d0
4b7a: 8019                   orb %a1@+,%d0
4b7c: 10c0                   moveb %d0,%a0@+
4b7e: 1010                   moveb %a0@,%d0
4b80: c01a                   andb %a2@+,%d0
4b82: 8019                   orb %a1@+,%d0
4b84: 10c0                   moveb %d0,%a0@+
4b86: 1010                   moveb %a0@,%d0
4b88: c01a                   andb %a2@+,%d0
4b8a: 8019                   orb %a1@+,%d0
4b8c: 10c0                   moveb %d0,%a0@+
4b8e: 5289                   addql #1,%a1
4b90: 528a                   addql #1,%a2
4b92: d0fc 003d              addaw #61,%a0
4b96: 1010                   moveb %a0@,%d0
4b98: c01a                   andb %a2@+,%d0
4b9a: 8019                   orb %a1@+,%d0
4b9c: 10c0                   moveb %d0,%a0@+
4b9e: 1010                   moveb %a0@,%d0
4ba0: c01a                   andb %a2@+,%d0
4ba2: 8019                   orb %a1@+,%d0
4ba4: 10c0                   moveb %d0,%a0@+
4ba6: 1010                   moveb %a0@,%d0
4ba8: c01a                   andb %a2@+,%d0
4baa: 8019                   orb %a1@+,%d0
4bac: 10c0                   moveb %d0,%a0@+
4bae: 5289                   addql #1,%a1
4bb0: 528a                   addql #1,%a2
4bb2: d0fc 003d              addaw #61,%a0
4bb6: 1010                   moveb %a0@,%d0
4bb8: c01a                   andb %a2@+,%d0
4bba: 8019                   orb %a1@+,%d0
4bbc: 10c0                   moveb %d0,%a0@+
4bbe: 1010                   moveb %a0@,%d0
4bc0: c01a                   andb %a2@+,%d0
4bc2: 8019                   orb %a1@+,%d0
4bc4: 10c0                   moveb %d0,%a0@+
4bc6: 1010                   moveb %a0@,%d0
4bc8: c01a                   andb %a2@+,%d0
4bca: 8019                   orb %a1@+,%d0
4bcc: 10c0                   moveb %d0,%a0@+
4bce: 5289                   addql #1,%a1
4bd0: 528a                   addql #1,%a2
4bd2: d0fc 003d              addaw #61,%a0
4bd6: 1010                   moveb %a0@,%d0
4bd8: c01a                   andb %a2@+,%d0
4bda: 8019                   orb %a1@+,%d0
4bdc: 10c0                   moveb %d0,%a0@+
4bde: 1010                   moveb %a0@,%d0
4be0: c01a                   andb %a2@+,%d0
4be2: 8019                   orb %a1@+,%d0
4be4: 10c0                   moveb %d0,%a0@+
4be6: 1010                   moveb %a0@,%d0
4be8: c01a                   andb %a2@+,%d0
4bea: 8019                   orb %a1@+,%d0
4bec: 10c0                   moveb %d0,%a0@+
4bee: 5289                   addql #1,%a1
4bf0: 528a                   addql #1,%a2
4bf2: d0fc 003d              addaw #61,%a0
4bf6: 1010                   moveb %a0@,%d0
4bf8: c01a                   andb %a2@+,%d0
4bfa: 8019                   orb %a1@+,%d0
4bfc: 10c0                   moveb %d0,%a0@+
4bfe: 1010                   moveb %a0@,%d0
4c00: c01a                   andb %a2@+,%d0
4c02: 8019                   orb %a1@+,%d0
4c04: 10c0                   moveb %d0,%a0@+
4c06: 1010                   moveb %a0@,%d0
4c08: c01a                   andb %a2@+,%d0
4c0a: 8019                   orb %a1@+,%d0
4c0c: 10c0                   moveb %d0,%a0@+
4c0e: 5289                   addql #1,%a1
4c10: 528a                   addql #1,%a2
4c12: d0fc 003d              addaw #61,%a0
4c16: 1010                   moveb %a0@,%d0
4c18: c01a                   andb %a2@+,%d0
4c1a: 8019                   orb %a1@+,%d0
4c1c: 10c0                   moveb %d0,%a0@+
4c1e: 1010                   moveb %a0@,%d0
4c20: c01a                   andb %a2@+,%d0
4c22: 8019                   orb %a1@+,%d0
4c24: 10c0                   moveb %d0,%a0@+
4c26: 1010                   moveb %a0@,%d0
4c28: c01a                   andb %a2@+,%d0
4c2a: 8019                   orb %a1@+,%d0
4c2c: 10c0                   moveb %d0,%a0@+
4c2e: 5289                   addql #1,%a1
4c30: 528a                   addql #1,%a2
4c32: d0fc 003d              addaw #61,%a0
4c36: 1010                   moveb %a0@,%d0
4c38: c01a                   andb %a2@+,%d0
4c3a: 8019                   orb %a1@+,%d0
4c3c: 10c0                   moveb %d0,%a0@+
4c3e: 1010                   moveb %a0@,%d0
4c40: c01a                   andb %a2@+,%d0
4c42: 8019                   orb %a1@+,%d0
4c44: 10c0                   moveb %d0,%a0@+
4c46: 1010                   moveb %a0@,%d0
4c48: c01a                   andb %a2@+,%d0
4c4a: 8019                   orb %a1@+,%d0
4c4c: 10c0                   moveb %d0,%a0@+
4c4e: 5289                   addql #1,%a1
4c50: 528a                   addql #1,%a2
4c52: d0fc 003d              addaw #61,%a0
4c56: 1010                   moveb %a0@,%d0
4c58: c01a                   andb %a2@+,%d0
4c5a: 8019                   orb %a1@+,%d0
4c5c: 10c0                   moveb %d0,%a0@+
4c5e: 1010                   moveb %a0@,%d0
4c60: c01a                   andb %a2@+,%d0
4c62: 8019                   orb %a1@+,%d0
4c64: 10c0                   moveb %d0,%a0@+
4c66: 1010                   moveb %a0@,%d0
4c68: c01a                   andb %a2@+,%d0
4c6a: 8019                   orb %a1@+,%d0
4c6c: 10c0                   moveb %d0,%a0@+
4c6e: 5289                   addql #1,%a1
4c70: 528a                   addql #1,%a2
4c72: d0fc 003d              addaw #61,%a0
4c76: 1010                   moveb %a0@,%d0
4c78: c01a                   andb %a2@+,%d0
4c7a: 8019                   orb %a1@+,%d0
4c7c: 10c0                   moveb %d0,%a0@+
4c7e: 1010                   moveb %a0@,%d0
4c80: c01a                   andb %a2@+,%d0
4c82: 8019                   orb %a1@+,%d0
4c84: 10c0                   moveb %d0,%a0@+
4c86: 1010                   moveb %a0@,%d0
4c88: c01a                   andb %a2@+,%d0
4c8a: 8019                   orb %a1@+,%d0
4c8c: 10c0                   moveb %d0,%a0@+
4c8e: 5289                   addql #1,%a1
4c90: 528a                   addql #1,%a2
4c92: d0fc 003d              addaw #61,%a0
4c96: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
4c9a: dffc 0000 000c         addal #12,%sp
4ca0: 6000 037e              braw 0x5020
4ca4: 0c40 0029              cmpiw #41,%d0
4ca8: 6600 023a              bnew 0x4ee4
4cac: 202d a1ce              movel %a5@(-24114),%d0
4cb0: 0680 0000 5000         addil #20480,%d0
4cb6: 0680 0000 0027         addil #39,%d0
4cbc: 2f00                   movel %d0,%sp@-
4cbe: 2f2e 000c              movel %fp@(12),%sp@-
4cc2: 2f2e 0008              movel %fp@(8),%sp@-
4cc6: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
4cca: 246f 0010              moveal %sp@(16),%a2
4cce: 226f 0014              moveal %sp@(20),%a1
4cd2: 206f 0018              moveal %sp@(24),%a0
4cd6: 1010                   moveb %a0@,%d0
4cd8: c01a                   andb %a2@+,%d0
4cda: 8019                   orb %a1@+,%d0
4cdc: 10c0                   moveb %d0,%a0@+
4cde: 1010                   moveb %a0@,%d0
4ce0: c01a                   andb %a2@+,%d0
4ce2: 8019                   orb %a1@+,%d0
4ce4: 10c0                   moveb %d0,%a0@+
4ce6: 1010                   moveb %a0@,%d0
4ce8: c01a                   andb %a2@+,%d0
4cea: 8019                   orb %a1@+,%d0
4cec: 10c0                   moveb %d0,%a0@+
4cee: 5289                   addql #1,%a1
4cf0: 528a                   addql #1,%a2
4cf2: d0fc 003d              addaw #61,%a0
4cf6: 1010                   moveb %a0@,%d0
4cf8: c01a                   andb %a2@+,%d0
4cfa: 8019                   orb %a1@+,%d0
4cfc: 10c0                   moveb %d0,%a0@+
4cfe: 1010                   moveb %a0@,%d0
4d00: c01a                   andb %a2@+,%d0
4d02: 8019                   orb %a1@+,%d0
4d04: 10c0                   moveb %d0,%a0@+
4d06: 1010                   moveb %a0@,%d0
4d08: c01a                   andb %a2@+,%d0
4d0a: 8019                   orb %a1@+,%d0
4d0c: 10c0                   moveb %d0,%a0@+
4d0e: 5289                   addql #1,%a1
4d10: 528a                   addql #1,%a2
4d12: d0fc 003d              addaw #61,%a0
4d16: 1010                   moveb %a0@,%d0
4d18: c01a                   andb %a2@+,%d0
4d1a: 8019                   orb %a1@+,%d0
4d1c: 10c0                   moveb %d0,%a0@+
4d1e: 1010                   moveb %a0@,%d0
4d20: c01a                   andb %a2@+,%d0
4d22: 8019                   orb %a1@+,%d0
4d24: 10c0                   moveb %d0,%a0@+
4d26: 1010                   moveb %a0@,%d0
4d28: c01a                   andb %a2@+,%d0
4d2a: 8019                   orb %a1@+,%d0
4d2c: 10c0                   moveb %d0,%a0@+
4d2e: 5289                   addql #1,%a1
4d30: 528a                   addql #1,%a2
4d32: d0fc 003d              addaw #61,%a0
4d36: 1010                   moveb %a0@,%d0
4d38: c01a                   andb %a2@+,%d0
4d3a: 8019                   orb %a1@+,%d0
4d3c: 10c0                   moveb %d0,%a0@+
4d3e: 1010                   moveb %a0@,%d0
4d40: c01a                   andb %a2@+,%d0
4d42: 8019                   orb %a1@+,%d0
4d44: 10c0                   moveb %d0,%a0@+
4d46: 1010                   moveb %a0@,%d0
4d48: c01a                   andb %a2@+,%d0
4d4a: 8019                   orb %a1@+,%d0
4d4c: 10c0                   moveb %d0,%a0@+
4d4e: 5289                   addql #1,%a1
4d50: 528a                   addql #1,%a2
4d52: d0fc 003d              addaw #61,%a0
4d56: 1010                   moveb %a0@,%d0
4d58: c01a                   andb %a2@+,%d0
4d5a: 8019                   orb %a1@+,%d0
4d5c: 10c0                   moveb %d0,%a0@+
4d5e: 1010                   moveb %a0@,%d0
4d60: c01a                   andb %a2@+,%d0
4d62: 8019                   orb %a1@+,%d0
4d64: 10c0                   moveb %d0,%a0@+
4d66: 1010                   moveb %a0@,%d0
4d68: c01a                   andb %a2@+,%d0
4d6a: 8019                   orb %a1@+,%d0
4d6c: 10c0                   moveb %d0,%a0@+
4d6e: 5289                   addql #1,%a1
4d70: 528a                   addql #1,%a2
4d72: d0fc 003d              addaw #61,%a0
4d76: 1010                   moveb %a0@,%d0
4d78: c01a                   andb %a2@+,%d0
4d7a: 8019                   orb %a1@+,%d0
4d7c: 10c0                   moveb %d0,%a0@+
4d7e: 1010                   moveb %a0@,%d0
4d80: c01a                   andb %a2@+,%d0
4d82: 8019                   orb %a1@+,%d0
4d84: 10c0                   moveb %d0,%a0@+
4d86: 1010                   moveb %a0@,%d0
4d88: c01a                   andb %a2@+,%d0
4d8a: 8019                   orb %a1@+,%d0
4d8c: 10c0                   moveb %d0,%a0@+
4d8e: 5289                   addql #1,%a1
4d90: 528a                   addql #1,%a2
4d92: d0fc 003d              addaw #61,%a0
4d96: 1010                   moveb %a0@,%d0
4d98: c01a                   andb %a2@+,%d0
4d9a: 8019                   orb %a1@+,%d0
4d9c: 10c0                   moveb %d0,%a0@+
4d9e: 1010                   moveb %a0@,%d0
4da0: c01a                   andb %a2@+,%d0
4da2: 8019                   orb %a1@+,%d0
4da4: 10c0                   moveb %d0,%a0@+
4da6: 1010                   moveb %a0@,%d0
4da8: c01a                   andb %a2@+,%d0
4daa: 8019                   orb %a1@+,%d0
4dac: 10c0                   moveb %d0,%a0@+
4dae: 5289                   addql #1,%a1
4db0: 528a                   addql #1,%a2
4db2: d0fc 003d              addaw #61,%a0
4db6: 1010                   moveb %a0@,%d0
4db8: c01a                   andb %a2@+,%d0
4dba: 8019                   orb %a1@+,%d0
4dbc: 10c0                   moveb %d0,%a0@+
4dbe: 1010                   moveb %a0@,%d0
4dc0: c01a                   andb %a2@+,%d0
4dc2: 8019                   orb %a1@+,%d0
4dc4: 10c0                   moveb %d0,%a0@+
4dc6: 1010                   moveb %a0@,%d0
4dc8: c01a                   andb %a2@+,%d0
4dca: 8019                   orb %a1@+,%d0
4dcc: 10c0                   moveb %d0,%a0@+
4dce: 5289                   addql #1,%a1
4dd0: 528a                   addql #1,%a2
4dd2: d0fc 003d              addaw #61,%a0
4dd6: 1010                   moveb %a0@,%d0
4dd8: c01a                   andb %a2@+,%d0
4dda: 8019                   orb %a1@+,%d0
4ddc: 10c0                   moveb %d0,%a0@+
4dde: 1010                   moveb %a0@,%d0
4de0: c01a                   andb %a2@+,%d0
4de2: 8019                   orb %a1@+,%d0
4de4: 10c0                   moveb %d0,%a0@+
4de6: 1010                   moveb %a0@,%d0
4de8: c01a                   andb %a2@+,%d0
4dea: 8019                   orb %a1@+,%d0
4dec: 10c0                   moveb %d0,%a0@+
4dee: 5289                   addql #1,%a1
4df0: 528a                   addql #1,%a2
4df2: d0fc 003d              addaw #61,%a0
4df6: 1010                   moveb %a0@,%d0
4df8: c01a                   andb %a2@+,%d0
4dfa: 8019                   orb %a1@+,%d0
4dfc: 10c0                   moveb %d0,%a0@+
4dfe: 1010                   moveb %a0@,%d0
4e00: c01a                   andb %a2@+,%d0
4e02: 8019                   orb %a1@+,%d0
4e04: 10c0                   moveb %d0,%a0@+
4e06: 1010                   moveb %a0@,%d0
4e08: c01a                   andb %a2@+,%d0
4e0a: 8019                   orb %a1@+,%d0
4e0c: 10c0                   moveb %d0,%a0@+
4e0e: 5289                   addql #1,%a1
4e10: 528a                   addql #1,%a2
4e12: d0fc 003d              addaw #61,%a0
4e16: 1010                   moveb %a0@,%d0
4e18: c01a                   andb %a2@+,%d0
4e1a: 8019                   orb %a1@+,%d0
4e1c: 10c0                   moveb %d0,%a0@+
4e1e: 1010                   moveb %a0@,%d0
4e20: c01a                   andb %a2@+,%d0
4e22: 8019                   orb %a1@+,%d0
4e24: 10c0                   moveb %d0,%a0@+
4e26: 1010                   moveb %a0@,%d0
4e28: c01a                   andb %a2@+,%d0
4e2a: 8019                   orb %a1@+,%d0
4e2c: 10c0                   moveb %d0,%a0@+
4e2e: 5289                   addql #1,%a1
4e30: 528a                   addql #1,%a2
4e32: d0fc 003d              addaw #61,%a0
4e36: 1010                   moveb %a0@,%d0
4e38: c01a                   andb %a2@+,%d0
4e3a: 8019                   orb %a1@+,%d0
4e3c: 10c0                   moveb %d0,%a0@+
4e3e: 1010                   moveb %a0@,%d0
4e40: c01a                   andb %a2@+,%d0
4e42: 8019                   orb %a1@+,%d0
4e44: 10c0                   moveb %d0,%a0@+
4e46: 1010                   moveb %a0@,%d0
4e48: c01a                   andb %a2@+,%d0
4e4a: 8019                   orb %a1@+,%d0
4e4c: 10c0                   moveb %d0,%a0@+
4e4e: 5289                   addql #1,%a1
4e50: 528a                   addql #1,%a2
4e52: d0fc 003d              addaw #61,%a0
4e56: 1010                   moveb %a0@,%d0
4e58: c01a                   andb %a2@+,%d0
4e5a: 8019                   orb %a1@+,%d0
4e5c: 10c0                   moveb %d0,%a0@+
4e5e: 1010                   moveb %a0@,%d0
4e60: c01a                   andb %a2@+,%d0
4e62: 8019                   orb %a1@+,%d0
4e64: 10c0                   moveb %d0,%a0@+
4e66: 1010                   moveb %a0@,%d0
4e68: c01a                   andb %a2@+,%d0
4e6a: 8019                   orb %a1@+,%d0
4e6c: 10c0                   moveb %d0,%a0@+
4e6e: 5289                   addql #1,%a1
4e70: 528a                   addql #1,%a2
4e72: d0fc 003d              addaw #61,%a0
4e76: 1010                   moveb %a0@,%d0
4e78: c01a                   andb %a2@+,%d0
4e7a: 8019                   orb %a1@+,%d0
4e7c: 10c0                   moveb %d0,%a0@+
4e7e: 1010                   moveb %a0@,%d0
4e80: c01a                   andb %a2@+,%d0
4e82: 8019                   orb %a1@+,%d0
4e84: 10c0                   moveb %d0,%a0@+
4e86: 1010                   moveb %a0@,%d0
4e88: c01a                   andb %a2@+,%d0
4e8a: 8019                   orb %a1@+,%d0
4e8c: 10c0                   moveb %d0,%a0@+
4e8e: 5289                   addql #1,%a1
4e90: 528a                   addql #1,%a2
4e92: d0fc 003d              addaw #61,%a0
4e96: 1010                   moveb %a0@,%d0
4e98: c01a                   andb %a2@+,%d0
4e9a: 8019                   orb %a1@+,%d0
4e9c: 10c0                   moveb %d0,%a0@+
4e9e: 1010                   moveb %a0@,%d0
4ea0: c01a                   andb %a2@+,%d0
4ea2: 8019                   orb %a1@+,%d0
4ea4: 10c0                   moveb %d0,%a0@+
4ea6: 1010                   moveb %a0@,%d0
4ea8: c01a                   andb %a2@+,%d0
4eaa: 8019                   orb %a1@+,%d0
4eac: 10c0                   moveb %d0,%a0@+
4eae: 5289                   addql #1,%a1
4eb0: 528a                   addql #1,%a2
4eb2: d0fc 003d              addaw #61,%a0
4eb6: 1010                   moveb %a0@,%d0
4eb8: c01a                   andb %a2@+,%d0
4eba: 8019                   orb %a1@+,%d0
4ebc: 10c0                   moveb %d0,%a0@+
4ebe: 1010                   moveb %a0@,%d0
4ec0: c01a                   andb %a2@+,%d0
4ec2: 8019                   orb %a1@+,%d0
4ec4: 10c0                   moveb %d0,%a0@+
4ec6: 1010                   moveb %a0@,%d0
4ec8: c01a                   andb %a2@+,%d0
4eca: 8019                   orb %a1@+,%d0
4ecc: 10c0                   moveb %d0,%a0@+
4ece: 5289                   addql #1,%a1
4ed0: 528a                   addql #1,%a2
4ed2: d0fc 003d              addaw #61,%a0
4ed6: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
4eda: dffc 0000 000c         addal #12,%sp
4ee0: 6000 013e              braw 0x5020
4ee4: 0c40 002a              cmpiw #42,%d0
4ee8: 6600 0136              bnew 0x5020
4eec: 202d a1ce              movel %a5@(-24114),%d0
4ef0: 0680 0000 5200         addil #20992,%d0
4ef6: 0680 0000 0027         addil #39,%d0
4efc: 2f00                   movel %d0,%sp@-
4efe: 2f2e 000c              movel %fp@(12),%sp@-
4f02: 2f2e 0008              movel %fp@(8),%sp@-
4f06: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
4f0a: 246f 0010              moveal %sp@(16),%a2
4f0e: 226f 0014              moveal %sp@(20),%a1
4f12: 206f 0018              moveal %sp@(24),%a0
4f16: 1010                   moveb %a0@,%d0
4f18: c01a                   andb %a2@+,%d0
4f1a: 8019                   orb %a1@+,%d0
4f1c: 10c0                   moveb %d0,%a0@+
4f1e: 1010                   moveb %a0@,%d0
4f20: c01a                   andb %a2@+,%d0
4f22: 8019                   orb %a1@+,%d0
4f24: 10c0                   moveb %d0,%a0@+
4f26: 1010                   moveb %a0@,%d0
4f28: c01a                   andb %a2@+,%d0
4f2a: 8019                   orb %a1@+,%d0
4f2c: 10c0                   moveb %d0,%a0@+
4f2e: 5289                   addql #1,%a1
4f30: 528a                   addql #1,%a2
4f32: d0fc 003d              addaw #61,%a0
4f36: 1010                   moveb %a0@,%d0
4f38: c01a                   andb %a2@+,%d0
4f3a: 8019                   orb %a1@+,%d0
4f3c: 10c0                   moveb %d0,%a0@+
4f3e: 1010                   moveb %a0@,%d0
4f40: c01a                   andb %a2@+,%d0
4f42: 8019                   orb %a1@+,%d0
4f44: 10c0                   moveb %d0,%a0@+
4f46: 1010                   moveb %a0@,%d0
4f48: c01a                   andb %a2@+,%d0
4f4a: 8019                   orb %a1@+,%d0
4f4c: 10c0                   moveb %d0,%a0@+
4f4e: 5289                   addql #1,%a1
4f50: 528a                   addql #1,%a2
4f52: d0fc 003d              addaw #61,%a0
4f56: 1010                   moveb %a0@,%d0
4f58: c01a                   andb %a2@+,%d0
4f5a: 8019                   orb %a1@+,%d0
4f5c: 10c0                   moveb %d0,%a0@+
4f5e: 1010                   moveb %a0@,%d0
4f60: c01a                   andb %a2@+,%d0
4f62: 8019                   orb %a1@+,%d0
4f64: 10c0                   moveb %d0,%a0@+
4f66: 1010                   moveb %a0@,%d0
4f68: c01a                   andb %a2@+,%d0
4f6a: 8019                   orb %a1@+,%d0
4f6c: 10c0                   moveb %d0,%a0@+
4f6e: 5289                   addql #1,%a1
4f70: 528a                   addql #1,%a2
4f72: d0fc 003d              addaw #61,%a0
4f76: 1010                   moveb %a0@,%d0
4f78: c01a                   andb %a2@+,%d0
4f7a: 8019                   orb %a1@+,%d0
4f7c: 10c0                   moveb %d0,%a0@+
4f7e: 1010                   moveb %a0@,%d0
4f80: c01a                   andb %a2@+,%d0
4f82: 8019                   orb %a1@+,%d0
4f84: 10c0                   moveb %d0,%a0@+
4f86: 1010                   moveb %a0@,%d0
4f88: c01a                   andb %a2@+,%d0
4f8a: 8019                   orb %a1@+,%d0
4f8c: 10c0                   moveb %d0,%a0@+
4f8e: 5289                   addql #1,%a1
4f90: 528a                   addql #1,%a2
4f92: d0fc 003d              addaw #61,%a0
4f96: 1010                   moveb %a0@,%d0
4f98: c01a                   andb %a2@+,%d0
4f9a: 8019                   orb %a1@+,%d0
4f9c: 10c0                   moveb %d0,%a0@+
4f9e: 1010                   moveb %a0@,%d0
4fa0: c01a                   andb %a2@+,%d0
4fa2: 8019                   orb %a1@+,%d0
4fa4: 10c0                   moveb %d0,%a0@+
4fa6: 1010                   moveb %a0@,%d0
4fa8: c01a                   andb %a2@+,%d0
4faa: 8019                   orb %a1@+,%d0
4fac: 10c0                   moveb %d0,%a0@+
4fae: 5289                   addql #1,%a1
4fb0: 528a                   addql #1,%a2
4fb2: d0fc 003d              addaw #61,%a0
4fb6: 1010                   moveb %a0@,%d0
4fb8: c01a                   andb %a2@+,%d0
4fba: 8019                   orb %a1@+,%d0
4fbc: 10c0                   moveb %d0,%a0@+
4fbe: 1010                   moveb %a0@,%d0
4fc0: c01a                   andb %a2@+,%d0
4fc2: 8019                   orb %a1@+,%d0
4fc4: 10c0                   moveb %d0,%a0@+
4fc6: 1010                   moveb %a0@,%d0
4fc8: c01a                   andb %a2@+,%d0
4fca: 8019                   orb %a1@+,%d0
4fcc: 10c0                   moveb %d0,%a0@+
4fce: 5289                   addql #1,%a1
4fd0: 528a                   addql #1,%a2
4fd2: d0fc 003d              addaw #61,%a0
4fd6: 1010                   moveb %a0@,%d0
4fd8: c01a                   andb %a2@+,%d0
4fda: 8019                   orb %a1@+,%d0
4fdc: 10c0                   moveb %d0,%a0@+
4fde: 1010                   moveb %a0@,%d0
4fe0: c01a                   andb %a2@+,%d0
4fe2: 8019                   orb %a1@+,%d0
4fe4: 10c0                   moveb %d0,%a0@+
4fe6: 1010                   moveb %a0@,%d0
4fe8: c01a                   andb %a2@+,%d0
4fea: 8019                   orb %a1@+,%d0
4fec: 10c0                   moveb %d0,%a0@+
4fee: 5289                   addql #1,%a1
4ff0: 528a                   addql #1,%a2
4ff2: d0fc 003d              addaw #61,%a0
4ff6: 1010                   moveb %a0@,%d0
4ff8: c01a                   andb %a2@+,%d0
4ffa: 8019                   orb %a1@+,%d0
4ffc: 10c0                   moveb %d0,%a0@+
4ffe: 1010                   moveb %a0@,%d0
5000: c01a                   andb %a2@+,%d0
5002: 8019                   orb %a1@+,%d0
5004: 10c0                   moveb %d0,%a0@+
5006: 1010                   moveb %a0@,%d0
5008: c01a                   andb %a2@+,%d0
500a: 8019                   orb %a1@+,%d0
500c: 10c0                   moveb %d0,%a0@+
500e: 5289                   addql #1,%a1
5010: 528a                   addql #1,%a2
5012: d0fc 003d              addaw #61,%a0
5016: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
501a: dffc 0000 000c         addal #12,%sp
5020: 6000 17ee              braw 0x6810
5024: 0c40 0028              cmpiw #40,%d0
5028: 6600 0df2              bnew 0x5e1c
502c: 302e 0010              movew %fp@(16),%d0
5030: 0c40 0001              cmpiw #1,%d0
5034: 6d00 0348              bltw 0x537e
5038: 0c40 0027              cmpiw #39,%d0
503c: 6e00 0340              bgtw 0x537e
5040: 302e 0010              movew %fp@(16),%d0
5044: 5340                   subqw #1,%d0
5046: 7209                   moveq #9,%d1
5048: e368                   lslw %d1,%d0
504a: 48c0                   extl %d0
504c: d0ad a1ce              addl %a5@(-24114),%d0
5050: 0680 0000 0028         addil #40,%d0
5056: 2f00                   movel %d0,%sp@-
5058: 2f2e 000c              movel %fp@(12),%sp@-
505c: 2f2e 0008              movel %fp@(8),%sp@-
5060: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
5064: 246f 0010              moveal %sp@(16),%a2
5068: 226f 0014              moveal %sp@(20),%a1
506c: 206f 0018              moveal %sp@(24),%a0
5070: 1010                   moveb %a0@,%d0
5072: c01a                   andb %a2@+,%d0
5074: 8019                   orb %a1@+,%d0
5076: 10c0                   moveb %d0,%a0@+
5078: 1010                   moveb %a0@,%d0
507a: c01a                   andb %a2@+,%d0
507c: 8019                   orb %a1@+,%d0
507e: 10c0                   moveb %d0,%a0@+
5080: 5489                   addql #2,%a1
5082: 548a                   addql #2,%a2
5084: d0fc 003e              addaw #62,%a0
5088: 1010                   moveb %a0@,%d0
508a: c01a                   andb %a2@+,%d0
508c: 8019                   orb %a1@+,%d0
508e: 10c0                   moveb %d0,%a0@+
5090: 1010                   moveb %a0@,%d0
5092: c01a                   andb %a2@+,%d0
5094: 8019                   orb %a1@+,%d0
5096: 10c0                   moveb %d0,%a0@+
5098: 5489                   addql #2,%a1
509a: 548a                   addql #2,%a2
509c: d0fc 003e              addaw #62,%a0
50a0: 1010                   moveb %a0@,%d0
50a2: c01a                   andb %a2@+,%d0
50a4: 8019                   orb %a1@+,%d0
50a6: 10c0                   moveb %d0,%a0@+
50a8: 1010                   moveb %a0@,%d0
50aa: c01a                   andb %a2@+,%d0
50ac: 8019                   orb %a1@+,%d0
50ae: 10c0                   moveb %d0,%a0@+
50b0: 5489                   addql #2,%a1
50b2: 548a                   addql #2,%a2
50b4: d0fc 003e              addaw #62,%a0
50b8: 1010                   moveb %a0@,%d0
50ba: c01a                   andb %a2@+,%d0
50bc: 8019                   orb %a1@+,%d0
50be: 10c0                   moveb %d0,%a0@+
50c0: 1010                   moveb %a0@,%d0
50c2: c01a                   andb %a2@+,%d0
50c4: 8019                   orb %a1@+,%d0
50c6: 10c0                   moveb %d0,%a0@+
50c8: 5489                   addql #2,%a1
50ca: 548a                   addql #2,%a2
50cc: d0fc 003e              addaw #62,%a0
50d0: 1010                   moveb %a0@,%d0
50d2: c01a                   andb %a2@+,%d0
50d4: 8019                   orb %a1@+,%d0
50d6: 10c0                   moveb %d0,%a0@+
50d8: 1010                   moveb %a0@,%d0
50da: c01a                   andb %a2@+,%d0
50dc: 8019                   orb %a1@+,%d0
50de: 10c0                   moveb %d0,%a0@+
50e0: 5489                   addql #2,%a1
50e2: 548a                   addql #2,%a2
50e4: d0fc 003e              addaw #62,%a0
50e8: 1010                   moveb %a0@,%d0
50ea: c01a                   andb %a2@+,%d0
50ec: 8019                   orb %a1@+,%d0
50ee: 10c0                   moveb %d0,%a0@+
50f0: 1010                   moveb %a0@,%d0
50f2: c01a                   andb %a2@+,%d0
50f4: 8019                   orb %a1@+,%d0
50f6: 10c0                   moveb %d0,%a0@+
50f8: 5489                   addql #2,%a1
50fa: 548a                   addql #2,%a2
50fc: d0fc 003e              addaw #62,%a0
5100: 1010                   moveb %a0@,%d0
5102: c01a                   andb %a2@+,%d0
5104: 8019                   orb %a1@+,%d0
5106: 10c0                   moveb %d0,%a0@+
5108: 1010                   moveb %a0@,%d0
510a: c01a                   andb %a2@+,%d0
510c: 8019                   orb %a1@+,%d0
510e: 10c0                   moveb %d0,%a0@+
5110: 5489                   addql #2,%a1
5112: 548a                   addql #2,%a2
5114: d0fc 003e              addaw #62,%a0
5118: 1010                   moveb %a0@,%d0
511a: c01a                   andb %a2@+,%d0
511c: 8019                   orb %a1@+,%d0
511e: 10c0                   moveb %d0,%a0@+
5120: 1010                   moveb %a0@,%d0
5122: c01a                   andb %a2@+,%d0
5124: 8019                   orb %a1@+,%d0
5126: 10c0                   moveb %d0,%a0@+
5128: 5489                   addql #2,%a1
512a: 548a                   addql #2,%a2
512c: d0fc 003e              addaw #62,%a0
5130: 1010                   moveb %a0@,%d0
5132: c01a                   andb %a2@+,%d0
5134: 8019                   orb %a1@+,%d0
5136: 10c0                   moveb %d0,%a0@+
5138: 1010                   moveb %a0@,%d0
513a: c01a                   andb %a2@+,%d0
513c: 8019                   orb %a1@+,%d0
513e: 10c0                   moveb %d0,%a0@+
5140: 5489                   addql #2,%a1
5142: 548a                   addql #2,%a2
5144: d0fc 003e              addaw #62,%a0
5148: 1010                   moveb %a0@,%d0
514a: c01a                   andb %a2@+,%d0
514c: 8019                   orb %a1@+,%d0
514e: 10c0                   moveb %d0,%a0@+
5150: 1010                   moveb %a0@,%d0
5152: c01a                   andb %a2@+,%d0
5154: 8019                   orb %a1@+,%d0
5156: 10c0                   moveb %d0,%a0@+
5158: 5489                   addql #2,%a1
515a: 548a                   addql #2,%a2
515c: d0fc 003e              addaw #62,%a0
5160: 1010                   moveb %a0@,%d0
5162: c01a                   andb %a2@+,%d0
5164: 8019                   orb %a1@+,%d0
5166: 10c0                   moveb %d0,%a0@+
5168: 1010                   moveb %a0@,%d0
516a: c01a                   andb %a2@+,%d0
516c: 8019                   orb %a1@+,%d0
516e: 10c0                   moveb %d0,%a0@+
5170: 5489                   addql #2,%a1
5172: 548a                   addql #2,%a2
5174: d0fc 003e              addaw #62,%a0
5178: 1010                   moveb %a0@,%d0
517a: c01a                   andb %a2@+,%d0
517c: 8019                   orb %a1@+,%d0
517e: 10c0                   moveb %d0,%a0@+
5180: 1010                   moveb %a0@,%d0
5182: c01a                   andb %a2@+,%d0
5184: 8019                   orb %a1@+,%d0
5186: 10c0                   moveb %d0,%a0@+
5188: 5489                   addql #2,%a1
518a: 548a                   addql #2,%a2
518c: d0fc 003e              addaw #62,%a0
5190: 1010                   moveb %a0@,%d0
5192: c01a                   andb %a2@+,%d0
5194: 8019                   orb %a1@+,%d0
5196: 10c0                   moveb %d0,%a0@+
5198: 1010                   moveb %a0@,%d0
519a: c01a                   andb %a2@+,%d0
519c: 8019                   orb %a1@+,%d0
519e: 10c0                   moveb %d0,%a0@+
51a0: 5489                   addql #2,%a1
51a2: 548a                   addql #2,%a2
51a4: d0fc 003e              addaw #62,%a0
51a8: 1010                   moveb %a0@,%d0
51aa: c01a                   andb %a2@+,%d0
51ac: 8019                   orb %a1@+,%d0
51ae: 10c0                   moveb %d0,%a0@+
51b0: 1010                   moveb %a0@,%d0
51b2: c01a                   andb %a2@+,%d0
51b4: 8019                   orb %a1@+,%d0
51b6: 10c0                   moveb %d0,%a0@+
51b8: 5489                   addql #2,%a1
51ba: 548a                   addql #2,%a2
51bc: d0fc 003e              addaw #62,%a0
51c0: 1010                   moveb %a0@,%d0
51c2: c01a                   andb %a2@+,%d0
51c4: 8019                   orb %a1@+,%d0
51c6: 10c0                   moveb %d0,%a0@+
51c8: 1010                   moveb %a0@,%d0
51ca: c01a                   andb %a2@+,%d0
51cc: 8019                   orb %a1@+,%d0
51ce: 10c0                   moveb %d0,%a0@+
51d0: 5489                   addql #2,%a1
51d2: 548a                   addql #2,%a2
51d4: d0fc 003e              addaw #62,%a0
51d8: 1010                   moveb %a0@,%d0
51da: c01a                   andb %a2@+,%d0
51dc: 8019                   orb %a1@+,%d0
51de: 10c0                   moveb %d0,%a0@+
51e0: 1010                   moveb %a0@,%d0
51e2: c01a                   andb %a2@+,%d0
51e4: 8019                   orb %a1@+,%d0
51e6: 10c0                   moveb %d0,%a0@+
51e8: 5489                   addql #2,%a1
51ea: 548a                   addql #2,%a2
51ec: d0fc 003e              addaw #62,%a0
51f0: 1010                   moveb %a0@,%d0
51f2: c01a                   andb %a2@+,%d0
51f4: 8019                   orb %a1@+,%d0
51f6: 10c0                   moveb %d0,%a0@+
51f8: 1010                   moveb %a0@,%d0
51fa: c01a                   andb %a2@+,%d0
51fc: 8019                   orb %a1@+,%d0
51fe: 10c0                   moveb %d0,%a0@+
5200: 5489                   addql #2,%a1
5202: 548a                   addql #2,%a2
5204: d0fc 003e              addaw #62,%a0
5208: 1010                   moveb %a0@,%d0
520a: c01a                   andb %a2@+,%d0
520c: 8019                   orb %a1@+,%d0
520e: 10c0                   moveb %d0,%a0@+
5210: 1010                   moveb %a0@,%d0
5212: c01a                   andb %a2@+,%d0
5214: 8019                   orb %a1@+,%d0
5216: 10c0                   moveb %d0,%a0@+
5218: 5489                   addql #2,%a1
521a: 548a                   addql #2,%a2
521c: d0fc 003e              addaw #62,%a0
5220: 1010                   moveb %a0@,%d0
5222: c01a                   andb %a2@+,%d0
5224: 8019                   orb %a1@+,%d0
5226: 10c0                   moveb %d0,%a0@+
5228: 1010                   moveb %a0@,%d0
522a: c01a                   andb %a2@+,%d0
522c: 8019                   orb %a1@+,%d0
522e: 10c0                   moveb %d0,%a0@+
5230: 5489                   addql #2,%a1
5232: 548a                   addql #2,%a2
5234: d0fc 003e              addaw #62,%a0
5238: 1010                   moveb %a0@,%d0
523a: c01a                   andb %a2@+,%d0
523c: 8019                   orb %a1@+,%d0
523e: 10c0                   moveb %d0,%a0@+
5240: 1010                   moveb %a0@,%d0
5242: c01a                   andb %a2@+,%d0
5244: 8019                   orb %a1@+,%d0
5246: 10c0                   moveb %d0,%a0@+
5248: 5489                   addql #2,%a1
524a: 548a                   addql #2,%a2
524c: d0fc 003e              addaw #62,%a0
5250: 1010                   moveb %a0@,%d0
5252: c01a                   andb %a2@+,%d0
5254: 8019                   orb %a1@+,%d0
5256: 10c0                   moveb %d0,%a0@+
5258: 1010                   moveb %a0@,%d0
525a: c01a                   andb %a2@+,%d0
525c: 8019                   orb %a1@+,%d0
525e: 10c0                   moveb %d0,%a0@+
5260: 5489                   addql #2,%a1
5262: 548a                   addql #2,%a2
5264: d0fc 003e              addaw #62,%a0
5268: 1010                   moveb %a0@,%d0
526a: c01a                   andb %a2@+,%d0
526c: 8019                   orb %a1@+,%d0
526e: 10c0                   moveb %d0,%a0@+
5270: 1010                   moveb %a0@,%d0
5272: c01a                   andb %a2@+,%d0
5274: 8019                   orb %a1@+,%d0
5276: 10c0                   moveb %d0,%a0@+
5278: 5489                   addql #2,%a1
527a: 548a                   addql #2,%a2
527c: d0fc 003e              addaw #62,%a0
5280: 1010                   moveb %a0@,%d0
5282: c01a                   andb %a2@+,%d0
5284: 8019                   orb %a1@+,%d0
5286: 10c0                   moveb %d0,%a0@+
5288: 1010                   moveb %a0@,%d0
528a: c01a                   andb %a2@+,%d0
528c: 8019                   orb %a1@+,%d0
528e: 10c0                   moveb %d0,%a0@+
5290: 5489                   addql #2,%a1
5292: 548a                   addql #2,%a2
5294: d0fc 003e              addaw #62,%a0
5298: 1010                   moveb %a0@,%d0
529a: c01a                   andb %a2@+,%d0
529c: 8019                   orb %a1@+,%d0
529e: 10c0                   moveb %d0,%a0@+
52a0: 1010                   moveb %a0@,%d0
52a2: c01a                   andb %a2@+,%d0
52a4: 8019                   orb %a1@+,%d0
52a6: 10c0                   moveb %d0,%a0@+
52a8: 5489                   addql #2,%a1
52aa: 548a                   addql #2,%a2
52ac: d0fc 003e              addaw #62,%a0
52b0: 1010                   moveb %a0@,%d0
52b2: c01a                   andb %a2@+,%d0
52b4: 8019                   orb %a1@+,%d0
52b6: 10c0                   moveb %d0,%a0@+
52b8: 1010                   moveb %a0@,%d0
52ba: c01a                   andb %a2@+,%d0
52bc: 8019                   orb %a1@+,%d0
52be: 10c0                   moveb %d0,%a0@+
52c0: 5489                   addql #2,%a1
52c2: 548a                   addql #2,%a2
52c4: d0fc 003e              addaw #62,%a0
52c8: 1010                   moveb %a0@,%d0
52ca: c01a                   andb %a2@+,%d0
52cc: 8019                   orb %a1@+,%d0
52ce: 10c0                   moveb %d0,%a0@+
52d0: 1010                   moveb %a0@,%d0
52d2: c01a                   andb %a2@+,%d0
52d4: 8019                   orb %a1@+,%d0
52d6: 10c0                   moveb %d0,%a0@+
52d8: 5489                   addql #2,%a1
52da: 548a                   addql #2,%a2
52dc: d0fc 003e              addaw #62,%a0
52e0: 1010                   moveb %a0@,%d0
52e2: c01a                   andb %a2@+,%d0
52e4: 8019                   orb %a1@+,%d0
52e6: 10c0                   moveb %d0,%a0@+
52e8: 1010                   moveb %a0@,%d0
52ea: c01a                   andb %a2@+,%d0
52ec: 8019                   orb %a1@+,%d0
52ee: 10c0                   moveb %d0,%a0@+
52f0: 5489                   addql #2,%a1
52f2: 548a                   addql #2,%a2
52f4: d0fc 003e              addaw #62,%a0
52f8: 1010                   moveb %a0@,%d0
52fa: c01a                   andb %a2@+,%d0
52fc: 8019                   orb %a1@+,%d0
52fe: 10c0                   moveb %d0,%a0@+
5300: 1010                   moveb %a0@,%d0
5302: c01a                   andb %a2@+,%d0
5304: 8019                   orb %a1@+,%d0
5306: 10c0                   moveb %d0,%a0@+
5308: 5489                   addql #2,%a1
530a: 548a                   addql #2,%a2
530c: d0fc 003e              addaw #62,%a0
5310: 1010                   moveb %a0@,%d0
5312: c01a                   andb %a2@+,%d0
5314: 8019                   orb %a1@+,%d0
5316: 10c0                   moveb %d0,%a0@+
5318: 1010                   moveb %a0@,%d0
531a: c01a                   andb %a2@+,%d0
531c: 8019                   orb %a1@+,%d0
531e: 10c0                   moveb %d0,%a0@+
5320: 5489                   addql #2,%a1
5322: 548a                   addql #2,%a2
5324: d0fc 003e              addaw #62,%a0
5328: 1010                   moveb %a0@,%d0
532a: c01a                   andb %a2@+,%d0
532c: 8019                   orb %a1@+,%d0
532e: 10c0                   moveb %d0,%a0@+
5330: 1010                   moveb %a0@,%d0
5332: c01a                   andb %a2@+,%d0
5334: 8019                   orb %a1@+,%d0
5336: 10c0                   moveb %d0,%a0@+
5338: 5489                   addql #2,%a1
533a: 548a                   addql #2,%a2
533c: d0fc 003e              addaw #62,%a0
5340: 1010                   moveb %a0@,%d0
5342: c01a                   andb %a2@+,%d0
5344: 8019                   orb %a1@+,%d0
5346: 10c0                   moveb %d0,%a0@+
5348: 1010                   moveb %a0@,%d0
534a: c01a                   andb %a2@+,%d0
534c: 8019                   orb %a1@+,%d0
534e: 10c0                   moveb %d0,%a0@+
5350: 5489                   addql #2,%a1
5352: 548a                   addql #2,%a2
5354: d0fc 003e              addaw #62,%a0
5358: 1010                   moveb %a0@,%d0
535a: c01a                   andb %a2@+,%d0
535c: 8019                   orb %a1@+,%d0
535e: 10c0                   moveb %d0,%a0@+
5360: 1010                   moveb %a0@,%d0
5362: c01a                   andb %a2@+,%d0
5364: 8019                   orb %a1@+,%d0
5366: 10c0                   moveb %d0,%a0@+
5368: 5489                   addql #2,%a1
536a: 548a                   addql #2,%a2
536c: d0fc 003e              addaw #62,%a0
5370: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
5374: dffc 0000 000c         addal #12,%sp
537a: 6000 0a9c              braw 0x5e18
537e: 0c40 005e              cmpiw #94,%d0
5382: 6600 0104              bnew 0x5488
5386: 202d a1ce              movel %a5@(-24114),%d0
538a: 0680 0000 0028         addil #40,%d0
5390: 2f00                   movel %d0,%sp@-
5392: 202e 000c              movel %fp@(12),%d0
5396: 0680 0000 0060         addil #96,%d0
539c: 2f00                   movel %d0,%sp@-
539e: 202e 0008              movel %fp@(8),%d0
53a2: 0680 0000 0060         addil #96,%d0
53a8: 2f00                   movel %d0,%sp@-
53aa: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
53ae: 246f 0010              moveal %sp@(16),%a2
53b2: 226f 0014              moveal %sp@(20),%a1
53b6: 206f 0018              moveal %sp@(24),%a0
53ba: 1010                   moveb %a0@,%d0
53bc: c01a                   andb %a2@+,%d0
53be: 8019                   orb %a1@+,%d0
53c0: 10c0                   moveb %d0,%a0@+
53c2: 1010                   moveb %a0@,%d0
53c4: c01a                   andb %a2@+,%d0
53c6: 8019                   orb %a1@+,%d0
53c8: 10c0                   moveb %d0,%a0@+
53ca: 5489                   addql #2,%a1
53cc: 548a                   addql #2,%a2
53ce: d0fc 003e              addaw #62,%a0
53d2: 1010                   moveb %a0@,%d0
53d4: c01a                   andb %a2@+,%d0
53d6: 8019                   orb %a1@+,%d0
53d8: 10c0                   moveb %d0,%a0@+
53da: 1010                   moveb %a0@,%d0
53dc: c01a                   andb %a2@+,%d0
53de: 8019                   orb %a1@+,%d0
53e0: 10c0                   moveb %d0,%a0@+
53e2: 5489                   addql #2,%a1
53e4: 548a                   addql #2,%a2
53e6: d0fc 003e              addaw #62,%a0
53ea: 1010                   moveb %a0@,%d0
53ec: c01a                   andb %a2@+,%d0
53ee: 8019                   orb %a1@+,%d0
53f0: 10c0                   moveb %d0,%a0@+
53f2: 1010                   moveb %a0@,%d0
53f4: c01a                   andb %a2@+,%d0
53f6: 8019                   orb %a1@+,%d0
53f8: 10c0                   moveb %d0,%a0@+
53fa: 5489                   addql #2,%a1
53fc: 548a                   addql #2,%a2
53fe: d0fc 003e              addaw #62,%a0
5402: 1010                   moveb %a0@,%d0
5404: c01a                   andb %a2@+,%d0
5406: 8019                   orb %a1@+,%d0
5408: 10c0                   moveb %d0,%a0@+
540a: 1010                   moveb %a0@,%d0
540c: c01a                   andb %a2@+,%d0
540e: 8019                   orb %a1@+,%d0
5410: 10c0                   moveb %d0,%a0@+
5412: 5489                   addql #2,%a1
5414: 548a                   addql #2,%a2
5416: d0fc 003e              addaw #62,%a0
541a: 1010                   moveb %a0@,%d0
541c: c01a                   andb %a2@+,%d0
541e: 8019                   orb %a1@+,%d0
5420: 10c0                   moveb %d0,%a0@+
5422: 1010                   moveb %a0@,%d0
5424: c01a                   andb %a2@+,%d0
5426: 8019                   orb %a1@+,%d0
5428: 10c0                   moveb %d0,%a0@+
542a: 5489                   addql #2,%a1
542c: 548a                   addql #2,%a2
542e: d0fc 003e              addaw #62,%a0
5432: 1010                   moveb %a0@,%d0
5434: c01a                   andb %a2@+,%d0
5436: 8019                   orb %a1@+,%d0
5438: 10c0                   moveb %d0,%a0@+
543a: 1010                   moveb %a0@,%d0
543c: c01a                   andb %a2@+,%d0
543e: 8019                   orb %a1@+,%d0
5440: 10c0                   moveb %d0,%a0@+
5442: 5489                   addql #2,%a1
5444: 548a                   addql #2,%a2
5446: d0fc 003e              addaw #62,%a0
544a: 1010                   moveb %a0@,%d0
544c: c01a                   andb %a2@+,%d0
544e: 8019                   orb %a1@+,%d0
5450: 10c0                   moveb %d0,%a0@+
5452: 1010                   moveb %a0@,%d0
5454: c01a                   andb %a2@+,%d0
5456: 8019                   orb %a1@+,%d0
5458: 10c0                   moveb %d0,%a0@+
545a: 5489                   addql #2,%a1
545c: 548a                   addql #2,%a2
545e: d0fc 003e              addaw #62,%a0
5462: 1010                   moveb %a0@,%d0
5464: c01a                   andb %a2@+,%d0
5466: 8019                   orb %a1@+,%d0
5468: 10c0                   moveb %d0,%a0@+
546a: 1010                   moveb %a0@,%d0
546c: c01a                   andb %a2@+,%d0
546e: 8019                   orb %a1@+,%d0
5470: 10c0                   moveb %d0,%a0@+
5472: 5489                   addql #2,%a1
5474: 548a                   addql #2,%a2
5476: d0fc 003e              addaw #62,%a0
547a: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
547e: dffc 0000 000c         addal #12,%sp
5484: 6000 0992              braw 0x5e18
5488: 0c40 005f              cmpiw #95,%d0
548c: 6600 01c4              bnew 0x5652
5490: 202d a1ce              movel %a5@(-24114),%d0
5494: 0680 0000 0028         addil #40,%d0
549a: 2f00                   movel %d0,%sp@-
549c: 202e 000c              movel %fp@(12),%d0
54a0: 0680 0000 0040         addil #64,%d0
54a6: 2f00                   movel %d0,%sp@-
54a8: 202e 0008              movel %fp@(8),%d0
54ac: 0680 0000 0040         addil #64,%d0
54b2: 2f00                   movel %d0,%sp@-
54b4: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
54b8: 246f 0010              moveal %sp@(16),%a2
54bc: 226f 0014              moveal %sp@(20),%a1
54c0: 206f 0018              moveal %sp@(24),%a0
54c4: 1010                   moveb %a0@,%d0
54c6: c01a                   andb %a2@+,%d0
54c8: 8019                   orb %a1@+,%d0
54ca: 10c0                   moveb %d0,%a0@+
54cc: 1010                   moveb %a0@,%d0
54ce: c01a                   andb %a2@+,%d0
54d0: 8019                   orb %a1@+,%d0
54d2: 10c0                   moveb %d0,%a0@+
54d4: 5489                   addql #2,%a1
54d6: 548a                   addql #2,%a2
54d8: d0fc 003e              addaw #62,%a0
54dc: 1010                   moveb %a0@,%d0
54de: c01a                   andb %a2@+,%d0
54e0: 8019                   orb %a1@+,%d0
54e2: 10c0                   moveb %d0,%a0@+
54e4: 1010                   moveb %a0@,%d0
54e6: c01a                   andb %a2@+,%d0
54e8: 8019                   orb %a1@+,%d0
54ea: 10c0                   moveb %d0,%a0@+
54ec: 5489                   addql #2,%a1
54ee: 548a                   addql #2,%a2
54f0: d0fc 003e              addaw #62,%a0
54f4: 1010                   moveb %a0@,%d0
54f6: c01a                   andb %a2@+,%d0
54f8: 8019                   orb %a1@+,%d0
54fa: 10c0                   moveb %d0,%a0@+
54fc: 1010                   moveb %a0@,%d0
54fe: c01a                   andb %a2@+,%d0
5500: 8019                   orb %a1@+,%d0
5502: 10c0                   moveb %d0,%a0@+
5504: 5489                   addql #2,%a1
5506: 548a                   addql #2,%a2
5508: d0fc 003e              addaw #62,%a0
550c: 1010                   moveb %a0@,%d0
550e: c01a                   andb %a2@+,%d0
5510: 8019                   orb %a1@+,%d0
5512: 10c0                   moveb %d0,%a0@+
5514: 1010                   moveb %a0@,%d0
5516: c01a                   andb %a2@+,%d0
5518: 8019                   orb %a1@+,%d0
551a: 10c0                   moveb %d0,%a0@+
551c: 5489                   addql #2,%a1
551e: 548a                   addql #2,%a2
5520: d0fc 003e              addaw #62,%a0
5524: 1010                   moveb %a0@,%d0
5526: c01a                   andb %a2@+,%d0
5528: 8019                   orb %a1@+,%d0
552a: 10c0                   moveb %d0,%a0@+
552c: 1010                   moveb %a0@,%d0
552e: c01a                   andb %a2@+,%d0
5530: 8019                   orb %a1@+,%d0
5532: 10c0                   moveb %d0,%a0@+
5534: 5489                   addql #2,%a1
5536: 548a                   addql #2,%a2
5538: d0fc 003e              addaw #62,%a0
553c: 1010                   moveb %a0@,%d0
553e: c01a                   andb %a2@+,%d0
5540: 8019                   orb %a1@+,%d0
5542: 10c0                   moveb %d0,%a0@+
5544: 1010                   moveb %a0@,%d0
5546: c01a                   andb %a2@+,%d0
5548: 8019                   orb %a1@+,%d0
554a: 10c0                   moveb %d0,%a0@+
554c: 5489                   addql #2,%a1
554e: 548a                   addql #2,%a2
5550: d0fc 003e              addaw #62,%a0
5554: 1010                   moveb %a0@,%d0
5556: c01a                   andb %a2@+,%d0
5558: 8019                   orb %a1@+,%d0
555a: 10c0                   moveb %d0,%a0@+
555c: 1010                   moveb %a0@,%d0
555e: c01a                   andb %a2@+,%d0
5560: 8019                   orb %a1@+,%d0
5562: 10c0                   moveb %d0,%a0@+
5564: 5489                   addql #2,%a1
5566: 548a                   addql #2,%a2
5568: d0fc 003e              addaw #62,%a0
556c: 1010                   moveb %a0@,%d0
556e: c01a                   andb %a2@+,%d0
5570: 8019                   orb %a1@+,%d0
5572: 10c0                   moveb %d0,%a0@+
5574: 1010                   moveb %a0@,%d0
5576: c01a                   andb %a2@+,%d0
5578: 8019                   orb %a1@+,%d0
557a: 10c0                   moveb %d0,%a0@+
557c: 5489                   addql #2,%a1
557e: 548a                   addql #2,%a2
5580: d0fc 003e              addaw #62,%a0
5584: 1010                   moveb %a0@,%d0
5586: c01a                   andb %a2@+,%d0
5588: 8019                   orb %a1@+,%d0
558a: 10c0                   moveb %d0,%a0@+
558c: 1010                   moveb %a0@,%d0
558e: c01a                   andb %a2@+,%d0
5590: 8019                   orb %a1@+,%d0
5592: 10c0                   moveb %d0,%a0@+
5594: 5489                   addql #2,%a1
5596: 548a                   addql #2,%a2
5598: d0fc 003e              addaw #62,%a0
559c: 1010                   moveb %a0@,%d0
559e: c01a                   andb %a2@+,%d0
55a0: 8019                   orb %a1@+,%d0
55a2: 10c0                   moveb %d0,%a0@+
55a4: 1010                   moveb %a0@,%d0
55a6: c01a                   andb %a2@+,%d0
55a8: 8019                   orb %a1@+,%d0
55aa: 10c0                   moveb %d0,%a0@+
55ac: 5489                   addql #2,%a1
55ae: 548a                   addql #2,%a2
55b0: d0fc 003e              addaw #62,%a0
55b4: 1010                   moveb %a0@,%d0
55b6: c01a                   andb %a2@+,%d0
55b8: 8019                   orb %a1@+,%d0
55ba: 10c0                   moveb %d0,%a0@+
55bc: 1010                   moveb %a0@,%d0
55be: c01a                   andb %a2@+,%d0
55c0: 8019                   orb %a1@+,%d0
55c2: 10c0                   moveb %d0,%a0@+
55c4: 5489                   addql #2,%a1
55c6: 548a                   addql #2,%a2
55c8: d0fc 003e              addaw #62,%a0
55cc: 1010                   moveb %a0@,%d0
55ce: c01a                   andb %a2@+,%d0
55d0: 8019                   orb %a1@+,%d0
55d2: 10c0                   moveb %d0,%a0@+
55d4: 1010                   moveb %a0@,%d0
55d6: c01a                   andb %a2@+,%d0
55d8: 8019                   orb %a1@+,%d0
55da: 10c0                   moveb %d0,%a0@+
55dc: 5489                   addql #2,%a1
55de: 548a                   addql #2,%a2
55e0: d0fc 003e              addaw #62,%a0
55e4: 1010                   moveb %a0@,%d0
55e6: c01a                   andb %a2@+,%d0
55e8: 8019                   orb %a1@+,%d0
55ea: 10c0                   moveb %d0,%a0@+
55ec: 1010                   moveb %a0@,%d0
55ee: c01a                   andb %a2@+,%d0
55f0: 8019                   orb %a1@+,%d0
55f2: 10c0                   moveb %d0,%a0@+
55f4: 5489                   addql #2,%a1
55f6: 548a                   addql #2,%a2
55f8: d0fc 003e              addaw #62,%a0
55fc: 1010                   moveb %a0@,%d0
55fe: c01a                   andb %a2@+,%d0
5600: 8019                   orb %a1@+,%d0
5602: 10c0                   moveb %d0,%a0@+
5604: 1010                   moveb %a0@,%d0
5606: c01a                   andb %a2@+,%d0
5608: 8019                   orb %a1@+,%d0
560a: 10c0                   moveb %d0,%a0@+
560c: 5489                   addql #2,%a1
560e: 548a                   addql #2,%a2
5610: d0fc 003e              addaw #62,%a0
5614: 1010                   moveb %a0@,%d0
5616: c01a                   andb %a2@+,%d0
5618: 8019                   orb %a1@+,%d0
561a: 10c0                   moveb %d0,%a0@+
561c: 1010                   moveb %a0@,%d0
561e: c01a                   andb %a2@+,%d0
5620: 8019                   orb %a1@+,%d0
5622: 10c0                   moveb %d0,%a0@+
5624: 5489                   addql #2,%a1
5626: 548a                   addql #2,%a2
5628: d0fc 003e              addaw #62,%a0
562c: 1010                   moveb %a0@,%d0
562e: c01a                   andb %a2@+,%d0
5630: 8019                   orb %a1@+,%d0
5632: 10c0                   moveb %d0,%a0@+
5634: 1010                   moveb %a0@,%d0
5636: c01a                   andb %a2@+,%d0
5638: 8019                   orb %a1@+,%d0
563a: 10c0                   moveb %d0,%a0@+
563c: 5489                   addql #2,%a1
563e: 548a                   addql #2,%a2
5640: d0fc 003e              addaw #62,%a0
5644: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
5648: dffc 0000 000c         addal #12,%sp
564e: 6000 07c8              braw 0x5e18
5652: 0c40 0000              cmpiw #0,%d0
5656: 6600 0284              bnew 0x58dc
565a: 202d a1ce              movel %a5@(-24114),%d0
565e: 0680 0000 0028         addil #40,%d0
5664: 2f00                   movel %d0,%sp@-
5666: 202e 000c              movel %fp@(12),%d0
566a: 0680 0000 0020         addil #32,%d0
5670: 2f00                   movel %d0,%sp@-
5672: 202e 0008              movel %fp@(8),%d0
5676: 0680 0000 0020         addil #32,%d0
567c: 2f00                   movel %d0,%sp@-
567e: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
5682: 246f 0010              moveal %sp@(16),%a2
5686: 226f 0014              moveal %sp@(20),%a1
568a: 206f 0018              moveal %sp@(24),%a0
568e: 1010                   moveb %a0@,%d0
5690: c01a                   andb %a2@+,%d0
5692: 8019                   orb %a1@+,%d0
5694: 10c0                   moveb %d0,%a0@+
5696: 1010                   moveb %a0@,%d0
5698: c01a                   andb %a2@+,%d0
569a: 8019                   orb %a1@+,%d0
569c: 10c0                   moveb %d0,%a0@+
569e: 5489                   addql #2,%a1
56a0: 548a                   addql #2,%a2
56a2: d0fc 003e              addaw #62,%a0
56a6: 1010                   moveb %a0@,%d0
56a8: c01a                   andb %a2@+,%d0
56aa: 8019                   orb %a1@+,%d0
56ac: 10c0                   moveb %d0,%a0@+
56ae: 1010                   moveb %a0@,%d0
56b0: c01a                   andb %a2@+,%d0
56b2: 8019                   orb %a1@+,%d0
56b4: 10c0                   moveb %d0,%a0@+
56b6: 5489                   addql #2,%a1
56b8: 548a                   addql #2,%a2
56ba: d0fc 003e              addaw #62,%a0
56be: 1010                   moveb %a0@,%d0
56c0: c01a                   andb %a2@+,%d0
56c2: 8019                   orb %a1@+,%d0
56c4: 10c0                   moveb %d0,%a0@+
56c6: 1010                   moveb %a0@,%d0
56c8: c01a                   andb %a2@+,%d0
56ca: 8019                   orb %a1@+,%d0
56cc: 10c0                   moveb %d0,%a0@+
56ce: 5489                   addql #2,%a1
56d0: 548a                   addql #2,%a2
56d2: d0fc 003e              addaw #62,%a0
56d6: 1010                   moveb %a0@,%d0
56d8: c01a                   andb %a2@+,%d0
56da: 8019                   orb %a1@+,%d0
56dc: 10c0                   moveb %d0,%a0@+
56de: 1010                   moveb %a0@,%d0
56e0: c01a                   andb %a2@+,%d0
56e2: 8019                   orb %a1@+,%d0
56e4: 10c0                   moveb %d0,%a0@+
56e6: 5489                   addql #2,%a1
56e8: 548a                   addql #2,%a2
56ea: d0fc 003e              addaw #62,%a0
56ee: 1010                   moveb %a0@,%d0
56f0: c01a                   andb %a2@+,%d0
56f2: 8019                   orb %a1@+,%d0
56f4: 10c0                   moveb %d0,%a0@+
56f6: 1010                   moveb %a0@,%d0
56f8: c01a                   andb %a2@+,%d0
56fa: 8019                   orb %a1@+,%d0
56fc: 10c0                   moveb %d0,%a0@+
56fe: 5489                   addql #2,%a1
5700: 548a                   addql #2,%a2
5702: d0fc 003e              addaw #62,%a0
5706: 1010                   moveb %a0@,%d0
5708: c01a                   andb %a2@+,%d0
570a: 8019                   orb %a1@+,%d0
570c: 10c0                   moveb %d0,%a0@+
570e: 1010                   moveb %a0@,%d0
5710: c01a                   andb %a2@+,%d0
5712: 8019                   orb %a1@+,%d0
5714: 10c0                   moveb %d0,%a0@+
5716: 5489                   addql #2,%a1
5718: 548a                   addql #2,%a2
571a: d0fc 003e              addaw #62,%a0
571e: 1010                   moveb %a0@,%d0
5720: c01a                   andb %a2@+,%d0
5722: 8019                   orb %a1@+,%d0
5724: 10c0                   moveb %d0,%a0@+
5726: 1010                   moveb %a0@,%d0
5728: c01a                   andb %a2@+,%d0
572a: 8019                   orb %a1@+,%d0
572c: 10c0                   moveb %d0,%a0@+
572e: 5489                   addql #2,%a1
5730: 548a                   addql #2,%a2
5732: d0fc 003e              addaw #62,%a0
5736: 1010                   moveb %a0@,%d0
5738: c01a                   andb %a2@+,%d0
573a: 8019                   orb %a1@+,%d0
573c: 10c0                   moveb %d0,%a0@+
573e: 1010                   moveb %a0@,%d0
5740: c01a                   andb %a2@+,%d0
5742: 8019                   orb %a1@+,%d0
5744: 10c0                   moveb %d0,%a0@+
5746: 5489                   addql #2,%a1
5748: 548a                   addql #2,%a2
574a: d0fc 003e              addaw #62,%a0
574e: 1010                   moveb %a0@,%d0
5750: c01a                   andb %a2@+,%d0
5752: 8019                   orb %a1@+,%d0
5754: 10c0                   moveb %d0,%a0@+
5756: 1010                   moveb %a0@,%d0
5758: c01a                   andb %a2@+,%d0
575a: 8019                   orb %a1@+,%d0
575c: 10c0                   moveb %d0,%a0@+
575e: 5489                   addql #2,%a1
5760: 548a                   addql #2,%a2
5762: d0fc 003e              addaw #62,%a0
5766: 1010                   moveb %a0@,%d0
5768: c01a                   andb %a2@+,%d0
576a: 8019                   orb %a1@+,%d0
576c: 10c0                   moveb %d0,%a0@+
576e: 1010                   moveb %a0@,%d0
5770: c01a                   andb %a2@+,%d0
5772: 8019                   orb %a1@+,%d0
5774: 10c0                   moveb %d0,%a0@+
5776: 5489                   addql #2,%a1
5778: 548a                   addql #2,%a2
577a: d0fc 003e              addaw #62,%a0
577e: 1010                   moveb %a0@,%d0
5780: c01a                   andb %a2@+,%d0
5782: 8019                   orb %a1@+,%d0
5784: 10c0                   moveb %d0,%a0@+
5786: 1010                   moveb %a0@,%d0
5788: c01a                   andb %a2@+,%d0
578a: 8019                   orb %a1@+,%d0
578c: 10c0                   moveb %d0,%a0@+
578e: 5489                   addql #2,%a1
5790: 548a                   addql #2,%a2
5792: d0fc 003e              addaw #62,%a0
5796: 1010                   moveb %a0@,%d0
5798: c01a                   andb %a2@+,%d0
579a: 8019                   orb %a1@+,%d0
579c: 10c0                   moveb %d0,%a0@+
579e: 1010                   moveb %a0@,%d0
57a0: c01a                   andb %a2@+,%d0
57a2: 8019                   orb %a1@+,%d0
57a4: 10c0                   moveb %d0,%a0@+
57a6: 5489                   addql #2,%a1
57a8: 548a                   addql #2,%a2
57aa: d0fc 003e              addaw #62,%a0
57ae: 1010                   moveb %a0@,%d0
57b0: c01a                   andb %a2@+,%d0
57b2: 8019                   orb %a1@+,%d0
57b4: 10c0                   moveb %d0,%a0@+
57b6: 1010                   moveb %a0@,%d0
57b8: c01a                   andb %a2@+,%d0
57ba: 8019                   orb %a1@+,%d0
57bc: 10c0                   moveb %d0,%a0@+
57be: 5489                   addql #2,%a1
57c0: 548a                   addql #2,%a2
57c2: d0fc 003e              addaw #62,%a0
57c6: 1010                   moveb %a0@,%d0
57c8: c01a                   andb %a2@+,%d0
57ca: 8019                   orb %a1@+,%d0
57cc: 10c0                   moveb %d0,%a0@+
57ce: 1010                   moveb %a0@,%d0
57d0: c01a                   andb %a2@+,%d0
57d2: 8019                   orb %a1@+,%d0
57d4: 10c0                   moveb %d0,%a0@+
57d6: 5489                   addql #2,%a1
57d8: 548a                   addql #2,%a2
57da: d0fc 003e              addaw #62,%a0
57de: 1010                   moveb %a0@,%d0
57e0: c01a                   andb %a2@+,%d0
57e2: 8019                   orb %a1@+,%d0
57e4: 10c0                   moveb %d0,%a0@+
57e6: 1010                   moveb %a0@,%d0
57e8: c01a                   andb %a2@+,%d0
57ea: 8019                   orb %a1@+,%d0
57ec: 10c0                   moveb %d0,%a0@+
57ee: 5489                   addql #2,%a1
57f0: 548a                   addql #2,%a2
57f2: d0fc 003e              addaw #62,%a0
57f6: 1010                   moveb %a0@,%d0
57f8: c01a                   andb %a2@+,%d0
57fa: 8019                   orb %a1@+,%d0
57fc: 10c0                   moveb %d0,%a0@+
57fe: 1010                   moveb %a0@,%d0
5800: c01a                   andb %a2@+,%d0
5802: 8019                   orb %a1@+,%d0
5804: 10c0                   moveb %d0,%a0@+
5806: 5489                   addql #2,%a1
5808: 548a                   addql #2,%a2
580a: d0fc 003e              addaw #62,%a0
580e: 1010                   moveb %a0@,%d0
5810: c01a                   andb %a2@+,%d0
5812: 8019                   orb %a1@+,%d0
5814: 10c0                   moveb %d0,%a0@+
5816: 1010                   moveb %a0@,%d0
5818: c01a                   andb %a2@+,%d0
581a: 8019                   orb %a1@+,%d0
581c: 10c0                   moveb %d0,%a0@+
581e: 5489                   addql #2,%a1
5820: 548a                   addql #2,%a2
5822: d0fc 003e              addaw #62,%a0
5826: 1010                   moveb %a0@,%d0
5828: c01a                   andb %a2@+,%d0
582a: 8019                   orb %a1@+,%d0
582c: 10c0                   moveb %d0,%a0@+
582e: 1010                   moveb %a0@,%d0
5830: c01a                   andb %a2@+,%d0
5832: 8019                   orb %a1@+,%d0
5834: 10c0                   moveb %d0,%a0@+
5836: 5489                   addql #2,%a1
5838: 548a                   addql #2,%a2
583a: d0fc 003e              addaw #62,%a0
583e: 1010                   moveb %a0@,%d0
5840: c01a                   andb %a2@+,%d0
5842: 8019                   orb %a1@+,%d0
5844: 10c0                   moveb %d0,%a0@+
5846: 1010                   moveb %a0@,%d0
5848: c01a                   andb %a2@+,%d0
584a: 8019                   orb %a1@+,%d0
584c: 10c0                   moveb %d0,%a0@+
584e: 5489                   addql #2,%a1
5850: 548a                   addql #2,%a2
5852: d0fc 003e              addaw #62,%a0
5856: 1010                   moveb %a0@,%d0
5858: c01a                   andb %a2@+,%d0
585a: 8019                   orb %a1@+,%d0
585c: 10c0                   moveb %d0,%a0@+
585e: 1010                   moveb %a0@,%d0
5860: c01a                   andb %a2@+,%d0
5862: 8019                   orb %a1@+,%d0
5864: 10c0                   moveb %d0,%a0@+
5866: 5489                   addql #2,%a1
5868: 548a                   addql #2,%a2
586a: d0fc 003e              addaw #62,%a0
586e: 1010                   moveb %a0@,%d0
5870: c01a                   andb %a2@+,%d0
5872: 8019                   orb %a1@+,%d0
5874: 10c0                   moveb %d0,%a0@+
5876: 1010                   moveb %a0@,%d0
5878: c01a                   andb %a2@+,%d0
587a: 8019                   orb %a1@+,%d0
587c: 10c0                   moveb %d0,%a0@+
587e: 5489                   addql #2,%a1
5880: 548a                   addql #2,%a2
5882: d0fc 003e              addaw #62,%a0
5886: 1010                   moveb %a0@,%d0
5888: c01a                   andb %a2@+,%d0
588a: 8019                   orb %a1@+,%d0
588c: 10c0                   moveb %d0,%a0@+
588e: 1010                   moveb %a0@,%d0
5890: c01a                   andb %a2@+,%d0
5892: 8019                   orb %a1@+,%d0
5894: 10c0                   moveb %d0,%a0@+
5896: 5489                   addql #2,%a1
5898: 548a                   addql #2,%a2
589a: d0fc 003e              addaw #62,%a0
589e: 1010                   moveb %a0@,%d0
58a0: c01a                   andb %a2@+,%d0
58a2: 8019                   orb %a1@+,%d0
58a4: 10c0                   moveb %d0,%a0@+
58a6: 1010                   moveb %a0@,%d0
58a8: c01a                   andb %a2@+,%d0
58aa: 8019                   orb %a1@+,%d0
58ac: 10c0                   moveb %d0,%a0@+
58ae: 5489                   addql #2,%a1
58b0: 548a                   addql #2,%a2
58b2: d0fc 003e              addaw #62,%a0
58b6: 1010                   moveb %a0@,%d0
58b8: c01a                   andb %a2@+,%d0
58ba: 8019                   orb %a1@+,%d0
58bc: 10c0                   moveb %d0,%a0@+
58be: 1010                   moveb %a0@,%d0
58c0: c01a                   andb %a2@+,%d0
58c2: 8019                   orb %a1@+,%d0
58c4: 10c0                   moveb %d0,%a0@+
58c6: 5489                   addql #2,%a1
58c8: 548a                   addql #2,%a2
58ca: d0fc 003e              addaw #62,%a0
58ce: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
58d2: dffc 0000 000c         addal #12,%sp
58d8: 6000 053e              braw 0x5e18
58dc: 0c40 0028              cmpiw #40,%d0
58e0: 6600 027a              bnew 0x5b5c
58e4: 202d a1ce              movel %a5@(-24114),%d0
58e8: 0680 0000 4e00         addil #19968,%d0
58ee: 0680 0000 0028         addil #40,%d0
58f4: 2f00                   movel %d0,%sp@-
58f6: 2f2e 000c              movel %fp@(12),%sp@-
58fa: 2f2e 0008              movel %fp@(8),%sp@-
58fe: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
5902: 246f 0010              moveal %sp@(16),%a2
5906: 226f 0014              moveal %sp@(20),%a1
590a: 206f 0018              moveal %sp@(24),%a0
590e: 1010                   moveb %a0@,%d0
5910: c01a                   andb %a2@+,%d0
5912: 8019                   orb %a1@+,%d0
5914: 10c0                   moveb %d0,%a0@+
5916: 1010                   moveb %a0@,%d0
5918: c01a                   andb %a2@+,%d0
591a: 8019                   orb %a1@+,%d0
591c: 10c0                   moveb %d0,%a0@+
591e: 5489                   addql #2,%a1
5920: 548a                   addql #2,%a2
5922: d0fc 003e              addaw #62,%a0
5926: 1010                   moveb %a0@,%d0
5928: c01a                   andb %a2@+,%d0
592a: 8019                   orb %a1@+,%d0
592c: 10c0                   moveb %d0,%a0@+
592e: 1010                   moveb %a0@,%d0
5930: c01a                   andb %a2@+,%d0
5932: 8019                   orb %a1@+,%d0
5934: 10c0                   moveb %d0,%a0@+
5936: 5489                   addql #2,%a1
5938: 548a                   addql #2,%a2
593a: d0fc 003e              addaw #62,%a0
593e: 1010                   moveb %a0@,%d0
5940: c01a                   andb %a2@+,%d0
5942: 8019                   orb %a1@+,%d0
5944: 10c0                   moveb %d0,%a0@+
5946: 1010                   moveb %a0@,%d0
5948: c01a                   andb %a2@+,%d0
594a: 8019                   orb %a1@+,%d0
594c: 10c0                   moveb %d0,%a0@+
594e: 5489                   addql #2,%a1
5950: 548a                   addql #2,%a2
5952: d0fc 003e              addaw #62,%a0
5956: 1010                   moveb %a0@,%d0
5958: c01a                   andb %a2@+,%d0
595a: 8019                   orb %a1@+,%d0
595c: 10c0                   moveb %d0,%a0@+
595e: 1010                   moveb %a0@,%d0
5960: c01a                   andb %a2@+,%d0
5962: 8019                   orb %a1@+,%d0
5964: 10c0                   moveb %d0,%a0@+
5966: 5489                   addql #2,%a1
5968: 548a                   addql #2,%a2
596a: d0fc 003e              addaw #62,%a0
596e: 1010                   moveb %a0@,%d0
5970: c01a                   andb %a2@+,%d0
5972: 8019                   orb %a1@+,%d0
5974: 10c0                   moveb %d0,%a0@+
5976: 1010                   moveb %a0@,%d0
5978: c01a                   andb %a2@+,%d0
597a: 8019                   orb %a1@+,%d0
597c: 10c0                   moveb %d0,%a0@+
597e: 5489                   addql #2,%a1
5980: 548a                   addql #2,%a2
5982: d0fc 003e              addaw #62,%a0
5986: 1010                   moveb %a0@,%d0
5988: c01a                   andb %a2@+,%d0
598a: 8019                   orb %a1@+,%d0
598c: 10c0                   moveb %d0,%a0@+
598e: 1010                   moveb %a0@,%d0
5990: c01a                   andb %a2@+,%d0
5992: 8019                   orb %a1@+,%d0
5994: 10c0                   moveb %d0,%a0@+
5996: 5489                   addql #2,%a1
5998: 548a                   addql #2,%a2
599a: d0fc 003e              addaw #62,%a0
599e: 1010                   moveb %a0@,%d0
59a0: c01a                   andb %a2@+,%d0
59a2: 8019                   orb %a1@+,%d0
59a4: 10c0                   moveb %d0,%a0@+
59a6: 1010                   moveb %a0@,%d0
59a8: c01a                   andb %a2@+,%d0
59aa: 8019                   orb %a1@+,%d0
59ac: 10c0                   moveb %d0,%a0@+
59ae: 5489                   addql #2,%a1
59b0: 548a                   addql #2,%a2
59b2: d0fc 003e              addaw #62,%a0
59b6: 1010                   moveb %a0@,%d0
59b8: c01a                   andb %a2@+,%d0
59ba: 8019                   orb %a1@+,%d0
59bc: 10c0                   moveb %d0,%a0@+
59be: 1010                   moveb %a0@,%d0
59c0: c01a                   andb %a2@+,%d0
59c2: 8019                   orb %a1@+,%d0
59c4: 10c0                   moveb %d0,%a0@+
59c6: 5489                   addql #2,%a1
59c8: 548a                   addql #2,%a2
59ca: d0fc 003e              addaw #62,%a0
59ce: 1010                   moveb %a0@,%d0
59d0: c01a                   andb %a2@+,%d0
59d2: 8019                   orb %a1@+,%d0
59d4: 10c0                   moveb %d0,%a0@+
59d6: 1010                   moveb %a0@,%d0
59d8: c01a                   andb %a2@+,%d0
59da: 8019                   orb %a1@+,%d0
59dc: 10c0                   moveb %d0,%a0@+
59de: 5489                   addql #2,%a1
59e0: 548a                   addql #2,%a2
59e2: d0fc 003e              addaw #62,%a0
59e6: 1010                   moveb %a0@,%d0
59e8: c01a                   andb %a2@+,%d0
59ea: 8019                   orb %a1@+,%d0
59ec: 10c0                   moveb %d0,%a0@+
59ee: 1010                   moveb %a0@,%d0
59f0: c01a                   andb %a2@+,%d0
59f2: 8019                   orb %a1@+,%d0
59f4: 10c0                   moveb %d0,%a0@+
59f6: 5489                   addql #2,%a1
59f8: 548a                   addql #2,%a2
59fa: d0fc 003e              addaw #62,%a0
59fe: 1010                   moveb %a0@,%d0
5a00: c01a                   andb %a2@+,%d0
5a02: 8019                   orb %a1@+,%d0
5a04: 10c0                   moveb %d0,%a0@+
5a06: 1010                   moveb %a0@,%d0
5a08: c01a                   andb %a2@+,%d0
5a0a: 8019                   orb %a1@+,%d0
5a0c: 10c0                   moveb %d0,%a0@+
5a0e: 5489                   addql #2,%a1
5a10: 548a                   addql #2,%a2
5a12: d0fc 003e              addaw #62,%a0
5a16: 1010                   moveb %a0@,%d0
5a18: c01a                   andb %a2@+,%d0
5a1a: 8019                   orb %a1@+,%d0
5a1c: 10c0                   moveb %d0,%a0@+
5a1e: 1010                   moveb %a0@,%d0
5a20: c01a                   andb %a2@+,%d0
5a22: 8019                   orb %a1@+,%d0
5a24: 10c0                   moveb %d0,%a0@+
5a26: 5489                   addql #2,%a1
5a28: 548a                   addql #2,%a2
5a2a: d0fc 003e              addaw #62,%a0
5a2e: 1010                   moveb %a0@,%d0
5a30: c01a                   andb %a2@+,%d0
5a32: 8019                   orb %a1@+,%d0
5a34: 10c0                   moveb %d0,%a0@+
5a36: 1010                   moveb %a0@,%d0
5a38: c01a                   andb %a2@+,%d0
5a3a: 8019                   orb %a1@+,%d0
5a3c: 10c0                   moveb %d0,%a0@+
5a3e: 5489                   addql #2,%a1
5a40: 548a                   addql #2,%a2
5a42: d0fc 003e              addaw #62,%a0
5a46: 1010                   moveb %a0@,%d0
5a48: c01a                   andb %a2@+,%d0
5a4a: 8019                   orb %a1@+,%d0
5a4c: 10c0                   moveb %d0,%a0@+
5a4e: 1010                   moveb %a0@,%d0
5a50: c01a                   andb %a2@+,%d0
5a52: 8019                   orb %a1@+,%d0
5a54: 10c0                   moveb %d0,%a0@+
5a56: 5489                   addql #2,%a1
5a58: 548a                   addql #2,%a2
5a5a: d0fc 003e              addaw #62,%a0
5a5e: 1010                   moveb %a0@,%d0
5a60: c01a                   andb %a2@+,%d0
5a62: 8019                   orb %a1@+,%d0
5a64: 10c0                   moveb %d0,%a0@+
5a66: 1010                   moveb %a0@,%d0
5a68: c01a                   andb %a2@+,%d0
5a6a: 8019                   orb %a1@+,%d0
5a6c: 10c0                   moveb %d0,%a0@+
5a6e: 5489                   addql #2,%a1
5a70: 548a                   addql #2,%a2
5a72: d0fc 003e              addaw #62,%a0
5a76: 1010                   moveb %a0@,%d0
5a78: c01a                   andb %a2@+,%d0
5a7a: 8019                   orb %a1@+,%d0
5a7c: 10c0                   moveb %d0,%a0@+
5a7e: 1010                   moveb %a0@,%d0
5a80: c01a                   andb %a2@+,%d0
5a82: 8019                   orb %a1@+,%d0
5a84: 10c0                   moveb %d0,%a0@+
5a86: 5489                   addql #2,%a1
5a88: 548a                   addql #2,%a2
5a8a: d0fc 003e              addaw #62,%a0
5a8e: 1010                   moveb %a0@,%d0
5a90: c01a                   andb %a2@+,%d0
5a92: 8019                   orb %a1@+,%d0
5a94: 10c0                   moveb %d0,%a0@+
5a96: 1010                   moveb %a0@,%d0
5a98: c01a                   andb %a2@+,%d0
5a9a: 8019                   orb %a1@+,%d0
5a9c: 10c0                   moveb %d0,%a0@+
5a9e: 5489                   addql #2,%a1
5aa0: 548a                   addql #2,%a2
5aa2: d0fc 003e              addaw #62,%a0
5aa6: 1010                   moveb %a0@,%d0
5aa8: c01a                   andb %a2@+,%d0
5aaa: 8019                   orb %a1@+,%d0
5aac: 10c0                   moveb %d0,%a0@+
5aae: 1010                   moveb %a0@,%d0
5ab0: c01a                   andb %a2@+,%d0
5ab2: 8019                   orb %a1@+,%d0
5ab4: 10c0                   moveb %d0,%a0@+
5ab6: 5489                   addql #2,%a1
5ab8: 548a                   addql #2,%a2
5aba: d0fc 003e              addaw #62,%a0
5abe: 1010                   moveb %a0@,%d0
5ac0: c01a                   andb %a2@+,%d0
5ac2: 8019                   orb %a1@+,%d0
5ac4: 10c0                   moveb %d0,%a0@+
5ac6: 1010                   moveb %a0@,%d0
5ac8: c01a                   andb %a2@+,%d0
5aca: 8019                   orb %a1@+,%d0
5acc: 10c0                   moveb %d0,%a0@+
5ace: 5489                   addql #2,%a1
5ad0: 548a                   addql #2,%a2
5ad2: d0fc 003e              addaw #62,%a0
5ad6: 1010                   moveb %a0@,%d0
5ad8: c01a                   andb %a2@+,%d0
5ada: 8019                   orb %a1@+,%d0
5adc: 10c0                   moveb %d0,%a0@+
5ade: 1010                   moveb %a0@,%d0
5ae0: c01a                   andb %a2@+,%d0
5ae2: 8019                   orb %a1@+,%d0
5ae4: 10c0                   moveb %d0,%a0@+
5ae6: 5489                   addql #2,%a1
5ae8: 548a                   addql #2,%a2
5aea: d0fc 003e              addaw #62,%a0
5aee: 1010                   moveb %a0@,%d0
5af0: c01a                   andb %a2@+,%d0
5af2: 8019                   orb %a1@+,%d0
5af4: 10c0                   moveb %d0,%a0@+
5af6: 1010                   moveb %a0@,%d0
5af8: c01a                   andb %a2@+,%d0
5afa: 8019                   orb %a1@+,%d0
5afc: 10c0                   moveb %d0,%a0@+
5afe: 5489                   addql #2,%a1
5b00: 548a                   addql #2,%a2
5b02: d0fc 003e              addaw #62,%a0
5b06: 1010                   moveb %a0@,%d0
5b08: c01a                   andb %a2@+,%d0
5b0a: 8019                   orb %a1@+,%d0
5b0c: 10c0                   moveb %d0,%a0@+
5b0e: 1010                   moveb %a0@,%d0
5b10: c01a                   andb %a2@+,%d0
5b12: 8019                   orb %a1@+,%d0
5b14: 10c0                   moveb %d0,%a0@+
5b16: 5489                   addql #2,%a1
5b18: 548a                   addql #2,%a2
5b1a: d0fc 003e              addaw #62,%a0
5b1e: 1010                   moveb %a0@,%d0
5b20: c01a                   andb %a2@+,%d0
5b22: 8019                   orb %a1@+,%d0
5b24: 10c0                   moveb %d0,%a0@+
5b26: 1010                   moveb %a0@,%d0
5b28: c01a                   andb %a2@+,%d0
5b2a: 8019                   orb %a1@+,%d0
5b2c: 10c0                   moveb %d0,%a0@+
5b2e: 5489                   addql #2,%a1
5b30: 548a                   addql #2,%a2
5b32: d0fc 003e              addaw #62,%a0
5b36: 1010                   moveb %a0@,%d0
5b38: c01a                   andb %a2@+,%d0
5b3a: 8019                   orb %a1@+,%d0
5b3c: 10c0                   moveb %d0,%a0@+
5b3e: 1010                   moveb %a0@,%d0
5b40: c01a                   andb %a2@+,%d0
5b42: 8019                   orb %a1@+,%d0
5b44: 10c0                   moveb %d0,%a0@+
5b46: 5489                   addql #2,%a1
5b48: 548a                   addql #2,%a2
5b4a: d0fc 003e              addaw #62,%a0
5b4e: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
5b52: dffc 0000 000c         addal #12,%sp
5b58: 6000 02be              braw 0x5e18
5b5c: 0c40 0029              cmpiw #41,%d0
5b60: 6600 01ba              bnew 0x5d1c
5b64: 202d a1ce              movel %a5@(-24114),%d0
5b68: 0680 0000 5000         addil #20480,%d0
5b6e: 0680 0000 0028         addil #40,%d0
5b74: 2f00                   movel %d0,%sp@-
5b76: 2f2e 000c              movel %fp@(12),%sp@-
5b7a: 2f2e 0008              movel %fp@(8),%sp@-
5b7e: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
5b82: 246f 0010              moveal %sp@(16),%a2
5b86: 226f 0014              moveal %sp@(20),%a1
5b8a: 206f 0018              moveal %sp@(24),%a0
5b8e: 1010                   moveb %a0@,%d0
5b90: c01a                   andb %a2@+,%d0
5b92: 8019                   orb %a1@+,%d0
5b94: 10c0                   moveb %d0,%a0@+
5b96: 1010                   moveb %a0@,%d0
5b98: c01a                   andb %a2@+,%d0
5b9a: 8019                   orb %a1@+,%d0
5b9c: 10c0                   moveb %d0,%a0@+
5b9e: 5489                   addql #2,%a1
5ba0: 548a                   addql #2,%a2
5ba2: d0fc 003e              addaw #62,%a0
5ba6: 1010                   moveb %a0@,%d0
5ba8: c01a                   andb %a2@+,%d0
5baa: 8019                   orb %a1@+,%d0
5bac: 10c0                   moveb %d0,%a0@+
5bae: 1010                   moveb %a0@,%d0
5bb0: c01a                   andb %a2@+,%d0
5bb2: 8019                   orb %a1@+,%d0
5bb4: 10c0                   moveb %d0,%a0@+
5bb6: 5489                   addql #2,%a1
5bb8: 548a                   addql #2,%a2
5bba: d0fc 003e              addaw #62,%a0
5bbe: 1010                   moveb %a0@,%d0
5bc0: c01a                   andb %a2@+,%d0
5bc2: 8019                   orb %a1@+,%d0
5bc4: 10c0                   moveb %d0,%a0@+
5bc6: 1010                   moveb %a0@,%d0
5bc8: c01a                   andb %a2@+,%d0
5bca: 8019                   orb %a1@+,%d0
5bcc: 10c0                   moveb %d0,%a0@+
5bce: 5489                   addql #2,%a1
5bd0: 548a                   addql #2,%a2
5bd2: d0fc 003e              addaw #62,%a0
5bd6: 1010                   moveb %a0@,%d0
5bd8: c01a                   andb %a2@+,%d0
5bda: 8019                   orb %a1@+,%d0
5bdc: 10c0                   moveb %d0,%a0@+
5bde: 1010                   moveb %a0@,%d0
5be0: c01a                   andb %a2@+,%d0
5be2: 8019                   orb %a1@+,%d0
5be4: 10c0                   moveb %d0,%a0@+
5be6: 5489                   addql #2,%a1
5be8: 548a                   addql #2,%a2
5bea: d0fc 003e              addaw #62,%a0
5bee: 1010                   moveb %a0@,%d0
5bf0: c01a                   andb %a2@+,%d0
5bf2: 8019                   orb %a1@+,%d0
5bf4: 10c0                   moveb %d0,%a0@+
5bf6: 1010                   moveb %a0@,%d0
5bf8: c01a                   andb %a2@+,%d0
5bfa: 8019                   orb %a1@+,%d0
5bfc: 10c0                   moveb %d0,%a0@+
5bfe: 5489                   addql #2,%a1
5c00: 548a                   addql #2,%a2
5c02: d0fc 003e              addaw #62,%a0
5c06: 1010                   moveb %a0@,%d0
5c08: c01a                   andb %a2@+,%d0
5c0a: 8019                   orb %a1@+,%d0
5c0c: 10c0                   moveb %d0,%a0@+
5c0e: 1010                   moveb %a0@,%d0
5c10: c01a                   andb %a2@+,%d0
5c12: 8019                   orb %a1@+,%d0
5c14: 10c0                   moveb %d0,%a0@+
5c16: 5489                   addql #2,%a1
5c18: 548a                   addql #2,%a2
5c1a: d0fc 003e              addaw #62,%a0
5c1e: 1010                   moveb %a0@,%d0
5c20: c01a                   andb %a2@+,%d0
5c22: 8019                   orb %a1@+,%d0
5c24: 10c0                   moveb %d0,%a0@+
5c26: 1010                   moveb %a0@,%d0
5c28: c01a                   andb %a2@+,%d0
5c2a: 8019                   orb %a1@+,%d0
5c2c: 10c0                   moveb %d0,%a0@+
5c2e: 5489                   addql #2,%a1
5c30: 548a                   addql #2,%a2
5c32: d0fc 003e              addaw #62,%a0
5c36: 1010                   moveb %a0@,%d0
5c38: c01a                   andb %a2@+,%d0
5c3a: 8019                   orb %a1@+,%d0
5c3c: 10c0                   moveb %d0,%a0@+
5c3e: 1010                   moveb %a0@,%d0
5c40: c01a                   andb %a2@+,%d0
5c42: 8019                   orb %a1@+,%d0
5c44: 10c0                   moveb %d0,%a0@+
5c46: 5489                   addql #2,%a1
5c48: 548a                   addql #2,%a2
5c4a: d0fc 003e              addaw #62,%a0
5c4e: 1010                   moveb %a0@,%d0
5c50: c01a                   andb %a2@+,%d0
5c52: 8019                   orb %a1@+,%d0
5c54: 10c0                   moveb %d0,%a0@+
5c56: 1010                   moveb %a0@,%d0
5c58: c01a                   andb %a2@+,%d0
5c5a: 8019                   orb %a1@+,%d0
5c5c: 10c0                   moveb %d0,%a0@+
5c5e: 5489                   addql #2,%a1
5c60: 548a                   addql #2,%a2
5c62: d0fc 003e              addaw #62,%a0
5c66: 1010                   moveb %a0@,%d0
5c68: c01a                   andb %a2@+,%d0
5c6a: 8019                   orb %a1@+,%d0
5c6c: 10c0                   moveb %d0,%a0@+
5c6e: 1010                   moveb %a0@,%d0
5c70: c01a                   andb %a2@+,%d0
5c72: 8019                   orb %a1@+,%d0
5c74: 10c0                   moveb %d0,%a0@+
5c76: 5489                   addql #2,%a1
5c78: 548a                   addql #2,%a2
5c7a: d0fc 003e              addaw #62,%a0
5c7e: 1010                   moveb %a0@,%d0
5c80: c01a                   andb %a2@+,%d0
5c82: 8019                   orb %a1@+,%d0
5c84: 10c0                   moveb %d0,%a0@+
5c86: 1010                   moveb %a0@,%d0
5c88: c01a                   andb %a2@+,%d0
5c8a: 8019                   orb %a1@+,%d0
5c8c: 10c0                   moveb %d0,%a0@+
5c8e: 5489                   addql #2,%a1
5c90: 548a                   addql #2,%a2
5c92: d0fc 003e              addaw #62,%a0
5c96: 1010                   moveb %a0@,%d0
5c98: c01a                   andb %a2@+,%d0
5c9a: 8019                   orb %a1@+,%d0
5c9c: 10c0                   moveb %d0,%a0@+
5c9e: 1010                   moveb %a0@,%d0
5ca0: c01a                   andb %a2@+,%d0
5ca2: 8019                   orb %a1@+,%d0
5ca4: 10c0                   moveb %d0,%a0@+
5ca6: 5489                   addql #2,%a1
5ca8: 548a                   addql #2,%a2
5caa: d0fc 003e              addaw #62,%a0
5cae: 1010                   moveb %a0@,%d0
5cb0: c01a                   andb %a2@+,%d0
5cb2: 8019                   orb %a1@+,%d0
5cb4: 10c0                   moveb %d0,%a0@+
5cb6: 1010                   moveb %a0@,%d0
5cb8: c01a                   andb %a2@+,%d0
5cba: 8019                   orb %a1@+,%d0
5cbc: 10c0                   moveb %d0,%a0@+
5cbe: 5489                   addql #2,%a1
5cc0: 548a                   addql #2,%a2
5cc2: d0fc 003e              addaw #62,%a0
5cc6: 1010                   moveb %a0@,%d0
5cc8: c01a                   andb %a2@+,%d0
5cca: 8019                   orb %a1@+,%d0
5ccc: 10c0                   moveb %d0,%a0@+
5cce: 1010                   moveb %a0@,%d0
5cd0: c01a                   andb %a2@+,%d0
5cd2: 8019                   orb %a1@+,%d0
5cd4: 10c0                   moveb %d0,%a0@+
5cd6: 5489                   addql #2,%a1
5cd8: 548a                   addql #2,%a2
5cda: d0fc 003e              addaw #62,%a0
5cde: 1010                   moveb %a0@,%d0
5ce0: c01a                   andb %a2@+,%d0
5ce2: 8019                   orb %a1@+,%d0
5ce4: 10c0                   moveb %d0,%a0@+
5ce6: 1010                   moveb %a0@,%d0
5ce8: c01a                   andb %a2@+,%d0
5cea: 8019                   orb %a1@+,%d0
5cec: 10c0                   moveb %d0,%a0@+
5cee: 5489                   addql #2,%a1
5cf0: 548a                   addql #2,%a2
5cf2: d0fc 003e              addaw #62,%a0
5cf6: 1010                   moveb %a0@,%d0
5cf8: c01a                   andb %a2@+,%d0
5cfa: 8019                   orb %a1@+,%d0
5cfc: 10c0                   moveb %d0,%a0@+
5cfe: 1010                   moveb %a0@,%d0
5d00: c01a                   andb %a2@+,%d0
5d02: 8019                   orb %a1@+,%d0
5d04: 10c0                   moveb %d0,%a0@+
5d06: 5489                   addql #2,%a1
5d08: 548a                   addql #2,%a2
5d0a: d0fc 003e              addaw #62,%a0
5d0e: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
5d12: dffc 0000 000c         addal #12,%sp
5d18: 6000 00fe              braw 0x5e18
5d1c: 0c40 002a              cmpiw #42,%d0
5d20: 6600 00f6              bnew 0x5e18
5d24: 202d a1ce              movel %a5@(-24114),%d0
5d28: 0680 0000 5200         addil #20992,%d0
5d2e: 0680 0000 0028         addil #40,%d0
5d34: 2f00                   movel %d0,%sp@-
5d36: 2f2e 000c              movel %fp@(12),%sp@-
5d3a: 2f2e 0008              movel %fp@(8),%sp@-
5d3e: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
5d42: 246f 0010              moveal %sp@(16),%a2
5d46: 226f 0014              moveal %sp@(20),%a1
5d4a: 206f 0018              moveal %sp@(24),%a0
5d4e: 1010                   moveb %a0@,%d0
5d50: c01a                   andb %a2@+,%d0
5d52: 8019                   orb %a1@+,%d0
5d54: 10c0                   moveb %d0,%a0@+
5d56: 1010                   moveb %a0@,%d0
5d58: c01a                   andb %a2@+,%d0
5d5a: 8019                   orb %a1@+,%d0
5d5c: 10c0                   moveb %d0,%a0@+
5d5e: 5489                   addql #2,%a1
5d60: 548a                   addql #2,%a2
5d62: d0fc 003e              addaw #62,%a0
5d66: 1010                   moveb %a0@,%d0
5d68: c01a                   andb %a2@+,%d0
5d6a: 8019                   orb %a1@+,%d0
5d6c: 10c0                   moveb %d0,%a0@+
5d6e: 1010                   moveb %a0@,%d0
5d70: c01a                   andb %a2@+,%d0
5d72: 8019                   orb %a1@+,%d0
5d74: 10c0                   moveb %d0,%a0@+
5d76: 5489                   addql #2,%a1
5d78: 548a                   addql #2,%a2
5d7a: d0fc 003e              addaw #62,%a0
5d7e: 1010                   moveb %a0@,%d0
5d80: c01a                   andb %a2@+,%d0
5d82: 8019                   orb %a1@+,%d0
5d84: 10c0                   moveb %d0,%a0@+
5d86: 1010                   moveb %a0@,%d0
5d88: c01a                   andb %a2@+,%d0
5d8a: 8019                   orb %a1@+,%d0
5d8c: 10c0                   moveb %d0,%a0@+
5d8e: 5489                   addql #2,%a1
5d90: 548a                   addql #2,%a2
5d92: d0fc 003e              addaw #62,%a0
5d96: 1010                   moveb %a0@,%d0
5d98: c01a                   andb %a2@+,%d0
5d9a: 8019                   orb %a1@+,%d0
5d9c: 10c0                   moveb %d0,%a0@+
5d9e: 1010                   moveb %a0@,%d0
5da0: c01a                   andb %a2@+,%d0
5da2: 8019                   orb %a1@+,%d0
5da4: 10c0                   moveb %d0,%a0@+
5da6: 5489                   addql #2,%a1
5da8: 548a                   addql #2,%a2
5daa: d0fc 003e              addaw #62,%a0
5dae: 1010                   moveb %a0@,%d0
5db0: c01a                   andb %a2@+,%d0
5db2: 8019                   orb %a1@+,%d0
5db4: 10c0                   moveb %d0,%a0@+
5db6: 1010                   moveb %a0@,%d0
5db8: c01a                   andb %a2@+,%d0
5dba: 8019                   orb %a1@+,%d0
5dbc: 10c0                   moveb %d0,%a0@+
5dbe: 5489                   addql #2,%a1
5dc0: 548a                   addql #2,%a2
5dc2: d0fc 003e              addaw #62,%a0
5dc6: 1010                   moveb %a0@,%d0
5dc8: c01a                   andb %a2@+,%d0
5dca: 8019                   orb %a1@+,%d0
5dcc: 10c0                   moveb %d0,%a0@+
5dce: 1010                   moveb %a0@,%d0
5dd0: c01a                   andb %a2@+,%d0
5dd2: 8019                   orb %a1@+,%d0
5dd4: 10c0                   moveb %d0,%a0@+
5dd6: 5489                   addql #2,%a1
5dd8: 548a                   addql #2,%a2
5dda: d0fc 003e              addaw #62,%a0
5dde: 1010                   moveb %a0@,%d0
5de0: c01a                   andb %a2@+,%d0
5de2: 8019                   orb %a1@+,%d0
5de4: 10c0                   moveb %d0,%a0@+
5de6: 1010                   moveb %a0@,%d0
5de8: c01a                   andb %a2@+,%d0
5dea: 8019                   orb %a1@+,%d0
5dec: 10c0                   moveb %d0,%a0@+
5dee: 5489                   addql #2,%a1
5df0: 548a                   addql #2,%a2
5df2: d0fc 003e              addaw #62,%a0
5df6: 1010                   moveb %a0@,%d0
5df8: c01a                   andb %a2@+,%d0
5dfa: 8019                   orb %a1@+,%d0
5dfc: 10c0                   moveb %d0,%a0@+
5dfe: 1010                   moveb %a0@,%d0
5e00: c01a                   andb %a2@+,%d0
5e02: 8019                   orb %a1@+,%d0
5e04: 10c0                   moveb %d0,%a0@+
5e06: 5489                   addql #2,%a1
5e08: 548a                   addql #2,%a2
5e0a: d0fc 003e              addaw #62,%a0
5e0e: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
5e12: dffc 0000 000c         addal #12,%sp
5e18: 6000 09f6              braw 0x6810
5e1c: 0c40 0029              cmpiw #41,%d0
5e20: 6600 09ee              bnew 0x6810
5e24: 302e 0010              movew %fp@(16),%d0
5e28: 0c40 0001              cmpiw #1,%d0
5e2c: 6d00 0248              bltw 0x6076
5e30: 0c40 0027              cmpiw #39,%d0
5e34: 6e00 0240              bgtw 0x6076
5e38: 302e 0010              movew %fp@(16),%d0
5e3c: 5340                   subqw #1,%d0
5e3e: 7209                   moveq #9,%d1
5e40: e368                   lslw %d1,%d0
5e42: 48c0                   extl %d0
5e44: d0ad a1ce              addl %a5@(-24114),%d0
5e48: 0680 0000 0029         addil #41,%d0
5e4e: 2f00                   movel %d0,%sp@-
5e50: 2f2e 000c              movel %fp@(12),%sp@-
5e54: 2f2e 0008              movel %fp@(8),%sp@-
5e58: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
5e5c: 246f 0010              moveal %sp@(16),%a2
5e60: 226f 0014              moveal %sp@(20),%a1
5e64: 206f 0018              moveal %sp@(24),%a0
5e68: 1010                   moveb %a0@,%d0
5e6a: c01a                   andb %a2@+,%d0
5e6c: 8019                   orb %a1@+,%d0
5e6e: 10c0                   moveb %d0,%a0@+
5e70: 5689                   addql #3,%a1
5e72: 568a                   addql #3,%a2
5e74: d0fc 003f              addaw #63,%a0
5e78: 1010                   moveb %a0@,%d0
5e7a: c01a                   andb %a2@+,%d0
5e7c: 8019                   orb %a1@+,%d0
5e7e: 10c0                   moveb %d0,%a0@+
5e80: 5689                   addql #3,%a1
5e82: 568a                   addql #3,%a2
5e84: d0fc 003f              addaw #63,%a0
5e88: 1010                   moveb %a0@,%d0
5e8a: c01a                   andb %a2@+,%d0
5e8c: 8019                   orb %a1@+,%d0
5e8e: 10c0                   moveb %d0,%a0@+
5e90: 5689                   addql #3,%a1
5e92: 568a                   addql #3,%a2
5e94: d0fc 003f              addaw #63,%a0
5e98: 1010                   moveb %a0@,%d0
5e9a: c01a                   andb %a2@+,%d0
5e9c: 8019                   orb %a1@+,%d0
5e9e: 10c0                   moveb %d0,%a0@+
5ea0: 5689                   addql #3,%a1
5ea2: 568a                   addql #3,%a2
5ea4: d0fc 003f              addaw #63,%a0
5ea8: 1010                   moveb %a0@,%d0
5eaa: c01a                   andb %a2@+,%d0
5eac: 8019                   orb %a1@+,%d0
5eae: 10c0                   moveb %d0,%a0@+
5eb0: 5689                   addql #3,%a1
5eb2: 568a                   addql #3,%a2
5eb4: d0fc 003f              addaw #63,%a0
5eb8: 1010                   moveb %a0@,%d0
5eba: c01a                   andb %a2@+,%d0
5ebc: 8019                   orb %a1@+,%d0
5ebe: 10c0                   moveb %d0,%a0@+
5ec0: 5689                   addql #3,%a1
5ec2: 568a                   addql #3,%a2
5ec4: d0fc 003f              addaw #63,%a0
5ec8: 1010                   moveb %a0@,%d0
5eca: c01a                   andb %a2@+,%d0
5ecc: 8019                   orb %a1@+,%d0
5ece: 10c0                   moveb %d0,%a0@+
5ed0: 5689                   addql #3,%a1
5ed2: 568a                   addql #3,%a2
5ed4: d0fc 003f              addaw #63,%a0
5ed8: 1010                   moveb %a0@,%d0
5eda: c01a                   andb %a2@+,%d0
5edc: 8019                   orb %a1@+,%d0
5ede: 10c0                   moveb %d0,%a0@+
5ee0: 5689                   addql #3,%a1
5ee2: 568a                   addql #3,%a2
5ee4: d0fc 003f              addaw #63,%a0
5ee8: 1010                   moveb %a0@,%d0
5eea: c01a                   andb %a2@+,%d0
5eec: 8019                   orb %a1@+,%d0
5eee: 10c0                   moveb %d0,%a0@+
5ef0: 5689                   addql #3,%a1
5ef2: 568a                   addql #3,%a2
5ef4: d0fc 003f              addaw #63,%a0
5ef8: 1010                   moveb %a0@,%d0
5efa: c01a                   andb %a2@+,%d0
5efc: 8019                   orb %a1@+,%d0
5efe: 10c0                   moveb %d0,%a0@+
5f00: 5689                   addql #3,%a1
5f02: 568a                   addql #3,%a2
5f04: d0fc 003f              addaw #63,%a0
5f08: 1010                   moveb %a0@,%d0
5f0a: c01a                   andb %a2@+,%d0
5f0c: 8019                   orb %a1@+,%d0
5f0e: 10c0                   moveb %d0,%a0@+
5f10: 5689                   addql #3,%a1
5f12: 568a                   addql #3,%a2
5f14: d0fc 003f              addaw #63,%a0
5f18: 1010                   moveb %a0@,%d0
5f1a: c01a                   andb %a2@+,%d0
5f1c: 8019                   orb %a1@+,%d0
5f1e: 10c0                   moveb %d0,%a0@+
5f20: 5689                   addql #3,%a1
5f22: 568a                   addql #3,%a2
5f24: d0fc 003f              addaw #63,%a0
5f28: 1010                   moveb %a0@,%d0
5f2a: c01a                   andb %a2@+,%d0
5f2c: 8019                   orb %a1@+,%d0
5f2e: 10c0                   moveb %d0,%a0@+
5f30: 5689                   addql #3,%a1
5f32: 568a                   addql #3,%a2
5f34: d0fc 003f              addaw #63,%a0
5f38: 1010                   moveb %a0@,%d0
5f3a: c01a                   andb %a2@+,%d0
5f3c: 8019                   orb %a1@+,%d0
5f3e: 10c0                   moveb %d0,%a0@+
5f40: 5689                   addql #3,%a1
5f42: 568a                   addql #3,%a2
5f44: d0fc 003f              addaw #63,%a0
5f48: 1010                   moveb %a0@,%d0
5f4a: c01a                   andb %a2@+,%d0
5f4c: 8019                   orb %a1@+,%d0
5f4e: 10c0                   moveb %d0,%a0@+
5f50: 5689                   addql #3,%a1
5f52: 568a                   addql #3,%a2
5f54: d0fc 003f              addaw #63,%a0
5f58: 1010                   moveb %a0@,%d0
5f5a: c01a                   andb %a2@+,%d0
5f5c: 8019                   orb %a1@+,%d0
5f5e: 10c0                   moveb %d0,%a0@+
5f60: 5689                   addql #3,%a1
5f62: 568a                   addql #3,%a2
5f64: d0fc 003f              addaw #63,%a0
5f68: 1010                   moveb %a0@,%d0
5f6a: c01a                   andb %a2@+,%d0
5f6c: 8019                   orb %a1@+,%d0
5f6e: 10c0                   moveb %d0,%a0@+
5f70: 5689                   addql #3,%a1
5f72: 568a                   addql #3,%a2
5f74: d0fc 003f              addaw #63,%a0
5f78: 1010                   moveb %a0@,%d0
5f7a: c01a                   andb %a2@+,%d0
5f7c: 8019                   orb %a1@+,%d0
5f7e: 10c0                   moveb %d0,%a0@+
5f80: 5689                   addql #3,%a1
5f82: 568a                   addql #3,%a2
5f84: d0fc 003f              addaw #63,%a0
5f88: 1010                   moveb %a0@,%d0
5f8a: c01a                   andb %a2@+,%d0
5f8c: 8019                   orb %a1@+,%d0
5f8e: 10c0                   moveb %d0,%a0@+
5f90: 5689                   addql #3,%a1
5f92: 568a                   addql #3,%a2
5f94: d0fc 003f              addaw #63,%a0
5f98: 1010                   moveb %a0@,%d0
5f9a: c01a                   andb %a2@+,%d0
5f9c: 8019                   orb %a1@+,%d0
5f9e: 10c0                   moveb %d0,%a0@+
5fa0: 5689                   addql #3,%a1
5fa2: 568a                   addql #3,%a2
5fa4: d0fc 003f              addaw #63,%a0
5fa8: 1010                   moveb %a0@,%d0
5faa: c01a                   andb %a2@+,%d0
5fac: 8019                   orb %a1@+,%d0
5fae: 10c0                   moveb %d0,%a0@+
5fb0: 5689                   addql #3,%a1
5fb2: 568a                   addql #3,%a2
5fb4: d0fc 003f              addaw #63,%a0
5fb8: 1010                   moveb %a0@,%d0
5fba: c01a                   andb %a2@+,%d0
5fbc: 8019                   orb %a1@+,%d0
5fbe: 10c0                   moveb %d0,%a0@+
5fc0: 5689                   addql #3,%a1
5fc2: 568a                   addql #3,%a2
5fc4: d0fc 003f              addaw #63,%a0
5fc8: 1010                   moveb %a0@,%d0
5fca: c01a                   andb %a2@+,%d0
5fcc: 8019                   orb %a1@+,%d0
5fce: 10c0                   moveb %d0,%a0@+
5fd0: 5689                   addql #3,%a1
5fd2: 568a                   addql #3,%a2
5fd4: d0fc 003f              addaw #63,%a0
5fd8: 1010                   moveb %a0@,%d0
5fda: c01a                   andb %a2@+,%d0
5fdc: 8019                   orb %a1@+,%d0
5fde: 10c0                   moveb %d0,%a0@+
5fe0: 5689                   addql #3,%a1
5fe2: 568a                   addql #3,%a2
5fe4: d0fc 003f              addaw #63,%a0
5fe8: 1010                   moveb %a0@,%d0
5fea: c01a                   andb %a2@+,%d0
5fec: 8019                   orb %a1@+,%d0
5fee: 10c0                   moveb %d0,%a0@+
5ff0: 5689                   addql #3,%a1
5ff2: 568a                   addql #3,%a2
5ff4: d0fc 003f              addaw #63,%a0
5ff8: 1010                   moveb %a0@,%d0
5ffa: c01a                   andb %a2@+,%d0
5ffc: 8019                   orb %a1@+,%d0
5ffe: 10c0                   moveb %d0,%a0@+
6000: 5689                   addql #3,%a1
6002: 568a                   addql #3,%a2
6004: d0fc 003f              addaw #63,%a0
6008: 1010                   moveb %a0@,%d0
600a: c01a                   andb %a2@+,%d0
600c: 8019                   orb %a1@+,%d0
600e: 10c0                   moveb %d0,%a0@+
6010: 5689                   addql #3,%a1
6012: 568a                   addql #3,%a2
6014: d0fc 003f              addaw #63,%a0
6018: 1010                   moveb %a0@,%d0
601a: c01a                   andb %a2@+,%d0
601c: 8019                   orb %a1@+,%d0
601e: 10c0                   moveb %d0,%a0@+
6020: 5689                   addql #3,%a1
6022: 568a                   addql #3,%a2
6024: d0fc 003f              addaw #63,%a0
6028: 1010                   moveb %a0@,%d0
602a: c01a                   andb %a2@+,%d0
602c: 8019                   orb %a1@+,%d0
602e: 10c0                   moveb %d0,%a0@+
6030: 5689                   addql #3,%a1
6032: 568a                   addql #3,%a2
6034: d0fc 003f              addaw #63,%a0
6038: 1010                   moveb %a0@,%d0
603a: c01a                   andb %a2@+,%d0
603c: 8019                   orb %a1@+,%d0
603e: 10c0                   moveb %d0,%a0@+
6040: 5689                   addql #3,%a1
6042: 568a                   addql #3,%a2
6044: d0fc 003f              addaw #63,%a0
6048: 1010                   moveb %a0@,%d0
604a: c01a                   andb %a2@+,%d0
604c: 8019                   orb %a1@+,%d0
604e: 10c0                   moveb %d0,%a0@+
6050: 5689                   addql #3,%a1
6052: 568a                   addql #3,%a2
6054: d0fc 003f              addaw #63,%a0
6058: 1010                   moveb %a0@,%d0
605a: c01a                   andb %a2@+,%d0
605c: 8019                   orb %a1@+,%d0
605e: 10c0                   moveb %d0,%a0@+
6060: 5689                   addql #3,%a1
6062: 568a                   addql #3,%a2
6064: d0fc 003f              addaw #63,%a0
6068: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
606c: dffc 0000 000c         addal #12,%sp
6072: 6000 079c              braw 0x6810
6076: 0c40 005e              cmpiw #94,%d0
607a: 6600 00c4              bnew 0x6140
607e: 202d a1ce              movel %a5@(-24114),%d0
6082: 0680 0000 0029         addil #41,%d0
6088: 2f00                   movel %d0,%sp@-
608a: 202e 000c              movel %fp@(12),%d0
608e: 0680 0000 0060         addil #96,%d0
6094: 2f00                   movel %d0,%sp@-
6096: 202e 0008              movel %fp@(8),%d0
609a: 0680 0000 0060         addil #96,%d0
60a0: 2f00                   movel %d0,%sp@-
60a2: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
60a6: 246f 0010              moveal %sp@(16),%a2
60aa: 226f 0014              moveal %sp@(20),%a1
60ae: 206f 0018              moveal %sp@(24),%a0
60b2: 1010                   moveb %a0@,%d0
60b4: c01a                   andb %a2@+,%d0
60b6: 8019                   orb %a1@+,%d0
60b8: 10c0                   moveb %d0,%a0@+
60ba: 5689                   addql #3,%a1
60bc: 568a                   addql #3,%a2
60be: d0fc 003f              addaw #63,%a0
60c2: 1010                   moveb %a0@,%d0
60c4: c01a                   andb %a2@+,%d0
60c6: 8019                   orb %a1@+,%d0
60c8: 10c0                   moveb %d0,%a0@+
60ca: 5689                   addql #3,%a1
60cc: 568a                   addql #3,%a2
60ce: d0fc 003f              addaw #63,%a0
60d2: 1010                   moveb %a0@,%d0
60d4: c01a                   andb %a2@+,%d0
60d6: 8019                   orb %a1@+,%d0
60d8: 10c0                   moveb %d0,%a0@+
60da: 5689                   addql #3,%a1
60dc: 568a                   addql #3,%a2
60de: d0fc 003f              addaw #63,%a0
60e2: 1010                   moveb %a0@,%d0
60e4: c01a                   andb %a2@+,%d0
60e6: 8019                   orb %a1@+,%d0
60e8: 10c0                   moveb %d0,%a0@+
60ea: 5689                   addql #3,%a1
60ec: 568a                   addql #3,%a2
60ee: d0fc 003f              addaw #63,%a0
60f2: 1010                   moveb %a0@,%d0
60f4: c01a                   andb %a2@+,%d0
60f6: 8019                   orb %a1@+,%d0
60f8: 10c0                   moveb %d0,%a0@+
60fa: 5689                   addql #3,%a1
60fc: 568a                   addql #3,%a2
60fe: d0fc 003f              addaw #63,%a0
6102: 1010                   moveb %a0@,%d0
6104: c01a                   andb %a2@+,%d0
6106: 8019                   orb %a1@+,%d0
6108: 10c0                   moveb %d0,%a0@+
610a: 5689                   addql #3,%a1
610c: 568a                   addql #3,%a2
610e: d0fc 003f              addaw #63,%a0
6112: 1010                   moveb %a0@,%d0
6114: c01a                   andb %a2@+,%d0
6116: 8019                   orb %a1@+,%d0
6118: 10c0                   moveb %d0,%a0@+
611a: 5689                   addql #3,%a1
611c: 568a                   addql #3,%a2
611e: d0fc 003f              addaw #63,%a0
6122: 1010                   moveb %a0@,%d0
6124: c01a                   andb %a2@+,%d0
6126: 8019                   orb %a1@+,%d0
6128: 10c0                   moveb %d0,%a0@+
612a: 5689                   addql #3,%a1
612c: 568a                   addql #3,%a2
612e: d0fc 003f              addaw #63,%a0
6132: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
6136: dffc 0000 000c         addal #12,%sp
613c: 6000 06d2              braw 0x6810
6140: 0c40 005f              cmpiw #95,%d0
6144: 6600 0144              bnew 0x628a
6148: 202d a1ce              movel %a5@(-24114),%d0
614c: 0680 0000 0029         addil #41,%d0
6152: 2f00                   movel %d0,%sp@-
6154: 202e 000c              movel %fp@(12),%d0
6158: 0680 0000 0040         addil #64,%d0
615e: 2f00                   movel %d0,%sp@-
6160: 202e 0008              movel %fp@(8),%d0
6164: 0680 0000 0040         addil #64,%d0
616a: 2f00                   movel %d0,%sp@-
616c: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
6170: 246f 0010              moveal %sp@(16),%a2
6174: 226f 0014              moveal %sp@(20),%a1
6178: 206f 0018              moveal %sp@(24),%a0
617c: 1010                   moveb %a0@,%d0
617e: c01a                   andb %a2@+,%d0
6180: 8019                   orb %a1@+,%d0
6182: 10c0                   moveb %d0,%a0@+
6184: 5689                   addql #3,%a1
6186: 568a                   addql #3,%a2
6188: d0fc 003f              addaw #63,%a0
618c: 1010                   moveb %a0@,%d0
618e: c01a                   andb %a2@+,%d0
6190: 8019                   orb %a1@+,%d0
6192: 10c0                   moveb %d0,%a0@+
6194: 5689                   addql #3,%a1
6196: 568a                   addql #3,%a2
6198: d0fc 003f              addaw #63,%a0
619c: 1010                   moveb %a0@,%d0
619e: c01a                   andb %a2@+,%d0
61a0: 8019                   orb %a1@+,%d0
61a2: 10c0                   moveb %d0,%a0@+
61a4: 5689                   addql #3,%a1
61a6: 568a                   addql #3,%a2
61a8: d0fc 003f              addaw #63,%a0
61ac: 1010                   moveb %a0@,%d0
61ae: c01a                   andb %a2@+,%d0
61b0: 8019                   orb %a1@+,%d0
61b2: 10c0                   moveb %d0,%a0@+
61b4: 5689                   addql #3,%a1
61b6: 568a                   addql #3,%a2
61b8: d0fc 003f              addaw #63,%a0
61bc: 1010                   moveb %a0@,%d0
61be: c01a                   andb %a2@+,%d0
61c0: 8019                   orb %a1@+,%d0
61c2: 10c0                   moveb %d0,%a0@+
61c4: 5689                   addql #3,%a1
61c6: 568a                   addql #3,%a2
61c8: d0fc 003f              addaw #63,%a0
61cc: 1010                   moveb %a0@,%d0
61ce: c01a                   andb %a2@+,%d0
61d0: 8019                   orb %a1@+,%d0
61d2: 10c0                   moveb %d0,%a0@+
61d4: 5689                   addql #3,%a1
61d6: 568a                   addql #3,%a2
61d8: d0fc 003f              addaw #63,%a0
61dc: 1010                   moveb %a0@,%d0
61de: c01a                   andb %a2@+,%d0
61e0: 8019                   orb %a1@+,%d0
61e2: 10c0                   moveb %d0,%a0@+
61e4: 5689                   addql #3,%a1
61e6: 568a                   addql #3,%a2
61e8: d0fc 003f              addaw #63,%a0
61ec: 1010                   moveb %a0@,%d0
61ee: c01a                   andb %a2@+,%d0
61f0: 8019                   orb %a1@+,%d0
61f2: 10c0                   moveb %d0,%a0@+
61f4: 5689                   addql #3,%a1
61f6: 568a                   addql #3,%a2
61f8: d0fc 003f              addaw #63,%a0
61fc: 1010                   moveb %a0@,%d0
61fe: c01a                   andb %a2@+,%d0
6200: 8019                   orb %a1@+,%d0
6202: 10c0                   moveb %d0,%a0@+
6204: 5689                   addql #3,%a1
6206: 568a                   addql #3,%a2
6208: d0fc 003f              addaw #63,%a0
620c: 1010                   moveb %a0@,%d0
620e: c01a                   andb %a2@+,%d0
6210: 8019                   orb %a1@+,%d0
6212: 10c0                   moveb %d0,%a0@+
6214: 5689                   addql #3,%a1
6216: 568a                   addql #3,%a2
6218: d0fc 003f              addaw #63,%a0
621c: 1010                   moveb %a0@,%d0
621e: c01a                   andb %a2@+,%d0
6220: 8019                   orb %a1@+,%d0
6222: 10c0                   moveb %d0,%a0@+
6224: 5689                   addql #3,%a1
6226: 568a                   addql #3,%a2
6228: d0fc 003f              addaw #63,%a0
622c: 1010                   moveb %a0@,%d0
622e: c01a                   andb %a2@+,%d0
6230: 8019                   orb %a1@+,%d0
6232: 10c0                   moveb %d0,%a0@+
6234: 5689                   addql #3,%a1
6236: 568a                   addql #3,%a2
6238: d0fc 003f              addaw #63,%a0
623c: 1010                   moveb %a0@,%d0
623e: c01a                   andb %a2@+,%d0
6240: 8019                   orb %a1@+,%d0
6242: 10c0                   moveb %d0,%a0@+
6244: 5689                   addql #3,%a1
6246: 568a                   addql #3,%a2
6248: d0fc 003f              addaw #63,%a0
624c: 1010                   moveb %a0@,%d0
624e: c01a                   andb %a2@+,%d0
6250: 8019                   orb %a1@+,%d0
6252: 10c0                   moveb %d0,%a0@+
6254: 5689                   addql #3,%a1
6256: 568a                   addql #3,%a2
6258: d0fc 003f              addaw #63,%a0
625c: 1010                   moveb %a0@,%d0
625e: c01a                   andb %a2@+,%d0
6260: 8019                   orb %a1@+,%d0
6262: 10c0                   moveb %d0,%a0@+
6264: 5689                   addql #3,%a1
6266: 568a                   addql #3,%a2
6268: d0fc 003f              addaw #63,%a0
626c: 1010                   moveb %a0@,%d0
626e: c01a                   andb %a2@+,%d0
6270: 8019                   orb %a1@+,%d0
6272: 10c0                   moveb %d0,%a0@+
6274: 5689                   addql #3,%a1
6276: 568a                   addql #3,%a2
6278: d0fc 003f              addaw #63,%a0
627c: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
6280: dffc 0000 000c         addal #12,%sp
6286: 6000 0588              braw 0x6810
628a: 0c40 0000              cmpiw #0,%d0
628e: 6600 01c4              bnew 0x6454
6292: 202d a1ce              movel %a5@(-24114),%d0
6296: 0680 0000 0029         addil #41,%d0
629c: 2f00                   movel %d0,%sp@-
629e: 202e 000c              movel %fp@(12),%d0
62a2: 0680 0000 0020         addil #32,%d0
62a8: 2f00                   movel %d0,%sp@-
62aa: 202e 0008              movel %fp@(8),%d0
62ae: 0680 0000 0020         addil #32,%d0
62b4: 2f00                   movel %d0,%sp@-
62b6: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
62ba: 246f 0010              moveal %sp@(16),%a2
62be: 226f 0014              moveal %sp@(20),%a1
62c2: 206f 0018              moveal %sp@(24),%a0
62c6: 1010                   moveb %a0@,%d0
62c8: c01a                   andb %a2@+,%d0
62ca: 8019                   orb %a1@+,%d0
62cc: 10c0                   moveb %d0,%a0@+
62ce: 5689                   addql #3,%a1
62d0: 568a                   addql #3,%a2
62d2: d0fc 003f              addaw #63,%a0
62d6: 1010                   moveb %a0@,%d0
62d8: c01a                   andb %a2@+,%d0
62da: 8019                   orb %a1@+,%d0
62dc: 10c0                   moveb %d0,%a0@+
62de: 5689                   addql #3,%a1
62e0: 568a                   addql #3,%a2
62e2: d0fc 003f              addaw #63,%a0
62e6: 1010                   moveb %a0@,%d0
62e8: c01a                   andb %a2@+,%d0
62ea: 8019                   orb %a1@+,%d0
62ec: 10c0                   moveb %d0,%a0@+
62ee: 5689                   addql #3,%a1
62f0: 568a                   addql #3,%a2
62f2: d0fc 003f              addaw #63,%a0
62f6: 1010                   moveb %a0@,%d0
62f8: c01a                   andb %a2@+,%d0
62fa: 8019                   orb %a1@+,%d0
62fc: 10c0                   moveb %d0,%a0@+
62fe: 5689                   addql #3,%a1
6300: 568a                   addql #3,%a2
6302: d0fc 003f              addaw #63,%a0
6306: 1010                   moveb %a0@,%d0
6308: c01a                   andb %a2@+,%d0
630a: 8019                   orb %a1@+,%d0
630c: 10c0                   moveb %d0,%a0@+
630e: 5689                   addql #3,%a1
6310: 568a                   addql #3,%a2
6312: d0fc 003f              addaw #63,%a0
6316: 1010                   moveb %a0@,%d0
6318: c01a                   andb %a2@+,%d0
631a: 8019                   orb %a1@+,%d0
631c: 10c0                   moveb %d0,%a0@+
631e: 5689                   addql #3,%a1
6320: 568a                   addql #3,%a2
6322: d0fc 003f              addaw #63,%a0
6326: 1010                   moveb %a0@,%d0
6328: c01a                   andb %a2@+,%d0
632a: 8019                   orb %a1@+,%d0
632c: 10c0                   moveb %d0,%a0@+
632e: 5689                   addql #3,%a1
6330: 568a                   addql #3,%a2
6332: d0fc 003f              addaw #63,%a0
6336: 1010                   moveb %a0@,%d0
6338: c01a                   andb %a2@+,%d0
633a: 8019                   orb %a1@+,%d0
633c: 10c0                   moveb %d0,%a0@+
633e: 5689                   addql #3,%a1
6340: 568a                   addql #3,%a2
6342: d0fc 003f              addaw #63,%a0
6346: 1010                   moveb %a0@,%d0
6348: c01a                   andb %a2@+,%d0
634a: 8019                   orb %a1@+,%d0
634c: 10c0                   moveb %d0,%a0@+
634e: 5689                   addql #3,%a1
6350: 568a                   addql #3,%a2
6352: d0fc 003f              addaw #63,%a0
6356: 1010                   moveb %a0@,%d0
6358: c01a                   andb %a2@+,%d0
635a: 8019                   orb %a1@+,%d0
635c: 10c0                   moveb %d0,%a0@+
635e: 5689                   addql #3,%a1
6360: 568a                   addql #3,%a2
6362: d0fc 003f              addaw #63,%a0
6366: 1010                   moveb %a0@,%d0
6368: c01a                   andb %a2@+,%d0
636a: 8019                   orb %a1@+,%d0
636c: 10c0                   moveb %d0,%a0@+
636e: 5689                   addql #3,%a1
6370: 568a                   addql #3,%a2
6372: d0fc 003f              addaw #63,%a0
6376: 1010                   moveb %a0@,%d0
6378: c01a                   andb %a2@+,%d0
637a: 8019                   orb %a1@+,%d0
637c: 10c0                   moveb %d0,%a0@+
637e: 5689                   addql #3,%a1
6380: 568a                   addql #3,%a2
6382: d0fc 003f              addaw #63,%a0
6386: 1010                   moveb %a0@,%d0
6388: c01a                   andb %a2@+,%d0
638a: 8019                   orb %a1@+,%d0
638c: 10c0                   moveb %d0,%a0@+
638e: 5689                   addql #3,%a1
6390: 568a                   addql #3,%a2
6392: d0fc 003f              addaw #63,%a0
6396: 1010                   moveb %a0@,%d0
6398: c01a                   andb %a2@+,%d0
639a: 8019                   orb %a1@+,%d0
639c: 10c0                   moveb %d0,%a0@+
639e: 5689                   addql #3,%a1
63a0: 568a                   addql #3,%a2
63a2: d0fc 003f              addaw #63,%a0
63a6: 1010                   moveb %a0@,%d0
63a8: c01a                   andb %a2@+,%d0
63aa: 8019                   orb %a1@+,%d0
63ac: 10c0                   moveb %d0,%a0@+
63ae: 5689                   addql #3,%a1
63b0: 568a                   addql #3,%a2
63b2: d0fc 003f              addaw #63,%a0
63b6: 1010                   moveb %a0@,%d0
63b8: c01a                   andb %a2@+,%d0
63ba: 8019                   orb %a1@+,%d0
63bc: 10c0                   moveb %d0,%a0@+
63be: 5689                   addql #3,%a1
63c0: 568a                   addql #3,%a2
63c2: d0fc 003f              addaw #63,%a0
63c6: 1010                   moveb %a0@,%d0
63c8: c01a                   andb %a2@+,%d0
63ca: 8019                   orb %a1@+,%d0
63cc: 10c0                   moveb %d0,%a0@+
63ce: 5689                   addql #3,%a1
63d0: 568a                   addql #3,%a2
63d2: d0fc 003f              addaw #63,%a0
63d6: 1010                   moveb %a0@,%d0
63d8: c01a                   andb %a2@+,%d0
63da: 8019                   orb %a1@+,%d0
63dc: 10c0                   moveb %d0,%a0@+
63de: 5689                   addql #3,%a1
63e0: 568a                   addql #3,%a2
63e2: d0fc 003f              addaw #63,%a0
63e6: 1010                   moveb %a0@,%d0
63e8: c01a                   andb %a2@+,%d0
63ea: 8019                   orb %a1@+,%d0
63ec: 10c0                   moveb %d0,%a0@+
63ee: 5689                   addql #3,%a1
63f0: 568a                   addql #3,%a2
63f2: d0fc 003f              addaw #63,%a0
63f6: 1010                   moveb %a0@,%d0
63f8: c01a                   andb %a2@+,%d0
63fa: 8019                   orb %a1@+,%d0
63fc: 10c0                   moveb %d0,%a0@+
63fe: 5689                   addql #3,%a1
6400: 568a                   addql #3,%a2
6402: d0fc 003f              addaw #63,%a0
6406: 1010                   moveb %a0@,%d0
6408: c01a                   andb %a2@+,%d0
640a: 8019                   orb %a1@+,%d0
640c: 10c0                   moveb %d0,%a0@+
640e: 5689                   addql #3,%a1
6410: 568a                   addql #3,%a2
6412: d0fc 003f              addaw #63,%a0
6416: 1010                   moveb %a0@,%d0
6418: c01a                   andb %a2@+,%d0
641a: 8019                   orb %a1@+,%d0
641c: 10c0                   moveb %d0,%a0@+
641e: 5689                   addql #3,%a1
6420: 568a                   addql #3,%a2
6422: d0fc 003f              addaw #63,%a0
6426: 1010                   moveb %a0@,%d0
6428: c01a                   andb %a2@+,%d0
642a: 8019                   orb %a1@+,%d0
642c: 10c0                   moveb %d0,%a0@+
642e: 5689                   addql #3,%a1
6430: 568a                   addql #3,%a2
6432: d0fc 003f              addaw #63,%a0
6436: 1010                   moveb %a0@,%d0
6438: c01a                   andb %a2@+,%d0
643a: 8019                   orb %a1@+,%d0
643c: 10c0                   moveb %d0,%a0@+
643e: 5689                   addql #3,%a1
6440: 568a                   addql #3,%a2
6442: d0fc 003f              addaw #63,%a0
6446: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
644a: dffc 0000 000c         addal #12,%sp
6450: 6000 03be              braw 0x6810
6454: 0c40 0028              cmpiw #40,%d0
6458: 6600 01ba              bnew 0x6614
645c: 202d a1ce              movel %a5@(-24114),%d0
6460: 0680 0000 4e00         addil #19968,%d0
6466: 0680 0000 0029         addil #41,%d0
646c: 2f00                   movel %d0,%sp@-
646e: 2f2e 000c              movel %fp@(12),%sp@-
6472: 2f2e 0008              movel %fp@(8),%sp@-
6476: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
647a: 246f 0010              moveal %sp@(16),%a2
647e: 226f 0014              moveal %sp@(20),%a1
6482: 206f 0018              moveal %sp@(24),%a0
6486: 1010                   moveb %a0@,%d0
6488: c01a                   andb %a2@+,%d0
648a: 8019                   orb %a1@+,%d0
648c: 10c0                   moveb %d0,%a0@+
648e: 5689                   addql #3,%a1
6490: 568a                   addql #3,%a2
6492: d0fc 003f              addaw #63,%a0
6496: 1010                   moveb %a0@,%d0
6498: c01a                   andb %a2@+,%d0
649a: 8019                   orb %a1@+,%d0
649c: 10c0                   moveb %d0,%a0@+
649e: 5689                   addql #3,%a1
64a0: 568a                   addql #3,%a2
64a2: d0fc 003f              addaw #63,%a0
64a6: 1010                   moveb %a0@,%d0
64a8: c01a                   andb %a2@+,%d0
64aa: 8019                   orb %a1@+,%d0
64ac: 10c0                   moveb %d0,%a0@+
64ae: 5689                   addql #3,%a1
64b0: 568a                   addql #3,%a2
64b2: d0fc 003f              addaw #63,%a0
64b6: 1010                   moveb %a0@,%d0
64b8: c01a                   andb %a2@+,%d0
64ba: 8019                   orb %a1@+,%d0
64bc: 10c0                   moveb %d0,%a0@+
64be: 5689                   addql #3,%a1
64c0: 568a                   addql #3,%a2
64c2: d0fc 003f              addaw #63,%a0
64c6: 1010                   moveb %a0@,%d0
64c8: c01a                   andb %a2@+,%d0
64ca: 8019                   orb %a1@+,%d0
64cc: 10c0                   moveb %d0,%a0@+
64ce: 5689                   addql #3,%a1
64d0: 568a                   addql #3,%a2
64d2: d0fc 003f              addaw #63,%a0
64d6: 1010                   moveb %a0@,%d0
64d8: c01a                   andb %a2@+,%d0
64da: 8019                   orb %a1@+,%d0
64dc: 10c0                   moveb %d0,%a0@+
64de: 5689                   addql #3,%a1
64e0: 568a                   addql #3,%a2
64e2: d0fc 003f              addaw #63,%a0
64e6: 1010                   moveb %a0@,%d0
64e8: c01a                   andb %a2@+,%d0
64ea: 8019                   orb %a1@+,%d0
64ec: 10c0                   moveb %d0,%a0@+
64ee: 5689                   addql #3,%a1
64f0: 568a                   addql #3,%a2
64f2: d0fc 003f              addaw #63,%a0
64f6: 1010                   moveb %a0@,%d0
64f8: c01a                   andb %a2@+,%d0
64fa: 8019                   orb %a1@+,%d0
64fc: 10c0                   moveb %d0,%a0@+
64fe: 5689                   addql #3,%a1
6500: 568a                   addql #3,%a2
6502: d0fc 003f              addaw #63,%a0
6506: 1010                   moveb %a0@,%d0
6508: c01a                   andb %a2@+,%d0
650a: 8019                   orb %a1@+,%d0
650c: 10c0                   moveb %d0,%a0@+
650e: 5689                   addql #3,%a1
6510: 568a                   addql #3,%a2
6512: d0fc 003f              addaw #63,%a0
6516: 1010                   moveb %a0@,%d0
6518: c01a                   andb %a2@+,%d0
651a: 8019                   orb %a1@+,%d0
651c: 10c0                   moveb %d0,%a0@+
651e: 5689                   addql #3,%a1
6520: 568a                   addql #3,%a2
6522: d0fc 003f              addaw #63,%a0
6526: 1010                   moveb %a0@,%d0
6528: c01a                   andb %a2@+,%d0
652a: 8019                   orb %a1@+,%d0
652c: 10c0                   moveb %d0,%a0@+
652e: 5689                   addql #3,%a1
6530: 568a                   addql #3,%a2
6532: d0fc 003f              addaw #63,%a0
6536: 1010                   moveb %a0@,%d0
6538: c01a                   andb %a2@+,%d0
653a: 8019                   orb %a1@+,%d0
653c: 10c0                   moveb %d0,%a0@+
653e: 5689                   addql #3,%a1
6540: 568a                   addql #3,%a2
6542: d0fc 003f              addaw #63,%a0
6546: 1010                   moveb %a0@,%d0
6548: c01a                   andb %a2@+,%d0
654a: 8019                   orb %a1@+,%d0
654c: 10c0                   moveb %d0,%a0@+
654e: 5689                   addql #3,%a1
6550: 568a                   addql #3,%a2
6552: d0fc 003f              addaw #63,%a0
6556: 1010                   moveb %a0@,%d0
6558: c01a                   andb %a2@+,%d0
655a: 8019                   orb %a1@+,%d0
655c: 10c0                   moveb %d0,%a0@+
655e: 5689                   addql #3,%a1
6560: 568a                   addql #3,%a2
6562: d0fc 003f              addaw #63,%a0
6566: 1010                   moveb %a0@,%d0
6568: c01a                   andb %a2@+,%d0
656a: 8019                   orb %a1@+,%d0
656c: 10c0                   moveb %d0,%a0@+
656e: 5689                   addql #3,%a1
6570: 568a                   addql #3,%a2
6572: d0fc 003f              addaw #63,%a0
6576: 1010                   moveb %a0@,%d0
6578: c01a                   andb %a2@+,%d0
657a: 8019                   orb %a1@+,%d0
657c: 10c0                   moveb %d0,%a0@+
657e: 5689                   addql #3,%a1
6580: 568a                   addql #3,%a2
6582: d0fc 003f              addaw #63,%a0
6586: 1010                   moveb %a0@,%d0
6588: c01a                   andb %a2@+,%d0
658a: 8019                   orb %a1@+,%d0
658c: 10c0                   moveb %d0,%a0@+
658e: 5689                   addql #3,%a1
6590: 568a                   addql #3,%a2
6592: d0fc 003f              addaw #63,%a0
6596: 1010                   moveb %a0@,%d0
6598: c01a                   andb %a2@+,%d0
659a: 8019                   orb %a1@+,%d0
659c: 10c0                   moveb %d0,%a0@+
659e: 5689                   addql #3,%a1
65a0: 568a                   addql #3,%a2
65a2: d0fc 003f              addaw #63,%a0
65a6: 1010                   moveb %a0@,%d0
65a8: c01a                   andb %a2@+,%d0
65aa: 8019                   orb %a1@+,%d0
65ac: 10c0                   moveb %d0,%a0@+
65ae: 5689                   addql #3,%a1
65b0: 568a                   addql #3,%a2
65b2: d0fc 003f              addaw #63,%a0
65b6: 1010                   moveb %a0@,%d0
65b8: c01a                   andb %a2@+,%d0
65ba: 8019                   orb %a1@+,%d0
65bc: 10c0                   moveb %d0,%a0@+
65be: 5689                   addql #3,%a1
65c0: 568a                   addql #3,%a2
65c2: d0fc 003f              addaw #63,%a0
65c6: 1010                   moveb %a0@,%d0
65c8: c01a                   andb %a2@+,%d0
65ca: 8019                   orb %a1@+,%d0
65cc: 10c0                   moveb %d0,%a0@+
65ce: 5689                   addql #3,%a1
65d0: 568a                   addql #3,%a2
65d2: d0fc 003f              addaw #63,%a0
65d6: 1010                   moveb %a0@,%d0
65d8: c01a                   andb %a2@+,%d0
65da: 8019                   orb %a1@+,%d0
65dc: 10c0                   moveb %d0,%a0@+
65de: 5689                   addql #3,%a1
65e0: 568a                   addql #3,%a2
65e2: d0fc 003f              addaw #63,%a0
65e6: 1010                   moveb %a0@,%d0
65e8: c01a                   andb %a2@+,%d0
65ea: 8019                   orb %a1@+,%d0
65ec: 10c0                   moveb %d0,%a0@+
65ee: 5689                   addql #3,%a1
65f0: 568a                   addql #3,%a2
65f2: d0fc 003f              addaw #63,%a0
65f6: 1010                   moveb %a0@,%d0
65f8: c01a                   andb %a2@+,%d0
65fa: 8019                   orb %a1@+,%d0
65fc: 10c0                   moveb %d0,%a0@+
65fe: 5689                   addql #3,%a1
6600: 568a                   addql #3,%a2
6602: d0fc 003f              addaw #63,%a0
6606: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
660a: dffc 0000 000c         addal #12,%sp
6610: 6000 01fe              braw 0x6810
6614: 0c40 0029              cmpiw #41,%d0
6618: 6600 013a              bnew 0x6754
661c: 202d a1ce              movel %a5@(-24114),%d0
6620: 0680 0000 5000         addil #20480,%d0
6626: 0680 0000 0029         addil #41,%d0
662c: 2f00                   movel %d0,%sp@-
662e: 2f2e 000c              movel %fp@(12),%sp@-
6632: 2f2e 0008              movel %fp@(8),%sp@-
6636: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
663a: 246f 0010              moveal %sp@(16),%a2
663e: 226f 0014              moveal %sp@(20),%a1
6642: 206f 0018              moveal %sp@(24),%a0
6646: 1010                   moveb %a0@,%d0
6648: c01a                   andb %a2@+,%d0
664a: 8019                   orb %a1@+,%d0
664c: 10c0                   moveb %d0,%a0@+
664e: 5689                   addql #3,%a1
6650: 568a                   addql #3,%a2
6652: d0fc 003f              addaw #63,%a0
6656: 1010                   moveb %a0@,%d0
6658: c01a                   andb %a2@+,%d0
665a: 8019                   orb %a1@+,%d0
665c: 10c0                   moveb %d0,%a0@+
665e: 5689                   addql #3,%a1
6660: 568a                   addql #3,%a2
6662: d0fc 003f              addaw #63,%a0
6666: 1010                   moveb %a0@,%d0
6668: c01a                   andb %a2@+,%d0
666a: 8019                   orb %a1@+,%d0
666c: 10c0                   moveb %d0,%a0@+
666e: 5689                   addql #3,%a1
6670: 568a                   addql #3,%a2
6672: d0fc 003f              addaw #63,%a0
6676: 1010                   moveb %a0@,%d0
6678: c01a                   andb %a2@+,%d0
667a: 8019                   orb %a1@+,%d0
667c: 10c0                   moveb %d0,%a0@+
667e: 5689                   addql #3,%a1
6680: 568a                   addql #3,%a2
6682: d0fc 003f              addaw #63,%a0
6686: 1010                   moveb %a0@,%d0
6688: c01a                   andb %a2@+,%d0
668a: 8019                   orb %a1@+,%d0
668c: 10c0                   moveb %d0,%a0@+
668e: 5689                   addql #3,%a1
6690: 568a                   addql #3,%a2
6692: d0fc 003f              addaw #63,%a0
6696: 1010                   moveb %a0@,%d0
6698: c01a                   andb %a2@+,%d0
669a: 8019                   orb %a1@+,%d0
669c: 10c0                   moveb %d0,%a0@+
669e: 5689                   addql #3,%a1
66a0: 568a                   addql #3,%a2
66a2: d0fc 003f              addaw #63,%a0
66a6: 1010                   moveb %a0@,%d0
66a8: c01a                   andb %a2@+,%d0
66aa: 8019                   orb %a1@+,%d0
66ac: 10c0                   moveb %d0,%a0@+
66ae: 5689                   addql #3,%a1
66b0: 568a                   addql #3,%a2
66b2: d0fc 003f              addaw #63,%a0
66b6: 1010                   moveb %a0@,%d0
66b8: c01a                   andb %a2@+,%d0
66ba: 8019                   orb %a1@+,%d0
66bc: 10c0                   moveb %d0,%a0@+
66be: 5689                   addql #3,%a1
66c0: 568a                   addql #3,%a2
66c2: d0fc 003f              addaw #63,%a0
66c6: 1010                   moveb %a0@,%d0
66c8: c01a                   andb %a2@+,%d0
66ca: 8019                   orb %a1@+,%d0
66cc: 10c0                   moveb %d0,%a0@+
66ce: 5689                   addql #3,%a1
66d0: 568a                   addql #3,%a2
66d2: d0fc 003f              addaw #63,%a0
66d6: 1010                   moveb %a0@,%d0
66d8: c01a                   andb %a2@+,%d0
66da: 8019                   orb %a1@+,%d0
66dc: 10c0                   moveb %d0,%a0@+
66de: 5689                   addql #3,%a1
66e0: 568a                   addql #3,%a2
66e2: d0fc 003f              addaw #63,%a0
66e6: 1010                   moveb %a0@,%d0
66e8: c01a                   andb %a2@+,%d0
66ea: 8019                   orb %a1@+,%d0
66ec: 10c0                   moveb %d0,%a0@+
66ee: 5689                   addql #3,%a1
66f0: 568a                   addql #3,%a2
66f2: d0fc 003f              addaw #63,%a0
66f6: 1010                   moveb %a0@,%d0
66f8: c01a                   andb %a2@+,%d0
66fa: 8019                   orb %a1@+,%d0
66fc: 10c0                   moveb %d0,%a0@+
66fe: 5689                   addql #3,%a1
6700: 568a                   addql #3,%a2
6702: d0fc 003f              addaw #63,%a0
6706: 1010                   moveb %a0@,%d0
6708: c01a                   andb %a2@+,%d0
670a: 8019                   orb %a1@+,%d0
670c: 10c0                   moveb %d0,%a0@+
670e: 5689                   addql #3,%a1
6710: 568a                   addql #3,%a2
6712: d0fc 003f              addaw #63,%a0
6716: 1010                   moveb %a0@,%d0
6718: c01a                   andb %a2@+,%d0
671a: 8019                   orb %a1@+,%d0
671c: 10c0                   moveb %d0,%a0@+
671e: 5689                   addql #3,%a1
6720: 568a                   addql #3,%a2
6722: d0fc 003f              addaw #63,%a0
6726: 1010                   moveb %a0@,%d0
6728: c01a                   andb %a2@+,%d0
672a: 8019                   orb %a1@+,%d0
672c: 10c0                   moveb %d0,%a0@+
672e: 5689                   addql #3,%a1
6730: 568a                   addql #3,%a2
6732: d0fc 003f              addaw #63,%a0
6736: 1010                   moveb %a0@,%d0
6738: c01a                   andb %a2@+,%d0
673a: 8019                   orb %a1@+,%d0
673c: 10c0                   moveb %d0,%a0@+
673e: 5689                   addql #3,%a1
6740: 568a                   addql #3,%a2
6742: d0fc 003f              addaw #63,%a0
6746: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
674a: dffc 0000 000c         addal #12,%sp
6750: 6000 00be              braw 0x6810
6754: 0c40 002a              cmpiw #42,%d0
6758: 6600 00b6              bnew 0x6810
675c: 202d a1ce              movel %a5@(-24114),%d0
6760: 0680 0000 5200         addil #20992,%d0
6766: 0680 0000 0029         addil #41,%d0
676c: 2f00                   movel %d0,%sp@-
676e: 2f2e 000c              movel %fp@(12),%sp@-
6772: 2f2e 0008              movel %fp@(8),%sp@-
6776: 48e7 80e0              moveml %d0/%a0-%a2,%sp@-
677a: 246f 0010              moveal %sp@(16),%a2
677e: 226f 0014              moveal %sp@(20),%a1
6782: 206f 0018              moveal %sp@(24),%a0
6786: 1010                   moveb %a0@,%d0
6788: c01a                   andb %a2@+,%d0
678a: 8019                   orb %a1@+,%d0
678c: 10c0                   moveb %d0,%a0@+
678e: 5689                   addql #3,%a1
6790: 568a                   addql #3,%a2
6792: d0fc 003f              addaw #63,%a0
6796: 1010                   moveb %a0@,%d0
6798: c01a                   andb %a2@+,%d0
679a: 8019                   orb %a1@+,%d0
679c: 10c0                   moveb %d0,%a0@+
679e: 5689                   addql #3,%a1
67a0: 568a                   addql #3,%a2
67a2: d0fc 003f              addaw #63,%a0
67a6: 1010                   moveb %a0@,%d0
67a8: c01a                   andb %a2@+,%d0
67aa: 8019                   orb %a1@+,%d0
67ac: 10c0                   moveb %d0,%a0@+
67ae: 5689                   addql #3,%a1
67b0: 568a                   addql #3,%a2
67b2: d0fc 003f              addaw #63,%a0
67b6: 1010                   moveb %a0@,%d0
67b8: c01a                   andb %a2@+,%d0
67ba: 8019                   orb %a1@+,%d0
67bc: 10c0                   moveb %d0,%a0@+
67be: 5689                   addql #3,%a1
67c0: 568a                   addql #3,%a2
67c2: d0fc 003f              addaw #63,%a0
67c6: 1010                   moveb %a0@,%d0
67c8: c01a                   andb %a2@+,%d0
67ca: 8019                   orb %a1@+,%d0
67cc: 10c0                   moveb %d0,%a0@+
67ce: 5689                   addql #3,%a1
67d0: 568a                   addql #3,%a2
67d2: d0fc 003f              addaw #63,%a0
67d6: 1010                   moveb %a0@,%d0
67d8: c01a                   andb %a2@+,%d0
67da: 8019                   orb %a1@+,%d0
67dc: 10c0                   moveb %d0,%a0@+
67de: 5689                   addql #3,%a1
67e0: 568a                   addql #3,%a2
67e2: d0fc 003f              addaw #63,%a0
67e6: 1010                   moveb %a0@,%d0
67e8: c01a                   andb %a2@+,%d0
67ea: 8019                   orb %a1@+,%d0
67ec: 10c0                   moveb %d0,%a0@+
67ee: 5689                   addql #3,%a1
67f0: 568a                   addql #3,%a2
67f2: d0fc 003f              addaw #63,%a0
67f6: 1010                   moveb %a0@,%d0
67f8: c01a                   andb %a2@+,%d0
67fa: 8019                   orb %a1@+,%d0
67fc: 10c0                   moveb %d0,%a0@+
67fe: 5689                   addql #3,%a1
6800: 568a                   addql #3,%a2
6802: d0fc 003f              addaw #63,%a0
6806: 4cdf 0701              moveml %sp@+,%d0/%a0-%a2
680a: dffc 0000 000c         addal #12,%sp
6810: 4e5e                   unlk %fp
6812: 205f                   moveal %sp@+,%a0
6814: 4fef 000c              lea %sp@(12),%sp
6818: 4ed0                   jmp %a0@
681a: c452                   andw %a2@,%d2
681c: 4157                   .short 0x4157
681e: 5350                   subqw #1,%a0@
6820: 5249                   addqw #1,%a1