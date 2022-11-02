//---------------------------------------------------------------------------

#include <vcl.h>
#pragma hdrstop
USERES("TeeWorld9C5.res");
USEPACKAGE("vcl50.bpi");
USEPACKAGE("vcldb50.bpi");
USEPACKAGE("Tee9C5.bpi");
USEPACKAGE("TeePro9C5.bpi");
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
