program UTest;
{$U-}
{$U UnitLib}
{$S+}
uses {$S Seg2} MyUnit;
var g: integer;
procedure P; begin g := 1; UB; end;
begin UA(1); P; end.
