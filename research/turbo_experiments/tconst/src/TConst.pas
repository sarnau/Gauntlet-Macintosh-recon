program TConst;
{$U-}
const tc1: integer = 5;
      tc2: array[0..3] of integer = (1, 2, 3, 4);
var g1: integer; g2: integer;
begin g1 := tc1; g2 := tc2[g1]; end.
