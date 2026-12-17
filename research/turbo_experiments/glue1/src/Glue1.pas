program Glue1;
{$U-}
{$S+}
uses MemTypes, QuickDraw, OSIntf, ToolIntf, PackIntf;
var s: Str255; l: longint; h: Handle; i: integer;
procedure InMain; begin l := l * 3; end;
{$S Two}
procedure T1;
begin
  NumToString(l, s);
  h := NewHandle(10);
  i := l div 7;
  l := l mod 9;
  StringToNum(s, l);
end;
{$S Main}
begin InMain; T1; end.
