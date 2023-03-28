unit TeeArabic;
{$I TeeDefs.inc}

//Codepage=1256#

interface

uses
  Classes,
  {$IFDEF FMX}
  FMXTee.ProConstants
  {$ELSE}
  TeeProCo
  {$ENDIF};

Var TeeArabicLanguage:TLanguageStrings=nil;

Procedure TeeSetArabic;

implementation

uses
  SysUtils,
  {$IFDEF FMX}
  FMXTee.Constants, FMXTee.Languages.Translate
  {$ELSE}
  TeeConst, TeeTranslate
  {$ENDIF};

Procedure TeeArabicConstants;
begin
  { TeeConst }
  TeeMsg_Copyright          :='© 1995-2021 by Steema Software';
  TeeMsg_LegendFirstValue   :='ЗбЮнгЙ ЗбЗжбм бжУнбЙ ЗнЦЗН  нМИ Зд КЯжд> 0';
  TeeMsg_LegendColorWidth   :='ЪСЦ Зббжд бжУнбЙ ЗнЦЗН нМИ Зд нЯжд > 0%';
  TeeMsg_SeriesSetDataSource:='бЗнжМП СУгЙ бгСЗМЪЙ гХПС ЗбИнЗдЗК';
  TeeMsg_SeriesInvDataSource:='ЫнС гНППЙ гХПС ЗбИнЗдЗК: %s';
  TeeMsg_AxisLogDateTime    :='гНжСЗбКЗСнО нМИ ЗбЗ нЯжд бжЫЗСнКгм';
  TeeMsg_AxisLogNotPositive :='ЗбНП ЗбЗЪбм ж ЗбЗПдм ббгНжС ЗббжЫЗСнКгм нМИ Зд нЯжд >= 0';
  TeeMsg_AxisLabelSep       :='ЭжЗХб ЪдЗжнд % нМИ Зд нЯжд 0';
  TeeMsg_AxisIncrementNeg   :='ЗбТнЗПЙ Эм ЗбгНжС нМИ Зд нЯжд >= 0';
  TeeMsg_AxisMinMax         :='ЗбНП ЗбЗПдм ббгНжС нМИ Зд нЯжд <= ЗбНП ЗбЗЪбм';
  TeeMsg_AxisMaxMin         :='ЗбНП ЗбЗПдм ббгНжС нМИ Зд нЯжд <= ЗбНП ЗбЗЪбм';
  TeeMsg_AxisLogBase        :='гНжС ЗУЗУ ЗббжЫЗСнКг  нМИ Зд нЯжд >= 2';
  TeeMsg_MaxPointsPerPage   :='ЗбНП ЗбЗЪбм ббдЮЗШ ИЗбХЭНЙ  нМИ Зд нЯжд >= 0';
  TeeMsg_CircularSeries     :='  ЫнС гУгжН ИЗбУбЗУб ЗбгСКИШЙ ЗбгЪЗП гСМЪнКеЗ ';

  TeeMsg_DefaultPercentOf   :='%s of %s';
  TeeMsg_DefaultPercentOf2  :='%s'+NewLine+'of %s';
  TeeMsg_DefPercentFormat   :='##0.## %';
  TeeMsg_DefValueFormat     :='#,##0.###';
  TeeMsg_DefLogValueFormat  :='#.0 "x10" E+0';
  TeeMsg_AxisTitle          :='ЪджЗд ЗбгНжС ';
  TeeMsg_AxisLabels         :='ЗУгЗБ ЗбгНжС ';
  TeeMsg_RefreshInterval    :='Refresh Interval must be between 0 and 60';
  TeeMsg_SeriesParentNoSelf :='Series.ParentChart is not myself!';
  TeeMsg_GalleryLine        :='ОШ';
  TeeMsg_GalleryPoint       :='дЮШЙ';
  TeeMsg_GalleryArea        :='гУЗНЙ';
  TeeMsg_GalleryBar         :='ФСнШм';
  TeeMsg_GalleryHorizBar    :='ЗЭЮм ФСнШм';
  TeeMsg_Stack              :='ЗбжЗд гКСЗХЭе';
  TeeMsg_GalleryPie         :='ПЗЖСм';
  TeeMsg_GalleryCircled     :='ПЗЖСм';
  TeeMsg_GalleryFastLine    :='ОШ УСнЪ';
  TeeMsg_GalleryHorizLine   :='ОШ ЗЭЮм';

  TeeMsg_PieSample1         :='УнЗСЗК';
  TeeMsg_PieSample2         :='ежЗКЭ';
  TeeMsg_PieSample3         :='МПЗжб';
  TeeMsg_PieSample4         :='ФЗФЗК';
  TeeMsg_PieSample5         :='гХЗИнН';
  TeeMsg_PieSample6         :='бжНЗК гЭЗКнН';
  TeeMsg_PieSample7         :='ПСЗМЗК';
  TeeMsg_PieSample8         :='ЯСЗУм';

  TeeMsg_GalleryLogoFont    :='Courier New';
  TeeMsg_Editing            :='КНСнС %s';

  TeeMsg_GalleryStandard    :='ЮнЗУм';
  TeeMsg_GalleryExtended    :='гНУд';
  TeeMsg_GalleryFunctions   :='ПЗбЙ';

  TeeMsg_EditChart          :='К&НСнС ЗбСУг ЗбИнЗдм...';
  TeeMsg_PrintPreview       :='&ЪСЦ ЗбШИЗЪЙ...';
  TeeMsg_ExportChart        :='КХПнС ЗбСУг ЗбИнЗдм...';
  TeeMsg_CustomAxes         :='гНЗжС гОХХЙ ..';

  TeeMsg_InvalidEditorClass :='%s: Invalid Editor Class: %s';
  TeeMsg_MissingEditorClass :='%s: has no Editor Dialog';

  TeeMsg_GalleryArrow       :='Уег';

  TeeMsg_ExpFinish          :='&ЗдеЗБ';
  TeeMsg_ExpNext            :='&ЗбКЗбм >';

  TeeMsg_GalleryGantt       :='СУгЙ МЗдК';

  TeeMsg_GanttSample1       :='КХгнг';
  TeeMsg_GanttSample2       :='Prototyping';
  TeeMsg_GanttSample3       :='КШжнС';
  TeeMsg_GanttSample4       :='гИнЪЗК';
  TeeMsg_GanttSample5       :='КУжнЮ';
  TeeMsg_GanttSample6       :='КМСИЙ';
  TeeMsg_GanttSample7       :='ХдЗЪм';
  TeeMsg_GanttSample8       :='Debugging';
  TeeMsg_GanttSample9       :='дУОЙ МПнПЙ';
  TeeMsg_GanttSample10      :='ИджЯ';

  TeeMsg_ChangeSeriesTitle  :='КЫннС  ЪджЗд гУбУб ';
  TeeMsg_NewSeriesTitle     :='ЪджЗд гУбУб МПнП :';
  TeeMsg_DateTime           :='ЗбКЗСнО';
  TeeMsg_TopAxis            :='гНжС ЗЪбм ';
  TeeMsg_BottomAxis         :='гНжС ЗУЭб ';
  TeeMsg_LeftAxis           :='гНжС ФгЗб ';
  TeeMsg_RightAxis          :='гНжС нгнд ';

  TeeMsg_SureToDelete       :='НРЭ %s ?';
  TeeMsg_DateTimeFormat     :='ФЯб ЗбКЗСнО:';
  TeeMsg_Default            :='ЗЭКСЗЦм';
  TeeMsg_ValuesFormat       :='КдУнЮ ЗбЗСЮЗг:';
  TeeMsg_Maximum            :='ЗбЪЩгм';
  TeeMsg_Minimum            :='ЗбХЫСм';
  TeeMsg_DesiredIncrement   :='ЗбгШбжИЙ %s ЗбТнЗПЙ ';

  TeeMsg_IncorrectMaxMinValue:='ЗбЮнгЙ ЫнС ХНнНЙ .ИУИИ: %s';
  TeeMsg_EnterDateTime      :='ЗПОб [ЪПП ЗбЗнЗг] '+TeeMsg_HHNNSS;

  TeeMsg_SureToApply        :='дЭР ЗбКЪПнбЗК ?';
  TeeMsg_SelectedSeries     :='(ЗОКЗС ЗбУбУбе)';
  TeeMsg_RefreshData        :='&Refresh Data';

  TeeMsg_DefaultFontSize    :={$IFDEF LINUX}'10'{$ELSE}'8'{$ENDIF};
  TeeMsg_FunctionAdd        :='ЗЦЗЭе';
  TeeMsg_FunctionSubtract   :='ШСН';
  TeeMsg_FunctionMultiply   :='ЦСИ';
  TeeMsg_FunctionDivide     :='ЮУгЙ';
  TeeMsg_FunctionHigh       :='ЗбЗЪбм';
  TeeMsg_FunctionLow        :='ЗбЗПдм';
  TeeMsg_FunctionAverage    :='ЗбгКжУШ';

  TeeMsg_GalleryShape       :='ЗФЯЗб';
  TeeMsg_GalleryBubble      :='ЭЮЗЪм';
  TeeMsg_FunctionNone       :='дУО';

  TeeMsg_None               :='(ЭЗСЫ)';

  TeeMsg_PrivateDeclarations:='{ Private declarations }';
  TeeMsg_PublicDeclarations :='{ Public declarations }';
  TeeMsg_DefaultFontName    :=TeeMsg_DefaultEngFontName;

  TeeMsg_CheckPointerSize   :='бЗИП Зд нЯжд ЗЯИС гдPointer НМг  zero';
  TeeMsg_About              :='Нж&б TeeChart...';

  tcAdditional              :='ЗЦЗЭм';
  tcDControls               :='Data Controls';
  tcQReport                 :='QReport';

  TeeMsg_DataSet            :='Dataset';
  TeeMsg_AskDataSet         :='&Dataset:';

  TeeMsg_SingleRecord       :='УМб жЗНП';
  TeeMsg_AskDataSource      :='&DataSource:';

  TeeMsg_Summary            :='Summary';

  TeeMsg_FunctionPeriod     :='ПЗбЙ ЭКСЙ бЗИП Зд КЯжд  >= 0';

  TeeMsg_WizardTab          :='Business';
  TeeMsg_TeeChartWizard     :='TeeChart гУЗЪП';

  TeeMsg_ClearImage         :='НРЭ';
  TeeMsg_BrowseImage        :='ЗУКЪСЗ&Ц...';

  TeeMsg_WizardSureToClose  :='УжЭ нКг ЗЫбЗЮ TeeChart Wizard ?';
  TeeMsg_FieldNotFound      :='ЗбНЮб  %s ЫнС гжМжП ';

  TeeMsg_DepthAxis          :='гНжС ЗбЪгЮ ';
  TeeMsg_PieOther           :='ЗОСн';
  TeeMsg_ShapeGallery1      :='abc';
  TeeMsg_ShapeGallery2      :='123';
  TeeMsg_ValuesX            :='X';
  TeeMsg_ValuesY            :='Y';
  TeeMsg_ValuesPie          :='ПЗЖСм';
  TeeMsg_ValuesBar          :='ФСнШм';
  TeeMsg_ValuesAngle        :='ЗбТЗжне';
  TeeMsg_ValuesGanttStart   :='ЗбИПЗнЙ';
  TeeMsg_ValuesGanttEnd     :='ЗбдеЗнЙ';
  TeeMsg_ValuesGanttNextTask:='ЗбгегЙ ЗбКЗбнЙ';
  TeeMsg_ValuesBubbleRadius :='ЗбЮШС';
  TeeMsg_ValuesArrowEndX    :='деЗнЙ X';
  TeeMsg_ValuesArrowEndY    :='деЗнЙ Y';
  TeeMsg_Legend             :='гЭКЗН ЗбСУг';
  TeeMsg_Title              :='ЪджЗд';
  TeeMsg_Foot               :='КРннб ';
  TeeMsg_Period             :='ЭКСЙ';
  TeeMsg_PeriodRange        :='ЭКСЙ гПм';
  TeeMsg_CalcPeriod         :='ЗНУИ  %s  Яб :';
  TeeMsg_SmallDotsPen       :='Small Dots';

  TeeMsg_InvalidTeeFile     :='Invalid ЗбСУг ЗбИнЗдм in *.'+TeeMsg_TeeExtension+' file';
  TeeMsg_WrongTeeFileFormat :='Wrong *.'+TeeMsg_TeeExtension+' file format';
  TeeMsg_EmptyTeeFile       :='Empty *.'+TeeMsg_TeeExtension+' file';

  TeeMsg_ChartAxesCategoryName   := 'гНжС ЗбСУг';
  TeeMsg_ChartAxesCategoryDesc   := 'ЗбСУг ЗбИнЗдм Axes properties and events';
  TeeMsg_ChartWallsCategoryName  := 'ЗбСУг ЗбИнЗдм Walls';
  TeeMsg_ChartWallsCategoryDesc  := 'ЗбСУг ЗбИнЗдм Walls properties and events';
  TeeMsg_ChartTitlesCategoryName := 'ЪдЗжнд ЗбСУг';
  TeeMsg_ChartTitlesCategoryDesc := 'ЗбСУг ЗбИнЗдм Titles properties and events';
  TeeMsg_Chart3DCategoryName     := 'ЗбСУг ЗбИнЗдм 3D';
  TeeMsg_Chart3DCategoryDesc     := 'ЗбСУг ЗбИнЗдм 3D properties and events';

  TeeMsg_CustomAxesEditor       :='гОХХЙ ';
  TeeMsg_Series                 :='УбУбЙ';
  TeeMsg_SeriesList             :='УбУбЙ...';

  TeeMsg_PageOfPages            :='ЗбХЭНЙ СЮг %d гд %d';
  TeeMsg_FileSize               :='%d bytes';

  TeeMsg_First  :='ЗбЗжб';
  TeeMsg_Prior  :='ЗбУЗИЮ';
  TeeMsg_Next   :='ЗбКЗбм';
  TeeMsg_Last   :='ЗбЗОнС';
  TeeMsg_Insert :='ЗЦЗЭе';
  TeeMsg_Delete :='НРЭ';
  TeeMsg_Edit   :='КНСнС';
  TeeMsg_Post   :='НЭЩ';
  TeeMsg_Cancel :='ЗбЫЗБ';

  TeeMsg_All    :='(ЗбЯб)';
  TeeMsg_Index  :='Index';
  TeeMsg_Text   :='Text';

  TeeMsg_AsBMP        :='as &Bitmap';
  TeeMsg_BMPFilter    :='Bitmaps (*.bmp)|*.bmp';
  TeeMsg_AsEMF        :='as &Metafile';
  TeeMsg_EMFFilter    :='Enhanced Metafiles (*.emf)|*.emf|Metafiles (*.wmf)|*.wmf';
  TeeMsg_ExportPanelNotSet := 'бжНЙ property is not set in Export КХгнг';

  TeeMsg_Normal    :='ШИнЪм';
  TeeMsg_NoBorder  :='бЗ ЗШЗС';
  TeeMsg_Dotted    :='гдЮШ';
  TeeMsg_Colors    :='ЗбжЗд';
  TeeMsg_Filled    :='ггбжБ';
  TeeMsg_Marks     :='ЪбЗгЗК';
  TeeMsg_Stairs    :='Stairs';
  TeeMsg_Points    :='дЮЗШ';
  TeeMsg_Height    :='ЗСКЭЗЪ';
  TeeMsg_Hollow    :='гЭСЫ';
  TeeMsg_Point2D   :='дЮШЙ 2D';
  TeeMsg_Triangle  :='гЛбЛ';
  TeeMsg_Star      :='дМгЙ';
  TeeMsg_Circle    :='ПЗЖСЙ';
  TeeMsg_DownTri   :='Down Tri.';
  TeeMsg_Cross     :='Cross';
  TeeMsg_Diamond   :='Diamond';
  TeeMsg_NoLines   :='ИПжд ОШжШ';
  TeeMsg_Stack100  :='гКСЗХЭе 100%';
  TeeMsg_Pyramid   :='еСгм';
  TeeMsg_Ellipse   :='Ellipse';
  TeeMsg_InvPyramid:='еСг гЮбжИ';
  TeeMsg_Sides     :='МжЗдИ';
  TeeMsg_SideAll   :='МжЗдИ ббЯб';
  TeeMsg_Patterns  :='дЮжФ';
  TeeMsg_Exploded  :='гдКФС';
  TeeMsg_Shadow    :='Щб';
  TeeMsg_SemiPie   :='ФИЙ ПЗЖСм';
  TeeMsg_Rectangle :='гУКШнб';
  TeeMsg_VertLine  :='ОШ СГУн';
  TeeMsg_HorizLine :='ОШ ЗЭЮм';
  TeeMsg_Line      :='ОШ';
  TeeMsg_Cube      :='гЯЪИ';
  TeeMsg_DiagCross :='Diag.Cross';

  TeeMsg_CanNotFindTempPath    :='бЗ ЗУКШнЪ find Temp folder';
  TeeMsg_CanNotCreateTempChart :='бЗ ЗУКШнЪ create Temp file';
  TeeMsg_CanNotEmailChart      :='бЗ ЗУКШнЪ email TeeChart. Mapi ОШГ: %d';

  TeeMsg_SeriesDelete :='Series Delete: ValueIndex %d out of bounds (0 to %d).';

  TeeMsg_AsJPEG        :='as &JPEG';
  TeeMsg_JPEGFilter    :='JPEG files (*.jpg)|*.jpg';
  TeeMsg_AsGIF         :='as &GIF';
  TeeMsg_GIFFilter     :='GIF files (*.gif)|*.gif';
  TeeMsg_AsPNG         :='as &PNG';
  TeeMsg_PNGFilter     :='PNG files (*.png)|*.png';
  TeeMsg_AsPCX         :='as PC&X';
  TeeMsg_PCXFilter     :='PCX files (*.pcx)|*.pcx';

  TeeMsg_AskLanguage  :='Збб&ЫЙ...';

  { TeeProCo }
  TeeMsg_GalleryPolar       :='Polar';
  TeeMsg_GalleryCandle      :='ФгЪЙ';
  TeeMsg_GalleryVolume      :='Volume';
  TeeMsg_GallerySurface     :='УШНм';
  TeeMsg_GalleryContour     :='Contour';
  TeeMsg_GalleryBezier      :='Bezier';
  TeeMsg_GalleryPoint3D     :='дЮШЙ 3D';
  TeeMsg_GalleryRadar       :='дУнМм';
  TeeMsg_GalleryDonut       :='Donut';
  TeeMsg_GalleryCursor      :='Cursor';
  TeeMsg_GalleryBar3D       :='ФСнШм 3D';
  TeeMsg_GalleryBigCandle   :='Big Candle';
  TeeMsg_GalleryLinePoint   :='ОШ дЮШЙ';
  TeeMsg_GalleryHistogram   :='ОШм гКМЗдУ';
  TeeMsg_GalleryWaterFall   :='ФбЗбЗК';
  TeeMsg_GalleryWindRose    :='Wind Rose';
  TeeMsg_GalleryClock       :='УЗЪе';
  TeeMsg_GalleryColorGrid   :='ФИЯЙ ЗбжЗд';
  TeeMsg_GalleryBoxPlot     :='BoxPlot';
  TeeMsg_GalleryHorizBoxPlot:='Horiz.BoxPlot';
  TeeMsg_GalleryBarJoin     :='ФСнШм гКНП';
  TeeMsg_GallerySmith       :='Smith';
  TeeMsg_GalleryPyramid     :='еСг';
  TeeMsg_GalleryMap         :='ОСнШЙ';

  TeeMsg_PolyDegreeRange    :='ПСМЙ гКЪПП ЗбНПжП нМИ Зд нЯжд Инд 1 ж 20';
  TeeMsg_AnswerVectorIndex   :='Answer Vector index must be between 1 and %d';
  TeeMsg_FittingError        :='Cannot process fitting';
  TeeMsg_PeriodRange         :='ЭКСЙ нМИ Зд нЯжд >= 0';
  TeeMsg_ExpAverageWeight    :='ExpAverage Weight must be between 0 and 1';
  TeeMsg_GalleryErrorBar     :='ОШГ ФСнШм';
  TeeMsg_GalleryError        :='ОШГ';
  TeeMsg_GalleryHighLow      :='ЪЗбм-гдОЭЦ';
  TeeMsg_FunctionMomentum    :='ЯгнЙ ЗбКНСЯ';
  TeeMsg_FunctionMomentumDiv :='ЯгнЙ ЗбКНСЯ ЮУг';
  TeeMsg_FunctionExpAverage  :='Exp. Average';
  TeeMsg_FunctionMovingAverage:='ЗбгКжУШ ЗбгКНСЯ';
  TeeMsg_FunctionExpMovAve   :='Exp.Mov.Avrg.';
  TeeMsg_FunctionRSI         :='R.S.I.';
  TeeMsg_FunctionCurveFitting:='Curve Fitting';
  TeeMsg_FunctionTrend       :='Trend';
  TeeMsg_FunctionExpTrend    :='Exp.Trend';
  TeeMsg_FunctionLogTrend    :='Log.Trend';
  TeeMsg_FunctionCumulative  :='КСЗЯгм';
  TeeMsg_FunctionStdDeviation:='ЗбЗдНСЗЭ ЗбгЪнЗСм';
  TeeMsg_FunctionBollinger   :='Bollinger';
  TeeMsg_FunctionRMS         :='Root Mean Sq.';
  TeeMsg_FunctionMACD        :='MACD';
  TeeMsg_FunctionStochastic  :='Stochastic';
  TeeMsg_FunctionADX         :='ADX';

  TeeMsg_FunctionCount       :='ЪПП';
  TeeMsg_LoadChart           :='ЭКН TeeChart...';
  TeeMsg_SaveChart           :='НЭЩ TeeChart...';
  TeeMsg_TeeFiles            :='TeeChart Pro гбЭЗК';

  TeeMsg_GallerySamples      :='ЗОС';
  TeeMsg_GalleryStats        :='Stats';

  TeeMsg_CannotFindEditor    :='бЗ ЗУКШнЪ ЗнМЗП гНСС ЗбУбЗУб: %s';


  TeeMsg_CannotLoadChartFromURL:='ОШГ code: %d КНгнб ЗбСУг ЗбИнЗдм from URL: %s';
  TeeMsg_CannotLoadSeriesDataFromURL:='ОШГ code: %d КНгнб ИнЗдЗК ЗбУбУбЙ гд URL: %s';

  TeeMsg_Test                :='КМСИЙ...';

  TeeMsg_ValuesDate          :='КЗСнО';
  TeeMsg_ValuesOpen          :='ЭКН';
  TeeMsg_ValuesHigh          :='ЪЗбм';
  TeeMsg_ValuesLow           :='гдОЭЦ';
  TeeMsg_ValuesClose         :='ЗЫбЗЮ';
  TeeMsg_ValuesOffset        :='Offset';
  TeeMsg_ValuesStdError      :='ОШГ ЮнЗУм';

  TeeMsg_Grid3D              :='ЗбФИЯЙ 3D';

  TeeMsg_LowBezierPoints     :='Number of Bezier points should be > 1';

  { TeeCommander component... }

  TeeCommanMsg_Normal   :='ШИнЪм';
  TeeCommanMsg_Edit     :='КНСнС';
  TeeCommanMsg_Print    :='ШИЗЪе';
  TeeCommanMsg_Copy     :='дУО';
  TeeCommanMsg_Save     :='НЭЩ';
  TeeCommanMsg_3D       :='3D';

  TeeCommanMsg_Rotating :='КПжнС: %d° Elevation: %d°';
  TeeCommanMsg_Rotate   :='ПжС';

  TeeCommanMsg_Moving   :='Horiz.Offset: %d Vert.Offset: %d';
  TeeCommanMsg_Move     :='НСЯ';

  TeeCommanMsg_Zooming  :='ЗбЮнЗУ: %d %%';
  TeeCommanMsg_Zoom     :='ЗбЮнЗУ';

  TeeCommanMsg_Depthing :='3D: %d %%';
  TeeCommanMsg_Depth    :='ЪгЮ';

  TeeCommanMsg_Chart    :='ЗбСУг ЗбИнЗдм';
  TeeCommanMsg_Panel    :='бжНЙ';

  TeeCommanMsg_RotateLabel:='ЗУНИ %s бКПжС';
  TeeCommanMsg_MoveLabel  :='ЗУНИ %s ббНСЯЙ';
  TeeCommanMsg_ZoomLabel  :='ЗУНИ %s бКЫннС ЗбгЮнЗУ';
  TeeCommanMsg_DepthLabel :='ЗУНИ %s бКЫннС ЗбНМг  3D';

  TeeCommanMsg_NormalLabel:='ЗУНИ Left button to Zoom, Right button to Scroll';
  TeeCommanMsg_NormalPieLabel:='ЗУНИ a ПЗЖСм Slice to Explode it';

  TeeCommanMsg_PieExploding :='Slice: %d Exploded: %d %%';

  TeeMsg_TriSurfaceLess        :='ЪПП ЗбдЮЗШ нМИ Зд  нЯжд  >= 4';
  TeeMsg_TriSurfaceAllColinear :='All colinear data points';
  TeeMsg_TriSurfaceSimilar     :='Similar points - cannot execute';
  TeeMsg_GalleryTriSurface     :='гЛбЛ гУШН';

  TeeMsg_AllSeries :='Яб ЗбУбЗУб';
  TeeMsg_Edit      :='КНСнС';

  TeeMsg_GalleryFinancial    :='гЗбм';

  TeeMsg_CursorTool    :='Cursor';
  TeeMsg_DragMarksTool :='ЗУНИ ЪбЗгЗК';
  TeeMsg_AxisArrowTool :='гНжС ЗбЗУег';
  TeeMsg_DrawLineTool  :='СУг ОШ';
  TeeMsg_NearestTool   :='ЗЮСИ  дЮШЙ';
  TeeMsg_ColorBandTool :='бжд ЗббжНЙ';
  TeeMsg_ColorLineTool :='бжд ЗбОШ';
  TeeMsg_RotateTool    :='нПжС';
  TeeMsg_ImageTool     :='ХжСЙ';
  TeeMsg_MarksTipTool  :='Mark Tips';

  TeeMsg_CantDeleteAncestor  :='бЗ ЗУКШнЪ delete ancestor';

  TeeMsg_Load             :='КНгнб...';
  TeeMsg_NoSeriesSelected :='бЗ нжМП УбЗУб гОКЗСЙ';

  { TeeChart Actions }
  TeeMsg_CategoryChartActions  :='СУг ИнЗдм';
  TeeMsg_CategorySeriesActions :='УбЗУб ЗбСУг ЗбИнЗдм';

  TeeMsg_Action3D               := '&ЛбЗЛм ЗбЗИЪЗП';
  TeeMsg_Action3DHint           := 'ЗбКНжнб Инд 2D / 3D';
  TeeMsg_ActionSeriesActive     := '&дФШ';
  TeeMsg_ActionSeriesActiveHint := 'ЗЩеЗС\ЗОЭЗБ ЗбУбУбЙ';
  TeeMsg_ActionEditHint         := 'КНСнС ЗбСУг ЗбИнЗдм';
  TeeMsg_ActionEdit             := '&КНСнС...';
  TeeMsg_ActionCopyHint         := 'дУО';
  TeeMsg_ActionCopy             := '&дУО';
  TeeMsg_ActionPrintHint        := 'ЪСЦ ЗбШИЗЪЙ ЗбСУг ЗбИнЗдм';
  TeeMsg_ActionPrint            := '&ШИЗЪе...';
  TeeMsg_ActionAxesHint         := 'ЗЩеЗС\ЗОЭЗБ ЗбгНжС';
  TeeMsg_ActionAxes             := '&гНжС';
  TeeMsg_ActionGridsHint        := 'ЗЩеЗС\ЗОЭЗБ ЗбФИЯЙ';
  TeeMsg_ActionGrids            := '&ЗбФИЯЙ';
  TeeMsg_ActionLegendHint       := 'ЗЩеЗС\ЗОЭЗБ  гЭКЗН ЗбСУг';
  TeeMsg_ActionLegend           := '&гЭКЗН ЗбСУг';
  TeeMsg_ActionSeriesEditHint   := 'КНСнС ЗбУбУбЙ';
  TeeMsg_ActionSeriesMarksHint  := 'ЗЩеЗС\ЗОЭЗБ  ЪбЗгЗК ЗбУбУбЙ';
  TeeMsg_ActionSeriesMarks      := '&ЪбЗгЗК';
  TeeMsg_ActionSaveHint         := 'НЭЩ ЗбСУг ЗбИнЗдм';
  TeeMsg_ActionSave             := '&НЭЩ...';

  TeeMsg_CandleBar              := 'ФСнШм';
  TeeMsg_CandleNoOpen           := 'No Open';
  TeeMsg_CandleNoClose          := 'No Close';
  TeeMsg_NoLines                := 'No Lines';
  TeeMsg_NoHigh                 := 'No High';
  TeeMsg_NoLow                  := 'No Low';
  TeeMsg_ColorRange             := 'бжд гПм';
  TeeMsg_WireFrame              := 'Wireframe';
  TeeMsg_DotFrame               := 'Dot Frame';
  TeeMsg_Positions              := 'гжЗЮЪ';
  TeeMsg_NoGrid                 := 'ИбЗ ФИЯЙ';
  TeeMsg_NoPoint                := 'ИбЗ дЮШЙ';
  TeeMsg_NoLine                 := 'ИбЗ ОШ';
  TeeMsg_Labels                 := 'ЪдЗжнд';
  TeeMsg_NoCircle               := 'ИбЗ ПЗЖСЙ';
  TeeMsg_Lines                  := 'ОШжШ';
  TeeMsg_Border                 := 'ЗШЗС';

  TeeMsg_SmithResistance      := 'гЮЗжгЙ';
  TeeMsg_SmithReactance       := 'Reactance';

  TeeMsg_Column               := 'ЪгжП';

  TeeMsg_Separator            := 'ЭЗХб';
  TeeMsg_FunnelSegment        := 'ЮШЗЪ ';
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

  TeeMsg_Origin               := 'ЗбЗХб';
  TeeMsg_Transparency         := 'ФЭЗЭ';
  //TeeMsg_InvertedScroll       := 'КгСнС гЪЯжУ';
  TeeMsg_Box                  := 'ХдПжЮ';
  TeeMsg_ExtrOut              := 'ExtrOut';
  TeeMsg_MildOut              := 'MildOut';
  TeeMsg_PageNumber           := 'СЮг ЗбХЭНЙ';
end;

Procedure TeeCreateArabic;
begin
  if not Assigned(TeeArabicLanguage) then
  begin
    TeeArabicLanguage:=TLanguageStrings.Create;
    TeeArabicLanguage.Text:=

'LABELS=ЗбЪдЗжнд'+NewLine+
'DATASET=ЮЗЪПЙ ЗбИнЗдЗК'+NewLine+
'ALL RIGHTS RESERVED.=МгнЪ ЗбНЮжЮ гНЭжЩЙ.'+NewLine+
'APPLY=дЭР'+NewLine+
'CLOSE=ЗЫбЗЮ'+NewLine+
'OK=гжЗЭЮ'+NewLine+
'OPTIONS=ЗОКнЗСЗК'+NewLine+
'FORMAT=КдУнЮ'+NewLine+
'TEXT=дуХ'+NewLine+
'GRADIENT=КПСМ ЗбЗбжЗд'+NewLine+
'SHADOW=Щб'+NewLine+
'POSITION=гжЮЪ'+NewLine+
'LEFT=ФгЗб'+NewLine+
'TOP=ЗЪбм'+NewLine+
'CUSTOM=гОХХЙ'+NewLine+
'PEN=ЗбЮбг'+NewLine+
'PATTERN=дЮФ'+NewLine+
'SIZE=НМг'+NewLine+
'BEVEL=Marco'+NewLine+
'INVERTED=гЪЯжУ'+NewLine+
'BORDER=ЗШЗС'+NewLine+
'ORIGIN=ЗбЗХб'+NewLine+
'USE ORIGIN=ЗУКОПЗг ЗбЗХб'+NewLine+
'AREA LINES=ОШ гУЗНЙ'+NewLine+
'AREA=гУЗНЙ'+NewLine+
'COLOR=Зббжд'+NewLine+
'SERIES=УбУбг'+NewLine+
'SUM=гМгжЪ'+NewLine+
'DAY=Збнжг'+NewLine+
'QUARTER=СИЪ УдЙ'+NewLine+
'(MAX)=(ЗбЪЩгм)'+NewLine+
'(MIN)=(ЗбХЫСм)'+NewLine+
'VISIBLE=ЩЗеС'+NewLine+
'CURSOR=Cursor'+NewLine+
'GLOBAL=ЪЗг'+NewLine+
'X=X'+NewLine+
'Y=Y'+NewLine+
'Z=Z'+NewLine+
'3D=3D'+NewLine+
'HORIZ. LINE=ОШ ЗЭЮм'+NewLine+
'LABEL AND PERCENT=ЪджЗд y ЗбдУИЙ'+NewLine+
'LABEL AND VALUE=ЪджЗд y ЗбЮнгЙ'+NewLine+
'LABEL AND PERCENT TOTAL=ЪджЗд y ЗбдУИЙ ЗбЗМгЗбнЙ'+NewLine+
'PERCENT TOTAL=ЗМгЗбм ЗбдУИЙ'+NewLine+
'MSEC.=ЗОСм'+NewLine+
'SUBTRACT=ШСН'+NewLine+
'MULTIPLY=ЦСИ'+NewLine+
'DIVIDE=ЮУгЙ'+NewLine+
'STAIRS=Убгм'+NewLine+
'MOMENTUM=ЯгнЙ ЗбКНСЯ'+NewLine+
'AVERAGE=ЗбгКжУШ'+NewLine+
'XML=XML'+NewLine+
'HTML TABLE=МПжб HTML'+NewLine+
'EXCEL=Excel'+NewLine+
'NONE=ЭЗСЫ'+NewLine+
'(NONE)= ЭЗСЫ'+NewLine+
'WIDTH=ЗбЪСЦ'+NewLine+
'HEIGHT=ЗбШжб'+NewLine+
'COLOR EACH=Зббжд бЯб'+NewLine+
'STACK=гКСЗХ'+NewLine+
'STACKED=гКСЗХ'+NewLine+
'STACKED 100%=гКСЗХ 100%'+NewLine+
'AXIS=гНжС'+NewLine+
'LENGTH=ЗбШжб'+NewLine+
'CANCEL=ЗбЫЗБ'+NewLine+
'SCROLL=КгСнС'+NewLine+
'INCREMENT=ТнЗПЙ'+NewLine+
'VALUE=ЗбЮнгЙ'+NewLine+
'STYLE=дгШ'+NewLine+
'JOIN=нКНП'+NewLine+
'AXIS INCREMENT=КТЗнПм гНжС'+NewLine+
'AXIS MAXIMUM AND MINIMUM=ЗбНП ЗбЗЪбм ж ЗбЗПдм ббгНжС'+NewLine+
'% BAR WIDTH=ЪСЦ ФСнШм %'+NewLine+
'% BAR OFFSET=гЯЗд ФСнШм %'+NewLine+
'BAR SIDE MARGINS=ежЗгФ МЗдИнЙ'+NewLine+
'AUTO MARK POSITION=Ъбг ЗбгжЮЪ КбЮЗЖнЗр.'+NewLine+
'DARK BAR 3D SIDES=ФСнШм ЫЗгЮ 3D'+NewLine+
'MONOCHROME=ЗНЗПм Зббжд'+NewLine+
'COLORS=ЗбЗбжЗд'+NewLine+
'DEFAULT=ЗЭКСЗЦм'+NewLine+
'MEDIAN=ЗбжУнШ'+NewLine+
'IMAGE=ЗбХжСЙ'+NewLine+
'DAYS=ЗбЗнЗг'+NewLine+
'WEEKDAYS=ЗнЗг ЗбЗУИжЪ'+NewLine+
'TODAY=Збнжг'+NewLine+
'SUNDAY=ЗбЗНП'+NewLine+
'MONTHS=ЗбФежС'+NewLine+
'LINES=ЗбОШжШ'+NewLine+
'UPPERCASE=НСжЭ ЯИнСЙ'+NewLine+
'STICK=Candle'+NewLine+
'CANDLE WIDTH=ЪСЦ ЗбФгЪе'+NewLine+
'BAR=ФСнШм'+NewLine+
'OPEN CLOSE=ЭКН\ЗЫбЗЮ'+NewLine+
'DRAW 3D=СУг 3D'+NewLine+
'DARK 3D=ЫЗгЮ 3D'+NewLine+
'SHOW OPEN=ЪСЦ гЭКжН'+NewLine+
'SHOW CLOSE=ЪСЦ гЫбЮ'+NewLine+
'UP CLOSE=гЫбЮ ЗЪбм'+NewLine+
'DOWN CLOSE=гЫбЮ ЗУЭб'+NewLine+
'CIRCLED=ПЗЖСм'+NewLine+
'CIRCLE=ПЗЖСЙ'+NewLine+
'3 DIMENSIONS=3 Dimensiones'+NewLine+
'ROTATION=нПжС'+NewLine+
'RADIUS=ЮШС'+NewLine+
'HOURS=УЗЪЗК'+NewLine+
'HOUR=УЗЪЙ'+NewLine+
'MINUTES=ПЮнЮЙ'+NewLine+
'SECONDS=ЛЗднЙ'+NewLine+
'FONT=ИдШ'+NewLine+
'INSIDE=ПЗОбм'+NewLine+
'ROTATED=ПЗЖСм'+NewLine+
'ROMAN=СжгЗдм'+NewLine+
'TRANSPARENCY=ФЭЗЭ'+NewLine+
'DRAW BEHIND=СУг Эм ЗбОбЭ'+NewLine+
'RANGE=гПм'+NewLine+
'PALETTE=дЮФ'+NewLine+
'STEPS=ОШжЗК'+NewLine+
'GRID=ФИЯЙ'+NewLine+
'GRID SIZE=НМг ЗбФИЯЙ'+NewLine+
'ALLOW DRAG=гУгжН ИЗбУНИ'+NewLine+
'AUTOMATIC=КбЮЗЖм'+NewLine+
'LEVEL=ЗбгУКжм'+NewLine+
'LEVELS POSITION=гжЮЪ ЗбгУКжм'+NewLine+
'SNAP=Ajustar'+NewLine+
'FOLLOW MOUSE=ЗУКОПЗг ЗбЭГСЙ'+NewLine+
'TRANSPARENT=ФЭЗЭ'+NewLine+
'ROUND FRAME=ТжЗнЗ гУКПнСЙ'+NewLine+
'FRAME=ЗШЗС'+NewLine+
'START=ЗИПГ'+NewLine+
'END=деЗнЙ'+NewLine+
'MIDDLE=дХЭ'+NewLine+
'NO MIDDLE=ИПжд жУШ'+NewLine+
'DIRECTION=ЗбЗКМЗе'+NewLine+
'DATASOURCE=гХПС ЗбИнЗдЗК'+NewLine+
'AVAILABLE=гКЗН'+NewLine+
'SELECTED=гОКЗС'+NewLine+
'CALC=гНУжИ'+NewLine+
'GROUP BY=КМгнЪ Ъд ШСнЮ'+NewLine+
'OF=гд'+NewLine+
'HOLE %=ЗбЭСЗЫ %'+NewLine+
'RESET POSITIONS=ЗбЪжПЙ ббгжЮЪ ЗбЗХбм'+NewLine+
'MOUSE BUTTON=ЗбЭГСЙ'+NewLine+
'ENABLE DRAWING=ЗбУгЗН ИЗбСУг'+NewLine+
'ENABLE SELECT=ЗбУгЗН ЗбЗОКнЗС'+NewLine+
'ORTHOGONAL=Ortogonal'+NewLine+
'ANGLE=ТЗжнЙ'+NewLine+
'ZOOM TEXT=гЮнЗУ ЗбдХ'+NewLine+
'PERSPECTIVE=Perspectiva'+NewLine+
'ZOOM=гЮнЗУ'+NewLine+
'ELEVATION=Elevaciуn'+NewLine+
'BEHIND=ОбЭ'+NewLine+
'AXES=гНжС'+NewLine+
'SCALES=гЮнЗУ'+NewLine+
'TITLE=ЪджЗд'+NewLine+
'TICKS=Marcas'+NewLine+
'MINOR=Menores'+NewLine+
'CENTERED=гдКХЭ'+NewLine+
'CENTER=гдКХЭ'+NewLine+
'PATTERN COLOR EDITOR=гНСС ЗбдЮжФ'+NewLine+
'START VALUE=ЮнгЙ бИПЗнЙ'+NewLine+
'END VALUE=ЮнгЙ ЗбдеЗнЙ'+NewLine+
'COLOR MODE=Modo de бжд'+NewLine+
'LINE MODE=Modo de ОШ'+NewLine+
'HEIGHT 3D=ЗбЗСКЭЗЪ 3D'+NewLine+
'OUTLINE=ЗбЗШЗС ЗбОЗСМм'+NewLine+
'PRINT PREVIEW=гЪЗндЙ ЗбШИЗЪЙ'+NewLine+
'ANIMATED=гКНСЯ'+NewLine+
'ALLOW=гУгжН'+NewLine+
'DASH=гКЮШЪ'+NewLine+
'DOT=гдЮШ'+NewLine+
'DASH DOT DOT=гКЮШЪ гОШШ'+NewLine+
'PALE=ИЗеК'+NewLine+
'STRONG=Южм'+NewLine+
'WIDTH UNITS=жНПЗК ЗбЪСЦ'+NewLine+
'FOOT=ПЗЖСм'+NewLine+
'SUBFOOT=Рнб ЭСЪм'+NewLine+
'SUBTITLE=ЪджЗд ЭСЪм'+NewLine+
'leghend=гЭКЗН ЗбСУг'+NewLine+
'COLON=дЮШКнд '+NewLine+
'AXIS ORIGIN=ЗбЗХб гНжС'+NewLine+
'UNITS=жНПЗК'+NewLine+
'PYRAMID=еСгм'+NewLine+
'DIAMOND=Diamante'+NewLine+
'CUBE=гЯЪИ'+NewLine+
'TRIANGLE=гЛбЛ'+NewLine+
'STAR=дМгЙ'+NewLine+
'SQUARE=гСИЪ'+NewLine+
'DOWN TRIANGLE=гЛбЛ гЮбжИ'+NewLine+
'SMALL DOT=дЮЗШ ХЫнСЙ'+NewLine+
'LOAD=КНгнб'+NewLine+
'FILE=гбЭ'+NewLine+
'RECTANGLE=гУКШнб'+NewLine+
'HEADER=СЗУ'+NewLine+
'CLEAR=ЭЗСЫ'+NewLine+
'ONE HOUR=жЗНПЙ УЗЪЙ'+NewLine+
'ONE YEAR=жЗНП УдЙ'+NewLine+
'ELLIPSE=Elipse'+NewLine+
'CONE=гОСжШм'+NewLine+
'ARROW=Уег'+NewLine+
'CYLLINDER=ЗУШжЗдм'+NewLine+
'TIME=жЮК'+NewLine+
'BRUSH=ЗбЭСФЗе'+NewLine+
'LINE=ОШ'+NewLine+
'VERTICAL LINE=ОШ СГУм'+NewLine+
'AXIS ARROWS=ЗУег ЗбгНжС'+NewLine+
'MARK TIPS=Sugerencias'+NewLine+
'DASH DOT=ОШ гКЮШЪ'+NewLine+
'COLOR BAND=ЗббжНЙ  бжд'+NewLine+
'COLOR LINE=ЗбОШ бжд'+NewLine+
'INVERT. TRIANGLE=гЛбЛ гЮбжИ'+NewLine+
'INVERT. PYRAMID=еСг гЮбжИ'+NewLine+
'INVERTED PYRAMID=еСг гЮбжИ'+NewLine+
'SERIES DATASOURCE TEXT EDITOR= гНСС дХжХ ЗбУбУбЙ'+NewLine+
'SOLID=Sуlido'+NewLine+
'WIREFRAME=Alambres'+NewLine+
'DOTFRAME=ЗШЗС гдЮШ'+NewLine+
'SIDE BRUSH=ЗбЭСФЗе ЗбМЗдИнЙ'+NewLine+
'SIDE=ЗбМЗдИ'+NewLine+
'SIDE ALL=ЗбЯб ббМЗдИ'+NewLine+
'ANNOTATION=ЗнЦЗН'+NewLine+
'ROTATE=ПжС'+NewLine+
'SMOOTH PALETTE=дЮжФ гКдЗУЮЙ'+NewLine+
'CHART TOOLS GALLERY=Galerнa de Herramientas'+NewLine+
'ADD=МгЪ'+NewLine+
'BORDER EDITOR=ЗШЗС ЗбгНСС'+NewLine+
'DRAWING MODE=Modo de Dibujo'+NewLine+
'CLOSE CIRCLE=ПЗЖСЙ гЫбЮЙ'+NewLine+
'PICTURE=ХжСЙ'+NewLine+
'NATIVE=Nativo'+NewLine+
'DATA=ИнЗдЗК'+NewLine+
'KEEP ASPECT RATIO=ЗбгНЗЭЩЙ Ъбм дУИ ЗбСУг'+NewLine+
'COPY=дУО'+NewLine+
'SAVE=НЭЩ'+NewLine+
'SEND=ЗСУЗб'+NewLine+
'INCLUDE SERIES DATA= УбУбЙ ИнЗдЗК'+NewLine+
'FILE SIZE=НМг ЗбгбЭo'+NewLine+
'INCLUDE=нКЦгд'+NewLine+
'POINT INDEX=СЮг ЗбдЮШЙ'+NewLine+
'POINT LABELS=ЪджЗд ЗбдЮШЙ'+NewLine+
'DELIMITER=ЭЗХб'+NewLine+
'DEPTH=ЪгЮ'+NewLine+
'COMPRESSION LEVEL=гУКжм ЗбЦЫШ'+NewLine+
'COMPRESSION=ЦЫШ'+NewLine+
'PATTERNS=дЮжФ'+NewLine+
'LABEL=ЪджЗд'+NewLine+
'GROUP SLICES=Agrupar porciones'+NewLine+
'EXPLODE BIGGEST=гИЪЛС ббЗЯИС'+NewLine+
'TOTAL ANGLE=ЗбТЗжнЙ ЗбЯбнЙ'+NewLine+
'HORIZ. SIZE=ЗбНМг ЗбЗЭЮм'+NewLine+
'VERT. SIZE=ЗбНМг ЗбСГУн'+NewLine+
'SHAPES=ЗФЯЗб'+NewLine+
'INFLATE MARGINS=гХЫСЙ ежЗгФ'+NewLine+
'QUALITY=ЗбМжПЙ'+NewLine+
'SPEED=ЗбУСЪЙ'+NewLine+
'% QUALITY=% ЗбМжПЙ'+NewLine+
'GRAY SCALE=гнб Збм ЗбСгЗПм'+NewLine+
'PERFORMANCE=ЗПЗБ'+NewLine+
'BROWSE=ЗУКЪСЗЦ'+NewLine+
'TILED=КМЗдИ'+NewLine+
'HIGH=гСКЭЪ'+NewLine+
'LOW=гдОЭЦ'+NewLine+
'DATABASE CHART=ЮЗЪПе ИнЗдЗК ЗбСУг ЗбИнЗдм '+NewLine+
'NON DATABASE CHART=ЗбСУг ЗбИнЗдм ИПжд ЮЗЪПе ИнЗдЗК'+NewLine+
'HELP=гУЗЪПе'+NewLine+
'NEXT >=ЗбКЗбм >'+NewLine+
'< BACK=< ЗбУЗИЮ'+NewLine+
'TEECHART WIZARD=гУЗЪП TeeChart'+NewLine+
'PERCENT=дУИЙ'+NewLine+
'PIXELS=Pixels'+NewLine+
'ERROR WIDTH=ЪСЦ ОШГ'+NewLine+
'ENHANCED=гНУд'+NewLine+
'VISIBLE WALLS=НжЗЖШ ЩЗеСЙ'+NewLine+
'ACTIVE=дФШ'+NewLine+
'DELETE=НРЭ'+NewLine+
'ALIGNMENT=гНЗРЗе'+NewLine+
'ADJUST FRAME=гНЗРЗЙ ЗбЗШЗС'+NewLine+
'HORIZONTAL=ЗЭЮм'+NewLine+
'VERTICAL=СГУм'+NewLine+
'VERTICAL POSITION=гжЮЪ СГУм'+NewLine+
'NUMBER=СЮг'+NewLine+
'LEVELS=гУКжнЗК'+NewLine+
'OVERLAP=гКПЗОб'+NewLine+
'STACK 100%=гКСЗХ 100%'+NewLine+
'MOVE=НСЯ'+NewLine+
'CLICK=ЗЦЫШ'+NewLine+
'DELAY=КОнС'+NewLine+
'DRAW LINE= ОШ СУг '+NewLine+
'FUNCTIONS=ПЗбЙ'+NewLine+
'SOURCE SERIES=гХПС ЗбУбУбЙ'+NewLine+
'ABOVE=ЗЪбм'+NewLine+
'BELOW=ЗУЭб'+NewLine+
'Dif. Limit=Lнmite Dif.'+NewLine+
'WITHIN=ОбЗб'+NewLine+
'EXTENDED=гНУд'+NewLine+
'STANDARD=ЮнЗУм'+NewLine+
'STATS=Estadнstica'+NewLine+
'FINANCIAL=гЗбм'+NewLine+
'OTHER=ЗОС'+NewLine+
'TEECHART GALLERY=Galerнa de Grбficos TeeChart'+NewLine+
'CONNECTING LINES=КжХнб ЗбОШжШ'+NewLine+
'REDUCTION=дЮХ'+NewLine+
'LIGHT=Luz'+NewLine+
'INTENSITY=ЗбЯЛЗЭЙ'+NewLine+
'FONT OUTLINES=ЗШЗС ЗбИдШ'+NewLine+
'SMOOTH SHADING=КЩбнб гКдЗУЮ'+NewLine+
'AMBIENT LIGHT=Luz de Ambiente'+NewLine+
'MOUSE ACTION=НСЯЙ ЗбЭГСЙ'+NewLine+
'CLOCKWISE=ЗКМЗЙ ЪЮЗСИ ЗбУЗЪе'+NewLine+
'ANGLE INCREMENT=ЗбТнЗПЙ Эм ЗбТЗжнЙ'+NewLine+
'RADIUS INCREMENT=ЗбТнЗПЙ Юм ЗбЮШС'+NewLine+
'PRINTER=ЗбШЗИЪЙ'+NewLine+
'SETUP=КНгнб'+NewLine+
'ORIENTATION=ЗбЗКМЗЙ'+NewLine+
'PORTRAIT=СГУм'+NewLine+
'LANDSCAPE=ЗЭЮм'+NewLine+
'MARGINS (%)=ежЗгФ (%)'+NewLine+
'MARGINS=ежЗгФ'+NewLine+
'DETAIL=КЭЗХнб'+NewLine+
'MORE=ЗЯЛС'+NewLine+
'PROPORTIONAL=дУИм'+NewLine+
'VIEW MARGINS=ЪСЦ ежЗгФ'+NewLine+
'RESET MARGINS=ежЗгФ ЗЭКСЗЦм'+NewLine+
'PRINT=ЗШИЪ'+NewLine+
'TEEPREVIEW EDITOR=гНСС ЪЗСЦ ЗбФМСЙ'+NewLine+
'ALLOW MOVE=ЗбУгЗН ИЗбКНСЯ'+NewLine+
'ALLOW RESIZE=ЗбУгЗН ИКЫннС ЗбНМг'+NewLine+
'SHOW IMAGE=ЗЩеЗС ЗбХжСЙ'+NewLine+
'DRAG IMAGE=ЗУНИ ЗбХжСе'+NewLine+
'AS BITMAP=ЗЩеЗС Я BITMAP'+NewLine+
'SIZE %=НМг %'+NewLine+
'FIELDS=НЮжб'+NewLine+
'SOURCE=гХПС'+NewLine+
'SEPARATOR=ЭЗХб'+NewLine+
'NUMBER OF HEADER LINES=ЪПП ОШжШ ЗбСГУ'+NewLine+
'COMMA=ЭЗХбЙ'+NewLine+
'EDITING=КНСнС'+NewLine+
'TAB=Tab'+NewLine+
'SPACE=ЭСЗЫ'+NewLine+
'ROUND RECTANGLE=гУКШнб гПжС ЗбМжЗдИ'+NewLine+
'BOTTOM=ЗУЭб'+NewLine+
'RIGHT=нгнд'+NewLine+
'C PEN=ЗбЮбг C'+NewLine+
'R PEN=ЗбЮбг R'+NewLine+
'C LABELS=ЪджЗд C'+NewLine+
'R LABELS=ЪджЗд R'+NewLine+
'MULTIPLE BAR=ФСЗЖШ гКЪППЙ'+NewLine+
'MULTIPLE AREAS=гУЗНЗК гКЪППе'+NewLine+
'STACK GROUP=гМгжЪЙ гКСЗХЙ'+NewLine+
'BOTH=ЯбЗегЗ'+NewLine+
'BACK DIAGONAL=ЮШСм гЪЯжУ'+NewLine+
'B.DIAGONAL=ЮШСм гЪЯжУ'+NewLine+
'DIAG.CROSS=Cruz en Diagonal'+NewLine+
'WHISKER=Whisker'+NewLine+
'CROSS=Cruz'+NewLine+
'DIAGONAL CROSS=Cruz en Diagonal'+NewLine+
'LEFT RIGHT=ФгЗб нгнд'+NewLine+
'RIGHT LEFT=нгнд ФгЗб'+NewLine+
'FROM CENTER=гд ЗбжУШ'+NewLine+
'FROM TOP LEFT=гд ЗЪбм ЗбФгЗб'+NewLine+
'FROM BOTTOM LEFT=гд ЗУЭб ЗбФгЗб'+NewLine+
'SHOW WEEKDAYS=ЗЩеЗС ЗнЗг ЗбЗУИжЪ'+NewLine+
'SHOW MONTHS=ЗЩеЗС ЗбФежС'+NewLine+
'TRAILING DAYS=ЗнЗг ЗбгДОСЙ'+NewLine+
'SHOW TODAY=ЗЩеЗС Збнжг'+NewLine+
'TRAILING=гКРнб'+NewLine+
'LOWERED=гдОЭЦ'+NewLine+
'RAISED=гСЭЪ'+NewLine+
'HORIZ. OFFSET=Desplaz. ЗЭЮм'+NewLine+
'VERT. OFFSET=Desplaz. Vert.'+NewLine+
'INNER=ПЗОбм'+NewLine+
'LEN=Шжб'+NewLine+
'AT LABELS ONLY=Ъбм ЗбЪдЗжнд ЭЮШ'+NewLine+
'MAXIMUM=ЗбН ЗбЗЪбм'+NewLine+
'MINIMUM=ЗбНП ЗбЗПдм'+NewLine+
'CHANGE=ЫннС'+NewLine+
'LOGARITHMIC=бжЫЗСнКгм'+NewLine+
'LOG BASE=ЗУЗУ ЗббжЫЗСнКг'+NewLine+
'DESIRED INCREMENT=гЮПЗС ЗбТнЗПЙ'+NewLine+
'(INCREMENT)=(КТЗнПм)'+NewLine+
'MULTI-LINE=гКЪПП ЗбОШжШ'+NewLine+
'MULTI LINE=гКЪПП ЗбОШжШ'+NewLine+
'RESIZE CHART=КЫннС НМг. ЗбСУг ЗбИнЗдм'+NewLine+
'X AND PERCENT=X y ЗбдУИЙ'+NewLine+
'X AND VALUE=X y ЗбЮнгЙ'+NewLine+
'RIGHT PERCENT=ЗбдУИЙ нгнд'+NewLine+
'LEFT PERCENT=ЗбдУИЙ ФгЗб'+NewLine+
'LEFT VALUE=ЗбЮнгЙ ФгЗб'+NewLine+
'RIGHT VALUE=ЗбЮнгЙ нгнд'+NewLine+
'PLAIN=дуХ'+NewLine+
'LAST VALUES=ЗОС ЮнгЙ'+NewLine+
'SERIES VALUES=Юнг УбУбЙ'+NewLine+
'SERIES NAMES=ЗУг ЗбУбУбЙ'+NewLine+
'NEW=МПнП'+NewLine+
'EDIT=КНСнС'+NewLine+
'PANEL COLOR=бжд ЗбжНЙ'+NewLine+
'TOP BOTTOM=ЗЪбм ЗУЭб'+NewLine+
'BOTTOM TOP=ЗУЭб ЗЪбм'+NewLine+
'DEFAULT ALIGNMENT=гНЗРЗЙ ЗЭКСЗЦнЙ'+NewLine+
'EXPONENTIAL=e ЗбгСЭжЪЙ'+NewLine+
'LABELS FORMAT=КдУнЮ ЗбЪджЗд'+NewLine+
'MIN. SEPARATION %=ЗПдм ЭЗХб %'+NewLine+
'YEAR=УдЙ'+NewLine+
'MONTH=ФеС'+NewLine+
'WEEK=ЗУИжЪ'+NewLine+
'WEEKDAY=нжг ЗбЗУИжЪ'+NewLine+
'MARK=ЪбЗгЙ'+NewLine+
'ROUND FIRST=КЮСнИ ЗбЗжб'+NewLine+
'LABEL ON AXIS=ЪджЗд Ъбм гНжС'+NewLine+
'COUNT=ЪПП'+NewLine+
'POSITION %=гжЮЪ %'+NewLine+
'START %=ИПЗнЙ %'+NewLine+
'END %=деЗнЙ %'+NewLine+
'OTHER SIDE=ЗбМЗдИ ЗбЗОС'+NewLine+
'INTER-CHAR SPACING=ЗбЭСЗЫЗК Инд ЗбСУг ЗбИнЗдм'+NewLine+
'VERT. SPACING= ЗбЭСЗЫЗК ЗбСГУнЙ'+NewLine+
'POSITION OFFSET %=нбЭ %'+NewLine+
'GENERAL=ЪЗг'+NewLine+
'MANUAL=нПжм'+NewLine+
'PERSISTENT=Persistente'+NewLine+
'PANEL=бжНЙ'+NewLine+
'ALIAS=Alias'+NewLine+
'2D=2D'+NewLine+
'ADX=ADX'+NewLine+
'BOLLINGER=Bollinger'+NewLine+
'TEEOPENGL EDITOR=гНСС OpenGL'+NewLine+
'FONT 3D DEPTH=ЪгЮ  ИдШ &3D'+NewLine+
'NORMAL=ШИнЪм'+NewLine+
'TEEFONT EDITOR=гНСС Зб ИдШ'+NewLine+
'CLIP POINTS=Ocultar'+NewLine+
'CLIPPED=Oculta'+NewLine+
'3D %=3D %'+NewLine+
'QUANTIZE=Cuantifica'+NewLine+
'QUANTIZE 256=Cuantifica 256'+NewLine+
'DITHER=ОЭЦ'+NewLine+
'VERTICAL SMALL=СГУм ХЫнС'+NewLine+
'HORIZ. SMALL=ЗЭЮм ХЫнС'+NewLine+
'DIAG. SMALL=ЮШСм ХЫнС'+NewLine+
'BACK DIAG. SMALL=ЮШСм ХЫнС гЪЯжУ'+NewLine+
'DIAG. CROSS SMALL=Cruz Diagonal Peq.'+NewLine+
'MINIMUM PIXELS=Mнnimos pixels'+NewLine+
'ALLOW SCROLL=ЗбУгЗН  ИФСнШ ЗбКгСнС'+NewLine+
'SWAP=КИПнб'+NewLine+
'GRADIENT EDITOR=гНСС ЗбЗбжЗд ЗбгКПСМЙ'+NewLine+
'TEXT STYLE=дгШ ЗбдХ'+NewLine+
'DIVIDING LINES=ОШжШ гЮнгЙ'+NewLine+
'SYMBOLS=ЗбСгжТ'+NewLine+
'CHECK BOXES=ОЗдЙ ЗОКнЗС'+NewLine+
'FONT SERIES COLOR=бжд ИдШ ЗбУбУбЙ'+NewLine+
'legend STYLE=ЗУбжИ гЭКЗН ЗбСУг'+NewLine+
'POINTS PER PAGE=ЪПП ЗбдЮЗШ ббХЭНЙ'+NewLine+
'SCALE LAST PAGE=дУИЙ ЗОС ХЭНЙ'+NewLine+
'CURRENT PAGE Legend=гЭКЗН ЗбСУг ббХЭНЙ ЗбНЗбнЙ'+NewLine+
'BACKGROUND=ЗбОбЭнЙ'+NewLine+
'BACK IMAGE=ХжСЙ ЗбОбЭне'+NewLine+
'STRETCH=нгП'+NewLine+
'TILE=КМЗдИ'+NewLine+
'BORDERS=ЗШЗСЗК'+NewLine+
'CALCULATE EVERY=НУЗИ Яб'+NewLine+
'NUMBER OF POINTS=ЪПП ЗбдЮЗШ'+NewLine+
'RANGE OF VALUES=гПм Зб Юнг'+NewLine+
'FIRST=ЗбЗжб'+NewLine+
'LAST=ЗбЗОнС'+NewLine+
'ALL POINTS=Яб ЗбдЮЗШ'+NewLine+
'DATA SOURCE=гХПС ЗбИнЗдЗК'+NewLine+
'WALLS=НжЗЖШ'+NewLine+
'PAGING=КСКнИ ЗбХЭНЗК'+NewLine+
'CLONE=дУО'+NewLine+
'TITLES=ЪджЗд'+NewLine+
'TOOLS=ЗПжЗК'+NewLine+
'EXPORT=КХПнС'+NewLine+
'CHART=ЗбСУг ЗбИнЗдм'+NewLine+
'BACK=ЗбОбЭ'+NewLine+
'LEFT AND RIGHT=ФгЗб ж нгнд'+NewLine+
'SELECT A CHART STYLE=ЗОКЗС дгШ  ЗбСУг ЗбИнЗдм'+NewLine+
'SELECT A DATABASE TABLE=ЗОКЗСгбЭ жЗНП '+NewLine+
'TABLE=МПжб'+NewLine+
'SELECT THE DESIRED FIELDS TO CHART=ЗОКЗС НЮжб ЗбСУг'+NewLine+
'SELECT A TEXT LABELS FIELD=ЗОКЗС ЪдЗжнд ЗбНЮжб'+NewLine+
'CHOOSE THE DESIRED CHART TYPE=ЗОКЗС джЪ ЗбСУг ЗбИнЗдм'+NewLine+
'CHART PREVIEW=гЪндЙ ЗбСУг'+NewLine+
'SHOW legend=ЗЩеЗС гЭКЗН ЗбСУг'+NewLine+
'SHOW MARKS=ЗЩеЗС ЗбЪбЗгЗК'+NewLine+
'FINISH=ЗдеЗБ'+NewLine+
'RANDOM=ЪФжЗЖм'+NewLine+
'DRAW EVERY=СУг бЯб'+NewLine+
'ARROWS=ЗУег'+NewLine+
'ASCENDING=КХЗЪПм'+NewLine+
'DESCENDING=КдЗТбм'+NewLine+
'VERTICAL AXIS=гНжС СГУм'+NewLine+
'DATETIME=нжг\жЮК'+NewLine+
'TOP AND BOTTOM=ЗЪбм ж ЗПдм'+NewLine+
'HORIZONTAL AXIS=гНжС ЗЭЮм'+NewLine

{$IFDEF LCL}
;  TeeArabicLanguage.Text:=TeeArabicLanguage.Text
{$ENDIF}

+
'PERCENTS=дУИЙ'+NewLine+
'VALUES=ЗбЮнг'+NewLine+
'FORMATS=КдУнЮ'+NewLine+
'SHOW IN Legend=ЗЩеЗС Эм гЭКЗН ЗбСУг'+NewLine+
'SORT=СКИ'+NewLine+
'MARKS=ЪбЗгЗК'+NewLine+
'BEVEL INNER=Marco interior'+NewLine+
'BEVEL OUTER=Marco exterior'+NewLine+
'PANEL EDITOR=гНСС ЗбжНЙ'+NewLine+
'CONTINUOUS=гКХб'+NewLine+
'HORIZ. ALIGNMENT=гНЗРЗе ЗЭЮнЙ'+NewLine+
'EXPORT CHART=ХПнС ЗбСУг ЗбИнЗдм'+NewLine+
'BELOW %=ЗПдм гд a %'+NewLine+
'BELOW VALUE=ЗПдм гд ЮнгЙ'+NewLine+
'NEAREST POINT=ЗЮСИ дЮШЙ'+NewLine+
'DRAG MARKS=ЗУНИ ЗбЪбЗгЗК'+NewLine+
'TEECHART PRINT PREVIEW=гЪЗндЙ ШИЗЪе ЗбСУг'+NewLine+
'X VALUE=ЗбЮнгЙ X'+NewLine+
'X AND Y VALUES=ЗбЮнгЙ X жY'+NewLine+
'SHININESS=ЗббгЪЗд'+NewLine+
'ALL SERIES VISIBLE=Яб ЗбУбЗУб КЩеС'+NewLine+
'MARGIN=ежЗгФ'+NewLine+
'DIAGONAL=гНжСм'+NewLine+
'LEFT TOP=ФгЗб ЗЪбм'+NewLine+
'LEFT BOTTOM=ФгЗб ЗУЭб'+NewLine+
'RIGHT TOP=нгнд ЗЪбм'+NewLine+
'RIGHT BOTTOM=нгнд ЗУЭб'+NewLine+
'EXACT DATE TIME=ЗбКЗСнО ИЗбЦИШ'+NewLine+
'RECT. GRADIENT=КПСМ ЗбЗбжЗд'+NewLine+
'CROSS SMALL=Cruz pequeсa'+NewLine+
'AVG=гКжУШ'+NewLine+
'FUNCTION=ПЗбЙ'+NewLine+
'AUTO=КбЮЗЖнЗр'+NewLine+
'ONE MILLISECOND=ЗМТЗБ ЗбЛЗднЙ'+NewLine+
'ONE SECOND=ЛЗднЙ жЗНПЙ'+NewLine+
'FIVE SECONDS=ОгУ ЛжЗдм'+NewLine+
'TEN SECONDS=ЪФС ЛжЗдм'+NewLine+
'FIFTEEN SECONDS=ОгУЙ ЪФС ЛжЗдм'+NewLine+
'THIRTY SECONDS=ЛбЗЛнд ЛжЗдм'+NewLine+
'ONE MINUTE=ПЮнЮЙ жЗНПЙ'+NewLine+
'FIVE MINUTES=ОгУЙ ПЮЗЖЮ'+NewLine+
'TEN MINUTES=ЪФСЙ ПЮЗЖЮ'+NewLine+
'FIFTEEN MINUTES=ОгУЙ ЪФС ПЮЗЖЮ'+NewLine+
'THIRTY MINUTES=ЛбЗЛнд ПЮЗЖЮ'+NewLine+
'TWO HOURS=УЗЪКнд'+NewLine+
'SIX HOURS=УКЙ УЗЪЗК'+NewLine+
'TWELVE HOURS=ЗЛдм ЪФС УЗЪЗК'+NewLine+
'ONE DAY=жЗНП нжг'+NewLine+
'TWO DAYS=ЗЛднд ЗнЗг'+NewLine+
'THREE DAYS=ЛбЗЛЙ ЗнЗг'+NewLine+
'ONE WEEK=жЗНП ЗУИжЪ'+NewLine+
'HALF MONTH=дХЭ ФеС'+NewLine+
'ONE MONTH=жЗНП ФеС'+NewLine+
'TWO MONTHS=ЗЛднд ФежС'+NewLine+
'THREE MONTHS=ЛбЗЛЙ ФежС'+NewLine+
'FOUR MONTHS=ЗСИЪЙ ФежС'+NewLine+
'SIX MONTHS=УКЙ ФежС'+NewLine+
'IRREGULAR=ЫнС гдКЩг'+NewLine+
'CLICKABLE=ЮЗИб ббЩЫШ'+NewLine+
'ROUND=нЮСИ'+NewLine+
'FLAT=гУШН'+NewLine+
'PIE=ПЗЖСм'+NewLine+
'HORIZ. BAR=ФСнШм ЗЭЮм'+NewLine+
'BUBBLE=ЭЮЗЪм'+NewLine+
'SHAPE=ФЯб'+NewLine+
'POINT=дЮШЙ'+NewLine+
'FAST LINE=ОШ УСнЪ'+NewLine+
'CANDLE=ФгЪе'+NewLine+
'VOLUME=НМг'+NewLine+
'HORIZ LINE=ОШ ЗЭЮм'+NewLine+
'SURFACE=УШН'+NewLine+
'LEFT AXIS=гНжС ФгЗб'+NewLine+
'RIGHT AXIS=гНжС нгнд'+NewLine+
'TOP AXIS=гНжС ЗЪбм'+NewLine+
'BOTTOM AXIS=гНжС ЗПдм'+NewLine+
'CHANGE SERIES TITLE=КЫннС ЪджЗд УбУбЙ'+NewLine+
'NEW SERIES TITLE:= ЪджЗд МПнП:'+NewLine+
'DELETE %S ?=НРЭ %s ?'+NewLine+
'DESIRED %S INCREMENT=ЗбТнЗПЙ %s ЗбгШбжИЙ'+NewLine+
'INCORRECT VALUE. REASON: %S=ЮнгЙ ЫнС ХНнНЙ ИУИИ: %s'+NewLine+
'FillSampleValues NumValues must be > 0=ЗбЮнг ЗбгПОбЙ нМИ Зд КЯжд> 0.'+NewLine+
'VISIT OUR WEB SITE !=Юг ИТнЗСЙ гжЮЪдЗ  !'+NewLine+
'SHOW PAGE NUMBER=ЗЩеЗС СЮг ЗбХЭНЙ'+NewLine+
'PAGE NUMBER=СЮг ЗбХЭНЙa'+NewLine+
'PAGE %D OF %D=ХЭНЙ %d гд %d'+NewLine+
'TEECHART LANGUAGE SELECTOR=ЗОКЗС бЫЙ TeeChart'+NewLine+
'CHOOSE A LANGUAGE=ЗОКЗС бЫЙ'+NewLine+
'SELECT ALL=ЗОКЗС ЗбЯб'+NewLine+
'MOVE UP=НСЯЙ Збм ЗЪбм'+NewLine+
'MOVE DOWN=НСЯЙ ббЗУЭб'+NewLine;
  end;
end;

Procedure TeeSetArabic;
begin
  TeeCreateArabic;
  TeeLanguage:=TeeArabicLanguage;
  TeeArabicConstants;
  TeeLanguageHotKeyAtEnd:=False;
  TeeLanguageCanUpper:=True;
end;

initialization
finalization
  FreeAndNil(TeeArabicLanguage);
end.
