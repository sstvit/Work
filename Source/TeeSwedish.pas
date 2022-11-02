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
  TeeMsg_LegendFirstValue   :='Första Förklarande Värdet måste vara > 0';
  TeeMsg_LegendColorWidth   :='Förklaringens Färgbredd måste vara > 0%';
  TeeMsg_SeriesSetDataSource:='Inget Överordnat Diagram för att validera Datakälla';
  TeeMsg_SeriesInvDataSource:='Ingen giltig Datakälla: %s';
  TeeMsg_AxisLogDateTime    :='DatumTid Axeln kan inte vara Logaritmisk ';
  TeeMsg_AxisLogNotPositive :='Min och Max värde för Logaritmisk Axel måste vara >= 0';
  TeeMsg_AxisLabelSep       :='Etiketternas Separation % måste vara > 0';
  TeeMsg_AxisIncrementNeg   :='Axelns ökning måste vara >= 0';
  TeeMsg_AxisMinMax         :='Axelns Minimum Värde måste vara <= Maximum';
  TeeMsg_AxisMaxMin         :='Axelns Maximum Värde bör vara >= Minimum';
  TeeMsg_AxisLogBase        :='Axelns Logaritmiska Bas bör vara >= 2';
  TeeMsg_MaxPointsPerPage   :='MaxPunkterPerSida måste vara >= 0';
  TeeMsg_CircularSeries     :='Sammanhängande Cirkel Serier är inte tillåtet';

  TeeMsg_DefaultPercentOf   :='%s av %s';
  TeeMsg_DefaultPercentOf2  :='%s'+NewLine+'av %s';
  TeeMsg_DefPercentFormat   :='##0.## %';
  TeeMsg_DefValueFormat     :='#,##0.###';
  TeeMsg_DefLogValueFormat  :='#.0 "x10" E+0';
  TeeMsg_AxisTitle          :='Axel Titel';
  TeeMsg_AxisLabels         :='Axel Etiketter';
  TeeMsg_RefreshInterval    :='Uppdaterings Intervall måste vara mellan 0 och 60';
  TeeMsg_SeriesParentNoSelf :='Serie Överordnat Diagram är inte jag själv!';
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
  TeeMsg_PieSample4         :='Skärmar';
  TeeMsg_PieSample5         :='Lampor';
  TeeMsg_PieSample6         :='Tangentbord';
  TeeMsg_PieSample7         :='Cyklar';
  TeeMsg_PieSample8         :='Stolar';

  TeeMsg_GalleryLogoFont    :='Courier New';
  TeeMsg_Editing            :='Ändrar %s';

  TeeMsg_GalleryStandard    :='Standard';
  TeeMsg_GalleryExtended    :='Utökad';
  TeeMsg_GalleryFunctions   :='Funktioner';

  TeeMsg_EditChart          :='Än&dra Diagram...';
  TeeMsg_PrintPreview       :='&Förhandsgranska...';
  TeeMsg_ExportChart        :='E&xportera Diagram...';
  TeeMsg_CustomAxes         :='Egen Axel...';

  TeeMsg_InvalidEditorClass :='%s: Ogiltig Redigerings Klass: %s';
  TeeMsg_MissingEditorClass :='%s: har ingen Redigerings Dialog';

  TeeMsg_GalleryArrow       :='Pil';

  TeeMsg_ExpFinish          :='&Avsluta';
  TeeMsg_ExpNext            :='&Nästa >';

  TeeMsg_GalleryGantt       :='Staplad';

  TeeMsg_GanttSample1       :='Design';
  TeeMsg_GanttSample2       :='Prototyp';
  TeeMsg_GanttSample3       :='Utveckling';
  TeeMsg_GanttSample4       :='Försäljning';
  TeeMsg_GanttSample5       :='Marknadsföring';
  TeeMsg_GanttSample6       :='Prov';
  TeeMsg_GanttSample7       :='Tillv.';
  TeeMsg_GanttSample8       :='Rättning';
  TeeMsg_GanttSample9       :='Ny Version';
  TeeMsg_GanttSample10      :='Bankväsen';

  TeeMsg_ChangeSeriesTitle  :='Ändra Serie Titel';
  TeeMsg_NewSeriesTitle     :='Ny Serie Titel:';
  TeeMsg_DateTime           :='DatumTid';
  TeeMsg_TopAxis            :='Övre Axel';
  TeeMsg_BottomAxis         :='Nedre Axel';
  TeeMsg_LeftAxis           :='Vänster Axel';
  TeeMsg_RightAxis          :='Höger Axel';

  TeeMsg_SureToDelete       :='Radera %s ?';
  TeeMsg_DateTimeFormat     :='DatumTid For&mat:';
  TeeMsg_Default            :='Standard';
  TeeMsg_ValuesFormat       :='Värde For&mat:';
  TeeMsg_Maximum            :='Maximum';
  TeeMsg_Minimum            :='Minimum';
  TeeMsg_DesiredIncrement   :='Önskad %s Ökning';

  TeeMsg_IncorrectMaxMinValue:='Ogiltigt värde. Anledning: %s';
  TeeMsg_EnterDateTime      :='Skriv [Antal Dagar] [tt:mm:ss]';

  TeeMsg_SureToApply        :='Spara Ändringar ?';
  TeeMsg_SelectedSeries     :='(Vald Serie)';
  TeeMsg_RefreshData        :='Uppdate&ra Data';

  TeeMsg_DefaultFontSize    :='8';
  TeeMsg_DefaultEditorSize  :='431';
  TeeMsg_FunctionAdd        :='Addera';
  TeeMsg_FunctionSubtract   :='Subtrahera';
  TeeMsg_FunctionMultiply   :='Multiplicera';
  TeeMsg_FunctionDivide     :='Dividera';
  TeeMsg_FunctionHigh       :='Hög';
  TeeMsg_FunctionLow        :='Låg';
  TeeMsg_FunctionAverage    :='Medel';

  TeeMsg_GalleryShape       :='Form';
  TeeMsg_GalleryBubble      :='Bubbla';
  TeeMsg_FunctionNone       :='Kopia';

  TeeMsg_None               :='(inget)';

  TeeMsg_PrivateDeclarations:='{ Private declarations }';
  TeeMsg_PublicDeclarations :='{ Public declarations }';

  TeeMsg_DefaultFontName    :=TeeMsg_DefaultEngFontName;

  TeeMsg_CheckPointerSize   :='Punkt storlek måste vara >0';
  TeeMsg_About              :='&Om TeeChart...';

  tcAdditional              :='Ytterligare';
  tcDControls               :='Data Kontroller';
  tcQReport                 :='QReport';

  TeeMsg_DataSet            :='Datauppsättning';
  TeeMsg_AskDataSet         :='&Datauppsättning:';

  TeeMsg_SingleRecord       :='En Post';
  TeeMsg_AskDataSource      :='&Datakälla:';

  TeeMsg_Summary            :='Sammandrag';

  TeeMsg_FunctionPeriod     :='FunktionsPeriod bör vara >= 0';

  TeeMsg_TeeChartWizard     :='TeeChart Guide';
  TeeMsg_WizardTab          :='Företag';

  TeeMsg_ClearImage         :='&Rensa';
  TeeMsg_BrowseImage        :='Bläddra...';

  TeeMsg_WizardSureToClose  :='Är du säker på att du vill stänga TeeChart Guiden ?';
  TeeMsg_FieldNotFound      :='Fält %s existerar inte';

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
  TeeMsg_ValuesGanttNextTask:='NästaUppgift';
  TeeMsg_ValuesBubbleRadius :='Radie';
  TeeMsg_ValuesArrowEndX    :='SlutX';
  TeeMsg_ValuesArrowEndY    :='SlutY';
  TeeMsg_Legend             :='Förklaring';
  TeeMsg_Title              :='Titel';
  TeeMsg_Foot               :='Fot';
  TeeMsg_Period             :='Period';
  TeeMsg_PeriodRange        :='Period skala';
  TeeMsg_CalcPeriod         :='Beräkna %s varje:';
  TeeMsg_SmallDotsPen       :='Små Punkter';

  TeeMsg_InvalidTeeFile     :='Ogiltigt Diagram i *.'+TeeMsg_TeeExtension+' fil';
  TeeMsg_WrongTeeFileFormat :='Fel *.'+TeeMsg_TeeExtension+' fil format';

  TeeMsg_ChartAxesCategoryName   :='Diagram Axlar';
  TeeMsg_ChartAxesCategoryDesc   :='Diagram Axlar, egenskaper och händelser ';
  TeeMsg_ChartWallsCategoryName  :='Diagram Väggar';
  TeeMsg_ChartWallsCategoryDesc  :='Diagram Väggar, egenskaper och händelser ';
  TeeMsg_ChartTitlesCategoryName :='Diagram Titlar';
  TeeMsg_ChartTitlesCategoryDesc :='Diagram Titlar, egenskaper och händelser';
  TeeMsg_Chart3DCategoryName     :='Diagram 3D';
  TeeMsg_Chart3DCategoryDesc     :='Diagram 3D, egenskaper och händelser';

  TeeMsg_CustomAxesEditor       :='Egen ';
  TeeMsg_Series                 :='Serie';
  TeeMsg_SeriesList             :='Serier...';

  TeeMsg_PageOfPages            :='Sida %d av %d';
  TeeMsg_FileSize               :='%d bytes';

  TeeMsg_First  :='Första';
  TeeMsg_Prior  :='Föregående';
  TeeMsg_Next   :='Nästa';
  TeeMsg_Last   :='Sista';
  TeeMsg_Insert :='Infoga';
  TeeMsg_Delete :='Radera';
  TeeMsg_Edit   :='Ändra';
  TeeMsg_Post   :='Spara';
  TeeMsg_Cancel :='Avbryt';

  TeeMsg_All    :='(allt)';
  TeeMsg_Index  :='Index';
  TeeMsg_Text   :='Text';

  TeeMsg_AsBMP        :='som &Bitmapp';
  TeeMsg_BMPFilter    :='Bitmapp (*.bmp)|*.bmp';
  TeeMsg_AsEMF        :='som &Metafil';
  TeeMsg_EMFFilter    :='Utökad Metafil (*.emf)|*.emf|Metafil (*.wmf)|*.wmf';
  TeeMsg_ExportPanelNotSet :='Panel egenskap är inte satt till Export format';

  TeeMsg_Normal    :='Normal';
  TeeMsg_NoBorder  :='Ingen Ram';
  TeeMsg_Dotted    :='Prickad';
  TeeMsg_Colors    :='Färger';
  TeeMsg_Filled    :='Fylld';
  TeeMsg_Marks     :='Markeringar';
  TeeMsg_Stairs    :='Trappor';
  TeeMsg_Points    :='Punkter';
  TeeMsg_Height    :='Höjd';
  TeeMsg_Hollow    :='Ihålig';
  TeeMsg_Point2D   :='2D Punkt';
  TeeMsg_Triangle  :='Triangel';
  TeeMsg_Star      :='Stjärna';
  TeeMsg_Circle    :='Cirkel';
  TeeMsg_DownTri   :='Ner Tri.';
  TeeMsg_Cross     :='Kors';
  TeeMsg_Diamond   :='Ruta';
  TeeMsg_NoLines   :='Inga Linjer';
  TeeMsg_Stack100  :='Stapla 100%';
  TeeMsg_Pyramid   :='Pyramid';
  TeeMsg_Ellipse   :='Ellips';
  TeeMsg_InvPyramid:='Omvänd Pyramid';
  TeeMsg_Sides     :='Sidor';
  TeeMsg_SideAll   :='Sida Alla';
  TeeMsg_Patterns  :='Mönster';
  TeeMsg_Exploded  :='Uppdelad';
  TeeMsg_Shadow    :='Skugga';
  TeeMsg_SemiPie   :='Halv Bit';
  TeeMsg_Rectangle :='Rektangel';
  TeeMsg_VertLine  :='Lodrät Linje';
  TeeMsg_HorizLine :='Vågrät Linje';
  TeeMsg_Line      :='Linje';
  TeeMsg_Cube      :='Kub';
  TeeMsg_DiagCross :='Diag.Kors';

  TeeMsg_CanNotFindTempPath    :='Kan inte hitta Temp katalogen';
  TeeMsg_CanNotCreateTempChart :='Kan inte skapa Temp fil';
  TeeMsg_CanNotEmailChart      :='Kan inte e-posta TeeChart. Mapi Fel: %d';

  TeeMsg_SeriesDelete :='Radera Serie: IndexVärde %d är utanför gränsen (0 to %d).';

  TeeMsg_AskLanguage  :='&Språk...';

  { TeeProCo }
  TeeMsg_GalleryPolar       :='Polär';
  TeeMsg_GalleryCandle      :='Ljus';
  TeeMsg_GalleryVolume      :='Volym';
  TeeMsg_GallerySurface     :='Yta';
  TeeMsg_GalleryContour     :='Kontur';
  TeeMsg_GalleryBezier      :='Beziér';
  TeeMsg_GalleryPoint3D     :='3D Punkt';
  TeeMsg_GalleryRadar       :='Radar';
  TeeMsg_GalleryDonut       :='Munk';
  TeeMsg_GalleryCursor      :='Markör';
  TeeMsg_GalleryBar3D       :='3D Stapel';
  TeeMsg_GalleryBigCandle   :='Stort Ljus';
  TeeMsg_GalleryLinePoint   :='Punktad Linje';
  TeeMsg_GalleryHistogram   :='Historik';
  TeeMsg_GalleryWaterFall   :='Vattenfall';
  TeeMsg_GalleryWindRose    :='Kompass';
  TeeMsg_GalleryClock       :='Klocka';
  TeeMsg_GalleryColorGrid   :='Färgat Rutnät';
  TeeMsg_GalleryBoxPlot     :='Box';
  TeeMsg_GalleryHorizBoxPlot:='Horis.Box';
  TeeMsg_GalleryBarJoin     :='Förenad Stapel';
  TeeMsg_GallerySmith       :='Smith';
  TeeMsg_GalleryPyramid     :='Pyramid';
  TeeMsg_GalleryMap         :='Karta';

  TeeMsg_PolyDegreeRange    :='Polynom grader måste vara mellan 1 och 20';
  TeeMsg_AnswerVectorIndex   :='Vektor index måste vara mellan 1 och %d';
  TeeMsg_FittingError        :='Kan inte utföra montering';
  TeeMsg_PeriodRange         :='Period måste vara >= 0';
  TeeMsg_ExpAverageWeight    :='Förväntad Medel Vikt måste vara mellan 0 and 1';
  TeeMsg_GalleryErrorBar     :='Fel Stapel';
  TeeMsg_GalleryError        :='Fel';
  TeeMsg_GalleryHighLow      :='Hög-Låg';
  TeeMsg_FunctionMomentum    :='Rörelsemängd';
  TeeMsg_FunctionMomentumDiv :='Rörelsemängd Div';
  TeeMsg_FunctionExpAverage  :='Förv. Medel';
  TeeMsg_FunctionMovingAverage:='Rör. Genomsnitt';
  TeeMsg_FunctionExpMovAve   :='Förv. RörelseMedel';
  TeeMsg_FunctionRSI         :='R.S.I.';
  TeeMsg_FunctionCurveFitting:='Utgämning';
  TeeMsg_FunctionTrend       :='Trend';
  TeeMsg_FunctionExpTrend    :='Förv.Trend';
  TeeMsg_FunctionLogTrend    :='Log.Trend';
  TeeMsg_FunctionCumulative  :='Ackumulerad';
  TeeMsg_FunctionStdDeviation:='Std.Avvikelse';
  TeeMsg_FunctionBollinger   :='Bollinger';
  TeeMsg_FunctionRMS         :='Effektivvärde';
  TeeMsg_FunctionMACD        :='MACD';
  TeeMsg_FunctionStochastic  :='Slumpmässig'; //Stochastic
  TeeMsg_FunctionADX         :='ADX';

  TeeMsg_FunctionCount       :='Beräkna';
  TeeMsg_LoadChart           :='Öppna TeeChart...';
  TeeMsg_SaveChart           :='Spara TeeChart...';
  TeeMsg_TeeFiles            :='TeeChart Pro filer';

  TeeMsg_GallerySamples      :='Exempel';
  TeeMsg_GalleryStats        :='Statistik';

  TeeMsg_CannotFindEditor    :='Kan inte hitta redigeringen för Serier: %s';


  TeeMsg_CannotLoadChartFromURL:='Fel kod: %d vid laddning av Diagram från URL: %s';
  TeeMsg_CannotLoadSeriesDataFromURL:='Fel kod: %d vid laddning av Data Serie från URL: %s';

  TeeMsg_Test                :='Test...';

  TeeMsg_ValuesDate          :='Datum';
  TeeMsg_ValuesOpen          :='Öppen';
  TeeMsg_ValuesHigh          :='Hög';
  TeeMsg_ValuesLow           :='Låg';
  TeeMsg_ValuesClose         :='Stäng';
  TeeMsg_ValuesOffset        :='Offset';
  TeeMsg_ValuesStdError      :='Std.Fel';

  TeeMsg_Grid3D              :='Rutnät 3D';

  TeeMsg_LowBezierPoints     :='Antal Beziér punkter bör var > 1';

  { TeeCommander component... }

  TeeCommanMsg_Normal   :='Normal';
  TeeCommanMsg_Edit     :='Ändra';
  TeeCommanMsg_Print    :='Skriv ut';
  TeeCommanMsg_Copy     :='Kopiera';
  TeeCommanMsg_Save     :='Spara';
  TeeCommanMsg_3D       :='3D';

  TeeCommanMsg_Rotating :='Rotation: %d° Höjning: %d°';
  TeeCommanMsg_Rotate   :='Rotera';

  TeeCommanMsg_Moving   :='Horis.Offset: %d Vert.Offset: %d';
  TeeCommanMsg_Move     :='Flytta';

  TeeCommanMsg_Zooming  :='Zoom: %d %%';
  TeeCommanMsg_Zoom     :='Zooma';

  TeeCommanMsg_Depthing :='3D: %d %%';
  TeeCommanMsg_Depth    :='Djup';

  TeeCommanMsg_Chart    :='Diagram';
  TeeCommanMsg_Panel    :='Panel';

  TeeCommanMsg_RotateLabel:='Dra %s för att Rotera';
  TeeCommanMsg_MoveLabel  :='Dra %s för att Flytta';
  TeeCommanMsg_ZoomLabel  :='Dra %s för att Zooma';
  TeeCommanMsg_DepthLabel :='Dra %s för att storleksändra 3D';

  TeeCommanMsg_NormalLabel:='Dra Vänstra knappen för att Zooma, Högra knappen för att Bläddra';
  TeeCommanMsg_NormalPieLabel:='Dra en Paj Bit för att dra ut den';

  TeeCommanMsg_PieExploding :='Paj Bit: %d Utdragen: %d %%';

  TeeMsg_TriSurfaceLess:='Antalet punkter måste vara >= 4';
  TeeMsg_TriSurfaceAllColinear:='Alla data punkter för samma linje';
  TeeMsg_TriSurfaceSimilar:='Liknande punkter - kan inte utföra';
  TeeMsg_GalleryTriSurface:='Triangel Yta';

  TeeMsg_AllSeries :='Alla Serier';
  TeeMsg_Edit      :='Ändra';

  TeeMsg_GalleryFinancial    :='Finansiell';

  TeeMsg_CursorTool    :='Markör';
  TeeMsg_DragMarksTool :='Dra Märken';
  TeeMsg_AxisArrowTool :='Axel Pilar';
  TeeMsg_DrawLineTool  :='Rita Linje';
  TeeMsg_NearestTool   :='Närmaste Punkt';
  TeeMsg_ColorBandTool :='Färg Band';
  TeeMsg_ColorLineTool :='Färg Linje';
  TeeMsg_RotateTool    :='Rotera';
  TeeMsg_ImageTool     :='Bild';
  TeeMsg_MarksTipTool  :='Märkes Tips';

  TeeMsg_CantDeleteAncestor  :='Kan inte radera UpphovsInformation'; //ancestor

  TeeMsg_Load            :='Laddar...';
  TeeMsg_NoSeriesSelected:='Ingen Serie vald';

  { TeeChart Actions }
  TeeMsg_CategoryChartActions  :='Diagram';
  TeeMsg_CategorySeriesActions :='Diagram Serie';

  TeeMsg_Action3D               :='&3D';
  TeeMsg_Action3DHint           :='Ändra 2D / 3D';
  TeeMsg_ActionSeriesActive     :='&Aktiv';
  TeeMsg_ActionSeriesActiveHint :='Visa / Dölj Serie';
  TeeMsg_ActionEditHint         :='Ändra Diagram';
  TeeMsg_ActionEdit             :='&Ändra...';
  TeeMsg_ActionCopyHint         :='Kopiera till Urklipp';
  TeeMsg_ActionCopy             :='&Kopiera';
  TeeMsg_ActionPrintHint        :='Förhandsgranska Diagram';
  TeeMsg_ActionPrint            :='&Skriv ut...';
  TeeMsg_ActionAxesHint         :='Visa / Dölj Axlar';
  TeeMsg_ActionAxes             :='&Axlar';
  TeeMsg_ActionGridsHint        :='Visa / Dölj Rutnät';
  TeeMsg_ActionGrids            :='&Rutnät';
  TeeMsg_ActionLegendHint       :='Visa / Dölj Förklaring';
  TeeMsg_ActionLegend           :='&Förklaring';
  TeeMsg_ActionSeriesEditHint   :='Ändra Serie';
  TeeMsg_ActionSeriesMarksHint  :='Visa / Dölj Serie Märke';
  TeeMsg_ActionSeriesMarks      :='&Märke';
  TeeMsg_ActionSaveHint         :='Spara Diagram';
  TeeMsg_ActionSave             :='&Spara...';

  TeeMsg_CandleBar              :='Stapel';
  TeeMsg_CandleNoOpen           :='Öppna Ej';
  TeeMsg_CandleNoClose          :='Stäng Ej';
  TeeMsg_NoLines                :='Ej Linjer';
  TeeMsg_NoHigh                 :='Ej Hög';
  TeeMsg_NoLow                  :='Ej Låg';
  TeeMsg_ColorRange             :='Färg Område';
  TeeMsg_WireFrame              :='Tråd Ram';
  TeeMsg_DotFrame               :='Prick Ram';
  TeeMsg_Positions              :='Positioner';
  TeeMsg_NoGrid                 :='Inget Rutnät';
  TeeMsg_NoPoint                :='Ingen Punkt';
  TeeMsg_NoLine                 :='Ingen Linje';
  TeeMsg_Labels                 :='Etiketter';
  TeeMsg_NoCircle               :='Ingen Cirkel';
  TeeMsg_Lines                  :='Linjer';
  TeeMsg_Border                 :='Kant';

  TeeMsg_SmithResistance      :='Motstånd';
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
  TeeMsg_Value               :='Värde';
  TeeMsg_Yes                 :='Ja';
  TeeMsg_No                  :='Nej';
  TeeMsg_Image              :='(bild)';

  TeeMsg_DragPoint            := 'Drag Punkt';
  TeeMsg_OpportunityValues    := 'MöjlighetsVärden';
  TeeMsg_QuoteValues          := 'OffertVärden';

  {$IFDEF TEEOCX}
  TeeMsg_ActiveXVersion      := 'ActiveX Version ' + AXVer;
  TeeMsg_ActiveXCannotImport := 'Kan in te importera TeeChart från %s';
  TeeMsg_ActiveXVerbPrint    := '&Förhandsgranskning...';
  TeeMsg_ActiveXVerbExport   := 'E&xport...';
  TeeMsg_ActiveXVerbImport   := '&Import...';
  TeeMsg_ActiveXVerbHelp     := '&Hjälp...';
  TeeMsg_ActiveXVerbAbout    := '&Om TeeChart...';
  TeeMsg_ActiveXError        := 'TeeChart: Felkod: %d nedladdning: %s';
  TeeMsg_DatasourceError     := 'TeeChart DataKälla är ingen Serie eller tabelldata';
  TeeMsg_SeriesTextSrcError  := 'Ogiltig Serie Typ';
  TeeMsg_AxisTextSrcError    := 'Ogiltig Axel typ';
  TeeMsg_DelSeriesDatasource := 'Är du säker på att du vill radera %s ?';
  TeeMsg_OCXNoPrinter        := 'Ingen Standard skrivare är installerad.';
  TeeMsg_ActiveXPictureNotValid:='Bilden är ogiltig';
  {$ENDIF}
  
  // TeeConst

  TeeMsg_FunctionCustom   :='y = f(x)';
  TeeMsg_AsPDF            :='som &PDF';
  TeeMsg_PDFFilter        :='PDF filer (*.pdf)|*.pdf';
  TeeMsg_AsPS             :='som PostScript';
  TeeMsg_PSFilter         :='PostScript filer (*.eps)|*.eps';
  TeeMsg_GalleryHorizArea :='Horisontal'#13'Yta';
  TeeMsg_SelfStack        :='En Stapel';
  TeeMsg_DarkPen          :='Mörk Penna';
  TeeMsg_SelectFolder     :='Välj Databas Katalog';
  TeeMsg_BDEAlias         :='&Alias:';
  TeeMsg_ADOConnection    :='&Anslutning:';

  // TeeProCo

  TeeMsg_FunctionSmooth       :='Utjämnad';
  TeeMsg_FunctionCross        :='Skärpunkter';
  TeeMsg_GridTranspose        :='Förflytta 3D Rutnät';
  TeeMsg_FunctionCompress     :='Kompression';
  TeeMsg_ExtraLegendTool      :='Extra Förklaring';
  TeeMsg_FunctionCLV          :='Stäng Plats'#13'Värde';
  TeeMsg_FunctionOBV          :='I Balans'#13'Volym';
  TeeMsg_FunctionCCI          :='Handelsvara'#13'Kanal Index';
  TeeMsg_FunctionPVO          :='Volume'#13'Oscillator';
  TeeMsg_SeriesAnimTool       :='Animerad Serie';
  TeeMsg_GalleryPointFigure   :='Punkt & Siffra';
  TeeMsg_Up                   :='Upp';
  TeeMsg_Down                 :='Ner';
  TeeMsg_GanttTool            :='Dra Gantt';
  TeeMsg_XMLFile              :='XML file';
  TeeMsg_GridBandTool         :='Rutnät band verktyg';

  TeeMsg_FunctionPerf         :='Prestanda';
  TeeMsg_GalleryGauge         :='Mäta';
  TeeMsg_GalleryGauges        :='Mätare';
  TeeMsg_ValuesVectorEndZ     :='SlutZ';
  TeeMsg_GalleryVector3D      :='Vektor 3D';
  TeeMsg_Gallery3D            :='3D';
  TeeMsg_GalleryTower         :='Torn';
  TeeMsg_SingleColor          :='Enkel Färg';
  TeeMsg_Cover                :='Dölja';
  TeeMsg_Cone                 :='Kon';
  TeeMsg_PieTool              :='Tårtbitar';
end;

Procedure TeeCreateSwedish;
begin
  if not Assigned(TeeSwedishLanguage) then
  begin
    TeeSwedishLanguage:=TLanguageStrings.Create;
    TeeSwedishLanguage.Text:=

'GRADIENT EDITOR=Ändra Toning'+NewLine+
'GRADIENT=Toning'+NewLine+
'DIRECTION=Riktning'+NewLine+
'VISIBLE=Synlig'+NewLine+
'TOP BOTTOM=Topp Botten'+NewLine+
'BOTTOM TOP=Botten Topp'+NewLine+
'LEFT RIGHT=Vänster Höger'+NewLine+
'RIGHT LEFT=Höger Vänster'+NewLine+
'FROM CENTER=Från Center'+NewLine+
'FROM TOP LEFT=Från Topp Vänster'+NewLine+
'FROM BOTTOM LEFT=Från Botten Vänster'+NewLine+
'OK=Ok'+NewLine+
'CANCEL=Avbryt'+NewLine+
'COLORS=Färger'+NewLine+
'START=Start'+NewLine+
'MIDDLE=Mitten'+NewLine+
'END=Slut'+NewLine+
'SWAP=Byt'+NewLine+
'NO MIDDLE=Ingen Mitt'+NewLine+
'TEEFONT EDITOR=Ändra TeeTypsnitt'+NewLine+
'INTER-CHAR SPACING=Inre mellanrum'+NewLine+
'FONT=Typsnitt'+NewLine+
'SHADOW=Skugga'+NewLine+
'HORIZ. SIZE=Horis. Storlek'+NewLine+
'VERT. SIZE=Vert. Storlek'+NewLine+
'COLOR=Färg'+NewLine+
'OUTLINE=Kontur'+NewLine+
'OPTIONS=Val'+NewLine+
'FORMAT=Format'+NewLine+
'TEXT=Text'+NewLine+
'POSITION=Position'+NewLine+
'LEFT=Vänster'+NewLine+
'TOP=Topp'+NewLine+
'AUTO=Auto'+NewLine+
'CUSTOM=Egen'+NewLine+
'LEFT TOP=Vänster Topp'+NewLine+
'LEFT BOTTOM=Vänster Botten'+NewLine+
'RIGHT TOP=Höger Topp'+NewLine+
'RIGHT BOTTOM=Höger Botten'+NewLine+
'MULTIPLE AREAS=Flera Ytor'+NewLine+
'NONE=Ingen'+NewLine+
'STACKED=Travad'+NewLine+
'STACKED 100%=Travad 100%'+NewLine+
'AREA=Yta'+NewLine+
'PATTERN=Mönster'+NewLine+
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
'INVERTED=Omvänd'+NewLine+
'INVERTED SCROLL=Omvänd Bläddring'+NewLine+
'COLOR EACH=Färga Varje'+NewLine+
'ORIGIN=Ursprung'+NewLine+
'USE ORIGIN=Använd Ursprung'+NewLine+
'WIDTH=Bredd'+NewLine+
'HEIGHT=Höjd'+NewLine+
'AXIS=Axel'+NewLine+
'LENGTH=Längd'+NewLine+
'SCROLL=Bläddra'+NewLine+
'BOTH=Båda'+NewLine+
'AXIS INCREMENT=Axel Ökning'+NewLine+
'INCREMENT=Ökning'+NewLine+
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
'TWO HOURS=Två Timmar'+NewLine+
'SIX HOURS=Sex Timmar'+NewLine+
'TWELVE HOURS=Tolv Timmar'+NewLine+
'ONE DAY=En Dag'+NewLine+
'TWO DAYS=Två Dagar'+NewLine+
'THREE DAYS=Tre Dagar'+NewLine+
'ONE WEEK=En Vecka'+NewLine+
'HALF MONTH=Två Veckor'+NewLine+
'ONE MONTH=En Månad'+NewLine+
'TWO MONTHS=Två Månader'+NewLine+
'THREE MONTHS=Tre Månader'+NewLine+
'FOUR MONTHS=Fyra Månader'+NewLine+
'SIX MONTHS=Sex Månader'+NewLine+
'ONE YEAR=Ett År'+NewLine+
'EXACT DATE TIME=Exakt Datum Tid'+NewLine+
'AXIS MAXIMUM AND MINIMUM=Axelns Max och Min'+NewLine+
'VALUE=Värde'+NewLine+
'TIME=Tid'+NewLine+
'LEFT AXIS=Vänster Axel'+NewLine+
'RIGHT AXIS=Höger Axel'+NewLine+
'TOP AXIS=Övre Axel'+NewLine+
'BOTTOM AXIS=Nedre Axel'+NewLine+
'% BAR WIDTH=% Stapel Bredd'+NewLine+
'STYLE=Stil'+NewLine+
'% BAR OFFSET=% Stapel Offset'+NewLine+
'RECTANGLE=Rektangel'+NewLine+
'PYRAMID=Pyramid'+NewLine+
'INVERT. PYRAMID=Omvänd Pyramid'+NewLine+
'CYLINDER=Cylinder'+NewLine+
'ELLIPSE=Ellips'+NewLine+
'ARROW=Pil'+NewLine+
'RECT. GRADIENT=Rekt. Lutning'+NewLine+
'CONE=Kon'+NewLine+
'DARK BAR 3D SIDES=Mörka Stapel sidor 3D'+NewLine+
'BAR SIDE MARGINS=Använd tapel Marginal'+NewLine+
'AUTO MARK POSITION=Auto Mark. Position'+NewLine+
'JOIN=Förena'+NewLine+
'DATASET=Datauppsättning'+NewLine+
'APPLY=Genomför'+NewLine+
'SOURCE=Källa'+NewLine+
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
'PATTERN COLOR EDITOR=Ändra Färgmönster'+NewLine+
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
'SUNDAY=Söndag'+NewLine+
'TRAILING=Följande'+NewLine+
'MONTHS=Månader'+NewLine+
'LINES=Linjer'+NewLine+
'SHOW WEEKDAYS=Visa Veckodagar'+NewLine+
'UPPERCASE=Versaler'+NewLine+
'TRAILING DAYS=Följande dagar'+NewLine+
'SHOW TODAY=Visa I Dag'+NewLine+
'SHOW MONTHS=Visa Månader'+NewLine+
'CANDLE WIDTH=Ljus Bredd'+NewLine+
'STICK=Sticka'+NewLine+
'BAR=Stapel'+NewLine+
'OPEN CLOSE=Öppna Stäng'+NewLine+
'UP CLOSE=Upp Stäng'+NewLine+
'DOWN CLOSE=Ner Stäng'+NewLine+
'SHOW OPEN=Visa Öppna'+NewLine+
'SHOW CLOSE=Visa Stäng'+NewLine+
'DRAW 3D=Rita 3D'+NewLine+
'DARK 3D=Mörk 3D'+NewLine+
'EDITING=Ändrar'+NewLine+
'CHART=Diagram'+NewLine+
'SERIES=Serier'+NewLine+
'DATA=Data'+NewLine+
'TOOLS=Verktyg'+NewLine+
'EXPORT=Exportera'+NewLine+
'PRINT=Skriv Ut'+NewLine+
'GENERAL=Allmänt'+NewLine+
'TITLES=Titel'+NewLine+
'LEGEND=Beskrivning'+NewLine+
'PANEL=Panel'+NewLine+
'PAGING=Sidor'+NewLine+
'WALLS=Väggar'+NewLine+
'3D=3D'+NewLine+
'ADD=Addera'+NewLine+
'DELETE=Radera'+NewLine+
'TITLE=Titel'+NewLine+
'CLONE=Kopiera'+NewLine+
'CHANGE=Ändra'+NewLine+
'HELP=Hjälp'+NewLine+
'CLOSE=Stäng'+NewLine+
'TEECHART PRINT PREVIEW=TeeChart Förhandsgranskning'+NewLine+
'PRINTER=Skrivare'+NewLine+
'SETUP=Inställning'+NewLine+
'ORIENTATION=Orientering'+NewLine+
'PORTRAIT=Stående'+NewLine+
'LANDSCAPE=Liggande'+NewLine+
'MARGINS (%)=Marginal (%)'+NewLine+
'DETAIL=Detalj'+NewLine+
'MORE=Mer'+NewLine+
'NORMAL=Normal'+NewLine+
'RESET MARGINS=Återställ Marginal'+NewLine+
'VIEW MARGINS=Se Marginal'+NewLine+
'PROPORTIONAL=Proportionell'+NewLine+
'CIRCLE=Cirkel'+NewLine+
'VERTICAL LINE=Vertikal Linje'+NewLine+
'HORIZ. LINE=Horis. Linje'+NewLine+
'TRIANGLE=Triangel'+NewLine+
'INVERT. TRIANGLE=Omvänd Triangel'+NewLine+
'LINE=Linjer'+NewLine+
'DIAMOND=Diamant'+NewLine+
'CUBE=Kub'+NewLine+
'STAR=Star'+NewLine+
'TRANSPARENT=Genomskinlig'+NewLine+
'HORIZ. ALIGNMENT=Horis. Inriktning'+NewLine+
'CENTER=Centrerad'+NewLine+
'RIGHT=Höger'+NewLine+
'ROUND RECTANGLE=Rund Rektangel'+NewLine+
'ALIGNMENT=Inriktning'+NewLine+
'BOTTOM=Botten'+NewLine+
'UNITS=Enheter'+NewLine+
'PIXELS=Punkter'+NewLine+
'AXIS ORIGIN=Axel Ursprung'+NewLine+
'ROTATION=Rotation'+NewLine+
'CIRCLED=Cirkulär'+NewLine+
'3 DIMENSIONS=3 D'+NewLine+
'RADIUS=Radie'+NewLine+
'ANGLE INCREMENT=Vinkel Ökning'+NewLine+
'RADIUS INCREMENT=Radie Ökning'+NewLine+
'CLOSE CIRCLE=Stäng Cirkel'+NewLine+
'PEN=Penna'+NewLine+
'LABELS=Etiketter'+NewLine+
'ROTATED=Roterad'+NewLine+
'CLOCKWISE=Medurs'+NewLine+
'INSIDE=Insida'+NewLine+
'ROMAN=Romersk'+NewLine+
'HOURS=Timmar'+NewLine+
'MINUTES=Minuter'+NewLine+
'SECONDS=Sekunder'+NewLine+
'START VALUE=Start värde'+NewLine+
'END VALUE=End värde'+NewLine+
'TRANSPARENCY=Genomskinlig'+NewLine+
'DRAW BEHIND=Rita Bakom'+NewLine+
'COLOR MODE=Färg val'+NewLine+
'STEPS=Steg'+NewLine+
'RANGE=Område'+NewLine+
'PALETTE=Palett'+NewLine+
'PALE=Svag'+NewLine+
'STRONG=Stark'+NewLine+
'GRID SIZE=Storlek på Rutnät'+NewLine+
'X=X'+NewLine+
'Z=Z'+NewLine+
'DEPTH=Djup'+NewLine+
'IRREGULAR=Oregelbunden'+NewLine+
'GRID=Rutnät'+NewLine+
'ALLOW DRAG=Tillåt Drag'+NewLine+
'VERTICAL POSITION=Vertikal Position'+NewLine+
'LEVELS POSITION=Nivå position'+NewLine+
'LEVELS=Nivåer'+NewLine+
'NUMBER=Nummer'+NewLine+
'LEVEL=Nivå'+NewLine+
'AUTOMATIC=Automatisk'+NewLine+
'SNAP=Håll ihop'+NewLine+
'FOLLOW MOUSE=Följ mus'+NewLine+
'STACK=Stapla'+NewLine+
'HEIGHT 3D=Höjd 3D'+NewLine+
'LINE MODE=Linje Modeller'+NewLine+
'OVERLAP=Överlappning'+NewLine+
'STACK 100%=Stapel 100%'+NewLine+
'CLICKABLE=Klickbar'+NewLine+
'AVAILABLE=Tillgängliga'+NewLine+
'SELECTED=Valda'+NewLine+
'DATASOURCE=Datakälla'+NewLine+
'GROUP BY=Gruppera med'+NewLine+
'CALC=Beräkna'+NewLine+
'OF=med'+NewLine+
'SUM=Sum'+NewLine+
'COUNT=Antal'+NewLine+
'HIGH=Hög'+NewLine+
'LOW=Låg'+NewLine+
'AVG=Med.'+NewLine+
'HOUR=Timme'+NewLine+
'DAY=Dag'+NewLine+
'WEEK=Vecka'+NewLine+
'WEEKDAY=Veckodag'+NewLine+
'MONTH=Månad'+NewLine+
'QUARTER=Kvartal'+NewLine+
'YEAR=Year'+NewLine+
'HOLE %=Hål %'+NewLine+
'RESET POSITIONS=Återställ position'+NewLine+
'MOUSE BUTTON=Mus Knapp'+NewLine+
'ENABLE DRAWING=Tillåt Ritning'+NewLine+
'ENABLE SELECT=Tillåt Val'+NewLine+
'ENHANCED=Utökad'+NewLine+
'ERROR WIDTH=Fel Bredd'+NewLine+
'WIDTH UNITS=Bredd Enhet'+NewLine+
'PERCENT=Procent'+NewLine+
'LEFT AND RIGHT=Vänster och Höger'+NewLine+
'TOP AND BOTTOM=Topp och Botten'+NewLine+
'BORDER EDITOR=Ändra Kant'+NewLine+
'DASH=Streck'+NewLine+
'DOT=Prick'+NewLine+
'DASH DOT=Streck Prick'+NewLine+
'DASH DOT DOT=Streck Prick Prick'+NewLine+
'CALCULATE EVERY=Beräkna varje'+NewLine+
'ALL POINTS=Alla punkter'+NewLine+
'NUMBER OF POINTS=Antal punkter'+NewLine+
'RANGE OF VALUES=Omfång på värden'+NewLine+
'FIRST=Först'+NewLine+
'LAST=Sist'+NewLine+
'TEEPREVIEW EDITOR=Ändra TeeCharts Förhandsgranskning'+NewLine+
'ALLOW MOVE=Tillåta Flytta'+NewLine+
'ALLOW RESIZE=Tillåta Storleksändra'+NewLine+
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
'ORTHOGONAL=Rektangulär'+NewLine+
'ZOOM TEXT=Zoom Text'+NewLine+
'SCALES=Skala'+NewLine+
'TICKS=Markering'+NewLine+
'MINOR=Mindre'+NewLine+
'MAXIMUM=Maximal'+NewLine+
'MINIMUM=Minimal'+NewLine+
'(MAX)=(max)'+NewLine+
'(MIN)=(min)'+NewLine+
'DESIRED INCREMENT=Önskad ökning'+NewLine+
'(INCREMENT)=(ökning)'+NewLine+
'LOG BASE=Log. Bas'+NewLine+
'LOGARITHMIC=Logaritmisk'+NewLine+
'MIN. SEPARATION %=Min. Separation %'+NewLine+
'MULTI-LINE=Flera Linjer'+NewLine+
'LABEL ON AXIS=Etiketter på Axeln'+NewLine+
'ROUND FIRST=Avrunda Första'+NewLine+
'MARK=Markering'+NewLine+
'LABELS FORMAT=Etiketts Format'+NewLine+
'EXPONENTIAL=Exponentiell'+NewLine+
'DEFAULT ALIGNMENT=Standard Inställning'+NewLine+
'LEN=Längd'+NewLine+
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
'PRINT PREVIEW=Förhandsgranska'+NewLine+
'MINIMUM PIXELS=Min. punkter'+NewLine+
'ALLOW=Tillåt'+NewLine+
'ANIMATED=Animerad'+NewLine+
'ALLOW SCROLL=Tillåt Bläddring'+NewLine+
'TEEOPENGL EDITOR=Ändra TeeOpenGL'+NewLine+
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
'LOWERED=Nedsänkt'+NewLine+
'RAISED=Upphöjd'+NewLine+
'SYMBOLS=Symboler'+NewLine+
'TEXT STYLE=Text Stil'+NewLine+
'LEGEND STYLE=Beskrivnings Stil'+NewLine+
'VERT. SPACING=Vert. Mellanrum'+NewLine+
'SERIES NAMES=Series Names'+NewLine+
'SERIES VALUES=Series Values'+NewLine+
'LAST VALUES=Last Values'+NewLine+
'PLAIN=Enkel'+NewLine+
'LEFT VALUE=Vänster Värde'+NewLine+
'RIGHT VALUE=Höger Värde'+NewLine+
'LEFT PERCENT=Vänster Procent'+NewLine+
'RIGHT PERCENT=Höger Procent'+NewLine+
'X VALUE=X Värde'+NewLine+
'X AND Y VALUES=X Y Värde'+NewLine+
'X AND VALUE=X och Värde'+NewLine+
'X AND PERCENT=X och Procent'+NewLine+
'CHECK BOXES=Kontroll boxar'+NewLine+
'DIVIDING LINES=Avgränsande Linjer'+NewLine+
'FONT SERIES COLOR=Färg på Typsnitts Serier'+NewLine+
'POSITION OFFSET %=Position Offset %'+NewLine+
'MARGIN=Marginal'+NewLine+
'RESIZE CHART=Storleksändra Diagram'+NewLine+
'CONTINUOUS=Kontinuerlig'+NewLine+
'POINTS PER PAGE=Punkter per Sida'+NewLine+
'SCALE LAST PAGE=Skala Sista sidan'+NewLine+
'CURRENT PAGE LEGEND=Aktuelll sid beskrivning'+NewLine+
'PANEL EDITOR=Panel Redigerare'+NewLine+
'BACKGROUND=Bakgrund'+NewLine+
'BORDERS=Ramar'+NewLine+
'BACK IMAGE=Bakgrundsbild'+NewLine+
'STRETCH=Sträcka'+NewLine+
'TILE=Utjämnad'+NewLine+
'BEVEL INNER=Fasad Innre'+NewLine+
'BEVEL OUTER=Fasad Yttrer'+NewLine+
'MARKS=Märken'+NewLine+
'DATA SOURCE=Data Källa'+NewLine+
'SORT=Sortering'+NewLine+
'CURSOR=Markör'+NewLine+
'SHOW IN LEGEND=Visa i Beskrivning'+NewLine+
'FORMATS=Format'+NewLine+
'VALUES=Värden'+NewLine+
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
'LABEL AND VALUE=Etikett Värde'+NewLine+
'PERCENT TOTAL=Total Procent'+NewLine+
'LABEL AND PERCENT TOTAL=Etikett Total Procent'+NewLine+
'MANUAL=Manuell'+NewLine+
'RANDOM=Slumpvis'+NewLine+
'FUNCTION=Funktion'+NewLine+
'NEW=Ny'+NewLine+
'EDIT=Ändra'+NewLine+
'PERSISTENT=Konstant'+NewLine+
'ADJUST FRAME=Justera Ram'+NewLine+
'SUBTITLE=Undertitel'+NewLine+
'SUBFOOT=Undre Sidfot'+NewLine+
'FOOT=Sidfot'+NewLine+
'VISIBLE WALLS=Synliga Väggar'+NewLine+
'BACK=Bak'+NewLine+
'DIF. LIMIT=Begränsa Skillnad'+NewLine+
'ABOVE=Ovanför'+NewLine+
'WITHIN=Innanför'+NewLine+
'BELOW=Under'+NewLine+
'CONNECTING LINES=Sammanhängande Linjer'+NewLine+
'BROWSE=Sök'+NewLine+
'TILED=Utjämnad'+NewLine+
'INFLATE MARGINS=Öka Marginaler'+NewLine+
'SQUARE=Fyrkant'+NewLine+
'DOWN TRIANGLE=Ner Triangel'+NewLine+
'SMALL DOT=Små Prickar'+NewLine+
'GLOBAL=Global'+NewLine+
'SHAPES=Format'+NewLine+
'BRUSH=Pensel'+NewLine+
'DELAY=Fördröj'+NewLine+
'MSEC.=msek.'+NewLine+
'MOUSE ACTION=Mus händelse'+NewLine+
'MOVE=Flytta'+NewLine+
'CLICK=Klick'+NewLine+
'DRAW LINE=Rita Linje'+NewLine+
'EXPLODE BIGGEST=Exponera Största'+NewLine+
'TOTAL ANGLE=Vinkel Totalt'+NewLine+
'GROUP SLICES=Grupp Bitar'+NewLine+
'BELOW %=Under %'+NewLine+
'BELOW VALUE=under Värde'+NewLine+
'OTHER=Andra'+NewLine+
'PATTERNS=Mönster'+NewLine+
'SIZE %=Storlek %'+NewLine+
'SERIES DATASOURCE TEXT EDITOR=Seriernas Datakälla Text Redigerare'+NewLine+
'FIELDS=Fält'+NewLine+
'NUMBER OF HEADER LINES=Antal Rubriks Linjer'+NewLine+
'SEPARATOR=Avgränsare'+NewLine+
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
'DRAWING MODE=Ritnings Läge'+NewLine+
'WIREFRAME=Transp.Ram'+NewLine+
'DOTFRAME=PrickRam'+NewLine+
'SMOOTH PALETTE=Mjuk Palett'+NewLine+
'SIDE BRUSH=Sid Pensel'+NewLine+
'ALL RIGHTS RESERVED.=Samtliga Rättigheter Förbehålles.'+NewLine+
'VISIT OUR WEB SITE !=Besök vår hemsida !'+NewLine+
'TEECHART WIZARD=TeeChart Guide'+NewLine+
'SELECT A CHART STYLE=Använd Databas?'+NewLine+
'DATABASE CHART=Diagram med Databas'+NewLine+
'NON DATABASE CHART=Diagram utan Databas'+NewLine+
'SELECT A DATABASE TABLE=Välj en Datatabell'+NewLine+
'ALIAS=Alias'+NewLine+
'TABLE=Tabell'+NewLine+
'BORLAND DATABASE ENGINE=Borland Database Engine'+NewLine+
'MICROSOFT ADO=Microsoft ADO'+NewLine+
'SELECT THE DESIRED FIELDS TO CHART=Välj önskade fält för Diagramet'+NewLine+
'SELECT A TEXT LABELS FIELD=Välj ett Etikettsfält'+NewLine+
'CHOOSE THE DESIRED CHART TYPE=Välj önskad Diagramtyp'+NewLine+
'2D=2D'+NewLine+
'CHART PREVIEW=Diagram Förhandsvisning'+NewLine+
'SHOW LEGEND=Visa Beskrivning'+NewLine+
'SHOW MARKS=Visa Märken'+NewLine+
'< BACK=< Bak'+NewLine+
'EXPORT CHART=Exportera Diagram'+NewLine+
'PICTURE=Bild'+NewLine+
'NATIVE=Ursprung'+NewLine+
'KEEP ASPECT RATIO=Behåll proportioner'+NewLine+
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
'SEND=Sänd'+NewLine+
'FUNCTIONS=Funktioner'+NewLine+
'ADX=ADX'+NewLine+
'AVERAGE=Genomsnitt'+NewLine+
'BOLLINGER=Bollinger'+NewLine+
'DIVIDE=Dividera'+NewLine+
'EXP. AVERAGE=Förv. Medel'+NewLine+
'EXP.MOV.AVRG.=Förv. Rör. Medel'+NewLine+
'MACD=MACD'+NewLine+
'MOMENTUM=Rörelsemängd'+NewLine+
'MOMENTUM DIV=Del Rörelsemängd'+NewLine+
'MOVING AVRG.=rörligt Medel'+NewLine+
'MULTIPLY=Multiplicera'+NewLine+
'R.S.I.=R.S.I.'+NewLine+
'ROOT MEAN SQ.=Effektivvärde'+NewLine+
'STD.DEVIATION=Standardavvikelse'+NewLine+
'STOCHASTIC=Stokastisk'+NewLine+
'SUBTRACT=Subtrahera'+NewLine+
'SOURCE SERIES=Käll Serie'+NewLine+
'TEECHART GALLERY=TeeChart Galleri'+NewLine+
'DITHER=Tveka'+NewLine+
'REDUCTION=Reducering'+NewLine+
'COMPRESSION=Kompression'+NewLine+
'LZW=LZW'+NewLine+
'RLE=RLE'+NewLine+
'NEAREST=Närmast'+NewLine+
'FLOYD STEINBERG=Floyd Steinberg'+NewLine+
'STUCKI=Stucki'+NewLine+
'SIERRA=Sierra'+NewLine+
'JAJUNI=JaJuNI'+NewLine+
'STEVE ARCHE=Steve Arche'+NewLine+
'BURKES=Burkes'+NewLine+
'WINDOWS 20=Fönster 20'+NewLine+
'WINDOWS 256=Fönster 256'+NewLine+
'WINDOWS GRAY=Fönster Gray'+NewLine+
'GRAY SCALE=Gråskala'+NewLine+
'NETSCAPE=Netscape'+NewLine+
'QUANTIZE=Kvantisera'+NewLine+
'QUANTIZE 256=Kvantisera 256'+NewLine+
'% QUALITY=% Kvalitet'+NewLine+
'PERFORMANCE=Utförande'+NewLine+
'QUALITY=Kvalitet'+NewLine+
'SPEED=Snabbhet'+NewLine+
'COMPRESSION LEVEL=Komressionsnivå'+NewLine+
'CHART TOOLS GALLERY=Galleri för Diagram Verktyg'+NewLine+
'ANNOTATION=Anteckning'+NewLine+
'AXIS ARROWS=Axel Pilar'+NewLine+
'COLOR BAND=Bild'+NewLine+
'COLOR LINE=Färg Linje'+NewLine+
'DRAG MARKS=Dra Märken'+NewLine+
'MARK TIPS=Närmaste Punkt'+NewLine+
'NEAREST POINT=Närmaste Punkt'+NewLine+
'ROTATE=Rotera'+NewLine+

'BEVEL SIZE=Kant storlek'+NewLine+
'DELETE ROW=Radera rad'+NewLine+
'VOLUME SERIES=Volym serier'+NewLine+
'SINGLE=Enstaka'+NewLine+
'REMOVE CUSTOM COLORS=Radera valfria färger'+NewLine+
'USE PALETTE MINIMUM=Använd minimal palett'+NewLine+
'AXIS MAXIMUM=Axel max'+NewLine+
'AXIS CENTER=Axel centrum'+NewLine+
'AXIS MINIMUM=Axel min'+NewLine+
'DAILY (NONE)=Daglig (ingen)'+NewLine+
'WEEKLY=Veckovis'+NewLine+
'MONTHLY=Månatlig'+NewLine+
'BI-MONTHLY=Varannan månad'+NewLine+
'QUARTERLY=Kvartalsvis'+NewLine+
'YEARLY=Årlig'+NewLine+
'DATETIME PERIOD=Datum/tid period'+NewLine+
'CASE SENSITIVE=Skilljer på versaler och gemener'+NewLine+
'DRAG STYLE=Dra stil'+NewLine+
'SQUARED=Fyrkant'+NewLine+
'GRID 3D SERIES=Serie i 3D rutnät'+NewLine+
'DARK BORDER=Mörk kant'+NewLine+
'PIE SERIES=Tårt serie'+NewLine+
'FOCUS=Fokus'+NewLine+
'EXPLODE=Sprängskiss'+NewLine+
'FACTOR=Faktor'+NewLine+
'CHART FROM TEMPLATE (*.TEE FILE)=Diagram från mall (*.tee fil)'+NewLine+
'OPEN TEECHART TEMPLATE FILE FROM=Öppna TeeChart mall från'+NewLine+
'BINARY=Binär'+NewLine+
'VOLUME OSCILLATOR=Volym oscillator'+NewLine+
'PIE SLICES=Tårtbitar'+NewLine+
'ARROW WIDTH=Pil bredd'+NewLine+
'ARROW HEIGHT=Pil Höjd'+NewLine+
'DEFAULT COLOR=Standard färg'+NewLine+
'PERIOD=Period'+NewLine+
'SHADOW EDITOR=Skugg Redigerare'+NewLine+
'CALLOUT=Värde Info'+NewLine+
'TEXT ALIGNMENT=Text Placering'+NewLine+
'DISTANCE=Distans'+NewLine+
'ARROW HEAD=Pilhuvud'+NewLine+
'POINTER=Visare'+NewLine+
'AVAILABLE LANGUAGES=Tillgängliga Språk'+NewLine+
'CHOOSE A LANGUAGE=Välj Språk'+NewLine+
'CALCULATE USING=Beräkna med'+NewLine+
'EVERY NUMBER OF POINTS=Varje Antal Punkter'+NewLine+
'EVERY RANGE=Varje Grupp'+NewLine+
'INCLUDE NULL VALUES=Inkludera Blanka Värden'+NewLine+
'DATE=Datum'+NewLine+
'ENTER DATE=Skriv Datum'+NewLine+
'ENTER TIME=Skriv Tid'+NewLine+
'DEVIATION=Avvikelser'+NewLine+
'UPPER=Övre'+NewLine+
'LOWER=Nedre'+NewLine+
'NOTHING=Ingenting'+NewLine+
'LEFT TRIANGLE=Vänster Triangel'+NewLine+
'RIGHT TRIANGLE=Höger Triangel'+NewLine+
'SHOW PREVIOUS BUTTON=Visa Föregående Knapp'+NewLine+
'SHOW NEXT BUTTON=Visa Nästa Knapp'+NewLine+
'CONSTANT=Konstant'+NewLine+
'SHOW LABELS=Visa Etikett'+NewLine+
'SHOW COLORS=Visa Färger'+NewLine+
'XYZ SERIES=XYZ Serier'+NewLine+
'SHOW X VALUES=Visa X Värden'+NewLine+
'ACCUMULATE=Ackumulera'+NewLine+
'STEP=Steg'+NewLine+
'DRAG REPAINT=Dra Uppdatering'+NewLine+
'NO LIMIT DRAG=Ingen Begränsning vid Dra'+NewLine+
'SMOOTH=Mjuk'+NewLine+
'INTERPOLATE=Inflika'+NewLine+
'START X=Start X'+NewLine+
'NUM. POINTS=Ant. Punkter'+NewLine+
'COLOR EACH LINE=Färglägg Varje Linje'+NewLine+
'SORT BY=Sortera med'+NewLine+
'(NONE)=(Ingen)'+NewLine+
'CALCULATION=Beräkning'+NewLine+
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
'NUMBER OF SAMPLE VALUES=Antal Test Värden'+NewLine+
'RESIZE PIXELS TOLERANCE=Ändra Pixeltolerans'+NewLine+
'FULL REPAINT=Full Uppdatering'+NewLine+
'END POINT=Slut Punkt'+NewLine+
'BAND 1=Band 1'+NewLine+
'BAND 2=Band 2'+NewLine+
'TRANSPOSE NOW=Förflytta Nu'+NewLine+
'PERIOD 1=Period 1'+NewLine+
'PERIOD 2=Period 2'+NewLine+
'PERIOD 3=Period 3'+NewLine+
'HISTOGRAM=Stapeldiagram'+NewLine+
'EXP. LINE=Uppskattad Linje'+NewLine+
'WEIGHTED=Avvägd'+NewLine+
'WEIGHTED BY INDEX=Avvägd genom Index'+NewLine+
'BOX SIZE=Ram storlek'+NewLine+
'REVERSAL AMOUNT=Omvänd Summa'+NewLine+
'PERCENTAGE=Procentuellt'+NewLine+
'COMPLETE R.M.S.=Komplett Effektivvärde'+NewLine+
'BUTTON=Knapp'+NewLine+
'START AT MIN. VALUE=Starta på Minsta Värdet'+NewLine+
'EXECUTE !=Kör !'+NewLine+
'IMAG. SYMBOL=Bild Symbol'+NewLine+
'SELF STACK=En Stapel'+NewLine+
'SIDE LINES=Sido Linjer'+NewLine+
'EXPORT DIALOG=Export Dialog'+NewLine+
'POINT COLORS=Punkt Färger'+NewLine+
'OUTLINE GRADIENT=Kontur Lutning'+NewLine+
'RADIAL=Radial'+NewLine+
'BALANCE=Balans'+NewLine+
'RADIAL OFFSET=Radial Offset'+NewLine+
'COVER=Täcka'+NewLine+
'VALUE SOURCE=Värde Källa'+NewLine+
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
