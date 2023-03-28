unit TeeSwedish;
{$I TeeDefs.inc}

interface

uses
  Classes,
  {$IFDEF FMX}
  FMXTee.ProConstants
  {$ELSE}
  TeeProCo
  {$ENDIF};

var TeeSwedishLanguage:TLanguageStrings=nil;

Procedure TeeSetSwedish;
Procedure TeeCreateSwedish;

implementation

uses
  SysUtils,
  {$IFDEF FMX}
  FMXTee.Constants, FMXTee.Languages.Translate
  {$ELSE}
  TeeConst, TeeTranslate
  {$ENDIF};

Procedure TeeSwedishConstants;
begin
  { TeeConst }
  TeeMsg_Copyright          :='(c) 1995-2021 Steema Software';
  TeeMsg_LegendFirstValue   :='Fцrsta Fцrklarande Vдrdet mеste vara > 0';
  TeeMsg_LegendColorWidth   :='Fцrklaringens Fдrgbredd mеste vara > 0%';
  TeeMsg_SeriesSetDataSource:='Inget Цverordnat Diagram fцr att validera Datakдlla';
  TeeMsg_SeriesInvDataSource:='Ingen giltig Datakдlla: %s';
  TeeMsg_AxisLogDateTime    :='DatumTid Axeln kan inte vara Logaritmisk ';
  TeeMsg_AxisLogNotPositive :='Min och Max vдrde fцr Logaritmisk Axel mеste vara >= 0';
  TeeMsg_AxisLabelSep       :='Etiketternas Separation % mеste vara > 0';
  TeeMsg_AxisIncrementNeg   :='Axelns цkning mеste vara >= 0';
  TeeMsg_AxisMinMax         :='Axelns Minimum Vдrde mеste vara <= Maximum';
  TeeMsg_AxisMaxMin         :='Axelns Maximum Vдrde bцr vara >= Minimum';
  TeeMsg_AxisLogBase        :='Axelns Logaritmiska Bas bцr vara >= 2';
  TeeMsg_MaxPointsPerPage   :='MaxPunkterPerSida mеste vara >= 0';
  TeeMsg_CircularSeries     :='Sammanhдngande Cirkel Serier дr inte tillеtet';

  TeeMsg_DefaultPercentOf   :='%s av %s';
  TeeMsg_DefaultPercentOf2  :='%s'+NewLine+'av %s';
  TeeMsg_DefPercentFormat   :='##0.## %';
  TeeMsg_DefValueFormat     :='#,##0.###';
  TeeMsg_DefLogValueFormat  :='#.0 "x10" E+0';
  TeeMsg_AxisTitle          :='Axel Titel';
  TeeMsg_AxisLabels         :='Axel Etiketter';
  TeeMsg_RefreshInterval    :='Uppdaterings Intervall mеste vara mellan 0 och 60';
  TeeMsg_SeriesParentNoSelf :='Serie Цverordnat Diagram дr inte jag sjдlv!';
  TeeMsg_GalleryLine        :='Linje';
  TeeMsg_GalleryPoint       :='Punkt';
  TeeMsg_GalleryArea        :='Yta';
  TeeMsg_GalleryBar         :='Stapel';
  TeeMsg_GalleryHorizBar    :='Liggande';
  TeeMsg_Stack              :='Stapel';
  TeeMsg_GalleryPie         :='Paj';
  TeeMsg_GalleryCircled     :='Cirkel';
  TeeMsg_GalleryFastLine    :='Snabb Linje';
  TeeMsg_GalleryHorizLine   :='Horis. Linje';

  TeeMsg_PieSample1         :='Bilar';
  TeeMsg_PieSample2         :='Telefoner';
  TeeMsg_PieSample3         :='Bord';
  TeeMsg_PieSample4         :='Skдrmar';
  TeeMsg_PieSample5         :='Lampor';
  TeeMsg_PieSample6         :='Tangentbord';
  TeeMsg_PieSample7         :='Cyklar';
  TeeMsg_PieSample8         :='Stolar';

  TeeMsg_GalleryLogoFont    :='Courier New';
  TeeMsg_Editing            :='Дndrar %s';

  TeeMsg_GalleryStandard    :='Standard';
  TeeMsg_GalleryExtended    :='Utцkad';
  TeeMsg_GalleryFunctions   :='Funktioner';

  TeeMsg_EditChart          :='Дn&dra Diagram...';
  TeeMsg_PrintPreview       :='&Fцrhandsgranska...';
  TeeMsg_ExportChart        :='E&xportera Diagram...';
  TeeMsg_CustomAxes         :='Egen Axel...';

  TeeMsg_InvalidEditorClass :='%s: Ogiltig Redigerings Klass: %s';
  TeeMsg_MissingEditorClass :='%s: har ingen Redigerings Dialog';

  TeeMsg_GalleryArrow       :='Pil';

  TeeMsg_ExpFinish          :='&Avsluta';
  TeeMsg_ExpNext            :='&Nдsta >';

  TeeMsg_GalleryGantt       :='Staplad';

  TeeMsg_GanttSample1       :='Design';
  TeeMsg_GanttSample2       :='Prototyp';
  TeeMsg_GanttSample3       :='Utveckling';
  TeeMsg_GanttSample4       :='Fцrsдljning';
  TeeMsg_GanttSample5       :='Marknadsfцring';
  TeeMsg_GanttSample6       :='Prov';
  TeeMsg_GanttSample7       :='Tillv.';
  TeeMsg_GanttSample8       :='Rдttning';
  TeeMsg_GanttSample9       :='Ny Version';
  TeeMsg_GanttSample10      :='Bankvдsen';

  TeeMsg_ChangeSeriesTitle  :='Дndra Serie Titel';
  TeeMsg_NewSeriesTitle     :='Ny Serie Titel:';
  TeeMsg_DateTime           :='DatumTid';
  TeeMsg_TopAxis            :='Цvre Axel';
  TeeMsg_BottomAxis         :='Nedre Axel';
  TeeMsg_LeftAxis           :='Vдnster Axel';
  TeeMsg_RightAxis          :='Hцger Axel';

  TeeMsg_SureToDelete       :='Radera %s ?';
  TeeMsg_DateTimeFormat     :='DatumTid For&mat:';
  TeeMsg_Default            :='Standard';
  TeeMsg_ValuesFormat       :='Vдrde For&mat:';
  TeeMsg_Maximum            :='Maximum';
  TeeMsg_Minimum            :='Minimum';
  TeeMsg_DesiredIncrement   :='Цnskad %s Цkning';

  TeeMsg_IncorrectMaxMinValue:='Ogiltigt vдrde. Anledning: %s';
  TeeMsg_EnterDateTime      :='Skriv [Antal Dagar] [tt:mm:ss]';

  TeeMsg_SureToApply        :='Spara Дndringar ?';
  TeeMsg_SelectedSeries     :='(Vald Serie)';
  TeeMsg_RefreshData        :='Uppdate&ra Data';

  TeeMsg_DefaultFontSize    :='8';
  TeeMsg_DefaultEditorSize  :='431';
  TeeMsg_FunctionAdd        :='Addera';
  TeeMsg_FunctionSubtract   :='Subtrahera';
  TeeMsg_FunctionMultiply   :='Multiplicera';
  TeeMsg_FunctionDivide     :='Dividera';
  TeeMsg_FunctionHigh       :='Hцg';
  TeeMsg_FunctionLow        :='Lеg';
  TeeMsg_FunctionAverage    :='Medel';

  TeeMsg_GalleryShape       :='Form';
  TeeMsg_GalleryBubble      :='Bubbla';
  TeeMsg_FunctionNone       :='Kopia';

  TeeMsg_None               :='(inget)';

  TeeMsg_PrivateDeclarations:='{ Private declarations }';
  TeeMsg_PublicDeclarations :='{ Public declarations }';

  TeeMsg_DefaultFontName    :=TeeMsg_DefaultEngFontName;

  TeeMsg_CheckPointerSize   :='Punkt storlek mеste vara >0';
  TeeMsg_About              :='&Om TeeChart...';

  tcAdditional              :='Ytterligare';
  tcDControls               :='Data Kontroller';
  tcQReport                 :='QReport';

  TeeMsg_DataSet            :='Datauppsдttning';
  TeeMsg_AskDataSet         :='&Datauppsдttning:';

  TeeMsg_SingleRecord       :='En Post';
  TeeMsg_AskDataSource      :='&Datakдlla:';

  TeeMsg_Summary            :='Sammandrag';

  TeeMsg_FunctionPeriod     :='FunktionsPeriod bцr vara >= 0';

  TeeMsg_TeeChartWizard     :='TeeChart Guide';
  TeeMsg_WizardTab          :='Fцretag';

  TeeMsg_ClearImage         :='&Rensa';
  TeeMsg_BrowseImage        :='Blдddra...';

  TeeMsg_WizardSureToClose  :='Дr du sдker pе att du vill stдnga TeeChart Guiden ?';
  TeeMsg_FieldNotFound      :='Fдlt %s existerar inte';

  TeeMsg_DepthAxis          :='Axel Djup';
  TeeMsg_PieOther           :='Andra';
  TeeMsg_ShapeGallery1      :='abc';
  TeeMsg_ShapeGallery2      :='123';
  TeeMsg_ValuesX            :='X';
  TeeMsg_ValuesY            :='Y';
  TeeMsg_ValuesPie          :='Paj';
  TeeMsg_ValuesBar          :='Stapel';
  TeeMsg_ValuesAngle        :='Vinkel';
  TeeMsg_ValuesGanttStart   :='Start';
  TeeMsg_ValuesGanttEnd     :='Slut';
  TeeMsg_ValuesGanttNextTask:='NдstaUppgift';
  TeeMsg_ValuesBubbleRadius :='Radie';
  TeeMsg_ValuesArrowEndX    :='SlutX';
  TeeMsg_ValuesArrowEndY    :='SlutY';
  TeeMsg_Legend             :='Fцrklaring';
  TeeMsg_Title              :='Titel';
  TeeMsg_Foot               :='Fot';
  TeeMsg_Period             :='Period';
  TeeMsg_PeriodRange        :='Period skala';
  TeeMsg_CalcPeriod         :='Berдkna %s varje:';
  TeeMsg_SmallDotsPen       :='Smе Punkter';

  TeeMsg_InvalidTeeFile     :='Ogiltigt Diagram i *.'+TeeMsg_TeeExtension+' fil';
  TeeMsg_WrongTeeFileFormat :='Fel *.'+TeeMsg_TeeExtension+' fil format';

  TeeMsg_ChartAxesCategoryName   :='Diagram Axlar';
  TeeMsg_ChartAxesCategoryDesc   :='Diagram Axlar, egenskaper och hдndelser ';
  TeeMsg_ChartWallsCategoryName  :='Diagram Vдggar';
  TeeMsg_ChartWallsCategoryDesc  :='Diagram Vдggar, egenskaper och hдndelser ';
  TeeMsg_ChartTitlesCategoryName :='Diagram Titlar';
  TeeMsg_ChartTitlesCategoryDesc :='Diagram Titlar, egenskaper och hдndelser';
  TeeMsg_Chart3DCategoryName     :='Diagram 3D';
  TeeMsg_Chart3DCategoryDesc     :='Diagram 3D, egenskaper och hдndelser';

  TeeMsg_CustomAxesEditor       :='Egen ';
  TeeMsg_Series                 :='Serie';
  TeeMsg_SeriesList             :='Serier...';

  TeeMsg_PageOfPages            :='Sida %d av %d';
  TeeMsg_FileSize               :='%d bytes';

  TeeMsg_First  :='Fцrsta';
  TeeMsg_Prior  :='Fцregеende';
  TeeMsg_Next   :='Nдsta';
  TeeMsg_Last   :='Sista';
  TeeMsg_Insert :='Infoga';
  TeeMsg_Delete :='Radera';
  TeeMsg_Edit   :='Дndra';
  TeeMsg_Post   :='Spara';
  TeeMsg_Cancel :='Avbryt';

  TeeMsg_All    :='(allt)';
  TeeMsg_Index  :='Index';
  TeeMsg_Text   :='Text';

  TeeMsg_AsBMP        :='som &Bitmapp';
  TeeMsg_BMPFilter    :='Bitmapp (*.bmp)|*.bmp';
  TeeMsg_AsEMF        :='som &Metafil';
  TeeMsg_EMFFilter    :='Utцkad Metafil (*.emf)|*.emf|Metafil (*.wmf)|*.wmf';
  TeeMsg_ExportPanelNotSet :='Panel egenskap дr inte satt till Export format';

  TeeMsg_Normal    :='Normal';
  TeeMsg_NoBorder  :='Ingen Ram';
  TeeMsg_Dotted    :='Prickad';
  TeeMsg_Colors    :='Fдrger';
  TeeMsg_Filled    :='Fylld';
  TeeMsg_Marks     :='Markeringar';
  TeeMsg_Stairs    :='Trappor';
  TeeMsg_Points    :='Punkter';
  TeeMsg_Height    :='Hцjd';
  TeeMsg_Hollow    :='Ihеlig';
  TeeMsg_Point2D   :='2D Punkt';
  TeeMsg_Triangle  :='Triangel';
  TeeMsg_Star      :='Stjдrna';
  TeeMsg_Circle    :='Cirkel';
  TeeMsg_DownTri   :='Ner Tri.';
  TeeMsg_Cross     :='Kors';
  TeeMsg_Diamond   :='Ruta';
  TeeMsg_NoLines   :='Inga Linjer';
  TeeMsg_Stack100  :='Stapla 100%';
  TeeMsg_Pyramid   :='Pyramid';
  TeeMsg_Ellipse   :='Ellips';
  TeeMsg_InvPyramid:='Omvдnd Pyramid';
  TeeMsg_Sides     :='Sidor';
  TeeMsg_SideAll   :='Sida Alla';
  TeeMsg_Patterns  :='Mцnster';
  TeeMsg_Exploded  :='Uppdelad';
  TeeMsg_Shadow    :='Skugga';
  TeeMsg_SemiPie   :='Halv Bit';
  TeeMsg_Rectangle :='Rektangel';
  TeeMsg_VertLine  :='Lodrдt Linje';
  TeeMsg_HorizLine :='Vеgrдt Linje';
  TeeMsg_Line      :='Linje';
  TeeMsg_Cube      :='Kub';
  TeeMsg_DiagCross :='Diag.Kors';

  TeeMsg_CanNotFindTempPath    :='Kan inte hitta Temp katalogen';
  TeeMsg_CanNotCreateTempChart :='Kan inte skapa Temp fil';
  TeeMsg_CanNotEmailChart      :='Kan inte e-posta TeeChart. Mapi Fel: %d';

  TeeMsg_SeriesDelete :='Radera Serie: IndexVдrde %d дr utanfцr grдnsen (0 to %d).';

  TeeMsg_AskLanguage  :='&Sprеk...';

  { TeeProCo }
  TeeMsg_GalleryPolar       :='Polдr';
  TeeMsg_GalleryCandle      :='Ljus';
  TeeMsg_GalleryVolume      :='Volym';
  TeeMsg_GallerySurface     :='Yta';
  TeeMsg_GalleryContour     :='Kontur';
  TeeMsg_GalleryBezier      :='Beziйr';
  TeeMsg_GalleryPoint3D     :='3D Punkt';
  TeeMsg_GalleryRadar       :='Radar';
  TeeMsg_GalleryDonut       :='Munk';
  TeeMsg_GalleryCursor      :='Markцr';
  TeeMsg_GalleryBar3D       :='3D Stapel';
  TeeMsg_GalleryBigCandle   :='Stort Ljus';
  TeeMsg_GalleryLinePoint   :='Punktad Linje';
  TeeMsg_GalleryHistogram   :='Historik';
  TeeMsg_GalleryWaterFall   :='Vattenfall';
  TeeMsg_GalleryWindRose    :='Kompass';
  TeeMsg_GalleryClock       :='Klocka';
  TeeMsg_GalleryColorGrid   :='Fдrgat Rutnдt';
  TeeMsg_GalleryBoxPlot     :='Box';
  TeeMsg_GalleryHorizBoxPlot:='Horis.Box';
  TeeMsg_GalleryBarJoin     :='Fцrenad Stapel';
  TeeMsg_GallerySmith       :='Smith';
  TeeMsg_GalleryPyramid     :='Pyramid';
  TeeMsg_GalleryMap         :='Karta';

  TeeMsg_PolyDegreeRange    :='Polynom grader mеste vara mellan 1 och 20';
  TeeMsg_AnswerVectorIndex   :='Vektor index mеste vara mellan 1 och %d';
  TeeMsg_FittingError        :='Kan inte utfцra montering';
  TeeMsg_PeriodRange         :='Period mеste vara >= 0';
  TeeMsg_ExpAverageWeight    :='Fцrvдntad Medel Vikt mеste vara mellan 0 and 1';
  TeeMsg_GalleryErrorBar     :='Fel Stapel';
  TeeMsg_GalleryError        :='Fel';
  TeeMsg_GalleryHighLow      :='Hцg-Lеg';
  TeeMsg_FunctionMomentum    :='Rцrelsemдngd';
  TeeMsg_FunctionMomentumDiv :='Rцrelsemдngd Div';
  TeeMsg_FunctionExpAverage  :='Fцrv. Medel';
  TeeMsg_FunctionMovingAverage:='Rцr. Genomsnitt';
  TeeMsg_FunctionExpMovAve   :='Fцrv. RцrelseMedel';
  TeeMsg_FunctionRSI         :='R.S.I.';
  TeeMsg_FunctionCurveFitting:='Utgдmning';
  TeeMsg_FunctionTrend       :='Trend';
  TeeMsg_FunctionExpTrend    :='Fцrv.Trend';
  TeeMsg_FunctionLogTrend    :='Log.Trend';
  TeeMsg_FunctionCumulative  :='Ackumulerad';
  TeeMsg_FunctionStdDeviation:='Std.Avvikelse';
  TeeMsg_FunctionBollinger   :='Bollinger';
  TeeMsg_FunctionRMS         :='Effektivvдrde';
  TeeMsg_FunctionMACD        :='MACD';
  TeeMsg_FunctionStochastic  :='Slumpmдssig'; //Stochastic
  TeeMsg_FunctionADX         :='ADX';

  TeeMsg_FunctionCount       :='Berдkna';
  TeeMsg_LoadChart           :='Цppna TeeChart...';
  TeeMsg_SaveChart           :='Spara TeeChart...';
  TeeMsg_TeeFiles            :='TeeChart Pro filer';

  TeeMsg_GallerySamples      :='Exempel';
  TeeMsg_GalleryStats        :='Statistik';

  TeeMsg_CannotFindEditor    :='Kan inte hitta redigeringen fцr Serier: %s';


  TeeMsg_CannotLoadChartFromURL:='Fel kod: %d vid laddning av Diagram frеn URL: %s';
  TeeMsg_CannotLoadSeriesDataFromURL:='Fel kod: %d vid laddning av Data Serie frеn URL: %s';

  TeeMsg_Test                :='Test...';

  TeeMsg_ValuesDate          :='Datum';
  TeeMsg_ValuesOpen          :='Цppen';
  TeeMsg_ValuesHigh          :='Hцg';
  TeeMsg_ValuesLow           :='Lеg';
  TeeMsg_ValuesClose         :='Stдng';
  TeeMsg_ValuesOffset        :='Offset';
  TeeMsg_ValuesStdError      :='Std.Fel';

  TeeMsg_Grid3D              :='Rutnдt 3D';

  TeeMsg_LowBezierPoints     :='Antal Beziйr punkter bцr var > 1';

  { TeeCommander component... }

  TeeCommanMsg_Normal   :='Normal';
  TeeCommanMsg_Edit     :='Дndra';
  TeeCommanMsg_Print    :='Skriv ut';
  TeeCommanMsg_Copy     :='Kopiera';
  TeeCommanMsg_Save     :='Spara';
  TeeCommanMsg_3D       :='3D';

  TeeCommanMsg_Rotating :='Rotation: %d° Hцjning: %d°';
  TeeCommanMsg_Rotate   :='Rotera';

  TeeCommanMsg_Moving   :='Horis.Offset: %d Vert.Offset: %d';
  TeeCommanMsg_Move     :='Flytta';

  TeeCommanMsg_Zooming  :='Zoom: %d %%';
  TeeCommanMsg_Zoom     :='Zooma';

  TeeCommanMsg_Depthing :='3D: %d %%';
  TeeCommanMsg_Depth    :='Djup';

  TeeCommanMsg_Chart    :='Diagram';
  TeeCommanMsg_Panel    :='Panel';

  TeeCommanMsg_RotateLabel:='Dra %s fцr att Rotera';
  TeeCommanMsg_MoveLabel  :='Dra %s fцr att Flytta';
  TeeCommanMsg_ZoomLabel  :='Dra %s fцr att Zooma';
  TeeCommanMsg_DepthLabel :='Dra %s fцr att storleksдndra 3D';

  TeeCommanMsg_NormalLabel:='Dra Vдnstra knappen fцr att Zooma, Hцgra knappen fцr att Blдddra';
  TeeCommanMsg_NormalPieLabel:='Dra en Paj Bit fцr att dra ut den';

  TeeCommanMsg_PieExploding :='Paj Bit: %d Utdragen: %d %%';

  TeeMsg_TriSurfaceLess:='Antalet punkter mеste vara >= 4';
  TeeMsg_TriSurfaceAllColinear:='Alla data punkter fцr samma linje';
  TeeMsg_TriSurfaceSimilar:='Liknande punkter - kan inte utfцra';
  TeeMsg_GalleryTriSurface:='Triangel Yta';

  TeeMsg_AllSeries :='Alla Serier';
  TeeMsg_Edit      :='Дndra';

  TeeMsg_GalleryFinancial    :='Finansiell';

  TeeMsg_CursorTool    :='Markцr';
  TeeMsg_DragMarksTool :='Dra Mдrken';
  TeeMsg_AxisArrowTool :='Axel Pilar';
  TeeMsg_DrawLineTool  :='Rita Linje';
  TeeMsg_NearestTool   :='Nдrmaste Punkt';
  TeeMsg_ColorBandTool :='Fдrg Band';
  TeeMsg_ColorLineTool :='Fдrg Linje';
  TeeMsg_RotateTool    :='Rotera';
  TeeMsg_ImageTool     :='Bild';
  TeeMsg_MarksTipTool  :='Mдrkes Tips';

  TeeMsg_CantDeleteAncestor  :='Kan inte radera UpphovsInformation'; //ancestor

  TeeMsg_Load            :='Laddar...';
  TeeMsg_NoSeriesSelected:='Ingen Serie vald';

  { TeeChart Actions }
  TeeMsg_CategoryChartActions  :='Diagram';
  TeeMsg_CategorySeriesActions :='Diagram Serie';

  TeeMsg_Action3D               :='&3D';
  TeeMsg_Action3DHint           :='Дndra 2D / 3D';
  TeeMsg_ActionSeriesActive     :='&Aktiv';
  TeeMsg_ActionSeriesActiveHint :='Visa / Dцlj Serie';
  TeeMsg_ActionEditHint         :='Дndra Diagram';
  TeeMsg_ActionEdit             :='&Дndra...';
  TeeMsg_ActionCopyHint         :='Kopiera till Urklipp';
  TeeMsg_ActionCopy             :='&Kopiera';
  TeeMsg_ActionPrintHint        :='Fцrhandsgranska Diagram';
  TeeMsg_ActionPrint            :='&Skriv ut...';
  TeeMsg_ActionAxesHint         :='Visa / Dцlj Axlar';
  TeeMsg_ActionAxes             :='&Axlar';
  TeeMsg_ActionGridsHint        :='Visa / Dцlj Rutnдt';
  TeeMsg_ActionGrids            :='&Rutnдt';
  TeeMsg_ActionLegendHint       :='Visa / Dцlj Fцrklaring';
  TeeMsg_ActionLegend           :='&Fцrklaring';
  TeeMsg_ActionSeriesEditHint   :='Дndra Serie';
  TeeMsg_ActionSeriesMarksHint  :='Visa / Dцlj Serie Mдrke';
  TeeMsg_ActionSeriesMarks      :='&Mдrke';
  TeeMsg_ActionSaveHint         :='Spara Diagram';
  TeeMsg_ActionSave             :='&Spara...';

  TeeMsg_CandleBar              :='Stapel';
  TeeMsg_CandleNoOpen           :='Цppna Ej';
  TeeMsg_CandleNoClose          :='Stдng Ej';
  TeeMsg_NoLines                :='Ej Linjer';
  TeeMsg_NoHigh                 :='Ej Hцg';
  TeeMsg_NoLow                  :='Ej Lеg';
  TeeMsg_ColorRange             :='Fдrg Omrеde';
  TeeMsg_WireFrame              :='Trеd Ram';
  TeeMsg_DotFrame               :='Prick Ram';
  TeeMsg_Positions              :='Positioner';
  TeeMsg_NoGrid                 :='Inget Rutnдt';
  TeeMsg_NoPoint                :='Ingen Punkt';
  TeeMsg_NoLine                 :='Ingen Linje';
  TeeMsg_Labels                 :='Etiketter';
  TeeMsg_NoCircle               :='Ingen Cirkel';
  TeeMsg_Lines                  :='Linjer';
  TeeMsg_Border                 :='Kant';

  TeeMsg_SmithResistance      :='Motstеnd';
  TeeMsg_SmithReactance       :='Reaktans';

  TeeMsg_Column               :='Kolumn';

  TeeMsg_Origin               :='Ursprung';
  TeeMsg_Transparency         :='Genomskinlig';
  TeeMsg_Box                  :='Box';
  TeeMsg_ExtrOut              :='ExtrUt';
  TeeMsg_MildOut              :='Mildut';
  TeeMsg_PageNumber           :='Sidnummer';

  TeeMsg_AsJPEG        :='som &JPEG';
  TeeMsg_JPEGFilter    :='JPEG Filer (*.jpg)|*.jpg';
  TeeMsg_AsGIF         :='som &GIF';
  TeeMsg_GIFFilter     :='GIF Filer (*.gif)|*.gif';
  TeeMsg_AsPNG         :='som &PNG';
  TeeMsg_PNGFilter     :='PNG Filer (*.png)|*.png';
  TeeMsg_AsPCX         :='som PC&X';
  TeeMsg_PCXFilter     :='PCX Filer(*.pcx)|*.pcx';

  TeeMsg_Property            :='Egenskap';
  TeeMsg_Value               :='Vдrde';
  TeeMsg_Yes                 :='Ja';
  TeeMsg_No                  :='Nej';
  TeeMsg_Image              :='(bild)';

  TeeMsg_DragPoint            := 'Drag Punkt';
  TeeMsg_OpportunityValues    := 'MцjlighetsVдrden';
  TeeMsg_QuoteValues          := 'OffertVдrden';

  {$IFDEF TEEOCX}
  TeeMsg_ActiveXVersion      := 'ActiveX Version ' + AXVer;
  TeeMsg_ActiveXCannotImport := 'Kan in te importera TeeChart frеn %s';
  TeeMsg_ActiveXVerbPrint    := '&Fцrhandsgranskning...';
  TeeMsg_ActiveXVerbExport   := 'E&xport...';
  TeeMsg_ActiveXVerbImport   := '&Import...';
  TeeMsg_ActiveXVerbHelp     := '&Hjдlp...';
  TeeMsg_ActiveXVerbAbout    := '&Om TeeChart...';
  TeeMsg_ActiveXError        := 'TeeChart: Felkod: %d nedladdning: %s';
  TeeMsg_DatasourceError     := 'TeeChart DataKдlla дr ingen Serie eller tabelldata';
  TeeMsg_SeriesTextSrcError  := 'Ogiltig Serie Typ';
  TeeMsg_AxisTextSrcError    := 'Ogiltig Axel typ';
  TeeMsg_DelSeriesDatasource := 'Дr du sдker pе att du vill radera %s ?';
  TeeMsg_OCXNoPrinter        := 'Ingen Standard skrivare дr installerad.';
  TeeMsg_ActiveXPictureNotValid:='Bilden дr ogiltig';
  {$ENDIF}
  
  // TeeConst

  TeeMsg_FunctionCustom   :='y = f(x)';
  TeeMsg_AsPDF            :='som &PDF';
  TeeMsg_PDFFilter        :='PDF filer (*.pdf)|*.pdf';
  TeeMsg_AsPS             :='som PostScript';
  TeeMsg_PSFilter         :='PostScript filer (*.eps)|*.eps';
  TeeMsg_GalleryHorizArea :='Horisontal'#13'Yta';
  TeeMsg_SelfStack        :='En Stapel';
  TeeMsg_DarkPen          :='Mцrk Penna';
  TeeMsg_SelectFolder     :='Vдlj Databas Katalog';
  TeeMsg_BDEAlias         :='&Alias:';
  TeeMsg_ADOConnection    :='&Anslutning:';

  // TeeProCo

  TeeMsg_FunctionSmooth       :='Utjдmnad';
  TeeMsg_FunctionCross        :='Skдrpunkter';
  TeeMsg_GridTranspose        :='Fцrflytta 3D Rutnдt';
  TeeMsg_FunctionCompress     :='Kompression';
  TeeMsg_ExtraLegendTool      :='Extra Fцrklaring';
  TeeMsg_FunctionCLV          :='Stдng Plats'#13'Vдrde';
  TeeMsg_FunctionOBV          :='I Balans'#13'Volym';
  TeeMsg_FunctionCCI          :='Handelsvara'#13'Kanal Index';
  TeeMsg_FunctionPVO          :='Volume'#13'Oscillator';
  TeeMsg_SeriesAnimTool       :='Animerad Serie';
  TeeMsg_GalleryPointFigure   :='Punkt & Siffra';
  TeeMsg_Up                   :='Upp';
  TeeMsg_Down                 :='Ner';
  TeeMsg_GanttTool            :='Dra Gantt';
  TeeMsg_XMLFile              :='XML file';
  TeeMsg_GridBandTool         :='Rutnдt band verktyg';

  TeeMsg_FunctionPerf         :='Prestanda';
  TeeMsg_GalleryGauge         :='Mдta';
  TeeMsg_GalleryGauges        :='Mдtare';
  TeeMsg_ValuesVectorEndZ     :='SlutZ';
  TeeMsg_GalleryVector3D      :='Vektor 3D';
  TeeMsg_Gallery3D            :='3D';
  TeeMsg_GalleryTower         :='Torn';
  TeeMsg_SingleColor          :='Enkel Fдrg';
  TeeMsg_Cover                :='Dцlja';
  TeeMsg_Cone                 :='Kon';
  TeeMsg_PieTool              :='Tеrtbitar';
end;

Procedure TeeCreateSwedish;
begin
  if not Assigned(TeeSwedishLanguage) then
  begin
    TeeSwedishLanguage:=TLanguageStrings.Create;
    TeeSwedishLanguage.Text:=

'GRADIENT EDITOR=Дndra Toning'+NewLine+
'GRADIENT=Toning'+NewLine+
'DIRECTION=Riktning'+NewLine+
'VISIBLE=Synlig'+NewLine+
'TOP BOTTOM=Topp Botten'+NewLine+
'BOTTOM TOP=Botten Topp'+NewLine+
'LEFT RIGHT=Vдnster Hцger'+NewLine+
'RIGHT LEFT=Hцger Vдnster'+NewLine+
'FROM CENTER=Frеn Center'+NewLine+
'FROM TOP LEFT=Frеn Topp Vдnster'+NewLine+
'FROM BOTTOM LEFT=Frеn Botten Vдnster'+NewLine+
'OK=Ok'+NewLine+
'CANCEL=Avbryt'+NewLine+
'COLORS=Fдrger'+NewLine+
'START=Start'+NewLine+
'MIDDLE=Mitten'+NewLine+
'END=Slut'+NewLine+
'SWAP=Byt'+NewLine+
'NO MIDDLE=Ingen Mitt'+NewLine+
'TEEFONT EDITOR=Дndra TeeTypsnitt'+NewLine+
'INTER-CHAR SPACING=Inre mellanrum'+NewLine+
'FONT=Typsnitt'+NewLine+
'SHADOW=Skugga'+NewLine+
'HORIZ. SIZE=Horis. Storlek'+NewLine+
'VERT. SIZE=Vert. Storlek'+NewLine+
'COLOR=Fдrg'+NewLine+
'OUTLINE=Kontur'+NewLine+
'OPTIONS=Val'+NewLine+
'FORMAT=Format'+NewLine+
'TEXT=Text'+NewLine+
'POSITION=Position'+NewLine+
'LEFT=Vдnster'+NewLine+
'TOP=Topp'+NewLine+
'AUTO=Auto'+NewLine+
'CUSTOM=Egen'+NewLine+
'LEFT TOP=Vдnster Topp'+NewLine+
'LEFT BOTTOM=Vдnster Botten'+NewLine+
'RIGHT TOP=Hцger Topp'+NewLine+
'RIGHT BOTTOM=Hцger Botten'+NewLine+
'MULTIPLE AREAS=Flera Ytor'+NewLine+
'NONE=Ingen'+NewLine+
'STACKED=Travad'+NewLine+
'STACKED 100%=Travad 100%'+NewLine+
'AREA=Yta'+NewLine+
'PATTERN=Mцnster'+NewLine+
'STAIRS=Steg'+NewLine+
'SOLID=Hel'+NewLine+
'CLEAR=Rensa'+NewLine+
'HORIZONTAL=Horisontell'+NewLine+
'VERTICAL=Vertikal'+NewLine+
'DIAGONAL=Diagonal'+NewLine+
'B.DIAGONAL=B.Diagonal'+NewLine+
'CROSS=Kryss'+NewLine+
'DIAG.CROSS=Diag.Kryss'+NewLine+
'AREA LINES=Yt Linjer'+NewLine+
'BORDER=Kant'+NewLine+
'INVERTED=Omvдnd'+NewLine+
'INVERTED SCROLL=Omvдnd Blдddring'+NewLine+
'COLOR EACH=Fдrga Varje'+NewLine+
'ORIGIN=Ursprung'+NewLine+
'USE ORIGIN=Anvдnd Ursprung'+NewLine+
'WIDTH=Bredd'+NewLine+
'HEIGHT=Hцjd'+NewLine+
'AXIS=Axel'+NewLine+
'LENGTH=Lдngd'+NewLine+
'SCROLL=Blдddra'+NewLine+
'BOTH=Bеda'+NewLine+
'AXIS INCREMENT=Axel Цkning'+NewLine+
'INCREMENT=Цkning'+NewLine+
'STANDARD=Standard'+NewLine+
'ONE MILLISECOND=En Millisekund'+NewLine+
'ONE SECOND=En Sekund'+NewLine+
'FIVE SECONDS=Fem Sekunder'+NewLine+
'TEN SECONDS=Tio Sekunder'+NewLine+
'FIFTEEN SECONDS=Femton Sekunder'+NewLine+
'THIRTY SECONDS=Tretio Sekunder'+NewLine+
'ONE MINUTE=En Minut'+NewLine+
'FIVE MINUTES=Fem Minuter'+NewLine+
'TEN MINUTES=Tio Minuter'+NewLine+
'FIFTEEN MINUTES=Femton Minuter'+NewLine+
'THIRTY MINUTES=Tretio Minuter'+NewLine+
'ONE HOUR=En Timme'+NewLine+
'TWO HOURS=Tvе Timmar'+NewLine+
'SIX HOURS=Sex Timmar'+NewLine+
'TWELVE HOURS=Tolv Timmar'+NewLine+
'ONE DAY=En Dag'+NewLine+
'TWO DAYS=Tvе Dagar'+NewLine+
'THREE DAYS=Tre Dagar'+NewLine+
'ONE WEEK=En Vecka'+NewLine+
'HALF MONTH=Tvе Veckor'+NewLine+
'ONE MONTH=En Mеnad'+NewLine+
'TWO MONTHS=Tvе Mеnader'+NewLine+
'THREE MONTHS=Tre Mеnader'+NewLine+
'FOUR MONTHS=Fyra Mеnader'+NewLine+
'SIX MONTHS=Sex Mеnader'+NewLine+
'ONE YEAR=Ett Еr'+NewLine+
'EXACT DATE TIME=Exakt Datum Tid'+NewLine+
'AXIS MAXIMUM AND MINIMUM=Axelns Max och Min'+NewLine+
'VALUE=Vдrde'+NewLine+
'TIME=Tid'+NewLine+
'LEFT AXIS=Vдnster Axel'+NewLine+
'RIGHT AXIS=Hцger Axel'+NewLine+
'TOP AXIS=Цvre Axel'+NewLine+
'BOTTOM AXIS=Nedre Axel'+NewLine+
'% BAR WIDTH=% Stapel Bredd'+NewLine+
'STYLE=Stil'+NewLine+
'% BAR OFFSET=% Stapel Offset'+NewLine+
'RECTANGLE=Rektangel'+NewLine+
'PYRAMID=Pyramid'+NewLine+
'INVERT. PYRAMID=Omvдnd Pyramid'+NewLine+
'CYLINDER=Cylinder'+NewLine+
'ELLIPSE=Ellips'+NewLine+
'ARROW=Pil'+NewLine+
'RECT. GRADIENT=Rekt. Lutning'+NewLine+
'CONE=Kon'+NewLine+
'DARK BAR 3D SIDES=Mцrka Stapel sidor 3D'+NewLine+
'BAR SIDE MARGINS=Anvдnd tapel Marginal'+NewLine+
'AUTO MARK POSITION=Auto Mark. Position'+NewLine+
'JOIN=Fцrena'+NewLine+
'DATASET=Datauppsдttning'+NewLine+
'APPLY=Genomfцr'+NewLine+
'SOURCE=Kдlla'+NewLine+
'MONOCHROME=Monokrom'+NewLine+
'DEFAULT=Standard'+NewLine+
'2 (1 BIT)=2 (1 bit)'+NewLine+
'16 (4 BIT)=16 (4 bit)'+NewLine+
'256 (8 BIT)=256 (8 bit)'+NewLine+
'32768 (15 BIT)=32768 (15 bit)'+NewLine+
'65536 (16 BIT)=65536 (16 bit)'+NewLine+
'16M (24 BIT)=16M (24 bit)'+NewLine+
'16M (32 BIT)=16M (32 bit)'+NewLine+
'MEDIAN=Median'+NewLine+
'WHISKER=Tunn'+NewLine+
'PATTERN COLOR EDITOR=Дndra Fдrgmцnster'+NewLine+
'IMAGE=Bild'+NewLine+
'BACK DIAGONAL=Bak Diagonal'+NewLine+
'DIAGONAL CROSS=Diagonal Kryss'+NewLine+
'FILL 80%=Fyll 80%'+NewLine+
'FILL 60%=Fyll 60%'+NewLine+
'FILL 40%=Fyll 40%'+NewLine+
'FILL 20%=Fyll 20%'+NewLine+
'FILL 10%=Fyll 10%'+NewLine+
'ZIG ZAG=Sicksack'+NewLine+
'VERTICAL SMALL=Vertikal liten'+NewLine+
'HORIZ. SMALL=Horis. liten'+NewLine+
'DIAG. SMALL=Diag. lite'+NewLine+
'BACK DIAG. SMALL=Bak Diag. liten'+NewLine+
'CROSS SMALL=Kryss liten'+NewLine+
'DIAG. CROSS SMALL=Diag. kryss liten'+NewLine+
'DAYS=Dagar'+NewLine+
'WEEKDAYS=Veckodagar'+NewLine+
'TODAY=I Dag'+NewLine+
'SUNDAY=Sцndag'+NewLine+
'TRAILING=Fцljande'+NewLine+
'MONTHS=Mеnader'+NewLine+
'LINES=Linjer'+NewLine+
'SHOW WEEKDAYS=Visa Veckodagar'+NewLine+
'UPPERCASE=Versaler'+NewLine+
'TRAILING DAYS=Fцljande dagar'+NewLine+
'SHOW TODAY=Visa I Dag'+NewLine+
'SHOW MONTHS=Visa Mеnader'+NewLine+
'CANDLE WIDTH=Ljus Bredd'+NewLine+
'STICK=Sticka'+NewLine+
'BAR=Stapel'+NewLine+
'OPEN CLOSE=Цppna Stдng'+NewLine+
'UP CLOSE=Upp Stдng'+NewLine+
'DOWN CLOSE=Ner Stдng'+NewLine+
'SHOW OPEN=Visa Цppna'+NewLine+
'SHOW CLOSE=Visa Stдng'+NewLine+
'DRAW 3D=Rita 3D'+NewLine+
'DARK 3D=Mцrk 3D'+NewLine+
'EDITING=Дndrar'+NewLine+
'CHART=Diagram'+NewLine+
'SERIES=Serier'+NewLine+
'DATA=Data'+NewLine+
'TOOLS=Verktyg'+NewLine+
'EXPORT=Exportera'+NewLine+
'PRINT=Skriv Ut'+NewLine+
'GENERAL=Allmдnt'+NewLine+
'TITLES=Titel'+NewLine+
'LEGEND=Beskrivning'+NewLine+
'PANEL=Panel'+NewLine+
'PAGING=Sidor'+NewLine+
'WALLS=Vдggar'+NewLine+
'3D=3D'+NewLine+
'ADD=Addera'+NewLine+
'DELETE=Radera'+NewLine+
'TITLE=Titel'+NewLine+
'CLONE=Kopiera'+NewLine+
'CHANGE=Дndra'+NewLine+
'HELP=Hjдlp'+NewLine+
'CLOSE=Stдng'+NewLine+
'TEECHART PRINT PREVIEW=TeeChart Fцrhandsgranskning'+NewLine+
'PRINTER=Skrivare'+NewLine+
'SETUP=Instдllning'+NewLine+
'ORIENTATION=Orientering'+NewLine+
'PORTRAIT=Stеende'+NewLine+
'LANDSCAPE=Liggande'+NewLine+
'MARGINS (%)=Marginal (%)'+NewLine+
'DETAIL=Detalj'+NewLine+
'MORE=Mer'+NewLine+
'NORMAL=Normal'+NewLine+
'RESET MARGINS=Еterstдll Marginal'+NewLine+
'VIEW MARGINS=Se Marginal'+NewLine+
'PROPORTIONAL=Proportionell'+NewLine+
'CIRCLE=Cirkel'+NewLine+
'VERTICAL LINE=Vertikal Linje'+NewLine+
'HORIZ. LINE=Horis. Linje'+NewLine+
'TRIANGLE=Triangel'+NewLine+
'INVERT. TRIANGLE=Omvдnd Triangel'+NewLine+
'LINE=Linjer'+NewLine+
'DIAMOND=Diamant'+NewLine+
'CUBE=Kub'+NewLine+
'STAR=Star'+NewLine+
'TRANSPARENT=Genomskinlig'+NewLine+
'HORIZ. ALIGNMENT=Horis. Inriktning'+NewLine+
'CENTER=Centrerad'+NewLine+
'RIGHT=Hцger'+NewLine+
'ROUND RECTANGLE=Rund Rektangel'+NewLine+
'ALIGNMENT=Inriktning'+NewLine+
'BOTTOM=Botten'+NewLine+
'UNITS=Enheter'+NewLine+
'PIXELS=Punkter'+NewLine+
'AXIS ORIGIN=Axel Ursprung'+NewLine+
'ROTATION=Rotation'+NewLine+
'CIRCLED=Cirkulдr'+NewLine+
'3 DIMENSIONS=3 D'+NewLine+
'RADIUS=Radie'+NewLine+
'ANGLE INCREMENT=Vinkel Цkning'+NewLine+
'RADIUS INCREMENT=Radie Цkning'+NewLine+
'CLOSE CIRCLE=Stдng Cirkel'+NewLine+
'PEN=Penna'+NewLine+
'LABELS=Etiketter'+NewLine+
'ROTATED=Roterad'+NewLine+
'CLOCKWISE=Medurs'+NewLine+
'INSIDE=Insida'+NewLine+
'ROMAN=Romersk'+NewLine+
'HOURS=Timmar'+NewLine+
'MINUTES=Minuter'+NewLine+
'SECONDS=Sekunder'+NewLine+
'START VALUE=Start vдrde'+NewLine+
'END VALUE=End vдrde'+NewLine+
'TRANSPARENCY=Genomskinlig'+NewLine+
'DRAW BEHIND=Rita Bakom'+NewLine+
'COLOR MODE=Fдrg val'+NewLine+
'STEPS=Steg'+NewLine+
'RANGE=Omrеde'+NewLine+
'PALETTE=Palett'+NewLine+
'PALE=Svag'+NewLine+
'STRONG=Stark'+NewLine+
'GRID SIZE=Storlek pе Rutnдt'+NewLine+
'X=X'+NewLine+
'Z=Z'+NewLine+
'DEPTH=Djup'+NewLine+
'IRREGULAR=Oregelbunden'+NewLine+
'GRID=Rutnдt'+NewLine+
'ALLOW DRAG=Tillеt Drag'+NewLine+
'VERTICAL POSITION=Vertikal Position'+NewLine+
'LEVELS POSITION=Nivе position'+NewLine+
'LEVELS=Nivеer'+NewLine+
'NUMBER=Nummer'+NewLine+
'LEVEL=Nivе'+NewLine+
'AUTOMATIC=Automatisk'+NewLine+
'SNAP=Hеll ihop'+NewLine+
'FOLLOW MOUSE=Fцlj mus'+NewLine+
'STACK=Stapla'+NewLine+
'HEIGHT 3D=Hцjd 3D'+NewLine+
'LINE MODE=Linje Modeller'+NewLine+
'OVERLAP=Цverlappning'+NewLine+
'STACK 100%=Stapel 100%'+NewLine+
'CLICKABLE=Klickbar'+NewLine+
'AVAILABLE=Tillgдngliga'+NewLine+
'SELECTED=Valda'+NewLine+
'DATASOURCE=Datakдlla'+NewLine+
'GROUP BY=Gruppera med'+NewLine+
'CALC=Berдkna'+NewLine+
'OF=med'+NewLine+
'SUM=Sum'+NewLine+
'COUNT=Antal'+NewLine+
'HIGH=Hцg'+NewLine+
'LOW=Lеg'+NewLine+
'AVG=Med.'+NewLine+
'HOUR=Timme'+NewLine+
'DAY=Dag'+NewLine+
'WEEK=Vecka'+NewLine+
'WEEKDAY=Veckodag'+NewLine+
'MONTH=Mеnad'+NewLine+
'QUARTER=Kvartal'+NewLine+
'YEAR=Year'+NewLine+
'HOLE %=Hеl %'+NewLine+
'RESET POSITIONS=Еterstдll position'+NewLine+
'MOUSE BUTTON=Mus Knapp'+NewLine+
'ENABLE DRAWING=Tillеt Ritning'+NewLine+
'ENABLE SELECT=Tillеt Val'+NewLine+
'ENHANCED=Utцkad'+NewLine+
'ERROR WIDTH=Fel Bredd'+NewLine+
'WIDTH UNITS=Bredd Enhet'+NewLine+
'PERCENT=Procent'+NewLine+
'LEFT AND RIGHT=Vдnster och Hцger'+NewLine+
'TOP AND BOTTOM=Topp och Botten'+NewLine+
'BORDER EDITOR=Дndra Kant'+NewLine+
'DASH=Streck'+NewLine+
'DOT=Prick'+NewLine+
'DASH DOT=Streck Prick'+NewLine+
'DASH DOT DOT=Streck Prick Prick'+NewLine+
'CALCULATE EVERY=Berдkna varje'+NewLine+
'ALL POINTS=Alla punkter'+NewLine+
'NUMBER OF POINTS=Antal punkter'+NewLine+
'RANGE OF VALUES=Omfеng pе vдrden'+NewLine+
'FIRST=Fцrst'+NewLine+
'LAST=Sist'+NewLine+
'TEEPREVIEW EDITOR=Дndra TeeCharts Fцrhandsgranskning'+NewLine+
'ALLOW MOVE=Tillеta Flytta'+NewLine+
'ALLOW RESIZE=Tillеta Storleksдndra'+NewLine+
'DRAG IMAGE=Dra Bild'+NewLine+
'AS BITMAP=Som Bitmap'+NewLine+
'SHOW IMAGE=Visa Bild'+NewLine+
'MARGINS=Marginal'+NewLine+
'SIZE=Storlek'+NewLine+
'3D %=3D %'+NewLine+
'ZOOM=Zoom'+NewLine+
'ELEVATION=Tryck Ihop'+NewLine+
'100%=100%'+NewLine+
'HORIZ. OFFSET=Horis. Offset'+NewLine+
'VERT. OFFSET=Vert. Offset'+NewLine+
'PERSPECTIVE=Perspektiv'+NewLine+
'ANGLE=Vinkel'+NewLine+
'ORTHOGONAL=Rektangulдr'+NewLine+
'ZOOM TEXT=Zoom Text'+NewLine+
'SCALES=Skala'+NewLine+
'TICKS=Markering'+NewLine+
'MINOR=Mindre'+NewLine+
'MAXIMUM=Maximal'+NewLine+
'MINIMUM=Minimal'+NewLine+
'(MAX)=(max)'+NewLine+
'(MIN)=(min)'+NewLine+
'DESIRED INCREMENT=Цnskad цkning'+NewLine+
'(INCREMENT)=(цkning)'+NewLine+
'LOG BASE=Log. Bas'+NewLine+
'LOGARITHMIC=Logaritmisk'+NewLine+
'MIN. SEPARATION %=Min. Separation %'+NewLine+
'MULTI-LINE=Flera Linjer'+NewLine+
'LABEL ON AXIS=Etiketter pе Axeln'+NewLine+
'ROUND FIRST=Avrunda Fцrsta'+NewLine+
'MARK=Markering'+NewLine+
'LABELS FORMAT=Etiketts Format'+NewLine+
'EXPONENTIAL=Exponentiell'+NewLine+
'DEFAULT ALIGNMENT=Standard Instдllning'+NewLine+
'LEN=Lдngd'+NewLine+
'INNER=Inre'+NewLine+
'AT LABELS ONLY=Bara vid Etiketter'+NewLine+
'CENTERED=Centrerad'+NewLine+
'POSITION %=Position %'+NewLine+
'START %=Start %'+NewLine+
'END %=Slut %'+NewLine+
'OTHER SIDE=Andra sidan'+NewLine+
'AXES=Axlar'+NewLine+
'BEHIND=Bakom'+NewLine+
'CLIP POINTS=Klipp Punkter'+NewLine+
'PRINT PREVIEW=Fцrhandsgranska'+NewLine+
'MINIMUM PIXELS=Min. punkter'+NewLine+
'ALLOW=Tillеt'+NewLine+
'ANIMATED=Animerad'+NewLine+
'ALLOW SCROLL=Tillеt Blдddring'+NewLine+
'TEEOPENGL EDITOR=Дndra TeeOpenGL'+NewLine+
'AMBIENT LIGHT=Omgivande Ljus'+NewLine+
'SHININESS=Blankhet'+NewLine+
'FONT 3D DEPTH=Typsnitt 3D Djup'+NewLine+
'ACTIVE=Aktiv'+NewLine+
'FONT OUTLINES=Typsnitts Kontur'+NewLine+
'SMOOTH SHADING=Mjuk Skuggning'+NewLine+
'LIGHT=Ljus'+NewLine+
'Y=Y'+NewLine+
'INTENSITY=Intensitet'+NewLine+
'BEVEL=Fas'+NewLine+
'FRAME=Ram'+NewLine+
'ROUND FRAME=Rund Ram'+NewLine+
'LOWERED=Nedsдnkt'+NewLine+
'RAISED=Upphцjd'+NewLine+
'SYMBOLS=Symboler'+NewLine+
'TEXT STYLE=Text Stil'+NewLine+
'LEGEND STYLE=Beskrivnings Stil'+NewLine+
'VERT. SPACING=Vert. Mellanrum'+NewLine+
'SERIES NAMES=Series Names'+NewLine+
'SERIES VALUES=Series Values'+NewLine+
'LAST VALUES=Last Values'+NewLine+
'PLAIN=Enkel'+NewLine+
'LEFT VALUE=Vдnster Vдrde'+NewLine+
'RIGHT VALUE=Hцger Vдrde'+NewLine+
'LEFT PERCENT=Vдnster Procent'+NewLine+
'RIGHT PERCENT=Hцger Procent'+NewLine+
'X VALUE=X Vдrde'+NewLine+
'X AND Y VALUES=X Y Vдrde'+NewLine+
'X AND VALUE=X och Vдrde'+NewLine+
'X AND PERCENT=X och Procent'+NewLine+
'CHECK BOXES=Kontroll boxar'+NewLine+
'DIVIDING LINES=Avgrдnsande Linjer'+NewLine+
'FONT SERIES COLOR=Fдrg pе Typsnitts Serier'+NewLine+
'POSITION OFFSET %=Position Offset %'+NewLine+
'MARGIN=Marginal'+NewLine+
'RESIZE CHART=Storleksдndra Diagram'+NewLine+
'CONTINUOUS=Kontinuerlig'+NewLine+
'POINTS PER PAGE=Punkter per Sida'+NewLine+
'SCALE LAST PAGE=Skala Sista sidan'+NewLine+
'CURRENT PAGE LEGEND=Aktuelll sid beskrivning'+NewLine+
'PANEL EDITOR=Panel Redigerare'+NewLine+
'BACKGROUND=Bakgrund'+NewLine+
'BORDERS=Ramar'+NewLine+
'BACK IMAGE=Bakgrundsbild'+NewLine+
'STRETCH=Strдcka'+NewLine+
'TILE=Utjдmnad'+NewLine+
'BEVEL INNER=Fasad Innre'+NewLine+
'BEVEL OUTER=Fasad Yttrer'+NewLine+
'MARKS=Mдrken'+NewLine+
'DATA SOURCE=Data Kдlla'+NewLine+
'SORT=Sortering'+NewLine+
'CURSOR=Markцr'+NewLine+
'SHOW IN LEGEND=Visa i Beskrivning'+NewLine+
'FORMATS=Format'+NewLine+
'VALUES=Vдrden'+NewLine+
'PERCENTS=Procent'+NewLine+
'HORIZONTAL AXIS=Horisontell Axel'+NewLine+
'DATETIME=DatumTid'+NewLine+
'VERTICAL AXIS=Vertikal Axel'+NewLine+
'ASCENDING=Stigande'+NewLine+
'DESCENDING=Fallande'+NewLine+
'DRAW EVERY=Rita varje'+NewLine+
'CLIPPED=Nedklippt'+NewLine+
'ARROWS=Pilar'#13

{$IFDEF LCL}
;  TeeSwedishLanguage.Text:=TeeSwedishLanguage.Text
{$ENDIF}

+
'MULTI LINE=Flera Linjer'+NewLine+
'ALL SERIES VISIBLE=Alla Serier Synliga'+NewLine+
'LABEL=Etikett'+NewLine+
'LABEL AND PERCENT=Etikett Procent'+NewLine+
'LABEL AND VALUE=Etikett Vдrde'+NewLine+
'PERCENT TOTAL=Total Procent'+NewLine+
'LABEL AND PERCENT TOTAL=Etikett Total Procent'+NewLine+
'MANUAL=Manuell'+NewLine+
'RANDOM=Slumpvis'+NewLine+
'FUNCTION=Funktion'+NewLine+
'NEW=Ny'+NewLine+
'EDIT=Дndra'+NewLine+
'PERSISTENT=Konstant'+NewLine+
'ADJUST FRAME=Justera Ram'+NewLine+
'SUBTITLE=Undertitel'+NewLine+
'SUBFOOT=Undre Sidfot'+NewLine+
'FOOT=Sidfot'+NewLine+
'VISIBLE WALLS=Synliga Vдggar'+NewLine+
'BACK=Bak'+NewLine+
'DIF. LIMIT=Begrдnsa Skillnad'+NewLine+
'ABOVE=Ovanfцr'+NewLine+
'WITHIN=Innanfцr'+NewLine+
'BELOW=Under'+NewLine+
'CONNECTING LINES=Sammanhдngande Linjer'+NewLine+
'BROWSE=Sцk'+NewLine+
'TILED=Utjдmnad'+NewLine+
'INFLATE MARGINS=Цka Marginaler'+NewLine+
'SQUARE=Fyrkant'+NewLine+
'DOWN TRIANGLE=Ner Triangel'+NewLine+
'SMALL DOT=Smе Prickar'+NewLine+
'GLOBAL=Global'+NewLine+
'SHAPES=Format'+NewLine+
'BRUSH=Pensel'+NewLine+
'DELAY=Fцrdrцj'+NewLine+
'MSEC.=msek.'+NewLine+
'MOUSE ACTION=Mus hдndelse'+NewLine+
'MOVE=Flytta'+NewLine+
'CLICK=Klick'+NewLine+
'DRAW LINE=Rita Linje'+NewLine+
'EXPLODE BIGGEST=Exponera Stцrsta'+NewLine+
'TOTAL ANGLE=Vinkel Totalt'+NewLine+
'GROUP SLICES=Grupp Bitar'+NewLine+
'BELOW %=Under %'+NewLine+
'BELOW VALUE=under Vдrde'+NewLine+
'OTHER=Andra'+NewLine+
'PATTERNS=Mцnster'+NewLine+
'SIZE %=Storlek %'+NewLine+
'SERIES DATASOURCE TEXT EDITOR=Seriernas Datakдlla Text Redigerare'+NewLine+
'FIELDS=Fдlt'+NewLine+
'NUMBER OF HEADER LINES=Antal Rubriks Linjer'+NewLine+
'SEPARATOR=Avgrдnsare'+NewLine+
'COMMA=Komma'+NewLine+
'SPACE=Mellanslag'+NewLine+
'TAB=Tabb'+NewLine+
'FILE=Fil'+NewLine+
'WEB URL=Webb URL'+NewLine+
'LOAD=Ladda'+NewLine+
'C LABELS=C Etikett'+NewLine+
'R LABELS=R Etikett'+NewLine+
'C PEN=C Penna'+NewLine+
'R PEN=R Penna'+NewLine+
'STACK GROUP=Stapla Grupp'+NewLine+
'MULTIPLE BAR=Flera Staplar'+NewLine+
'SIDE=Sida'+NewLine+
'SIDE ALL=Sida vid Sida'+NewLine+
'DRAWING MODE=Ritnings Lдge'+NewLine+
'WIREFRAME=Transp.Ram'+NewLine+
'DOTFRAME=PrickRam'+NewLine+
'SMOOTH PALETTE=Mjuk Palett'+NewLine+
'SIDE BRUSH=Sid Pensel'+NewLine+
'ALL RIGHTS RESERVED.=Samtliga Rдttigheter Fцrbehеlles.'+NewLine+
'VISIT OUR WEB SITE !=Besцk vеr hemsida !'+NewLine+
'TEECHART WIZARD=TeeChart Guide'+NewLine+
'SELECT A CHART STYLE=Anvдnd Databas?'+NewLine+
'DATABASE CHART=Diagram med Databas'+NewLine+
'NON DATABASE CHART=Diagram utan Databas'+NewLine+
'SELECT A DATABASE TABLE=Vдlj en Datatabell'+NewLine+
'ALIAS=Alias'+NewLine+
'TABLE=Tabell'+NewLine+
'BORLAND DATABASE ENGINE=Borland Database Engine'+NewLine+
'MICROSOFT ADO=Microsoft ADO'+NewLine+
'SELECT THE DESIRED FIELDS TO CHART=Vдlj цnskade fдlt fцr Diagramet'+NewLine+
'SELECT A TEXT LABELS FIELD=Vдlj ett Etikettsfдlt'+NewLine+
'CHOOSE THE DESIRED CHART TYPE=Vдlj цnskad Diagramtyp'+NewLine+
'2D=2D'+NewLine+
'CHART PREVIEW=Diagram Fцrhandsvisning'+NewLine+
'SHOW LEGEND=Visa Beskrivning'+NewLine+
'SHOW MARKS=Visa Mдrken'+NewLine+
'< BACK=< Bak'+NewLine+
'EXPORT CHART=Exportera Diagram'+NewLine+
'PICTURE=Bild'+NewLine+
'NATIVE=Ursprung'+NewLine+
'KEEP ASPECT RATIO=Behеll proportioner'+NewLine+
'INCLUDE SERIES DATA=Inkludera Data Serie'+NewLine+
'FILE SIZE=Fil Storlek'+NewLine+
'DELIMITER=Separator'+NewLine+
'XML=XML'+NewLine+
'HTML TABLE=HTML Tabell'+NewLine+
'EXCEL=Excel'+NewLine+
'COLON=Kolon'+NewLine+
'INCLUDE=Inkludera'+NewLine+
'POINT LABELS=Punkt Etiketter'+NewLine+
'POINT INDEX=Punkt Index'+NewLine+
'HEADER=Rubrik'+NewLine+
'COPY=Kopiera'+NewLine+
'SAVE=Spara'+NewLine+
'SEND=Sдnd'+NewLine+
'FUNCTIONS=Funktioner'+NewLine+
'ADX=ADX'+NewLine+
'AVERAGE=Genomsnitt'+NewLine+
'BOLLINGER=Bollinger'+NewLine+
'DIVIDE=Dividera'+NewLine+
'EXP. AVERAGE=Fцrv. Medel'+NewLine+
'EXP.MOV.AVRG.=Fцrv. Rцr. Medel'+NewLine+
'MACD=MACD'+NewLine+
'MOMENTUM=Rцrelsemдngd'+NewLine+
'MOMENTUM DIV=Del Rцrelsemдngd'+NewLine+
'MOVING AVRG.=rцrligt Medel'+NewLine+
'MULTIPLY=Multiplicera'+NewLine+
'R.S.I.=R.S.I.'+NewLine+
'ROOT MEAN SQ.=Effektivvдrde'+NewLine+
'STD.DEVIATION=Standardavvikelse'+NewLine+
'STOCHASTIC=Stokastisk'+NewLine+
'SUBTRACT=Subtrahera'+NewLine+
'SOURCE SERIES=Kдll Serie'+NewLine+
'TEECHART GALLERY=TeeChart Galleri'+NewLine+
'DITHER=Tveka'+NewLine+
'REDUCTION=Reducering'+NewLine+
'COMPRESSION=Kompression'+NewLine+
'LZW=LZW'+NewLine+
'RLE=RLE'+NewLine+
'NEAREST=Nдrmast'+NewLine+
'FLOYD STEINBERG=Floyd Steinberg'+NewLine+
'STUCKI=Stucki'+NewLine+
'SIERRA=Sierra'+NewLine+
'JAJUNI=JaJuNI'+NewLine+
'STEVE ARCHE=Steve Arche'+NewLine+
'BURKES=Burkes'+NewLine+
'WINDOWS 20=Fцnster 20'+NewLine+
'WINDOWS 256=Fцnster 256'+NewLine+
'WINDOWS GRAY=Fцnster Gray'+NewLine+
'GRAY SCALE=Grеskala'+NewLine+
'NETSCAPE=Netscape'+NewLine+
'QUANTIZE=Kvantisera'+NewLine+
'QUANTIZE 256=Kvantisera 256'+NewLine+
'% QUALITY=% Kvalitet'+NewLine+
'PERFORMANCE=Utfцrande'+NewLine+
'QUALITY=Kvalitet'+NewLine+
'SPEED=Snabbhet'+NewLine+
'COMPRESSION LEVEL=Komressionsnivе'+NewLine+
'CHART TOOLS GALLERY=Galleri fцr Diagram Verktyg'+NewLine+
'ANNOTATION=Anteckning'+NewLine+
'AXIS ARROWS=Axel Pilar'+NewLine+
'COLOR BAND=Bild'+NewLine+
'COLOR LINE=Fдrg Linje'+NewLine+
'DRAG MARKS=Dra Mдrken'+NewLine+
'MARK TIPS=Nдrmaste Punkt'+NewLine+
'NEAREST POINT=Nдrmaste Punkt'+NewLine+
'ROTATE=Rotera'+NewLine+

'BEVEL SIZE=Kant storlek'+NewLine+
'DELETE ROW=Radera rad'+NewLine+
'VOLUME SERIES=Volym serier'+NewLine+
'SINGLE=Enstaka'+NewLine+
'REMOVE CUSTOM COLORS=Radera valfria fдrger'+NewLine+
'USE PALETTE MINIMUM=Anvдnd minimal palett'+NewLine+
'AXIS MAXIMUM=Axel max'+NewLine+
'AXIS CENTER=Axel centrum'+NewLine+
'AXIS MINIMUM=Axel min'+NewLine+
'DAILY (NONE)=Daglig (ingen)'+NewLine+
'WEEKLY=Veckovis'+NewLine+
'MONTHLY=Mеnatlig'+NewLine+
'BI-MONTHLY=Varannan mеnad'+NewLine+
'QUARTERLY=Kvartalsvis'+NewLine+
'YEARLY=Еrlig'+NewLine+
'DATETIME PERIOD=Datum/tid period'+NewLine+
'CASE SENSITIVE=Skilljer pе versaler och gemener'+NewLine+
'DRAG STYLE=Dra stil'+NewLine+
'SQUARED=Fyrkant'+NewLine+
'GRID 3D SERIES=Serie i 3D rutnдt'+NewLine+
'DARK BORDER=Mцrk kant'+NewLine+
'PIE SERIES=Tеrt serie'+NewLine+
'FOCUS=Fokus'+NewLine+
'EXPLODE=Sprдngskiss'+NewLine+
'FACTOR=Faktor'+NewLine+
'CHART FROM TEMPLATE (*.TEE FILE)=Diagram frеn mall (*.tee fil)'+NewLine+
'OPEN TEECHART TEMPLATE FILE FROM=Цppna TeeChart mall frеn'+NewLine+
'BINARY=Binдr'+NewLine+
'VOLUME OSCILLATOR=Volym oscillator'+NewLine+
'PIE SLICES=Tеrtbitar'+NewLine+
'ARROW WIDTH=Pil bredd'+NewLine+
'ARROW HEIGHT=Pil Hцjd'+NewLine+
'DEFAULT COLOR=Standard fдrg'+NewLine+
'PERIOD=Period'+NewLine+
'SHADOW EDITOR=Skugg Redigerare'+NewLine+
'CALLOUT=Vдrde Info'+NewLine+
'TEXT ALIGNMENT=Text Placering'+NewLine+
'DISTANCE=Distans'+NewLine+
'ARROW HEAD=Pilhuvud'+NewLine+
'POINTER=Visare'+NewLine+
'AVAILABLE LANGUAGES=Tillgдngliga Sprеk'+NewLine+
'CHOOSE A LANGUAGE=Vдlj Sprеk'+NewLine+
'CALCULATE USING=Berдkna med'+NewLine+
'EVERY NUMBER OF POINTS=Varje Antal Punkter'+NewLine+
'EVERY RANGE=Varje Grupp'+NewLine+
'INCLUDE NULL VALUES=Inkludera Blanka Vдrden'+NewLine+
'DATE=Datum'+NewLine+
'ENTER DATE=Skriv Datum'+NewLine+
'ENTER TIME=Skriv Tid'+NewLine+
'DEVIATION=Avvikelser'+NewLine+
'UPPER=Цvre'+NewLine+
'LOWER=Nedre'+NewLine+
'NOTHING=Ingenting'+NewLine+
'LEFT TRIANGLE=Vдnster Triangel'+NewLine+
'RIGHT TRIANGLE=Hцger Triangel'+NewLine+
'SHOW PREVIOUS BUTTON=Visa Fцregеende Knapp'+NewLine+
'SHOW NEXT BUTTON=Visa Nдsta Knapp'+NewLine+
'CONSTANT=Konstant'+NewLine+
'SHOW LABELS=Visa Etikett'+NewLine+
'SHOW COLORS=Visa Fдrger'+NewLine+
'XYZ SERIES=XYZ Serier'+NewLine+
'SHOW X VALUES=Visa X Vдrden'+NewLine+
'ACCUMULATE=Ackumulera'+NewLine+
'STEP=Steg'+NewLine+
'DRAG REPAINT=Dra Uppdatering'+NewLine+
'NO LIMIT DRAG=Ingen Begrдnsning vid Dra'+NewLine+
'SMOOTH=Mjuk'+NewLine+
'INTERPOLATE=Inflika'+NewLine+
'START X=Start X'+NewLine+
'NUM. POINTS=Ant. Punkter'+NewLine+
'COLOR EACH LINE=Fдrglдgg Varje Linje'+NewLine+
'SORT BY=Sortera med'+NewLine+
'(NONE)=(Ingen)'+NewLine+
'CALCULATION=Berдkning'+NewLine+
'WEIGHT=Vikt'+NewLine+
'EDIT LEGEND=Redigera Beskrivning'+NewLine+
'ROUND=Rund'+NewLine+
'FLAT=Platt'+NewLine+
'DRAW ALL=Rita Alla'+NewLine+
'IGNORE NULLS=Ignorera Blanka'+NewLine+
'OFFSET=Offset'+NewLine+
'Z %=Z %'+NewLine+
'LIGHT 0=Ljus 0'+NewLine+
'LIGHT 1=Ljus 1'+NewLine+
'LIGHT 2=Ljus 2'+NewLine+
'DRAW STYLE=Rit Stil'+NewLine+
'POINTS=Punkter'+NewLine+
'DEFAULT BORDER=Standard Kant'+NewLine+
'SHOW PAGE NUMBER=Visa Sidnummer'+NewLine+
'SEPARATION=Delning'+NewLine+
'ROUND BORDER=Rund Kant'+NewLine+
'NUMBER OF SAMPLE VALUES=Antal Test Vдrden'+NewLine+
'RESIZE PIXELS TOLERANCE=Дndra Pixeltolerans'+NewLine+
'FULL REPAINT=Full Uppdatering'+NewLine+
'END POINT=Slut Punkt'+NewLine+
'BAND 1=Band 1'+NewLine+
'BAND 2=Band 2'+NewLine+
'TRANSPOSE NOW=Fцrflytta Nu'+NewLine+
'PERIOD 1=Period 1'+NewLine+
'PERIOD 2=Period 2'+NewLine+
'PERIOD 3=Period 3'+NewLine+
'HISTOGRAM=Stapeldiagram'+NewLine+
'EXP. LINE=Uppskattad Linje'+NewLine+
'WEIGHTED=Avvдgd'+NewLine+
'WEIGHTED BY INDEX=Avvдgd genom Index'+NewLine+
'BOX SIZE=Ram storlek'+NewLine+
'REVERSAL AMOUNT=Omvдnd Summa'+NewLine+
'PERCENTAGE=Procentuellt'+NewLine+
'COMPLETE R.M.S.=Komplett Effektivvдrde'+NewLine+
'BUTTON=Knapp'+NewLine+
'START AT MIN. VALUE=Starta pе Minsta Vдrdet'+NewLine+
'EXECUTE !=Kцr !'+NewLine+
'IMAG. SYMBOL=Bild Symbol'+NewLine+
'SELF STACK=En Stapel'+NewLine+
'SIDE LINES=Sido Linjer'+NewLine+
'EXPORT DIALOG=Export Dialog'+NewLine+
'POINT COLORS=Punkt Fдrger'+NewLine+
'OUTLINE GRADIENT=Kontur Lutning'+NewLine+
'RADIAL=Radial'+NewLine+
'BALANCE=Balans'+NewLine+
'RADIAL OFFSET=Radial Offset'+NewLine+
'COVER=Tдcka'+NewLine+
'VALUE SOURCE=Vдrde Kдlla'+NewLine+
'DOWN=Ner'+NewLine+
'GROUP=Grupp'
;
  end;
end;

Procedure TeeSetSwedish;
begin
  TeeCreateSwedish;
  TeeLanguage:=TeeSwedishLanguage;
  TeeSwedishConstants;
  TeeLanguageHotKeyAtEnd:=False;
end;

initialization
finalization
  FreeAndNil(TeeSwedishLanguage);
end.
