program DPl2;
{$U-}
{$S+}
var g: integer;
{$S Two}
{$D+}
procedure XOne; begin g := 1; end;
procedure {$D-} XTwo; begin g := 2; end;
{$D+}
procedure YOne; begin g := 3; end;
{$S Three}
{$D-}
procedure YTwo; begin g := 4; end;
{$D+}
procedure ZOne; begin g := 5; end;
var h: integer;
{$D-}
procedure ZTwo; begin g := 6; end;
{$D+}
procedure WOne; begin g := 7; end;
procedure WTwo; {$D-} begin g := 8; end;
{$S Main}
begin XOne; XTwo; YOne; YTwo; ZOne; ZTwo; WOne; WTwo; end.
