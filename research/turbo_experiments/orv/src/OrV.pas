program OrV;
{$U-}
{$S+}
uses MemTypes;
const kR = 8;
type Nib = 0..15;
var g1: -128..127; g2: Nib; g3: SignedByte; g4: integer; g5: 0..127; g6: -1..100;
{$S Two}
procedure P;
begin
  g1 := g1 or 8;
  g2 := g2 or 8;
  g3 := g3 or 8;
  g1 := ord(g1) or 8;
  g1 := g1 or kR;
  g1 := 8 or g1;
  g5 := g5 or 8;
  g6 := g6 or 8;
  g1 := g1 + 8;
  g2 := g2 + 8;
  g1 := g1 and 7;
end;
{$S Main}
begin P; end.
