# Names given to placeholder identifiers

The skeletons named unknown procedures after their segment and offset (`S07_0142` = B&W CODE 7 at $0142, `C05_0D4E` = Color CODE 5 at $0D4E) and unknown globals after their A5 offset (`g5D02`). These are the names they have now, chosen from what the code does. Names that apply in both builds were changed in `src/` and `src_color/`; six B&W names that no longer fit the Color routine were changed in `src_color/` only. Renaming changes no byte: Color is compiled with `{$D-}` and none of these procedures is in a B&W segment compiled with `{$D+}`. Both builds were rebuilt identical after the change (`tools/rename.py`, list in `docs/names/all.json`).

No placeholders are left in either source. The last seven were all B&W-only:

| Old | New | What it is |
|---|---|---|
| `S07_0004` | `RedrawWindowAndMenus` | Hides the cursor, restores the saved window image, redraws the menu bar and shows the cursor again; runs when the Treasure or Monsters help dialog closes with Done |
| `S07_0A62` | `DisableInGameItems` | Dead code (no jump-table entry, never called): disables File › Resume, Resurrect and Save Game. It pushes the menu ID 2 (`move.l #2,-(sp)`) where the live code passes `GetMHandle(2)`, so it would not have worked |
| `g4FC9`, `g4FCA`, `g4FCE` | part of `g_DirVectors: array[0..12] of Point` | Not globals. The skeleton generator took CODE 11's `lea -20430/-20426/-20425(A5)` for globals, but those are `gShots[player].sPos/.sDir/.sStep` (the base of `gShots[0]` plus the field offset, before the index is added). The bytes at A5-20430..-20425, first declared as the gap `x4FCE` (with `x4FFA` below it), are the last entries of `g_DirVectors`: `InitConstTables` fills 52 bytes, 13 points, one per direction mask 0..12 |
| `g5E16`, `g5E18` | `gMousePt.h`, `gMousePt.v` | Already merged into `gMousePt: Point` earlier; the old names survived only in comments |

## Padding in the globals

The sources declared the bytes between known globals as `xNNNN` padding (A5−$NNNN). No instruction of
either original reads or writes any of them as data; the only accesses inside two of them are
`lea`s of the element-0 base of the 1-based array next to them, which Turbo computes and then indexes.
Comparing the two builds' layouts sorted them out (both builds still identical afterwards):

| Padding | Now | Why |
|---|---|---|
| B&W `x5406`, `x5CF4`, `x5D14`, `x5E54`; Color `x5502`, `x5DF0`, `x5E10`, `x603A` | removed | Alignment: each follows a byte variable at an odd address and precedes a word-aligned one, so Turbo inserts the byte by itself (docs/TURBO_RULES.md 2.6) |
| B&W `x5E19` | `gMouseDir: SignedByte` | Declared but unused in B&W: the byte right after `gMousePt`, where Color keeps its mouse direction |
| Color `x5D82` | `gOldSoundVol: integer` | Declared but unused in Color: B&W's start-up sound volume, at the same place (B&W A5−23686, shifted by Color's −252); Color no longer calls GetSoundVol/SetSoundVol |
| Color `x6046` | `gDirectScreen: SignedByte` | Declared but unused in Color: B&W's direct-screen flag, again just before `gSpeechFirst`; with its alignment byte it fills the 2 bytes |
| B&W `x01C2` (4 bytes), `x5E26` (10); Color `x614C` (256, the size of a `Str255`) | kept | Unreferenced and with no counterpart in the other build, so what they were cannot be told |
| B&W `x509C`, Color `x5198` (4 bytes) | kept | Unreferenced; they are exactly where `gDirProbes[0, 0]` would be, the base Turbo uses to index `gDirProbes[0..12, 1..3]`, but no code touches the bytes themselves |

## Record fields

| Record | Old | New | Meaning |
|---|---|---|---|
| `PlayerRec` +1 | `pF1` | `pFrame` | Animation frame, the second index of the hero `SpriteSet`; 0–3 walk cycle, 4 firing, 3 and 6 during the exit spin |
| `PlayerRec` +2 | `pF2` | `pDir` | Facing direction mask (1 up, 2 right, 4 down, 8 left, diagonals ORed), the first `SpriteSet` index; shots leave in this direction |
| `MonsterRec` +1 | `mState` | `mFrame` | Animation frame: 0–3 walk cycle, 4 special‑action pose, 5 melee pose (not a state) |
| `MonsterRec` +9 | `mTimer` | `mAction` | What `UpdateMonsters` does next: 1 walk, 2 special action (lobber throws a rock, demon fires, invisible sorcerer reappears), 3 melee blow (not a timer) |
| `ShotRec` | `sF` | — | The raw-bytes variant was never used and was removed; the record is now plain fields, still 12 bytes |
| Color `DrawLevelPanel` | `p1` | `level` | The level number it draws |

The fields were renamed in both builds; both stayed identical.

## Procedures

| Old | New | Builds | What it does |
|---|---|---|---|
| `AllocOffscreen` | `AlertNeedsSixteenColors` | Color only (B&W keeps the old name, a different routine) | Shows DLOG 3000 ('only runs with sixteen colors') until OK is clicked |
| `C02_0C82` | `InitGlobalsAndTileTable` | Color only | Allocates the 4-bit tile/sprite/shot/pointer/glyph buffers and builds the tile and per-direction frame address tables (B&W InitGlobalsAndTileTable) |
| `C02_2E3E` | `RandomBelow` | Color only | Returns abs(Random) mod n, a random number 0..n-1 (dead: never called) |
| `C02_2E66` | `SetScreenColors` | Color only | Sets the 16 screen colours from 'CLUT' 1000+g6039 (unprotect, SetEntries, protect again) |
| `C05_0010` | `COPYFROM` | Color only | CopyBits game window -> offscreen buffer (B&W MacsBug COPYFROM); called by ACTIVEEX when play ends |
| `C05_0D4E` | `ClearLevelPanel` | Color only | Fills the level panel (336,320)-(512,342) black in the current port |
| `C05_170C` | `REQUESTS` | Color only | Sets the port to the offscreen and copies it to the window; the per-frame copy in GameLoop where B&W calls REQUESTS |
| `C08_1808` | `OpenLevelFile` | Color only | PBOpen 'Level Data' read-only on the start-up volume, return its refNum (B&W calls FSOpen inline) |
| `COPYTOSC` | `COPYTOSC` | both | Keep: CopyBits offscreen buffer -> game window (no direct-screen path in Color) |
| `DRAWCODE` | `DrawLevelPanel` | Color only (B&W keeps the old name, a different routine) | Clears the level panel, draws PICT 9008 ('Level') and the level number (2 or 4 digits) in the offscreen |
| `ERASESPR` | `EraseStatusGlyph` | Color only (B&W keeps the old name, a different routine) | Fills a 16x16 (wide) or 12x16 status-panel cell black in the offscreen (undoes CopyGlyph16/12) |
| `HIDEPOIN` | `ERASECLO` | Color only (B&W keeps the old name, a different routine) | Blanks the two clock digits at (408,0) and (424,0); GameLoop calls it where B&W calls ERASECLO |
| `InitGlobalsAndTileTable` | `OpenColorPorts` | Color only (B&W keeps the old name, a different routine) | Opens the screen CGrafPort (quits via the alert unless 4 bits per pixel), the 512x342 offscreen and the 32x32/24x24/16x16 work ports, then the centred game window |
| `LoadMap` | `ExpandSprites` | Color only (B&W keeps the old name, a different routine) | CopyBits-scales a locked strip of 16x16 4-bit frames to 32x32 frames at dest, then restores gPort5F5C/gPort5FC8 |
| `S02_225C` | `LoadPlayerClass` | both | Loads a player's hero sprites (expanded to 32x32) and class sounds for character class 0..3 (Elf, Valkyrie, Warrior, Wizard) |
| `S02_2E9C` | `StartSoundTask` | both | VInstalls the sound VBL task and starts the first asynchronous write to the Sound Driver |
| `S02_2EEC` | `StopSoundTask` | both | VRemoves the sound VBL task and clears the current sound and priority |
| `S02_3006` | `SaveWindowImage` | both | CopyBits game window -> offscreen buffer (dead in Color, its callers dropped it) |
| `S02_3030` | `RestoreWindowImage` | both | CopyBits offscreen buffer -> game window, clipped to its visRgn (update events, after file dialogs and the title) |
| `S02_31B6` | `DrawTitleScreen` | both | Title screen: PICT 9005 into the offscreen buffer (via a temporary gPort6034 pixmap), PICT 12000 into the window |
| `S02_327A` | `StartUpGame` | both | Start-up: Toolbox init, menus, colour ports and window, graphics buffers, maps, tables, sounds, sound/mouse VBL tasks, palette and game defaults |
| `S02_3356` | `ShutDownGame` | both | Quit: close the game resource file and remove the sound VBL task (B&W also restores the sound volume) |
| `S02_337E` | `LoadStartupSeg` | both | Empty procedure; calling it (from S07_0484) loads the start-up segment CODE 2 into memory |
| `S07_001A` | `CloseDeskAccessories` | both | Send the game window behind and close every desk accessory window in front of it |
| `S07_005E` | `SetNthCtlValue` | both | Set the value of the n-th control in a control list |
| `S07_00B2` | `HiliteNthCtl` | both | Hilite the n-th control in a control list |
| `S07_0106` | `NumberControls` | both | Store 1, 2, 3, ... in the refCons of a control list so hits can be identified |
| `S07_0142` | `ShowAboutBox` | both | Apple menu 'About Gauntlet': DLOG 1001, flash PICTs 5003/5004 with the 'Apprentice' tune until a click |
| `S07_0308` | `PlayTitleScreen` | both | Apple menu 'Title Screen' and startup: play the title music and sparkle the offscreen title picture onto the window in 4x4 squares until a click |
| `S07_0484` | `LoadMenuSegments` | both | Calls the empty S02_337E so CODE 2 and this segment are loaded before the menu loop (called from main) |
| `S07_0494` | `TreasureDialog` | both | Options menu 'Treasure': help screen DLOG 1005 (Treasures of Gauntlet) until Done |
| `S07_04CC` | `MonstersDialog` | both | Options menu 'Monsters': help screen DLOG 1004; Next goes on to TreasureDialog, Done closes |
| `S07_0668` | `ShowControlChoices` | both | (nested in ControlsDialog) set the radio buttons to the players' control schemes, dim player 2's in a one-player game |
| `S07_079A` | `ControlsDialog` | both | Options menu 'Controls': DLOG 1002, choose the control scheme (g5E1A/g5E1B, 0..3, distinct) of each player; Next goes on to MonstersDialog |
| `S07_0A92` | `ShowCharacterChoices` | both | (nested in CharactersDialog) set the radio buttons to the player count and classes, dim player 2's in a one-player game |
| `S07_0C06` | `CharactersDialog` | both | Options menu 'Characters': DLOG 1003, choose one/two players and each player's class (distinct), update File menu items; Next goes on to ControlsDialog |
| `S07_171E` | `PlaceCollisionWrapped` | both | Fill the 3x3 collision units at (x, y) with v, wrapping round the 96x96 grid via gColTable |
| `S07_18A8` | `CollisionSpotFree` | both | True if no corner of the 3x3 units at (x, y) holds a player (253) or a wall/obstacle code (250..252) |
| `S07_1A4C` | `RemoveMonster` | both | Clear monster m's collision units and its type (KillMonster without erasing the sprite) |
| `S07_1A84` | `SnapPlayerToCell` | both | Snap a player to the cell grid, remove monsters under it and mark its collision units |
| `S07_1D02` | `PlaceBesidePartner` | both | Put a resurrected player on the first free spot around the other player and mark its units |
| `S07_2228` | `ReadSaveBlock` | both | (nested in LoadGame) FSRead one block of the saved game; beep and close the file on error |
| `S07_2802` | `DiskFullDialog` | both | Show DLOG 5000 (insufficient space to save) until the mouse button is pressed |
| `S07_2848` | `WriteSaveBlock` | both | (nested in SaveGame) FSWrite one block of the game state; beep and close the file on error |
| `S07_2E34` | `DoMenuCommand` | both | Dispatch a MenuSelect/MenuKey result: Apple (About, Title Screen, DAs), File (Resume..Quit; Color: realloc offscreen if not 16 colors), Options (help dialogs) |
| `S07_2F74` | `DoKeyDown` | both | Key-down event: pass command-key shortcuts to DoMenuCommand |
| `S07_2FBA` | `DoMouseDown` | both | Mouse-down event: menu bar, desk accessory windows, window dragging |
| `S07_303A` | `DoUpdate` | both | Update event for the game window: redraw it from the offscreen buffer |
| `S07_30B2` | `DoActivate` | both | Activate event: set the port to the activated window, or back to the game window |
| `S07_30FC` | `MenuEventLoop` | both | Menu-mode event loop while gState is 1 or 2 (not playing); on exit clears DAs, blacks the window, resets the color table |
| `S08_0004` | `LoadObjectSeg` | both | Empty; called by PreloadSegments so the Segment Loader reads Color CODE 7 (objects, damage, sound) |
| `S08_0E94` | `MarkPlayerCell` | both | Snap player p to the cell under it, kill monsters there and mark the 3x3 units with id (player id, or key/bones when he died) |
| `S08_13E2` | `IsOnScreen` | both | True if collision unit (x, y) lies inside the visible 42x42-unit window |
| `S08_1432` | `CombineHits` | both | Merge two collision values: >253 (player) wins, then non-zero, then the smaller id |
| `S08_14A8` | `ProbeAhead` | both | Dead code: combined collision value of the three units ahead of (x, y) in direction dir |
| `S08_1716` | `RemoveObject` | both | Remove the object at (x, y): clear its collision units (B&W also erases the sprite) |
| `S08_19FA` | `QueueSpeech` | both | Queue two speech sounds for player p: k=1 'Welcome' + class name, else class name + warning k (needs food / about to die / life force) |
| `S08_1A48` | `PlayQueuedSpeech` | both | Start the first queued speech sound, or the second once nothing of priority 150 is playing |
| `S09_0004` | `LoadLevelSeg` | both | Empty; called by PreloadSegments so the Segment Loader reads Color CODE 8 (level loader) |
| `S10_0004` | `LoadMonsterSeg` | both | Empty; called by PreloadSegments so the Segment Loader reads Color CODE 9 (monster AI) |
| `S11_0004` | `LoadPlayerSeg` | both | Empty; called by PreloadSegments so the Segment Loader reads Color CODE 10 (input, pickups, players) |
| `S11_2A4A` | `MovePlayers` | both | Once per frame: GetKeys, Esc or backquote to menu, read each player's controls, move both players (unless stunned), use magic potions |
| `S12_0004` | `PreloadSegments` | both | Call the empty LOAD* / Load*Seg procedures so the drawing and game segments are in memory before play |
| `S12_0030` | `ScrollToPlayers` | both | Scroll the view by up to 2 cells towards the living player or the midpoint of both |
| `S12_03A8` | `StunPlayer` | both | Freeze a player for 30 frames (hit by the other player's shot under 'Shots Now Stun') |
| `S12_134E` | `PlayBriefMusic` | both | Play GSND 'Brief Music' from Gauntlet.snds and wait for it (a click fades it out) |
| `S12_1436` | `RestartMouseVBL` | both | VRemove and VInstall gMouseVBL with vblCount 1 |

## Globals

| Old | New | Builds | What it holds |
|---|---|---|---|
| `g4260` | `gNextDir` | both | Direction mask -> next of the 8 directions in turning order (3,2,6,4,12,8,9,1); used to search around a cell and to spin a player in an exit |
| `g51B4` | `gPixelToCell` | both | Collision unit 0..95 -> map cell (i div 3); inverse of g_CellToPixel (also used as kind div 3) |
| `g5CF3` | `gInTreasureRoom` : boolean | both | 1 while the current level is a treasure room (saved) |
| `g5CF6` | `gNextTreasureLevel` | both | Level number after which the next treasure room comes (11..14 at start, then +4..7) (saved) |
| `g5CF8` | `gP1Treasure` | both | Treasures player 1 picked up in this treasure room (bonus x100) (saved) |
| `g5CFA` | `gP2Treasure` | both | Treasures player 2 picked up in this treasure room (bonus x100) (saved) |
| `g5CFB` | `gShotsHurt` : boolean | both | Level extra 'Shots Now Hurt Other Players' (saved) |
| `g5CFC` | `gShotsStun` : boolean | both | Level extra 'Shots Now Stun Other Players' (saved) |
| `g5CFD` | `gP1InPlay` | both | Player 1 is on the playfield (not dead and not gone down an exit) (saved) |
| `g5CFE` | `gP2InPlay` | both | Player 2 is on the playfield (saved) |
| `g5CFF` | `gP1Greet` : boolean | both | Say 'Welcome, <class>' for player 1 at the next level start (set by InitPlayerClass) |
| `g5D00` | `gP2Greet` : boolean | both | Say 'Welcome, <class>' for player 2 at the next level start |
| `g5D02` | `gCurLevel` | both | Current level number of the game (1.., looked up in gLevelOrder from 8 on) (saved) |
| `g5D04` | `gNextLevel` | both | Level number to play next: current + 1, or 4/8 after Exit 4/Exit 8 (saved) |
| `g5D06` | `gP1StunTimer` | both | Frames player 1 stays frozen (30 when stunned, 2 after a transporter) (saved) |
| `g5D08` | `gP2StunTimer` | both | Frames player 2 stays frozen (saved) |
| `g5D0E` | `gIdleTimer` | both | Idle countdown (384 per level/action): at 192 connectors vanish, at 0 walls become exits (saved) |
| `g5D0F` | `gConnectorsGone` : boolean | both | Idle timer already removed the connectors on this level (saved) |
| `g5D10` | `gHiddenPotion` : boolean | both | Level extra 'Find the Hidden Potion': LoadLevel places a random power potion (saved) |
| `g5D13` | `gTwoPlayers` : boolean | both | Two-player game chosen in the Characters dialog |
| `g5E15` | `gMouseDir` | Color only | Direction mask last computed for the mouse-controlled player (written only, Color only) |
| `g5E1A` | `gP1Controls` | both | Player 1 control scheme: 0 mouse, 1 right keys, 2 keypad, 3 left keys (saved; ANALYSIS.md calls these 'classes', wrongly) |
| `g5E1B` | `gP2Controls` | both | Player 2 control scheme, 4 = none (one-player game) (saved) |
| `g5E1C` | `gShowPointer` : boolean | both | A living player uses the mouse: GameLoop draws the pointer sprite (SHOWPOIN) |
| `g5E28` | `gTreasureClock` | both | Seconds left in the treasure room (30 at entry; 0 ends it) |
| `g5E2A` | `gVRefNum` | both | Start-up volume (GetVol): restored after saving and used to open 'Level Data' |
| `g5E56` | `gSpeechFirst` | both | Speech sound slot queued to play first (0 = none) |
| `g5E58` | `gSpeechNext` | both | Speech sound slot queued after gSpeechFirst (0 = none) |
| `g6039` | `gPaletteID` | Color only | 'CLUT' id - 1000 for SetGamePalette (1 = title and menus, CLUT 1001; 0 = play, CLUT 1000, set by MenuEventLoop when play starts) |
| `g6042` | `gWindowRect` : Rect | Color only | Game window bounds: gOffPort.portRect centred on the screen, passed to NewWindow |
| `gPort5E84` | `gScreenPort` | Color only | CGrafPort on the screen: pixelSize check (must be 4), colour table, DragWindow bounds |
| `gPort5F5C` | `gScaleSrcPort` | Color only | CGrafPort used only by LoadMap as the 16-px source strip of the 2x CopyBits (32x32 between uses) |
| `gPort5FC8` | `gScaleDstPort` | Color only | CGrafPort used only by LoadMap as the 32-px destination of the 2x CopyBits (24x24 between uses) |
| `gPort6034` | `gGlyphPort` | Color only | 16x16 CGrafPort: source of CopyGlyph16/12 (status digits/icons) and the temporary 512x342 title-picture buffer |
