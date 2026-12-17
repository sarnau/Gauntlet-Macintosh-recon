program RelV;
{$U-}
{$S+}
var g: integer;
{$S Two}
procedure A; begin g := 1; end;
{$L Tiny.Rel}
procedure MyProc; external;
procedure B; begin MyProc; end;
procedure Other; external;
{$S Three}
procedure C; begin Other; end;
{$S Main}
begin A; B; C; end.
