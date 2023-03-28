unit TeeTurkish;
{$I TeeDefs.inc}

//Codepage=1254#

interface

uses
  Classes,
  {$IFDEF FMX}
  FMXTee.ProConstants
  {$ELSE}
  TeeProCo
  {$ENDIF};

Var TeeTurkishLanguage:TLanguageStrings=nil;

Procedure TeeSetTurkish;
Procedure TeeCreateTurkish;

implementation

uses
  SysUtils,
  {$IFDEF FMX}
  FMXTee.Constants, FMXTee.Languages.Translate
  {$ELSE}
  TeeConst, TeeTranslate
  {$ENDIF};

Procedure TeeTurkishConstants;
begin
  { TeeConst }
  TeeMsg_Copyright          :='© 1995-2021 Steema Software';
  TeeMsg_LegendFirstValue   :='Эlk Aзэklayэcэ deрeri > 0 olmalэ';
  TeeMsg_LegendColorWidth   :='Aзэklayэcэ Renk Geniюliрi %0''dan bьyьk olmalэ';
  TeeMsg_SeriesSetDataSource:='Veri kaynaрэnэ doрrulamak iзin gerekli ana grafik mevcut deрil';
  TeeMsg_SeriesInvDataSource:='Geзerli veri kaynaрэ mevcut deрil: %s';
  TeeMsg_AxisLogDateTime    :='Tarih/Saat tipi eksen logaritmik olamaz';
  TeeMsg_AxisLogNotPositive :='Logaritmik Eksen Minimum ve Maksimum deрerleri > 0 olmalэdэr';
  TeeMsg_AxisLabelSep       :='Etiket aralэk yьzdesi > %0 olmalэ';
  TeeMsg_AxisIncrementNeg   :='Eksen artэю birimi > 0 olmalэ';
  TeeMsg_AxisMinMax         :='Eksen Minimum Deрeri <= Eksen Maksimum Deрeri olmalэ';
  TeeMsg_AxisMaxMin         :='Eksen Maksimum Deрeri  >= Eksen Minimum Deрeri olmalэ';
  TeeMsg_AxisLogBase        :='Eksen Logaritma Tabanэ >= 2 olmalэ';
  TeeMsg_MaxPointsPerPage   :='Sayfa baюэna maksimum nokta sayэsэ >= 0 olmalэ';
  TeeMsg_CircularSeries     :='Dairesel Seri Baрэmlэlэрэ yasak'; //****/

  TeeMsg_DefaultPercentOf   :='%s / %s';
  TeeMsg_DefaultPercentOf2  :='%s'+NewLine+'/ %s';
  TeeMsg_DefPercentFormat   :='##0,## %';
  TeeMsg_DefValueFormat     :='#.##0,###';
  TeeMsg_DefLogValueFormat  :='#,0 "x10" E+0';
  TeeMsg_AxisTitle          :='Eksen Baюlэрэ';
  TeeMsg_AxisLabels         :='Eksen Etiketleri';
  TeeMsg_RefreshInterval    :='Yenileme Aralэрэ 0 ile 60 sn arasэnda olmalэ';
  TeeMsg_SeriesParentNoSelf :='Series.ParentChart kendim deрilim!';
  TeeMsg_GalleryLine        :='Зizgi';
  TeeMsg_GalleryPoint       :='Nokta';
  TeeMsg_GalleryArea        :='Alan';
  TeeMsg_GalleryBar         :='Зubuk';
  TeeMsg_GalleryHorizBar    :='Yatay Зubuk';
  TeeMsg_Stack              :='Yэрэn';
  TeeMsg_GalleryPie         :='Elma';
  TeeMsg_GalleryCircled     :='Dairesel';
  TeeMsg_GalleryFastLine    :='Hэzlэ Зizgi';
  TeeMsg_GalleryHorizLine   :='Yatay Зizgi';

  TeeMsg_PieSample1         :='Arbalar';
  TeeMsg_PieSample2         :='Telefonlar';
  TeeMsg_PieSample3         :='Masalar';
  TeeMsg_PieSample4         :='Monitцrler';
  TeeMsg_PieSample5         :='Lambalar';
  TeeMsg_PieSample6         :='Klavyeler';
  TeeMsg_PieSample7         :='Bisikletler';
  TeeMsg_PieSample8         :='Sandalyeler';

  TeeMsg_GalleryLogoFont    :='Courier New';
  TeeMsg_Editing            :='%s dьzenleniyor';

  TeeMsg_GalleryStandard    :='Standart';
  TeeMsg_GalleryExtended    :='Эlave';
  TeeMsg_GalleryFunctions   :='Fonksiyonlar';

  TeeMsg_EditChart          :='Grafiрi &Dьzenle...';
  TeeMsg_PrintPreview       :='&Baskэ Цngцrьnьm...';
  TeeMsg_ExportChart        :='Grafiрi &Эhraз Et...';
  TeeMsg_CustomAxes         :='Kiюisel Eksenler...';

  TeeMsg_InvalidEditorClass :='%s: Dьzenleyici Sэnэfэ geзerli deрil: %s';
  TeeMsg_MissingEditorClass :='%s: Dьzenleyici Diyaloрuna sahip deрil';

  TeeMsg_GalleryArrow       :='Ok';

  TeeMsg_ExpFinish          :='&Bitir';
  TeeMsg_ExpNext            :='&Sonraki >';

  TeeMsg_GalleryGantt       :='Gantt';

  TeeMsg_GanttSample1       :='Dizayn';
  TeeMsg_GanttSample2       :='Prototip';
  TeeMsg_GanttSample3       :='Geliюtirme';
  TeeMsg_GanttSample4       :='Satэю';
  TeeMsg_GanttSample5       :='Pazarlama';
  TeeMsg_GanttSample6       :='Kalite Kontrol';
  TeeMsg_GanttSample7       :='Ьretim';
  TeeMsg_GanttSample8       :='Hata Ayэklama';
  TeeMsg_GanttSample9       :='Yeni Versiyon';
  TeeMsg_GanttSample10      :='Maliye';

  TeeMsg_ChangeSeriesTitle  :='Seri Baюlэрэnэ Deрiюtir';
  TeeMsg_NewSeriesTitle     :='Yeni Seri Baюlэрэ:';
  TeeMsg_DateTime           :='Tarih/Saat';
  TeeMsg_TopAxis            :='Ьst Eksen';
  TeeMsg_BottomAxis         :='Alt Eksen';
  TeeMsg_LeftAxis           :='Sol Eksen';
  TeeMsg_RightAxis          :='Saр Eksen';

  TeeMsg_SureToDelete       :='%s silinsin mi ?';
  TeeMsg_DateTimeFormat     :='Tarih/Saat Biзimi:';
  TeeMsg_Default            :='Varsayэlan';
  TeeMsg_ValuesFormat       :='Deрer &Biзimi:';
  TeeMsg_Maximum            :='Maksimum';
  TeeMsg_Minimum            :='Minimum';
  TeeMsg_DesiredIncrement   :='Эstenen %s Artэюэ';

  TeeMsg_IncorrectMaxMinValue:='Geзersiz Deрer. Sebep: %s';
  TeeMsg_EnterDateTime      :='Giriniz [Gьn Sayэsэ] [ss:dd:ss]';

  TeeMsg_SureToApply        :='Deрiюiklikler uygulansэn mэ ?';
  TeeMsg_SelectedSeries     :='(Seзilen Seri)';
  TeeMsg_RefreshData        :='Veriyi &Yenile';

  TeeMsg_DefaultFontSize    :={$IFDEF LINUX}'10'{$ELSE}'8'{$ENDIF};
  TeeMsg_DefaultEditorSize  :='419';
  TeeMsg_FunctionAdd        :='Toplam';
  TeeMsg_FunctionSubtract   :='Зэkart';
  TeeMsg_FunctionMultiply   :='Зarp';
  TeeMsg_FunctionDivide     :='Bцl';
  TeeMsg_FunctionHigh       :='Yьksek';
  TeeMsg_FunctionLow        :='Dьюьk';
  TeeMsg_FunctionAverage    :='Ortalama';

  TeeMsg_GalleryShape       :='Юekil';
  TeeMsg_GalleryBubble      :='Kabarcэk';
  TeeMsg_FunctionNone       :='Kopyala';

  TeeMsg_None               :='(hiзbiri)';

  TeeMsg_PrivateDeclarations:='{ Цzel tanэmlar }';
  TeeMsg_PublicDeclarations :='{ Genel tanэmlar }';

  TeeMsg_DefaultFontName    :=TeeMsg_DefaultEngFontName;

  TeeMsg_CheckPointerSize   :='Gцsterici bьyьklьрь deрeri sэfэrdan bьyьk olmalэ';

  //if folowing three lines  are palette pages in delphi toolbar no change, there is no turkish version of delphi
  tcAdditional              :='Additional'; //tcAdditional              :='Ekstra';
  tcDControls               :='Data Controls';//tcDControls               :='Veri Kontrolleri';
  tcQReport                 :='QReport';//tcQReport                 :='QReport';

  TeeMsg_About              :='TeeChart &Hakkэnda...';

  //Again, programmers use delphi in english usually so for myself I will prefer to use Data Set instead of turkish synonym
  TeeMsg_DataSet            :='Table/Query';//TeeMsg_DataSet            :='Veri Kьmesi';
  TeeMsg_AskDataSet         :='&Table/Query:';//TeeMsg_DataSet            :='&Veri Kьmesi:';



  TeeMsg_SingleRecord       :='Tek bir kayэt';
  TeeMsg_AskDataSource      :='&Veri Kьmesi:';

  TeeMsg_Summary            :='Цzet';

  TeeMsg_FunctionPeriod     :='Fonksyion periyodu >= 0 olmalэ';

  TeeMsg_TeeChartWizard     :='TeeChart Sihibazэ';

  TeeMsg_ClearImage         :='&Temizle';
  TeeMsg_BrowseImage        :='&Gцzat...';

  TeeMsg_WizardSureToClose  :='TeeChart Sihirbazэnэ kapatmak istediрinize emin misiniz ?';
  TeeMsg_FieldNotFound      :='% alanэ mevcut deрil';

  TeeMsg_DepthAxis          :='Derinlik Ekseni';
  TeeMsg_PieOther           :='Diрer';
  TeeMsg_ShapeGallery1      :='abc';
  TeeMsg_ShapeGallery2      :='123';
  TeeMsg_ValuesX            :='X';
  TeeMsg_ValuesY            :='Y';
  TeeMsg_ValuesPie          :='Pasta';
  TeeMsg_ValuesBar          :='Зubuk';
  TeeMsg_ValuesAngle        :='Aзэ';
  TeeMsg_ValuesGanttStart   :='Baюlangэз';
  TeeMsg_ValuesGanttEnd     :='Bitiю';
  TeeMsg_ValuesGanttNextTask:='SonrakiGцrev';
  TeeMsg_ValuesBubbleRadius :='Yarэзap';
  TeeMsg_ValuesArrowEndX    :='Bitiю X';
  TeeMsg_ValuesArrowEndY    :='Bitiю Y';
  TeeMsg_Legend             :='Aзэklayэcэ';
  TeeMsg_Title              :='Baюlэk';
  TeeMsg_Foot               :='Altlэk';
  TeeMsg_Period             :='Periyod';
  TeeMsg_PeriodRange        :='Periyod Uzanэmэ';
  TeeMsg_CalcPeriod         :='%s hesaplama юekli:';
  TeeMsg_SmallDotsPen       :='Kьзьk Nokta';

  TeeMsg_InvalidTeeFile     :='*.'+TeeMsg_TeeExtension+' dosyasэndaki grafik geзersiz ';
  TeeMsg_WrongTeeFileFormat :='*.'+TeeMsg_TeeExtension+' dosya biзimi hatalэ';
  TeeMsg_EmptyTeeFile       :='*.'+TeeMsg_TeeExtension+' dosyasэ boю';

  TeeMsg_ChartAxesCategoryName   := 'Grafik Eksenleri';
  TeeMsg_ChartAxesCategoryDesc   := 'Grafik Ekseni цzellik ve olaylarэ';
  TeeMsg_ChartWallsCategoryName  := 'Grafik Duvarlarэ';
  TeeMsg_ChartWallsCategoryDesc  := 'Grafik Duvar цzellik ve olaylarэ';
  TeeMsg_ChartTitlesCategoryName := 'Grafik Baюlэklarэ';
  TeeMsg_ChartTitlesCategoryDesc := 'Grafik Baюlэрэ цzellik ve olaylarэ';
  TeeMsg_Chart3DCategoryName     := '3B Grafik';
  TeeMsg_Chart3DCategoryDesc     := '3B Grafik цzellik ve olaylarэ';

  TeeMsg_CustomAxesEditor       :='Kiюiselleюtir ';
  TeeMsg_Series                 :='Seriler';
  TeeMsg_SeriesList             :='Seriler...';

  TeeMsg_PageOfPages            :='Sayfa %d / %d';
  TeeMsg_FileSize               :='%d byte';

  TeeMsg_First  :='Эlk';
  TeeMsg_Prior  :='Цnceki';
  TeeMsg_Next   :='Sonraki';
  TeeMsg_Last   :='Son';
  TeeMsg_Insert :='Yeni';
  TeeMsg_Delete :='Sil';
  TeeMsg_Edit   :='Dьzenle';
  TeeMsg_Post   :='Kaydet';
  TeeMsg_Cancel :='Vazgeз';

  TeeMsg_All    :='(tьmь)'; {las series}
  TeeMsg_Index  :='Эndis';
  TeeMsg_Text   :='Metin';

  TeeMsg_AsBMP        :='&Bitmap olarak';
  TeeMsg_BMPFilter    :='Bitmap (*.bmp)|*.bmp';
  TeeMsg_AsEMF        :='&Metafile olarak';
  TeeMsg_EMFFilter    :='Geliюmiю Metafile  (*.emf)|*.emf|Metafile (*.wmf)|*.wmf';
  TeeMsg_ExportPanelNotSet := 'Эhraз biзiminde panel цzelliрi atanmamэю.';

  TeeMsg_Normal    :='Normal';
  TeeMsg_NoBorder  :='Kenarsэz';
  TeeMsg_Dotted    :='Noktalэ';
  TeeMsg_Colors    :='Renkler';
  TeeMsg_Filled    :='Doldurulmuю';
  TeeMsg_Marks     :='Эюaretler';
  TeeMsg_Stairs    :='Basamaklar';
  TeeMsg_Points    :='Noktalar';
  TeeMsg_Height    :='Yьkseklik';
  TeeMsg_Hollow    :='Oyuk';
  TeeMsg_Point2D   :='2B Nokta';
  TeeMsg_Triangle  :='Ьзgen';
  TeeMsg_Star      :='Yэldэz';
  TeeMsg_Circle    :='Зamber';
  TeeMsg_DownTri   :='Aюaрэ Ьзgen';
  TeeMsg_Cross     :='Haз';
  TeeMsg_Diamond   :='Karo';
  TeeMsg_NoLines   :='Зizgisiz';
  TeeMsg_Stack100  :='%100 Yэрэlmэю';
  TeeMsg_Pyramid   :='Piramit';
  TeeMsg_Ellipse   :='Elips';
  TeeMsg_InvPyramid:='Ters Piramit';
  TeeMsg_Sides     :='Kenar';
  TeeMsg_SideAll   :='Tьm KenarTodas las caras';
  TeeMsg_Patterns  :='Desenler';
  TeeMsg_Exploded  :='Patlamэю';
  TeeMsg_Shadow    :='Gцlge';
  TeeMsg_SemiPie   :='Yarэm Pasta';
  TeeMsg_Rectangle :='DikDцrtgen';
  TeeMsg_VertLine  :='Dikey Зizgi';
  TeeMsg_HorizLine :='Yatay Зizgi';
  TeeMsg_Line      :='Зizgi';
  TeeMsg_Cube      :='Kьp';
  TeeMsg_DiagCross :='Зarpэ';

  TeeMsg_CanNotFindTempPath    :='Temp dizini blunamadэ';
  TeeMsg_CanNotCreateTempChart :='Temp dosyasэ oluюturulamэyor';
  TeeMsg_CanNotEmailChart      :='Grafik e-postalanamadэ. Mapi Hatasэ: %d';

  TeeMsg_SeriesDelete :='Seri Silme: Seri indisi %d sэnэrlar dэюэnda (min:0 , max:%d).';

  TeeMsg_AskLanguage  :='&Dil...';

  { TeeProCo }
  TeeMsg_GalleryPolar       :='Polar';
  TeeMsg_GalleryCandle      :='Mum';
  TeeMsg_GalleryVolume      :='Hacim';
  TeeMsg_GallerySurface     :='Yьzey';
  TeeMsg_GalleryContour     :='Kontur';
  TeeMsg_GalleryBezier      :='Bezier';
  TeeMsg_GalleryPoint3D     :='3B Nokta';
  TeeMsg_GalleryRadar       :='Radar';
  TeeMsg_GalleryDonut       :='Simit';
  TeeMsg_GalleryCursor      :='Эmleз';
  TeeMsg_GalleryBar3D       :='3B Зubuk';
  TeeMsg_GalleryBigCandle   :='Bьyьk Mum';
  TeeMsg_GalleryLinePoint   :='Nokta Зizgi';
  TeeMsg_GalleryHistogram   :='Histogram';
  TeeMsg_GalleryWaterFall   :='Юellale';
  TeeMsg_GalleryWindRose    :='Rьzgar Gьlь';
  TeeMsg_GalleryClock       :='Saat';
  TeeMsg_GalleryColorGrid   :='Renk Izgarasэ';
  TeeMsg_GalleryBoxPlot     :='Dikey Kutu';
  TeeMsg_GalleryHorizBoxPlot:='Yatay Kutu';
  TeeMsg_GalleryBarJoin     :='Зubuk Birleюim';
  TeeMsg_GallerySmith       :='Smith';
  TeeMsg_GalleryPyramid     :='Piramit';
  TeeMsg_GalleryMap         :='Harita';

  TeeMsg_PolyDegreeRange     :='Polinom derecesi 1 ile 20 arasэnda olmalэ';
  TeeMsg_AnswerVectorIndex   :='Cevap vektцr indisi 1 ile %d arasэnda olmalэ';
  TeeMsg_FittingError        :='Uyarlama hesaplamasэ yapэlamэyor';
  TeeMsg_PeriodRange         :='Periyod >= 0 olmalэ';
  TeeMsg_ExpAverageWeight    :='Ьssel Ort. Aрэrlэрэ 0 ile 1 arasэnda olmalэ';
  TeeMsg_GalleryErrorBar     :='Hata Зubuрu';
  TeeMsg_GalleryError        :='Hata';
  TeeMsg_GalleryHighLow      :='Yьksek-Dьюьk';
  TeeMsg_FunctionMomentum    :='Momentum';
  TeeMsg_FunctionMomentumDiv :='Mom.Bцlьmь';
  TeeMsg_FunctionExpAverage  :='Ьssel Ort.';
  TeeMsg_FunctionMovingAverage:='Hareketli Ort.';
  TeeMsg_FunctionExpMovAve   :='Ьssel Hareketli Ort.';
  TeeMsg_FunctionRSI         :='R.S.I.';
  TeeMsg_FunctionCurveFitting:='Kavis Uyarlama';
  TeeMsg_FunctionTrend       :='Trend';
  TeeMsg_FunctionExpTrend    :='Ьssel Trend';
  TeeMsg_FunctionLogTrend    :='Logaritmik Trend';
  TeeMsg_FunctionCumulative  :='Kьmьlatif';
  TeeMsg_FunctionStdDeviation:='Std. Sapma';
  TeeMsg_FunctionBollinger   :='Bollinger';
  TeeMsg_FunctionRMS         :='Root Mean Square';
  TeeMsg_FunctionMACD        :='MACD';
  TeeMsg_FunctionStochastic  :='Stokastik';
  TeeMsg_FunctionADX         :='ADX';

  TeeMsg_FunctionCount       :='Sayэ';
  TeeMsg_LoadChart           :='TeeChart grafiрi yьkle...';
  TeeMsg_SaveChart           :='TeeChart grafiрi kaydet...';
  TeeMsg_TeeFiles            :='TeeChart Pro dosyalarэ';

  TeeMsg_GallerySamples      :='Diрer';
  TeeMsg_GalleryStats        :='Эstatistik';

  TeeMsg_CannotFindEditor    :='Seri dьzenleyici editцr formu bulunamadэ: %s';

  TeeMsg_CannotLoadChartFromURL:='%s adresinden grafik yьkleme iюleminde hata. Hata Mesajэ: %d';
  TeeMsg_CannotLoadSeriesDataFromURL:='%s adresinden seri verisi yьklemesinde hata. Hata Mesajэ: %d';

  TeeMsg_Test                :='Test Et...';

  TeeMsg_ValuesDate          :='Tarih';
  TeeMsg_ValuesOpen          :='Aзэlэю';
  TeeMsg_ValuesHigh          :='Yьksek';
  TeeMsg_ValuesLow           :='Dьюьk';
  TeeMsg_ValuesClose         :='Kapanэю';
  TeeMsg_ValuesOffset        :='Ofset';
  TeeMsg_ValuesStdError      :='Std.Hata';

  TeeMsg_Grid3D              :='3B Izgara';

  TeeMsg_LowBezierPoints     :='Bezier nokta sayэsэ > 1 olmalэ';

  { TeeCommander component... }

  TeeCommanMsg_Normal   :='Normal';
  TeeCommanMsg_Edit     :='Dьzenle';
  TeeCommanMsg_Print    :='Yazdэr';
  TeeCommanMsg_Copy     :='Kopyala';
  TeeCommanMsg_Save     :='Kaydet';
  TeeCommanMsg_3D       :='3B';

  TeeCommanMsg_Rotating :='Rotasyon: %d° Elevasyon: %d°';
  TeeCommanMsg_Rotate   :='Dцndьr';

  TeeCommanMsg_Moving   :='Yatay Ofset: %d Dikey Ofset: %d';
  TeeCommanMsg_Move     :='Taюэ';

  TeeCommanMsg_Zooming  :='Bьyьt: %d %%';
  TeeCommanMsg_Zoom     :='Bьyьt';

  TeeCommanMsg_Depthing :='3B: %d %%';
  TeeCommanMsg_Depth    :='Derinlik';

  TeeCommanMsg_Chart    :='Grafik';
  TeeCommanMsg_Panel    :='Panel';

  TeeCommanMsg_RotateLabel:='Dцndьrmek iзin %s ''yi sьrьkleyin';
  TeeCommanMsg_MoveLabel  :='Taюэmak iзin %s'' yi sьrьkleyin';
  TeeCommanMsg_ZoomLabel  :='Bьyьtmek iзin %s'' yi sьrьkleyin';
  TeeCommanMsg_DepthLabel :='3B''yi ayarlamak iзin %s''yi sьrьkleyin';

  TeeCommanMsg_NormalLabel:='Bьyьtmek iзin Sol dьрmesini, kaydэrmak iзin Saр dьрmesini sьrьkleyin';
  TeeCommanMsg_NormalPieLabel:='Pasta dilimini patlatmak iзin o dilimi sьrьkleyin';

  TeeCommanMsg_PieExploding := 'Dilim: %d Patlama: %d %%';

  TeeMsg_TriSurfaceLess:='Nokta sayэsэ >= 4 olmalэ';
  TeeMsg_TriSurfaceAllColinear:='Tьm yardэmcэ зizgisel veri noktalarэ';
  TeeMsg_TriSurfaceSimilar:='Benzer noktalar - iюlemi devam ettiremiyorum';
  TeeMsg_GalleryTriSurface:='Ьзgensel Yьzey';

  TeeMsg_AllSeries := 'Tьm Seriler';
  TeeMsg_Edit      := 'Dьzenle';

  TeeMsg_GalleryFinancial    :='Finansal';

  TeeMsg_CursorTool    :='Эmleз';
  TeeMsg_DragMarksTool :='Эюaret Sьrьkleyici';
  TeeMsg_AxisArrowTool :='Eksen Oklarэ';
  TeeMsg_DrawLineTool  :='Зizgi Зizme';
  TeeMsg_NearestTool   :='En Yakэn Nokta';
  TeeMsg_ColorBandTool :='Renk Bandэ';
  TeeMsg_ColorLineTool :='Renk Зizgisi';
  TeeMsg_RotateTool    :='Dцndьr';
  TeeMsg_ImageTool     :='Gцrьntь';
  TeeMsg_MarksTipTool  :='Эюaret Tavsiyeleri';

  TeeMsg_CantDeleteAncestor  :='Ьst seviyemi (ancestor) silemiyorum';

  TeeMsg_Load            :='Yьkle...';
  TeeMsg_NoSeriesSelected:='Seri seзilmedi';

  { TeeChart Actions }
  TeeMsg_CategoryChartActions  :='Grafik';
  TeeMsg_CategorySeriesActions :='Grafik Serileri';

  TeeMsg_Action3D               :='&3B';
  TeeMsg_Action3DHint           :='2B / 3B anahtarэ';
  TeeMsg_ActionSeriesActive     :='&Aktifleюtir';
  TeeMsg_ActionSeriesActiveHint :='Serileri Gцster / Sakla';
  TeeMsg_ActionEditHint         :='Grafiрi Dьzenle';
  TeeMsg_ActionEdit             :='&Dьzenle...';
  TeeMsg_ActionCopyHint         :='Hafэzaya Kopyala';
  TeeMsg_ActionCopy             :='&Kopyala';
  TeeMsg_ActionPrintHint        :='Grafik baskэ цnizleme';
  TeeMsg_ActionPrint            :='&Baskэ Цnizleme...';
  TeeMsg_ActionAxesHint         :='Eksenleri Gцster / Sakla';
  TeeMsg_ActionAxes             :='&Eksenler';
  TeeMsg_ActionGridsHint        :='Izgarayэ Gцster / Sakla';
  TeeMsg_ActionGrids            :='&Izgara';
  TeeMsg_ActionLegendHint       :='Aзэklayэcэlarэ Gцster / Sakla';
  TeeMsg_ActionLegend           :='&Aзэklayэcэlar';
  TeeMsg_ActionSeriesEditHint   :='Serileri Dьzenle';
  TeeMsg_ActionSeriesMarksHint  :='Эюaretleri Gцster / Sakla';
  TeeMsg_ActionSeriesMarks      :='&Эюaretler';
  TeeMsg_ActionSaveHint         :='Grafiрi Kaydet';
  TeeMsg_ActionSave             :='&Kaydet...';

  TeeMsg_CandleBar              :='Зubuk';
  TeeMsg_CandleNoOpen           :='Aзlэюэ gizle';
  TeeMsg_CandleNoClose          :='Kapanэюэ gizle';
  TeeMsg_NoLines                :='Зizgileri gizle';
  TeeMsg_NoHigh                 :='Yьkseрi gizle';
  TeeMsg_NoLow                  :='Dьюьрь gizle';
  TeeMsg_ColorRange             :='Renk Uzanэmэ';
  TeeMsg_WireFrame              :='Tel Зerзeve';
  TeeMsg_DotFrame               :='Nokta Зerзeve';
  TeeMsg_Positions              :='Pozisyonlar';
  TeeMsg_NoGrid                 :='Izgarayэ gizle';
  TeeMsg_NoPoint                :='Noktalarэ gizle';
  TeeMsg_NoLine                 :='Зizgileri gizle';
  TeeMsg_Labels                 :='Etiketler';
  TeeMsg_NoCircle               :='Daireleri gizle';
  TeeMsg_Lines                  :='Зizgiler';
  TeeMsg_Border                 :='Sэnэr';

  TeeMsg_SmithResistance      :='Direnз';
  TeeMsg_SmithReactance       :='Reaktans';

  TeeMsg_Column  :='Sьtun';

  TeeMsg_Separator            :='Ayraз';
  TeeMsg_FunnelSegment        :='Kэsэm ';
  TeeMsg_FunnelSeries         :='Huni';
  TeeMsg_FunnelPercent        :='0.00 %';
  TeeMsg_FunnelExceed         :='Kota aюэldэ';
  TeeMsg_FunnelWithin         :=' kota iзinde';
  TeeMsg_FunnelBelow          :=' veya kota altэnda';
  TeeMsg_CalendarSeries       :='Takvim';
  TeeMsg_DeltaPointSeries     :='Delta Nokta';
  TeeMsg_ImagePointSeries     :='Gцrьntь Nokta';
  TeeMsg_ImageBarSeries       :='Gцrьntь Зubuk';
  TeeMsg_SeriesTextFieldZero  :='SeriesText: Alan indisi sэfэrdan bьyьk olmalэdэr.';

  TeeMsg_AsJPEG        :='&JPEG olarak';
  TeeMsg_JPEGFilter    :='JPEG dosyalarэ (*.jpg)|*.jpg';
  TeeMsg_AsGIF         :='&GIF olarak';
  TeeMsg_GIFFilter     :='GIF dosyalarэ (*.gif)|*.gif';
  TeeMsg_AsPNG         :='&PNG olarak';
  TeeMsg_PNGFilter     :='PNG dosyalarэ (*.png)|*.png';
  TeeMsg_AsPCX         :='PC&X olarak';
  TeeMsg_PCXFilter     :='PCX dosyalarэ (*.pcx)|*.pcx';
  TeeMsg_AsVML         :='&VML (HTM) olarak';
  TeeMsg_VMLFilter     :='VML dosyalarэ (*.htm)|*.htm';

  TeeMsg_Origin               := 'Baюlangэз';
  TeeMsg_Transparency         := 'Saydamlэk';
  TeeMsg_Box                  := 'Kutu';
  TeeMsg_ExtrOut              := 'ExtrOut';
  TeeMsg_MildOut              := 'MildOut';
  TeeMsg_PageNumber           := 'Sayfa No';
  TeeMsg_TextFile             := 'Metin Dosya';

  TeeMsg_DragPoint            := 'Drag Point';
  TeeMsg_OpportunityValues    := 'OpportunityValues';
  TeeMsg_QuoteValues          := 'QuoteValues';

  // TeeConst

  TeeMsg_FunctionCustom   :='y = f(x)';
  TeeMsg_AsPDF            :='&PDF olarak';
  TeeMsg_PDFFilter        :='PDF dosyalarэ (*.pdf)|*.pdf';
  TeeMsg_AsPS             :='PostScript olarak';
  TeeMsg_PSFilter         :='PostScript dosyalarэ (*.eps)|*.eps';
  TeeMsg_GalleryHorizArea :='Yatay'#13'Alan';
  TeeMsg_SelfStack        :='Kendi Ьzerine Yэрэlmэю';
  TeeMsg_DarkPen          :='Koyu Kenar';
  TeeMsg_SelectFolder     :='Veritabanэ klasцrьnь seз';
  TeeMsg_BDEAlias         :='&Alias:';   // Turkish translation is not proper
  TeeMsg_ADOConnection    :='&Baрlantэ';

  // TeeProCo

  TeeMsg_FunctionSmooth       :='Yumuюatma';
  TeeMsg_FunctionCross        :='Kesiюme Noktalarэ';
  TeeMsg_GridTranspose        :='3B Izgara Transpozesi';
  TeeMsg_FunctionCompress     :='Sэkэюtэrma';
  TeeMsg_ExtraLegendTool      :='Extra Aзэklayэcэ';
  TeeMsg_FunctionCLV          :='Kapanэю Konum'#13'Deрeri';
  TeeMsg_FunctionOBV          :='On Balance'#13'Volume';
  TeeMsg_FunctionCCI          :='Commodity'#13'Channel Index';
  TeeMsg_FunctionPVO          :='Volume'#13'Oscillator';
  TeeMsg_SeriesAnimTool       :='Seri Animasyonu';
  TeeMsg_GalleryPointFigure   :='Point & Figure';
  TeeMsg_Up                   :='Yukarэ';
  TeeMsg_Down                 :='Aюaрэ';
  TeeMsg_GanttTool            :='Gantt Sьrьkle';
  TeeMsg_XMLFile              :='XML dosya';
  TeeMsg_GridBandTool         :='Izgara ve Bant aracэ';
  TeeMsg_FunctionPerf         :='Performans';
  TeeMsg_GalleryGauge         :='Gauge';
  TeeMsg_GalleryGauges        :='Gauges';
  TeeMsg_ValuesVectorEndZ     :='Bitiю';
  TeeMsg_GalleryVector3D      :='Vektцr 3B';
  TeeMsg_Gallery3D            :='3B';
  TeeMsg_GalleryTower         :='Kule';
  TeeMsg_SingleColor          :='Tek Renk';
  TeeMsg_Cover                :='Kapla';
  TeeMsg_Cone                 :='Koni';
  TeeMsg_PieTool              :='Elma Dilimleri';

  TeeMsg_View2D               :='2D';
  TeeMsg_Outline              :='Sinir';

  TeeMsg_Stop                 :='Durdur';
  TeeMsg_Execute              :='ЗalIЮtir !';
  TeeMsg_Themes               :='Temalar';
  TeeMsg_LightTool            :='2D IЮIKLANDIRMA';
  TeeMsg_Current              :='ЮЭMDЭKЭ';
  TeeMsg_FunctionCorrelation  :='Korrelasyon';
  TeeMsg_FunctionVariance     :='Varyans';
  TeeMsg_GalleryBubble3D      :='Balon 3D';
  TeeMsg_GalleryHorizHistogram:='Yatay'#13'HЭstogram';
  TeeMsg_FunctionPerimeter    :='Зevre';
  TeeMsg_SurfaceNearestTool   :='YЬzey en Yakin';
  TeeMsg_AxisScrollTool       :='Eksen Kaydirma ЗubuРu';
  TeeMsg_RectangleTool        :='DЭkdЦrtgen';
  TeeMsg_GalleryPolarBar      :='Kutup ЗЭzgЭsЭ';
  TeeMsg_AsWapBitmap          :='Wap Bitmap';
  TeeMsg_WapBMPFilter         :='Wap Bitmap (*.wbmp)|*.wbmp';
  TeeMsg_ClipSeries           :='SerЭlerЭ Kes';
  TeeMsg_SeriesBandTool       :='SerЭ Bandi';
end;

Procedure TeeCreateTurkish;
begin
  if not Assigned(TeeTurkishLanguage) then
  begin
    TeeTurkishLanguage:=TLanguageStrings.Create;
    TeeTurkishLanguage.Text:=

'LABELS=Etiketler'+NewLine+
'DATASET=Veri Kьmesi'+NewLine+
'ALL RIGHTS RESERVED.=Tьm haklarэ saklэdэr.'+NewLine+
'APPLY=Uygula'+NewLine+
'CLOSE=Kapat'+NewLine+
'OK=Tamam'+NewLine+
'OPTIONS=Seзimler'+NewLine+
'FORMAT=Biзim'+NewLine+
'TEXT=Metin'+NewLine+
'GRADIENT=Eрim'+NewLine+
'SHADOW=Gцlge'+NewLine+
'POSITION=Pozisyon'+NewLine+
'LEFT=Sol'+NewLine+
'TOP=Ьst'+NewLine+
'CUSTOM=Kiюisel'+NewLine+
'PEN=Kalem'+NewLine+
'PATTERN=Desen'+NewLine+
'SIZE=Boyut'+NewLine+
'BEVEL=Yьkselti'+NewLine+
'INVERTED=Ters'+NewLine+
'INVERTED SCROLL=Ters Kaydэrma'+NewLine+
'BORDER=Sэnэr'+NewLine+
'ORIGIN=Baюlangэз'+NewLine+
'USE ORIGIN=Kullanэlacak Baюlangэз'+NewLine+
'AREA LINES=Alan Зizgileri'+NewLine+
'AREA=Alan'+NewLine+
'COLOR=Renk'+NewLine+
'SERIES=Seriler'+NewLine+
'SUM=Toplam'+NewLine+
'DAY=Gьn'+NewLine+
'QUARTER=Зeyrek'+NewLine+
'(MAX)=(maks)'+NewLine+
'(MIN)=(min)'+NewLine+
'VISIBLE=Gцrьnьr'+NewLine+
'CURSOR=Эmleз'+NewLine+
'GLOBAL=Global'+NewLine+
'X=X'+NewLine+
'Y=Y'+NewLine+
'Z=Z'+NewLine+
'3D=3B'+NewLine+
'HORIZ. LINE=Yatay Зizgi'+NewLine+
'LABEL AND PERCENT=Etiket ve Yьzde'+NewLine+
'LABEL AND VALUE=Etiket ve Deрer'+NewLine+
'LABEL AND PERCENT TOTAL=Etiket ve Yьzde Toplam'+NewLine+
'PERCENT TOTAL=Yьzde Toplam'+NewLine+
'MSEC.=msan.'+NewLine+
'SUBTRACT=Зэkart'+NewLine+
'MULTIPLY=Зarp'+NewLine+
'DIVIDE=Bцl'+NewLine+
'STAIRS=Basamaklar'+NewLine+
'MOMENTUM=Momentum'+NewLine+
'AVERAGE=Ortalama'+NewLine+
'XML=XML'+NewLine+
'HTML TABLE=HTML Tablosu'+NewLine+
'EXCEL=Excel'+NewLine+
'NONE=Hiзbiri'+NewLine+
'(NONE)=Hiзbiri'+NewLine+
'WIDTH=Geniюlik'+NewLine+
'HEIGHT=Yьkseklik'+NewLine+
'COLOR EACH=Herbirini Renklendir'+NewLine+
'STACK=Yэрэn'+NewLine+
'STACKED=Yэрэlmэю'+NewLine+
'STACKED 100%=%100 yэрэlmэю'+NewLine+
'AXIS=Eksen'+NewLine+
'LENGTH=Uzunluk'+NewLine+
'CANCEL=Vazgeз'+NewLine+
'SCROLL=Kaydэr'+NewLine+
'INCREMENT=Artэю'+NewLine+
'VALUE=Deрer'+NewLine+
'STYLE=Stil'+NewLine+
'JOIN=Birleюtir'+NewLine+
'AXIS INCREMENT=Eksen Artэюэ'+NewLine+
'AXIS MAXIMUM AND MINIMUM=Eksen Maksimum ve minimumu'+NewLine+
'% BAR WIDTH=% Зubuk Geniюliрi %'+NewLine+
'% BAR OFFSET=% Зubuk Ofseti'+NewLine+
'BAR SIDE MARGINS=Зubuk Yan Marjinleri'+NewLine+
'AUTO MARK POSITION=Otomatik Эюaret Pozisyonlarэ.'+NewLine+
'DARK BAR 3D SIDES=Koyu Зubuk 3B Yanlarэ'+NewLine+
'MONOCHROME=Tek Renkli'+NewLine+
'COLORS=Renkler'+NewLine+
'DEFAULT=Varsayэlan'+NewLine+
'MEDIAN=Medyan'+NewLine+
'IMAGE=Gцrьntь'+NewLine+
'DAYS=Gьnler'+NewLine+
'WEEKDAYS=Эю Gьnleri'+NewLine+
'TODAY=Bugьn'+NewLine+
'SUNDAY=Pazar'+NewLine+
'MONTHS=Aylar'+NewLine+
'LINES=Зizgiler'+NewLine+
'UPPERCASE=Bьyьk Harf'+NewLine+
'STICK=Mum'+NewLine+
'CANDLE WIDTH=Mum Geniюliрi'+NewLine+
'BAR=Зubuk'+NewLine+
'OPEN CLOSE=Aзэlэю Kapanэю'+NewLine+
'DRAW 3D=3B Зiz'+NewLine+
'DARK 3D=Koyu 3B'+NewLine+
'SHOW OPEN=Aзэlэюэ gцster'+NewLine+
'SHOW CLOSE=Kapanэюэ Gцster'+NewLine+
'UP CLOSE=Yьkselen Kapanэю'+NewLine+
'DOWN CLOSE=Dьюen Kapanэю'+NewLine+
'CIRCLED=Dairesel'+NewLine+
'CIRCLE=Daire'+NewLine+
'3 DIMENSIONS=3 Boyutlu'+NewLine+
'ROTATION=Rotasyon'+NewLine+
'RADIUS=Yarэзap'+NewLine+
'HOURS=Saatler'+NewLine+
'HOUR=Saat'+NewLine+
'MINUTES=Dakikalar'+NewLine+
'SECONDS=Saniyeler'+NewLine+
'FONT=Yazэ Tipi'+NewLine+
'INSIDE=Эз Kэsэm'+NewLine+
'ROTATED=Dцndьrьlmью'+NewLine+
'ROMAN=Roma'+NewLine+
'TRANSPARENCY=Saydamlэk'+NewLine+
'DRAW BEHIND=Arkaya Зiz'+NewLine+
'RANGE=Uzanэm'+NewLine+
'PALETTE=Palet'+NewLine+
'STEPS=Adэmlar'+NewLine+
'GRID=Izgara'+NewLine+
'GRID SIZE=Izgara Boyu'+NewLine+
'ALLOW DRAG=Sьrьklemeye Эzin Ver'+NewLine+
'AUTOMATIC=Otomatik'+NewLine+
'LEVEL=Seviye'+NewLine+
'LEVELS POSITION=Seviye Pozisyonu'+NewLine+
'SNAP=Tuttur'+NewLine+
'FOLLOW MOUSE=Fareyi Эzle'+NewLine+
'TRANSPARENT=Saydam'+NewLine+
'ROUND FRAME=Oval Зerзeve'+NewLine+
'FRAME=Зerзeve'+NewLine+
'START=Baюlangэз'+NewLine+
'END=Bitiю'+NewLine+
'MIDDLE=Orta'+NewLine+
'NO MIDDLE=Orta Yok'+NewLine+
'DIRECTION=Yцn'+NewLine+
'DATASOURCE=Veri Kaynaрэ'+NewLine+
'AVAILABLE=Mevcut'+NewLine+
'SELECTED=Seзilen'+NewLine+
'CALC=Hesapla'+NewLine+
'GROUP BY=Grupla'+NewLine+
'OF=/'+NewLine+
'HOLE %=Delik %'+NewLine+
'RESET POSITIONS=Pozisyonlarэ Sэfэrla'+NewLine+
'MOUSE BUTTON=Fare Butonu'+NewLine+
'ENABLE DRAWING=Зizime Эzin Ver'+NewLine+
'ENABLE SELECT=Seзime Эzin Ver'+NewLine+
'ORTHOGONAL=Ortagonal'+NewLine+
'ANGLE=Aзэ'+NewLine+
'ZOOM TEXT=Metni Bьyьt'+NewLine+
'PERSPECTIVE=Perspektif'+NewLine+
'ZOOM=Bьyьt'+NewLine+
'ELEVATION=Yьkseklik'+NewLine+
'BEHIND=Arkada'+NewLine+
'AXES=Eksenler'+NewLine+
'SCALES=Цlзekler'+NewLine+
'TITLE=Baюlэk'+NewLine+
'TICKS=Tikler'+NewLine+
'MINOR=Minцr'+NewLine+
'CENTERED=Ortalэ'+NewLine+
'CENTER=Orta'+NewLine+
'PATTERN COLOR EDITOR=Desen Renk Dьzenleyici'+NewLine+
'START VALUE=Baюlangэз Deрeri'+NewLine+
'END VALUE=Bitiю Deрeri'+NewLine+
'COLOR MODE=Renk Modu'+NewLine+
'LINE MODE=Цizgi Modu'+NewLine+
'HEIGHT 3D=3B Yьkseklik'+NewLine+
'OUTLINE=Sэnэr'+NewLine+
'PRINT PREVIEW=Baskэ Цnizleme'+NewLine+
'ANIMATED=Hareketli'+NewLine+
'ALLOW=Эzin Ver'+NewLine+
'DASH=Kэsa Зizgi'+NewLine+
'DOT=Nokta'+NewLine+
'DASH DOT DOT=Зizgi Nokta Nokta'+NewLine+
'PALE=Soluk'+NewLine+
'STRONG=Parlak'+NewLine+
'WIDTH UNITS=Birim'+NewLine+
'FOOT=Altlэk'+NewLine+
'SUBFOOT=Эkincil Altlэk'+NewLine+
'SUBTITLE=Alt Baюlэk'+NewLine+
'LEGEND=Aзэklayэcэ'+NewLine+
'COLON=Kolon'+NewLine+
'AXIS ORIGIN=Eksen Baюlangэcэ'+NewLine+
'UNITS=Birim'+NewLine+
'PYRAMID=Piramit'+NewLine+
'DIAMOND=Karo'+NewLine+
'CUBE=Kьp'+NewLine+
'TRIANGLE=Ьзgen'+NewLine+
'STAR=Yэldэz'+NewLine+
'SQUARE=Kare'+NewLine+
'DOWN TRIANGLE=Aюaрэ Ьзgen'+NewLine+
'SMALL DOT=Noktacэk'+NewLine+
'LOAD=Yьkle'+NewLine+
'FILE=Dosya'+NewLine+
'RECTANGLE=Dikdцrtgen'+NewLine+
'HEADER=Baюlэk'+NewLine+
'CLEAR=Temizle'+NewLine+
'ONE HOUR=Bir Saat'+NewLine+
'ONE YEAR=Bir Yэl'+NewLine+
'ELLIPSE=Elips'+NewLine+
'CONE=Koni'+NewLine+
'ARROW=Ok'+NewLine+
'CYLLINDER=Silindir'+NewLine+
'TIME=Zaman'+NewLine+
'BRUSH=Fэrзa'+NewLine+
'LINE=Зizgi'+NewLine+
'VERTICAL LINE=Dikey Зizgi'+NewLine+
'AXIS ARROWS=Eksen Oklarэ'+NewLine+
'MARK TIPS=Эюaret Tavsiyeleri'+NewLine+
'DASH DOT=Зizgi Nokta'+NewLine+
'COLOR BAND=Renk Bandэ'+NewLine+
'COLOR LINE=Renk Зizgisi'+NewLine+
'INVERT. TRIANGLE=Ters Ьзgen'+NewLine+
'INVERT. PYRAMID=Ters Piramit'+NewLine+
'INVERTED PYRAMID=Ters Piramit'+NewLine+
'SERIES DATASOURCE TEXT EDITOR=Seri veri kaynaрэ dьzenleyicisi'+NewLine+
'SOLID=Yekpare'+NewLine+
'WIREFRAME=Tel Зerзeve'+NewLine+
'DOTFRAME=Noktalar'+NewLine+
'SIDE BRUSH=Yanal Fэrзa'+NewLine+
'SIDE=Yan'+NewLine+
'SIDE ALL=Tьm Yanlar'+NewLine+
'ANNOTATION=Not'+NewLine+
'ROTATE=Dцndьr'+NewLine+
'SMOOTH PALETTE=Yumuюak Palet'+NewLine+
'CHART TOOLS GALLERY=Grafik Araз Galerisi'+NewLine+
'ADD=Ekle'+NewLine+
'BORDER EDITOR=Sэnэr Dьzenleyici'+NewLine+
'DRAWING MODE=Зizim Modu'+NewLine+
'CLOSE CIRCLE=Kapalэ Daire'+NewLine+
'PICTURE=Resim'+NewLine+
'NATIVE=Yerel'+NewLine+
'DATA=Veri'+NewLine+
'KEEP ASPECT RATIO=Kenar Uzunluk Oranlarэnэ Koru'+NewLine+
'COPY=Kopyala'+NewLine+
'SAVE=Kaydet'+NewLine+
'SEND=Gцnder'+NewLine+
'INCLUDE SERIES DATA=Seri Verisini Dahil Et'+NewLine+
'FILE SIZE=Dosya Boyutu'+NewLine+
'INCLUDE=Dahil Et'+NewLine+
'POINT INDEX=Nokta Эndisi'+NewLine+
'POINT LABELS=Nokta Etiketleri'+NewLine+
'DELIMITER=Ayraз'+NewLine+
'DEPTH=Derinlik'+NewLine+
'COMPRESSION LEVEL=Sэkэюtэrma Seviyesi'+NewLine+
'COMPRESSION=Sэkэюtэrma'+NewLine+
'PATTERNS=Desenler'+NewLine+
'LABEL=Etiket'+NewLine+
'GROUP SLICES=Grup Bцlьmleri'+NewLine+
'EXPLODE BIGGEST=En Bьyьрь Patlat'+NewLine+
'TOTAL ANGLE=Toplam Aзэ'+NewLine+
'HORIZ. SIZE=Yatay Boyut'+NewLine+
'VERT. SIZE=Dikey Boyut'+NewLine+
'SHAPES=Юekiller'+NewLine+
'INFLATE MARGINS=Marjinleri Geniюlet'+NewLine+
'QUALITY=Kalite'+NewLine+
'SPEED=Hэz'+NewLine+
'% QUALITY=Kalite Yьzdesi'+NewLine+
'GRAY SCALE=Gri Цlзek'+NewLine+
'PERFORMANCE=Performans'+NewLine+
'BROWSE=Gцzat'+NewLine+
'TILED=Mozayik'+NewLine+
'HIGH=Yьksek'+NewLine+
'LOW=Dьюьk'+NewLine+
'DATABASE CHART=Veritabanэ Grafiрi'+NewLine+
'NON DATABASE CHART=Veritabanэ Olmayan Grafik'+NewLine+
'HELP=Yardэm'+NewLine+
'NEXT >=Эleri >'+NewLine+
'< BACK=< Geri'+NewLine+
'TEECHART WIZARD=TeeChart Sihirbazэ'+NewLine+
'PERCENT=Yьzde'+NewLine+
'PIXELS=Piksel'+NewLine+
'ERROR WIDTH=Hata Geniюliрi'+NewLine+
'ENHANCED=Geliюmiю'+NewLine+
'VISIBLE WALLS=Gцrьnьr Duvarlar'+NewLine+
'ACTIVE=Aktif'+NewLine+
'DELETE=Sil'+NewLine+
'ALIGNMENT=Hiza'+NewLine+
'ADJUST FRAME=Зerзeveyi Ayarla'+NewLine+
'HORIZONTAL=Yatay'+NewLine+
'VERTICAL=Dikey'+NewLine+
'VERTICAL POSITION=Dikey Pozisyon'+NewLine+
'NUMBER=Sayэ'+NewLine+
'LEVELS=Seviyeler'+NewLine+
'OVERLAP=Ьstьste Bindir'+NewLine+
'STACK 100%=%100 Yэрэnla'+NewLine+
'MOVE=Taюэ'+NewLine+
'CLICK=Tэkla'+NewLine+
'DELAY=Gecikme'+NewLine+
'DRAW LINE=Зizgi Зiz'+NewLine+
'FUNCTIONS=Fonksyiyonlar'+NewLine+
'SOURCE SERIES=Kaynak Seriler'+NewLine+
'ABOVE=Ьst'+NewLine+
'BELOW=Alt'+NewLine+
'Dif. Limit=Fark Limiti'+NewLine+
'WITHIN=Эзinde'+NewLine+
'EXTENDED=Uzatэlmэю'+NewLine+
'STANDARD=Standart'+NewLine+
'STATS=Эstistik'+NewLine+
'FINANCIAL=FЭnsnsal'+NewLine+
'OTHER=Diрer'+NewLine+
'TEECHART GALLERY=TeeChart Galerisi'+NewLine+
'CONNECTING LINES=Noktalarэ Birleюtir'+NewLine+
'REDUCTION=Azaltma'+NewLine+
'LIGHT=Iюэk'+NewLine+
'INTENSITY=Yoрunluk'+NewLine+
'FONT OUTLINES=Yazэ Sэnэrlarэ'+NewLine+
'SMOOTH SHADING=Yumuюak Gцlgeleme'+NewLine+
'AMBIENT LIGHT=Зevre Iюэрэ'+NewLine+
'MOUSE ACTION=Fare Hareketi'+NewLine+
'CLOCKWISE=Saat Yцnь'+NewLine+
'ANGLE INCREMENT=Aзэ Artэюэ'+NewLine+
'RADIUS INCREMENT=Yarэзap Artэюэ'+NewLine+
'PRINTER=Yazэcэ'+NewLine+
'SETUP=Ayarlar'+NewLine+
'ORIENTATION=Oryantasyon'+NewLine+
'PORTRAIT=Dikey'+NewLine+
'LANDSCAPE=Yatay'+NewLine+
'MARGINS (%)=Marjinler (%)'+NewLine+
'MARGINS=Marjinler'+NewLine+
'DETAIL=Detay'+NewLine+
'MORE=Daha'+NewLine+
'PROPORTIONAL=Orantэlэ'+NewLine+
'VIEW MARGINS=Marjinleri Gцster'+NewLine+
'RESET MARGINS=Marjinleri Sэfэrla'+NewLine+
'PRINT=Yazdэr'+NewLine+
'TEEPREVIEW EDITOR=Baskэ Цnizleme Dьzenleyicisi'+NewLine+
'ALLOW MOVE=Taюэmaya Эzin ver'+NewLine+
'ALLOW RESIZE=Boyut Deрiюtirmeye Эzin Ver'+NewLine+
'SHOW IMAGE=Gцrьntьyь Gцster'+NewLine+
'DRAG IMAGE=Gцrьntьyь Зiz'+NewLine+
'AS BITMAP=Bitmap olarak'+NewLine+
'SIZE %=Boyut %'+NewLine+
'FIELDS=Alanlar'+NewLine+
'SOURCE=Kaynak'+NewLine+
'SEPARATOR=Ayraз'+NewLine+
'NUMBER OF HEADER LINES=Baюlэk satэr sayэsэ'+NewLine+
'COMMA=Virgьl'+NewLine+
'EDITING=Dьzenliyor'+NewLine+
'TAB=Зizelgeleme'+NewLine+
'SPACE=Boюluk'+NewLine+
'ROUND RECTANGLE=Oval Dikdцrtgen'+NewLine+
'BOTTOM=Alt'+NewLine+
'RIGHT=Saр'+NewLine+
'C PEN=C Kalem'+NewLine+
'R PEN=R Kalem'+NewLine+
'C LABELS=C Etiketler'+NewLine+
'R LABELS=R Etiketler'+NewLine+
'MULTIPLE BAR=Birden Зok Зubuk'+NewLine+
'MULTIPLE AREAS=Birden Зok Alan'+NewLine+
'STACK GROUP=Yэрэn Grubu'+NewLine+
'BOTH=Эkisi de'+NewLine+
'BACK DIAGONAL=Ters Diyagonal'+NewLine+
'B.DIAGONAL=Ters Diyagonal'+NewLine+
'DIAG.CROSS=Diyagonal Haз'+NewLine+
'WHISKER=Kedi Bэyэрэ'+NewLine+
'CROSS=Haз'+NewLine+
'DIAGONAL CROSS=Diyagonal Haз'+NewLine+
'LEFT RIGHT=Sol Saр'+NewLine+
'RIGHT LEFT=Saр Sol'+NewLine+
'FROM CENTER=Merkezden'+NewLine+
'FROM TOP LEFT=Sol Ьstten'+NewLine+
'FROM BOTTOM LEFT=Saр Alttan'+NewLine+
'SHOW WEEKDAYS=Эюgьnlerini Gцster'+NewLine+
'SHOW MONTHS=Aylarэ Gцster'+NewLine+
'SHOW PREVIOUS BUTTON=Цnceki Butonunu Gцster'+NewLine+
'SHOW NEXT BUTTON=Ver Sonraki Butonunu Gцster'+NewLine+
'TRAILING DAYS=Эzleyen Gьnler'+NewLine+
'SHOW TODAY=Bugьnь Gцster'+NewLine+
'TRAILING=Эzleyen'+NewLine+
'LOWERED=Alзaltэlmэю'+NewLine+
'RAISED=Yьkseltilmiю'+NewLine+
'HORIZ. OFFSET=Yatay Ofset'+NewLine+
'VERT. OFFSET=Dikey Ofset'+NewLine+
'INNER=Dahili'+NewLine+
'LEN=Uzunluk'+NewLine+
'AT LABELS ONLY=Sadece etiketlerde'+NewLine+
'MAXIMUM=Maksimum'+NewLine+
'MINIMUM=Minimum'+NewLine+
'CHANGE=Deрiюtir'+NewLine+
'LOGARITHMIC=Logaritmik'+NewLine+
'LOG BASE=Log. Tabanэ'+NewLine+
'DESIRED INCREMENT=Эstenen Artэю'+NewLine+
'(INCREMENT)=(Artэю)'+NewLine+
'MULTI-LINE=Зoklu-Зizgi'+NewLine+
'MULTI LINE=Зoklu Зizgi'+NewLine+
'RESIZE CHART=Grafiрi Yeniden Boyutlandэr'+NewLine+
'X AND PERCENT=X ve Yьzde'+NewLine+
'X AND VALUE=X ve Deрer'+NewLine+
'RIGHT PERCENT=Daр Yьzde'+NewLine+
'LEFT PERCENT=Sol Yьzde'+NewLine+
'LEFT VALUE=Sol Deрer'+NewLine+
'RIGHT VALUE=Saр Deрer'+NewLine+
'PLAIN=Sade'+NewLine+
'LAST VALUES=Son Deрerler'+NewLine+
'SERIES VALUES=Seri Deрerleri'+NewLine+
'SERIES NAMES=Seri Adlarэ'+NewLine+
'NEW=Yeni'+NewLine+
'EDIT=Dьzenle'+NewLine+
'PANEL COLOR=Panel Rengi'+NewLine+
'TOP BOTTOM=Ьst Alt'+NewLine+
'BOTTOM TOP=Alt Ьst'+NewLine+
'DEFAULT ALIGNMENT=Varsayэlan Hizalama'+NewLine+
'EXPONENTIAL=Ьssel'+NewLine+
'LABELS FORMAT=Etiket Biзimi'+NewLine+
'MIN. SEPARATION %=Min. Ayrэklэk %'+NewLine+
'YEAR=Yэl'+NewLine+
'MONTH=Ay'+NewLine+
'WEEK=Hafta'+NewLine+
'WEEKDAY=Эю Gьnь'+NewLine+
'MARK=Эюaret'+NewLine+
'ROUND FIRST=Эlkini Yuvarla'+NewLine+
'LABEL ON AXIS=Eksen Ьzerinde Etiket'+#13

{$IFDEF LCL}
;  TeeTurkishLanguage.Text:=TeeTurkishLanguage.Text
{$ENDIF}

+
'COUNT=Sayэ'+NewLine+
'POSITION %=Pozisyon %'+NewLine+
'START %=Baюlangэз %'+NewLine+
'END %=Bitiю %'+NewLine+
'OTHER SIDE=Diрer Taraf'+NewLine+
'INTER-CHAR SPACING=Harfler arasэ boюluk'+NewLine+
'VERT. SPACING=Dikey Boюluk'+NewLine+
'POSITION OFFSET %=Pozisyon Ofseti %'+NewLine+
'GENERAL=Genel'+NewLine+
'MANUAL=Manuel'+NewLine+
'PERSISTENT=Kalэcэ'+NewLine+
'PANEL=Panel'+NewLine+
'ALIAS=Lakab'+NewLine+
'2D=2B'+NewLine+
'ADX=ADX'+NewLine+
'BOLLINGER=Bollinger'+NewLine+
'TEEOPENGL EDITOR=OpenGL Dьzenleyici'+NewLine+
'FONT 3D DEPTH=Yazэtip 3B Derinliрi'+NewLine+
'NORMAL=Normal'+NewLine+
'TEEFONT EDITOR=Yazэ Tipi Dьzenleyici'+NewLine+
'CLIP POINTS=Noktalarэ Kes'+NewLine+
'CLIPPED=Kesilmiю'+NewLine+
'3D %=3B %'+NewLine+
'QUANTIZE=Nicelendir'+NewLine+
'QUANTIZE 256=Nicelendir 256'+NewLine+
'DITHER=Dither'+NewLine+
'VERTICAL SMALL=Kьзьk Dikey'+NewLine+
'HORIZ. SMALL=Kьзьk Yatay'+NewLine+
'DIAG. SMALL=Kьзьk Diyagonal'+NewLine+
'BACK DIAG. SMALL=Ters Kьзьk Diyagonal'+NewLine+
'DIAG. CROSS SMALL=Diyagonal Kьзьk Haз'+NewLine+
'MINIMUM PIXELS=Minimum Pixel Sayэsэ'+NewLine+
'ALLOW SCROLL=Kaydэrmaya Эzin Ver'+NewLine+
'SWAP=Deрiюtir'+NewLine+
'GRADIENT EDITOR=Eрimli Renk Dьzenleyici'+NewLine+
'TEXT STYLE=Metin Stili'+NewLine+
'DIVIDING LINES=Bцlьm Зizgileri'+NewLine+
'SYMBOLS=Semboller'+NewLine+
'CHECK BOXES=Onaylama Kutucuрu'+NewLine+
'FONT SERIES COLOR=Seri Rengi'+NewLine+
'LEGEND STYLE=Aзэklayэcэ Stili'+NewLine+
'POINTS PER PAGE=Sayfa Baюэna Nokta'+NewLine+
'SCALE LAST PAGE=Son Sayfayэ Цlзeklendir'+NewLine+
'CURRENT PAGE LEGEND=Юuanki Sayfa Aзэklayэcэlarэ'+NewLine+
'BACKGROUND=Arka Plan'+NewLine+
'BACK IMAGE=Arka Plan Resmi'+NewLine+
'STRETCH=Ger'+NewLine+
'TILE=Mozayik'+NewLine+
'BORDERS=Sэnэrlar'+NewLine+
'CALCULATE EVERY=Hesaplama Peryodu'+NewLine+
'NUMBER OF POINTS=Nokta Sayэsэ'+NewLine+
'RANGE OF VALUES=Deрer Uzanэmlarэ'+NewLine+
'FIRST=Эlk'+NewLine+
'LAST=Son'+NewLine+
'ALL POINTS=Tьm Noktalar'+NewLine+
'DATA SOURCE=Veri Kaynaрэ'+NewLine+
'WALLS=Duvarlar'+NewLine+
'PAGING=Sayfalama'+NewLine+
'CLONE=Klonla'+NewLine+
'TITLES=Baюlэklar'+NewLine+
'TOOLS=Araзlar'+NewLine+
'EXPORT=Эhraз Et'+NewLine+
'CHART=Grafik'+NewLine+
'BACK=Arka'+NewLine+
'LEFT AND RIGHT=Sol ve Saр'+NewLine+
'SELECT A CHART STYLE=Bir grafik stili seзiniz'+NewLine+
'SELECT A DATABASE TABLE=Bir veritabanэ tablosu seзiniz'+NewLine+
'TABLE=Tablo'+NewLine+
'SELECT THE DESIRED FIELDS TO CHART=Grafikten istenen alanэ seзiniz'+NewLine+
'SELECT A TEXT LABELS FIELD=Etiket alanэ seзiniz'+NewLine+
'CHOOSE THE DESIRED CHART TYPE=Эstenen grafik tipini seзiniz'+NewLine+
'CHART PREVIEW=Grafik Цngцrьnьm'+NewLine+
'SHOW LEGEND=Aзэklayэcэlarэ Gцster'+NewLine+
'SHOW MARKS=Эюaretleri Gцster'+NewLine+
'FINISH=Bitir'+NewLine+
'RANDOM=Rasgele'+NewLine+
'DRAW EVERY=Зizim Peryodu'+NewLine+
'ARROWS=Oklar'+NewLine+
'ASCENDING=Artan'+NewLine+
'DESCENDING=Azalan'+NewLine+
'VERTICAL AXIS=Dikey Eksen'+NewLine+
'DATETIME=Tarih/Saat'+NewLine+
'TOP AND BOTTOM=Ьst ve Alt'+NewLine+
'HORIZONTAL AXIS=Yatay Eksen'+NewLine+
'PERCENTS=Yьzdeler'+NewLine+
'VALUES=Deрerler'+NewLine+
'FORMATS=Biзimler'+NewLine+
'SHOW IN LEGEND=Aзэklayэcэda Gцster'+NewLine+
'SORT=Sэrala'+NewLine+
'MARKS=Эюaretler'+NewLine+
'BEVEL INNER=Эз Seviyelendirici'+NewLine+
'BEVEL OUTER=Dэю Seviyelndirici'+NewLine+
'PANEL EDITOR=Panel Dьzenleyici'+NewLine+
'CONTINUOUS=Devamlэ'+NewLine+
'HORIZ. ALIGNMENT=Yatay Hiza'+NewLine+
'EXPORT CHART=Grafiрi Эhraз Et'+NewLine+
'BELOW %=% Altta'+NewLine+
'BELOW VALUE=Deрerin Altэnda'+NewLine+
'NEAREST POINT=En Yakэn Nokta'+NewLine+
'DRAG MARKS=Эюaret Taюэyэcэ'+NewLine+
'TEECHART PRINT PREVIEW=Baskэ Цnizleme'+NewLine+
'X VALUE=X Deрeri'+NewLine+
'X AND Y VALUES=X ve Y Deрeri'+NewLine+
'SHININESS=Parlaklэk'+NewLine+
'ALL SERIES VISIBLE=Bьtьn Seriler Gцrьnьr'+NewLine+
'MARGIN=Marjin'+NewLine+
'DIAGONAL=Diyagonal'+NewLine+
'LEFT TOP=Sol Ьst'+NewLine+
'LEFT BOTTOM=Sol Alt'+NewLine+
'RIGHT TOP=Saр Ьst'+NewLine+
'RIGHT BOTTOM=Saр Alt'+NewLine+
'EXACT DATE TIME=Tam Tarih/Saat'+NewLine+
'RECT. GRADIENT=Eрimli'+NewLine+
'CROSS SMALL=Kьзьk Haз'+NewLine+
'AVG=Ortalama'+NewLine+
'FUNCTION=Fonksiyon'+NewLine+
'AUTO=Otomatik'+NewLine+
'ONE MILLISECOND=Bir milisaniye'+NewLine+
'ONE SECOND=Bir saniye'+NewLine+
'FIVE SECONDS=Beю saniye'+NewLine+
'TEN SECONDS=On saniye'+NewLine+
'FIFTEEN SECONDS=Onbeю saniye'+NewLine+
'THIRTY SECONDS=Otuz saniye'+NewLine+
'ONE MINUTE=Bir dakika'+NewLine+
'FIVE MINUTES=Beю Dakika'+NewLine+
'TEN MINUTES=On Dakika'+NewLine+
'FIFTEEN MINUTES=Onbeю Dakika'+NewLine+
'THIRTY MINUTES=Otuz Dakika'+NewLine+
'TWO HOURS=Эki Saat'+NewLine+
'SIX HOURS=Altэ Saat'+NewLine+
'TWELVE HOURS=Oniki Saat'+NewLine+
'ONE DAY=Bir gьn'+NewLine+
'TWO DAYS=Эki gьn'+NewLine+
'THREE DAYS=Ьз gьn'+NewLine+
'ONE WEEK=Bir hafta'+NewLine+
'HALF MONTH=Yarэm ay'+NewLine+
'ONE MONTH=Bir ay'+NewLine+
'TWO MONTHS=Эki ay'+NewLine+
'THREE MONTHS=Ьз ay'+NewLine+
'FOUR MONTHS=Dцrt ay'+NewLine+
'SIX MONTHS=Altэ ay'+NewLine+
'IRREGULAR=Dьzensiz'+NewLine+
'CLICKABLE=Tэklanabilir'+NewLine+
'ROUND=Oval'+NewLine+
'FLAT=Yassэ'+NewLine+
'PIE=Pasta'+NewLine+
'HORIZ. BAR=Yatay Зubuk'+NewLine+
'BUBBLE=Kabarcэk'+NewLine+
'SHAPE=Юekil'+NewLine+
'POINT=Nokta'+NewLine+
'FAST LINE=Hэzlэ Зizgi'+NewLine+
'CANDLE=Mum'+NewLine+
'VOLUME=Hacim'+NewLine+
'HORIZ LINE=Yatay Зizgi'+NewLine+
'SURFACE=Yьzey'+NewLine+
'LEFT AXIS=Sol Eksen'+NewLine+
'RIGHT AXIS=Saр Eksen'+NewLine+
'TOP AXIS=Ьst Eksen'+NewLine+
'BOTTOM AXIS=Alt Eksen'+NewLine+
'CHANGE SERIES TITLE=Seri Baюlэрэnэ Deрiюtir'+NewLine+
'DELETE %S ?=%s silinsin mi ?'+NewLine+
'DESIRED %S INCREMENT=Эstenen %s artэюэ'+NewLine+
'INCORRECT VALUE. REASON: %S=Geзersiz Deрer. Neden: %s'+NewLine+
'FILLSAMPLEVALUES NUMVALUES MUST BE > 0=FillSampleValues. Deрer sayэsэ > 0 olmalэ.'+NewLine+
'VISIT OUR WEB SITE !=Web sitemizi ziyaret edin !'+NewLine+
'SHOW PAGE NUMBER=Sayfa Numarasэnэ Gцster'+NewLine+
'PAGE NUMBER=Sayfa No'+NewLine+
'PAGE %D OF %D=Sayfa %d / %d'+NewLine+
'TEECHART LANGUAGES=TeeChart Dilleri'+NewLine+
'CHOOSE A LANGUAGE=Bir dil seзiniz'+NewLine+
'SELECT ALL=Tьmьnь Seз'+NewLine+
'MOVE UP=Yukarэ Taюэ'+NewLine+
'MOVE DOWN=Aюaрэ Taюэ'+NewLine+
'DRAW ALL=Tьmьnь Зiz'+NewLine+
'TEXT FILE=Metin Dosya'+NewLine+
'IMAG. SYMBOL=Gцrьntь Sembolь'+NewLine+
'DRAG REPAINT=Sьrьkle yeniden boya'+NewLine+
'NO LIMIT DRAG=Sьrьklemeyi sэnэrlama'+NewLine+

'BEVEL SIZE=Зerзeve genэюlэрэ'+NewLine+
'DELETE ROW=Satir sэl'+NewLine+
'VOLUME SERIES=Эю.hacmэ serэsэ'+NewLine+
'SINGLE=Tek'+NewLine+
'REMOVE CUSTOM COLORS=Kэюэsel Renklerэ kaldir'+NewLine+
'USE PALETTE MINIMUM=Palet mэnэmumunu kullan'+NewLine+
'AXIS MAXIMUM=Eksen mэnэnmumu'+NewLine+
'AXIS CENTER=Eksen merkezэ'+NewLine+
'AXIS MINIMUM=Eksen mэnэmumu'+NewLine+
'DAILY (NONE)=Gьnlьk (yok)'+NewLine+
'WEEKLY=Haftalik'+NewLine+
'MONTHLY=Aylik'+NewLine+
'BI-MONTHLY=2 Aylik'+NewLine+
'QUARTERLY=3 Aylik'+NewLine+
'YEARLY=Yillik'+NewLine+
'DATETIME PERIOD=Tarэh peryodu'+NewLine+
'CASE SENSITIVE=Bьyьk/kьзьk harf duyarli'+NewLine+
'DRAG STYLE=Sьrьkleme stэlэ'+NewLine+
'SQUARED=Kare'+NewLine+
'GRID 3D SERIES=Izgara 3d serэsэ'+NewLine+
'DARK BORDER=Koyu kenar'+NewLine+
'PIE SERIES=Elma serэsэ'+NewLine+
'FOCUS=Odaklan'+NewLine+
'EXPLODE=Ayrik'+NewLine+
'FACTOR=Faktцr'+NewLine+
'CHART FROM TEMPLATE (*.TEE FILE)=юablondan grafэk (*.tee dosyasi)'+NewLine+
'OPEN TEECHART TEMPLATE FILE FROM=Teechart юablonunu dosyadan aз'+NewLine+
'BINARY=эkэlэ'+NewLine+
'VOLUME OSCILLATOR=Volume Oscillator'+NewLine+
'PIE SLICES=Elma dэlэmlerэ'+NewLine+
'ARROW WIDTH=Ok genэюlэрэ'+NewLine+
'ARROW HEIGHT=Ok yьkseklэрэ'+NewLine+
'DEFAULT COLOR=Varsayilan Renk'+NewLine+
'PERIOD=PERЭYOT'+NewLine+
'UP=YUKARI'+NewLine+
'DOWN=AЮAРI'+NewLine+
'SHADOW EDITOR=GЦLGE EDЭTЦRЬ'+NewLine+
'CALLOUT='+NewLine+
'TEXT ALIGNMENT=METЭN HЭZALAMA'+NewLine+
'DISTANCE=UZAKLIK'+NewLine+
'ARROW HEAD=OK BAЮLIРI'+NewLine+
'POINTER=ЭЮARETЗЭ'+NewLine+
'AVAILABLE LANGUAGES=MEVCUT DЭLLER'+NewLine+
'CALCULATE USING=HESAPLAMAK ЭЗЭN KULLAN'+NewLine+
'EVERY NUMBER OF POINTS=HER NOKTA'+NewLine+
'EVERY RANGE=HER ARALIK'+NewLine+
'INCLUDE NULL VALUES=BOЮ DEРERLER DAHЭL'+NewLine+
'DATE=TARЭH'+NewLine+
'ENTER DATE=TARЭH GЭRЭNЭZ'+NewLine+
'ENTER TIME=SAAT GЭRЭNЭZ'+NewLine+
'CYLINDER=SЭLЭNDЭR'+NewLine+
'SLANT CUBE=EРЭK SЭLЭNDЭR'+NewLine+
'TICK LINES=TЭK ЗЭZGЭLERЭ'+NewLine+
'% BAR DEPTH=% ЗUBUK DERЭNLЭРЭ'+NewLine+
'DEVIATION=SAPMA'+NewLine+
'UPPER=ЬST'+NewLine+
'LOWER=AЮAРI'+NewLine+
'FILL 80%=DOLU 80%'+NewLine+
'FILL 60%=DOLU 60%'+NewLine+
'FILL 40%=DOLU 40%'+NewLine+
'FILL 20%=DOLU 20%'+NewLine+
'FILL 10%=DOLU 10%'+NewLine+
'ZIG ZAG=ZЭG ZAG'+NewLine+
'METAL=METAL'+NewLine+
'WOOD=TAHTA'+NewLine+
'STONE=TAЮ'+NewLine+
'CLOUDS=BULUT'+NewLine+
'GRASS=ЗЭM'+NewLine+
'FIRE=ATEЮ'+NewLine+
'SNOW=KAR'+NewLine+
'NOTHING=HЭЗ BЭRЮEY'+NewLine+
'LEFT TRIANGLE=SOL ЬЗGEN'+NewLine+
'RIGHT TRIANGLE=SAР ЬЗGEN'+NewLine+
'HIGH-LOW=DЬЮЬK-YЬKSEK'+NewLine+
'CONSTANT=SABЭT'+NewLine+
'VIEW SERIES NAMES=SERЭ ADLARI'+NewLine+
'SHOW LABELS=ETЭKETLERЭ GЦSTER'+NewLine+
'SHOW COLORS=RENKLERЭ GЦSTER'+NewLine+
'XYZ SERIES=XYZ SERЭLERЭ'+NewLine+
'SHOW X VALUES=X DEРERLERЭNЭ GЦSTER'+NewLine+
'EDIT COLOR=RENK DЬZENLE'+NewLine+
'MAKE NULL POINT=BOЮ NOKTA YAP'+NewLine+
'APPEND ROW=OK EKLE'+NewLine+
'TEXT FONT=METЭN YAZI TЭPЭ'+NewLine+
'SMOOTH=DЬZGЬN'+NewLine+
'CHART THEME SELECTOR=GRAFЭK TEMA SEЗЭCЭSЭ'+NewLine+
'PREVIEW=ЦNЭZLEME'+NewLine+
'THEMES=TEMELAR'+NewLine+
'COLOR PALETTE=RENK PALETЭ'+NewLine+
'VIEW 3D=3D GЦRЬNЬM'+NewLine+
'SCALE=ЦLЗEK'+NewLine+
'MARGIN %=SINIR'+NewLine+
'ACCUMULATE=YIРMAK'+NewLine+
'DRAW BEHIND AXES=EKSENLERЭN ARKASINDA ЗЭZ '+NewLine+
'X GRID EVERY=HER IZGARADA X'+NewLine+
'Z GRID EVERY=HER IZGARADA Z'+NewLine+
'DATE PERIOD=TARЭH PERЭYODU'+NewLine+
'TIME PERIOD=SAAT PERЭYODU'+NewLine+
'INTERPOLATE=ENTERPOLASYON'+NewLine+
'USE SERIES Z=Z SERЭSЭ KULLAN'+NewLine+
'START X=BAЮLANGIЗ X'+NewLine+
'STEP=ADIM'+NewLine+
'NUM. POINTS=NOKTA SAYISI'+NewLine+
'COLOR EACH LINE=HER ЗЭZGЭ RENKLЭ'+NewLine+
'SORT BY=SIRALI'+NewLine+
'CALCULATION=HESAPLAMA'+NewLine+
'GROUP=GRUP'+NewLine+
'WEIGHT=AРIRLIK'+NewLine+
'EDIT LEGEND=AЗIKAYICIYI DЬZENLE'+NewLine+
'IGNORE NULLS=BOЮLARI ЭHMAL ET'+NewLine+
'NUMERIC FORMAT=SAYI FORMATI'+NewLine+
'DATE TIME=TARЭH SAAT'+NewLine+
'GEOGRAPHIC=ЗOРRAFЭ'+NewLine+
'DECIMALS=ONDALIK'+NewLine+
'FIXED=SABЭT'+NewLine+
'THOUSANDS=BЭNLERCE'+NewLine+
'CURRENCY=PARA BЭRЭMЭ'+NewLine+
'VIEWS=GЦRЬNЬMLER'+NewLine+
'OFFSET=OFSET'+NewLine+
'ALTERNATE=DEРЭЮKEN'+NewLine+
'ZOOM ON UP LEFT DRAG=YUKARI VE SOLA SЬRЬKLERKEN ZUMLA'+NewLine+
'LIGHT 0=IЮIK 0'+NewLine+
'LIGHT 1=IЮIK 1'+NewLine+
'LIGHT 2=IЮIK 2'+NewLine+
'FIXED POSITION=SABЭT POZЭSYON'+NewLine+
'DRAW STYLE=ЗЭZЭM STЭLЭ'+NewLine+
'POINTS=NOKTALAR'+NewLine+
'NO CHECK BOXES=ЭЮARET KUTULARI YOK'+NewLine+
'RADIO BUTTONS=SEЗENEK DЬРMELERЭ'+NewLine+
'DEFAULT BORDER=VARSAYILAN SINIR'+NewLine+
'SEPARATION=AYRIM'+NewLine+
'ROUND BORDER=SINIRI YUVARLA'+NewLine+
'Z DATETIME=Z TARЭH/SAAT'+NewLine+
'SYMBOL=SEMBOL'+NewLine+
'NUMBER OF SAMPLE VALUES=ЦRNEK DEРER SAYISI'+NewLine+
'AUTO HIDE=OTOMATЭK SAKLA'+NewLine+
'DIF. LIMIT=FARK SINIRI'+NewLine+
'RESIZE PIXELS TOLERANCE=PЭKSEL TOLARANSINI AYARLA'+NewLine+
'FULL REPAINT=TAMAMEN BOYA'+NewLine+
'END POINT=BЭTЭЮ NOKTASI'+NewLine+
'GALLERY=GALERЭ'+NewLine+
'INVERTED GRAY='+NewLine+
'RAINBOW=GЦKKUЮAРI'+NewLine+
'BAND 1=ЮERЭT 1'+NewLine+
'BAND 2=ЮERЭT 2'+NewLine+
'TRANSPOSE NOW=ЮЭMDЭ TERS ЗEVЭR'+NewLine+
'TEECHART LIGHTING=GRAFЭK IЮIKLANDIRMASI'+NewLine+
'LINEAR=DOРRUSAL'+NewLine+
'SPOTLIGHT=SPOTLЭGHT'+NewLine+
'PERIOD 1=PERЭYOT 1'+NewLine+
'PERIOD 2=PERЭYOT 2'+NewLine+
'PERIOD 3=PERЭYOT 3'+NewLine+
'HISTOGRAM=HЭSTOGRAM'+NewLine+
'EXP. LINE=ЬSSEL DOРRU'+NewLine+
'MACD=MACD'+NewLine+
'SHAPE INDEX=ЮEKЭL ЭNDEKSЭ'+NewLine+
'CLOSED=KAPALI'+NewLine+
'WEIGHTED=AРIRLIKLI'+NewLine+
'WEIGHTED BY INDEX=ЭNDEKS AРIRLIKLI'+NewLine+
'DESIGN TIME OPTIONS=TASARIM SEЗENEKLERЭ'+NewLine+
'LANGUAGE=DЭL'+NewLine+
'CHART GALLERY=GRAFЭK GALERЭSЭ'+NewLine+
'MODE=MOD'+NewLine+
'CHART EDITOR=GRAFЭK EDЭTЦRЬ'+NewLine+
'REMEMBER SIZE=BЬYЬKLЬРЬ ANIMSA'+NewLine+
'REMEMBER POSITION=YERЭ ANIMSA'+NewLine+
'TREE MODE=HЭYERARЮЭK MOD'+NewLine+
'RESET=RESET'+NewLine+
'NEW CHART=YENЭ GRAFЭK'+NewLine+
'DEFAULT THEME=VARSAYILAN TEMA'+NewLine+
'TEECHART DEFAULT=GRAFЭK VARSAYILANI'+NewLine+
'CLASSIC=KLASЭK'+NewLine+
'WINDOWS XP=WINDOWS XP'+NewLine+
'BLUES=MAVЭLER'+NewLine+
'MULTIPLE PIES=ЗOKLU DЭLЭMLER'+NewLine+
'3D GRADIENT=3D EРЭM'+NewLine+
'DISABLE=PASЭFLEЮTЭR'+NewLine+
'COLOR EACH SLICE=HER DЭLЭM RENKLЭ'+NewLine+
'BASE LINE=TABAN'+NewLine+
'BOX SIZE=KUTU BЬYЬKLЬРЬ'+NewLine+
'REVERSAL AMOUNT=TERS DЦNME DEРERЭ'+NewLine+
'PERCENTAGE=YЬZDE'+NewLine+
'COMPLETE R.M.S.=TAMAMLANMIЮ R.M.S.'+NewLine+
'BUTTON=DЬРME'+NewLine+
'ALL=HEPSЭ'+NewLine+
'INITIAL DELAY=BAЮLANGIЗ GECЭKMESЭ'+NewLine+
'THUMB=Thumb'+NewLine+
'AUTO-REPEAT=OTO-TEKRAR'+NewLine+
'BACK COLOR=ARKA RENK'+NewLine+
'HANDLES=Handles'+NewLine+
'ALLOW RESIZE CHART=GRAFЭK BOYUTLARINI DEРЭЮTЭRMEYE ЭZЭN VER'+NewLine+
'LOOP=DЦNGЬ'+NewLine+
'START AT MIN. VALUE=MЭNЭMUM DEРERDEN BAЮLA'+NewLine+
'EXECUTE !=ЗALIЮTIR !'+NewLine+
'ONE WAY=Tek yol'+NewLine+
'CIRCULAR=DAЭRESEL'+NewLine+
'DRAW BEHIND SERIES= SERЭLERЭN ARKASINDA ЗЭZ'+NewLine+
'WEB URL=Web Url'+NewLine+
'SELF STACK=ЦZ YIРIN'+NewLine+
'CELL=HЬCRE'+NewLine+
'ROW=Satir'+NewLine+
'COLUMN=SЬTUN'+NewLine+
'SIDE LINES=YAN HATLAR'+NewLine+
'FAST BRUSH=HIZLI FIRЗALAMA'+NewLine+
'SVG OPTIONS=SVG SEЗENEKLERЭ'+NewLine+
'TEXT ANTI-ALIAS=METЭN ANTЭ-ALЭAS'+NewLine+
'THEME=Tema'+NewLine+
'EXPORT DIALOG=ЭHRAЗ ET DЭYALOG'+NewLine+
'TEXT QUOTES=METЭN AYRAЗLARI'+NewLine+
'POINT COLORS=NOKTA RENKLERЭ'+NewLine+
'OUTLINE GRADIENT=Sinir EРЭMLERЭ'+NewLine+
'PERIMETER=Зevre'+NewLine+
'ROOT MEAN SQUARE=Root Mean Sq.'+NewLine+
'STD. SAPMA='+NewLine+
'TREND=Trend'+NewLine+
'ACE=Yildiz'+NewLine+
'BUSINESS=ЭЮ'+NewLine+
'CARIBE SUN=CARЭBE GЬNEЮЭ'+NewLine+
'CLEAR DAY=AЗIK HAVA'+NewLine+
'DESERT=ЗЦL'+NewLine+
'FARM=ЗЭFTLЭK'+NewLine+
'FUNKY=FunkЭ'+NewLine+
'GOLF=Golf'+NewLine+
'HOT=SIЗAK'+NewLine+
'NIGHT=GECE'+NewLine+
'PASTEL=Pastel'+NewLine+
'SEA=DENЭZ'+NewLine+
'SEA 2=DENЭZ 2'+NewLine+
'SUNSET=GЬn Batimi'+NewLine+
'TROPICAL=TropЭk'+NewLine+
'BALANCE=Denge'+NewLine+
'RADIAL OFFSET=Radyal Ofset'+NewLine+
'HORIZ=Yatay'+NewLine+
'VERT=DЭkey'+NewLine+
'RADIAL=Radyal'+NewLine+
'DIAGONAL UP=Зapraz YUKARI'+NewLine+
'DIAGONAL DOWN=Зapraz AЮAРI'+NewLine+
'COVER=Kapak'+NewLine+
'HIDE TRIANGLES=ЬЗGENLERЭ GЭZLE'+NewLine+
'MIRRORED=YANSIMALI'+NewLine+
'VALUE SOURCE=DEРER KAYNAРI';
  end;
end;

Procedure TeeSetTurkish;
begin
  TeeCreateTurkish;
  TeeLanguage:=TeeTurkishLanguage;
  TeeTurkishConstants;
  TeeLanguageHotKeyAtEnd:=False;
  TeeLanguageCanUpper:=True;
end;

initialization
finalization
  FreeAndNil(TeeTurkishLanguage);
end.


