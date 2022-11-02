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
  TeeMsg_LegendFirstValue   :='«·ﬁÌ„… «·«Ê·Ï ·Ê”Ì·… «Ì÷«Õ  ÌÃ» «‰  ﬂÊ‰> 0';
  TeeMsg_LegendColorWidth   :='⁄—÷ «··Ê‰ ·Ê”Ì·… «Ì÷«Õ ÌÃ» «‰ ÌﬂÊ‰ > 0%';
  TeeMsg_SeriesSetDataSource:='·«ÌÊÃœ —”„… ·„—«Ã⁄… „’œ— «·»Ì«‰« ';
  TeeMsg_SeriesInvDataSource:='€Ì— „Õœœ… „’œ— «·»Ì«‰« : %s';
  TeeMsg_AxisLogDateTime    :='„ÕÊ—«· «—ÌŒ ÌÃ» «·« ÌﬂÊ‰ ·Ê€«—Ì „Ï';
  TeeMsg_AxisLogNotPositive :='«·Õœ «·«⁄·Ï Ê «·«œ‰Ï ··„ÕÊ— «··Ê€«—Ì „Ï ÌÃ» «‰ ÌﬂÊ‰ >= 0';
  TeeMsg_AxisLabelSep       :='›Ê«’· ⁄‰«ÊÌ‰ % ÌÃ» «‰ ÌﬂÊ‰ 0';
  TeeMsg_AxisIncrementNeg   :='«·“Ì«œ… ›Ï «·„ÕÊ— ÌÃ» «‰ ÌﬂÊ‰ >= 0';
  TeeMsg_AxisMinMax         :='«·Õœ «·«œ‰Ï ··„ÕÊ— ÌÃ» «‰ ÌﬂÊ‰ <= «·Õœ «·«⁄·Ï';
  TeeMsg_AxisMaxMin         :='«·Õœ «·«œ‰Ï ··„ÕÊ— ÌÃ» «‰ ÌﬂÊ‰ <= «·Õœ «·«⁄·Ï';
  TeeMsg_AxisLogBase        :='„ÕÊ— «”«” «··Ê€«—Ì „  ÌÃ» «‰ ÌﬂÊ‰ >= 2';
  TeeMsg_MaxPointsPerPage   :='«·Õœ «·«⁄·Ï ··‰ﬁ«ÿ »«·’›Õ…  ÌÃ» «‰ ÌﬂÊ‰ >= 0';
  TeeMsg_CircularSeries     :='  €Ì— „”„ÊÕ »«·”·«”· «·„— »ÿ… «·„⁄«œ „—Ã⁄Ì Â« ';

  TeeMsg_DefaultPercentOf   :='%s of %s';
  TeeMsg_DefaultPercentOf2  :='%s'+NewLine+'of %s';
  TeeMsg_DefPercentFormat   :='##0.## %';
  TeeMsg_DefValueFormat     :='#,##0.###';
  TeeMsg_DefLogValueFormat  :='#.0 "x10" E+0';
  TeeMsg_AxisTitle          :='⁄‰Ê«‰ «·„ÕÊ— ';
  TeeMsg_AxisLabels         :='«”„«¡ «·„ÕÊ— ';
  TeeMsg_RefreshInterval    :='Refresh Interval must be between 0 and 60';
  TeeMsg_SeriesParentNoSelf :='Series.ParentChart is not myself!';
  TeeMsg_GalleryLine        :='Œÿ';
  TeeMsg_GalleryPoint       :='‰ﬁÿ…';
  TeeMsg_GalleryArea        :='„”«Õ…';
  TeeMsg_GalleryBar         :='‘—ÌÿÏ';
  TeeMsg_GalleryHorizBar    :='«›ﬁÏ ‘—ÌÿÏ';
  TeeMsg_Stack              :='«·Ê«‰ „ —«’›Â';
  TeeMsg_GalleryPie         :='œ«∆—Ï';
  TeeMsg_GalleryCircled     :='œ«∆—Ï';
  TeeMsg_GalleryFastLine    :='Œÿ ”—Ì⁄';
  TeeMsg_GalleryHorizLine   :='Œÿ «›ﬁÏ';

  TeeMsg_PieSample1         :='”Ì«—« ';
  TeeMsg_PieSample2         :='ÂÊ« ›';
  TeeMsg_PieSample3         :='Ãœ«Ê·';
  TeeMsg_PieSample4         :='‘«‘« ';
  TeeMsg_PieSample5         :='„’«»ÌÕ';
  TeeMsg_PieSample6         :='·ÊÕ«  „›« ÌÕ';
  TeeMsg_PieSample7         :='œ—«Ã« ';
  TeeMsg_PieSample8         :='ﬂ—«”Ï';

  TeeMsg_GalleryLogoFont    :='Courier New';
  TeeMsg_Editing            :=' Õ—Ì— %s';

  TeeMsg_GalleryStandard    :='ﬁÌ«”Ï';
  TeeMsg_GalleryExtended    :='„Õ”‰';
  TeeMsg_GalleryFunctions   :='œ«·…';

  TeeMsg_EditChart          :=' &Õ—Ì— «·—”„ «·»Ì«‰Ï...';
  TeeMsg_PrintPreview       :='&⁄—÷ «·ÿ»«⁄…...';
  TeeMsg_ExportChart        :=' ’œÌ— «·—”„ «·»Ì«‰Ï...';
  TeeMsg_CustomAxes         :='„Õ«Ê— „Œ’’… ..';

  TeeMsg_InvalidEditorClass :='%s: Invalid Editor Class: %s';
  TeeMsg_MissingEditorClass :='%s: has no Editor Dialog';

  TeeMsg_GalleryArrow       :='”Â„';

  TeeMsg_ExpFinish          :='&«‰Â«¡';
  TeeMsg_ExpNext            :='&«· «·Ï >';

  TeeMsg_GalleryGantt       :='—”„… Ã«‰ ';

  TeeMsg_GanttSample1       :=' ’„Ì„';
  TeeMsg_GanttSample2       :='Prototyping';
  TeeMsg_GanttSample3       :=' ÿÊÌ—';
  TeeMsg_GanttSample4       :='„»Ì⁄« ';
  TeeMsg_GanttSample5       :=' ”ÊÌﬁ';
  TeeMsg_GanttSample6       :=' Ã—»…';
  TeeMsg_GanttSample7       :='’‰«⁄Ï';
  TeeMsg_GanttSample8       :='Debugging';
  TeeMsg_GanttSample9       :='‰”Œ… ÃœÌœ…';
  TeeMsg_GanttSample10      :='»‰Êﬂ';

  TeeMsg_ChangeSeriesTitle  :=' €ÌÌ—  ⁄‰Ê«‰ „”·”· ';
  TeeMsg_NewSeriesTitle     :='⁄‰Ê«‰ „”·”· ÃœÌœ :';
  TeeMsg_DateTime           :='«· «—ÌŒ';
  TeeMsg_TopAxis            :='„ÕÊ— «⁄·Ï ';
  TeeMsg_BottomAxis         :='„ÕÊ— «”›· ';
  TeeMsg_LeftAxis           :='„ÕÊ— ‘„«· ';
  TeeMsg_RightAxis          :='„ÕÊ— Ì„Ì‰ ';

  TeeMsg_SureToDelete       :='Õ–› %s ?';
  TeeMsg_DateTimeFormat     :='‘ﬂ· «· «—ÌŒ:';
  TeeMsg_Default            :='«› —«÷Ï';
  TeeMsg_ValuesFormat       :=' ‰”Ìﬁ «·«—ﬁ«„:';
  TeeMsg_Maximum            :='«·⁄Ÿ„Ï';
  TeeMsg_Minimum            :='«·’€—Ï';
  TeeMsg_DesiredIncrement   :='«·„ÿ·Ê»… %s «·“Ì«œ… ';

  TeeMsg_IncorrectMaxMinValue:='«·ﬁÌ„… €Ì— ’ÕÌÕ… .»”»»: %s';
  TeeMsg_EnterDateTime      :='«œŒ· [⁄œœ «·«Ì«„] '+TeeMsg_HHNNSS;

  TeeMsg_SureToApply        :='‰›– «· ⁄œÌ·«  ?';
  TeeMsg_SelectedSeries     :='(«Œ «— «·”·”·Â)';
  TeeMsg_RefreshData        :='&Refresh Data';

  TeeMsg_DefaultFontSize    :={$IFDEF LINUX}'10'{$ELSE}'8'{$ENDIF};
  TeeMsg_FunctionAdd        :='«÷«›Â';
  TeeMsg_FunctionSubtract   :='ÿ—Õ';
  TeeMsg_FunctionMultiply   :='÷—»';
  TeeMsg_FunctionDivide     :='ﬁ”„…';
  TeeMsg_FunctionHigh       :='«·«⁄·Ï';
  TeeMsg_FunctionLow        :='«·«œ‰Ï';
  TeeMsg_FunctionAverage    :='«·„ Ê”ÿ';

  TeeMsg_GalleryShape       :='«‘ﬂ«·';
  TeeMsg_GalleryBubble      :='›ﬁ«⁄Ï';
  TeeMsg_FunctionNone       :='‰”Œ';

  TeeMsg_None               :='(›«—€)';

  TeeMsg_PrivateDeclarations:='{ Private declarations }';
  TeeMsg_PublicDeclarations :='{ Public declarations }';
  TeeMsg_DefaultFontName    :=TeeMsg_DefaultEngFontName;

  TeeMsg_CheckPointerSize   :='·«»œ «‰ ÌﬂÊ‰ «ﬂ»— „‰Pointer ÕÃ„  zero';
  TeeMsg_About              :='ÕÊ&· TeeChart...';

  tcAdditional              :='«÷«›Ï';
  tcDControls               :='Data Controls';
  tcQReport                 :='QReport';

  TeeMsg_DataSet            :='Dataset';
  TeeMsg_AskDataSet         :='&Dataset:';

  TeeMsg_SingleRecord       :='”Ã· Ê«Õœ';
  TeeMsg_AskDataSource      :='&DataSource:';

  TeeMsg_Summary            :='Summary';

  TeeMsg_FunctionPeriod     :='œ«·… › —… ·«»œ «‰  ﬂÊ‰  >= 0';

  TeeMsg_WizardTab          :='Business';
  TeeMsg_TeeChartWizard     :='TeeChart „”«⁄œ';

  TeeMsg_ClearImage         :='Õ–›';
  TeeMsg_BrowseImage        :='«” ⁄—«&÷...';

  TeeMsg_WizardSureToClose  :='”Ê› Ì „ «€·«ﬁ TeeChart Wizard ?';
  TeeMsg_FieldNotFound      :='«·Õﬁ·  %s €Ì— „ÊÃÊœ ';

  TeeMsg_DepthAxis          :='„ÕÊ— «·⁄„ﬁ ';
  TeeMsg_PieOther           :='«Œ—Ì';
  TeeMsg_ShapeGallery1      :='abc';
  TeeMsg_ShapeGallery2      :='123';
  TeeMsg_ValuesX            :='X';
  TeeMsg_ValuesY            :='Y';
  TeeMsg_ValuesPie          :='œ«∆—Ï';
  TeeMsg_ValuesBar          :='‘—ÌÿÏ';
  TeeMsg_ValuesAngle        :='«·“«ÊÌÂ';
  TeeMsg_ValuesGanttStart   :='«·»œ«Ì…';
  TeeMsg_ValuesGanttEnd     :='«·‰Â«Ì…';
  TeeMsg_ValuesGanttNextTask:='«·„Â„… «· «·Ì…';
  TeeMsg_ValuesBubbleRadius :='«·ﬁÿ—';
  TeeMsg_ValuesArrowEndX    :='‰Â«Ì… X';
  TeeMsg_ValuesArrowEndY    :='‰Â«Ì… Y';
  TeeMsg_Legend             :='„› «Õ «·—”„';
  TeeMsg_Title              :='⁄‰Ê«‰';
  TeeMsg_Foot               :=' –ÌÌ· ';
  TeeMsg_Period             :='› —…';
  TeeMsg_PeriodRange        :='› —… „œÏ';
  TeeMsg_CalcPeriod         :='«Õ”»  %s  ﬂ· :';
  TeeMsg_SmallDotsPen       :='Small Dots';

  TeeMsg_InvalidTeeFile     :='Invalid «·—”„ «·»Ì«‰Ï in *.'+TeeMsg_TeeExtension+' file';
  TeeMsg_WrongTeeFileFormat :='Wrong *.'+TeeMsg_TeeExtension+' file format';
  TeeMsg_EmptyTeeFile       :='Empty *.'+TeeMsg_TeeExtension+' file';

  TeeMsg_ChartAxesCategoryName   := '„ÕÊ— «·—”„';
  TeeMsg_ChartAxesCategoryDesc   := '«·—”„ «·»Ì«‰Ï Axes properties and events';
  TeeMsg_ChartWallsCategoryName  := '«·—”„ «·»Ì«‰Ï Walls';
  TeeMsg_ChartWallsCategoryDesc  := '«·—”„ «·»Ì«‰Ï Walls properties and events';
  TeeMsg_ChartTitlesCategoryName := '⁄‰«ÊÌ‰ «·—”„';
  TeeMsg_ChartTitlesCategoryDesc := '«·—”„ «·»Ì«‰Ï Titles properties and events';
  TeeMsg_Chart3DCategoryName     := '«·—”„ «·»Ì«‰Ï 3D';
  TeeMsg_Chart3DCategoryDesc     := '«·—”„ «·»Ì«‰Ï 3D properties and events';

  TeeMsg_CustomAxesEditor       :='„Œ’’… ';
  TeeMsg_Series                 :='”·”·…';
  TeeMsg_SeriesList             :='”·”·…...';

  TeeMsg_PageOfPages            :='«·’›Õ… —ﬁ„ %d „‰ %d';
  TeeMsg_FileSize               :='%d bytes';

  TeeMsg_First  :='«·«Ê·';
  TeeMsg_Prior  :='«·”«»ﬁ';
  TeeMsg_Next   :='«· «·Ï';
  TeeMsg_Last   :='«·«ŒÌ—';
  TeeMsg_Insert :='«÷«›Â';
  TeeMsg_Delete :='Õ–›';
  TeeMsg_Edit   :=' Õ—Ì—';
  TeeMsg_Post   :='Õ›Ÿ';
  TeeMsg_Cancel :='«·€«¡';

  TeeMsg_All    :='(«·ﬂ·)';
  TeeMsg_Index  :='Index';
  TeeMsg_Text   :='Text';

  TeeMsg_AsBMP        :='as &Bitmap';
  TeeMsg_BMPFilter    :='Bitmaps (*.bmp)|*.bmp';
  TeeMsg_AsEMF        :='as &Metafile';
  TeeMsg_EMFFilter    :='Enhanced Metafiles (*.emf)|*.emf|Metafiles (*.wmf)|*.wmf';
  TeeMsg_ExportPanelNotSet := '·ÊÕ… property is not set in Export  ’„Ì„';

  TeeMsg_Normal    :='ÿ»Ì⁄Ï';
  TeeMsg_NoBorder  :='·« «ÿ«—';
  TeeMsg_Dotted    :='„‰ﬁÿ';
  TeeMsg_Colors    :='«·Ê«‰';
  TeeMsg_Filled    :='„„·Ê¡';
  TeeMsg_Marks     :='⁄·«„« ';
  TeeMsg_Stairs    :='Stairs';
  TeeMsg_Points    :='‰ﬁ«ÿ';
  TeeMsg_Height    :='«— ›«⁄';
  TeeMsg_Hollow    :='„›—€';
  TeeMsg_Point2D   :='‰ﬁÿ… 2D';
  TeeMsg_Triangle  :='„À·À';
  TeeMsg_Star      :='‰Ã„…';
  TeeMsg_Circle    :='œ«∆—…';
  TeeMsg_DownTri   :='Down Tri.';
  TeeMsg_Cross     :='Cross';
  TeeMsg_Diamond   :='Diamond';
  TeeMsg_NoLines   :='»œÊ‰ ŒÿÊÿ';
  TeeMsg_Stack100  :='„ —«’›Â 100%';
  TeeMsg_Pyramid   :='Â—„Ï';
  TeeMsg_Ellipse   :='Ellipse';
  TeeMsg_InvPyramid:='Â—„ „ﬁ·Ê»';
  TeeMsg_Sides     :='ÃÊ«‰»';
  TeeMsg_SideAll   :='ÃÊ«‰» ··ﬂ·';
  TeeMsg_Patterns  :='‰ﬁÊ‘';
  TeeMsg_Exploded  :='„‰ ‘—';
  TeeMsg_Shadow    :='Ÿ·';
  TeeMsg_SemiPie   :='‘»… œ«∆—Ï';
  TeeMsg_Rectangle :='„” ÿÌ·';
  TeeMsg_VertLine  :='Œÿ —√”Ì';
  TeeMsg_HorizLine :='Œÿ «›ﬁÏ';
  TeeMsg_Line      :='Œÿ';
  TeeMsg_Cube      :='„ﬂ⁄»';
  TeeMsg_DiagCross :='Diag.Cross';

  TeeMsg_CanNotFindTempPath    :='·« «” ÿÌ⁄ find Temp folder';
  TeeMsg_CanNotCreateTempChart :='·« «” ÿÌ⁄ create Temp file';
  TeeMsg_CanNotEmailChart      :='·« «” ÿÌ⁄ email TeeChart. Mapi Œÿ√: %d';

  TeeMsg_SeriesDelete :='Series Delete: ValueIndex %d out of bounds (0 to %d).';

  TeeMsg_AsJPEG        :='as &JPEG';
  TeeMsg_JPEGFilter    :='JPEG files (*.jpg)|*.jpg';
  TeeMsg_AsGIF         :='as &GIF';
  TeeMsg_GIFFilter     :='GIF files (*.gif)|*.gif';
  TeeMsg_AsPNG         :='as &PNG';
  TeeMsg_PNGFilter     :='PNG files (*.png)|*.png';
  TeeMsg_AsPCX         :='as PC&X';
  TeeMsg_PCXFilter     :='PCX files (*.pcx)|*.pcx';

  TeeMsg_AskLanguage  :='«··&€…...';

  { TeeProCo }
  TeeMsg_GalleryPolar       :='Polar';
  TeeMsg_GalleryCandle      :='‘„⁄…';
  TeeMsg_GalleryVolume      :='Volume';
  TeeMsg_GallerySurface     :='”ÿÕÏ';
  TeeMsg_GalleryContour     :='Contour';
  TeeMsg_GalleryBezier      :='Bezier';
  TeeMsg_GalleryPoint3D     :='‰ﬁÿ… 3D';
  TeeMsg_GalleryRadar       :='‰”ÌÃÏ';
  TeeMsg_GalleryDonut       :='Donut';
  TeeMsg_GalleryCursor      :='Cursor';
  TeeMsg_GalleryBar3D       :='‘—ÌÿÏ 3D';
  TeeMsg_GalleryBigCandle   :='Big Candle';
  TeeMsg_GalleryLinePoint   :='Œÿ ‰ﬁÿ…';
  TeeMsg_GalleryHistogram   :='ŒÿÏ „ Ã«‰”';
  TeeMsg_GalleryWaterFall   :='‘·«·« ';
  TeeMsg_GalleryWindRose    :='Wind Rose';
  TeeMsg_GalleryClock       :='”«⁄Â';
  TeeMsg_GalleryColorGrid   :='‘»ﬂ… «·Ê«‰';
  TeeMsg_GalleryBoxPlot     :='BoxPlot';
  TeeMsg_GalleryHorizBoxPlot:='Horiz.BoxPlot';
  TeeMsg_GalleryBarJoin     :='‘—ÌÿÏ „ Õœ';
  TeeMsg_GallerySmith       :='Smith';
  TeeMsg_GalleryPyramid     :='Â—„';
  TeeMsg_GalleryMap         :='Œ—Ìÿ…';

  TeeMsg_PolyDegreeRange    :='œ—Ã… „ ⁄œœ «·ÕœÊœ ÌÃ» «‰ ÌﬂÊ‰ »Ì‰ 1 Ê 20';
  TeeMsg_AnswerVectorIndex   :='Answer Vector index must be between 1 and %d';
  TeeMsg_FittingError        :='Cannot process fitting';
  TeeMsg_PeriodRange         :='› —… ÌÃ» «‰ ÌﬂÊ‰ >= 0';
  TeeMsg_ExpAverageWeight    :='ExpAverage Weight must be between 0 and 1';
  TeeMsg_GalleryErrorBar     :='Œÿ√ ‘—ÌÿÏ';
  TeeMsg_GalleryError        :='Œÿ√';
  TeeMsg_GalleryHighLow      :='⁄«·Ï-„‰Œ›÷';
  TeeMsg_FunctionMomentum    :='ﬂ„Ì… «· Õ—ﬂ';
  TeeMsg_FunctionMomentumDiv :='ﬂ„Ì… «· Õ—ﬂ ﬁ”„';
  TeeMsg_FunctionExpAverage  :='Exp. Average';
  TeeMsg_FunctionMovingAverage:='«·„ Ê”ÿ «·„ Õ—ﬂ';
  TeeMsg_FunctionExpMovAve   :='Exp.Mov.Avrg.';
  TeeMsg_FunctionRSI         :='R.S.I.';
  TeeMsg_FunctionCurveFitting:='Curve Fitting';
  TeeMsg_FunctionTrend       :='Trend';
  TeeMsg_FunctionExpTrend    :='Exp.Trend';
  TeeMsg_FunctionLogTrend    :='Log.Trend';
  TeeMsg_FunctionCumulative  :=' —«ﬂ„Ï';
  TeeMsg_FunctionStdDeviation:='«·«‰Õ—«› «·„⁄Ì«—Ï';
  TeeMsg_FunctionBollinger   :='Bollinger';
  TeeMsg_FunctionRMS         :='Root Mean Sq.';
  TeeMsg_FunctionMACD        :='MACD';
  TeeMsg_FunctionStochastic  :='Stochastic';
  TeeMsg_FunctionADX         :='ADX';

  TeeMsg_FunctionCount       :='⁄œœ';
  TeeMsg_LoadChart           :='› Õ TeeChart...';
  TeeMsg_SaveChart           :='Õ›Ÿ TeeChart...';
  TeeMsg_TeeFiles            :='TeeChart Pro „·›« ';

  TeeMsg_GallerySamples      :='«Œ—';
  TeeMsg_GalleryStats        :='Stats';

  TeeMsg_CannotFindEditor    :='·« «” ÿÌ⁄ «ÌÃ«œ „Õ—— «·”·«”·: %s';


  TeeMsg_CannotLoadChartFromURL:='Œÿ√ code: %d  Õ„Ì· «·—”„ «·»Ì«‰Ï from URL: %s';
  TeeMsg_CannotLoadSeriesDataFromURL:='Œÿ√ code: %d  Õ„Ì· »Ì«‰«  «·”·”·… „‰ URL: %s';

  TeeMsg_Test                :=' Ã—»…...';

  TeeMsg_ValuesDate          :=' «—ÌŒ';
  TeeMsg_ValuesOpen          :='› Õ';
  TeeMsg_ValuesHigh          :='⁄«·Ï';
  TeeMsg_ValuesLow           :='„‰Œ›÷';
  TeeMsg_ValuesClose         :='«€·«ﬁ';
  TeeMsg_ValuesOffset        :='Offset';
  TeeMsg_ValuesStdError      :='Œÿ√ ﬁÌ«”Ï';

  TeeMsg_Grid3D              :='«·‘»ﬂ… 3D';

  TeeMsg_LowBezierPoints     :='Number of Bezier points should be > 1';

  { TeeCommander component... }

  TeeCommanMsg_Normal   :='ÿ»Ì⁄Ï';
  TeeCommanMsg_Edit     :=' Õ—Ì—';
  TeeCommanMsg_Print    :='ÿ»«⁄Â';
  TeeCommanMsg_Copy     :='‰”Œ';
  TeeCommanMsg_Save     :='Õ›Ÿ';
  TeeCommanMsg_3D       :='3D';

  TeeCommanMsg_Rotating :=' œÊÌ—: %d∞ Elevation: %d∞';
  TeeCommanMsg_Rotate   :='œÊ—';

  TeeCommanMsg_Moving   :='Horiz.Offset: %d Vert.Offset: %d';
  TeeCommanMsg_Move     :='Õ—ﬂ';

  TeeCommanMsg_Zooming  :='«·ﬁÌ«”: %d %%';
  TeeCommanMsg_Zoom     :='«·ﬁÌ«”';

  TeeCommanMsg_Depthing :='3D: %d %%';
  TeeCommanMsg_Depth    :='⁄„ﬁ';

  TeeCommanMsg_Chart    :='«·—”„ «·»Ì«‰Ï';
  TeeCommanMsg_Panel    :='·ÊÕ…';

  TeeCommanMsg_RotateLabel:='«”Õ» %s · œÊ—';
  TeeCommanMsg_MoveLabel  :='«”Õ» %s ··Õ—ﬂ…';
  TeeCommanMsg_ZoomLabel  :='«”Õ» %s · €ÌÌ— «·„ﬁÌ«”';
  TeeCommanMsg_DepthLabel :='«”Õ» %s · €ÌÌ— «·ÕÃ„  3D';

  TeeCommanMsg_NormalLabel:='«”Õ» Left button to Zoom, Right button to Scroll';
  TeeCommanMsg_NormalPieLabel:='«”Õ» a œ«∆—Ï Slice to Explode it';

  TeeCommanMsg_PieExploding :='Slice: %d Exploded: %d %%';

  TeeMsg_TriSurfaceLess        :='⁄œœ «·‰ﬁ«ÿ ÌÃ» «‰  ÌﬂÊ‰  >= 4';
  TeeMsg_TriSurfaceAllColinear :='All colinear data points';
  TeeMsg_TriSurfaceSimilar     :='Similar points - cannot execute';
  TeeMsg_GalleryTriSurface     :='„À·À „”ÿÕ';

  TeeMsg_AllSeries :='ﬂ· «·”·«”·';
  TeeMsg_Edit      :=' Õ—Ì—';

  TeeMsg_GalleryFinancial    :='„«·Ï';

  TeeMsg_CursorTool    :='Cursor';
  TeeMsg_DragMarksTool :='«”Õ» ⁄·«„« ';
  TeeMsg_AxisArrowTool :='„ÕÊ— «·«”Â„';
  TeeMsg_DrawLineTool  :='—”„ Œÿ';
  TeeMsg_NearestTool   :='«ﬁ—»  ‰ﬁÿ…';
  TeeMsg_ColorBandTool :='·Ê‰ «··ÊÕ…';
  TeeMsg_ColorLineTool :='·Ê‰ «·Œÿ';
  TeeMsg_RotateTool    :='ÌœÊ—';
  TeeMsg_ImageTool     :='’Ê—…';
  TeeMsg_MarksTipTool  :='Mark Tips';

  TeeMsg_CantDeleteAncestor  :='·« «” ÿÌ⁄ delete ancestor';

  TeeMsg_Load             :=' Õ„Ì·...';
  TeeMsg_NoSeriesSelected :='·« ÌÊÃœ ”·«”· „Œ «—…';

  { TeeChart Actions }
  TeeMsg_CategoryChartActions  :='—”„ »Ì«‰Ï';
  TeeMsg_CategorySeriesActions :='”·«”· «·—”„ «·»Ì«‰Ï';

  TeeMsg_Action3D               := '&À·«ÀÏ «·«»⁄«œ';
  TeeMsg_Action3DHint           := '«· ÕÊÌ· »Ì‰ 2D / 3D';
  TeeMsg_ActionSeriesActive     := '&‰‘ÿ';
  TeeMsg_ActionSeriesActiveHint := '«ŸÂ«—\«Œ›«¡ «·”·”·…';
  TeeMsg_ActionEditHint         := ' Õ—Ì— «·—”„ «·»Ì«‰Ï';
  TeeMsg_ActionEdit             := '& Õ—Ì—...';
  TeeMsg_ActionCopyHint         := '‰”Œ';
  TeeMsg_ActionCopy             := '&‰”Œ';
  TeeMsg_ActionPrintHint        := '⁄—÷ «·ÿ»«⁄… «·—”„ «·»Ì«‰Ï';
  TeeMsg_ActionPrint            := '&ÿ»«⁄Â...';
  TeeMsg_ActionAxesHint         := '«ŸÂ«—\«Œ›«¡ «·„ÕÊ—';
  TeeMsg_ActionAxes             := '&„ÕÊ—';
  TeeMsg_ActionGridsHint        := '«ŸÂ«—\«Œ›«¡ «·‘»ﬂ…';
  TeeMsg_ActionGrids            := '&«·‘»ﬂ…';
  TeeMsg_ActionLegendHint       := '«ŸÂ«—\«Œ›«¡  „› «Õ «·—”„';
  TeeMsg_ActionLegend           := '&„› «Õ «·—”„';
  TeeMsg_ActionSeriesEditHint   := ' Õ—Ì— «·”·”·…';
  TeeMsg_ActionSeriesMarksHint  := '«ŸÂ«—\«Œ›«¡  ⁄·«„«  «·”·”·…';
  TeeMsg_ActionSeriesMarks      := '&⁄·«„« ';
  TeeMsg_ActionSaveHint         := 'Õ›Ÿ «·—”„ «·»Ì«‰Ï';
  TeeMsg_ActionSave             := '&Õ›Ÿ...';

  TeeMsg_CandleBar              := '‘—ÌÿÏ';
  TeeMsg_CandleNoOpen           := 'No Open';
  TeeMsg_CandleNoClose          := 'No Close';
  TeeMsg_NoLines                := 'No Lines';
  TeeMsg_NoHigh                 := 'No High';
  TeeMsg_NoLow                  := 'No Low';
  TeeMsg_ColorRange             := '·Ê‰ „œÏ';
  TeeMsg_WireFrame              := 'Wireframe';
  TeeMsg_DotFrame               := 'Dot Frame';
  TeeMsg_Positions              := '„Ê«ﬁ⁄';
  TeeMsg_NoGrid                 := '»·« ‘»ﬂ…';
  TeeMsg_NoPoint                := '»·« ‰ﬁÿ…';
  TeeMsg_NoLine                 := '»·« Œÿ';
  TeeMsg_Labels                 := '⁄‰«ÊÌ‰';
  TeeMsg_NoCircle               := '»·« œ«∆—…';
  TeeMsg_Lines                  := 'ŒÿÊÿ';
  TeeMsg_Border                 := '«ÿ«—';

  TeeMsg_SmithResistance      := '„ﬁ«Ê„…';
  TeeMsg_SmithReactance       := 'Reactance';

  TeeMsg_Column               := '⁄„Êœ';

  TeeMsg_Separator            := '›«’·';
  TeeMsg_FunnelSegment        := 'ﬁÿ«⁄ ';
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

  TeeMsg_Origin               := '«·«’·';
  TeeMsg_Transparency         := '‘›«›';
  //TeeMsg_InvertedScroll       := ' „—Ì— „⁄ﬂÊ”';
  TeeMsg_Box                  := '’‰œÊﬁ';
  TeeMsg_ExtrOut              := 'ExtrOut';
  TeeMsg_MildOut              := 'MildOut';
  TeeMsg_PageNumber           := '—ﬁ„ «·’›Õ…';
end;

Procedure TeeCreateArabic;
begin
  if not Assigned(TeeArabicLanguage) then
  begin
    TeeArabicLanguage:=TLanguageStrings.Create;
    TeeArabicLanguage.Text:=

'LABELS=«·⁄‰«ÊÌ‰'+NewLine+
'DATASET=ﬁ«⁄œ… «·»Ì«‰« '+NewLine+
'ALL RIGHTS RESERVED.=Ã„Ì⁄ «·ÕﬁÊﬁ „Õ›ÊŸ….'+NewLine+
'APPLY=‰›–'+NewLine+
'CLOSE=«€·«ﬁ'+NewLine+
'OK=„Ê«›ﬁ'+NewLine+
'OPTIONS=«Œ Ì«—« '+NewLine+
'FORMAT= ‰”Ìﬁ'+NewLine+
'TEXT=‰Û’'+NewLine+
'GRADIENT= œ—Ã «·«·Ê«‰'+NewLine+
'SHADOW=Ÿ·'+NewLine+
'POSITION=„Êﬁ⁄'+NewLine+
'LEFT=‘„«·'+NewLine+
'TOP=«⁄·Ï'+NewLine+
'CUSTOM=„Œ’’…'+NewLine+
'PEN=«·ﬁ·„'+NewLine+
'PATTERN=‰ﬁ‘'+NewLine+
'SIZE=ÕÃ„'+NewLine+
'BEVEL=Marco'+NewLine+
'INVERTED=„⁄ﬂÊ”'+NewLine+
'BORDER=«ÿ«—'+NewLine+
'ORIGIN=«·«’·'+NewLine+
'USE ORIGIN=«” Œœ«„ «·«’·'+NewLine+
'AREA LINES=Œÿ „”«Õ…'+NewLine+
'AREA=„”«Õ…'+NewLine+
'COLOR=«··Ê‰'+NewLine+
'SERIES=”·”·„'+NewLine+
'SUM=„Ã„Ê⁄'+NewLine+
'DAY=«·ÌÊ„'+NewLine+
'QUARTER=—»⁄ ”‰…'+NewLine+
'(MAX)=(«·⁄Ÿ„Ï)'+NewLine+
'(MIN)=(«·’€—Ï)'+NewLine+
'VISIBLE=Ÿ«Â—'+NewLine+
'CURSOR=Cursor'+NewLine+
'GLOBAL=⁄«„'+NewLine+
'X=X'+NewLine+
'Y=Y'+NewLine+
'Z=Z'+NewLine+
'3D=3D'+NewLine+
'HORIZ. LINE=Œÿ «›ﬁÏ'+NewLine+
'LABEL AND PERCENT=⁄‰Ê«‰ y «·‰”»…'+NewLine+
'LABEL AND VALUE=⁄‰Ê«‰ y «·ﬁÌ„…'+NewLine+
'LABEL AND PERCENT TOTAL=⁄‰Ê«‰ y «·‰”»… «·«Ã„«·Ì…'+NewLine+
'PERCENT TOTAL=«Ã„«·Ï «·‰”»…'+NewLine+
'MSEC.=«Œ—Ï'+NewLine+
'SUBTRACT=ÿ—Õ'+NewLine+
'MULTIPLY=÷—»'+NewLine+
'DIVIDE=ﬁ”„…'+NewLine+
'STAIRS=”·„Ï'+NewLine+
'MOMENTUM=ﬂ„Ì… «· Õ—ﬂ'+NewLine+
'AVERAGE=«·„ Ê”ÿ'+NewLine+
'XML=XML'+NewLine+
'HTML TABLE=ÃœÊ· HTML'+NewLine+
'EXCEL=Excel'+NewLine+
'NONE=›«—€'+NewLine+
'(NONE)= ›«—€'+NewLine+
'WIDTH=«·⁄—÷'+NewLine+
'HEIGHT=«·ÿÊ·'+NewLine+
'COLOR EACH=«··Ê‰ ·ﬂ·'+NewLine+
'STACK=„ —«’'+NewLine+
'STACKED=„ —«’'+NewLine+
'STACKED 100%=„ —«’ 100%'+NewLine+
'AXIS=„ÕÊ—'+NewLine+
'LENGTH=«·ÿÊ·'+NewLine+
'CANCEL=«·€«¡'+NewLine+
'SCROLL= „—Ì—'+NewLine+
'INCREMENT=“Ì«œ…'+NewLine+
'VALUE=«·ﬁÌ„…'+NewLine+
'STYLE=‰„ÿ'+NewLine+
'JOIN=Ì Õœ'+NewLine+
'AXIS INCREMENT= “«ÌœÏ „ÕÊ—'+NewLine+
'AXIS MAXIMUM AND MINIMUM=«·Õœ «·«⁄·Ï Ê «·«œ‰Ï ··„ÕÊ—'+NewLine+
'% BAR WIDTH=⁄—÷ ‘—ÌÿÏ %'+NewLine+
'% BAR OFFSET=„ﬂ«‰ ‘—ÌÿÏ %'+NewLine+
'BAR SIDE MARGINS=ÂÊ«„‘ Ã«‰»Ì…'+NewLine+
'AUTO MARK POSITION=⁄·„ «·„Êﬁ⁄  ·ﬁ«∆Ì«.'+NewLine+
'DARK BAR 3D SIDES=‘—ÌÿÏ €«„ﬁ 3D'+NewLine+
'MONOCHROME=«Õ«œÏ «··Ê‰'+NewLine+
'COLORS=«·«·Ê«‰'+NewLine+
'DEFAULT=«› —«÷Ï'+NewLine+
'MEDIAN=«·Ê”Ìÿ'+NewLine+
'IMAGE=«·’Ê—…'+NewLine+
'DAYS=«·«Ì«„'+NewLine+
'WEEKDAYS=«Ì«„ «·«”»Ê⁄'+NewLine+
'TODAY=«·ÌÊ„'+NewLine+
'SUNDAY=«·«Õœ'+NewLine+
'MONTHS=«·‘ÂÊ—'+NewLine+
'LINES=«·ŒÿÊÿ'+NewLine+
'UPPERCASE=Õ—Ê› ﬂ»Ì—…'+NewLine+
'STICK=Candle'+NewLine+
'CANDLE WIDTH=⁄—÷ «·‘„⁄Â'+NewLine+
'BAR=‘—ÌÿÏ'+NewLine+
'OPEN CLOSE=› Õ\«€·«ﬁ'+NewLine+
'DRAW 3D=—”„ 3D'+NewLine+
'DARK 3D=€«„ﬁ 3D'+NewLine+
'SHOW OPEN=⁄—÷ „› ÊÕ'+NewLine+
'SHOW CLOSE=⁄—÷ „€·ﬁ'+NewLine+
'UP CLOSE=„€·ﬁ «⁄·Ï'+NewLine+
'DOWN CLOSE=„€·ﬁ «”›·'+NewLine+
'CIRCLED=œ«∆—Ï'+NewLine+
'CIRCLE=œ«∆—…'+NewLine+
'3 DIMENSIONS=3 Dimensiones'+NewLine+
'ROTATION=ÌœÊ—'+NewLine+
'RADIUS=ﬁÿ—'+NewLine+
'HOURS=”«⁄« '+NewLine+
'HOUR=”«⁄…'+NewLine+
'MINUTES=œﬁÌﬁ…'+NewLine+
'SECONDS=À«‰Ì…'+NewLine+
'FONT=»‰ÿ'+NewLine+
'INSIDE=œ«Œ·Ï'+NewLine+
'ROTATED=œ«∆—Ï'+NewLine+
'ROMAN=—Ê„«‰Ï'+NewLine+
'TRANSPARENCY=‘›«›'+NewLine+
'DRAW BEHIND=—”„ ›Ï «·Œ·›'+NewLine+
'RANGE=„œÏ'+NewLine+
'PALETTE=‰ﬁ‘'+NewLine+
'STEPS=ŒÿÊ« '+NewLine+
'GRID=‘»ﬂ…'+NewLine+
'GRID SIZE=ÕÃ„ «·‘»ﬂ…'+NewLine+
'ALLOW DRAG=„”„ÊÕ »«·”Õ»'+NewLine+
'AUTOMATIC= ·ﬁ«∆Ï'+NewLine+
'LEVEL=«·„” ÊÏ'+NewLine+
'LEVELS POSITION=„Êﬁ⁄ «·„” ÊÏ'+NewLine+
'SNAP=Ajustar'+NewLine+
'FOLLOW MOUSE=«” Œœ«„ «·›√—…'+NewLine+
'TRANSPARENT=‘›«›'+NewLine+
'ROUND FRAME=“Ê«Ì« „” œÌ—…'+NewLine+
'FRAME=«ÿ«—'+NewLine+
'START=«»œ√'+NewLine+
'END=‰Â«Ì…'+NewLine+
'MIDDLE=‰’›'+NewLine+
'NO MIDDLE=»œÊ‰ Ê”ÿ'+NewLine+
'DIRECTION=«·« Ã«Â'+NewLine+
'DATASOURCE=„’œ— «·»Ì«‰« '+NewLine+
'AVAILABLE=„ «Õ'+NewLine+
'SELECTED=„Œ «—'+NewLine+
'CALC=„Õ”Ê»'+NewLine+
'GROUP BY= Ã„Ì⁄ ⁄‰ ÿ—Ìﬁ'+NewLine+
'OF=„‰'+NewLine+
'HOLE %=«·›—«€ %'+NewLine+
'RESET POSITIONS=«·⁄Êœ… ··„Êﬁ⁄ «·«’·Ï'+NewLine+
'MOUSE BUTTON=«·›√—…'+NewLine+
'ENABLE DRAWING=«·”„«Õ »«·—”„'+NewLine+
'ENABLE SELECT=«·”„«Õ «·«Œ Ì«—'+NewLine+
'ORTHOGONAL=Ortogonal'+NewLine+
'ANGLE=“«ÊÌ…'+NewLine+
'ZOOM TEXT=„ﬁÌ«” «·‰’'+NewLine+
'PERSPECTIVE=Perspectiva'+NewLine+
'ZOOM=„ﬁÌ«”'+NewLine+
'ELEVATION=ElevaciÛn'+NewLine+
'BEHIND=Œ·›'+NewLine+
'AXES=„ÕÊ—'+NewLine+
'SCALES=„ﬁÌ«”'+NewLine+
'TITLE=⁄‰Ê«‰'+NewLine+
'TICKS=Marcas'+NewLine+
'MINOR=Menores'+NewLine+
'CENTERED=„‰ ’›'+NewLine+
'CENTER=„‰ ’›'+NewLine+
'PATTERN COLOR EDITOR=„Õ—— «·‰ﬁÊ‘'+NewLine+
'START VALUE=ﬁÌ„… ·»œ«Ì…'+NewLine+
'END VALUE=ﬁÌ„… «·‰Â«Ì…'+NewLine+
'COLOR MODE=Modo de ·Ê‰'+NewLine+
'LINE MODE=Modo de Œÿ'+NewLine+
'HEIGHT 3D=«·«— ›«⁄ 3D'+NewLine+
'OUTLINE=«·«ÿ«— «·Œ«—ÃÏ'+NewLine+
'PRINT PREVIEW=„⁄«Ì‰… «·ÿ»«⁄…'+NewLine+
'ANIMATED=„ Õ—ﬂ'+NewLine+
'ALLOW=„”„ÊÕ'+NewLine+
'DASH=„ ﬁÿ⁄'+NewLine+
'DOT=„‰ﬁÿ'+NewLine+
'DASH DOT DOT=„ ﬁÿ⁄ „Œÿÿ'+NewLine+
'PALE=»«Â '+NewLine+
'STRONG=ﬁÊÏ'+NewLine+
'WIDTH UNITS=ÊÕœ«  «·⁄—÷'+NewLine+
'FOOT=œ«∆—Ï'+NewLine+
'SUBFOOT=–Ì· ›—⁄Ï'+NewLine+
'SUBTITLE=⁄‰Ê«‰ ›—⁄Ï'+NewLine+
'leghend=„› «Õ «·—”„'+NewLine+
'COLON=‰ﬁÿ Ì‰ '+NewLine+
'AXIS ORIGIN=«·«’· „ÕÊ—'+NewLine+
'UNITS=ÊÕœ« '+NewLine+
'PYRAMID=Â—„Ï'+NewLine+
'DIAMOND=Diamante'+NewLine+
'CUBE=„ﬂ⁄»'+NewLine+
'TRIANGLE=„À·À'+NewLine+
'STAR=‰Ã„…'+NewLine+
'SQUARE=„—»⁄'+NewLine+
'DOWN TRIANGLE=„À·À „ﬁ·Ê»'+NewLine+
'SMALL DOT=‰ﬁ«ÿ ’€Ì—…'+NewLine+
'LOAD= Õ„Ì·'+NewLine+
'FILE=„·›'+NewLine+
'RECTANGLE=„” ÿÌ·'+NewLine+
'HEADER=—«”'+NewLine+
'CLEAR=›«—€'+NewLine+
'ONE HOUR=Ê«Õœ… ”«⁄…'+NewLine+
'ONE YEAR=Ê«Õœ ”‰…'+NewLine+
'ELLIPSE=Elipse'+NewLine+
'CONE=„Œ—ÊÿÏ'+NewLine+
'ARROW=”Â„'+NewLine+
'CYLLINDER=«”ÿÊ«‰Ï'+NewLine+
'TIME=Êﬁ '+NewLine+
'BRUSH=«·›—‘«Â'+NewLine+
'LINE=Œÿ'+NewLine+
'VERTICAL LINE=Œÿ —√”Ï'+NewLine+
'AXIS ARROWS=«”Â„ «·„ÕÊ—'+NewLine+
'MARK TIPS=Sugerencias'+NewLine+
'DASH DOT=Œÿ „ ﬁÿ⁄'+NewLine+
'COLOR BAND=«··ÊÕ…  ·Ê‰'+NewLine+
'COLOR LINE=«·Œÿ ·Ê‰'+NewLine+
'INVERT. TRIANGLE=„À·À „ﬁ·Ê»'+NewLine+
'INVERT. PYRAMID=Â—„ „ﬁ·Ê»'+NewLine+
'INVERTED PYRAMID=Â—„ „ﬁ·Ê»'+NewLine+
'SERIES DATASOURCE TEXT EDITOR= „Õ—— ‰’Ê’ «·”·”·…'+NewLine+
'SOLID=SÛlido'+NewLine+
'WIREFRAME=Alambres'+NewLine+
'DOTFRAME=«ÿ«— „‰ﬁÿ'+NewLine+
'SIDE BRUSH=«·›—‘«Â «·Ã«‰»Ì…'+NewLine+
'SIDE=«·Ã«‰»'+NewLine+
'SIDE ALL=«·ﬂ· ··Ã«‰»'+NewLine+
'ANNOTATION=«Ì÷«Õ'+NewLine+
'ROTATE=œÊ—'+NewLine+
'SMOOTH PALETTE=‰ﬁÊ‘ „ ‰«”ﬁ…'+NewLine+
'CHART TOOLS GALLERY=GalerÌa de Herramientas'+NewLine+
'ADD=Ã„⁄'+NewLine+
'BORDER EDITOR=«ÿ«— «·„Õ——'+NewLine+
'DRAWING MODE=Modo de Dibujo'+NewLine+
'CLOSE CIRCLE=œ«∆—… „€·ﬁ…'+NewLine+
'PICTURE=’Ê—…'+NewLine+
'NATIVE=Nativo'+NewLine+
'DATA=»Ì«‰« '+NewLine+
'KEEP ASPECT RATIO=«·„Õ«›Ÿ… ⁄·Ï ‰”» «·—”„'+NewLine+
'COPY=‰”Œ'+NewLine+
'SAVE=Õ›Ÿ'+NewLine+
'SEND=«—”«·'+NewLine+
'INCLUDE SERIES DATA= ”·”·… »Ì«‰« '+NewLine+
'FILE SIZE=ÕÃ„ «·„·›o'+NewLine+
'INCLUDE=Ì ÷„‰'+NewLine+
'POINT INDEX=—ﬁ„ «·‰ﬁÿ…'+NewLine+
'POINT LABELS=⁄‰Ê«‰ «·‰ﬁÿ…'+NewLine+
'DELIMITER=›«’·'+NewLine+
'DEPTH=⁄„ﬁ'+NewLine+
'COMPRESSION LEVEL=„” ÊÏ «·÷€ÿ'+NewLine+
'COMPRESSION=÷€ÿ'+NewLine+
'PATTERNS=‰ﬁÊ‘'+NewLine+
'LABEL=⁄‰Ê«‰'+NewLine+
'GROUP SLICES=Agrupar porciones'+NewLine+
'EXPLODE BIGGEST=„»⁄À— ··«ﬂ»—'+NewLine+
'TOTAL ANGLE=«·“«ÊÌ… «·ﬂ·Ì…'+NewLine+
'HORIZ. SIZE=«·ÕÃ„ «·«›ﬁÏ'+NewLine+
'VERT. SIZE=«·ÕÃ„ «·—√”Ì'+NewLine+
'SHAPES=«‘ﬂ«·'+NewLine+
'INFLATE MARGINS=„’€—… ÂÊ«„‘'+NewLine+
'QUALITY=«·ÃÊœ…'+NewLine+
'SPEED=«·”—⁄…'+NewLine+
'% QUALITY=% «·ÃÊœ…'+NewLine+
'GRAY SCALE=„Ì· «·Ï «·—„«œÏ'+NewLine+
'PERFORMANCE=«œ«¡'+NewLine+
'BROWSE=«” ⁄—«÷'+NewLine+
'TILED= Ã«‰»'+NewLine+
'HIGH=„— ›⁄'+NewLine+
'LOW=„‰Œ›÷'+NewLine+
'DATABASE CHART=ﬁ«⁄œÂ »Ì«‰«  «·—”„ «·»Ì«‰Ï '+NewLine+
'NON DATABASE CHART=«·—”„ «·»Ì«‰Ï »œÊ‰ ﬁ«⁄œÂ »Ì«‰« '+NewLine+
'HELP=„”«⁄œÂ'+NewLine+
'NEXT >=«· «·Ï >'+NewLine+
'< BACK=< «·”«»ﬁ'+NewLine+
'TEECHART WIZARD=„”«⁄œ TeeChart'+NewLine+
'PERCENT=‰”»…'+NewLine+
'PIXELS=Pixels'+NewLine+
'ERROR WIDTH=⁄—÷ Œÿ√'+NewLine+
'ENHANCED=„Õ”‰'+NewLine+
'VISIBLE WALLS=ÕÊ«∆ÿ Ÿ«Â—…'+NewLine+
'ACTIVE=‰‘ÿ'+NewLine+
'DELETE=Õ–›'+NewLine+
'ALIGNMENT=„Õ«–«Â'+NewLine+
'ADJUST FRAME=„Õ«–«… «·«ÿ«—'+NewLine+
'HORIZONTAL=«›ﬁÏ'+NewLine+
'VERTICAL=—√”Ï'+NewLine+
'VERTICAL POSITION=„Êﬁ⁄ —√”Ï'+NewLine+
'NUMBER=—ﬁ„'+NewLine+
'LEVELS=„” ÊÌ« '+NewLine+
'OVERLAP=„ œ«Œ·'+NewLine+
'STACK 100%=„ —«’ 100%'+NewLine+
'MOVE=Õ—ﬂ'+NewLine+
'CLICK=«÷€ÿ'+NewLine+
'DELAY= ŒÌ—'+NewLine+
'DRAW LINE= Œÿ —”„ '+NewLine+
'FUNCTIONS=œ«·…'+NewLine+
'SOURCE SERIES=„’œ— «·”·”·…'+NewLine+
'ABOVE=«⁄·Ï'+NewLine+
'BELOW=«”›·'+NewLine+
'Dif. Limit=LÌmite Dif.'+NewLine+
'WITHIN=Œ·«·'+NewLine+
'EXTENDED=„Õ”‰'+NewLine+
'STANDARD=ﬁÌ«”Ï'+NewLine+
'STATS=EstadÌstica'+NewLine+
'FINANCIAL=„«·Ï'+NewLine+
'OTHER=«Œ—'+NewLine+
'TEECHART GALLERY=GalerÌa de Gr·ficos TeeChart'+NewLine+
'CONNECTING LINES= Ê’Ì· «·ŒÿÊÿ'+NewLine+
'REDUCTION=‰ﬁ’'+NewLine+
'LIGHT=Luz'+NewLine+
'INTENSITY=«·ﬂÀ«›…'+NewLine+
'FONT OUTLINES=«ÿ«— «·»‰ÿ'+NewLine+
'SMOOTH SHADING= Ÿ·Ì· „ ‰«”ﬁ'+NewLine+
'AMBIENT LIGHT=Luz de Ambiente'+NewLine+
'MOUSE ACTION=Õ—ﬂ… «·›√—…'+NewLine+
'CLOCKWISE=« Ã«… ⁄ﬁ«—» «·”«⁄Â'+NewLine+
'ANGLE INCREMENT=«·“Ì«œ… ›Ï «·“«ÊÌ…'+NewLine+
'RADIUS INCREMENT=«·“Ì«œ… ﬁÏ «·ﬁÿ—'+NewLine+
'PRINTER=«·ÿ«»⁄…'+NewLine+
'SETUP= Õ„Ì·'+NewLine+
'ORIENTATION=«·« Ã«…'+NewLine+
'PORTRAIT=—√”Ï'+NewLine+
'LANDSCAPE=«›ﬁÏ'+NewLine+
'MARGINS (%)=ÂÊ«„‘ (%)'+NewLine+
'MARGINS=ÂÊ«„‘'+NewLine+
'DETAIL= ›«’Ì·'+NewLine+
'MORE=«ﬂÀ—'+NewLine+
'PROPORTIONAL=‰”»Ï'+NewLine+
'VIEW MARGINS=⁄—÷ ÂÊ«„‘'+NewLine+
'RESET MARGINS=ÂÊ«„‘ «› —«÷Ï'+NewLine+
'PRINT=«ÿ»⁄'+NewLine+
'TEEPREVIEW EDITOR=„Õ—— ⁄«—÷ «·‘Ã—…'+NewLine+
'ALLOW MOVE=«·”„«Õ »«· Õ—ﬂ'+NewLine+
'ALLOW RESIZE=«·”„«Õ » €ÌÌ— «·ÕÃ„'+NewLine+
'SHOW IMAGE=«ŸÂ«— «·’Ê—…'+NewLine+
'DRAG IMAGE=«”Õ» «·’Ê—Â'+NewLine+
'AS BITMAP=«ŸÂ«— ﬂ BITMAP'+NewLine+
'SIZE %=ÕÃ„ %'+NewLine+
'FIELDS=ÕﬁÊ·'+NewLine+
'SOURCE=„’œ—'+NewLine+
'SEPARATOR=›«’·'+NewLine+
'NUMBER OF HEADER LINES=⁄œœ ŒÿÊÿ «·—√”'+NewLine+
'COMMA=›«’·…'+NewLine+
'EDITING= Õ—Ì—'+NewLine+
'TAB=Tab'+NewLine+
'SPACE=›—«€'+NewLine+
'ROUND RECTANGLE=„” ÿÌ· „œÊ— «·ÃÊ«‰»'+NewLine+
'BOTTOM=«”›·'+NewLine+
'RIGHT=Ì„Ì‰'+NewLine+
'C PEN=«·ﬁ·„ C'+NewLine+
'R PEN=«·ﬁ·„ R'+NewLine+
'C LABELS=⁄‰Ê«‰ C'+NewLine+
'R LABELS=⁄‰Ê«‰ R'+NewLine+
'MULTIPLE BAR=‘—«∆ÿ „ ⁄œœ…'+NewLine+
'MULTIPLE AREAS=„”«Õ«  „ ⁄œœÂ'+NewLine+
'STACK GROUP=„Ã„Ê⁄… „ —«’…'+NewLine+
'BOTH=ﬂ·«Â„«'+NewLine+
'BACK DIAGONAL=ﬁÿ—Ï „⁄ﬂÊ”'+NewLine+
'B.DIAGONAL=ﬁÿ—Ï „⁄ﬂÊ”'+NewLine+
'DIAG.CROSS=Cruz en Diagonal'+NewLine+
'WHISKER=Whisker'+NewLine+
'CROSS=Cruz'+NewLine+
'DIAGONAL CROSS=Cruz en Diagonal'+NewLine+
'LEFT RIGHT=‘„«· Ì„Ì‰'+NewLine+
'RIGHT LEFT=Ì„Ì‰ ‘„«·'+NewLine+
'FROM CENTER=„‰ «·Ê”ÿ'+NewLine+
'FROM TOP LEFT=„‰ «⁄·Ï «·‘„«·'+NewLine+
'FROM BOTTOM LEFT=„‰ «”›· «·‘„«·'+NewLine+
'SHOW WEEKDAYS=«ŸÂ«— «Ì«„ «·«”»Ê⁄'+NewLine+
'SHOW MONTHS=«ŸÂ«— «·‘ÂÊ—'+NewLine+
'TRAILING DAYS=«Ì«„ «·„ƒŒ—…'+NewLine+
'SHOW TODAY=«ŸÂ«— «·ÌÊ„'+NewLine+
'TRAILING=„ –Ì·'+NewLine+
'LOWERED=„‰Œ›÷'+NewLine+
'RAISED=„—›⁄'+NewLine+
'HORIZ. OFFSET=Desplaz. «›ﬁÏ'+NewLine+
'VERT. OFFSET=Desplaz. Vert.'+NewLine+
'INNER=œ«Œ·Ï'+NewLine+
'LEN=ÿÊ·'+NewLine+
'AT LABELS ONLY=⁄·Ï «·⁄‰«ÊÌ‰ ›ﬁÿ'+NewLine+
'MAXIMUM=«·Õ «·«⁄·Ï'+NewLine+
'MINIMUM=«·Õœ «·«œ‰Ï'+NewLine+
'CHANGE=€ÌÌ—'+NewLine+
'LOGARITHMIC=·Ê€«—Ì „Ï'+NewLine+
'LOG BASE=«”«” «··Ê€«—Ì „'+NewLine+
'DESIRED INCREMENT=„ﬁœ«— «·“Ì«œ…'+NewLine+
'(INCREMENT)=( “«ÌœÏ)'+NewLine+
'MULTI-LINE=„ ⁄œœ «·ŒÿÊÿ'+NewLine+
'MULTI LINE=„ ⁄œœ «·ŒÿÊÿ'+NewLine+
'RESIZE CHART= €ÌÌ— ÕÃ„. «·—”„ «·»Ì«‰Ï'+NewLine+
'X AND PERCENT=X y «·‰”»…'+NewLine+
'X AND VALUE=X y «·ﬁÌ„…'+NewLine+
'RIGHT PERCENT=«·‰”»… Ì„Ì‰'+NewLine+
'LEFT PERCENT=«·‰”»… ‘„«·'+NewLine+
'LEFT VALUE=«·ﬁÌ„… ‘„«·'+NewLine+
'RIGHT VALUE=«·ﬁÌ„… Ì„Ì‰'+NewLine+
'PLAIN=‰Û’'+NewLine+
'LAST VALUES=«Œ— ﬁÌ„…'+NewLine+
'SERIES VALUES=ﬁÌ„ ”·”·…'+NewLine+
'SERIES NAMES=«”„ «·”·”·…'+NewLine+
'NEW=ÃœÌœ'+NewLine+
'EDIT= Õ—Ì—'+NewLine+
'PANEL COLOR=·Ê‰ «·ÊÕ…'+NewLine+
'TOP BOTTOM=«⁄·Ï «”›·'+NewLine+
'BOTTOM TOP=«”›· «⁄·Ï'+NewLine+
'DEFAULT ALIGNMENT=„Õ«–«… «› —«÷Ì…'+NewLine+
'EXPONENTIAL=e «·„—›Ê⁄…'+NewLine+
'LABELS FORMAT= ‰”Ìﬁ «·⁄‰Ê«‰'+NewLine+
'MIN. SEPARATION %=«œ‰Ï ›«’· %'+NewLine+
'YEAR=”‰…'+NewLine+
'MONTH=‘Â—'+NewLine+
'WEEK=«”»Ê⁄'+NewLine+
'WEEKDAY=ÌÊ„ «·«”»Ê⁄'+NewLine+
'MARK=⁄·«„…'+NewLine+
'ROUND FIRST= ﬁ—Ì» «·«Ê·'+NewLine+
'LABEL ON AXIS=⁄‰Ê«‰ ⁄·Ï „ÕÊ—'+NewLine+
'COUNT=⁄œœ'+NewLine+
'POSITION %=„Êﬁ⁄ %'+NewLine+
'START %=»œ«Ì… %'+NewLine+
'END %=‰Â«Ì… %'+NewLine+
'OTHER SIDE=«·Ã«‰» «·«Œ—'+NewLine+
'INTER-CHAR SPACING=«·›—«€«  »Ì‰ «·—”„ «·»Ì«‰Ï'+NewLine+
'VERT. SPACING= «·›—«€«  «·—√”Ì…'+NewLine+
'POSITION OFFSET %=Ì·› %'+NewLine+
'GENERAL=⁄«„'+NewLine+
'MANUAL=ÌœÊÏ'+NewLine+
'PERSISTENT=Persistente'+NewLine+
'PANEL=·ÊÕ…'+NewLine+
'ALIAS=Alias'+NewLine+
'2D=2D'+NewLine+
'ADX=ADX'+NewLine+
'BOLLINGER=Bollinger'+NewLine+
'TEEOPENGL EDITOR=„Õ—— OpenGL'+NewLine+
'FONT 3D DEPTH=⁄„ﬁ  »‰ÿ &3D'+NewLine+
'NORMAL=ÿ»Ì⁄Ï'+NewLine+
'TEEFONT EDITOR=„Õ—— «· »‰ÿ'+NewLine+
'CLIP POINTS=Ocultar'+NewLine+
'CLIPPED=Oculta'+NewLine+
'3D %=3D %'+NewLine+
'QUANTIZE=Cuantifica'+NewLine+
'QUANTIZE 256=Cuantifica 256'+NewLine+
'DITHER=Œ›÷'+NewLine+
'VERTICAL SMALL=—√”Ï ’€Ì—'+NewLine+
'HORIZ. SMALL=«›ﬁÏ ’€Ì—'+NewLine+
'DIAG. SMALL=ﬁÿ—Ï ’€Ì—'+NewLine+
'BACK DIAG. SMALL=ﬁÿ—Ï ’€Ì— „⁄ﬂÊ”'+NewLine+
'DIAG. CROSS SMALL=Cruz Diagonal Peq.'+NewLine+
'MINIMUM PIXELS=MÌnimos pixels'+NewLine+
'ALLOW SCROLL=«·”„«Õ  »‘—Ìÿ «· „—Ì—'+NewLine+
'SWAP= »œÌ·'+NewLine+
'GRADIENT EDITOR=„Õ—— «·«·Ê«‰ «·„ œ—Ã…'+NewLine+
'TEXT STYLE=‰„ÿ «·‰’'+NewLine+
'DIVIDING LINES=ŒÿÊÿ „ﬁÌ„…'+NewLine+
'SYMBOLS=«·—„Ê“'+NewLine+
'CHECK BOXES=Œ«‰… «Œ Ì«—'+NewLine+
'FONT SERIES COLOR=·Ê‰ »‰ÿ «·”·”·…'+NewLine+
'legend STYLE=«”·Ê» „› «Õ «·—”„'+NewLine+
'POINTS PER PAGE=⁄œœ «·‰ﬁ«ÿ ··’›Õ…'+NewLine+
'SCALE LAST PAGE=‰”»… «Œ— ’›Õ…'+NewLine+
'CURRENT PAGE Legend=„› «Õ «·—”„ ··’›Õ… «·Õ«·Ì…'+NewLine+
'BACKGROUND=«·Œ·›Ì…'+NewLine+
'BACK IMAGE=’Ê—… «·Œ·›ÌÂ'+NewLine+
'STRETCH=Ì„œ'+NewLine+
'TILE= Ã«‰»'+NewLine+
'BORDERS=«ÿ«—« '+NewLine+
'CALCULATE EVERY=Õ”«» ﬂ·'+NewLine+
'NUMBER OF POINTS=⁄œœ «·‰ﬁ«ÿ'+NewLine+
'RANGE OF VALUES=„œÏ «· ﬁÌ„'+NewLine+
'FIRST=«·«Ê·'+NewLine+
'LAST=«·«ŒÌ—'+NewLine+
'ALL POINTS=ﬂ· «·‰ﬁ«ÿ'+NewLine+
'DATA SOURCE=„’œ— «·»Ì«‰« '+NewLine+
'WALLS=ÕÊ«∆ÿ'+NewLine+
'PAGING= — Ì» «·’›Õ« '+NewLine+
'CLONE=‰”Œ'+NewLine+
'TITLES=⁄‰Ê«‰'+NewLine+
'TOOLS=«œÊ« '+NewLine+
'EXPORT= ’œÌ—'+NewLine+
'CHART=«·—”„ «·»Ì«‰Ï'+NewLine+
'BACK=«·Œ·›'+NewLine+
'LEFT AND RIGHT=‘„«· Ê Ì„Ì‰'+NewLine+
'SELECT A CHART STYLE=«Œ «— ‰„ÿ  «·—”„ «·»Ì«‰Ï'+NewLine+
'SELECT A DATABASE TABLE=«Œ «—„·› Ê«Õœ '+NewLine+
'TABLE=ÃœÊ·'+NewLine+
'SELECT THE DESIRED FIELDS TO CHART=«Œ «— ÕﬁÊ· «·—”„'+NewLine+
'SELECT A TEXT LABELS FIELD=«Œ «— ⁄‰«ÊÌ‰ «·ÕﬁÊ·'+NewLine+
'CHOOSE THE DESIRED CHART TYPE=«Œ «— ‰Ê⁄ «·—”„ «·»Ì«‰Ï'+NewLine+
'CHART PREVIEW=„⁄Ì‰… «·—”„'+NewLine+
'SHOW legend=«ŸÂ«— „› «Õ «·—”„'+NewLine+
'SHOW MARKS=«ŸÂ«— «·⁄·«„« '+NewLine+
'FINISH=«‰Â«¡'+NewLine+
'RANDOM=⁄‘Ê«∆Ï'+NewLine+
'DRAW EVERY=—”„ ·ﬂ·'+NewLine+
'ARROWS=«”Â„'+NewLine+
'ASCENDING= ’«⁄œÏ'+NewLine+
'DESCENDING= ‰«“·Ï'+NewLine+
'VERTICAL AXIS=„ÕÊ— —√”Ï'+NewLine+
'DATETIME=ÌÊ„\Êﬁ '+NewLine+
'TOP AND BOTTOM=«⁄·Ï Ê «œ‰Ï'+NewLine+
'HORIZONTAL AXIS=„ÕÊ— «›ﬁÏ'+NewLine

{$IFDEF LCL}
;  TeeArabicLanguage.Text:=TeeArabicLanguage.Text
{$ENDIF}

+
'PERCENTS=‰”»…'+NewLine+
'VALUES=«·ﬁÌ„'+NewLine+
'FORMATS= ‰”Ìﬁ'+NewLine+
'SHOW IN Legend=«ŸÂ«— ›Ï „› «Õ «·—”„'+NewLine+
'SORT=— »'+NewLine+
'MARKS=⁄·«„« '+NewLine+
'BEVEL INNER=Marco interior'+NewLine+
'BEVEL OUTER=Marco exterior'+NewLine+
'PANEL EDITOR=„Õ—— «·ÊÕ…'+NewLine+
'CONTINUOUS=„ ’·'+NewLine+
'HORIZ. ALIGNMENT=„Õ«–«Â «›ﬁÌ…'+NewLine+
'EXPORT CHART=’œÌ— «·—”„ «·»Ì«‰Ï'+NewLine+
'BELOW %=«œ‰Ï „‰ a %'+NewLine+
'BELOW VALUE=«œ‰Ï „‰ ﬁÌ„…'+NewLine+
'NEAREST POINT=«ﬁ—» ‰ﬁÿ…'+NewLine+
'DRAG MARKS=«”Õ» «·⁄·«„« '+NewLine+
'TEECHART PRINT PREVIEW=„⁄«Ì‰… ÿ»«⁄Â «·—”„'+NewLine+
'X VALUE=«·ﬁÌ„… X'+NewLine+
'X AND Y VALUES=«·ﬁÌ„… X ÊY'+NewLine+
'SHININESS=«··„⁄«‰'+NewLine+
'ALL SERIES VISIBLE=ﬂ· «·”·«”·  ŸÂ—'+NewLine+
'MARGIN=ÂÊ«„‘'+NewLine+
'DIAGONAL=„ÕÊ—Ï'+NewLine+
'LEFT TOP=‘„«· «⁄·Ï'+NewLine+
'LEFT BOTTOM=‘„«· «”›·'+NewLine+
'RIGHT TOP=Ì„Ì‰ «⁄·Ï'+NewLine+
'RIGHT BOTTOM=Ì„Ì‰ «”›·'+NewLine+
'EXACT DATE TIME=«· «—ÌŒ »«·÷»ÿ'+NewLine+
'RECT. GRADIENT= œ—Ã «·«·Ê«‰'+NewLine+
'CROSS SMALL=Cruz pequeÒa'+NewLine+
'AVG=„ Ê”ÿ'+NewLine+
'FUNCTION=œ«·…'+NewLine+
'AUTO= ·ﬁ«∆Ì«'+NewLine+
'ONE MILLISECOND=«Ã“«¡ «·À«‰Ì…'+NewLine+
'ONE SECOND=À«‰Ì… Ê«Õœ…'+NewLine+
'FIVE SECONDS=Œ„” ÀÊ«‰Ï'+NewLine+
'TEN SECONDS=⁄‘— ÀÊ«‰Ï'+NewLine+
'FIFTEEN SECONDS=Œ„”… ⁄‘— ÀÊ«‰Ï'+NewLine+
'THIRTY SECONDS=À·«ÀÌ‰ ÀÊ«‰Ï'+NewLine+
'ONE MINUTE=œﬁÌﬁ… Ê«Õœ…'+NewLine+
'FIVE MINUTES=Œ„”… œﬁ«∆ﬁ'+NewLine+
'TEN MINUTES=⁄‘—… œﬁ«∆ﬁ'+NewLine+
'FIFTEEN MINUTES=Œ„”… ⁄‘— œﬁ«∆ﬁ'+NewLine+
'THIRTY MINUTES=À·«ÀÌ‰ œﬁ«∆ﬁ'+NewLine+
'TWO HOURS=”«⁄ Ì‰'+NewLine+
'SIX HOURS=” … ”«⁄« '+NewLine+
'TWELVE HOURS=«À‰Ï ⁄‘— ”«⁄« '+NewLine+
'ONE DAY=Ê«Õœ ÌÊ„'+NewLine+
'TWO DAYS=«À‰Ì‰ «Ì«„'+NewLine+
'THREE DAYS=À·«À… «Ì«„'+NewLine+
'ONE WEEK=Ê«Õœ «”»Ê⁄'+NewLine+
'HALF MONTH=‰’› ‘Â—'+NewLine+
'ONE MONTH=Ê«Õœ ‘Â—'+NewLine+
'TWO MONTHS=«À‰Ì‰ ‘ÂÊ—'+NewLine+
'THREE MONTHS=À·«À… ‘ÂÊ—'+NewLine+
'FOUR MONTHS=«—»⁄… ‘ÂÊ—'+NewLine+
'SIX MONTHS=” … ‘ÂÊ—'+NewLine+
'IRREGULAR=€Ì— „‰ Ÿ„'+NewLine+
'CLICKABLE=ﬁ«»· ··Ÿ€ÿ'+NewLine+
'ROUND=Ìﬁ—»'+NewLine+
'FLAT=„”ÿÕ'+NewLine+
'PIE=œ«∆—Ï'+NewLine+
'HORIZ. BAR=‘—ÌÿÏ «›ﬁÏ'+NewLine+
'BUBBLE=›ﬁ«⁄Ï'+NewLine+
'SHAPE=‘ﬂ·'+NewLine+
'POINT=‰ﬁÿ…'+NewLine+
'FAST LINE=Œÿ ”—Ì⁄'+NewLine+
'CANDLE=‘„⁄Â'+NewLine+
'VOLUME=ÕÃ„'+NewLine+
'HORIZ LINE=Œÿ «›ﬁÏ'+NewLine+
'SURFACE=”ÿÕ'+NewLine+
'LEFT AXIS=„ÕÊ— ‘„«·'+NewLine+
'RIGHT AXIS=„ÕÊ— Ì„Ì‰'+NewLine+
'TOP AXIS=„ÕÊ— «⁄·Ï'+NewLine+
'BOTTOM AXIS=„ÕÊ— «œ‰Ï'+NewLine+
'CHANGE SERIES TITLE= €ÌÌ— ⁄‰Ê«‰ ”·”·…'+NewLine+
'NEW SERIES TITLE:= ⁄‰Ê«‰ ÃœÌœ:'+NewLine+
'DELETE %S ?=Õ–› %s ?'+NewLine+
'DESIRED %S INCREMENT=«·“Ì«œ… %s «·„ÿ·Ê»…'+NewLine+
'INCORRECT VALUE. REASON: %S=ﬁÌ„… €Ì— ’ÕÌÕ… »”»»: %s'+NewLine+
'FillSampleValues NumValues must be > 0=«·ﬁÌ„ «·„œŒ·… ÌÃ» «‰  ﬂÊ‰> 0.'+NewLine+
'VISIT OUR WEB SITE !=ﬁ„ »“Ì«—… „Êﬁ⁄‰«  !'+NewLine+
'SHOW PAGE NUMBER=«ŸÂ«— —ﬁ„ «·’›Õ…'+NewLine+
'PAGE NUMBER=—ﬁ„ «·’›Õ…a'+NewLine+
'PAGE %D OF %D=’›Õ… %d „‰ %d'+NewLine+
'TEECHART LANGUAGE SELECTOR=«Œ «— ·€… TeeChart'+NewLine+
'CHOOSE A LANGUAGE=«Œ «— ·€…'+NewLine+
'SELECT ALL=«Œ «— «·ﬂ·'+NewLine+
'MOVE UP=Õ—ﬂ… «·Ï «⁄·Ï'+NewLine+
'MOVE DOWN=Õ—ﬂ… ··«”›·'+NewLine;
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
