; CODE 1  size 8868  MacsBug names: 
0004: 2043                   moveal %d3,%a0
0006: 2400                   movel %d0,%d2
0008: 4842                   swap %d2
000a: c4c1                   muluw %d1,%d2
000c: 2601                   movel %d1,%d3
000e: 4843                   swap %d3
0010: c6c0                   muluw %d0,%d3
0012: d443                   addw %d3,%d2
0014: 4842                   swap %d2
0016: 4242                   clrw %d2
0018: c0c1                   muluw %d1,%d0
001a: d082                   addl %d2,%d0
001c: 2608                   movel %a0,%d3
001e: 4e75                   rts

; ===== entry JT[29] A5+266 =====
0020: 2043                   moveal %d3,%a0
0022: 2244                   moveal %d4,%a1
0024: 7800                   moveq #0,%d4
0026: 4a80                   tstl %d0
0028: 6a04                   bpls 0x2e
002a: 4480                   negl %d0
002c: 78ff                   moveq #-1,%d4
002e: 4a81                   tstl %d1
0030: 6a04                   bpls 0x36
0032: 4481                   negl %d1
0034: 4644                   notw %d4
0036: 2401                   movel %d1,%d2
0038: 9281                   subl %d1,%d1
003a: 7620                   moveq #32,%d3
003c: d381                   addxl %d1,%d1
003e: 9282                   subl %d2,%d1
0040: 6402                   bccs 0x44
0042: d282                   addl %d2,%d1
0044: d180                   addxl %d0,%d0
0046: 51cb fff4              dbf %d3,0x3c
004a: 4680                   notl %d0
004c: 4a44                   tstw %d4
004e: 6702                   beqs 0x52
0050: 4480                   negl %d0
0052: 4844                   swap %d4
0054: 4a44                   tstw %d4
0056: 6702                   beqs 0x5a
0058: 4481                   negl %d1
005a: 2608                   movel %a0,%d3
005c: 2809                   movel %a1,%d4
005e: 4e75                   rts

; ===== entry JT[30] A5+274 =====
0060: 61be                   bsrs 0x20
0062: 2001                   movel %d1,%d0
0064: 4e75                   rts
0066: 202f 0004              movel %sp@(4),%d0
006a: 2200                   movel %d0,%d1
006c: 6196                   bsrs 0x4
006e: 2f40 0004              movel %d0,%sp@(4)
0072: 4e75                   rts
0074: 205f                   moveal %sp@+,%a0
0076: 486f 0004              pea %sp@(4)
007a: 2f2f 0004              movel %sp@(4),%sp@-
007e: 3f3c 280e              movew #10254,%sp@-
0082: a9eb                   TRAP _Pack3/SANE
0084: 508f                   addql #8,%sp
0086: 4ed0                   jmp %a0@
0088: 558f                   subql #2,%sp
008a: 4857                   pea %sp@
008c: 3f3c 0017              movew #23,%sp@-
0090: a9eb                   TRAP _Pack3/SANE
0092: 206f 0006              moveal %sp@(6),%a0
0096: 0890 0007              bclr #7,%a0@
009a: 56e7                   sne %sp@-
009c: 487a 0046              pea %pc@(0xe4)
00a0: 2f08                   movel %a0,%sp@-
00a2: 3f3c 0000              movew #0,%sp@-
00a6: a9eb                   TRAP _Pack3/SANE
00a8: 4a1f                   tstb %sp@+
00aa: 6710                   beqs 0xbc
00ac: 08d0 0007              bset #7,%a0@
00b0: 600a                   bras 0xbc
00b2: 558f                   subql #2,%sp
00b4: 4857                   pea %sp@
00b6: 3f3c 0017              movew #23,%sp@-
00ba: a9eb                   TRAP _Pack3/SANE
00bc: 3f3c 6000              movew #24576,%sp@-
00c0: 4857                   pea %sp@
00c2: 3f3c 0001              movew #1,%sp@-
00c6: a9eb                   TRAP _Pack3/SANE
00c8: 548f                   addql #2,%sp
00ca: 2f2f 0006              movel %sp@(6),%sp@-
00ce: 486f 000a              pea %sp@(10)
00d2: 3f3c 2810              movew #10256,%sp@-
00d6: a9eb                   TRAP _Pack3/SANE
00d8: 4857                   pea %sp@
00da: 3f3c 0019              movew #25,%sp@-
00de: a9eb                   TRAP _Pack3/SANE
00e0: 548f                   addql #2,%sp
00e2: 4e75                   rts
00e4: 3ffe                   .short 0x3ffe
00e6: 8000                   orb %d0,%d0
00e8: 0000 0000              orib #0,%d0
00ec: 0000 221f              orib #31,%d0
00f0: 225f                   moveal %sp@+,%a1
00f2: 205f                   moveal %sp@+,%a0
00f4: 2f01                   movel %d1,%sp@-
00f6: 7000                   moveq #0,%d0
00f8: 1010                   moveb %a0@,%d0
00fa: e248                   lsrw #1,%d0
00fc: 32d8                   movew %a0@+,%a1@+
00fe: 51c8 fffc              dbf %d0,0xfc
0102: 4e75                   rts
0104: 221f                   movel %sp@+,%d1
0106: 301f                   movew %sp@+,%d0
0108: 225f                   moveal %sp@+,%a1
010a: 205f                   moveal %sp@+,%a0
010c: 2f01                   movel %d1,%sp@-
010e: 12c0                   moveb %d0,%a1@+
0110: 6002                   bras 0x114
0112: 12d8                   moveb %a0@+,%a1@+
0114: 51c8 fffc              dbf %d0,0x112
0118: 4e75                   rts

; ===== entry JT[32] A5+290 =====
011a: 221f                   movel %sp@+,%d1
011c: 301f                   movew %sp@+,%d0
011e: 205f                   moveal %sp@+,%a0
0120: 225f                   moveal %sp@+,%a1
0122: 2f01                   movel %d1,%sp@-
0124: b011                   cmpb %a1@,%d0
0126: 6302                   blss 0x12a
0128: 1011                   moveb %a1@,%d0
012a: 5289                   addql #1,%a1
012c: 10c0                   moveb %d0,%a0@+
012e: 6002                   bras 0x132
0130: 10d9                   moveb %a1@+,%a0@+
0132: 51c8 fffc              dbf %d0,0x130
0136: 4e75                   rts
0138: 221f                   movel %sp@+,%d1
013a: 225f                   moveal %sp@+,%a1
013c: 205f                   moveal %sp@+,%a0
013e: 2f01                   movel %d1,%sp@-
0140: 1018                   moveb %a0@+,%d0
0142: 1219                   moveb %a1@+,%d1
0144: 1400                   moveb %d0,%d2
0146: b401                   cmpb %d1,%d2
0148: 6302                   blss 0x14c
014a: 1401                   moveb %d1,%d2
014c: 0242 00ff              andiw #255,%d2
0150: 670a                   beqs 0x15c
0152: 5342                   subqw #1,%d2
0154: b308                   cmpmb %a0@+,%a1@+
0156: 56ca fffc              dbne %d2,0x154
015a: 6602                   bnes 0x15e
015c: b200                   cmpb %d0,%d1
015e: 4e75                   rts

; ===== entry JT[33] A5+298 =====
0160: 221f                   movel %sp@+,%d1
0162: 225f                   moveal %sp@+,%a1
0164: 205f                   moveal %sp@+,%a0
0166: 2f01                   movel %d1,%sp@-
0168: 7000                   moveq #0,%d0
016a: 7200                   moveq #0,%d1
016c: 1018                   moveb %a0@+,%d0
016e: 1211                   moveb %a1@,%d1
0170: d111                   addb %d0,%a1@
0172: 6406                   bccs 0x17a
0174: 50d1                   st %a1@
0176: 1001                   moveb %d1,%d0
0178: 4600                   notb %d0
017a: 43f1 1001              lea %a1@(1,%d1:w),%a1
017e: 6002                   bras 0x182
0180: 12d8                   moveb %a0@+,%a1@+
0182: 51c8 fffc              dbf %d0,0x180
0186: 4e75                   rts
0188: 241f                   movel %sp@+,%d2
018a: 301f                   movew %sp@+,%d0
018c: 321f                   movew %sp@+,%d1
018e: 205f                   moveal %sp@+,%a0
0190: 225f                   moveal %sp@+,%a1
0192: 2f02                   movel %d2,%sp@-
0194: 7400                   moveq #0,%d2
0196: 1410                   moveb %a0@,%d2
0198: 4a41                   tstw %d1
019a: 6e02                   bgts 0x19e
019c: 7201                   moveq #1,%d1
019e: b242                   cmpw %d2,%d1
01a0: 6e1c                   bgts 0x1be
01a2: d0c1                   addaw %d1,%a0
01a4: 9441                   subw %d1,%d2
01a6: 5242                   addqw #1,%d2
01a8: 4a40                   tstw %d0
01aa: 6f12                   bles 0x1be
01ac: b042                   cmpw %d2,%d0
01ae: 6f02                   bles 0x1b2
01b0: 3002                   movew %d2,%d0
01b2: 12c0                   moveb %d0,%a1@+
01b4: 5340                   subqw #1,%d0
01b6: 12d8                   moveb %a0@+,%a1@+
01b8: 51c8 fffc              dbf %d0,0x1b6
01bc: 4e75                   rts
01be: 4211                   clrb %a1@
01c0: 4e75                   rts
01c2: 48e7 1030              moveml %d3/%a2-%a3,%sp@-
01c6: 4cef 0300 0010         moveml %sp@(16),%a0-%a1
01cc: 7000                   moveq #0,%d0
01ce: 7200                   moveq #0,%d1
01d0: 7401                   moveq #1,%d2
01d2: 1018                   moveb %a0@+,%d0
01d4: 6720                   beqs 0x1f6
01d6: 1219                   moveb %a1@+,%d1
01d8: 671e                   beqs 0x1f8
01da: 9041                   subw %d1,%d0
01dc: 6518                   bcss 0x1f6
01de: 5341                   subqw #1,%d1
01e0: 3601                   movew %d1,%d3
01e2: 2448                   moveal %a0,%a2
01e4: 2649                   moveal %a1,%a3
01e6: b50b                   cmpmb %a3@+,%a2@+
01e8: 56cb fffc              dbne %d3,0x1e6
01ec: 670a                   beqs 0x1f8
01ee: 5242                   addqw #1,%d2
01f0: 5288                   addql #1,%a0
01f2: 51c8 ffec              dbf %d0,0x1e0
01f6: 7400                   moveq #0,%d2
01f8: 3f42 0016              movew %d2,%sp@(22)
01fc: 4cdf 0c08              moveml %sp@+,%d3/%a2-%a3
0200: 205f                   moveal %sp@+,%a0
0202: 5c8f                   addql #6,%sp
0204: 4ed0                   jmp %a0@
0206: 4e56 fe00              linkw %fp,#-512
020a: 486e ff00              pea %fp@(-256)
020e: 2f2e 000c              movel %fp@(12),%sp@-
0212: 3f3c 0001              movew #1,%sp@-
0216: 3f2e 0008              movew %fp@(8),%sp@-
021a: 5357                   subqw #1,%sp@
021c: 6100 ff6a              bsrw 0x188
0220: 2f2e 0010              movel %fp@(16),%sp@-
0224: 486e ff00              pea %fp@(-256)
0228: 6100 ff36              bsrw 0x160
022c: 486e fe00              pea %fp@(-512)
0230: 2f2e 000c              movel %fp@(12),%sp@-
0234: 3f2e 0008              movew %fp@(8),%sp@-
0238: 3f3c 00ff              movew #255,%sp@-
023c: 6100 ff4a              bsrw 0x188
0240: 486e fe00              pea %fp@(-512)
0244: 486e ff00              pea %fp@(-256)
0248: 6100 ff16              bsrw 0x160
024c: 486e ff00              pea %fp@(-256)
0250: 2f2e 000c              movel %fp@(12),%sp@-
0254: 3f2e 000a              movew %fp@(10),%sp@-
0258: 6100 fec0              bsrw 0x11a
025c: 4e5e                   unlk %fp
025e: 205f                   moveal %sp@+,%a0
0260: 4fef 000c              lea %sp@(12),%sp
0264: 4ed0                   jmp %a0@
0266: 4e56 fe00              linkw %fp,#-512
026a: 486e ff00              pea %fp@(-256)
026e: 2f2e 000c              movel %fp@(12),%sp@-
0272: 3f3c 0001              movew #1,%sp@-
0276: 3f2e 000a              movew %fp@(10),%sp@-
027a: 5357                   subqw #1,%sp@
027c: 6100 ff0a              bsrw 0x188
0280: 486e fe00              pea %fp@(-512)
0284: 2f2e 000c              movel %fp@(12),%sp@-
0288: 302e 000a              movew %fp@(10),%d0
028c: d06e 0008              addw %fp@(8),%d0
0290: 3f00                   movew %d0,%sp@-
0292: 3f3c 00ff              movew #255,%sp@-
0296: 6100 fef0              bsrw 0x188
029a: 486e fe00              pea %fp@(-512)
029e: 486e ff00              pea %fp@(-256)
02a2: 6100 febc              bsrw 0x160
02a6: 486e ff00              pea %fp@(-256)
02aa: 2f2e 000c              movel %fp@(12),%sp@-
02ae: 3f3c 00ff              movew #255,%sp@-
02b2: 6100 fe66              bsrw 0x11a
02b6: 4e5e                   unlk %fp
02b8: 205f                   moveal %sp@+,%a0
02ba: 508f                   addql #8,%sp
02bc: 4ed0                   jmp %a0@
02be: 241f                   movel %sp@+,%d2
02c0: 301f                   movew %sp@+,%d0
02c2: 321f                   movew %sp@+,%d1
02c4: 225f                   moveal %sp@+,%a1
02c6: 205f                   moveal %sp@+,%a0
02c8: 2f02                   movel %d2,%sp@-
02ca: 7420                   moveq #32,%d2
02cc: 9440                   subw %d0,%d2
02ce: 9441                   subw %d1,%d2
02d0: 6002                   bras 0x2d4
02d2: 4219                   clrb %a1@+
02d4: 51c8 fffc              dbf %d0,0x2d2
02d8: 6002                   bras 0x2dc
02da: 12d8                   moveb %a0@+,%a1@+
02dc: 51c9 fffc              dbf %d1,0x2da
02e0: 6002                   bras 0x2e4
02e2: 4219                   clrb %a1@+
02e4: 51ca fffc              dbf %d2,0x2e2
02e8: 4e75                   rts

; ===== entry JT[34] A5+306 =====
02ea: 205f                   moveal %sp@+,%a0
02ec: 225f                   moveal %sp@+,%a1
02ee: 4299                   clrl %a1@+
02f0: 4299                   clrl %a1@+
02f2: 4299                   clrl %a1@+
02f4: 4299                   clrl %a1@+
02f6: 4299                   clrl %a1@+
02f8: 4299                   clrl %a1@+
02fa: 4299                   clrl %a1@+
02fc: 4299                   clrl %a1@+
02fe: 4ed0                   jmp %a0@

; ===== entry JT[35] A5+314 =====
0300: 205f                   moveal %sp@+,%a0
0302: 301f                   movew %sp@+,%d0
0304: 225f                   moveal %sp@+,%a1
0306: 7200                   moveq #0,%d1
0308: 1200                   moveb %d0,%d1
030a: e649                   lsrw #3,%d1
030c: 01f1 1000              bset %d0,%a1@(0,%d1:w)
0310: 4ed0                   jmp %a0@

; ===== entry JT[36] A5+322 =====
0312: 205f                   moveal %sp@+,%a0
0314: 321f                   movew %sp@+,%d1
0316: 301f                   movew %sp@+,%d0
0318: 225f                   moveal %sp@+,%a1
031a: 9200                   subb %d0,%d1
031c: 651a                   bcss 0x338
031e: 7400                   moveq #0,%d2
0320: 1400                   moveb %d0,%d2
0322: e64a                   lsrw #3,%d2
0324: d2c2                   addaw %d2,%a1
0326: 0000 00f8              orib #-8,%d0
032a: 01d1                   bset %d0,%a1@
032c: 5200                   addqb #1,%d0
032e: 6604                   bnes 0x334
0330: 5289                   addql #1,%a1
0332: 70f8                   moveq #-8,%d0
0334: 5301                   subqb #1,%d1
0336: 64f2                   bccs 0x32a
0338: 4ed0                   jmp %a0@
033a: 241f                   movel %sp@+,%d2
033c: 301f                   movew %sp@+,%d0
033e: 321f                   movew %sp@+,%d1
0340: 205f                   moveal %sp@+,%a0
0342: 225f                   moveal %sp@+,%a1
0344: 2f02                   movel %d2,%sp@-
0346: d2c0                   addaw %d0,%a1
0348: 6002                   bras 0x34c
034a: 10d9                   moveb %a1@+,%a0@+
034c: 51c9 fffc              dbf %d1,0x34a
0350: 4e75                   rts
0352: 201f                   movel %sp@+,%d0
0354: 225f                   moveal %sp@+,%a1
0356: 205f                   moveal %sp@+,%a0
0358: 2f00                   movel %d0,%sp@-
035a: 7007                   moveq #7,%d0
035c: b388                   cmpml %a0@+,%a1@+
035e: 56c8 fffc              dbne %d0,0x35c
0362: 4e75                   rts
0364: 201f                   movel %sp@+,%d0
0366: 225f                   moveal %sp@+,%a1
0368: 205f                   moveal %sp@+,%a0
036a: 6006                   bras 0x372
036c: 201f                   movel %sp@+,%d0
036e: 205f                   moveal %sp@+,%a0
0370: 225f                   moveal %sp@+,%a1
0372: 2f00                   movel %d0,%sp@-
0374: 7007                   moveq #7,%d0
0376: 2218                   movel %a0@+,%d1
0378: 8291                   orl %a1@,%d1
037a: b299                   cmpl %a1@+,%d1
037c: 56c8 fff8              dbne %d0,0x376
0380: 4e75                   rts
0382: 201f                   movel %sp@+,%d0
0384: 225f                   moveal %sp@+,%a1
0386: 205f                   moveal %sp@+,%a0
0388: 2f00                   movel %d0,%sp@-
038a: 7007                   moveq #7,%d0
038c: 2218                   movel %a0@+,%d1
038e: 8291                   orl %a1@,%d1
0390: 22c1                   movel %d1,%a1@+
0392: 51c8 fff8              dbf %d0,0x38c
0396: 4e75                   rts
0398: 201f                   movel %sp@+,%d0
039a: 225f                   moveal %sp@+,%a1
039c: 205f                   moveal %sp@+,%a0
039e: 2f00                   movel %d0,%sp@-
03a0: 7007                   moveq #7,%d0
03a2: 2218                   movel %a0@+,%d1
03a4: 4681                   notl %d1
03a6: c291                   andl %a1@,%d1
03a8: 22c1                   movel %d1,%a1@+
03aa: 51c8 fff6              dbf %d0,0x3a2
03ae: 4e75                   rts
03b0: 201f                   movel %sp@+,%d0
03b2: 225f                   moveal %sp@+,%a1
03b4: 205f                   moveal %sp@+,%a0
03b6: 2f00                   movel %d0,%sp@-
03b8: 7007                   moveq #7,%d0
03ba: 2218                   movel %a0@+,%d1
03bc: c291                   andl %a1@,%d1
03be: 22c1                   movel %d1,%a1@+
03c0: 51c8 fff8              dbf %d0,0x3ba
03c4: 4e75                   rts

; ===== entry JT[37] A5+330 =====
03c6: 205f                   moveal %sp@+,%a0
03c8: 225f                   moveal %sp@+,%a1
03ca: 301f                   movew %sp@+,%d0
03cc: 0c40 0100              cmpiw #256,%d0
03d0: 640a                   bccs 0x3dc
03d2: 3200                   movew %d0,%d1
03d4: e649                   lsrw #3,%d1
03d6: 0131 1000              btst %d0,%a1@(0,%d1:w)
03da: 4ed0                   jmp %a0@
03dc: 7000                   moveq #0,%d0
03de: 4ed0                   jmp %a0@
03e0: 7000                   moveq #0,%d0
03e2: 221f                   movel %sp@+,%d1
03e4: 301f                   movew %sp@+,%d0
03e6: 225f                   moveal %sp@+,%a1
03e8: a11e                   TRAP _NewPtrClear?
03ea: 2288                   movel %a0,%a1@
03ec: 2041                   moveal %d1,%a0
03ee: 4ed0                   jmp %a0@
03f0: 225f                   moveal %sp@+,%a1
03f2: 205f                   moveal %sp@+,%a0
03f4: 2050                   moveal %a0@,%a0
03f6: a01f                   TRAP _DisposPtr
03f8: 4ed1                   jmp %a1@
03fa: 2038 0130              movel 0x130,%d0
03fe: 90b8 0114              subl 0x114,%d0
0402: 2078 02aa              moveal 0x2aa,%a0
0406: d0a8 000c              addl %a0@(12),%d0
040a: 2057                   moveal %sp@,%a0
040c: 2e80                   movel %d0,%sp@
040e: 4ed0                   jmp %a0@
0410: 2078 0130              moveal 0x130,%a0
0414: 2278 0114              moveal 0x114,%a1
0418: 2008                   movel %a0,%d0
041a: 9089                   subl %a1,%d0
041c: 720c                   moveq #12,%d1
041e: b081                   cmpl %d1,%d0
0420: 6512                   bcss 0x434
0422: 2280                   movel %d0,%a1@
0424: 2081                   movel %d1,%a0@
0426: 21c8 0114              movel %a0,0x114
042a: 2278 02aa              moveal 0x2aa,%a1
042e: 2288                   movel %a0,%a1@
0430: d1a9 000c              addl %d0,%a1@(12)
0434: 2038 031a              movel 0x31a,%d0
0438: a04c                   TRAP _CompactMem
043a: 2057                   moveal %sp@,%a0
043c: 2e80                   movel %d0,%sp@
043e: 4ed0                   jmp %a0@
0440: 221f                   movel %sp@+,%d1
0442: 301f                   movew %sp@+,%d0
0444: 225f                   moveal %sp@+,%a1
0446: 205f                   moveal %sp@+,%a0
0448: 6002                   bras 0x44c
044a: 12d8                   moveb %a0@+,%a1@+
044c: 51c8 fffc              dbf %d0,0x44a
0450: 2041                   moveal %d1,%a0
0452: 4ed0                   jmp %a0@
0454: 221f                   movel %sp@+,%d1
0456: 301f                   movew %sp@+,%d0
0458: 225f                   moveal %sp@+,%a1
045a: 205f                   moveal %sp@+,%a0
045c: d0c0                   addaw %d0,%a0
045e: d2c0                   addaw %d0,%a1
0460: 6002                   bras 0x464
0462: 1320                   moveb %a0@-,%a1@-
0464: 51c8 fffc              dbf %d0,0x462
0468: 2041                   moveal %d1,%a0
046a: 4ed0                   jmp %a0@
046c: 225f                   moveal %sp@+,%a1
046e: 321f                   movew %sp@+,%d1
0470: 301f                   movew %sp@+,%d0
0472: 205f                   moveal %sp@+,%a0
0474: 6002                   bras 0x478
0476: 10c1                   moveb %d1,%a0@+
0478: 51c8 fffc              dbf %d0,0x476
047c: 4ed1                   jmp %a1@
047e: 225f                   moveal %sp@+,%a1
0480: 205f                   moveal %sp@+,%a0
0482: 321f                   movew %sp@+,%d1
0484: 301f                   movew %sp@+,%d0
0486: 670c                   beqs 0x494
0488: 5340                   subqw #1,%d0
048a: 3400                   movew %d0,%d2
048c: b218                   cmpb %a0@+,%d1
048e: 57ca fffc              dbeq %d2,0x48c
0492: 9042                   subw %d2,%d0
0494: 3f00                   movew %d0,%sp@-
0496: 4ed1                   jmp %a1@
0498: 225f                   moveal %sp@+,%a1
049a: 205f                   moveal %sp@+,%a0
049c: 321f                   movew %sp@+,%d1
049e: 301f                   movew %sp@+,%d0
04a0: 670c                   beqs 0x4ae
04a2: 5340                   subqw #1,%d0
04a4: 3400                   movew %d0,%d2
04a6: b218                   cmpb %a0@+,%d1
04a8: 56ca fffc              dbne %d2,0x4a6
04ac: 9042                   subw %d2,%d0
04ae: 3f00                   movew %d0,%sp@-
04b0: 4ed1                   jmp %a1@

; ===== entry JT[28] A5+258 =====
04b2: 31fa 002a 0a4a         movew %pc@(0x4de),0xa4a
04b8: 41fa 0026              lea %pc@(0x4e0),%a0
04bc: 21c8 0a4c              movel %a0,0xa4c
04c0: 0838 0006 028e         btst #6,0x28e
04c6: 6614                   bnes 0x4dc
04c8: 4878 0a4c              pea 0xa4c
04cc: 3f3c 0005              movew #5,%sp@-
04d0: a9eb                   TRAP _Pack3/SANE
04d2: 487a 000a              pea %pc@(0x4de)
04d6: 3f3c 0001              movew #1,%sp@-
04da: a9eb                   TRAP _Pack3/SANE
04dc: 4e75                   rts
04de: 000d                   .short 0x000d
04e0: 2f2e 0004              movel %fp@(4),%sp@-
04e4: 303c 01c9              movew #457,%d0
04e8: a146                   TRAP _GetTrapAddress(flags 100)
04ea: 7010                   moveq #16,%d0
04ec: 4ed0                   jmp %a0@
04ee: 205f                   moveal %sp@+,%a0
04f0: b058                   cmpw %a0@+,%d0
04f2: 6d16                   blts 0x50a
04f4: b058                   cmpw %a0@+,%d0
04f6: 6e10                   bgts 0x508
04f8: 4ed0                   jmp %a0@
04fa: 205f                   moveal %sp@+,%a0
04fc: b098                   cmpl %a0@+,%d0
04fe: 6d08                   blts 0x508
0500: b098                   cmpl %a0@+,%d0
0502: 6e02                   bgts 0x506
0504: 4ed0                   jmp %a0@
0506: 5988                   subql #4,%a0
0508: 5588                   subql #2,%a0
050a: 5588                   subql #2,%a0
050c: 2f08                   movel %a0,%sp@-
050e: 303c 01c9              movew #457,%d0
0512: a146                   TRAP _GetTrapAddress(flags 100)
0514: 7005                   moveq #5,%d0
0516: 4ed0                   jmp %a0@
0518: 225f                   moveal %sp@+,%a1
051a: 205f                   moveal %sp@+,%a0
051c: 7000                   moveq #0,%d0
051e: a06e                   TRAP $A06E
0520: 3e80                   movew %d0,%sp@
0522: 4ed1                   jmp %a1@
0524: 225f                   moveal %sp@+,%a1
0526: 205f                   moveal %sp@+,%a0
0528: 7001                   moveq #1,%d0
052a: a06e                   TRAP $A06E
052c: 3e80                   movew %d0,%sp@
052e: 4ed1                   jmp %a1@
0530: 225f                   moveal %sp@+,%a1
0532: 205f                   moveal %sp@+,%a0
0534: 7002                   moveq #2,%d0
0536: a06e                   TRAP $A06E
0538: 3e80                   movew %d0,%sp@
053a: 4ed1                   jmp %a1@
053c: 225f                   moveal %sp@+,%a1
053e: 205f                   moveal %sp@+,%a0
0540: 7003                   moveq #3,%d0
0542: a06e                   TRAP $A06E
0544: 3e80                   movew %d0,%sp@
0546: 4ed1                   jmp %a1@
0548: 225f                   moveal %sp@+,%a1
054a: 205f                   moveal %sp@+,%a0
054c: 7005                   moveq #5,%d0
054e: a06e                   TRAP $A06E
0550: 3e80                   movew %d0,%sp@
0552: 4ed1                   jmp %a1@
0554: 225f                   moveal %sp@+,%a1
0556: 205f                   moveal %sp@+,%a0
0558: 7006                   moveq #6,%d0
055a: a06e                   TRAP $A06E
055c: 3e80                   movew %d0,%sp@
055e: 4ed1                   jmp %a1@
0560: 225f                   moveal %sp@+,%a1
0562: 205f                   moveal %sp@+,%a0
0564: 7007                   moveq #7,%d0
0566: a06e                   TRAP $A06E
0568: 3e80                   movew %d0,%sp@
056a: 4ed1                   jmp %a1@
056c: 225f                   moveal %sp@+,%a1
056e: 205f                   moveal %sp@+,%a0
0570: 7010                   moveq #16,%d0
0572: a06e                   TRAP $A06E
0574: 3e80                   movew %d0,%sp@
0576: 4ed1                   jmp %a1@
0578: 225f                   moveal %sp@+,%a1
057a: 205f                   moveal %sp@+,%a0
057c: 7011                   moveq #17,%d0
057e: a06e                   TRAP $A06E
0580: 3e80                   movew %d0,%sp@
0582: 4ed1                   jmp %a1@
0584: 225f                   moveal %sp@+,%a1
0586: 205f                   moveal %sp@+,%a0
0588: 7012                   moveq #18,%d0
058a: a06e                   TRAP $A06E
058c: 3e80                   movew %d0,%sp@
058e: 4ed1                   jmp %a1@
0590: 225f                   moveal %sp@+,%a1
0592: 205f                   moveal %sp@+,%a0
0594: 7013                   moveq #19,%d0
0596: a06e                   TRAP $A06E
0598: 3e80                   movew %d0,%sp@
059a: 4ed1                   jmp %a1@
059c: 225f                   moveal %sp@+,%a1
059e: 205f                   moveal %sp@+,%a0
05a0: 7014                   moveq #20,%d0
05a2: a06e                   TRAP $A06E
05a4: 3e80                   movew %d0,%sp@
05a6: 4ed1                   jmp %a1@
05a8: 225f                   moveal %sp@+,%a1
05aa: 205f                   moveal %sp@+,%a0
05ac: 7015                   moveq #21,%d0
05ae: a06e                   TRAP $A06E
05b0: 3e80                   movew %d0,%sp@
05b2: 4ed1                   jmp %a1@
05b4: 225f                   moveal %sp@+,%a1
05b6: 205f                   moveal %sp@+,%a0
05b8: 7016                   moveq #22,%d0
05ba: a06e                   TRAP $A06E
05bc: 3e80                   movew %d0,%sp@
05be: 4ed1                   jmp %a1@
05c0: 225f                   moveal %sp@+,%a1
05c2: 205f                   moveal %sp@+,%a0
05c4: 7018                   moveq #24,%d0
05c6: a06e                   TRAP $A06E
05c8: 3e80                   movew %d0,%sp@
05ca: 4ed1                   jmp %a1@
05cc: 225f                   moveal %sp@+,%a1
05ce: 205f                   moveal %sp@+,%a0
05d0: 7019                   moveq #25,%d0
05d2: a06e                   TRAP $A06E
05d4: 3e80                   movew %d0,%sp@
05d6: 4ed1                   jmp %a1@
05d8: 225f                   moveal %sp@+,%a1
05da: 205f                   moveal %sp@+,%a0
05dc: 701b                   moveq #27,%d0
05de: a06e                   TRAP $A06E
05e0: 3e80                   movew %d0,%sp@
05e2: 4ed1                   jmp %a1@
05e4: 225f                   moveal %sp@+,%a1
05e6: 205f                   moveal %sp@+,%a0
05e8: 7020                   moveq #32,%d0
05ea: a06e                   TRAP $A06E
05ec: 3e80                   movew %d0,%sp@
05ee: 4ed1                   jmp %a1@
05f0: 225f                   moveal %sp@+,%a1
05f2: 205f                   moveal %sp@+,%a0
05f4: 7021                   moveq #33,%d0
05f6: a06e                   TRAP $A06E
05f8: 3e80                   movew %d0,%sp@
05fa: 4ed1                   jmp %a1@
05fc: 225f                   moveal %sp@+,%a1
05fe: 205f                   moveal %sp@+,%a0
0600: 7022                   moveq #34,%d0
0602: a06e                   TRAP $A06E
0604: 3e80                   movew %d0,%sp@
0606: 4ed1                   jmp %a1@
0608: 225f                   moveal %sp@+,%a1
060a: 205f                   moveal %sp@+,%a0
060c: 7023                   moveq #35,%d0
060e: a06e                   TRAP $A06E
0610: 3e80                   movew %d0,%sp@
0612: 4ed1                   jmp %a1@
0614: 225f                   moveal %sp@+,%a1
0616: 205f                   moveal %sp@+,%a0
0618: 7024                   moveq #36,%d0
061a: a06e                   TRAP $A06E
061c: 3e80                   movew %d0,%sp@
061e: 4ed1                   jmp %a1@
0620: 225f                   moveal %sp@+,%a1
0622: 205f                   moveal %sp@+,%a0
0624: 7025                   moveq #37,%d0
0626: a06e                   TRAP $A06E
0628: 3e80                   movew %d0,%sp@
062a: 4ed1                   jmp %a1@
062c: 225f                   moveal %sp@+,%a1
062e: 205f                   moveal %sp@+,%a0
0630: 7026                   moveq #38,%d0
0632: a06e                   TRAP $A06E
0634: 3e80                   movew %d0,%sp@
0636: 4ed1                   jmp %a1@
0638: 225f                   moveal %sp@+,%a1
063a: 205f                   moveal %sp@+,%a0
063c: 7028                   moveq #40,%d0
063e: a06e                   TRAP $A06E
0640: 3e80                   movew %d0,%sp@
0642: 4ed1                   jmp %a1@
0644: 225f                   moveal %sp@+,%a1
0646: 205f                   moveal %sp@+,%a0
0648: 7029                   moveq #41,%d0
064a: a06e                   TRAP $A06E
064c: 3e80                   movew %d0,%sp@
064e: 4ed1                   jmp %a1@
0650: 225f                   moveal %sp@+,%a1
0652: 205f                   moveal %sp@+,%a0
0654: 702a                   moveq #42,%d0
0656: a06e                   TRAP $A06E
0658: 3e80                   movew %d0,%sp@
065a: 4ed1                   jmp %a1@
065c: 225f                   moveal %sp@+,%a1
065e: 205f                   moveal %sp@+,%a0
0660: 702b                   moveq #43,%d0
0662: a06e                   TRAP $A06E
0664: 3e80                   movew %d0,%sp@
0666: 4ed1                   jmp %a1@
0668: 225f                   moveal %sp@+,%a1
066a: 205f                   moveal %sp@+,%a0
066c: 702c                   moveq #44,%d0
066e: a06e                   TRAP $A06E
0670: 3e80                   movew %d0,%sp@
0672: 4ed1                   jmp %a1@
0674: 225f                   moveal %sp@+,%a1
0676: 205f                   moveal %sp@+,%a0
0678: 702d                   moveq #45,%d0
067a: a06e                   TRAP $A06E
067c: 3e80                   movew %d0,%sp@
067e: 4ed1                   jmp %a1@
0680: 225f                   moveal %sp@+,%a1
0682: 205f                   moveal %sp@+,%a0
0684: 702e                   moveq #46,%d0
0686: a06e                   TRAP $A06E
0688: 3e80                   movew %d0,%sp@
068a: 4ed1                   jmp %a1@
068c: 225f                   moveal %sp@+,%a1
068e: 205f                   moveal %sp@+,%a0
0690: 702f                   moveq #47,%d0
0692: a06e                   TRAP $A06E
0694: 3e80                   movew %d0,%sp@
0696: 4ed1                   jmp %a1@
0698: 225f                   moveal %sp@+,%a1
069a: 205f                   moveal %sp@+,%a0
069c: 7030                   moveq #48,%d0
069e: a06e                   TRAP $A06E
06a0: 3e80                   movew %d0,%sp@
06a2: 4ed1                   jmp %a1@
06a4: 225f                   moveal %sp@+,%a1
06a6: 205f                   moveal %sp@+,%a0
06a8: 7031                   moveq #49,%d0
06aa: a06e                   TRAP $A06E
06ac: 3e80                   movew %d0,%sp@
06ae: 4ed1                   jmp %a1@
06b0: 225f                   moveal %sp@+,%a1
06b2: 201f                   movel %sp@+,%d0
06b4: a055                   TRAP _StripAddress
06b6: 2e80                   movel %d0,%sp@
06b8: 4ed1                   jmp %a1@
06ba: 225f                   moveal %sp@+,%a1
06bc: 205f                   moveal %sp@+,%a0
06be: 301f                   movew %sp@+,%d0
06c0: a075                   TRAP $A075
06c2: 3e80                   movew %d0,%sp@
06c4: 4ed1                   jmp %a1@
06c6: 225f                   moveal %sp@+,%a1
06c8: 205f                   moveal %sp@+,%a0
06ca: 301f                   movew %sp@+,%d0
06cc: a076                   TRAP $A076
06ce: 3e80                   movew %d0,%sp@
06d0: 4ed1                   jmp %a1@
06d2: 225f                   moveal %sp@+,%a1
06d4: 205f                   moveal %sp@+,%a0
06d6: 301f                   movew %sp@+,%d0
06d8: a06f                   TRAP $A06F
06da: 3e80                   movew %d0,%sp@
06dc: 4ed1                   jmp %a1@
06de: 225f                   moveal %sp@+,%a1
06e0: 205f                   moveal %sp@+,%a0
06e2: 301f                   movew %sp@+,%d0
06e4: a070                   TRAP $A070
06e6: 3e80                   movew %d0,%sp@
06e8: 4ed1                   jmp %a1@
06ea: 225f                   moveal %sp@+,%a1
06ec: 301f                   movew %sp@+,%d0
06ee: a071                   TRAP $A071
06f0: 3e80                   movew %d0,%sp@
06f2: 4ed1                   jmp %a1@
06f4: 225f                   moveal %sp@+,%a1
06f6: 301f                   movew %sp@+,%d0
06f8: a072                   TRAP $A072
06fa: 3e80                   movew %d0,%sp@
06fc: 4ed1                   jmp %a1@
06fe: 225f                   moveal %sp@+,%a1
0700: 301f                   movew %sp@+,%d0
0702: 204f                   moveal %sp,%a0
0704: a07c                   TRAP $A07C
0706: 4fef 000c              lea %sp@(12),%sp
070a: 3e80                   movew %d0,%sp@
070c: 4ed1                   jmp %a1@
070e: 225f                   moveal %sp@+,%a1
0710: a077                   TRAP $A077
0712: 3e80                   movew %d0,%sp@
0714: 4ed1                   jmp %a1@
0716: 225f                   moveal %sp@+,%a1
0718: 301f                   movew %sp@+,%d0
071a: 205f                   moveal %sp@+,%a0
071c: a078                   TRAP $A078
071e: 1e80                   moveb %d0,%sp@
0720: 4ed1                   jmp %a1@
0722: 225f                   moveal %sp@+,%a1
0724: 101f                   moveb %sp@+,%d0
0726: 205f                   moveal %sp@+,%a0
0728: a079                   TRAP $A079
072a: 3e80                   movew %d0,%sp@
072c: 4ed1                   jmp %a1@
072e: 225f                   moveal %sp@+,%a1
0730: 101f                   moveb %sp@+,%d0
0732: 205f                   moveal %sp@+,%a0
0734: a07a                   TRAP $A07A
0736: 3e80                   movew %d0,%sp@
0738: 4ed1                   jmp %a1@
073a: 225f                   moveal %sp@+,%a1
073c: 205f                   moveal %sp@+,%a0
073e: a07d                   TRAP $A07D
0740: 4ed1                   jmp %a1@
0742: 225f                   moveal %sp@+,%a1
0744: 205f                   moveal %sp@+,%a0
0746: a07e                   TRAP $A07E
0748: 4ed1                   jmp %a1@
074a: 225f                   moveal %sp@+,%a1
074c: 205f                   moveal %sp@+,%a0
074e: a080                   TRAP $A080
0750: 4ed1                   jmp %a1@
0752: 225f                   moveal %sp@+,%a1
0754: 205f                   moveal %sp@+,%a0
0756: a081                   TRAP $A081
0758: 4ed1                   jmp %a1@
075a: 225f                   moveal %sp@+,%a1
075c: 205f                   moveal %sp@+,%a0
075e: a083                   TRAP $A083
0760: 4ed1                   jmp %a1@
0762: 225f                   moveal %sp@+,%a1
0764: 205f                   moveal %sp@+,%a0
0766: a084                   TRAP $A084
0768: 4ed1                   jmp %a1@
076a: 225f                   moveal %sp@+,%a1
076c: 205f                   moveal %sp@+,%a0
076e: a057                   TRAP $A057
0770: 4efa 004a              jmp %pc@(0x7bc)
0774: a02c                   TRAP _InitApplZone
0776: 4efa 0046              jmp %pc@(0x7be)
077a: 225f                   moveal %sp@+,%a1
077c: 204f                   moveal %sp,%a0
077e: a019                   TRAP _InitZone
0780: defc 000e              addaw #14,%sp
0784: 4efa 0036              jmp %pc@(0x7bc)
0788: a11a                   TRAP _GetZone(flags 100)
078a: 2f48 0004              movel %a0,%sp@(4)
078e: 4efa 002e              jmp %pc@(0x7be)
0792: 225f                   moveal %sp@+,%a1
0794: 205f                   moveal %sp@+,%a0
0796: a01b                   TRAP _SetZone
0798: 4efa 0022              jmp %pc@(0x7bc)
079c: 2f78 02aa 0004         movel 0x2aa,%sp@(4)
07a2: 4efa 0020              jmp %pc@(0x7c4)
07a6: 2f78 02a6 0004         movel 0x2a6,%sp@(4)
07ac: 4efa 0016              jmp %pc@(0x7c4)
07b0: 225f                   moveal %sp@+,%a1
07b2: 201f                   movel %sp@+,%d0
07b4: a04c                   TRAP _CompactMem
07b6: 2e80                   movel %d0,%sp@
07b8: 4e71                   nop
07ba: 7000                   moveq #0,%d0
07bc: 2f09                   movel %a1,%sp@-
07be: 31c0 0220              movew %d0,0x220
07c2: 4e75                   rts
07c4: 7000                   moveq #0,%d0
07c6: 60f6                   bras 0x7be
07c8: 225f                   moveal %sp@+,%a1
07ca: 201f                   movel %sp@+,%d0
07cc: a04d                   TRAP _PurgeMem
07ce: 4efa ffec              jmp %pc@(0x7bc)
07d2: a01c                   TRAP _FreeMem
07d4: 2f40 0004              movel %d0,%sp@(4)
07d8: 4efa ffea              jmp %pc@(0x7c4)

; ===== entry JT[5] A5+74 =====
07dc: 225f                   moveal %sp@+,%a1
07de: 201f                   movel %sp@+,%d0
07e0: a040                   TRAP _ResrvMem
07e2: 4efa ffd8              jmp %pc@(0x7bc)
07e6: 225f                   moveal %sp@+,%a1
07e8: a11d                   TRAP _MaxMem(flags 100)
07ea: 2208                   movel %a0,%d1
07ec: 205f                   moveal %sp@+,%a0
07ee: 2081                   movel %d1,%a0@
07f0: 2e80                   movel %d0,%sp@
07f2: 4efa ffc6              jmp %pc@(0x7ba)
07f6: 2f78 0108 0004         movel 0x108,%sp@(4)
07fc: 4efa ffc6              jmp %pc@(0x7c4)
0800: 225f                   moveal %sp@+,%a1
0802: 205f                   moveal %sp@+,%a0
0804: a04b                   TRAP _SetGrowZone
0806: 4efa ffb4              jmp %pc@(0x7bc)
080a: 2f78 0130 0004         movel 0x130,%sp@(4)
0810: 4efa ffb2              jmp %pc@(0x7c4)
0814: 225f                   moveal %sp@+,%a1
0816: 205f                   moveal %sp@+,%a0
0818: a02d                   TRAP _SetApplLimit
081a: 4efa ffa0              jmp %pc@(0x7bc)
081e: 4a78 028e              tstw 0x28e
0822: 6a2a                   bpls 0x84e
0824: 2078 0130              moveal 0x130,%a0
0828: 43f8 0114              lea 0x114,%a1
082c: 2008                   movel %a0,%d0
082e: 9091                   subl %a1@,%d0
0830: 740c                   moveq #12,%d2
0832: b082                   cmpl %d2,%d0
0834: 6516                   bcss 0x84c
0836: 2251                   moveal %a1@,%a1
0838: 21c8 0114              movel %a0,0x114
083c: 2280                   movel %d0,%a1@
083e: 4211                   clrb %a1@
0840: 2278 02aa              moveal 0x2aa,%a1
0844: 2288                   movel %a0,%a1@
0846: 2082                   movel %d2,%a0@
0848: d1a9 000c              addl %d0,%a1@(12)
084c: 4e75                   rts
084e: a063                   TRAP _MaxApplZone
0850: 4e75                   rts
0852: 225f                   moveal %sp@+,%a1
0854: 205f                   moveal %sp@+,%a0
0856: a064                   TRAP _MoveHHi
0858: 4ed1                   jmp %a1@
085a: 4a78 028e              tstw 0x28e
085e: 6af2                   bpls 0x852
0860: 226f 0004              moveal %sp@(4),%a1
0864: 48e7 1f3e              moveml %d3-%d7/%a2-%fp,%sp@-
0868: 2009                   movel %a1,%d0
086a: c0b8 031a              andl 0x31a,%d0
086e: 670c                   beqs 0x87c
0870: 2240                   moveal %d0,%a1
0872: 2011                   movel %a1@,%d0
0874: c0b8 031a              andl 0x31a,%d0
0878: 2040                   moveal %d0,%a0
087a: 6606                   bnes 0x882
087c: 7093                   moveq #-109,%d0
087e: 4efa 017c              jmp %pc@(0x9fc)
0882: 2849                   moveal %a1,%a4
0884: 4a14                   tstb %a4@
0886: 6a04                   bpls 0x88c
0888: 708b                   moveq #-117,%d0
088a: 60f2                   bras 0x87e
088c: 2c49                   moveal %a1,%fp
088e: 2028 fffc              movel %a0@(-4),%d0
0892: c0b8 031a              andl 0x31a,%d0
0896: 9dc0                   subal %d0,%fp
0898: 266e 0000              moveal %fp@(0),%a3
089c: 5188                   subql #8,%a0
089e: 2228 0000              movel %a0@(0),%d1
08a2: c2b8 031a              andl 0x31a,%d1
08a6: 2e01                   movel %d1,%d7
08a8: 5187                   subql #8,%d7
08aa: 7000                   moveq #0,%d0
08ac: d1c1                   addal %d1,%a0
08ae: b1cb                   cmpal %a3,%a0
08b0: 6400 014a              bccw 0x9fc
08b4: 4a28 0000              tstb %a0@(0)
08b8: 6710                   beqs 0x8ca
08ba: 6a00 0140              bplw 0x9fc
08be: 2068 0004              moveal %a0@(4),%a0
08c2: d1ce                   addal %fp,%a0
08c4: 4a10                   tstb %a0@
08c6: 6b00 0134              bmiw 0x9fc
08ca: 220f                   movel %sp,%d1
08cc: c2b8 031a              andl 0x31a,%d1
08d0: 2078 02aa              moveal 0x2aa,%a0
08d4: 92a8 0000              subl %a0@(0),%d1
08d8: 243c 0000 0400         movel #1024,%d2
08de: 2002                   movel %d2,%d0
08e0: d087                   addl %d7,%d0
08e2: b280                   cmpl %d0,%d1
08e4: 6d02                   blts 0x8e8
08e6: 2200                   movel %d0,%d1
08e8: 70ff                   moveq #-1,%d0
08ea: b282                   cmpl %d2,%d1
08ec: 6d00 010e              bltw 0x9fc
08f0: 0482 0000 0080         subil #128,%d2
08f6: 9282                   subl %d2,%d1
08f8: 9fc1                   subal %d1,%sp
08fa: 9efc 0016              subaw #22,%sp
08fe: 2a4f                   moveal %sp,%a5
0900: 2b41 0008              movel %d1,%a5@(8)
0904: 2b78 0118 0012         movel 0x118,%a5@(18)
090a: 21ce 0118              movel %fp,0x118
090e: 2054                   moveal %a4@,%a0
0910: 5148                   subqw #8,%a0
0912: 2b68 0000 0000         movel %a0@(0),%a5@(0)
0918: 2014                   movel %a4@,%d0
091a: c0b8 031a              andl 0x31a,%d0
091e: 2b40 000c              movel %d0,%a5@(12)
0922: 1b54 0010              moveb %a4@,%a5@(16)
0926: 4eba 00e0              jsr %pc@(0xa08)
092a: 4a12                   tstb %a2@
092c: 662c                   bnes 0x95a
092e: 222a 0000              movel %a2@(0),%d1
0932: 2001                   movel %d1,%d0
0934: 5180                   subql #8,%d0
0936: be80                   cmpl %d0,%d7
0938: 6220                   bhis 0x95a
093a: 9087                   subl %d7,%d0
093c: 6706                   beqs 0x944
093e: 740c                   moveq #12,%d2
0940: b082                   cmpl %d2,%d0
0942: 6516                   bcss 0x95a
0944: 2054                   moveal %a4@,%a0
0946: 224a                   moveal %a2,%a1
0948: d3c1                   addal %d1,%a1
094a: 2007                   movel %d7,%d0
094c: 93c0                   subal %d0,%a1
094e: 91ae 000c              subl %d0,%fp@(12)
0952: a02e                   TRAP _BlockMove
0954: 204c                   moveal %a4,%a0
0956: a02b                   TRAP _EmptyHandle
0958: 6070                   bras 0x9ca
095a: 7c00                   moveq #0,%d6
095c: 4eba 00e8              jsr %pc@(0xa46)
0960: 4eba 012a              jsr %pc@(0xa8c)
0964: 4eba 00a2              jsr %pc@(0xa08)
0968: 222a 0000              movel %a2@(0),%d1
096c: 202d 0004              movel %a5@(4),%d0
0970: 41ed 0016              lea %a5@(22),%a0
0974: 224a                   moveal %a2,%a1
0976: d3c1                   addal %d1,%a1
0978: 93c0                   subal %d0,%a1
097a: dc80                   addl %d0,%d6
097c: 91ae 000c              subl %d0,%fp@(12)
0980: a02e                   TRAP _BlockMove
0982: 4a87                   tstl %d7
0984: 6744                   beqs 0x9ca
0986: 2009                   movel %a1,%d0
0988: 908a                   subl %a2,%d0
098a: 6718                   beqs 0x9a4
098c: 2200                   movel %d0,%d1
098e: 5181                   subql #8,%d1
0990: 9287                   subl %d7,%d1
0992: 650c                   bcss 0x9a0
0994: 6706                   beqs 0x99c
0996: 740c                   moveq #12,%d2
0998: b481                   cmpl %d1,%d2
099a: 6504                   bcss 0x9a0
099c: 2054                   moveal %a4@,%a0
099e: 60aa                   bras 0x94a
09a0: 2540 0000              movel %d0,%a2@(0)
09a4: 4cd1 0030              moveml %a1@,%d4-%d5
09a8: 234e 0004              movel %fp,%a1@(4)
09ac: 2346 0000              movel %d6,%a1@(0)
09b0: 137c 0040 0000         moveb #64,%a1@(0)
09b6: 2f09                   movel %a1,%sp@-
09b8: 4eba 008c              jsr %pc@(0xa46)
09bc: 4eba 00ce              jsr %pc@(0xa8c)
09c0: 6146                   bsrs 0xa08
09c2: 225f                   moveal %sp@+,%a1
09c4: 48d1 0030              moveml %d4-%d5,%a1@
09c8: 609e                   bras 0x968
09ca: 5189                   subql #8,%a1
09cc: 51ae 000c              subql #8,%fp@(12)
09d0: 2009                   movel %a1,%d0
09d2: 908a                   subl %a2,%d0
09d4: 6704                   beqs 0x9da
09d6: 2540 0000              movel %d0,%a2@(0)
09da: 2449                   moveal %a1,%a2
09dc: 24ed 0000              movel %a5@(0),%a2@+
09e0: 204c                   moveal %a4,%a0
09e2: 91ce                   subal %fp,%a0
09e4: 24c8                   movel %a0,%a2@+
09e6: 288a                   movel %a2,%a4@
09e8: 18ad 0010              moveb %a5@(16),%a4@
09ec: 21ed 0012 0118         movel %a5@(18),0x118
09f2: 7000                   moveq #0,%d0
09f4: dfed 0008              addal %a5@(8),%sp
09f8: defc 0016              addaw #22,%sp
09fc: 4cdf 7cf8              moveml %sp@+,%d3-%d7/%a2-%fp
0a00: 2e9f                   movel %sp@+,%sp@
0a02: 31c0 0220              movew %d0,0x220
0a06: 4e75                   rts
0a08: 2014                   movel %a4@,%d0
0a0a: 670a                   beqs 0xa16
0a0c: c0b8 031a              andl 0x31a,%d0
0a10: 2040                   moveal %d0,%a0
0a12: 5148                   subqw #8,%a0
0a14: 6004                   bras 0xa1a
0a16: 41ee 0034              lea %fp@(52),%a0
0a1a: 2228 0000              movel %a0@(0),%d1
0a1e: c2b8 031a              andl 0x31a,%d1
0a22: 4a28 0000              tstb %a0@(0)
0a26: 670c                   beqs 0xa34
0a28: 6a14                   bpls 0xa3e
0a2a: 2268 0004              moveal %a0@(4),%a1
0a2e: d3ce                   addal %fp,%a1
0a30: 4a11                   tstb %a1@
0a32: 6b0a                   bmis 0xa3e
0a34: 2448                   moveal %a0,%a2
0a36: d1c1                   addal %d1,%a0
0a38: b1cb                   cmpal %a3,%a0
0a3a: 65de                   bcss 0xa1a
0a3c: 6006                   bras 0xa44
0a3e: b1ed 000c              cmpal %a5@(12),%a0
0a42: 63f0                   blss 0xa34
0a44: 4e75                   rts
0a46: 202d 0008              movel %a5@(8),%d0
0a4a: b087                   cmpl %d7,%d0
0a4c: 6d02                   blts 0xa50
0a4e: 2007                   movel %d7,%d0
0a50: 43ed 0016              lea %a5@(22),%a1
0a54: 2054                   moveal %a4@,%a0
0a56: d1c7                   addal %d7,%a0
0a58: 91c0                   subal %d0,%a0
0a5a: 9e80                   subl %d0,%d7
0a5c: 2b40 0004              movel %d0,%a5@(4)
0a60: 2200                   movel %d0,%d1
0a62: a02e                   TRAP _BlockMove
0a64: 204c                   moveal %a4,%a0
0a66: 2007                   movel %d7,%d0
0a68: 6604                   bnes 0xa6e
0a6a: a02b                   TRAP _EmptyHandle
0a6c: 4e75                   rts
0a6e: 2050                   moveal %a0@,%a0
0a70: 5148                   subqw #8,%a0
0a72: 1428 0000              moveb %a0@(0),%d2
0a76: 5080                   addql #8,%d0
0a78: 2140 0000              movel %d0,%a0@(0)
0a7c: 1142 0000              moveb %d2,%a0@(0)
0a80: d1c0                   addal %d0,%a0
0a82: 2141 0000              movel %d1,%a0@(0)
0a86: d3ae 000c              addl %d1,%fp@(12)
0a8a: 4e75                   rts
0a8c: 203c 0080 0000         movel #8388608,%d0
0a92: a04c                   TRAP _CompactMem
0a94: 4e75                   rts

; ===== entry JT[6] A5+82 =====
0a96: 225f                   moveal %sp@+,%a1
0a98: 201f                   movel %sp@+,%d0
0a9a: a11e                   TRAP _NewPtrClear?
0a9c: 2e88                   movel %a0,%sp@
0a9e: 4efa fd1c              jmp %pc@(0x7bc)

; ===== entry JT[7] A5+90 =====
0aa2: 225f                   moveal %sp@+,%a1
0aa4: 205f                   moveal %sp@+,%a0
0aa6: a01f                   TRAP _DisposPtr
0aa8: 4efa fd12              jmp %pc@(0x7bc)

; ===== entry JT[8] A5+98 =====
0aac: 225f                   moveal %sp@+,%a1
0aae: 205f                   moveal %sp@+,%a0
0ab0: a021                   TRAP _GetPtrSize
0ab2: 2e80                   movel %d0,%sp@
0ab4: 6a06                   bpls 0xabc
0ab6: 4297                   clrl %sp@
0ab8: 4efa fd02              jmp %pc@(0x7bc)
0abc: 4efa fcfc              jmp %pc@(0x7ba)
0ac0: 225f                   moveal %sp@+,%a1
0ac2: 201f                   movel %sp@+,%d0
0ac4: 205f                   moveal %sp@+,%a0
0ac6: a020                   TRAP _SetPtrSize
0ac8: 4efa fcf2              jmp %pc@(0x7bc)
0acc: 225f                   moveal %sp@+,%a1
0ace: 205f                   moveal %sp@+,%a0
0ad0: a148                   TRAP _PtrZone(flags 100)
0ad2: 2e88                   movel %a0,%sp@
0ad4: 4efa fce6              jmp %pc@(0x7bc)
0ad8: 225f                   moveal %sp@+,%a1
0ada: 201f                   movel %sp@+,%d0
0adc: a122                   TRAP _NewHandleSys
0ade: 2e88                   movel %a0,%sp@
0ae0: 4efa fcda              jmp %pc@(0x7bc)
0ae4: 225f                   moveal %sp@+,%a1
0ae6: 205f                   moveal %sp@+,%a0
0ae8: a023                   TRAP _DisposHandle
0aea: 4efa fcd0              jmp %pc@(0x7bc)

; ===== entry JT[9] A5+106 =====
0aee: 225f                   moveal %sp@+,%a1
0af0: 205f                   moveal %sp@+,%a0
0af2: a025                   TRAP _GetHandleSize
0af4: 2e80                   movel %d0,%sp@
0af6: 6a06                   bpls 0xafe
0af8: 4297                   clrl %sp@
0afa: 4efa fcc0              jmp %pc@(0x7bc)
0afe: 4efa fcba              jmp %pc@(0x7ba)
0b02: 225f                   moveal %sp@+,%a1
0b04: 201f                   movel %sp@+,%d0
0b06: 205f                   moveal %sp@+,%a0
0b08: a024                   TRAP _SetHandleSize
0b0a: 4efa fcb0              jmp %pc@(0x7bc)
0b0e: 225f                   moveal %sp@+,%a1
0b10: 205f                   moveal %sp@+,%a0
0b12: a126                   TRAP _HandleZone(flags 100)
0b14: 2e88                   movel %a0,%sp@
0b16: 4efa fca4              jmp %pc@(0x7bc)
0b1a: 225f                   moveal %sp@+,%a1
0b1c: 205f                   moveal %sp@+,%a0
0b1e: a128                   TRAP _RecoverHandle(flags 100)
0b20: 2e88                   movel %a0,%sp@
0b22: 4efa fc96              jmp %pc@(0x7ba)
0b26: 225f                   moveal %sp@+,%a1
0b28: 205f                   moveal %sp@+,%a0
0b2a: a02b                   TRAP _EmptyHandle
0b2c: 4efa fc8e              jmp %pc@(0x7bc)
0b30: 225f                   moveal %sp@+,%a1
0b32: 201f                   movel %sp@+,%d0
0b34: 205f                   moveal %sp@+,%a0
0b36: a027                   TRAP _ReallocHandle
0b38: 4efa fc82              jmp %pc@(0x7bc)

; ===== entry JT[10] A5+114 =====
0b3c: 225f                   moveal %sp@+,%a1
0b3e: 205f                   moveal %sp@+,%a0
0b40: a029                   TRAP _HLock
0b42: 4efa fc78              jmp %pc@(0x7bc)
0b46: 225f                   moveal %sp@+,%a1
0b48: 205f                   moveal %sp@+,%a0
0b4a: a02a                   TRAP _HUnlock
0b4c: 4efa fc6e              jmp %pc@(0x7bc)
0b50: 225f                   moveal %sp@+,%a1
0b52: 205f                   moveal %sp@+,%a0
0b54: a049                   TRAP _HPurge
0b56: 4efa fc64              jmp %pc@(0x7bc)
0b5a: 225f                   moveal %sp@+,%a1
0b5c: 205f                   moveal %sp@+,%a0
0b5e: a04a                   TRAP _HNoPurge
0b60: 4efa fc5a              jmp %pc@(0x7bc)
0b64: 225f                   moveal %sp@+,%a1
0b66: 205f                   moveal %sp@+,%a0
0b68: a067                   TRAP $A067
0b6a: 4ed1                   jmp %a1@
0b6c: 225f                   moveal %sp@+,%a1
0b6e: 205f                   moveal %sp@+,%a0
0b70: a068                   TRAP $A068
0b72: 4ed1                   jmp %a1@
0b74: a036                   TRAP _MoreMasters
0b76: 4efa fc46              jmp %pc@(0x7be)

; ===== entry JT[11] A5+122 =====
0b7a: 221f                   movel %sp@+,%d1
0b7c: 201f                   movel %sp@+,%d0
0b7e: 225f                   moveal %sp@+,%a1
0b80: 205f                   moveal %sp@+,%a0
0b82: a02e                   TRAP _BlockMove
0b84: 2241                   moveal %d1,%a1
0b86: 4efa fc34              jmp %pc@(0x7bc)

; ===== entry JT[12] A5+130 =====
0b8a: 3f78 0220 0004         movew 0x220,%sp@(4)
0b90: 4e75                   rts
0b92: 2f78 0328 0004         movel 0x328,%sp@(4)
0b98: 4e75                   rts

; ===== entry JT[13] A5+138 =====
0b9a: 225f                   moveal %sp@+,%a1
0b9c: 205f                   moveal %sp@+,%a0
0b9e: a033                   TRAP _VInstall
0ba0: 3e80                   movew %d0,%sp@
0ba2: 4ed1                   jmp %a1@

; ===== entry JT[14] A5+146 =====
0ba4: 225f                   moveal %sp@+,%a1
0ba6: 205f                   moveal %sp@+,%a0
0ba8: a034                   TRAP _VRemove
0baa: 3e80                   movew %d0,%sp@
0bac: 4ed1                   jmp %a1@
0bae: 206f 0008              moveal %sp@(8),%a0
0bb2: 7018                   moveq #24,%d0
0bb4: 4267                   clrw %sp@-
0bb6: 51c8 fffc              dbf %d0,0xbb4
0bba: 2f48 0012              movel %a0,%sp@(18)
0bbe: 422f 001b              clrb %sp@(27)
0bc2: 204f                   moveal %sp,%a0
0bc4: a000                   TRAP _Open
0bc6: 322f 0018              movew %sp@(24),%d1
0bca: defc 0032              addaw #50,%sp
0bce: 206f 0004              moveal %sp@(4),%a0
0bd2: 3081                   movew %d1,%a0@
0bd4: 3f40 000c              movew %d0,%sp@(12)
0bd8: 205f                   moveal %sp@+,%a0
0bda: 504f                   addqw #8,%sp
0bdc: 4ed0                   jmp %a0@
0bde: 302f 0004              movew %sp@(4),%d0
0be2: 9efc 001e              subaw #30,%sp
0be6: 3f40 0018              movew %d0,%sp@(24)
0bea: 204f                   moveal %sp,%a0
0bec: a001                   TRAP _Close
0bee: defc 001e              addaw #30,%sp
0bf2: 3f40 0006              movew %d0,%sp@(6)
0bf6: 205f                   moveal %sp@+,%a0
0bf8: 544f                   addqw #2,%sp
0bfa: 4ed0                   jmp %a0@
0bfc: 4e56 ffce              linkw %fp,#-50
0c00: 41ee ffce              lea %fp@(-50),%a0
0c04: 316e 000a 0018         movew %fp@(10),%a0@(24)
0c0a: 317c 0008 001a         movew #8,%a0@(26)
0c10: 316e 0008 001c         movew %fp@(8),%a0@(28)
0c16: a004                   TRAP _Control
0c18: 3d40 000c              movew %d0,%fp@(12)
0c1c: 4e5e                   unlk %fp
0c1e: 225f                   moveal %sp@+,%a1
0c20: 584f                   addqw #4,%sp
0c22: 4ed1                   jmp %a1@
0c24: 4e56 ffce              linkw %fp,#-50
0c28: 41ee ffce              lea %fp@(-50),%a0
0c2c: 316e 000e 0018         movew %fp@(14),%a0@(24)
0c32: 317c 0009 001a         movew #9,%a0@(26)
0c38: 216e 000a 001c         movel %fp@(10),%a0@(28)
0c3e: 316e 0008 0020         movew %fp@(8),%a0@(32)
0c44: a004                   TRAP _Control
0c46: 3d40 0010              movew %d0,%fp@(16)
0c4a: 4e5e                   unlk %fp
0c4c: 225f                   moveal %sp@+,%a1
0c4e: 504f                   addqw #8,%sp
0c50: 4ed1                   jmp %a1@
0c52: 4e56 ffce              linkw %fp,#-50
0c56: 41ee ffce              lea %fp@(-50),%a0
0c5a: 316e 000c 0018         movew %fp@(12),%a0@(24)
0c60: 317c 000a 001a         movew #10,%a0@(26)
0c66: 226e 0008              moveal %fp@(8),%a1
0c6a: 2159 001c              movel %a1@+,%a0@(28)
0c6e: 2151 0020              movel %a1@,%a0@(32)
0c72: a004                   TRAP _Control
0c74: 3d40 000e              movew %d0,%fp@(14)
0c78: 4e5e                   unlk %fp
0c7a: 225f                   moveal %sp@+,%a1
0c7c: 5c4f                   addqw #6,%sp
0c7e: 4ed1                   jmp %a1@
0c80: 303c 000c              movew #12,%d0
0c84: 4e56 ffce              linkw %fp,#-50
0c88: 41ee ffce              lea %fp@(-50),%a0
0c8c: 316e 0008 0018         movew %fp@(8),%a0@(24)
0c92: 3140 001a              movew %d0,%a0@(26)
0c96: a004                   TRAP _Control
0c98: 3d40 000a              movew %d0,%fp@(10)
0c9c: 4e5e                   unlk %fp
0c9e: 225f                   moveal %sp@+,%a1
0ca0: 544f                   addqw #2,%sp
0ca2: 4ed1                   jmp %a1@
0ca4: 303c 000b              movew #11,%d0
0ca8: 4efa ffda              jmp %pc@(0xc84)
0cac: 4e56 ffce              linkw %fp,#-50
0cb0: 41ee ffce              lea %fp@(-50),%a0
0cb4: 316e 000c 0018         movew %fp@(12),%a0@(24)
0cba: 317c 0002 001a         movew #2,%a0@(26)
0cc0: a005                   TRAP _Status
0cc2: 3d40 000e              movew %d0,%fp@(14)
0cc6: 226e 0008              moveal %fp@(8),%a1
0cca: 22a8 001c              movel %a0@(28),%a1@
0cce: 4e5e                   unlk %fp
0cd0: 225f                   moveal %sp@+,%a1
0cd2: 5c4f                   addqw #6,%sp
0cd4: 4ed1                   jmp %a1@
0cd6: 4e56 ffce              linkw %fp,#-50
0cda: 41ee ffce              lea %fp@(-50),%a0
0cde: 316e 000c 0018         movew %fp@(12),%a0@(24)
0ce4: 317c 0008 001a         movew #8,%a0@(26)
0cea: a005                   TRAP _Status
0cec: 3d40 000e              movew %d0,%fp@(14)
0cf0: 226e 0008              moveal %fp@(8),%a1
0cf4: 22e8 001c              movel %a0@(28),%a1@+
0cf8: 32a8 0020              movew %a0@(32),%a1@
0cfc: 4e5e                   unlk %fp
0cfe: 225f                   moveal %sp@+,%a1
0d00: 5c4f                   addqw #6,%sp
0d02: 4ed1                   jmp %a1@
0d04: 4e56 ffce              linkw %fp,#-50
0d08: 41ee ffce              lea %fp@(-50),%a0
0d0c: 317c fffb 0018         movew #-5,%a0@(24)
0d12: 317c 0007 001a         movew #7,%a0@(26)
0d18: 316e 0008 0016         movew %fp@(8),%a0@(22)
0d1e: a004                   TRAP _Control
0d20: 3d40 000a              movew %d0,%fp@(10)
0d24: 4e5e                   unlk %fp
0d26: 225f                   moveal %sp@+,%a1
0d28: 544f                   addqw #2,%sp
0d2a: 4ed1                   jmp %a1@
0d2c: 4e56 ffce              linkw %fp,#-50
0d30: 41ee ffce              lea %fp@(-50),%a0
0d34: 317c fffb 0018         movew #-5,%a0@(24)
0d3a: 317c 0008 001a         movew #8,%a0@(26)
0d40: 216e 0008 001c         movel %fp@(8),%a0@(28)
0d46: a004                   TRAP _Control
0d48: 3d40 000c              movew %d0,%fp@(12)
0d4c: 4e5e                   unlk %fp
0d4e: 225f                   moveal %sp@+,%a1
0d50: 584f                   addqw #4,%sp
0d52: 4ed1                   jmp %a1@
0d54: 4e56 ffce              linkw %fp,#-50
0d58: 41ee ffce              lea %fp@(-50),%a0
0d5c: 317c fffb 0018         movew #-5,%a0@(24)
0d62: 317c 0008 001a         movew #8,%a0@(26)
0d68: 316e 000c 0016         movew %fp@(12),%a0@(22)
0d6e: a005                   TRAP _Status
0d70: 3d40 000e              movew %d0,%fp@(14)
0d74: 226e 0008              moveal %fp@(8),%a1
0d78: 41e8 001c              lea %a0@(28),%a0
0d7c: 7016                   moveq #22,%d0
0d7e: a02e                   TRAP _BlockMove
0d80: 4e5e                   unlk %fp
0d82: 225f                   moveal %sp@+,%a1
0d84: 5c4f                   addqw #6,%sp
0d86: 4ed1                   jmp %a1@
0d88: 4e56 ffce              linkw %fp,#-50
0d8c: 48e7 3030              moveml %d2-%d3/%a2-%a3,%sp@-
0d90: 426e 000a              clrw %fp@(10)
0d94: 4a38 028e              tstb 0x28e
0d98: 6a00 00a6              bplw 0xe40
0d9c: 74fa                   moveq #-6,%d2
0d9e: 122e 0008              moveb %fp@(8),%d1
0da2: 6702                   beqs 0xda6
0da4: 74f8                   moveq #-8,%d2
0da6: 4eba 0122              jsr %pc@(0xeca)
0daa: 6658                   bnes 0xe04
0dac: 5342                   subqw #1,%d2
0dae: 4eba 011a              jsr %pc@(0xeca)
0db2: 6650                   bnes 0xe04
0db4: 4a28 0007              tstb %a0@(7)
0db8: 6600 0086              bnew 0xe40
0dbc: 70ff                   moveq #-1,%d0
0dbe: 0828 0006 0005         btst #6,%a0@(5)
0dc4: 663e                   bnes 0xe04
0dc6: 4eba 0120              jsr %pc@(0xee8)
0dca: 6638                   bnes 0xe04
0dcc: 2038 028a              movel 0x28a,%d0
0dd0: 6e46                   bgts 0xe18
0dd2: 7202                   moveq #2,%d1
0dd4: 2078 02ae              moveal 0x2ae,%a0
0dd8: 5048                   addqw #8,%a0
0dda: 3010                   movew %a0@,%d0
0ddc: 0c00 00ff              cmpib #-1,%d0
0de0: 6706                   beqs 0xde8
0de2: e048                   lsrw #8,%d0
0de4: 665a                   bnes 0xe40
0de6: 7201                   moveq #1,%d1
0de8: 594f                   subqw #4,%sp
0dea: 2f3c 5345 5244         movel #1397051972,%sp@-
0df0: 3f01                   movew %d1,%sp@-
0df2: a9a0                   TRAP _GetResource
0df4: 2617                   movel %sp@,%d3
0df6: 6610                   bnes 0xe08
0df8: 584f                   addqw #4,%sp
0dfa: 3038 0a60              movew 0xa60,%d0
0dfe: 6604                   bnes 0xe04
0e00: 303c ff40              movew #-192,%d0
0e04: 4efa 0074              jmp %pc@(0xe7a)
0e08: a992                   TRAP _DetachResource
0e0a: 2043                   moveal %d3,%a0
0e0c: 08d0 0007              bset #7,%a0@
0e10: 21c8 028a              movel %a0,0x28a
0e14: 4238 028a              clrb 0x28a
0e18: 2678 028a              moveal 0x28a,%a3
0e1c: 2653                   moveal %a3@,%a3
0e1e: 70e9                   moveq #-23,%d0
0e20: 0cab 5345 5244         cmpil #1397051972,%a3@(4)  [+0004]
0e28: 66da                   bnes 0xe04
0e2a: 122e 0008              moveb %fp@(8),%d1
0e2e: 0338 028a              btst %d1,0x28a
0e32: 660c                   bnes 0xe40
0e34: 4eba 00ee              jsr %pc@(0xf24)
0e38: 03f8 028a              bset %d1,0x28a
0e3c: 7001                   moveq #1,%d0
0e3e: 4e93                   jsr %a3@
0e40: 7401                   moveq #1,%d2
0e42: 41ee ffce              lea %fp@(-50),%a0
0e46: 43fa 0112              lea %pc@(0xf5a),%a1
0e4a: 4a2e 0008              tstb %fp@(8)
0e4e: 6704                   beqs 0xe54
0e50: 43fa 0113              lea %pc@(0xf65),%a1
0e54: 2149 0012              movel %a1,%a0@(18)
0e58: 4268 0016              clrw %a0@(22)
0e5c: 4228 001b              clrb %a0@(27)
0e60: a000                   TRAP _Open
0e62: 6616                   bnes 0xe7a
0e64: 4241                   clrw %d1
0e66: 1219                   moveb %a1@+,%d1
0e68: d2c1                   addaw %d1,%a1
0e6a: 51ca ffe8              dbf %d2,0xe54
0e6e: 4cdf 0c0c              moveml %sp@+,%d2-%d3/%a2-%a3
0e72: 4e5e                   unlk %fp
0e74: 205f                   moveal %sp@+,%a0
0e76: 544f                   addqw #2,%sp
0e78: 4ed0                   jmp %a0@
0e7a: 3d40 000a              movew %d0,%fp@(10)
0e7e: 60ee                   bras 0xe6e
0e80: 4e56 ffce              linkw %fp,#-50
0e84: 48e7 3030              moveml %d2-%d3/%a2-%a3,%sp@-
0e88: 122e 0008              moveb %fp@(8),%d1
0e8c: 4eba 0096              jsr %pc@(0xf24)
0e90: 4a78 028e              tstw 0x28e
0e94: 6ad8                   bpls 0xe6e
0e96: 2038 028a              movel 0x28a,%d0
0e9a: 6fd2                   bles 0xe6e
0e9c: c0b8 031a              andl 0x31a,%d0
0ea0: 2040                   moveal %d0,%a0
0ea2: 2050                   moveal %a0@,%a0
0ea4: 0ca8 5345 5244         cmpil #1397051972,%a0@(4)  [+0004]
0eac: 66c0                   bnes 0xe6e
0eae: 03b8 028a              bclr %d1,0x28a
0eb2: 7000                   moveq #0,%d0
0eb4: 4e90                   jsr %a0@
0eb6: 4a38 028a              tstb 0x28a
0eba: 66b2                   bnes 0xe6e
0ebc: 2078 028a              moveal 0x28a,%a0
0ec0: a023                   TRAP _DisposHandle
0ec2: 70ff                   moveq #-1,%d0
0ec4: 21c0 028a              movel %d0,0x28a
0ec8: 60a4                   bras 0xe6e
0eca: 41ee ffce              lea %fp@(-50),%a0
0ece: 3142 0018              movew %d2,%a0@(24)
0ed2: 317c 0001 001a         movew #1,%a0@(26)
0ed8: a005                   TRAP _Status
0eda: 6608                   bnes 0xee4
0edc: 2068 001c              moveal %a0@(28),%a0
0ee0: 2050                   moveal %a0@,%a0
0ee2: 6002                   bras 0xee6
0ee4: 70ea                   moveq #-22,%d0
0ee6: 4e75                   rts
0ee8: 7000                   moveq #0,%d0
0eea: 2f02                   movel %d2,%sp@-
0eec: 1438 01fb              moveb 0x1fb,%d2
0ef0: 4a01                   tstb %d1
0ef2: 6602                   bnes 0xef6
0ef4: e80a                   lsrb #4,%d2
0ef6: 0202 000f              andib #15,%d2
0efa: 6708                   beqs 0xf04
0efc: 5502                   subqb #2,%d2
0efe: 6704                   beqs 0xf04
0f00: 709e                   moveq #-98,%d0
0f02: 601a                   bras 0xf1e
0f04: 1438 0291              moveb 0x291,%d2
0f08: 4a01                   tstb %d1
0f0a: 6604                   bnes 0xf10
0f0c: 1438 0290              moveb 0x290,%d2
0f10: 0882 0007              bclr #7,%d2
0f14: 6608                   bnes 0xf1e
0f16: 0a02 0002              eorib #2,%d2
0f1a: 6702                   beqs 0xf1e
0f1c: 709f                   moveq #-97,%d0
0f1e: 241f                   movel %sp@+,%d2
0f20: 4a40                   tstw %d0
0f22: 4e75                   rts
0f24: 70fa                   moveq #-6,%d0
0f26: 4a01                   tstb %d1
0f28: 6702                   beqs 0xf2c
0f2a: 70f8                   moveq #-8,%d0
0f2c: 41ee ffce              lea %fp@(-50),%a0
0f30: 3140 0018              movew %d0,%a0@(24)
0f34: a001                   TRAP _Close
0f36: 5368 0018              subqw #1,%a0@(24)
0f3a: a001                   TRAP _Close
0f3c: 4a78 028e              tstw 0x28e
0f40: 6a16                   bpls 0xf58
0f42: 40c0                   movew %sr,%d0
0f44: 007c 0600              oriw #1536,%sr
0f48: 2078 01dc              moveal 0x1dc,%a0
0f4c: 10bc 0009              moveb #9,%a0@
0f50: 3e97                   movew %sp@,%sp@
0f52: 10bc 000a              moveb #10,%a0@
0f56: 46c0                   movew %d0,%sr
0f58: 4e75                   rts
0f5a: 042e 4149 6e05         subib #73,%fp@(28165)
0f60: 2e41                   moveal %d1,%sp
0f62: 4f75                   .short 0x4f75
0f64: 7404                   moveq #4,%d2
0f66: 2e42                   moveal %d2,%sp
0f68: 496e                   .short 0x496e
0f6a: 052e 424f              btst %d2,%fp@(16975)
0f6e: 7574                   .short 0x7574
0f70: 225f                   moveal %sp@+,%a1
0f72: 301f                   movew %sp@+,%d0
0f74: a146                   TRAP _GetTrapAddress(flags 100)
0f76: 2e88                   movel %a0,%sp@
0f78: 4ed1                   jmp %a1@
0f7a: 225f                   moveal %sp@+,%a1
0f7c: 301f                   movew %sp@+,%d0
0f7e: 205f                   moveal %sp@+,%a0
0f80: a047                   TRAP _SetTrapAddress
0f82: 4ed1                   jmp %a1@
0f84: 225f                   moveal %sp@+,%a1
0f86: 121f                   moveb %sp@+,%d1
0f88: 301f                   movew %sp@+,%d0
0f8a: 2f09                   movel %a1,%sp@-
0f8c: 4a01                   tstb %d1
0f8e: 6706                   beqs 0xf96
0f90: a746                   TRAP _GetTrapAddress(flags 700)
0f92: 4efa 0004              jmp %pc@(0xf98)
0f96: a346                   TRAP _GetTrapAddress(flags 300)
0f98: 2f48 0004              movel %a0,%sp@(4)
0f9c: 4e75                   rts
0f9e: 225f                   moveal %sp@+,%a1
0fa0: 121f                   moveb %sp@+,%d1
0fa2: 301f                   movew %sp@+,%d0
0fa4: 205f                   moveal %sp@+,%a0
0fa6: 2f09                   movel %a1,%sp@-
0fa8: 4a01                   tstb %d1
0faa: 6706                   beqs 0xfb2
0fac: a647                   TRAP _SetTrapAddress(flags 600)
0fae: 4efa 0004              jmp %pc@(0xfb4)
0fb2: a247                   TRAP _SetTrapAddress(flags 200)
0fb4: 4e75                   rts
0fb6: 2f7c 0000 01f8         movel #504,%sp@(4)  [+0004]
0fbe: 4e75                   rts
0fc0: 41f8 01f8              lea 0x1f8,%a0
0fc4: 70ff                   moveq #-1,%d0
0fc6: a038                   TRAP _WriteParam
0fc8: 3f40 0004              movew %d0,%sp@(4)
0fcc: 4e75                   rts
0fce: 225f                   moveal %sp@+,%a1
0fd0: 205f                   moveal %sp@+,%a0
0fd2: 2f09                   movel %a1,%sp@-
0fd4: a039                   TRAP _ReadDateTime
0fd6: 3f40 0004              movew %d0,%sp@(4)
0fda: 4e75                   rts
0fdc: 225f                   moveal %sp@+,%a1
0fde: 205f                   moveal %sp@+,%a0
0fe0: 20b8 020c              movel 0x20c,%a0@
0fe4: 4ed1                   jmp %a1@
0fe6: 205f                   moveal %sp@+,%a0
0fe8: 201f                   movel %sp@+,%d0
0fea: 2f08                   movel %a0,%sp@-
0fec: a03a                   TRAP _SetDateTime
0fee: 3f40 0004              movew %d0,%sp@(4)
0ff2: 4e75                   rts
0ff4: 206f 0004              moveal %sp@(4),%a0
0ff8: a9c7                   TRAP _Date2Secs
0ffa: a03a                   TRAP _SetDateTime
0ffc: 4cdf 0300              moveml %sp@+,%a0-%a1
1000: 4ed0                   jmp %a0@
1002: 7000                   moveq #0,%d0
1004: 206f 0004              moveal %sp@(4),%a0
1008: 2038 020c              movel 0x20c,%d0
100c: a9c6                   TRAP _Secs2Date
100e: 2e9f                   movel %sp@+,%sp@
1010: 4e75                   rts
1012: 206f 0008              moveal %sp@(8),%a0
1016: a9c7                   TRAP _Date2Secs
1018: 4cdf 0302              moveml %sp@+,%d1/%a0-%a1
101c: 2080                   movel %d0,%a0@
101e: 2041                   moveal %d1,%a0
1020: 4ed0                   jmp %a0@
1022: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
1026: 2f00                   movel %d0,%sp@-
1028: 2009                   movel %a1,%d0
102a: a9c6                   TRAP _Secs2Date
102c: 4e75                   rts
102e: 201f                   movel %sp@+,%d0
1030: 225f                   moveal %sp@+,%a1
1032: 205f                   moveal %sp@+,%a0
1034: 2f00                   movel %d0,%sp@-
1036: a03b                   TRAP _Delay
1038: 2280                   movel %d0,%a1@
103a: 4e75                   rts
103c: 4e56 0000              linkw %fp,#0
1040: 206e 0010              moveal %fp@(16),%a0
1044: 226e 000c              moveal %fp@(12),%a1
1048: 7000                   moveq #0,%d0
104a: 1018                   moveb %a0@+,%d0
104c: 4840                   swap %d0
104e: 1019                   moveb %a1@+,%d0
1050: 4a2e 0008              tstb %fp@(8)
1054: 670e                   beqs 0x1064
1056: 4a2e 000a              tstb %fp@(10)
105a: 6704                   beqs 0x1060
105c: a43c                   TRAP _CmpString(flags 400)
105e: 6010                   bras 0x1070
1060: a03c                   TRAP _CmpString
1062: 600c                   bras 0x1070
1064: 4a2e 000a              tstb %fp@(10)
1068: 6704                   beqs 0x106e
106a: a63c                   TRAP _CmpString(flags 600)
106c: 6002                   bras 0x1070
106e: a23c                   TRAP _CmpString(flags 200)
1070: 0a00 0001              eorib #1,%d0
1074: 1d40 0014              moveb %d0,%fp@(20)
1078: 4e5e                   unlk %fp
107a: 205f                   moveal %sp@+,%a0
107c: dffc 0000 000c         addal #12,%sp
1082: 4ed0                   jmp %a0@
1084: 225f                   moveal %sp@+,%a1
1086: 121f                   moveb %sp@+,%d1
1088: 205f                   moveal %sp@+,%a0
108a: 7000                   moveq #0,%d0
108c: 1018                   moveb %a0@+,%d0
108e: 2f09                   movel %a1,%sp@-
1090: 4a01                   tstb %d1
1092: 6704                   beqs 0x1098
1094: a054                   TRAP $A054
1096: 6002                   bras 0x109a
1098: a254                   TRAP $A254
109a: 4e75                   rts
109c: 226f 0004              moveal %sp@(4),%a1
10a0: 206f 0008              moveal %sp@(8),%a0
10a4: a96f                   TRAP $A96F
10a6: 205f                   moveal %sp@+,%a0
10a8: 504f                   addqw #8,%sp
10aa: 4ed0                   jmp %a0@
10ac: 226f 0004              moveal %sp@(4),%a1
10b0: 206f 0008              moveal %sp@(8),%a0
10b4: a96e                   TRAP $A96E
10b6: 3f40 000c              movew %d0,%sp@(12)
10ba: 205f                   moveal %sp@+,%a0
10bc: 504f                   addqw #8,%sp
10be: 4ed0                   jmp %a0@
10c0: 205f                   moveal %sp@+,%a0
10c2: 2278 02ae              moveal 0x2ae,%a1
10c6: 5049                   addqw #8,%a1
10c8: 3011                   movew %a1@,%d0
10ca: 225f                   moveal %sp@+,%a1
10cc: 4251                   clrw %a1@
10ce: 0c00 00ff              cmpib #-1,%d0
10d2: 6708                   beqs 0x10dc
10d4: e058                   rorw #8,%d0
10d6: 5200                   addqb #1,%d0
10d8: 1340 0001              moveb %d0,%a1@(1)
10dc: e048                   lsrw #8,%d0
10de: 225f                   moveal %sp@+,%a1
10e0: 3280                   movew %d0,%a1@
10e2: 4ed0                   jmp %a0@
10e4: 2078 02ae              moveal 0x2ae,%a0
10e8: d0fc 000a              addaw #10,%a0
10ec: 4ed0                   jmp %a0@
10ee: 2f7c 0000 0360         movel #864,%sp@(4)  [+0004]
10f6: 4e75                   rts
10f8: 2f7c 0000 0308         movel #776,%sp@(4)  [+0004]
1100: 4e75                   rts
1102: 2f7c 0000 0356         movel #854,%sp@(4)  [+0004]
110a: 4e75                   rts
110c: 2f7c 0000 0160         movel #352,%sp@(4)  [+0004]
1114: 4e75                   rts
1116: 2f7c 0000 014a         movel #330,%sp@(4)  [+0004]
111e: 4e75                   rts
1120: 4e56 ffce              linkw %fp,#-50
1124: 41ee ffce              lea %fp@(-50),%a0
1128: 316e 0008 0018         movew %fp@(8),%a0@(24)
112e: 317c 0001 001a         movew #1,%a0@(26)
1134: a005                   TRAP _Status
1136: 2d68 001c 000a         movel %a0@(28),%fp@(10)
113c: 4e5e                   unlk %fp
113e: 205f                   moveal %sp@+,%a0
1140: 544f                   addqw #2,%sp
1142: 4ed0                   jmp %a0@
1144: 205f                   moveal %sp@+,%a0
1146: 0838 0006 0938         btst #6,0x938
114c: 6708                   beqs 0x1156
114e: 1f7c 0001 0002         moveb #1,%sp@(2)
1154: 6004                   bras 0x115a
1156: 422f 0002              clrb %sp@(2)
115a: 101f                   moveb %sp@+,%d0
115c: 6708                   beqs 0x1166
115e: 08f8 0006 0938         bset #6,0x938
1164: 6006                   bras 0x116c
1166: 08b8 0006 0938         bclr #6,0x938
116c: 4ed0                   jmp %a0@
116e: 225f                   moveal %sp@+,%a1
1170: 101f                   moveb %sp@+,%d0
1172: 205f                   moveal %sp@+,%a0
1174: 6604                   bnes 0x117a
1176: a000                   TRAP _Open
1178: 6002                   bras 0x117c
117a: a400                   TRAP _Open(flags 400)
117c: 3e80                   movew %d0,%sp@
117e: 4ed1                   jmp %a1@
1180: 225f                   moveal %sp@+,%a1
1182: 101f                   moveb %sp@+,%d0
1184: 205f                   moveal %sp@+,%a0
1186: 6604                   bnes 0x118c
1188: a001                   TRAP _Close
118a: 6002                   bras 0x118e
118c: a401                   TRAP _Close(flags 400)
118e: 3e80                   movew %d0,%sp@
1190: 4ed1                   jmp %a1@
1192: 225f                   moveal %sp@+,%a1
1194: 101f                   moveb %sp@+,%d0
1196: 205f                   moveal %sp@+,%a0
1198: 6604                   bnes 0x119e
119a: a002                   TRAP _Read
119c: 6002                   bras 0x11a0
119e: a402                   TRAP _ReadAsync
11a0: 3e80                   movew %d0,%sp@
11a2: 4ed1                   jmp %a1@

; ===== entry JT[15] A5+154 =====
11a4: 225f                   moveal %sp@+,%a1
11a6: 101f                   moveb %sp@+,%d0
11a8: 205f                   moveal %sp@+,%a0
11aa: 6604                   bnes 0x11b0
11ac: a003                   TRAP _Write
11ae: 6002                   bras 0x11b2
11b0: a403                   TRAP _WriteAsync
11b2: 3e80                   movew %d0,%sp@
11b4: 4ed1                   jmp %a1@
11b6: 225f                   moveal %sp@+,%a1
11b8: 101f                   moveb %sp@+,%d0
11ba: 205f                   moveal %sp@+,%a0
11bc: 6604                   bnes 0x11c2
11be: a004                   TRAP _Control
11c0: 6002                   bras 0x11c4
11c2: a404                   TRAP _ControlAsync
11c4: 3e80                   movew %d0,%sp@
11c6: 4ed1                   jmp %a1@
11c8: 225f                   moveal %sp@+,%a1
11ca: 101f                   moveb %sp@+,%d0
11cc: 205f                   moveal %sp@+,%a0
11ce: 6604                   bnes 0x11d4
11d0: a005                   TRAP _Status
11d2: 6002                   bras 0x11d6
11d4: a405                   TRAP _StatusAsync
11d6: 3e80                   movew %d0,%sp@
11d8: 4ed1                   jmp %a1@
11da: 225f                   moveal %sp@+,%a1
11dc: 101f                   moveb %sp@+,%d0
11de: 205f                   moveal %sp@+,%a0
11e0: 6604                   bnes 0x11e6
11e2: a006                   TRAP _KillIO
11e4: 6002                   bras 0x11e8
11e6: a406                   TRAP _KillIOAsync
11e8: 3e80                   movew %d0,%sp@
11ea: 4ed1                   jmp %a1@
11ec: 225f                   moveal %sp@+,%a1
11ee: 101f                   moveb %sp@+,%d0
11f0: 205f                   moveal %sp@+,%a0
11f2: 6604                   bnes 0x11f8
11f4: a007                   TRAP _GetVolInfo
11f6: 6002                   bras 0x11fa
11f8: a407                   TRAP _GetVolInfo(flags 400)
11fa: 3e80                   movew %d0,%sp@
11fc: 4ed1                   jmp %a1@
11fe: 225f                   moveal %sp@+,%a1
1200: 101f                   moveb %sp@+,%d0
1202: 205f                   moveal %sp@+,%a0
1204: 6604                   bnes 0x120a
1206: a014                   TRAP _GetVol
1208: 6002                   bras 0x120c
120a: a414                   TRAP _GetVol(flags 400)
120c: 3e80                   movew %d0,%sp@
120e: 4ed1                   jmp %a1@
1210: 225f                   moveal %sp@+,%a1
1212: 101f                   moveb %sp@+,%d0
1214: 205f                   moveal %sp@+,%a0
1216: 6604                   bnes 0x121c
1218: a015                   TRAP _SetVol
121a: 6002                   bras 0x121e
121c: a415                   TRAP _SetVol(flags 400)
121e: 3e80                   movew %d0,%sp@
1220: 4ed1                   jmp %a1@
1222: 225f                   moveal %sp@+,%a1
1224: 101f                   moveb %sp@+,%d0
1226: 205f                   moveal %sp@+,%a0
1228: 6604                   bnes 0x122e
122a: a013                   TRAP _FlushVol
122c: 6002                   bras 0x1230
122e: a413                   TRAP _FlushVol(flags 400)
1230: 3e80                   movew %d0,%sp@
1232: 4ed1                   jmp %a1@
1234: 225f                   moveal %sp@+,%a1
1236: 101f                   moveb %sp@+,%d0
1238: 205f                   moveal %sp@+,%a0
123a: 6604                   bnes 0x1240
123c: a008                   TRAP _Create
123e: 6002                   bras 0x1242
1240: a408                   TRAP _Create(flags 400)
1242: 3e80                   movew %d0,%sp@
1244: 4ed1                   jmp %a1@
1246: 225f                   moveal %sp@+,%a1
1248: 101f                   moveb %sp@+,%d0
124a: 205f                   moveal %sp@+,%a0
124c: 6604                   bnes 0x1252
124e: a009                   TRAP _Delete
1250: 6002                   bras 0x1254
1252: a409                   TRAP _Delete(flags 400)
1254: 3e80                   movew %d0,%sp@
1256: 4ed1                   jmp %a1@
1258: 225f                   moveal %sp@+,%a1
125a: 101f                   moveb %sp@+,%d0
125c: 205f                   moveal %sp@+,%a0
125e: 6604                   bnes 0x1264
1260: a00a                   TRAP _OpenRF
1262: 6002                   bras 0x1266
1264: a40a                   TRAP _OpenRF(flags 400)
1266: 3e80                   movew %d0,%sp@
1268: 4ed1                   jmp %a1@
126a: 225f                   moveal %sp@+,%a1
126c: 101f                   moveb %sp@+,%d0
126e: 205f                   moveal %sp@+,%a0
1270: 6604                   bnes 0x1276
1272: a00b                   TRAP _Rename
1274: 6002                   bras 0x1278
1276: a40b                   TRAP _Rename(flags 400)
1278: 3e80                   movew %d0,%sp@
127a: 4ed1                   jmp %a1@
127c: 225f                   moveal %sp@+,%a1
127e: 101f                   moveb %sp@+,%d0
1280: 205f                   moveal %sp@+,%a0
1282: 6604                   bnes 0x1288
1284: a00c                   TRAP _GetFileInfo
1286: 6002                   bras 0x128a
1288: a40c                   TRAP _GetFileInfo(flags 400)
128a: 3e80                   movew %d0,%sp@
128c: 4ed1                   jmp %a1@
128e: 225f                   moveal %sp@+,%a1
1290: 101f                   moveb %sp@+,%d0
1292: 205f                   moveal %sp@+,%a0
1294: 6604                   bnes 0x129a
1296: a00d                   TRAP _SetFileInfo
1298: 6002                   bras 0x129c
129a: a40d                   TRAP _SetFileInfo(flags 400)
129c: 3e80                   movew %d0,%sp@
129e: 4ed1                   jmp %a1@
12a0: 225f                   moveal %sp@+,%a1
12a2: 101f                   moveb %sp@+,%d0
12a4: 205f                   moveal %sp@+,%a0
12a6: 6604                   bnes 0x12ac
12a8: a041                   TRAP _SetFilLock
12aa: 6002                   bras 0x12ae
12ac: a441                   TRAP _SetFilLock(flags 400)
12ae: 3e80                   movew %d0,%sp@
12b0: 4ed1                   jmp %a1@
12b2: 225f                   moveal %sp@+,%a1
12b4: 101f                   moveb %sp@+,%d0
12b6: 205f                   moveal %sp@+,%a0
12b8: 6604                   bnes 0x12be
12ba: a042                   TRAP _RstFilLock
12bc: 6002                   bras 0x12c0
12be: a442                   TRAP _RstFilLock(flags 400)
12c0: 3e80                   movew %d0,%sp@
12c2: 4ed1                   jmp %a1@
12c4: 225f                   moveal %sp@+,%a1
12c6: 101f                   moveb %sp@+,%d0
12c8: 205f                   moveal %sp@+,%a0
12ca: 6604                   bnes 0x12d0
12cc: a043                   TRAP _SetFilType
12ce: 6002                   bras 0x12d2
12d0: a443                   TRAP _SetFilType(flags 400)
12d2: 3e80                   movew %d0,%sp@
12d4: 4ed1                   jmp %a1@
12d6: 225f                   moveal %sp@+,%a1
12d8: 101f                   moveb %sp@+,%d0
12da: 205f                   moveal %sp@+,%a0
12dc: 6604                   bnes 0x12e2
12de: a010                   TRAP _Allocate
12e0: 6002                   bras 0x12e4
12e2: a410                   TRAP _Allocate(flags 400)
12e4: 3e80                   movew %d0,%sp@
12e6: 4ed1                   jmp %a1@
12e8: 225f                   moveal %sp@+,%a1
12ea: 101f                   moveb %sp@+,%d0
12ec: 205f                   moveal %sp@+,%a0
12ee: 6604                   bnes 0x12f4
12f0: a011                   TRAP _GetEOF
12f2: 6002                   bras 0x12f6
12f4: a411                   TRAP _GetEOF(flags 400)
12f6: 3e80                   movew %d0,%sp@
12f8: 4ed1                   jmp %a1@
12fa: 225f                   moveal %sp@+,%a1
12fc: 101f                   moveb %sp@+,%d0
12fe: 205f                   moveal %sp@+,%a0
1300: 6604                   bnes 0x1306
1302: a012                   TRAP _SetEOF
1304: 6002                   bras 0x1308
1306: a412                   TRAP _SetEOF(flags 400)
1308: 3e80                   movew %d0,%sp@
130a: 4ed1                   jmp %a1@
130c: 225f                   moveal %sp@+,%a1
130e: 101f                   moveb %sp@+,%d0
1310: 205f                   moveal %sp@+,%a0
1312: 6604                   bnes 0x1318
1314: a018                   TRAP _GetFPos
1316: 6002                   bras 0x131a
1318: a418                   TRAP _GetFPos(flags 400)
131a: 3e80                   movew %d0,%sp@
131c: 4ed1                   jmp %a1@
131e: 225f                   moveal %sp@+,%a1
1320: 101f                   moveb %sp@+,%d0
1322: 205f                   moveal %sp@+,%a0
1324: 6604                   bnes 0x132a
1326: a044                   TRAP _SetFPos
1328: 6002                   bras 0x132c
132a: a444                   TRAP _SetFPos(flags 400)
132c: 3e80                   movew %d0,%sp@
132e: 4ed1                   jmp %a1@
1330: 225f                   moveal %sp@+,%a1
1332: 101f                   moveb %sp@+,%d0
1334: 205f                   moveal %sp@+,%a0
1336: 6604                   bnes 0x133c
1338: a045                   TRAP _FlushFile
133a: 6002                   bras 0x133e
133c: a445                   TRAP _FlushFile(flags 400)
133e: 3e80                   movew %d0,%sp@
1340: 4ed1                   jmp %a1@
1342: 225f                   moveal %sp@+,%a1
1344: 205f                   moveal %sp@+,%a0
1346: a00f                   TRAP _MountVol
1348: 3e80                   movew %d0,%sp@
134a: 4ed1                   jmp %a1@
134c: 225f                   moveal %sp@+,%a1
134e: 205f                   moveal %sp@+,%a0
1350: a00e                   TRAP _UnmountVol
1352: 3e80                   movew %d0,%sp@
1354: 4ed1                   jmp %a1@
1356: 225f                   moveal %sp@+,%a1
1358: 205f                   moveal %sp@+,%a0
135a: a017                   TRAP _Eject
135c: 3e80                   movew %d0,%sp@
135e: 4ed1                   jmp %a1@
1360: 225f                   moveal %sp@+,%a1
1362: 205f                   moveal %sp@+,%a0
1364: a035                   TRAP _OffLine
1366: 3e80                   movew %d0,%sp@
1368: 4ed1                   jmp %a1@
136a: 225f                   moveal %sp@+,%a1
136c: 205f                   moveal %sp@+,%a0
136e: 301f                   movew %sp@+,%d0
1370: 4840                   swap %d0
1372: 301f                   movew %sp@+,%d0
1374: a04e                   TRAP _AddDrive
1376: 4ed1                   jmp %a1@

; ===== entry JT[16] A5+162 =====
1378: 4e56 ffce              linkw %fp,#-50
137c: 41ee ffce              lea %fp@(-50),%a0
1380: 216e 000e 0012         movel %fp@(14),%a0@(18)
1386: 316e 000c 0016         movew %fp@(12),%a0@(22)
138c: 4228 001a              clrb %a0@(26)
1390: 4228 001b              clrb %a0@(27)
1394: 42a8 001c              clrl %a0@(28)
1398: a000                   TRAP _Open
139a: 226e 0008              moveal %fp@(8),%a1
139e: 32a8 0018              movew %a0@(24),%a1@
13a2: 3d40 0012              movew %d0,%fp@(18)
13a6: 4e5e                   unlk %fp
13a8: 205f                   moveal %sp@+,%a0
13aa: dffc 0000 000a         addal #10,%sp
13b0: 4ed0                   jmp %a0@

; ===== entry JT[17] A5+170 =====
13b2: 4e56 ffce              linkw %fp,#-50
13b6: 41ee ffce              lea %fp@(-50),%a0
13ba: 316e 0008 0018         movew %fp@(8),%a0@(24)
13c0: a001                   TRAP _Close
13c2: 3d40 000a              movew %d0,%fp@(10)
13c6: 4e5e                   unlk %fp
13c8: 205f                   moveal %sp@+,%a0
13ca: 548f                   addql #2,%sp
13cc: 4ed0                   jmp %a0@

; ===== entry JT[18] A5+178 =====
13ce: 51c1                   sf %d1
13d0: 6002                   bras 0x13d4

; ===== entry JT[19] A5+186 =====
13d2: 50c1                   st %d1
13d4: 4e56 ffce              linkw %fp,#-50
13d8: 41ee ffce              lea %fp@(-50),%a0
13dc: 216e 0008 0020         movel %fp@(8),%a0@(32)
13e2: 316e 0010 0018         movew %fp@(16),%a0@(24)
13e8: 226e 000c              moveal %fp@(12),%a1
13ec: 2151 0024              movel %a1@,%a0@(36)
13f0: 4268 002c              clrw %a0@(44)
13f4: 42a8 002e              clrl %a0@(46)
13f8: 4a01                   tstb %d1
13fa: 6604                   bnes 0x1400
13fc: a002                   TRAP _Read
13fe: 6002                   bras 0x1402
1400: a003                   TRAP _Write
1402: 3d40 0012              movew %d0,%fp@(18)
1406: 226e 000c              moveal %fp@(12),%a1
140a: 22a8 0028              movel %a0@(40),%a1@
140e: 4e5e                   unlk %fp
1410: 225f                   moveal %sp@+,%a1
1412: dffc 0000 000a         addal #10,%sp
1418: 4ed1                   jmp %a1@
141a: 4e56 ffce              linkw %fp,#-50
141e: 41ee ffce              lea %fp@(-50),%a0
1422: 316e 000e 0018         movew %fp@(14),%a0@(24)
1428: 316e 000c 001a         movew %fp@(12),%a0@(26)
142e: 4aae 0008              tstl %fp@(8)
1432: 6710                   beqs 0x1444
1434: 43e8 001c              lea %a0@(28),%a1
1438: 206e 0008              moveal %fp@(8),%a0
143c: 7016                   moveq #22,%d0
143e: a02e                   TRAP _BlockMove
1440: 41ee ffce              lea %fp@(-50),%a0
1444: a004                   TRAP _Control
1446: 3d40 0010              movew %d0,%fp@(16)
144a: 4e5e                   unlk %fp
144c: 225f                   moveal %sp@+,%a1
144e: 508f                   addql #8,%sp
1450: 4ed1                   jmp %a1@
1452: 4e56 ffce              linkw %fp,#-50
1456: 41ee ffce              lea %fp@(-50),%a0
145a: 316e 000e 0018         movew %fp@(14),%a0@(24)
1460: 316e 000c 001a         movew %fp@(12),%a0@(26)
1466: a005                   TRAP _Status
1468: 3d40 0010              movew %d0,%fp@(16)
146c: 41ee ffea              lea %fp@(-22),%a0
1470: 226e 0008              moveal %fp@(8),%a1
1474: 7016                   moveq #22,%d0
1476: a02e                   TRAP _BlockMove
1478: 4e5e                   unlk %fp
147a: 225f                   moveal %sp@+,%a1
147c: 508f                   addql #8,%sp
147e: 4ed1                   jmp %a1@
1480: 4e56 ffe0              linkw %fp,#-32
1484: 41ee ffe0              lea %fp@(-32),%a0
1488: 316e 0008 0018         movew %fp@(8),%a0@(24)
148e: a006                   TRAP _KillIO
1490: 3d40 000a              movew %d0,%fp@(10)
1494: 4e5e                   unlk %fp
1496: 225f                   moveal %sp@+,%a1
1498: 548f                   addql #2,%sp
149a: 4ed1                   jmp %a1@

; ===== entry JT[20] A5+194 =====
149c: 4e56 ffc0              linkw %fp,#-64
14a0: 41ee ffc0              lea %fp@(-64),%a0
14a4: 216e 0010 0012         movel %fp@(16),%a0@(18)
14aa: 316e 0014 0016         movew %fp@(20),%a0@(22)
14b0: 4268 001c              clrw %a0@(28)
14b4: a007                   TRAP _GetVolInfo
14b6: 3d40 0016              movew %d0,%fp@(22)
14ba: 226e 000c              moveal %fp@(12),%a1
14be: 32a8 0016              movew %a0@(22),%a1@
14c2: 2028 0030              movel %a0@(48),%d0
14c6: e080                   asrl #8,%d0
14c8: e280                   asrl #1,%d0
14ca: c0e8 003e              muluw %a0@(62),%d0
14ce: e380                   asll #1,%d0
14d0: e180                   asll #8,%d0
14d2: 226e 0008              moveal %fp@(8),%a1
14d6: 2280                   movel %d0,%a1@
14d8: 4e5e                   unlk %fp
14da: 225f                   moveal %sp@+,%a1
14dc: dffc 0000 000e         addal #14,%sp
14e2: 4ed1                   jmp %a1@
14e4: 4e56 ffb0              linkw %fp,#-80
14e8: 41ee ffb0              lea %fp@(-80),%a0
14ec: 216e 000e 0012         movel %fp@(14),%a0@(18)
14f2: 316e 000c 0016         movew %fp@(12),%a0@(22)
14f8: 4228 001a              clrb %a0@(26)
14fc: 4268 001c              clrw %a0@(28)
1500: a00c                   TRAP _GetFileInfo
1502: 3d40 0012              movew %d0,%fp@(18)
1506: 41e8 0020              lea %a0@(32),%a0
150a: 226e 0008              moveal %fp@(8),%a1
150e: 7010                   moveq #16,%d0
1510: a02e                   TRAP _BlockMove
1512: 4e5e                   unlk %fp
1514: 225f                   moveal %sp@+,%a1
1516: dffc 0000 000a         addal #10,%sp
151c: 4ed1                   jmp %a1@

; ===== entry JT[21] A5+202 =====
151e: 4e56 ffc0              linkw %fp,#-64
1522: 41ee ffc0              lea %fp@(-64),%a0
1526: 216e 000c 0012         movel %fp@(12),%a0@(18)
152c: a014                   TRAP _GetVol
152e: 3d40 0010              movew %d0,%fp@(16)
1532: 226e 0008              moveal %fp@(8),%a1
1536: 32a8 0016              movew %a0@(22),%a1@
153a: 4e5e                   unlk %fp
153c: 225f                   moveal %sp@+,%a1
153e: 508f                   addql #8,%sp
1540: 4ed1                   jmp %a1@

; ===== entry JT[22] A5+210 =====
1542: 4e56 ffc0              linkw %fp,#-64
1546: 41ee ffc0              lea %fp@(-64),%a0
154a: 216e 000a 0012         movel %fp@(10),%a0@(18)
1550: 316e 0008 0016         movew %fp@(8),%a0@(22)
1556: a015                   TRAP _SetVol
1558: 3d40 000e              movew %d0,%fp@(14)
155c: 4e5e                   unlk %fp
155e: 225f                   moveal %sp@+,%a1
1560: 5c8f                   addql #6,%sp
1562: 4ed1                   jmp %a1@
1564: 4e56 ffc0              linkw %fp,#-64
1568: 41ee ffc0              lea %fp@(-64),%a0
156c: 316e 0008 0016         movew %fp@(8),%a0@(22)
1572: 216e 000a 0012         movel %fp@(10),%a0@(18)
1578: a00e                   TRAP _UnmountVol
157a: 3d40 000e              movew %d0,%fp@(14)
157e: 4e5e                   unlk %fp
1580: 225f                   moveal %sp@+,%a1
1582: 5c8f                   addql #6,%sp
1584: 4ed1                   jmp %a1@
1586: 4e56 ffc0              linkw %fp,#-64
158a: 41ee ffc0              lea %fp@(-64),%a0
158e: 316e 0008 0016         movew %fp@(8),%a0@(22)
1594: 216e 000a 0012         movel %fp@(10),%a0@(18)
159a: a017                   TRAP _Eject
159c: 3d40 000e              movew %d0,%fp@(14)
15a0: 4e5e                   unlk %fp
15a2: 225f                   moveal %sp@+,%a1
15a4: 5c8f                   addql #6,%sp
15a6: 4ed1                   jmp %a1@
15a8: 4e56 ffc0              linkw %fp,#-64
15ac: 41ee ffc0              lea %fp@(-64),%a0
15b0: 316e 0008 0016         movew %fp@(8),%a0@(22)
15b6: 216e 000a 0012         movel %fp@(10),%a0@(18)
15bc: a013                   TRAP _FlushVol
15be: 3d40 000e              movew %d0,%fp@(14)
15c2: 4e5e                   unlk %fp
15c4: 225f                   moveal %sp@+,%a1
15c6: 5c8f                   addql #6,%sp
15c8: 4ed1                   jmp %a1@

; ===== entry JT[23] A5+218 =====
15ca: 4e56 ffb0              linkw %fp,#-80
15ce: 41ee ffb0              lea %fp@(-80),%a0
15d2: 216e 0012 0012         movel %fp@(18),%a0@(18)
15d8: 316e 0010 0016         movew %fp@(16),%a0@(22)
15de: 4228 001a              clrb %a0@(26)
15e2: a008                   TRAP _Create
15e4: 4a40                   tstw %d0
15e6: 6616                   bnes 0x15fe
15e8: 4268 001c              clrw %a0@(28)
15ec: a00c                   TRAP _GetFileInfo
15ee: 2008                   movel %a0,%d0
15f0: 43e8 0020              lea %a0@(32),%a1
15f4: 22ee 0008              movel %fp@(8),%a1@+
15f8: 22ae 000c              movel %fp@(12),%a1@
15fc: a00d                   TRAP _SetFileInfo
15fe: 3d40 0016              movew %d0,%fp@(22)
1602: 4e5e                   unlk %fp
1604: 225f                   moveal %sp@+,%a1
1606: dffc 0000 000e         addal #14,%sp
160c: 4ed1                   jmp %a1@

; ===== entry JT[24] A5+226 =====
160e: 4e56 ffce              linkw %fp,#-50
1612: 41ee ffce              lea %fp@(-50),%a0
1616: 216e 000a 0012         movel %fp@(10),%a0@(18)
161c: 316e 0008 0016         movew %fp@(8),%a0@(22)
1622: 4228 001a              clrb %a0@(26)
1626: a009                   TRAP _Delete
1628: 3d40 000e              movew %d0,%fp@(14)
162c: 4e5e                   unlk %fp
162e: 225f                   moveal %sp@+,%a1
1630: 5c8f                   addql #6,%sp
1632: 4ed1                   jmp %a1@
1634: 4e56 ffce              linkw %fp,#-50
1638: 41ee ffce              lea %fp@(-50),%a0
163c: 216e 000e 0012         movel %fp@(14),%a0@(18)
1642: 316e 000c 0016         movew %fp@(12),%a0@(22)
1648: 4228 001a              clrb %a0@(26)
164c: 4228 001b              clrb %a0@(27)
1650: 42a8 001c              clrl %a0@(28)
1654: a00a                   TRAP _OpenRF
1656: 3d40 0012              movew %d0,%fp@(18)
165a: 226e 0008              moveal %fp@(8),%a1
165e: 32a8 0018              movew %a0@(24),%a1@
1662: 4e5e                   unlk %fp
1664: 225f                   moveal %sp@+,%a1
1666: dffc 0000 000a         addal #10,%sp
166c: 4ed1                   jmp %a1@
166e: 4e56 ffce              linkw %fp,#-50
1672: 41ee ffce              lea %fp@(-50),%a0
1676: 216e 000e 0012         movel %fp@(14),%a0@(18)
167c: 316e 000c 0016         movew %fp@(12),%a0@(22)
1682: 4228 001a              clrb %a0@(26)
1686: 216e 0008 001c         movel %fp@(8),%a0@(28)
168c: a00b                   TRAP _Rename
168e: 3d40 0012              movew %d0,%fp@(18)
1692: 4e5e                   unlk %fp
1694: 225f                   moveal %sp@+,%a1
1696: dffc 0000 000a         addal #10,%sp
169c: 4ed1                   jmp %a1@
169e: 4e56 ffb0              linkw %fp,#-80
16a2: 41ee ffb0              lea %fp@(-80),%a0
16a6: 216e 000e 0012         movel %fp@(14),%a0@(18)
16ac: 316e 000c 0016         movew %fp@(12),%a0@(22)
16b2: 4228 001a              clrb %a0@(26)
16b6: 4268 001c              clrw %a0@(28)
16ba: a00c                   TRAP _GetFileInfo
16bc: 43e8 0020              lea %a0@(32),%a1
16c0: 206e 0008              moveal %fp@(8),%a0
16c4: 7010                   moveq #16,%d0
16c6: a02e                   TRAP _BlockMove
16c8: 41ee ffb0              lea %fp@(-80),%a0
16cc: a00d                   TRAP _SetFileInfo
16ce: 3d40 0012              movew %d0,%fp@(18)
16d2: 4e5e                   unlk %fp
16d4: 225f                   moveal %sp@+,%a1
16d6: dffc 0000 000a         addal #10,%sp
16dc: 4ed1                   jmp %a1@
16de: 4e56 ffce              linkw %fp,#-50
16e2: 41ee ffce              lea %fp@(-50),%a0
16e6: 216e 000a 0012         movel %fp@(10),%a0@(18)
16ec: 316e 0008 0016         movew %fp@(8),%a0@(22)
16f2: 4228 001a              clrb %a0@(26)
16f6: a041                   TRAP _SetFilLock
16f8: 3d40 000e              movew %d0,%fp@(14)
16fc: 4e5e                   unlk %fp
16fe: 225f                   moveal %sp@+,%a1
1700: 5c8f                   addql #6,%sp
1702: 4ed1                   jmp %a1@
1704: 4e56 ffce              linkw %fp,#-50
1708: 41ee ffce              lea %fp@(-50),%a0
170c: 216e 000a 0012         movel %fp@(10),%a0@(18)
1712: 316e 0008 0016         movew %fp@(8),%a0@(22)
1718: 4228 001a              clrb %a0@(26)
171c: a042                   TRAP _RstFilLock
171e: 3d40 000e              movew %d0,%fp@(14)
1722: 4e5e                   unlk %fp
1724: 225f                   moveal %sp@+,%a1
1726: 5c8f                   addql #6,%sp
1728: 4ed1                   jmp %a1@
172a: 4e56 ffce              linkw %fp,#-50
172e: 41ee ffce              lea %fp@(-50),%a0
1732: 226e 0008              moveal %fp@(8),%a1
1736: 2151 0024              movel %a1@,%a0@(36)
173a: 316e 000c 0018         movew %fp@(12),%a0@(24)
1740: a010                   TRAP _Allocate
1742: 3d40 000e              movew %d0,%fp@(14)
1746: 22a8 0028              movel %a0@(40),%a1@
174a: 4e5e                   unlk %fp
174c: 225f                   moveal %sp@+,%a1
174e: 5c8f                   addql #6,%sp
1750: 4ed1                   jmp %a1@
1752: 4e56 ffce              linkw %fp,#-50
1756: 41ee ffce              lea %fp@(-50),%a0
175a: 316e 000c 0018         movew %fp@(12),%a0@(24)
1760: a011                   TRAP _GetEOF
1762: 3d40 000e              movew %d0,%fp@(14)
1766: 226e 0008              moveal %fp@(8),%a1
176a: 22a8 001c              movel %a0@(28),%a1@
176e: 4e5e                   unlk %fp
1770: 225f                   moveal %sp@+,%a1
1772: 5c8f                   addql #6,%sp
1774: 4ed1                   jmp %a1@
1776: 4e56 ffce              linkw %fp,#-50
177a: 41ee ffce              lea %fp@(-50),%a0
177e: 316e 000c 0018         movew %fp@(12),%a0@(24)
1784: 216e 0008 001c         movel %fp@(8),%a0@(28)
178a: a012                   TRAP _SetEOF
178c: 3d40 000e              movew %d0,%fp@(14)
1790: 4e5e                   unlk %fp
1792: 225f                   moveal %sp@+,%a1
1794: 5c8f                   addql #6,%sp
1796: 4ed1                   jmp %a1@
1798: 4e56 ffce              linkw %fp,#-50
179c: 41ee ffce              lea %fp@(-50),%a0
17a0: 316e 000c 0018         movew %fp@(12),%a0@(24)
17a6: a018                   TRAP _GetFPos
17a8: 3d40 000e              movew %d0,%fp@(14)
17ac: 226e 0008              moveal %fp@(8),%a1
17b0: 22a8 002e              movel %a0@(46),%a1@
17b4: 4e5e                   unlk %fp
17b6: 225f                   moveal %sp@+,%a1
17b8: 5c8f                   addql #6,%sp
17ba: 4ed1                   jmp %a1@

; ===== entry JT[25] A5+234 =====
17bc: 4e56 ffce              linkw %fp,#-50
17c0: 41ee ffce              lea %fp@(-50),%a0
17c4: 316e 000e 0018         movew %fp@(14),%a0@(24)
17ca: 316e 000c 002c         movew %fp@(12),%a0@(44)
17d0: 216e 0008 002e         movel %fp@(8),%a0@(46)
17d6: a044                   TRAP _SetFPos
17d8: 3d40 0010              movew %d0,%fp@(16)
17dc: 4e5e                   unlk %fp
17de: 225f                   moveal %sp@+,%a1
17e0: 508f                   addql #8,%sp
17e2: 4ed1                   jmp %a1@
17e4: 225f                   moveal %sp@+,%a1
17e6: 7200                   moveq #0,%d1
17e8: 322f 0004              movew %sp@(4),%d1
17ec: 2001                   movel %d1,%d0
17ee: 2078 034e              moveal 0x34e,%a0
17f2: b050                   cmpw %a0@,%d0
17f4: 640c                   bccs 0x1802
17f6: 2070 0014              moveal %a0@(14,%d0:w),%a0
17fa: 3028 004e              movew %a0@(78),%d0
17fe: 7200                   moveq #0,%d1
1800: 6006                   bras 0x1808
1802: 7000                   moveq #0,%d0
1804: 323c ffcd              movew #-51,%d1
1808: 2057                   moveal %sp@,%a0
180a: 3080                   movew %d0,%a0@
180c: 5c4f                   addqw #6,%sp
180e: 3e81                   movew %d1,%sp@
1810: 4ed1                   jmp %a1@
1812: 225f                   moveal %sp@+,%a1
1814: 101f                   moveb %sp@+,%d0
1816: 205f                   moveal %sp@+,%a0
1818: 6606                   bnes 0x1820
181a: 7001                   moveq #1,%d0
181c: a260                   TRAP _HFSDispatch
181e: 6004                   bras 0x1824
1820: 7001                   moveq #1,%d0
1822: a660                   TRAP _FSDispatch(flags 600)
1824: 3e80                   movew %d0,%sp@
1826: 4ed1                   jmp %a1@
1828: 225f                   moveal %sp@+,%a1
182a: 101f                   moveb %sp@+,%d0
182c: 205f                   moveal %sp@+,%a0
182e: 6606                   bnes 0x1836
1830: 7002                   moveq #2,%d0
1832: a260                   TRAP _HFSDispatch
1834: 6004                   bras 0x183a
1836: 7002                   moveq #2,%d0
1838: a660                   TRAP _FSDispatch(flags 600)
183a: 3e80                   movew %d0,%sp@
183c: 4ed1                   jmp %a1@
183e: 225f                   moveal %sp@+,%a1
1840: 101f                   moveb %sp@+,%d0
1842: 205f                   moveal %sp@+,%a0
1844: 6604                   bnes 0x184a
1846: a215                   TRAP _SetVol(flags 200)
1848: 6002                   bras 0x184c
184a: a615                   TRAP _SetVol(flags 600)
184c: 3e80                   movew %d0,%sp@
184e: 4ed1                   jmp %a1@
1850: 225f                   moveal %sp@+,%a1
1852: 101f                   moveb %sp@+,%d0
1854: 205f                   moveal %sp@+,%a0
1856: 6604                   bnes 0x185c
1858: a214                   TRAP _GetVol(flags 200)
185a: 6002                   bras 0x185e
185c: a614                   TRAP _GetVol(flags 600)
185e: 3e80                   movew %d0,%sp@
1860: 4ed1                   jmp %a1@
1862: 225f                   moveal %sp@+,%a1
1864: 101f                   moveb %sp@+,%d0
1866: 205f                   moveal %sp@+,%a0
1868: 6606                   bnes 0x1870
186a: 7005                   moveq #5,%d0
186c: a260                   TRAP _HFSDispatch
186e: 6004                   bras 0x1874
1870: 7005                   moveq #5,%d0
1872: a660                   TRAP _FSDispatch(flags 600)
1874: 3e80                   movew %d0,%sp@
1876: 4ed1                   jmp %a1@
1878: 225f                   moveal %sp@+,%a1
187a: 101f                   moveb %sp@+,%d0
187c: 205f                   moveal %sp@+,%a0
187e: 6606                   bnes 0x1886
1880: 7006                   moveq #6,%d0
1882: a260                   TRAP _HFSDispatch
1884: 6004                   bras 0x188a
1886: 7006                   moveq #6,%d0
1888: a660                   TRAP _FSDispatch(flags 600)
188a: 3e80                   movew %d0,%sp@
188c: 4ed1                   jmp %a1@
188e: 225f                   moveal %sp@+,%a1
1890: 101f                   moveb %sp@+,%d0
1892: 205f                   moveal %sp@+,%a0
1894: 6606                   bnes 0x189c
1896: 7007                   moveq #7,%d0
1898: a260                   TRAP _HFSDispatch
189a: 6004                   bras 0x18a0
189c: 7007                   moveq #7,%d0
189e: a660                   TRAP _FSDispatch(flags 600)
18a0: 3e80                   movew %d0,%sp@
18a2: 4ed1                   jmp %a1@
18a4: 225f                   moveal %sp@+,%a1
18a6: 101f                   moveb %sp@+,%d0
18a8: 205f                   moveal %sp@+,%a0
18aa: 6606                   bnes 0x18b2
18ac: 7008                   moveq #8,%d0
18ae: a260                   TRAP _HFSDispatch
18b0: 6004                   bras 0x18b6
18b2: 7008                   moveq #8,%d0
18b4: a660                   TRAP _FSDispatch(flags 600)
18b6: 3e80                   movew %d0,%sp@
18b8: 4ed1                   jmp %a1@
18ba: 206f 0006              moveal %sp@(6),%a0
18be: 4228 001a              clrb %a0@(26)
18c2: 225f                   moveal %sp@+,%a1
18c4: 101f                   moveb %sp@+,%d0
18c6: 205f                   moveal %sp@+,%a0
18c8: 6606                   bnes 0x18d0
18ca: 7009                   moveq #9,%d0
18cc: a260                   TRAP _HFSDispatch
18ce: 6004                   bras 0x18d4
18d0: 7009                   moveq #9,%d0
18d2: a660                   TRAP _FSDispatch(flags 600)
18d4: 3e80                   movew %d0,%sp@
18d6: 4ed1                   jmp %a1@
18d8: 225f                   moveal %sp@+,%a1
18da: 101f                   moveb %sp@+,%d0
18dc: 205f                   moveal %sp@+,%a0
18de: 6606                   bnes 0x18e6
18e0: 700a                   moveq #10,%d0
18e2: a260                   TRAP _HFSDispatch
18e4: 6004                   bras 0x18ea
18e6: 700a                   moveq #10,%d0
18e8: a660                   TRAP _FSDispatch(flags 600)
18ea: 3e80                   movew %d0,%sp@
18ec: 4ed1                   jmp %a1@
18ee: 225f                   moveal %sp@+,%a1
18f0: 101f                   moveb %sp@+,%d0
18f2: 205f                   moveal %sp@+,%a0
18f4: 6604                   bnes 0x18fa
18f6: a210                   TRAP _Allocate(flags 200)
18f8: 6002                   bras 0x18fc
18fa: a610                   TRAP _Allocate(flags 600)
18fc: 3e80                   movew %d0,%sp@
18fe: 4ed1                   jmp %a1@
1900: 225f                   moveal %sp@+,%a1
1902: 101f                   moveb %sp@+,%d0
1904: 205f                   moveal %sp@+,%a0
1906: 6606                   bnes 0x190e
1908: 7010                   moveq #16,%d0
190a: a260                   TRAP _HFSDispatch
190c: 6004                   bras 0x1912
190e: 7010                   moveq #16,%d0
1910: a660                   TRAP _FSDispatch(flags 600)
1912: 3e80                   movew %d0,%sp@
1914: 4ed1                   jmp %a1@
1916: 225f                   moveal %sp@+,%a1
1918: 101f                   moveb %sp@+,%d0
191a: 205f                   moveal %sp@+,%a0
191c: 6606                   bnes 0x1924
191e: 7011                   moveq #17,%d0
1920: a260                   TRAP _HFSDispatch
1922: 6004                   bras 0x1928
1924: 7011                   moveq #17,%d0
1926: a660                   TRAP _FSDispatch(flags 600)
1928: 3e80                   movew %d0,%sp@
192a: 4ed1                   jmp %a1@
192c: 225f                   moveal %sp@+,%a1
192e: 101f                   moveb %sp@+,%d0
1930: 205f                   moveal %sp@+,%a0
1932: 6606                   bnes 0x193a
1934: 700b                   moveq #11,%d0
1936: a260                   TRAP _HFSDispatch
1938: 6004                   bras 0x193e
193a: 700b                   moveq #11,%d0
193c: a660                   TRAP _FSDispatch(flags 600)
193e: 3e80                   movew %d0,%sp@
1940: 4ed1                   jmp %a1@
1942: 225f                   moveal %sp@+,%a1
1944: 101f                   moveb %sp@+,%d0
1946: 205f                   moveal %sp@+,%a0
1948: 6604                   bnes 0x194e
194a: a207                   TRAP _HGetVInfo
194c: 6002                   bras 0x1950
194e: a607                   TRAP _GetVolInfo(flags 600)
1950: 3e80                   movew %d0,%sp@
1952: 4ed1                   jmp %a1@
1954: 225f                   moveal %sp@+,%a1
1956: 101f                   moveb %sp@+,%d0
1958: 205f                   moveal %sp@+,%a0
195a: 6604                   bnes 0x1960
195c: a200                   TRAP _HOpen
195e: 6002                   bras 0x1962
1960: a600                   TRAP _Open(flags 600)
1962: 3e80                   movew %d0,%sp@
1964: 4ed1                   jmp %a1@
1966: 225f                   moveal %sp@+,%a1
1968: 101f                   moveb %sp@+,%d0
196a: 205f                   moveal %sp@+,%a0
196c: 6604                   bnes 0x1972
196e: a20a                   TRAP _OpenRF(flags 200)
1970: 6002                   bras 0x1974
1972: a60a                   TRAP _OpenRF(flags 600)
1974: 3e80                   movew %d0,%sp@
1976: 4ed1                   jmp %a1@
1978: 225f                   moveal %sp@+,%a1
197a: 101f                   moveb %sp@+,%d0
197c: 205f                   moveal %sp@+,%a0
197e: 6604                   bnes 0x1984
1980: a208                   TRAP _HCreate
1982: 6002                   bras 0x1986
1984: a608                   TRAP _Create(flags 600)
1986: 3e80                   movew %d0,%sp@
1988: 4ed1                   jmp %a1@
198a: 225f                   moveal %sp@+,%a1
198c: 101f                   moveb %sp@+,%d0
198e: 205f                   moveal %sp@+,%a0
1990: 6604                   bnes 0x1996
1992: a209                   TRAP _Delete(flags 200)
1994: 6002                   bras 0x1998
1996: a609                   TRAP _Delete(flags 600)
1998: 3e80                   movew %d0,%sp@
199a: 4ed1                   jmp %a1@
199c: 225f                   moveal %sp@+,%a1
199e: 101f                   moveb %sp@+,%d0
19a0: 205f                   moveal %sp@+,%a0
19a2: 6604                   bnes 0x19a8
19a4: a20b                   TRAP _Rename(flags 200)
19a6: 6002                   bras 0x19aa
19a8: a60b                   TRAP _Rename(flags 600)
19aa: 3e80                   movew %d0,%sp@
19ac: 4ed1                   jmp %a1@
19ae: 225f                   moveal %sp@+,%a1
19b0: 101f                   moveb %sp@+,%d0
19b2: 205f                   moveal %sp@+,%a0
19b4: 6604                   bnes 0x19ba
19b6: a242                   TRAP _RstFilLock(flags 200)
19b8: 6002                   bras 0x19bc
19ba: a642                   TRAP _RstFilLock(flags 600)
19bc: 3e80                   movew %d0,%sp@
19be: 4ed1                   jmp %a1@
19c0: 225f                   moveal %sp@+,%a1
19c2: 101f                   moveb %sp@+,%d0
19c4: 205f                   moveal %sp@+,%a0
19c6: 6604                   bnes 0x19cc
19c8: a241                   TRAP _SetFilLock(flags 200)
19ca: 6002                   bras 0x19ce
19cc: a641                   TRAP _SetFilLock(flags 600)
19ce: 3e80                   movew %d0,%sp@
19d0: 4ed1                   jmp %a1@
19d2: 225f                   moveal %sp@+,%a1
19d4: 101f                   moveb %sp@+,%d0
19d6: 205f                   moveal %sp@+,%a0
19d8: 6604                   bnes 0x19de
19da: a20c                   TRAP _HGetFileInfo
19dc: 6002                   bras 0x19e0
19de: a60c                   TRAP _GetFileInfo(flags 600)
19e0: 3e80                   movew %d0,%sp@
19e2: 4ed1                   jmp %a1@
19e4: 225f                   moveal %sp@+,%a1
19e6: 101f                   moveb %sp@+,%d0
19e8: 205f                   moveal %sp@+,%a0
19ea: 6604                   bnes 0x19f0
19ec: a20d                   TRAP _SetFileInfo(flags 200)
19ee: 6002                   bras 0x19f2
19f0: a60d                   TRAP _SetFileInfo(flags 600)
19f2: 3e80                   movew %d0,%sp@
19f4: 4ed1                   jmp %a1@
19f6: 225f                   moveal %sp@+,%a1
19f8: 101f                   moveb %sp@+,%d0
19fa: 205f                   moveal %sp@+,%a0
19fc: 6604                   bnes 0x1a02
19fe: a212                   TRAP _SetEOF(flags 200)
1a00: 6002                   bras 0x1a04
1a02: a612                   TRAP _SetEOF(flags 600)
1a04: 3e80                   movew %d0,%sp@
1a06: 4ed1                   jmp %a1@
1a08: 225f                   moveal %sp@+,%a1
1a0a: 201f                   movel %sp@+,%d0
1a0c: 305f                   moveaw %sp@+,%a0
1a0e: a02f                   TRAP _PostEvent
1a10: 3e80                   movew %d0,%sp@
1a12: 4ed1                   jmp %a1@
1a14: 221f                   movel %sp@+,%d1
1a16: 225f                   moveal %sp@+,%a1
1a18: 201f                   movel %sp@+,%d0
1a1a: 305f                   moveaw %sp@+,%a0
1a1c: 2f01                   movel %d1,%sp@-
1a1e: a12f                   TRAP _PostEvent(flags 100)
1a20: 2288                   movel %a0,%a1@
1a22: 3f40 0004              movew %d0,%sp@(4)
1a26: 4e75                   rts
1a28: 225f                   moveal %sp@+,%a1
1a2a: 205f                   moveal %sp@+,%a0
1a2c: 301f                   movew %sp@+,%d0
1a2e: a030                   TRAP _OSEventAvail
1a30: 5240                   addqw #1,%d0
1a32: 1e80                   moveb %d0,%sp@
1a34: 4ed1                   jmp %a1@
1a36: 225f                   moveal %sp@+,%a1
1a38: 205f                   moveal %sp@+,%a0
1a3a: 301f                   movew %sp@+,%d0
1a3c: a031                   TRAP _GetOSEvent
1a3e: 4a40                   tstw %d0
1a40: 6704                   beqs 0x1a46
1a42: 4217                   clrb %sp@
1a44: 6004                   bras 0x1a4a
1a46: 1ebc 0001              moveb #1,%sp@
1a4a: 4ed1                   jmp %a1@

; ===== entry JT[26] A5+242 =====
1a4c: 4a78 028e              tstw 0x28e
1a50: 6b24                   bmis 0x1a76
1a52: 205f                   moveal %sp@+,%a0
1a54: 301f                   movew %sp@+,%d0
1a56: 2f08                   movel %a0,%sp@-
1a58: 4e56 ffe0              linkw %fp,#-32
1a5c: 41ee ffe0              lea %fp@(-32),%a0
1a60: 317c fffc 0018         movew #-4,%a0@(24)
1a66: 317c 0002 001a         movew #2,%a0@(26)
1a6c: 3140 001c              movew %d0,%a0@(28)
1a70: a204                   TRAP _Control(flags 200)
1a72: 4e5e                   unlk %fp
1a74: 4e75                   rts
1a76: 205f                   moveal %sp@+,%a0
1a78: 301f                   movew %sp@+,%d0
1a7a: 2f08                   movel %a0,%sp@-
1a7c: 0c39 00ff 0040         cmpib #-1,0x400009  [+0009]
1a84: 6724                   beqs 0x1aaa
1a86: 40e7                   movew %sr,%sp@-
1a88: 007c 0300              oriw #768,%sr
1a8c: 1239 00ef fffe         moveb 0xeffffe,%d1
1a92: 0241 00f8              andiw #248,%d1
1a96: 0240 0007              andiw #7,%d0
1a9a: 11c0 0260              moveb %d0,0x260
1a9e: 8240                   orw %d0,%d1
1aa0: 13c1 00ef fffe         moveb %d1,0xeffffe
1aa6: 46df                   movew %sp@+,%sr
1aa8: 4e75                   rts
1aaa: 0240 0007              andiw #7,%d0
1aae: 11c0 0260              moveb %d0,0x260
1ab2: e348                   lslw #1,%d0
1ab4: 1239 00fc dd81         moveb 0xfcdd81,%d1
1aba: 0201 00f1              andib #-15,%d1
1abe: 8200                   orb %d0,%d1
1ac0: 13c1 00fc dd81         moveb %d1,0xfcdd81
1ac6: 4e75                   rts

; ===== entry JT[27] A5+250 =====
1ac8: 205f                   moveal %sp@+,%a0
1aca: 225f                   moveal %sp@+,%a1
1acc: 4219                   clrb %a1@+
1ace: 12b8 0260              moveb 0x260,%a1@
1ad2: 4ed0                   jmp %a0@
1ad4: 2078 0ae8              moveal 0xae8,%a0
1ad8: b0f8 0a06              cmpaw 0xa06,%a0
1adc: 661e                   bnes 0x1afc
1ade: 703a                   moveq #58,%d0
1ae0: a322                   TRAP _NewHandleClear
1ae2: 6600 00d2              bnew 0x1bb6
1ae6: a029                   TRAP _HLock
1ae8: 21c8 0ae8              movel %a0,0xae8
1aec: 2250                   moveal %a0@,%a1
1aee: 2378 033c 0034         movel 0x33c,%a1@(52)
1af4: 43fa 0102              lea %pc@(0x1bf8),%a1
1af8: 21c9 033c              movel %a1,0x33c
1afc: 2250                   moveal %a0@,%a1
1afe: 4a69 0010              tstw %a1@(16)
1b02: 6f7e                   bles 0x1b82
1b04: 222f 0004              movel %sp@(4),%d1
1b08: 6b72                   bmis 0x1b7c
1b0a: 50e9 0039              st %a1@(57)
1b0e: 3229 0032              movew %a1@(50),%d1
1b12: 2408                   movel %a0,%d2
1b14: 48e7 6000              moveml %d1-%d2,%sp@-
1b18: a9e1                   TRAP _Munger
1b1a: 4cdf 0006              moveml %sp@+,%d1-%d2
1b1e: 4a40                   tstw %d0
1b20: 6600 0094              bnew 0x1bb6
1b24: 7000                   moveq #0,%d0
1b26: 0641 000c              addiw #12,%d1
1b2a: 3001                   movew %d1,%d0
1b2c: a024                   TRAP _SetHandleSize
1b2e: 6600 0086              bnew 0x1bb6
1b32: a029                   TRAP _HLock
1b34: 21c8 0ae8              movel %a0,0xae8
1b38: 2250                   moveal %a0@,%a1
1b3a: 2078 027a              moveal 0x27a,%a0
1b3e: 2149 0008              movel %a1,%a0@(8)
1b42: 2149 000c              movel %a1,%a0@(12)
1b46: 2042                   moveal %d2,%a0
1b48: 2050                   moveal %a0@,%a0
1b4a: 1028 0038              moveb %a0@(56),%d0
1b4e: 8129 0038              orb %d0,%a1@(56)
1b52: 2042                   moveal %d2,%a0
1b54: a023                   TRAP _DisposHandle
1b56: 3341 0032              movew %d1,%a1@(50)
1b5a: 08a9 0000 0038         bclr #0,%a1@(56)
1b60: 6708                   beqs 0x1b6a
1b62: 4269 0010              clrw %a1@(16)
1b66: 4eba 009c              jsr %pc@(0x1c04)
1b6a: 51e9 0039              sf %a1@(57)
1b6e: d2c1                   addaw %d1,%a1
1b70: 700c                   moveq #12,%d0
1b72: 92c0                   subaw %d0,%a1
1b74: 41ef 0004              lea %sp@(4),%a0
1b78: a02e                   TRAP _BlockMove
1b7a: 603e                   bras 0x1bba
1b7c: 3028 0010              movew %a0@(16),%d0
1b80: 6efa                   bgts 0x1b7c
1b82: 2049                   moveal %a1,%a0
1b84: 317c 003a 0032         movew #58,%a0@(50)
1b8a: 216f 0008 0024         movel %sp@(8),%a0@(36)
1b90: 216f 000c 0020         movel %sp@(12),%a0@(32)
1b96: 317c fffc 0018         movew #-4,%a0@(24)
1b9c: 222f 0004              movel %sp@(4),%d1
1ba0: 6a04                   bpls 0x1ba6
1ba2: a003                   TRAP _Write
1ba4: 600e                   bras 0x1bb4
1ba6: 2141 001c              movel %d1,%a0@(28)
1baa: 43fa 0058              lea %pc@(0x1c04),%a1
1bae: 2149 000c              movel %a1,%a0@(12)
1bb2: a403                   TRAP _WriteAsync
1bb4: 4a40                   tstw %d0
1bb6: 6702                   beqs 0x1bba
1bb8: 6108                   bsrs 0x1bc2
1bba: 225f                   moveal %sp@+,%a1
1bbc: defc 000c              addaw #12,%sp
1bc0: 4ed1                   jmp %a1@
1bc2: 2078 0ae8              moveal 0xae8,%a0
1bc6: b0f8 0a06              cmpaw 0xa06,%a0
1bca: 6710                   beqs 0x1bdc
1bcc: 2250                   moveal %a0@,%a1
1bce: 21e9 0034 033c         movel %a1@(52),0x33c
1bd4: a023                   TRAP _DisposHandle
1bd6: 21f8 0a06 0ae8         movel 0xa06,0xae8
1bdc: 4e75                   rts
1bde: 4e56 ffe0              linkw %fp,#-32
1be2: 41ee ffe0              lea %fp@(-32),%a0
1be6: 317c fffc 0018         movew #-4,%a0@(24)
1bec: a206                   TRAP _KillIO(flags 200)
1bee: 4278 0280              clrw 0x280
1bf2: 61ce                   bsrs 0x1bc2
1bf4: 4e5e                   unlk %fp
1bf6: 4e75                   rts
1bf8: 61e4                   bsrs 0x1bde
1bfa: 2038 033c              movel 0x33c,%d0
1bfe: 6ff6                   bles 0x1bf6
1c00: 2040                   moveal %d0,%a0
1c02: 4ed0                   jmp %a0@
1c04: 48e7 e0c0              moveml %d0-%d2/%a0-%a1,%sp@-
1c08: 2078 0ae8              moveal 0xae8,%a0
1c0c: 2050                   moveal %a0@,%a0
1c0e: 4a28 0039              tstb %a0@(57)
1c12: 6706                   beqs 0x1c1a
1c14: 50e8 0038              st %a0@(56)
1c18: 6062                   bras 0x1c7c
1c1a: 3028 0032              movew %a0@(50),%d0
1c1e: 2228 001c              movel %a0@(28),%d1
1c22: 670c                   beqs 0x1c30
1c24: 2241                   moveal %d1,%a1
1c26: 48e7 8080              moveml %d0/%a0,%sp@-
1c2a: 4e91                   jsr %a1@
1c2c: 4cdf 0101              moveml %sp@+,%d0/%a0
1c30: 0c40 003a              cmpiw #58,%d0
1c34: 6746                   beqs 0x1c7c
1c36: 2248                   moveal %a0,%a1
1c38: 41e8 003a              lea %a0@(58),%a0
1c3c: 2358 001c              movel %a0@+,%a1@(28)
1c40: 2358 0024              movel %a0@+,%a1@(36)
1c44: 2358 0020              movel %a0@+,%a1@(32)
1c48: 337c fffc 0018         movew #-4,%a1@(24)
1c4e: 7246                   moveq #70,%d1
1c50: 9041                   subw %d1,%d0
1c52: 6712                   beqs 0x1c66
1c54: 3200                   movew %d0,%d1
1c56: 48c0                   extl %d0
1c58: 2248                   moveal %a0,%a1
1c5a: 92fc 000c              subaw #12,%a1
1c5e: a02e                   TRAP _BlockMove
1c60: 0641 003a              addiw #58,%d1
1c64: 6002                   bras 0x1c68
1c66: 723a                   moveq #58,%d1
1c68: 2078 0ae8              moveal 0xae8,%a0
1c6c: 2050                   moveal %a0@,%a0
1c6e: 3141 0032              movew %d1,%a0@(50)
1c72: 43fa ff90              lea %pc@(0x1c04),%a1
1c76: 2149 000c              movel %a1,%a0@(12)
1c7a: a403                   TRAP _WriteAsync
1c7c: 4cdf 0307              moveml %sp@+,%d0-%d2/%a0-%a1
1c80: 4e75                   rts
1c82: 225f                   moveal %sp@+,%a1
1c84: 50d7                   st %sp@
1c86: 2078 0ae8              moveal 0xae8,%a0
1c8a: b0f8 0a06              cmpaw 0xa06,%a0
1c8e: 6708                   beqs 0x1c98
1c90: 2050                   moveal %a0@,%a0
1c92: 4a68 0010              tstw %a0@(16)
1c96: 5fd7                   sle %sp@
1c98: 4417                   negb %sp@
1c9a: 4ed1                   jmp %a1@
1c9c: 226f 0004              moveal %sp@(4),%a1
1ca0: 4251                   clrw %a1@
1ca2: 2078 0aec              moveal 0xaec,%a0
1ca6: a025                   TRAP _GetHandleSize
1ca8: 4a80                   tstl %d0
1caa: 6f0e                   bles 0x1cba
1cac: 2050                   moveal %a0@,%a0
1cae: 226f 0008              moveal %sp@(8),%a1
1cb2: 3298                   movew %a0@+,%a1@
1cb4: 226f 0004              moveal %sp@(4),%a1
1cb8: 3290                   movew %a0@,%a1@
1cba: 205f                   moveal %sp@+,%a0
1cbc: 504f                   addqw #8,%sp
1cbe: 4ed0                   jmp %a0@
1cc0: 48e7 0030              moveml %a2-%a3,%sp@-
1cc4: 226f 000c              moveal %sp@(12),%a1
1cc8: 42a9 0002              clrl %a1@(2)
1ccc: 2078 0aec              moveal 0xaec,%a0
1cd0: a025                   TRAP _GetHandleSize
1cd2: 4a80                   tstl %d0
1cd4: 6f26                   bles 0x1cfc
1cd6: 2450                   moveal %a0@,%a2
1cd8: 544a                   addqw #2,%a2
1cda: 322f 0010              movew %sp@(16),%d1
1cde: b25a                   cmpw %a2@+,%d1
1ce0: 6e1a                   bgts 0x1cfc
1ce2: 5341                   subqw #1,%d1
1ce4: 6d16                   blts 0x1cfc
1ce6: 204a                   moveal %a2,%a0
1ce8: 7002                   moveq #2,%d0
1cea: d028 0008              addb %a0@(8),%d0
1cee: 0240 fffe              andiw #-2,%d0
1cf2: 5040                   addqw #8,%d0
1cf4: d4c0                   addaw %d0,%a2
1cf6: a02e                   TRAP _BlockMove
1cf8: 5341                   subqw #1,%d1
1cfa: 60e8                   bras 0x1ce4
1cfc: 4cdf 0c00              moveml %sp@+,%a2-%a3
1d00: 205f                   moveal %sp@+,%a0
1d02: 5c4f                   addqw #6,%sp
1d04: 4ed0                   jmp %a0@
1d06: 2078 0aec              moveal 0xaec,%a0
1d0a: a025                   TRAP _GetHandleSize
1d0c: 4a80                   tstl %d0
1d0e: 6f28                   bles 0x1d38
1d10: 2050                   moveal %a0@,%a0
1d12: 5448                   addqw #2,%a0
1d14: 322f 0004              movew %sp@(4),%d1
1d18: b258                   cmpw %a0@+,%d1
1d1a: 6e1c                   bgts 0x1d38
1d1c: 5341                   subqw #1,%d1
1d1e: 6d18                   blts 0x1d38
1d20: 6712                   beqs 0x1d34
1d22: 7002                   moveq #2,%d0
1d24: d028 0008              addb %a0@(8),%d0
1d28: 0240 fffe              andiw #-2,%d0
1d2c: 5040                   addqw #8,%d0
1d2e: d0c0                   addaw %d0,%a0
1d30: 5341                   subqw #1,%d1
1d32: 60ea                   bras 0x1d1e
1d34: 42a8 0002              clrl %a0@(2)
1d38: 205f                   moveal %sp@+,%a0
1d3a: 544f                   addqw #2,%sp
1d3c: 4ed0                   jmp %a0@
1d3e: 205f                   moveal %sp@+,%a0
1d40: 301f                   movew %sp@+,%d0
1d42: a9c9                   TRAP _SysError
1d44: a9ff                   TRAP _Debugger
1d46: a061                   TRAP _MaxBlock
1d48: 2f40 0004              movel %d0,%sp@(4)
1d4c: 4e75                   rts
1d4e: a162                   TRAP _PurgeSpace(flags 100)
1d50: 226f 0004              moveal %sp@(4),%a1
1d54: 2288                   movel %a0,%a1@
1d56: 226f 0008              moveal %sp@(8),%a1
1d5a: 2280                   movel %d0,%a1@
1d5c: 225f                   moveal %sp@+,%a1
1d5e: 504f                   addqw #8,%sp
1d60: 4ed1                   jmp %a1@
1d62: a065                   TRAP _StackSpace
1d64: 2f40 0004              movel %d0,%sp@(4)
1d68: 4e75                   rts
1d6a: a166                   TRAP _NewEmptyHandle(flags 100)
1d6c: 2f48 0004              movel %a0,%sp@(4)
1d70: 4e75                   rts
1d72: 225f                   moveal %sp@+,%a1
1d74: 205f                   moveal %sp@+,%a0
1d76: a069                   TRAP _HGetState
1d78: 1e80                   moveb %d0,%sp@
1d7a: 4ed1                   jmp %a1@
1d7c: 225f                   moveal %sp@+,%a1
1d7e: 101f                   moveb %sp@+,%d0
1d80: 205f                   moveal %sp@+,%a0
1d82: a06a                   TRAP _HSetState
1d84: 4ed1                   jmp %a1@
1d86: 206f 0004              moveal %sp@(4),%a0
1d8a: a058                   TRAP $A058
1d8c: 205f                   moveal %sp@+,%a0
1d8e: 588f                   addql #4,%sp
1d90: 4ed0                   jmp %a0@
1d92: 206f 0004              moveal %sp@(4),%a0
1d96: a059                   TRAP $A059
1d98: 205f                   moveal %sp@+,%a0
1d9a: 588f                   addql #4,%sp
1d9c: 4ed0                   jmp %a0@
1d9e: 202f 0004              movel %sp@(4),%d0
1da2: 206f 0008              moveal %sp@(8),%a0
1da6: a05a                   TRAP $A05A
1da8: 205f                   moveal %sp@+,%a0
1daa: 508f                   addql #8,%sp
1dac: 4ed0                   jmp %a0@
1dae: 206f 0004              moveal %sp@(4),%a0
1db2: a082                   TRAP $A082
1db4: 205f                   moveal %sp@+,%a0
1db6: 588f                   addql #4,%sp
1db8: 3e80                   movew %d0,%sp@
1dba: 4ed0                   jmp %a0@
1dbc: 4e56 0000              linkw %fp,#0
1dc0: 206e 0010              moveal %fp@(16),%a0
1dc4: 226e 000c              moveal %fp@(12),%a1
1dc8: 7000                   moveq #0,%d0
1dca: 1018                   moveb %a0@+,%d0
1dcc: 4840                   swap %d0
1dce: 1019                   moveb %a1@+,%d0
1dd0: 4a2e 0008              tstb %fp@(8)
1dd4: 670e                   beqs 0x1de4
1dd6: 4a2e 000a              tstb %fp@(10)
1dda: 6704                   beqs 0x1de0
1ddc: a450                   TRAP $A450
1dde: 6010                   bras 0x1df0
1de0: a050                   TRAP $A050
1de2: 600c                   bras 0x1df0
1de4: 4a2e 000a              tstb %fp@(10)
1de8: 6704                   beqs 0x1dee
1dea: a650                   TRAP $A650
1dec: 6002                   bras 0x1df0
1dee: a250                   TRAP $A250
1df0: 3d40 0014              movew %d0,%fp@(20)
1df4: 4e5e                   unlk %fp
1df6: 205f                   moveal %sp@+,%a0
1df8: dffc 0000 000c         addal #12,%sp
1dfe: 4ed0                   jmp %a0@
1e00: 206f 0004              moveal %sp@(4),%a0
1e04: 2050                   moveal %a0@,%a0
1e06: a9e1                   TRAP _Munger
1e08: 226f 0004              moveal %sp@(4),%a1
1e0c: 2288                   movel %a0,%a1@
1e0e: 3f40 0008              movew %d0,%sp@(8)
1e12: 2e9f                   movel %sp@+,%sp@
1e14: 4e75                   rts
1e16: 221f                   movel %sp@+,%d1
1e18: 201f                   movel %sp@+,%d0
1e1a: 225f                   moveal %sp@+,%a1
1e1c: 205f                   moveal %sp@+,%a0
1e1e: 2f01                   movel %d1,%sp@-
1e20: a9e2                   TRAP _HandToHand
1e22: 3f40 0004              movew %d0,%sp@(4)
1e26: 4e75                   rts
1e28: 206f 000c              moveal %sp@(12),%a0
1e2c: 202f 0004              movel %sp@(4),%d0
1e30: a9e3                   TRAP _PtrToXHand
1e32: 3f40 0010              movew %d0,%sp@(16)
1e36: 226f 0008              moveal %sp@(8),%a1
1e3a: 2288                   movel %a0,%a1@
1e3c: 205f                   moveal %sp@+,%a0
1e3e: defc 000c              addaw #12,%sp
1e42: 4ed0                   jmp %a0@
1e44: 206f 0008              moveal %sp@(8),%a0
1e48: 226f 0004              moveal %sp@(4),%a1
1e4c: a9e4                   TRAP _PtrToHand
1e4e: 3f40 000c              movew %d0,%sp@(12)
1e52: 205f                   moveal %sp@+,%a0
1e54: 504f                   addqw #8,%sp
1e56: 4ed0                   jmp %a0@
1e58: 202f 0004              movel %sp@(4),%d0
1e5c: 226f 0008              moveal %sp@(8),%a1
1e60: 206f 000c              moveal %sp@(12),%a0
1e64: a9ef                   TRAP _Pack7
1e66: 3f40 0010              movew %d0,%sp@(16)
1e6a: 205f                   moveal %sp@+,%a0
1e6c: defc 000c              addaw #12,%sp
1e70: 4ed0                   jmp %a0@
1e72: 205f                   moveal %sp@+,%a0
1e74: 3f3c 0000              movew #0,%sp@-
1e78: 2f08                   movel %a0,%sp@-
1e7a: ac3d                   TRAP $AC3D
1e7c: 205f                   moveal %sp@+,%a0
1e7e: 3f3c 0001              movew #1,%sp@-
1e82: 2f08                   movel %a0,%sp@-
1e84: ac3d                   TRAP $AC3D
1e86: 205f                   moveal %sp@+,%a0
1e88: 3f3c 0002              movew #2,%sp@-
1e8c: 2f08                   movel %a0,%sp@-
1e8e: ac3d                   TRAP $AC3D
1e90: 205f                   moveal %sp@+,%a0
1e92: 3f3c 0003              movew #3,%sp@-
1e96: 2f08                   movel %a0,%sp@-
1e98: ac3d                   TRAP $AC3D
1e9a: 205f                   moveal %sp@+,%a0
1e9c: 3f3c 0004              movew #4,%sp@-
1ea0: 2f08                   movel %a0,%sp@-
1ea2: ac3d                   TRAP $AC3D
1ea4: 205f                   moveal %sp@+,%a0
1ea6: 3f3c 0005              movew #5,%sp@-
1eaa: 2f08                   movel %a0,%sp@-
1eac: ac3d                   TRAP $AC3D
1eae: 205f                   moveal %sp@+,%a0
1eb0: 3f3c 0006              movew #6,%sp@-
1eb4: 2f08                   movel %a0,%sp@-
1eb6: ac3d                   TRAP $AC3D
1eb8: 205f                   moveal %sp@+,%a0
1eba: 3f3c 0007              movew #7,%sp@-
1ebe: 2f08                   movel %a0,%sp@-
1ec0: ac3d                   TRAP $AC3D
1ec2: 205f                   moveal %sp@+,%a0
1ec4: 3f3c 0008              movew #8,%sp@-
1ec8: 2f08                   movel %a0,%sp@-
1eca: ac3d                   TRAP $AC3D
1ecc: 205f                   moveal %sp@+,%a0
1ece: 3f3c 0009              movew #9,%sp@-
1ed2: 2f08                   movel %a0,%sp@-
1ed4: ac3d                   TRAP $AC3D
1ed6: 6118                   bsrs 0x1ef0
1ed8: a9db                   TRAP _TEIdle
1eda: 2e9f                   movel %sp@+,%sp@
1edc: 4e75                   rts
1ede: 6110                   bsrs 0x1ef0
1ee0: a9d6                   TRAP _TECopy
1ee2: 60f6                   bras 0x1eda
1ee4: 610a                   bsrs 0x1ef0
1ee6: a9d5                   TRAP _TEClick
1ee8: 60f0                   bras 0x1eda
1eea: 6104                   bsrs 0x1ef0
1eec: a9d7                   TRAP _TECut
1eee: 60ea                   bras 0x1eda
1ef0: 206f 0008              moveal %sp@(8),%a0
1ef4: 4a68 00a4              tstw %a0@(164)
1ef8: 6b08                   bmis 0x1f02
1efa: 225f                   moveal %sp@+,%a1
1efc: 2f28 00a0              movel %a0@(160),%sp@-
1f00: 4ed1                   jmp %a1@
1f02: 4cdf 0301              moveml %sp@+,%d0/%a0-%a1
1f06: 4ed0                   jmp %a0@
1f08: 42af 0004              clrl %sp@(4)
1f0c: 3f78 0ab0 0006         movew 0xab0,%sp@(6)
1f12: 4e75                   rts
1f14: 31ef 0006 0ab0         movew %sp@(6),0xab0
1f1a: 2e9f                   movel %sp@+,%sp@
1f1c: 4e75                   rts
1f1e: 594f                   subqw #4,%sp
1f20: 2f38 0ab4              movel 0xab4,%sp@-
1f24: 2f3c 5445 5854         movel #1413830740,%sp@-
1f2a: 42a7                   clrl %sp@-
1f2c: a9fd                   TRAP _GetScrap
1f2e: 201f                   movel %sp@+,%d0
1f30: 3f40 0004              movew %d0,%sp@(4)
1f34: 31c0 0ab0              movew %d0,0xab0
1f38: 6a04                   bpls 0x1f3e
1f3a: 4278 0ab0              clrw 0xab0
1f3e: 4e75                   rts
1f40: 2078 0ab4              moveal 0xab4,%a0
1f44: a029                   TRAP _HLock
1f46: 594f                   subqw #4,%sp
1f48: 3038 0ab0              movew 0xab0,%d0
1f4c: 48c0                   extl %d0
1f4e: 2f00                   movel %d0,%sp@-
1f50: 2f3c 5445 5854         movel #1413830740,%sp@-
1f56: 2f10                   movel %a0@,%sp@-
1f58: a9fe                   TRAP _PutScrap
1f5a: 544f                   addqw #2,%sp
1f5c: 3f5f 0004              movew %sp@+,%sp@(4)
1f60: 2078 0ab4              moveal 0xab4,%a0
1f64: a02a                   TRAP _HUnlock
1f66: 4e75                   rts
1f68: 201f                   movel %sp@+,%d0
1f6a: 225f                   moveal %sp@+,%a1
1f6c: 2251                   moveal %a1@,%a1
1f6e: 2b5f 0014              movel %sp@+,%a5@(20)
1f72: 41fa 000a              lea %pc@(0x1f7e),%a0
1f76: 2348 002a              movel %a0,%a1@(42)
1f7a: 2040                   moveal %d0,%a0
1f7c: 4ed0                   jmp %a0@
1f7e: 2f02                   movel %d2,%sp@-
1f80: 4227                   clrb %sp@-
1f82: 206d 0014              moveal %a5@(20),%a0
1f86: 4e90                   jsr %a0@
1f88: 101f                   moveb %sp@+,%d0
1f8a: 241f                   movel %sp@+,%d2
1f8c: 4a00                   tstb %d0
1f8e: 4e75                   rts
1f90: 201f                   movel %sp@+,%d0
1f92: 225f                   moveal %sp@+,%a1
1f94: 2b5f 0018              movel %sp@+,%a5@(24)
1f98: 2251                   moveal %a1@,%a1
1f9a: 41fa 000a              lea %pc@(0x1fa6),%a0
1f9e: 2348 0026              movel %a0,%a1@(38)
1fa2: 2040                   moveal %d0,%a0
1fa4: 4ed0                   jmp %a0@
1fa6: 4227                   clrb %sp@-
1fa8: 2f08                   movel %a0,%sp@-
1faa: 3f00                   movew %d0,%sp@-
1fac: 206d 0018              moveal %a5@(24),%a0
1fb0: 4e90                   jsr %a0@
1fb2: 4a1f                   tstb %sp@+
1fb4: 4e75                   rts
1fb6: 4e56 0000              linkw %fp,#0
1fba: 594f                   subqw #4,%sp
1fbc: 2f3c 5354 5223         movel #1398034979,%sp@-
1fc2: 3f2e 000a              movew %fp@(10),%sp@-
1fc6: a9a0                   TRAP _GetResource
1fc8: 226e 000c              moveal %fp@(12),%a1
1fcc: 4211                   clrb %a1@
1fce: 201f                   movel %sp@+,%d0
1fd0: 6720                   beqs 0x1ff2
1fd2: 2040                   moveal %d0,%a0
1fd4: 2050                   moveal %a0@,%a0
1fd6: 3018                   movew %a0@+,%d0
1fd8: 322e 0008              movew %fp@(8),%d1
1fdc: b240                   cmpw %d0,%d1
1fde: 6e12                   bgts 0x1ff2
1fe0: 7000                   moveq #0,%d0
1fe2: 5341                   subqw #1,%d1
1fe4: 6706                   beqs 0x1fec
1fe6: 1018                   moveb %a0@+,%d0
1fe8: d1c0                   addal %d0,%a0
1fea: 60f6                   bras 0x1fe2
1fec: 1010                   moveb %a0@,%d0
1fee: 5240                   addqw #1,%d0
1ff0: a02e                   TRAP _BlockMove
1ff2: 4e5e                   unlk %fp
1ff4: 205f                   moveal %sp@+,%a0
1ff6: 508f                   addql #8,%sp
1ff8: 4ed0                   jmp %a0@
1ffa: 4e56 0000              linkw %fp,#0
1ffe: 594f                   subqw #4,%sp
2000: 2f3c 5041 5423         movel #1346458659,%sp@-
2006: 3f2e 000a              movew %fp@(10),%sp@-
200a: a9a0                   TRAP _GetResource
200c: 226e 000c              moveal %fp@(12),%a1
2010: 201f                   movel %sp@+,%d0
2012: 671c                   beqs 0x2030
2014: 2040                   moveal %d0,%a0
2016: 2050                   moveal %a0@,%a0
2018: 3018                   movew %a0@+,%d0
201a: 322e 0008              movew %fp@(8),%d1
201e: 6f10                   bles 0x2030
2020: b240                   cmpw %d0,%d1
2022: 6e0c                   bgts 0x2030
2024: 5341                   subqw #1,%d1
2026: 6704                   beqs 0x202c
2028: 5048                   addqw #8,%a0
202a: 60f8                   bras 0x2024
202c: 7008                   moveq #8,%d0
202e: a02e                   TRAP _BlockMove
2030: 4e5e                   unlk %fp
2032: 205f                   moveal %sp@+,%a0
2034: 508f                   addql #8,%sp
2036: 4ed0                   jmp %a0@
2038: 205f                   moveal %sp@+,%a0
203a: 225f                   moveal %sp@+,%a1
203c: 32b8 0102              movew 0x102,%a1@
2040: 225f                   moveal %sp@+,%a1
2042: 32b8 0104              movew 0x104,%a1@
2046: 4ed0                   jmp %a0@
2048: 0c78 3fff 028e         cmpiw #16383,0x28e
204e: 6202                   bhis 0x2052
2050: ac14                   TRAP $AC14
2052: 205f                   moveal %sp@+,%a0
2054: 11df 0bf4              moveb %sp@+,0xbf4
2058: 21f8 0a06 0b4c         movel 0xa06,0xb4c
205e: 4ed0                   jmp %a0@
2060: 2f78 09ee 0004         movel 0x9ee,%sp@(4)
2066: 4e75                   rts
2068: 6134                   bsrs 0x209e
206a: 6132                   bsrs 0x209e
206c: 6130                   bsrs 0x209e
206e: 612e                   bsrs 0x209e
2070: 612c                   bsrs 0x209e
2072: 612a                   bsrs 0x209e
2074: 6128                   bsrs 0x209e
2076: 6126                   bsrs 0x209e
2078: 6124                   bsrs 0x209e
207a: 6122                   bsrs 0x209e
207c: 6120                   bsrs 0x209e
207e: 611e                   bsrs 0x209e
2080: 611c                   bsrs 0x209e
2082: 611a                   bsrs 0x209e
2084: 6118                   bsrs 0x209e
2086: 6116                   bsrs 0x209e
2088: 6114                   bsrs 0x209e
208a: 6112                   bsrs 0x209e
208c: 6110                   bsrs 0x209e
208e: 610e                   bsrs 0x209e
2090: 610c                   bsrs 0x209e
2092: 610a                   bsrs 0x209e
2094: 6108                   bsrs 0x209e
2096: 6106                   bsrs 0x209e
2098: 6104                   bsrs 0x209e
209a: 6102                   bsrs 0x209e
209c: 4e71                   nop
209e: 43fa ffca              lea %pc@(0x206a),%a1
20a2: 201f                   movel %sp@+,%d0
20a4: 9089                   subl %a1,%d0
20a6: d080                   addl %d0,%d0
20a8: 205f                   moveal %sp@+,%a0
20aa: 3f00                   movew %d0,%sp@-
20ac: 2f08                   movel %a0,%sp@-
20ae: ade7                   TRAP _InitAllPacks(autopop)

; ===== entry JT[2] A5+50 =====
20b0: 7401                   moveq #1,%d2
20b2: 205f                   moveal %sp@+,%a0
20b4: 3f02                   movew %d2,%sp@-
20b6: 2f08                   movel %a0,%sp@-
20b8: adea                   TRAP _Pack2(autopop)
20ba: 7403                   moveq #3,%d2
20bc: 4efa fff4              jmp %pc@(0x20b2)

; ===== entry JT[3] A5+58 =====
20c0: 7402                   moveq #2,%d2
20c2: 4efa ffee              jmp %pc@(0x20b2)
20c6: 7404                   moveq #4,%d2
20c8: 4efa ffe8              jmp %pc@(0x20b2)
20cc: 7402                   moveq #2,%d2
20ce: 205f                   moveal %sp@+,%a0
20d0: 3f02                   movew %d2,%sp@-
20d2: 2f08                   movel %a0,%sp@-
20d4: ade9                   TRAP _Pack1(autopop)
20d6: 7404                   moveq #4,%d2
20d8: 4efa fff4              jmp %pc@(0x20ce)
20dc: 7400                   moveq #0,%d2
20de: 4efa ffee              jmp %pc@(0x20ce)
20e2: 7406                   moveq #6,%d2
20e4: 4efa ffe8              jmp %pc@(0x20ce)
20e8: 343c 0008              movew #8,%d2
20ec: 4efa ffe0              jmp %pc@(0x20ce)
20f0: 343c 000a              movew #10,%d2
20f4: 4efa ffd8              jmp %pc@(0x20ce)
20f8: 7406                   moveq #6,%d2
20fa: 205f                   moveal %sp@+,%a0
20fc: 3f02                   movew %d2,%sp@-
20fe: 2f08                   movel %a0,%sp@-
2100: aded                   TRAP _Pack5/Elems(autopop)
2102: 7408                   moveq #8,%d2
2104: 4efa fff4              jmp %pc@(0x20fa)
2108: 7400                   moveq #0,%d2
210a: 4efa ffee              jmp %pc@(0x20fa)
210e: 740e                   moveq #14,%d2
2110: 4efa ffe8              jmp %pc@(0x20fa)
2114: 7402                   moveq #2,%d2
2116: 4efa ffe2              jmp %pc@(0x20fa)
211a: 7410                   moveq #16,%d2
211c: 4efa ffdc              jmp %pc@(0x20fa)
2120: 7404                   moveq #4,%d2
2122: 4efa ffd6              jmp %pc@(0x20fa)
2126: 343c 000a              movew #10,%d2
212a: 4efa 0006              jmp %pc@(0x2132)
212e: 343c 000c              movew #12,%d2
2132: 205f                   moveal %sp@+,%a0
2134: 3f02                   movew %d2,%sp@-
2136: 2f08                   movel %a0,%sp@-
2138: aded                   TRAP _Pack5/Elems(autopop)
213a: 343c 000a              movew #10,%d2
213e: 4efa 0006              jmp %pc@(0x2146)
2142: 343c 000c              movew #12,%d2
2146: 226f 0004              moveal %sp@(4),%a1
214a: 206f 0008              moveal %sp@(8),%a0
214e: 4240                   clrw %d0
2150: 4241                   clrw %d1
2152: 1018                   moveb %a0@+,%d0
2154: 1219                   moveb %a1@+,%d1
2156: 2f48 0008              movel %a0,%sp@(8)
215a: 2f49 0004              movel %a1,%sp@(4)
215e: 205f                   moveal %sp@+,%a0
2160: 3f00                   movew %d0,%sp@-
2162: 3f01                   movew %d1,%sp@-
2164: 3f02                   movew %d2,%sp@-
2166: 2f08                   movel %a0,%sp@-
2168: aded                   TRAP _Pack5/Elems(autopop)
216a: 206f 0008              moveal %sp@(8),%a0
216e: 3f3c 0001              movew #1,%sp@-
2172: a9ee                   TRAP _Pack6
2174: 206f 0004              moveal %sp@(4),%a0
2178: 2080                   movel %d0,%a0@
217a: 4efa 0010              jmp %pc@(0x218c)

; ===== entry JT[4] A5+66 =====
217e: 206f 0004              moveal %sp@(4),%a0
2182: 202f 0008              movel %sp@(8),%d0
2186: 3f3c 0000              movew #0,%sp@-
218a: a9ee                   TRAP _Pack6
218c: 205f                   moveal %sp@+,%a0
218e: 504f                   addqw #8,%sp
2190: 4ed0                   jmp %a0@
2192: 0000 0000              orib #0,%d0

; ===== entry JT[1] A5+42 =====
2196: 4e56 ffe0              linkw %fp,#-32
219a: 4ead 031a              jsr %a5@(794)   ; JT[95] -> CODE7:0488
219e: 4ead 0152              jsr %a5@(338)   ; JT[38] -> CODE2:327e
21a2: 4ead 0312              jsr %a5@(786)   ; JT[94] -> CODE7:030c
21a6: 3f3c ffff              movew #-1,%sp@-
21aa: 4267                   clrw %sp@-
21ac: 201f                   movel %sp@+,%d0
21ae: a032                   TRAP _FlushEvents
21b0: 1b7c 0001 abfb         moveb #1,%a5@(-21509)
21b6: 102d abfb              moveb %a5@(-21509),%d0
21ba: 4880                   extw %d0
21bc: 3f00                   movew %d0,%sp@-
21be: 486e ffe0              pea %fp@(-32)
21c2: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
21c6: 486e ffe0              pea %fp@(-32)
21ca: 3f3c 0002              movew #2,%sp@-
21ce: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
21d2: 486e ffe0              pea %fp@(-32)
21d6: 3f3c 0001              movew #1,%sp@-
21da: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
21de: 486e ffe0              pea %fp@(-32)
21e2: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
21e6: 6700 0016              beqw 0x21fe
21ea: 4ead 031a              jsr %a5@(794)   ; JT[95] -> CODE7:0488
21ee: 4ead 030a              jsr %a5@(778)   ; JT[93] -> CODE7:3100
21f2: 486d 030a              pea %a5@(778)
21f6: a9f1                   TRAP _UnloadSeg
21f8: 486d 0152              pea %a5@(338)
21fc: a9f1                   TRAP _UnloadSeg
21fe: 102d abfb              moveb %a5@(-21509),%d0
2202: 4880                   extw %d0
2204: 3f00                   movew %d0,%sp@-
2206: 486e ffe0              pea %fp@(-32)
220a: 4ead 0132              jsr %a5@(306)   ; JT[34] -> CODE1:02ea
220e: 486e ffe0              pea %fp@(-32)
2212: 4267                   clrw %sp@-
2214: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
2218: 486e ffe0              pea %fp@(-32)
221c: 3f3c 0005              movew #5,%sp@-
2220: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
2224: 486e ffe0              pea %fp@(-32)
2228: 3f3c 0006              movew #6,%sp@-
222c: 4ead 013a              jsr %a5@(314)   ; JT[35] -> CODE1:0300
2230: 486e ffe0              pea %fp@(-32)
2234: 4ead 014a              jsr %a5@(330)   ; JT[37] -> CODE1:03c6
2238: 6700 004e              beqw 0x2288
223c: 4ead 019a              jsr %a5@(410)   ; JT[47] -> CODE2:2ea0
2240: 486d 0152              pea %a5@(338)
2244: a9f1                   TRAP _UnloadSeg
2246: 4ead 05f2              jsr %a5@(1522)   ; JT[186] -> CODE12:0008
224a: 4ead 05ea              jsr %a5@(1514)   ; JT[185] -> CODE12:1464
224e: 486d 05ea              pea %a5@(1514)
2252: a9f1                   TRAP _UnloadSeg
2254: 486d 0542              pea %a5@(1346)
2258: a9f1                   TRAP _UnloadSeg
225a: 486d 056a              pea %a5@(1386)
225e: a9f1                   TRAP _UnloadSeg
2260: 486d 04b2              pea %a5@(1202)
2264: a9f1                   TRAP _UnloadSeg
2266: 486d 0432              pea %a5@(1074)
226a: a9f1                   TRAP _UnloadSeg
226c: 486d 0262              pea %a5@(610)
2270: a9f1                   TRAP _UnloadSeg
2272: 486d 020a              pea %a5@(522)
2276: a9f1                   TRAP _UnloadSeg
2278: 486d 021a              pea %a5@(538)
227c: a9f1                   TRAP _UnloadSeg
227e: 486d 022a              pea %a5@(554)
2282: a9f1                   TRAP _UnloadSeg
2284: 4ead 01a2              jsr %a5@(418)   ; JT[48] -> CODE2:2ef0
2288: 0c2d 0007 abfb         cmpib #7,%a5@(-21509)
228e: 6600 ff26              bnew 0x21b6
2292: 4ead 015a              jsr %a5@(346)   ; JT[39] -> CODE2:335a
2296: 4e5e                   unlk %fp
2298: 4e75                   rts

; ===== entry JT[0] A5+34 =====
229a: 4ead 0102              jsr %a5@(258)   ; JT[28] -> CODE1:04b2
229e: 4ead 002a              jsr %a5@(42)   ; JT[1] -> CODE1:2196
22a2: a9f4                   TRAP _ExitToShell