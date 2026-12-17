program Cg1;
{$U-}
type Rec = record a: integer; b: longint; c: char; end;
     Str15 = string[15];
var gi: integer; gl: longint; gc: char; gb: boolean; gr: Rec; gs: Str15;
    garr: array[0..9] of integer; gset: set of 0..31; gbyte: 0..255;
procedure P1(x: integer; var y: integer; l: longint; var r: Rec; s: Str15);
var i: integer; t: longint;
begin
  i := x + y; y := i * 3; t := l * gl; gl := t div 7; gl := t mod 7;
  r.a := i; r.b := t;
  with r do begin a := 5; c := 'x'; end;
  gs := s;
end;
function F1(a, b: integer): integer;
begin F1 := a * b; end;
function F2(a: longint): boolean;
begin F2 := a > 0; end;
procedure P2;
var i: integer;
begin
  for i := 0 to 9 do garr[i] := i;
  for i := 9 downto 0 do garr[i] := garr[i] + 1;
  case gi of
    1: gi := 2;
    2, 3: gi := 4;
    5..7: gi := 8;
  otherwise gi := 0;
  end;
  if gi in [1, 3, 5] then gb := true;
  gset := [1, 2, gi];
  while gi < 10 do gi := gi + 1;
  repeat gi := gi - 1 until gi = 0;
  if gs = 'abc' then gb := not gb;
  gbyte := gi;
  gi := garr[gi];
end;
begin
  P1(1, gi, 2, gr, 'hi');
  gi := F1(2, 3);
  gb := F2(gl);
  P2;
end.
