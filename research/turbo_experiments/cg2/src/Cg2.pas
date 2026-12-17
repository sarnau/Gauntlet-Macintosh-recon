program Cg2;
{$U-}
{$R-}
{$S+}
uses MemTypes, QuickDraw, OSIntf, ToolIntf, PackIntf;
type PlayerRec = record cls: -128..127; state: -128..127; x, y: integer; score: longint; end;
var gP: array[1..2] of PlayerRec;
    gA: array[0..31, 0..31] of -128..127;
    gI, gJ: integer; gL: longint; gB, gC: boolean;
    gPtr: Ptr; gH: Handle; gS: Str255;
procedure CopyBlk(src, dst: Ptr; n: longint); inline $205F, $225F, $201F, $A02E;
{$S Two}
{$D+}
function Dist(a, b, c, d: integer): boolean;
begin
  if gI = 0 then begin Dist := false; exit; end;
  Dist := abs(a - b) + abs(c - d) < abs(b - c) + abs(a - d);
end;
procedure Loops;
var i, j: integer;
begin
  for i := 0 to 31 do
    for j := 0 to 31 do
      gA[i, j] := 0;
  with gP[gI] do begin x := 1; y := x + 2; score := score + 100; end;
  if (gI > 0) and (gJ < 5) or gB then gC := true;
  if odd(gI) then gI := succ(gI) else gI := pred(gI);
  gI := gI div 4; gJ := gI mod 16; gJ := gI div 3; gL := gL div 1000;
  if gL > 100000 then gL := -gL;
  case gI of
    0: gJ := 1; 1: gJ := 2; 2: gJ := 3; 3: gJ := 4; 4: gJ := 5; 5: gJ := 6; 6: gJ := 7; 7: gJ := 8;
  end;
  gPtr := @gI; gPtr^ := 3; gH^^ := 4;
  CopyBlk(gPtr, @gJ, 2);
  gS := 'One'; gS := 'Two'; gS := 'One';
  ParamText('One', 'Three', '', '');
  gI := ord(gS[1]); gS[2] := chr(gI);
  gB := gS = 'Two';
  gL := gI; gI := gL;
  gI := gI * gJ; gL := gL * gI;
  gI := -gI; gB := not gB;
  gI := gI and $FF; gI := gI or 4; gI := gI shr 2; gI := gI xor 1;
end;
{$D-}
{$S Main}
begin Loops; gB := Dist(1, 2, 3, 4); end.
