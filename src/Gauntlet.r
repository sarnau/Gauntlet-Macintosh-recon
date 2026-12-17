/* Gauntlet (B&W) resources
   Resource file Gauntlet.Rsrc (all resources except CODE), compiled by tools/rez.py.
   Turbo Pascal copies it into the application with {$R Gauntlet.Rsrc}. */

/* Physical order of the resource data in the file, as ResEdit left it. */
layout data {
	'BNDL' 1000,
	'DITL' 1000,
	'DITL' 1005,
	'DITL' 1004,
	'DITL' 1003,
	'DITL' 1001,
	'DITL' 2000,
	'DITL' 5000,
	'DITL' 6000,
	'FONT' 786,
	'FONT' 768,
	'ICN#' 1001,
	'ICN#' 100,
	'IRON' 0,
	'MBAR' 1000,
	'PICT' 5005,
	'PICT' 9101,
	'PICT' 9102,
	'PICT' 9103,
	'PICT' 9100,
	'PICT' 9108,
	'PICT' 9104,
	'PICT' 9107,
	'PICT' 9106,
	'PICT' 2000,
	'PICT' 2001,
	'PICT' 2002,
	'PICT' 2003,
	'PICT' 2004,
	'PICT' 2005,
	'PICT' 4000,
	'PICT' 4001,
	'PICT' 4002,
	'PICT' 4003,
	'PICT' 4004,
	'PICT' 4005,
	'PICT' 4006,
	'PICT' 4007,
	'PICT' 4009,
	'PICT' 4010,
	'PICT' 4011,
	'PICT' 4012,
	'PICT' 4013,
	'PICT' 12000,
	'PICT' 5003,
	'PICT' 5004,
	'PICT' 4008,
	'CLUT' 1001,
	'CLUT' 1000,
	'DLOG' 1000,
	'DLOG' 1005,
	'DLOG' 1004,
	'DLOG' 1003,
	'DLOG' 1002,
	'DLOG' 1001,
	'DLOG' 2000,
	'DLOG' 5000,
	'DLOG' 6000,
	'FREF' 1000,
	'FREF' 1001,
	'ICON' 1000,
	'maps' 26691,
	'maps' 1807,
	'maps' 90,
	'maps' 29250,
	'maps' 20885,
	'maps' 31990,
	'maps' 8254,
	'maps' 21584,
	'maps' 20343,
	'maps' 29885,
	'maps' 18889,
	'maps' 24085,
	'maps' 468,
	'maps' 22541,
	'maps' 8549,
	'maps' 6712,
	'maps' 31949,
	'maps' 32415,
	'maps' 1691,
	'maps' 2340,
	'maps' 3810,
	'maps' 29631,
	'maps' 28860,
	'maps' 23514,
	'maps' 20681,
	'maps' 30750,
	'maps' 11474,
	'maps' 18250,
	'maps' 25548,
	'maps' 15744,
	'maps' 25357,
	'maps' 10923,
	'maps' 31407,
	'maps' 21885,
	'maps' 6003,
	'maps' 13488,
	'maps' 23197,
	'maps' 4954,
	'maps' 21887,
	'maps' 5792,
	'maps' 12652,
	'maps' 16113,
	'maps' 31692,
	'maps' 26999,
	'MENU' 1001,
	'MENU' 1002,
	'SIZE' 0,
	'MENU' 1000,
	'DITL' 1002,
	'PICT' 11000
};

/* Order of the resource names in the map. */
layout names {
	'DITL' 1005,
	'DITL' 1004,
	'DITL' 1003,
	'DITL' 1001,
	'FONT' 768,
	'DLOG' 1005,
	'DLOG' 1004,
	'DLOG' 1003,
	'DLOG' 1002,
	'DLOG' 1001,
	'DLOG' 2000,
	'maps' 26691,
	'maps' 1807,
	'maps' 90,
	'maps' 29250,
	'maps' 20885,
	'maps' 31990,
	'maps' 8254,
	'maps' 21584,
	'maps' 20343,
	'maps' 29885,
	'maps' 18889,
	'maps' 24085,
	'maps' 468,
	'maps' 22541,
	'maps' 8549,
	'maps' 6712,
	'maps' 31949,
	'maps' 32415,
	'maps' 1691,
	'maps' 2340,
	'maps' 3810,
	'maps' 29631,
	'maps' 28860,
	'maps' 23514,
	'maps' 20681,
	'maps' 30750,
	'maps' 11474,
	'maps' 18250,
	'maps' 25548,
	'maps' 15744,
	'maps' 25357,
	'maps' 10923,
	'maps' 31407,
	'maps' 21885,
	'maps' 6003,
	'maps' 13488,
	'maps' 23197,
	'maps' 4954,
	'maps' 21887,
	'maps' 5792,
	'maps' 12652,
	'maps' 16113,
	'maps' 31692,
	'maps' 26999
};

resource 'BNDL' (1000) {
	'IRON', 0,
	{
		'ICN#', { 1, 1000; 2, 1001 };
		'FREF', { 1, 1000; 2, 1001 }
	}
};

resource 'CLUT' (1001, preload) {
	{	/* a bare ColorSpec array (no ColorTable header): value, red, green, blue */
		0, 0xFFFF, 0xFFFF, 0xFFFF;
		1, 0xFFFF, 0x0000, 0x0000;
		2, 0xAAAA, 0x0000, 0x0000;
		3, 0x3FFF, 0x0000, 0x0000;
		4, 0x1FFF, 0x1FFF, 0x3FFF;
		5, 0x0000, 0x7FFF, 0x0000;
		6, 0x0000, 0x3FFF, 0x5FFF;
		7, 0x7FFF, 0x1FFF, 0x1FFF;
		8, 0xFFFF, 0x7FFF, 0x7FFF;
		9, 0xAAAA, 0xBFFF, 0xFFFF;
		10, 0xBFFF, 0x5FFF, 0x1FFF;
		11, 0x0000, 0x7FFF, 0xBFFF;
		12, 0x0000, 0xAAAA, 0xFFFF;
		13, 0xFFFF, 0x5FFF, 0x3FFF;
		14, 0x5FFF, 0x5FFF, 0x5FFF;
		15, 0x0000, 0x0000, 0x0000
	}
};

resource 'CLUT' (1000, preload) {
	{	/* a bare ColorSpec array (no ColorTable header): value, red, green, blue */
		0, 0xFFFF, 0xFFFF, 0xFFFF;
		1, 0xFFFF, 0xFFFF, 0x5555;
		2, 0xFFFF, 0x5555, 0xFFFF;
		3, 0xFFFF, 0x5555, 0x5555;
		4, 0x5555, 0xFFFF, 0xFFFF;
		5, 0x5555, 0xFFFF, 0x5555;
		6, 0x5555, 0x5555, 0xFFFF;
		7, 0x5555, 0x5555, 0x5555;
		8, 0xAAAA, 0xAAAA, 0xAAAA;
		9, 0xAAAA, 0x5555, 0x0000;
		10, 0xAAAA, 0x0000, 0xAAAA;
		11, 0xAAAA, 0x0000, 0x0000;
		12, 0x0000, 0xAAAA, 0xAAAA;
		13, 0x0000, 0xAAAA, 0x0000;
		14, 0x0000, 0x0000, 0xAAAA;
		15, 0x0000, 0x0000, 0x0000
	}
};

resource 'DITL' (1000) {
	{
		/* [1] */
		{122, 252, 142, 312}, Button { enabled, "Done" };
		/* [2] */
		{5, 3, 37, 330}, StaticText { enabled, "   Any of the following applications or accesories will impede the performance of Gauntlet:" }, pad 0x6E;
		/* [3] */
		{45, 25, 80, 311}, StaticText { enabled, "Switcher, Tempo, MacsBugs, Ram Caches, Print Spoolers, Network Software, etc..." }, pad 0x73;
		/* [4] */
		{87, 6, 118, 317}, StaticText { enabled, "   For maximum performance you may wish to disable these items." }, pad 0x75
	}
};

resource 'DITL' (1005, "Artifacts") {
	{
		/* [1] */
		{276, 422, 296, 482}, Button { enabled, "Done" };
		/* [2] */
		{56, 9, 88, 41}, Picture { enabled, 4012 };
		/* [3] */
		{87, 8, 120, 41}, Picture { enabled, 4009 };
		/* [4] */
		{119, 8, 152, 41}, Picture { enabled, 4007 };
		/* [5] */
		{151, 8, 184, 41}, Picture { enabled, 4006 };
		/* [6] */
		{183, 8, 216, 41}, Picture { enabled, 4008 };
		/* [7] */
		{179, 289, 212, 322}, Picture { enabled, 4013 };
		/* [8] */
		{211, 289, 244, 322}, Picture { enabled, 4003 };
		/* [9] */
		{215, 8, 248, 41}, Picture { enabled, 4010 };
		/* [10] */
		{247, 7, 280, 40}, Picture { enabled, 4011 };
		/* [11] */
		{7, 122, 22, 273}, StaticText { enabled, "Treasures of Gauntlet" }, pad 0x95;
		/* [12] */
		{32, 0, 48, 61}, StaticText { enabled, "Potions:" };
		/* [13] */
		{36, 277, 51, 349}, StaticText { enabled, "Food:" }, pad 0x29;
		/* [14] */
		{149, 281, 166, 337}, StaticText { enabled, "Other:" };
		/* [15] */
		{109, 288, 142, 321}, Picture { enabled, 4005 };
		/* [16] */
		{243, 289, 276, 322}, Picture { enabled, 4004 };
		/* [17] */
		{59, 288, 92, 321}, Picture { enabled, 4001 };
		/* [18] */
		{275, 280, 294, 323}, StaticText { enabled, "" };
		/* [19] */
		{51, 40, 85, 276}, StaticText { enabled, "Magic is saved and used to damage every creature on the screen." }, pad 0x6C;
		/* [20] */
		{209, 321, 244, 489}, StaticText { enabled, "Amulets give the player temporary invisibility." }, pad 0x68;
		/* [21] */
		{87, 40, 118, 277}, StaticText { enabled, "Lightning potion improves the speed of players shots." }, pad 0x72;
		/* [22] */
		{117, 40, 150, 278}, StaticText { enabled, "Sword Potion increases the damage a player does in Hand-to-Hand." };
		/* [23] */
		{244, 321, 275, 489}, StaticText { enabled, "Keys let player open doors." }, pad 0x65;
		/* [24] */
		{149, 40, 182, 278}, StaticText { enabled, "Hand Potion lets player carry more keys and potions." };
		/* [25] */
		{182, 40, 216, 277}, StaticText { enabled, "Bullseye Potion increases the damage a player does with shots." };
		/* [26] */
		{215, 40, 249, 277}, StaticText { enabled, "Manna Potion increases the damage a player does with magic." };
		/* [27] */
		{249, 40, 282, 276}, StaticText { enabled, "Shield Potion increases the players defenses." };
		/* [28] */
		{51, 320, 100, 473}, StaticText { enabled, "All Foods increase players health by one hundred." };
		/* [29] */
		{99, 320, 148, 473}, StaticText { enabled, "Cider can be destroyed by player or monster shots." };
		/* [30] */
		{159, 321, 209, 489}, StaticText { enabled, "Poison damages player health and destroys one potion power." };
		/* [31] */
		{279, 7, 299, 41}, StaticText { enabled, " " }, pad 0x28
	}
};

resource 'DITL' (1004, "Monsters") {
	{
		/* [1] */
		{46, 9, 79, 42}, Picture { enabled, 2000 };
		/* [2] */
		{141, 9, 174, 42}, Picture { enabled, 2002 };
		/* [3] */
		{240, 13, 273, 46}, Picture { enabled, 2001 };
		/* [4] */
		{191, 14, 224, 47}, Picture { enabled, 2003 };
		/* [5] */
		{94, 9, 127, 42}, Picture { enabled, 2004 };
		/* [6] */
		{0, 8, 33, 41}, Picture { enabled, 2005 };
		/* [7] */
		{0, 135, 16, 309}, StaticText { enabled, "The Monsters of Gauntlet" };
		/* [8] */
		{20, 53, 54, 490}, StaticText { enabled, "Stay away from GHOSTS. They will hit only once, then disappear. That one hit can hurt a lot, so shoot them, don't run into them!" };
		/* [9] */
		{54, 53, 88, 489}, StaticText { enabled, "GRUNTS will immediately move up and attack you with their clubs.  Either fight them hand-to-hand or shoot them from a distance." }, pad 0x2D;
		/* [10] */
		{32, 0, 47, 50}, StaticText { enabled, "Ghost" }, pad 0x73;
		/* [11] */
		{78, 3, 94, 49}, StaticText { enabled, "Grunt" }, pad 0x73;
		/* [12] */
		{126, 0, 140, 54}, StaticText { enabled, "Demons" };
		/* [13] */
		{173, 0, 189, 58}, StaticText { enabled, "Lobber" };
		/* [14] */
		{223, 0, 239, 60}, StaticText { enabled, "Sorcerer" };
		/* [15] */
		{272, 9, 288, 50}, StaticText { enabled, "Death" }, pad 0x65;
		/* [16] */
		{88, 53, 139, 489}, StaticText { enabled, "DEMONS will shoot fireballs at you from a distance, and they will bite fiercely when they get in range. The fireballs are far more harmful than their bites. Fight them hand-to-hand or shoot them." }, pad 0x68;
		/* [17] */
		{139, 60, 190, 484}, StaticText { enabled, "LOBBERS attack by throwing rocks over the tops of the dungeons walls.  They run away, so if you intend to fight them you will have to corner them." };
		/* [18] */
		{190, 60, 241, 489}, StaticText { enabled, "SORCERERS can disappear while moving. They will attack evasively by flickering in and out of sight. They are immune to attack when invisible.  Fight them hand-to-hand or shoot them." }, pad 0x68;
		/* [19] */
		{241, 60, 292, 490}, StaticText { enabled, "The Dark Prince drains health from you. He will steal up to 200 points from you, then dissolve. DEATH cannot be killed by any weapon except magic." };
		/* [20] */
		{278, 360, 298, 420}, Button { enabled, "Next" };
		/* [21] */
		{278, 425, 298, 485}, Button { enabled, "Done" }
	}
};

resource 'DITL' (1003, "Characters") {
	{
		/* [1] */
		{2, 0, 300, 490}, Picture { enabled, 5005 };
		/* [2] */
		{4, 426, 24, 486}, Button { enabled, "Done" };
		/* [3] */
		{4, 357, 24, 417}, Button { enabled, "Next" };
		/* [4] */
		{284, 59, 300, 105}, RadioButton { enabled, "Two" }, pad 0x77;
		/* [5] */
		{284, 203, 300, 251}, RadioButton { enabled, "Two" }, pad 0x77;
		/* [6] */
		{284, 299, 300, 344}, RadioButton { enabled, "Two" }, pad 0x77;
		/* [7] */
		{284, 376, 300, 423}, RadioButton { enabled, "Two" }, pad 0x6E;
		/* [8] */
		{269, 59, 285, 103}, RadioButton { enabled, "One" }, pad 0x6E;
		/* [9] */
		{267, 203, 285, 248}, RadioButton { enabled, "One" }, pad 0x6E;
		/* [10] */
		{268, 299, 285, 344}, RadioButton { enabled, "One" }, pad 0x6E;
		/* [11] */
		{267, 376, 284, 424}, RadioButton { enabled, "One" }, pad 0x77;
		/* [12] */
		{17, 0, 36, 138}, RadioButton { enabled, "Two Player Game" }, pad 0x6E;
		/* [13] */
		{0, 0, 18, 130}, RadioButton { enabled, "One Player Game" }, pad 0x75
	}
};

resource 'DITL' (1001, "About") {
	{
		/* [1] */
		{0, 0, 145, 249}, Picture { enabled, 5004 }
	}
};

resource 'DITL' (2000) {
	{
		/* [1] */
		{18, 69, 33, 221}, StaticText { enabled, "Please insert the disk:" }, pad 0x44;
		/* [2] */
		{10, 15, 42, 47}, Icon { enabled, 1001 };
		/* [3] */
		{49, 118, 64, 195}, StaticText { enabled, "Gaunt Data" }
	}
};

resource 'DITL' (5000) {
	{
		/* [1] */
		{0, 0, 33, 258}, StaticText { enabled, "There is insufficient space to save this game.  Try again with a different disk." }
	}
};

resource 'DITL' (6000) {
	{
		/* [1] */
		{15, 18, 47, 50}, Icon { enabled, 1000 };
		/* [2] */
		{9, 62, 27, 218}, StaticText { enabled, "Please insert the disk:" }, pad 0x6A;
		/* [3] */
		{30, 78, 46, 200}, StaticText { enabled, "Gauntlet Disk Two" }, pad 0x61
	}
};

resource 'DITL' (1002) {
	{
		/* [1] */
		{0, 0, 297, 494}, Picture { enabled, 11000 };
		/* [2] */
		{236, 419, 256, 479}, Button { enabled, "Done" };
		/* [3] */
		{205, 419, 225, 479}, Button { enabled, "Next" };
		/* [4] */
		{90, 125, 110, 174}, RadioButton { enabled, "One" };
		/* [5] */
		{90, 335, 110, 383}, RadioButton { enabled, "One" }, pad 0x20;
		/* [6] */
		{205, 125, 225, 174}, RadioButton { enabled, "One" }, pad 0x72;
		/* [7] */
		{205, 335, 225, 388}, RadioButton { enabled, "One" }, pad 0x61;
		/* [8] */
		{110, 125, 130, 172}, RadioButton { enabled, "Two" };
		/* [9] */
		{110, 335, 130, 383}, RadioButton { enabled, "Two" }, pad 0x6F;
		/* [10] */
		{225, 125, 245, 181}, RadioButton { enabled, "Two" }, pad 0x20;
		/* [11] */
		{225, 335, 245, 390}, RadioButton { enabled, "Two" }, pad 0x75
	}
};

resource 'DLOG' (1000) {
	{96, 92, 246, 420},
	dBoxProc,
	visible,
	goAway,
	0x0,
	1000,
	"New Dialog"
};

resource 'DLOG' (1005, "Help Treasure") {
	{30, 10, 330, 500},
	dBoxProc,
	visible,
	goAway,
	0x0,
	1005,
	"New Dialog"
};

resource 'DLOG' (1004, "Help Monsters") {
	{30, 10, 330, 500},
	dBoxProc,
	visible,
	goAway,
	0x0,
	1004,
	"New Dialog"
};

resource 'DLOG' (1003, "Help Characters") {
	{30, 10, 330, 500},
	dBoxProc,
	visible,
	goAway,
	0x0,
	1003,
	"New Dialog"
};

resource 'DLOG' (1002, "Help Controls") {
	{30, 10, 330, 504},
	dBoxProc,
	visible,
	goAway,
	0x0,
	1002,
	"New Dialog"
};

resource 'DLOG' (1001, "About") {
	{40, 40, 185, 289},
	dBoxProc,
	visible,
	goAway,
	0x0,
	1001,
	"New Dialog"
};

resource 'DLOG' (2000, "Load Data") {
	{60, 120, 158, 405},
	dBoxProc,
	visible,
	goAway,
	0x0,
	2000,
	"New Dialog"
};

resource 'DLOG' (5000) {
	{88, 102, 128, 364},
	dBoxProc,
	visible,
	goAway,
	0x0,
	5000,
	"New Dialog"
};

resource 'DLOG' (6000) {
	{40, 40, 98, 264},
	dBoxProc,
	visible,
	goAway,
	0x0,
	6000,
	"New Dialog"
};

data 'FONT' (786, purgeable) {
	$"9001 0009 00D9 0014 0000 FFEF 0014 0014"
	$"0588 0011 0003 0003 003C 0000 0000 0000"
	$"0000 0000 0000 0000 0000 0000 0000 0000"
	$"0000 0000 0000 0000 0000 0000 0000 0000"
	$"0000 0000 0000 0000 0000 0000 0000 0000"
	$"0000 0000 0000 0000 0000 0000 0000 0000"
	$"0000 0000 0000 000F C003 C000 0000 0000"
	$"0000 0000 0000 0000 0000 0000 0000 0000"
	$"0000 0000 0000 0000 0000 0000 0000 0000"
	$"0000 0000 0880 8000 0060 0000 0200 0000"
	$"0020 0000 0020 0400 2080 0000 1000 0000"
	$"0000 1E20 2000 2080 0004 0010 0040 0B00"
	$"91E0 00A0 0080 0308 0030 03C0 4000 7800"
	$"9000 0000 0000 8060 4104 2082 0000 103F"
	$"A007 C000 0040 0000 0080 0080 0020 0800"
	$"0000 0000 0000 0000 0000 0000 0000 0008"
	$"C000 0000 0000 0000 0000 2210 1100 88C1"
	$"00F0 1011 8A80 0000 0041 0103 E070 061F"
	$"C1C3 FC78 3C00 0020 07E0 7F47 CF82 707F"
	$"804E 003D 0FE3 F40F 23F9 8F40 1F20 079C"
	$"8C78 07F0 E480 FE07 3803 E40F C27F 08F0"
	$"E38E 71C7 1E3C 3FF8 1000 C000 0380 0200"
	$"01C0 0903 1A40 5000 0000 0000 0000 0000"
	$"0004 0400 0000 0035 3000 0011 4450 007F"
	$"FE00 7738 3301 F1E2 0138 3823 C700 0000"
	$"00C3 C387 30F8 0E1F 83F7 F89C 5E00 0070"
	$"1C70 C3CE 99C4 FC3F E09F E1FF 1D77 E81B"
	$"647E 1E80 3E40 0DFF 1EFC 0D79 F5C1 AF0F"
	$"7C07 F83F FCFF 19E9 E75D 73C7 E74E 7FF8"
	$"1800 C000 0180 0700 03E0 0602 1180 3000"
	$"0000 0000 0000 0008 0008 0800 0000 0063"
	$"1800 0022 EEB8 0040 0200 FF39 FFE2 F276"
	$"0310 3843 DFC0 0000 00C7 E786 19C4 161F"
	$"04E8 110E 8F00 00F8 3039 9EC9 B0C9 580D"
	$"712B C1BE 2D3C 5893 640A 2698 42C0 14D7"
	$"2F9E 1D3A 77E3 A713 5E08 7065 F915 3D6A"
	$"6F4D 34EB 83C7 40D8 0800 C000 0180 0780"
	$"0340 0600 0180 3000 0000 0000 0000 0010"
	$"0018 1800 0000 0063 1800 0066 6798 0040"
	$"0200 7213 FFC4 A636 0320 10C1 E701 0000"
	$"018C F186 1886 2610 0840 338D 8700 013C"
	$"611D 3CC1 B0DB 4015 3368 81B0 4D10 D9C3"
	$"6716 06BC 06C0 34D3 06AF 2D1C 3C75 A383"
	$"4E0C 2089 2025 5868 734D 30E9 0343 0198"
	$"0C00 C000 6590 61C0 4300 9622 1180 3111"
	$"0440 2110 4088 10B0 4138 9888 4120 8863"
	$"1800 0077 45D0 D840 0200 7210 660C 872C"
	$"03C0 1180 EA83 0000 0188 7188 184E 4613"
	$"0800 23C9 8348 001C C38F 24C1 B493 4035"
	$"1A69 07BE 4D20 DAE3 6336 06CC 06C0 34D3"
	$"06C7 6D3C 343D A783 460E 401B 206D 1869"
	$"E34D 3070 035F 0318 0400 C000 F9B8 F0E8"
	$"E301 E677 399C 33BB 8EE8 73B8 E1DC 3F7C"
	$"E31C 5DDC C371 9C63 1800 0022 88A1 DC40"
	$"0200 7000 660C F3CC 0180 0180 E203 0000"
	$"0318 3980 381C 8617 98C0 61F1 C7FD FE0D"
	$"85C7 08E1 B533 4035 7E6B CFBC CD70 DC63"
	$"6036 0688 06C0 34D3 069F 6D4C 75FD A983"
	$"4417 FC13 20CD 186A 634D 3070 0363 3FF8"
	$"0600 C001 39DD B971 7FC2 E6FE 1DBE 37FF"
	$"DFF0 FDDD F3EE 4F31 E78C 6EED E7F3 AE63"
	$"1800 0000 0001 FC40 0200 7003 FF8D B198"
	$"03C7 0300 6003 0000 0318 1980 7039 061F"
	$"D9E0 60F9 EB4B FC09 08C6 88C7 B7B3 4035"
	$"9E6F D1B0 CDF8 D863 6036 0690 06C0 75FB"
	$"06A3 6D8C B63D B183 4833 FE33 20CD 186C"
	$"634D 31FF 034F 0E18 0600 C002 198F 9237"
	$"330C 6736 0DCC 3199 8671 398F 38C6 C230"
	$"630C 6CCE 6535 C643 0804 0080 0000 5040"
	$"0200 2007 FF0E B019 84EF C300 601F F0FE"
	$"0618 1980 E01D FF11 FAF0 C07C F300 0013"
	$"18C6 50CF B4F3 4075 1E68 01B0 CD38 D863"
	$"6036 06A0 06C0 F7F3 06C2 6D3D F4FD A783"
	$"5039 0733 20CD 1869 E34D 33FE 0353 7FD8"
	$"0300 C001 198D 8633 230C 6636 0D88 3199"
	$"8633 198F 1CC4 C430 630C 6CCC 6831 C483"
	$"05FD FF80 0001 FC40 0200 2000 CC0C B033"
	$"C871 8700 603F E1FC 0618 1981 C00E FF80"
	$"FC70 C09E 6301 FE23 18C6 3FC9 B4FB 40F5"
	$"7F68 01B0 CD18 D863 6036 06F0 06C1 34D3"
	$"0686 6D4C F53D A983 781F E33B 20CD 186A"
	$"634D 3038 0367 1C18 0300 C000 F98D 8633"
	$"430C 6636 0D90 3199 8633 198F 18C0 EE30"
	$"630C 6CCC 3031 8843 0BFB FF00 0001 DC40"
	$"0200 2000 8800 B034 F838 0600 E003 0000"
	$"0C18 1983 0086 0610 7831 C10E 0203 FC43"
	$"18C6 3FC1 B4FA 4135 9F48 01B0 E918 D863"
	$"6036 06B8 06D0 34D3 0684 6988 763D 3103"
	$"5C0F F33A 20E9 186C 434D 305C 0346 3818"
	$"0180 C001 198D 8633 830C 6636 0DB8 3199"
	$"8633 198F 18C0 7F30 630C 6CCC 3031 9C63"
	$"1A02 0000 0000 D840 0200 0001 1004 B06C"
	$"7C5C 0600 C003 0000 0C0C 1186 05C6 0638"
	$"7C31 C386 4200 0043 1DC4 40C1 A4DC 4235"
	$"1B88 41B0 7110 D863 6036 0D1C 868C 34D3"
	$"068C 7118 343E 2306 8E44 331C 2271 3868"
	$"834D 205C 034C 3038 0180 C003 198D 8733"
	$"830C E636 0DDC 3199 8633 198F 18C0 2730"
	$"630C 6CCC 3831 3E63 1800 0000 0004 0140"
	$"0200 2000 000E B06E 5E8E 8600 C003 0400"
	$"980E 3194 1BE4 067C 5E21 C3C6 E448 0001"
	$"8EC8 F1C1 9EDE 4C25 13C9 81B0 7920 D86F"
	$"6036 1B9F 070E 34DB 0688 3930 F777 260D"
	$"CF9F B21E 2C79 5EF9 07DF 468E 47F0 6FD8"
	$"0080 C003 99CD CFB7 CB2F E636 0D8C 3199"
	$"8633 9BDF 19E0 4330 730E 4CCE 5932 0F63"
	$"1800 0000 0007 8F40 0200 7000 001F E0C7"
	$"8F07 8701 8002 0E01 D807 63EF F8F8 079F"
	$"8F41 F1E5 F8FC 0041 C470 FAD3 3F0F F84F"
	$"E1FF 01B0 3FC0 D8DE 6034 37EE 0F9C 35F3"
	$"469C BFE1 F7E7 FF5B F73F E40F F83F 9C3E"
	$"03EF 8F8F 8C00 7FD8 00C0 C003 FBF3 F3E1"
	$"F3C7 6F37 8FEF F399 A7BD D1FF B8F8 F272"
	$"7FDF 9EEF 9E3C 0763 1800 0000 0003 DE40"
	$"0200 2000 0013 C0C3 0603 0701 8000 0600"
	$"9003 C1CD F070 070F 0781 E0F8 704C 00E0"
	$"F000 9CE4 7E03 E09F C07C 0160 0F81 B193"
	$"C02C 41C4 1878 E8E3 9D1F 0F82 37C1 F3A0"
	$"E220 F803 E00F 081C 01C7 0907 9838 FF98"
	$"0040 C001 DCE0 E1C0 E782 6637 0DC6 39DD"
	$"C738 E1B9 D871 FC3C 3B87 073B 0C38 0E63"
	$"1800 0000 0000 2040 0200 0000 0000 8080"
	$"0400 0783 0000 0400 2000 8088 E020 0206"
	$"0100 C070 2008 0040 7E00 4848 8000 0020"
	$"0000 01C0 0003 E301 83D8 0080 2031 F041"
	$"3E0E 0000 3480 0000 4021 3000 0000 0008"
	$"0082 0103 18FC 8118 0020 FFFC 8840 4080"
	$"4104 E462 0884 1088 8210 4190 9820 1818"
	$"1102 0212 0820 3C32 B000 0000 0000 207F"
	$"FE00 0000 0000 8000 0000 03C2 0000 0800"
	$"0000 0000 0000 0000 0000 0000 0010 0000"
	$"3C00 0008 0000 0000 0000 0780 0004 0200"
	$"07F0 0000 0001 0000 2000 0000 3400 0000"
	$"001E 0000 0000 0000 0000 0000 1FC4 001F"
	$"000F C000 0000 0000 000F C0C0 1000 0000"
	$"0000 0180 1800 0000 0000 0000 0042 400C"
	$"4000 0000 0000 0000 0000 0000 0000 0000"
	$"0000 03C4 0000 0000 0000 0000 0000 0000"
	$"0000 0000 0000 0000 0800 0000 0000 0000"
	$"0000 0E00 0000 0100 08C0 0000 0000 0000"
	$"0000 0000 3C00 0000 0000 0000 0000 0000"
	$"0000 0000 0F08 001E 001F 8000 0000 0000"
	$"001F 8100 6000 0000 0000 0380 1C00 0000"
	$"0000 0000 0046 4400 0000 0000 0000 0000"
	$"0000 0000 0000 0000 0000 0188 0000 0000"
	$"0000 0000 0000 0000 0000 0000 0000 0000"
	$"0000 0000 0000 0000 0000 1000 0000 0000"
	$"0000 0000 0000 0000 0000 0000 0000 0000"
	$"0000 0000 0000 0000 0000 0000 0000 0000"
	$"0000 0000 0000 0000 0000 0000 0000 0000"
	$"0000 0040 2000 0000 0000 0000 003C 3800"
	$"0000 0000 0000 0000 0000 0000 0000 0000"
	$"0000 0000 0000 0000 0000 0000 0000 0000"
	$"0000 0000 0000 0000 0000 0000 0000 0000"
	$"0000 0000 0000 0000 0000 0000 0005 000D"
	$"001B 0025 0033 0042 0045 004C 0053 005A"
	$"0064 0067 006F 0072 007B 0085 008C 0096"
	$"009F 00A9 00B3 00BC 00C6 00CF 00D8 00DB"
	$"00DE 00DE 00E7 00E7 00EE 00FF 010C 011A"
	$"0127 0135 0143 0150 015D 016B 0174 0181"
	$"0191 019F 01B2 01C1 01CE 01DC 01EA 01FA"
	$"0208 0217 0227 0233 0244 0252 0260 026B"
	$"0272 027B 0282 0282 028E 028E 0296 029E"
	$"02A5 02AD 02B5 02BB 02C4 02CC 02D1 02D6"
	$"02E0 02E5 02F3 02FE 0305 030E 0316 031F"
	$"0329 032F 033A 0343 034E 0358 0361 0368"
	$"036D 0371 0376 0376 0376 0376 0376 0376"
	$"0376 0376 0376 0376 0376 0376 0376 0376"
	$"0376 0376 0376 0376 0376 0376 0376 0376"
	$"0376 0376 0376 0376 0376 0376 0376 0376"
	$"0376 0376 0376 0376 0376 0376 0376 0376"
	$"0376 0376 0376 0376 0376 0376 0376 0376"
	$"0376 0376 0376 0376 0376 0376 0376 0376"
	$"0376 0376 0376 0376 0376 0376 0376 0376"
	$"0376 0376 0376 0376 0376 0376 0376 0376"
	$"0376 0376 0376 0376 0376 0376 0376 0376"
	$"0376 0376 0376 0376 0376 037E 0389 0390"
	$"0397 039A 039D 039D 039D 039D 03A8 03B8"
	$"0B0B FFFF FFFF FFFF 0101 FFFF FFFF FFFF"
	$"FFFF FFFF FFFF FFFF FFFF FFFF FFFF FFFF"
	$"FFFF FFFF FFFF FFFF FFFF FFFF FFFF 0606"
	$"0107 010A 0110 010B 0110 0111 0105 0109"
	$"0109 0109 020E 0106 010A 0105 010B 010C"
	$"030C 010C 010C 010C 010C 010C 010C 010C"
	$"010C 0105 0105 FFFF 020D FFFF 020A 0114"
	$"010E 0110 010F 0110 010F 000D 010F 0110"
	$"010B 000D 0010 000E 0114 0010 010F 0110"
	$"0110 0010 0110 0010 0111 010E 0013 000E"
	$"0110 010D 0109 010B 0109 FFFF 000C FFFF"
	$"0009 0009 0008 0009 0009 0007 000A 0009"
	$"0107 0007 000B 0006 000F 000C 0008 000A"
	$"010A 000A 000A 0107 000B 000A 000C 000B"
	$"000A 0109 0108 0106 0208 FFFF FFFF FFFF"
	$"FFFF FFFF FFFF FFFF FFFF FFFF FFFF FFFF"
	$"FFFF FFFF FFFF FFFF FFFF FFFF FFFF FFFF"
	$"FFFF FFFF FFFF FFFF FFFF FFFF FFFF FFFF"
	$"FFFF FFFF FFFF FFFF FFFF FFFF FFFF FFFF"
	$"FFFF FFFF FFFF FFFF FFFF FFFF FFFF FFFF"
	$"FFFF FFFF FFFF FFFF FFFF FFFF FFFF FFFF"
	$"FFFF FFFF FFFF FFFF FFFF FFFF FFFF FFFF"
	$"FFFF FFFF FFFF FFFF FFFF FFFF FFFF FFFF"
	$"FFFF FFFF FFFF FFFF FFFF FFFF FFFF FFFF"
	$"FFFF FFFF FFFF FFFF FFFF FFFF FFFF 010A"
	$"010D 010A 020A 0106 0206 FFFF FFFF FFFF"
	$"020E 0010 0000 0000 0000 0000 0000 0000"
	$"0000 0000 0000 0000 0000 0000 0000 0000"
	$"0000 0000 0000 0000 0000 0000 0000 0000"
	$"0000 0000 0000 020E 0205 010C 0111 020F"
	$"0110 0205 0212 0212 0107 050A 0D05 0902"
	$"0D03 0110 020F 020F 020F 0110 0110 0110"
	$"0110 020F 020F 0110 060A 060C 0000 0705"
	$"0000 020F 0211 0110 0111 010F 0110 010F"
	$"0113 010F 0112 0110 0112 0110 0110 0111"
	$"0111 010F 0112 010F 0110 0210 020E 010F"
	$"0110 0110 0110 0211 0110 0013 0110 0013"
	$"0000 1001 0000 050C 0110 050C 020F 050C"
	$"0110 050E 0112 020F 0211 0110 0110 050C"
	$"050C 050C 050F 050F 050C 050C 030E 050C"
	$"020F 020F 050C 050F 050F 0111 0111 0111"
	$"0000 0000 0000 0000 0000 0000 0000 0000"
	$"0000 0000 0000 0000 0000 0000 0000 0000"
	$"0000 0000 0000 0000 0000 0000 0000 0000"
	$"0000 0000 0000 0000 0000 0000 0000 0000"
	$"0000 0000 0000 0000 0000 0000 0000 0000"
	$"0000 0000 0000 0000 0000 0000 0000 0000"
	$"0000 0000 0000 0000 0000 0000 0000 0000"
	$"0000 0000 0000 0000 0000 0000 0000 0000"
	$"0000 0000 0000 0000 0000 0000 0000 0000"
	$"0000 0000 0000 0000 0000 0000 0000 0000"
	$"0000 0000 0804 0804 0205 0205 0205 0205"
	$"0000 0000 0000 050C 020F 03A5"
};

data 'FONT' (768, "London") {
	$""
};

resource 'FREF' (1000) {
	'APPL', 1, ""
};

resource 'FREF' (1001) {
	'GNSG', 2, ""
};

data 'ICN#' (1001) {
	$"1AAA AAB8"
	$"3555 557C"
	$"6AAA AAAA"
	$"D550 1557"
	$"0007 C000"
	$"AAA2 8AAA"
	$"0001 0000"
	$"AAA8 2AAA"
	$"FFFF FFFF"
	$"0FFF FFEF"
	$"0B3C C3DF"
	$"073C E3CF"
	$"02FF FFCF"
	$"09F7 FDEF"
	$"03FF FCCF"
	$"0BFF DCEF"
	$"03EF 330F"
	$"09DF B12F"
	$"033C FCCF"
	$"0B3C FCEF"
	$"0000 000F"
	$"0AA2 AAAE"
	$"0AA2 AAAC"
	$"0551 5558"
	$"02A8 2AB0"
	$"0154 9560"
	$"0000 0000"
	$"0000 0000"
	$"0200 1800"
	$"0004 0800"
	$"0020 0004"
	$"2000 8080"
	$"1FFF FFF8"
	$"3FFF FFFC"
	$"7FFF FFFE"
	$"FFFF FFFF"
	$"FFFF FFFF"
	$"FFFF FFFF"
	$"FFFF FFFF"
	$"FFFF FFFF"
	$"FFFF FFFF"
	$"0FFF FFFF"
	$"0FFF FFFF"
	$"0FFF FFFF"
	$"0FFF FFFF"
	$"0FFF FFFF"
	$"0FFF FFFF"
	$"0FFF FFFF"
	$"0FFF FFFF"
	$"0FFF FFFF"
	$"0FFF FFFF"
	$"0FFF FFFF"
	$"0FFF FFFF"
	$"0FFF FFFE"
	$"0FFF FFFC"
	$"07FF FFF8"
	$"03FF FFF0"
	$"01FF FFE0"
	$"0000 0000"
	$"0000 0000"
	$"0000 0000"
	$"0000 0000"
	$"0000 0000"
	$"0000 0000"
};

data 'ICN#' (100) {
	$"0002 3000"
	$"0003 3800"
	$"0009 B800"
	$"000E FC00"
	$"0004 7C00"
	$"0008 BE00"
	$"0000 7E00"
	$"0008 BF00"
	$"0001 6F00"
	$"000A BF80"
	$"0004 5F80"
	$"0008 AFC0"
	$"0010 1FE0"
	$"0020 2FF0"
	$"0040 16F8"
	$"0080 2BFC"
	$"0100 157E"
	$"0200 2ABF"
	$"040A A55F"
	$"080F FAAF"
	$"1150 1917"
	$"22A0 2E2B"
	$"46F4 6C47"
	$"8BF8 BC8B"
	$"1F00 0007"
	$"BF00 002B"
	$"1FC0 0007"
	$"AFC0 002B"
	$"0700 0047"
	$"8B00 008B"
	$"5000 0014"
	$"A000 0028"
	$"0006 3000"
	$"0007 3800"
	$"000F B800"
	$"000F FC00"
	$"000F FC00"
	$"000F FE00"
	$"000F FE00"
	$"000F FF00"
	$"000F FF00"
	$"000F FF80"
	$"000F FF80"
	$"000F FFC0"
	$"001F FFE0"
	$"003F FFF0"
	$"007F FFF8"
	$"00FF FFFC"
	$"01FF FFFE"
	$"03FF FFFF"
	$"07FF FFFF"
	$"0FFF FFFF"
	$"1FFF FFFF"
	$"3FFF FFFF"
	$"7FFF FFFF"
	$"FFFF FFFF"
	$"FF00 00FF"
	$"FF00 00FF"
	$"FFC0 00FF"
	$"FFC0 00FF"
	$"FF00 00FF"
	$"FB00 00FF"
	$"F000 007C"
	$"E000 0038"
};

resource 'IRON' (0) {
	"Gauntlet ©1985, 1989 Tengen "
};

resource 'MBAR' (1000, preload) {
	{ 1000, 1001, 1002 }
};

resource 'MENU' (1000, preload) {
	1, textMenuProc, 0xFFFFFFF7, "\0x14",
	{
		"About Gauntlet", noIcon, noKey, noMark, plain;
		"Title Screen", noIcon, noKey, noMark, plain;
		"-", noIcon, noKey, noMark, plain
	}
};

resource 'MENU' (1001, preload) {
	2, textMenuProc, 0xFFFFFF31, "File",
	{
		"Resume", noIcon, "R", noMark, plain;
		"Resurrect", noIcon, "Z", noMark, plain;
		"-", noIcon, noKey, noMark, plain;
		"New Game", noIcon, "N", noMark, plain;
		"Load Game", noIcon, "L", noMark, plain;
		"Save Game", noIcon, "S", noMark, plain;
		"-", noIcon, noKey, noMark, plain;
		"Quit", noIcon, "Q", noMark, plain
	}
};

resource 'MENU' (1002, preload) {
	3, textMenuProc, 0xFFFFFFFF, "Options",
	{
		"Characters", noIcon, noKey, noMark, plain;
		"Controls", noIcon, noKey, noMark, plain;
		"Monsters", noIcon, noKey, noMark, plain;
		"Treasure", noIcon, noKey, noMark, plain
	}
};

read 'PICT' (5005) "rsrc/PICT_5005.png";
read 'PICT' (9101) "rsrc/PICT_9101.png";
read 'PICT' (9102) "rsrc/PICT_9102.png";
read 'PICT' (9103) "rsrc/PICT_9103.png";
read 'PICT' (9100) "rsrc/PICT_9100.png";
read 'PICT' (9108) "rsrc/PICT_9108.png";
read 'PICT' (9104) "rsrc/PICT_9104.png";
read 'PICT' (9107) "rsrc/PICT_9107.png";
read 'PICT' (9106) "rsrc/PICT_9106.png";
read 'PICT' (2000, purgeable) "rsrc/PICT_2000.png";
read 'PICT' (2001, purgeable) "rsrc/PICT_2001.png";
read 'PICT' (2002, purgeable) "rsrc/PICT_2002.png";
read 'PICT' (2003, purgeable) "rsrc/PICT_2003.png";
read 'PICT' (2004, purgeable) "rsrc/PICT_2004.png";
read 'PICT' (2005, purgeable) "rsrc/PICT_2005.png";
read 'PICT' (4000, purgeable) "rsrc/PICT_4000.png";
read 'PICT' (4001, purgeable) "rsrc/PICT_4001.png";
read 'PICT' (4002, purgeable) "rsrc/PICT_4002.png";
read 'PICT' (4003, purgeable) "rsrc/PICT_4003.png";
read 'PICT' (4004, purgeable) "rsrc/PICT_4004.png";
read 'PICT' (4005, purgeable) "rsrc/PICT_4005.png";
read 'PICT' (4006, purgeable) "rsrc/PICT_4006.png";
read 'PICT' (4007, purgeable) "rsrc/PICT_4007.png";
read 'PICT' (4009, purgeable) "rsrc/PICT_4009.png";
read 'PICT' (4010, purgeable) "rsrc/PICT_4010.png";
read 'PICT' (4011, purgeable) "rsrc/PICT_4011.png";
read 'PICT' (4012, purgeable) "rsrc/PICT_4012.png";
read 'PICT' (4013, purgeable) "rsrc/PICT_4013.png";
read 'PICT' (12000, preload) "rsrc/PICT_12000.png";
read 'PICT' (5003) "rsrc/PICT_5003.png";
read 'PICT' (5004) "rsrc/PICT_5004.png";
read 'PICT' (4008) "rsrc/PICT_4008.png";
read 'PICT' (11000) "rsrc/PICT_11000.png";
data 'ICON' (1000, purgeable) {
	$"7FFF FFF0"
	$"8080 0208"
	$"8000 A004"
	$"8080 0202"
	$"8001 1002"
	$"8080 0202"
	$"8001 1002"
	$"8080 0202"
	$"8000 A002"
	$"8080 0202"
	$"802A A802"
	$"8000 0002"
	$"8000 0002"
	$"8000 0002"
	$"8000 0002"
	$"82AA AA82"
	$"8000 0002"
	$"8800 0022"
	$"8000 0002"
	$"8800 0022"
	$"8000 0002"
	$"8800 0022"
	$"8000 0002"
	$"8800 0022"
	$"8000 0002"
	$"8800 0022"
	$"8000 0002"
	$"8800 0022"
	$"8000 0002"
	$"8800 0022"
	$"8000 0002"
	$"7FFF FFFC"
};

read 'maps' (26691, "Title", preload) "rsrc/Title.png", 512, 342, 1, 1;
read 'maps' (1807, "MazeMaps") "rsrc/MazeMaps.png", 24, 24, 47, 1;
read 'maps' (90, "ObjPicMaps") "rsrc/ObjPicMaps.png", 32, 32, 22, 1;
read 'maps' (29250, "ObjShdMaps") "rsrc/ObjShdMaps.png", 32, 32, 22, 1;
read 'maps' (20885, "ShotPicMaps") "rsrc/ShotPicMaps.png", 32, 32, 56, 1;
read 'maps' (31990, "ShotShdMaps") "rsrc/ShotShdMaps.png", 32, 32, 56, 1;
read 'maps' (8254, "PointerMaps") "rsrc/PointerMaps.png", 32, 32, 1, 1;
read 'maps' (21584, "PointerShdw") "rsrc/PointerShdw.png", 32, 32, 1, 1;
read 'maps' (20343, "SymbolMaps") "rsrc/SymbolMaps.png", 16, 16, 10, 1;
read 'maps' (29885, "NumberMaps") "rsrc/NumberMaps.png", 16, 16, 10, 1;
read 'maps' (18889, "GhostPicMaps") "rsrc/GhostPicMaps.png", 32, 32, 24, 1;
read 'maps' (24085, "GhostShdMaps") "rsrc/GhostShdMaps.png", 32, 32, 24, 1;
read 'maps' (468, "GruntPicMaps") "rsrc/GruntPicMaps.png", 32, 32, 24, 1;
read 'maps' (22541, "GruntShdMaps") "rsrc/GruntShdMaps.png", 32, 32, 24, 1;
read 'maps' (8549, "SorcrPicMaps") "rsrc/SorcrPicMaps.png", 32, 32, 24, 1;
read 'maps' (6712, "SorcrShdMaps") "rsrc/SorcrShdMaps.png", 32, 32, 24, 1;
read 'maps' (31949, "DeathPicMaps") "rsrc/DeathPicMaps.png", 32, 32, 24, 1;
read 'maps' (32415, "DeathShdMaps") "rsrc/DeathShdMaps.png", 32, 32, 24, 1;
read 'maps' (1691, "LobbrPicMaps") "rsrc/LobbrPicMaps.png", 32, 32, 24, 1;
read 'maps' (2340, "LobbrShdMaps") "rsrc/LobbrShdMaps.png", 32, 32, 24, 1;
read 'maps' (3810, "DemonPicMaps") "rsrc/DemonPicMaps.png", 32, 32, 24, 1;
read 'maps' (29631, "DemonShdMaps") "rsrc/DemonShdMaps.png", 32, 32, 24, 1;
read 'maps' (28860, "ElfPicMaps") "rsrc/ElfPicMaps.png", 32, 32, 32, 1;
read 'maps' (23514, "ElfShdMaps") "rsrc/ElfShdMaps.png", 32, 32, 32, 1;
read 'maps' (20681, "ValPicMaps") "rsrc/ValPicMaps.png", 32, 32, 32, 1;
read 'maps' (30750, "ValShdMaps") "rsrc/ValShdMaps.png", 32, 32, 32, 1;
read 'maps' (11474, "WarPicMaps") "rsrc/WarPicMaps.png", 32, 32, 32, 1;
read 'maps' (18250, "WarShdMaps") "rsrc/WarShdMaps.png", 32, 32, 32, 1;
read 'maps' (25548, "WizPicMaps") "rsrc/WizPicMaps.png", 32, 32, 32, 1;
read 'maps' (15744, "WizShdMaps") "rsrc/WizShdMaps.png", 32, 32, 32, 1;
read 'maps' (25357, "Floor0") "rsrc/Floor0.png", 24, 24, 22, 1;
read 'maps' (10923, "Floor1") "rsrc/Floor1.png", 24, 24, 22, 1;
read 'maps' (31407, "Floor2") "rsrc/Floor2.png", 24, 24, 22, 1;
read 'maps' (21885, "Floor3") "rsrc/Floor3.png", 24, 24, 22, 1;
read 'maps' (6003, "Floor4") "rsrc/Floor4.png", 24, 24, 22, 1;
read 'maps' (13488, "Floor5") "rsrc/Floor5.png", 24, 24, 22, 1;
read 'maps' (23197, "Floor6") "rsrc/Floor6.png", 24, 24, 22, 1;
read 'maps' (4954, "Floor7") "rsrc/Floor7.png", 24, 24, 22, 1;
read 'maps' (21887, "Wall0") "rsrc/Wall0.png", 24, 24, 19, 1;
read 'maps' (5792, "Wall1") "rsrc/Wall1.png", 24, 24, 19, 1;
read 'maps' (12652, "Wall2") "rsrc/Wall2.png", 24, 24, 19, 1;
read 'maps' (16113, "Wall3") "rsrc/Wall3.png", 24, 24, 19, 1;
read 'maps' (31692, "Wall4") "rsrc/Wall4.png", 24, 24, 19, 1;
read 'maps' (26999, "Wall5") "rsrc/Wall5.png", 24, 24, 19, 1;
resource 'SIZE' (0) {
	0x0000,	/* flags */
	675840,	/* preferred size */
	675840	/* minimum size */
};

