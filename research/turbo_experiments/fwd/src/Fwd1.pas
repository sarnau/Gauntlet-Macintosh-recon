program Fwd1;
{$U-}
{$S+}
var g: integer;
{$S Two}
procedure Load2; begin end;
procedure Last(x: integer); forward;
procedure P; begin Last(1); end;
procedure Q; begin g := 2; end;
procedure Last; begin P; Q; end;
{$S Three}
procedure Last3; forward;
procedure Load3; begin end;
procedure R; begin end;
procedure Last3; begin R; end;
{$S Main}
begin Last(1); Last3; Load2; Load3; end.
