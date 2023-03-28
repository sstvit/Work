unit TeeHebrew;
{$I TeeDefs.inc}

//Codepage=1255#

interface

uses
  Classes,
  {$IFDEF FMX}
  FMXTee.ProConstants
  {$ELSE}
  TeeProCo
  {$ENDIF};

Var TeeHebrewLanguage:TLanguageStrings=nil;

Procedure TeeSetHebrew;

implementation

uses
  SysUtils,
  {$IFDEF FMX}
  FMXTee.Constants, FMXTee.Languages.Translate
  {$ELSE}
  TeeConst, TeeTranslate
  {$ENDIF};

Procedure TeeHebrewConstants;
begin
  { TeeConst }
  TeeMsg_Copyright          :='гег бшргд 1995-2021 ©';
  TeeMsg_LegendFirstValue   :='шащеп тшк щм очша зййб мйдеъ > 0';
  TeeMsg_LegendColorWidth   :='шезб цбт щм очша зййб мйдеъ > 0%';
  TeeMsg_SeriesSetDataSource:='айп ъшщйн-аба мбгеч очеш ръерйн';
  TeeMsg_SeriesInvDataSource:='айп очеш ръерйн рлеп: %s';
  TeeMsg_AxisLogDateTime    :='цйш щм ъашйк/жоп ма йлем мйдеъ мевшйиой';
  TeeMsg_AxisLogNotPositive :='цйш мевшйиой щм тшлйнпойе еочс зййб мйдеъ >= 0';
  TeeMsg_AxisLabelSep       :='дфшгд щм ъеейеъ % зййб мйдеъ вгем о-0';
  TeeMsg_AxisIncrementNeg   :='двгмъ цйш зййбъ мйдеъ >= 0';
  TeeMsg_AxisMinMax         :='тшк ойромй щм цйш зййбъ мйдеъ <= очсйоен';
  TeeMsg_AxisMaxMin         :='тшк очсйомй щм цйш зййбъ мйдеъ >= ойрйоен';
  TeeMsg_AxisLogBase        :='бсйс мевшйиой щм цйш зййб мйдеъ >= 2';
  TeeMsg_MaxPointsPerPage   :='зййб мйдеъ >= 0 MaxPointsPerPage';
  TeeMsg_CircularSeries     :='ъмейеъ зежшеъ щм сйгшеъ асешеъ';

  TeeMsg_DefaultPercentOf   :='%s of %s';
  TeeMsg_DefaultPercentOf2  :='%s'+NewLine+'of %s';
  TeeMsg_DefPercentFormat   :='##0.## %';
  TeeMsg_DefValueFormat     :='#,##0.###';
  TeeMsg_DefLogValueFormat  :='#.0 "x10" E+0';
  TeeMsg_AxisTitle          :='леъшъ щм цеш';
  TeeMsg_AxisLabels         :='ъеейеъ щм цйш';
  TeeMsg_RefreshInterval    :='ошеез щм штреп зййб мйдеъ бйп 0 м 60';
  TeeMsg_SeriesParentNoSelf :=' ма щййк Series.ParentChart';
  TeeMsg_GalleryLine        :='че';
  TeeMsg_GalleryPoint       :='рчегд';
  TeeMsg_GalleryArea        :='щиз';
  TeeMsg_GalleryBar         :='тоегеъ';
  TeeMsg_GalleryHorizBar    :='тоегеъ аефчйеъ';
  TeeMsg_Stack              :='тшйод';
  TeeMsg_GalleryPie         :='тевд';
  TeeMsg_GalleryCircled     :='отвм';
  TeeMsg_GalleryFastLine    :='че одйш';
  TeeMsg_GalleryHorizLine   :='че аефчй';

  TeeMsg_PieSample1         :='олерйеъ';
  TeeMsg_PieSample2         :='имферйн';
  TeeMsg_PieSample3         :='щемзреъ';
  TeeMsg_PieSample4         :='ослйн';
  TeeMsg_PieSample5         :='орешеъ';
  TeeMsg_PieSample6         :='ойчмгеъ';
  TeeMsg_PieSample7         :='аефрййн';
  TeeMsg_PieSample8         :='лйсаеъ';

  TeeMsg_GalleryLogoFont    :='Courier New';
  TeeMsg_Editing            :='%s тшйлд';

  TeeMsg_GalleryStandard    :='сиргшг';
  TeeMsg_GalleryExtended    :='оешзб';
  TeeMsg_GalleryFunctions   :='ферчцйеъ';

  TeeMsg_EditChart          :='м&тшек ъшщйн';
  TeeMsg_PrintPreview       :='дцв мфр&й дгфсд...';
  TeeMsg_ExportChart        :='...йц&еа ъшщйн';
  TeeMsg_CustomAxes         :='...цйшйн айщййн';

  TeeMsg_InvalidEditorClass :='%s: Invalid Editor Class: %s';
  TeeMsg_MissingEditorClass :='%s: мма тешк ге-щйз';

  TeeMsg_GalleryArrow       :='зх';

  TeeMsg_ExpFinish          :='сйен&';
  TeeMsg_ExpNext            :='дба&>';

  TeeMsg_GalleryGantt       :='ври';

  TeeMsg_GanttSample1       :='ъелрйъ';
  TeeMsg_GanttSample2       :='аб-ийфес';
  TeeMsg_GanttSample3       :='фйиез';
  TeeMsg_GanttSample4       :='озйшеъ';
  TeeMsg_GanttSample5       :='щйееч';
  TeeMsg_GanttSample6       :='бгйчд';
  TeeMsg_GanttSample7       :='ййцеш';
  TeeMsg_GanttSample8       :='рйфей';
  TeeMsg_GanttSample9       :='вйшсд згщд';
  TeeMsg_GanttSample10      :='брчаеъ';

  TeeMsg_ChangeSeriesTitle  :='ъщрд леъшъ щм сйгшд';
  TeeMsg_NewSeriesTitle     :='лъшъ щм сйгшд згщд';
  TeeMsg_DateTime           :='ъашйк жоп';
  TeeMsg_TopAxis            :='цйш тмйеп';
  TeeMsg_BottomAxis         :='цйш ъзъеп';
  TeeMsg_LeftAxis           :='цйш щоам';
  TeeMsg_RightAxis          :='цйш йойп';

  TeeMsg_SureToDelete       :=' ? %s мозеч';
  TeeMsg_DateTimeFormat     :='т&цеб ъашйк ежоп:';
  TeeMsg_Default            :='бшйшъ озгм';
  TeeMsg_ValuesFormat       :='т&цеб тшлйн';
  TeeMsg_Maximum            :='очсйоен';
  TeeMsg_Minimum            :='ойрйоен';
  TeeMsg_DesiredIncrement   :='шцейд %s двгмд';

  TeeMsg_IncorrectMaxMinValue:=' %sтшк ма рлеп. сйбд ';
  TeeMsg_EnterDateTime      :='Enter [Number of Days] '+TeeMsg_HHNNSS;

  TeeMsg_SureToApply        :='?мййщн щйреййн';
  TeeMsg_SelectedSeries     :='(сйгшеъ рбзшеъ)';
  TeeMsg_RefreshData        :='ш&треп ръерйн';

  TeeMsg_DefaultFontSize    :={$IFDEF LINUX}'10'{$ELSE}'8'{$ENDIF};
  TeeMsg_DefaultEditorSize  :='416';
  TeeMsg_FunctionAdd        :='мдесйу';
  TeeMsg_FunctionSubtract   :='мдзсйш';
  TeeMsg_FunctionMultiply   :='мдлфйм';
  TeeMsg_FunctionDivide     :='мзмч';
  TeeMsg_FunctionHigh       :='вбед';
  TeeMsg_FunctionLow        :='роек';
  TeeMsg_FunctionAverage    :='ооецт';

  TeeMsg_GalleryShape       :='цешд';
  TeeMsg_GalleryBubble      :='бетд';
  TeeMsg_FunctionNone       :='теич';

  TeeMsg_None               :='(лмен)';

  TeeMsg_PrivateDeclarations:='{ Private declarations }';
  TeeMsg_PublicDeclarations :='{ Public declarations }';
  TeeMsg_DefaultFontName    :=TeeMsg_DefaultEngFontName;

  TeeMsg_CheckPointerSize   :='вегм щм фейриш зййб мйдеъ > 0';
  TeeMsg_About              :='...TeeChart аег&еъ';

  tcAdditional              :='ресу';
  tcDControls               :='Data Controls';
  tcQReport                 :='QReport';

  TeeMsg_DataSet            :='Dataset';
  TeeMsg_AskDataSet         :='&Dataset:';

  TeeMsg_SingleRecord       :='шщеод беггд';
  TeeMsg_AskDataSource      :=':очеш р&ъерйн';

  TeeMsg_Summary            :='сйлен';

  TeeMsg_FunctionPeriod     :='ощк ферчцйд зййб мйдеъ >= 0';

  TeeMsg_WizardTab          :='тсчйн';
  TeeMsg_TeeChartWizard     :='TeeChartащу';

  TeeMsg_ClearImage         :='мр&чеъ';
  TeeMsg_BrowseImage        :='...т&йеп';

  TeeMsg_WizardSureToClose  :='?TeeChart Wizard-биез щшецд мсвеш аъ д';
  TeeMsg_FieldNotFound      :='ма чййн %s щгд';

  TeeMsg_DepthAxis          :='цйш теоч';
  TeeMsg_PieOther           :='азш';
  TeeMsg_ShapeGallery1      :='abc';
  TeeMsg_ShapeGallery2      :='123';
  TeeMsg_ValuesX            :='X';
  TeeMsg_ValuesY            :='Y';
  TeeMsg_ValuesPie          :='тевд';
  TeeMsg_ValuesBar          :='тоегеъ';
  TeeMsg_ValuesAngle        :='жеейъ';
  TeeMsg_ValuesGanttStart   :='дъзмд';
  TeeMsg_ValuesGanttEnd     :='сеу';
  TeeMsg_ValuesGanttNextTask:='ощйод дба';
  TeeMsg_ValuesBubbleRadius :='шгйес';
  TeeMsg_ValuesArrowEndX    :='EndX';
  TeeMsg_ValuesArrowEndY    :='EndY';
  TeeMsg_Legend             :='очша';
  TeeMsg_Title              :='леъшъ';
  TeeMsg_Foot               :='леъшъ ъзъерд';
  TeeMsg_Period             :='ощк';
  TeeMsg_PeriodRange        :='иеез дощк';
  TeeMsg_CalcPeriod         :=' %sмзщб лм ';
  TeeMsg_SmallDotsPen       :='рчегеъ чиреъ';

  TeeMsg_InvalidTeeFile     :='*.'+TeeMsg_TeeExtension+' ъшщйн ма рлеп бчебх';
  TeeMsg_WrongTeeFileFormat :=' *.'+TeeMsg_TeeExtension+' обрд ма рлеп щм чебх';
  TeeMsg_EmptyTeeFile       :='шйч *.'+TeeMsg_TeeExtension+' чебх';

  TeeMsg_ChartAxesCategoryName   := 'цйшйн щм ъшщйн';
  TeeMsg_ChartAxesCategoryDesc   := 'ълереъ еайшейн цйшйн щм ъшщйн';
  TeeMsg_ChartWallsCategoryName  := 'гфреъ щм ъшщйн';
  TeeMsg_ChartWallsCategoryDesc  := 'ълереъ еайшеййн щм гфреъ ъшщйн';
  TeeMsg_ChartTitlesCategoryName := 'леъшеъ ъшщйн';
  TeeMsg_ChartTitlesCategoryDesc := 'ълереъ еайшеййн щм леъшеъ ъшщйн';
  TeeMsg_Chart3DCategoryName     := 'ъшщйн ъмъ-ойогй';
  TeeMsg_Chart3DCategoryDesc     := 'ълереъ еайшеййн щм ъшщйн ъмъ-ойогй';

  TeeMsg_CustomAxesEditor       :='айщй ';
  TeeMsg_Series                 :='сйгшеъ';
  TeeMsg_SeriesList             :='сйгшеъ...';

  TeeMsg_PageOfPages            :=' %d of %d гу';
  TeeMsg_FileSize               :='%d bytes';

  TeeMsg_First  :='шащеп';
  TeeMsg_Prior  :='чегн';
  TeeMsg_Next   :='дба';
  TeeMsg_Last   :='азшеп';
  TeeMsg_Insert :='десфд';
  TeeMsg_Delete :='мозеч';
  TeeMsg_Edit   :='тшйлд';
  TeeMsg_Post   :='мщмез';
  TeeMsg_Cancel :='мбим';

  TeeMsg_All    :='(длем)';
  TeeMsg_Index  :='айргчс';
  TeeMsg_Text   :='ичси';

  TeeMsg_AsBMP        :='as &Bitmap';
  TeeMsg_BMPFilter    :='Bitmaps (*.bmp)|*.bmp';
  TeeMsg_AsEMF        :='as &Metafile';
  TeeMsg_EMFFilter    :='Enhanced Metafiles (*.emf)|*.emf|Metafiles (*.wmf)|*.wmf';
  TeeMsg_ExportPanelNotSet := 'Panel property is not set in Export format';

  TeeMsg_Normal    :='решомй';
  TeeMsg_NoBorder  :='айп вбемеъ';
  TeeMsg_Dotted    :='очебчб';
  TeeMsg_Colors    :='цбтйн';
  TeeMsg_Filled    :='ооема';
  TeeMsg_Marks     :='сйорйн';
  TeeMsg_Stairs    :='огшвеъ';
  TeeMsg_Points    :='рчегеъ';
  TeeMsg_Height    :='вебд';
  TeeMsg_Hollow    :='змм';
  TeeMsg_Point2D   :='Point 2D';
  TeeMsg_Triangle  :='ощемщ';
  TeeMsg_Star      :='лелб';
  TeeMsg_Circle    :='твем';
  TeeMsg_DownTri   :='Down Tri.';
  TeeMsg_Cross     :='цмб';
  TeeMsg_Diamond   :='йдмен';
  TeeMsg_NoLines   :='айп чеейн';
  TeeMsg_Stack100  :='тшйод 100%';
  TeeMsg_Pyramid   :='фйшойгд';
  TeeMsg_Ellipse   :='амйфсд';
  TeeMsg_InvPyramid:='фйшойгд ма рлерд';
  TeeMsg_Sides     :='цггйн';
  TeeMsg_SideAll   :='лм дцггйн';
  TeeMsg_Patterns  :='ъбрйеъ';
  TeeMsg_Exploded  :='офеццъ';
  TeeMsg_Shadow    :='цм';
  TeeMsg_SemiPie   :='зцй-тевд';
  TeeMsg_Rectangle :='омбп';
  TeeMsg_VertLine  :='че арлй';
  TeeMsg_HorizLine :='че аефчй';
  TeeMsg_Line      :='че';
  TeeMsg_Cube      :='чебййд';
  TeeMsg_DiagCross :='цмб амлсерй';

  TeeMsg_CanNotFindTempPath    :='Temp ма рйоца сйфшййд ';
  TeeMsg_CanNotCreateTempChart :='Temp ма йлем мйцеш чебх ';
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

  TeeMsg_AskLanguage  :='...щ&фд';

  { TeeProCo }
  TeeMsg_GalleryPolar       :='фемаш';
  TeeMsg_GalleryCandle      :='рш';
  TeeMsg_GalleryVolume      :='рфз';
  TeeMsg_GallerySurface     :='ощиз';
  TeeMsg_GalleryContour     :='оъаш';
  TeeMsg_GalleryBezier      :='Bezier';
  TeeMsg_GalleryPoint3D     :='рчегд 3гй';
  TeeMsg_GalleryRadar       :='шагш';
  TeeMsg_GalleryDonut       :='ибтъ';
  TeeMsg_GalleryCursor      :='Cursor';
  TeeMsg_GalleryBar3D       :='тоегеъ 3гй';
  TeeMsg_GalleryBigCandle   :='рш вгем';
  TeeMsg_GalleryLinePoint   :='Line Point';
  TeeMsg_GalleryHistogram   :='дйсиевшод';
  TeeMsg_GalleryWaterFall   :='офм ойн';
  TeeMsg_GalleryWindRose    :='Wind Rose';
  TeeMsg_GalleryClock       :='щтеп';
  TeeMsg_GalleryColorGrid   :='цбт щм чей шщъ';
  TeeMsg_GalleryBoxPlot     :='BoxPlot';
  TeeMsg_GalleryHorizBoxPlot:='Horiz.BoxPlot';
  TeeMsg_GalleryBarJoin     :='тоегеъ зйбеш';
  TeeMsg_GallerySmith       :='Smith';
  TeeMsg_GalleryPyramid     :='фйшойгд';
  TeeMsg_GalleryMap         :='офд';

  TeeMsg_PolyDegreeRange    :='Polynomial degree must be between 1 and 20';
  TeeMsg_AnswerVectorIndex   :='Answer Vector index must be between 1 and %d';
  TeeMsg_FittingError        :='Cannot process fitting';
  TeeMsg_PeriodRange         :='ощк жоп зййб мйдеъ > 0';
  TeeMsg_ExpAverageWeight    :='ExpAverage Weight must be between 0 and 1';
  TeeMsg_GalleryErrorBar     :='тоегд итейеъ';
  TeeMsg_GalleryError        :='итеъ';
  TeeMsg_GalleryHighLow      :='вбед-роек';
  TeeMsg_FunctionMomentum    :='оеориен';
  TeeMsg_FunctionMomentumDiv :='оеориен гйе';
  TeeMsg_FunctionExpAverage  :='ооецт ачсф';
  TeeMsg_FunctionMovingAverage:='ооецт рт';
  TeeMsg_FunctionExpMovAve   :='ооецт рт ачсф';
  TeeMsg_FunctionRSI         :='R.S.I.';
  TeeMsg_FunctionCurveFitting:='Curve Fitting';
  TeeMsg_FunctionTrend       :='овод';
  TeeMsg_FunctionExpTrend    :='овод ачсф';
  TeeMsg_FunctionLogTrend    :='овод мевшйиой';
  TeeMsg_FunctionCumulative  :='Cumulative';
  TeeMsg_FunctionStdDeviation:='Std.Deviation';
  TeeMsg_FunctionBollinger   :='Bollinger';
  TeeMsg_FunctionRMS         :='Root Mean Sq.';
  TeeMsg_FunctionMACD        :='MACD';
  TeeMsg_FunctionStochastic  :='сиечсийч';
  TeeMsg_FunctionADX         :='ADX';

  TeeMsg_FunctionCount       :='сфйшд';
  TeeMsg_LoadChart           :='...TeeChart фъз ';
  TeeMsg_SaveChart           :='...TeeChart щоеш';
  TeeMsg_TeeFiles            :='TeeChart Pro чбцйн';

  TeeMsg_GallerySamples      :='азшйн';
  TeeMsg_GalleryStats        :='Stats';

  TeeMsg_CannotFindEditor    :=' %s ма рйоца иефс щм тешк сйгшеъ';


  TeeMsg_CannotLoadChartFromURL:='Error code: %d downloading Chart from URL: %s';
  TeeMsg_CannotLoadSeriesDataFromURL:='Error code: %d downloading Series data from URL: %s';

  TeeMsg_Test                :='...бгйчд';

  TeeMsg_ValuesDate          :='ъашйк';
  TeeMsg_ValuesOpen          :='фъйзд';
  TeeMsg_ValuesHigh          :='вбед';
  TeeMsg_ValuesLow           :='роек';
  TeeMsg_ValuesClose         :='свеш';
  TeeMsg_ValuesOffset        :='аефси';
  TeeMsg_ValuesStdError      :='StdError';

  TeeMsg_Grid3D              :='3D чей шщъ';

  TeeMsg_LowBezierPoints     :='зййб мйдеъ > 1 Bezier осфш щм рчегеъ';

  { TeeCommander component... }

  TeeCommanMsg_Normal   :='решомй';
  TeeCommanMsg_Edit     :='тшйлд';
  TeeCommanMsg_Print    :='дгфсд';
  TeeCommanMsg_Copy     :='теъч';
  TeeCommanMsg_Save     :='щоеш';
  TeeCommanMsg_3D       :='3D';

  TeeCommanMsg_Rotating :=' %d°: дсъеббеъ %d°: дтмад';
  TeeCommanMsg_Rotate   :='мсбб';

  TeeCommanMsg_Moving   :=' %d :чйжеж аефчй  %d:чйжеж арлй';
  TeeCommanMsg_Move     :='мрет';

  TeeCommanMsg_Zooming  :='%d %%: двгмд/дчирд';
  TeeCommanMsg_Zoom     :='двгмд/дчирд';

  TeeCommanMsg_Depthing :='3D: %d %%';
  TeeCommanMsg_Depth    :='теоч';

  TeeCommanMsg_Chart    :='ъшщйн';
  TeeCommanMsg_Panel    :='мез';

  TeeCommanMsg_RotateLabel:='лгй мсебб %s вшш';
  TeeCommanMsg_MoveLabel  :='лгй мрет %s вшш';
  TeeCommanMsg_ZoomLabel  :='мдвгмд/дчирд %s вшш';
  TeeCommanMsg_DepthLabel :='3D  лгй мщреъ вегм %s вшш';

  TeeCommanMsg_NormalLabel:='вшш лфъеш щоам лгй  мдвгйм елфъеш йойп лгй мвмвм';
  TeeCommanMsg_NormalPieLabel:='вшш фмз щм тевд лгй мфъез';

  TeeCommanMsg_PieExploding :='рфъз: %d фмз: %d %%';

  TeeMsg_TriSurfaceLess        :='осфш рчегеъ зййб мйдеъ >= 4';
  TeeMsg_TriSurfaceAllColinear :='лм дрчегеъ чемйрашйеъ';
  TeeMsg_TriSurfaceSimilar     :='рчегеъ геоеъ - ма йлем мбцт';
  TeeMsg_GalleryTriSurface     :='щиз ощемщ';

  TeeMsg_AllSeries :='лм дсйгшеъ';
  TeeMsg_Edit      :='тшйлд';

  TeeMsg_GalleryFinancial    :='фйррсй';

  TeeMsg_CursorTool    :='соп';
  TeeMsg_DragMarksTool :='Drag Marks';
  TeeMsg_AxisArrowTool :='Axis Arrows';
  TeeMsg_DrawLineTool  :='Draw Line';
  TeeMsg_NearestTool   :='Nearest Point';
  TeeMsg_ColorBandTool :='Color Band';
  TeeMsg_ColorLineTool :='Color Line';
  TeeMsg_RotateTool    :='Rotate';
  TeeMsg_ImageTool     :='Image';
  TeeMsg_MarksTipTool  :='Mark Tips';

  TeeMsg_CantDeleteAncestor  :='ма йлем мозеч аъ даб';

  TeeMsg_Load             :='...итйрд';
  TeeMsg_NoSeriesSelected :='ма рбзш сйгшд';

  { TeeChart Actions }
  TeeMsg_CategoryChartActions  :='ъшщйн';
  TeeMsg_CategorySeriesActions :='сйгшеъ щм ъшщйн';

  TeeMsg_Action3D               := '&3D';
  TeeMsg_Action3DHint           := 'Switch 2D / 3D';
  TeeMsg_ActionSeriesActive     := 'фтй&м';
  TeeMsg_ActionSeriesActiveHint := 'дцв/дсъш сйгшеъ';
  TeeMsg_ActionEditHint         := 'тшйлъ ъшщйн';
  TeeMsg_ActionEdit             := '...тш&йлд';
  TeeMsg_ActionCopyHint         := 'дтъч ммез';
  TeeMsg_ActionCopy             := 'т&еъч';
  TeeMsg_ActionPrintHint        := 'дцв ъшщйн мфрй дгфсд';
  TeeMsg_ActionPrint            := '...дг&фсд';
  TeeMsg_ActionAxesHint         := 'дцв/дсъш цйшйн';
  TeeMsg_ActionAxes             := 'ц&йшйн';
  TeeMsg_ActionGridsHint        := 'дцв/дсъш чей шщъ';
  TeeMsg_ActionGrids            := 'ч&ей шщъ';
  TeeMsg_ActionLegendHint       := 'дцв/дсъш очша';
  TeeMsg_ActionLegend           := 'о&чша';
  TeeMsg_ActionSeriesEditHint   := 'тшйлд сйгшеъ';
  TeeMsg_ActionSeriesMarksHint  := 'дцв/дсъш сорйн сйгшеъ';
  TeeMsg_ActionSeriesMarks      := 'сйо&рйн';
  TeeMsg_ActionSaveHint         := 'щоеш ъшщйн';
  TeeMsg_ActionSave             := '...щ&оеш';

  TeeMsg_CandleBar              := 'тоегеъ';
  TeeMsg_CandleNoOpen           := 'айп озйш фъйзд';
  TeeMsg_CandleNoClose          := 'айп озйш свшд';
  TeeMsg_NoLines                := 'мма чейн';
  TeeMsg_NoHigh                 := 'айп озйш вбед';
  TeeMsg_NoLow                  := 'айп озйш роек';
  TeeMsg_ColorRange             := 'ъзен цбтйн';
  TeeMsg_WireFrame              := 'освшъ зеи';
  TeeMsg_DotFrame               := 'освшъ рчегеъ';
  TeeMsg_Positions              := 'фежйцйеъ';
  TeeMsg_NoGrid                 := 'мма чей шщъ';
  TeeMsg_NoPoint                := 'мма рчегд';
  TeeMsg_NoLine                 := 'мма че';
  TeeMsg_Labels                 := 'ъеейеъ';
  TeeMsg_NoCircle               := 'мма твем';
  TeeMsg_Lines                  := 'чеейн';
  TeeMsg_Border                 := 'вбем';

  TeeMsg_SmithResistance      := 'дървгеъ';
  TeeMsg_SmithReactance       := 'дървгеъ шачийбй';

  TeeMsg_Column               := 'иеш';

  TeeMsg_Separator            := 'офшйг';
  TeeMsg_FunnelSegment        := 'Segment ';
  TeeMsg_FunnelSeries         := 'Funnel';
  TeeMsg_FunnelPercent        := '0.00 %';
  TeeMsg_FunnelExceed         := 'Exceeds quota';
  TeeMsg_FunnelWithin         := ' within quota';
  TeeMsg_FunnelBelow          := ' or more below quota';
  TeeMsg_CalendarSeries       := 'мез щрд';
  TeeMsg_DeltaPointSeries     := 'DeltaPoint';
  TeeMsg_ImagePointSeries     := 'ImagePoint';
  TeeMsg_ImageBarSeries       := 'тоегъ гоеъ';
  TeeMsg_SeriesTextFieldZero  := 'SeriesText: Field index should be greater than zero.';

  TeeMsg_Origin               := 'очеш';
  TeeMsg_Transparency         := 'щчйфеъ';
  TeeMsg_Box                  := 'ъйбд';
  TeeMsg_ExtrOut              := 'ExtrOut';
  TeeMsg_MildOut              := 'MildOut';
  TeeMsg_PageNumber           := 'ойсфш гу';

  TeeMsg_Gradient             :='Gradient';
  TeeMsg_WantToSave           :='Save %s?';

  TeeMsg_Property            :='Property';
  TeeMsg_Value               :='Value';
  TeeMsg_Yes                 :='Yes';
  TeeMsg_No                  :='No';
  TeeMsg_Image              :='(image)';

  TeeMsg_DragPoint            := 'Drag Point';
  TeeMsg_OpportunityValues    := 'OpportunityValues';
  TeeMsg_QuoteValues          := 'QuoteValues';
end;

Procedure TeeCreateHebrew;
begin
  if not Assigned(TeeHebrewLanguage) then
  begin
    TeeHebrewLanguage:=TLanguageStrings.Create;
    TeeHebrewLanguage.Text:=

'LABELS=ъеейеъ'+NewLine+
'DATASET=ибма'+NewLine+
'ALL RIGHTS RESERVED.=лм джлейеъ щоешеъ.'+NewLine+
'APPLY=мййщн'+NewLine+
'CLOSE=свеш'+NewLine+
'OK=айщеш'+NewLine+
'OPTIONS=афщшейеъ'+NewLine+
'FORMAT=тйцеб'+NewLine+
'TEXT=ичси'+NewLine+
'GRADIENT=щйфет'+NewLine+
'SHADOW=цм'+NewLine+
'POSITION=ойчен'+NewLine+
'LEFT=щоам'+NewLine+
'TOP=тмйеп'+NewLine+
'CUSTOM=айщйъ'+NewLine+
'PEN=ти'+NewLine+
'PATTERN=ъеерйъ'+NewLine+
'SIZE=вегм'+NewLine+
'BEVEL=щйфет'+NewLine+
'INVERTED=дфек'+NewLine+
'BORDER=вбем'+NewLine+
'ORIGIN=оеца'+NewLine+
'USE ORIGIN=оеца щйоещ'+NewLine+
'AREA LINES=чеейн щиз'+NewLine+
'AREA=щиз'+NewLine+
'COLOR=цбт'+NewLine+
'SERIES=сйгшд'+NewLine+
'SUM=слен'+NewLine+
'DAY=йен'+NewLine+
'QUARTER=шйбтеп'+NewLine+
'(MAX)=(max)'+NewLine+
'(MIN)=(min)'+NewLine+
'VISIBLE=вмей'+NewLine+
'CURSOR=чешсеш'+NewLine+
'GLOBAL=вмбмй'+NewLine+
'X=X'+NewLine+
'Y=Y'+NewLine+
'Z=Z'+NewLine+
'3D=3D'+NewLine+
'HORIZ. LINE=че аефчй'+NewLine+
'LABEL AND PERCENT=ъеейъ еазеж'+NewLine+
'LABEL AND VALUE=ъеейъ етшк'+NewLine+
'LABEL AND PERCENT TOTAL=ъеейъ еазеж лемм'+NewLine+
'PERCENT TOTAL=азеж лемм'+NewLine+
'MSEC.=ощрйд'+NewLine+
'SUBTRACT=мдзсйш'+NewLine+
'MULTIPLY=мдлфйм'+NewLine+
'DIVIDE=мзмч'+NewLine+
'STAIRS=огшвеъ'+NewLine+
'MOMENTUM=оеориен'+NewLine+
'AVERAGE=ооецт'+NewLine+
'XML=XML'+NewLine+
'HTML TABLE=HTML ибмд '+NewLine+
'EXCEL=Excel'+NewLine+
'NONE=лмен'+NewLine+
'(NONE)=лмен'+NewLine+
'WIDTH=шезб'+NewLine+
'HEIGHT=вебд'+NewLine+
'COLOR EACH=лм цбт'+NewLine+
'STACK=тшйод'+NewLine+
'STACKED=отшн'+NewLine+
'STACKED 100%=100% отшн'+NewLine+
'AXIS=цйш'+NewLine+
'LENGTH=аешк'+NewLine+
'CANCEL=мбим'+NewLine+
'SCROLL=фс вмймд'+NewLine+
'INCREMENT=двгмд'+NewLine+
'VALUE=тшк'+NewLine+
'STYLE=свреп'+NewLine+
'JOIN=зйбеш'+NewLine+
'AXIS INCREMENT=двгмъ цйш'+NewLine+
'AXIS MAXIMUM AND MINIMUM=очсйоен еойрйоен щм цйш'+NewLine+
'% BAR WIDTH=шезб щм тоегд %'+NewLine+
'% BAR OFFSET=дтбшдщм тоегд %'+NewLine+
'BAR SIDE MARGINS=щемййн щм тоегд'+NewLine+
'AUTO MARK POSITION=аеие сйоп ойчен'+NewLine+
'DARK BAR 3D SIDES=цг лдд щм тогеъ 3гй'+NewLine+
'MONOCHROME=оерелшен'+NewLine+
'COLORS=цбтйн'+NewLine+
'DEFAULT=бшйшъ озгм'+NewLine+
'MEDIAN=зцйеп'+NewLine+
'IMAGE=гоеъ'+NewLine+
'DAYS=йойн'+NewLine+
'WEEKDAYS=йен зем'+NewLine+
'TODAY=дйен'+NewLine+
'SUNDAY=йен шащеп'+NewLine+
'MONTHS=згщйн'+NewLine+
'LINES=чеейн'+NewLine+
'UPPERCASE=тймй'+NewLine+
'STICK=рш'+NewLine+
'CANDLE WIDTH=шезб щм рш'+NewLine+
'BAR=тоегйн'+NewLine+
'OPEN CLOSE=мфъез мсвеш'+NewLine+
'DRAW 3D=3D мцййш'+NewLine+
'DARK 3D=3D лдд'+NewLine+
'SHOW OPEN=мдцйв фъез'+NewLine+
'SHOW CLOSE=мдцйв свеш'+NewLine+
'UP CLOSE=свеш мотмд'+NewLine+
'DOWN CLOSE=свеш моид'+NewLine+
'CIRCLED=твем'+NewLine+
'CIRCLE=тйвем'+NewLine+
'3 DIMENSIONS=ъмъ-ойогй'+NewLine+
'ROTATION=шеицйд'+NewLine+
'RADIUS=шгйес'+NewLine+
'HOURS=щтеъ'+NewLine+
'HOUR=щтд'+NewLine+
'MINUTES=гчеъ'+NewLine+
'SECONDS=щрйеъ'+NewLine+
'FONT=фери'+NewLine+
'INSIDE=бфрйн'+NewLine+
'ROTATED=осебб'+NewLine+
'ROMAN=шеой'+NewLine+
'TRANSPARENCY=щчйфеъ'+NewLine+
'DRAW BEHIND=мцййш оазшй'+NewLine+
'RANGE=иеез'+NewLine+
'PALETTE=фмиъ цбтйн'+NewLine+
'STEPS=цтгйн'+NewLine+
'GRID=чей шщъ'+NewLine+
'GRID SIZE=вегм чей шщъ'+NewLine+
'ALLOW DRAG=мдшщеъ вшйшд'+NewLine+
'AUTOMATIC=аеиеоий'+NewLine+
'LEVEL=шод'+NewLine+
'LEVELS POSITION=ойчен бшод'+NewLine+
'SNAP=мъфес'+NewLine+
'FOLLOW MOUSE=тчб тлбш'+NewLine+
'TRANSPARENT=щчеу'+NewLine+
'ROUND FRAME=освшъ твемд'+NewLine+
'FRAME=освшъ'+NewLine+
'START=дъзмд'+NewLine+
'END=сеу'+NewLine+
'MIDDLE=аоцт'+NewLine+
'NO MIDDLE=ма аоцт'+NewLine+
'DIRECTION=лйееп'+NewLine+
'DATASOURCE=очеш ръерйн'+NewLine+
'AVAILABLE=жойп'+NewLine+
'SELECTED=рбзш'+NewLine+
'CALC=мзщб'+NewLine+
'GROUP BY=мсеев мфй'+NewLine+
'OF=щм'+NewLine+
'HOLE %=зеш %'+NewLine+
'RESET POSITIONS=фежйцйеъ оафсеъ'+NewLine+
'MOUSE BUTTON=лфъеш тлбш'+NewLine+
'ENABLE DRAWING=мдшщеъ цйеш'+NewLine+
'ENABLE SELECT=мдшщеъ бзйшд'+NewLine+
'ORTHOGONAL=йщш-жеейъ'+NewLine+
'ANGLE=жеейъ'+NewLine+
'ZOOM TEXT=двгмд/дчирд ичси'+NewLine+
'PERSPECTIVE=фшсфчийбд'+NewLine+
'ZOOM=двгмд/дчирд'+NewLine+
'ELEVATION=дшод'+NewLine+
'BEHIND=оазеш'+NewLine+
'AXES=цйшйн'+NewLine+
'SCALES=счмаеъ'+NewLine+
'TITLE=леъшъ'+NewLine+
'TICKS=сйорйн'+NewLine+
'MINOR=ощрй'+NewLine+
'CENTERED=ооешлж'+NewLine+
'CENTER=ошлж'+NewLine+
'PATTERN COLOR EDITOR=тешк ъбрйъ цбт'+NewLine+
'START VALUE=тшк дъзмъй'+NewLine+
'END VALUE=тшк сефй'+NewLine+
'COLOR MODE=оцб цбт'+NewLine+
'LINE MODE=оцб че'+NewLine+
'HEIGHT 3D=3D вебд'+NewLine+
'OUTLINE=ойъаш'+NewLine+
'PRINT PREVIEW=дцв мфрй дгфсд'+NewLine+
'ANIMATED=арйоцйд'+NewLine+
'ALLOW=мдшщеъ'+NewLine+
'DASH=че гч'+NewLine+
'DOT=рчегд'+NewLine+
'DASH DOT DOT=че очеече'+NewLine+
'PALE=зйееш'+NewLine+
'STRONG=зжч'+NewLine+
'WIDTH UNITS=йзйгеъ шезб'+NewLine+
'FOOT=швм'+NewLine+
'SUBFOOT=ъъ-швм'+NewLine+
'SUBTITLE=леъшъ ощрй'+NewLine+
'LEGEND=очша'+NewLine+
'COLON=рчегеъййн'+NewLine+
'AXIS ORIGIN=цйш оеца'+NewLine+
'UNITS=йзйгеъ'+NewLine+
'PYRAMID=фйшойгд'+NewLine+
'DIAMOND=йдмен'+NewLine+
'CUBE=чебййд'+NewLine+
'TRIANGLE=ощемщ'+NewLine+
'STAR=лелб'+NewLine+
'SQUARE=шйбет'+NewLine+
'DOWN TRIANGLE=ощемщ дфек'+NewLine+
'SMALL DOT=рчегд чирд'+NewLine+
'LOAD=итйрд'+NewLine+
'FILE=чебх'+NewLine+
'RECTANGLE=омбп'+NewLine+
'HEADER=леъшъ тмйерд'+NewLine+
'CLEAR=мрчеъ'+NewLine+
'ONE HOUR=щтд азъ'+NewLine+
'ONE YEAR=щрд азъ'+NewLine+
'ELLIPSE=амйфсд'+NewLine+
'CONE=зшеи'+NewLine+
'ARROW=зх'+NewLine+
'CYLLINDER=вмйм'+NewLine+
'TIME=жоп'+NewLine+
'BRUSH=обшщъ'+NewLine+
'LINE=че'+NewLine+
'VERTICAL LINE=че арлй'+NewLine+
'AXIS ARROWS=цйш зцйн'+NewLine+
'MARK TIPS=сйорйн олерйн'+NewLine+
'DASH DOT=че очеече'+NewLine+
'COLOR BAND=фс цбт'+NewLine+
'COLOR LINE=че цбт'+NewLine+
'INVERT. TRIANGLE=ощемщ дфек'+NewLine+
'INVERT. PYRAMID=фйшойгд дфелд'+NewLine+
'INVERTED PYRAMID=фйшойгд дфелд'+NewLine+
'SERIES DATASOURCE TEXT EDITOR=тешк ичси щмочеш ръерйн сйгшеъ'+NewLine+
'SOLID=оецч'+NewLine+
'WIREFRAME=освшъ зеи'+NewLine+
'DOTFRAME=освшъ рчегеъ'+NewLine+
'SIDE BRUSH=обшщъ цггйъ'+NewLine+
'SIDE=цг'+NewLine+
'SIDE ALL=лм дцггйн'+NewLine+
'ANNOTATION=фйшещ'+NewLine+
'ROTATE=мсебб'+NewLine+
'SMOOTH PALETTE=мез цбтйн змч'+NewLine+
'CHART TOOLS GALLERY=вмшйд щм лмйн'+NewLine+
'ADD=мдсйу'+NewLine+
'BORDER EDITOR=тешк вбем'+NewLine+
'DRAWING MODE=оцб цйеш'+NewLine+
'CLOSE CIRCLE=тйвем свйшд'+NewLine+
'PICTURE=ъоерд'+NewLine+
'NATIVE=очеой'+NewLine+
'DATA=ръерйн'+NewLine+
'KEEP ASPECT RATIO=щоеш фшефешцйд'+NewLine+
'COPY=дтъч'+NewLine+
'SAVE=щоеш'+NewLine+
'SEND=щмз'+NewLine+
'INCLUDE SERIES DATA=млмем ръерйн сйгшеъ'+NewLine+
'FILE SIZE=вегм щм чебх'+NewLine+
'INCLUDE=млмем'+NewLine+
'POINT INDEX=огг рчегеъ'+NewLine+
'POINT LABELS=ъеейеъ рчегеъ'+NewLine+
'DELIMITER=ъезн'+NewLine+
'DEPTH=теоч'+NewLine+
'COMPRESSION LEVEL=шод щм гзйсд'+NewLine+
'COMPRESSION=гзйсд'+NewLine+
'PATTERNS=ъбрйеъ'+NewLine+
'LABEL=ъеейъ'+NewLine+
'GROUP SLICES=мчбх ореъ'+NewLine+
'EXPLODE BIGGEST=мрфх дорд двгемд'+NewLine+
'TOTAL ANGLE=жеейъ лемм'+NewLine+
'HORIZ. SIZE=вегм аефчй'+NewLine+
'VERT. SIZE=вегм арлй'+NewLine+
'SHAPES=цешеъ'+NewLine+
'INFLATE MARGINS=щемййн орефзйн'+NewLine+
'QUALITY=айлеъ'+NewLine+
'SPEED=одйшеъ'+NewLine+
'% QUALITY=айлеъ%'+NewLine+
'GRAY SCALE=семн щзеш-мбп'+NewLine+
'PERFORMANCE=бйцет'+NewLine+
'BROWSE=тйеп'+NewLine+
'TILED=фшещ'+NewLine+
'HIGH=вбед'+NewLine+
'LOW=роек'+NewLine+
'DATABASE CHART=ъшщйн бсйс ръерйн'+NewLine+
'NON DATABASE CHART=ъшщйн ма бсйс ръерйн'+NewLine+
'HELP=тжшд'+NewLine+
'NEXT >=дба >'+NewLine+
'< BACK=< бзжшд'+NewLine+
'TEECHART WIZARD=TeeChart ащу'+NewLine+
'PERCENT=азеж'+NewLine+
'PIXELS=фйчсмйн'+NewLine+
'ERROR WIDTH=итеъ шезб'+NewLine+
'ENHANCED=ощефш'+NewLine+
'VISIBLE WALLS=озйцеъ вмейеъ'+NewLine+
'ACTIVE=фтйм'+NewLine+
'DELETE=мозеч'+NewLine+
'ALIGNMENT=ййщеш'+NewLine+
'ADJUST FRAME=мдъайн освшъ'+NewLine+
'HORIZONTAL=аефчй'+NewLine+
'VERTICAL=арлй'+NewLine+
'VERTICAL POSITION=ойчен арлй'+NewLine+
'NUMBER=осфш'+NewLine+
'LEVELS=шоеъ'+NewLine+
'OVERLAP=зфйфд'+NewLine+
'STACK 100%=тшйод 100%'+NewLine+
'MOVE=мрет'+NewLine+
'CLICK=чмйч'+NewLine+
'DELAY=гзййд'+NewLine+
'DRAW LINE=мцййш че'+NewLine+
'FUNCTIONS=ферчцйеъ'+NewLine+
'SOURCE SERIES=сйгшеъ очеш'+NewLine+
'ABOVE=мотмд'+NewLine+
'BELOW=оъзъ м'+NewLine+
'Dif. Limit=двбмд ощърд'+NewLine+
'WITHIN=бфрйн'+NewLine+
'EXTENDED=оешзб'+NewLine+
'STANDARD=ъчрй'+NewLine+
'STATS=сиийсийчд'+NewLine+
'FINANCIAL=фйррсй'+NewLine+
'OTHER=азшйн'+NewLine+
'TEECHART GALLERY=TeeChart вмшйд щм ъшщйойн '+NewLine+
'CONNECTING LINES=чеейн озебшйн'+NewLine+
'REDUCTION=цоцен'+NewLine+
'LIGHT=аеш'+NewLine+
'INTENSITY=тецод'+NewLine+
'FONT OUTLINES=фери ойъаш'+NewLine+
'SMOOTH SHADING=дцммд змчд'+NewLine+
'AMBIENT LIGHT=аеш осбйб'+NewLine+
'MOUSE ACTION=фетмъ тлбш'+NewLine+
'CLOCKWISE=блйееп дщтеп'+NewLine+
'ANGLE INCREMENT=двгмъ жеейъ'+NewLine+
'RADIUS INCREMENT=двгмъ шгйес'+NewLine+
'PRINTER=огфсъ'+NewLine+
'SETUP=двгшеъ'+NewLine+
'ORIENTATION=аешйарицйд'+NewLine+
'PORTRAIT=маешк'+NewLine+
'LANDSCAPE=мшезб'+NewLine+
'MARGINS (%)= (%) щемййн'+NewLine+
'MARGINS=щемййн'+NewLine+
'DETAIL=фши'+NewLine+
'MORE=йеъш'+NewLine+
'PROPORTIONAL=фшефешцйермй'+NewLine+
'VIEW MARGINS=ошад щемййн'+NewLine+
'RESET MARGINS=мафс щемййн'+NewLine+
'PRINT=дгфсд'+NewLine+
'TEEPREVIEW EDITOR=тешк дцвд оечгоъ'+NewLine+
'ALLOW MOVE=мдшщеъ мрет'+NewLine+
'ALLOW RESIZE=мдшщеъ щйрей вегм'+NewLine+
'SHOW IMAGE=дцв гоеъ'+NewLine+
'DRAG IMAGE=ощк гоеъ'+NewLine+
'AS BITMAP=лое бйиоаф'+NewLine+
'SIZE %= % вегм'+NewLine+
'FIELDS=щгеъ'+NewLine+
'SOURCE=очеш'+NewLine+
'SEPARATOR=офшйг'+NewLine+
'NUMBER OF HEADER LINES=чеейн леъшъ'+NewLine+
'COMMA=фсйч'+NewLine+
'EDITING=тшйлд'+NewLine+
'TAB=ибемцйд'+NewLine+
'SPACE=шеез'+NewLine+
'ROUND RECTANGLE=шйбет отвм'+NewLine+
'BOTTOM=ъзъйъ'+NewLine+
'RIGHT=йойп'+NewLine+
'C PEN= C ти'+NewLine+
'R PEN=R ти'+NewLine+
'C LABELS=C ъеейъ'+NewLine+
'R LABELS=R ъеейъ'+NewLine+
'MULTIPLE BAR=тоегеъ шбеъ'+NewLine+
'MULTIPLE AREAS=щизйн шбйн'+NewLine+
'STACK GROUP=чбецд тшйопъ'+NewLine+
'BOTH=щрйдн'+NewLine+
'BACK DIAGONAL=амлсеп азшй'+NewLine+
'B.DIAGONAL=амлсеп азешй'+NewLine+
'DIAG.CROSS=цмб амлсерй'+NewLine+
'WHISKER=щфн'+NewLine+
'CROSS=цмб'+NewLine+
'DIAGONAL CROSS=цмб амлсерй'+NewLine+
'LEFT RIGHT=ощоам мйойп'+NewLine+
'RIGHT LEFT=ойойп мщоам'+NewLine+
'FROM CENTER=оошлж'+NewLine+
'FROM TOP LEFT=омотмд щоамд'+NewLine+
'FROM BOTTOM LEFT=омоид щоамд'+NewLine+
'SHOW WEEKDAYS=дцв йой зем'+NewLine+
'SHOW MONTHS=дцв згщйн'+NewLine+
'TRAILING DAYS=дцв щтшйъ йойн'+NewLine+
'SHOW TODAY=дцв дйен'+NewLine+
'TRAILING=щтшйъ'+NewLine+
'LOWERED=оефзъ'+NewLine+
'RAISED=беми'+NewLine+
'HORIZ. OFFSET=чйжеж аефчй'+NewLine+
'VERT. OFFSET=чйжеж арлй'+NewLine+
'INNER=фрйой'+NewLine+
'LEN=аешк'+NewLine+
'AT LABELS ONLY=шч бъеейеъ'+NewLine+
'MAXIMUM=очсйоен'+NewLine+
'MINIMUM=ойрйоен'+NewLine+
'CHANGE=щйрей'+NewLine+
'LOGARITHMIC=мевшйиой'+NewLine+
'LOG BASE=бсйс мевшйиой'+NewLine+
'DESIRED INCREMENT=двгмд шцейд'+NewLine+
'(INCREMENT)=(двгмд)'+NewLine+
'MULTI-LINE=оемий-че'+NewLine+
'MULTI LINE=оемий-че'+NewLine+
'RESIZE CHART=мщреъ вегм ъшщйн'+NewLine+
'X AND PERCENT=еазеж X'+NewLine+
'X AND VALUE=етшк X'+NewLine+
'RIGHT PERCENT=азеж йойп'+NewLine+
'LEFT PERCENT=азеж щоам'+NewLine+
'LEFT VALUE=тшк щоам'+NewLine+
'RIGHT VALUE=тшк щоам'+NewLine+
'PLAIN=ичси'+NewLine+
'LAST VALUES=тшлйн азшерйн'+NewLine+
'SERIES VALUES=тшлйн сйгшд'+NewLine+
'SERIES NAMES=щоеъ сйгшд'+NewLine+
'NEW=згщ'+NewLine+
'EDIT=тшйлд'+NewLine+
'PANEL COLOR=цбт мез'+NewLine+
'TOP BOTTOM=омотмд моид'+NewLine+
'BOTTOM TOP=омоид мотмд'+NewLine+
'DEFAULT ALIGNMENT=бшйшъ озгм щм ййщеш'+NewLine+
'EXPONENTIAL=отшйлй'+NewLine+
'LABELS FORMAT=тйцеб ъеейеъ'+NewLine+
'MIN. SEPARATION %=% дфшгд ойрйомйъ'+NewLine+
'YEAR=щрд'+NewLine+
'MONTH=зегщ'+NewLine+
'WEEK=щбет'+NewLine+
'WEEKDAY=йен зем'+NewLine+
'MARK=сйоп'+NewLine+
'ROUND FIRST=тйвем шащеп'+NewLine+
'LABEL ON AXIS=ъеейъ тм дцйш'+NewLine+
'COUNT=сфйшд'+NewLine+
'POSITION %=% ойчен'+NewLine+
'START %=% дъзмд'+NewLine+
'END %=% сеу'+NewLine+
'OTHER SIDE=цг щрй'+NewLine+
'INTER-CHAR SPACING=шйеез бйп ъейн'+NewLine+
'VERT. SPACING=шйеез арлй'+NewLine+
'POSITION OFFSET %=% ойчен дчйжеж'+NewLine+
'GENERAL=лммй'+NewLine+
'MANUAL=йгрй'+NewLine+
'PERSISTENT=оъойг'+NewLine+
'PANEL=мез'+NewLine+
'ALIAS=лйрей'+NewLine+
'2D=2D'+NewLine+
'ADX=ADX'+NewLine+
'BOLLINGER=Bollinger'+NewLine+
'TEEOPENGL EDITOR= OpenGL тешк'+NewLine+
'FONT 3D DEPTH=&3D теоч щм фери'+NewLine+
'NORMAL=решомй'+NewLine+
'TEEFONT EDITOR=тешк ферийн'+NewLine+
'CLIP POINTS=рчегеъ дгч'+NewLine+
'CLIPPED=дегч'+NewLine+
'3D %=3D %'+NewLine+
'QUANTIZE=мзмч'+NewLine+
'QUANTIZE 256=256 мзмч'+NewLine+
'DITHER=шии'+NewLine+
'VERTICAL SMALL=арлй чип'+NewLine+
'HORIZ. SMALL=аефчй чип'+NewLine+
'DIAG. SMALL=амлсерй чип'+NewLine+
'BACK DIAG. SMALL=амлсерй чип дфек'+NewLine+
'DIAG. CROSS SMALL=цмб чип амлсерй'+NewLine+
'MINIMUM PIXELS=ойрйоен фйчсмйн'+NewLine+
'ALLOW SCROLL=мдшщеъ фс вмймд'+NewLine+
'SWAP=дзмфд'+NewLine+
'GRADIENT EDITOR=тешк дгшвд'+NewLine+
'TEXT STYLE=сйвреп щм ичси'+NewLine+
'DIVIDING LINES=чей дфшгд'+NewLine+
'SYMBOLS=сомйн'+NewLine+
'CHECK BOXES=ъйбеъ сйоеп'+NewLine+
'FONT SERIES COLOR=цбт сйгшд'+NewLine+
'LEGEND STYLE=сйвреп щм очша'+NewLine+
'POINTS PER PAGE=рчегеъ бгу'+NewLine+
'SCALE LAST PAGE=мдтфйм гу азшеп'+NewLine+
'CURRENT PAGE LEGEND=очша щм дгу дрелзй'+NewLine+
'BACKGROUND=шчт'+NewLine+
'BACK IMAGE=ъоеръ шчт'+NewLine+
'STRETCH=оъз'+NewLine+
'TILE=фшещ'+NewLine+
'BORDERS=вбемеъ'+NewLine+
'CALCULATE EVERY=мзщб длм'+NewLine+
'NUMBER OF POINTS=осфш рчегеъ'+NewLine+
'RANGE OF VALUES=ъзен тшлйн'+NewLine+
'FIRST=шащеп'+NewLine+
'LAST=азшеп'+NewLine+
'ALL POINTS=лм дрчегеъ'+NewLine+
'DATA SOURCE=очеш ръерйн'+NewLine+
'WALLS=гфреъ'+NewLine+
'PAGING=гйфгеу'+NewLine+
'CLONE=теъч'+NewLine+
'TITLES=леъшеъ'+NewLine+
'TOOLS=лмйн'+NewLine+
'EXPORT=йцеа'+NewLine+
'CHART=ъшщйн'+NewLine+
'BACK=шчт'+NewLine+
'LEFT AND RIGHT=щоам ейойп'+NewLine+
'SELECT A CHART STYLE=бзш сйвреп щм ъшщйн'+NewLine+
'SELECT A DATABASE TABLE=бзш ибмд ббсйс ръерйн'+NewLine+
'TABLE=ибмд'+NewLine+
'SELECT THE DESIRED FIELDS TO CHART=бзш щгеъ мъшщйн'+#13

{$IFDEF LCL}
;  TeeHebrewLanguage.Text:=TeeHebrewLanguage.Text
{$ENDIF}

+
'SELECT A TEXT LABELS FIELD=бзш щгд мъеейъ'+NewLine+
'CHOOSE THE DESIRED CHART TYPE=бзш сев щм ъшщйн'+NewLine+
'CHART PREVIEW=дцв ъшщйн мфрй дгфсд'+NewLine+
'SHOW LEGEND=дцв очша'+NewLine+
'SHOW MARKS=дцв сйорйн'+NewLine+
'FINISH=мсййн'+NewLine+
'RANDOM=ачшай'+NewLine+
'DRAW EVERY=цййш длм'+NewLine+
'ARROWS=зцйн'+NewLine+
'ASCENDING=сгш темр'+NewLine+
'DESCENDING=сгш йешг'+NewLine+
'VERTICAL AXIS=цйш арлй'+NewLine+
'DATETIME=ъашйк/жоп'+NewLine+
'TOP AND BOTTOM=тмйеп еъзъеп'+NewLine+
'HORIZONTAL AXIS=цйш аефчй'+NewLine+
'PERCENTS=азежйн'+NewLine+
'VALUES=тшлйн'+NewLine+
'FORMATS=фешоийн'+NewLine+
'SHOW IN LEGEND=дцв бочша'+NewLine+
'SORT=ойеп'+NewLine+
'MARKS=сйорйн'+NewLine+
'BEVEL INNER=щйфет фрйой'+NewLine+
'BEVEL OUTER=щйфет зйцерй'+NewLine+
'PANEL EDITOR=тешк фрмйн'+NewLine+
'CONTINUOUS=шцеу'+NewLine+
'HORIZ. ALIGNMENT=ййщеш аефчй'+NewLine+
'EXPORT CHART=йцеа ъшщйн'+NewLine+
'BELOW %= %оъзъ м-'+NewLine+
'BELOW VALUE=оъзъ мтшк'+NewLine+
'NEAREST POINT=дрчегд дчшебд'+NewLine+
'DRAG MARKS=вшш сйорйн'+NewLine+
'TEECHART PRINT PREVIEW=дцв мфрй дгфсд'+NewLine+
'X VALUE=тшк X'+NewLine+
'X AND Y VALUES=тшлйн X еY'+NewLine+
'SHININESS=бшч'+NewLine+
'ALL SERIES VISIBLE=лм дсйгшеъ вмейеъ'+NewLine+
'MARGIN=щемййн'+NewLine+
'DIAGONAL=амлсеп'+NewLine+
'LEFT TOP=тмйеп щоамй'+NewLine+
'LEFT BOTTOM=ъзъеп щоамй'+NewLine+
'RIGHT TOP=тмйеп йойп'+NewLine+
'RIGHT BOTTOM=ъзъеп йойп'+NewLine+
'EXACT DATE TIME=ъашйк/жоп огеййч'+NewLine+
'RECT. GRADIENT=дгшвд'+NewLine+
'CROSS SMALL=цмб чип'+NewLine+
'AVG=ооецт'+NewLine+
'FUNCTION=ферчцйд'+NewLine+
'AUTO=аеие'+NewLine+
'ONE MILLISECOND=оймйщрййд азъ'+NewLine+
'ONE SECOND=щрйд азъ'+NewLine+
'FIVE SECONDS=зощ щрйеъ'+NewLine+
'TEN SECONDS=тщш щрйеъ'+NewLine+
'FIFTEEN SECONDS=зощ-тщшд щрйеъ'+NewLine+
'THIRTY SECONDS=щмещйн щрйеъ'+NewLine+
'ONE MINUTE=гчд азъ'+NewLine+
'FIVE MINUTES=зощ гчеъ'+NewLine+
'TEN MINUTES=тщш гчеъ'+NewLine+
'FIFTEEN MINUTES=зощ-тщшд гчеъ'+NewLine+
'THIRTY MINUTES=щмещйн гчеъ'+NewLine+
'TWO HOURS=щъййн щтеъ'+NewLine+
'TWO HOURS=щъййн щтеъ'+NewLine+      
'SIX HOURS=щщ щтеъ'+NewLine+
'TWELVE HOURS=щъййн-тщш щтеъ'+NewLine+
'ONE DAY=йен азг'+NewLine+
'TWO DAYS=щрй йойн'+NewLine+
'THREE DAYS=щмещд йойн'+NewLine+
'ONE WEEK=щбет азг'+NewLine+
'HALF MONTH=зцй-зегщ'+NewLine+
'ONE MONTH=зегщ азг'+NewLine+
'TWO MONTHS=щрй згщйн'+NewLine+
'THREE MONTHS=щмещд згщйн'+NewLine+
'FOUR MONTHS=ашбтд зегщйн'+NewLine+
'SIX MONTHS=щщд згщйн'+NewLine+
'IRREGULAR=зшйв'+NewLine+
'CLICKABLE=чмйч афщшй'+NewLine+
'ROUND=твем'+NewLine+
'FLAT=щъез'+NewLine+
'PIE=тевд'+NewLine+
'HORIZ. BAR=тоегд аефчйъ'+NewLine+
'BUBBLE=бетд'+NewLine+
'SHAPE=цешд'+NewLine+
'POINT=рчегд'+NewLine+
'FAST LINE=че одйш'+NewLine+
'CANDLE=рш'+NewLine+
'VOLUME=рфз'+NewLine+
'HORIZ LINE=че аефчй'+NewLine+
'SURFACE=ощиз'+NewLine+
'LEFT AXIS=цйш щоамй'+NewLine+
'RIGHT AXIS=цйш йойп'+NewLine+
'TOP AXIS=цйш тмйеп'+NewLine+
'BOTTOM AXIS=цйш ъзъеп'+NewLine+
'CHANGE SERIES TITLE=ъщрд аъ длеъшъ щм сйгшд'+NewLine+
'NEW SERIES TITLE:=леъшъ сйгшд згщд'+NewLine+
'DELETE %S ?=мйозеч %s ?'+NewLine+
'DESIRED %S INCREMENT= %s двгмд шцеййд'+NewLine+
'INCORRECT VALUE. REASON: %S= %s: тшк ма рлеп - сйбд'+NewLine+
'FillSampleValues NumValues must be > 0=дййбйн мйдеъ > 0 FillSample тшлйн'+NewLine+
'VISIT OUR WEB SITE != !щмре Web ра мбчш аъ даъш'+NewLine+
'SHOW PAGE NUMBER=дцв осфш гу'+NewLine+
'PAGE NUMBER=осфш гу'+NewLine+
'PAGE %D OF %D= %d о %d гу'+NewLine+
'TEECHART LANGUAGE SELECTOR=TeeChart щфеъ щм'+NewLine+
'CHOOSE A LANGUAGE=бзш щфд'+NewLine+
'SELECT ALL=бзш длм'+NewLine+
'MOVE UP=рт мотмд'+NewLine+
'MOVE DOWN=рт моид'
;
  end;
end;

Procedure TeeSetHebrew;
begin
  TeeCreateHebrew;
  TeeLanguage:=TeeHebrewLanguage;
  TeeHebrewConstants;
  TeeLanguageHotKeyAtEnd:=False;
  TeeLanguageCanUpper:=True;
end;

initialization
finalization
  FreeAndNil(TeeHebrewLanguage);
end.
