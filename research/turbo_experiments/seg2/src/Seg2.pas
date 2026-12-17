program Seg2;
{$U-}
{$S+}
var g1: integer; g2: longint; g3: char; g4: integer;
procedure A; begin g1 := 1; end;
procedure B(x: integer); begin g1 := x; end;
{$S Two}
procedure C; begin A; end;
procedure D; begin B(5); end;
{$S Three}
procedure E; begin C; D; end;
procedure F; begin E; end;
{$S Main}
begin F; E; A; end.
