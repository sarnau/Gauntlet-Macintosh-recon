unit MyUnit(20);
{$O UnitLib}
{$U-}
interface
procedure UA(x: integer);
procedure UB;
implementation
var ug: integer;
procedure Hidden; begin ug := 1; end;
procedure UA; begin ug := x; Hidden; end;
procedure UB; begin UA(3); end;
end.
