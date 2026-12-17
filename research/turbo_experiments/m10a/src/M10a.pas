program M10a;
{$U-}
{$R-}
{$S+}
uses MemTypes, QuickDraw, OSIntf, ToolIntf, PackIntf;
type PlayerRec = record
       f0: array[0..25] of -128..127;
       y, x: integer;
       f30: array[0..3] of integer;
     end;
     Dir = -128..127;
var
  pad1: array[1..21076] of -128..127;
  colTable: array[0..9] of integer;
  pad2: array[1..196] of -128..127;
  gScrollX: integer;
  gScrollY: integer;
  pad3: array[1..1724] of -128..127;
  gPlayers: array[1..2] of PlayerRec;
  pad4: array[1..514] of -128..127;
  gInvis1: integer;
  gInvis2: integer;
{$S Ten}
function NearestDir(col, row: integer): Dir;
var p, d: Dir; t1, t2: longint;
begin
  if gInvis1 <> 0 then
    if gInvis2 <> 0 then begin NearestDir := 0; exit; end
    else p := 2
  else if gInvis2 <> 0 then p := 1
  else if abs(colTable[gPlayers[1].x - gScrollX + 3] - colTable[col - gScrollX + 3]) + abs(gPlayers[1].y - row)
        < abs(colTable[gPlayers[2].x - gScrollX + 3] - colTable[col - gScrollX + 3]) + abs(gPlayers[2].y - row) then
    p := 1
  else p := 2;
  d := 0;
  with gPlayers[p] do begin
    if colTable[x - gScrollX + 3] > colTable[col - gScrollX + 3] then d := ord(d) or 8;
    if colTable[x - gScrollX + 3] < colTable[col - gScrollX + 3] then d := ord(d) or 2;
    if y > row then d := ord(d) or 4;
    if y < row then d := ord(d) or 1;
  end;
  NearestDir := d;
end;
{$S Main}
begin gScrollY := NearestDir(1, 2); end.
