   0:	207c 0000 0000 	moveal #0,%a0
   6:	2250           	moveal %a0@,%a1
   8:	337c 0002 000a 	movew #2,%a1@(10)
   e:	2668 0004      	moveal %a0@(4),%a3
  12:	242b 0024      	movel %a3@(36),%d2
  16:	d4bc ffff fe8e 	addl #-370,%d2
  1c:	b4ab 0028      	cmpl %a3@(40),%d2
  20:	6f1c           	bles 0x3e
  22:	2268 0018      	moveal %a0@(24),%a1
  26:	2011           	movel %a1@,%d0
  28:	6746           	beqs 0x70
  2a:	e580           	asll #2,%d0
  2c:	2468 0008      	moveal %a0@(8),%a2
  30:	2268 0010      	moveal %a0@(16),%a1
  34:	d3c0           	addal %d0,%a1
  36:	2211           	movel %a1@,%d1
  38:	b491           	cmpl %a1@,%d2
  3a:	6c18           	bges 0x54
  3c:	6030           	bras 0x6e
  3e:	2268 0018      	moveal %a0@(24),%a1
  42:	2011           	movel %a1@,%d0
  44:	e580           	asll #2,%d0
  46:	2468 0008      	moveal %a0@(8),%a2
  4a:	b491           	cmpl %a1@,%d2
  4c:	2268 0010      	moveal %a0@(16),%a1
  50:	d3c0           	addal %d0,%a1
  52:	2211           	movel %a1@,%d1
  54:	2481           	movel %d1,%a2@
  56:	2268 0014      	moveal %a0@(20),%a1
  5a:	d3c0           	addal %d0,%a1
  5c:	2751 0024      	movel %a1@,%a3@(36)
  60:	2268 000c      	moveal %a0@(12),%a1
  64:	d3c0           	addal %d0,%a1
  66:	2751 0020      	movel %a1@,%a3@(32)
  6a:	42ab 0028      	clrl %a3@(40)
  6e:	2268 0018      	moveal %a0@(24),%a1
  72:	22bc 0000 0000 	movel #0,%a1@
  78:	4e75           	rts
