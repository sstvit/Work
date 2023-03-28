{$I TeeDefs.inc}
unit TeeIcelandic;

interface

uses
  Classes,
  {$IFDEF FMX}
  FMXTee.ProConstants
  {$ELSE}
  TeeProCo
  {$ENDIF};

Var TeeIcelandicLanguage:TLanguageStrings=nil;

Procedure TeeSetIcelandic;
Procedure TeeCreateIcelandic;

implementation

uses
  SysUtils,
  {$IFDEF FMX}
  FMXTee.Constants
  {$ELSE}
  TeeConst
  {$ENDIF};

procedure TeeIcelandicConstants;
begin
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
  //TeeMsg_AxisDlgValue       :='Value:';

  TeeMsg_None               :='(none)';

  TeeMsg_PrivateDeclarations:='{ Private declarations }';
  TeeMsg_PublicDeclarations :='{ Public declarations }';
  TeeMsg_DefaultFontName    :='Arial';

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

  TeeMsg_CantDeleteAncestor  :='Can not delete ancestor';

  TeeMsg_Load             :='Load...';
  TeeMsg_WinInet          :='(WinInet.dll to access TeeChart)';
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


end;

Procedure TeeCreateIcelandic;
begin
  if not Assigned(TeeIcelandicLanguage) then
  begin
    TeeIcelandicLanguage:=TLanguageStrings.Create;
    TeeIcelandicLanguage.Text:=

'GRADIENT EDITOR=Gradient editor'+NewLine+
'GRADIENT=Gradient'+NewLine+
'DIRECTION=Direction'+NewLine+
'VISIBLE=Visible'+NewLine+
'TOP BOTTOM=Top Bottom'+NewLine+
'BOTTOM TOP=Bottom Top'+NewLine+
'LEFT RIGHT=Left Right'+NewLine+
'RIGHT LEFT=Right Left'+NewLine+
'FROM CENTER=From Center'+NewLine+
'FROM TOP LEFT=From Top Left'+NewLine+
'FROM BOTTOM LEFT=From Bottom Left'+NewLine+
'OK=Ok'+NewLine+
'CANCEL=Cancel'+NewLine+
'COLORS=Colors'+NewLine+
'START=Start'+NewLine+
'MIDDLE=Middle'+NewLine+
'END=End'+NewLine+
'SWAP=Swap'+NewLine+
'NO MIDDLE=No middle'+NewLine+
'TEEFONT EDITOR=Font Editor'+NewLine+
'INTER-CHAR SPACING=Inter-Chart spacing'+NewLine+
'FONT=Font'+NewLine+
'SHADOW=Shadow'+NewLine+
'HORIZ. SIZE=Horiz. size'+NewLine+
'VERT. SIZE=Vert. size'+NewLine+
'COLOR=Color'+NewLine+
'OUTLINE=Outline'+NewLine+
'OPTIONS=Options'+NewLine+
'FORMAT=Format'+NewLine+
'TEXT=Text'+NewLine+
'GRADIENT=Gradient'+NewLine+
'POSITION=Position'+NewLine+
'LEFT=Left'+NewLine+
'TOP=Top'+NewLine+
'AUTO=Auto'+NewLine+
'CUSTOM=Custom'+NewLine+
'LEFT TOP=Left top'+NewLine+
'LEFT BOTTOM=Left bottom'+NewLine+
'RIGHT TOP=Right top'+NewLine+
'RIGHT BOTTOM=Right bottom'+NewLine+
'MULTIPLE AREAS=Mehrere Flдchen'+NewLine+
'NONE=None'+NewLine+
'STACKED=Stacked'+NewLine+
'STACKED 100%=Stacked 100%'+NewLine+
'AREA=Area'+NewLine+
'PATTERN=Pattern'+NewLine+
'STAIRS=Stairs'+NewLine+
'SOLID=Solid'+NewLine+
'CLEAR=Clear'+NewLine+
'HORIZONTAL=Horizontal'+NewLine+
'VERTICAL=Vertical'+NewLine+
'DIAGONAL=Diagonal'+NewLine+
'B.DIAGONAL=B.Diagonal'+NewLine+
'CROSS=Cross'+NewLine+
'DIAG.CROSS=Diag.Cross'+NewLine+
'AREA LINES=Area lines'+NewLine+
'BORDER=Border'+NewLine+
'INVERTED=Inverted'+NewLine+
'INVERTED SCROLL=Inverted Scroll'+NewLine+
'COLOR EACH=Color each'+NewLine+
'ORIGIN=Origin'+NewLine+
'USE ORIGIN=Use origin'+NewLine+
'WIDTH=Width'+NewLine+
'HEIGHT=Height'+NewLine+
'AXIS=Axis'+NewLine+
'LENGTH=Length'+NewLine+
'SCROLL=Scroll'+NewLine+
'PATTERN=Pattern'+NewLine+
'START=Start'+NewLine+
'END=End'+NewLine+
'BOTH=Both'+NewLine+
'AXIS INCREMENT=Axis increnent'+NewLine+
'INCREMENT=Increment'+NewLine+
'STANDARD=Standard'+NewLine+
'CUSTOM=Custom'+NewLine+
'ONE MILLISECOND=One Millisecond'+NewLine+
'ONE SECOND=One Second'+NewLine+
'FIVE SECONDS=Five Seconds'+NewLine+
'TEN SECONDS=Ten Seconds'+NewLine+
'FIFTEEN SECONDS=Fifteen Seconds'+NewLine+
'THIRTY SECONDS=Thirty Seconds'+NewLine+
'ONE MINUTE=One Minute'+NewLine+
'FIVE MINUTES=Five Minutes'+NewLine+
'TEN MINUTES=Ten Minutes'+NewLine+
'FIFTEEN MINUTES=Fifteen Minutes'+NewLine+
'THIRTY MINUTES=Thirty Minutes'+NewLine+
'ONE HOUR=One Hour'+NewLine+
'TWO HOURS=Two Hours'+NewLine+
'SIX HOURS=Six Hours'+NewLine+
'TWELVE HOURS=Twelve Hours'+NewLine+
'ONE DAY=One Day'+NewLine+
'TWO DAYS=Two Days'+NewLine+
'THREE DAYS=Three Days'+NewLine+
'ONE WEEK=One Week'+NewLine+
'HALF MONTH=Half Month'+NewLine+
'ONE MONTH=One Month'+NewLine+
'TWO MONTHS=Two Months'+NewLine+
'THREE MONTHS=Three Months'+NewLine+
'FOUR MONTHS=Four Months'+NewLine+
'SIX MONTHS=Six Months'+NewLine+
'ONE YEAR=One Year'+NewLine+
'EXACT DATE TIME=Exact date time'+NewLine+
'AXIS MAXIMUM AND MINIMUM=Axis maximum and minimum'+NewLine+
'VALUE=Value'+NewLine+
'TIME=Time'+NewLine+
'LEFT AXIS=Left axis'+NewLine+
'RIGHT AXIS=Right axis'+NewLine+
'TOP AXIS=Top axis'+NewLine+
'BOTTOM AXIS=Bottom axis'+NewLine+
'% BAR WIDTH=% Bar Width'+NewLine+
'STYLE=Style'+NewLine+
'% BAR OFFSET=% Bar offset'+NewLine+
'RECTANGLE=Rectangle'+NewLine+
'PYRAMID=Pyramid'+NewLine+
'INVERT. PYRAMID=Invert. Pyramid'+NewLine+
'CYLINDER=Cylinder'+NewLine+
'ELLIPSE=Ellipse'+NewLine+
'ARROW=Arrow'+NewLine+
'RECT. GRADIENT=Rect. Gradient'+NewLine+
'CONE=Cone'+NewLine+
'DARK BAR 3D SIDES=Dark bar 3D Sides'+NewLine+
'BAR SIDE MARGINS=Bar Side Margins'+NewLine+
'AUTO MARK POSITION=Auto Mark Position'+NewLine+
'BORDER=Border'+NewLine+
'JOIN=Join'+NewLine+
'BAR SIDE MARGINS=Bar Side Margins'+NewLine+
'DATASET=Dataset'+NewLine+
'APPLY=Apply'+NewLine+
'SOURCE=Source'+NewLine+
'MONOCHROME=Monochrome'+NewLine+
'DEFAULT=Default'+NewLine+
'2 (1 BIT)=2 (1 bit)'+NewLine+
'16 (4 BIT)=16 (4 bit)'+NewLine+
'256 (8 BIT)=256 (8 bit)'+NewLine+
'32768 (15 BIT)=32768 (15 bit)'+NewLine+
'65536 (16 BIT)=65536 (16 bit)'+NewLine+
'16M (24 BIT)=16M (24 bit)'+NewLine+
'16M (32 BIT)=16M (32 bit)'+NewLine+
'LENGTH=Length'+NewLine+
'MEDIAN=Median'+NewLine+
'WHISKER=Whisker'+NewLine+
'PATTERN COLOR EDITOR=Pattern Color Editor'+NewLine+
'IMAGE=Image'+NewLine+
'NONE=None'+NewLine+
'BACK DIAGONAL=Back Diagonal'+NewLine+
'CROSS=Cross'+NewLine+
'DIAGONAL CROSS=Diagonal Cross'+NewLine+
'FILL 80%=Fill 80%'+NewLine+
'FILL 60%=Fill 60%'+NewLine+
'FILL 40%=Fill 40%'+NewLine+
'FILL 20%=Fill 20%'+NewLine+
'FILL 10%=Fill 10%'+NewLine+
'ZIG ZAG=Zig Zag'+NewLine+
'VERTICAL SMALL=Vertical small'+NewLine+
'HORIZ. SMALL=Horiz. small'+NewLine+
'DIAG. SMALL=Diag. small'+NewLine+
'BACK DIAG. SMALL=Back Diag.'+NewLine+
'CROSS SMALL=Cross small'+NewLine+
'DIAG. CROSS SMALL=Diag. Cross'+NewLine+
'PATTERN COLOR EDITOR=Pattern Color Editor'+NewLine+
'OPTIONS=Options'+NewLine+
'DAYS=Days'+NewLine+
'WEEKDAYS=Weekdays'+NewLine+
'TODAY=Today'+NewLine+
'SUNDAY=Sunday'+NewLine+
'TRAILING=Trailing'+NewLine+
'MONTHS=Months'+NewLine+
'LINES=Lines'+NewLine+
'SHOW WEEKDAYS=Show Weekdays'+NewLine+
'UPPERCASE=Uppercase'+NewLine+
'TRAILING DAYS=Trailing days'+NewLine+
'SHOW TODAY=Show today'+NewLine+
'SHOW MONTHS=Show Months'+NewLine+
'CANDLE WIDTH=Candle Width'+NewLine+
'STICK=Stick'+NewLine+
'BAR=Bar'+NewLine+
'OPEN CLOSE=Open Close'+NewLine+
'UP CLOSE=Farbe Steigend'+NewLine+
'DOWN CLOSE=Farbe Fallend'+NewLine+
'SHOW OPEN=Erцffnung'+NewLine+
'SHOW CLOSE=SchluЯ'+NewLine+
'DRAW 3D=3D'+NewLine+
'DARK 3D=3D Dunkel'+NewLine+
'EDITING=Bearbeiten'+NewLine+
'CHART=Chart'+NewLine+
'SERIES=Reihe'+NewLine+
'DATA=Daten'+NewLine+
'TOOLS=Tools'+NewLine+
'EXPORT=Exportieren'+NewLine+
'PRINT=Drucken'+NewLine+
'GENERAL=Allgemein'+NewLine+
'TITLES=Titel'+NewLine+
'LEGEND=Legende'+NewLine+
'PANEL=Rand'+NewLine+
'PAGING=Seite'+NewLine+
'WALLS=Wand'+NewLine+
'3D=3D'+NewLine+
'ADD=Hinzufьgen'+NewLine+
'DELETE=Entfernen'+NewLine+
'TITLE=Name'+NewLine+
'CLONE=Dublizieren'+NewLine+
'CHANGE=Дndern'+NewLine+
'HELP=Hilfe'+NewLine+
'CLOSE=SchlieЯen'+NewLine+
'IMAGE=Bild'+NewLine+
'TEECHART PRINT PREVIEW=TeeChart Druckansicht'+NewLine+
'PRINTER=Drucker'+NewLine+
'SETUP=Eigenscha.'+NewLine+
'ORIENTATION=Ausrichtung'+NewLine+
'PORTRAIT=Hochformat'+NewLine+
'LANDSCAPE=Querformat'+NewLine+
'MARGINS (%)=Rand (%)'+NewLine+
'DETAIL=Detail'+NewLine+
'MORE=Mehr'+NewLine+
'NORMAL=Normal'+NewLine+
'RESET MARGINS=Zurьcksetzen'+NewLine+
'VIEW MARGINS=Rand anzeigen'+NewLine+
'PROPORTIONAL=Proportional'+NewLine+
'TEECHART PRINT PREVIEW=TeeChart Druckansicht'+NewLine+
'RECTANGLE=Rectangle'+NewLine+
'CIRCLE=Circle'+NewLine+
'VERTICAL LINE=Vert. Linie'+NewLine+
'HORIZ. LINE=Horiz. Linie'+NewLine+
'TRIANGLE=Dreieck'+NewLine+
'INVERT. TRIANGLE=Kopfst. Dreieck'+NewLine+
'LINE=Linie'+NewLine+
'DIAMOND=Diamant'+NewLine+
'CUBE=Wьrfel'+NewLine+
'DIAGONAL CROSS=Diagonal Kreuz'+NewLine+
'STAR=Stern'+NewLine+
'TRANSPARENT=Transparent'+NewLine+
'HORIZ. ALIGNMENT=Horiz. Ausrichtung'+NewLine+
'LEFT=Links'+NewLine+
'CENTER=Mitte'+NewLine+
'RIGHT=Rechts'+NewLine+
'ROUND RECTANGLE=Rechteck abrunden'+NewLine+
'ALIGNMENT=Ausrichtung'+NewLine+
'TOP=Oben'+NewLine+
'BOTTOM=Unten'+NewLine+
'RIGHT=:Right'+NewLine+
'BOTTOM=Bottom'+NewLine+
'UNITS=Units'+NewLine+
'PIXELS=Pixels'+NewLine+
'AXIS=Axis'+NewLine+
'AXIS ORIGIN=Axis Origin'+NewLine+
'ROTATION=Drehung'+NewLine+
'CIRCLED=Rund'+NewLine+
'3 DIMENSIONS=3 Dimensional'+NewLine+
'RADIUS=Radius'+NewLine+
'ANGLE INCREMENT=Schrittweite Winkel'+NewLine+
'RADIUS INCREMENT=Schrittweite Radius'+NewLine+
'CLOSE CIRCLE=Kreisrund'+NewLine+
'PEN=Stift'+NewLine+
'CIRCLE=Kreis'+NewLine+
'LABELS=Beschriftung'+NewLine+
'VISIBLE=Anzeig.'+NewLine+
'ROTATED=Gedreht'+NewLine+
'CLOCKWISE=Uhrzeigersinn'+NewLine+
'INSIDE=Innen'+NewLine+
'ROMAN=Roman'+NewLine+
'HOURS=Stunden'+NewLine+
'MINUTES=Minuten'+NewLine+
'SECONDS=Sekunden'+NewLine+
'START VALUE=Startwert'+NewLine+
'END VALUE=Endwert'+NewLine+
'TRANSPARENCY=Transparenz'+NewLine+
'DRAW BEHIND=Dahinter zeichnen'+NewLine+
'COLOR MODE=Farbmodus'+NewLine+
'STEPS=Schritte'+NewLine+
'RANGE=Bereich'+NewLine+
'PALETTE=Palette'+NewLine+
'PALE=BlaЯ'+NewLine+
'STRONG=Stark'+NewLine+
'GRID SIZE=GittergrцЯe'+NewLine+
'X=X'+NewLine+
'Z=Z'+NewLine+
'DEPTH=Tiefe'+NewLine+
'IRREGULAR=Irregulдr'+NewLine+
'GRID=Gitter'+NewLine+
'VALUE=Wert'+NewLine+
'ALLOW DRAG=Ziehen erlauben'+NewLine+
'VERTICAL POSITION=Vertikale Position'+NewLine+
'PEN=Linien'+NewLine+
'LEVELS POSITION=Ebenen Position'+NewLine+
'LEVELS=Ebenen'+NewLine+
'NUMBER=Anzahl'+NewLine+
'LEVEL=Ebenen'+NewLine+
'AUTOMATIC=Automatisch'+NewLine+
'BOTH=Beide'+NewLine+
'SNAP=Snap'+NewLine+
'FOLLOW MOUSE=Maus folgen'+NewLine+
'STACK=Stapel'+NewLine+
'HEIGHT 3D=3D Hцhe'+NewLine+
'LINE MODE=Linien Modus'+NewLine+
'STAIRS=Stufen'+NewLine+
'NONE=None'+NewLine+
'OVERLAP=Overlap'+NewLine+
'STACK=Stack'+NewLine+
'STACK 100%=Stack 100%'+NewLine+
'CLICKABLE=Mausclick'+NewLine+
'LABELS=Labels'+NewLine+
'AVAILABLE=Vorhanden'+NewLine+
'SELECTED=Ausgewдhlt'+NewLine+
'DATASOURCE=Datenquelle'+NewLine+
'GROUP BY=Group by'+NewLine+
'CALC=Calc'+NewLine+
'OF=of'+NewLine+
'SUM=Sum'+NewLine+
'COUNT=Count'+NewLine+
'HIGH=High'+NewLine+
'LOW=Low'+NewLine+
'AVG=Avg'+NewLine+
'HOUR=Hour'+NewLine+
'DAY=Day'+NewLine+
'WEEK=Week'+NewLine+
'WEEKDAY=WeekDay'+NewLine+
'MONTH=Month'+NewLine+
'QUARTER=Quarter'+NewLine+
'YEAR=Year'+NewLine+
'HOLE %=Loch %'+NewLine+
'RESET POSITIONS=Positionen rьcksetzen'+NewLine+
'MOUSE BUTTON=Maustaste'+NewLine+
'ENABLE DRAWING=Zeichnung erlauben'+NewLine+
'ENABLE SELECT=Auswahl erlauben'+NewLine+
'ENHANCED=Erhцht'+NewLine+
'ERROR WIDTH=Fehler T Breite'+NewLine+
'WIDTH UNITS=T Breite'+NewLine+
'PERCENT=Prozent'+NewLine+
'PIXELS=Pixel'+NewLine+
'LEFT AND RIGHT=Links und Rechts'+NewLine+
'TOP AND BOTTOM=Oben und Unten'+NewLine+
'BORDER=Fehler Linie'+NewLine+
'BORDER EDITOR=Grenz Editor'+NewLine+
'DASH=Durchgezogen'+NewLine+
'DOT=Gestrichelt'+NewLine+
'DASH DOT=Punkt'+NewLine+
'DASH DOT DOT=Strich Punkt'+NewLine+
'CALCULATE EVERY=Jede berechnen'+NewLine+
'ALL POINTS=Alle Werte'+NewLine+
'NUMBER OF POINTS=Anzahl der Werte'+NewLine+
'RANGE OF VALUES=Wertereihe'+NewLine+
'FIRST=Erster'+NewLine+
'CENTER=Mittlerer'+NewLine+
'LAST=Letzter'+NewLine+
'TEEPREVIEW EDITOR=TeeVorschau Editor'+NewLine+
'ALLOW MOVE=Bewegung erlauben'+NewLine+
'ALLOW RESIZE=Resize erlauben'+NewLine+
'DRAG IMAGE=Grafik ziehen'+NewLine+
'AS BITMAP=Als Bitmap'+NewLine+
'SHOW IMAGE=Grafik anzeigen'+NewLine+
'DEFAULT=Voreinstellung'+NewLine+
'MARGINS=Abstдnde'+NewLine+
'SIZE=GrцЯe'+NewLine+
'3D %=3D %'+NewLine+
'ZOOM=Zoom'+NewLine+
'ROTATION=Rotation'+NewLine+
'ELEVATION=Blickwinkel'+NewLine+
'100%=100%'+NewLine+
'HORIZ. OFFSET=Horiz. Offset'+NewLine+
'VERT. OFFSET=Vert. Offset'+NewLine+
'PERSPECTIVE=Perspektive'+NewLine+
'ANGLE=Winkel'+NewLine+
'ORTHOGONAL=Orthogonal'+NewLine+
'ZOOM TEXT=Zoom Text'+NewLine+
'SCALES=Skalierung'+NewLine+
'TITLE=Title'+NewLine+
'TICKS=Ticks'+NewLine+
'MINOR=Unterticks'+NewLine+
'MAXIMUM=Maximum'+NewLine+
'MINIMUM=Minimum'+NewLine+
'(MAX)=(max)'+NewLine+
'(MIN)=(min)'+NewLine+
'DESIRED INCREMENT=Schrittweite'+NewLine+
'(INCREMENT)=(increment)'+NewLine+
'LOG BASE=Log Basis'+NewLine+
'LOGARITHMIC=Logarithmisch'+NewLine+
'TITLE=Titel'+NewLine+
'MIN. SEPARATION %=Min. Abstand %'+NewLine+
'MULTI-LINE=Multi-linie'+NewLine+
'LABEL ON AXIS=Beschriftung auf Achsen'+NewLine+
'ROUND FIRST=Ersten Runden'+NewLine+
'MARK=Mark.'+NewLine+
'LABELS FORMAT=Beschrift.- Format'+NewLine+
'EXPONENTIAL=Exponential'+NewLine+
'DEFAULT ALIGNMENT=Voreinstellung Abstand'+NewLine+
'LEN=Lдnge'+NewLine+
'LENGTH=Lдnge'+NewLine+
'AXIS=Achsgrenzen'+NewLine+
'INNER=Inner'+NewLine+
'GRID=Gitternetz'+NewLine+
'AT LABELS ONLY=Nur Beschriftung'+NewLine+
'CENTERED=Mittig'+NewLine+
'COUNT=Anzahl'+NewLine+
'TICKS=Unterticks'+NewLine+
'POSITION %=Position %'+NewLine+
'START %=Beginn %'+NewLine+
'END %=Ende %'+NewLine+
'OTHER SIDE=Andere Seite'+NewLine+
'AXES=Achsen'+NewLine+
'BEHIND=Hinten'+NewLine+
'CLIP POINTS=Clip Points'+NewLine+
'PRINT PREVIEW=Seitenansicht'+NewLine+
'MINIMUM PIXELS=Minimum Pixel'+NewLine+
'MOUSE BUTTON=Maus-Click'+NewLine+
'ALLOW=Zoom Ein/Aus'+NewLine+
'ANIMATED=Gleitend'+NewLine+
'VERTICAL=Vertical'+NewLine+
'RIGHT=Right'+NewLine+
'MIDDLE=Middle'+NewLine+
'ALLOW SCROLL=Scroll'+NewLine+
'TEEOPENGL EDITOR=TeeOpenGL Editor'+NewLine+
'AMBIENT LIGHT=Umgebung'+NewLine+
'SHININESS=Beleuchtung'+NewLine+
'FONT 3D DEPTH=3D Schrift-Tiefe'+NewLine+
'ACTIVE=Aktiv'+NewLine+
'FONT OUTLINES=UmriЯ Schrift'+NewLine+
'SMOOTH SHADING=FlieЯender Schatten'+NewLine+
'LIGHT=Licht'+NewLine+
'Y=Y'+NewLine+
'INTENSITY=Intensitдt'+NewLine+
'BEVEL=Schrдge'+NewLine+
'FRAME=Rahmen'+NewLine+
'ROUND FRAME=Runder Rahmen'+NewLine+
'LOWERED=Hinter'+NewLine+
'RAISED=Hervor'+NewLine+
'POSITION=Ausrichtung'+NewLine+
'SYMBOLS=Symbole'+NewLine+
'TEXT STYLE=Textstil'+NewLine+
'LEGEND STYLE=Legendenstil'+NewLine+
'VERT. SPACING=Vert. Abstand'+NewLine+
'AUTOMATIC=Automatic'+NewLine+
'SERIES NAMES=Series Names'+NewLine+
'SERIES VALUES=Series Values'+NewLine+
'LAST VALUES=Last Values'+NewLine+
'PLAIN=Plain'+NewLine+
'LEFT VALUE=Left Value'+NewLine+
'RIGHT VALUE=Right Value'+NewLine+
'LEFT PERCENT=Left Percent'+NewLine+
'RIGHT PERCENT=Right Percent'+NewLine+
'X VALUE=X Value'+NewLine+
'VALUE=Value'+NewLine+
'PERCENT=Percent'+NewLine+
'X AND VALUE=X and Value'+NewLine+
'X AND PERCENT=X and Percent'+NewLine+
'CHECK BOXES=Check-Boxen'+NewLine+
'DIVIDING LINES=Trennlinie'+NewLine+
'FONT SERIES COLOR=Chart-Farbe'+NewLine+
'POSITION OFFSET %=Abstand Oben %'+NewLine+
'MARGIN=Rand'+NewLine+
'RESIZE CHART=OriginalgrцЯe'+NewLine+
'CUSTOM=Benutzerdef.'+NewLine+
'WIDTH UNITS=Einheit'+NewLine+
'CONTINUOUS=Fortlaufend'+NewLine+
'POINTS PER PAGE=Werte pro Seite'+NewLine+
'SCALE LAST PAGE=Letzte Seite Einteilen'+NewLine+
'CURRENT PAGE LEGEND=Aktuelle Legende'+NewLine+
'PANEL EDITOR=Hintergrund Editor'+NewLine+
'BACKGROUND=Hintergrund'+NewLine+
'BORDERS=Rand'+NewLine+
'BACK IMAGE=Hintergrund'+NewLine+
'STRETCH=Dehnen'+NewLine+
'TILE=Ausfьllen'+NewLine+
'CENTER=Mittig'+NewLine+
'BEVEL INNER=Innen'+NewLine+
'LOWERED=Hinten'+NewLine+
'RAISED=Vorn'+NewLine+
'BEVEL OUTER=AuЯen'+NewLine+
'MARKS=Marks'+NewLine+
'DATA SOURCE=Datei'+NewLine+
'SORT=Sortieren'+NewLine+
'CURSOR=Cursor'+NewLine+
'SHOW IN LEGEND=In Legende Anzeigen'+NewLine+
'FORMATS=Formate'+NewLine+
'VALUES=Werte'+NewLine+
'PERCENTS=Prozente'+NewLine+
'HORIZONTAL AXIS=Horizontale Achse'+NewLine+
'TOP AND BOTTOM=Beide'+NewLine+
'DATETIME=Datum/Uhrzeit'+NewLine+
'VERTICAL AXIS=Vertikale Achse'+NewLine+
'LEFT=Oben'+NewLine+
'RIGHT=Unten'+NewLine+
'LEFT AND RIGHT=Beide'+NewLine+
'ASCENDING=Aufsteigend'+NewLine+
'DESCENDING=Absteigend'+NewLine+
'DRAW EVERY=Alle zeichnen'+NewLine+
'CLIPPED=Schneiden'+NewLine+
'ARROWS=Pfeile'+NewLine+
'MULTI LINE=Multi-linie'+NewLine+
'ALL SERIES VISIBLE=Alle Reihen anzeigen'+NewLine+
'LABEL=Label'+NewLine+
'LABEL AND PERCENT=Label und Prozent'+NewLine+
'LABEL AND VALUE=Label und Wert'+NewLine+
'PERCENT TOTAL=Prozent Total'+NewLine+
'LABEL & PERCENT TOTAL=Label & Prozent Total'+NewLine+
'X VALUE=X Wert'+NewLine+
'X AND Y VALUES=X und Y Werte'+NewLine+
'MANUAL=Manuell'+NewLine+
'RANDOM=Zufall'+NewLine+
'FUNCTION=Funktion'+NewLine+
'NEW=Neu'+NewLine+
'EDIT=Bearbeiten'+NewLine+
'DELETE=Lцschung'+NewLine+
'PERSISTENT=Stдndig'+NewLine+
'ADJUST FRAME=Rahmen fest'+NewLine+
'SUBTITLE=Untertitel'+NewLine+
'SUBFOOT=FuЯzeile'+NewLine+
'FOOT=2. FuЯzeile'+NewLine+
'DELETE=Lцschen'+NewLine+
'VISIBLE WALLS=Wдnde Anzeigen'+NewLine+
'BACK=Hinten'+NewLine+
'DIF. LIMIT=Dif. Limit'+NewLine+
'LINES=Trennlinien'+NewLine+
'ABOVE=Ьber'+NewLine+
'WITHIN=Innerhalb'+NewLine+
'BELOW=Unter'+NewLine+
'CONNECTING LINES=Verknьpfungslinien'+NewLine+
'SERIES=Konstant'+NewLine+
'PALE=Pale'+NewLine+
'STRONG=Strong'+NewLine+
'HIGH=Oben'+NewLine+
'LOW=Unten'+NewLine+
'BROWSE=Suchen in'+NewLine+
'TILED=Ausgefьllt'+NewLine+
'INFLATE MARGINS=Randabstand'+NewLine+
'SQUARE=Quadrat'+NewLine+
'DOWN TRIANGLE=Kopfst. Dreieck'+NewLine+
'SMALL DOT=Kleine Punkte'+NewLine+
'DEFAULT=Voreinst.'+NewLine+
'GLOBAL=Global'+NewLine+
'SHAPES=Formen'+NewLine+
'BRUSH=Pinsel'+NewLine+
'BRUSH=Brush'+NewLine+
'BORDER=Border'+NewLine+
'COLOR=Color'+NewLine+
'DELAY=Verzцgerung'+NewLine+
'MSEC.=msec.'+NewLine+
'MOUSE ACTION=Mausaktion'+NewLine+
'MOVE=Bewegen'+NewLine+
'CLICK=Click'+NewLine+
'BRUSH=Hintergrund'+NewLine+
'DRAW LINE=Linie zeichnen'+NewLine+
'BORDER EDITOR=Grenz Farben Editor'+NewLine+
'DASH=Solid'+NewLine+
'DOT=Dash'+NewLine+
'DASH DOT=Dot'+NewLine+
'DASH DOT DOT=Dash Dot'+NewLine+
'EXPLODE BIGGEST=GrцЯter Extra'+NewLine+
'TOTAL ANGLE=Gesamtwinkel'+NewLine+
'GROUP SLICES=Gruppierung'+NewLine+
'BELOW %=Below %'+NewLine+
'BELOW VALUE=Below Value'+NewLine+
'OTHER=Other'+NewLine+
'PATTERNS=Muster'+NewLine+
'CLOSE CIRCLE=SchlieЯen'+NewLine+
'VISIBLE=Zeigen'+NewLine+
'CLOCKWISE=Uhrwдrts'+NewLine+
'SIZE %=GrцЯe %'+NewLine+
'PATTERN=Hintergrund'+NewLine+
'DEFAULT=Vorher'+NewLine+
'SERIES DATASOURCE TEXT EDITOR=DatenquellenText Editor'+NewLine+
'FIELDS=Felder'+NewLine+
'NUMBER OF HEADER LINES=Anzahl der  Titelzeilen'+NewLine+
'SEPARATOR=Teilung'+NewLine+
'COMMA=Komma'+NewLine+
'SPACE=Space'+NewLine+
'TAB=Tabulator'+NewLine+
'FILE=File'+NewLine+
'WEB URL=Web URL'+NewLine+
'LOAD=Laden'+NewLine+
'C LABELS=C Labels'+NewLine+
'R LABELS=R Labels'+NewLine+
'C PEN=C Stift'+NewLine+
'R PEN=R Stift'+NewLine+
'STACK GROUP=Stapel gruppieren'+NewLine+
'USE ORIGIN=Ursprung'+NewLine+
'MULTIPLE BAR=Mehrere Sдulen'+NewLine+
'SIDE=Nebeneinander'+NewLine+
'STACKED 100%=Stacked 100%'+NewLine+
'SIDE ALL=Alle Nebeneinander'+NewLine+
'BRUSH=Muster..'+NewLine+
'DRAWING MODE=Zeichnungsmodus'+NewLine+
'SOLID=Voll'+NewLine+
'WIREFRAME=Gitternetz'+NewLine+
'DOTFRAME=Punktnetz'+NewLine+
'SMOOTH PALETTE=Weicher Ьbergang'+NewLine+
'SIDE BRUSH=Seitenmuster'+NewLine+
'ALL RIGHTS RESERVED.=All Rights Reserved.'+NewLine+
'VISIT OUR WEB SITE !=Visit our Web site !'+NewLine+
'TEECHART WIZARD=TeeChart Wizard'+NewLine+
'SELECT A CHART STYLE=Chart Stil auswдhlen'+NewLine+
'DATABASE CHART=Datenbank-Chart'+NewLine+
'NON DATABASE CHART=Kein Datenbank-Chart'+NewLine+
'SELECT A DATABASE TABLE=Select a Database Table'+NewLine+
'ALIAS=Alias'+NewLine+
'TABLE=Table'+NewLine+
'SOURCE=Source'+NewLine+
'BORLAND DATABASE ENGINE=Borland Database Engine'+NewLine+
'MICROSOFT ADO=Microsoft ADO'+NewLine+
'SELECT THE DESIRED FIELDS TO CHART=Select the desired Fields to Chart'+NewLine+
'SELECT A TEXT LABELS FIELD=Select a text labels Field'+NewLine+
'CHOOSE THE DESIRED CHART TYPE=Choose the desired Chart type'+NewLine+
'2D=2D'+NewLine+
'CHART PREVIEW=Chart Preview'+NewLine+
'SHOW LEGEND=Show Legend'+NewLine+
'SHOW MARKS=Show Marks'+NewLine+
'< BACK=< Vorheriger'+NewLine+
'SELECT A CHART STYLE=Chart Stil auswдhlen'+NewLine+
'NON DATABASE CHART=Kein Datenbank-Chart'+NewLine+
'SELECT A DATABASE TABLE=Select a Database Table'+NewLine+
'BORLAND DATABASE ENGINE=Borland Database Engine'+NewLine+
'SELECT THE DESIRED FIELDS TO CHART=Select the desired Fields to Chart'+NewLine+
'SELECT A TEXT LABELS FIELD=Select a text labels Field'+NewLine+
'CHOOSE THE DESIRED CHART TYPE=Choose the desired Chart type'+NewLine+
'EXPORT CHART=Chart Exportieren'+NewLine+
'PICTURE=Bild'+NewLine+
'NATIVE=TeeFile'+NewLine+
'KEEP ASPECT RATIO=Verhдltnis beibehalten'+NewLine+
'INCLUDE SERIES DATA=Inklusive Reihendaten'+NewLine+
'FILE SIZE=File-GrцЯe'+NewLine+
'DELIMITER=Abgrenzung'+NewLine+
'XML=XML'+NewLine+
'HTML TABLE=HTML Table'+NewLine+
'EXCEL=Excel'+NewLine+
'TAB=Tab'+NewLine+
'COLON=Doppelpunkt'+NewLine+
'INCLUDE=Inklusive'+NewLine+
'POINT LABELS=Labels anzeigen'+NewLine+
'POINT INDEX=Index anzeigen'+NewLine+
'HEADER=Kopfzeile'+NewLine+
'COPY=Kopieren'+NewLine+
'SAVE=Speichern'+NewLine+
'SEND=Senden'+NewLine+
'KEEP ASPECT RATIO=Verhдltnis beibehalten'+NewLine+
'INCLUDE SERIES DATA=Inklusive Reihendaten'+NewLine+
'FUNCTIONS=Funktionen'+NewLine+
'ADD=Addieren'+NewLine+
'ADX=ADX'+NewLine+
'AVERAGE=Bollinger'+NewLine+
'BOLLINGER=Dividieren'+NewLine+
'COPY=Durchschnitt'+NewLine+
'DIVIDE=Exp.Durchschn.'+NewLine+
'EXP. AVERAGE=Exp.Gleit.Durchschn.'+NewLine+
'EXP.MOV.AVRG.=Gleit.Durchschn.'+NewLine+
'HIGH=Hoch'+NewLine+
'LOW=Kopie'+NewLine+
'MACD=MACD'+NewLine+
'MOMENTUM=Momentum'+NewLine+
'MOMENTUM DIV=Momentum Div'+NewLine+
'MOVING AVRG.=Multiplizieren'+NewLine+
'MULTIPLY=R.S.I.'+NewLine+
'R.S.I.=Std.-Abweichung'+NewLine+
'ROOT MEAN SQ.=Stochastik'+NewLine+
'STD.DEVIATION=Subtrahieren'+NewLine+
'STOCHASTIC=Tief'+NewLine+
'SUBTRACT=Wurzel Mean Sq.'+NewLine+
'APPLY=Hinzufьgen'+NewLine+
'SOURCE SERIES=Quellreihe'+NewLine+
'TEECHART GALLERY=TeeChart Gallerie'+NewLine+
'FUNCTIONS=Funktion'+NewLine+
'DITHER=Dither'+NewLine+
'REDUCTION=Reduction'+NewLine+
'COMPRESSION=Compression'+NewLine+
'LZW=LZW'+NewLine+
'RLE=RLE'+NewLine+
'NEAREST=Nearest'+NewLine+
'FLOYD STEINBERG=Floyd Steinberg'+NewLine+
'STUCKI=Stucki'+NewLine+
'SIERRA=Sierra'+NewLine+
'JAJUNI=JaJuNI'+NewLine+
'STEVE ARCHE=Steve Arche'+NewLine+
'BURKES=Burkes'+NewLine+
'WINDOWS 20=Windows 20'+NewLine+
'WINDOWS 256=Windows 256'+NewLine+
'WINDOWS GRAY=Windows Gray'+NewLine+
'MONOCHROME=Monochrome'+NewLine+
'GRAY SCALE=Gray Scale'+NewLine+
'NETSCAPE=Netscape'+NewLine+
'QUANTIZE=Quantize'+NewLine+
'QUANTIZE 256=Quantize 256'+NewLine+
'% QUALITY=% Qualitдt'+NewLine+
'GRAY SCALE=Graustufe'+NewLine+
'PERFORMANCE=Erscheinung'+NewLine+
'QUALITY=Qualitдt'+NewLine+
'SPEED=Schnell'+NewLine+
'COMPRESSION LEVEL=Kompressionsgrad'+NewLine+
'CHART TOOLS GALLERY=Chart Tools Gallerie'+NewLine+
'ANNOTATION=Achspfeile'+NewLine+
'AXIS ARROWS=Annotation'+NewLine+
'COLOR BAND=Bild'+NewLine+
'COLOR LINE=Cursor'+NewLine+
'CURSOR=Drehen'+NewLine+
'DRAG MARKS=Farbbreite'+NewLine+
'DRAW LINE=Farbige Linie'+NewLine+
'IMAGE=Linie zeichnen'+NewLine+
'MARK TIPS=Markiere Tips'+NewLine+
'NEAREST POINT=Nдchster Punkt'+NewLine+
'ROTATE=Zieh Marks'+NewLine+
'CHART TOOLS GALLERY=Chart Tools Gallerie'+NewLine+
'BRUSH=Schraffur'+NewLine+
'DRAWING MODE=Zeichenmodus'+NewLine+
'WIREFRAME=Drahtnetz'+NewLine+
'SMOOTH PALETTE=FarbfluЯ'+NewLine+
'SIDE BRUSH=Schraffur Seiten'+NewLine+
'YES=Ja'
;
  end;
end;

Procedure TeeSetIcelandic;
begin
  TeeCreateIcelandic;
  TeeLanguage:=TeeIcelandicLanguage;
  TeeIcelandicConstants;
end;

initialization
finalization
  FreeAndNil(TeeIcelandicLanguage);
end.
