program Gauntlet;
{ Recreation of Gauntlet (Mindscape/Tengen 1989, B&W build) for Borland Turbo Pascal 1.1 (Mac).
  Generated skeleton (tools/skelgen.py); see docs/AGENT_GUIDE.md and docs/TURBO_RULES.md. }
{$U-}
{$R-}
{$B+}                 { set the bundle bit }
{$T APPLIRON}         { file type and creator }
{$R Gauntlet.Rsrc}    { copy the resource file (compiled from Gauntlet.r by tools/rez.py) }
{$S+}
uses MemTypes, QuickDraw, OSIntf, ToolIntf, PackIntf;

{ Globals: every variable sits at its original A5 offset (declared from A5-206 downwards).
  gNNNN = referenced at A5-$NNNN (comment: access kinds b/w/l, a = address taken, p = pointer load);
  xNNNN = never referenced directly (padding / array tails). Do not change sizes: report instead. }
const
  { gState: what the program does, or is to do next (docs/SOURCE.md, section 1.4) }
  stNewGame = 0;        { start a new game at level 1 }
  stMenu = 1;           { menus, no game to resume }
  stPaused = 2;         { menus, the game can be resumed }
  stPlaying = 3;        { the frame loop runs }
  stLevelOver = 4;      { level or treasure room ended: set up the next one }
  stResume = 5;         { continue the paused or loaded game }
  stResurrect = 6;      { continue, with the missing player back }
  stQuit = 7;           { leave the program }
  { pState: what a player is doing }
  psOut = 0;            { not in the game }
  psWalking = 1;
  psFiring = 2;         { the shot leaves at the next update }
  psMelee = 3;          { the blow lands at the next update }
  psLeaving = 4;        { spinning down an exit }
  { mType: monster types }
  mtNone = 0;           { free slot }
  mtGhost = 1;
  mtGrunt = 2;
  mtSorcerer = 3;
  mtLobber = 4;
  mtDemon = 5;
  mtDeath = 6;
  { mAction: what a monster does at its next update }
  maWalking = 1;
  maSpecial = 2;        { sorcerer: reappear, lobber: throw, demon: fire }
  maMelee = 3;          { strike the player ahead }
  { sKind: shots; the heroes' weapons are pClass + skElf }
  skNone = 0;           { free slot }
  skElf = 1;
  skValkyrie = 2;
  skWarrior = 3;        { the axe, it spins }
  skWizard = 4;
  skFireball = 5;       { demon }
  skRock = 6;           { lobber }
  skHitSpark = 7;       { something was hit; gone in the next frame }
  { gCollision: what stands on a unit of the 96 x 96 grid }
  idFree = 0;
  idTreasure = 1;       { 1..3: the frames of its animation }
  idLastTreasure = 3;
  idFood = 4;
  idFood2 = 5;          { has a picture, but no level uses it }
  idAmulet = 6;
  idKey = 7;
  idCider = 8;          { counts as food; unlike idFood it can be shot }
  idPoison = 9;
  idPotion = 10;
  idPowShield = 11;     { 11..16: power potions }
  idPowMagic = 12;
  idPowShotSpeed = 13;
  idPowShotPower = 14;
  idPowMelee = 15;
  idPowCapacity = 16;
  idFirstGen = 17;      { 17..31: generators, three strengths for each monster type }
  idGenGhost = 17;
  idBones = 19;         { left by a dead player: the strongest ghost generator }
  idGenGrunt = 20;
  idGenSorcerer = 23;
  idGenLobber = 26;
  idGenDemon = 29;
  idLastGen = 31;
  idFirstMon = 32;      { 32..224: a monster, the id is its slot in gMonsters }
  idLastMon = 224;
  idDoor = 250;
  idSpecial = 251;      { exit, trap or transporter: gMap tells which }
  idBreakable = 252;
  idWall = 253;         { wall or trap wall }
  idPlayer0 = 253;      { player p is idPlayer0 + p }
  idPlayer1 = 254;
  idPlayer2 = 255;
  { sound slots: PlaySound, gSoundBufs, gCurSound }
  sndSilence = 0;
  sndExit = 1;
  sndMagic = 2;
  sndHit = 3;
  sndGhost = 4;
  sndDoor = 6;          { also traps and the idle timer }
  sndKey = 7;           { also the amulet }
  sndChest = 8;         { also potions }
  sndFood = 9;
  sndLobber = 10;
  sndDeath = 11;
  sndScream = 12;
  sndTransporter = 13;
  sndCountDown = 14;    { health below 100 }
  sndHeartBeat = 15;    { treasure room clock }
  sndWelcome = 24;
  sndNeedsFood = 25;
  sndAboutToDie = 26;
  sndLifeForce = 27;
  sndShotFood = 28;
  sndStop = 29;         { silence with a high priority, ends the music }
  sndMusic = 30;
  { the class sounds of player p }
  sndWeapon0 = 15;      { p + sndWeapon0: the shot }
  sndHurtA0 = 15;       { p * 3 + sndHurtA0, sndHurtB0: two cries }
  sndHurtB0 = 16;
  sndClass0 = 17;       { p * 3 + sndClass0: the spoken class name }
  { QueueSpeech: what is said to or about a player; from 2 on it is slot k + sndPhrase0 }
  sayWelcome = 1;
  sayNeedsFood = 2;
  sayAboutToDie = 3;
  sayLifeForce = 4;
  sayShotFood = 5;
  sndPhrase0 = 23;
  { control schemes: gP1Controls, gP2Controls }
  ctlMouse = 0;
  ctlKeypad = 1;
  ctlLeftKeys = 2;
  ctlRightKeys = 3;
  ctlNone = 4;          { not chosen yet }
  { gMap: the tile of each cell }
  tileFloor = 0;        { 0..7: plus a mask of the walls that cast a shadow on it }
  tileLastFloor = 7;
  tileTrap = 8;         { 8..10: animated }
  tileLastTrap = 10;
  tileFirstDoor = 11;   { 11..21: door pieces, named after the sides that join }
  tileDoorUL = 11;
  tileDoorV = 12;
  tileDoorDL = 13;
  tileDoorUDL = 14;
  tileDoorUR = 15;
  tileDoorH = 16;
  tileDoorULR = 17;
  tileDoorDR = 18;
  tileDoorUDR = 19;
  tileDoorDLR = 20;
  tileLastDoor = 21;
  tileWall = 22;        { 22..37: plus a mask of the neighbours that are walls }
  tileLastWall = 37;
  tileBreak2 = 38;      { breakable wall after two hits }
  tileBreak1 = 39;      { after one hit }
  tileBreakable = 40;
  tileTrapWall = 41;    { 41..56: looks like 22..37, goes when a trap is stepped on }
  tileLastTrapWall = 56;
  tileExit = 57;
  tileExit4 = 58;       { exit to level 4 }
  tileExit8 = 59;
  tileTransporter = 60; { 60..62: animated }
  tileLastTransporter = 62;
  tileDigits = 63;      { only in g_TilePtrByCell: the digits and symbols of the panel }
  tileSymbols = 64;
  { pClass: character classes }
  clElf = 0;
  clValkyrie = 1;
  clWarrior = 2;
  clWizard = 3;
  clNobody = 4;         { no second player }
  { directions, bit masks: dir, pDir, mDir, sDir (for rocks and hit sparks sDir is a picture number) }
  dirNone = 0;
  dirUp = 1;
  dirLeft = 2;
  dirUpLeft = 3;
  dirDown = 4;
  dirDownLeft = 6;
  dirRight = 8;
  dirUpRight = 9;
  dirDownRight = 12;
  dirVertical = 5;      { dirUp + dirDown: and with it drops the sideways part }
  dirHorizontal = 10;   { dirLeft + dirRight }

type
  SpriteSet = array[0..12, 0..6] of longint;  { [direction mask, animation frame] -> address; 364 bytes }
  { 38 bytes; field offsets from ANALYSIS.md and m10a (CODE 10 JT[166] matched) }
  PlayerRec = record
    pClass: SignedByte;                 { +0 }
    pFrame, pDir: SignedByte;           { +1 animation frame, +2 facing direction mask }
    pState: SignedByte;                 { +3 1 walking, 2 firing, 3 melee, 4 leaving by an exit }
    pPowers: array[1..6] of SignedByte; { +4..+9 power-up owned flags }
    pShield, pMagic, pShotSpeed, pShotPower, pMelee, pCapacity, pKeys, pPotions: integer; { +10..+24 }
    case integer of
      0: (y, x: integer; pHealth: longint; pScore: longint);
      1: (pPos: Point);
  end;
  { 14 bytes; ANALYSIS.md section 6 }
  MonsterRec = record
    mType: SignedByte;                  { +0 1 ghost, 2 grunt, 3 sorcerer, 4 lobber, 5 demon, 6 death; 0 free }
    mFrame: SignedByte;                 { +1 animation frame: 0..3 walk, 4 special, 5 melee }
    mStrength: integer;                 { +2 }
    case integer of
      0: (mY, mX: integer;              { +4, +6 position }
          mDir: SignedByte;             { +8 }
          mAction: SignedByte;          { +9 1 walking, 2 special action, 3 melee }
          mStamp: longint);             { +10 frame counter at spawn }
      1: (mPos: Point);                 { +4 v = mY, h = mX }
  end;
  ShotRec = record                      { 12 bytes; fields from CODE 8 / CODE 11 }
    sKind: SignedByte;                  { +0 1..4 hero class+1, 5 fireball, 6 rock, 7 hit spark; 0 free }
    sTarget: Point;                     { +2 start/target position (LaunchProjectile) }
    sPos: Point;                        { +6 }
    sDir: SignedByte;                   { +10 }
    sStep: SignedByte;                  { +11 }
  end;
  { one cell probed in front of a 2x2 actor (CODE 2 fills the table with StuffHex) }
  DirProbe = record dy, dx: integer; end;
  SmallInt = -128..127;

var
  gLevelOrder: array[1..120] of integer;  { A5-446, known extent }
  x01C2: array[0..3] of SignedByte;        { A5-450: unreferenced (gone in Color) }
  gMap: array[0..31, 0..31] of SignedByte;  { A5-1474, known extent }
  gCollision: packed array[0..95, 0..95] of 0..255;  { A5-10690 }
  gPointerPic: array[0..12] of longint;     { A5-10742: 'PointerMaps' frames by direction mask }
  gPointerShd: array[0..12] of longint;     { A5-10794: 'PointerShdw' }
  gShotPic: array[0..7, 0..12] of longint;  { A5-11210: 'ShotPicMaps' [shot type, direction] }
  gShotShd: array[0..7, 0..12] of longint;  { A5-11626: 'ShotShdMaps' }
  gMonPic: array[0..6] of SpriteSet;        { A5-14174: monster kinds 1..6 (ghost..death) }
  gMonShd: array[0..6] of SpriteSet;        { A5-16722 }
  gObjPic: array[0..31] of longint;         { A5-16850: 'ObjPicMaps' frames }
  gObjShd: array[0..31] of longint;         { A5-16978: 'ObjShdMaps' }
  gNextDir: array[0..13] of SignedByte;  { A5-16992: a7 }
  g_DirRotations: array[0..12, 0..7] of SignedByte;  { A5-17096: [dir mask, k] = dir turned by k*90 degrees }
  gMonsters: array[1..224] of MonsterRec;  { A5-20232, known extent }
  gShots: array[1..16] of ShotRec;  { A5-20424, known extent }
  g_DirVectors: array[0..12] of Point;  { A5-20476: step per direction mask (0..12), (0,0) if none }
  gDirProbes: array[0..12, 1..3] of DirProbe;  { A5-20632: 3 cells ahead per direction; origin A5-20636 }
  x509C: array[0..3] of SignedByte;        { A5-20636: unreferenced; where gDirProbes[0, 0] would be }
  g_CellToPixel: array[0..43] of integer;  { A5-20724: cell -> unit (i * 3); filled 0..45, so 44..45 are x509C }
  gPixelToCell: array[0..95] of integer;           { A5-20916: i div 3 (unit of 8 pixels -> map cell) }
  gColTable: array[-96..192] of integer;  { A5-21494, origin A5-21302 }
  gStartCell: Point;  { A5-21498 }
  gScroll: Point;  { A5-21502: v = old gScrollY, h = old gScrollX }
  gTopWall: boolean;  { A5-21503 }
  gLeftWall: boolean;  { A5-21504 }
  gFrameCount: longint;  { A5-21508: frame counter }
  gState: SignedByte;  { A5-21509: b28 }
  g_TilePtrByCell: array[0..64] of longint; { A5-21770: tile bitmaps (72 bytes each) }
  gHeroPic: array[1..2] of SpriteSet;       { A5-22498: players' hero frames }
  gHeroShd: array[1..2] of SpriteSet;       { A5-23226: players' hero masks }
  gPlayers: array[1..2] of PlayerRec;  { A5-23302, known extent }
  gResRef: integer;                         { A5-23304: the application's resource file }
  gSoundBufs: array[0..30] of Ptr;          { A5-23428: GSND sample buffers by slot (0 = silence) }
  gSoundPrio: array[0..30] of longint;      { A5-23552: priority by slot }
  gSoundLen: array[0..30] of longint;       { A5-23676: buffer size by slot }
  gCurSound: longint;  { A5-23680: sound slot to play / playing (VBL counts down) }
  gCurPrio: longint;  { A5-23684: priority of the sound playing }
  gOldSoundVol: integer;                    { A5-23686: sound volume at start-up }
  gSoundPB: ParamBlockRec;                  { A5-23766: Sound Driver write request }
  gSoundVBL: VBLTask;                       { A5-23780: sound mixing VBL task }
  gMouseVBL: VBLTask;                       { A5-23794: VBL task that centres the mouse once per install }
  gInTreasureRoom: SignedByte;  { A5-23795: b8, a2 }
  gNextTreasureLevel: integer;  { A5-23798: w3, a2 }
  gP1Treasure: integer;  { A5-23800: w6, a2 }
  gP2Treasure: integer;  { A5-23802: w6, a2 }
  gShotsHurt: SignedByte;  { A5-23803: b6, a2 }
  gShotsStun: SignedByte;  { A5-23804: b6, a2 }
  gP1InPlay: boolean;  { A5-23805: player 1 in play }
  gP2InPlay: boolean;  { A5-23806: player 2 in play }
  gP1Greet: SignedByte;  { A5-23807: b5 }
  gP2Greet: SignedByte;  { A5-23808: b5 }
  gCurLevel: integer;  { A5-23810: w15, a2 }
  gNextLevel: integer;  { A5-23812: w9, a2 }
  gP1StunTimer: integer;  { A5-23814: w6, a2 }
  gP2StunTimer: integer;  { A5-23816: w6, a2 }
  g_P1InvisTimer: integer;  { A5-23818: w13, a2 }
  g_P2InvisTimer: integer;  { A5-23820: w16, a2 }
  gIdleTimer: integer;  { A5-23822: w18, a2 }
  gDoorsOpened: SignedByte;  { A5-23823: b4, a2 }
  gHiddenPotion: SignedByte;  { A5-23824: b10, a2 }
  g_OnScreenMonsterCount: integer;  { A5-23826: w6 }
  gTwoPlayers: SignedByte;  { A5-23827: b17 }
  gSaveName: Str255;                        { A5-24084: default saved-game name }
  gMousePt: Point;                          { A5-24088: v = old g5E18, h = old g5E16 }
  gMouseDir: SignedByte;                    { A5-24089: unused here; the Color build's mouse direction }
  gP1Controls: SignedByte;  { A5-24090: b24, a2 }
  gP2Controls: SignedByte;  { A5-24091: b23, a2 }
  gShowPointer: SignedByte;  { A5-24092: b10 }
  x5E26: array[0..9] of SignedByte;        { A5-24102: unreferenced (gone in Color) }
  gTreasureClock: integer;  { A5-24104: w5 }
  gVRefNum: integer;                           { A5-24106: start-up volume }
  gWindow: WindowPtr;                       { A5-24110: the game window }
  gOffscreen: longint;                      { A5-24114: 512x342 offscreen buffer (21888 bytes) }
  gScreenBase: longint;                     { A5-24118: ScreenBase }
  gOffBits: BitMap;                         { A5-24132: offscreen BitMap }
  gScreenBits: BitMap;                      { A5-24146: copy of the window's portBits }
  gDirectScreen: SignedByte;                { A5-24147: 1 = window at (0,0) on a 512-pixel screen }
  gSpeechFirst: integer;  { A5-24150: w6 }
  gSpeechNext: integer;  { A5-24152: w8 }

{$I seg02.inc}
{$I seg03.inc}
{$I seg04.inc}
{$I seg05.inc}
{$I seg06.inc}
{$I seg07.inc}
{$I seg08.inc}
{$I seg09.inc}
{$I seg10.inc}
{$I seg11.inc}
{$I seg12.inc}

{$S Main}
{ main program: CODE 1 $218E (slot) / $2192 LINK A6,#-32 .. $2295 }
begin
  LoadMenuSegments;
  StartUpGame;
  PlayTitleScreen;
  FlushEvents(everyEvent, 0);
  gState := stMenu;
  repeat
    if gState in [stPaused, stMenu] then begin
      LoadMenuSegments;
      MenuEventLoop;
      UnloadSeg(@MenuEventLoop);
      UnloadSeg(@StartUpGame);
    end;
    if gState in [stNewGame, stResume, stResurrect] then begin
      StartSoundTask;
      UnloadSeg(@StartUpGame);
      PreloadSegments;
      GameLoop;
      UnloadSeg(@GameLoop);
      UnloadSeg(@UpdateMonsters);
      UnloadSeg(@MovePlayers);
      UnloadSeg(@PickNextLevel);
      UnloadSeg(@PlayerDies);
      UnloadSeg(@DRAWSCRE);
      UnloadSeg(@DRAWBLOC);
      UnloadSeg(@DRAWSPRI);
      UnloadSeg(@Scroll);
      StopSoundTask;
    end;
  until gState = stQuit;
  ShutDownGame;
end.
