program Glue2;
{$U-}
{$S+}
uses MemTypes, QuickDraw, OSIntf, ToolIntf, PackIntf;
var s: Str255; l: longint; h: Handle; i: integer;
{$S Two}
procedure T1;
begin
  StringToNum(s, l);
  l := l mod 9;
  i := l div 7;
  h := NewHandle(10);
  NumToString(l, s);
end;
{$S Main}
begin T1; end.
