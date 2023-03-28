unit TeeChinese;
{$I TeeDefs.inc}

//Codepage=950#

interface

uses
  Classes,
  {$IFDEF FMX}
  FMXTee.ProConstants
  {$ELSE}
  TeeProCo
  {$ENDIF};

Var TeeChineseLanguage:TLanguageStrings=nil;

Procedure TeeSetChinese;
Procedure TeeCreateChinese;

implementation

uses
  SysUtils,
  {$IFDEF FMX}
  FMXTee.Constants, FMXTee.Languages.Translate
  {$ELSE}
  TeeConst, TeeTranslate
  {$ENDIF};

Procedure TeeChineseConstants;
begin
  { TeeConst }
  TeeMsg_Copyright          :='(C) 1995-2021 by Steema Software';
  TeeMsg_LegendFirstValue   :='ІД¤@­У№ПЁТ­ИҐІ¶·¤j©у 0';
  TeeMsg_LegendColorWidth   :='№ПЁТЄєГC¦вјe«ЧҐІ¶·¤j©у 0%';
  TeeMsg_SeriesSetDataSource:='ЁS¦іҐD№ПЄнЁУЅT»{ёк®ЖЁУ·Ѕ';
  TeeMsg_SeriesInvDataSource:='¤ЈҐїЅTЄєёк®ЖЁУ·Ѕ: %s';
  TeeMsg_AxisLogDateTime    :='¤йґБ®Й¶ЎЄє¶b¤ЈЇа¬O№пјЖ';
  TeeMsg_AxisLogNotPositive :='№пјЖ¶bЄєіМ¤jіМ¤p­ИҐІ¶·¤j©у©ОµҐ©у 0';
  TeeMsg_AxisLabelSep       :='јРЕТЄє¶Ў№j¦К¤А¤сҐІ¶·¤j©у 0';
  TeeMsg_AxisIncrementNeg   :='¶bЄє»јјW­ИҐІ¶·¤j©у©ОµҐ©у 0';
  TeeMsg_AxisMinMax         :='¶bЄєіМ¤p­ИҐІ¶·¤p©у©ОµҐ©уіМ¤j­И';
  TeeMsg_AxisMaxMin         :='¶bЄєіМ¤j­ИҐІ¶·¤j©у©ОµҐ©уіМ¤p­И';
  TeeMsg_AxisLogBase        :='¶bЄє№пјЖ°тјЖҐІ¶·¤j©у©ОµҐ©у 2';
  TeeMsg_MaxPointsPerPage   :='ЁC­¶ЄєБ`јРВIјЖҐІ¶·¤j©у©ОµҐ©у 0';
  TeeMsg_CircularSeries     :='°й§ОЄє§З¦C¤ЈҐi¦іґ`Аф¬ЫГц©К';

  TeeMsg_DefaultPercentOf   :='%s ¤§ %s';
  TeeMsg_DefaultPercentOf2  :='%s'+NewLine+'¤§ %s';
  TeeMsg_DefPercentFormat   :='##0.## %';
  TeeMsg_DefValueFormat     :='#,##0.###';
  TeeMsg_DefLogValueFormat  :='#.0 "x10" E+0';
  TeeMsg_AxisTitle          :='¶bЄєјРГD';
  TeeMsg_AxisLabels         :='¶bЄєјРЕТ';
  TeeMsg_RefreshInterval    :='§у·s®Й¶ЎҐІ¶·¦м©у 0 Ём 60 ¤§¶Ў';
  TeeMsg_SeriesParentNoSelf :='Series.ParentChart ¤Ј¬O¦Ы¤v!';
  TeeMsg_GalleryLine        :='Ѕu±ш№П';
  TeeMsg_GalleryPoint       :='јРВI';
  TeeMsg_GalleryArea        :='­±їn№П';
  TeeMsg_GalleryBar         :='ґО§О№П';
  TeeMsg_GalleryHorizBar    :='ѕо¦VґО§О№П';
  TeeMsg_Stack              :='°пък№П';
  TeeMsg_GalleryPie         :='№П§О№П';
  TeeMsg_GalleryCircled     :='¶к°й';
  TeeMsg_GalleryFastLine    :='§ЦіtЅu±ш№П';
  TeeMsg_GalleryHorizLine   :='Ґ­¦жЅu±ш№П';

  TeeMsg_PieSample1         :='ЁTЁ®';
  TeeMsg_PieSample2         :='№qёЬ';
  TeeMsg_PieSample3         :='®а¤l';
  TeeMsg_PieSample4         :='ЕгҐЬѕ№';
  TeeMsg_PieSample5         :='ВiїO';
  TeeMsg_PieSample6         :='БдЅL';
  TeeMsg_PieSample7         :='ё}ЅсЁ®';
  TeeMsg_PieSample8         :='ґИ¤l';

  TeeMsg_GalleryLogoFont    :='·sІУ©ъЕй';
  TeeMsg_Editing            :='Ѕsїи %s';

  TeeMsg_GalleryStandard    :='јР·З';
  TeeMsg_GalleryExtended    :='©µ¦щ';
  TeeMsg_GalleryFunctions   :='ЁзјЖ';

  TeeMsg_EditChart          :='Ѕsїи№ПЄн(&D)...';
  TeeMsg_PrintPreview       :='№wДэ¦C¦L(&P)...';
  TeeMsg_ExportChart        :='¶ЧҐX№ПЄн(&X)...';
  TeeMsg_CustomAxes         :='¦Ы©w¶b...';

  TeeMsg_InvalidEditorClass :='%s: ¤ЈҐїЅTЄєЅsїиѕ№Є«Ґу: %s';
  TeeMsg_MissingEditorClass :='%s: ЁS¦іЅsїи№пёЬµшµЎ';

  TeeMsg_GalleryArrow       :='ЅbАY';

  TeeMsg_ExpFinish          :='§№¦Ё(&F)';
  TeeMsg_ExpNext            :='¤U¤@ЁB(&N) >';

  TeeMsg_GalleryGantt       :='¶i«Ч№П(ҐМЇS)';

  TeeMsg_GanttSample1       :='і]­p';
  TeeMsg_GanttSample2       :='»s§@јЛ«~';
  TeeMsg_GanttSample3       :='¶}µo';
  TeeMsg_GanttSample4       :='ѕP°в';
  TeeMsg_GanttSample5       :='¶}µoЙ]іх';
  TeeMsg_GanttSample6       :='ґъёХ';
  TeeMsg_GanttSample7       :='ҐНІЈ';
  TeeMsg_GanttSample8       :='°Јїщ';
  TeeMsg_GanttSample9       :='·sЄ©Ґ»';
  TeeMsg_GanttSample10      :='»И¦жЄA°И';

  TeeMsg_ChangeSeriesTitle  :='ЕЬ§у§З¦CЄєјРГD';
  TeeMsg_NewSeriesTitle     :='·sЄє§З¦CјРГD:';
  TeeMsg_DateTime           :='¤йґБ®Й¶Ў';
  TeeMsg_TopAxis            :='¤W¶b';
  TeeMsg_BottomAxis         :='¤U¶b';
  TeeMsg_LeftAxis           :='ҐЄ¶b';
  TeeMsg_RightAxis          :='Ґk¶b';

  TeeMsg_SureToDelete       :='Іѕ°Ј %s ?';
  TeeMsg_DateTimeFormat     :='¤йґБ®Й¶Ў®ж¦Ў(&M):';
  TeeMsg_Default            :='№wі]';
  TeeMsg_ValuesFormat       :='јЖ­И®ж¦Ў(&M):';
  TeeMsg_Maximum            :='іМ¤j';
  TeeMsg_Minimum            :='іМ¤p';
  TeeMsg_DesiredIncrement   :='»ЭЁDЄє %s »јјW';

  TeeMsg_IncorrectMaxMinValue:='їщ»~јЖ­ИЎC­м¦]ЎG%s';
  TeeMsg_EnterDateTime      :='їй¤J [Б`¤СјЖ] '+TeeMsg_HHNNSS;

  TeeMsg_SureToApply        :='®MҐОЕЬ§у?';
  TeeMsg_SelectedSeries     :='(¤wїпЄє§З¦C)';
  TeeMsg_RefreshData        :='§у·sёк®Ж(&R)';

  TeeMsg_DefaultFontSize    :={$IFDEF LINUX}'10'{$ELSE}'8'{$ENDIF};
  TeeMsg_FunctionAdd        :='Ґ[';
  TeeMsg_FunctionSubtract   :='ґо';
  TeeMsg_FunctionMultiply   :='­ј';
  TeeMsg_FunctionDivide     :='°Ј';
  TeeMsg_FunctionHigh       :='іМ°Є­И';
  TeeMsg_FunctionLow        :='іМ§C­И';
  TeeMsg_FunctionAverage    :='Ґ­§Ў';

  TeeMsg_GalleryShape       :='§ОЄ¬№П';
  TeeMsg_GalleryBubble      :='ЄwЄw№П';
  TeeMsg_FunctionNone       :='ЅЖ»s';

  TeeMsg_None               :='(µL)';

  TeeMsg_PrivateDeclarations:='{ Private «Е§i }';
  TeeMsg_PublicDeclarations :='{ Public «Е§i }';

  TeeMsg_DefaultFontName    :=TeeMsg_DefaultEngFontName;

  TeeMsg_CheckPointerSize   :='«ьјР¤j¤pҐІ¶·¤j©у№s';
  TeeMsg_About              :='¦іГц TeeChart(&U)...';

  TeeMsg_DataSet            :='ёк®ЖІХ';
  TeeMsg_AskDataSet         :='ёк®ЖІХ(&D):';

  TeeMsg_SingleRecord       :='іжµ§ёк®Ж';
  TeeMsg_AskDataSource      :='ёк®ЖЁУ·Ѕ(&D):';

  TeeMsg_Summary            :='єK­n';

  TeeMsg_FunctionPeriod     :='ЁзјЖЄє©PґБ­ИҐІ¶·¤j©у©ОµҐ©у№s';

  TeeMsg_ClearImage         :='ІM°Ј(&r)';
  TeeMsg_BrowseImage        :='ВsДэ(&R)...';

  TeeMsg_WizardSureToClose  :='ЅT©w­nГці¬ TeeChart єлЖFЎH';
  TeeMsg_FieldNotFound      :='Дж¦м %s ¤Ј¦s¦b';

  TeeMsg_DepthAxis          :='І`«Ч¶b';
  TeeMsg_PieOther           :='ЁдҐL';
  TeeMsg_ShapeGallery1      :='abc';
  TeeMsg_ShapeGallery2      :='123';
  TeeMsg_ValuesX            :='X';
  TeeMsg_ValuesY            :='Y';
  TeeMsg_ValuesPie          :='»жЄ¬';
  TeeMsg_ValuesBar          :='Єш±ш';
  TeeMsg_ValuesAngle        :='Ё¤«Ч';
  TeeMsg_ValuesGanttStart   :='¶}©l';
  TeeMsg_ValuesGanttEnd     :='µІ§ф';
  TeeMsg_ValuesGanttNextTask:='¤U­У¤u§@';
  TeeMsg_ValuesBubbleRadius :='Ґb®|';
  TeeMsg_ValuesArrowEndX    :='µІ§фX';
  TeeMsg_ValuesArrowEndY    :='µІ§фY';
  TeeMsg_Legend             :='№ПЁТ';
  TeeMsg_Title              :='јРГD';
  TeeMsg_Foot               :='јР§А';
  TeeMsg_Period             :='©PґБ';
  TeeMsg_PeriodRange        :='©PґБЄєЅdіт';
  TeeMsg_CalcPeriod         :='­pєв %s ©уЁC­У:';
  TeeMsg_SmallDotsPen       :='¤pВI';

  TeeMsg_InvalidTeeFile     :='*.'+TeeMsg_TeeExtension+' АЙ®ЧЄє№ПЄн¤ЈҐїЅT';
  TeeMsg_WrongTeeFileFormat :='*.'+TeeMsg_TeeExtension+' АЙ®Ч®ж¦Ўїщ»~';
  TeeMsg_EmptyTeeFile       :='ЄЕҐХЄє *.'+TeeMsg_TeeExtension+' АЙ®Ч';

  TeeMsg_ChartAxesCategoryName   :='№ПЄн¶b';
  TeeMsg_ChartAxesCategoryDesc   :='№ПЄн¶bЄєДЭ©К»PЁЖҐу';
  TeeMsg_ChartWallsCategoryName  :='№ПЄнѕАЄO';
  TeeMsg_ChartWallsCategoryDesc  :='№ПЄнѕАЄOЄєДЭ©К»PЁЖҐу';
  TeeMsg_ChartTitlesCategoryName :='№ПЄнјРГD';
  TeeMsg_ChartTitlesCategoryDesc :='№ПЄнјРГDЄєДЭ©К»PЁЖҐу';
  TeeMsg_Chart3DCategoryName     :='3D №ПЄн';
  TeeMsg_Chart3DCategoryDesc     :='3D №ПЄнЄєДЭ©К»PЁЖҐу';

  TeeMsg_CustomAxesEditor       :='¦Ы©w ';
  TeeMsg_Series                 :='§З¦C';
  TeeMsg_SeriesList             :='§З¦C...';

  TeeMsg_PageOfPages            :='ІД %d­¶,¦@ %d­¶';
  TeeMsg_FileSize               :='%d ­У¦м¤ёІХ';

  TeeMsg_First  :='іМЄм';
  TeeMsg_Prior  :='¤§«e';
  TeeMsg_Next   :='¤§«б';
  TeeMsg_Last   :='іМ«б';
  TeeMsg_Insert :='ґЎ¤J';
  TeeMsg_Delete :='Іѕ°Ј';
  TeeMsg_Edit   :='Ѕsїи';
  TeeMsg_Post   :='¶З±H';
  TeeMsg_Cancel :='Ёъ®ш';

  TeeMsg_All    :='(ҐюіЎ)';
  TeeMsg_Index  :='ЇБ¤Ю';
  TeeMsg_Text   :='¤е¦r';

  TeeMsg_AsBMP        :='ВI°}№П(&B)';
  TeeMsg_BMPFilter    :='ВI°}№ПАЙ (*.bmp)|*.bmp';
  TeeMsg_AsEMF        :='&Metafile';
  TeeMsg_EMFFilter    :='Enhanced Metafiles (*.emf)|*.emf|Metafiles (*.wmf)|*.wmf';
  TeeMsg_ExportPanelNotSet :='¶ЧҐX®ж¦Ў¤¤Ґј¦іі]©w­±ЄOДЭ©К';

  TeeMsg_Normal    :='Ґї±`';
  TeeMsg_NoBorder  :='µLГдЅt';
  TeeMsg_Dotted    :='ВIЅu';
  TeeMsg_Colors    :='ГC¦в';
  TeeMsg_Filled    :='¶сєЎ';
  TeeMsg_Marks     :='јР»x';
  TeeMsg_Stairs    :='¶Ґ±и';
  TeeMsg_Points    :='јРВI';
  TeeMsg_Height    :='°Є«Ч';
  TeeMsg_Hollow    :='ЄЕ¤Я';
  TeeMsg_Point2D   :='2D јРВI';
  TeeMsg_Triangle  :='¤TЁ¤§О';
  TeeMsg_Star      :='¬P§О';
  TeeMsg_Circle    :='¶к§О';
  TeeMsg_DownTri   :='¤П¤TЁ¤§О';
  TeeMsg_Cross     :='¤Q¦r§О';
  TeeMsg_Diamond   :='µЩ§О';
  TeeMsg_NoLines   :='µLЅu±ш';
  TeeMsg_Stack100  :='°пїn 100%';
  TeeMsg_Pyramid   :='Ё¤А@§О';
  TeeMsg_Ellipse   :='ѕт¶к§О';
  TeeMsg_InvPyramid:='¤ПЁ¤А@§О';
  TeeMsg_Sides     :='°јГд';
  TeeMsg_SideAll   :='ҐюіЎ°јГд';
  TeeMsg_Patterns  :='јЛ¦Ў';
  TeeMsg_Exploded  :='ГzҐX';
  TeeMsg_Shadow    :='і±јv';
  TeeMsg_SemiPie   :='Ґb»жЄ¬';
  TeeMsg_Rectangle :='Їx§О';
  TeeMsg_VertLine  :='ЄЅЅu';
  TeeMsg_HorizLine :='ѕоЅu';
  TeeMsg_Line      :='Ѕu±ш';
  TeeMsg_Cube      :='ҐЯ¤иЕй';
  TeeMsg_DiagCross :='¤e§О';

  TeeMsg_CanNotFindTempPath    :='µLЄk§дЁм Temp ёк®Ж§Ё';
  TeeMsg_CanNotCreateTempChart :='µLЄk¶}·sјИ¦sАЙ®Ч';
  TeeMsg_CanNotEmailChart      :='µLЄkҐH№q¤l¶lҐу¶З°e TeeChartЎCMapi їщ»~ЎG%d';

  TeeMsg_SeriesDelete :='Іѕ°Ј§З¦CЎGValueIndex %d ¶WҐXЅdіт (0 Ём %d).';

  { TeeProCo }
  TeeMsg_GalleryPolar       :='·ҐЅu№П';
  TeeMsg_GalleryCandle      :='АлҐъ№П';
  TeeMsg_GalleryVolume      :='®e¶q№П';
  TeeMsg_GallerySurface     :='Єн­±№П';
  TeeMsg_GalleryContour     :='Ѕь№ш№П';
  TeeMsg_GalleryBezier      :='Bezier№П';
  TeeMsg_GalleryPoint3D     :='3DјРВI№П';
  TeeMsg_GalleryRadar       :='№p№F№П';
  TeeMsg_GalleryDonut       :='АфЄ¬№П';
  TeeMsg_GalleryCursor      :='ґејР№П';
  TeeMsg_GalleryBar3D       :='3DЄш±ш№П';
  TeeMsg_GalleryBigCandle   :='¤jАлҐъ№П';
  TeeMsg_GalleryLinePoint   :='јРВIЅu№П';
  TeeMsg_GalleryHistogram   :='ЄЅ¤и№П';
  TeeMsg_GalleryWaterFall   :='ВrҐ¬№П';
  TeeMsg_GalleryWindRose    :='­·¦V№П';
  TeeMsg_GalleryClock       :='Ґў¶q¶к№П';
  TeeMsg_GalleryColorGrid   :='±m¦в®ж№П';
  TeeMsg_GalleryBoxPlot     :='јРІ°№П';
  TeeMsg_GalleryHorizBoxPlot:='ѕојРІ°№П';
  TeeMsg_GalleryBarJoin     :='Єш±шіs±µ№П';
  TeeMsg_GallerySmith       :='Ґv±Kґµ№П';
  TeeMsg_GalleryPyramid     :='Ё¤А@№П';
  TeeMsg_GalleryMap         :='¦a№П';

  TeeMsg_PolyDegreeRange    :='Polynomial degree ҐІ¶·¦м©у 1 Ём 20 ¤§¶Ў';
  TeeMsg_AnswerVectorIndex   :='Answer Vector ЇБ¤Ю­ИҐІ¶·¦м©у 1 Ём %d ¤§¶Ў';
  TeeMsg_FittingError        :='µLЄk№п¦м';
  TeeMsg_PeriodRange         :='©PґБҐІ¶·¤j©у©ОµҐ©у№s';
  TeeMsg_ExpAverageWeight    :='ExpAverage Weight ҐІ¶·¦м©у 0 Ём 1 ¤§¶Ў';
  TeeMsg_GalleryErrorBar     :='»~®t±ш№П';
  TeeMsg_GalleryError        :='»~®t№П';
  TeeMsg_GalleryHighLow      :='°Є§C№П';
  TeeMsg_FunctionMomentum    :='Momentum';
  TeeMsg_FunctionMomentumDiv :='Momentum?Div.';
  TeeMsg_FunctionExpAverage  :='Exp. Avg.';
  TeeMsg_FunctionMovingAverage:='Moving Avg.';
  TeeMsg_FunctionExpMovAve   :='Exp. Mov. Avg.';
  TeeMsg_FunctionRSI         :='R.S.I.';
  TeeMsg_FunctionCurveFitting:='Curve Fitting';
  TeeMsg_FunctionTrend       :='Trend';
  TeeMsg_FunctionExpTrend    :='Exp. Trend';
  TeeMsg_FunctionLogTrend    :='Log. Trend';
  TeeMsg_FunctionCumulative  :='Cumulative';
  TeeMsg_FunctionStdDeviation:='StdDeviation';
  TeeMsg_FunctionBollinger   :='Bollinger';
  TeeMsg_FunctionRMS         :='Root Mean Sq.';
  TeeMsg_FunctionMACD        :='MACD';
  TeeMsg_FunctionStochastic  :='Stochastic';
  TeeMsg_FunctionADX         :='ADX';

  TeeMsg_FunctionCount       :='јЖ¶q';
  TeeMsg_LoadChart           :='¶}±Т TeeChart...';
  TeeMsg_SaveChart           :='Аx¦s TeeChart...';
  TeeMsg_TeeFiles            :='TeeChart Pro АЙ®Ч';

  TeeMsg_GallerySamples      :='ЁдҐ¦';
  TeeMsg_GalleryStats        :='ІО­p';

  TeeMsg_CannotFindEditor    :='µLЄk§дЁм§З¦CЄєЅsїиµшµЎ: %s';


  TeeMsg_CannotLoadChartFromURL:='їщ»~ЅX: %d ±qҐH¤Uєф§}¤Uёь№ПЄн: %s';
  TeeMsg_CannotLoadSeriesDataFromURL:='їщ»~ЅX: %d ±qҐH¤Uєф§}¤Uёь§З¦Cёк®Ж: %s';

  TeeMsg_Test                :='ґъёХ...';

  TeeMsg_ValuesDate          :='¤йґБ';
  TeeMsg_ValuesOpen          :='¶}±Т';
  TeeMsg_ValuesHigh          :='°Є';
  TeeMsg_ValuesLow           :='§C';
  TeeMsg_ValuesClose         :='Гці¬';
  TeeMsg_ValuesOffset        :='°ѕІѕ';
  TeeMsg_ValuesStdError      :='јР·З»~®t';

  TeeMsg_Grid3D              :='3DЄн®ж';

  TeeMsg_LowBezierPoints     :='BezierЄєВIјЖҐІ¶·¤j©у 1';

  { TeeCommander component... }

  TeeCommanMsg_Normal   :='Ґї±`';
  TeeCommanMsg_Edit     :='Ѕsїи';
  TeeCommanMsg_Print    :='¦C¦L';
  TeeCommanMsg_Copy     :='ЅЖ»s';
  TeeCommanMsg_Save     :='Аx¦s';
  TeeCommanMsg_3D       :='3D';

  TeeCommanMsg_Rotating :='±ЫВа: %d?¤W¤ЙґT«Ч: %d';
  TeeCommanMsg_Rotate   :='±ЫВа';

  TeeCommanMsg_Moving   :='¤фҐ­°ѕІѕ: %d ««ЄЅ°ѕІѕ: %d';
  TeeCommanMsg_Move     :='Іѕ°К';

  TeeCommanMsg_Zooming  :='БY©с: %d %%';
  TeeCommanMsg_Zoom     :='БY©с';

  TeeCommanMsg_Depthing :='3D: %d %%';
  TeeCommanMsg_Depth    :='І`«Ч';

  TeeCommanMsg_Chart    :='№ПЄн';
  TeeCommanMsg_Panel    :='­±ЄO';

  TeeCommanMsg_RotateLabel:='©м¦І %s ЁУ±ЫВа';
  TeeCommanMsg_MoveLabel  :='©м¦І %s ЁУІѕ°К';
  TeeCommanMsg_ZoomLabel  :='©м¦І %s ЁУБY©с';
  TeeCommanMsg_DepthLabel :='©м¦І %s ЁУЕЬ§у 3D ¤j¤p';

  TeeCommanMsg_NormalLabel:='©м¦ІҐЄБдЁУБY©с, ҐkБдЁУВа°К';
  TeeCommanMsg_NormalPieLabel:='©м¦І»жЄ¬¤єЄє¤щ¶фЁУ±NҐ¦¤АёС';

  TeeCommanMsg_PieExploding :='¤щ¶ф: %d ¤АёС: %d %%';

  TeeMsg_TriSurfaceLess:='јРВIјЖ¶qҐІ¶·¤j©у©ОµҐ©у 4';
  TeeMsg_TriSurfaceAllColinear:='ҐюіЎ¦@¦P©Кёк®ЖЄєјРВI';
  TeeMsg_TriSurfaceSimilar:='¬ЫЄсВI - µLЄk°х¦ж';
  TeeMsg_GalleryTriSurface:='¤TЁ¤­±';

  TeeMsg_AllSeries :='ҐюіЎ§З¦C';
  TeeMsg_Edit      :='Ѕsїи';

  TeeMsg_GalleryFinancial    :='°]ёg';

  TeeMsg_CursorTool    :='«ьјР';
  TeeMsg_DragMarksTool :='©м¦ІјР»x';
  TeeMsg_AxisArrowTool :='¶bЅbАY';
  TeeMsg_DrawLineTool  :='µeЅu';
  TeeMsg_NearestTool   :='іМЄсВI';
  TeeMsg_ColorBandTool :='ГC¦в±a';
  TeeMsg_ColorLineTool :='ГC¦вЅu';
  TeeMsg_RotateTool    :='±ЫВа';
  TeeMsg_ImageTool     :='№П®Ч';
  TeeMsg_MarksTipTool  :='јР»x»Ў©ъ';

  TeeMsg_CantDeleteAncestor  :='µLЄkІѕ°Ј­м©lЄ«Ґу';

  TeeMsg_Load            :='ЕЄЁъ...';
  TeeMsg_NoSeriesSelected:='ЁГҐјїпЁъҐф¦у§З¦C';

  { TeeChart Actions }
  TeeMsg_CategoryChartActions  :='№ПЄн';
  TeeMsg_CategorySeriesActions :='№ПЄнЄє§З¦C';

  TeeMsg_Action3D               :='&3D';
  TeeMsg_Action3DHint           :='¤Бґ« 2D / 3D';
  TeeMsg_ActionSeriesActive     :='°_°К(&A)';
  TeeMsg_ActionSeriesActiveHint :='ЕгҐЬ / БфВГ §З¦C';
  TeeMsg_ActionEditHint         :='Ѕsїи№ПЄн';
  TeeMsg_ActionEdit             :='Ѕsїи(&E)...';
  TeeMsg_ActionCopyHint         :='ЅЖ»sЁм°Е¶KГЇ';
  TeeMsg_ActionCopy             :='ЅЖ»s(&C)';
  TeeMsg_ActionPrintHint        :='№wДэ¦C¦L№ПЄн';
  TeeMsg_ActionPrint            :='¦C¦L(&P)...';
  TeeMsg_ActionAxesHint         :='ЕгҐЬ / БфВГ ¶b';
  TeeMsg_ActionAxes             :='¶b(&A)';
  TeeMsg_ActionGridsHint        :='ЕгҐЬ / БфВГ Єн®ж';
  TeeMsg_ActionGrids            :='Єн®ж(&G)';
  TeeMsg_ActionLegendHint       :='ЕгҐЬ / БфВГ №ПЁТ';
  TeeMsg_ActionLegend           :='№ПЁТ(&L)';
  TeeMsg_ActionSeriesEditHint   :='Ѕsїи№ПЁТ';
  TeeMsg_ActionSeriesMarksHint  :='ЕгҐЬ / БфВГ §З¦CјР»x';
  TeeMsg_ActionSeriesMarks      :='јР»x(&M)';
  TeeMsg_ActionSaveHint         :='Аx¦s№ПЄн';
  TeeMsg_ActionSave             :='Аx¦s(&S)...';

  TeeMsg_CandleBar              :='Єш±ш';
  TeeMsg_CandleNoOpen           :='µL¶}±Т';
  TeeMsg_CandleNoClose          :='µLГці¬';
  TeeMsg_NoLines                :='µLЅu±ш';
  TeeMsg_NoHigh                 :='µL°Є';
  TeeMsg_NoLow                  :='µL§C';
  TeeMsg_ColorRange             :='ГC¦вЅdіт';
  TeeMsg_WireFrame              :='®Ш¬[Ѕu';
  TeeMsg_DotFrame               :='®Ш¬[ВI';
  TeeMsg_Positions              :='¦мёm';
  TeeMsg_NoGrid                 :='µLЄн®ж';
  TeeMsg_NoPoint                :='µLјРВI';
  TeeMsg_NoLine                 :='µLЅu±ш';
  TeeMsg_Labels                 :='јРЕТ';
  TeeMsg_NoCircle               :='µL¶к°й';
  TeeMsg_Lines                  :='Ѕu±ш';
  TeeMsg_Border                 :='ГдЅt';

  TeeMsg_SmithResistance      :='Єэ¤O';
  TeeMsg_SmithReactance       :='¤O§Ь';
  
  TeeMsg_Column               :='Дж¦м';

  TeeMsg_Separator            :='¤А№jІЕё№';
  TeeMsg_FunnelSegment        :='¤щ¬q ';
  TeeMsg_FunnelSeries         :='є|¤ж№П';
  TeeMsg_FunnelPercent        :='0.00 %';
  TeeMsg_FunnelExceed         :='¶WҐX­­ГB';
  TeeMsg_FunnelWithin         :=' ¦b­­ГB¤§¤є';
  TeeMsg_FunnelBelow          :=' ©О§у§C©у­­ГB';
  TeeMsg_CalendarSeries       :='¤лѕд';
  TeeMsg_DeltaPointSeries     :='¤Tё}јРВI(Delta)';
  TeeMsg_ImagePointSeries     :='№П®ЧјРВI';
  TeeMsg_ImageBarSeries       :='№П®ЧЄш±ш';
  TeeMsg_SeriesTextFieldZero  :='SeriesText: Field index ҐІ¶·¤j¶· 0';

  {$IFDEF TEEOCX}
  TeeMsg_ActiveXVersion      := 'ActiveX Є©Ґ» ' + AXVer;
  TeeMsg_ActiveXCannotImport := 'µLЄk±q %s ёь¤JTeeChart ';
  TeeMsg_ActiveXVerbPrint    := '№wДэ¦C¦L(&P)...';
  TeeMsg_ActiveXVerbExport   := '¶ЧҐX(&x)...';
  TeeMsg_ActiveXVerbImport   := '¶Ч¤J(&I)...';
  TeeMsg_ActiveXVerbHelp     := '»Ў©ъ(&H)...';
  TeeMsg_ActiveXVerbAbout    := 'Гц©у TeeChart(&A) ...';
  TeeMsg_ActiveXError        := 'TeeChart: їщ»~ҐNЅX: %d ¤Uёь: %s';

  // Pending:
  TeeMsg_DatasourceError     := 'TeeChart DataSource is not a Series or RecordSet';
  TeeMsg_SeriesTextSrcError  := 'Invalid Series type';
  TeeMsg_AxisTextSrcError    := 'Invalid Axis type';
  TeeMsg_DelSeriesDatasource := 'Are you sure you want to delete %s ?';
  TeeMsg_OCXNoPrinter        := 'No default printer installed.';
  TeeMsg_ActiveXPictureNotValid:='Picture not valid';
  {$ENDIF}
end;

Procedure TeeCreateChinese;
begin
  if not Assigned(TeeChineseLanguage) then
  begin
    TeeChineseLanguage:=TLanguageStrings.Create;
    TeeChineseLanguage.Text:=

'GRADIENT EDITOR=єҐ±mЅsїиѕ№'+NewLine+
'GRADIENT=єҐ±m'+NewLine+
'DIRECTION=¤и¦V'+NewLine+
'VISIBLE=ЕгҐЬ'+NewLine+
'TOP BOTTOM=¤W¦Ь¤U'+NewLine+
'BOTTOM TOP=¤U¦Ь¤W'+NewLine+
'LEFT RIGHT=ҐЄ¦ЬҐk'+NewLine+
'RIGHT LEFT=Ґk¦ЬҐЄ'+NewLine+
'FROM CENTER=±q¤¤ҐЎ'+NewLine+
'FROM TOP LEFT=±qҐЄ¤W'+NewLine+
'FROM BOTTOM LEFT=±qҐЄ¤U'+NewLine+
'OK=ЅT©w'+NewLine+
'CANCEL=Ёъ®ш'+NewLine+
'COLORS=ГC¦в'+NewLine+
'START=¶}©l'+NewLine+
'MIDDLE=¤¤¶Ў'+NewLine+
'END=µІ§ф'+NewLine+
'SWAP=ґАґ«'+NewLine+
'NO MIDDLE=µL¤¤¶Ў'+NewLine+
'TEEFONT EDITOR=TeeFont Ѕsїи'+NewLine+
'INTER-CHAR SPACING=¦rҐА¶Ў№j'+NewLine+
'FONT=¦r«¬'+NewLine+
'SHADOW=і±јv'+NewLine+
'HORIZ. SIZE=¤фҐ­¤j¤p'+NewLine+
'VERT. SIZE=««ЄЅ¤j¤p'+NewLine+
'COLOR=ГC¦в'+NewLine+
'OUTLINE=Ѕь№ш'+NewLine+
'OPTIONS=їп¶µ'+NewLine+
'FORMAT=®ж¦Ў'+NewLine+
'TEXT=¤е¦r'+NewLine+
'POSITION=¦мёm'+NewLine+
'LEFT=ҐЄ'+NewLine+
'TOP=¤W'+NewLine+
'AUTO=¦Ы°К'+NewLine+
'CUSTOM=¦Ы©w'+NewLine+
'LEFT TOP=ҐЄ¤W'+NewLine+
'LEFT BOTTOM=ҐЄ¤U'+NewLine+
'RIGHT TOP=Ґk¤W'+NewLine+
'RIGHT BOTTOM=Ґk¤U'+NewLine+
'MULTIPLE AREAS=¦h­±їn'+NewLine+
'NONE=µL'+NewLine+
'STACKED=°пїn'+NewLine+
'STACKED 100%=°пїn 100%'+NewLine+
'AREA=­±їn'+NewLine+
'PATTERN=ЄбЇѕ'+NewLine+
'STAIRS=¶Ґ±и'+NewLine+
'SOLID=№кЅu'+NewLine+
'CLEAR=іz©ъ'+NewLine+
'HORIZONTAL=ѕоЅu'+NewLine+
'VERTICAL=ЄЅЅu'+NewLine+
'DIAGONAL=±ЧЅu'+NewLine+
'B.DIAGONAL=¤П±ЧЅu'+NewLine+
'CROSS=¤Q¦r'+NewLine+
'DIAG.CROSS=¤eЅu'+NewLine+
'AREA LINES=­±їnЅu±ш'+NewLine+
'BORDER=ГдЅt'+NewLine+
'INVERTED=ДA­Л'+NewLine+
'COLOR=ГC¦в'+NewLine+
'COLOR EACH=¦U§O¦в'+NewLine+
'ORIGIN=¤¤¤ЯВI'+NewLine+
'USE ORIGIN=ЁПҐО¤¤¤ЯВI'+NewLine+
'WIDTH=јe«Ч'+NewLine+
'HEIGHT=°Є«Ч'+NewLine+
'AXIS=¶b'+NewLine+
'LENGTH=Єш«Ч'+NewLine+
'POSITION=¦мёm'+NewLine+
'SCROLL=±І°К'+NewLine+
'START=¶}©l'+NewLine+
'END=µІ§ф'+NewLine+
'BOTH=ЁвЄМ'+NewLine+
'AXIS INCREMENT=¶bЄє»јјW­И'+NewLine+
'INCREMENT=Increment'+NewLine+
'INCREMENT=»јјW'+NewLine+
'STANDARD=јР·З'+NewLine+
'ONE MILLISECOND=¤@І@¬н'+NewLine+
'ONE SECOND=¤@¬н'+NewLine+
'FIVE SECONDS=¤­¬н'+NewLine+
'TEN SECONDS=¤Q¬н'+NewLine+
'FIFTEEN SECONDS=¤Q¤­¬н'+NewLine+
'THIRTY SECONDS=¤T¤Q¬н'+NewLine+
'ONE MINUTE=¤@¤АДБ'+NewLine+
'FIVE MINUTES=¤­¤АДБ'+NewLine+
'TEN MINUTES=¤Q¤АДБ'+NewLine+
'FIFTEEN MINUTES=¤Q¤­¤АДБ'+NewLine+
'THIRTY MINUTES=¤T¤Q¤АДБ'+NewLine+
'ONE HOUR=¤@¤p®Й'+NewLine+
'TWO HOURS=Ёв¤p®Й'+NewLine+
'SIX HOURS=¤»¤p®Й'+NewLine+
'TWELVE HOURS=¤Q¤G¤p®Й'+NewLine+
'ONE DAY=¤@¤С'+NewLine+
'TWO DAYS=Ёв¤С'+NewLine+
'THREE DAYS=¤T¤С'+NewLine+
'ONE WEEK=¤@В§«ф'+NewLine+
'HALF MONTH=Ґb­У¤л'+NewLine+
'ONE MONTH=¤@­У¤л'+NewLine+
'TWO MONTHS=Ёв­У¤л'+NewLine+
'THREE MONTHS=¤T­У¤л'+NewLine+
'FOUR MONTHS=Ґ|­У¤л'+NewLine+
'SIX MONTHS=¤»­У¤л'+NewLine+
'ONE YEAR=¤@¦~'+NewLine+
'EXACT DATE TIME=єлЅT¤йґБ®Й¶Ў'+NewLine+
'AXIS MAXIMUM AND MINIMUM=¶bЄєіМ¤jіМ¤p­И'+NewLine+
'VALUE=јЖ­И'+NewLine+
'TIME=®Й¶Ў'+NewLine+
'LEFT AXIS=ҐЄ¶b'+NewLine+
'RIGHT AXIS=Ґk¶b'+NewLine+
'TOP AXIS=¤W¶b'+NewLine+
'BOTTOM AXIS=¤U¶b'+NewLine+
'% BAR WIDTH=% Єш±шјe«Ч'+NewLine+
'STYLE=јЛ¦Ў'+NewLine+
'% BAR OFFSET=% Єш±ш°ѕІѕ'+NewLine+
'RECTANGLE=Їx§О'+NewLine+
'PYRAMID=Ё¤А@§О'+NewLine+
'INVERT. PYRAMID=¤ПЁ¤А@§О'+NewLine+
'CYLINDER=¶к¬W§О'+NewLine+
'ELLIPSE=ѕт¶к§О'+NewLine+
'ARROW=ЅbАY'+NewLine+
'RECT. GRADIENT=єҐ±mЇx§О'+NewLine+
'CONE=¶кА@§О'+NewLine+
'DARK BAR 3D SIDES=3D ©ъ·tЄш±ш'+NewLine+
'BAR SIDE MARGINS=Єш±ш­±ЄєГд¬Й'+NewLine+
'AUTO MARK POSITION=¦Ы°КјР»x¦мёm'+NewLine+
'GRADIENT=єҐ±m'+NewLine+
'JOIN=іs±µ'+NewLine+
'DATASET=ёк®ЖІХ'+NewLine+
'APPLY=®MҐО'+NewLine+
'SOURCE=ЁУ·Ѕ'+NewLine+
'COLORS=ГC¦в'+NewLine+
'MONOCHROME=іж¦в'+NewLine+
'DEFAULT=№wі]'+NewLine+
'2 (1 BIT)=Вщ¦в (1¦м¤ё)'+NewLine+
'16 (4 BIT)=16¦в (4¦м¤ё)'+NewLine+
'256 (8 BIT)=256¦в (8¦м¤ё)'+NewLine+
'32768 (15 BIT)=32768¦в (15¦м¤ё)'+NewLine+
'65536 (16 BIT)=65536¦в (16¦м¤ё)'+NewLine+
'16M (24 BIT)=16M¦в (24¦м¤ё)'+NewLine+
'16M (32 BIT)=16M¦в (32¦м¤ё)'+NewLine+
'MEDIAN=¤¤ҐЎЅu'+NewLine+
'WHISKER=ДІЕЅЅu'+NewLine+
'PATTERN COLOR EDITOR=ЄбЇѕГC¦вЅsїи'+NewLine+
'IMAGE=№П®Ч'+NewLine+
'SOLID=№к¦в'+NewLine+
'NONE=іz©ъ'+NewLine+
'BACK DIAGONAL=¤П±ЧЅu'+NewLine+
'DIAGONAL CROSS=¤eЅu'+NewLine+
'FILL 80%=¶сєЎ 80%'+NewLine+
'FILL 60%=¶сєЎ 60%'+NewLine+
'FILL 40%=¶сєЎ 40%'+NewLine+
'FILL 20%=¶сєЎ 20%'+NewLine+
'FILL 10%=¶сєЎ 10%'+NewLine+
'ZIG ZAG=їчѕ¦Є¬'+NewLine+
'VERTICAL SMALL=¤pЄЅЅu'+NewLine+
'HORIZ. SMALL=¤pѕоЅu'+NewLine+
'DIAG. SMALL=¤p±ЧЅu'+NewLine+
'BACK DIAG. SMALL=¤p¤П±ЧЅu'+NewLine+
'CROSS SMALL=¤p¤Q¦r'+NewLine+
'DIAG. CROSS SMALL=¤p¤eЅu'+NewLine+
'DAYS=¤СјЖ'+NewLine+
'WEEKDAYS=¤u§@¤й'+NewLine+
'TODAY=¤µ¤С'+NewLine+
'SUNDAY=¬PґБ¤й'+NewLine+
'TRAILING=¤§«б'+NewLine+
'MONTHS=¤лҐч'+NewLine+
'LINES=Ѕu±ш'+NewLine+
'SHOW WEEKDAYS=ЕгҐЬ¤u§@¤й'+NewLine+
'UPPERCASE=¤jјg'+NewLine+
'TRAILING DAYS=¤§«б¤СјЖ'+NewLine+
'SHOW TODAY=ЕгҐЬ¤µ¤С'+NewLine+
'SHOW MONTHS=ЕгҐЬ¤лҐч'+NewLine+
'UPPERCASE=¤jјg'+NewLine+
'CANDLE WIDTH=АлҐъјe«Ч'+NewLine+
'STYLE=јЛ¦Ў'+NewLine+
'STICK=ґОЄ¬'+NewLine+
'BAR=±шЄ¬'+NewLine+
'OPEN CLOSE=¶}±ТГці¬'+NewLine+
'UP CLOSE=Гці¬¤W¤и'+NewLine+
'DOWN CLOSE=Гці¬¤U¤и'+NewLine+
'SHOW OPEN=ЕгҐЬ¶}¤f'+NewLine+
'SHOW CLOSE=ЕгҐЬГц¤f'+NewLine+
'BORDER=ГдЅt'+NewLine+
'DRAW 3D=3D Гёµe'+NewLine+
'DARK 3D=3D ©ъ·t'+NewLine+
'EDITING=Ѕsїи'+NewLine+
'CHART=№ПЄн'+NewLine+
'SERIES=§З¦C'+NewLine+
'DATA=ёк®Ж'+NewLine+
'TOOLS=¤uЁг'+NewLine+
'EXPORT=¶ЧҐX'+NewLine+
'PRINT=¦C¦L'+NewLine+
'GENERAL=¤@Їл'+NewLine+
'AXIS=¶b'+NewLine+
'TITLES=јРГD'+NewLine+
'LEGEND=№ПЁТ'+NewLine+
'PANEL=­±ЄO'+NewLine+
'PAGING=¤А­¶'+NewLine+
'WALLS=ѕАЄO'+NewLine+
'3D=3D'+NewLine+
'ADD=·sјW'+NewLine+
'DELETE=Іѕ°Ј'+NewLine+
'TITLE=јРГD'+NewLine+
'CLONE=ЅЖ»s'+NewLine+
'CHANGE=ЕЬ§у'+NewLine+
'HELP=»Ў©ъ'+NewLine+
'CLOSE=Гці¬'+NewLine+
'SERIES=§З¦C'+NewLine+
'TEECHART PRINT PREVIEW=TeeChart №wДэ¦C¦L'+NewLine+
'PRINTER=¦LЄнѕч'+NewLine+
'SETUP=і]©w'+NewLine+
'PRINT=¦C¦L'+NewLine+
'ORIENTATION=¤и¦V'+NewLine+
'PORTRAIT=Бa¦V'+NewLine+
'LANDSCAPE=ѕо¦V'+NewLine+
'MARGINS (%)=Гд¬Й (%)'+NewLine+
'DETAIL=ІУё`'+NewLine+
'MORE=¦h'+NewLine+
'NORMAL=Ґї±`'+NewLine+
'RESET MARGINS=­«і]Гд¬Й'+NewLine+
'VIEW MARGINS=ЕгҐЬГд¬Й'+NewLine+
'PROPORTIONAL=¦ЁҐї¤с'+NewLine+
'TEECHART PRINT PREVIEW=TeeChart №wДэ¦C¦L'+NewLine+
'STYLE=јЛ¦Ў'+NewLine+
'TEXT=¤е¦r'+NewLine+
'CIRCLE=¶к§О'+NewLine+
'VERTICAL LINE=ЄЅЅu'+NewLine+
'HORIZ. LINE=ѕоЅu'+NewLine+
'TRIANGLE=¤TЁ¤§О'+NewLine+
'INVERT. TRIANGLE=¤П¤TЁ¤§О'+NewLine+
'LINE=Ѕu±ш'+NewLine+
'DIAMOND=µЩ§О'+NewLine+
'CUBE=ҐЯ¤иЕй'+NewLine+
'DIAGONAL CROSS=Ґж¤e'+NewLine+
'STAR=¬P§О'+NewLine+
'BORDER=ГдЅt'+NewLine+
'TRANSPARENT=іz©ъ'+NewLine+
'HORIZ. ALIGNMENT=¤фҐ­№п»ф'+NewLine+
'LEFT=¦VҐЄ'+NewLine+
'CENTER=ёm¤¤'+NewLine+
'RIGHT=¦VҐk'+NewLine+
'ROUND RECTANGLE=¶кЁ¤Їx§О'+NewLine+
'ALIGNMENT=№п»ф'+NewLine+
'TOP=¦V¤W'+NewLine+
'BOTTOM=¦V¤U'+NewLine+
'LEFT=ҐЄ'+NewLine+
'RIGHT=:Ґk'+NewLine+
'TOP=¤W'+NewLine+
'BOTTOM=¤U'+NewLine+
'UNITS=іж¦м'+NewLine+
'PIXELS=№іЇА'+NewLine+
'AXIS ORIGIN=¶b¤¤¤ЯВI'+NewLine+
'ROTATION=±ЫВа'+NewLine+
'CIRCLED=Ґї¶к§О'+NewLine+
'3 DIMENSIONS=3D ®ДЄG'+NewLine+
'RADIUS=Ґb®|'+NewLine+
'HORIZONTAL=¤фҐ­'+NewLine+
'VERTICAL=««ЄЅ'+NewLine+
'COLOR=ГC¦в'+NewLine+
'ANGLE INCREMENT=Ё¤«Ч»јјW'+NewLine+
'RADIUS INCREMENT=Ґb®|»јјW'+NewLine+
'CLOSE CIRCLE=Гці¬¶к§О'+NewLine+
'PEN=Гёµ§'+NewLine+
'CIRCLE=¶к§О'+NewLine+
'PATTERN=ЄбЇѕ'+NewLine+
'LABELS=јРЕТ'+NewLine+
'ROTATED=±ЫВа'+NewLine+
'CLOCKWISE=¶¶®ЙДБ'+NewLine+
'INSIDE=¤єіЎ'+NewLine+
'ROMAN=Г№°Ё'+NewLine+
'HOURS=¤p®Й'+NewLine+
'MINUTES=¤АДБ'+NewLine+
'SECONDS=¬нјЖ'+NewLine+
'RADIUS=Ґb®|'+NewLine+
'START VALUE=¶}©l­И'+NewLine+
'END VALUE=µІ§ф­И'+NewLine+
'TRANSPARENCY=іz©ъ'+NewLine+
'DRAW BEHIND=µe¦b¤Uјh'+NewLine+
'COLOR MODE=ГC¦вјТ¦Ў'+NewLine+
'STEPS=°П¬q'+NewLine+
'STYLE=єШГю'+NewLine+
'RANGE=Ѕdіт'+NewLine+
'PALETTE=ЅХ¦вЅL'+NewLine+
'PALE=ІLІH'+NewLine+
'STRONG=±jЇP'+NewLine+
'GRID SIZE=®ж¤l¤j¤p'+NewLine+
'X=X'+NewLine+
'Z=Z'+NewLine+
'DEPTH=І`«Ч'+NewLine+
'IRREGULAR=¤ЈіW«hЄє'+NewLine+
'GRID=Єн®ж'+NewLine+
'VALUE=јЖ­И'+NewLine+
'ALLOW DRAG=Ґi©м¦І'+NewLine+
'VERTICAL POSITION=««ЄЅ¦мёm'+NewLine+
'LEVELS POSITION=јh¦ё¦мёm'+NewLine+
'LEVELS=јh¦ё'+NewLine+
'NUMBER=јЖ¦r'+NewLine+
'LEVEL=јh¦ё'+NewLine+
'AUTOMATIC=¦Ы°К'+NewLine+
'COLOR EACH=¦U§O¦в'+NewLine+
'STYLE=јЛ¦Ў'+NewLine+
'HORIZONTAL=¤фҐ­'+NewLine+
'VERTICAL=««ЄЅ'+NewLine+
'SNAP=¶Ў№jІѕ°К'+NewLine+
'FOLLOW MOUSE=ётАH·Ж№«'+NewLine+
'STACK=°пїn'+NewLine+
'HEIGHT 3D=3D °Є«Ч'+NewLine+
'LINE MODE=Ѕu±шјТ¦Ў'+NewLine+
'INVERTED=ДA­Л'+NewLine+
'DARK 3D=3D ©ъ·t'+NewLine+
'OVERLAP=­«Е|'+NewLine+
'STACK=°пїn'+NewLine+
'STACK 100%=°пїn 100%'+NewLine+
'CLICKABLE=ҐiВIїп'+NewLine+
'LABELS=јРЕТ'+NewLine+
'AVAILABLE=¦іГц¶µҐШ'+NewLine+
'SELECTED=¤wїп¶µҐШ'+NewLine+
'DATASOURCE=ёк®ЖЁУ·Ѕ'+NewLine+
'GROUP BY=¤АГю'+NewLine+
'CALC=­pєв'+NewLine+
'OF=¤§'+NewLine+
'SUM=Б`­p'+NewLine+
'COUNT=јЖ¶q'+NewLine+
'HIGH=іМ°Є'+NewLine+
'LOW=іМ§C'+NewLine+
'AVG=Ґ­§Ў'+NewLine+
'HOUR=¤p®Й'+NewLine+
'DAY=¤С'+NewLine+
'WEEK=В§«ф'+NewLine+
'WEEKDAY=¤u§@¤й'+NewLine+
'MONTH=¤л'+NewLine+
'QUARTER=©u'+NewLine+
'YEAR=¦~'+NewLine+
'HOLE %=¬} %'+NewLine+
'RESET POSITIONS=­«і]¦мёm'+NewLine+
'MOUSE BUTTON=·Ж№««цБд'+NewLine+
'LEFT=ҐЄБд'+NewLine+
'RIGHT=ҐkБд'+NewLine+
'MIDDLE=¤¤Бд'+NewLine+
'ENABLE DRAWING=±ТҐОГёµe'+NewLine+
'ENABLE SELECT=±ТҐОїпѕЬ'+NewLine+
'ENHANCED=јW±j®ж¦Ў'+NewLine+
'ERROR WIDTH=»~®tјe«Ч'+NewLine+
'WIDTH UNITS=јe«Чіж¦м'+NewLine+
'PERCENT=¦К¤А¤с'+NewLine+
'PIXELS=№іЇА'+NewLine+
'RIGHT=Ґk'+NewLine+
'LEFT AND RIGHT=ҐЄ»PҐk'+NewLine+
'TOP AND BOTTOM=¤W»P¤U'+NewLine+
'BORDER EDITOR=Гёµ§Ѕsїи'+NewLine+
'DASH=№кЅu'+NewLine+
'DOT=µкЅu'+NewLine+
'DASH DOT=ВIЅu'+NewLine+
'DASH DOT DOT=µкВIЅu'+NewLine+
'DASH=µкЅu'+NewLine+
'DOT=ВIЅu'+NewLine+
'DASH DOT=µкВIЅu'+NewLine+
'DASH DOT DOT=µкВIВIЅu'+NewLine+
'CALCULATE EVERY=­pєвЁC­У'+NewLine+
'ALL POINTS=©Т¦іјРВI'+NewLine+
'NUMBER OF POINTS=јРВIјЖ¶q'+NewLine+
'RANGE OF VALUES=јЖ­ИЅdіт'+NewLine+
'ALIGNMENT=№п»ф'+NewLine+
'FIRST=іМЄм'+NewLine+
'CENTER=¤¤¶Ў'+NewLine+
'LAST=іМ«б'+NewLine+
'TEEPREVIEW EDITOR=№wДэЅsїи'+NewLine+
'ALLOW MOVE=ҐiІѕ°К'+NewLine+
'ALLOW RESIZE=ҐiБY©с'+NewLine+
'DRAG IMAGE=©м¦І№П®Ч'+NewLine+
'AS BITMAP=¬°ВI°}№П'+NewLine+
'SHOW IMAGE=ЕгҐЬ№П®Ч'+NewLine+
'PORTRAIT=Бa¦V'+NewLine+
'LANDSCAPE=ѕо¦V'+NewLine+
'MARGINS=Гд¬Й'+NewLine+
'SIZE=¤j¤p'+NewLine+
'3D %=3D %'+NewLine+
'ZOOM=БY©с'+NewLine+
'ELEVATION=¤Й«Ч'+NewLine+
'100%=100%'+NewLine+
'HORIZ. OFFSET=¤фҐ­°ѕІѕ'+NewLine+
'VERT. OFFSET=««ЄЅ°ѕІѕ'+NewLine+
'PERSPECTIVE=іzµшІ`«Ч'+NewLine+
'ANGLE=Ё¤«Ч'+NewLine+
'ORTHOGONAL=ЄЅЁ¤№П'+NewLine+
'ZOOM TEXT=БY©с¤е¦r'+NewLine+
'SCALES=Ёи«Ч'+NewLine+
'TITLE=јРГD'+NewLine+
'TICKS=°Oё№'+NewLine+
'MINOR=¦ё­n'+NewLine+
'MAXIMUM=іМ¤j­И'+NewLine+
'MINIMUM=іМ¤p­И'+NewLine+
'(MAX)=(max)'+NewLine+
'(MIN)=(min)'+NewLine+
'DESIRED INCREMENT=»ЭЁDЄє»јјW­И'+NewLine+
'(INCREMENT)=(increment)'+NewLine+
'LOG BASE=№пјЖ©і'+NewLine+
'LOGARITHMIC=±ТҐО№пјЖ(Log)'+NewLine+
'AUTO=¦Ы°К'+NewLine+
'CHANGE=ЕЬ§у'+NewLine+
'TITLE=јРГD'+NewLine+
'ANGLE=Ё¤«Ч'+NewLine+
'MIN. SEPARATION %=іМ¤p¤АВч %'+NewLine+
'VISIBLE=ЕгҐЬ'+NewLine+
'MULTI-LINE=¦h¦ж'+NewLine+
'LABEL ON AXIS=¦b¶b¤W'+NewLine+
'ROUND FIRST=Ґэ±Л¤J­И'+NewLine+
'AUTO=¦Ы°К'+NewLine+
'MARK=°Oё№'+NewLine+
'LABELS FORMAT=јРЕТ®ж¦Ў'+NewLine+
'EXPONENTIAL=«ьјЖ(Exponential)'+NewLine+
'DEFAULT ALIGNMENT=№wі]№п»ф'+NewLine+
'LEN=Єш«Ч'+NewLine+
'TICKS=°Oё№'+NewLine+
'INNER=¤єіЎ'+NewLine+
'AT LABELS ONLY=Ґu¦bјРЕТ'+NewLine+
'CENTERED=ёm¤¤'+NewLine+
'COUNT=јЖ¶q'+NewLine+
'TICKS=°Oё№'+NewLine+
'POSITION %=¦мёm %'+NewLine+
'START %=¶}©l %'+NewLine+
'END %=µІ§ф %'+NewLine+
'OTHER SIDE=Ґt¤@­±'+NewLine+
'AXES=¶b'+NewLine+
'VISIBLE=ЕгҐЬ'+NewLine+
'BEHIND=¤Uјh'+NewLine+
'CLIP POINTS=ЕгҐЬЅdіт¤є'+NewLine+
'PRINT PREVIEW=№wДэ¦C¦L'+NewLine+
'ZOOM=БY©с'+NewLine+
'SCROLL=±І°К'+NewLine+
'STEPS=°П¬q'+NewLine+
'MINIMUM PIXELS=іМ¤ЦВIјЖ'+NewLine+
'DIRECTION=¤и¦м'+NewLine+
'MOUSE BUTTON=·Ж№«Бд'+NewLine+
'ALLOW=¤№і\'+NewLine+
'ANIMATED=°Кµe'+NewLine+
'PEN=Гёµ§'+NewLine+
'PATTERN=ЄбЇѕ'+NewLine+
'ALLOW SCROLL=¤№і\±І°К'+NewLine+
'NONE=µL'+NewLine+
'BOTH=ЁвЄМ'+NewLine+
'TEEOPENGL EDITOR=TeeOpenGL Ѕsїи'+NewLine+
'AMBIENT LIGHT=Аф№Т«G«Ч'+NewLine+
'SHININESS=ҐъїA'+NewLine+
'FONT 3D DEPTH=3D ¦r«¬І`«Ч'+NewLine+
'ACTIVE=¦і®Д'+NewLine+
'FONT OUTLINES=¦r«¬Ѕь№ш'+NewLine+
'SMOOTH SHADING=Ґ­·ЖґyГёі±јv'+NewLine+
'LIGHT=їOҐъ'+NewLine+
'Y=Y'+NewLine+
'INTENSITY=±jЇP«Ч'+NewLine+
'BEVEL=±Ч­±'+NewLine+
'SIZE=¤j¤p'+NewLine+
'FRAME=®Ш¬['+NewLine+
'ROUND FRAME=¶кЁ¤Ґ~®Ш'+NewLine+
'TRANSPARENT=іz©ъ'+NewLine+
'LOWERED=іґ¤J'+NewLine+
'RAISED=ЇB°_'+NewLine+
'SYMBOLS=ІЕё№'+NewLine+
'TEXT STYLE=¤е¦rјЛ¦Ў'+NewLine+
'LEGEND STYLE=№ПЁТјЛ¦Ў'+NewLine+
'VERT. SPACING=««ЄЅЄЕ¶Ў'+NewLine+
'AUTOMATIC=¦Ы°К'+NewLine+
'SERIES NAMES=§З¦C¦WєЩ'+NewLine+
'SERIES VALUES=§З¦CјЖ­И'+NewLine+
'LAST VALUES=іМ«бјЖ­И'+NewLine+
'PLAIN=ґ¶іq'+NewLine+
'LEFT VALUE=ҐЄјЖ­И'+NewLine+
'RIGHT VALUE=ҐkјЖ­И'+NewLine+
'LEFT PERCENT=ҐЄ¦К¤А¤с'+NewLine+
'RIGHT PERCENT=Ґk¦К¤А¤с'+NewLine+
'X VALUE=X јЖ­И'+NewLine+
'VALUE=јЖґУ'+NewLine+
'PERCENT=¦К¤А¤с'+NewLine+
'X AND VALUE=X »P јЖ­И'+NewLine+
'X AND PERCENT=X »P ¦К¤А¤с'+NewLine+
'CHECK BOXES=¤Дїп¶µҐШ'+NewLine+
'DIVIDING LINES=¤А№jЅu'+NewLine+
'FONT SERIES COLOR=§З¦C¦r«¬ГC¦в'+NewLine+
'POSITION OFFSET %=¦мёm°ѕІѕ %'+NewLine+
'MARGIN=Гд¬Й'+NewLine+
'RESIZE CHART=ЕЬ§у№ПЄн¤j¤p'+NewLine+
'WIDTH UNITS=јe«Чіж¦м'+NewLine+
'LEFT=ҐЄ'+NewLine+
'RIGHT=Ґk'+NewLine+
'CONTINUOUS=іsДтЄє'+NewLine+
'POINTS PER PAGE=ЁC­¶ЄєјРВIјЖ'+NewLine+
'SCALE LAST PAGE=БY©сіМ«б¤@­¶'+NewLine+
'CURRENT PAGE LEGEND=Ґ»­¶ЕгҐЬ№ПЁТ'+NewLine+
'PANEL EDITOR=­±ЄOЅsїи'+NewLine+
'BACKGROUND=­Iґє'+NewLine+
'BORDERS=ГдЅt'+NewLine+
'COLOR=­±ЄOГC¦в'+NewLine+
'BACK IMAGE=­Iґє№П®Ч'+NewLine+
'STRETCH=®i¶}'+NewLine+
'TILE=ЁЦ¦C'+NewLine+
'INSIDE=Ѕdіт¤§¤є'+NewLine+
'WIDTH=јe'+NewLine+
'WIDTH=јe'+NewLine+
'BEVEL INNER=¤є±Ч­±'+NewLine+
'BEVEL OUTER=Ґ~±Ч­±'#13

{$IFDEF LCL}
;  TeeChineseLanguage.Text:=TeeChineseLanguage.Text
{$ENDIF}

+
'MARKS=јР»x'+NewLine+
'DATA SOURCE=ёк®ЖЁУ·Ѕ'+NewLine+
'SORT=±Ж§З'+NewLine+
'CURSOR=«ьјР'+NewLine+
'SHOW IN LEGEND=ЕгҐЬ¦b№ПјР'+NewLine+
'FORMATS=®ж¦Ў'+NewLine+
'VALUES=јЖ­И'+NewLine+
'PERCENTS=¦К¤А¤с'+NewLine+
'HORIZONTAL AXIS=ѕо¶b'+NewLine+
'TOP=¤W'+NewLine+
'BOTTOM=¤U'+NewLine+
'TOP AND BOTTOM=¤W»P¤U'+NewLine+
'DATETIME=¤йґБ®Й¶Ў'+NewLine+
'VERTICAL AXIS=ЄЅ¶b'+NewLine+
'LEFT AND RIGHT=ҐЄ»PҐk'+NewLine+
'DATETIME=¤йґБ®Й¶Ў'+NewLine+
'ASCENDING=»јјW'+NewLine+
'DESCENDING=»јґо'+NewLine+
'DRAW EVERY=µeЁC­У'+NewLine+
'CLIPPED=­Ч°Е'+NewLine+
'ARROWS=ЅbАY'+NewLine+
'MULTI LINE=¦h¦ж'+NewLine+
'ALL SERIES VISIBLE=ЕгҐЬ©Т¦і§З¦C'+NewLine+
'LABEL=јРЕТ'+NewLine+
'LABEL AND PERCENT=јРЕТ»P¦К¤А¤с'+NewLine+
'LABEL AND VALUE=јРЕТ»PјЖ­И'+NewLine+
'LEGEND=№ПјР'+NewLine+
'PERCENT TOTAL=Б`¦К¤А¤с'+NewLine+
'X AND Y VALUES=X ©M Y јЖ­И'+NewLine+
'MANUAL=¤в°К'+NewLine+
'RANDOM=¶ГјЖ'+NewLine+
'FUNCTION=ЁзјЖ'+NewLine+
'NEW=·sјW'+NewLine+
'EDIT=­Ч§п'+NewLine+
'PERSISTENT=«OЇd'+NewLine+
'ADJUST FRAME=ЅХѕг®Ш¬['+NewLine+
'LEFT=¦VҐЄ'+NewLine+
'CENTER=ёm¤¤'+NewLine+
'RIGHT=¦VҐk'+NewLine+
'TOP=¤W'+NewLine+
'SUBTITLE=¤lјРГD'+NewLine+
'SUBFOOT=¤lјР§А'+NewLine+
'FOOT=јР§А'+NewLine+
'ACTIVE=¦і®Д'+NewLine+
'VISIBLE WALLS=ЕгҐЬѕАЄO'+NewLine+
'LEFT=ҐЄ­±'+NewLine+
'RIGHT=Ґk­±'+NewLine+
'BOTTOM=¤U­±'+NewLine+
'BACK=«б¤и'+NewLine+
'BORDER=ГдЅt'+NewLine+
'DIF. LIMIT=¬Ы®t­­'+NewLine+
'LINES=Ѕu±ш.'+NewLine+
'ABOVE=°Є©у'+NewLine+
'WITHIN=¤§¤є'+NewLine+
'BELOW=§C©у'+NewLine+
'CONNECTING LINES=іs±µЅu±ш'+NewLine+
'HIGH=°Є'+NewLine+
'LOW=§C'+NewLine+
'BROWSE=ВsДэ'+NewLine+
'TILED=ЁЦ¦CЕгҐЬ'+NewLine+
'INFLATE MARGINS=є¦¤jГд¬Й '+NewLine+
'SQUARE=Ґї¤и§О'+NewLine+
'DOWN TRIANGLE=¤П¤TЁ¤§О'+NewLine+
'SMALL DOT=¤pВI'+NewLine+
'DEFAULT=№wі]'+NewLine+
'GLOBAL=ѕгЕй'+NewLine+
'SHAPES=§ОЄ¬'+NewLine+
'BRUSH=µ§Ёк'+NewLine+
'GLOBAL=ѕгЕй'+NewLine+
'BRUSH=µ§Ёк'+NewLine+
'GLOBAL=ѕгЕй'+NewLine+
'BORDER=ГдЅt'+NewLine+
'DELAY=©µїр'+NewLine+
'MSEC.=·L¬н'+NewLine+
'LABEL AND PERCENT TOTAL=јРЕТ»PБ`¦К¤А¤с'+NewLine+
'MOUSE ACTION=·Ж№«°К§@'+NewLine+
'MOVE=Іѕ°К'+NewLine+
'CLICK=ВIїп'+NewLine+
'SIZE=¤j¤p'+NewLine+
'BRUSH=µ§Ёк'+NewLine+
'DRAW LINE=µeЅu'+NewLine+
'EXPLODE BIGGEST=¤АёСіМ¤j'+NewLine+
'TOTAL ANGLE=Б`Ё¤«Ч'+NewLine+
'GROUP SLICES=¤АГю'+NewLine+
'VALUE=јЖ­И'+NewLine+
'LABEL=јРЕТ'+NewLine+
'BELOW %=¦К¤А¤с¤§¤U'+NewLine+
'BELOW VALUE=јЖ­И¤§¤U'+NewLine+
'OTHER=Other'+NewLine+
'PATTERNS=ЄбЇѕ'+NewLine+
'DEPTH=І`«Ч'+NewLine+
'LINE=Ѕu±ш'+NewLine+
'SIZE %=¤j¤p %'+NewLine+
'SERIES DATASOURCE TEXT EDITOR=№ПЄнёк®ЖЁУЅt¤е¦rЅsїи'+NewLine+
'FIELDS=Fields'+NewLine+
'SOURCE=ЁУ·Ѕ'+NewLine+
'NUMBER OF HEADER LINES=јРАYБ`¦жјЖ'+NewLine+
'SEPARATOR=¤А№jІЕё№'+NewLine+
'SERIES=§З¦C'+NewLine+
'COMMA=іrВI'+NewLine+
'SPACE=ЄЕҐХ'+NewLine+
'TAB=Tab'+NewLine+
'FILE=АЙ®Ч'+NewLine+
'C:\TEST.TXT=c:\test.txt'+NewLine+
'WEB URL=єф§}'+NewLine+
'LOAD=ЕЄЁъ'+NewLine+
'C LABELS=C јРЕТ'+NewLine+
'R LABELS=R јРЕТ'+NewLine+
'C PEN=C Гёµ§'+NewLine+
'R PEN=R Гёµ§'+NewLine+
'CIRCLE=¶к°й'+NewLine+
'COLOR EACH=¦U§O¦в'+NewLine+
'FONT=¦r«¬'+NewLine+
'STACK GROUP=°п©сІХјЖ'+NewLine+
'USE ORIGIN=ЁПҐО¤¤¤ЯВI'+NewLine+
'MULTIPLE BAR=¦hЄш±ш№П'+NewLine+
'SIDE=°ј©с'+NewLine+
'SIDE ALL=Ґю°ј©с'+NewLine+
'DRAWING MODE=Гё№ПјТ¦Ў'+NewLine+
'SOLID=№кЕй'+NewLine+
'WIREFRAME=Ґ~®ШЅu'+NewLine+
'DOTFRAME=Ґ~®ШВI'+NewLine+
'SMOOTH PALETTE=Ґ­·Ж¦вїA'+NewLine+
'SIDE BRUSH=°ј­±µ§Ёк'+NewLine+
'ALL RIGHTS RESERVED.=All Rights Reserved.'+NewLine+
'VISIT OUR WEB SITE !=Visit our Web site !'+NewLine+
'TEECHART WIZARD=TeeChart єлЖF'+NewLine+
'SELECT A CHART STYLE=Select a Chart style'+NewLine+
'DATABASE CHART=Database Chart'+NewLine+
'NON DATABASE CHART=Non Database Chart'+NewLine+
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
'CHART PREVIEW=№ПЄн№wДэ'+NewLine+
'SHOW LEGEND=ЕгҐЬ№ПЁТ'+NewLine+
'SHOW MARKS=ЕгҐЬјР»x'+NewLine+
'COLOR EACH=­У§O¦в'+NewLine+
'< BACK=< ¤W¤@ЁB'+NewLine+
'SELECT A CHART STYLE=Select a Chart style'+NewLine+
'NON DATABASE CHART=Non Database Chart'+NewLine+
'SELECT A DATABASE TABLE=Select a Database Table'+NewLine+
'BORLAND DATABASE ENGINE=Borland Database Engine'+NewLine+
'SELECT THE DESIRED FIELDS TO CHART=Select the desired Fields to Chart'+NewLine+
'SELECT A TEXT LABELS FIELD=Select a text labels Field'+NewLine+
'CHOOSE THE DESIRED CHART TYPE=Choose the desired Chart type'+NewLine+
'EXPORT CHART=¶ЧҐX№ПЄн'+NewLine+
'PICTURE=№П¤щ'+NewLine+
'NATIVE=­м©l'+NewLine+
'FORMAT=®ж¦Ў'+NewLine+
'SIZE=¤j¤p'+NewLine+
'HEIGHT=°Є'+NewLine+
'KEEP ASPECT RATIO=«OЇd¤j¤p¤сЁТ'+NewLine+
'INCLUDE SERIES DATA=Ґ[¤J§З¦Cёк®Ж'+NewLine+
'FILE SIZE=АЙ®Ч¤j¤p'+NewLine+
'SERIES=§З¦C'+NewLine+
'DELIMITER=¤А№jЅX'+NewLine+
'XML=XML'+NewLine+
'HTML TABLE=HTML Єн®ж'+NewLine+
'EXCEL=Excel'+NewLine+
'COMMA=іrё№'+NewLine+
'COLON=«_ё№'+NewLine+
'CUSTOM=¦Ы©w'+NewLine+
'INCLUDE=Ґ[¤J'+NewLine+
'POINT LABELS=јРВIјРЕТ'+NewLine+
'POINT INDEX=јРВIЇБ¤Ю'+NewLine+
'HEADER=ЄнАY'+NewLine+
'COPY=ЅЖ»s'+NewLine+
'SAVE=Аx¦s'+NewLine+
'SEND=¶З°e'+NewLine+
'FUNCTIONS=ЁзјЖ'+NewLine+
'ADD=ґо'+NewLine+
'ADX=Ґ['+NewLine+
'AVERAGE=Ґ­§Ў'+NewLine+
'BOLLINGER=§C'+NewLine+
'COPY=°Ј'+NewLine+
'DIVIDE=°Є'+NewLine+
'EXP. AVERAGE=­ј'+NewLine+
'EXP.MOV.AVRG.=ЅЖ»s'+NewLine+
'HIGH=ADX'+NewLine+
'LOW=Bollinger'+NewLine+
'MACD=Exp. Avg.'+NewLine+
'MOMENTUM=Exp. Mov. Avg.'+NewLine+
'MOMENTUM DIV=MACD'+NewLine+
'MOVING AVRG.=Momentum'+NewLine+
'MULTIPLY=Momentum Div.'+NewLine+
'R.S.I.=Moving Avg.'+NewLine+
'ROOT MEAN SQ.=R.S.I.'+NewLine+
'STD.DEVIATION=Root Mean Sq.'+NewLine+
'STOCHASTIC=StdDeviation'+NewLine+
'SUBTRACT=Stochastic'+NewLine+
'SOURCE SERIES=ЁУ·Ѕ§З¦C'+NewLine+
'TEECHART GALLERY=TeeChart іЇ¦C«З'+NewLine+
'FUNCTIONS=ЁзјЖ'+NewLine+
'DITHER=¦вЅХ'+NewLine+
'REDUCTION=Ваґ«'+NewLine+
'COMPRESSION=АЈБY®ж¦Ў'+NewLine+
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
'MONOCHROME=іж¦в'+NewLine+
'GRAY SCALE=єҐ¦З«Ч'+NewLine+
'NETSCAPE=Netscape'+NewLine+
'QUANTIZE=Quantize'+NewLine+
'QUANTIZE 256=Quantize 256'+NewLine+
'% QUALITY=% «~Ѕи'+NewLine+
'GRAY SCALE=¦З¶Ґ'+NewLine+
'PERFORMANCE=®ДЇа'+NewLine+
'QUALITY=«~Ѕи'+NewLine+
'SPEED=іt«Ч'+NewLine+
'COMPRESSION LEVEL=АЈБYµ{«Ч'+NewLine+
'CHART TOOLS GALLERY=№ПЄн¤uЁгіЇ¦C«З'+NewLine+
'ANNOTATION=±ЫВа'+NewLine+
'AXIS ARROWS=«ьјР'+NewLine+
'COLOR BAND=©м¦ІјР»x'+NewLine+
'COLOR LINE=µeЅu'+NewLine+
'CURSOR=¶bЅbАY'+NewLine+
'DRAG MARKS=јР»x»Ў©ъ'+NewLine+
'DRAW LINE=№П®Ч'+NewLine+
'IMAGE=іМЄсВI'+NewLine+
'MARK TIPS=ГC¦в±a'+NewLine+
'NEAREST POINT=ГC¦вЅu'+NewLine+
'ROTATE=±ЫВа'#13
;
  end;
end;

Procedure TeeSetChinese;
begin
  TeeCreateChinese;
  TeeLanguage:=TeeChineseLanguage;
  TeeChineseConstants;
  TeeLanguageHotKeyAtEnd:=True;
  TeeLanguageCanUpper:=False;
end;

initialization
finalization
  FreeAndNil(TeeChineseLanguage);
end.
