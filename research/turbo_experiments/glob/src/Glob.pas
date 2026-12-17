program Glob;
{$U-}
type Color = (red, green, blue, white);
     Big = (b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,b10,b11,b12,b13,b14,b15,b16,
       b17,b18,b19,b20,b21,b22,b23,b24,b25,b26,b27,b28,b29,b30,b31,b32);
     SmallRec = record c: char; b: boolean; e: Color;
       s: -128..127; u: 0..255; i: integer; end;
     PRec = packed record c: char; b: boolean; e: Color;
       s: -128..127; u: 0..255; i: integer; end;
const kMax = 10;
      kStr = 'Hello';
var v1: boolean;
    v2: char;
    v3: Color;
    v4: -128..127;
    v5: 0..255;
    v6: integer;
    v7: Big;
    v8: SmallRec;
    v9: PRec;
    v10: array[1..3] of boolean;
    v11: packed array[1..3] of boolean;
    v12: array[1..3] of char;
    v13: packed array[1..3] of char;
    v14: string;
    v15: string[5];
    v16: set of Color;
    v17: set of char;
    v18: longint;
    v19: array[0..2] of Color;
    v20: boolean;
    v21: real;
begin
  v1 := true; v2 := 'a'; v3 := blue; v4 := -5; v5 := 200; v6 := kMax; v7 := b20;
  v8.c := 'x'; v8.b := true; v8.e := white; v8.s := -1; v8.u := 7; v8.i := 9;
  v9.c := 'x'; v9.b := true; v9.e := white; v9.s := -1; v9.u := 7; v9.i := 9;
  v10[2] := true; v11[2] := true; v12[2] := 'q'; v13[2] := 'q';
  v14 := kStr; v15 := 'ab'; v16 := [red, blue]; v17 := ['a'];
  v18 := 100000; v19[1] := green; v20 := false; v21 := 1.5;
  if v3 = blue then v4 := ord(v3);
end.
