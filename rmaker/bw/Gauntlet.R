* Gauntlet (B&W, disk 1): the resource file that Gauntlet.pas copies with {$R Gauntlet.Rsrc}.
* Written by tools/rmaker_src.py from src/Gauntlet.r: edit that file, not this one.
Gauntlet.Rsrc
RSRCRSED

* the output of GauntArt.R
INCLUDE GauntArt.Rsrc

TYPE BNDL
,1000
IRON 0
ICN#
1 1000 2 1001
FREF
1 1000 2 1001


TYPE CLUT = GNRL
,1001 (4)
* number, red, green, blue
.H
0000 FFFF FFFF FFFF
0001 FFFF 0000 0000
0002 AAAA 0000 0000
0003 3FFF 0000 0000
0004 1FFF 1FFF 3FFF
0005 0000 7FFF 0000
0006 0000 3FFF 5FFF
0007 7FFF 1FFF 1FFF
0008 FFFF 7FFF 7FFF
0009 AAAA BFFF FFFF
000A BFFF 5FFF 1FFF
000B 0000 7FFF BFFF
000C 0000 AAAA FFFF
000D FFFF 5FFF 3FFF
000E 5FFF 5FFF 5FFF
000F 0000 0000 0000

,1000 (4)
* number, red, green, blue
.H
0000 FFFF FFFF FFFF
0001 FFFF FFFF 5555
0002 FFFF 5555 FFFF
0003 FFFF 5555 5555
0004 5555 FFFF FFFF
0005 5555 FFFF 5555
0006 5555 5555 FFFF
0007 5555 5555 5555
0008 AAAA AAAA AAAA
0009 AAAA 5555 0000
000A AAAA 0000 AAAA
000B AAAA 0000 0000
000C 0000 AAAA AAAA
000D 0000 AAAA 0000
000E 0000 0000 AAAA
000F 0000 0000 0000


TYPE DITL
,1000
4
Button
122 252 142 312
Done
StaticText
5 3 37 330
   Any of the following applications or accesories will impede the performance of Gauntlet:
StaticText
45 25 80 311
Switcher, Tempo, MacsBugs, Ram Caches, Print Spoolers, Network Software, etc...
StaticText
87 6 118 317
   For maximum performance you may wish to disable these items.

Artifacts,1005
31
Button
276 422 296 482
Done
PicItem
56 9 88 41
4012
PicItem
87 8 120 41
4009
PicItem
119 8 152 41
4007
PicItem
151 8 184 41
4006
PicItem
183 8 216 41
4008
PicItem
179 289 212 322
4013
PicItem
211 289 244 322
4003
PicItem
215 8 248 41
4010
PicItem
247 7 280 40
4011
StaticText
7 122 22 273
Treasures of Gauntlet
StaticText
32 0 48 61
Potions:
StaticText
36 277 51 349
Food:
StaticText
149 281 166 337
Other:
PicItem
109 288 142 321
4005
PicItem
243 289 276 322
4004
PicItem
59 288 92 321
4001
StaticText
275 280 294 323

StaticText
51 40 85 276
Magic is saved and used to damage every creature on the screen.
StaticText
209 321 244 489
Amulets give the player temporary invisibility.
StaticText
87 40 118 277
Lightning potion improves the speed of players shots.
StaticText
117 40 150 278
Sword Potion increases the damage a player does in Hand-to-Hand.
StaticText
244 321 275 489
Keys let player open doors.
StaticText
149 40 182 278
Hand Potion lets player carry more keys and potions.
StaticText
182 40 216 277
Bullseye Potion increases the damage a player does with shots.
StaticText
215 40 249 277
Manna Potion increases the damage a player does with magic.
StaticText
249 40 282 276
Shield Potion increases the players defenses.
StaticText
51 320 100 473
All Foods increase players health by one hundred.
StaticText
99 320 148 473
Cider can be destroyed by player or monster shots.
StaticText
159 321 209 489
Poison damages player health and destroys one potion power.
StaticText
279 7 299 41
\20

Monsters,1004
21
PicItem
46 9 79 42
2000
PicItem
141 9 174 42
2002
PicItem
240 13 273 46
2001
PicItem
191 14 224 47
2003
PicItem
94 9 127 42
2004
PicItem
0 8 33 41
2005
StaticText
0 135 16 309
The Monsters of Gauntlet
StaticText
20 53 54 490
Stay away from GHOSTS. They will hit only once, then disappear. That one hit can hurt a lot, so shoot them, don't run into them!
StaticText
54 53 88 489
GRUNTS will immediately move up and attack you with their clubs.  Either fight them hand-to-hand or shoot them from a distance.
StaticText
32 0 47 50
Ghost
StaticText
78 3 94 49
Grunt
StaticText
126 0 140 54
Demons
StaticText
173 0 189 58
Lobber
StaticText
223 0 239 60
Sorcerer
StaticText
272 9 288 50
Death
StaticText
88 53 139 489
DEMONS will shoot fireballs at you from a distance, and they will bite fiercely when they get in range. The fireballs are far more harmful than their bites. Fight them hand-to-hand or shoot them.
StaticText
139 60 190 484
LOBBERS attack by throwing rocks over the tops of the dungeons walls.  They run away, so if you intend to fight them you will have to corner them.
StaticText
190 60 241 489
SORCERERS can disappear while moving. They will attack evasively by flickering in and out of sight. They are immune to attack when invisible.  Fight them hand-to-hand or shoot them.
StaticText
241 60 292 490
The Dark Prince drains health from you. He will steal up to 200 points from you, then dissolve. DEATH cannot be killed by any weapon except magic.
Button
278 360 298 420
Next
Button
278 425 298 485
Done

Characters,1003
13
PicItem
2 0 300 490
5005
Button
4 426 24 486
Done
Button
4 357 24 417
Next
RadioButton
284 59 300 105
Two
RadioButton
284 203 300 251
Two
RadioButton
284 299 300 344
Two
RadioButton
284 376 300 423
Two
RadioButton
269 59 285 103
One
RadioButton
267 203 285 248
One
RadioButton
268 299 285 344
One
RadioButton
267 376 284 424
One
RadioButton
17 0 36 138
Two Player Game
RadioButton
0 0 18 130
One Player Game

About,1001
1
PicItem
0 0 145 249
5004

,2000
3
StaticText
18 69 33 221
Please insert the disk:
IconItem
10 15 42 47
1001
StaticText
49 118 64 195
Gaunt Data

,5000
1
StaticText
0 0 33 258
There is insufficient space to save this game.  Try again with a different disk.

,6000
3
IconItem
15 18 47 50
1000
StaticText
9 62 27 218
Please insert the disk:
StaticText
30 78 46 200
Gauntlet Disk Two

,1002
11
PicItem
0 0 297 494
11000
Button
236 419 256 479
Done
Button
205 419 225 479
Next
RadioButton
90 125 110 174
One
RadioButton
90 335 110 383
One
RadioButton
205 125 225 174
One
RadioButton
205 335 225 388
One
RadioButton
110 125 130 172
Two
RadioButton
110 335 130 383
Two
RadioButton
225 125 245 181
Two
RadioButton
225 335 245 390
Two


TYPE DLOG
,1000
New Dialog
96 92 246 420
Visible GoAway
1    ;; dBoxProc
0
1000 ;; item list

Help Treasure,1005
New Dialog
30 10 330 500
Visible GoAway
1    ;; dBoxProc
0
1005 ;; item list

Help Monsters,1004
New Dialog
30 10 330 500
Visible GoAway
1    ;; dBoxProc
0
1004 ;; item list

Help Characters,1003
New Dialog
30 10 330 500
Visible GoAway
1    ;; dBoxProc
0
1003 ;; item list

Help Controls,1002
New Dialog
30 10 330 504
Visible GoAway
1    ;; dBoxProc
0
1002 ;; item list

About,1001
New Dialog
40 40 185 289
Visible GoAway
1    ;; dBoxProc
0
1001 ;; item list

Load Data,2000
New Dialog
60 120 158 405
Visible GoAway
1    ;; dBoxProc
0
2000 ;; item list

,5000
New Dialog
88 102 128 364
Visible GoAway
1    ;; dBoxProc
0
5000 ;; item list

,6000
New Dialog
40 40 98 264
Visible GoAway
1    ;; dBoxProc
0
6000 ;; item list


TYPE FREF
,1000
APPL 1

,1001
GNSG 2


TYPE ICN# = GNRL
,1001
.H
1AAAAAB8
3555557C
6AAAAAAA
D5501557
0007C000
AAA28AAA
00010000
AAA82AAA
FFFFFFFF
0FFFFFEF
0B3CC3DF
073CE3CF
02FFFFCF
09F7FDEF
03FFFCCF
0BFFDCEF
03EF330F
09DFB12F
033CFCCF
0B3CFCEF
0000000F
0AA2AAAE
0AA2AAAC
05515558
02A82AB0
01549560
00000000
00000000
02001800
00040800
00200004
20008080
1FFFFFF8
3FFFFFFC
7FFFFFFE
FFFFFFFF
FFFFFFFF
FFFFFFFF
FFFFFFFF
FFFFFFFF
FFFFFFFF
0FFFFFFF
0FFFFFFF
0FFFFFFF
0FFFFFFF
0FFFFFFF
0FFFFFFF
0FFFFFFF
0FFFFFFF
0FFFFFFF
0FFFFFFF
0FFFFFFF
0FFFFFFF
0FFFFFFE
0FFFFFFC
07FFFFF8
03FFFFF0
01FFFFE0
00000000
00000000
00000000
00000000
00000000
00000000

,100
.H
00023000
00033800
0009B800
000EFC00
00047C00
0008BE00
00007E00
0008BF00
00016F00
000ABF80
00045F80
0008AFC0
00101FE0
00202FF0
004016F8
00802BFC
0100157E
02002ABF
040AA55F
080FFAAF
11501917
22A02E2B
46F46C47
8BF8BC8B
1F000007
BF00002B
1FC00007
AFC0002B
07000047
8B00008B
50000014
A0000028
00063000
00073800
000FB800
000FFC00
000FFC00
000FFE00
000FFE00
000FFF00
000FFF00
000FFF80
000FFF80
000FFFC0
001FFFE0
003FFFF0
007FFFF8
00FFFFFC
01FFFFFE
03FFFFFF
07FFFFFF
0FFFFFFF
1FFFFFFF
3FFFFFFF
7FFFFFFF
FFFFFFFF
FF0000FF
FF0000FF
FFC000FF
FFC000FF
FF0000FF
FB0000FF
F000007C
E0000038


TYPE IRON = GNRL
,0
.P
Gauntlet \A91985, 1989 Tengen\20


TYPE MBAR = GNRL
,1000 (4)
.I
3                                  ;; number of menus
1000 1001 1002


TYPE MENU = GNRL
,1000 (4)
.I
1 0 0 0 0                          ;; menu ID, width, height, procedure, filler
.H
FFFFFFF7                           ;; enabled items
.P
\14
.P
About Gauntlet
.H
00 00 00 00
.P
Title Screen
.H
00 00 00 00
.P
-
.H
00 00 00 00
00          ;; end

,1001 (4)
.I
2 0 0 0 0                          ;; menu ID, width, height, procedure, filler
.H
FFFFFF31                           ;; enabled items
.P
File
.P
Resume
.H
00 52 00 00 ;; Command-R
.P
Resurrect
.H
00 5A 00 00 ;; Command-Z
.P
-
.H
00 00 00 00
.P
New Game
.H
00 4E 00 00 ;; Command-N
.P
Load Game
.H
00 4C 00 00 ;; Command-L
.P
Save Game
.H
00 53 00 00 ;; Command-S
.P
-
.H
00 00 00 00
.P
Quit
.H
00 51 00 00 ;; Command-Q
00          ;; end

,1002 (4)
.I
3 0 0 0 0                          ;; menu ID, width, height, procedure, filler
.H
FFFFFFFF                           ;; enabled items
.P
Options
.P
Characters
.H
00 00 00 00
.P
Controls
.H
00 00 00 00
.P
Monsters
.H
00 00 00 00
.P
Treasure
.H
00 00 00 00
00          ;; end


TYPE ICON = GNRL
,1000 (32)
.H
7FFFFFF0
80800208
8000A004
80800202
80011002
80800202
80011002
80800202
8000A002
80800202
802AA802
80000002
80000002
80000002
80000002
82AAAA82
80000002
88000022
80000002
88000022
80000002
88000022
80000002
88000022
80000002
88000022
80000002
88000022
80000002
88000022
80000002
7FFFFFFC


TYPE SIZE = GNRL
,0
.H
0000        ;; flags
.L
675840      ;; preferred size
675840      ;; minimum size

