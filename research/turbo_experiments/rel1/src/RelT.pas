program RelT;
{$U-}
{$S+}
var g: integer;
procedure MyProc; external;
procedure Other; external;
{$L Tiny.Rel}
procedure P; begin g := 1; MyProc; end;
begin P; Other; end.
