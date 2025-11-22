//Fran Supek - comments (last update: 3-Jun-2004)
//mark = oznaka; label = oznaka? uvesti razliиite termine (label:natpis,etiketa; mark:znak)
//stack = stog (alternative: slog, slagalina, hrpa); glagol=sloћiti (alt: naslagati)
//poravnavanje ili poravnanje?
//scroll = skrolati? skrolanje? (bolje od "pomicanje", to je nedovoljno specifiиno)
//bevel = izdignuti rub?
//explode, exploded = razdvoji, razdvojeno (cijelu tortu) ili izdvoji, izdvojeno (jedan komad)
//bar = stupac; alternative: stup, kolona, traka, pravokutnik
//cylinder = valjak; conus = stoћac
//drag = povlaиenje; alt: vuиenje, vuиa, potezanje
//transpose = preuredi; alt: razmjesti?
//native = prirodno; alt: uroрeno(?), normalno, osnovno

unit TeeCroatian;   
{$I TeeDefs.inc}

interface

uses
  Classes,
  {$IFDEF FMX}
  FMXTee.ProConstants
  {$ELSE}
  TeeProCo
  {$ENDIF};

Var TeeCroatianLanguage:TLanguageStrings=nil;

Procedure TeeSetCroatian;
Procedure TeeCreateCroatian;

implementation

uses
  SysUtils,
  {$IFDEF FMX}
  FMXTee.Constants, FMXTee.Languages.Translate
  {$ELSE}
  TeeConst, TeeTranslate
  {$ENDIF};

Procedure TeeCroatianConstants;
begin
  { TeeConst }
  TeeMsg_Copyright          :='© 1995-2021 by Steema Software';

  TeeMsg_Test               :='Test...';
  TeeMsg_LegendFirstValue   :='Prva vrijednost legende mora biti veжa od 0';
  TeeMsg_LegendColorWidth   :='Obojeni dio legende mora biti љiri od 0 %';
  TeeMsg_SeriesSetDataSource:='Ne postoji graf za provjeru valjanosti izvora podataka';
  TeeMsg_SeriesInvDataSource:='Ne postoji valjani izvor podataka: %s';
  TeeMsg_AxisLogDateTime    :='DatumSat os ne moћe biti logaritamska';
  TeeMsg_AxisLogNotPositive :='Min i Max vrijednost logaritamske osi trebaju biti veжe ili jednake 0';
  TeeMsg_AxisLabelSep       :='Odvajanje oznaka mora biti veжe od 0 %';
  TeeMsg_AxisIncrementNeg   :='Prirast osi mora biti veжi ili jednak 0';
  TeeMsg_AxisMinMax         :='Minimalna vrijednost osi mora biti manja ili jednaka maksimalnoj vrijednosti';
  TeeMsg_AxisMaxMin         :='Maksimalna vrijednost osi mora biti veжa ili jednaka minimalnoj vrijednosti';
  TeeMsg_AxisLogBase        :='Baza logaritamske osi treba biti veжa ili jednaka 2';
  TeeMsg_MaxPointsPerPage   :='Maksimalni broj toиaka po strani mora biti veжi ili jednak 0';
  TeeMsg_CircularSeries     :='Cirkularne ovisnosti izmeрu serija nisu dozvoljene';

  TeeMsg_DefaultPercentOf   :='%s od %s';
  TeeMsg_DefaultPercentOf2  :='%s'+NewLine+'od %s';
  TeeMsg_DefPercentFormat   :='##0,## %';
  TeeMsg_DefValueFormat     :='#.##0,###';
  TeeMsg_DefLogValueFormat  :='#,0 "x10" E+0';
  TeeMsg_AxisTitle          :='Naziv osi';
  TeeMsg_AxisLabels         :='Oznake osi';
  TeeMsg_RefreshInterval    :='Interval osvjeћavanja mora biti izmeрu 0 i 60';
  TeeMsg_SeriesParentNoSelf :='Series.ParentChart nije self!';
  TeeMsg_GalleryLine        :='Linija';
  TeeMsg_GalleryPoint       :='Toиka';
  TeeMsg_GalleryArea        :='Podruиje';
  TeeMsg_GalleryBar         :='Stupac';
  TeeMsg_GalleryHorizBar    :='Horiz. stupac';
  TeeMsg_Stack              :='Red';
  TeeMsg_GalleryPie         :='Torta';
  TeeMsg_GalleryCircled     :='Kruћno';
  TeeMsg_GalleryFastLine    :='Brza linija';
  TeeMsg_GalleryHorizLine   :='Horiz. linija';

  TeeMsg_PieSample1         :='Automobili';
  TeeMsg_PieSample2         :='Telefoni';
  TeeMsg_PieSample3         :='Tablice';
  TeeMsg_PieSample4         :='Monitori';
  TeeMsg_PieSample5         :='Lampe';
  TeeMsg_PieSample6         :='Tastature';
  TeeMsg_PieSample7         :='Bicikli';
  TeeMsg_PieSample8         :='Stolice';

  TeeMsg_GalleryLogoFont    :='Courier New';
  TeeMsg_Editing            :='Ureрivanje %s';

  TeeMsg_GalleryStandard    :='Standardno';
  TeeMsg_GalleryExtended    :='Proљireno';
  TeeMsg_GalleryFunctions   :='Funkcije';

  TeeMsg_EditChart          :='U&reрivanje grafikona...';
  TeeMsg_PrintPreview       :='&Pretpregled ispisa...';
  TeeMsg_ExportChart        :='I&zvoz grafikona...';
  TeeMsg_CustomAxes         :='Korisniиke osi...';

  TeeMsg_InvalidEditorClass :='%s: Nepostojeжa klasa Editora: %s';
  TeeMsg_MissingEditorClass :='%s: nema dijaloga Editora';

  TeeMsg_GalleryArrow       :='Strelica';

  TeeMsg_ExpFinish          :='&Zavrљi';
  TeeMsg_ExpNext            :='&Naprijed >';

  TeeMsg_GalleryGantt       :='Gantt';

  TeeMsg_GanttSample1       :='Dizajn';
  TeeMsg_GanttSample2       :='Prototip';
  TeeMsg_GanttSample3       :='Razvoj';
  TeeMsg_GanttSample4       :='Prodaja';
  TeeMsg_GanttSample5       :='Marketing';
  TeeMsg_GanttSample6       :='Testiranje';
  TeeMsg_GanttSample7       :='Proizvodnja';
  TeeMsg_GanttSample8       :='Debagiranje';
  TeeMsg_GanttSample9       :='Nova verzija';
  TeeMsg_GanttSample10      :='Bankarstvo';

  TeeMsg_ChangeSeriesTitle  :='Promjeni naziv serije';
  TeeMsg_NewSeriesTitle     :='Novi naziv serije:';
  TeeMsg_DateTime           :='DatumSat';
  TeeMsg_TopAxis            :='Gornja os';
  TeeMsg_BottomAxis         :='Donja os';
  TeeMsg_LeftAxis           :='Lijeva os';
  TeeMsg_RightAxis          :='Desna os';

  TeeMsg_SureToDelete       :='Briљi %s ?';
  TeeMsg_DateTimeFormat     :='DatumSat format:';
  TeeMsg_Default            :='Podrazumijevano';
  TeeMsg_ValuesFormat       :='Format vrijednosti:';
  TeeMsg_Maximum            :='Maksimum';
  TeeMsg_Minimum            :='Minimum';
  TeeMsg_DesiredIncrement   :='Ћeljeni %s prirast';

  TeeMsg_IncorrectMaxMinValue:='Netoиna vrijednost. Razlog: %s';
  TeeMsg_EnterDateTime      :='Unesi [Broj dana] '+TeeMsg_HHNNSS;

  TeeMsg_SureToApply        :='Primjeni promjene ?';
  TeeMsg_SelectedSeries     :='(Oznaиene serije)';
  TeeMsg_RefreshData        :='&Osvjeћi podatke';

  TeeMsg_DefaultFontSize    :={$IFDEF LINUX}'10'{$ELSE}'8'{$ENDIF};
  TeeMsg_DefaultEditorSize  :='414';
  TeeMsg_FunctionAdd        :='Dodaj';
  TeeMsg_FunctionSubtract   :='Oduzmi';
  TeeMsg_FunctionMultiply   :='Pomnoћi';
  TeeMsg_FunctionDivide     :='Podijeli';
  TeeMsg_FunctionHigh       :='Najviљe';
  TeeMsg_FunctionLow        :='Najniћe';
  TeeMsg_FunctionAverage    :='Prosjek';

  TeeMsg_GalleryShape       :='Oblik';
  TeeMsg_GalleryBubble      :='Balon';
  TeeMsg_FunctionNone       :='Kopiraj';

  TeeMsg_None               :='(niљta)';

  TeeMsg_PrivateDeclarations:='{ Privatne deklaracije }';
  TeeMsg_PublicDeclarations :='{ Javne deklaracije }';
  TeeMsg_DefaultFontName    :=TeeMsg_DefaultEngFontName;

  TeeMsg_CheckPointerSize   :='Veliиina pokazivaиa mora biti veжa od nule';
  TeeMsg_About              :='&O TeeChart...';

  tcAdditional              :='Dodatno';
  tcDControls               :='Kontrole podataka';
  tcQReport                 :='QReport';

  TeeMsg_DataSet            :='Skup podataka';
  TeeMsg_AskDataSet         :='Skup podataka:';

  TeeMsg_SingleRecord       :='Jedan slog';
  TeeMsg_AskDataSource      :='Izvor podataka:';

  TeeMsg_Summary            :='Sumiranje';

  TeeMsg_FunctionPeriod     :='Period funkcije treba biti veжi ili jednak 0';

  TeeMsg_WizardTab          :='Posao';
  TeeMsg_TeeChartWizard     :='TeeChart Иarobnjak';

  TeeMsg_ClearImage         :='Isprazni';
  TeeMsg_BrowseImage        :='Pregled...';

  TeeMsg_WizardSureToClose  :='Da li ste sigurni da ћelite zatvoriti TeeChart Иarobnjaka?';
  TeeMsg_FieldNotFound      :='Polje %s ne postoji';

  TeeMsg_DepthAxis          :='Dubina osi';
  TeeMsg_PieOther           :='Ostalo';
  TeeMsg_ShapeGallery1      :='abc';
  TeeMsg_ShapeGallery2      :='123';
  TeeMsg_ValuesX            :='X';
  TeeMsg_ValuesY            :='Y';
  TeeMsg_ValuesPie          :='Torta';
  TeeMsg_ValuesBar          :='Stupac';
  TeeMsg_ValuesAngle        :='Ugao';
  TeeMsg_ValuesGanttStart   :='Start';
  TeeMsg_ValuesGanttEnd     :='Kraj';
  TeeMsg_ValuesGanttNextTask:='SljedeжiZadatak';
  TeeMsg_ValuesBubbleRadius :='Radijus';
  TeeMsg_ValuesArrowEndX    :='KrajnjeX';
  TeeMsg_ValuesArrowEndY    :='KrajnjeY';
  TeeMsg_Legend             :='Legenda';
  TeeMsg_Title              :='Naslov';
  TeeMsg_Foot               :='Podnoћje';
  TeeMsg_Period             :='Period';
  TeeMsg_PeriodRange        :='Opseg perioda';
  TeeMsg_CalcPeriod         :='Izraиunaj %s svaki:';
  TeeMsg_SmallDotsPen       :='Male toиke';

  TeeMsg_InvalidTeeFile     :='Nepostojeжi grafikon u *.'+TeeMsg_TeeExtension+' datoteci';
  TeeMsg_WrongTeeFileFormat :='Pogreљan *.'+TeeMsg_TeeExtension+' format datoteke';
  TeeMsg_EmptyTeeFile       :='Prazna *.'+TeeMsg_TeeExtension+' datoteka';

  TeeMsg_ChartAxesCategoryName   := 'Osi grafikona';
  TeeMsg_ChartAxesCategoryDesc   := 'Osobine i dogaрaji osi grafikona';
  TeeMsg_ChartWallsCategoryName  := 'Zidovi grafikona';
  TeeMsg_ChartWallsCategoryDesc  := 'Osobine i dogaрaji zidova grafikona';
  TeeMsg_ChartTitlesCategoryName := 'Naslovi grafikona';
  TeeMsg_ChartTitlesCategoryDesc := 'Osobine i dogaрaji naslova grafikona';
  TeeMsg_Chart3DCategoryName     := '3D svojstva grafikona';
  TeeMsg_Chart3DCategoryDesc     := 'Osobine i dogaрaji 3D grafikona';

  TeeMsg_CustomAxesEditor       :='Korisniиki editor osi ';
  TeeMsg_Series                 :='Serije';
  TeeMsg_SeriesList             :='Serije...';

  TeeMsg_PageOfPages            :='Strana %d od %d';
  TeeMsg_FileSize               :='%d bajtova';

  TeeMsg_First  :='Prvi';
  TeeMsg_Prior  :='Prethodni';
  TeeMsg_Next   :='Sljedeжi';
  TeeMsg_Last   :='Poslijednji';
  TeeMsg_Insert :='Umetni';
  TeeMsg_Delete :='Obriљi';
  TeeMsg_Edit   :='Uredi';
  TeeMsg_Post   :='Snimi';
  TeeMsg_Cancel :='Prekini';

  TeeMsg_All    :='(sve)';
  TeeMsg_Index  :='Indeks';
  TeeMsg_Text   :='Tekst';

  TeeMsg_AsBMP        :='kao &Bitmapa';
  TeeMsg_BMPFilter    :='Bitmape (*.bmp)|*.bmp';
  TeeMsg_AsEMF        :='kao &Metafile';
  TeeMsg_EMFFilter    :='Enhanced Metafile (*.emf)|*.emf|Metafile (*.wmf)|*.wmf';
  TeeMsg_ExportPanelNotSet := 'Osobina panela nije podeљena u formatu za izvoz';

  TeeMsg_Normal    :='Normalno';
  TeeMsg_NoBorder  :='Bez okvira';
  TeeMsg_Dotted    :='Toиkasto';
  TeeMsg_Colors    :='Boje';
  TeeMsg_Filled    :='Popunjeno';
  TeeMsg_Marks     :='Oznake';
  TeeMsg_Stairs    :='Zvijezde';
  TeeMsg_Points    :='Toиke';
  TeeMsg_Height    :='Visina';
  TeeMsg_Hollow    :='Prazno';
  TeeMsg_Point2D   :='2D toиka';
  TeeMsg_Triangle  :='Trokut';
  TeeMsg_Star      :='Zvijezda';
  TeeMsg_Circle    :='Krug';
  TeeMsg_DownTri   :='Trokut dolje';
  TeeMsg_Cross     :='Kriћ';
  TeeMsg_Diamond   :='Romb';
  TeeMsg_NoLines   :='Bez linija';
  TeeMsg_Stack100  :='Red 100%';
  TeeMsg_Pyramid   :='Piramida';
  TeeMsg_Ellipse   :='Elipsa';
  TeeMsg_InvPyramid:='Inv. piramida';
  TeeMsg_Sides     :='Strane';
  TeeMsg_SideAll   :='Sve strane';
  TeeMsg_Patterns  :='Uzorci';
  TeeMsg_Exploded  :='Razdvojeno';
  TeeMsg_Shadow    :='Sjena';
  TeeMsg_SemiPie   :='Polu-torta';
  TeeMsg_Rectangle :='Pravokutnik';
  TeeMsg_VertLine  :='Vert. linija';
  TeeMsg_HorizLine :='Horiz. linija';
  TeeMsg_Line      :='Linija';
  TeeMsg_Cube      :='Kocka';
  TeeMsg_DiagCross :='Dijag. kriћ';

  TeeMsg_CanNotFindTempPath    :='Ne mogu naжi privremeni direktorij';
  TeeMsg_CanNotCreateTempChart :='Ne mogu stvoriti privremenu datoteku';
  TeeMsg_CanNotEmailChart      :='Ne mogu poslati TeeChart poruku. MAPI greљka: %d';

  TeeMsg_SeriesDelete :='Brisanje serije: Vrijednost indeksa %d izvan opsega (0 do %d).';

  TeeMsg_AsJPEG        :='kao &JPEG';
  TeeMsg_JPEGFilter    :='JPEG datoteke (*.jpg)|*.jpg';
  TeeMsg_AsGIF         :='kao &GIF';
  TeeMsg_GIFFilter     :='GIF datoteke (*.gif)|*.gif';
  TeeMsg_AsPNG         :='kao &PNG';
  TeeMsg_PNGFilter     :='PNG datoteke (*.png)|*.png';
  TeeMsg_AsPCX         :='kao PC&X';
  TeeMsg_PCXFilter     :='PCX datoteke (*.pcx)|*.pcx';
  TeeMsg_AsVML         :='kao &VML (HTM)';
  TeeMsg_VMLFilter     :='VML datoteke (*.htm)|*.htm';

  TeeMsg_AskLanguage  :='Jezik...';

  TeeMsg_Gradient     :='Preljev';
  TeeMsg_WantToSave   :='Ћelite li snimiti %s?';
  TeeMsg_NativeFilter :='TeeChart datoteke';

  TeeMsg_Property     :='Osobina';
  TeeMsg_Value        :='Vrijednost';
  TeeMsg_Yes          :='Da';
  TeeMsg_No           :='Ne';
  TeeMsg_Image        :='(slika)';

  { TeeProCo }
  TeeMsg_GalleryPolar       :='Polarno';
  TeeMsg_GalleryCandle      :='Svijeжa';
  TeeMsg_GalleryVolume      :='Volumen';
  TeeMsg_GallerySurface     :='Povrљina';
  TeeMsg_GalleryContour     :='Kontura';
  TeeMsg_GalleryBezier      :='Bezier';
  TeeMsg_GalleryPoint3D     :='3D toиka';
  TeeMsg_GalleryRadar       :='Radar';
  TeeMsg_GalleryDonut       :='Krafna';
  TeeMsg_GalleryCursor      :='Kursor';
  TeeMsg_GalleryBar3D       :='3D stupac';
  TeeMsg_GalleryBigCandle   :='Velika svijeжa';
  TeeMsg_GalleryLinePoint   :='Linijska toиka';
  TeeMsg_GalleryHistogram   :='Histogram';
  TeeMsg_GalleryWaterFall   :='Vodopad';
  TeeMsg_GalleryWindRose    :='Ruћa vjetrova';
  TeeMsg_GalleryClock       :='Sat';
  TeeMsg_GalleryColorGrid   :='Mreћa u boji';
  TeeMsg_GalleryBoxPlot     :='Kutije';
  TeeMsg_GalleryHorizBoxPlot:='Horiz. kutije';
  TeeMsg_GalleryBarJoin     :='Udruћeni stupci';
  TeeMsg_GallerySmith       :='Potkova';
  TeeMsg_GalleryPyramid     :='Piramida';
  TeeMsg_GalleryMap         :='Mapa';

  TeeMsg_PolyDegreeRange    :='Stupanj polinoma mora biti izmedju 1 i 20';
  TeeMsg_AnswerVectorIndex   :='Indeks rezultirajuжeg vektora mora biti izmedju 1 i %d';
  TeeMsg_FittingError        :='Ne mogu aproksimirati';
  TeeMsg_PeriodRange         :='Period mora biti veжi ili jednak 0';
  TeeMsg_ExpAverageWeight    :='Eksp. prosjek teћine mora biti izmeрu 0 i 1';
  TeeMsg_GalleryErrorBar     :='Traka greљke';
  TeeMsg_GalleryError        :='Greљka';
  TeeMsg_GalleryHighLow      :='Visoko-nisko';
  TeeMsg_FunctionMomentum    :='Moment';
  TeeMsg_FunctionMomentumDiv :='Podjela momenta';
  TeeMsg_FunctionExpAverage  :='Eksp. prosjek';
  TeeMsg_FunctionMovingAverage:='Pomiиni prosj.';
  TeeMsg_FunctionExpMovAve   :='Eksp. pom. pros.';
  TeeMsg_FunctionRSI         :='R.S.I.';
  TeeMsg_FunctionCurveFitting:='Aproks. krivuljom';
  TeeMsg_FunctionTrend       :='Trend';
  TeeMsg_FunctionExpTrend    :='Eksp. trend';
  TeeMsg_FunctionLogTrend    :='Log. trend';
  TeeMsg_FunctionCumulative  :='Kumulativno';
  TeeMsg_FunctionStdDeviation:='Std. devijacija';
  TeeMsg_FunctionBollinger   :='Djelitelj';
  TeeMsg_FunctionRMS         :='Root Mean Sq.';
  TeeMsg_FunctionMACD        :='MACD';
  TeeMsg_FunctionStochastic  :='Stohastiиki';
  TeeMsg_FunctionADX         :='ADX';

  TeeMsg_FunctionCount       :='Broj';
  TeeMsg_LoadChart           :='Otvori TeeChart...';
  TeeMsg_SaveChart           :='Snimi TeeChart...';
  TeeMsg_TeeFiles            :='TeeChart Pro datoteke';

  TeeMsg_GallerySamples      :='Ostalo';
  TeeMsg_GalleryStats        :='Statistike';

  TeeMsg_CannotFindEditor    :='Ne mogu naжi formular editora serije: %s';

  TeeMsg_CannotLoadChartFromURL:='Kod greљke: %d prilikom preuzimanja grafikona sa adrese: %s';
  TeeMsg_CannotLoadSeriesDataFromURL:='Kod greљke: %d prilikom preuzimanja podataka serija sa adrese: %s';

  TeeMsg_ValuesDate          :='Datum';
  TeeMsg_ValuesOpen          :='Otvori';
  TeeMsg_ValuesHigh          :='Visoko';
  TeeMsg_ValuesLow           :='Nisko';
  TeeMsg_ValuesClose         :='Zatvori';
  TeeMsg_ValuesOffset        :='Pomak';
  TeeMsg_ValuesStdError      :='Std. greљka';

  TeeMsg_Grid3D              :='3D tabela';

  TeeMsg_LowBezierPoints     :='Broj Bezier toиaka treba biti veжi ili jednak 1';

  { TeeCommander component... }

  TeeCommanMsg_Normal   :='Normalno';
  TeeCommanMsg_Edit     :='Uredi';
  TeeCommanMsg_Print    :='Ispis';
  TeeCommanMsg_Copy     :='Kopiraj';
  TeeCommanMsg_Save     :='Snimi';
  TeeCommanMsg_3D       :='3D';

  TeeCommanMsg_Rotating :='Rotacija: %d° Elevacija: %d°';
  TeeCommanMsg_Rotate   :='Rotiraj';

  TeeCommanMsg_Moving   :='Horiz. pomak: %d Vert. pomak: %d';
  TeeCommanMsg_Move     :='Pomakni';

  TeeCommanMsg_Zooming  :='Uveжanje: %d %%';
  TeeCommanMsg_Zoom     :='Uveжaj';

  TeeCommanMsg_Depthing :='3D: %d %%';
  TeeCommanMsg_Depth    :='Dubina';

  TeeCommanMsg_Chart    :='Grafikon';
  TeeCommanMsg_Panel    :='Panel';

  TeeCommanMsg_RotateLabel:='Pomakni %s za rotiranje';
  TeeCommanMsg_MoveLabel  :='Pomakni %s za pomicanje';
  TeeCommanMsg_ZoomLabel  :='Pomakni %s za uveжanje';
  TeeCommanMsg_DepthLabel :='Pomakni %s za 3D promjenu';

  TeeCommanMsg_NormalLabel:='Pomakni lijevu tipku za uveжanje, desnu tipku za listanje';
  TeeCommanMsg_NormalPieLabel:='Pomakni komad torte da bi se izdvojio';

  TeeCommanMsg_PieExploding :='Komad: %d Razdvojeno: %d %%';

  TeeMsg_TriSurfaceLess        :='Broj toиaka mora biti veжi ili jednak 4';
  TeeMsg_TriSurfaceAllColinear :='Sve kolinearne toиke podataka';
  TeeMsg_TriSurfaceSimilar     :='Sliиne toиke - ne mogu izvrљiti';
  TeeMsg_GalleryTriSurface     :='Trokutasta povrљina';

  TeeMsg_AllSeries :='Sve serije';
  TeeMsg_Edit      :='Uredi';

  TeeMsg_GalleryFinancial    :='Financijsko';

  TeeMsg_CursorTool    :='Kursor';
  TeeMsg_DragMarksTool :='Pomakni oznake';
  TeeMsg_AxisArrowTool :='Strelice osi';
  TeeMsg_DrawLineTool  :='Crtaj liniju';
  TeeMsg_NearestTool   :='Najbliћa toиka';
  TeeMsg_ColorBandTool :='Boja trake';
  TeeMsg_ColorLineTool :='Boja linije';
  TeeMsg_RotateTool    :='Rotiraj';
  TeeMsg_ImageTool     :='Slika';
  TeeMsg_MarksTipTool  :='Oznake';
  TeeMsg_AnnotationTool:='Napomena';

  TeeMsg_CantDeleteAncestor  :='Ne mogu obrisati pretka';

  TeeMsg_Load             :='Uиitaj...';
  TeeMsg_NoSeriesSelected :='Nije odabrana serija';

  { TeeChart Actions }
  TeeMsg_CategoryChartActions  :='Grafikon';
  TeeMsg_CategorySeriesActions :='Serije grafikona';

  TeeMsg_Action3D               := '&3D';
  TeeMsg_Action3DHint           := 'Prebaci 2D / 3D';
  TeeMsg_ActionSeriesActive     := '&Aktivno';
  TeeMsg_ActionSeriesActiveHint := 'Prikaћi / Sakrij seriju';
  TeeMsg_ActionEditHint         := 'Uredi grafikon';
  TeeMsg_ActionEdit             := '&Uredi...';
  TeeMsg_ActionCopyHint         := 'Kopiraj na Clipboard';
  TeeMsg_ActionCopy             := '&Kopiraj';
  TeeMsg_ActionPrintHint        := 'Prikaћi pregled grafikona';
  TeeMsg_ActionPrint            := 'Is&pis...';
  TeeMsg_ActionAxesHint         := 'Prikaћi / Sakrij osi';
  TeeMsg_ActionAxes             := '&Osi';
  TeeMsg_ActionGridsHint        := 'Prikaћi / Sakrij linije';
  TeeMsg_ActionGrids            := '&Linije';
  TeeMsg_ActionLegendHint       := 'Prikaћi / Sakrij legendu';
  TeeMsg_ActionLegend           := 'Le&genda';
  TeeMsg_ActionSeriesEditHint   := 'Uredi Serije';
  TeeMsg_ActionSeriesMarksHint  := 'Prikaћi / Sakrij oznake serija';
  TeeMsg_ActionSeriesMarks      := 'Oz&nake';
  TeeMsg_ActionSaveHint         := 'Snimi grafikon';
  TeeMsg_ActionSave             := '&Snimi...';

  TeeMsg_CandleBar              := 'Stupac';
  TeeMsg_CandleNoOpen           := 'Nema otvaranja';
  TeeMsg_CandleNoClose          := 'Nema zatvaranja';
  TeeMsg_NoHigh                 := 'Nema visokog';
  TeeMsg_NoLow                  := 'Nema niskog';
  TeeMsg_ColorRange             := 'Opseg boja';
  TeeMsg_WireFrame              := 'Ћiиani prikaz';
  TeeMsg_DotFrame               := 'Toиkasti prikaz';
  TeeMsg_Positions              := 'Poloћaji';
  TeeMsg_NoGrid                 := 'Nema tablica';
  TeeMsg_NoPoint                := 'Nema toиke';
  TeeMsg_NoLine                 := 'Nema linije';
  TeeMsg_Labels                 := 'Oznake';
  TeeMsg_NoCircle               := 'Nema kruga';
  TeeMsg_Lines                  := 'Linije';
  TeeMsg_Border                 := 'Okvir';

  TeeMsg_SmithResistance      := 'Pasivni otpor';
  TeeMsg_SmithReactance       := 'Reaktivni otpor';

  TeeMsg_Column               := 'Stupac';

  TeeMsg_Separator            := 'Separator';
  TeeMsg_FunnelSegment        := 'Segment ';
  TeeMsg_FunnelSeries         := 'Lijevak';
  TeeMsg_FunnelPercent        := '0.00 %';
  TeeMsg_FunnelExceed         := 'Prelazi kvotu';
  TeeMsg_FunnelWithin         := 'Unutar kvote';
  TeeMsg_FunnelBelow          := 'Ispod kvote';
  TeeMsg_CalendarSeries       := 'Kalendar';
  TeeMsg_DeltaPointSeries     := 'DeltaToиka';
  TeeMsg_ImagePointSeries     := 'SlikaToиka';
  TeeMsg_ImageBarSeries       := 'SlikaStupac';
  TeeMsg_SeriesTextFieldZero  := 'Tekst serije: Indeks polja treba biti veжi od nule.';

  TeeMsg_Origin               := 'Poиetak';
  TeeMsg_Transparency         := 'Prozirnost';
  TeeMsg_Box                  := 'Kutija';
  TeeMsg_ExtrOut              := 'Ekstra Izlaz';
  TeeMsg_MildOut              := 'Blagi Izlaz';
  TeeMsg_PageNumber           := 'Broj strane';
  TeeMsg_TextFile             := 'Tekstualna datoteka';

  TeeMsg_DragPoint            := 'Pomakni toиku';
  TeeMsg_OpportunityValues    := 'Vrijednosti prilike';
  TeeMsg_QuoteValues          := 'Vrijednosti navoda';
end;

Procedure TeeCreateCroatian;
begin
  if not Assigned(TeeCroatianLanguage) then
  begin
    TeeCroatianLanguage:=TLanguageStrings.Create;
    TeeCroatianLanguage.Text:=

'LABELS=Oznake'+NewLine+
'DATASET=Skup podataka'+NewLine+
'ALL RIGHTS RESERVED.=Sva prava zadrћana.'+NewLine+
'APPLY=Prijmeni'+NewLine+
'CLOSE=Zatvori'+NewLine+
'OK=OK'+NewLine+
'OPTIONS=Opcije'+NewLine+
'FORMAT=Format'+NewLine+
'TEXT=Tekst'+NewLine+
'GRADIENT=Preljev'+NewLine+
'SHADOW=Sjena'+NewLine+
'POSITION=Poloћaj'+NewLine+
'LEFT=Lijevo'+NewLine+
'TOP=Gore'+NewLine+
'CUSTOM=Korisniиki'+NewLine+
'PEN=Olovka'+NewLine+
'PATTERN=Uzorak'+NewLine+
'SIZE=Veliиina'+NewLine+
'BEVEL=Reljefni rub'+NewLine+
'INVERTED=Obrnuto'+NewLine+
'INVERTED SCROLL=Obrnuto skrolanje'+NewLine+
'BORDER=Okvir'+NewLine+
'ORIGIN=Ishodiљte'+NewLine+
'USE ORIGIN=Koristi ishodiљte'+NewLine+
'AREA LINES=Linije podruиja'+NewLine+
'AREA=Podruиje'+NewLine+
'COLOR=Boja'+NewLine+
'SERIES=Serija'+NewLine+
'SUM=Zbroj'+NewLine+
'DAY=Dan'+NewLine+
'QUARTER=Tromjeseиje'+NewLine+
'(MAX)=(max)'+NewLine+
'(MIN)=(min)'+NewLine+
'VISIBLE=Vidljivo'+NewLine+
'CURSOR=Kursor'+NewLine+
'GLOBAL=Globalno'+NewLine+
'X=X'+NewLine+
'Y=Y'+NewLine+
'Z=Z'+NewLine+
'3D=3D'+NewLine+
'HORIZ. LINE=Horiz. linija'+NewLine+
'LABEL AND PERCENT=Oznaka i postotak'+NewLine+
'LABEL AND VALUE=Oznaka i vrijednost'+NewLine+
'LABEL AND PERCENT TOTAL=Oznaka i ukupni postotak'+NewLine+
'PERCENT TOTAL=Ukupni postotak'+NewLine+
'MSEC.=msec.'+NewLine+
'SUBTRACT=Oduzmi'+NewLine+
'MULTIPLY=Pomnoћi'+NewLine+
'DIVIDE=Podijeli'+NewLine+
'STAIRS=Zvijezde'+NewLine+
'MOMENTUM=Moment'+NewLine+
'AVERAGE=Prosjek'+NewLine+
'XML=XML'+NewLine+
'HTML TABLE=HTML Tablica'+NewLine+
'EXCEL=Excel'+NewLine+
'NONE=Niљta'+NewLine+
'(NONE)=(Niљta)'+NewLine+
'WIDTH=Љirina'+NewLine+
'HEIGHT=Visina'+NewLine+
'COLOR EACH=Oboji svako'+NewLine+
'STACK=Stog'+NewLine+
'STACKED=Naslagano'+NewLine+
'STACKED 100%=Naslagano do 100%'+NewLine+
'AXIS=Os'+NewLine+
'LENGTH=Duljina'+NewLine+
'CANCEL=Prekini'+NewLine+
'SCROLL=Skrolanje'+NewLine+
'INCREMENT=Prirast'+NewLine+
'VALUE=Vrijednost'+NewLine+
'STYLE=Stil'+NewLine+
'JOIN=Unija'+NewLine+
'AXIS INCREMENT=Prirast osi'+NewLine+
'AXIS MAXIMUM AND MINIMUM=Minimum i maksimum osi'+NewLine+
'% BAR WIDTH=% љirine stupca'+NewLine+
'% BAR OFFSET=% pomaka stupca'+NewLine+
'BAR SIDE MARGINS=Boиne margine stupca'+NewLine+
'AUTO MARK POSITION=Poloћaj aut. oznaka'+NewLine+
'DARK BAR 3D SIDES=Tamne strane 3D stupca'+NewLine+
'MONOCHROME=Crno/bijelo'+NewLine+
'COLORS=Boje'+NewLine+
'DEFAULT=Podrazumijevano'+NewLine+
'MEDIAN=Medijan'+NewLine+
'IMAGE=Slika'+NewLine+
'DAYS=Dani'+NewLine+
'WEEKDAYS=Radni dani'+NewLine+
'TODAY=Danas'+NewLine+
'SUNDAY=Nedjelja'+NewLine+
'MONTHS=Mjeseci'+NewLine+
'LINES=Linije'+NewLine+
'UPPERCASE=Velika slova'+NewLine+
'STICK=Palica'+NewLine+
'CANDLE WIDTH=Љirina svijeжe'+NewLine+
'BAR=Stupac'+NewLine+
'OPEN CLOSE=Otvoreno/zatvoreno'+NewLine+
'DRAW 3D=Crtaj 3D'+NewLine+
'DARK 3D=Tamno 3D'+NewLine+
'SHOW OPEN=Prikaћi otvoreno'+NewLine+
'SHOW CLOSE=Prikaћi zatvoreno'+NewLine+
'UP CLOSE=Zatvoreno gore'+NewLine+
'DOWN CLOSE=Zatvoreno dolje'+NewLine+
'CIRCLED=Kruћno'+NewLine+
'CIRCLE=Krug'+NewLine+
'3 DIMENSIONS=3 dimenzije'+NewLine+
'ROTATION=Rotacija'+NewLine+
'RADIUS=Radijus'+NewLine+
'HOURS=Sati'+NewLine+
'HOUR=Sat'+NewLine+
'MINUTES=Minute'+NewLine+
'SECONDS=Sekunde'+NewLine+
'FONT=Pismo'+NewLine+
'INSIDE=Unutra'+NewLine+
'ROTATED=Rotirano'+NewLine+
'ROMAN=Rimski'+NewLine+
'TRANSPARENCY=Prozirnost'+NewLine+
'DRAW BEHIND=Crtaj iza'+NewLine+
'RANGE=Opseg'+NewLine+
'PALETTE=Paleta'+NewLine+
'STEPS=Koraci'+NewLine+
'GRID=Mreћa'+NewLine+
'GRID SIZE=Veliиina mreћe'+NewLine+
'ALLOW DRAG=Dozvoli povlaиenje'+NewLine+
'AUTOMATIC=Automatski'+NewLine+
'LEVEL=Razina'+NewLine+
'LEVELS POSITION=Poloћaji razina'+NewLine+
'SNAP=Prisloni'+NewLine+
'FOLLOW MOUSE=Slijedi miљa'+NewLine+
'TRANSPARENT=Prozirno'+NewLine+
'ROUND FRAME=Zaobljeni okvir'+NewLine+
'FRAME=Okvir'+NewLine+
'START=Start'+NewLine+
'END=Kraj'+NewLine+
'MIDDLE=Sredina'+NewLine+
'NO MIDDLE=Nema sredine'+NewLine+
'DIRECTION=Smjer'+NewLine+
'DATASOURCE=Izvor podataka'+NewLine+
'AVAILABLE=Dostupno'+NewLine+
'SELECTED=Odabrana'+NewLine+
'CALC=Izraиunaj'+NewLine+
'GROUP BY=Grupiraj po'+NewLine+
'OF=od'+NewLine+
'HOLE %=Rupa %'+NewLine+
'RESET POSITIONS=Resetiraj poziciju'+NewLine+
'MOUSE BUTTON=Tipke miљa'+NewLine+
'ENABLE DRAWING=Ukljuиi crtanje'+NewLine+
'ENABLE SELECT=Ukljuиi odabiranje'+NewLine+
'ORTHOGONAL=Pravokutno'+NewLine+
'ANGLE=Ugao'+NewLine+
'ZOOM TEXT=Uveжanje teksta'+NewLine+
'PERSPECTIVE=Perspektiva'+NewLine+
'ZOOM=Uveжanje'+NewLine+
'ELEVATION=Elevacija'+NewLine+
'BEHIND=Iza'+NewLine+
'AXES=Osi'+NewLine+
'SCALES=Skale'+NewLine+
'TITLE=Naslov'+NewLine+
'TICKS=Crtice'+NewLine+
'MINOR=Najmanji'+NewLine+
'CENTERED=Centrirano'+NewLine+
'CENTER=Centar'+NewLine+
'PATTERN COLOR EDITOR=Editor uzoraka'+NewLine+
'START VALUE=Poиetna vrijednost'+NewLine+
'END VALUE=Krajnja vrijednost'+NewLine+
'COLOR MODE=Reћim boje'+NewLine+
'LINE MODE=Reћim linije'+NewLine+
'HEIGHT 3D=Visina 3D'+NewLine+
'OUTLINE=Obrub'+NewLine+
'PRINT PREVIEW=Pretpregled ispisa'+NewLine+
'ANIMATED=Animirano'+NewLine+
'ALLOW=Dozvoli'+NewLine+
'DASH=Crtica'+NewLine+
'DOT=Toиka'+NewLine+
'DASH DOT DOT=Crtica toиka toиka'+NewLine+
'PALE=Blijedo'+NewLine+
'STRONG=Snaћno'+NewLine+
'WIDTH UNITS=Jedinice љirine'+NewLine+
'FOOT=Podnoћje'+NewLine+
'SUBFOOT=Pot-podnoћje'+NewLine+
'SUBTITLE=Podnaslov'+NewLine+
'LEGEND=Legenda'+NewLine+
'COLON=Kolona'+NewLine+
'AXIS ORIGIN=Poиetak osi'+NewLine+
'UNITS=Jedinice'+NewLine+
'PYRAMID=Piramida'+NewLine+
'DIAMOND=Romb'+NewLine+
'CUBE=Kocka'+NewLine+
'TRIANGLE=Trokut'+NewLine+
'STAR=Zvijezda'+NewLine+
'SQUARE=Kvadrat'+NewLine+
'DOWN TRIANGLE=Trokut dolje'+NewLine+
'SMALL DOT=Mala toиka'+NewLine+
'LOAD=Uиitaj'+NewLine+
'FILE=Datoteka'+NewLine+
'RECTANGLE=Pravokutnik'+NewLine+
'HEADER=Zaglavlje'+NewLine+
'CLEAR=Isprazni'+NewLine+
'ONE HOUR=Jedan sat'+NewLine+
'ONE YEAR=Jedna godina'+NewLine+
'ELLIPSE=Elipsa'+NewLine+
'CONE=Stoћac'+NewLine+
'ARROW=Strelica'+NewLine+
'CYLLINDER=Valjak'+NewLine+
'TIME=Vrijeme'+NewLine+
'BRUSH=Иetka'+NewLine+
'LINE=Linija'+NewLine+
'VERTICAL LINE=Vertikalna linija'+NewLine+
'AXIS ARROWS=Strelice osi'+NewLine+
'MARK TIPS=Oznaиi vrhove'+NewLine+
'DASH DOT=Crtica toиka'+NewLine+
'COLOR BAND=Obojena vrpca'+NewLine+
'COLOR LINE=Obojena linija'+NewLine+
'INVERT. TRIANGLE=Obrn. trokut'+NewLine+
'INVERT. PYRAMID=Obrn. piramida'+NewLine+
'INVERTED PYRAMID=Obrnuta piramida'+NewLine+
'SERIES DATASOURCE TEXT EDITOR=Tekstualni editor izvora podataka serije'+NewLine+
'SOLID=Ispunjeno'+NewLine+
'WIREFRAME=Ћiиano'+NewLine+
'DOTFRAME=Toиkasto'+NewLine+
'SIDE BRUSH=Boиna иetka'+NewLine+
'SIDE=Strana'+NewLine+
'SIDE ALL=Sve strane'+NewLine+
'ROTATE=Rotiraj'+NewLine+
'SMOOTH PALETTE=Glatka paleta'+NewLine+
'CHART TOOLS GALLERY=Galerija alata grafikona'+NewLine+
'ADD=Dodaj'+NewLine+
'BORDER EDITOR=Editor okvira'+NewLine+
'DRAWING MODE=Reћim crtanja'+NewLine+
'CLOSE CIRCLE=Zatvoreni krug'+NewLine+
'PICTURE=Slika'+NewLine+
'NATIVE=Prirodno'+NewLine+
'DATA=Podaci'+NewLine+
'KEEP ASPECT RATIO=Saиuvaj proporcije'+NewLine+
'COPY=Kopiraj'+NewLine+
'SAVE=Snimi'+NewLine+
'SEND=Poљalji'+NewLine+
'INCLUDE SERIES DATA=Ukljuиi podatke serije'+NewLine+
'FILE SIZE=Veliиina datoteke'+NewLine+
'INCLUDE=Ukljuиi'+NewLine+
'POINT INDEX=Indeks toиke'+NewLine+
'POINT LABELS=Oznaka toиke'+NewLine+
'DELIMITER=Graniиnik'+NewLine+
'DEPTH=Dubina'+NewLine+
'COMPRESSION LEVEL=Razina kompresije'+NewLine+
'COMPRESSION=Kompresija'+NewLine+
'PATTERNS=Uzorci'+NewLine+
'LABEL=Oznaka'+NewLine+
'GROUP SLICES=Grupiraj komada'+NewLine+
'EXPLODE BIGGEST=Izdvoji najveжi'+NewLine+
'TOTAL ANGLE=Ukupan kut'+NewLine+
'HORIZ. SIZE=Horiz. veliиina'+NewLine+
'VERT. SIZE=Vert. veliиina'+NewLine+
'SHAPES=Oblici'+NewLine+
'INFLATE MARGINS=Uveжaj margine'+NewLine+
'QUALITY=Kvaliteta'+NewLine+
'SPEED=Brzina'+NewLine+
'% QUALITY=% Kvalitete'+NewLine+
'GRAY SCALE=Siva skala'+NewLine+
'PERFORMANCE=Performanse'+NewLine+
'BROWSE=Pregledaj'+NewLine+
'TILED=Mozaik'+NewLine+
'HIGH=Visoko'+NewLine+
'LOW=Nisko'+NewLine+
'DATABASE CHART=Grafikon baze podataka'+NewLine+
'NON DATABASE CHART=Grafikon bez baze podataka'+NewLine+
'HELP=Pomoж'+NewLine+
'NEXT >=Naprijed >'+NewLine+
'< BACK=< Natrag'+NewLine+
'TEECHART WIZARD=TeeChart иarobnjak'+NewLine+
'PERCENT=Postotak'+NewLine+
'PIXELS=Toиke'+NewLine+
'ERROR WIDTH=Љirina greљke'+NewLine+
'ENHANCED=Poboljљano'+NewLine+
'VISIBLE WALLS=Vidljivi zidovi'+NewLine+
'ACTIVE=Aktivno'+NewLine+
'DELETE=Briљi'+NewLine+
'ALIGNMENT=Poravnanje'+NewLine+
'ADJUST FRAME=Prilagodi okvir'+NewLine+
'HORIZONTAL=Horizontalno'+NewLine+
'VERTICAL=Vertikalno'+NewLine+
'VERTICAL POSITION=Vertikalna pozicija'+NewLine+
'NUMBER=Broj'+NewLine+
'LEVELS=Razine'+NewLine+
'OVERLAP=Prekrivanje'+NewLine+
'STACK 100%=Stog 100%'+NewLine+ 
'MOVE=Pomakni'+NewLine+
'CLICK=Klik'+NewLine+
'DELAY=Odgoda'+NewLine+
'DRAW LINE=Crtaj liniju'+NewLine+
'FUNCTIONS=Funkcije'+NewLine+
'SOURCE SERIES=Serije-izvori'+NewLine+
'ABOVE=Iznad'+NewLine+
'BELOW=Ispod'+NewLine+
'Dif. Limit=Raz. limita'+NewLine+
'WITHIN=iz'+NewLine+
'EXTENDED=Proљireno'+NewLine+
'STANDARD=Standardno'+NewLine+
'STATS=Statistika'+NewLine+
'FINANCIAL=Financijsko'+NewLine+
'OTHER=Ostalo'+NewLine+
'TEECHART GALLERY=TeeChart galerija'+NewLine+
'CONNECTING LINES=Povezujuжe linije'+NewLine+
'REDUCTION=Smanjenje'+NewLine+
'LIGHT=Svjetlo'+NewLine+
'INTENSITY=Intenzitet'+NewLine+
'FONT OUTLINES=Obrub pisma'+NewLine+
'SMOOTH SHADING=Glatko sjenиenje'+NewLine+
'AMBIENT LIGHT=Svjetlo okoline'+NewLine+
'MOUSE ACTION=Akcija miљa'+NewLine+
'CLOCKWISE=U smjeru kazaljke'+NewLine+
'ANGLE INCREMENT=Prirast kuta'+NewLine+
'RADIUS INCREMENT=Prirast polumjera'+NewLine+
'PRINTER=Pisaи'+NewLine+
'SETUP=Podeљavanje'+NewLine+
'ORIENTATION=Orijentacija'+NewLine+
'PORTRAIT=Portret'+NewLine+
'LANDSCAPE=Krajolik'+NewLine+
'MARGINS (%)=Margine (%)'+NewLine+
'MARGINS=Margine'+NewLine+
'DETAIL=Detalji'+NewLine+
'MORE=Viљe'+NewLine+
'PROPORTIONAL=Proporcionalno'+NewLine+
'VIEW MARGINS=Pogledaj margine'+NewLine+
'RESET MARGINS=Resetiraj margine'+NewLine+
'PRINT=Ispiљi'+NewLine+
'TEEPREVIEW EDITOR=Editor Tee predpregleda'+NewLine+
'ALLOW MOVE=Dozvoli pomicanje'+NewLine+
'ALLOW RESIZE=Dozvoli promjenu veliиine'+NewLine+
'SHOW IMAGE=Prikaћi sliku'+NewLine+
'DRAG IMAGE=Pomakni sliku'+NewLine+
'AS BITMAP=kao bitmapa'+NewLine+
'SIZE %=Veliиina %'+NewLine+
'FIELDS=Polja'+NewLine+
'SOURCE=Izvor'+NewLine+
'SEPARATOR=Separator'+NewLine+
'NUMBER OF HEADER LINES=Broj linija zaglavlja'+NewLine+
'COMMA=Zarez'+NewLine+
'EDITING=Ureрivanje'+NewLine+
'TAB=Tabulator'+NewLine+
'SPACE=Razmak'+NewLine+
'ROUND RECTANGLE=Zaobljeni pravokutnik'+NewLine+
'BOTTOM=Na dnu'+NewLine+
'RIGHT=Desno'+NewLine+
'C PEN=C olovka'+NewLine+
'R PEN=R olovka'+NewLine+
'C LABELS=C oznake'+NewLine+
'R LABELS=R oznake'+NewLine+
'MULTIPLE BAR=Viљestruki stupac'+NewLine+
'MULTIPLE AREAS=Viљestruko podruиje'+NewLine+
'STACK GROUP=Grupa stoga'+NewLine+
'BOTH=Oba'+NewLine+
'BACK DIAGONAL=Dijagonalno nazad'+NewLine+
'B.DIAGONAL=Dijag. nazad'+NewLine+
'DIAG.CROSS=Diag. kriћ'+NewLine+
'WHISKER=Brkovi'+NewLine+
'CROSS=Kriћ'+NewLine+
'DIAGONAL CROSS=Dijagonalni kriћ'+NewLine+
'LEFT RIGHT=Lijevo desno'+NewLine+
'RIGHT LEFT=Desno lijevo'+NewLine+
'FROM CENTER=Iz centra'+NewLine+
'FROM TOP LEFT=Iz gornjeg lijevog ugla'+NewLine+
'FROM BOTTOM LEFT=Iz donjeg lijevog ugla'+NewLine+
'SHOW WEEKDAYS=Prikaћi radne dane'+NewLine+
'SHOW MONTHS=Prikaћi mjesece'+NewLine+
'SHOW PREVIOUS BUTTON=Prikaћi prethodnu tipku'+NewLine+
'SHOW NEXT BUTTON=Prikaћi sljedeжu tipku'+NewLine+
'TRAILING DAYS=Preostali dani'+NewLine+
'SHOW TODAY=Prikaћi danas'+NewLine+
'TRAILING=Preostali'+NewLine+
'LOWERED=Sniћeno'+NewLine+
'RAISED=Poviљeno'+NewLine+
'HORIZ. OFFSET=Horiz. pomak'+NewLine+
'VERT. OFFSET=Vert. pomak'+NewLine+
'INNER=Unutra'+NewLine+
'LEN=Duћina'+NewLine+
'AT LABELS ONLY=Samo na oznakama'+NewLine+
'MAXIMUM=Maksimum'+NewLine+
'MINIMUM=Minimum'+NewLine+
'CHANGE=Promijeni'+NewLine+
'LOGARITHMIC=Logaritamski'+NewLine+
'LOG BASE=Baza log.'+NewLine+
'DESIRED INCREMENT=Ћeljeni prirast'+NewLine+
'(INCREMENT)=(Prirast)'+NewLine+
'MULTI-LINE=Viљestruko-linijski'+NewLine+
'MULTI LINE=Viљestruka linija'+NewLine+
'RESIZE CHART=Promijeni veliиinu grafikona'+NewLine+
'X AND PERCENT=X i postotak'+NewLine+
'X AND VALUE=X i vrijednost'+NewLine+
'RIGHT PERCENT=Desni postotak'+NewLine+
'LEFT PERCENT=Lijevi postotak'+NewLine+
'LEFT VALUE=Lijeva vrijednost'+NewLine+
'RIGHT VALUE=Desna vrijednost'+NewLine+
'PLAIN=Иist'+NewLine+
'LAST VALUES=Posljednja vrijednost'+NewLine+
'SERIES VALUES=Vrijednosti serija'+NewLine+
'SERIES NAMES=Imena serija'+NewLine+
'NEW=Novo'+NewLine+
'EDIT=Uredi'+NewLine+
'PANEL COLOR=Boja panela'+NewLine+
'TOP BOTTOM=Gore dolje'+NewLine+
'BOTTOM TOP=Dolje gore'+NewLine+
'DEFAULT ALIGNMENT=Podrazumijevano poravnanje'+NewLine+
'EXPONENTIAL=Eksponencijal'+NewLine+
'LABELS FORMAT=Format oznaka'+NewLine+
'MIN. SEPARATION %=Min. odvajanje %'+NewLine+
'YEAR=Godina'+NewLine+
'MONTH=Mjesec'+NewLine+
'WEEK=Tjedan'+NewLine+
'WEEKDAY=Radni dan'+NewLine+
'MARK=Oznaka'+NewLine+ 
'ROUND FIRST=Zaokruћi prvi'+NewLine+
'LABEL ON AXIS=Oznaka na osi'+NewLine+
'COUNT=Broj'+NewLine+
'POSITION %=Pozicija %'+NewLine+
'START %=Start %'+NewLine+
'END %=Kraj %'+NewLine+
'OTHER SIDE=Druga strana'+NewLine+
'INTER-CHAR SPACING=Razmak meрu znakovima'+NewLine+
'VERT. SPACING=Vertikalni razmak'+NewLine+
'POSITION OFFSET %=Pomak poloћaja %'+NewLine+
'GENERAL=Opжenito'+NewLine+
'MANUAL=Ruиno'+NewLine+
'PERSISTENT=Stalno'+NewLine+
'PANEL=Panel'+NewLine+
'ALIAS=Alias'+NewLine+
'2D=2D'+NewLine+
'ADX=ADX'+NewLine+
'BOLLINGER=Bollingerova vrpca'+NewLine+  
'TEEOPENGL EDITOR=OpenGL Editor'+NewLine+
'FONT 3D DEPTH=Dubina 3D pisma'+NewLine+
'NORMAL=Normalno'+NewLine+
'TEEFONT EDITOR=Editor pisma'+NewLine+
'CLIP POINTS=Toиke spoja'+NewLine+ //clip=spoj? toиke rezanja?
'CLIPPED=Spojeno'+NewLine+
'3D %=3D %'+NewLine+
'QUANTIZE=Kvantiziraj'+NewLine+
'QUANTIZE 256=Kvantiziraj 256'+NewLine+
'DITHER=Dither'+NewLine+
'VERTICAL SMALL=Vert. malo'+NewLine+
'HORIZ. SMALL=Horiz. malo'+NewLine+
'DIAG. SMALL=Dijag. malo'+NewLine+
'BACK DIAG. SMALL=Dijag. obrnuto malo'+NewLine+
'DIAG. CROSS SMALL=Dijag. kriћno malo'+NewLine+
'MINIMUM PIXELS=Minimalno piksela'+NewLine+
'ALLOW SCROLL=Dozvoli skrolanje'+NewLine+ 
'SWAP=Zamijeni'+NewLine+
'GRADIENT EDITOR=Editor preljeva'+NewLine+
'TEXT STYLE=Stil teksta'+NewLine+
'DIVIDING LINES=Linije podjele'+NewLine+
'SYMBOLS=Simboli'+NewLine+
'CHECK BOXES=Check box-ovi'+NewLine+
'FONT SERIES COLOR=Boja pisma serije'+NewLine+
'LEGEND STYLE=Stil legende'+NewLine+
'POINTS PER PAGE=Toиaka po stranici'+NewLine+
'SCALE LAST PAGE=Skaliraj zadnju stranicu'+NewLine+
'CURRENT PAGE LEGEND=Legenda trenutne stranice'+NewLine+
'BACKGROUND=Pozadina'+NewLine+
'BACK IMAGE=Pozadinska slika'+NewLine+
'STRETCH=Razvuci'+NewLine+
'TILE=Mozaik'+NewLine+
'BORDERS=Okviri'+NewLine+
'CALCULATE EVERY=Izraиunaj svaki'+NewLine+
'NUMBER OF POINTS=Broj toиaka'+NewLine+
'RANGE OF VALUES=Raspon vrijednosti'+NewLine+
'FIRST=Prvi'+NewLine+
'LAST=Posljednji'+NewLine+
'ALL POINTS=Sve toиke'+NewLine+
'DATA SOURCE=Izvor podataka'+NewLine+
'WALLS=Zidovi'+NewLine+
'PAGING=Straniиenje'+NewLine+
'CLONE=Duplikat'+NewLine+
'TITLES=Naslovi'+NewLine+
'TOOLS=Alati'+NewLine+
'EXPORT=Izvoz'+NewLine+
'CHART=Grafikon'+NewLine+
'BACK=Natrag'+NewLine+
'LEFT AND RIGHT=Lijevo i desno'+NewLine+
'SELECT A CHART STYLE=Izaberi stil grafikona'+NewLine+
'SELECT A DATABASE TABLE=Izaberi tablicu baze'+NewLine+
'TABLE=Tablica'+NewLine+
'SELECT THE DESIRED FIELDS TO CHART=Izaberi ћeljena polja za grafikon'+NewLine+
'SELECT A TEXT LABELS FIELD=Izaberi polje tekstualnih oznaka'+NewLine+
'CHOOSE THE DESIRED CHART TYPE=Izaberi ћeljeni tip grafikona'+NewLine+
'CHART PREVIEW=Pretpregled grafikona'+NewLine+
'SHOW LEGEND=Prikaћi legendu'+NewLine+
'SHOW MARKS=Prikaћi oznake'+NewLine+
'FINISH=Zavrљi'+NewLine+
'RANDOM=Sluиajno'+NewLine+
'DRAW EVERY=Crtaj svaki'+NewLine+
'ARROWS=Strelice'+NewLine+
'ASCENDING=Rastuжe'+NewLine+
'DESCENDING=Opadajuжe'+NewLine+
'VERTICAL AXIS=Vertikalna os'+NewLine+
'DATETIME=DatumSat'+NewLine+
'TOP AND BOTTOM=Gornji i donji'+NewLine+
'HORIZONTAL AXIS=Horizontalna os'+NewLine+
'PERCENTS=Postoci'+NewLine+
'VALUES=Vrijednosti'+NewLine+
'FORMATS=Formati'+NewLine+
'SHOW IN LEGEND=Prikaћi u legendi'+NewLine+
'SORT=Redoslijed'+NewLine+
'MARKS=Oznake'+NewLine+
'BEVEL INNER=Unutarnji reljefni rub'+NewLine+
'BEVEL OUTER=Vanjski reljefni rub'+NewLine+
'PANEL EDITOR=Editor panela'+NewLine+
'CONTINUOUS=Nastavljeno'+NewLine+
'HORIZ. ALIGNMENT=Horiz. poravnanje'+NewLine+
'EXPORT CHART=Izvoz grafikona'+NewLine+
'BELOW %=Ispod %'+NewLine+
'BELOW VALUE=Ispod vrijednosti'+NewLine+
'NEAREST POINT=Najbliћa taиka'+NewLine+
'DRAG MARKS=Pomakni naslove'+NewLine+
'TEECHART PRINT PREVIEW=Pretpregled ispisa'+NewLine+
'X VALUE=Vrijednost X'+NewLine+
'X AND Y VALUES=Vrijednosti X i Y'+NewLine+
'SHININESS=Sjaj'+NewLine+
'ALL SERIES VISIBLE=Sve serije vidljive'+NewLine+
'MARGIN=Margina'+NewLine+
'DIAGONAL=Dijagonala'+NewLine+
'LEFT TOP=Lijevo gore'+NewLine+
'LEFT BOTTOM=Lijevo dole'+NewLine+
'RIGHT TOP=Desno gore'+NewLine+
'RIGHT BOTTOM=Desno dole'+NewLine+
'EXACT DATE TIME=Toиan DatumSat'+NewLine+
'RECT. GRADIENT=Gradijent'+NewLine+
'CROSS SMALL=Kriћno malo'+NewLine+
'AVG=Prosjek'+NewLine+
'FUNCTION=Funkcija'+NewLine+
'AUTO=Auto'+NewLine+
'ONE MILLISECOND=Jedna milisekunda'+NewLine+
'ONE SECOND=Jedna sekunda'+NewLine+
'FIVE SECONDS=Pet sekundi'+NewLine+
'TEN SECONDS=Deset sekundi'+NewLine+
'FIFTEEN SECONDS=Petnaest sekundi'+NewLine+
'THIRTY SECONDS=Trideset sekundi'+NewLine+
'ONE MINUTE=Jedna minuta'+NewLine+
'FIVE MINUTES=Pet minuta'+NewLine+
'TEN MINUTES=Deset minuta'+NewLine+
'FIFTEEN MINUTES=Petnaest minuta'+NewLine+
'THIRTY MINUTES=Trideset minuta'+NewLine+
'ONE HOUR=Jedan sat'+NewLine+ //this line also stated 'TWO HOURS', I thought this was in error so I changed it to 'ONE HOUR'. FS.
'TWO HOURS=Dva sata'+NewLine+
'SIX HOURS=Љest sati'+NewLine+
'TWELVE HOURS=Dvanaest sati'+NewLine+
'ONE DAY=Jedan dan'+NewLine+
'TWO DAYS=Dva dana'+NewLine+
'THREE DAYS=Tri dana'+NewLine+
'ONE WEEK=Jedan tjedan'+NewLine+
'HALF MONTH=Pola mjeseca'+NewLine+
'ONE MONTH=Jedan mjesec'+NewLine+
'TWO MONTHS=Dva mjeseca'+NewLine+
'THREE MONTHS=Tri mjeseca'+NewLine+
'FOUR MONTHS=Иetiri mjeseca'+NewLine+
'SIX MONTHS=Љest mjeseci'+NewLine+
'IRREGULAR=Nepravilno'+NewLine+
'CLICKABLE=Dopustiti klik'+NewLine+
'ROUND=Zaokruћiti'+NewLine+
'FLAT=Ravno'+NewLine+
'PIE=Torta'+NewLine+
'HORIZ. BAR=Horiz. stupac'+NewLine+
'BUBBLE=Balon'+NewLine+
'SHAPE=Oblik'+NewLine+
'POINT=Toиka'+NewLine+
'FAST LINE=Brza linija'+NewLine+
'CANDLE=Svijeжa'+NewLine+
'VOLUME=Volumen'+NewLine+
'HORIZ LINE=Horiz. linija'+NewLine+
'SURFACE=Povrљina'+NewLine+
'LEFT AXIS=Lijeva os'+NewLine+
'RIGHT AXIS=Desna os'+NewLine+
'TOP AXIS=Gornja os'+NewLine+
'BOTTOM AXIS=Donja os'+NewLine+
'CHANGE SERIES TITLE=Promijeni natpise serija'+NewLine+
'DELETE %S ?=Briљi %s ?'+NewLine+
'DESIRED %S INCREMENT=Ћeljeni %s priraљtaj'+NewLine+
'INCORRECT VALUE. REASON: %S=Netoиna vrednost. Razlog: %s'+NewLine+
'FillSampleValues NumValues must be > 0=Popunjene sluиajne vrijednosti trebaju biti veжe od 0.'+NewLine+
'VISIT OUR WEB SITE !=Posjetite naљu Web stranicu!'+NewLine+
'SHOW PAGE NUMBER=Prikaћi broj stranice'+NewLine+
'PAGE NUMBER=Broj stranice'+NewLine+
'PAGE %D OF %D=Stranica %d od %d'+NewLine+
'TEECHART LANGUAGES=TeeChart jezici'+NewLine+
'CHOOSE A LANGUAGE=Izaberi jezik'+NewLine+
'SELECT ALL=Odaberi sve'+NewLine+
'MOVE UP=Pomakni gore'+NewLine+
'MOVE DOWN=Pomakni dole'+NewLine+
'DRAW ALL=Iscrtaj sve'+NewLine+
'TEXT FILE=Tekstualna datoteka'+NewLine+
'IMAG. SYMBOL=Imag. simbol'+NewLine+
'DRAG REPAINT=Iscrtavanje povlaиenja'+NewLine+
'NO LIMIT DRAG=Povlaиenje bez ograniиenja'+NewLine+ 
'PERIOD=Period'+NewLine+
'UP=Gore'+NewLine+
'DOWN=Dolje'+NewLine+
'SHADOW EDITOR=Editor sjene'+NewLine+
'CALLOUT=Strip-balon'+NewLine+
'TEXT ALIGNMENT=Poravnavanje teksta'+NewLine+
'DISTANCE=Udaljenost'+NewLine+
'ARROW HEAD=Glava strelice'+NewLine+
'POINTER=Pokazivaи'+NewLine+
'AVAILABLE LANGUAGES=Dostupni jezici'+NewLine+
'CALCULATE USING=Izraиunaj koristeжi'+NewLine+
'EVERY NUMBER OF POINTS=Svaki broj toиaka'+NewLine+
'EVERY RANGE=Svaki raspon'+NewLine+
'INCLUDE NULL VALUES=Ukljuиujuжi Null vrijednosti'+NewLine+
'DATE=Datum'+NewLine+
'ENTER DATE=Unesi datum'+NewLine+
'ENTER TIME=Unesi vrijeme'+NewLine+
'BEVEL SIZE=Veliиina reljefnog ruba'+NewLine+
'CYLINDER=Valjak'+NewLine+
'DEVIATION=Odstupanje'+NewLine+
'UPPER=Gornji'+NewLine+
'LOWER=Donji'+NewLine+
'FILL 80%=Popuni 80%'+NewLine+
'FILL 60%=Popuni 60%'+NewLine+
'FILL 40%=Popuni 40%'+NewLine+
'FILL 20%=Popuni 20%'+NewLine+
'FILL 10%=Popuni 10%'+NewLine+
'ZIG ZAG=Cik-Cak'+NewLine+
'NOTHING=Niљta'+NewLine+
'LEFT TRIANGLE=Lijevi trokut'+NewLine+
'RIGHT TRIANGLE=Desni trokut'+NewLine+
'CONSTANT=Konstanta'+NewLine+
'SHOW LABELS=Prikaћi oznake'+NewLine+
'SHOW COLORS=Prikaћi boje'+NewLine+
'XYZ SERIES=Serija XYZ'+NewLine+
'SHOW X VALUES=Prikaћi X vrijednosti'+NewLine+
'DELETE ROW=Obriљi red'+NewLine+
'VOLUME SERIES=Volumna serija'+NewLine+
'ACCUMULATE=Akumuliraj'+NewLine+
'SINGLE=Jednostruko'+NewLine+
'REMOVE CUSTOM COLORS=Ukloni korisniиke boje'+NewLine+
'STEP=Korak'+NewLine+
'USE PALETTE MINIMUM=Koristi minimum palete'+NewLine+
'AXIS MAXIMUM=Maksimum osi'+NewLine+
'AXIS CENTER=Srediљte osi'+NewLine+
'AXIS MINIMUM=Minimum osi'+NewLine+
'DAILY (NONE)=Dnevno (niљta)'+NewLine+
'WEEKLY=Tjedno'+NewLine+
'MONTHLY=Mjeseиno'+NewLine+
'BI-MONTHLY=Dvomjeseиno'+NewLine+
'QUARTERLY=Tromjeseиno'+NewLine+
'YEARLY=Godiљnje'+NewLine+
'DATETIME PERIOD=DatumSat period'+NewLine+
'SMOOTH=Glatko'+NewLine+
'INTERPOLATE=Interpoliraj'+NewLine+
'START X=Start X'+NewLine+
'NUM. POINTS=Broj toиaka'+NewLine+
'COLOR EACH LINE=Oboji svaku liniju'+NewLine+
'CASE SENSITIVE=Pazi na velika/mala slova'+NewLine+
'SORT BY=Sortiraj po'+NewLine+
'CALCULATION=Izraиun'+NewLine+
'GROUP=Grupiraj'+NewLine+
'DRAG STYLE=Stil povlaиenja'+NewLine+
'WEIGHT=Teћina'+NewLine+
'EDIT LEGEND=Uredi legendu'+NewLine+
'IGNORE NULLS=Ignoriraj Null-ove'+NewLine+
'OFFSET=Pomak'+NewLine+
'LIGHT 0=Svjetlo 0'+NewLine+
'LIGHT 1=Svjetlo 1'+NewLine+
'LIGHT 2=Svjetlo 2'+NewLine+
'DRAW STYLE=Stil crtanja'+NewLine+
'POINTS=Toиke'+NewLine+
'DEFAULT BORDER=Podrazumijevani okvir'+NewLine+
'SQUARED=Kvadratno'+NewLine+
'SEPARATION=Razdvajanje'+NewLine+
'ROUND BORDER=Zakrivljeni rubovi'+NewLine+
'NUMBER OF SAMPLE VALUES=Broj sluиajnih vrijednosti'+NewLine+
'DIF. LIMIT=Dif. limit'+NewLine+
'RESIZE PIXELS TOLERANCE=Promijeni toleranciju piksela'+NewLine+
'FULL REPAINT=Potpuno iscrtavanje'+NewLine+
'END POINT=Krajnja toиka'+NewLine+
'BAND 1=Traka 1'+NewLine+
'BAND 2=Traka 2'+NewLine+
'GRID 3D SERIES=Serija 3D-mreћa'+NewLine+
'TRANSPOSE NOW=Preuredi odmah'+NewLine+
'PERIOD 1=Period 1'+NewLine+
'PERIOD 2=Period 2'+NewLine+
'PERIOD 3=Period 3'+NewLine+
'HISTOGRAM=Histogram'+NewLine+
'EXP. LINE=Eksp. linija'+NewLine+
'MACD=MACD'+NewLine+
'WEIGHTED=Pridjeljene teћine'+NewLine+
'WEIGHTED BY INDEX=Pridjeljene teћine po indeksu'+NewLine+
'DARK BORDER=Tamni rub'+NewLine+
'PIE SERIES=Serija torta'+NewLine+
'FOCUS=Fokus'+NewLine+
'EXPLODE=Razdvoji'+NewLine+
'BOX SIZE=Veliиina kutije'+NewLine+
'REVERSAL AMOUNT=Inverzna suma'+NewLine+
'PERCENTAGE=Postotak'+NewLine+
'COMPLETE R.M.S.=Иitav R.M.S.'+NewLine+
'BUTTON=Tipka'+NewLine+
'ALL=Sve'+NewLine+
'START AT MIN. VALUE=Start od min. vrijednosti'+NewLine+
'EXECUTE !=Izvrљi !'+NewLine+
'WEB URL=Web URL'+NewLine+
'FACTOR=Faktor'+NewLine+
'SELF STACK=Naslaћi se'+NewLine+
'SIDE LINES=Boиne linije'+NewLine+
'CHART FROM TEMPLATE (*.TEE FILE)=Grafikon po predloљku (*.TEE datoteka)'+NewLine+
'OPEN TEECHART TEMPLATE FILE FROM=Otvori TeeChart datoteku predloљka iz'+NewLine+
'EXPORT DIALOG=Dijalog izvoza'+NewLine+
'BINARY=Binarno'+NewLine+
'POINT COLORS=Boje toиaka'+NewLine+
'OUTLINE GRADIENT=Preljev obruba'+NewLine+
'CLOSE LOCATION VALUE=Vrijednost bliske lokacije'+NewLine+
'COMMODITY CHANNEL INDEX=Indeks robnog kanala'+NewLine+
'CROSS POINTS=Toиke kriћanja'+NewLine+
'ON BALANCE VOLUME=Na koliиinu bilance'+NewLine+
'SMOOTHING=Ravnomjernost'+NewLine+ //?
'TREND=Trend'+NewLine+
'VOLUME OSCILLATOR=Oscilator koliиine'+NewLine+
'BALANCE=Bilanca'+NewLine+
'RADIAL OFFSET=Radijalni pomak'+NewLine+
'RADIAL=Radijalno'+NewLine+
'COVER=Pokrij'+NewLine+
'ARROW WIDTH=Љirina strelice'+NewLine+
'ARROW HEIGHT=Duћina strelice'+NewLine+
'DEFAULT COLOR=Podrazum. boja'+NewLine+
'VALUE SOURCE=Izvor vrijednosti'
;
  end;
end;

Procedure TeeSetCroatian;
begin
  TeeCreateCroatian;
  TeeLanguage:=TeeCroatianLanguage;
  TeeCroatianConstants;
  TeeLanguageHotKeyAtEnd:=False;
end;

initialization
finalization
  FreeAndNil(TeeCroatianLanguage);
end.


