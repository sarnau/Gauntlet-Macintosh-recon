program RelU;
{$U-}
var g: integer;
function SCSIReset: integer; external;
function SCSIGet: integer; external;
{$L SCSIGlue.Rel}
begin g := SCSIReset; g := SCSIGet; end.
