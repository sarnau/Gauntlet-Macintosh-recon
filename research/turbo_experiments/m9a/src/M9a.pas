program M9a;
{$U-}
{$R-}
{$S+}
uses MemTypes, QuickDraw, OSIntf, ToolIntf;
var gpad: integer;
{$S Seg2}
function F1(p: Ptr; n: integer): integer;
var i, r: integer; x: longint;
begin
  r := 0;
  for i := 1 to 8 do
    if BitTst(p, n * 8 - i) then r := (1 shl (i - 1)) + r;
  F1 := r;
end;
function F2(p: Ptr; n: integer): integer;
var i, r, j, k: integer;
begin
  r := 0;
  for i := 1 to 8 do
    if BitTst(p, (n shl 3) - i) then r := r + (1 shl (i - 1));
  F2 := r;
end;
{$S Main}
begin gpad := F1(nil, 1) + F2(nil, 2); end.
