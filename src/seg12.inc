{ seg12.inc: Gauntlet CODE 12 (8064 bytes): segment preloader, scrolling, generators, shots,
  the "Brief Music" jingle and the game loop. }
{ Offsets: segment offset after the 4-byte CODE header (of the LINK; a zero slot precedes it unless
  the procedure saves registers). JT[n] = jump-table index. Bodies are in original order. }
{$S Seg12}
{$D-}

{ forward declarations: they fix the jump-table order of this segment (do not reorder) }
procedure GameLoop; forward;   { JT[185] }

{ $0004 JT[186] 44 bytes, frame 0 }
{ Load the drawing and game segments before play starts: each LOAD procedure is empty, so
  calling it just makes the Segment Loader read its segment. }
procedure PreloadSegments;
begin
  LOADSPRI;
  LOADBLOC;
  LOADSCRO;
  LOADSCRE;
  LoadObjectSeg;
  LoadMonsterSeg;
  LoadLevelSeg;
  LoadPlayerSeg;
end;

{ $0030 JT[187] 536 bytes, frame 8 }
{ Keep the players in view: find the point to follow (the living player, or the midpoint of
  both), and scroll by up to 2 cells towards it when it is near an edge of the playfield. }
procedure ScrollToPlayers;
var
  pt: Point;        { followed position, then its screen cell }
  dx, dy: integer;  { scroll step in cells }
begin
  if not gP2InPlay and gP1InPlay then pt := gPlayers[1].pPos;
  if not gP1InPlay and gP2InPlay then pt := gPlayers[2].pPos;
  if gP1InPlay and gP2InPlay then
    SetPt(pt, (gPlayers[1].x + gPlayers[2].x) div 2, (gPlayers[1].y + gPlayers[2].y) div 2);
  SetPt(pt, gColTable[pt.h - gScroll.h + 1], gColTable[pt.v - gScroll.v + 1]);
  case pt.h of
    0..14: dx := -2;
    15..19: dx := -1;
    22..26: dx := 1;
    27..41: dx := 2;
  otherwise
    dx := 0;
  end;
  if gLeftWall then begin
    { the map does not wrap horizontally: stop at its edges }
    if gScroll.h + dx < 0 then dx := -gScroll.h;
    if gScroll.h + dx > 57 then dx := 57 - gScroll.h;
  end;
  gScroll.h := gColTable[gScroll.h + dx];
  case pt.v of
    0..14: dy := -2;
    15..19: dy := -1;
    22..26: dy := 1;
    27..41: dy := 2;
  otherwise
    dy := 0;
  end;
  if gScroll.v + dy < 0 then dy := -gScroll.v;
  if gScroll.v + dy > 57 then dy := 57 - gScroll.v;
  gScroll.v := gColTable[gScroll.v + dy];
  Scroll(dx, dy);
end;

{ $0248 JT[188] 352 bytes, frame 40 }
{ A generator at (x, y) with collision id 'kind' (17..31) spawns a monster in a random
  direction if there is room. }
procedure GeneratorSpawn(x: integer; y: integer; kind: integer);
var
  dir: SignedByte;
  gen: integer;
  spare: longint;            { never used, but it takes frame space }
begin
  repeat
    dir := Random and 15;
  until dir in [dirUp, dirLeft, dirUpLeft, dirDown, dirDownLeft, dirRight, dirUpRight, dirDownRight];
  gen := kind - idFirstGen + 3;
  if IsArea2x2Free(g_CellToPixel[(x + g_DirVectors[dir].h) and 31],
                   g_CellToPixel[(y + g_DirVectors[dir].v) and 31]) then
    SpawnMonster(g_CellToPixel[(x + g_DirVectors[dir].h) and 31],
                 g_CellToPixel[(y + g_DirVectors[dir].v) and 31],
                 gPixelToCell[gen], gen mod 3 + 1);
end;

{ $03A8 JT[189] 42 bytes, frame 0 }
{ A shot from the other player stuns this one for 30 frames (levels with shots stun). }
procedure StunPlayer(player: integer);
begin
  if player = 1 then gP1StunTimer := 30
  else gP2StunTimer := 30;
end;

{ $03CE JT[190] 3968 bytes, frame 56, saves regs }
{ Move all shots: 1..2 are the players' shots, 3..16 the monsters' (5 = a demon's fireball,
  6 = a lobber's rock, which flies to a target cell) and the hit sparks (kind 7) of the
  players' melee blows.  A shot state of 7 means "hit, erase next frame". }
procedure MoveShots;
var
  sx, sy: integer;            { shot position in cells }
  step: integer;
  distH, dist: integer;       { lobber rock: horizontal and total distance to the target }
  mapCol, mapRow: integer;
  mapCol2, mapRow2: integer;
  i: integer;
  unused: integer;            { never used }
  hit: integer;               { collision id at the shot position }
begin
  for i := 1 to 2 do
    with gShots[i] do
      if (sKind > skNone) and (sKind <= skHitSpark) then begin
        { erase the shot by redrawing the 4 tiles under it }
        mapCol := gPixelToCell[sPos.h];
        mapCol2 := (mapCol + 1) and 31;
        mapRow := gPixelToCell[gColTable[sPos.v - 1]];
        mapRow2 := (mapRow + 1) and 31;
        DRAWBLOC(g_CellToPixel[mapCol], g_CellToPixel[mapRow],
                 g_TilePtrByCell[gMap[mapCol, mapRow]]);
        DRAWBLOC(g_CellToPixel[mapCol2], g_CellToPixel[mapRow],
                 g_TilePtrByCell[gMap[mapCol2, mapRow]]);
        DRAWBLOC(g_CellToPixel[mapCol], g_CellToPixel[mapRow2],
                 g_TilePtrByCell[gMap[mapCol, mapRow2]]);
        DRAWBLOC(g_CellToPixel[mapCol2], g_CellToPixel[mapRow2],
                 g_TilePtrByCell[gMap[mapCol2, mapRow2]]);
        if sKind = skHitSpark then sKind := skNone;
        sx := gColTable[sPos.h + 1];
        sy := gColTable[sPos.v + 1];
        if not IsOnScreen(sx, sy) then sKind := skNone;
        sStep := (sStep + 1) mod 4;
        for step := 1 to gPlayers[i].pShotSpeed * 2 do
          if sKind in [skElf..skWizard] then begin
            sx := gColTable[sx + g_DirVectors[sDir].h];
            sy := gColTable[sy + g_DirVectors[sDir].v];
            hit := gCollision[sx, sy];
            case hit of
              idFirstMon..idLastMon: begin
                with gMonsters[hit] do
                  if mType <> mtDeath then begin
                    mStrength := mStrength - gPlayers[i].pShotPower;
                    if mStrength < 1 then KillMonster(hit);
                  end;
                sKind := skHitSpark;
                gIdleTimer := 384;
              end;
              idFirstGen..idLastGen: begin
                HitGenerator(sx, sy);
                if gPlayers[i].pShotPower > 1 then HitGenerator(sx, sy);
                sKind := skHitSpark;
                gIdleTimer := 384;
              end;
              idCider..idPoison: begin
                PlaceCollisionObject(g_CellToPixel[gPixelToCell[sx]], g_CellToPixel[gPixelToCell[sy]], idFree);
                ERASESPR(g_CellToPixel[gPixelToCell[sx]], g_CellToPixel[gPixelToCell[sy]]);
                sKind := skHitSpark;
                if hit = idCider then QueueSpeech(i, sayShotFood);
              end;
              idPotion..idPowCapacity: begin
                PlaceCollisionObject(g_CellToPixel[gPixelToCell[sx]], g_CellToPixel[gPixelToCell[sy]], idFree);
                ERASESPR(g_CellToPixel[gPixelToCell[sx]], g_CellToPixel[gPixelToCell[sy]]);
                sKind := skHitSpark;
                MagicBlast(i, 1);
              end;
              idTreasure..idLastTreasure, idWall, idDoor:
                sKind := skHitSpark;
              idBreakable: begin
                { a breakable wall: wear it down, remove it at the third hit }
                sKind := skHitSpark;
                mapCol := gPixelToCell[sx];
                mapRow := gPixelToCell[sy];
                case gMap[mapCol, mapRow] of
                  tileBreak1: gMap[mapCol, mapRow] := tileBreak2;
                  tileBreakable: gMap[mapCol, mapRow] := tileBreak1;
                  tileBreak2: begin
                    SetFloorShadow(mapCol, mapRow);
                    PlaceCollisionObject(g_CellToPixel[mapCol], g_CellToPixel[mapRow], idFree);
                    if gMap[(mapCol + 1) and 31, mapRow] in [tileFloor..tileLastFloor] then
                      SetFloorShadow((mapCol + 1) and 31, mapRow);
                    if gMap[(mapCol + 1) and 31, (mapRow - 1) and 31] in [tileFloor..tileLastFloor] then
                      SetFloorShadow((mapCol + 1) and 31, (mapRow - 1) and 31);
                    if gMap[mapCol, (mapRow - 1) and 31] in [tileFloor..tileLastFloor] then
                      SetFloorShadow(mapCol, (mapRow - 1) and 31);
                  end;
                end;
              end;
              idPlayer1, idPlayer2: begin
                { the other player }
                if sKind = skFireball then DamagePlayer(hit - idPlayer0, 10, 1)
                else if gShotsStun <> 0 then StunPlayer(hit - idPlayer0)
                else if gShotsHurt <> 0 then DamagePlayer(hit - idPlayer0, 20, 2);
                sKind := skHitSpark;
                PlaySound(sndHit);
                gIdleTimer := 384;
              end;
            otherwise
            end;
          end;
        SetPt(sPos, gColTable[sx - 1], gColTable[sy - 1]);
      end;
  for i := 3 to 16 do
    with gShots[i] do
      if (sKind > skNone) and (sKind <= skHitSpark) then begin
        mapCol := gPixelToCell[sPos.h];
        mapCol2 := (mapCol + 1) and 31;
        mapRow := gPixelToCell[gColTable[sPos.v - 1]];
        mapRow2 := (mapRow + 1) and 31;
        DRAWBLOC(g_CellToPixel[mapCol], g_CellToPixel[mapRow],
                 g_TilePtrByCell[gMap[mapCol, mapRow]]);
        DRAWBLOC(g_CellToPixel[mapCol2], g_CellToPixel[mapRow],
                 g_TilePtrByCell[gMap[mapCol2, mapRow]]);
        DRAWBLOC(g_CellToPixel[mapCol], g_CellToPixel[mapRow2],
                 g_TilePtrByCell[gMap[mapCol, mapRow2]]);
        DRAWBLOC(g_CellToPixel[mapCol2], g_CellToPixel[mapRow2],
                 g_TilePtrByCell[gMap[mapCol2, mapRow2]]);
        if sKind = skHitSpark then sKind := skNone;
        if sKind = skRock then begin
          { a lobber's rock: fly towards the target, landing when close }
          sx := sTarget.h - sPos.h;
          if abs(sx) > 48 then sx := -sx;
          sy := sTarget.v - sPos.v;
          if abs(sx) + abs(sy) < 5 then begin
            sKind := skHitSpark;
            hit := gCollision[sTarget.h, sTarget.v];
            if hit in [idPlayer1..idPlayer2] then begin
              if hit = idPlayer1 then DamagePlayer(1, 10, 1)
              else DamagePlayer(2, 10, 1);
              PlaySound(sndHit);
              gIdleTimer := 384;
            end;
          end
          else begin
            distH := abs(sx);
            if distH > 48 then distH := 96 - distH;
            dist := abs(sy) + distH;
            if sx < 0 then sx := -1 else sx := 1;
            if sy < 0 then sy := -1 else sy := 1;
            for step := 1 to 6 do
              if abs(Random) mod dist < distH then sPos.h := gColTable[sPos.h + sx]
              else sPos.v := gColTable[sPos.v + sy];
            case dist of
              5..8: sDir := 1;
              9..12: sDir := 2;
              13..16: sDir := 3;
              17..20: sDir := 4;
            otherwise
              begin
                if sDir < 6 then sDir := sDir + 1;
                if sDir = 5 then sDir := 6;
              end;
            end;
          end;
        end;
        if sKind in [skElf..skFireball] then begin
          sx := gColTable[sPos.h + 1];
          sy := gColTable[sPos.v + 1];
          if not IsOnScreen(sx, sy) then sKind := skNone;
          sStep := (sStep + 1) mod 4;
          for step := 1 to 5 do
            if sKind <> skHitSpark then begin
              sx := gColTable[sx + g_DirVectors[sDir].h];
              sy := gColTable[sy + g_DirVectors[sDir].v];
              hit := gCollision[sx, sy];
              case hit of
                idFirstMon..idLastMon: begin
                  if gMonsters[hit].mType <> mtDeath then MeleeHitMonster(hit);
                  sKind := skHitSpark;
                end;
                idFirstGen..idLastGen: begin
                  HitGenerator(sx, sy);
                  sKind := skHitSpark;
                end;
                idCider..idPoison: begin
                  PlaceCollisionObject(g_CellToPixel[gPixelToCell[sx]], g_CellToPixel[gPixelToCell[sy]], idFree);
                  ERASESPR(g_CellToPixel[gPixelToCell[sx]], g_CellToPixel[gPixelToCell[sy]]);
                  sKind := skHitSpark;
                end;
                idPotion..idPowCapacity: begin
                  PlaceCollisionObject(g_CellToPixel[gPixelToCell[sx]], g_CellToPixel[gPixelToCell[sy]], idFree);
                  ERASESPR(g_CellToPixel[gPixelToCell[sx]], g_CellToPixel[gPixelToCell[sy]]);
                  sKind := skHitSpark;
                end;
                idTreasure..idLastTreasure, idWall, idDoor:
                  sKind := skHitSpark;
                idBreakable: begin
                  sKind := skHitSpark;
                  mapCol := gPixelToCell[sx];
                  mapRow := gPixelToCell[sy];
                  case gMap[mapCol, mapRow] of
                    tileBreak1: gMap[mapCol, mapRow] := tileBreak2;
                    tileBreakable: gMap[mapCol, mapRow] := tileBreak1;
                    tileBreak2: begin
                      SetFloorShadow(mapCol, mapRow);
                      PlaceCollisionObject(g_CellToPixel[mapCol], g_CellToPixel[mapRow], idFree);
                      if gMap[(mapCol + 1) and 31, mapRow] in [tileFloor..tileLastFloor] then
                        SetFloorShadow((mapCol + 1) and 31, mapRow);
                      if gMap[(mapCol + 1) and 31, (mapRow - 1) and 31] in [tileFloor..tileLastFloor] then
                        SetFloorShadow((mapCol + 1) and 31, (mapRow - 1) and 31);
                      if gMap[mapCol, (mapRow - 1) and 31] in [tileFloor..tileLastFloor] then
                        SetFloorShadow(mapCol, (mapRow - 1) and 31);
                    end;
                  end;
                end;
                idPlayer1, idPlayer2: begin
                  DamagePlayer(hit - idPlayer0, 10, 1);
                  sKind := skHitSpark;
                  PlaySound(sndHit);
                  gIdleTimer := 256;
                end;
              otherwise
              end;
            end;
          SetPt(sPos, gColTable[sx - 1], gColTable[sy - 1]);
        end;
      end;
end;

{ $134E JT[191] 228 bytes, frame 6, saves regs }
{ Play the "Brief Music" jingle from Gauntlet.snds and wait until it is over (a click
  skips the rest). }
procedure PlayBriefMusic;
var
  refNum: integer;
  music: Handle;
begin
  refNum := OpenResFile('Gauntlet.snds');
  music := GetNamedResource('GSND', 'Brief Music');
  if music <> nil then begin
    HLock(music);
    gSoundBufs[sndMusic] := music^;
    gSoundLen[sndMusic] := GetHandleSize(music);
    gSoundPrio[sndMusic] := 110;
    PlaySound(sndMusic);
    while gCurSound <> 0 do ;
  end;
  while (gCurPrio > 0) and not Button do ;
  if gCurPrio > 0 then begin
    { a click cuts it off: play slot 0 (silence) through slot 29 }
    gSoundBufs[sndStop] := gSoundBufs[sndSilence];
    gSoundLen[sndStop] := gSoundLen[sndSilence];
    gSoundPrio[sndStop] := 120;
    gCurSound := sndStop;
    while gCurSound <> 0 do ;
  end;
  ReleaseResource(music);
  CloseResFile(refNum);
end;

{ $1436 JT[192] 46 bytes, frame 2 }
{ Restart the mouse VBL task. }
procedure RestartMouseVBL;
var err: OSErr;
begin
  err := VRemove(@gMouseVBL);
  gMouseVBL.vblCount := 1;
  err := VInstall(@gMouseVBL);
end;

{ $1460 JT[185] 2848 bytes, frame 314, saves regs }
{ The game: set up a level (or the treasure room), then run frames until the level ends. }
procedure GameLoop;
var
  frameEnd: longint;      { TickCount at which the current frame ends }
  name: Str255;           { never used: unused locals still take frame space }
  unused1: integer;
  viewRow, viewCol: integer;
  x, y: integer;
  unused2: integer;
  anim: integer;          { animation phase 0..2 }
  what: integer;          { collision id }
  clockTick: longint;     { treasure room: when the clock next counts down }
  unused3: integer;
begin
  ACTIVEEN;
  while gState in [stLevelOver, stNewGame, stResume, stResurrect] do begin
    if gState = stLevelOver then begin
      { level done: next level or treasure room }
      if gCurLevel = gNextTreasureLevel then gInTreasureRoom := 1;
      gHiddenPotion := 0;
      gShotsHurt := 0;
      gShotsStun := 0;
      if gCurLevel > 7 then begin
        boolean(gHiddenPotion) := (Random and 3) = 0;
        case Random and 3 of
          0: gShotsHurt := 1;
          1: gShotsStun := 1;
        end;
      end;
      if gInTreasureRoom <> 0 then begin
        Tlintro;
        LoadTreasureRoom;
        gTreasureClock := 30;
        gNextTreasureLevel := gCurLevel + 4 + (Random and 3);
        gP1Treasure := 0;
        gP2Treasure := 0;
        gFrameCount := 1;
        PlayBriefMusic;
      end
      else begin
        UnloadSeg(@DRAWSPRI);
        UnloadSeg(@DRAWBLOC);
        INTROSCR(gNextLevel);
        gCurLevel := gNextLevel;
        PickNextLevel(gCurLevel);
        UnloadSeg(@PickNextLevel);
        gNextLevel := gCurLevel + 1;
        gFrameCount := 1;
        gDoorsOpened := 0;
        gIdleTimer := 384;
        PlayBriefMusic;
      end;
    end;
    if gState = stNewGame then begin
      { new game }
      UnloadSeg(@DRAWSPRI);
      UnloadSeg(@DRAWBLOC);
      gShotsHurt := 0;
      gShotsStun := 0;
      gHiddenPotion := 0;
      gNextLevel := 1;
      INTROSCR(gNextLevel);
      gCurLevel := gNextLevel;
      PickNextLevel(gCurLevel);
      UnloadSeg(@PickNextLevel);
      gNextLevel := gCurLevel + 1;
      gFrameCount := 1;
      gDoorsOpened := 0;
      gIdleTimer := 384;
      gNextTreasureLevel := (Random and 3) + 11;
      gInTreasureRoom := 0;
      PlayBriefMusic;
    end;
    if gState <> stResume then begin
      if gPlayers[1].pState <> psOut then begin
        gPlayers[1].pState := psWalking;
        gPlayers[1].pFrame := 1;
        gPlayers[1].pDir := dirDown;
        gP1InPlay := true;
        if g_P1InvisTimer = -1 then g_P1InvisTimer := 0;
      end;
      if gPlayers[2].pState <> psOut then begin
        gPlayers[2].pState := psWalking;
        gPlayers[2].pFrame := 1;
        gPlayers[2].pDir := dirDown;
        gP2InPlay := true;
        if g_P2InvisTimer = -1 then g_P2InvisTimer := 0;
      end;
    end;
    COPYFROM;
    DRAWSCRE;
    REFRESHS;
    COPYTOSC;
    if gState in [stNewGame, stResurrect] then begin
      if gP1Greet <> 0 then begin
        QueueSpeech(1, sayWelcome);
        PlayQueuedSpeech;
        frameEnd := TickCount + 6;
        while frameEnd > TickCount do ;
        while gSpeechNext > 0 do PlayQueuedSpeech;
        while gCurPrio > 0 do ;
      end;
      if gP2Greet <> 0 then begin
        frameEnd := TickCount + 100;
        if gP1Greet <> 0 then
          while frameEnd > TickCount do ;
        QueueSpeech(2, sayWelcome);
        PlayQueuedSpeech;
        frameEnd := TickCount + 6;
        while frameEnd > TickCount do ;
        while gSpeechNext > 0 do PlayQueuedSpeech;
      end;
      gP1Greet := 0;
      gP2Greet := 0;
    end;
    gState := stPlaying;
    RestartMouseVBL;
    clockTick := TickCount + 30;
    frameEnd := TickCount + 30;
    while gState = stPlaying do begin
      frameEnd := TickCount + 6;
      if gFrameCount mod 12 = 0 then begin
        { health drains with time }
        if gP1InPlay then begin
          DamagePlayer(1, 1, 0);
          if gPlayers[1].pHealth < 100 then PlaySound(sndCountDown);
        end;
        if gP2InPlay then begin
          DamagePlayer(2, 1, 0);
          if gPlayers[2].pHealth < 100 then PlaySound(sndCountDown);
        end;
      end;
      ScrollToPlayers;
      if (gPlayers[1].pHealth = 0) and (gPlayers[1].pState <> psOut) then PlayerDies(1);
      if (gPlayers[2].pHealth = 0) and (gPlayers[2].pState <> psOut) then PlayerDies(2);
      UpdateMonsters;
      MoveShots;
      MovePlayers;
      { draw everything in the visible 15x15 tiles }
      viewCol := gPixelToCell[gScroll.h];
      viewRow := gPixelToCell[gScroll.v];
      anim := gFrameCount mod 4;
      if anim = 3 then anim := 1;
      if gShowPointer <> 0 then HIDEPOIN;
      for y := viewRow to viewRow + 14 do
        for x := viewCol + 14 downto viewCol do begin
          what := gCollision[g_CellToPixel[x and 31], g_CellToPixel[y and 31]];
          case what of
            idTreasure..idLastTreasure: begin
              PlaceCollisionObject(g_CellToPixel[x and 31], g_CellToPixel[y and 31], anim + idTreasure);
              DRAWSPRI(g_CellToPixel[x and 31], g_CellToPixel[y and 31],
                       gObjPic[SignedByte(what)], gObjShd[SignedByte(what)]);
            end;
            idFood..idPowCapacity:
              DRAWSPRI(g_CellToPixel[x and 31], g_CellToPixel[y and 31],
                       gObjPic[SignedByte(what)], gObjShd[SignedByte(what)]);
            idFirstGen..idLastGen: begin
              if Random mod 12 = 0 then GeneratorSpawn(x, y, what);
              DRAWSPRI(g_CellToPixel[x and 31], g_CellToPixel[y and 31],
                       gObjPic[SignedByte(what)], gObjShd[SignedByte(what)]);
            end;
            idSpecial:
              case gMap[x and 31, y and 31] of
                tileTransporter..tileLastTransporter: begin
                  gMap[x, y] := anim + tileTransporter;
                  DRAWBLOC(g_CellToPixel[x and 31], g_CellToPixel[y and 31],
                           g_TilePtrByCell[SignedByte(anim + tileTransporter)]);
                end;
                tileTrap..tileLastTrap: begin
                  gMap[x, y] := anim + tileTrap;
                  DRAWBLOC(g_CellToPixel[x and 31], g_CellToPixel[y and 31],
                           g_TilePtrByCell[SignedByte(anim + tileTrap)]);
                end;
              end;
            idFirstMon..idLastMon:
              with gMonsters[what] do
                DRAWSPRI(mX, mY, gMonPic[mType, mDir, mFrame], gMonShd[mType, mDir, mFrame]);
            idPlayer1:
              if not odd(g_P1InvisTimer) then
                with gPlayers[1] do
                  DRAWSPRI(x, y, gHeroPic[1, pDir, pFrame], gHeroShd[1, pDir, pFrame]);
            idPlayer2:
              if not odd(g_P2InvisTimer) then
                with gPlayers[2] do
                  DRAWSPRI(x, y, gHeroPic[2, pDir, pFrame], gHeroShd[2, pDir, pFrame]);
          end;
        end;
      for x := 1 to 16 do
        with gShots[x] do
          case sKind of
            skNone: ;
            skWarrior: DRAWSPRI(sPos.h, sPos.v, gShotPic[sKind, g_DirRotations[sDir, sStep]],
                        gShotShd[sKind, g_DirRotations[sDir, sStep]]);
          otherwise
            DRAWSPRI(sPos.h, sPos.v, gShotPic[sKind, sDir], gShotShd[sKind, sDir]);
          end;
      if (gState = stPlaying) and boolean(gShowPointer) then SHOWPOIN;
      gFrameCount := gFrameCount + 1;
      if gInTreasureRoom <> 0 then begin
        { treasure room clock }
        if clockTick <= TickCount then begin
          gTreasureClock := gTreasureClock - 1;
          clockTick := TickCount + 60;
          PlaySound(sndHeartBeat);
        end;
        DRAWCLOC(gTreasureClock);
        if gTreasureClock < 1 then gState := stLevelOver;
      end
      else begin
        { idle timer: open the level up when the players dawdle }
        gIdleTimer := gIdleTimer - 1;
        if (gIdleTimer = 192) and (gDoorsOpened = 0) then begin
          IdleOpenDoors;
          gDoorsOpened := 1;
        end;
        if gIdleTimer = 0 then IdleWallsToExits;
      end;
      if g_P1InvisTimer > 0 then g_P1InvisTimer := g_P1InvisTimer - 1;
      if g_P2InvisTimer > 0 then g_P2InvisTimer := g_P2InvisTimer - 1;
      DRAWSCOR;
      while frameEnd > TickCount do ;
      REQUESTS;
      PlayQueuedSpeech;
    end;
    DRAWSCRE;
    REFRESHS;
    COPYTOSC;
    if (gState = stLevelOver) and boolean(gInTreasureRoom) then begin
      { leaving the treasure room: score the treasure }
      ERASECLO;
      frameEnd := TickCount + 180;
      Tlafter;
      if gP1InPlay then gP1InPlay := false
      else gPlayers[1].pScore := gPlayers[1].pScore + gP1Treasure * 100;
      if gP2InPlay then gP2InPlay := false
      else gPlayers[2].pScore := gPlayers[2].pScore + gP2Treasure * 100;
      gInTreasureRoom := 0;
      while (frameEnd > TickCount) and not Button do ;
    end;
  end;
  ACTIVEEX;
end;
