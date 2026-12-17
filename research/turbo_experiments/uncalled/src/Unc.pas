program Unc;
{$U-}
{$S+}
var g: integer;
{$S Two}
procedure A; begin g := 1; end;
procedure B; begin g := 2; end;
procedure C; begin g := 3; end;
procedure D; begin A; end;
{$S Main}
begin C; A; end.
