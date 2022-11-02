//Fran Supek - comments (last update: 3-Jun-2004)
//mark = oznaka; label = oznaka? uvesti razlièite termine (label:natpis,etiketa; mark:znak)
//stack = stog (alternative: slog, slagalina, hrpa); glagol=složiti (alt: naslagati)
//poravnavanje ili poravnanje?
//scroll = skrolati? skrolanje? (bolje od "pomicanje", to je nedovoljno specifièno)
//bevel = izdignuti rub?
//explode, exploded = razdvoji, razdvojeno (cijelu tortu) ili izdvoji, izdvojeno (jedan komad)
//bar = stupac; alternative: stup, kolona, traka, pravokutnik
//cylinder = valjak; conus = stožac
//drag = povlaèenje; alt: vuèenje, vuèa, potezanje
//transpose = preuredi; alt: razmjesti?
//native = prirodno; alt: uroðeno(?), normalno, osnovno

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
  TeeMsg_LegendFirstValue   :='Prva vrijednost legende mora biti veæa od 0';
  TeeMsg_LegendColorWidth   :='Obojeni dio legende mora biti širi od 0 %';
  TeeMsg_SeriesSetDataSource:='Ne postoji graf za provjeru valjanosti izvora podataka';
  TeeMsg_SeriesInvDataSource:='Ne postoji valjani izvor podataka: %s';
  TeeMsg_AxisLogDateTime    :='DatumSat os ne može biti logaritamska';
  TeeMsg_AxisLogNotPositive :='Min i Max vrijednost logaritamske osi trebaju biti veæe ili jednake 0';
  TeeMsg_AxisLabelSep       :='Odvajanje oznaka mora biti veæe od 0 %';
  TeeMsg_AxisIncrementNeg   :='Prirast osi mora biti veæi ili jednak 0';
  TeeMsg_AxisMinMax         :='Minimalna vrijednost osi mora biti manja ili jednaka maksimalnoj vrijednosti';
  TeeMsg_AxisMaxMin         :='Maksimalna vrijednost osi mora biti veæa ili jednaka minimalnoj vrijednosti';
  TeeMsg_AxisLogBase        :='Baza logaritamske osi treba biti veæa ili jednaka 2';
  TeeMsg_MaxPointsPerPage   :='Maksimalni broj toèaka po strani mora biti veæi ili jednak 0';
  TeeMsg_CircularSeries     :='Cirkularne ovisnosti izmeðu serija nisu dozvoljene';

  TeeMsg_DefaultPercentOf   :='%s od %s';
  TeeMsg_DefaultPercentOf2  :='%s'+NewLine+'od %s';
  TeeMsg_DefPercentFormat   :='##0,## %';
  TeeMsg_DefValueFormat     :='#.##0,###';
  TeeMsg_DefLogValueFormat  :='#,0 "x10" E+0';
  TeeMsg_AxisTitle          :='Naziv osi';
  TeeMsg_AxisLabels         :='Oznake osi';
  TeeMsg_RefreshInterval    :='Interval osvježavanja mora biti izmeðu 0 i 60';
  TeeMsg_SeriesParentNoSelf :='Series.ParentChart nije self!';
  TeeMsg_GalleryLine        :='Linija';
  TeeMsg_GalleryPoint       :='Toèka';
  TeeMsg_GalleryArea        :='Podruèje';
  TeeMsg_GalleryBar         :='Stupac';
  TeeMsg_GalleryHorizBar    :='Horiz. stupac';
  TeeMsg_Stack              :='Red';
  TeeMsg_GalleryPie         :='Torta';
  TeeMsg_GalleryCircled     :='Kružno';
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
  TeeMsg_Editing            :='Ureðivanje %s';

  TeeMsg_GalleryStandard    :='Standardno';
  TeeMsg_GalleryExtended    :='Prošireno';
  TeeMsg_GalleryFunctions   :='Funkcije';

  TeeMsg_EditChart          :='U&reðivanje grafikona...';
  TeeMsg_PrintPreview       :='&Pretpregled ispisa...';
  TeeMsg_ExportChart        :='I&zvoz grafikona...';
  TeeMsg_CustomAxes         :='Korisnièke osi...';

  TeeMsg_InvalidEditorClass :='%s: Nepostojeæa klasa Editora: %s';
  TeeMsg_MissingEditorClass :='%s: nema dijaloga Editora';

  TeeMsg_GalleryArrow       :='Strelica';

  TeeMsg_ExpFinish          :='&Završi';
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

  TeeMsg_SureToDelete       :='Briši %s ?';
  TeeMsg_DateTimeFormat     :='DatumSat format:';
  TeeMsg_Default            :='Podrazumijevano';
  TeeMsg_ValuesFormat       :='Format vrijednosti:';
  TeeMsg_Maximum            :='Maksimum';
  TeeMsg_Minimum            :='Minimum';
  TeeMsg_DesiredIncrement   :='Željeni %s prirast';

  TeeMsg_IncorrectMaxMinValue:='Netoèna vrijednost. Razlog: %s';
  TeeMsg_EnterDateTime      :='Unesi [Broj dana] '+TeeMsg_HHNNSS;

  TeeMsg_SureToApply        :='Primjeni promjene ?';
  TeeMsg_SelectedSeries     :='(Oznaèene serije)';
  TeeMsg_RefreshData        :='&Osvježi podatke';

  TeeMsg_DefaultFontSize    :={$IFDEF LINUX}'10'{$ELSE}'8'{$ENDIF};
  TeeMsg_DefaultEditorSize  :='414';
  TeeMsg_FunctionAdd        :='Dodaj';
  TeeMsg_FunctionSubtract   :='Oduzmi';
  TeeMsg_FunctionMultiply   :='Pomnoži';
  TeeMsg_FunctionDivide     :='Podijeli';
  TeeMsg_FunctionHigh       :='Najviše';
  TeeMsg_FunctionLow        :='Najniže';
  TeeMsg_FunctionAverage    :='Prosjek';

  TeeMsg_GalleryShape       :='Oblik';
  TeeMsg_GalleryBubble      :='Balon';
  TeeMsg_FunctionNone       :='Kopiraj';

  TeeMsg_None               :='(ništa)';

  TeeMsg_PrivateDeclarations:='{ Privatne deklaracije }';
  TeeMsg_PublicDeclarations :='{ Javne deklaracije }';
  TeeMsg_DefaultFontName    :=TeeMsg_DefaultEngFontName;

  TeeMsg_CheckPointerSize   :='Velièina pokazivaèa mora biti veæa od nule';
  TeeMsg_About              :='&O TeeChart...';

  tcAdditional              :='Dodatno';
  tcDControls               :='Kontrole podataka';
  tcQReport                 :='QReport';

  TeeMsg_DataSet            :='Skup podataka';
  TeeMsg_AskDataSet         :='Skup podataka:';

  TeeMsg_SingleRecord       :='Jedan slog';
  TeeMsg_AskDataSource      :='Izvor podataka:';

  TeeMsg_Summary            :='Sumiranje';

  TeeMsg_FunctionPeriod     :='Period funkcije treba biti veæi ili jednak 0';

  TeeMsg_WizardTab          :='Posao';
  TeeMsg_TeeChartWizard     :='TeeChart Èarobnjak';

  TeeMsg_ClearImage         :='Isprazni';
  TeeMsg_BrowseImage        :='Pregled...';

  TeeMsg_WizardSureToClose  :='Da li ste sigurni da želite zatvoriti TeeChart Èarobnjaka?';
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
  TeeMsg_ValuesGanttNextTask:='SljedeæiZadatak';
  TeeMsg_ValuesBubbleRadius :='Radijus';
  TeeMsg_ValuesArrowEndX    :='KrajnjeX';
  TeeMsg_ValuesArrowEndY    :='KrajnjeY';
  TeeMsg_Legend             :='Legenda';
  TeeMsg_Title              :='Naslov';
  TeeMsg_Foot               :='Podnožje';
  TeeMsg_Period             :='Period';
  TeeMsg_PeriodRange        :='Opseg perioda';
  TeeMsg_CalcPeriod         :='Izraèunaj %s svaki:';
  TeeMsg_SmallDotsPen       :='Male toèke';

  TeeMsg_InvalidTeeFile     :='Nepostojeæi grafikon u *.'+TeeMsg_TeeExtension+' datoteci';
  TeeMsg_WrongTeeFileFormat :='Pogrešan *.'+TeeMsg_TeeExtension+' format datoteke';
  TeeMsg_EmptyTeeFile       :='Prazna *.'+TeeMsg_TeeExtension+' datoteka';

  TeeMsg_ChartAxesCategoryName   := 'Osi grafikona';
  TeeMsg_ChartAxesCategoryDesc   := 'Osobine i dogaðaji osi grafikona';
  TeeMsg_ChartWallsCategoryName  := 'Zidovi grafikona';
  TeeMsg_ChartWallsCategoryDesc  := 'Osobine i dogaðaji zidova grafikona';
  TeeMsg_ChartTitlesCategoryName := 'Naslovi grafikona';
  TeeMsg_ChartTitlesCategoryDesc := 'Osobine i dogaðaji naslova grafikona';
  TeeMsg_Chart3DCategoryName     := '3D svojstva grafikona';
  TeeMsg_Chart3DCategoryDesc     := 'Osobine i dogaðaji 3D grafikona';

  TeeMsg_CustomAxesEditor       :='Korisnièki editor osi ';
  TeeMsg_Series                 :='Serije';
  TeeMsg_SeriesList             :='Serije...';

  TeeMsg_PageOfPages            :='Strana %d od %d';
  TeeMsg_FileSize               :='%d bajtova';

  TeeMsg_First  :='Prvi';
  TeeMsg_Prior  :='Prethodni';
  TeeMsg_Next   :='Sljedeæi';
  TeeMsg_Last   :='Poslijednji';
  TeeMsg_Insert :='Umetni';
  TeeMsg_Delete :='Obriši';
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
  TeeMsg_ExportPanelNotSet := 'Osobina panela nije podešena u formatu za izvoz';

  TeeMsg_Normal    :='Normalno';
  TeeMsg_NoBorder  :='Bez okvira';
  TeeMsg_Dotted    :='Toèkasto';
  TeeMsg_Colors    :='Boje';
  TeeMsg_Filled    :='Popunjeno';
  TeeMsg_Marks     :='Oznake';
  TeeMsg_Stairs    :='Zvijezde';
  TeeMsg_Points    :='Toèke';
  TeeMsg_Height    :='Visina';
  TeeMsg_Hollow    :='Prazno';
  TeeMsg_Point2D   :='2D toèka';
  TeeMsg_Triangle  :='Trokut';
  TeeMsg_Star      :='Zvijezda';
  TeeMsg_Circle    :='Krug';
  TeeMsg_DownTri   :='Trokut dolje';
  TeeMsg_Cross     :='Križ';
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
  TeeMsg_DiagCross :='Dijag. križ';

  TeeMsg_CanNotFindTempPath    :='Ne mogu naæi privremeni direktorij';
  TeeMsg_CanNotCreateTempChart :='Ne mogu stvoriti privremenu datoteku';
  TeeMsg_CanNotEmailChart      :='Ne mogu poslati TeeChart poruku. MAPI greška: %d';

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
  TeeMsg_WantToSave   :='Želite li snimiti %s?';
  TeeMsg_NativeFilter :='TeeChart datoteke';

  TeeMsg_Property     :='Osobina';
  TeeMsg_Value        :='Vrijednost';
  TeeMsg_Yes          :='Da';
  TeeMsg_No           :='Ne';
  TeeMsg_Image        :='(slika)';

  { TeeProCo }
  TeeMsg_GalleryPolar       :='Polarno';
  TeeMsg_GalleryCandle      :='Svijeæa';
  TeeMsg_GalleryVolume      :='Volumen';
  TeeMsg_GallerySurface     :='Površina';
  TeeMsg_GalleryContour     :='Kontura';
  TeeMsg_GalleryBezier      :='Bezier';
  TeeMsg_GalleryPoint3D     :='3D toèka';
  TeeMsg_GalleryRadar       :='Radar';
  TeeMsg_GalleryDonut       :='Krafna';
  TeeMsg_GalleryCursor      :='Kursor';
  TeeMsg_GalleryBar3D       :='3D stupac';
  TeeMsg_GalleryBigCandle   :='Velika svijeæa';
  TeeMsg_GalleryLinePoint   :='Linijska toèka';
  TeeMsg_GalleryHistogram   :='Histogram';
  TeeMsg_GalleryWaterFall   :='Vodopad';
  TeeMsg_GalleryWindRose    :='Ruža vjetrova';
  TeeMsg_GalleryClock       :='Sat';
  TeeMsg_GalleryColorGrid   :='Mreža u boji';
  TeeMsg_GalleryBoxPlot     :='Kutije';
  TeeMsg_GalleryHorizBoxPlot:='Horiz. kutije';
  TeeMsg_GalleryBarJoin     :='Udruženi stupci';
  TeeMsg_GallerySmith       :='Potkova';
  TeeMsg_GalleryPyramid     :='Piramida';
  TeeMsg_GalleryMap         :='Mapa';

  TeeMsg_PolyDegreeRange    :='Stupanj polinoma mora biti izmedju 1 i 20';
  TeeMsg_AnswerVectorIndex   :='Indeks rezultirajuæeg vektora mora biti izmedju 1 i %d';
  TeeMsg_FittingError        :='Ne mogu aproksimirati';
  TeeMsg_PeriodRange         :='Period mora biti veæi ili jednak 0';
  TeeMsg_ExpAverageWeight    :='Eksp. prosjek težine mora biti izmeðu 0 i 1';
  TeeMsg_GalleryErrorBar     :='Traka greške';
  TeeMsg_GalleryError        :='Greška';
  TeeMsg_GalleryHighLow      :='Visoko-nisko';
  TeeMsg_FunctionMomentum    :='Moment';
  TeeMsg_FunctionMomentumDiv :='Podjela momenta';
  TeeMsg_FunctionExpAverage  :='Eksp. prosjek';
  TeeMsg_FunctionMovingAverage:='Pomièni prosj.';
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
  TeeMsg_FunctionStochastic  :='Stohastièki';
  TeeMsg_FunctionADX         :='ADX';

  TeeMsg_FunctionCount       :='Broj';
  TeeMsg_LoadChart           :='Otvori TeeChart...';
  TeeMsg_SaveChart           :='Snimi TeeChart...';
  TeeMsg_TeeFiles            :='TeeChart Pro datoteke';

  TeeMsg_GallerySamples      :='Ostalo';
  TeeMsg_GalleryStats        :='Statistike';

  TeeMsg_CannotFindEditor    :='Ne mogu naæi formular editora serije: %s';

  TeeMsg_CannotLoadChartFromURL:='Kod greške: %d prilikom preuzimanja grafikona sa adrese: %s';
  TeeMsg_CannotLoadSeriesDataFromURL:='Kod greške: %d prilikom preuzimanja podataka serija sa adrese: %s';

  TeeMsg_ValuesDate          :='Datum';
  TeeMsg_ValuesOpen          :='Otvori';
  TeeMsg_ValuesHigh          :='Visoko';
  TeeMsg_ValuesLow           :='Nisko';
  TeeMsg_ValuesClose         :='Zatvori';
  TeeMsg_ValuesOffset        :='Pomak';
  TeeMsg_ValuesStdError      :='Std. greška';

  TeeMsg_Grid3D              :='3D tabela';

  TeeMsg_LowBezierPoints     :='Broj Bezier toèaka treba biti veæi ili jednak 1';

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

  TeeCommanMsg_Zooming  :='Uveæanje: %d %%';
  TeeCommanMsg_Zoom     :='Uveæaj';

  TeeCommanMsg_Depthing :='3D: %d %%';
  TeeCommanMsg_Depth    :='Dubina';

  TeeCommanMsg_Chart    :='Grafikon';
  TeeCommanMsg_Panel    :='Panel';

  TeeCommanMsg_RotateLabel:='Pomakni %s za rotiranje';
  TeeCommanMsg_MoveLabel  :='Pomakni %s za pomicanje';
  TeeCommanMsg_ZoomLabel  :='Pomakni %s za uveæanje';
  TeeCommanMsg_DepthLabel :='Pomakni %s za 3D promjenu';

  TeeCommanMsg_NormalLabel:='Pomakni lijevu tipku za uveæanje, desnu tipku za listanje';
  TeeCommanMsg_NormalPieLabel:='Pomakni komad torte da bi se izdvojio';

  TeeCommanMsg_PieExploding :='Komad: %d Razdvojeno: %d %%';

  TeeMsg_TriSurfaceLess        :='Broj toèaka mora biti veæi ili jednak 4';
  TeeMsg_TriSurfaceAllColinear :='Sve kolinearne toèke podataka';
  TeeMsg_TriSurfaceSimilar     :='Sliène toèke - ne mogu izvršiti';
  TeeMsg_GalleryTriSurface     :='Trokutasta površina';

  TeeMsg_AllSeries :='Sve serije';
  TeeMsg_Edit      :='Uredi';

  TeeMsg_GalleryFinancial    :='Financijsko';

  TeeMsg_CursorTool    :='Kursor';
  TeeMsg_DragMarksTool :='Pomakni oznake';
  TeeMsg_AxisArrowTool :='Strelice osi';
  TeeMsg_DrawLineTool  :='Crtaj liniju';
  TeeMsg_NearestTool   :='Najbliža toèka';
  TeeMsg_ColorBandTool :='Boja trake';
  TeeMsg_ColorLineTool :='Boja linije';
  TeeMsg_RotateTool    :='Rotiraj';
  TeeMsg_ImageTool     :='Slika';
  TeeMsg_MarksTipTool  :='Oznake';
  TeeMsg_AnnotationTool:='Napomena';

  TeeMsg_CantDeleteAncestor  :='Ne mogu obrisati pretka';

  TeeMsg_Load             :='Uèitaj...';
  TeeMsg_NoSeriesSelected :='Nije odabrana serija';

  { TeeChart Actions }
  TeeMsg_CategoryChartActions  :='Grafikon';
  TeeMsg_CategorySeriesActions :='Serije grafikona';

  TeeMsg_Action3D               := '&3D';
  TeeMsg_Action3DHint           := 'Prebaci 2D / 3D';
  TeeMsg_ActionSeriesActive     := '&Aktivno';
  TeeMsg_ActionSeriesActiveHint := 'Prikaži / Sakrij seriju';
  TeeMsg_ActionEditHint         := 'Uredi grafikon';
  TeeMsg_ActionEdit             := '&Uredi...';
  TeeMsg_ActionCopyHint         := 'Kopiraj na Clipboard';
  TeeMsg_ActionCopy             := '&Kopiraj';
  TeeMsg_ActionPrintHint        := 'Prikaži pregled grafikona';
  TeeMsg_ActionPrint            := 'Is&pis...';
  TeeMsg_ActionAxesHint         := 'Prikaži / Sakrij osi';
  TeeMsg_ActionAxes             := '&Osi';
  TeeMsg_ActionGridsHint        := 'Prikaži / Sakrij linije';
  TeeMsg_ActionGrids            := '&Linije';
  TeeMsg_ActionLegendHint       := 'Prikaži / Sakrij legendu';
  TeeMsg_ActionLegend           := 'Le&genda';
  TeeMsg_ActionSeriesEditHint   := 'Uredi Serije';
  TeeMsg_ActionSeriesMarksHint  := 'Prikaži / Sakrij oznake serija';
  TeeMsg_ActionSeriesMarks      := 'Oz&nake';
  TeeMsg_ActionSaveHint         := 'Snimi grafikon';
  TeeMsg_ActionSave             := '&Snimi...';

  TeeMsg_CandleBar              := 'Stupac';
  TeeMsg_CandleNoOpen           := 'Nema otvaranja';
  TeeMsg_CandleNoClose          := 'Nema zatvaranja';
  TeeMsg_NoHigh                 := 'Nema visokog';
  TeeMsg_NoLow                  := 'Nema niskog';
  TeeMsg_ColorRange             := 'Opseg boja';
  TeeMsg_WireFrame              := 'Žièani prikaz';
  TeeMsg_DotFrame               := 'Toèkasti prikaz';
  TeeMsg_Positions              := 'Položaji';
  TeeMsg_NoGrid                 := 'Nema tablica';
  TeeMsg_NoPoint                := 'Nema toèke';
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
  TeeMsg_DeltaPointSeries     := 'DeltaToèka';
  TeeMsg_ImagePointSeries     := 'SlikaToèka';
  TeeMsg_ImageBarSeries       := 'SlikaStupac';
  TeeMsg_SeriesTextFieldZero  := 'Tekst serije: Indeks polja treba biti veæi od nule.';

  TeeMsg_Origin               := 'Poèetak';
  TeeMsg_Transparency         := 'Prozirnost';
  TeeMsg_Box                  := 'Kutija';
  TeeMsg_ExtrOut              := 'Ekstra Izlaz';
  TeeMsg_MildOut              := 'Blagi Izlaz';
  TeeMsg_PageNumber           := 'Broj strane';
  TeeMsg_TextFile             := 'Tekstualna datoteka';

  TeeMsg_DragPoint            := 'Pomakni toèku';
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
'ALL RIGHTS RESERVED.=Sva prava zadržana.'+NewLine+
'APPLY=Prijmeni'+NewLine+
'CLOSE=Zatvori'+NewLine+
'OK=OK'+NewLine+
'OPTIONS=Opcije'+NewLine+
'FORMAT=Format'+NewLine+
'TEXT=Tekst'+NewLine+
'GRADIENT=Preljev'+NewLine+
'SHADOW=Sjena'+NewLine+
'POSITION=Položaj'+NewLine+
'LEFT=Lijevo'+NewLine+
'TOP=Gore'+NewLine+
'CUSTOM=Korisnièki'+NewLine+
'PEN=Olovka'+NewLine+
'PATTERN=Uzorak'+NewLine+
'SIZE=Velièina'+NewLine+
'BEVEL=Reljefni rub'+NewLine+
'INVERTED=Obrnuto'+NewLine+
'INVERTED SCROLL=Obrnuto skrolanje'+NewLine+
'BORDER=Okvir'+NewLine+
'ORIGIN=Ishodište'+NewLine+
'USE ORIGIN=Koristi ishodište'+NewLine+
'AREA LINES=Linije podruèja'+NewLine+
'AREA=Podruèje'+NewLine+
'COLOR=Boja'+NewLine+
'SERIES=Serija'+NewLine+
'SUM=Zbroj'+NewLine+
'DAY=Dan'+NewLine+
'QUARTER=Tromjeseèje'+NewLine+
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
'MULTIPLY=Pomnoži'+NewLine+
'DIVIDE=Podijeli'+NewLine+
'STAIRS=Zvijezde'+NewLine+
'MOMENTUM=Moment'+NewLine+
'AVERAGE=Prosjek'+NewLine+
'XML=XML'+NewLine+
'HTML TABLE=HTML Tablica'+NewLine+
'EXCEL=Excel'+NewLine+
'NONE=Ništa'+NewLine+
'(NONE)=(Ništa)'+NewLine+
'WIDTH=Širina'+NewLine+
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
'% BAR WIDTH=% širine stupca'+NewLine+
'% BAR OFFSET=% pomaka stupca'+NewLine+
'BAR SIDE MARGINS=Boène margine stupca'+NewLine+
'AUTO MARK POSITION=Položaj aut. oznaka'+NewLine+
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
'CANDLE WIDTH=Širina svijeæe'+NewLine+
'BAR=Stupac'+NewLine+
'OPEN CLOSE=Otvoreno/zatvoreno'+NewLine+
'DRAW 3D=Crtaj 3D'+NewLine+
'DARK 3D=Tamno 3D'+NewLine+
'SHOW OPEN=Prikaži otvoreno'+NewLine+
'SHOW CLOSE=Prikaži zatvoreno'+NewLine+
'UP CLOSE=Zatvoreno gore'+NewLine+
'DOWN CLOSE=Zatvoreno dolje'+NewLine+
'CIRCLED=Kružno'+NewLine+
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
'GRID=Mreža'+NewLine+
'GRID SIZE=Velièina mreže'+NewLine+
'ALLOW DRAG=Dozvoli povlaèenje'+NewLine+
'AUTOMATIC=Automatski'+NewLine+
'LEVEL=Razina'+NewLine+
'LEVELS POSITION=Položaji razina'+NewLine+
'SNAP=Prisloni'+NewLine+
'FOLLOW MOUSE=Slijedi miša'+NewLine+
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
'CALC=Izraèunaj'+NewLine+
'GROUP BY=Grupiraj po'+NewLine+
'OF=od'+NewLine+
'HOLE %=Rupa %'+NewLine+
'RESET POSITIONS=Resetiraj poziciju'+NewLine+
'MOUSE BUTTON=Tipke miša'+NewLine+
'ENABLE DRAWING=Ukljuèi crtanje'+NewLine+
'ENABLE SELECT=Ukljuèi odabiranje'+NewLine+
'ORTHOGONAL=Pravokutno'+NewLine+
'ANGLE=Ugao'+NewLine+
'ZOOM TEXT=Uveæanje teksta'+NewLine+
'PERSPECTIVE=Perspektiva'+NewLine+
'ZOOM=Uveæanje'+NewLine+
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
'START VALUE=Poèetna vrijednost'+NewLine+
'END VALUE=Krajnja vrijednost'+NewLine+
'COLOR MODE=Režim boje'+NewLine+
'LINE MODE=Režim linije'+NewLine+
'HEIGHT 3D=Visina 3D'+NewLine+
'OUTLINE=Obrub'+NewLine+
'PRINT PREVIEW=Pretpregled ispisa'+NewLine+
'ANIMATED=Animirano'+NewLine+
'ALLOW=Dozvoli'+NewLine+
'DASH=Crtica'+NewLine+
'DOT=Toèka'+NewLine+
'DASH DOT DOT=Crtica toèka toèka'+NewLine+
'PALE=Blijedo'+NewLine+
'STRONG=Snažno'+NewLine+
'WIDTH UNITS=Jedinice širine'+NewLine+
'FOOT=Podnožje'+NewLine+
'SUBFOOT=Pot-podnožje'+NewLine+
'SUBTITLE=Podnaslov'+NewLine+
'LEGEND=Legenda'+NewLine+
'COLON=Kolona'+NewLine+
'AXIS ORIGIN=Poèetak osi'+NewLine+
'UNITS=Jedinice'+NewLine+
'PYRAMID=Piramida'+NewLine+
'DIAMOND=Romb'+NewLine+
'CUBE=Kocka'+NewLine+
'TRIANGLE=Trokut'+NewLine+
'STAR=Zvijezda'+NewLine+
'SQUARE=Kvadrat'+NewLine+
'DOWN TRIANGLE=Trokut dolje'+NewLine+
'SMALL DOT=Mala toèka'+NewLine+
'LOAD=Uèitaj'+NewLine+
'FILE=Datoteka'+NewLine+
'RECTANGLE=Pravokutnik'+NewLine+
'HEADER=Zaglavlje'+NewLine+
'CLEAR=Isprazni'+NewLine+
'ONE HOUR=Jedan sat'+NewLine+
'ONE YEAR=Jedna godina'+NewLine+
'ELLIPSE=Elipsa'+NewLine+
'CONE=Stožac'+NewLine+
'ARROW=Strelica'+NewLine+
'CYLLINDER=Valjak'+NewLine+
'TIME=Vrijeme'+NewLine+
'BRUSH=Èetka'+NewLine+
'LINE=Linija'+NewLine+
'VERTICAL LINE=Vertikalna linija'+NewLine+
'AXIS ARROWS=Strelice osi'+NewLine+
'MARK TIPS=Oznaèi vrhove'+NewLine+
'DASH DOT=Crtica toèka'+NewLine+
'COLOR BAND=Obojena vrpca'+NewLine+
'COLOR LINE=Obojena linija'+NewLine+
'INVERT. TRIANGLE=Obrn. trokut'+NewLine+
'INVERT. PYRAMID=Obrn. piramida'+NewLine+
'INVERTED PYRAMID=Obrnuta piramida'+NewLine+
'SERIES DATASOURCE TEXT EDITOR=Tekstualni editor izvora podataka serije'+NewLine+
'SOLID=Ispunjeno'+NewLine+
'WIREFRAME=Žièano'+NewLine+
'DOTFRAME=Toèkasto'+NewLine+
'SIDE BRUSH=Boèna èetka'+NewLine+
'SIDE=Strana'+NewLine+
'SIDE ALL=Sve strane'+NewLine+
'ROTATE=Rotiraj'+NewLine+
'SMOOTH PALETTE=Glatka paleta'+NewLine+
'CHART TOOLS GALLERY=Galerija alata grafikona'+NewLine+
'ADD=Dodaj'+NewLine+
'BORDER EDITOR=Editor okvira'+NewLine+
'DRAWING MODE=Režim crtanja'+NewLine+
'CLOSE CIRCLE=Zatvoreni krug'+NewLine+
'PICTURE=Slika'+NewLine+
'NATIVE=Prirodno'+NewLine+
'DATA=Podaci'+NewLine+
'KEEP ASPECT RATIO=Saèuvaj proporcije'+NewLine+
'COPY=Kopiraj'+NewLine+
'SAVE=Snimi'+NewLine+
'SEND=Pošalji'+NewLine+
'INCLUDE SERIES DATA=Ukljuèi podatke serije'+NewLine+
'FILE SIZE=Velièina datoteke'+NewLine+
'INCLUDE=Ukljuèi'+NewLine+
'POINT INDEX=Indeks toèke'+NewLine+
'POINT LABELS=Oznaka toèke'+NewLine+
'DELIMITER=Graniènik'+NewLine+
'DEPTH=Dubina'+NewLine+
'COMPRESSION LEVEL=Razina kompresije'+NewLine+
'COMPRESSION=Kompresija'+NewLine+
'PATTERNS=Uzorci'+NewLine+
'LABEL=Oznaka'+NewLine+
'GROUP SLICES=Grupiraj komada'+NewLine+
'EXPLODE BIGGEST=Izdvoji najveæi'+NewLine+
'TOTAL ANGLE=Ukupan kut'+NewLine+
'HORIZ. SIZE=Horiz. velièina'+NewLine+
'VERT. SIZE=Vert. velièina'+NewLine+
'SHAPES=Oblici'+NewLine+
'INFLATE MARGINS=Uveæaj margine'+NewLine+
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
'HELP=Pomoæ'+NewLine+
'NEXT >=Naprijed >'+NewLine+
'< BACK=< Natrag'+NewLine+
'TEECHART WIZARD=TeeChart èarobnjak'+NewLine+
'PERCENT=Postotak'+NewLine+
'PIXELS=Toèke'+NewLine+
'ERROR WIDTH=Širina greške'+NewLine+
'ENHANCED=Poboljšano'+NewLine+
'VISIBLE WALLS=Vidljivi zidovi'+NewLine+
'ACTIVE=Aktivno'+NewLine+
'DELETE=Briši'+NewLine+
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
'EXTENDED=Prošireno'+NewLine+
'STANDARD=Standardno'+NewLine+
'STATS=Statistika'+NewLine+
'FINANCIAL=Financijsko'+NewLine+
'OTHER=Ostalo'+NewLine+
'TEECHART GALLERY=TeeChart galerija'+NewLine+
'CONNECTING LINES=Povezujuæe linije'+NewLine+
'REDUCTION=Smanjenje'+NewLine+
'LIGHT=Svjetlo'+NewLine+
'INTENSITY=Intenzitet'+NewLine+
'FONT OUTLINES=Obrub pisma'+NewLine+
'SMOOTH SHADING=Glatko sjenèenje'+NewLine+
'AMBIENT LIGHT=Svjetlo okoline'+NewLine+
'MOUSE ACTION=Akcija miša'+NewLine+
'CLOCKWISE=U smjeru kazaljke'+NewLine+
'ANGLE INCREMENT=Prirast kuta'+NewLine+
'RADIUS INCREMENT=Prirast polumjera'+NewLine+
'PRINTER=Pisaè'+NewLine+
'SETUP=Podešavanje'+NewLine+
'ORIENTATION=Orijentacija'+NewLine+
'PORTRAIT=Portret'+NewLine+
'LANDSCAPE=Krajolik'+NewLine+
'MARGINS (%)=Margine (%)'+NewLine+
'MARGINS=Margine'+NewLine+
'DETAIL=Detalji'+NewLine+
'MORE=Više'+NewLine+
'PROPORTIONAL=Proporcionalno'+NewLine+
'VIEW MARGINS=Pogledaj margine'+NewLine+
'RESET MARGINS=Resetiraj margine'+NewLine+
'PRINT=Ispiši'+NewLine+
'TEEPREVIEW EDITOR=Editor Tee predpregleda'+NewLine+
'ALLOW MOVE=Dozvoli pomicanje'+NewLine+
'ALLOW RESIZE=Dozvoli promjenu velièine'+NewLine+
'SHOW IMAGE=Prikaži sliku'+NewLine+
'DRAG IMAGE=Pomakni sliku'+NewLine+
'AS BITMAP=kao bitmapa'+NewLine+
'SIZE %=Velièina %'+NewLine+
'FIELDS=Polja'+NewLine+
'SOURCE=Izvor'+NewLine+
'SEPARATOR=Separator'+NewLine+
'NUMBER OF HEADER LINES=Broj linija zaglavlja'+NewLine+
'COMMA=Zarez'+NewLine+
'EDITING=Ureðivanje'+NewLine+
'TAB=Tabulator'+NewLine+
'SPACE=Razmak'+NewLine+
'ROUND RECTANGLE=Zaobljeni pravokutnik'+NewLine+
'BOTTOM=Na dnu'+NewLine+
'RIGHT=Desno'+NewLine+
'C PEN=C olovka'+NewLine+
'R PEN=R olovka'+NewLine+
'C LABELS=C oznake'+NewLine+
'R LABELS=R oznake'+NewLine+
'MULTIPLE BAR=Višestruki stupac'+NewLine+
'MULTIPLE AREAS=Višestruko podruèje'+NewLine+
'STACK GROUP=Grupa stoga'+NewLine+
'BOTH=Oba'+NewLine+
'BACK DIAGONAL=Dijagonalno nazad'+NewLine+
'B.DIAGONAL=Dijag. nazad'+NewLine+
'DIAG.CROSS=Diag. križ'+NewLine+
'WHISKER=Brkovi'+NewLine+
'CROSS=Križ'+NewLine+
'DIAGONAL CROSS=Dijagonalni križ'+NewLine+
'LEFT RIGHT=Lijevo desno'+NewLine+
'RIGHT LEFT=Desno lijevo'+NewLine+
'FROM CENTER=Iz centra'+NewLine+
'FROM TOP LEFT=Iz gornjeg lijevog ugla'+NewLine+
'FROM BOTTOM LEFT=Iz donjeg lijevog ugla'+NewLine+
'SHOW WEEKDAYS=Prikaži radne dane'+NewLine+
'SHOW MONTHS=Prikaži mjesece'+NewLine+
'SHOW PREVIOUS BUTTON=Prikaži prethodnu tipku'+NewLine+
'SHOW NEXT BUTTON=Prikaži sljedeæu tipku'+NewLine+
'TRAILING DAYS=Preostali dani'+NewLine+
'SHOW TODAY=Prikaži danas'+NewLine+
'TRAILING=Preostali'+NewLine+
'LOWERED=Sniženo'+NewLine+
'RAISED=Povišeno'+NewLine+
'HORIZ. OFFSET=Horiz. pomak'+NewLine+
'VERT. OFFSET=Vert. pomak'+NewLine+
'INNER=Unutra'+NewLine+
'LEN=Dužina'+NewLine+
'AT LABELS ONLY=Samo na oznakama'+NewLine+
'MAXIMUM=Maksimum'+NewLine+
'MINIMUM=Minimum'+NewLine+
'CHANGE=Promijeni'+NewLine+
'LOGARITHMIC=Logaritamski'+NewLine+
'LOG BASE=Baza log.'+NewLine+
'DESIRED INCREMENT=Željeni prirast'+NewLine+
'(INCREMENT)=(Prirast)'+NewLine+
'MULTI-LINE=Višestruko-linijski'+NewLine+
'MULTI LINE=Višestruka linija'+NewLine+
'RESIZE CHART=Promijeni velièinu grafikona'+NewLine+
'X AND PERCENT=X i postotak'+NewLine+
'X AND VALUE=X i vrijednost'+NewLine+
'RIGHT PERCENT=Desni postotak'+NewLine+
'LEFT PERCENT=Lijevi postotak'+NewLine+
'LEFT VALUE=Lijeva vrijednost'+NewLine+
'RIGHT VALUE=Desna vrijednost'+NewLine+
'PLAIN=Èist'+NewLine+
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
'ROUND FIRST=Zaokruži prvi'+NewLine+
'LABEL ON AXIS=Oznaka na osi'+NewLine+
'COUNT=Broj'+NewLine+
'POSITION %=Pozicija %'+NewLine+
'START %=Start %'+NewLine+
'END %=Kraj %'+NewLine+
'OTHER SIDE=Druga strana'+NewLine+
'INTER-CHAR SPACING=Razmak meðu znakovima'+NewLine+
'VERT. SPACING=Vertikalni razmak'+NewLine+
'POSITION OFFSET %=Pomak položaja %'+NewLine+
'GENERAL=Opæenito'+NewLine+
'MANUAL=Ruèno'+NewLine+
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
'CLIP POINTS=Toèke spoja'+NewLine+ //clip=spoj? toèke rezanja?
'CLIPPED=Spojeno'+NewLine+
'3D %=3D %'+NewLine+
'QUANTIZE=Kvantiziraj'+NewLine+
'QUANTIZE 256=Kvantiziraj 256'+NewLine+
'DITHER=Dither'+NewLine+
'VERTICAL SMALL=Vert. malo'+NewLine+
'HORIZ. SMALL=Horiz. malo'+NewLine+
'DIAG. SMALL=Dijag. malo'+NewLine+
'BACK DIAG. SMALL=Dijag. obrnuto malo'+NewLine+
'DIAG. CROSS SMALL=Dijag. križno malo'+NewLine+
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
'POINTS PER PAGE=Toèaka po stranici'+NewLine+
'SCALE LAST PAGE=Skaliraj zadnju stranicu'+NewLine+
'CURRENT PAGE LEGEND=Legenda trenutne stranice'+NewLine+
'BACKGROUND=Pozadina'+NewLine+
'BACK IMAGE=Pozadinska slika'+NewLine+
'STRETCH=Razvuci'+NewLine+
'TILE=Mozaik'+NewLine+
'BORDERS=Okviri'+NewLine+
'CALCULATE EVERY=Izraèunaj svaki'+NewLine+
'NUMBER OF POINTS=Broj toèaka'+NewLine+
'RANGE OF VALUES=Raspon vrijednosti'+NewLine+
'FIRST=Prvi'+NewLine+
'LAST=Posljednji'+NewLine+
'ALL POINTS=Sve toèke'+NewLine+
'DATA SOURCE=Izvor podataka'+NewLine+
'WALLS=Zidovi'+NewLine+
'PAGING=Stranièenje'+NewLine+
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
'SELECT THE DESIRED FIELDS TO CHART=Izaberi željena polja za grafikon'+NewLine+
'SELECT A TEXT LABELS FIELD=Izaberi polje tekstualnih oznaka'+NewLine+
'CHOOSE THE DESIRED CHART TYPE=Izaberi željeni tip grafikona'+NewLine+
'CHART PREVIEW=Pretpregled grafikona'+NewLine+
'SHOW LEGEND=Prikaži legendu'+NewLine+
'SHOW MARKS=Prikaži oznake'+NewLine+
'FINISH=Završi'+NewLine+
'RANDOM=Sluèajno'+NewLine+
'DRAW EVERY=Crtaj svaki'+NewLine+
'ARROWS=Strelice'+NewLine+
'ASCENDING=Rastuæe'+NewLine+
'DESCENDING=Opadajuæe'+NewLine+
'VERTICAL AXIS=Vertikalna os'+NewLine+
'DATETIME=DatumSat'+NewLine+
'TOP AND BOTTOM=Gornji i donji'+NewLine+
'HORIZONTAL AXIS=Horizontalna os'+NewLine+
'PERCENTS=Postoci'+NewLine+
'VALUES=Vrijednosti'+NewLine+
'FORMATS=Formati'+NewLine+
'SHOW IN LEGEND=Prikaži u legendi'+NewLine+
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
'NEAREST POINT=Najbliža taèka'+NewLine+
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
'EXACT DATE TIME=Toèan DatumSat'+NewLine+
'RECT. GRADIENT=Gradijent'+NewLine+
'CROSS SMALL=Križno malo'+NewLine+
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
'SIX HOURS=Šest sati'+NewLine+
'TWELVE HOURS=Dvanaest sati'+NewLine+
'ONE DAY=Jedan dan'+NewLine+
'TWO DAYS=Dva dana'+NewLine+
'THREE DAYS=Tri dana'+NewLine+
'ONE WEEK=Jedan tjedan'+NewLine+
'HALF MONTH=Pola mjeseca'+NewLine+
'ONE MONTH=Jedan mjesec'+NewLine+
'TWO MONTHS=Dva mjeseca'+NewLine+
'THREE MONTHS=Tri mjeseca'+NewLine+
'FOUR MONTHS=Èetiri mjeseca'+NewLine+
'SIX MONTHS=Šest mjeseci'+NewLine+
'IRREGULAR=Nepravilno'+NewLine+
'CLICKABLE=Dopustiti klik'+NewLine+
'ROUND=Zaokružiti'+NewLine+
'FLAT=Ravno'+NewLine+
'PIE=Torta'+NewLine+
'HORIZ. BAR=Horiz. stupac'+NewLine+
'BUBBLE=Balon'+NewLine+
'SHAPE=Oblik'+NewLine+
'POINT=Toèka'+NewLine+
'FAST LINE=Brza linija'+NewLine+
'CANDLE=Svijeæa'+NewLine+
'VOLUME=Volumen'+NewLine+
'HORIZ LINE=Horiz. linija'+NewLine+
'SURFACE=Površina'+NewLine+
'LEFT AXIS=Lijeva os'+NewLine+
'RIGHT AXIS=Desna os'+NewLine+
'TOP AXIS=Gornja os'+NewLine+
'BOTTOM AXIS=Donja os'+NewLine+
'CHANGE SERIES TITLE=Promijeni natpise serija'+NewLine+
'DELETE %S ?=Briši %s ?'+NewLine+
'DESIRED %S INCREMENT=Željeni %s priraštaj'+NewLine+
'INCORRECT VALUE. REASON: %S=Netoèna vrednost. Razlog: %s'+NewLine+
'FillSampleValues NumValues must be > 0=Popunjene sluèajne vrijednosti trebaju biti veæe od 0.'+NewLine+
'VISIT OUR WEB SITE !=Posjetite našu Web stranicu!'+NewLine+
'SHOW PAGE NUMBER=Prikaži broj stranice'+NewLine+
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
'DRAG REPAINT=Iscrtavanje povlaèenja'+NewLine+
'NO LIMIT DRAG=Povlaèenje bez ogranièenja'+NewLine+ 
'PERIOD=Period'+NewLine+
'UP=Gore'+NewLine+
'DOWN=Dolje'+NewLine+
'SHADOW EDITOR=Editor sjene'+NewLine+
'CALLOUT=Strip-balon'+NewLine+
'TEXT ALIGNMENT=Poravnavanje teksta'+NewLine+
'DISTANCE=Udaljenost'+NewLine+
'ARROW HEAD=Glava strelice'+NewLine+
'POINTER=Pokazivaè'+NewLine+
'AVAILABLE LANGUAGES=Dostupni jezici'+NewLine+
'CALCULATE USING=Izraèunaj koristeæi'+NewLine+
'EVERY NUMBER OF POINTS=Svaki broj toèaka'+NewLine+
'EVERY RANGE=Svaki raspon'+NewLine+
'INCLUDE NULL VALUES=Ukljuèujuæi Null vrijednosti'+NewLine+
'DATE=Datum'+NewLine+
'ENTER DATE=Unesi datum'+NewLine+
'ENTER TIME=Unesi vrijeme'+NewLine+
'BEVEL SIZE=Velièina reljefnog ruba'+NewLine+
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
'NOTHING=Ništa'+NewLine+
'LEFT TRIANGLE=Lijevi trokut'+NewLine+
'RIGHT TRIANGLE=Desni trokut'+NewLine+
'CONSTANT=Konstanta'+NewLine+
'SHOW LABELS=Prikaži oznake'+NewLine+
'SHOW COLORS=Prikaži boje'+NewLine+
'XYZ SERIES=Serija XYZ'+NewLine+
'SHOW X VALUES=Prikaži X vrijednosti'+NewLine+
'DELETE ROW=Obriši red'+NewLine+
'VOLUME SERIES=Volumna serija'+NewLine+
'ACCUMULATE=Akumuliraj'+NewLine+
'SINGLE=Jednostruko'+NewLine+
'REMOVE CUSTOM COLORS=Ukloni korisnièke boje'+NewLine+
'STEP=Korak'+NewLine+
'USE PALETTE MINIMUM=Koristi minimum palete'+NewLine+
'AXIS MAXIMUM=Maksimum osi'+NewLine+
'AXIS CENTER=Središte osi'+NewLine+
'AXIS MINIMUM=Minimum osi'+NewLine+
'DAILY (NONE)=Dnevno (ništa)'+NewLine+
'WEEKLY=Tjedno'+NewLine+
'MONTHLY=Mjeseèno'+NewLine+
'BI-MONTHLY=Dvomjeseèno'+NewLine+
'QUARTERLY=Tromjeseèno'+NewLine+
'YEARLY=Godišnje'+NewLine+
'DATETIME PERIOD=DatumSat period'+NewLine+
'SMOOTH=Glatko'+NewLine+
'INTERPOLATE=Interpoliraj'+NewLine+
'START X=Start X'+NewLine+
'NUM. POINTS=Broj toèaka'+NewLine+
'COLOR EACH LINE=Oboji svaku liniju'+NewLine+
'CASE SENSITIVE=Pazi na velika/mala slova'+NewLine+
'SORT BY=Sortiraj po'+NewLine+
'CALCULATION=Izraèun'+NewLine+
'GROUP=Grupiraj'+NewLine+
'DRAG STYLE=Stil povlaèenja'+NewLine+
'WEIGHT=Težina'+NewLine+
'EDIT LEGEND=Uredi legendu'+NewLine+
'IGNORE NULLS=Ignoriraj Null-ove'+NewLine+
'OFFSET=Pomak'+NewLine+
'LIGHT 0=Svjetlo 0'+NewLine+
'LIGHT 1=Svjetlo 1'+NewLine+
'LIGHT 2=Svjetlo 2'+NewLine+
'DRAW STYLE=Stil crtanja'+NewLine+
'POINTS=Toèke'+NewLine+
'DEFAULT BORDER=Podrazumijevani okvir'+NewLine+
'SQUARED=Kvadratno'+NewLine+
'SEPARATION=Razdvajanje'+NewLine+
'ROUND BORDER=Zakrivljeni rubovi'+NewLine+
'NUMBER OF SAMPLE VALUES=Broj sluèajnih vrijednosti'+NewLine+
'DIF. LIMIT=Dif. limit'+NewLine+
'RESIZE PIXELS TOLERANCE=Promijeni toleranciju piksela'+NewLine+
'FULL REPAINT=Potpuno iscrtavanje'+NewLine+
'END POINT=Krajnja toèka'+NewLine+
'BAND 1=Traka 1'+NewLine+
'BAND 2=Traka 2'+NewLine+
'GRID 3D SERIES=Serija 3D-mreža'+NewLine+
'TRANSPOSE NOW=Preuredi odmah'+NewLine+
'PERIOD 1=Period 1'+NewLine+
'PERIOD 2=Period 2'+NewLine+
'PERIOD 3=Period 3'+NewLine+
'HISTOGRAM=Histogram'+NewLine+
'EXP. LINE=Eksp. linija'+NewLine+
'MACD=MACD'+NewLine+
'WEIGHTED=Pridjeljene težine'+NewLine+
'WEIGHTED BY INDEX=Pridjeljene težine po indeksu'+NewLine+
'DARK BORDER=Tamni rub'+NewLine+
'PIE SERIES=Serija torta'+NewLine+
'FOCUS=Fokus'+NewLine+
'EXPLODE=Razdvoji'+NewLine+
'BOX SIZE=Velièina kutije'+NewLine+
'REVERSAL AMOUNT=Inverzna suma'+NewLine+
'PERCENTAGE=Postotak'+NewLine+
'COMPLETE R.M.S.=Èitav R.M.S.'+NewLine+
'BUTTON=Tipka'+NewLine+
'ALL=Sve'+NewLine+
'START AT MIN. VALUE=Start od min. vrijednosti'+NewLine+
'EXECUTE !=Izvrši !'+NewLine+
'WEB URL=Web URL'+NewLine+
'FACTOR=Faktor'+NewLine+
'SELF STACK=Naslaži se'+NewLine+
'SIDE LINES=Boène linije'+NewLine+
'CHART FROM TEMPLATE (*.TEE FILE)=Grafikon po predlošku (*.TEE datoteka)'+NewLine+
'OPEN TEECHART TEMPLATE FILE FROM=Otvori TeeChart datoteku predloška iz'+NewLine+
'EXPORT DIALOG=Dijalog izvoza'+NewLine+
'BINARY=Binarno'+NewLine+
'POINT COLORS=Boje toèaka'+NewLine+
'OUTLINE GRADIENT=Preljev obruba'+NewLine+
'CLOSE LOCATION VALUE=Vrijednost bliske lokacije'+NewLine+
'COMMODITY CHANNEL INDEX=Indeks robnog kanala'+NewLine+
'CROSS POINTS=Toèke križanja'+NewLine+
'ON BALANCE VOLUME=Na kolièinu bilance'+NewLine+
'SMOOTHING=Ravnomjernost'+NewLine+ //?
'TREND=Trend'+NewLine+
'VOLUME OSCILLATOR=Oscilator kolièine'+NewLine+
'BALANCE=Bilanca'+NewLine+
'RADIAL OFFSET=Radijalni pomak'+NewLine+
'RADIAL=Radijalno'+NewLine+
'COVER=Pokrij'+NewLine+
'ARROW WIDTH=Širina strelice'+NewLine+
'ARROW HEIGHT=Dužina strelice'+NewLine+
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


