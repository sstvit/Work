{********************************************}
{ TeeChart Pro Charting Library              }
{ Copyright (c) 1995-2021 by Steema Software }
{         All Rights Reserved                }
{********************************************}
unit TeeMovAveFuncEdit;
{$I TeeDefs.inc}

interface

uses
  {$IFNDEF LINUX}
  Windows, Messages,
  {$ENDIF}
  SysUtils, Classes,

  Graphics, Controls, Forms, Dialogs, ComCtrls, StdCtrls,

  TeCanvas, TeEngine, TeeProcs, StatChar, TeeBaseFuncEdit;

type
  TMovAveFuncEditor = class(TBaseFunctionEditor)
    Label1: TLabel;
    Edit1: TEdit;
    UpDown1: TUpDown;
    Label2: TLabel;
    CBStyle: TComboFlat;
    Label3: TLabel;
    CBAlign: TComboFlat;
    procedure Edit1Change(Sender: TObject);
    procedure CBAlignChange(Sender: TObject);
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
{$R *.dfm}
{$ELSE}
{$R *.lfm}
{$ENDIF}

procedure TMovAveFuncEditor.SetFunction;
begin
  inherited;

  with TMovingAverageFunction(IFunction) do
  begin
    UpDown1.Position:=Round(Period);

    if Weighted then
       CBStyle.ItemIndex:=1
    else
    if WeightedIndex then
       CBStyle.ItemIndex:=2
    else
       CBStyle.ItemIndex:=0;

    CBAlign.ItemIndex:=Ord(PeriodAlign);
  end;
end;

procedure TMovAveFuncEditor.Edit1Change(Sender: TObject);
begin
  EnableApply;
end;

procedure TMovAveFuncEditor.ApplyFormChanges;
begin
  inherited;

  with TMovingAverageFunction(IFunction) do
  begin
    BeginUpdate;
    try
      Period:=UpDown1.Position;
      PeriodAlign:=TFunctionPeriodAlign(CBAlign.ItemIndex);
      Weighted:=CBStyle.ItemIndex=1;
      WeightedIndex:=CBStyle.ItemIndex=2;
    finally
      EndUpdate;
    end;
  end;
end;

procedure TMovAveFuncEditor.CBAlignChange(Sender: TObject);
begin
  EnableApply;
end;

initialization
  RegisterClass(TMovAveFuncEditor);
end.

