//---------------------------------------------------------------------------
#include <vcl.h>
#pragma hdrstop
USERES("dcltee9C5.res");
USEPACKAGE("dcldb50.bpi");
USEPACKAGE("tee9C5.bpi");
USEPACKAGE("teedb9C5.bpi");
USEPACKAGE("teeUI9C5.bpi");
USEPACKAGE("vcl50.bpi");
USEPACKAGE("vcldb50.bpi");
USEPACKAGE("vclx50.bpi");
USEFORMNS("TeeExpForm.pas", Teeexpform, TeeDlgWizard);
USEUNIT("TeeChartReg.pas");
USEUNIT("TeeChartExp.pas");
USEPACKAGE("dclbde50.bpi");
USEPACKAGE("dsnide50.bpi");
USEPACKAGE("Vclbde50.bpi");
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
