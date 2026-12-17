program GOdd;
{$U-}
{$S+}
var a: integer; b: boolean;
procedure P; begin a := 1; b := true; end;
var c: integer; d: boolean;
procedure Q; var l1: boolean; l2: integer; l3: boolean; begin c := 2; d := false; l1 := true; l2 := 3; l3 := l1; end;
begin P; Q; end.
