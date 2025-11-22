unit TeeLatvian;
{$I TeeDefs.inc}

interface

uses
  Classes,
  {$IFDEF FMX}
  FMXTee.ProConstants
  {$ELSE}
  TeeProCo
  {$ENDIF};

Var TeeLatvianLanguage:TLanguageStrings=nil;

Procedure TeeSetLatvian;
Procedure TeeCreateLatvian;

implementation

uses
  SysUtils,
  {$IFDEF FMX}
  FMXTee.Constants
  {$ELSE}
  TeeConst
  {$ENDIF};

Procedure TeeLatvianConstants;
begin
  { TeeConst }
  TeeMsg_Copyright          :='© 1995-2021 by Steema Software';
  TeeMsg_LegendFirstValue   :='First Legend Value must be > 0';
  TeeMsg_LegendColorWidth   :='Legend Color Width must be > 0%';
  TeeMsg_SeriesSetDataSource:='No ParentChart to validate DataSource';
  TeeMsg_SeriesInvDataSource:='No valid DataSource: %s';
  TeeMsg_AxisLogDateTime    :='DateTime Axis cannot be Logarithmic';
  TeeMsg_AxisLogNotPositive :='Logarithmic Axis Min and Max values should be >= 0';
  TeeMsg_AxisLabelSep       :='Labels Separation % must be greater than 0';
  TeeMsg_AxisIncrementNeg   :='Axis increment must be >= 0';
  TeeMsg_AxisMinMax         :='Axis Minimum Value must be <= Maximum';
  TeeMsg_AxisMaxMin         :='Axis Maximum Value must be >= Minimum';
  TeeMsg_AxisLogBase        :='Axis Logarithmic Base should be >= 2';
  TeeMsg_MaxPointsPerPage   :='MaxPointsPerPage must be >= 0';
  TeeMsg_CircularSeries     :='Circular Series dependences are not allowed';

  TeeMsg_DefaultPercentOf   :='%s of %s';
  TeeMsg_DefaultPercentOf2  :='%s'+NewLine+'of %s';
  TeeMsg_DefPercentFormat   :='##0.## %';
  TeeMsg_DefValueFormat     :='#,##0.###';
  TeeMsg_DefLogValueFormat  :='#.0 "x10" E+0';
  TeeMsg_AxisTitle          :='Axis Title';
  TeeMsg_AxisLabels         :='Axis Labels';
  TeeMsg_RefreshInterval    :='Refresh Interval must be between 0 and 60';
  TeeMsg_SeriesParentNoSelf :='Series.ParentChart is not myself!';
  TeeMsg_GalleryLine        :='Line';
  TeeMsg_GalleryPoint       :='Point';
  TeeMsg_GalleryArea        :='Area';
  TeeMsg_GalleryBar         :='Bar';
  TeeMsg_GalleryHorizBar    :='Horiz. Bar';
  TeeMsg_Stack              :='Stack';
  TeeMsg_GalleryPie         :='Pie';
  TeeMsg_GalleryCircled     :='Circled';
  TeeMsg_GalleryFastLine    :='Fast Line';
  TeeMsg_GalleryHorizLine   :='Horiz Line';

  TeeMsg_PieSample1         :='Cars';
  TeeMsg_PieSample2         :='Phones';
  TeeMsg_PieSample3         :='Tables';
  TeeMsg_PieSample4         :='Monitors';
  TeeMsg_PieSample5         :='Lamps';
  TeeMsg_PieSample6         :='Keyboards';
  TeeMsg_PieSample7         :='Bikes';
  TeeMsg_PieSample8         :='Chairs';

  TeeMsg_GalleryLogoFont    :='Courier New';
  TeeMsg_Editing            :='Editing %s';

  TeeMsg_GalleryStandard    :='Standard';
  TeeMsg_GalleryExtended    :='Extended';
  TeeMsg_GalleryFunctions   :='Functions';

  TeeMsg_EditChart          :='E&dit Chart...';
  TeeMsg_PrintPreview       :='&Print Preview...';
  TeeMsg_ExportChart        :='E&xport Chart...';
  TeeMsg_CustomAxes         :='Custom Axes...';

  TeeMsg_InvalidEditorClass :='%s: Invalid Editor Class: %s';
  TeeMsg_MissingEditorClass :='%s: has no Editor Dialog';

  TeeMsg_GalleryArrow       :='Arrow';

  TeeMsg_ExpFinish          :='&Finish';
  TeeMsg_ExpNext            :='&Next >';

  TeeMsg_GalleryGantt       :='Gantt';

  TeeMsg_GanttSample1       :='Design';
  TeeMsg_GanttSample2       :='Prototyping';
  TeeMsg_GanttSample3       :='Development';
  TeeMsg_GanttSample4       :='Sales';
  TeeMsg_GanttSample5       :='Marketing';
  TeeMsg_GanttSample6       :='Testing';
  TeeMsg_GanttSample7       :='Manufac.';
  TeeMsg_GanttSample8       :='Debugging';
  TeeMsg_GanttSample9       :='New Version';
  TeeMsg_GanttSample10      :='Banking';

  TeeMsg_ChangeSeriesTitle  :='Change Series Title';
  TeeMsg_NewSeriesTitle     :='New Series Title:';
  TeeMsg_DateTime           :='DateTime';
  TeeMsg_TopAxis            :='Top Axis';
  TeeMsg_BottomAxis         :='Bottom Axis';
  TeeMsg_LeftAxis           :='Left Axis';
  TeeMsg_RightAxis          :='Right Axis';

  TeeMsg_SureToDelete       :='Delete %s ?';
  TeeMsg_DateTimeFormat     :='DateTime For&mat:';
  TeeMsg_Default            :='Default';
  TeeMsg_ValuesFormat       :='Values For&mat:';
  TeeMsg_Maximum            :='Maximum';
  TeeMsg_Minimum            :='Minimum';
  TeeMsg_DesiredIncrement   :='Desired %s Increment';

  TeeMsg_IncorrectMaxMinValue:='Incorrect value. Reason: %s';
  TeeMsg_EnterDateTime      :='Enter [Number of Days] '+TeeMsg_HHNNSS;

  TeeMsg_SureToApply        :='Apply Changes ?';
  TeeMsg_SelectedSeries     :='(Selected Series)';
  TeeMsg_RefreshData        :='&Refresh Data';

  TeeMsg_DefaultFontSize    :={$IFDEF LINUX}'10'{$ELSE}'8'{$ENDIF};
  TeeMsg_DefaultEditorSize  :='414';
  TeeMsg_FunctionAdd        :='Add';
  TeeMsg_FunctionSubtract   :='Subtract';
  TeeMsg_FunctionMultiply   :='Multiply';
  TeeMsg_FunctionDivide     :='Divide';
  TeeMsg_FunctionHigh       :='High';
  TeeMsg_FunctionLow        :='Low';
  TeeMsg_FunctionAverage    :='Average';

  TeeMsg_GalleryShape       :='Shape';
  TeeMsg_GalleryBubble      :='Bubble';
  TeeMsg_FunctionNone       :='Copy';

  TeeMsg_None               :='(none)';

  TeeMsg_PrivateDeclarations:='{ Private declarations }';
  TeeMsg_PublicDeclarations :='{ Public declarations }';
  TeeMsg_DefaultFontName    :=TeeMsg_DefaultEngFontName;

  TeeMsg_CheckPointerSize   :='Pointer size must be greater than zero';
  TeeMsg_About              :='Abo&ut TeeChart...';

  tcAdditional              :='Additional';
  tcDControls               :='Data Controls';
  tcQReport                 :='QReport';

  TeeMsg_DataSet            :='Dataset';
  TeeMsg_AskDataSet         :='&Dataset:';

  TeeMsg_SingleRecord       :='Single Record';
  TeeMsg_AskDataSource      :='&DataSource:';

  TeeMsg_Summary            :='Summary';

  TeeMsg_FunctionPeriod     :='Function Period should be >= 0';

  TeeMsg_WizardTab          :='Business';
  TeeMsg_TeeChartWizard     :='TeeChart Wizard';

  TeeMsg_ClearImage         :='Clea&r';
  TeeMsg_BrowseImage        :='B&rowse...';

  TeeMsg_WizardSureToClose  :='Are you sure that you want to close the TeeChart Wizard ?';
  TeeMsg_FieldNotFound      :='Field %s does not exist';

  TeeMsg_DepthAxis          :='Depth Axis';
  TeeMsg_PieOther           :='Other';
  TeeMsg_ShapeGallery1      :='abc';
  TeeMsg_ShapeGallery2      :='123';
  TeeMsg_ValuesX            :='X';
  TeeMsg_ValuesY            :='Y';
  TeeMsg_ValuesPie          :='Pie';
  TeeMsg_ValuesBar          :='Bar';
  TeeMsg_ValuesAngle        :='Angle';
  TeeMsg_ValuesGanttStart   :='Start';
  TeeMsg_ValuesGanttEnd     :='End';
  TeeMsg_ValuesGanttNextTask:='NextTask';
  TeeMsg_ValuesBubbleRadius :='Radius';
  TeeMsg_ValuesArrowEndX    :='EndX';
  TeeMsg_ValuesArrowEndY    :='EndY';
  TeeMsg_Legend             :='Legend';
  TeeMsg_Title              :='Title';
  TeeMsg_Foot               :='Footer';
  TeeMsg_Period             :='Period';
  TeeMsg_PeriodRange        :='Period range';
  TeeMsg_CalcPeriod         :='Calculate %s every:';
  TeeMsg_SmallDotsPen       :='Small Dots';

  TeeMsg_InvalidTeeFile     :='Invalid Chart in *.'+TeeMsg_TeeExtension+' file';
  TeeMsg_WrongTeeFileFormat :='Wrong *.'+TeeMsg_TeeExtension+' file format';
  TeeMsg_EmptyTeeFile       :='Empty *.'+TeeMsg_TeeExtension+' file';

  TeeMsg_ChartAxesCategoryName   := 'Chart Axes';
  TeeMsg_ChartAxesCategoryDesc   := 'Chart Axes properties and events';
  TeeMsg_ChartWallsCategoryName  := 'Chart Walls';
  TeeMsg_ChartWallsCategoryDesc  := 'Chart Walls properties and events';
  TeeMsg_ChartTitlesCategoryName := 'Chart Titles';
  TeeMsg_ChartTitlesCategoryDesc := 'Chart Titles properties and events';
  TeeMsg_Chart3DCategoryName     := 'Chart 3D';
  TeeMsg_Chart3DCategoryDesc     := 'Chart 3D properties and events';

  TeeMsg_CustomAxesEditor       :='Custom ';
  TeeMsg_Series                 :='Series';
  TeeMsg_SeriesList             :='Series...';

  TeeMsg_PageOfPages            :='Page %d of %d';
  TeeMsg_FileSize               :='%d bytes';

  TeeMsg_First  :='First';
  TeeMsg_Prior  :='Prior';
  TeeMsg_Next   :='Next';
  TeeMsg_Last   :='Last';
  TeeMsg_Insert :='Insert';
  TeeMsg_Delete :='Delete';
  TeeMsg_Edit   :='Edit';
  TeeMsg_Post   :='Post';
  TeeMsg_Cancel :='Cancel';

  TeeMsg_All    :='(all)';
  TeeMsg_Index  :='Index';
  TeeMsg_Text   :='Text';

  TeeMsg_AsBMP        :='as &Bitmap';
  TeeMsg_BMPFilter    :='Bitmaps (*.bmp)|*.bmp';
  TeeMsg_AsEMF        :='as &Metafile';
  TeeMsg_EMFFilter    :='Enhanced Metafiles (*.emf)|*.emf|Metafiles (*.wmf)|*.wmf';
  TeeMsg_ExportPanelNotSet := 'Panel property is not set in Export format';

  TeeMsg_Normal    :='Normal';
  TeeMsg_NoBorder  :='No Border';
  TeeMsg_Dotted    :='Dotted';
  TeeMsg_Colors    :='Colors';
  TeeMsg_Filled    :='Filled';
  TeeMsg_Marks     :='Marks';
  TeeMsg_Stairs    :='Stairs';
  TeeMsg_Points    :='Points';
  TeeMsg_Height    :='Height';
  TeeMsg_Hollow    :='Hollow';
  TeeMsg_Point2D   :='Point 2D';
  TeeMsg_Triangle  :='Triangle';
  TeeMsg_Star      :='Star';
  TeeMsg_Circle    :='Circle';
  TeeMsg_DownTri   :='Down Tri.';
  TeeMsg_Cross     :='Cross';
  TeeMsg_Diamond   :='Diamond';
  TeeMsg_NoLines   :='No Lines';
  TeeMsg_Stack100  :='Stack 100%';
  TeeMsg_Pyramid   :='Pyramid';
  TeeMsg_Ellipse   :='Ellipse';
  TeeMsg_InvPyramid:='Inv. Pyramid';
  TeeMsg_Sides     :='Sides';
  TeeMsg_SideAll   :='Side All';
  TeeMsg_Patterns  :='Patterns';
  TeeMsg_Exploded  :='Exploded';
  TeeMsg_Shadow    :='Shadow';
  TeeMsg_SemiPie   :='Semi Pie';
  TeeMsg_Rectangle :='Rectangle';
  TeeMsg_VertLine  :='Vert.Line';
  TeeMsg_HorizLine :='Horiz.Line';
  TeeMsg_Line      :='Line';
  TeeMsg_Cube      :='Cube';
  TeeMsg_DiagCross :='Diag.Cross';

  TeeMsg_CanNotFindTempPath    :='Can not find Temp folder';
  TeeMsg_CanNotCreateTempChart :='Can not create Temp file';
  TeeMsg_CanNotEmailChart      :='Can not email TeeChart. Mapi Error: %d';

  TeeMsg_SeriesDelete :='Series Delete: ValueIndex %d out of bounds (0 to %d).';

  TeeMsg_AsJPEG        :='as &JPEG';
  TeeMsg_JPEGFilter    :='JPEG files (*.jpg)|*.jpg';
  TeeMsg_AsGIF         :='as &GIF';
  TeeMsg_GIFFilter     :='GIF files (*.gif)|*.gif';
  TeeMsg_AsPNG         :='as &PNG';
  TeeMsg_PNGFilter     :='PNG files (*.png)|*.png';
  TeeMsg_AsPCX         :='as PC&X';
  TeeMsg_PCXFilter     :='PCX files (*.pcx)|*.pcx';
  TeeMsg_AsVML         :='as &VML (HTM)';
  TeeMsg_VMLFilter     :='VML files (*.htm)|*.htm';

  TeeMsg_AskLanguage  :='&Language...';

  { TeeProCo }
  TeeMsg_GalleryPolar       :='Polar';
  TeeMsg_GalleryCandle      :='Candle';
  TeeMsg_GalleryVolume      :='Volume';
  TeeMsg_GallerySurface     :='Surface';
  TeeMsg_GalleryContour     :='Contour';
  TeeMsg_GalleryBezier      :='Bezier';
  TeeMsg_GalleryPoint3D     :='Point 3D';
  TeeMsg_GalleryRadar       :='Radar';
  TeeMsg_GalleryDonut       :='Donut';
  TeeMsg_GalleryCursor      :='Cursor';
  TeeMsg_GalleryBar3D       :='Bar 3D';
  TeeMsg_GalleryBigCandle   :='Big Candle';
  TeeMsg_GalleryLinePoint   :='Line Point';
  TeeMsg_GalleryHistogram   :='Histogram';
  TeeMsg_GalleryViolin      :='Violin';
  TeeMsg_GalleryWaterFall   :='Water Fall';
  TeeMsg_GalleryWindRose    :='Wind Rose';
  TeeMsg_GalleryClock       :='Clock';
  TeeMsg_GalleryColorGrid   :='ColorGrid';
  TeeMsg_GalleryBoxPlot     :='BoxPlot';
  TeeMsg_GalleryHorizBoxPlot:='Horiz.BoxPlot';
  TeeMsg_GalleryBarJoin     :='Bar Join';
  TeeMsg_GallerySmith       :='Smith';
  TeeMsg_GalleryPyramid     :='Pyramid';
  TeeMsg_GalleryMap         :='Map';

  TeeMsg_PolyDegreeRange    :='Polynomial degree must be between 1 and 20';
  TeeMsg_AnswerVectorIndex   :='Answer Vector index must be between 1 and %d';
  TeeMsg_FittingError        :='Cannot process fitting';
  TeeMsg_PeriodRange         :='Period must be >= 0';
  TeeMsg_ExpAverageWeight    :='ExpAverage Weight must be between 0 and 1';
  TeeMsg_GalleryErrorBar     :='Error Bar';
  TeeMsg_GalleryError        :='Error';
  TeeMsg_GalleryHighLow      :='High-Low';
  TeeMsg_FunctionMomentum    :='Momentum';
  TeeMsg_FunctionMomentumDiv :='Momentum Div';
  TeeMsg_FunctionExpAverage  :='Exp. Average';
  TeeMsg_FunctionMovingAverage:='Moving Avrg.';
  TeeMsg_FunctionExpMovAve   :='Exp.Mov.Avrg.';
  TeeMsg_FunctionRSI         :='R.S.I.';
  TeeMsg_FunctionCurveFitting:='Curve Fitting';
  TeeMsg_FunctionTrend       :='Trend';
  TeeMsg_FunctionExpTrend    :='Exp.Trend';
  TeeMsg_FunctionLogTrend    :='Log.Trend';
  TeeMsg_FunctionCumulative  :='Cumulative';
  TeeMsg_FunctionStdDeviation:='Std.Deviation';
  TeeMsg_FunctionBollinger   :='Bollinger';
  TeeMsg_FunctionRMS         :='Root Mean Sq.';
  TeeMsg_FunctionMACD        :='MACD';
  TeeMsg_FunctionStochastic  :='Stochastic';
  TeeMsg_FunctionADX         :='ADX';

  TeeMsg_FunctionCount       :='Count';
  TeeMsg_LoadChart           :='Open TeeChart...';
  TeeMsg_SaveChart           :='Save TeeChart...';
  TeeMsg_TeeFiles            :='TeeChart Pro files';

  TeeMsg_GallerySamples      :='Other';
  TeeMsg_GalleryStats        :='Stats';

  TeeMsg_CannotFindEditor    :='Cannot find Series editor Form: %s';


  TeeMsg_CannotLoadChartFromURL:='Error code: %d downloading Chart from URL: %s';
  TeeMsg_CannotLoadSeriesDataFromURL:='Error code: %d downloading Series data from URL: %s';

  TeeMsg_Test                :='Test...';

  TeeMsg_ValuesDate          :='Date';
  TeeMsg_ValuesOpen          :='Open';
  TeeMsg_ValuesHigh          :='High';
  TeeMsg_ValuesLow           :='Low';
  TeeMsg_ValuesClose         :='Close';
  TeeMsg_ValuesOffset        :='Offset';
  TeeMsg_ValuesStdError      :='StdError';

  TeeMsg_Grid3D              :='Grid 3D';

  TeeMsg_LowBezierPoints     :='Number of Bezier points should be > 1';

  { TeeCommander component... }

  TeeCommanMsg_Normal   :='Normal';
  TeeCommanMsg_Edit     :='Edit';
  TeeCommanMsg_Print    :='Print';
  TeeCommanMsg_Copy     :='Copy';
  TeeCommanMsg_Save     :='Save';
  TeeCommanMsg_3D       :='3D';

  TeeCommanMsg_Rotating :='Rotation: %d° Elevation: %d°';
  TeeCommanMsg_Rotate   :='Rotate';

  TeeCommanMsg_Moving   :='Horiz.Offset: %d Vert.Offset: %d';
  TeeCommanMsg_Move     :='Move';

  TeeCommanMsg_Zooming  :='Zoom: %d %%';
  TeeCommanMsg_Zoom     :='Zoom';

  TeeCommanMsg_Depthing :='3D: %d %%';
  TeeCommanMsg_Depth    :='Depth';

  TeeCommanMsg_Chart    :='Chart';
  TeeCommanMsg_Panel    :='Panel';

  TeeCommanMsg_RotateLabel:='Drag %s to Rotate';
  TeeCommanMsg_MoveLabel  :='Drag %s to Move';
  TeeCommanMsg_ZoomLabel  :='Drag %s to Zoom';
  TeeCommanMsg_DepthLabel :='Drag %s to resize 3D';

  TeeCommanMsg_NormalLabel:='Drag Left button to Zoom, Right button to Scroll';
  TeeCommanMsg_NormalPieLabel:='Drag a Pie Slice to Explode it';

  TeeCommanMsg_PieExploding :='Slice: %d Exploded: %d %%';

  TeeMsg_TriSurfaceLess        :='Number of points must be >= 4';
  TeeMsg_TriSurfaceAllColinear :='All colinear data points';
  TeeMsg_TriSurfaceSimilar     :='Similar points - cannot execute';
  TeeMsg_GalleryTriSurface     :='Triangle Surf.';

  TeeMsg_AllSeries :='All Series';
  TeeMsg_Edit      :='Edit';

  TeeMsg_GalleryFinancial    :='Financial';

  TeeMsg_CursorTool    :='Cursor';
  TeeMsg_DragMarksTool :='Drag Marks';
  TeeMsg_AxisArrowTool :='Axis Arrows';
  TeeMsg_DrawLineTool  :='Draw Line';
  TeeMsg_NearestTool   :='Nearest Point';
  TeeMsg_ColorBandTool :='Color Band';
  TeeMsg_ColorLineTool :='Color Line';
  TeeMsg_RotateTool    :='Rotate';
  TeeMsg_ImageTool     :='Image';
  TeeMsg_MarksTipTool  :='Mark Tips';
  TeeMsg_AnnotationTool:='Annotation';

  TeeMsg_CantDeleteAncestor  :='Can not delete ancestor';

  TeeMsg_Load             :='Load...';
  TeeMsg_NoSeriesSelected :='No Series selected';

  { TeeChart Actions }
  TeeMsg_CategoryChartActions  :='Chart';
  TeeMsg_CategorySeriesActions :='Chart Series';

  TeeMsg_Action3D               := '&3D';
  TeeMsg_Action3DHint           := 'Switch 2D / 3D';
  TeeMsg_ActionSeriesActive     := '&Active';
  TeeMsg_ActionSeriesActiveHint := 'Show / Hide Series';
  TeeMsg_ActionEditHint         := 'Edit Chart';
  TeeMsg_ActionEdit             := '&Edit...';
  TeeMsg_ActionCopyHint         := 'Copy to Clipboard';
  TeeMsg_ActionCopy             := '&Copy';
  TeeMsg_ActionPrintHint        := 'Print preview Chart';
  TeeMsg_ActionPrint            := '&Print...';
  TeeMsg_ActionAxesHint         := 'Show / Hide Axes';
  TeeMsg_ActionAxes             := '&Axes';
  TeeMsg_ActionGridsHint        := 'Show / Hide Grids';
  TeeMsg_ActionGrids            := '&Grids';
  TeeMsg_ActionLegendHint       := 'Show / Hide Legend';
  TeeMsg_ActionLegend           := '&Legend';
  TeeMsg_ActionSeriesEditHint   := 'Edit Series';
  TeeMsg_ActionSeriesMarksHint  := 'Show / Hide Series Marks';
  TeeMsg_ActionSeriesMarks      := '&Marks';
  TeeMsg_ActionSaveHint         := 'Save Chart';
  TeeMsg_ActionSave             := '&Save...';

  TeeMsg_CandleBar              := 'Bar';
  TeeMsg_CandleNoOpen           := 'No Open';
  TeeMsg_CandleNoClose          := 'No Close';
  TeeMsg_NoLines                := 'No Lines';
  TeeMsg_NoHigh                 := 'No High';
  TeeMsg_NoLow                  := 'No Low';
  TeeMsg_ColorRange             := 'Color Range';
  TeeMsg_WireFrame              := 'Wireframe';
  TeeMsg_DotFrame               := 'Dot Frame';
  TeeMsg_Positions              := 'Positions';
  TeeMsg_NoGrid                 := 'No Grid';
  TeeMsg_NoPoint                := 'No Point';
  TeeMsg_NoLine                 := 'No Line';
  TeeMsg_Labels                 := 'Labels';
  TeeMsg_NoCircle               := 'No Circle';
  TeeMsg_Lines                  := 'Lines';
  TeeMsg_Border                 := 'Border';

  TeeMsg_SmithResistance      := 'Resistance';
  TeeMsg_SmithReactance       := 'Reactance';

  TeeMsg_Column               := 'Column';

  TeeMsg_Separator            := 'Separator';
  TeeMsg_FunnelSegment        := 'Segment ';
  TeeMsg_FunnelSeries         := 'Funnel';
  TeeMsg_FunnelPercent        := '0.00 %';
  TeeMsg_FunnelExceed         := 'Exceeds quota';
  TeeMsg_FunnelWithin         := ' within quota';
  TeeMsg_FunnelBelow          := ' or more below quota';
  TeeMsg_CalendarSeries       := 'Calendar';
  TeeMsg_DeltaPointSeries     := 'DeltaPoint';
  TeeMsg_ImagePointSeries     := 'ImagePoint';
  TeeMsg_ImageBarSeries       := 'ImageBar';
  TeeMsg_SeriesTextFieldZero  := 'SeriesText: Field index should be greater than zero.';

  TeeMsg_Origin               := 'Origin';
  TeeMsg_Transparency         := 'Transparency';
  TeeMsg_Box                  := 'Box';
  TeeMsg_ExtrOut              := 'ExtrOut';
  TeeMsg_MildOut              := 'MildOut';
  TeeMsg_PageNumber           := 'Page Number';
  TeeMsg_TextFile             := 'Text File';

  TeeMsg_DragPoint            := 'Drag Point';
  TeeMsg_OpportunityValues    := 'OpportunityValues';
  TeeMsg_QuoteValues          := 'QuoteValues';
end;

Procedure TeeCreateLatvian;
begin
  if not Assigned(TeeLatvianLanguage) then
  begin
    TeeLatvianLanguage:=TLanguageStrings.Create;
    TeeLatvianLanguage.Text:=

'LABELS=Textos'+NewLine+
'DATASET=Tabla'+NewLine+
'ALL RIGHTS RESERVED.=Todos los Derechos Reservados.'+NewLine+
'APPLY=Aplicar'+NewLine+
'CLOSE=Cerrar'+NewLine+
'OK=Aceptar'+NewLine+
'OPTIONS=Opciones'+NewLine+
'FORMAT=Formato'+NewLine+
'TEXT=Texto'+NewLine+
'GRADIENT=Gradiente'+NewLine+
'SHADOW=Sombra'+NewLine+
'POSITION=Posiciуn'+NewLine+
'LEFT=Izquierda'+NewLine+
'TOP=Arriba'+NewLine+
'CUSTOM=Person.'+NewLine+
'PEN=Lбpiz'+NewLine+
'PATTERN=Trama'+NewLine+
'SIZE=Tamaсo'+NewLine+
'BEVEL=Marco'+NewLine+
'INVERTED=Invertido'+NewLine+
'INVERTED SCROLL=Desplaz. Invertido'+NewLine+
'BORDER=Borde'+NewLine+
'ORIGIN=Origen'+NewLine+
'USE ORIGIN=Usar Origen'+NewLine+
'AREA LINES=Lнneas Area'+NewLine+
'AREA=Area'+NewLine+
'COLOR=Color'+NewLine+
'SERIES=Series'+NewLine+
'SUM=Suma'+NewLine+
'DAY=Dia'+NewLine+
'QUARTER=Trimestre'+NewLine+
'(MAX)=(max)'+NewLine+
'(MIN)=(min)'+NewLine+
'VISIBLE=Visible'+NewLine+
'CURSOR=Cursor'+NewLine+
'GLOBAL=Global'+NewLine+
'X=X'+NewLine+
'Y=Y'+NewLine+
'Z=Z'+NewLine+
'3D=3D'+NewLine+
'HORIZ. LINE=Lнnea Horiz.'+NewLine+
'LABEL AND PERCENT=Etiqueta y Porcentaje'+NewLine+
'LABEL AND VALUE=Etiqueta y Valor'+NewLine+
'LABEL AND PERCENT TOTAL=Etiqueta Porc. Total'+NewLine+
'PERCENT TOTAL=Total Porcentaje'+NewLine+
'MSEC.=msec.'+NewLine+
'SUBTRACT=Restar'+NewLine+
'MULTIPLY=Multiplicar'+NewLine+
'DIVIDE=Dividir'+NewLine+
'STAIRS=Escaleras'+NewLine+
'MOMENTUM=Momento'+NewLine+
'AVERAGE=Media'+NewLine+
'XML=XML'+NewLine+
'HTML TABLE=Tabla HTML'+NewLine+
'EXCEL=Excel'+NewLine+
'NONE=Ninguno'+NewLine+
'(NONE)=Ninguna'+NewLine+
'WIDTH=Ancho'+NewLine+
'HEIGHT=Alto'+NewLine+
'COLOR EACH=Colorea Cada'+NewLine+
'STACK=Apilar'+NewLine+
'STACKED=Apilado'+NewLine+
'STACKED 100%=Apilado 100%'+NewLine+
'AXIS=Eje'+NewLine+
'LENGTH=Longitud'+NewLine+
'CANCEL=Cancelar'+NewLine+
'SCROLL=Desplazamiento'+NewLine+
'INCREMENT=Incremento'+NewLine+
'VALUE=Valor'+NewLine+
'STYLE=Estilo'+NewLine+
'JOIN=Uniуn'+NewLine+
'AXIS INCREMENT=Incremento de Eje'+NewLine+
'AXIS MAXIMUM AND MINIMUM=Mбximo y Mнnimo de Eje'+NewLine+
'% BAR WIDTH=Ancho Barra %'+NewLine+
'% BAR OFFSET=Desplaz. Barra %'+NewLine+
'BAR SIDE MARGINS=Mбrgenes Laterales'+NewLine+
'AUTO MARK POSITION=Posiciуn Marcas Auto.'+NewLine+
'DARK BAR 3D SIDES=Lados Barra Oscuros'+NewLine+
'MONOCHROME=Monocromo'+NewLine+
'COLORS=Colores'+NewLine+
'DEFAULT=Defecto'+NewLine+
'MEDIAN=Mediana'+NewLine+
'IMAGE=Imagen'+NewLine+
'DAYS=Dias'+NewLine+
'WEEKDAYS=Laborables'+NewLine+
'TODAY=Hoy'+NewLine+
'SUNDAY=Domingo'+NewLine+
'MONTHS=Meses'+NewLine+
'LINES=Lнneas'+NewLine+
'UPPERCASE=Mayъsculas'+NewLine+
'STICK=Candle'+NewLine+
'CANDLE WIDTH=Ancho Candle'+NewLine+
'BAR=Barra'+NewLine+
'OPEN CLOSE=Aper. Cierre'+NewLine+
'DRAW 3D=Dibujar 3D'+NewLine+
'DARK 3D=Oscuro 3D'+NewLine+
'SHOW OPEN=Ver Apertura'+NewLine+
'SHOW CLOSE=Ver Cierre'+NewLine+
'UP CLOSE=Cierre Arriba'+NewLine+
'DOWN CLOSE=Cierre Abajo'+NewLine+
'CIRCLED=Circular'+NewLine+
'CIRCLE=Cнrculo'+NewLine+
'3 DIMENSIONS=3 Dimensiones'+NewLine+
'ROTATION=Rotaciуn'+NewLine+
'RADIUS=Radios'+NewLine+
'HOURS=Horas'+NewLine+
'HOUR=Hora'+NewLine+
'MINUTES=Minutos'+NewLine+
'SECONDS=Segundos'+NewLine+
'FONT=Fuente'+NewLine+
'INSIDE=Interior'+NewLine+
'ROTATED=Rotar'+NewLine+
'ROMAN=Romanos'+NewLine+
'TRANSPARENCY=Transparencia'+NewLine+
'DRAW BEHIND=Dibujar Detrбs'+NewLine+
'RANGE=Rango'+NewLine+
'PALETTE=Paleta'+NewLine+
'STEPS=Pasos'+NewLine+
'GRID=Rejilla'+NewLine+
'GRID SIZE=Tamaсo Rejilla'+NewLine+
'ALLOW DRAG=Permite arrastrar'+NewLine+
'AUTOMATIC=Automбtico'+NewLine+
'LEVEL=Nivel'+NewLine+
'LEVELS POSITION=Posiciуn Niveles'+NewLine+
'SNAP=Ajustar'+NewLine+
'FOLLOW MOUSE=Seguir Ratуn'+NewLine+
'TRANSPARENT=Transparente'+NewLine+
'ROUND FRAME=Marco Redondo'+NewLine+
'FRAME=Marco'+NewLine+
'START=Inicio'+NewLine+
'END=Final'+NewLine+
'MIDDLE=Medio'+NewLine+
'NO MIDDLE=Sin Medio'+NewLine+
'DIRECTION=Direcciуn'+NewLine+
'DATASOURCE=Origen de Datos'+NewLine+
'AVAILABLE=Disponibles'+NewLine+
'SELECTED=Seleccionados'+NewLine+
'CALC=Calcular'+NewLine+
'GROUP BY=Agrupar por'+NewLine+
'OF=de'+NewLine+
'HOLE %=Agujero %'+NewLine+
'RESET POSITIONS=Posiciones defecto'+NewLine+
'MOUSE BUTTON=Botуn Ratуn'+NewLine+
'ENABLE DRAWING=Permite Dibujar'+NewLine+
'ENABLE SELECT=Permite Seleccionar'+NewLine+
'ORTHOGONAL=Ortogonal'+NewLine+
'ANGLE=Angulo'+NewLine+
'ZOOM TEXT=Amplia Textos'+NewLine+
'PERSPECTIVE=Perspectiva'+NewLine+
'ZOOM=Ampliar'+NewLine+
'ELEVATION=Elevaciуn'+NewLine+
'BEHIND=Detrбs'+NewLine+
'AXES=Ejes'+NewLine+
'SCALES=Escalas'+NewLine+
'TITLE=Tнtulo'+NewLine+
'TICKS=Marcas'+NewLine+
'MINOR=Menores'+NewLine+
'CENTERED=Centrado'+NewLine+
'CENTER=Centro'+NewLine+
'PATTERN COLOR EDITOR=Editor de Trama'+NewLine+
'START VALUE=Valor Inicial'+NewLine+
'END VALUE=Valor Final'+NewLine+
'COLOR MODE=Modo de Color'+NewLine+
'LINE MODE=Modo de Lнnea'+NewLine+
'HEIGHT 3D=Alto 3D'+NewLine+
'OUTLINE=Borde'+NewLine+
'PRINT PREVIEW=Imprimir'+NewLine+
'ANIMATED=Animado'+NewLine+
'ALLOW=Permitir'+NewLine+
'DASH=Lнneas'+NewLine+
'DOT=Puntos'+NewLine+
'DASH DOT DOT=Lнnea Punto Punto'+NewLine+
'PALE=Suave'+NewLine+
'STRONG=Fuerte'+NewLine+
'WIDTH UNITS=Unidades'+NewLine+
'FOOT=Pie'+NewLine+
'SUBFOOT=Sub Pie'+NewLine+
'SUBTITLE=Subtнtulo'+NewLine+
'LEGEND=Leyenda'+NewLine+
'COLON=Dos puntos'+NewLine+
'AXIS ORIGIN=Origen Eje'+NewLine+
'UNITS=Unidades'+NewLine+
'PYRAMID=Pirбmide'+NewLine+
'DIAMOND=Diamante'+NewLine+
'CUBE=Cubo'+NewLine+
'TRIANGLE=Triбngulo'+NewLine+
'STAR=Estrella'+NewLine+
'SQUARE=Cuadrado'+NewLine+
'DOWN TRIANGLE=Triбngulo Invert.'+NewLine+
'SMALL DOT=Puntito'+NewLine+
'LOAD=Cargar'+NewLine+
'FILE=Archivo'+NewLine+
'RECTANGLE=Rectбngulo'+NewLine+
'HEADER=Cabecera'+NewLine+
'CLEAR=Borrar'+NewLine+
'ONE HOUR=Una Hora'+NewLine+
'ONE YEAR=Un Aсo'+NewLine+
'ELLIPSE=Elipse'+NewLine+
'CONE=Cono'+NewLine+
'ARROW=Flecha'+NewLine+
'CYLLINDER=Cilindro'+NewLine+
'TIME=Hora'+NewLine+
'BRUSH=Trama'+NewLine+
'LINE=Lнnea'+NewLine+
'VERTICAL LINE=Lнnea Vertical'+NewLine+
'AXIS ARROWS=Flechas en Ejes'+NewLine+
'MARK TIPS=Sugerencias'+NewLine+
'DASH DOT=Lнnea Punto'+NewLine+
'COLOR BAND=Bandas de Color'+NewLine+
'COLOR LINE=Linea de Color'+NewLine+
'INVERT. TRIANGLE=Triбngulo Invert.'+NewLine+
'INVERT. PYRAMID=Pirбmide Invert.'+NewLine+
'INVERTED PYRAMID=Pirбmide Invert.'+NewLine+
'SERIES DATASOURCE TEXT EDITOR=Editor de Origen de Datos de Texto'+NewLine+
'SOLID=Sуlido'+NewLine+
'WIREFRAME=Alambres'+NewLine+
'DOTFRAME=Puntos'+NewLine+
'SIDE BRUSH=Trama Lateral'+NewLine+
'SIDE=Al lado'+NewLine+
'SIDE ALL=Lateral'+NewLine+
'ROTATE=Rotar'+NewLine+
'SMOOTH PALETTE=Paleta suavizada'+NewLine+
'CHART TOOLS GALLERY=Galerнa de Herramientas'+NewLine+
'ADD=Aсadir'+NewLine+
'BORDER EDITOR=Editor de Borde'+NewLine+
'DRAWING MODE=Modo de Dibujo'+NewLine+
'CLOSE CIRCLE=Cerrar Cнrculo'+NewLine+
'PICTURE=Imagen'+NewLine+
'NATIVE=Nativo'+NewLine+
'DATA=Datos'+NewLine+
'KEEP ASPECT RATIO=Mantener proporciуn'+NewLine+
'COPY=Copiar'+NewLine+
'SAVE=Guardar'+NewLine+
'SEND=Enviar'+NewLine+
'INCLUDE SERIES DATA=Incluir Datos de Series'+NewLine+
'FILE SIZE=Tamaсo del Archivo'+NewLine+
'INCLUDE=Incluir'+NewLine+
'POINT INDEX=Indice de Puntos'+NewLine+
'POINT LABELS=Etiquetas de Puntos'+NewLine+
'DELIMITER=Delimitador'+NewLine+
'DEPTH=Profund.'+NewLine+
'COMPRESSION LEVEL=Nivel Compresiуn'+NewLine+
'COMPRESSION=Compresiуn'+NewLine+
'PATTERNS=Tramas'+NewLine+
'LABEL=Etiqueta'+NewLine+
'GROUP SLICES=Agrupar porciones'+NewLine+
'EXPLODE BIGGEST=Separar Porciуn'+NewLine+
'TOTAL ANGLE=Angulo Total'+NewLine+
'HORIZ. SIZE=Tamaсo Horiz.'+NewLine+
'VERT. SIZE=Tamaсo Vert.'+NewLine+
'SHAPES=Formas'+NewLine+
'INFLATE MARGINS=Ampliar Mбrgenes'+NewLine+
'QUALITY=Calidad'+NewLine+
'SPEED=Velocidad'+NewLine+
'% QUALITY=% Calidad'+NewLine+
'GRAY SCALE=Escala de Grises'+NewLine+
'PERFORMANCE=Mejor'+NewLine+
'BROWSE=Seleccionar'+NewLine+
'TILED=Mosaico'+NewLine+
'HIGH=Alto'+NewLine+
'LOW=Bajo'+NewLine+
'DATABASE CHART=Grбfico con Base de Datos'+NewLine+
'NON DATABASE CHART=Grбfico sin Base de Datos'+NewLine+
'HELP=Ayuda'+NewLine+
'NEXT >=Siguiente >'+NewLine+
'< BACK=< Anterior'+NewLine+
'TEECHART WIZARD=Asistente de TeeChart'+NewLine+
'PERCENT=Porcentual'+NewLine+
'PIXELS=Pixels'+NewLine+
'ERROR WIDTH=Ancho Error'+NewLine+
'ENHANCED=Mejorado'+NewLine+
'VISIBLE WALLS=Ver Paredes'+NewLine+
'ACTIVE=Activo'+NewLine+
'DELETE=Borrar'+NewLine+
'ALIGNMENT=Alineaciуn'+NewLine+
'ADJUST FRAME=Ajustar Marco'+NewLine+
'HORIZONTAL=Horizontal'+NewLine+
'VERTICAL=Vertical'+NewLine+
'VERTICAL POSITION=Posiciуn Vertical'+NewLine+
'NUMBER=Nъmero'+NewLine+
'LEVELS=Niveles'+NewLine+
'OVERLAP=Sobreponer'+NewLine+
'STACK 100%=Apilar 100%'+NewLine+
'MOVE=Mover'+NewLine+
'CLICK=Clic'+NewLine+
'DELAY=Retraso'+NewLine+
'DRAW LINE=Dibujar Lнnea'+NewLine+
'FUNCTIONS=Funciones'+NewLine+
'SOURCE SERIES=Series Origen'+NewLine+
'ABOVE=Arriba'+NewLine+
'BELOW=Abajo'+NewLine+
'Dif. Limit=Lнmite Dif.'+NewLine+
'WITHIN=Dentro'+NewLine+
'EXTENDED=Extendidas'+NewLine+
'STANDARD=Estandard'+NewLine+
'STATS=Estadнstica'+NewLine+
'FINANCIAL=Financieras'+NewLine+
'OTHER=Otras'+NewLine+
'TEECHART GALLERY=Galerнa de Grбficos TeeChart'+NewLine+
'CONNECTING LINES=Lнneas de Conexiуn'+NewLine+
'REDUCTION=Reducciуn'+NewLine+
'LIGHT=Luz'+NewLine+
'INTENSITY=Intensidad'+NewLine+
'FONT OUTLINES=Borde Fuentes'+NewLine+
'SMOOTH SHADING=Sombras suaves'+NewLine+
'AMBIENT LIGHT=Luz Ambiente'+NewLine+
'MOUSE ACTION=Acciуn del Ratуn'+NewLine+
'CLOCKWISE=Segun horario'+NewLine+
'ANGLE INCREMENT=Angulo Incremento'+NewLine+
'RADIUS INCREMENT=Incremento Radio'+NewLine+
'PRINTER=Impresora'+NewLine+
'SETUP=Opciones'+NewLine+
'ORIENTATION=Orientaciуn'+NewLine+
'PORTRAIT=Vertical'+NewLine+
'LANDSCAPE=Horizontal'+NewLine+
'MARGINS (%)=Mбrgenes (%)'+NewLine+
'MARGINS=Mбrgenes'+NewLine+
'DETAIL=Detalle'+NewLine+
'MORE=Mбs'+NewLine+
'PROPORTIONAL=Proporcional'+NewLine+
'VIEW MARGINS=Ver Mбrgenes'+NewLine+
'RESET MARGINS=Mбrg. Defecto'+NewLine+
'PRINT=Imprimir'+NewLine+
'TEEPREVIEW EDITOR=Editor Impresiуn Preliminar'+NewLine+
'ALLOW MOVE=Permitir Mover'+NewLine+
'ALLOW RESIZE=Permitir Redimensionar'+NewLine+
'SHOW IMAGE=Ver Imagen'+NewLine+
'DRAG IMAGE=Arrastrar Imagen'+NewLine+
'AS BITMAP=Como mapa de bits'+NewLine+
'SIZE %=Tamaсo %'+NewLine+
'FIELDS=Campos'+NewLine+
'SOURCE=Origen'+NewLine+
'SEPARATOR=Separador'+NewLine+
'NUMBER OF HEADER LINES=Lнneas de cabecera'+NewLine+
'COMMA=Coma'+NewLine+
'EDITING=Editando'+NewLine+
'TAB=Tabulaciуn'+NewLine+
'SPACE=Espacio'+NewLine+
'ROUND RECTANGLE=Rectбng. Redondeado'+NewLine+
'BOTTOM=Abajo'+NewLine+
'RIGHT=Derecha'+NewLine+
'C PEN=Lбpiz C'+NewLine+
'R PEN=Lбpiz R'+NewLine+
'C LABELS=Textos C'+NewLine+
'R LABELS=Textos R'+NewLine+
'MULTIPLE BAR=Barras Mъltiples'+NewLine+
'MULTIPLE AREAS=Areas Mъltiples'+NewLine+
'STACK GROUP=Grupo de Apilado'+NewLine+
'BOTH=Ambos'+NewLine+
'BACK DIAGONAL=Diagonal Invertida'+NewLine+
'B.DIAGONAL=Diagonal Invertida'+NewLine+
'DIAG.CROSS=Cruz en Diagonal'+NewLine+
'WHISKER=Whisker'+NewLine+
'CROSS=Cruz'+NewLine+
'DIAGONAL CROSS=Cruz en Diagonal'+NewLine+
'LEFT RIGHT=Izquierda Derecha'+NewLine+
'RIGHT LEFT=Derecha Izquierda'+NewLine+
'FROM CENTER=Desde el centro'+NewLine+
'FROM TOP LEFT=Desde Izq. Arriba'+NewLine+
'FROM BOTTOM LEFT=Desde Izq. Abajo'+NewLine+
'SHOW WEEKDAYS=Ver Laborables'+NewLine+
'SHOW MONTHS=Ver Meses'+NewLine+
'SHOW PREVIOUS BUTTON=Ver Botуn Anterior'+NewLine+
'SHOW NEXT BUTTON=Ver Botуn Siguiente'+NewLine+
'TRAILING DAYS=Ver otros Dнas'+NewLine+
'SHOW TODAY=Ver Hoy'+NewLine+
'TRAILING=Otros Dнas'+NewLine+
'LOWERED=Hundido'+NewLine+
'RAISED=Elevado'+NewLine+
'HORIZ. OFFSET=Desplaz. Horiz.'+NewLine+
'VERT. OFFSET=Desplaz. Vert.'+NewLine+
'INNER=Dentro'+NewLine+
'LEN=Long.'+NewLine+
'AT LABELS ONLY=Sуlo en etiquetas'+NewLine+
'MAXIMUM=Mбximo'+NewLine+
'MINIMUM=Mнnimo'+NewLine+
'CHANGE=Cambiar'+NewLine+
'LOGARITHMIC=Logarнtmico'+NewLine+
'LOG BASE=Base Log.'+NewLine+
'DESIRED INCREMENT=Incremento'+NewLine+
'(INCREMENT)=(Incremento)'+NewLine+
'MULTI-LINE=Multi-Lнnea'+NewLine+
'MULTI LINE=Multilнnea'+NewLine+
'RESIZE CHART=Redim. Grбfico'+NewLine+
'X AND PERCENT=X y Porcentaje'+NewLine+
'X AND VALUE=X y Valor'+NewLine+
'RIGHT PERCENT=Porcentaje derecha'+NewLine+
'LEFT PERCENT=Porcentaje izquierda'+NewLine+
'LEFT VALUE=Valor izquierda'+NewLine+
'RIGHT VALUE=Valor derecha'+NewLine+
'PLAIN=Texto'+NewLine+
'LAST VALUES=Ultimos Valores'+NewLine+
'SERIES VALUES=Valores de Series'+NewLine+
'SERIES NAMES=Nombres de Series'+NewLine+
'NEW=Nuevo'+NewLine+
'EDIT=Editar'+NewLine+
'PANEL COLOR=Color de fondo'+NewLine+
'TOP BOTTOM=Arriba Abajo'+NewLine+
'BOTTOM TOP=Abajo Arriba'+NewLine+
'DEFAULT ALIGNMENT=Alineaciуn defecto'+NewLine+
'EXPONENTIAL=Exponencial'+NewLine+
'LABELS FORMAT=Formato Etiquetas'+NewLine+
'MIN. SEPARATION %=Min. Separaciуn %'+NewLine+
'YEAR=Aсo'+NewLine+
'MONTH=Mes'+NewLine+
'WEEK=Semana'+NewLine+
'WEEKDAY=Dia Laborable'+NewLine+
'MARK=Marcas'+NewLine+
'ROUND FIRST=Redondear primera'+NewLine+
'LABEL ON AXIS=Etiqueta en eje'+NewLine+
'COUNT=Nъmero'+NewLine+
'POSITION %=Posiciуn %'+NewLine+
'START %=Empieza %'+NewLine+
'END %=Termina %'+NewLine+
'OTHER SIDE=Lado opuesto'+NewLine+
'INTER-CHAR SPACING=Espacio entre caracteres'+NewLine+
'VERT. SPACING=Espaciado Vertical'+NewLine+
'POSITION OFFSET %=Desplazamiento %'+NewLine+
'GENERAL=General'+NewLine+
'MANUAL=Manual'+NewLine+
'PERSISTENT=Persistente'+NewLine+
'PANEL=Panel'+NewLine+
'ALIAS=Alias'+NewLine+
'2D=2D'+NewLine+
'ADX=ADX'+NewLine+
'BOLLINGER=Bollinger'+NewLine+
'TEEOPENGL EDITOR=Editor de OpenGL'+NewLine+
'FONT 3D DEPTH=Profund. Fuentes'+NewLine+
'NORMAL=Normal'+NewLine+
'TEEFONT EDITOR=Editor de Fuente'+NewLine+
'CLIP POINTS=Ocultar'+NewLine+
'CLIPPED=Oculta'+NewLine+
'3D %=3D %'+NewLine+
'QUANTIZE=Cuantifica'+NewLine+
'QUANTIZE 256=Cuantifica 256'+NewLine+
'DITHER=Reduce'+NewLine+
'VERTICAL SMALL=Vertical Pequeсo'+NewLine+
'HORIZ. SMALL=Horizontal Pequeсo'+NewLine+
'DIAG. SMALL=Diagonal Pequeсo'+NewLine+
'BACK DIAG. SMALL=Diagonal Invert. Peq.'+NewLine+
'DIAG. CROSS SMALL=Cruz Diagonal Peq.'+NewLine+
'MINIMUM PIXELS=Mнnimos pixels'+NewLine+
'ALLOW SCROLL=Permitir Desplaz.'+NewLine+
'SWAP=Cambiar'+NewLine+
'GRADIENT EDITOR=Editor de Gradiente'+NewLine+
'TEXT STYLE=Estilo de textos'+NewLine+
'DIVIDING LINES=Lнneas de Divisiуn'+NewLine+
'SYMBOLS=Sнmbolos'+NewLine+
'CHECK BOXES=Casillas'+NewLine+
'FONT SERIES COLOR=Color de Series'+NewLine+
'LEGEND STYLE=Estilo de Leyenda'+NewLine+
'POINTS PER PAGE=Puntos por pбgina'+NewLine+
'SCALE LAST PAGE=Escalar ъltima pбgina'+NewLine+
'CURRENT PAGE LEGEND=Leyenda con pбgina actual'+NewLine+
'BACKGROUND=Fondo'+NewLine+
'BACK IMAGE=Imagen fondo'+NewLine+
'STRETCH=Ajustar'+NewLine+
'TILE=Mosaico'+NewLine+
'BORDERS=Bordes'+NewLine+
'CALCULATE EVERY=Calcular cada'+NewLine+
'NUMBER OF POINTS=Nъmero de puntos'+NewLine+
'RANGE OF VALUES=Rango de valores'+NewLine+
'FIRST=Primero'+NewLine+
'LAST=Ultimo'+NewLine+
'ALL POINTS=Todos los puntos'+NewLine+
'DATA SOURCE=Origen de Datos'+NewLine+
'WALLS=Pared'+NewLine+
'PAGING=Pбgina'+NewLine+
'CLONE=Duplicar'+NewLine+
'TITLES=Tнtulo'+NewLine+
'TOOLS=Herramientas'+NewLine+
'EXPORT=Exportar'+NewLine+
'CHART=Grбfico'+NewLine+
'BACK=Fondo'+NewLine+
'LEFT AND RIGHT=Izq. y Derecha'+NewLine+
'SELECT A CHART STYLE=Seleccione tipo de Grбfico'+NewLine+
'SELECT A DATABASE TABLE=Seleccione una Tabla'+NewLine+
'TABLE=Tabla'+NewLine+
'SELECT THE DESIRED FIELDS TO CHART=Seleccione los campos a graficar'+NewLine+
'SELECT A TEXT LABELS FIELD=Campo de etiquetas'+NewLine+
'CHOOSE THE DESIRED CHART TYPE=Seleccione el tipo deseado'+NewLine+
'CHART PREVIEW=Visiуn Preliminar'+NewLine+
'SHOW LEGEND=Ver Leyenda'+NewLine+
'SHOW MARKS=Ver Marcas'+NewLine+
'FINISH=Terminar'+NewLine+
'RANDOM=Aleatorio'+NewLine+
'DRAW EVERY=Dibujar cada'+NewLine+
'ARROWS=Flechas'+NewLine+
'ASCENDING=Ascendiente'+NewLine+
'DESCENDING=Descendiente'+NewLine+
'VERTICAL AXIS=Eje Vertical'+NewLine+
'DATETIME=Fecha/Hora'+NewLine+
'TOP AND BOTTOM=Superior e Inferior'+NewLine+
'HORIZONTAL AXIS=Eje Horizontal'+NewLine+
'PERCENTS=Porcentajes'+NewLine+
'VALUES=Valores'+NewLine+
'FORMATS=Formatos'+NewLine+
'SHOW IN LEGEND=Ver en Leyenda'+NewLine+
'SORT=Orden'+NewLine+
'MARKS=Marcas'+NewLine+
'BEVEL INNER=Marco interior'+NewLine+
'BEVEL OUTER=Marco exterior'+NewLine+
'PANEL EDITOR=Editor de Panel'+NewLine+
'CONTINUOUS=Continuos'+NewLine+
'HORIZ. ALIGNMENT=Alineaciуn Horiz.'+NewLine+
'EXPORT CHART=Exportar Grбfico'+NewLine+
'BELOW %=Inferior a %'+NewLine+
'BELOW VALUE=Inferior a Valor'+NewLine+
'NEAREST POINT=Punto cercano'+NewLine+
'DRAG MARKS=Mover Marcas'+NewLine+
'TEECHART PRINT PREVIEW=Impresiуn Preliminar'+NewLine+
'X VALUE=Valor X'+NewLine+
'X AND Y VALUES=Valores X Y'+NewLine+
'SHININESS=Brillo'+NewLine+
'ALL SERIES VISIBLE=Todas las Series Visible'+NewLine+
'MARGIN=Margen'+NewLine+
'DIAGONAL=Diagonal'+NewLine+
'LEFT TOP=Izquierda Arriba'+NewLine+
'LEFT BOTTOM=Izquierda Abajo'+NewLine+
'RIGHT TOP=Derecha Arriba'+NewLine+
'RIGHT BOTTOM=Derecha Abajo'+NewLine+
'EXACT DATE TIME=Fecha/Hora Exacta'+NewLine+
'RECT. GRADIENT=Gradiente'+NewLine+
'CROSS SMALL=Cruz pequeсa'+NewLine+
'AVG=Media'+NewLine+
'FUNCTION=Funciуn'+NewLine+
'AUTO=Auto'+NewLine+
'ONE MILLISECOND=Un milisegundo'+NewLine+
'ONE SECOND=Un segundo'+NewLine+
'FIVE SECONDS=Cinco segundos'+NewLine+
'TEN SECONDS=Diez segundos'+NewLine+
'FIFTEEN SECONDS=Quince segundos'+NewLine+
'THIRTY SECONDS=Trenta segundos'+NewLine+
'ONE MINUTE=Un minuto'+NewLine+
'FIVE MINUTES=Cinco minutos'+NewLine+
'TEN MINUTES=Diez minutos'+NewLine+
'FIFTEEN MINUTES=Quince minutos'+NewLine+
'THIRTY MINUTES=Trenta minutos'+NewLine+
'TWO HOURS=Dos horas'+NewLine+
'SIX HOURS=Seis horas'+NewLine+
'TWELVE HOURS=Doce horas'+NewLine+
'ONE DAY=Un dia'+NewLine+
'TWO DAYS=Dos dias'+NewLine+
'THREE DAYS=Tres dias'+NewLine+
'ONE WEEK=Una semana'+NewLine+
'HALF MONTH=Medio mes'+NewLine+
'ONE MONTH=Un mes'+NewLine+
'TWO MONTHS=Dos meses'+NewLine+
'THREE MONTHS=Tres meses'+NewLine+
'FOUR MONTHS=Cuatro meses'+NewLine+
'SIX MONTHS=Seis meses'+NewLine+
'IRREGULAR=Irregular'+NewLine+
'CLICKABLE=Clicable'+NewLine+
'ROUND=Redondo'+NewLine+
'FLAT=Plano'+NewLine+
'PIE=Pastel'+NewLine+
'HORIZ. BAR=Barra Horiz.'+NewLine+
'BUBBLE=Burbuja'+NewLine+
'SHAPE=Forma'+NewLine+
'POINT=Puntos'+NewLine+
'FAST LINE=Lнnea Rбpida'+NewLine+
'CANDLE=Vela'+NewLine+
'VOLUME=Volumen'+NewLine+
'HORIZ LINE=Lнnea Horiz.'+NewLine+
'SURFACE=Superfнcie'+NewLine+
'LEFT AXIS=Eje Izquierdo'+NewLine+
'RIGHT AXIS=Eje Derecho'+NewLine+
'TOP AXIS=Eje Superior'+NewLine+
'BOTTOM AXIS=Eje Inferior'+NewLine+
'CHANGE SERIES TITLE=Cambiar Tнtulo de Series'+NewLine+
'DELETE %S ?=Eliminar %s ?'+NewLine+
'DESIRED %S INCREMENT=Incremento %s deseado'+NewLine+
'INCORRECT VALUE. REASON: %S=Valor incorrecto. Razуn: %s'+NewLine+
'FillSampleValues NumValues must be > 0=FillSampleValues. Nъmero de valores debe ser > 0.'+NewLine+
'VISIT OUR WEB SITE !=Visite nuestra Web !'+NewLine+
'SHOW PAGE NUMBER=Ver Nъmero de Pбgina'+NewLine+
'PAGE NUMBER=Nъmero de Pбgina'+NewLine+
'PAGE %D OF %D=Pбg. %d de %d'+NewLine+
'TEECHART LANGUAGES=Lenguajes de TeeChart'+NewLine+
'CHOOSE A LANGUAGE=Escoja un idioma'+NewLine+
'SELECT ALL=Seleccionar Todas'+NewLine+
'MOVE UP=Mover Arriba'+NewLine+
'MOVE DOWN=Mover Abajo'+NewLine+
'DRAW ALL=Dibujar todo'+NewLine+
'TEXT FILE=Archivo de Texto'+NewLine+
'IMAG. SYMBOL=Sнmbolo Imag.'+NewLine+
'DRAG REPAINT=Repinta todo'+NewLine+
'NO LIMIT DRAG=Sin lнmites arrastre'
;
  end;
end;

Procedure TeeSetLatvian;
begin
  TeeCreateLatvian;
  TeeLanguage:=TeeLatvianLanguage;
  TeeLatvianConstants;
  TeeLanguageHotKeyAtEnd:=False;
end;

initialization
finalization
  FreeAndNil(TeeLatvianLanguage);
end.


