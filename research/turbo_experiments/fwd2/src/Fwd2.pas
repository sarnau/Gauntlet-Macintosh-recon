program Fwd2;
{$U-}
{$S+}
var g: integer;
procedure LateA; forward;
procedure LateB(x: integer); forward;
{$S Two}
procedure Two1; begin LateA; end;
{$S Three}
procedure Load3; begin end;
procedure R3; begin g := 3; end;
procedure LateB; begin R3; g := x; end;
procedure LateA; begin R3; LateB(2); end;
{$S Main}
begin Two1; Load3; end.
