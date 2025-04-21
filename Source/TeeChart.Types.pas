unit TeeChart.Types;

interface

type
  TListIndex = {$IF (CompilerVersion >= 36)}NativeInt{$ELSE}Integer{$ENDIF};
  TGlyphHandle = {$IF (CompilerVersion >= 36)}THandle{$ELSE}Cardinal{$ENDIF};

implementation

end.
