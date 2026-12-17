program DQ;
{$Q+}
var gi: integer; ga: array[1..10] of integer;
procedure TestProc(x: integer);
begin gi := x * 300; ga[x] := gi; end;
begin TestProc(2); end.
