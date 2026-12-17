program DPl;
{$U-}
{$S+}
var g: integer;
{$S Two}
procedure A; {$D+} begin g := 1; end;
{$D-}
procedure B; begin g := 2; {$D+} end;
{$D-}
procedure C; begin g := 3; end;
{$D+}
procedure Outer; procedure Inner; begin g := 4; end; begin Inner; end;
{$S Main}
begin A; B; C; Outer; end.
