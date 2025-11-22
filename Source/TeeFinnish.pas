unit TeeFinnish;
{$I TeeDefs.inc}

interface

uses
  Classes,
  {$IFDEF FMX}
  FMXTee.ProConstants
  {$ELSE}
  TeeProCo
  {$ENDIF};

Var TeeFinnishLanguage:TLanguageStrings=nil;

Procedure TeeSetFinnish;
Procedure TeeCreateFinnish;

implementation

uses
  SysUtils,
  {$IFDEF FMX}
  FMXTee.Constants, FMXTee.Languages.Translate
  {$ELSE}
  TeeConst, TeeTranslate
  {$ENDIF};

Procedure TeeFinnishConstants;
begin
  { TeeConst }
  TeeMsg_Copyright          :='© 1995-2021 by Steema Software';

  TeeMsg_Test               :='Testaus...';
  TeeMsg_LegendFirstValue   :='Ensimmдisen muuttujan arvon tulee olla > 0';
  TeeMsg_LegendColorWidth   :='Muuttujan vдrin leveyden tulee olla > 0%';
  TeeMsg_SeriesSetDataSource:='Ei rinnakkaiskaaviota alkutietoja varten';
  TeeMsg_SeriesInvDataSource:='Alkutietoja ei ole valittu: %s';
  TeeMsg_AxisLogDateTime    :='Pдivдys-aika-akeli ei voi olla logaritminen';
  TeeMsg_AxisLogNotPositive :='Logaritmisen akselin minimi ja maksimiarvojen tulee olla >= 0';
  TeeMsg_AxisLabelSep       :='Nimiцn erottimen % tulee olla suurempi kuin 0';
  TeeMsg_AxisIncrementNeg   :='Akselin askeleen tulee olla >= 0';
  TeeMsg_AxisMinMax         :='Akselin minimiarvon tulee olla <= maksimiarvo';
  TeeMsg_AxisMaxMin         :='Akselin maksimiarvon tulee olla >= minimiarvo';
  TeeMsg_AxisLogBase        :='Logaritmisen akselin kannan tulee olla >= 2';
  TeeMsg_MaxPointsPerPage   :='Maksimipistemддrдn sivulla tulee olla >= 0';
  TeeMsg_CircularSeries     :='Sarja ei saa viitata itseensд';

  TeeMsg_DefaultPercentOf   :='% %sta';
  TeeMsg_DefaultPercentOf2  :='%s'+NewLine+'%sta';
  TeeMsg_DefPercentFormat   :='##0.## %';
  TeeMsg_DefValueFormat     :='#,##0.###';
  TeeMsg_DefLogValueFormat  :='#.0 "x10" E+0';
  TeeMsg_AxisTitle          :='Akselin otsikko';
  TeeMsg_AxisLabels         :='Akselin nimiцt';
  TeeMsg_RefreshInterval    :='Virkistysvдlin tulee olla vдlillд 0 - 60';
  TeeMsg_SeriesParentNoSelf :='Sarjat.Rinnakkaiskaavio ei ole minд itse!';
  TeeMsg_GalleryLine        :='Viiva';
  TeeMsg_GalleryPoint       :='Piste';
  TeeMsg_GalleryArea        :='Pinta-ala';
  TeeMsg_GalleryBar         :='Pylvдs';
  TeeMsg_GalleryHorizBar    :='Vaakapylvдs';
  TeeMsg_Stack              :='Pino';
  TeeMsg_GalleryPie         :='Piirakka';
  TeeMsg_GalleryCircled     :='Ympyrцity';
  TeeMsg_GalleryFastLine    :='Pikaviiva';
  TeeMsg_GalleryHorizLine   :='Vaakaviiva';

  TeeMsg_PieSample1         :='Autot';
  TeeMsg_PieSample2         :='Puhelimet';
  TeeMsg_PieSample3         :='Pцydдt';
  TeeMsg_PieSample4         :='Monitorit';
  TeeMsg_PieSample5         :='Lamput';
  TeeMsg_PieSample6         :='Nдppдimistцt';
  TeeMsg_PieSample7         :='Pyцrдt';
  TeeMsg_PieSample8         :='Tuolit';

  TeeMsg_GalleryLogoFont    :='Courier New';
  TeeMsg_Editing            :='Editoi %s';

  TeeMsg_GalleryStandard    :='Standardi';
  TeeMsg_GalleryExtended    :='Laajennettu';
  TeeMsg_GalleryFunctions   :='Functiot';

  TeeMsg_EditChart          :='E&ditoi kaaviota...';
  TeeMsg_PrintPreview       :='&Esikatselu...';
  TeeMsg_ExportChart        :='&Vie kaavio...';
  TeeMsg_CustomAxes         :='Muokkaa akselia...';

  TeeMsg_InvalidEditorClass :='%s: Epдkelpo editoriluokka: %s';
  TeeMsg_MissingEditorClass :='%s:llд ei ole editorin viestiд';

  TeeMsg_GalleryArrow       :='Nuoli';

  TeeMsg_ExpFinish          :='&Loppu';
  TeeMsg_ExpNext            :='&Seuraava >';

  TeeMsg_GalleryGantt       :='Gantt';

  TeeMsg_GanttSample1       :='Muokkaus';
  TeeMsg_GanttSample2       :='Prototypin teko';
  TeeMsg_GanttSample3       :='Kehittдminen';
  TeeMsg_GanttSample4       :='Myynti';
  TeeMsg_GanttSample5       :='Markkinointi';
  TeeMsg_GanttSample6       :='Testaus';
  TeeMsg_GanttSample7       :='Valmistus';
  TeeMsg_GanttSample8       :='Virheiden etsintд';
  TeeMsg_GanttSample9       :='Uusi versio';
  TeeMsg_GanttSample10      :='Pankkitoiminta';

  TeeMsg_ChangeSeriesTitle  :='Muuta sarjan otsikkoa';
  TeeMsg_NewSeriesTitle     :='Uusi sarjan otsikko:';
  TeeMsg_DateTime           :='Pvm/aika';
  TeeMsg_TopAxis            :='Ylдakseli';
  TeeMsg_BottomAxis         :='Ala-akseli';
  TeeMsg_LeftAxis           :='Vasen akseli';
  TeeMsg_RightAxis          :='Oikea akseli';

  TeeMsg_SureToDelete       :='Poistatko %n?';
  TeeMsg_DateTimeFormat     :='Pvm/aika-for&maatti:';
  TeeMsg_Default            :='Oletus';
  TeeMsg_ValuesFormat       :='Arvojen for&maatti:';
  TeeMsg_Maximum            :='Maksimi';
  TeeMsg_Minimum            :='Minimi';
  TeeMsg_DesiredIncrement   :='Haluttu %s askellisдys';

  TeeMsg_IncorrectMaxMinValue:='Vддrд arvo. Syy: %s';
  TeeMsg_EnterDateTime      :='Anna [pдivien lukumддrд] '+TeeMsg_HHNNSS;

  TeeMsg_SureToApply        :='Kдytдtkц muutoksia?';
  TeeMsg_SelectedSeries     :='(Valittu sarja)';
  TeeMsg_RefreshData        :='&Pдivitд Data';

  TeeMsg_DefaultFontSize    :={$IFDEF LINUX}'10'{$ELSE}'8'{$ENDIF};
  TeeMsg_DefaultEditorSize  :='414';
  TeeMsg_FunctionAdd        :='Lisдд';
  TeeMsg_FunctionSubtract   :='Vдhennд';
  TeeMsg_FunctionMultiply   :='Kerro';
  TeeMsg_FunctionDivide     :='Jaa';
  TeeMsg_FunctionHigh       :='Ylдarvo';
  TeeMsg_FunctionLow        :='Ala-arvo';
  TeeMsg_FunctionAverage    :='Keskiarvo';

  TeeMsg_GalleryShape       :='Muoto';
  TeeMsg_GalleryBubble      :='Kupla';
  TeeMsg_FunctionNone       :='Kopioi';
//  TeeMsg_AxisDlgValue       :='Arvo:';

  TeeMsg_None               :='(ei mitддn)';

  TeeMsg_PrivateDeclarations:='{ Henkilцkohtaiset esittelyt }';
  TeeMsg_PublicDeclarations :='{ Julkiset esittelyt }';
  TeeMsg_DefaultFontName    :=TeeMsg_DefaultEngFontName;

  TeeMsg_CheckPointerSize   :='Osoittimen koon tulee olla nollaa suurempi';
  TeeMsg_About              :='TeeChart''ista...';

  tcAdditional              :='Lisд';
  tcDControls               :='Datan ohjaimet';
  tcQReport                 :='QRaportti';

  TeeMsg_DataSet            :='Dataset';
  TeeMsg_AskDataSet         :='&Dataset:';

  TeeMsg_SingleRecord       :='Yksittдinen tietue';
  TeeMsg_AskDataSource      :='&Datan alkuperд:';

  TeeMsg_Summary            :='Yhteenveto';

  TeeMsg_FunctionPeriod     :='Funktion ajanjakson tulee olla >= 0';

  TeeMsg_WizardTab          :='Liikeala';
  TeeMsg_TeeChartWizard     :='TeeChart apuri';

  TeeMsg_ClearImage         :='Tyhjennд';
  TeeMsg_BrowseImage        :='Selaa...';

  TeeMsg_WizardSureToClose  :='Oletko varma ettд haluat sulkea TeeChart apurin?';
  TeeMsg_FieldNotFound      :='Kenttдд %s ei ole';

  TeeMsg_DepthAxis          :='Syvyysakseli';
  TeeMsg_PieOther           :='Muu';
  TeeMsg_ShapeGallery1      :='abc';
  TeeMsg_ShapeGallery2      :='123';
  TeeMsg_ValuesX            :='X';
  TeeMsg_ValuesY            :='Y';
  TeeMsg_ValuesPie          :='Piirakka';
  TeeMsg_ValuesBar          :='Pylvдs';
  TeeMsg_ValuesAngle        :='Kulma';
  TeeMsg_ValuesGanttStart   :='Alku';
  TeeMsg_ValuesGanttEnd     :='Loppu';
  TeeMsg_ValuesGanttNextTask:='Seuraava tehtдvд';
  TeeMsg_ValuesBubbleRadius :='Sдde';
  TeeMsg_ValuesArrowEndX    :='Loppu X';
  TeeMsg_ValuesArrowEndY    :='Loppu Y';
  TeeMsg_Legend             :='Selite';
  TeeMsg_Title              :='Otsikko';
  TeeMsg_Foot               :='Alatunniste';
  TeeMsg_Period             :='Jakso';
  TeeMsg_PeriodRange        :='Jaksoalue';
  TeeMsg_CalcPeriod         :='Laske %s jokainen:';
  TeeMsg_SmallDotsPen       :='Pienet tдplдt';

  TeeMsg_InvalidTeeFile     :='Epдkelpo kaavio *.'+TeeMsg_TeeExtension+' tiedostossa';
  TeeMsg_WrongTeeFileFormat :='Vддrд *.'+TeeMsg_TeeExtension+' tiedostomuoto';
  TeeMsg_EmptyTeeFile       :='Tyhjд *.'+TeeMsg_TeeExtension+' tiedosto';

  TeeMsg_ChartAxesCategoryName   := 'Kaavion akselit';
  TeeMsg_ChartAxesCategoryDesc   := 'Kaavion akselin ominaisuudet ja tapahtumat';
  TeeMsg_ChartWallsCategoryName  := 'Kaavion seinдt';
  TeeMsg_ChartWallsCategoryDesc  := 'Kaavion seinien ominaisuudet ja tapahtumat';
  TeeMsg_ChartTitlesCategoryName := 'Kaavion otsikot';
  TeeMsg_ChartTitlesCategoryDesc := 'Kaavion otsikkojen ominaisuudet ja tapahtumat';
  TeeMsg_Chart3DCategoryName     := '3D-kaavio';
  TeeMsg_Chart3DCategoryDesc     := '3D-kaavion ominaisuudet ja tapahtumat';

  TeeMsg_CustomAxesEditor       :='Muokkaa ';
  TeeMsg_Series                 :='Sarjaa';
  TeeMsg_SeriesList             :='Sarjaa...';

  TeeMsg_PageOfPages            :='Sivu %d of %d';
  TeeMsg_FileSize               :='%d tavua';

  TeeMsg_First  :='Ensimmдinen';
  TeeMsg_Prior  :='Edellinen';
  TeeMsg_Next   :='Seuraava';
  TeeMsg_Last   :='Viimeinen';
  TeeMsg_Insert :='Lisдд';
  TeeMsg_Delete :='Poista';
  TeeMsg_Edit   :='Muokkaa';
  TeeMsg_Post   :='Merkitse';
  TeeMsg_Cancel :='Peruuta';

  TeeMsg_All    :='(kaikki)';
  TeeMsg_Index  :='Indeksi';
  TeeMsg_Text   :='Teksti';

  TeeMsg_AsBMP        :='&Bittikarttana';
  TeeMsg_BMPFilter    :='Bittikartat (*.bmp)|*.bmp';
  TeeMsg_AsEMF        :='&Metatiedosto';
  TeeMsg_EMFFilter    :='Laajennetut metatiedostot (*.emf)|*.emf|Metatiedostot (*.wmf)|*.wmf';
  TeeMsg_ExportPanelNotSet := 'Taulun arvoa ei ole asetettu vientimuotoon';

  TeeMsg_Normal    :='Normaali';
  TeeMsg_NoBorder  :='Ei kehystд';
  TeeMsg_Dotted    :='Pisteviiva';
  TeeMsg_Colors    :='Vдrit';
  TeeMsg_Filled    :='Tдytetty';
  TeeMsg_Marks     :='Merkit';
  TeeMsg_Stairs    :='Portaat';
  TeeMsg_Points    :='Pisteet';
  TeeMsg_Height    :='Korkeus';
  TeeMsg_Hollow    :='Ontto';
  TeeMsg_Point2D   :='2D piste';
  TeeMsg_Triangle  :='Kolmio';
  TeeMsg_Star      :='Tдhti';
  TeeMsg_Circle    :='Ympyrд';
  TeeMsg_DownTri   :='Kolmio kдrjellд';
  TeeMsg_Cross     :='Risti';
  TeeMsg_Diamond   :='Timantti';
  TeeMsg_NoLines   :='Ei viivoja';
  TeeMsg_Stack100  :='Pino 100%';
  TeeMsg_Pyramid   :='Pyramidi';
  TeeMsg_Ellipse   :='Ellipsi';
  TeeMsg_InvPyramid:='Kддnt. pyramidi';
  TeeMsg_Sides     :='Reunat';
  TeeMsg_SideAll   :='Reunat joka puolelle';
  TeeMsg_Patterns  :='Kuviot';
  TeeMsg_Exploded  :='Levitetty';
  TeeMsg_Shadow    :='Varjo';
  TeeMsg_SemiPie   :='Piirakan puolikas';
  TeeMsg_Rectangle :='Suorakulmio';
  TeeMsg_VertLine  :='Pystyviiva';
  TeeMsg_HorizLine :='Vaakaviiva';
  TeeMsg_Line      :='Viiva';
  TeeMsg_Cube      :='Kuutio';
  TeeMsg_DiagCross :='Vinoristi';

  TeeMsg_CanNotFindTempPath    :='Temp-hakemistoa ei lцydy';
  TeeMsg_CanNotCreateTempChart :='Ei voi luoda Temp-tiedostoa';
  TeeMsg_CanNotEmailChart      :='Ei voi lдhettдд TeeChart''ia sдhkцpostissa. Mapi Virhe: %d';

  TeeMsg_SeriesDelete :='Sarjan poisto: Indexin %d arvo rajojen (0 to %d)ulkopuolella.';

  TeeMsg_AsJPEG        :='&JPEG:inд';
  TeeMsg_JPEGFilter    :='JPEG-tiedostot (*.jpg)|*.jpg';
  TeeMsg_AsGIF         :='&GIF:inд';
  TeeMsg_GIFFilter     :='GIF-tiedostot (*.gif)|*.gif';
  TeeMsg_AsPNG         :='&PNG:nд';
  TeeMsg_PNGFilter     :='PNG-tiedostot (*.png)|*.png';
  TeeMsg_AsPCX         :='PC&X:nд';
  TeeMsg_PCXFilter     :='PCX tiedostot (*.pcx)|*.pcx';
  TeeMsg_AsVML         :='&VML:nд (HTM)';
  TeeMsg_VMLFilter     :='VML-tiedostot (*.htm)|*.htm';

  TeeMsg_AskLanguage  :='&Kieli...';

  TeeMsg_Gradient     :='Gradientti';
  TeeMsg_WantToSave   :='Haluatko tallentaa %s?';
  TeeMsg_NativeFilter :='TeeChart-tiedostot';

  TeeMsg_Property     :='Ominaisuus';
  TeeMsg_Value        :='Arvo';
  TeeMsg_Yes          :='Kyllд';
  TeeMsg_No           :='Ei';
  TeeMsg_Image        :='(kuva)';

  { TeeProCo }
  TeeMsg_GalleryPolar       :='Polaarinen';
  TeeMsg_GalleryCandle      :='Kynttilд';
  TeeMsg_GalleryVolume      :='Tilavuus';
  TeeMsg_GallerySurface     :='Pinta';
  TeeMsg_GalleryContour     :='Ддriviiva';
  TeeMsg_GalleryBezier      :='Bezier';
  TeeMsg_GalleryPoint3D     :='3D piste';
  TeeMsg_GalleryRadar       :='Tutka';
  TeeMsg_GalleryDonut       :='Donut';
  TeeMsg_GalleryCursor      :='Kursori';
  TeeMsg_GalleryBar3D       :='3D pylvдs';
  TeeMsg_GalleryBigCandle   :='Suuri kynttilд';
  TeeMsg_GalleryLinePoint   :='Viiva piste';
  TeeMsg_GalleryHistogram   :='Histogrammi';
  TeeMsg_GalleryWaterFall   :='Vesiputous';
  TeeMsg_GalleryWindRose    :='Tuuliruusu';
  TeeMsg_GalleryClock       :='Kello';
  TeeMsg_GalleryColorGrid   :='VдriGrid';
  TeeMsg_GalleryBoxPlot     :='BoxPlot';
  TeeMsg_GalleryHorizBoxPlot:='Horiz.BoxPlot';
  TeeMsg_GalleryBarJoin     :='Bar Join';
  TeeMsg_GallerySmith       :='Smith';
  TeeMsg_GalleryPyramid     :='Pyramidi';
  TeeMsg_GalleryMap         :='Kartta';

  TeeMsg_PolyDegreeRange    :='Polynomin asteen tulee olla vдlillд 1 - 20';
  TeeMsg_AnswerVectorIndex   :='Vastausvektorin indeksin tulee olla vдlillд 1 - %d';
  TeeMsg_FittingError        :='Ei voi jatkaa korjausta';
  TeeMsg_PeriodRange         :='Jakson tulee olla >= 0';
  TeeMsg_ExpAverageWeight    :='ExpAverage-arvon tulee olla vдlillд 0 - 1';
  TeeMsg_GalleryErrorBar     :='Virhepylvдs';
  TeeMsg_GalleryError        :='Virhe';
  TeeMsg_GalleryHighLow      :='Suuri-Pieni';
  TeeMsg_FunctionMomentum    :='Momentum';
  TeeMsg_FunctionMomentumDiv :='Momentum jako';
  TeeMsg_FunctionExpAverage  :='Exp. keskiarvo';
  TeeMsg_FunctionMovingAverage:='Liukuva keskiarvo';
  TeeMsg_FunctionExpMovAve   :='Exp.liuk.keskia.';
  TeeMsg_FunctionRSI         :='R.S.I.';
  TeeMsg_FunctionCurveFitting:='Kдyrдn sovitus';
  TeeMsg_FunctionTrend       :='Trendi';
  TeeMsg_FunctionExpTrend    :='Exp.trendi';
  TeeMsg_FunctionLogTrend    :='Log.trendi';
  TeeMsg_FunctionCumulative  :='Kertymд';
  TeeMsg_FunctionStdDeviation:='Std.poikkeama';
  TeeMsg_FunctionBollinger   :='Bollinger';
  TeeMsg_FunctionRMS         :='Root Mean Sq.';
  TeeMsg_FunctionMACD        :='MACD';
  TeeMsg_FunctionStochastic  :='Stokastinen';
  TeeMsg_FunctionADX         :='ADX';

  TeeMsg_FunctionCount       :='Lasku';
  TeeMsg_LoadChart           :='Avaa TeeChart...';
  TeeMsg_SaveChart           :='Tallenna TeeChart...';
  TeeMsg_TeeFiles            :='TeeChart Pro-tiedostot';

  TeeMsg_GallerySamples      :='Muut';
  TeeMsg_GalleryStats        :='Statistiikka';

  TeeMsg_CannotFindEditor    :='Sarjaeditori-ikkunaa: %s ei lцydy';


  TeeMsg_CannotLoadChartFromURL:='Virhekoodi: %d kaaviota ladatessa URLstд: %s';
  TeeMsg_CannotLoadSeriesDataFromURL:='Virhekoodi: %d sarjan dataa ladatessa URLstд: %s';

  TeeMsg_ValuesDate          :='Pдivдys';
  TeeMsg_ValuesOpen          :='Avaa';
  TeeMsg_ValuesHigh          :='Korkea';
  TeeMsg_ValuesLow           :='Matala';
  TeeMsg_ValuesClose         :='Sulje';
  TeeMsg_ValuesOffset        :='Offset';
  TeeMsg_ValuesStdError      :='StdVirhe';

  TeeMsg_Grid3D              :='3D hila';

  TeeMsg_LowBezierPoints     :='Bezier-pisteiden mддrдn tulee olla > 1';

  { TeeCommander component... }

  TeeCommanMsg_Normal   :='Normaali';
  TeeCommanMsg_Edit     :='Editointi';
  TeeCommanMsg_Print    :='Tulosta';
  TeeCommanMsg_Copy     :='Kopioi';
  TeeCommanMsg_Save     :='Tallenna';
  TeeCommanMsg_3D       :='3D';

  TeeCommanMsg_Rotating :='Pyцritys: %d° Nousu: %d°';
  TeeCommanMsg_Rotate   :='Pyцritд';

  TeeCommanMsg_Moving   :='Vaakasuuntainen.Offset: %d Pystysuuntainen.Offset: %d';
  TeeCommanMsg_Move     :='Siirrд';

  TeeCommanMsg_Zooming  :='Zoomaa: %d %%';
  TeeCommanMsg_Zoom     :='Zoomaa';

  TeeCommanMsg_Depthing :='3D: %d %%';
  TeeCommanMsg_Depth    :='Syvyys';

  TeeCommanMsg_Chart    :='Kaavio';
  TeeCommanMsg_Panel    :='Taulu';

  TeeCommanMsg_RotateLabel:='Vedд %s pyцrittддksesi';
  TeeCommanMsg_MoveLabel  :='Vedд %s liikuttaaksesi';
  TeeCommanMsg_ZoomLabel  :='Vedд %s zoomataksesi';
  TeeCommanMsg_DepthLabel :='Vedд %s muuttaaksesi 3D kokoa';

  TeeCommanMsg_NormalLabel:='Vedд vasemmalla painikkeella zoomataksesi, oikealla vierittддksesi';
  TeeCommanMsg_NormalPieLabel:='Vedд piirakan viipaletta irroittaaksesisen';

  TeeCommanMsg_PieExploding :='Viipale: %d irrotettu: %d %%';

  TeeMsg_TriSurfaceLess        :='Pisteiden mддrдn tulee olla >= 4';
  TeeMsg_TriSurfaceAllColinear :='Kaikki datapisteet kolineaarisia';
  TeeMsg_TriSurfaceSimilar     :='Samanlaiset pisteet - ei voi suorittaa';
  TeeMsg_GalleryTriSurface     :='Kolmiopinta';

  TeeMsg_AllSeries :='Kaikki sarjat';
  TeeMsg_Edit      :='Editoi';

  TeeMsg_GalleryFinancial    :='Finanssinen';

  TeeMsg_CursorTool    :='Kursori';
  TeeMsg_DragMarksTool :='Vedд merkit';
  TeeMsg_AxisArrowTool :='Akselinuolet';
  TeeMsg_DrawLineTool  :='Piirrд viiva';
  TeeMsg_NearestTool   :='Lдhin piste';
  TeeMsg_ColorBandTool :='Vдrinauha';
  TeeMsg_ColorLineTool :='Color Line';
  TeeMsg_RotateTool    :='Pyцritд';
  TeeMsg_ImageTool     :='Kuva';
  TeeMsg_MarksTipTool  :='Merkkivihjeet';
  TeeMsg_AnnotationTool:='Selitys';

  TeeMsg_CantDeleteAncestor  :='Ei voi poistaa lдhdettддn';

  TeeMsg_Load             :='Lataa...';
//  TeeMsg_WinInet          :='(WinInet.dll to access TeeChart)';
  TeeMsg_NoSeriesSelected :='Sarjaa ei valittu';

  { TeeChart Actions }
  TeeMsg_CategoryChartActions  :='Kaavio';
  TeeMsg_CategorySeriesActions :='Kaavion sarja';

  TeeMsg_Action3D               := '&3D';
  TeeMsg_Action3DHint           := 'Vaihda 2D / 3D';
  TeeMsg_ActionSeriesActive     := '&Aktiivinen';
  TeeMsg_ActionSeriesActiveHint := 'Nдytд / piilota sarja';
  TeeMsg_ActionEditHint         := 'Editoi kaaviota';
  TeeMsg_ActionEdit             := '&Editoi...';
  TeeMsg_ActionCopyHint         := 'Kopioi leikepцydдlle';
  TeeMsg_ActionCopy             := '&Kopioi';
  TeeMsg_ActionPrintHint        := 'Tulosta esikatselukaavio';
  TeeMsg_ActionPrint            := '&Tulostaa...';
  TeeMsg_ActionAxesHint         := 'Nдytд / piilota akselit';
  TeeMsg_ActionAxes             := '&Akselit';
  TeeMsg_ActionGridsHint        := 'Nдytд / piilota ruudukko';
  TeeMsg_ActionGrids            := '&Ruudukko';
  TeeMsg_ActionLegendHint       := 'Nдytд / piilota selite';
  TeeMsg_ActionLegend           := '&Selite';
  TeeMsg_ActionSeriesEditHint   := 'Editoi sarjaa';
  TeeMsg_ActionSeriesMarksHint  := 'Nдytд / piilota sarjan merkit';
  TeeMsg_ActionSeriesMarks      := '&Merkit';
  TeeMsg_ActionSaveHint         := 'Tallenna kaavio';
  TeeMsg_ActionSave             := '&Tallentaa...';

  TeeMsg_CandleBar              := 'Pylvдs';
  TeeMsg_CandleNoOpen           := 'Ei auki';
  TeeMsg_CandleNoClose          := 'Ei suljettu';
  TeeMsg_NoHigh                 := 'Ei ylдarvoa';
  TeeMsg_NoLow                  := 'Ei ala-arvoa';
  TeeMsg_ColorRange             := 'Vдrialue';
  TeeMsg_WireFrame              := 'Lankamalli';
  TeeMsg_DotFrame               := 'Pistemalli';
  TeeMsg_Positions              := 'Paikat';
  TeeMsg_NoGrid                 := 'Ei ruudukkoa';
  TeeMsg_NoPoint                := 'Ei pistettд';
  TeeMsg_NoLine                 := 'Ei viivaa';
  TeeMsg_Labels                 := 'Nimiцt';
  TeeMsg_NoCircle               := 'Ei ympyrдд';
  TeeMsg_Lines                  := 'Viivat';
  TeeMsg_Border                 := 'Raja';

  TeeMsg_SmithResistance      := 'Vastus';
  TeeMsg_SmithReactance       := 'Reaktanssi';

  TeeMsg_Column               := 'Sarake';

  TeeMsg_Separator            := 'Erotin';
  TeeMsg_FunnelSegment        := 'Segmentti ';
  TeeMsg_FunnelSeries         := 'Suppilo';
  TeeMsg_FunnelPercent        := '0.00 %';
  TeeMsg_FunnelExceed         := 'Ylittдд osuuden';
  TeeMsg_FunnelWithin         := ' osuuden sisдllд';
  TeeMsg_FunnelBelow          := ' tai enemmдn alle osuuden';
  TeeMsg_CalendarSeries       := 'Kalenteri';
  TeeMsg_DeltaPointSeries     := 'Deltapiste';
  TeeMsg_ImagePointSeries     := 'Kuvapiste';
  TeeMsg_ImageBarSeries       := 'Kuvapylvдs';
  TeeMsg_SeriesTextFieldZero  := 'Sarjan teksti: Kenttдindeksin tulee olla nollaa suurempi.';

  TeeMsg_Origin               := 'Alkuperд';
  TeeMsg_Transparency         := 'Lдpinдkyvyys';
  TeeMsg_Box                  := 'Laatikko';
  TeeMsg_ExtrOut              := 'ExtrOut';
  TeeMsg_MildOut              := 'MildOut';
  TeeMsg_PageNumber           := 'Sivunumero';
  TeeMsg_TextFile             := 'Tekstitiedosto';

  TeeMsg_DragPoint            := 'Vedд piste';
  TeeMsg_OpportunityValues    := 'OpportunityValues';
  TeeMsg_QuoteValues          := 'QuoteValues';
end;

Procedure TeeCreateFinnish;
begin
  if not Assigned(TeeFinnishLanguage) then
  begin
    TeeFinnishLanguage:=TLanguageStrings.Create;
    TeeFinnishLanguage.Text:=

'LABELS=Tunnisteet'+NewLine+
'DATASET=Tiedostos'+NewLine+
'ALL RIGHTS RESERVED.=Kaikki oikeudet pidдtetддn.'+NewLine+
'APPLY=Kдytд'+NewLine+
'CLOSE=Sulje'+NewLine+
'OK=OK'+NewLine+
'OPTIONS=Vaihtoehdot'+NewLine+
'FORMAT=Muoto'+NewLine+
'TEXT=Teksti'+NewLine+
'GRADIENT=Gradientti'+NewLine+
'SHADOW=Varjo'+NewLine+
'POSITION=Paikka'+NewLine+
'LEFT=Vasen'+NewLine+
'TOP=Ylд'+NewLine+
'CUSTOM=Rддtдlцi.'+NewLine+
'PEN=Kynд'+NewLine+
'PATTERN=Kuvio'+NewLine+
'SIZE=Koko'+NewLine+
'BEVEL=Vino'+NewLine+
'INVERTED=Kддnteinen'+NewLine+
'INVERTED SCROLL=Kддnteinen vieritys'+NewLine+
'BORDER=Reuna'+NewLine+
'ORIGIN=Alkuperд'+NewLine+
'USE ORIGIN=Kдytд alkuperдistд'+NewLine+
'AREA LINES=Pintaviivat'+NewLine+
'AREA=Pinta'+NewLine+
'COLOR=Vдri'+NewLine+
'SERIES=Sarjat'+NewLine+
'SUM=Summa'+NewLine+
'DAY=Pдivд'+NewLine+
'QUARTER=Neljдnnes'+NewLine+
'(MAX)=(maks)'+NewLine+
'(MIN)=(min)'+NewLine+
'VISIBLE=Nдkyvд'+NewLine+
'CURSOR=kursori'+NewLine+
'GLOBAL=Yleis'+NewLine+
'X=X'+NewLine+
'Y=Y'+NewLine+
'Z=Z'+NewLine+
'3D=3D'+NewLine+
'HORIZ. LINE=Vaakaviiva'+NewLine+
'LABEL AND PERCENT=Nimiц ja prosentti'+NewLine+
'LABEL AND VALUE=Nimiц ja arvo'+NewLine+
'LABEL AND PERCENT TOTAL=Nimiц ja kokonaisprosentti'+NewLine+
'PERCENT TOTAL=Kokonaisprosentti'+NewLine+
'MSEC.=msec.'+NewLine+
'SUBTRACT=Vдhennд'+NewLine+
'MULTIPLY=Kerro'+NewLine+
'DIVIDE=Jaa'+NewLine+
'STAIRS=Portaat'+NewLine+
'MOMENTUM=Voima'+NewLine+
'AVERAGE=Keskiarvo'+NewLine+
'XML=XML'+NewLine+
'HTML TABLE=HTML taulukko'+NewLine+
'EXCEL=Excel'+NewLine+
'NONE=Ei mitддn'+NewLine+
'(NONE)=Ei mitддn'+NewLine+
'WIDTH=Leveys'+NewLine+
'HEIGHT=Korkeus'+NewLine+
'COLOR EACH=Vдritд jokainen'+NewLine+
'STACK=Pino'+NewLine+
'STACKED=Pinottu'+NewLine+
'STACKED 100%=Pinottu 100%'+NewLine+
'AXIS=Akseli'+NewLine+
'LENGTH=Pituus'+NewLine+
'CANCEL=Peruuta'+NewLine+
'SCROLL=Vieritд'+NewLine+
'INCREMENT=Askellisдys'+NewLine+
'VALUE=Arvo'+NewLine+
'STYLE=Tyyli'+NewLine+
'JOIN=Liitд'+NewLine+
'AXIS INCREMENT=Akselin askellisдys'+NewLine+
'AXIS MAXIMUM AND MINIMUM=Akselin maksimi ja minimi'+NewLine+
'% BAR WIDTH=Pylvддn leveys %'+NewLine+
'% BAR OFFSET=Pylvддn offset %'+NewLine+
'BAR SIDE MARGINS=Pylvддn sivumarginaalit'+NewLine+
'AUTO MARK POSITION=Automaattinen paikan merkintд.'+NewLine+
'DARK BAR 3D SIDES=Tummat 3D sivut'+NewLine+
'MONOCHROME=Yksivдrinen'+NewLine+
'COLORS=Vдrit'+NewLine+
'DEFAULT=Oletus'+NewLine+
'MEDIAN=Mediaani'+NewLine+
'IMAGE=Kuva'+NewLine+
'DAYS=Pдivдt'+NewLine+
'WEEKDAYS=Viikonpдivдt'+NewLine+
'TODAY=Tдnддn'+NewLine+
'SUNDAY=Sunnuntai'+NewLine+
'MONTHS=Kuukaudet'+NewLine+
'LINES=Viivat'+NewLine+
'UPPERCASE=Ylдindeksi'+NewLine+
'STICK=Keppi'+NewLine+
'CANDLE WIDTH=Kynttilдn leveys'+NewLine+
'BAR=Pylvдs'+NewLine+
'OPEN CLOSE=Avaa Sulje'+NewLine+
'DRAW 3D=Piirrд 3D'+NewLine+
'DARK 3D=Tumma 3D'+NewLine+
'SHOW OPEN=Nдytд Avaa'+NewLine+
'SHOW CLOSE=Nдytд Sulje'+NewLine+
'UP CLOSE=Ulцs Sulje'+NewLine+
'DOWN CLOSE=Alas sulje'+NewLine+
'CIRCLED=Ympyrцity'+NewLine+
'CIRCLE=Ympyrд'+NewLine+
'3 DIMENSIONS=3 dimensiot'+NewLine+
'ROTATION=Pyцritys'+NewLine+
'RADIUS=Sдde'+NewLine+
'HOURS=Tunnit'+NewLine+
'HOUR=Tunti'+NewLine+
'MINUTES=Minuutit'+NewLine+
'SECONDS=Sekunnit'+NewLine+
'FONT=Fontti'+NewLine+
'INSIDE=Sisдosa'+NewLine+
'ROTATED=Pyцritetty'+NewLine+
'ROMAN=Roman'+NewLine+
'TRANSPARENCY=Lдpinдkyvyys'+NewLine+
'DRAW BEHIND=Piirrд taakse'+NewLine+
'RANGE=Alue'+NewLine+
'PALETTE=Paletti'+NewLine+
'STEPS=Askeleet'+NewLine+
'GRID=Ruudukko'+NewLine+
'GRID SIZE=Ruudukon koko'+NewLine+
'ALLOW DRAG=Salli vetдminen'+NewLine+
'AUTOMATIC=Automattinen'+NewLine+
'LEVEL=Taso'+NewLine+
'LEVELS POSITION=Tasojen paikka'+NewLine+
'SNAP=Snap'+NewLine+
'FOLLOW MOUSE=Seuraa hiirtд'+NewLine+
'TRANSPARENT=Lдpinдkyvд'+NewLine+
'ROUND FRAME=Pyцristetty kehys'+NewLine+
'FRAME=Kehys'+NewLine+
'START=Alku'+NewLine+
'END=Loppu'+NewLine+
'MIDDLE=Keski'+NewLine+
'NO MIDDLE=Ei keskustaa'+NewLine+
'DIRECTION=Suunta'+NewLine+
'DATASOURCE=Tietolдhde'+NewLine+
'AVAILABLE=Kдytettдvissд'+NewLine+
'SELECTED=Valittu'+NewLine+
'CALC=Laske'+NewLine+
'GROUP BY=Ryhmittele'+NewLine+
'OF=sta'+NewLine+
'HOLE %=reikд %'+NewLine+
'RESET POSITIONS=Palauta paikat'+NewLine+
'MOUSE BUTTON=Hiiripainike'+NewLine+
'ENABLE DRAWING=Salli piirtдminen'+NewLine+
'ENABLE SELECT=Salli valinta'+NewLine+
'ORTHOGONAL=Ortogonaalinen'+NewLine+
'ANGLE=Kulma'+NewLine+
'ZOOM TEXT=Zoomaa tekstiд'+NewLine+
'PERSPECTIVE=Perspektiivi'+NewLine+
'ZOOM=Zoomaa'+NewLine+
'ELEVATION=Korkeus'+NewLine+
'BEHIND=Takana'+NewLine+
'AXES=Akselit'+NewLine+
'SCALES=Skaalat'+NewLine+
'TITLE=Otsikko'+NewLine+
'TICKS=Merkit'+NewLine+
'MINOR=Pinemmдt'+NewLine+
'CENTERED=Keskitetty'+NewLine+
'CENTER=Keskus'+NewLine+
'PATTERN COLOR EDITOR=Kuvion vдrin editori'+NewLine+
'START VALUE=Lдhtцarvo'+NewLine+
'END VALUE=Loppuarvo'+NewLine+
'COLOR MODE=Vдrityyppi'+NewLine+
'LINE MODE=Viivatyyppi'+NewLine+
'HEIGHT 3D=Korkeus 3D'+NewLine+
'OUTLINE=Ympдrysviiva'+NewLine+
'PRINT PREVIEW=Tulostuksen esikatselu'+NewLine+
'ANIMATED=Animoitu'+NewLine+
'ALLOW=Salli'+NewLine+
'DASH=Viiva'+NewLine+
'DOT=Piste'+NewLine+
'DASH DOT DOT=Viiva-piste-piste'+NewLine+
'PALE=Kelmeд'+NewLine+
'STRONG=Vahva'+NewLine+
'WIDTH UNITS=Leveysyksikцt'+NewLine+
'FOOT=Tunniste'+NewLine+
'SUBFOOT=Alatunniste'+NewLine+
'SUBTITLE=Alaotsikko'+NewLine+
'LEGEND=Selite'+NewLine+
'COLON=Kaksoispiste'+NewLine+
'AXIS ORIGIN=Akselin alkuperд'+NewLine+
'UNITS=Yksikцt'+NewLine+
'PYRAMID=Pyramidi'+NewLine+
'DIAMOND=Timantti'+NewLine+
'CUBE=Kuutio'+NewLine+
'TRIANGLE=Kolmio'+NewLine+
'STAR=Tдhti'+NewLine+
'SQUARE=Neliц'+NewLine+
'DOWN TRIANGLE=Kolmio kдrjellд'+NewLine+
'SMALL DOT=Pieni piste'+NewLine+
'LOAD=Lataa'+NewLine+
'FILE=Tiedosto'+NewLine+
'RECTANGLE=Suorakulmio'+NewLine+
'HEADER=Otsikko'+NewLine+
'CLEAR=Tyhjennд'+NewLine+
'ONE HOUR=Tunti'+NewLine+
'ONE YEAR=Vuosi'+NewLine+
'ELLIPSE=Ellipsi'+NewLine+
'CONE=Kartio'+NewLine+
'ARROW=Nuoli'+NewLine+
'CYLLINDER=Sylinteri'+NewLine+
'TIME=Tunti'+NewLine+
'BRUSH=Sivellin'+NewLine+
'LINE=Viiva'+NewLine+
'VERTICAL LINE=Vaakaviiva'+NewLine+
'AXIS ARROWS=Akselinuolet'+NewLine+
'MARK TIPS=Merkkivihjeet'+NewLine+
'DASH DOT=Viiva-piste'+NewLine+
'COLOR BAND=Vдrinauha'+NewLine+
'COLOR LINE=Vдriviiva'+NewLine+
'INVERT. TRIANGLE=Kддnteinen kolmio'+NewLine+
'INVERT. PYRAMID=Kддnteinen pyramidi'+NewLine+
'INVERTED PYRAMID=Kддnteinen pyramidi'+NewLine+
'SERIES DATASOURCE TEXT EDITOR=Sarjan datalдhteen tekstieditori'+NewLine+
'SOLID=Ehyt'+NewLine+
'WIREFRAME=Lankamalli'+NewLine+
'DOTFRAME=Pistemalli'+NewLine+
'SIDE BRUSH=Reunasivellin'+NewLine+
'SIDE=Reuna'+NewLine+
'SIDE ALL=Kaikki reunat'+NewLine+
'ROTATE=Pyцritд'+NewLine+
'SMOOTH PALETTE=Liukupaletti'+NewLine+
'CHART TOOLS GALLERY=Kaaviotyцkalujen valikoima'+NewLine+
'ADD=Lisдд'+NewLine+
'BORDER EDITOR=Reunaeditori'+NewLine+
'DRAWING MODE=Piirtotapa'+NewLine+
'CLOSE CIRCLE=Sulje ympyrд'+NewLine+
'PICTURE=Kuva'+NewLine+
'NATIVE=Alkuperдinen'+NewLine+
'DATA=Data'+NewLine+
'KEEP ASPECT RATIO=Sдilytд muoto'+NewLine+
'COPY=Kopioi'+NewLine+
'SAVE=Tallenna'+NewLine+
'SEND=Lдhetд'+NewLine+
'INCLUDE SERIES DATA=Sisдllytд datatiedot'+NewLine+
'FILE SIZE=Tiedoston koko'+NewLine+
'INCLUDE=Sisдllytд'+NewLine+
'POINT INDEX=Pisteindeksi'+NewLine+
'POINT LABELS=Pistenimiцt'+NewLine+
'DELIMITER=Erotin'+NewLine+
'DEPTH=Syvyys'+NewLine+
'COMPRESSION LEVEL=Pakkausaste'+NewLine+
'COMPRESSION=Pakkaus'+NewLine+
'PATTERNS=Kuviot'+NewLine+
'LABEL=Nimiц'+NewLine+
'GROUP SLICES=Palaryhmдt'+NewLine+
'EXPLODE BIGGEST=Irrota suurin'+NewLine+
'TOTAL ANGLE=Kokonaiskulma'+NewLine+
'HORIZ. SIZE=Vaakas. koko'+NewLine+
'VERT. SIZE=Pystys. koko'+NewLine+
'SHAPES=Muodot'+NewLine+
'INFLATE MARGINS=Sovita marginaalit'+NewLine+
'QUALITY=Laatu'+NewLine+
'SPEED=Nopeus'+NewLine+
'% QUALITY=% laatu'+NewLine+
'GRAY SCALE=Harmaa-asteikko'+NewLine+
'PERFORMANCE=Suorityskyky'+NewLine+
'BROWSE=Selaa'+NewLine+
'TILED=Mosaiikki'+NewLine+
'HIGH=Korkea'+NewLine+
'LOW=Matala'+NewLine+
'DATABASE CHART=Tietokantakaavio'+NewLine+
'NON DATABASE CHART=Ei tietokantakaavio'+NewLine+
'HELP=Apua'+NewLine+
'NEXT >=Seuraava >'+NewLine+
'< BACK=< Takaisin'+NewLine+
'TEECHART WIZARD=TeeChartin apuri'+NewLine+
'PERCENT=Prosenttinen'+NewLine+
'PIXELS=Pikselit'+NewLine+
'ERROR WIDTH=Virheen leveys'+NewLine+
'ENHANCED=Laajennettu'+NewLine+
'VISIBLE WALLS=Nдkyvдt seinдt'+NewLine+
'ACTIVE=Aktiivinen'+NewLine+
'DELETE=Poista'+NewLine+
'ALIGNMENT=Tasaus'+NewLine+
'ADJUST FRAME=Sддdд reunus'+NewLine+
'HORIZONTAL=Vaaka'+NewLine+
'VERTICAL=Pysty'+NewLine+
'VERTICAL POSITION=Pystysijainti'+NewLine+
'NUMBER=Numero'+NewLine+
'LEVELS=Tasot'+NewLine+
'OVERLAP=Pддllekkдisyys'+NewLine+
'STACK 100%=Pino 100%'+NewLine+
'MOVE=Siirrд'+NewLine+
'CLICK=Napsaus'+NewLine+
'DELAY=Viive'+NewLine+
'DRAW LINE=Piirrд viiva'+NewLine+
'FUNCTIONS=Funktiot'+NewLine+
'SOURCE SERIES=Sarjan alkuperд'+NewLine+
'ABOVE=Ylдpuolella'+NewLine+
'BELOW=Alapuolella'+NewLine+
'Dif. Limit=Eroraja'+NewLine+
'WITHIN=sisдllд'+NewLine+
'EXTENDED=laajennettu'+NewLine+
'STANDARD=Standardi'+NewLine+
'STATS=Tilastot'+NewLine+
'FINANCIAL=raha'+NewLine+
'OTHER=muu'+NewLine+
'TEECHART GALLERY=TeeChart''in valikoima'+NewLine+
'CONNECTING LINES=Viivojen yhdistдminen'+NewLine+
'REDUCTION=Vдhentдm.'+NewLine+
'LIGHT=Valo'+NewLine+
'INTENSITY=Intensiteetti'+NewLine+
'FONT OUTLINES=Fontin ддriviivat'+NewLine+
'SMOOTH SHADING=Liukuvarjostus'+NewLine+
'AMBIENT LIGHT=Ympдrцivд valo'+NewLine+
'MOUSE ACTION=Hiiren toiminto'+NewLine+
'CLOCKWISE=Myцtдpдivддn'+NewLine+
'ANGLE INCREMENT=Kulman askellisдys'+NewLine+
'RADIUS INCREMENT=Sдteen askellisдys'+NewLine+
'PRINTER=Kirjoitin'+NewLine+
'SETUP=Asennus'+NewLine+
'ORIENTATION=Suunta'+NewLine+
'PORTRAIT=Pysty'+NewLine+
'LANDSCAPE=Vaaka'+NewLine+
'MARGINS (%)=Marginaalit (%)'+NewLine+
'MARGINS=Marginaalit'+NewLine+
'DETAIL=Yksityiskohta'+NewLine+
'MORE=Lisдд'+NewLine+
'PROPORTIONAL=Suhteellinen'+NewLine+
'VIEW MARGINS=Nдytд marginaalit'+NewLine+
'RESET MARGINS=Palauta marginaalit'+NewLine+
'PRINT=Tulosta'+NewLine+
'TEEPREVIEW EDITOR=Esikatselun editori'+NewLine+
'ALLOW MOVE=Salli siirtдminen'+NewLine+
'ALLOW RESIZE=Salli koon muuttaminen'+NewLine+
'SHOW IMAGE=Nдytд kuva'+NewLine+
'DRAG IMAGE=Vedд kuvaa'+NewLine+
'AS BITMAP=Bittikarttana'+NewLine+
'SIZE %=Koko %'+NewLine+
'FIELDS=Kentдt'+NewLine+
'SOURCE=Alkuperд'+NewLine+
'SEPARATOR=Erotin'+NewLine+
'NUMBER OF HEADER LINES=Otsikkorivien mддrд'+NewLine+
'COMMA=Pilkku'+NewLine+
'EDITING=Editointi'+NewLine+
'TAB=Tabulaattori'+NewLine+
'SPACE=Vдlilyцnti'+NewLine+
'ROUND RECTANGLE=Pyцristetty suorakulmio'+NewLine+
'BOTTOM=Ala'+NewLine+
'RIGHT=Oikea'+NewLine+
'C PEN=Kynд C'+NewLine+
'R PEN=Kynд R'+NewLine+
'C LABELS=Tunniste C'+NewLine+
'R LABELS=Tunniste R'+NewLine+
'MULTIPLE BAR=Useat pylvдitд'+NewLine+
'MULTIPLE AREAS=Useat alat'+NewLine+
'STACK GROUP=Pinoryhmд'+NewLine+
'BOTH=Molemmat'+NewLine+
'BACK DIAGONAL= Kддnteisdiagonaali'+NewLine+
'B.DIAGONAL=Kддnteisdiagonaali'+NewLine+
'DIAG.CROSS=Diagonaaliristi'+NewLine+
'WHISKER=Parta'+NewLine+
'CROSS=Risti'+NewLine+
'DIAGONAL CROSS=Diagonaaliristi'+NewLine+
'LEFT RIGHT=Vasemmalta oikealle'+NewLine+
'RIGHT LEFT=Oikealta vasemmalle'+NewLine+
'FROM CENTER=Keskeltд'+NewLine+
'FROM TOP LEFT=Ylhддltд vasemmalle'+NewLine+
'FROM BOTTOM LEFT=Alhaalta vasemmalle'+NewLine+
'SHOW WEEKDAYS=Nдytд viikonpдivдt'+NewLine+
'SHOW MONTHS=Nдytд kuukaudet'+NewLine+
'SHOW PREVIOUS BUTTON=Nдytд edellinen painike'+NewLine+
'SHOW NEXT BUTTON=Nдytд seuraava painike'+NewLine+
'TRAILING DAYS=Loput pдivдt'+NewLine+
'SHOW TODAY=Nдytд tдmд pдivд'+NewLine+
'TRAILING=Loput'+NewLine+
'LOWERED=Alaindeksi'+NewLine+
'RAISED=Ylдindeksi'+NewLine+
'HORIZ. OFFSET=Vaakasuuntainen offset'+NewLine+
'VERT. OFFSET=Pystysuuntainen offset'+NewLine+
'INNER=Sisдinen'+NewLine+
'LEN=Pituus'+NewLine+
'AT LABELS ONLY=Vain nimiцille'+NewLine+
'MAXIMUM=Maksimi'+NewLine+
'MINIMUM=Minimi'+NewLine+
'CHANGE=Muutos'+NewLine+
'LOGARITHMIC=Logaritminen'+NewLine+
'LOG BASE=Log. kantaluku'+NewLine+
'DESIRED INCREMENT=Askellisдys'+NewLine+
'(INCREMENT)=(askellisдys)'+NewLine+
'MULTI-LINE=Moniviivainen'+NewLine+
'MULTI LINE=Monta viivaa'+NewLine+
'RESIZE CHART=Muuta kaavion kokoa'+NewLine+
'X AND PERCENT=X:n ja Y:n prosentit'+NewLine+
'X AND VALUE=X:n ja Y:n arvot'+NewLine+
'RIGHT PERCENT=Oikean prosentti'+NewLine+
'LEFT PERCENT=Vasemman prosentti'+NewLine+
'LEFT VALUE=Vasemman arvo'+NewLine+
'RIGHT VALUE=Oikean arvo'+NewLine+
'PLAIN=Tavallinen'+NewLine+
'LAST VALUES=Viimeinen arvo'+NewLine+
'SERIES VALUES=sarjojen arvot'+NewLine+
'SERIES NAMES=Sarjojen nimet'+NewLine+
'NEW=Uusi'+NewLine+
'EDIT=Editoi'+NewLine+
'PANEL COLOR=Taulun vдri'+NewLine+
'TOP BOTTOM=Ylhддltд alas'+NewLine+
'BOTTOM TOP=Alhaalta ylцs'+NewLine+
'DEFAULT ALIGNMENT=Oletustasaus'+NewLine+
'EXPONENTIAL=Exponentiaalinen'+NewLine+
'LABELS FORMAT=Nimiцiden muoto'+NewLine+
'MIN. SEPARATION %=Min. erotin %'+NewLine+
'YEAR=Vuosi'+NewLine+
'MONTH=Kuukausi'+NewLine+
'WEEK=Viikko'+NewLine+
'WEEKDAY=Viikonpдivд'+NewLine+
'MARK=Markitse'+NewLine+
'ROUND FIRST=Pyцristд ensin'+NewLine+
'LABEL ON AXIS=Nimi akselissa'+NewLine+
'COUNT=Lukema'+NewLine+
'POSITION %=Paikka %'+NewLine+
'START %=Alku %'+NewLine+
'END %=Loppu %'+NewLine+
'OTHER SIDE=Toinen puoli'+NewLine+
'INTER-CHAR SPACING=Sisдisen merkin vдli'+NewLine+
'VERT. SPACING=Pystysuuntainen vдli'+NewLine+
'POSITION OFFSET %=Paikan offset %'+NewLine+
'GENERAL=Yleinen'+NewLine+
'MANUAL=Manuaalinen'+NewLine+
'PERSISTENT=Pysyvд'+NewLine+
'PANEL=Taulu'+NewLine+
'ALIAS=Alias'+NewLine+
'2D=2D'+NewLine+
'ADX=ADX'+NewLine+
'BOLLINGER=Bollinger'+NewLine+
'TEEOPENGL EDITOR=TeeOpenGL:n editori'+NewLine+
'FONT 3D DEPTH=Fontin 3D syvyys'+NewLine+
'NORMAL=Normaali'+NewLine+
'TEEFONT EDITOR=TeeFontin editori'+NewLine+
'CLIP POINTS=Leikkauspisteet'+NewLine+
'CLIPPED=Leikattu'+NewLine+
'3D %=3D %'+NewLine+
'QUANTIZE=Kvantitoi'+NewLine+
'QUANTIZE 256=Kvantitoi 256'+NewLine+
'DITHER=Pehmennд'+NewLine+
'VERTICAL SMALL=Pieni pystysuuntainen'+NewLine+
'HORIZ. SMALL=Pieni vaakasuuntainen'+NewLine+
'DIAG. SMALL=Pieni diagonaali'+NewLine+
'BACK DIAG. SMALL=Pieni kддnteinen diagonaali'+NewLine+
'DIAG. CROSS SMALL=Cruz Pieni diagonaalinen risti'+NewLine+
'MINIMUM PIXELS=Pikselien minimimддrд'+NewLine+
'ALLOW SCROLL=Salli vieritys'+NewLine+
'SWAP=Vaihda'+NewLine+
'GRADIENT EDITOR=Gradientin editori'+NewLine+
'TEXT STYLE=Tekstityyli'+NewLine+
'DIVIDING LINES=Jakavat viivat'+NewLine+
'SYMBOLS=Symbolit'+NewLine+
'CHECK BOXES=Asetusnapit'+NewLine+
'FONT SERIES COLOR=Sarjan vдri'+NewLine+
'LEGEND STYLE=Selitteen tyyli'+NewLine+
'POINTS PER PAGE=Pisteitд sivulla'+NewLine+
'SCALE LAST PAGE=Skaalaa viimeinen sivu'+NewLine+
'CURRENT PAGE LEGEND=Nykyisen sivun selite'+NewLine+
'BACKGROUND=Tausta'+NewLine+
'BACK IMAGE=Taustakuva'+NewLine+
'STRETCH=Venytд'+NewLine+
'TILE=Kaakeli'+NewLine+
'BORDERS=Rajat'+NewLine+
'CALCULATE EVERY=Laske jokainen'+NewLine+
'NUMBER OF POINTS=Pisteiden lukumддrд'+NewLine+
'RANGE OF VALUES=Arvojen alue'+NewLine+
'FIRST=Ensimmдinen'+NewLine+
'LAST=Viimeinen'+NewLine+
'ALL POINTS=Kaikki pisteet'+NewLine+
'DATA SOURCE=Datan alkuperд'+NewLine+
'WALLS=Seinдt'+NewLine+
'PAGING=Sivutus'+NewLine+
'CLONE=Kopio'+NewLine+
'TITLES=Otsikot'+#13

{$IFDEF LCL}
;  TeeFinnishLanguage.Text:=TeeFinnishLanguage.Text
{$ENDIF}

+
'TOOLS=Tyцkalut'+NewLine+
'EXPORT=Vie'+NewLine+
'CHART=Kaavio'+NewLine+
'BACK=Tausta'+NewLine+
'LEFT AND RIGHT=Vasen ja oikea'+NewLine+
'SELECT A CHART STYLE=Valitse kaavion tyyli'+NewLine+
'SELECT A DATABASE TABLE=Valitse tietokannan taulu'+NewLine+
'TABLE=Taulu'+NewLine+
'SELECT THE DESIRED FIELDS TO CHART=Valitse haluamasi kentдt kaavioon'+NewLine+
'SELECT A TEXT LABELS FIELD=Valitse tekstinimiцiden kenttд'+NewLine+
'CHOOSE THE DESIRED CHART TYPE=Valitse kaaviotyyppi'+NewLine+
'CHART PREVIEW=Kaavion esikatselu'+NewLine+
'SHOW LEGEND=Nдytд selite'+NewLine+
'SHOW MARKS=Nдytд merkit'+NewLine+
'FINISH=Lopeta'+NewLine+
'RANDOM=Satunnainen'+NewLine+
'DRAW EVERY=Piirrд kaikki'+NewLine+
'ARROWS=Nuolet'+NewLine+
'ASCENDING=Nouseva'+NewLine+
'DESCENDING=Laskeva'+NewLine+
'VERTICAL AXIS=Pystyakselit'+NewLine+
'DATETIME=Pдivдys/aika'+NewLine+
'TOP AND BOTTOM=Ylд ja ala'+NewLine+
'HORIZONTAL AXIS=Vaaka-akseli'+NewLine+
'PERCENTS=Prosentit'+NewLine+
'VALUES=Arvot'+NewLine+
'FORMATS=Muodot'+NewLine+
'SHOW IN LEGEND=Nдytд selitteessд'+NewLine+
'SORT=Lajittele'+NewLine+
'MARKS=Merkit'+NewLine+
'BEVEL INNER=Viisto reuna sisддn'+NewLine+
'BEVEL OUTER=Viisto reuna ulos'+NewLine+
'PANEL EDITOR=Taulun editori'+NewLine+
'CONTINUOUS=Jatkuva'+NewLine+
'HORIZ. ALIGNMENT=Vaakasuuntainen sovitus'+NewLine+
'EXPORT CHART=Tallenna kaavio'+NewLine+
'BELOW %=Alapuolella %'+NewLine+
'BELOW VALUE=Ala-arvo'+NewLine+
'NEAREST POINT=Lдhin piste'+NewLine+
'DRAG MARKS=Siirrд merkkejд'+NewLine+
'TEECHART PRINT PREVIEW=Tulostuksen esikatselu'+NewLine+
'X VALUE=X:n arvo'+NewLine+
'X AND Y VALUES=X:n ja Y:n arvot'+NewLine+
'SHININESS=Kirkkaus'+NewLine+
'ALL SERIES VISIBLE=Kaikki sarjat nдkyviд'+NewLine+
'MARGIN=Marginaalit'+NewLine+
'DIAGONAL=Diagonaalinen'+NewLine+
'LEFT TOP=Vasemmalta oikealle'+NewLine+
'LEFT BOTTOM=Vasemmalta pohjalle'+NewLine+
'RIGHT TOP=Oikealta ylцs'+NewLine+
'RIGHT BOTTOM=Oikealta pohjalle'+NewLine+
'EXACT DATE TIME=Tarkka pдivд ja tunti'+NewLine+
'RECT. GRADIENT=Gradientti'+NewLine+
'CROSS SMALL=Pieni risti'+NewLine+
'AVG=Keskiarvo'+NewLine+
'FUNCTION=Funktio'+NewLine+
'AUTO=Automaattinen'+NewLine+
'ONE MILLISECOND=Millisekuntti'+NewLine+
'ONE SECOND=Sekuntti'+NewLine+
'FIVE SECONDS=Viisi sekunttia'+NewLine+
'TEN SECONDS=Kymmenen sekunttia'+NewLine+
'FIFTEEN SECONDS=Viisitoista sekunttia'+NewLine+
'THIRTY SECONDS=Kolmekymmentд sekunttia'+NewLine+
'ONE MINUTE=Minuutti'+NewLine+
'FIVE MINUTES=Viisi minuuttia'+NewLine+
'TEN MINUTES=Kymmenen minuuttia'+NewLine+
'FIFTEEN MINUTES=Viisitoista minuuttia'+NewLine+
'THIRTY MINUTES=Kolmekymmentд minuuttia'+NewLine+
'ONE HOUR=Tunti'+NewLine+ 
'TWO HOURS=Kaksi tuntia'+NewLine+
'SIX HOURS=Kuusi tuntia'+NewLine+
'TWELVE HOURS=Kaksitoista tuntia'+NewLine+
'ONE DAY=Yksi pдivд'+NewLine+
'TWO DAYS=Kaksi pдivдд'+NewLine+
'THREE DAYS=Kolme pдivдд'+NewLine+
'ONE WEEK=Viikko'+NewLine+
'HALF MONTH=Puoli kuukautta'+NewLine+
'ONE MONTH=Kuukausi'+NewLine+
'TWO MONTHS=Kaksi kuukautta'+NewLine+
'THREE MONTHS=Kolme kuukautta'+NewLine+
'FOUR MONTHS=Neljд kuukautta'+NewLine+
'SIX MONTHS=Kuusi kuukautta'+NewLine+
'IRREGULAR=Epдsддnnцllinen'+NewLine+
'CLICKABLE=Klikattava'+NewLine+
'ROUND=Pyцreд'+NewLine+
'FLAT=Taso'+NewLine+
'PIE=Piirakka'+NewLine+
'HORIZ. BAR=Vaakapylvдs'+NewLine+
'BUBBLE=Kupla'+NewLine+
'SHAPE=Muoto'+NewLine+
'POINT=Piste'+NewLine+
'FAST LINE=Pikaviiva'+NewLine+
'CANDLE=Kynttilд'+NewLine+
'VOLUME=Mддrд'+NewLine+
'HORIZ LINE=Vaakaviiva'+NewLine+
'SURFACE=Pinta'+NewLine+
'LEFT AXIS=Vasen akseli'+NewLine+
'RIGHT AXIS=Oikea akseli'+NewLine+
'TOP AXIS=Ylдakseli'+NewLine+
'BOTTOM AXIS=Ala-akseli'+NewLine+
'CHANGE SERIES TITLE=Muuta sarjan otsikkoa'+NewLine+
'DELETE %S ?=Poista %s ?'+NewLine+
'DESIRED %S INCREMENT=Haluttu % askellisдys'+NewLine+
'INCORRECT VALUE. REASON: %S=Vддrд arvo. Syy: %s'+NewLine+
'FILLSAMPLEVALUES NUMVALUES MUST BE > 0=FillSampleValues tulee olla > 0.'+NewLine+
'VISIT OUR WEB SITE !=Vieraile web-sivuillamme!'+NewLine+
'SHOW PAGE NUMBER=Nдytд sivunumero'+NewLine+
'PAGE NUMBER=Sivunumero'+NewLine+
'PAGE %D OF %D=Sivu %d %d:stд'+NewLine+
'TEECHART LANGUAGES=TeeChartin kielet'+NewLine+
'CHOOSE A LANGUAGE=Valitse kieli'+NewLine+
'SELECT ALL=Valitse kaikki'+NewLine+
'MOVE UP=Siirry ylцs'+NewLine+
'MOVE DOWN=Siirry alas'+NewLine+
'DRAW ALL=Piirrд kaikki'+NewLine+
'TEXT FILE=Tekstitiedosto'+NewLine+
'IMAG. SYMBOL=Kuvasymboli'+NewLine+
'DRAG REPAINT=Vedд Uudelleenmaalaus'+NewLine+
'NO LIMIT DRAG=Vetдmiselle ei raja-arvoa'
;
  end;
end;

Procedure TeeSetFinnish;
begin
  TeeCreateFinnish;
  TeeLanguage:=TeeFinnishLanguage;
  TeeFinnishConstants;
  TeeLanguageHotKeyAtEnd:=False;
end;

initialization
finalization
  FreeAndNil(TeeFinnishLanguage);
end.

