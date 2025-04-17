unit TeeChart.Types;

interface

type
{$IF (CompilerVersion > 36) or Declared(RTLVersion122)}
  TListIndex = NativeInt;
  TGlyphHandle = THandle;
{$ELSE}
  TListIndex = Integer;
  TGlyphHandle = Cardinal;
{$ENDIF}

implementation

end.
