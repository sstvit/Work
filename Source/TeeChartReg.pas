{********************************************}
{ TeeChart Standard version                  }
{                                            }
{ Component Registration Unit                }
{                                            }
{ Comps:   TChart                            }
{          TDBChart                          }
{                                            }
{ Series:  TLineSeries                       }
{          TAreaSeries                       }
{          TPointSeries                      }
{          TBarSeries                        }
{          THorizBarSeries                   }
{          TPieSeries                        }
{          TBubbleSeries                     }
{          TGanttSeries                      }
{          TChartShape                       }
{          TArrowSeries                      }
{          TFastLineSeries                   }
{          THorizLineSeries                  }
{          THorizAreaSeries                  }
{                                            }
{ Other:                                     }
{          TButtonColor                      }
{          TButtonPen                        }
{          TButtonGradient                   }
{          TComboFlat                        }
{          TDraw3D                           }
{          TImageFiltered                    }
{          TTeePreviewPanel                   }
{                                            }
{          Multi-Language selector           }
{                                            }
{          TTeeDBCrossTab                    }
{                                            }
{          TTeeGDIPlus                       }
{                                            }
{ Copyright (c) 1995-2021 by Steema Software }
{ All Rights Reserved                        }
{                                            }
{********************************************}
unit TeeChartReg;
{$I TeeDefs.inc}

{$IFNDEF BCB}
{$IFNDEF LCL}
{$DEFINE TEEGDI}
{$ENDIF}
{$ENDIF}

{$IFDEF D10}
{$DEFINE TEEGDI}
{$ENDIF}

interface

Uses
  {$IFDEF LCL}
  PropEdits, ComponentEditors,
  {$ELSE}
  {$IFDEF D6DESIGNER}
  DesignIntf, DesignEditors, PropertyCategories,
  {$ELSE}
  DsgnIntf,
  {$ENDIF}
  {$ENDIF}

  Classes,

  {$IFDEF D6}
  Types,
  {$ENDIF}

  {$IFDEF TEEGDI}
  TeeGDIPlus, TeeGDIPlusEditor,
  {$ENDIF}

  TeEngine, Chart, TeCanvas;

{$R TeeChart.res}

{$IFNDEF D16}
{$IFDEF BCB}
{$DEFINE BCBONLY}
{$ENDIF}
{$ENDIF}

{$IFNDEF BCBONLY}
{$IFNDEF TEENOSERIESDESIGN}
{$IFNDEF TEELITE}
{$IFNDEF LCL}
{$DEFINE TEESHOWCUSTOMAXES}
{$ENDIF}
{$ENDIF}
{$ENDIF}
{$ENDIF}

{$IFNDEF NOTEEDB} // <-- For any ide "Starter" sku
{$DEFINE TEEDBREG}
{$ENDIF}

{$IFDEF D10}
{$DEFINE TEEGDI}
{$ENDIF}

type

{$IFDEF TEEEDITORS}

  TTeeClassProperty=class(TClassProperty)
  protected
    {$IFDEF LCL}
    function Designer:TTeeClassProperty;
    {$ENDIF}
    function GetObject:Integer;
  public
    function GetValue: string; override;
  end;

  TChartClassProperty=class(TTeeClassProperty)
  protected
    procedure InternalEditPage(AChart:TCustomChart; APage:Integer);
  public
    function GetAttributes : TPropertyAttributes; override;
  end;

  TChartCompEditor=class(TComponentEditor)
  protected
    Function Chart:TCustomChart; virtual;
  public
    procedure Edit; override;
    procedure ExecuteVerb( Index : Integer ); override;
    function GetVerbCount : Integer; override;
    function GetVerb( Index : Integer ) : string; override;
  end;

  {$IFDEF TEEGDI}
  TTeeGDIPlusCompEditor=class(TComponentEditor)
  protected
    Function GDIPlus:TTeeGDIPlus; virtual;
  public
    procedure Edit; override;
    procedure ExecuteVerb( Index : Integer ); override;
    function GetVerbCount : Integer; override;
    function GetVerb( Index : Integer ) : string; override;
  end;

  {$IFDEF D6}
  TTeePanelSelectionEditor = class(TSelectionEditor)
  public
    procedure RequiresUnits(Proc: TGetStrProc); override;
  end;
  {$ENDIF}

  {$ENDIF}

  {$IFDEF TEEDBREG}
  TDBChartCompEditor=class(TChartCompEditor)
  public
    procedure ExecuteVerb( Index : Integer ); override;
    function GetVerbCount : Integer; override;
    function GetVerb( Index : Integer ) : string; override;
  end;

  {$IFNDEF FPC}
  {$IFDEF D6}
  TTeeDBChartSelectionEditor = class(TSelectionEditor)
  public
    procedure RequiresUnits(Proc: TGetStrProc); override;
  end;
  {$ENDIF}
  {$ENDIF}

  {$ENDIF}

  TChartSeriesEditor=class(TComponentEditor)
  public
    procedure Edit; override;
    procedure ExecuteVerb( Index : Integer ); override;
    function GetVerbCount : Integer; override;
    function GetVerb( Index : Integer ) : string; override;
  end;

  TChartPenProperty=class(TChartClassProperty)
  public
    procedure Edit; override;
  end;

  TChartBrushProperty=class(TChartClassProperty)
  public
    procedure Edit; override;
  end;

  { Property Categories }
  {$IFNDEF D6}
  TChartAxesCategory = class(TPropertyCategory)
  public
    class function Name: string; override;
    class function Description: string; override;
  end;

  TChartWallsCategory = class(TPropertyCategory)
  public
    class function Name: string; override;
    class function Description: string; override;
  end;

  TChartTitlesCategory = class(TPropertyCategory)
  public
    class function Name: string; override;
    class function Description: string; override;
  end;

  TChart3DCategory = class(TPropertyCategory)
  public
    class function Name: string; override;
    class function Description: string; override;
  end;
  {$ENDIF}

  TPreviewPanelCompEditor=class(TComponentEditor)
  public
    procedure ExecuteVerb( Index : Integer ); override;
    function GetVerbCount : Integer; override;
    function GetVerb( Index : Integer ) : string; override;
  end;

{$ENDIF}

  TTeeDesigner={$IFDEF LCL}
               TPropertyEditorHook
               {$ELSE}
               {$IFDEF D6DESIGNER}
               IDesigner
               {$ELSE}
               IFormDesigner
               {$ENDIF}
               {$ENDIF}
               ;

  TTeeEditSeriesProc=procedure(ASeries:TChartSeries; ADesigner:TTeeDesigner);
  TTeeChartEditorHook=procedure(ADesigner: TTeeDesigner;
                                AList: TCustomSeriesList;
                                EditSeriesProc: TTeeEditSeriesProc;
                                AGroup: TSeriesGroup=nil);

  TTeeDesignOptionsHook=procedure;

Var
  TeeChartEditorHook   : TTeeChartEditorHook=nil;
  TeeDesignOptionsHook : TTeeDesignOptionsHook=nil;

{ for QrTeeReg.pas }
procedure EditChartDesign(AChart:TCustomChart);

procedure EditSeriesProc(ASeries:TChartSeries; ADesigner:TTeeDesigner);

procedure Register;

{$IFDEF SPLASH_BDS}
//type
//  TeeChartIDE=class
//  public
//    class procedure IDERegister; static;
//  end;

procedure IDERegister;

{$ENDIF}

implementation

{$IFNDEF LCL}
{$IFNDEF BCBONLY}
{$IFNDEF TEENOSERIESDESIGN}
{$DEFINE TEECOLLECTIONEDITOR}
{$ENDIF}
{$ENDIF}
{$ENDIF}

Uses {$IFNDEF LINUX}
     Windows,
     {$ENDIF}

     TypInfo,
     SysUtils,

     {$IFDEF TEEDBREG}
     DB,

     {$IFNDEF NOUSE_BDE}
     {$IFNDEF LCL}
     DBTables,
     {$ENDIF}
     {$ENDIF}

     {$ENDIF}

     Clipbrd, Graphics, Forms, Controls, Dialogs, Menus,

     TeeGalleryPanel, EditChar, TeeProcs, TeeConst, TeeAbout,
     TeeEditCha, TeeEdiSeri, TeeEdiGene, TeeEdiGrad, TeeShadowEditor,
     TeeDraw3D, TeePreviewPanel, TeePreviewPanelEditor,

     {$IFDEF TEEEXCEPTIONS}
     TeeException,
     {$ENDIF}

     {$IFDEF TEEEDITORS}
     //PicEdit,
     {$ENDIF}

     {$IFDEF TEEDBREG}
     DBChart, DBEditCh, TeeDBEdit,

     TeeData, TeeDBCrossTab, TeeDBCrossTabEditor,
     {$ENDIF}

     {$IFDEF SPLASH_BDS}
     Borland.Studio.ToolsAPI,
     {$ENDIF}

     TeeCustEdit, Series, TeeSourceEdit, TeePoEdi,
     TeePieEdit, TeeAreaEdit, TeeBarEdit, TeeFLineEdi, TeePenDlg,
     TeeBrushDlg, GanttCh, TeeShape, BubbleCh, ArrowCha, TeeArrowEdi,
     TeeGanttEdi, TeeShapeEdi, TeeCustomFuncEditor, TeeAvgFuncEditor,
     TeePrevi, TeExport, TeeFilters, TeeFiltersEditor,
     TeeCustomShapeEditor

     {$IFDEF TEELITE}
     , TeeDesignOptions
     {$ENDIF}

     {$IFNDEF LCL} // LCL Bug: Can't find DBCtrls unit
     , TeeExpForm
     {$ENDIF}

     {$IFDEF TEECOLLECTIONEDITOR}
     , ColnEdit
     {$ENDIF}
     ;

{$IFDEF TEEEDITORS}
type
  TChartLegendProperty=class(TChartClassProperty)
  public
    procedure Edit; override;
  end;

  TChartAxisProperty=class(TChartClassProperty)
  public
    procedure Edit; override;
  end;

  TChartAxisTitleProperty=class(TTeeClassProperty)
  public
    function GetAttributes : TPropertyAttributes; override;
  end;

  TCustomSeriesListProperty=class(TTeeClassProperty)
  public
    procedure Edit; override;
    function GetAttributes : TPropertyAttributes; override;
  end;

  TChartToolsProperty=class(TTeeClassProperty)
  public
    procedure Edit; override;
    function GetAttributes : TPropertyAttributes; override;
  end;

  TChartAnimationsProperty=class(TTeeClassProperty)
  public
    procedure Edit; override;
    function GetAttributes : TPropertyAttributes; override;
  end;

  TSeriesPointerProperty=class(TChartClassProperty)
  public
    procedure Edit; override;
  end;

  TChartTitleProperty=class(TChartClassProperty)
  public
    procedure Edit; override;
  end;

  TChartWallProperty=class(TChartClassProperty)
  public
    procedure Edit; override;
  end;

  TChartGradientProperty=class(TChartClassProperty)
  public
    procedure Edit; override;
  end;

  TTeeShadowProperty=class(TChartClassProperty)
  public
    procedure Edit; override;
  end;

  TTeeCustomShapeProperty=class(TChartClassProperty)
  public
    procedure Edit; override;
  end;

  TTeeEmbossProperty=class(TChartClassProperty)
  public
    procedure Edit; override;
  end;

  TSeriesMarksProperty=class(TChartClassProperty)
  public
    procedure Edit; override;
  end;

  TView3DOptionsProperty=class(TChartClassProperty)
  public
    procedure Edit; override;
  end;

  TChartPageProperty=class(TChartClassProperty)
  public
    procedure Edit; override;
  end;

  {
  TTeePictureProperty=class(TPictureProperty)
  public
    function GetAttributes: TPropertyAttributes; override;
  end;
  }

  TFilterItemsProperty=class(TTeeClassProperty)
  public
    procedure Edit; override;
    function GetAttributes: TPropertyAttributes; override;
  end;

  {$IFDEF TEECOLLECTIONEDITOR}
  TCustomAxesProperty=class(TTeeClassProperty)
  public
    procedure Edit; override;
    function GetAttributes: TPropertyAttributes; override;
  end;
  {$ENDIF}
  
  TImageFilteredEditor=class(TComponentEditor)
  public
    procedure Edit; override;
    procedure ExecuteVerb( Index : Integer ); override;
    function GetVerbCount : Integer; override;
    function GetVerb( Index : Integer ) : string; override;
  end;
{$ENDIF}

{$IFDEF TEEDBREG}
type
  TDesignSources=class
    FAddCurrent   : Boolean;
    FItems        : TStrings;
    FFormDesigner : TTeeDesigner;
    FProc         : TAddComponentDataSource;
    Procedure AddDataSource(Const St:String);
  end;

Procedure TDesignSources.AddDataSource(Const St:String);
var tmpComp : TComponent;
begin
  if St<>'' then
  begin
    tmpComp:=FFormDesigner.GetComponent(St);
    if Assigned(tmpComp) and Assigned(FProc) then
       FProc(tmpComp,FItems,FAddCurrent);
  end;
end;

Procedure DesignTimeOnGetDesignerNames( const AProc      : TAddComponentDataSource;
                                        const ASeries    : TChartSeries;
                                        const AItems     : TStrings;
                                        AddCurrent : Boolean );
Var tmpForm : TCustomForm;
begin
  tmpForm:=nil;

  {$IFDEF D9}
  if ASeries.Owner is TCustomForm then
     tmpForm:=TCustomForm(ASeries.Owner);
  {$ENDIF}

  if not Assigned(tmpForm) then
     tmpForm:=GetParentForm(ASeries.ParentChart);

  if Assigned(tmpForm) and Assigned(tmpForm.Designer) then
  With TDesignSources.Create do
  try
    FProc:=AProc;
    FItems:=AItems;
    FAddCurrent:=AddCurrent;

    {$IFDEF LCL}
    FFormDesigner:=nil;  // LCL Pending.
    {$ELSE}
    {$IFDEF D6DESIGNER}
    tmpForm.Designer.QueryInterface(IDesigner,FFormDesigner);
    {$ELSE}
    FFormDesigner:=tmpForm.Designer as TTeeDesigner;
    {$ENDIF}
    {$ENDIF}

    {$IFNDEF LCL}

    {$IFDEF TEEDBREG}
    FFormDesigner.GetComponentNames(GetTypeData(TDataSource.ClassInfo),AddDataSource);
    FFormDesigner.GetComponentNames(GetTypeData(TDataSet.ClassInfo),AddDataSource);
    {$ENDIF}

    FFormDesigner.GetComponentNames(GetTypeData(TChartSeries.ClassInfo),AddDataSource);
    FFormDesigner.GetComponentNames(GetTypeData(TTeeSeriesSource.ClassInfo),AddDataSource);

    {$ENDIF}
  finally
    Free;
  end;
end;
{$ENDIF}

{ TTeeClassProperty }
{$IFDEF LCL}
function TTeeClassProperty.Designer:TTeeClassProperty;
begin
  result:=Self;
end;
{$ENDIF}

function TTeeClassProperty.GetObject:Integer;
begin
  result:=GetOrdValue;
end;

function TTeeClassProperty.GetValue: string;
begin
  FmtStr(Result, '(%s)', [GetPropType^.Name]); // Do not localize
end;

{ Chart Editor }
procedure EditChartDesign(AChart:TCustomChart);
var Part : TChartClickedPart;
begin
  try
    With AChart do CalcClickedPart(GetCursorPos,Part);
    EditChartPart(nil,AChart,Part);
  except
    on E:Exception do
    begin
      {$IFDEF TEEEXCEPTIONS}
      TTeeExceptionForm.Send('EDIT',E);
      {$ENDIF}
      raise;
    end;
  end;
end;

{ EditSeriesProc }
procedure EditSeriesProc(ASeries:TChartSeries; ADesigner:TTeeDesigner);
begin
  EditSeries(nil,ASeries);

  if Assigned(ADesigner) then
     ADesigner.Modified{$IFDEF LCL}(ASeries){$ENDIF};
end;

{$IFDEF TEEEDITORS}

(*
// DISABLED. "Filter" property does not show at IDE Object Inspector
{ TTeePictureProperty }
function TTeePictureProperty.GetAttributes: TPropertyAttributes;
begin
  Result:=[paSubProperties]+inherited GetAttributes;
end;
*)

{ TFilterItemsProperty }

{$IFNDEF D7}
type
  TOwnedCollectionAccess=class(TOwnedCollection);
{$ENDIF}

procedure TFilterItemsProperty.Edit;
var tmp : TPersistent;
begin
  {$IFDEF D7}
  tmp:=TFilterItems(GetObject).Owner;
  {$ELSE}
  tmp:=TOwnedCollectionAccess(TFilterItems(GetObject)).GetOwner;
  {$ENDIF}

  if Assigned(tmp) and (tmp is TTeePicture) then
  begin
    if ShowFiltersEditor(nil,TTeePicture(tmp)) then
    begin
      TTeePicture(tmp).Repaint;
      Designer.Modified;
    end;
  end
  else
  if ShowFiltersEditor(nil,nil,TFilterItems(GetObject)) then
     Designer.Modified;
end;

function TFilterItemsProperty.GetAttributes: TPropertyAttributes;
begin
  Result := [paDialog, paReadOnly]; // paVCL?
end;

{$IFDEF TEECOLLECTIONEDITOR}
{ TCustomAxesProperty }

procedure TCustomAxesProperty.Edit;
var tmp : TChartAxis;
    tmpColl : TOwnedCollection;
begin
  tmpColl:=TOwnedCollection(GetObject);

  {$IFDEF D7}
  tmp:=TChartAxis(tmpColl.Owner);
  {$ELSE}
  tmp:=TChartAxis(TOwnedCollectionAccess(tmpColl).GetOwner);
  {$ENDIF}

  if Assigned(tmp) then
     ShowCollectionEditor(Designer,tmp.ParentChart,tmp.SubAxes,'SubAxes'); // Do not localize
end;

function TCustomAxesProperty.GetAttributes: TPropertyAttributes;
begin
  Result := [paDialog, paReadOnly]; // paVCL?
end;
{$ENDIF}

{ TImageFilteredEditor }

procedure TImageFilteredEditor.Edit;
var tmp : TImageFiltered;
begin
  tmp:=TImageFiltered(Component);

  if Assigned(tmp.Picture) then
     if ShowFiltersEditor(nil,tmp.Picture.Graphic, tmp.Filters) then
     begin
       tmp.Repaint;
       Designer.Modified;
     end;
end;

procedure TImageFilteredEditor.ExecuteVerb( Index : Integer );
begin
  if Index=0 then Edit
             else inherited;
end;

function TImageFilteredEditor.GetVerbCount : Integer;
begin
  result:=inherited GetVerbCount+1;
end;

function TImageFilteredEditor.GetVerb( Index : Integer ) : string;
begin
  if Index=0 then result:=TeeMsg_MenuFilters
             else result:=inherited GetVerb(Index);
end;

{ TChartCompEditor }
Function TChartCompEditor.Chart:TCustomChart;
begin
  result:=TCustomChart(Component);
end;

procedure TChartCompEditor.Edit;
begin
  EditChartDesign(Chart);
  Designer.Modified;
end;

procedure TChartCompEditor.ExecuteVerb( Index : Integer );

  procedure InternalTeeExport;
  begin
    try
      TeeExport(Application,Chart);
    except
      on E:Exception do
      begin
        {$IFDEF TEEEXCEPTIONS}
        TTeeExceptionForm.Send('EXPORT',E);
        {$ENDIF}
        raise;
      end;
    end;
  end;

  procedure InternalChartPreview;
  begin
    try
      ChartPreview(nil,Chart);
    except
      on E:Exception do
      begin
        {$IFDEF TEEEXCEPTIONS}
        TTeeExceptionForm.Send('PREVIEW',E);
        {$ENDIF}
        raise;
      end;
    end;
  end;

begin
  Case Index of
    0..3: TeeShowAboutBox;
    4: Edit;
    5: InternalChartPreview;
    6: InternalTeeExport;
  else
  begin
   case Index of
   {$IFDEF TEESHOWCUSTOMAXES}
    7: ShowCollectionEditor(Designer,Chart,Chart.CustomAxes,'CustomAxes'); // Do not localize
    {$IFDEF BCBONLY}
    8: if Assigned(TeeDesignOptionsHook) then TeeDesignOptionsHook;
    {$ELSE}
    8: if Assigned(TeeChartEditorHook) then
          TeeChartEditorHook(Designer,Chart.SeriesList,EditSeriesProc)
       else
       if Assigned(TeeDesignOptionsHook) then TeeDesignOptionsHook;

    9: if Assigned(TeeDesignOptionsHook) then TeeDesignOptionsHook;
    {$ENDIF}
   {$ELSE}
   {$IFDEF BCBONLY}
    7: if Assigned(TeeDesignOptionsHook) then TeeDesignOptionsHook;
   {$ELSE}
    7: if Assigned(TeeChartEditorHook) then
          {$IFNDEF LCL} // LCL Pending.
          TeeChartEditorHook(Designer,Chart.SeriesList,EditSeriesProc)
          {$ENDIF}
       else
       if Assigned(TeeDesignOptionsHook) then TeeDesignOptionsHook;

    8: if Assigned(TeeDesignOptionsHook) then TeeDesignOptionsHook;
   {$ENDIF}
   {$ENDIF}
   else inherited;
   end;
  end;
  end;
end;

function TChartCompEditor.GetVerbCount : Integer;
begin
  Result:=inherited GetVerbCount+{$IFDEF TEESHOWCUSTOMAXES}8{$ELSE}7{$ENDIF};
  if Assigned(TeeChartEditorHook) then Inc(result);
  if Assigned(TeeDesignOptionsHook) then Inc(result);
end;

function TChartCompEditor.GetVerb( Index : Integer ) : string;
begin
  result:='';
  Case Index of
    0: begin
         result:=TeeMsg_Version;
         if TeeIsTrial then result:=result+' TRIAL'; // Do not localize
       end;

    1: result:=TeeMsg_Copyright;
    2: result:=cLineCaption;
    3: result:=TeeMsg_About;
    4: result:=TeeMsg_EditChart;
    5: result:=TeeMsg_PrintPreview;
    6: result:=TeeMsg_ExportChart;
   else
   begin
     case Index of
     {$IFDEF TEESHOWCUSTOMAXES}
        7: result:=TeeMsg_CustomAxes;
        {$IFDEF BCBONLY}
        8: result:=TeeMsg_Options;
        {$ELSE}
        8: if Assigned(TeeChartEditorHook) then result:=TeeMsg_SeriesList
                                           else result:=TeeMsg_Options;
        9: result:=TeeMsg_Options;
        {$ENDIF}

     {$ELSE}
        {$IFDEF BCBONLY}
        7: result:=TeeMsg_Options;
        {$ELSE}
        7: if Assigned(TeeChartEditorHook) then result:=TeeMsg_SeriesList
                                           else result:=TeeMsg_Options;
        8: result:=TeeMsg_Options;
        {$ENDIF}
     {$ENDIF}
     end;
   end;
  end;

  {$IFDEF LCL}
  result:=AnsiToUTF8(result);
  {$ENDIF}
end;

procedure TChartSeriesEditor.Edit;
begin
  {$IFNDEF LCL} // LCL Pending.
  EditSeriesProc(TChartSeries(Component),Designer);
  {$ENDIF}
end;

procedure TChartSeriesEditor.ExecuteVerb( Index : Integer );
begin
  if Index=0 then Edit else inherited;
end;

function TChartSeriesEditor.GetVerbCount : Integer;
begin
  result:=inherited GetVerbCount+1;
end;

function TChartSeriesEditor.GetVerb( Index : Integer ) : string;
begin
  if Index=0 then result:=TeeMsg_Edit
             else result:=inherited GetVerb(Index);
end;

{$IFDEF TEEGDI}

{ TTeeGDIPlusCompEditor }

Function TTeeGDIPlusCompEditor.GDIPlus:TTeeGDIPlus;
begin
  result:=TTeeGDIPlus(Component);
end;

procedure TTeeGDIPlusCompEditor.Edit;
begin
  if TGDIPlusEditor.ModalShow(nil,GDIPlus) then
     Designer.Modified;
end;

procedure TTeeGDIPlusCompEditor.ExecuteVerb( Index : Integer );
begin
  Case Index of
    0: Edit;
  else
    inherited;
  end;
end;

function TTeeGDIPlusCompEditor.GetVerbCount : Integer;
begin
  Result:=inherited GetVerbCount+1;
end;

function TTeeGDIPlusCompEditor.GetVerb( Index : Integer ) : string;
begin
  case Index of
    0: result:=TeeMsg_Edit;
  else
    result:=inherited GetVerb(Index);
  end;
end;

{$IFDEF D6}
procedure TTeePanelSelectionEditor.RequiresUnits(Proc: TGetStrProc);
var t : Integer;
    tmp : TCustomTeePanel;
begin
  inherited;

  for t:=0 to Designer.Root.ComponentCount-1 do
    if Designer.Root.Components[t] is TCustomTeePanel then
    begin
      tmp:=TCustomTeePanel(Designer.Root.Components[t]);

      if tmp.Canvas is TGDIPlusCanvas then
      begin
        {$IFDEF D16}
        Proc('VclTee.TeeGDIPlus');
        {$ELSE}
        Proc('TeeGDIPlus');
        {$ENDIF}

        break;
      end
      (*
      else
      if tmp.Canvas is TGLCanvas then
      begin
        {$IFDEF D16}
        Proc('VclTee.TeeGLCanvas');
        {$ELSE}
        Proc('TeeGLCanvas');
        {$ENDIF}
      end;
      *)
    end;
end;
{$ENDIF}

{$ENDIF}

{ Generic Chart Class Editor (for chart sub-components) }

{ TChartClassProperty }
function TChartClassProperty.GetAttributes: TPropertyAttributes;
begin
  Result := [paSubProperties,paDialog];
end;

procedure TChartClassProperty.InternalEditPage( AChart:TCustomChart;
                                                APage:Integer);
begin
  try
    EditChartPage(nil,AChart,APage);
    Designer.Modified;
  except
    on E:Exception do
    begin
      {$IFDEF TEEEXCEPTIONS}
      TTeeExceptionForm.Send('EPAGE',E);
      {$ENDIF}
      raise;
    end;
  end;
end;

{ Chart Legend Editor }
procedure TChartLegendProperty.Edit;
begin
  EditChartLegend(nil,TCustomChart(TChartLegend(GetObject).ParentChart));
  Designer.Modified;
end;

{ Axis Chart Editor }
procedure TChartAxisProperty.Edit;
begin
  EditChartAxis(nil,TChartAxis(GetObject));
  Designer.Modified;
end;

{ Series list Editor (used by Chart1.SeriesList and TSeriesGroup.Series properties) }
function TCustomSeriesListProperty.GetAttributes: TPropertyAttributes;
begin
  Result := [paDialog];
end;

procedure TCustomSeriesListProperty.Edit;
var AList  : TCustomSeriesList;
    t      : Integer;
    AGroup : TSeriesGroup;
begin
  AList:=TCustomSeriesList(GetObject);

  if Assigned(TeeChartEditorHook) then
  begin
   {$IFNDEF LCL} // LCL Pending.
   AGroup:=nil;

   with AList.Owner.SeriesGroups do
   for t:=0 to Count-1 do
       if Items[t].Series=AList then
       begin
         AGroup:=Items[t];
         break;
       end;

   TeeChartEditorHook(Designer,AList,EditSeriesProc,AGroup)
   {$ENDIF}
  end
  else
  begin
    EditChart(nil,AList.Owner as TCustomChart);
    Designer.Modified;
  end;
end;

{ Chart Tools Editor }
procedure TChartToolsProperty.Edit;
var AChart : TCustomChart;
begin
  AChart:=TCustomChart(TChartTools(GetObject).Owner);

  if AChart.Tools.Count>0 then
     EditChartTool(nil,AChart.Tools[0])
  else
     EditChart(nil,AChart);

  Designer.Modified;
end;

{ Chart Animations Editor }
procedure TChartAnimationsProperty.Edit;
var Chart : TCustomChart;
begin
  Chart:=TCustomChart(TChartAnimations(GetObject).Owner);

  if Chart.Animations.Count>0 then
     EditChartAnimation(nil,Chart.Animations[0])
  else
     EditChart(nil,Chart);

  Designer.Modified;
end;

function TChartToolsProperty.GetAttributes : TPropertyAttributes;
begin
  Result := [paDialog];
end;

function TChartAnimationsProperty.GetAttributes : TPropertyAttributes;
begin
  Result := [paDialog];
end;


{ Chart Axis Title Editor }
function TChartAxisTitleProperty.GetAttributes: TPropertyAttributes;
begin
  Result := [paSubProperties];
end;

{ Chart Title Editor }
procedure TChartTitleProperty.Edit;
begin
  EditChartTitle(nil,TChartTitle(GetObject));
  Designer.Modified;
end;

{ Chart Wall Editor }
procedure TChartWallProperty.Edit;
begin
  EditChartWall(nil,TChartWall(GetObject));
  Designer.Modified;
end;

{ Series Pointer Editor }
procedure TSeriesPointerProperty.Edit;
var tmp : TSeriesPointer;
begin
  tmp:=TSeriesPointer(GetObject);

  if tmp.ParentSeries is TCustomSeries then
     {$IFNDEF LCL} // LCL Pending.
     EditSeriesProc(tmp.ParentSeries,Designer)
     {$ENDIF}
  else
  if EditSeriesPointer(nil,tmp) then
     Designer.Modified;
end;

{ ChartPen Editor }
procedure TChartPenProperty.Edit;
begin
  if EditChartPen(nil,TChartPen(GetObject)) then
     Designer.Modified;
end;

{ ChartBrush Editor }
procedure TChartBrushProperty.Edit;
begin
  if EditChartBrush(nil,TChartBrush(GetObject)) then
     Designer.Modified;
end;

procedure TChartPageProperty.Edit;
begin
  InternalEditPage(TCustomChart(TChartPage(GetObject).Parent),teeEditPagingPage);
end;

{ Chart Series Marks Editor }
procedure TSeriesMarksProperty.Edit;
var ASeriesMarks : TSeriesMarks;
begin
  ASeriesMarks:=TSeriesMarks(GetObject);

  if Assigned(ASeriesMarks) and Assigned(ASeriesMarks.ParentSeries) then
  begin
    EditSeriesMarks(nil,ASeriesMarks.ParentSeries);
    Designer.Modified;
  end;
end;

{ Gradient Editor }
procedure TChartGradientProperty.Edit;
begin
  if EditTeeGradient(nil,TCustomTeeGradient(GetObject)) then
     Designer.Modified;
end;

{ TTeeShadowProperty }
procedure TTeeShadowProperty.Edit;
begin
  if EditTeeShadow(nil,TTeeShadow(GetObject)) then
     Designer.Modified;
end;

{ TTeeCustomShapeProperty }
procedure TTeeCustomShapeProperty.Edit;
begin
  if EditTeeCustomShape(nil,TTeeCustomShape(GetObject)) then
     Designer.Modified;
end;

{ TTeeEmbossProperty }
procedure TTeeEmbossProperty.Edit;
begin
  with TTeeShadowEditor.Create(nil) do
  try
    RefreshControls(TTeeEmboss(GetObject));

    if ShowModal=mrOk then
       Designer.Modified;
  finally
    Free;
  end;
end;

(*
{ Bar Series Gradient Editor }
procedure TBarSeriesGradientProperty.Edit;
begin
  EditTeeGradient(nil,TBarSeriesGradient(GetObject),True,True);
end;
*)

{ TSeriesDataSource Property }
type
  TSeriesDataSourceProperty = class(TComponentProperty)
  private
    FAddDataSetProc:TGetStrProc;
    procedure AddDataSource(Const S:String);
    {$IFDEF LCL}
    function Designer:TTeeDesigner;
    {$ENDIF}
  public
    procedure GetValues(Proc: TGetStrProc); override;
  end;

procedure TSeriesDataSourceProperty.AddDataSource(Const S:String);
Var tmpSeries : TChartSeries;
    tmpComp   : TComponent;
begin
  if S<>'' then
  begin
    tmpComp:=Designer.GetComponent(S);

    if Assigned(tmpComp) then
    begin
      tmpSeries:=TChartSeries(GetComponent(0));
      if tmpSeries.ParentChart.IsValidDataSource(tmpSeries,tmpComp) then
         FAddDataSetProc(S);
    end;
  end;
end;

{$IFDEF LCL}
function TSeriesDataSourceProperty.Designer:TTeeDesigner;
begin
  result:=nil;  // LCL Pending.
end;
{$ENDIF}

procedure TSeriesDataSourceProperty.GetValues(Proc: TGetStrProc);
begin
  if Assigned(TChartSeries(GetComponent(0)).ParentChart) then
  Begin
    FAddDataSetProc:=Proc;
    {$IFDEF TEEDBREG}
    Designer.GetComponentNames(GetTypeData(TDataSource.ClassInfo),AddDataSource);
    Designer.GetComponentNames(GetTypeData(TDataSet.ClassInfo),AddDataSource);
    {$ENDIF}
    Designer.GetComponentNames(GetTypeData(TChartSeries.ClassInfo),AddDataSource);
    Designer.GetComponentNames(GetTypeData(TTeeSeriesSource.ClassInfo),AddDataSource);
  end;
end;

{$IFDEF TEEDBREG}
{ TCrosstabField Property }
type
  TCrosstabFieldProperty=class(TStringProperty)
  public
    function GetAttributes : TPropertyAttributes; override;
    procedure GetValues(Proc: TGetStrProc); override;
  end;

  TCrossTabCompEditor=class(TComponentEditor)
  private
    function HasSeries:Boolean;
  public
    procedure ExecuteVerb( Index : Integer ); override;
    function GetVerbCount : Integer; override;
    function GetVerb( Index : Integer ) : string; override;
  end;

function TCrosstabFieldProperty.GetAttributes : TPropertyAttributes;
Begin
  result:=inherited GetAttributes+[paValueList];
end;

procedure TCrosstabFieldProperty.GetValues(Proc: TGetStrProc);
var Crosstab : TDBCrossTabSource;
begin
  Crosstab:=TDBCrossTabSource(GetComponent(0));

  if Assigned(Crosstab.DataSet) then
     FillDataSetFields(Crosstab.DataSet,Proc);
end;

{ TCrossTabCompEditor }
procedure TCrossTabCompEditor.ExecuteVerb(Index:Integer);
begin
  if (Index=0) and HasSeries then
  with TDBChartCrossTabEditor.Create(nil) do
  try
    Tag:=ObjectToTag(TDBCrossTabSource(Component).Series);
    PanelButtons.Show;

    Align:=alNone;
    Position:=poScreenCenter;

    ShowModal;
    
    Self.Designer.Modified;
  finally
  end
  else inherited;
end;

function TCrossTabCompEditor.GetVerbCount:Integer;
begin
  result:=inherited GetVerbCount;
  if HasSeries then Inc(result);
end;

function TCrossTabCompEditor.GetVerb(Index:Integer):string;
begin
  if (Index=0) and HasSeries then
     result:=TeeMsg_Edit
  else
     result:=inherited GetVerb(Index);
end;

function TCrossTabCompEditor.HasSeries:Boolean;
begin
  result:=Assigned(TDBCrossTabSource(Component).Series);
end;

{$ENDIF}

{ TValueSource Property }
type
  TValueSourceProperty=class(TStringProperty)
  public
    function GetAttributes : TPropertyAttributes; override;
    procedure GetValues(Proc: TGetStrProc); override;
  end;

function TValueSourceProperty.GetAttributes : TPropertyAttributes;
Begin
  result:=inherited GetAttributes+[paValueList];
end;

procedure TValueSourceProperty.GetValues(Proc: TGetStrProc);
Var AValueList : TChartValueList;
begin
  AValueList:=TChartValueList(GetComponent(0));

  With AValueList.Owner do
  if Assigned(ParentChart) then
      TCustomChart(ParentChart).FillValueSourceItems(AValueList,Proc);
end;

{ TSeriesSource Property }
type
  TSeriesSourceProperty=class(TStringProperty)
  public
    function GetAttributes : TPropertyAttributes; override;
    procedure GetValues(Proc: TGetStrProc); override;
  end;

procedure TSeriesSourceProperty.GetValues(Proc: TGetStrProc);
Var ASeries : TChartSeries;
begin
  ASeries:=TChartSeries(GetComponent(0));
  With ASeries do
  if Assigned(ParentChart) then
     TCustomChart(ParentChart).FillSeriesSourceItems(ASeries,Proc);
end;

function TSeriesSourceProperty.GetAttributes : TPropertyAttributes;
Begin
  result:=inherited GetAttributes+[paValueList];
end;

{$IFDEF TEEDBREG}

{ DBChart Editor }

procedure TDBChartCompEditor.ExecuteVerb( Index : Integer );
begin
  if Index+1=GetVerbCount then TCustomDBChart(Component).RefreshData
                          else inherited;
end;

function TDBChartCompEditor.GetVerbCount : Integer;
begin
  Result := inherited GetVerbCount+1;
end;

function TDBChartCompEditor.GetVerb( Index : Integer ) : string;
begin
  if Index+1=GetVerbCount then result:=TeeMsg_RefreshData
                          else result:=inherited GetVerb(Index);
end;

{$IFNDEF FPC}
{$IFDEF D6}

// This class is needed only to support the TDBChart OnProcessRecord event,
// that requires Data.DB unit (for the DataSet parameter in the event)

procedure TTeeDBChartSelectionEditor.RequiresUnits(Proc: TGetStrProc);
var t : Integer;
begin
  inherited;

  for t:=0 to Designer.Root.ComponentCount-1 do
    if Designer.Root.Components[t] is TCustomDBChart then
    begin
      {$IFDEF D16}
      Proc('Data.DB');
      {$ELSE}
      Proc('DB');
      {$ENDIF}

      break;
    end;
end;
{$ENDIF}

{$ENDIF}
{$ENDIF}

{ View3DOptions Editor }
procedure TView3DOptionsProperty.Edit;
begin
  InternalEditPage(TCustomChart(TView3DOptions(GetObject).Parent),teeEdit3DPage);
end;

{$IFDEF D6}
Const TChartAxesCategory   ='Axes'; // Do not localize
      TChartWallsCategory  ='Walls'; // Do not localize
      TChartTitlesCategory ='Titles'; // Do not localize
      TChart3DCategory     ='3D'; // Do not localize
{$ELSE}

{ TChartAxesCategory }

class function TChartAxesCategory.Name: string;
begin
  Result:=TeeMsg_ChartAxesCategoryName;
end;

class function TChartAxesCategory.Description: string;
begin
  Result:=TeeMsg_ChartAxesCategoryDesc;
end;

{ TChartWallsCategory }

class function TChartWallsCategory.Name: string;
begin
  Result:=TeeMsg_ChartWallsCategoryName;
end;

class function TChartWallsCategory.Description: string;
begin
  Result:=TeeMsg_ChartWallsCategoryDesc;
end;

{ TChartTitlesCategory }

class function TChartTitlesCategory.Name: string;
begin
  Result:=TeeMsg_ChartTitlesCategoryName;
end;

class function TChartTitlesCategory.Description: string;
begin
  Result:=TeeMsg_ChartTitlesCategoryDesc;
end;

{ TChart3DCategory }

class function TChart3DCategory.Name: string;
begin
  Result:=TeeMsg_Chart3DCategoryName;
end;

class function TChart3DCategory.Description: string;
begin
  Result:=TeeMsg_Chart3DCategoryDesc;
end;
{$ENDIF}

{ TPreviewPanelCompEditor }
procedure TPreviewPanelCompEditor.ExecuteVerb( Index : Integer );
begin
  if Index=0 then
  With TFormPreviewPanelEditor.CreatePanel(nil,TTeePreviewPanel(Component)) do
  try
    ShowModal;
  finally
    Free;
  end
  else inherited;
end;

function TPreviewPanelCompEditor.GetVerbCount : Integer;
begin
  Result:=inherited GetVerbCount+1;
end;

function TPreviewPanelCompEditor.GetVerb( Index : Integer ) : string;
begin
  if Index=0 then result:=TeeMsg_Edit
             else result:=inherited GetVerb(Index);
end;

{$ENDIF}

procedure Register;
begin
  {$IFDEF D6}
  {$IFDEF TEEDBREG}
  TeeActivateGroup;
  GroupDescendentsWith(TTeeDataSet,TControl);
  {$ENDIF}
  {$ENDIF}

  RegisterNoIcon([ TCustomChartElement, TTeeFunction ]);

  // Was before: tcAdditional
  RegisterComponents( TeeMsg_TeeChartPalette, [TChart] );

  {$IFDEF TEEEDITORS}
  RegisterComponentEditor(TCustomChart,TChartCompEditor);
  RegisterComponentEditor(TImageFiltered,TImageFilteredEditor);
  RegisterComponentEditor(TTeePreviewPanel,TPreviewPanelCompEditor);
  {$ENDIF}

  {$IFDEF TEEGDI}
  {$IFDEF D6}
  RegisterSelectionEditor(TCustomTeePanel, TTeePanelSelectionEditor);
  {$ENDIF}
  {$ENDIF}

  {$IFDEF TEEDBREG}

  // Was before: tcDControls
  RegisterComponents( TeeMsg_TeeChartPalette, [TDBChart] );

  {$IFNDEF FPC}
  {$IFDEF D6}
  RegisterSelectionEditor(TCustomDBChart, TTeeDBChartSelectionEditor);
  {$ENDIF}
  {$ENDIF}

  {$IFDEF TEEEDITORS}
  RegisterComponentEditor(TCustomDBChart,TDBChartCompEditor);
  RegisterComponentEditor(TDBCrossTabSource,TCrossTabCompEditor);
  {$ENDIF}

  RegisterComponents( TeeMsg_TeeChartPalette,
                      [ TSeriesDataSet,
                        TChartDataSet,
                        TDBCrossTabSource ] );
  {$ENDIF}

  {$IFDEF TEEEDITORS}
  {$IFDEF D6}
  RegisterComponentEditor(TChartSeries,TChartSeriesEditor);
  {$ENDIF}
  {$ENDIF}

  RegisterComponents(TeeMsg_TeeChartPalette,[ TButtonColor,
                                              TButtonPen,
                                              TButtonGradient,
                                              TDraw3D,
                                              TComboFlat,
                                              TImageFiltered,
                                              TTeePreviewPanel

                                              {$IFDEF TEEGDI}
                                              ,TTeeGDIPlus
                                              {$ENDIF} ]);

  {$IFDEF TEEGDI}
  {$IFDEF TEEEDITORS}
  RegisterComponentEditor(TTeeGDIPlus,TTeeGDIPlusCompEditor);
  {$ENDIF}
  {$ENDIF}

  RegisterNonActiveX( [ TCustomTeePanel,
                        TCustomAxisPanel,
                        TCustomChart,TChart
                        {$IFDEF TEEDBREG}
                        ,TCustomDBChart,TDBChart
                        {$ENDIF}
                      ] , axrIncludeDescendants );

  {$IFDEF TEEEDITORS}
  RegisterPropertyEditor(TypeInfo(TSeriesMarks),TChartSeries,
                         'Marks', TSeriesMarksProperty); // Do not localize

  RegisterPropertyEditor(TypeInfo(TSeriesPointer),nil,'',TSeriesPointerProperty);

  RegisterPropertyEditor(TypeInfo(TChartWall),nil,'',TChartWallProperty);

  RegisterPropertyEditor(TypeInfo(TChartTitle),TCustomChart,'', TChartTitleProperty);

  RegisterPropertyEditor(TypeInfo(TCustomChartLegend),TCustomChart,
                         'Legend', TChartLegendProperty); // Do not localize

  RegisterPropertyEditor(TypeInfo(TChartAxis),TCustomChart,'', TChartAxisProperty);

  RegisterPropertyEditor(TypeInfo(TCustomSeriesList), nil, '',
                         TCustomSeriesListProperty);

  RegisterPropertyEditor(TypeInfo(TChartAnimations), TCustomChart, 'Animations', // Do not localize
                         TChartAnimationsProperty);

  RegisterPropertyEditor(TypeInfo(TChartTools), TCustomChart, 'Tools', // Do not localize
                         TChartToolsProperty);

  RegisterPropertyEditor(TypeInfo(TChartAxisTitle), TChartAxis, 'Title', // Do not localize
                         TChartAxisTitleProperty);

  RegisterPropertyEditor(TypeInfo(TCustomTeeGradient),nil,'', TChartGradientProperty);

  RegisterPropertyEditor(TypeInfo(TTeeCustomShape),nil,'',TTeeCustomShapeProperty);

  RegisterPropertyEditor(TypeInfo(TTeeShadow),nil,'', TTeeShadowProperty);

  RegisterPropertyEditor(TypeInfo(TComponent),
                         TChartSeries,'DataSource',TSeriesDataSourceProperty); // Do not localize

  RegisterPropertyEditor(TypeInfo(String),
                         TChartValueList,'ValueSource',TValueSourceProperty); // Do not localize

  {$IFDEF TEEDBREG}
  RegisterPropertyEditor(TypeInfo(String),
                         TDBCrossTabSource,'GroupField',TCrosstabFieldProperty); // Do not localize

  RegisterPropertyEditor(TypeInfo(String),
                         TDBCrossTabSource,'LabelField',TCrosstabFieldProperty); // Do not localize

  RegisterPropertyEditor(TypeInfo(String),
                         TDBCrossTabSource,'ValueField',TCrosstabFieldProperty); // Do not localize
  {$ENDIF}

  RegisterPropertyEditor(TypeInfo(String),
                         TChartSeries,'ColorSource',TSeriesSourceProperty); // Do not localize

  RegisterPropertyEditor(TypeInfo(String),
                         TChartSeries,'XLabelsSource',TSeriesSourceProperty); // Do not localize

  RegisterPropertyEditor(TypeInfo(TChartPen), nil, '',TChartPenProperty);
  RegisterPropertyEditor(TypeInfo(TChartBrush), nil, '',TChartBrushProperty);

  RegisterPropertyEditor(TypeInfo(TView3DOptions),TCustomChart,
                         'View3DOptions', TView3DOptionsProperty); // Do not localize

  RegisterPropertyEditor(TypeInfo(TChartPage),nil,'',TChartPageProperty);

  //RegisterPropertyEditor(TypeInfo(TTeePicture),nil,'',TTeePictureProperty);

  RegisterPropertyEditor(TypeInfo(TFilterItems),nil,'',TFilterItemsProperty);

  {$IFDEF TEECOLLECTIONEDITOR}
  RegisterPropertyEditor(TypeInfo(TChartCustomAxes),nil,'',TCustomAxesProperty);
  {$ENDIF}
  
  {$IFNDEF LCL}
  RegisterPropertyInCategory(TChartAxesCategory, TypeInfo(TChartAxis));
  RegisterPropertyInCategory(TChartAxesCategory, TCustomAxisPanel, 'AxisBehind'); // Do not localize
  RegisterPropertyInCategory(TChartAxesCategory, TCustomAxisPanel, 'AxisVisible'); // Do not localize
  RegisterPropertyInCategory(TChartAxesCategory, TypeInfo(TChartCustomAxes));
  RegisterPropertyInCategory(TChartWallsCategory, TypeInfo(TCustomChartWall));
  RegisterPropertyInCategory(TChartWallsCategory, TCustomAxisPanel, 'View3DWalls'); // Do not localize
  RegisterPropertyInCategory(TChartTitlesCategory, TypeInfo(TChartTitle));
  RegisterPropertyInCategory(TChart3DCategory, TypeInfo(TView3DOptions));
  RegisterPropertyInCategory(TChart3DCategory, TCustomTeePanel, 'View3D'); // Do not localize
  RegisterPropertyInCategory(TChart3DCategory, TCustomTeePanel, 'Chart3DPercent'); // Do not localize
  {$ENDIF}

  {$ENDIF}
end;

{$IFDEF SPLASH_BDS}
//class procedure TeeChartIDE.IDERegister;

procedure IDERegister;
const
  SteemaDotCom = 'www.steema.com'; // Do not localize
  TeeChartComponents = 'TeeChart Components'; // Do not localize

var b : TBitmap;

   procedure AddSplash;
   var about  : IOTAAboutBoxService;
       splash : IOTASplashScreenService;
   begin
    about:=BorlandIDE.GetService(System.Type(typeof(IOTAAboutBoxService))) as IOTAAboutBoxService;

    if Assigned(about) then
    begin
      about.AddPluginInfo(TeeMsg_TeeChartPalette, TeeMsg_TeeChartPalette,
                          IntPtr(b.Handle),False,
                          TeeChartComponents+#13+TeeMsg_Copyright+#13+
                          SteemaDotCom,TeeMsg_Version);

    end;

    splash:=BorlandIDE.SplashScreenService;

    if Assigned(splash) then
    begin
       splash.AddProductBitmap(TeeMsg_TeeChartPalette,
                            IntPtr(b.Handle),False,
                            TeeChartComponents+#13+TeeMsg_Copyright+#13+
                            SteemaDotCom,TeeMsg_Version);

       splash.SetProductIcon(IntPtr(b.Handle));
       splash.ShowProductSplash(IntPtr(b.Handle));
    end;
  end;

begin
  b:=TBitmap.Create;
  try
    with TTeeAboutForm.Create(nil) do
    try
      b.Assign(Image1.Picture);
    finally
      Free;
    end;

    AddSplash;
  finally
    b.Free;
  end;
end;
{$ENDIF}

{$IFDEF TEELITE}
Procedure TeeOptionsFormHook;
begin
  with TOptionsForm.Create(nil) do
  try
    ShowModal;
  finally
    Free;
  end;
end;
{$ENDIF}

initialization
  {$IFDEF TEEDBREG}
  OnGetDesignerNames:=DesignTimeOnGetDesignerNames;
  {$ENDIF}

  {$IFDEF TEELITE}
  TeeDesignOptionsHook:=TeeOptionsFormHook;
  {$ENDIF}

finalization
  {$IFDEF TEELITE}
  TeeDesignOptionsHook:=nil;  // For TeeChartReg "Options..." menu item
  {$ENDIF}

  {$IFDEF TEEDBREG}
  OnGetDesignerNames:=nil;
  {$ENDIF}
end.
