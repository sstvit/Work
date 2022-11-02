//---------------------------------------------------------------------------
#include <vcl.h>
#pragma hdrstop
USERES("dclteepro9C4.res");
USEPACKAGE("dclstd40.bpi");
USEPACKAGE("teepro9C4.bpi");
USEPACKAGE("dcltee9C4.bpi");
USEUNIT("TeeChartPro.pas");
USEPACKAGE("Tee9C4.bpi");
USEPACKAGE("TeeDB9C4.bpi");
USEPACKAGE("TeeUI9C4.bpi");
USEPACKAGE("vcl40.bpi");
USEPACKAGE("vcldb40.bpi");
USEPACKAGE("TeeLanguage9C4.bpi");
USEPACKAGE("TeeWorld9C4.bpi");
//---------------------------------------------------------------------------
#pragma package(smart_init)
//---------------------------------------------------------------------------
//   Package source.
//---------------------------------------------------------------------------
int WINAPI DllEntryPoint(HINSTANCE hinst, unsigned long reason, void*)
{
        return 1;
}
//---------------------------------------------------------------------------
