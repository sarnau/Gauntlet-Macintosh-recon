program Seg3;
{$U-}
{$S+}
var g1: integer;
procedure Fwd(x: integer); forward;
{$D+}
procedure A; begin g1 := 1; end;
procedure LongNameProc; begin g1 := 2; end;
{$D-}
{$S Two}
procedure Outer(y: integer);
var o1, o2: integer;
  procedure Inner1; begin o1 := y; end;
  procedure Inner2(z: integer);
    procedure Deep; begin o2 := z; end;
  begin Deep; Inner1; end;
begin Inner2(3); Fwd(o1); end;
{$S Three}
procedure Fwd; begin A; g1 := x; end;
{$D+}
function Fn(a: integer): integer; begin Fn := a + 1; end;
{$D-}
{$S Two}
procedure InTwoAgain; begin Outer(1); end;
begin Fwd(1); InTwoAgain; g1 := Fn(2); LongNameProc; end.
