//---------------------------------------------------------------------------

#include <vcl.h>
#pragma hdrstop
USERES("TeeWorld9C4.res");
USEPACKAGE("vcl40.bpi");
USEPACKAGE("vcldb40.bpi");
USEPACKAGE("Tee9C4.bpi");
USEPACKAGE("TeePro9C4.bpi");
USEUNIT("TeeSHP.pas");
USEUNIT("TeeWorldSeries.pas");
USEFORMNS("TeeWorldSeriesEditor.pas", TeeWorldSeriesEditor, WorldSeriesEditor);

//---------------------------------------------------------------------------
#pragma package(smart_init)
//---------------------------------------------------------------------------

//   Package source.
//---------------------------------------------------------------------------

#pragma argsused
int WINAPI DllEntryPoint(HINSTANCE hinst, unsigned long reason, void*)
{
        return 1;
}
//---------------------------------------------------------------------------
