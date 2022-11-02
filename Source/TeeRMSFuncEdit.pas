{********************************************}
{     TeeChart Pro Charting Library          }
{ Copyright (c) 1995-2021 by Steema Software }
{         All Rights Reserved                }
{********************************************}
unit TeeRMSFuncEdit;
{$I TeeDefs.inc}

interface

uses
  {$IFNDEF LINUX}
  Windows, Messages,
  {$ENDIF}
  SysUtils, Classes,

  Graphics, Controls, Forms, Dialogs, StdCtrls,
  TeeEdiPeri, TeCanvas, ExtCtrls;

{
  Warning: This form is used for both TRMSFunction and TStdDeviationFunction.

  The reason is to share the same form for both functions to save resources,
  as both functions have only a "Complete" boolean property.
}

type
  TRMSFuncEditor = class(TTeeFunctionEditor)
    CBComplete: TCheckBox;
    procedure CBCompleteClick(Sender: TObject);
  private
    { Private declarations }
  protected
    procedure ApplyFormChanges; override;
    procedure SetFunction; override;
  public
    { Public declarations }
  end;

implementation

{$IFNDEF LCL}
{$R *.DFM}
{$ELSE}
{$R *.lfm}
{$ENDIF}

uses StatChar;

procedure TRMSFuncEditor.ApplyFormChanges;
begin
  inherited;

  if IFunction is TRMSFunction then
     TRMSFunction(IFunction).Complete:=CBComplete.Checked
  else
  if IFunction is TStdDeviationFunction then
     TStdDeviationFunction(IFunction).Complete:=CBComplete.Checked;
end;

procedure TRMSFuncEditor.CBCompleteClick(Sender: TObject);
begin
  EnableApply;
end;

procedure TRMSFuncEditor.SetFunction;
begin
  inherited;
  if IFunction is TRMSFunction then
     CBComplete.Checked:=TRMSFunction(IFunction).Complete
  else
     CBComplete.Checked:=TStdDeviationFunction(IFunction).Complete;
end;

initialization
  RegisterClass(TRMSFuncEditor);
end.
