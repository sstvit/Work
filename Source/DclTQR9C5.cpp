//---------------------------------------------------------------------------
#include <vcl.h>
#pragma hdrstop
USERES("DclTQR9C5.res");
USEPACKAGE("vcl50.bpi");
USEPACKAGE("vcldb50.bpi");
USEPACKAGE("TeeQR9C5.bpi");
USEUNIT("TeeQrTeeReg.pas");
USEPACKAGE("vclx50.bpi");
USEPACKAGE("TeeDB9C5.bpi");
USEPACKAGE("vclbde50.bpi");
USEPACKAGE("DclTee9C5.bpi");
USEPACKAGE("TEE9C5.bpi");
USEPACKAGE("TEEUI9C5.bpi");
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
