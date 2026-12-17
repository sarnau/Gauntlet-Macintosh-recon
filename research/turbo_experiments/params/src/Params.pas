program Params;
{$U-}
{$S+}
uses MemTypes, QuickDraw;
type R = record a, b: integer; c: longint; end;
var gr: R; gs: Str255; gb: boolean; gl: longint; gp: Ptr; gpt: Point; grect: Rect;
{$S Two}
procedure ValRec(r: R; s: Str255; var vs: Str255; p: Point; c: char; b: boolean);
begin gr := r; vs := s; gpt := p; gb := b and (c = 'a'); end;
function FL(x: longint): longint; begin FL := x + 1; end;
function FB(x: integer): boolean; begin FB := x > 2; end;
function FP: Ptr; begin FP := nil; end;
procedure W;
begin
  with gr do with grect do begin a := top; b := left; c := a * b; end;
  ValRec(gr, gs, gs, gpt, 'a', true);
  gl := FL(gl); gb := FB(3); gp := FP;
  SetRect(grect, 0, 0, 10, 20);
  if PtInRect(gpt, grect) then gb := false;
end;
{$S Main}
begin W; end.
