; CODE 3  size 4914  MacsBug names: 0010(fn ends)=LOADBLOC
0004: 0000 0000              orib #0,%d0

; ===== entry JT[62] A5+530 =====
0008: 4e56 0000              linkw %fp,#0
000c: 4e5e                   unlk %fp
000e: 4e75                   rts
0010: cc4f                   .short 0xcc4f
0012: 4144                   .short 0x4144
0014: 424c                   .short 0x424c
0016: 4f43                   .short 0x4f43
0018: 0000 0000              orib #0,%d0

; ===== entry JT[61] A5+522 =====
001c: 4e56 fffc              linkw %fp,#-4
0020: 302e 000e              movew %fp@(14),%d0
0024: 906d ac04              subw %a5@(-21500),%d0
0028: e348                   lslw #1,%d0
002a: 41ed acca              lea %a5@(-21302),%a0
002e: 3d70 0000 fffe         movew %a0@(0,%d0:w),%fp@(-2)
0034: 302e 000c              movew %fp@(12),%d0
0038: 906d ac02              subw %a5@(-21502),%d0
003c: e348                   lslw #1,%d0
003e: 41ed acca              lea %a5@(-21302),%a0
0042: 3d70 0000 fffc         movew %a0@(0,%d0:w),%fp@(-4)
0048: 302e fffe              movew %fp@(-2),%d0
004c: 0c40 0000              cmpiw #0,%d0
0050: 6d00 040c              bltw 0x45e
0054: 0c40 0027              cmpiw #39,%d0
0058: 6e00 0404              bgtw 0x45e
005c: 302e fffc              movew %fp@(-4),%d0
0060: 0c40 0000              cmpiw #0,%d0
0064: 6d00 0130              bltw 0x196
0068: 0c40 0027              cmpiw #39,%d0
006c: 6e00 0128              bgtw 0x196
0070: 302e fffc              movew %fp@(-4),%d0
0074: 7209                   moveq #9,%d1
0076: e368                   lslw %d1,%d0
0078: 48c0                   extl %d0
007a: d0ad a1ce              addl %a5@(-24114),%d0
007e: 322e fffe              movew %fp@(-2),%d1
0082: 48c1                   extl %d1
0084: d081                   addl %d1,%d0
0086: 2f00                   movel %d0,%sp@-
0088: 2f2e 0008              movel %fp@(8),%sp@-
008c: 48e7 00c0              moveml %a0-%a1,%sp@-
0090: 226f 0008              moveal %sp@(8),%a1
0094: 206f 000c              moveal %sp@(12),%a0
0098: 10d9                   moveb %a1@+,%a0@+
009a: 10d9                   moveb %a1@+,%a0@+
009c: 10d9                   moveb %a1@+,%a0@+
009e: d0fc 003d              addaw #61,%a0
00a2: 10d9                   moveb %a1@+,%a0@+
00a4: 10d9                   moveb %a1@+,%a0@+
00a6: 10d9                   moveb %a1@+,%a0@+
00a8: d0fc 003d              addaw #61,%a0
00ac: 10d9                   moveb %a1@+,%a0@+
00ae: 10d9                   moveb %a1@+,%a0@+
00b0: 10d9                   moveb %a1@+,%a0@+
00b2: d0fc 003d              addaw #61,%a0
00b6: 10d9                   moveb %a1@+,%a0@+
00b8: 10d9                   moveb %a1@+,%a0@+
00ba: 10d9                   moveb %a1@+,%a0@+
00bc: d0fc 003d              addaw #61,%a0
00c0: 10d9                   moveb %a1@+,%a0@+
00c2: 10d9                   moveb %a1@+,%a0@+
00c4: 10d9                   moveb %a1@+,%a0@+
00c6: d0fc 003d              addaw #61,%a0
00ca: 10d9                   moveb %a1@+,%a0@+
00cc: 10d9                   moveb %a1@+,%a0@+
00ce: 10d9                   moveb %a1@+,%a0@+
00d0: d0fc 003d              addaw #61,%a0
00d4: 10d9                   moveb %a1@+,%a0@+
00d6: 10d9                   moveb %a1@+,%a0@+
00d8: 10d9                   moveb %a1@+,%a0@+
00da: d0fc 003d              addaw #61,%a0
00de: 10d9                   moveb %a1@+,%a0@+
00e0: 10d9                   moveb %a1@+,%a0@+
00e2: 10d9                   moveb %a1@+,%a0@+
00e4: d0fc 003d              addaw #61,%a0
00e8: 10d9                   moveb %a1@+,%a0@+
00ea: 10d9                   moveb %a1@+,%a0@+
00ec: 10d9                   moveb %a1@+,%a0@+
00ee: d0fc 003d              addaw #61,%a0
00f2: 10d9                   moveb %a1@+,%a0@+
00f4: 10d9                   moveb %a1@+,%a0@+
00f6: 10d9                   moveb %a1@+,%a0@+
00f8: d0fc 003d              addaw #61,%a0
00fc: 10d9                   moveb %a1@+,%a0@+
00fe: 10d9                   moveb %a1@+,%a0@+
0100: 10d9                   moveb %a1@+,%a0@+
0102: d0fc 003d              addaw #61,%a0
0106: 10d9                   moveb %a1@+,%a0@+
0108: 10d9                   moveb %a1@+,%a0@+
010a: 10d9                   moveb %a1@+,%a0@+
010c: d0fc 003d              addaw #61,%a0
0110: 10d9                   moveb %a1@+,%a0@+
0112: 10d9                   moveb %a1@+,%a0@+
0114: 10d9                   moveb %a1@+,%a0@+
0116: d0fc 003d              addaw #61,%a0
011a: 10d9                   moveb %a1@+,%a0@+
011c: 10d9                   moveb %a1@+,%a0@+
011e: 10d9                   moveb %a1@+,%a0@+
0120: d0fc 003d              addaw #61,%a0
0124: 10d9                   moveb %a1@+,%a0@+
0126: 10d9                   moveb %a1@+,%a0@+
0128: 10d9                   moveb %a1@+,%a0@+
012a: d0fc 003d              addaw #61,%a0
012e: 10d9                   moveb %a1@+,%a0@+
0130: 10d9                   moveb %a1@+,%a0@+
0132: 10d9                   moveb %a1@+,%a0@+
0134: d0fc 003d              addaw #61,%a0
0138: 10d9                   moveb %a1@+,%a0@+
013a: 10d9                   moveb %a1@+,%a0@+
013c: 10d9                   moveb %a1@+,%a0@+
013e: d0fc 003d              addaw #61,%a0
0142: 10d9                   moveb %a1@+,%a0@+
0144: 10d9                   moveb %a1@+,%a0@+
0146: 10d9                   moveb %a1@+,%a0@+
0148: d0fc 003d              addaw #61,%a0
014c: 10d9                   moveb %a1@+,%a0@+
014e: 10d9                   moveb %a1@+,%a0@+
0150: 10d9                   moveb %a1@+,%a0@+
0152: d0fc 003d              addaw #61,%a0
0156: 10d9                   moveb %a1@+,%a0@+
0158: 10d9                   moveb %a1@+,%a0@+
015a: 10d9                   moveb %a1@+,%a0@+
015c: d0fc 003d              addaw #61,%a0
0160: 10d9                   moveb %a1@+,%a0@+
0162: 10d9                   moveb %a1@+,%a0@+
0164: 10d9                   moveb %a1@+,%a0@+
0166: d0fc 003d              addaw #61,%a0
016a: 10d9                   moveb %a1@+,%a0@+
016c: 10d9                   moveb %a1@+,%a0@+
016e: 10d9                   moveb %a1@+,%a0@+
0170: d0fc 003d              addaw #61,%a0
0174: 10d9                   moveb %a1@+,%a0@+
0176: 10d9                   moveb %a1@+,%a0@+
0178: 10d9                   moveb %a1@+,%a0@+
017a: d0fc 003d              addaw #61,%a0
017e: 10d9                   moveb %a1@+,%a0@+
0180: 10d9                   moveb %a1@+,%a0@+
0182: 10d9                   moveb %a1@+,%a0@+
0184: d0fc 003d              addaw #61,%a0
0188: 4cdf 0300              moveml %sp@+,%a0-%a1
018c: dffc 0000 0008         addal #8,%sp
0192: 6000 02c6              braw 0x45a
0196: 0c40 005e              cmpiw #94,%d0
019a: 6600 0084              bnew 0x220
019e: 302e fffe              movew %fp@(-2),%d0
01a2: 48c0                   extl %d0
01a4: d0ad a1ce              addl %a5@(-24114),%d0
01a8: 2f00                   movel %d0,%sp@-
01aa: 202e 0008              movel %fp@(8),%d0
01ae: 0680 0000 0030         addil #48,%d0
01b4: 2f00                   movel %d0,%sp@-
01b6: 48e7 00c0              moveml %a0-%a1,%sp@-
01ba: 226f 0008              moveal %sp@(8),%a1
01be: 206f 000c              moveal %sp@(12),%a0
01c2: 10d9                   moveb %a1@+,%a0@+
01c4: 10d9                   moveb %a1@+,%a0@+
01c6: 10d9                   moveb %a1@+,%a0@+
01c8: d0fc 003d              addaw #61,%a0
01cc: 10d9                   moveb %a1@+,%a0@+
01ce: 10d9                   moveb %a1@+,%a0@+
01d0: 10d9                   moveb %a1@+,%a0@+
01d2: d0fc 003d              addaw #61,%a0
01d6: 10d9                   moveb %a1@+,%a0@+
01d8: 10d9                   moveb %a1@+,%a0@+
01da: 10d9                   moveb %a1@+,%a0@+
01dc: d0fc 003d              addaw #61,%a0
01e0: 10d9                   moveb %a1@+,%a0@+
01e2: 10d9                   moveb %a1@+,%a0@+
01e4: 10d9                   moveb %a1@+,%a0@+
01e6: d0fc 003d              addaw #61,%a0
01ea: 10d9                   moveb %a1@+,%a0@+
01ec: 10d9                   moveb %a1@+,%a0@+
01ee: 10d9                   moveb %a1@+,%a0@+
01f0: d0fc 003d              addaw #61,%a0
01f4: 10d9                   moveb %a1@+,%a0@+
01f6: 10d9                   moveb %a1@+,%a0@+
01f8: 10d9                   moveb %a1@+,%a0@+
01fa: d0fc 003d              addaw #61,%a0
01fe: 10d9                   moveb %a1@+,%a0@+
0200: 10d9                   moveb %a1@+,%a0@+
0202: 10d9                   moveb %a1@+,%a0@+
0204: d0fc 003d              addaw #61,%a0
0208: 10d9                   moveb %a1@+,%a0@+
020a: 10d9                   moveb %a1@+,%a0@+
020c: 10d9                   moveb %a1@+,%a0@+
020e: d0fc 003d              addaw #61,%a0
0212: 4cdf 0300              moveml %sp@+,%a0-%a1
0216: dffc 0000 0008         addal #8,%sp
021c: 6000 023c              braw 0x45a
0220: 0c40 005f              cmpiw #95,%d0
0224: 6600 00d4              bnew 0x2fa
0228: 302e fffe              movew %fp@(-2),%d0
022c: 48c0                   extl %d0
022e: d0ad a1ce              addl %a5@(-24114),%d0
0232: 2f00                   movel %d0,%sp@-
0234: 202e 0008              movel %fp@(8),%d0
0238: 0680 0000 0018         addil #24,%d0
023e: 2f00                   movel %d0,%sp@-
0240: 48e7 00c0              moveml %a0-%a1,%sp@-
0244: 226f 0008              moveal %sp@(8),%a1
0248: 206f 000c              moveal %sp@(12),%a0
024c: 10d9                   moveb %a1@+,%a0@+
024e: 10d9                   moveb %a1@+,%a0@+
0250: 10d9                   moveb %a1@+,%a0@+
0252: d0fc 003d              addaw #61,%a0
0256: 10d9                   moveb %a1@+,%a0@+
0258: 10d9                   moveb %a1@+,%a0@+
025a: 10d9                   moveb %a1@+,%a0@+
025c: d0fc 003d              addaw #61,%a0
0260: 10d9                   moveb %a1@+,%a0@+
0262: 10d9                   moveb %a1@+,%a0@+
0264: 10d9                   moveb %a1@+,%a0@+
0266: d0fc 003d              addaw #61,%a0
026a: 10d9                   moveb %a1@+,%a0@+
026c: 10d9                   moveb %a1@+,%a0@+
026e: 10d9                   moveb %a1@+,%a0@+
0270: d0fc 003d              addaw #61,%a0
0274: 10d9                   moveb %a1@+,%a0@+
0276: 10d9                   moveb %a1@+,%a0@+
0278: 10d9                   moveb %a1@+,%a0@+
027a: d0fc 003d              addaw #61,%a0
027e: 10d9                   moveb %a1@+,%a0@+
0280: 10d9                   moveb %a1@+,%a0@+
0282: 10d9                   moveb %a1@+,%a0@+
0284: d0fc 003d              addaw #61,%a0
0288: 10d9                   moveb %a1@+,%a0@+
028a: 10d9                   moveb %a1@+,%a0@+
028c: 10d9                   moveb %a1@+,%a0@+
028e: d0fc 003d              addaw #61,%a0
0292: 10d9                   moveb %a1@+,%a0@+
0294: 10d9                   moveb %a1@+,%a0@+
0296: 10d9                   moveb %a1@+,%a0@+
0298: d0fc 003d              addaw #61,%a0
029c: 10d9                   moveb %a1@+,%a0@+
029e: 10d9                   moveb %a1@+,%a0@+
02a0: 10d9                   moveb %a1@+,%a0@+
02a2: d0fc 003d              addaw #61,%a0
02a6: 10d9                   moveb %a1@+,%a0@+
02a8: 10d9                   moveb %a1@+,%a0@+
02aa: 10d9                   moveb %a1@+,%a0@+
02ac: d0fc 003d              addaw #61,%a0
02b0: 10d9                   moveb %a1@+,%a0@+
02b2: 10d9                   moveb %a1@+,%a0@+
02b4: 10d9                   moveb %a1@+,%a0@+
02b6: d0fc 003d              addaw #61,%a0
02ba: 10d9                   moveb %a1@+,%a0@+
02bc: 10d9                   moveb %a1@+,%a0@+
02be: 10d9                   moveb %a1@+,%a0@+
02c0: d0fc 003d              addaw #61,%a0
02c4: 10d9                   moveb %a1@+,%a0@+
02c6: 10d9                   moveb %a1@+,%a0@+
02c8: 10d9                   moveb %a1@+,%a0@+
02ca: d0fc 003d              addaw #61,%a0
02ce: 10d9                   moveb %a1@+,%a0@+
02d0: 10d9                   moveb %a1@+,%a0@+
02d2: 10d9                   moveb %a1@+,%a0@+
02d4: d0fc 003d              addaw #61,%a0
02d8: 10d9                   moveb %a1@+,%a0@+
02da: 10d9                   moveb %a1@+,%a0@+
02dc: 10d9                   moveb %a1@+,%a0@+
02de: d0fc 003d              addaw #61,%a0
02e2: 10d9                   moveb %a1@+,%a0@+
02e4: 10d9                   moveb %a1@+,%a0@+
02e6: 10d9                   moveb %a1@+,%a0@+
02e8: d0fc 003d              addaw #61,%a0
02ec: 4cdf 0300              moveml %sp@+,%a0-%a1
02f0: dffc 0000 0008         addal #8,%sp
02f6: 6000 0162              braw 0x45a
02fa: 0c40 0028              cmpiw #40,%d0
02fe: 6600 00d4              bnew 0x3d4
0302: 202d a1ce              movel %a5@(-24114),%d0
0306: 0680 0000 5000         addil #20480,%d0
030c: 322e fffe              movew %fp@(-2),%d1
0310: 48c1                   extl %d1
0312: d081                   addl %d1,%d0
0314: 2f00                   movel %d0,%sp@-
0316: 2f2e 0008              movel %fp@(8),%sp@-
031a: 48e7 00c0              moveml %a0-%a1,%sp@-
031e: 226f 0008              moveal %sp@(8),%a1
0322: 206f 000c              moveal %sp@(12),%a0
0326: 10d9                   moveb %a1@+,%a0@+
0328: 10d9                   moveb %a1@+,%a0@+
032a: 10d9                   moveb %a1@+,%a0@+
032c: d0fc 003d              addaw #61,%a0
0330: 10d9                   moveb %a1@+,%a0@+
0332: 10d9                   moveb %a1@+,%a0@+
0334: 10d9                   moveb %a1@+,%a0@+
0336: d0fc 003d              addaw #61,%a0
033a: 10d9                   moveb %a1@+,%a0@+
033c: 10d9                   moveb %a1@+,%a0@+
033e: 10d9                   moveb %a1@+,%a0@+
0340: d0fc 003d              addaw #61,%a0
0344: 10d9                   moveb %a1@+,%a0@+
0346: 10d9                   moveb %a1@+,%a0@+
0348: 10d9                   moveb %a1@+,%a0@+
034a: d0fc 003d              addaw #61,%a0
034e: 10d9                   moveb %a1@+,%a0@+
0350: 10d9                   moveb %a1@+,%a0@+
0352: 10d9                   moveb %a1@+,%a0@+
0354: d0fc 003d              addaw #61,%a0
0358: 10d9                   moveb %a1@+,%a0@+
035a: 10d9                   moveb %a1@+,%a0@+
035c: 10d9                   moveb %a1@+,%a0@+
035e: d0fc 003d              addaw #61,%a0
0362: 10d9                   moveb %a1@+,%a0@+
0364: 10d9                   moveb %a1@+,%a0@+
0366: 10d9                   moveb %a1@+,%a0@+
0368: d0fc 003d              addaw #61,%a0
036c: 10d9                   moveb %a1@+,%a0@+
036e: 10d9                   moveb %a1@+,%a0@+
0370: 10d9                   moveb %a1@+,%a0@+
0372: d0fc 003d              addaw #61,%a0
0376: 10d9                   moveb %a1@+,%a0@+
0378: 10d9                   moveb %a1@+,%a0@+
037a: 10d9                   moveb %a1@+,%a0@+
037c: d0fc 003d              addaw #61,%a0
0380: 10d9                   moveb %a1@+,%a0@+
0382: 10d9                   moveb %a1@+,%a0@+
0384: 10d9                   moveb %a1@+,%a0@+
0386: d0fc 003d              addaw #61,%a0
038a: 10d9                   moveb %a1@+,%a0@+
038c: 10d9                   moveb %a1@+,%a0@+
038e: 10d9                   moveb %a1@+,%a0@+
0390: d0fc 003d              addaw #61,%a0
0394: 10d9                   moveb %a1@+,%a0@+
0396: 10d9                   moveb %a1@+,%a0@+
0398: 10d9                   moveb %a1@+,%a0@+
039a: d0fc 003d              addaw #61,%a0
039e: 10d9                   moveb %a1@+,%a0@+
03a0: 10d9                   moveb %a1@+,%a0@+
03a2: 10d9                   moveb %a1@+,%a0@+
03a4: d0fc 003d              addaw #61,%a0
03a8: 10d9                   moveb %a1@+,%a0@+
03aa: 10d9                   moveb %a1@+,%a0@+
03ac: 10d9                   moveb %a1@+,%a0@+
03ae: d0fc 003d              addaw #61,%a0
03b2: 10d9                   moveb %a1@+,%a0@+
03b4: 10d9                   moveb %a1@+,%a0@+
03b6: 10d9                   moveb %a1@+,%a0@+
03b8: d0fc 003d              addaw #61,%a0
03bc: 10d9                   moveb %a1@+,%a0@+
03be: 10d9                   moveb %a1@+,%a0@+
03c0: 10d9                   moveb %a1@+,%a0@+
03c2: d0fc 003d              addaw #61,%a0
03c6: 4cdf 0300              moveml %sp@+,%a0-%a1
03ca: dffc 0000 0008         addal #8,%sp
03d0: 6000 0088              braw 0x45a
03d4: 0c40 0029              cmpiw #41,%d0
03d8: 6600 0080              bnew 0x45a
03dc: 202d a1ce              movel %a5@(-24114),%d0
03e0: 0680 0000 5200         addil #20992,%d0
03e6: 322e fffe              movew %fp@(-2),%d1
03ea: 48c1                   extl %d1
03ec: d081                   addl %d1,%d0
03ee: 2f00                   movel %d0,%sp@-
03f0: 2f2e 0008              movel %fp@(8),%sp@-
03f4: 48e7 00c0              moveml %a0-%a1,%sp@-
03f8: 226f 0008              moveal %sp@(8),%a1
03fc: 206f 000c              moveal %sp@(12),%a0
0400: 10d9                   moveb %a1@+,%a0@+
0402: 10d9                   moveb %a1@+,%a0@+
0404: 10d9                   moveb %a1@+,%a0@+
0406: d0fc 003d              addaw #61,%a0
040a: 10d9                   moveb %a1@+,%a0@+
040c: 10d9                   moveb %a1@+,%a0@+
040e: 10d9                   moveb %a1@+,%a0@+
0410: d0fc 003d              addaw #61,%a0
0414: 10d9                   moveb %a1@+,%a0@+
0416: 10d9                   moveb %a1@+,%a0@+
0418: 10d9                   moveb %a1@+,%a0@+
041a: d0fc 003d              addaw #61,%a0
041e: 10d9                   moveb %a1@+,%a0@+
0420: 10d9                   moveb %a1@+,%a0@+
0422: 10d9                   moveb %a1@+,%a0@+
0424: d0fc 003d              addaw #61,%a0
0428: 10d9                   moveb %a1@+,%a0@+
042a: 10d9                   moveb %a1@+,%a0@+
042c: 10d9                   moveb %a1@+,%a0@+
042e: d0fc 003d              addaw #61,%a0
0432: 10d9                   moveb %a1@+,%a0@+
0434: 10d9                   moveb %a1@+,%a0@+
0436: 10d9                   moveb %a1@+,%a0@+
0438: d0fc 003d              addaw #61,%a0
043c: 10d9                   moveb %a1@+,%a0@+
043e: 10d9                   moveb %a1@+,%a0@+
0440: 10d9                   moveb %a1@+,%a0@+
0442: d0fc 003d              addaw #61,%a0
0446: 10d9                   moveb %a1@+,%a0@+
0448: 10d9                   moveb %a1@+,%a0@+
044a: 10d9                   moveb %a1@+,%a0@+
044c: d0fc 003d              addaw #61,%a0
0450: 4cdf 0300              moveml %sp@+,%a0-%a1
0454: dffc 0000 0008         addal #8,%sp
045a: 6000 0ec6              braw 0x1322
045e: 0c40 005e              cmpiw #94,%d0
0462: 6600 0358              bnew 0x7bc
0466: 302e fffc              movew %fp@(-4),%d0
046a: 0c40 0000              cmpiw #0,%d0
046e: 6d00 00fc              bltw 0x56c
0472: 0c40 0027              cmpiw #39,%d0
0476: 6e00 00f4              bgtw 0x56c
047a: 302e fffc              movew %fp@(-4),%d0
047e: 7209                   moveq #9,%d1
0480: e368                   lslw %d1,%d0
0482: 48c0                   extl %d0
0484: d0ad a1ce              addl %a5@(-24114),%d0
0488: 2f00                   movel %d0,%sp@-
048a: 202e 0008              movel %fp@(8),%d0
048e: 5480                   addql #2,%d0
0490: 2f00                   movel %d0,%sp@-
0492: 48e7 00c0              moveml %a0-%a1,%sp@-
0496: 226f 0008              moveal %sp@(8),%a1
049a: 206f 000c              moveal %sp@(12),%a0
049e: 10d9                   moveb %a1@+,%a0@+
04a0: d0fc 003f              addaw #63,%a0
04a4: 5489                   addql #2,%a1
04a6: 10d9                   moveb %a1@+,%a0@+
04a8: d0fc 003f              addaw #63,%a0
04ac: 5489                   addql #2,%a1
04ae: 10d9                   moveb %a1@+,%a0@+
04b0: d0fc 003f              addaw #63,%a0
04b4: 5489                   addql #2,%a1
04b6: 10d9                   moveb %a1@+,%a0@+
04b8: d0fc 003f              addaw #63,%a0
04bc: 5489                   addql #2,%a1
04be: 10d9                   moveb %a1@+,%a0@+
04c0: d0fc 003f              addaw #63,%a0
04c4: 5489                   addql #2,%a1
04c6: 10d9                   moveb %a1@+,%a0@+
04c8: d0fc 003f              addaw #63,%a0
04cc: 5489                   addql #2,%a1
04ce: 10d9                   moveb %a1@+,%a0@+
04d0: d0fc 003f              addaw #63,%a0
04d4: 5489                   addql #2,%a1
04d6: 10d9                   moveb %a1@+,%a0@+
04d8: d0fc 003f              addaw #63,%a0
04dc: 5489                   addql #2,%a1
04de: 10d9                   moveb %a1@+,%a0@+
04e0: d0fc 003f              addaw #63,%a0
04e4: 5489                   addql #2,%a1
04e6: 10d9                   moveb %a1@+,%a0@+
04e8: d0fc 003f              addaw #63,%a0
04ec: 5489                   addql #2,%a1
04ee: 10d9                   moveb %a1@+,%a0@+
04f0: d0fc 003f              addaw #63,%a0
04f4: 5489                   addql #2,%a1
04f6: 10d9                   moveb %a1@+,%a0@+
04f8: d0fc 003f              addaw #63,%a0
04fc: 5489                   addql #2,%a1
04fe: 10d9                   moveb %a1@+,%a0@+
0500: d0fc 003f              addaw #63,%a0
0504: 5489                   addql #2,%a1
0506: 10d9                   moveb %a1@+,%a0@+
0508: d0fc 003f              addaw #63,%a0
050c: 5489                   addql #2,%a1
050e: 10d9                   moveb %a1@+,%a0@+
0510: d0fc 003f              addaw #63,%a0
0514: 5489                   addql #2,%a1
0516: 10d9                   moveb %a1@+,%a0@+
0518: d0fc 003f              addaw #63,%a0
051c: 5489                   addql #2,%a1
051e: 10d9                   moveb %a1@+,%a0@+
0520: d0fc 003f              addaw #63,%a0
0524: 5489                   addql #2,%a1
0526: 10d9                   moveb %a1@+,%a0@+
0528: d0fc 003f              addaw #63,%a0
052c: 5489                   addql #2,%a1
052e: 10d9                   moveb %a1@+,%a0@+
0530: d0fc 003f              addaw #63,%a0
0534: 5489                   addql #2,%a1
0536: 10d9                   moveb %a1@+,%a0@+
0538: d0fc 003f              addaw #63,%a0
053c: 5489                   addql #2,%a1
053e: 10d9                   moveb %a1@+,%a0@+
0540: d0fc 003f              addaw #63,%a0
0544: 5489                   addql #2,%a1
0546: 10d9                   moveb %a1@+,%a0@+
0548: d0fc 003f              addaw #63,%a0
054c: 5489                   addql #2,%a1
054e: 10d9                   moveb %a1@+,%a0@+
0550: d0fc 003f              addaw #63,%a0
0554: 5489                   addql #2,%a1
0556: 10d9                   moveb %a1@+,%a0@+
0558: d0fc 003f              addaw #63,%a0
055c: 5489                   addql #2,%a1
055e: 4cdf 0300              moveml %sp@+,%a0-%a1
0562: dffc 0000 0008         addal #8,%sp
0568: 6000 024e              braw 0x7b8
056c: 0c40 005e              cmpiw #94,%d0
0570: 6600 006c              bnew 0x5de
0574: 2f2d a1ce              movel %a5@(-24114),%sp@-
0578: 202e 0008              movel %fp@(8),%d0
057c: 0680 0000 0032         addil #50,%d0
0582: 2f00                   movel %d0,%sp@-
0584: 48e7 00c0              moveml %a0-%a1,%sp@-
0588: 226f 0008              moveal %sp@(8),%a1
058c: 206f 000c              moveal %sp@(12),%a0
0590: 10d9                   moveb %a1@+,%a0@+
0592: d0fc 003f              addaw #63,%a0
0596: 5489                   addql #2,%a1
0598: 10d9                   moveb %a1@+,%a0@+
059a: d0fc 003f              addaw #63,%a0
059e: 5489                   addql #2,%a1
05a0: 10d9                   moveb %a1@+,%a0@+
05a2: d0fc 003f              addaw #63,%a0
05a6: 5489                   addql #2,%a1
05a8: 10d9                   moveb %a1@+,%a0@+
05aa: d0fc 003f              addaw #63,%a0
05ae: 5489                   addql #2,%a1
05b0: 10d9                   moveb %a1@+,%a0@+
05b2: d0fc 003f              addaw #63,%a0
05b6: 5489                   addql #2,%a1
05b8: 10d9                   moveb %a1@+,%a0@+
05ba: d0fc 003f              addaw #63,%a0
05be: 5489                   addql #2,%a1
05c0: 10d9                   moveb %a1@+,%a0@+
05c2: d0fc 003f              addaw #63,%a0
05c6: 5489                   addql #2,%a1
05c8: 10d9                   moveb %a1@+,%a0@+
05ca: d0fc 003f              addaw #63,%a0
05ce: 5489                   addql #2,%a1
05d0: 4cdf 0300              moveml %sp@+,%a0-%a1
05d4: dffc 0000 0008         addal #8,%sp
05da: 6000 01dc              braw 0x7b8
05de: 0c40 005f              cmpiw #95,%d0
05e2: 6600 00ac              bnew 0x690
05e6: 2f2d a1ce              movel %a5@(-24114),%sp@-
05ea: 202e 0008              movel %fp@(8),%d0
05ee: 0680 0000 001a         addil #26,%d0
05f4: 2f00                   movel %d0,%sp@-
05f6: 48e7 00c0              moveml %a0-%a1,%sp@-
05fa: 226f 0008              moveal %sp@(8),%a1
05fe: 206f 000c              moveal %sp@(12),%a0
0602: 10d9                   moveb %a1@+,%a0@+
0604: d0fc 003f              addaw #63,%a0
0608: 5489                   addql #2,%a1
060a: 10d9                   moveb %a1@+,%a0@+
060c: d0fc 003f              addaw #63,%a0
0610: 5489                   addql #2,%a1
0612: 10d9                   moveb %a1@+,%a0@+
0614: d0fc 003f              addaw #63,%a0
0618: 5489                   addql #2,%a1
061a: 10d9                   moveb %a1@+,%a0@+
061c: d0fc 003f              addaw #63,%a0
0620: 5489                   addql #2,%a1
0622: 10d9                   moveb %a1@+,%a0@+
0624: d0fc 003f              addaw #63,%a0
0628: 5489                   addql #2,%a1
062a: 10d9                   moveb %a1@+,%a0@+
062c: d0fc 003f              addaw #63,%a0
0630: 5489                   addql #2,%a1
0632: 10d9                   moveb %a1@+,%a0@+
0634: d0fc 003f              addaw #63,%a0
0638: 5489                   addql #2,%a1
063a: 10d9                   moveb %a1@+,%a0@+
063c: d0fc 003f              addaw #63,%a0
0640: 5489                   addql #2,%a1
0642: 10d9                   moveb %a1@+,%a0@+
0644: d0fc 003f              addaw #63,%a0
0648: 5489                   addql #2,%a1
064a: 10d9                   moveb %a1@+,%a0@+
064c: d0fc 003f              addaw #63,%a0
0650: 5489                   addql #2,%a1
0652: 10d9                   moveb %a1@+,%a0@+
0654: d0fc 003f              addaw #63,%a0
0658: 5489                   addql #2,%a1
065a: 10d9                   moveb %a1@+,%a0@+
065c: d0fc 003f              addaw #63,%a0
0660: 5489                   addql #2,%a1
0662: 10d9                   moveb %a1@+,%a0@+
0664: d0fc 003f              addaw #63,%a0
0668: 5489                   addql #2,%a1
066a: 10d9                   moveb %a1@+,%a0@+
066c: d0fc 003f              addaw #63,%a0
0670: 5489                   addql #2,%a1
0672: 10d9                   moveb %a1@+,%a0@+
0674: d0fc 003f              addaw #63,%a0
0678: 5489                   addql #2,%a1
067a: 10d9                   moveb %a1@+,%a0@+
067c: d0fc 003f              addaw #63,%a0
0680: 5489                   addql #2,%a1
0682: 4cdf 0300              moveml %sp@+,%a0-%a1
0686: dffc 0000 0008         addal #8,%sp
068c: 6000 012a              braw 0x7b8
0690: 0c40 0028              cmpiw #40,%d0
0694: 6600 00b0              bnew 0x746
0698: 202d a1ce              movel %a5@(-24114),%d0
069c: 0680 0000 5000         addil #20480,%d0
06a2: 2f00                   movel %d0,%sp@-
06a4: 202e 0008              movel %fp@(8),%d0
06a8: 5480                   addql #2,%d0
06aa: 2f00                   movel %d0,%sp@-
06ac: 48e7 00c0              moveml %a0-%a1,%sp@-
06b0: 226f 0008              moveal %sp@(8),%a1
06b4: 206f 000c              moveal %sp@(12),%a0
06b8: 10d9                   moveb %a1@+,%a0@+
06ba: d0fc 003f              addaw #63,%a0
06be: 5489                   addql #2,%a1
06c0: 10d9                   moveb %a1@+,%a0@+
06c2: d0fc 003f              addaw #63,%a0
06c6: 5489                   addql #2,%a1
06c8: 10d9                   moveb %a1@+,%a0@+
06ca: d0fc 003f              addaw #63,%a0
06ce: 5489                   addql #2,%a1
06d0: 10d9                   moveb %a1@+,%a0@+
06d2: d0fc 003f              addaw #63,%a0
06d6: 5489                   addql #2,%a1
06d8: 10d9                   moveb %a1@+,%a0@+
06da: d0fc 003f              addaw #63,%a0
06de: 5489                   addql #2,%a1
06e0: 10d9                   moveb %a1@+,%a0@+
06e2: d0fc 003f              addaw #63,%a0
06e6: 5489                   addql #2,%a1
06e8: 10d9                   moveb %a1@+,%a0@+
06ea: d0fc 003f              addaw #63,%a0
06ee: 5489                   addql #2,%a1
06f0: 10d9                   moveb %a1@+,%a0@+
06f2: d0fc 003f              addaw #63,%a0
06f6: 5489                   addql #2,%a1
06f8: 10d9                   moveb %a1@+,%a0@+
06fa: d0fc 003f              addaw #63,%a0
06fe: 5489                   addql #2,%a1
0700: 10d9                   moveb %a1@+,%a0@+
0702: d0fc 003f              addaw #63,%a0
0706: 5489                   addql #2,%a1
0708: 10d9                   moveb %a1@+,%a0@+
070a: d0fc 003f              addaw #63,%a0
070e: 5489                   addql #2,%a1
0710: 10d9                   moveb %a1@+,%a0@+
0712: d0fc 003f              addaw #63,%a0
0716: 5489                   addql #2,%a1
0718: 10d9                   moveb %a1@+,%a0@+
071a: d0fc 003f              addaw #63,%a0
071e: 5489                   addql #2,%a1
0720: 10d9                   moveb %a1@+,%a0@+
0722: d0fc 003f              addaw #63,%a0
0726: 5489                   addql #2,%a1
0728: 10d9                   moveb %a1@+,%a0@+
072a: d0fc 003f              addaw #63,%a0
072e: 5489                   addql #2,%a1
0730: 10d9                   moveb %a1@+,%a0@+
0732: d0fc 003f              addaw #63,%a0
0736: 5489                   addql #2,%a1
0738: 4cdf 0300              moveml %sp@+,%a0-%a1
073c: dffc 0000 0008         addal #8,%sp
0742: 6000 0074              braw 0x7b8
0746: 0c40 0029              cmpiw #41,%d0
074a: 6600 006c              bnew 0x7b8
074e: 202d a1ce              movel %a5@(-24114),%d0
0752: 0680 0000 5200         addil #20992,%d0
0758: 2f00                   movel %d0,%sp@-
075a: 202e 0008              movel %fp@(8),%d0
075e: 5480                   addql #2,%d0
0760: 2f00                   movel %d0,%sp@-
0762: 48e7 00c0              moveml %a0-%a1,%sp@-
0766: 226f 0008              moveal %sp@(8),%a1
076a: 206f 000c              moveal %sp@(12),%a0
076e: 10d9                   moveb %a1@+,%a0@+
0770: d0fc 003f              addaw #63,%a0
0774: 5489                   addql #2,%a1
0776: 10d9                   moveb %a1@+,%a0@+
0778: d0fc 003f              addaw #63,%a0
077c: 5489                   addql #2,%a1
077e: 10d9                   moveb %a1@+,%a0@+
0780: d0fc 003f              addaw #63,%a0
0784: 5489                   addql #2,%a1
0786: 10d9                   moveb %a1@+,%a0@+
0788: d0fc 003f              addaw #63,%a0
078c: 5489                   addql #2,%a1
078e: 10d9                   moveb %a1@+,%a0@+
0790: d0fc 003f              addaw #63,%a0
0794: 5489                   addql #2,%a1
0796: 10d9                   moveb %a1@+,%a0@+
0798: d0fc 003f              addaw #63,%a0
079c: 5489                   addql #2,%a1
079e: 10d9                   moveb %a1@+,%a0@+
07a0: d0fc 003f              addaw #63,%a0
07a4: 5489                   addql #2,%a1
07a6: 10d9                   moveb %a1@+,%a0@+
07a8: d0fc 003f              addaw #63,%a0
07ac: 5489                   addql #2,%a1
07ae: 4cdf 0300              moveml %sp@+,%a0-%a1
07b2: dffc 0000 0008         addal #8,%sp
07b8: 6000 0b68              braw 0x1322
07bc: 0c40 005f              cmpiw #95,%d0
07c0: 6600 03e8              bnew 0xbaa
07c4: 302e fffc              movew %fp@(-4),%d0
07c8: 0c40 0000              cmpiw #0,%d0
07cc: 6d00 012c              bltw 0x8fa
07d0: 0c40 0027              cmpiw #39,%d0
07d4: 6e00 0124              bgtw 0x8fa
07d8: 302e fffc              movew %fp@(-4),%d0
07dc: 7209                   moveq #9,%d1
07de: e368                   lslw %d1,%d0
07e0: 48c0                   extl %d0
07e2: d0ad a1ce              addl %a5@(-24114),%d0
07e6: 2f00                   movel %d0,%sp@-
07e8: 202e 0008              movel %fp@(8),%d0
07ec: 5280                   addql #1,%d0
07ee: 2f00                   movel %d0,%sp@-
07f0: 48e7 00c0              moveml %a0-%a1,%sp@-
07f4: 226f 0008              moveal %sp@(8),%a1
07f8: 206f 000c              moveal %sp@(12),%a0
07fc: 10d9                   moveb %a1@+,%a0@+
07fe: 10d9                   moveb %a1@+,%a0@+
0800: d0fc 003e              addaw #62,%a0
0804: 5289                   addql #1,%a1
0806: 10d9                   moveb %a1@+,%a0@+
0808: 10d9                   moveb %a1@+,%a0@+
080a: d0fc 003e              addaw #62,%a0
080e: 5289                   addql #1,%a1
0810: 10d9                   moveb %a1@+,%a0@+
0812: 10d9                   moveb %a1@+,%a0@+
0814: d0fc 003e              addaw #62,%a0
0818: 5289                   addql #1,%a1
081a: 10d9                   moveb %a1@+,%a0@+
081c: 10d9                   moveb %a1@+,%a0@+
081e: d0fc 003e              addaw #62,%a0
0822: 5289                   addql #1,%a1
0824: 10d9                   moveb %a1@+,%a0@+
0826: 10d9                   moveb %a1@+,%a0@+
0828: d0fc 003e              addaw #62,%a0
082c: 5289                   addql #1,%a1
082e: 10d9                   moveb %a1@+,%a0@+
0830: 10d9                   moveb %a1@+,%a0@+
0832: d0fc 003e              addaw #62,%a0
0836: 5289                   addql #1,%a1
0838: 10d9                   moveb %a1@+,%a0@+
083a: 10d9                   moveb %a1@+,%a0@+
083c: d0fc 003e              addaw #62,%a0
0840: 5289                   addql #1,%a1
0842: 10d9                   moveb %a1@+,%a0@+
0844: 10d9                   moveb %a1@+,%a0@+
0846: d0fc 003e              addaw #62,%a0
084a: 5289                   addql #1,%a1
084c: 10d9                   moveb %a1@+,%a0@+
084e: 10d9                   moveb %a1@+,%a0@+
0850: d0fc 003e              addaw #62,%a0
0854: 5289                   addql #1,%a1
0856: 10d9                   moveb %a1@+,%a0@+
0858: 10d9                   moveb %a1@+,%a0@+
085a: d0fc 003e              addaw #62,%a0
085e: 5289                   addql #1,%a1
0860: 10d9                   moveb %a1@+,%a0@+
0862: 10d9                   moveb %a1@+,%a0@+
0864: d0fc 003e              addaw #62,%a0
0868: 5289                   addql #1,%a1
086a: 10d9                   moveb %a1@+,%a0@+
086c: 10d9                   moveb %a1@+,%a0@+
086e: d0fc 003e              addaw #62,%a0
0872: 5289                   addql #1,%a1
0874: 10d9                   moveb %a1@+,%a0@+
0876: 10d9                   moveb %a1@+,%a0@+
0878: d0fc 003e              addaw #62,%a0
087c: 5289                   addql #1,%a1
087e: 10d9                   moveb %a1@+,%a0@+
0880: 10d9                   moveb %a1@+,%a0@+
0882: d0fc 003e              addaw #62,%a0
0886: 5289                   addql #1,%a1
0888: 10d9                   moveb %a1@+,%a0@+
088a: 10d9                   moveb %a1@+,%a0@+
088c: d0fc 003e              addaw #62,%a0
0890: 5289                   addql #1,%a1
0892: 10d9                   moveb %a1@+,%a0@+
0894: 10d9                   moveb %a1@+,%a0@+
0896: d0fc 003e              addaw #62,%a0
089a: 5289                   addql #1,%a1
089c: 10d9                   moveb %a1@+,%a0@+
089e: 10d9                   moveb %a1@+,%a0@+
08a0: d0fc 003e              addaw #62,%a0
08a4: 5289                   addql #1,%a1
08a6: 10d9                   moveb %a1@+,%a0@+
08a8: 10d9                   moveb %a1@+,%a0@+
08aa: d0fc 003e              addaw #62,%a0
08ae: 5289                   addql #1,%a1
08b0: 10d9                   moveb %a1@+,%a0@+
08b2: 10d9                   moveb %a1@+,%a0@+
08b4: d0fc 003e              addaw #62,%a0
08b8: 5289                   addql #1,%a1
08ba: 10d9                   moveb %a1@+,%a0@+
08bc: 10d9                   moveb %a1@+,%a0@+
08be: d0fc 003e              addaw #62,%a0
08c2: 5289                   addql #1,%a1
08c4: 10d9                   moveb %a1@+,%a0@+
08c6: 10d9                   moveb %a1@+,%a0@+
08c8: d0fc 003e              addaw #62,%a0
08cc: 5289                   addql #1,%a1
08ce: 10d9                   moveb %a1@+,%a0@+
08d0: 10d9                   moveb %a1@+,%a0@+
08d2: d0fc 003e              addaw #62,%a0
08d6: 5289                   addql #1,%a1
08d8: 10d9                   moveb %a1@+,%a0@+
08da: 10d9                   moveb %a1@+,%a0@+
08dc: d0fc 003e              addaw #62,%a0
08e0: 5289                   addql #1,%a1
08e2: 10d9                   moveb %a1@+,%a0@+
08e4: 10d9                   moveb %a1@+,%a0@+
08e6: d0fc 003e              addaw #62,%a0
08ea: 5289                   addql #1,%a1
08ec: 4cdf 0300              moveml %sp@+,%a0-%a1
08f0: dffc 0000 0008         addal #8,%sp
08f6: 6000 02ae              braw 0xba6
08fa: 0c40 005e              cmpiw #94,%d0
08fe: 6600 007c              bnew 0x97c
0902: 2f2d a1ce              movel %a5@(-24114),%sp@-
0906: 202e 0008              movel %fp@(8),%d0
090a: 0680 0000 0031         addil #49,%d0
0910: 2f00                   movel %d0,%sp@-
0912: 48e7 00c0              moveml %a0-%a1,%sp@-
0916: 226f 0008              moveal %sp@(8),%a1
091a: 206f 000c              moveal %sp@(12),%a0
091e: 10d9                   moveb %a1@+,%a0@+
0920: 10d9                   moveb %a1@+,%a0@+
0922: d0fc 003e              addaw #62,%a0
0926: 5289                   addql #1,%a1
0928: 10d9                   moveb %a1@+,%a0@+
092a: 10d9                   moveb %a1@+,%a0@+
092c: d0fc 003e              addaw #62,%a0
0930: 5289                   addql #1,%a1
0932: 10d9                   moveb %a1@+,%a0@+
0934: 10d9                   moveb %a1@+,%a0@+
0936: d0fc 003e              addaw #62,%a0
093a: 5289                   addql #1,%a1
093c: 10d9                   moveb %a1@+,%a0@+
093e: 10d9                   moveb %a1@+,%a0@+
0940: d0fc 003e              addaw #62,%a0
0944: 5289                   addql #1,%a1
0946: 10d9                   moveb %a1@+,%a0@+
0948: 10d9                   moveb %a1@+,%a0@+
094a: d0fc 003e              addaw #62,%a0
094e: 5289                   addql #1,%a1
0950: 10d9                   moveb %a1@+,%a0@+
0952: 10d9                   moveb %a1@+,%a0@+
0954: d0fc 003e              addaw #62,%a0
0958: 5289                   addql #1,%a1
095a: 10d9                   moveb %a1@+,%a0@+
095c: 10d9                   moveb %a1@+,%a0@+
095e: d0fc 003e              addaw #62,%a0
0962: 5289                   addql #1,%a1
0964: 10d9                   moveb %a1@+,%a0@+
0966: 10d9                   moveb %a1@+,%a0@+
0968: d0fc 003e              addaw #62,%a0
096c: 5289                   addql #1,%a1
096e: 4cdf 0300              moveml %sp@+,%a0-%a1
0972: dffc 0000 0008         addal #8,%sp
0978: 6000 022c              braw 0xba6
097c: 0c40 005f              cmpiw #95,%d0
0980: 6600 00cc              bnew 0xa4e
0984: 2f2d a1ce              movel %a5@(-24114),%sp@-
0988: 202e 0008              movel %fp@(8),%d0
098c: 0680 0000 0019         addil #25,%d0
0992: 2f00                   movel %d0,%sp@-
0994: 48e7 00c0              moveml %a0-%a1,%sp@-
0998: 226f 0008              moveal %sp@(8),%a1
099c: 206f 000c              moveal %sp@(12),%a0
09a0: 10d9                   moveb %a1@+,%a0@+
09a2: 10d9                   moveb %a1@+,%a0@+
09a4: d0fc 003e              addaw #62,%a0
09a8: 5289                   addql #1,%a1
09aa: 10d9                   moveb %a1@+,%a0@+
09ac: 10d9                   moveb %a1@+,%a0@+
09ae: d0fc 003e              addaw #62,%a0
09b2: 5289                   addql #1,%a1
09b4: 10d9                   moveb %a1@+,%a0@+
09b6: 10d9                   moveb %a1@+,%a0@+
09b8: d0fc 003e              addaw #62,%a0
09bc: 5289                   addql #1,%a1
09be: 10d9                   moveb %a1@+,%a0@+
09c0: 10d9                   moveb %a1@+,%a0@+
09c2: d0fc 003e              addaw #62,%a0
09c6: 5289                   addql #1,%a1
09c8: 10d9                   moveb %a1@+,%a0@+
09ca: 10d9                   moveb %a1@+,%a0@+
09cc: d0fc 003e              addaw #62,%a0
09d0: 5289                   addql #1,%a1
09d2: 10d9                   moveb %a1@+,%a0@+
09d4: 10d9                   moveb %a1@+,%a0@+
09d6: d0fc 003e              addaw #62,%a0
09da: 5289                   addql #1,%a1
09dc: 10d9                   moveb %a1@+,%a0@+
09de: 10d9                   moveb %a1@+,%a0@+
09e0: d0fc 003e              addaw #62,%a0
09e4: 5289                   addql #1,%a1
09e6: 10d9                   moveb %a1@+,%a0@+
09e8: 10d9                   moveb %a1@+,%a0@+
09ea: d0fc 003e              addaw #62,%a0
09ee: 5289                   addql #1,%a1
09f0: 10d9                   moveb %a1@+,%a0@+
09f2: 10d9                   moveb %a1@+,%a0@+
09f4: d0fc 003e              addaw #62,%a0
09f8: 5289                   addql #1,%a1
09fa: 10d9                   moveb %a1@+,%a0@+
09fc: 10d9                   moveb %a1@+,%a0@+
09fe: d0fc 003e              addaw #62,%a0
0a02: 5289                   addql #1,%a1
0a04: 10d9                   moveb %a1@+,%a0@+
0a06: 10d9                   moveb %a1@+,%a0@+
0a08: d0fc 003e              addaw #62,%a0
0a0c: 5289                   addql #1,%a1
0a0e: 10d9                   moveb %a1@+,%a0@+
0a10: 10d9                   moveb %a1@+,%a0@+
0a12: d0fc 003e              addaw #62,%a0
0a16: 5289                   addql #1,%a1
0a18: 10d9                   moveb %a1@+,%a0@+
0a1a: 10d9                   moveb %a1@+,%a0@+
0a1c: d0fc 003e              addaw #62,%a0
0a20: 5289                   addql #1,%a1
0a22: 10d9                   moveb %a1@+,%a0@+
0a24: 10d9                   moveb %a1@+,%a0@+
0a26: d0fc 003e              addaw #62,%a0
0a2a: 5289                   addql #1,%a1
0a2c: 10d9                   moveb %a1@+,%a0@+
0a2e: 10d9                   moveb %a1@+,%a0@+
0a30: d0fc 003e              addaw #62,%a0
0a34: 5289                   addql #1,%a1
0a36: 10d9                   moveb %a1@+,%a0@+
0a38: 10d9                   moveb %a1@+,%a0@+
0a3a: d0fc 003e              addaw #62,%a0
0a3e: 5289                   addql #1,%a1
0a40: 4cdf 0300              moveml %sp@+,%a0-%a1
0a44: dffc 0000 0008         addal #8,%sp
0a4a: 6000 015a              braw 0xba6
0a4e: 0c40 0028              cmpiw #40,%d0
0a52: 6600 00d0              bnew 0xb24
0a56: 202d a1ce              movel %a5@(-24114),%d0
0a5a: 0680 0000 5000         addil #20480,%d0
0a60: 2f00                   movel %d0,%sp@-
0a62: 202e 0008              movel %fp@(8),%d0
0a66: 5280                   addql #1,%d0
0a68: 2f00                   movel %d0,%sp@-
0a6a: 48e7 00c0              moveml %a0-%a1,%sp@-
0a6e: 226f 0008              moveal %sp@(8),%a1
0a72: 206f 000c              moveal %sp@(12),%a0
0a76: 10d9                   moveb %a1@+,%a0@+
0a78: 10d9                   moveb %a1@+,%a0@+
0a7a: d0fc 003e              addaw #62,%a0
0a7e: 5289                   addql #1,%a1
0a80: 10d9                   moveb %a1@+,%a0@+
0a82: 10d9                   moveb %a1@+,%a0@+
0a84: d0fc 003e              addaw #62,%a0
0a88: 5289                   addql #1,%a1
0a8a: 10d9                   moveb %a1@+,%a0@+
0a8c: 10d9                   moveb %a1@+,%a0@+
0a8e: d0fc 003e              addaw #62,%a0
0a92: 5289                   addql #1,%a1
0a94: 10d9                   moveb %a1@+,%a0@+
0a96: 10d9                   moveb %a1@+,%a0@+
0a98: d0fc 003e              addaw #62,%a0
0a9c: 5289                   addql #1,%a1
0a9e: 10d9                   moveb %a1@+,%a0@+
0aa0: 10d9                   moveb %a1@+,%a0@+
0aa2: d0fc 003e              addaw #62,%a0
0aa6: 5289                   addql #1,%a1
0aa8: 10d9                   moveb %a1@+,%a0@+
0aaa: 10d9                   moveb %a1@+,%a0@+
0aac: d0fc 003e              addaw #62,%a0
0ab0: 5289                   addql #1,%a1
0ab2: 10d9                   moveb %a1@+,%a0@+
0ab4: 10d9                   moveb %a1@+,%a0@+
0ab6: d0fc 003e              addaw #62,%a0
0aba: 5289                   addql #1,%a1
0abc: 10d9                   moveb %a1@+,%a0@+
0abe: 10d9                   moveb %a1@+,%a0@+
0ac0: d0fc 003e              addaw #62,%a0
0ac4: 5289                   addql #1,%a1
0ac6: 10d9                   moveb %a1@+,%a0@+
0ac8: 10d9                   moveb %a1@+,%a0@+
0aca: d0fc 003e              addaw #62,%a0
0ace: 5289                   addql #1,%a1
0ad0: 10d9                   moveb %a1@+,%a0@+
0ad2: 10d9                   moveb %a1@+,%a0@+
0ad4: d0fc 003e              addaw #62,%a0
0ad8: 5289                   addql #1,%a1
0ada: 10d9                   moveb %a1@+,%a0@+
0adc: 10d9                   moveb %a1@+,%a0@+
0ade: d0fc 003e              addaw #62,%a0
0ae2: 5289                   addql #1,%a1
0ae4: 10d9                   moveb %a1@+,%a0@+
0ae6: 10d9                   moveb %a1@+,%a0@+
0ae8: d0fc 003e              addaw #62,%a0
0aec: 5289                   addql #1,%a1
0aee: 10d9                   moveb %a1@+,%a0@+
0af0: 10d9                   moveb %a1@+,%a0@+
0af2: d0fc 003e              addaw #62,%a0
0af6: 5289                   addql #1,%a1
0af8: 10d9                   moveb %a1@+,%a0@+
0afa: 10d9                   moveb %a1@+,%a0@+
0afc: d0fc 003e              addaw #62,%a0
0b00: 5289                   addql #1,%a1
0b02: 10d9                   moveb %a1@+,%a0@+
0b04: 10d9                   moveb %a1@+,%a0@+
0b06: d0fc 003e              addaw #62,%a0
0b0a: 5289                   addql #1,%a1
0b0c: 10d9                   moveb %a1@+,%a0@+
0b0e: 10d9                   moveb %a1@+,%a0@+
0b10: d0fc 003e              addaw #62,%a0
0b14: 5289                   addql #1,%a1
0b16: 4cdf 0300              moveml %sp@+,%a0-%a1
0b1a: dffc 0000 0008         addal #8,%sp
0b20: 6000 0084              braw 0xba6
0b24: 0c40 0029              cmpiw #41,%d0
0b28: 6600 007c              bnew 0xba6
0b2c: 202d a1ce              movel %a5@(-24114),%d0
0b30: 0680 0000 5200         addil #20992,%d0
0b36: 2f00                   movel %d0,%sp@-
0b38: 202e 0008              movel %fp@(8),%d0
0b3c: 5280                   addql #1,%d0
0b3e: 2f00                   movel %d0,%sp@-
0b40: 48e7 00c0              moveml %a0-%a1,%sp@-
0b44: 226f 0008              moveal %sp@(8),%a1
0b48: 206f 000c              moveal %sp@(12),%a0
0b4c: 10d9                   moveb %a1@+,%a0@+
0b4e: 10d9                   moveb %a1@+,%a0@+
0b50: d0fc 003e              addaw #62,%a0
0b54: 5289                   addql #1,%a1
0b56: 10d9                   moveb %a1@+,%a0@+
0b58: 10d9                   moveb %a1@+,%a0@+
0b5a: d0fc 003e              addaw #62,%a0
0b5e: 5289                   addql #1,%a1
0b60: 10d9                   moveb %a1@+,%a0@+
0b62: 10d9                   moveb %a1@+,%a0@+
0b64: d0fc 003e              addaw #62,%a0
0b68: 5289                   addql #1,%a1
0b6a: 10d9                   moveb %a1@+,%a0@+
0b6c: 10d9                   moveb %a1@+,%a0@+
0b6e: d0fc 003e              addaw #62,%a0
0b72: 5289                   addql #1,%a1
0b74: 10d9                   moveb %a1@+,%a0@+
0b76: 10d9                   moveb %a1@+,%a0@+
0b78: d0fc 003e              addaw #62,%a0
0b7c: 5289                   addql #1,%a1
0b7e: 10d9                   moveb %a1@+,%a0@+
0b80: 10d9                   moveb %a1@+,%a0@+
0b82: d0fc 003e              addaw #62,%a0
0b86: 5289                   addql #1,%a1
0b88: 10d9                   moveb %a1@+,%a0@+
0b8a: 10d9                   moveb %a1@+,%a0@+
0b8c: d0fc 003e              addaw #62,%a0
0b90: 5289                   addql #1,%a1
0b92: 10d9                   moveb %a1@+,%a0@+
0b94: 10d9                   moveb %a1@+,%a0@+
0b96: d0fc 003e              addaw #62,%a0
0b9a: 5289                   addql #1,%a1
0b9c: 4cdf 0300              moveml %sp@+,%a0-%a1
0ba0: dffc 0000 0008         addal #8,%sp
0ba6: 6000 077a              braw 0x1322
0baa: 0c40 0028              cmpiw #40,%d0
0bae: 6600 0400              bnew 0xfb0
0bb2: 302e fffc              movew %fp@(-4),%d0
0bb6: 0c40 0000              cmpiw #0,%d0
0bba: 6d00 0130              bltw 0xcec
0bbe: 0c40 0027              cmpiw #39,%d0
0bc2: 6e00 0128              bgtw 0xcec
0bc6: 202d a1ce              movel %a5@(-24114),%d0
0bca: 0680 0000 0028         addil #40,%d0
0bd0: 322e fffc              movew %fp@(-4),%d1
0bd4: 7409                   moveq #9,%d2
0bd6: e569                   lslw %d2,%d1
0bd8: 48c1                   extl %d1
0bda: d081                   addl %d1,%d0
0bdc: 2f00                   movel %d0,%sp@-
0bde: 2f2e 0008              movel %fp@(8),%sp@-
0be2: 48e7 00c0              moveml %a0-%a1,%sp@-
0be6: 226f 0008              moveal %sp@(8),%a1
0bea: 206f 000c              moveal %sp@(12),%a0
0bee: 10d9                   moveb %a1@+,%a0@+
0bf0: 10d9                   moveb %a1@+,%a0@+
0bf2: d0fc 003e              addaw #62,%a0
0bf6: 5289                   addql #1,%a1
0bf8: 10d9                   moveb %a1@+,%a0@+
0bfa: 10d9                   moveb %a1@+,%a0@+
0bfc: d0fc 003e              addaw #62,%a0
0c00: 5289                   addql #1,%a1
0c02: 10d9                   moveb %a1@+,%a0@+
0c04: 10d9                   moveb %a1@+,%a0@+
0c06: d0fc 003e              addaw #62,%a0
0c0a: 5289                   addql #1,%a1
0c0c: 10d9                   moveb %a1@+,%a0@+
0c0e: 10d9                   moveb %a1@+,%a0@+
0c10: d0fc 003e              addaw #62,%a0
0c14: 5289                   addql #1,%a1
0c16: 10d9                   moveb %a1@+,%a0@+
0c18: 10d9                   moveb %a1@+,%a0@+
0c1a: d0fc 003e              addaw #62,%a0
0c1e: 5289                   addql #1,%a1
0c20: 10d9                   moveb %a1@+,%a0@+
0c22: 10d9                   moveb %a1@+,%a0@+
0c24: d0fc 003e              addaw #62,%a0
0c28: 5289                   addql #1,%a1
0c2a: 10d9                   moveb %a1@+,%a0@+
0c2c: 10d9                   moveb %a1@+,%a0@+
0c2e: d0fc 003e              addaw #62,%a0
0c32: 5289                   addql #1,%a1
0c34: 10d9                   moveb %a1@+,%a0@+
0c36: 10d9                   moveb %a1@+,%a0@+
0c38: d0fc 003e              addaw #62,%a0
0c3c: 5289                   addql #1,%a1
0c3e: 10d9                   moveb %a1@+,%a0@+
0c40: 10d9                   moveb %a1@+,%a0@+
0c42: d0fc 003e              addaw #62,%a0
0c46: 5289                   addql #1,%a1
0c48: 10d9                   moveb %a1@+,%a0@+
0c4a: 10d9                   moveb %a1@+,%a0@+
0c4c: d0fc 003e              addaw #62,%a0
0c50: 5289                   addql #1,%a1
0c52: 10d9                   moveb %a1@+,%a0@+
0c54: 10d9                   moveb %a1@+,%a0@+
0c56: d0fc 003e              addaw #62,%a0
0c5a: 5289                   addql #1,%a1
0c5c: 10d9                   moveb %a1@+,%a0@+
0c5e: 10d9                   moveb %a1@+,%a0@+
0c60: d0fc 003e              addaw #62,%a0
0c64: 5289                   addql #1,%a1
0c66: 10d9                   moveb %a1@+,%a0@+
0c68: 10d9                   moveb %a1@+,%a0@+
0c6a: d0fc 003e              addaw #62,%a0
0c6e: 5289                   addql #1,%a1
0c70: 10d9                   moveb %a1@+,%a0@+
0c72: 10d9                   moveb %a1@+,%a0@+
0c74: d0fc 003e              addaw #62,%a0
0c78: 5289                   addql #1,%a1
0c7a: 10d9                   moveb %a1@+,%a0@+
0c7c: 10d9                   moveb %a1@+,%a0@+
0c7e: d0fc 003e              addaw #62,%a0
0c82: 5289                   addql #1,%a1
0c84: 10d9                   moveb %a1@+,%a0@+
0c86: 10d9                   moveb %a1@+,%a0@+
0c88: d0fc 003e              addaw #62,%a0
0c8c: 5289                   addql #1,%a1
0c8e: 10d9                   moveb %a1@+,%a0@+
0c90: 10d9                   moveb %a1@+,%a0@+
0c92: d0fc 003e              addaw #62,%a0
0c96: 5289                   addql #1,%a1
0c98: 10d9                   moveb %a1@+,%a0@+
0c9a: 10d9                   moveb %a1@+,%a0@+
0c9c: d0fc 003e              addaw #62,%a0
0ca0: 5289                   addql #1,%a1
0ca2: 10d9                   moveb %a1@+,%a0@+
0ca4: 10d9                   moveb %a1@+,%a0@+
0ca6: d0fc 003e              addaw #62,%a0
0caa: 5289                   addql #1,%a1
0cac: 10d9                   moveb %a1@+,%a0@+
0cae: 10d9                   moveb %a1@+,%a0@+
0cb0: d0fc 003e              addaw #62,%a0
0cb4: 5289                   addql #1,%a1
0cb6: 10d9                   moveb %a1@+,%a0@+
0cb8: 10d9                   moveb %a1@+,%a0@+
0cba: d0fc 003e              addaw #62,%a0
0cbe: 5289                   addql #1,%a1
0cc0: 10d9                   moveb %a1@+,%a0@+
0cc2: 10d9                   moveb %a1@+,%a0@+
0cc4: d0fc 003e              addaw #62,%a0
0cc8: 5289                   addql #1,%a1
0cca: 10d9                   moveb %a1@+,%a0@+
0ccc: 10d9                   moveb %a1@+,%a0@+
0cce: d0fc 003e              addaw #62,%a0
0cd2: 5289                   addql #1,%a1
0cd4: 10d9                   moveb %a1@+,%a0@+
0cd6: 10d9                   moveb %a1@+,%a0@+
0cd8: d0fc 003e              addaw #62,%a0
0cdc: 5289                   addql #1,%a1
0cde: 4cdf 0300              moveml %sp@+,%a0-%a1
0ce2: dffc 0000 0008         addal #8,%sp
0ce8: 6000 02c2              braw 0xfac
0cec: 0c40 005e              cmpiw #94,%d0
0cf0: 6600 0084              bnew 0xd76
0cf4: 202d a1ce              movel %a5@(-24114),%d0
0cf8: 0680 0000 0028         addil #40,%d0
0cfe: 2f00                   movel %d0,%sp@-
0d00: 202e 0008              movel %fp@(8),%d0
0d04: 0680 0000 0030         addil #48,%d0
0d0a: 2f00                   movel %d0,%sp@-
0d0c: 48e7 00c0              moveml %a0-%a1,%sp@-
0d10: 226f 0008              moveal %sp@(8),%a1
0d14: 206f 000c              moveal %sp@(12),%a0
0d18: 10d9                   moveb %a1@+,%a0@+
0d1a: 10d9                   moveb %a1@+,%a0@+
0d1c: d0fc 003e              addaw #62,%a0
0d20: 5289                   addql #1,%a1
0d22: 10d9                   moveb %a1@+,%a0@+
0d24: 10d9                   moveb %a1@+,%a0@+
0d26: d0fc 003e              addaw #62,%a0
0d2a: 5289                   addql #1,%a1
0d2c: 10d9                   moveb %a1@+,%a0@+
0d2e: 10d9                   moveb %a1@+,%a0@+
0d30: d0fc 003e              addaw #62,%a0
0d34: 5289                   addql #1,%a1
0d36: 10d9                   moveb %a1@+,%a0@+
0d38: 10d9                   moveb %a1@+,%a0@+
0d3a: d0fc 003e              addaw #62,%a0
0d3e: 5289                   addql #1,%a1
0d40: 10d9                   moveb %a1@+,%a0@+
0d42: 10d9                   moveb %a1@+,%a0@+
0d44: d0fc 003e              addaw #62,%a0
0d48: 5289                   addql #1,%a1
0d4a: 10d9                   moveb %a1@+,%a0@+
0d4c: 10d9                   moveb %a1@+,%a0@+
0d4e: d0fc 003e              addaw #62,%a0
0d52: 5289                   addql #1,%a1
0d54: 10d9                   moveb %a1@+,%a0@+
0d56: 10d9                   moveb %a1@+,%a0@+
0d58: d0fc 003e              addaw #62,%a0
0d5c: 5289                   addql #1,%a1
0d5e: 10d9                   moveb %a1@+,%a0@+
0d60: 10d9                   moveb %a1@+,%a0@+
0d62: d0fc 003e              addaw #62,%a0
0d66: 5289                   addql #1,%a1
0d68: 4cdf 0300              moveml %sp@+,%a0-%a1
0d6c: dffc 0000 0008         addal #8,%sp
0d72: 6000 0238              braw 0xfac
0d76: 0c40 005f              cmpiw #95,%d0
0d7a: 6600 00d4              bnew 0xe50
0d7e: 202d a1ce              movel %a5@(-24114),%d0
0d82: 0680 0000 0028         addil #40,%d0
0d88: 2f00                   movel %d0,%sp@-
0d8a: 202e 0008              movel %fp@(8),%d0
0d8e: 0680 0000 0018         addil #24,%d0
0d94: 2f00                   movel %d0,%sp@-
0d96: 48e7 00c0              moveml %a0-%a1,%sp@-
0d9a: 226f 0008              moveal %sp@(8),%a1
0d9e: 206f 000c              moveal %sp@(12),%a0
0da2: 10d9                   moveb %a1@+,%a0@+
0da4: 10d9                   moveb %a1@+,%a0@+
0da6: d0fc 003e              addaw #62,%a0
0daa: 5289                   addql #1,%a1
0dac: 10d9                   moveb %a1@+,%a0@+
0dae: 10d9                   moveb %a1@+,%a0@+
0db0: d0fc 003e              addaw #62,%a0
0db4: 5289                   addql #1,%a1
0db6: 10d9                   moveb %a1@+,%a0@+
0db8: 10d9                   moveb %a1@+,%a0@+
0dba: d0fc 003e              addaw #62,%a0
0dbe: 5289                   addql #1,%a1
0dc0: 10d9                   moveb %a1@+,%a0@+
0dc2: 10d9                   moveb %a1@+,%a0@+
0dc4: d0fc 003e              addaw #62,%a0
0dc8: 5289                   addql #1,%a1
0dca: 10d9                   moveb %a1@+,%a0@+
0dcc: 10d9                   moveb %a1@+,%a0@+
0dce: d0fc 003e              addaw #62,%a0
0dd2: 5289                   addql #1,%a1
0dd4: 10d9                   moveb %a1@+,%a0@+
0dd6: 10d9                   moveb %a1@+,%a0@+
0dd8: d0fc 003e              addaw #62,%a0
0ddc: 5289                   addql #1,%a1
0dde: 10d9                   moveb %a1@+,%a0@+
0de0: 10d9                   moveb %a1@+,%a0@+
0de2: d0fc 003e              addaw #62,%a0
0de6: 5289                   addql #1,%a1
0de8: 10d9                   moveb %a1@+,%a0@+
0dea: 10d9                   moveb %a1@+,%a0@+
0dec: d0fc 003e              addaw #62,%a0
0df0: 5289                   addql #1,%a1
0df2: 10d9                   moveb %a1@+,%a0@+
0df4: 10d9                   moveb %a1@+,%a0@+
0df6: d0fc 003e              addaw #62,%a0
0dfa: 5289                   addql #1,%a1
0dfc: 10d9                   moveb %a1@+,%a0@+
0dfe: 10d9                   moveb %a1@+,%a0@+
0e00: d0fc 003e              addaw #62,%a0
0e04: 5289                   addql #1,%a1
0e06: 10d9                   moveb %a1@+,%a0@+
0e08: 10d9                   moveb %a1@+,%a0@+
0e0a: d0fc 003e              addaw #62,%a0
0e0e: 5289                   addql #1,%a1
0e10: 10d9                   moveb %a1@+,%a0@+
0e12: 10d9                   moveb %a1@+,%a0@+
0e14: d0fc 003e              addaw #62,%a0
0e18: 5289                   addql #1,%a1
0e1a: 10d9                   moveb %a1@+,%a0@+
0e1c: 10d9                   moveb %a1@+,%a0@+
0e1e: d0fc 003e              addaw #62,%a0
0e22: 5289                   addql #1,%a1
0e24: 10d9                   moveb %a1@+,%a0@+
0e26: 10d9                   moveb %a1@+,%a0@+
0e28: d0fc 003e              addaw #62,%a0
0e2c: 5289                   addql #1,%a1
0e2e: 10d9                   moveb %a1@+,%a0@+
0e30: 10d9                   moveb %a1@+,%a0@+
0e32: d0fc 003e              addaw #62,%a0
0e36: 5289                   addql #1,%a1
0e38: 10d9                   moveb %a1@+,%a0@+
0e3a: 10d9                   moveb %a1@+,%a0@+
0e3c: d0fc 003e              addaw #62,%a0
0e40: 5289                   addql #1,%a1
0e42: 4cdf 0300              moveml %sp@+,%a0-%a1
0e46: dffc 0000 0008         addal #8,%sp
0e4c: 6000 015e              braw 0xfac
0e50: 0c40 0028              cmpiw #40,%d0
0e54: 6600 00d2              bnew 0xf28
0e58: 202d a1ce              movel %a5@(-24114),%d0
0e5c: 0680 0000 5000         addil #20480,%d0
0e62: 0680 0000 0028         addil #40,%d0
0e68: 2f00                   movel %d0,%sp@-
0e6a: 2f2e 0008              movel %fp@(8),%sp@-
0e6e: 48e7 00c0              moveml %a0-%a1,%sp@-
0e72: 226f 0008              moveal %sp@(8),%a1
0e76: 206f 000c              moveal %sp@(12),%a0
0e7a: 10d9                   moveb %a1@+,%a0@+
0e7c: 10d9                   moveb %a1@+,%a0@+
0e7e: d0fc 003e              addaw #62,%a0
0e82: 5289                   addql #1,%a1
0e84: 10d9                   moveb %a1@+,%a0@+
0e86: 10d9                   moveb %a1@+,%a0@+
0e88: d0fc 003e              addaw #62,%a0
0e8c: 5289                   addql #1,%a1
0e8e: 10d9                   moveb %a1@+,%a0@+
0e90: 10d9                   moveb %a1@+,%a0@+
0e92: d0fc 003e              addaw #62,%a0
0e96: 5289                   addql #1,%a1
0e98: 10d9                   moveb %a1@+,%a0@+
0e9a: 10d9                   moveb %a1@+,%a0@+
0e9c: d0fc 003e              addaw #62,%a0
0ea0: 5289                   addql #1,%a1
0ea2: 10d9                   moveb %a1@+,%a0@+
0ea4: 10d9                   moveb %a1@+,%a0@+
0ea6: d0fc 003e              addaw #62,%a0
0eaa: 5289                   addql #1,%a1
0eac: 10d9                   moveb %a1@+,%a0@+
0eae: 10d9                   moveb %a1@+,%a0@+
0eb0: d0fc 003e              addaw #62,%a0
0eb4: 5289                   addql #1,%a1
0eb6: 10d9                   moveb %a1@+,%a0@+
0eb8: 10d9                   moveb %a1@+,%a0@+
0eba: d0fc 003e              addaw #62,%a0
0ebe: 5289                   addql #1,%a1
0ec0: 10d9                   moveb %a1@+,%a0@+
0ec2: 10d9                   moveb %a1@+,%a0@+
0ec4: d0fc 003e              addaw #62,%a0
0ec8: 5289                   addql #1,%a1
0eca: 10d9                   moveb %a1@+,%a0@+
0ecc: 10d9                   moveb %a1@+,%a0@+
0ece: d0fc 003e              addaw #62,%a0
0ed2: 5289                   addql #1,%a1
0ed4: 10d9                   moveb %a1@+,%a0@+
0ed6: 10d9                   moveb %a1@+,%a0@+
0ed8: d0fc 003e              addaw #62,%a0
0edc: 5289                   addql #1,%a1
0ede: 10d9                   moveb %a1@+,%a0@+
0ee0: 10d9                   moveb %a1@+,%a0@+
0ee2: d0fc 003e              addaw #62,%a0
0ee6: 5289                   addql #1,%a1
0ee8: 10d9                   moveb %a1@+,%a0@+
0eea: 10d9                   moveb %a1@+,%a0@+
0eec: d0fc 003e              addaw #62,%a0
0ef0: 5289                   addql #1,%a1
0ef2: 10d9                   moveb %a1@+,%a0@+
0ef4: 10d9                   moveb %a1@+,%a0@+
0ef6: d0fc 003e              addaw #62,%a0
0efa: 5289                   addql #1,%a1
0efc: 10d9                   moveb %a1@+,%a0@+
0efe: 10d9                   moveb %a1@+,%a0@+
0f00: d0fc 003e              addaw #62,%a0
0f04: 5289                   addql #1,%a1
0f06: 10d9                   moveb %a1@+,%a0@+
0f08: 10d9                   moveb %a1@+,%a0@+
0f0a: d0fc 003e              addaw #62,%a0
0f0e: 5289                   addql #1,%a1
0f10: 10d9                   moveb %a1@+,%a0@+
0f12: 10d9                   moveb %a1@+,%a0@+
0f14: d0fc 003e              addaw #62,%a0
0f18: 5289                   addql #1,%a1
0f1a: 4cdf 0300              moveml %sp@+,%a0-%a1
0f1e: dffc 0000 0008         addal #8,%sp
0f24: 6000 0086              braw 0xfac
0f28: 0c40 0029              cmpiw #41,%d0
0f2c: 6600 007e              bnew 0xfac
0f30: 202d a1ce              movel %a5@(-24114),%d0
0f34: 0680 0000 5200         addil #20992,%d0
0f3a: 0680 0000 0028         addil #40,%d0
0f40: 2f00                   movel %d0,%sp@-
0f42: 2f2e 0008              movel %fp@(8),%sp@-
0f46: 48e7 00c0              moveml %a0-%a1,%sp@-
0f4a: 226f 0008              moveal %sp@(8),%a1
0f4e: 206f 000c              moveal %sp@(12),%a0
0f52: 10d9                   moveb %a1@+,%a0@+
0f54: 10d9                   moveb %a1@+,%a0@+
0f56: d0fc 003e              addaw #62,%a0
0f5a: 5289                   addql #1,%a1
0f5c: 10d9                   moveb %a1@+,%a0@+
0f5e: 10d9                   moveb %a1@+,%a0@+
0f60: d0fc 003e              addaw #62,%a0
0f64: 5289                   addql #1,%a1
0f66: 10d9                   moveb %a1@+,%a0@+
0f68: 10d9                   moveb %a1@+,%a0@+
0f6a: d0fc 003e              addaw #62,%a0
0f6e: 5289                   addql #1,%a1
0f70: 10d9                   moveb %a1@+,%a0@+
0f72: 10d9                   moveb %a1@+,%a0@+
0f74: d0fc 003e              addaw #62,%a0
0f78: 5289                   addql #1,%a1
0f7a: 10d9                   moveb %a1@+,%a0@+
0f7c: 10d9                   moveb %a1@+,%a0@+
0f7e: d0fc 003e              addaw #62,%a0
0f82: 5289                   addql #1,%a1
0f84: 10d9                   moveb %a1@+,%a0@+
0f86: 10d9                   moveb %a1@+,%a0@+
0f88: d0fc 003e              addaw #62,%a0
0f8c: 5289                   addql #1,%a1
0f8e: 10d9                   moveb %a1@+,%a0@+
0f90: 10d9                   moveb %a1@+,%a0@+
0f92: d0fc 003e              addaw #62,%a0
0f96: 5289                   addql #1,%a1
0f98: 10d9                   moveb %a1@+,%a0@+
0f9a: 10d9                   moveb %a1@+,%a0@+
0f9c: d0fc 003e              addaw #62,%a0
0fa0: 5289                   addql #1,%a1
0fa2: 4cdf 0300              moveml %sp@+,%a0-%a1
0fa6: dffc 0000 0008         addal #8,%sp
0fac: 6000 0374              braw 0x1322
0fb0: 0c40 0029              cmpiw #41,%d0
0fb4: 6600 036c              bnew 0x1322
0fb8: 302e fffc              movew %fp@(-4),%d0
0fbc: 0c40 0000              cmpiw #0,%d0
0fc0: 6d00 0100              bltw 0x10c2
0fc4: 0c40 0027              cmpiw #39,%d0
0fc8: 6e00 00f8              bgtw 0x10c2
0fcc: 202d a1ce              movel %a5@(-24114),%d0
0fd0: 0680 0000 0029         addil #41,%d0
0fd6: 322e fffc              movew %fp@(-4),%d1
0fda: 7409                   moveq #9,%d2
0fdc: e569                   lslw %d2,%d1
0fde: 48c1                   extl %d1
0fe0: d081                   addl %d1,%d0
0fe2: 2f00                   movel %d0,%sp@-
0fe4: 2f2e 0008              movel %fp@(8),%sp@-
0fe8: 48e7 00c0              moveml %a0-%a1,%sp@-
0fec: 226f 0008              moveal %sp@(8),%a1
0ff0: 206f 000c              moveal %sp@(12),%a0
0ff4: 10d9                   moveb %a1@+,%a0@+
0ff6: d0fc 003f              addaw #63,%a0
0ffa: 5489                   addql #2,%a1
0ffc: 10d9                   moveb %a1@+,%a0@+
0ffe: d0fc 003f              addaw #63,%a0
1002: 5489                   addql #2,%a1
1004: 10d9                   moveb %a1@+,%a0@+
1006: d0fc 003f              addaw #63,%a0
100a: 5489                   addql #2,%a1
100c: 10d9                   moveb %a1@+,%a0@+
100e: d0fc 003f              addaw #63,%a0
1012: 5489                   addql #2,%a1
1014: 10d9                   moveb %a1@+,%a0@+
1016: d0fc 003f              addaw #63,%a0
101a: 5489                   addql #2,%a1
101c: 10d9                   moveb %a1@+,%a0@+
101e: d0fc 003f              addaw #63,%a0
1022: 5489                   addql #2,%a1
1024: 10d9                   moveb %a1@+,%a0@+
1026: d0fc 003f              addaw #63,%a0
102a: 5489                   addql #2,%a1
102c: 10d9                   moveb %a1@+,%a0@+
102e: d0fc 003f              addaw #63,%a0
1032: 5489                   addql #2,%a1
1034: 10d9                   moveb %a1@+,%a0@+
1036: d0fc 003f              addaw #63,%a0
103a: 5489                   addql #2,%a1
103c: 10d9                   moveb %a1@+,%a0@+
103e: d0fc 003f              addaw #63,%a0
1042: 5489                   addql #2,%a1
1044: 10d9                   moveb %a1@+,%a0@+
1046: d0fc 003f              addaw #63,%a0
104a: 5489                   addql #2,%a1
104c: 10d9                   moveb %a1@+,%a0@+
104e: d0fc 003f              addaw #63,%a0
1052: 5489                   addql #2,%a1
1054: 10d9                   moveb %a1@+,%a0@+
1056: d0fc 003f              addaw #63,%a0
105a: 5489                   addql #2,%a1
105c: 10d9                   moveb %a1@+,%a0@+
105e: d0fc 003f              addaw #63,%a0
1062: 5489                   addql #2,%a1
1064: 10d9                   moveb %a1@+,%a0@+
1066: d0fc 003f              addaw #63,%a0
106a: 5489                   addql #2,%a1
106c: 10d9                   moveb %a1@+,%a0@+
106e: d0fc 003f              addaw #63,%a0
1072: 5489                   addql #2,%a1
1074: 10d9                   moveb %a1@+,%a0@+
1076: d0fc 003f              addaw #63,%a0
107a: 5489                   addql #2,%a1
107c: 10d9                   moveb %a1@+,%a0@+
107e: d0fc 003f              addaw #63,%a0
1082: 5489                   addql #2,%a1
1084: 10d9                   moveb %a1@+,%a0@+
1086: d0fc 003f              addaw #63,%a0
108a: 5489                   addql #2,%a1
108c: 10d9                   moveb %a1@+,%a0@+
108e: d0fc 003f              addaw #63,%a0
1092: 5489                   addql #2,%a1
1094: 10d9                   moveb %a1@+,%a0@+
1096: d0fc 003f              addaw #63,%a0
109a: 5489                   addql #2,%a1
109c: 10d9                   moveb %a1@+,%a0@+
109e: d0fc 003f              addaw #63,%a0
10a2: 5489                   addql #2,%a1
10a4: 10d9                   moveb %a1@+,%a0@+
10a6: d0fc 003f              addaw #63,%a0
10aa: 5489                   addql #2,%a1
10ac: 10d9                   moveb %a1@+,%a0@+
10ae: d0fc 003f              addaw #63,%a0
10b2: 5489                   addql #2,%a1
10b4: 4cdf 0300              moveml %sp@+,%a0-%a1
10b8: dffc 0000 0008         addal #8,%sp
10be: 6000 0262              braw 0x1322
10c2: 0c40 005e              cmpiw #94,%d0
10c6: 6600 0074              bnew 0x113c
10ca: 202d a1ce              movel %a5@(-24114),%d0
10ce: 0680 0000 0029         addil #41,%d0
10d4: 2f00                   movel %d0,%sp@-
10d6: 202e 0008              movel %fp@(8),%d0
10da: 0680 0000 0030         addil #48,%d0
10e0: 2f00                   movel %d0,%sp@-
10e2: 48e7 00c0              moveml %a0-%a1,%sp@-
10e6: 226f 0008              moveal %sp@(8),%a1
10ea: 206f 000c              moveal %sp@(12),%a0
10ee: 10d9                   moveb %a1@+,%a0@+
10f0: d0fc 003f              addaw #63,%a0
10f4: 5489                   addql #2,%a1
10f6: 10d9                   moveb %a1@+,%a0@+
10f8: d0fc 003f              addaw #63,%a0
10fc: 5489                   addql #2,%a1
10fe: 10d9                   moveb %a1@+,%a0@+
1100: d0fc 003f              addaw #63,%a0
1104: 5489                   addql #2,%a1
1106: 10d9                   moveb %a1@+,%a0@+
1108: d0fc 003f              addaw #63,%a0
110c: 5489                   addql #2,%a1
110e: 10d9                   moveb %a1@+,%a0@+
1110: d0fc 003f              addaw #63,%a0
1114: 5489                   addql #2,%a1
1116: 10d9                   moveb %a1@+,%a0@+
1118: d0fc 003f              addaw #63,%a0
111c: 5489                   addql #2,%a1
111e: 10d9                   moveb %a1@+,%a0@+
1120: d0fc 003f              addaw #63,%a0
1124: 5489                   addql #2,%a1
1126: 10d9                   moveb %a1@+,%a0@+
1128: d0fc 003f              addaw #63,%a0
112c: 5489                   addql #2,%a1
112e: 4cdf 0300              moveml %sp@+,%a0-%a1
1132: dffc 0000 0008         addal #8,%sp
1138: 6000 01e8              braw 0x1322
113c: 0c40 005f              cmpiw #95,%d0
1140: 6600 00b4              bnew 0x11f6
1144: 202d a1ce              movel %a5@(-24114),%d0
1148: 0680 0000 0029         addil #41,%d0
114e: 2f00                   movel %d0,%sp@-
1150: 202e 0008              movel %fp@(8),%d0
1154: 0680 0000 0018         addil #24,%d0
115a: 2f00                   movel %d0,%sp@-
115c: 48e7 00c0              moveml %a0-%a1,%sp@-
1160: 226f 0008              moveal %sp@(8),%a1
1164: 206f 000c              moveal %sp@(12),%a0
1168: 10d9                   moveb %a1@+,%a0@+
116a: d0fc 003f              addaw #63,%a0
116e: 5489                   addql #2,%a1
1170: 10d9                   moveb %a1@+,%a0@+
1172: d0fc 003f              addaw #63,%a0
1176: 5489                   addql #2,%a1
1178: 10d9                   moveb %a1@+,%a0@+
117a: d0fc 003f              addaw #63,%a0
117e: 5489                   addql #2,%a1
1180: 10d9                   moveb %a1@+,%a0@+
1182: d0fc 003f              addaw #63,%a0
1186: 5489                   addql #2,%a1
1188: 10d9                   moveb %a1@+,%a0@+
118a: d0fc 003f              addaw #63,%a0
118e: 5489                   addql #2,%a1
1190: 10d9                   moveb %a1@+,%a0@+
1192: d0fc 003f              addaw #63,%a0
1196: 5489                   addql #2,%a1
1198: 10d9                   moveb %a1@+,%a0@+
119a: d0fc 003f              addaw #63,%a0
119e: 5489                   addql #2,%a1
11a0: 10d9                   moveb %a1@+,%a0@+
11a2: d0fc 003f              addaw #63,%a0
11a6: 5489                   addql #2,%a1
11a8: 10d9                   moveb %a1@+,%a0@+
11aa: d0fc 003f              addaw #63,%a0
11ae: 5489                   addql #2,%a1
11b0: 10d9                   moveb %a1@+,%a0@+
11b2: d0fc 003f              addaw #63,%a0
11b6: 5489                   addql #2,%a1
11b8: 10d9                   moveb %a1@+,%a0@+
11ba: d0fc 003f              addaw #63,%a0
11be: 5489                   addql #2,%a1
11c0: 10d9                   moveb %a1@+,%a0@+
11c2: d0fc 003f              addaw #63,%a0
11c6: 5489                   addql #2,%a1
11c8: 10d9                   moveb %a1@+,%a0@+
11ca: d0fc 003f              addaw #63,%a0
11ce: 5489                   addql #2,%a1
11d0: 10d9                   moveb %a1@+,%a0@+
11d2: d0fc 003f              addaw #63,%a0
11d6: 5489                   addql #2,%a1
11d8: 10d9                   moveb %a1@+,%a0@+
11da: d0fc 003f              addaw #63,%a0
11de: 5489                   addql #2,%a1
11e0: 10d9                   moveb %a1@+,%a0@+
11e2: d0fc 003f              addaw #63,%a0
11e6: 5489                   addql #2,%a1
11e8: 4cdf 0300              moveml %sp@+,%a0-%a1
11ec: dffc 0000 0008         addal #8,%sp
11f2: 6000 012e              braw 0x1322
11f6: 0c40 0028              cmpiw #40,%d0
11fa: 6600 00b2              bnew 0x12ae
11fe: 202d a1ce              movel %a5@(-24114),%d0
1202: 0680 0000 5000         addil #20480,%d0
1208: 0680 0000 0029         addil #41,%d0
120e: 2f00                   movel %d0,%sp@-
1210: 2f2e 0008              movel %fp@(8),%sp@-
1214: 48e7 00c0              moveml %a0-%a1,%sp@-
1218: 226f 0008              moveal %sp@(8),%a1
121c: 206f 000c              moveal %sp@(12),%a0
1220: 10d9                   moveb %a1@+,%a0@+
1222: d0fc 003f              addaw #63,%a0
1226: 5489                   addql #2,%a1
1228: 10d9                   moveb %a1@+,%a0@+
122a: d0fc 003f              addaw #63,%a0
122e: 5489                   addql #2,%a1
1230: 10d9                   moveb %a1@+,%a0@+
1232: d0fc 003f              addaw #63,%a0
1236: 5489                   addql #2,%a1
1238: 10d9                   moveb %a1@+,%a0@+
123a: d0fc 003f              addaw #63,%a0
123e: 5489                   addql #2,%a1
1240: 10d9                   moveb %a1@+,%a0@+
1242: d0fc 003f              addaw #63,%a0
1246: 5489                   addql #2,%a1
1248: 10d9                   moveb %a1@+,%a0@+
124a: d0fc 003f              addaw #63,%a0
124e: 5489                   addql #2,%a1
1250: 10d9                   moveb %a1@+,%a0@+
1252: d0fc 003f              addaw #63,%a0
1256: 5489                   addql #2,%a1
1258: 10d9                   moveb %a1@+,%a0@+
125a: d0fc 003f              addaw #63,%a0
125e: 5489                   addql #2,%a1
1260: 10d9                   moveb %a1@+,%a0@+
1262: d0fc 003f              addaw #63,%a0
1266: 5489                   addql #2,%a1
1268: 10d9                   moveb %a1@+,%a0@+
126a: d0fc 003f              addaw #63,%a0
126e: 5489                   addql #2,%a1
1270: 10d9                   moveb %a1@+,%a0@+
1272: d0fc 003f              addaw #63,%a0
1276: 5489                   addql #2,%a1
1278: 10d9                   moveb %a1@+,%a0@+
127a: d0fc 003f              addaw #63,%a0
127e: 5489                   addql #2,%a1
1280: 10d9                   moveb %a1@+,%a0@+
1282: d0fc 003f              addaw #63,%a0
1286: 5489                   addql #2,%a1
1288: 10d9                   moveb %a1@+,%a0@+
128a: d0fc 003f              addaw #63,%a0
128e: 5489                   addql #2,%a1
1290: 10d9                   moveb %a1@+,%a0@+
1292: d0fc 003f              addaw #63,%a0
1296: 5489                   addql #2,%a1
1298: 10d9                   moveb %a1@+,%a0@+
129a: d0fc 003f              addaw #63,%a0
129e: 5489                   addql #2,%a1
12a0: 4cdf 0300              moveml %sp@+,%a0-%a1
12a4: dffc 0000 0008         addal #8,%sp
12aa: 6000 0076              braw 0x1322
12ae: 0c40 0029              cmpiw #41,%d0
12b2: 6600 006e              bnew 0x1322
12b6: 202d a1ce              movel %a5@(-24114),%d0
12ba: 0680 0000 5200         addil #20992,%d0
12c0: 0680 0000 0029         addil #41,%d0
12c6: 2f00                   movel %d0,%sp@-
12c8: 2f2e 0008              movel %fp@(8),%sp@-
12cc: 48e7 00c0              moveml %a0-%a1,%sp@-
12d0: 226f 0008              moveal %sp@(8),%a1
12d4: 206f 000c              moveal %sp@(12),%a0
12d8: 10d9                   moveb %a1@+,%a0@+
12da: d0fc 003f              addaw #63,%a0
12de: 5489                   addql #2,%a1
12e0: 10d9                   moveb %a1@+,%a0@+
12e2: d0fc 003f              addaw #63,%a0
12e6: 5489                   addql #2,%a1
12e8: 10d9                   moveb %a1@+,%a0@+
12ea: d0fc 003f              addaw #63,%a0
12ee: 5489                   addql #2,%a1
12f0: 10d9                   moveb %a1@+,%a0@+
12f2: d0fc 003f              addaw #63,%a0
12f6: 5489                   addql #2,%a1
12f8: 10d9                   moveb %a1@+,%a0@+
12fa: d0fc 003f              addaw #63,%a0
12fe: 5489                   addql #2,%a1
1300: 10d9                   moveb %a1@+,%a0@+
1302: d0fc 003f              addaw #63,%a0
1306: 5489                   addql #2,%a1
1308: 10d9                   moveb %a1@+,%a0@+
130a: d0fc 003f              addaw #63,%a0
130e: 5489                   addql #2,%a1
1310: 10d9                   moveb %a1@+,%a0@+
1312: d0fc 003f              addaw #63,%a0
1316: 5489                   addql #2,%a1
1318: 4cdf 0300              moveml %sp@+,%a0-%a1
131c: dffc 0000 0008         addal #8,%sp
1322: 4e5e                   unlk %fp
1324: 205f                   moveal %sp@+,%a0
1326: 508f                   addql #8,%sp
1328: 4ed0                   jmp %a0@
132a: c452                   andw %a2@,%d2
132c: 4157                   .short 0x4157
132e: 424c                   .short 0x424c
1330: 4f43                   .short 0x4f43