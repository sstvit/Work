//---------------------------------------------------------------------------

#include <basepch.h>
#pragma hdrstop
USERES("TeeWorld9C6.res");
USEPACKAGE("vcl60.bpi");
USEPACKAGE("vcldb60.bpi");
USEPACKAGE("Tee9C6.bpi");
USEPACKAGE("TeePro9C6.bpi");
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
