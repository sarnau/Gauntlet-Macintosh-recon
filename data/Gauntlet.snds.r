/* Gauntlet.snds: the sound file, the same on both disks. Compiled by tools/rez.py; each GSND is read
   from its WAV in sounds/ (tools/gsnd2wav.py made them from this file), with the rate the WAV
   cannot hold exactly (all 38 are $5500, about 7,389 Hz). tools/mkdisk.py builds it and
   adds the leftover memory recorded in data/diskN.json. */

/* Physical order of the resource data in the file. */
layout data {
	'GSND' 17885,
	'GSND' 19140,
	'GSND' 20348,
	'GSND' 21521,
	'GSND' 22883,
	'GSND' 24023,
	'GSND' 26529,
	'GSND' 27765,
	'GSND' 28985,
	'GSND' 30378,
	'GSND' 31576,
	'GSND' 266,
	'GSND' 2964,
	'GSND' 28357,
	'GSND' 4133,
	'GSND' 21217,
	'GSND' 26417,
	'GSND' 27445,
	'GSND' 28526,
	'GSND' 29492,
	'GSND' 24372,
	'GSND' 24576,
	'GSND' 26343,
	'GSND' 27172,
	'GSND' 28992,
	'GSND' 30022,
	'GSND' 31901,
	'GSND' 81,
	'GSND' 3992,
	'GSND' 11553,
	'GSND' 12584,
	'GSND' 13643,
	'GSND' 15076,
	'GSND' 17255,
	'GSND' 19246,
	'GSND' 20366,
	'GSND' 24766,
	'GSND' 29191
};

/* Order of the resource names in the map. */
layout names {
	'GSND' 17885,
	'GSND' 19140,
	'GSND' 20348,
	'GSND' 21521,
	'GSND' 22883,
	'GSND' 24023,
	'GSND' 26529,
	'GSND' 27765,
	'GSND' 28985,
	'GSND' 30378,
	'GSND' 31576,
	'GSND' 266,
	'GSND' 2964,
	'GSND' 28357,
	'GSND' 4133,
	'GSND' 21217,
	'GSND' 26417,
	'GSND' 27445,
	'GSND' 28526,
	'GSND' 29492,
	'GSND' 24372,
	'GSND' 26343,
	'GSND' 27172,
	'GSND' 28992,
	'GSND' 30022,
	'GSND' 31901,
	'GSND' 81,
	'GSND' 24576,
	'GSND' 3992,
	'GSND' 11553,
	'GSND' 12584,
	'GSND' 13643,
	'GSND' 15076,
	'GSND' 17255,
	'GSND' 19246,
	'GSND' 20366,
	'GSND' 24766,
	'GSND' 29191
};

read 'GSND' (17885, "Chest") "../sounds/17885_Chest.wav", 0x5500;
read 'GSND' (19140, "CountDown") "../sounds/19140_CountDown.wav", 0x5500;
read 'GSND' (20348, "Death") "../sounds/20348_Death.wav", 0x5500;
read 'GSND' (21521, "Door") "../sounds/21521_Door.wav", 0x5500;
read 'GSND' (22883, "Exit") "../sounds/22883_Exit.wav", 0x5500;
read 'GSND' (24023, "Food") "../sounds/24023_Food.wav", 0x5500;
read 'GSND' (26529, "Ghost") "../sounds/26529_Ghost.wav", 0x5500;
read 'GSND' (27765, "Hit") "../sounds/27765_Hit.wav", 0x5500;
read 'GSND' (28985, "key") "../sounds/28985_key.wav", 0x5500;
read 'GSND' (30378, "Lobber") "../sounds/30378_Lobber.wav", 0x5500;
read 'GSND' (31576, "Magic") "../sounds/31576_Magic.wav", 0x5500;
read 'GSND' (266, "Scream") "../sounds/266_Scream.wav", 0x5500;
read 'GSND' (2964, "Transporter") "../sounds/2964_Transporter.wav", 0x5500;
read 'GSND' (28357, "Music") "../sounds/28357_Music.wav", 0x5500;
read 'GSND' (4133, "Apprentice") "../sounds/4133_Apprentice.wav", 0x5500;
read 'GSND' (21217, "Brief Music") "../sounds/21217_Brief Music.wav", 0x5500;
read 'GSND' (26417, "axe") "../sounds/26417_axe.wav", 0x5500;
read 'GSND' (27445, "arrow") "../sounds/27445_arrow.wav", 0x5500;
read 'GSND' (28526, "sword") "../sounds/28526_sword.wav", 0x5500;
read 'GSND' (29492, "fireball") "../sounds/29492_fireball.wav", 0x5500;
read 'GSND' (24372, "Eow") "../sounds/24372_Eow.wav", 0x5500;
read 'GSND' (24576, "Eooh") "../sounds/24576_Eooh.wav", 0x5500;
read 'GSND' (26343, "Vooh") "../sounds/26343_Vooh.wav", 0x5500;
read 'GSND' (27172, "Vow") "../sounds/27172_Vow.wav", 0x5500;
read 'GSND' (28992, "Wooh") "../sounds/28992_Wooh.wav", 0x5500;
read 'GSND' (30022, "Wow") "../sounds/30022_Wow.wav", 0x5500;
read 'GSND' (31901, "Zooh") "../sounds/31901_Zooh.wav", 0x5500;
read 'GSND' (81, "Zow") "../sounds/81_Zow.wav", 0x5500;
read 'GSND' (3992, "HeartBeat") "../sounds/3992_HeartBeat.wav", 0x5500;
read 'GSND' (11553, "Warrior") "../sounds/11553_Warrior.wav", 0x5500;
read 'GSND' (12584, "Wizard") "../sounds/12584_Wizard.wav", 0x5500;
read 'GSND' (13643, "Elf") "../sounds/13643_Elf.wav", 0x5500;
read 'GSND' (15076, "Valkyrie") "../sounds/15076_Valkyrie.wav", 0x5500;
read 'GSND' (17255, "your life force is running out") "../sounds/17255_your life force is running out.wav", 0x5500;
read 'GSND' (19246, "is about to die") "../sounds/19246_is about to die.wav", 0x5500;
read 'GSND' (20366, "needs food badly") "../sounds/20366_needs food badly.wav", 0x5500;
read 'GSND' (24766, "shot the food") "../sounds/24766_shot the food.wav", 0x5500;
read 'GSND' (29191, "Welcome") "../sounds/29191_Welcome.wav", 0x5500;
