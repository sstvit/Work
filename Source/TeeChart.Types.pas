unit TeeChart.Types;

interface

type
  TListIndex = {$IF (CompilerVersion >= 36)}NativeInt{$ELSE}Integer{$IFEND};
  TGlyphHandle = {$IF (CompilerVersion >= 36)}THandle{$ELSE}Cardinal{$IFEND};

implementation

end.
