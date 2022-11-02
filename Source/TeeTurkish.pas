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
  TeeMsg_LegendFirstValue   :='Ýlk Açýklayýcý deðeri > 0 olmalý';
  TeeMsg_LegendColorWidth   :='Açýklayýcý Renk Geniþliði %0''dan büyük olmalý';
  TeeMsg_SeriesSetDataSource:='Veri kaynaðýný doðrulamak için gerekli ana grafik mevcut deðil';
  TeeMsg_SeriesInvDataSource:='Geçerli veri kaynaðý mevcut deðil: %s';
  TeeMsg_AxisLogDateTime    :='Tarih/Saat tipi eksen logaritmik olamaz';
  TeeMsg_AxisLogNotPositive :='Logaritmik Eksen Minimum ve Maksimum deðerleri > 0 olmalýdýr';
  TeeMsg_AxisLabelSep       :='Etiket aralýk yüzdesi > %0 olmalý';
  TeeMsg_AxisIncrementNeg   :='Eksen artýþ birimi > 0 olmalý';
  TeeMsg_AxisMinMax         :='Eksen Minimum Deðeri <= Eksen Maksimum Deðeri olmalý';
  TeeMsg_AxisMaxMin         :='Eksen Maksimum Deðeri  >= Eksen Minimum Deðeri olmalý';
  TeeMsg_AxisLogBase        :='Eksen Logaritma Tabaný >= 2 olmalý';
  TeeMsg_MaxPointsPerPage   :='Sayfa baþýna maksimum nokta sayýsý >= 0 olmalý';
  TeeMsg_CircularSeries     :='Dairesel Seri Baðýmlýlýðý yasak'; //****/

  TeeMsg_DefaultPercentOf   :='%s / %s';
  TeeMsg_DefaultPercentOf2  :='%s'+NewLine+'/ %s';
  TeeMsg_DefPercentFormat   :='##0,## %';
  TeeMsg_DefValueFormat     :='#.##0,###';
  TeeMsg_DefLogValueFormat  :='#,0 "x10" E+0';
  TeeMsg_AxisTitle          :='Eksen Baþlýðý';
  TeeMsg_AxisLabels         :='Eksen Etiketleri';
  TeeMsg_RefreshInterval    :='Yenileme Aralýðý 0 ile 60 sn arasýnda olmalý';
  TeeMsg_SeriesParentNoSelf :='Series.ParentChart kendim deðilim!';
  TeeMsg_GalleryLine        :='Çizgi';
  TeeMsg_GalleryPoint       :='Nokta';
  TeeMsg_GalleryArea        :='Alan';
  TeeMsg_GalleryBar         :='Çubuk';
  TeeMsg_GalleryHorizBar    :='Yatay Çubuk';
  TeeMsg_Stack              :='Yýðýn';
  TeeMsg_GalleryPie         :='Elma';
  TeeMsg_GalleryCircled     :='Dairesel';
  TeeMsg_GalleryFastLine    :='Hýzlý Çizgi';
  TeeMsg_GalleryHorizLine   :='Yatay Çizgi';

  TeeMsg_PieSample1         :='Arbalar';
  TeeMsg_PieSample2         :='Telefonlar';
  TeeMsg_PieSample3         :='Masalar';
  TeeMsg_PieSample4         :='Monitörler';
  TeeMsg_PieSample5         :='Lambalar';
  TeeMsg_PieSample6         :='Klavyeler';
  TeeMsg_PieSample7         :='Bisikletler';
  TeeMsg_PieSample8         :='Sandalyeler';

  TeeMsg_GalleryLogoFont    :='Courier New';
  TeeMsg_Editing            :='%s düzenleniyor';

  TeeMsg_GalleryStandard    :='Standart';
  TeeMsg_GalleryExtended    :='Ýlave';
  TeeMsg_GalleryFunctions   :='Fonksiyonlar';

  TeeMsg_EditChart          :='Grafiði &Düzenle...';
  TeeMsg_PrintPreview       :='&Baský Öngörünüm...';
  TeeMsg_ExportChart        :='Grafiði &Ýhraç Et...';
  TeeMsg_CustomAxes         :='Kiþisel Eksenler...';

  TeeMsg_InvalidEditorClass :='%s: Düzenleyici Sýnýfý geçerli deðil: %s';
  TeeMsg_MissingEditorClass :='%s: Düzenleyici Diyaloðuna sahip deðil';

  TeeMsg_GalleryArrow       :='Ok';

  TeeMsg_ExpFinish          :='&Bitir';
  TeeMsg_ExpNext            :='&Sonraki >';

  TeeMsg_GalleryGantt       :='Gantt';

  TeeMsg_GanttSample1       :='Dizayn';
  TeeMsg_GanttSample2       :='Prototip';
  TeeMsg_GanttSample3       :='Geliþtirme';
  TeeMsg_GanttSample4       :='Satýþ';
  TeeMsg_GanttSample5       :='Pazarlama';
  TeeMsg_GanttSample6       :='Kalite Kontrol';
  TeeMsg_GanttSample7       :='Üretim';
  TeeMsg_GanttSample8       :='Hata Ayýklama';
  TeeMsg_GanttSample9       :='Yeni Versiyon';
  TeeMsg_GanttSample10      :='Maliye';

  TeeMsg_ChangeSeriesTitle  :='Seri Baþlýðýný Deðiþtir';
  TeeMsg_NewSeriesTitle     :='Yeni Seri Baþlýðý:';
  TeeMsg_DateTime           :='Tarih/Saat';
  TeeMsg_TopAxis            :='Üst Eksen';
  TeeMsg_BottomAxis         :='Alt Eksen';
  TeeMsg_LeftAxis           :='Sol Eksen';
  TeeMsg_RightAxis          :='Sað Eksen';

  TeeMsg_SureToDelete       :='%s silinsin mi ?';
  TeeMsg_DateTimeFormat     :='Tarih/Saat Biçimi:';
  TeeMsg_Default            :='Varsayýlan';
  TeeMsg_ValuesFormat       :='Deðer &Biçimi:';
  TeeMsg_Maximum            :='Maksimum';
  TeeMsg_Minimum            :='Minimum';
  TeeMsg_DesiredIncrement   :='Ýstenen %s Artýþý';

  TeeMsg_IncorrectMaxMinValue:='Geçersiz Deðer. Sebep: %s';
  TeeMsg_EnterDateTime      :='Giriniz [Gün Sayýsý] [ss:dd:ss]';

  TeeMsg_SureToApply        :='Deðiþiklikler uygulansýn mý ?';
  TeeMsg_SelectedSeries     :='(Seçilen Seri)';
  TeeMsg_RefreshData        :='Veriyi &Yenile';

  TeeMsg_DefaultFontSize    :={$IFDEF LINUX}'10'{$ELSE}'8'{$ENDIF};
  TeeMsg_DefaultEditorSize  :='419';
  TeeMsg_FunctionAdd        :='Toplam';
  TeeMsg_FunctionSubtract   :='Çýkart';
  TeeMsg_FunctionMultiply   :='Çarp';
  TeeMsg_FunctionDivide     :='Böl';
  TeeMsg_FunctionHigh       :='Yüksek';
  TeeMsg_FunctionLow        :='Düþük';
  TeeMsg_FunctionAverage    :='Ortalama';

  TeeMsg_GalleryShape       :='Þekil';
  TeeMsg_GalleryBubble      :='Kabarcýk';
  TeeMsg_FunctionNone       :='Kopyala';

  TeeMsg_None               :='(hiçbiri)';

  TeeMsg_PrivateDeclarations:='{ Özel tanýmlar }';
  TeeMsg_PublicDeclarations :='{ Genel tanýmlar }';

  TeeMsg_DefaultFontName    :=TeeMsg_DefaultEngFontName;

  TeeMsg_CheckPointerSize   :='Gösterici büyüklüðü deðeri sýfýrdan büyük olmalý';

  //if folowing three lines  are palette pages in delphi toolbar no change, there is no turkish version of delphi
  tcAdditional              :='Additional'; //tcAdditional              :='Ekstra';
  tcDControls               :='Data Controls';//tcDControls               :='Veri Kontrolleri';
  tcQReport                 :='QReport';//tcQReport                 :='QReport';

  TeeMsg_About              :='TeeChart &Hakkýnda...';

  //Again, programmers use delphi in english usually so for myself I will prefer to use Data Set instead of turkish synonym
  TeeMsg_DataSet            :='Table/Query';//TeeMsg_DataSet            :='Veri Kümesi';
  TeeMsg_AskDataSet         :='&Table/Query:';//TeeMsg_DataSet            :='&Veri Kümesi:';



  TeeMsg_SingleRecord       :='Tek bir kayýt';
  TeeMsg_AskDataSource      :='&Veri Kümesi:';

  TeeMsg_Summary            :='Özet';

  TeeMsg_FunctionPeriod     :='Fonksyion periyodu >= 0 olmalý';

  TeeMsg_TeeChartWizard     :='TeeChart Sihibazý';

  TeeMsg_ClearImage         :='&Temizle';
  TeeMsg_BrowseImage        :='&Gözat...';

  TeeMsg_WizardSureToClose  :='TeeChart Sihirbazýný kapatmak istediðinize emin misiniz ?';
  TeeMsg_FieldNotFound      :='% alaný mevcut deðil';

  TeeMsg_DepthAxis          :='Derinlik Ekseni';
  TeeMsg_PieOther           :='Diðer';
  TeeMsg_ShapeGallery1      :='abc';
  TeeMsg_ShapeGallery2      :='123';
  TeeMsg_ValuesX            :='X';
  TeeMsg_ValuesY            :='Y';
  TeeMsg_ValuesPie          :='Pasta';
  TeeMsg_ValuesBar          :='Çubuk';
  TeeMsg_ValuesAngle        :='Açý';
  TeeMsg_ValuesGanttStart   :='Baþlangýç';
  TeeMsg_ValuesGanttEnd     :='Bitiþ';
  TeeMsg_ValuesGanttNextTask:='SonrakiGörev';
  TeeMsg_ValuesBubbleRadius :='Yarýçap';
  TeeMsg_ValuesArrowEndX    :='Bitiþ X';
  TeeMsg_ValuesArrowEndY    :='Bitiþ Y';
  TeeMsg_Legend             :='Açýklayýcý';
  TeeMsg_Title              :='Baþlýk';
  TeeMsg_Foot               :='Altlýk';
  TeeMsg_Period             :='Periyod';
  TeeMsg_PeriodRange        :='Periyod Uzanýmý';
  TeeMsg_CalcPeriod         :='%s hesaplama þekli:';
  TeeMsg_SmallDotsPen       :='Küçük Nokta';

  TeeMsg_InvalidTeeFile     :='*.'+TeeMsg_TeeExtension+' dosyasýndaki grafik geçersiz ';
  TeeMsg_WrongTeeFileFormat :='*.'+TeeMsg_TeeExtension+' dosya biçimi hatalý';
  TeeMsg_EmptyTeeFile       :='*.'+TeeMsg_TeeExtension+' dosyasý boþ';

  TeeMsg_ChartAxesCategoryName   := 'Grafik Eksenleri';
  TeeMsg_ChartAxesCategoryDesc   := 'Grafik Ekseni özellik ve olaylarý';
  TeeMsg_ChartWallsCategoryName  := 'Grafik Duvarlarý';
  TeeMsg_ChartWallsCategoryDesc  := 'Grafik Duvar özellik ve olaylarý';
  TeeMsg_ChartTitlesCategoryName := 'Grafik Baþlýklarý';
  TeeMsg_ChartTitlesCategoryDesc := 'Grafik Baþlýðý özellik ve olaylarý';
  TeeMsg_Chart3DCategoryName     := '3B Grafik';
  TeeMsg_Chart3DCategoryDesc     := '3B Grafik özellik ve olaylarý';

  TeeMsg_CustomAxesEditor       :='Kiþiselleþtir ';
  TeeMsg_Series                 :='Seriler';
  TeeMsg_SeriesList             :='Seriler...';

  TeeMsg_PageOfPages            :='Sayfa %d / %d';
  TeeMsg_FileSize               :='%d byte';

  TeeMsg_First  :='Ýlk';
  TeeMsg_Prior  :='Önceki';
  TeeMsg_Next   :='Sonraki';
  TeeMsg_Last   :='Son';
  TeeMsg_Insert :='Yeni';
  TeeMsg_Delete :='Sil';
  TeeMsg_Edit   :='Düzenle';
  TeeMsg_Post   :='Kaydet';
  TeeMsg_Cancel :='Vazgeç';

  TeeMsg_All    :='(tümü)'; {las series}
  TeeMsg_Index  :='Ýndis';
  TeeMsg_Text   :='Metin';

  TeeMsg_AsBMP        :='&Bitmap olarak';
  TeeMsg_BMPFilter    :='Bitmap (*.bmp)|*.bmp';
  TeeMsg_AsEMF        :='&Metafile olarak';
  TeeMsg_EMFFilter    :='Geliþmiþ Metafile  (*.emf)|*.emf|Metafile (*.wmf)|*.wmf';
  TeeMsg_ExportPanelNotSet := 'Ýhraç biçiminde panel özelliði atanmamýþ.';

  TeeMsg_Normal    :='Normal';
  TeeMsg_NoBorder  :='Kenarsýz';
  TeeMsg_Dotted    :='Noktalý';
  TeeMsg_Colors    :='Renkler';
  TeeMsg_Filled    :='Doldurulmuþ';
  TeeMsg_Marks     :='Ýþaretler';
  TeeMsg_Stairs    :='Basamaklar';
  TeeMsg_Points    :='Noktalar';
  TeeMsg_Height    :='Yükseklik';
  TeeMsg_Hollow    :='Oyuk';
  TeeMsg_Point2D   :='2B Nokta';
  TeeMsg_Triangle  :='Üçgen';
  TeeMsg_Star      :='Yýldýz';
  TeeMsg_Circle    :='Çamber';
  TeeMsg_DownTri   :='Aþaðý Üçgen';
  TeeMsg_Cross     :='Haç';
  TeeMsg_Diamond   :='Karo';
  TeeMsg_NoLines   :='Çizgisiz';
  TeeMsg_Stack100  :='%100 Yýðýlmýþ';
  TeeMsg_Pyramid   :='Piramit';
  TeeMsg_Ellipse   :='Elips';
  TeeMsg_InvPyramid:='Ters Piramit';
  TeeMsg_Sides     :='Kenar';
  TeeMsg_SideAll   :='Tüm KenarTodas las caras';
  TeeMsg_Patterns  :='Desenler';
  TeeMsg_Exploded  :='Patlamýþ';
  TeeMsg_Shadow    :='Gölge';
  TeeMsg_SemiPie   :='Yarým Pasta';
  TeeMsg_Rectangle :='DikDörtgen';
  TeeMsg_VertLine  :='Dikey Çizgi';
  TeeMsg_HorizLine :='Yatay Çizgi';
  TeeMsg_Line      :='Çizgi';
  TeeMsg_Cube      :='Küp';
  TeeMsg_DiagCross :='Çarpý';

  TeeMsg_CanNotFindTempPath    :='Temp dizini blunamadý';
  TeeMsg_CanNotCreateTempChart :='Temp dosyasý oluþturulamýyor';
  TeeMsg_CanNotEmailChart      :='Grafik e-postalanamadý. Mapi Hatasý: %d';

  TeeMsg_SeriesDelete :='Seri Silme: Seri indisi %d sýnýrlar dýþýnda (min:0 , max:%d).';

  TeeMsg_AskLanguage  :='&Dil...';

  { TeeProCo }
  TeeMsg_GalleryPolar       :='Polar';
  TeeMsg_GalleryCandle      :='Mum';
  TeeMsg_GalleryVolume      :='Hacim';
  TeeMsg_GallerySurface     :='Yüzey';
  TeeMsg_GalleryContour     :='Kontur';
  TeeMsg_GalleryBezier      :='Bezier';
  TeeMsg_GalleryPoint3D     :='3B Nokta';
  TeeMsg_GalleryRadar       :='Radar';
  TeeMsg_GalleryDonut       :='Simit';
  TeeMsg_GalleryCursor      :='Ýmleç';
  TeeMsg_GalleryBar3D       :='3B Çubuk';
  TeeMsg_GalleryBigCandle   :='Büyük Mum';
  TeeMsg_GalleryLinePoint   :='Nokta Çizgi';
  TeeMsg_GalleryHistogram   :='Histogram';
  TeeMsg_GalleryWaterFall   :='Þellale';
  TeeMsg_GalleryWindRose    :='Rüzgar Gülü';
  TeeMsg_GalleryClock       :='Saat';
  TeeMsg_GalleryColorGrid   :='Renk Izgarasý';
  TeeMsg_GalleryBoxPlot     :='Dikey Kutu';
  TeeMsg_GalleryHorizBoxPlot:='Yatay Kutu';
  TeeMsg_GalleryBarJoin     :='Çubuk Birleþim';
  TeeMsg_GallerySmith       :='Smith';
  TeeMsg_GalleryPyramid     :='Piramit';
  TeeMsg_GalleryMap         :='Harita';

  TeeMsg_PolyDegreeRange     :='Polinom derecesi 1 ile 20 arasýnda olmalý';
  TeeMsg_AnswerVectorIndex   :='Cevap vektör indisi 1 ile %d arasýnda olmalý';
  TeeMsg_FittingError        :='Uyarlama hesaplamasý yapýlamýyor';
  TeeMsg_PeriodRange         :='Periyod >= 0 olmalý';
  TeeMsg_ExpAverageWeight    :='Üssel Ort. Aðýrlýðý 0 ile 1 arasýnda olmalý';
  TeeMsg_GalleryErrorBar     :='Hata Çubuðu';
  TeeMsg_GalleryError        :='Hata';
  TeeMsg_GalleryHighLow      :='Yüksek-Düþük';
  TeeMsg_FunctionMomentum    :='Momentum';
  TeeMsg_FunctionMomentumDiv :='Mom.Bölümü';
  TeeMsg_FunctionExpAverage  :='Üssel Ort.';
  TeeMsg_FunctionMovingAverage:='Hareketli Ort.';
  TeeMsg_FunctionExpMovAve   :='Üssel Hareketli Ort.';
  TeeMsg_FunctionRSI         :='R.S.I.';
  TeeMsg_FunctionCurveFitting:='Kavis Uyarlama';
  TeeMsg_FunctionTrend       :='Trend';
  TeeMsg_FunctionExpTrend    :='Üssel Trend';
  TeeMsg_FunctionLogTrend    :='Logaritmik Trend';
  TeeMsg_FunctionCumulative  :='Kümülatif';
  TeeMsg_FunctionStdDeviation:='Std. Sapma';
  TeeMsg_FunctionBollinger   :='Bollinger';
  TeeMsg_FunctionRMS         :='Root Mean Square';
  TeeMsg_FunctionMACD        :='MACD';
  TeeMsg_FunctionStochastic  :='Stokastik';
  TeeMsg_FunctionADX         :='ADX';

  TeeMsg_FunctionCount       :='Sayý';
  TeeMsg_LoadChart           :='TeeChart grafiði yükle...';
  TeeMsg_SaveChart           :='TeeChart grafiði kaydet...';
  TeeMsg_TeeFiles            :='TeeChart Pro dosyalarý';

  TeeMsg_GallerySamples      :='Diðer';
  TeeMsg_GalleryStats        :='Ýstatistik';

  TeeMsg_CannotFindEditor    :='Seri düzenleyici editör formu bulunamadý: %s';

  TeeMsg_CannotLoadChartFromURL:='%s adresinden grafik yükleme iþleminde hata. Hata Mesajý: %d';
  TeeMsg_CannotLoadSeriesDataFromURL:='%s adresinden seri verisi yüklemesinde hata. Hata Mesajý: %d';

  TeeMsg_Test                :='Test Et...';

  TeeMsg_ValuesDate          :='Tarih';
  TeeMsg_ValuesOpen          :='Açýlýþ';
  TeeMsg_ValuesHigh          :='Yüksek';
  TeeMsg_ValuesLow           :='Düþük';
  TeeMsg_ValuesClose         :='Kapanýþ';
  TeeMsg_ValuesOffset        :='Ofset';
  TeeMsg_ValuesStdError      :='Std.Hata';

  TeeMsg_Grid3D              :='3B Izgara';

  TeeMsg_LowBezierPoints     :='Bezier nokta sayýsý > 1 olmalý';

  { TeeCommander component... }

  TeeCommanMsg_Normal   :='Normal';
  TeeCommanMsg_Edit     :='Düzenle';
  TeeCommanMsg_Print    :='Yazdýr';
  TeeCommanMsg_Copy     :='Kopyala';
  TeeCommanMsg_Save     :='Kaydet';
  TeeCommanMsg_3D       :='3B';

  TeeCommanMsg_Rotating :='Rotasyon: %d° Elevasyon: %d°';
  TeeCommanMsg_Rotate   :='Döndür';

  TeeCommanMsg_Moving   :='Yatay Ofset: %d Dikey Ofset: %d';
  TeeCommanMsg_Move     :='Taþý';

  TeeCommanMsg_Zooming  :='Büyüt: %d %%';
  TeeCommanMsg_Zoom     :='Büyüt';

  TeeCommanMsg_Depthing :='3B: %d %%';
  TeeCommanMsg_Depth    :='Derinlik';

  TeeCommanMsg_Chart    :='Grafik';
  TeeCommanMsg_Panel    :='Panel';

  TeeCommanMsg_RotateLabel:='Döndürmek için %s ''yi sürükleyin';
  TeeCommanMsg_MoveLabel  :='Taþýmak için %s'' yi sürükleyin';
  TeeCommanMsg_ZoomLabel  :='Büyütmek için %s'' yi sürükleyin';
  TeeCommanMsg_DepthLabel :='3B''yi ayarlamak için %s''yi sürükleyin';

  TeeCommanMsg_NormalLabel:='Büyütmek için Sol düðmesini, kaydýrmak için Sað düðmesini sürükleyin';
  TeeCommanMsg_NormalPieLabel:='Pasta dilimini patlatmak için o dilimi sürükleyin';

  TeeCommanMsg_PieExploding := 'Dilim: %d Patlama: %d %%';

  TeeMsg_TriSurfaceLess:='Nokta sayýsý >= 4 olmalý';
  TeeMsg_TriSurfaceAllColinear:='Tüm yardýmcý çizgisel veri noktalarý';
  TeeMsg_TriSurfaceSimilar:='Benzer noktalar - iþlemi devam ettiremiyorum';
  TeeMsg_GalleryTriSurface:='Üçgensel Yüzey';

  TeeMsg_AllSeries := 'Tüm Seriler';
  TeeMsg_Edit      := 'Düzenle';

  TeeMsg_GalleryFinancial    :='Finansal';

  TeeMsg_CursorTool    :='Ýmleç';
  TeeMsg_DragMarksTool :='Ýþaret Sürükleyici';
  TeeMsg_AxisArrowTool :='Eksen Oklarý';
  TeeMsg_DrawLineTool  :='Çizgi Çizme';
  TeeMsg_NearestTool   :='En Yakýn Nokta';
  TeeMsg_ColorBandTool :='Renk Bandý';
  TeeMsg_ColorLineTool :='Renk Çizgisi';
  TeeMsg_RotateTool    :='Döndür';
  TeeMsg_ImageTool     :='Görüntü';
  TeeMsg_MarksTipTool  :='Ýþaret Tavsiyeleri';

  TeeMsg_CantDeleteAncestor  :='Üst seviyemi (ancestor) silemiyorum';

  TeeMsg_Load            :='Yükle...';
  TeeMsg_NoSeriesSelected:='Seri seçilmedi';

  { TeeChart Actions }
  TeeMsg_CategoryChartActions  :='Grafik';
  TeeMsg_CategorySeriesActions :='Grafik Serileri';

  TeeMsg_Action3D               :='&3B';
  TeeMsg_Action3DHint           :='2B / 3B anahtarý';
  TeeMsg_ActionSeriesActive     :='&Aktifleþtir';
  TeeMsg_ActionSeriesActiveHint :='Serileri Göster / Sakla';
  TeeMsg_ActionEditHint         :='Grafiði Düzenle';
  TeeMsg_ActionEdit             :='&Düzenle...';
  TeeMsg_ActionCopyHint         :='Hafýzaya Kopyala';
  TeeMsg_ActionCopy             :='&Kopyala';
  TeeMsg_ActionPrintHint        :='Grafik baský önizleme';
  TeeMsg_ActionPrint            :='&Baský Önizleme...';
  TeeMsg_ActionAxesHint         :='Eksenleri Göster / Sakla';
  TeeMsg_ActionAxes             :='&Eksenler';
  TeeMsg_ActionGridsHint        :='Izgarayý Göster / Sakla';
  TeeMsg_ActionGrids            :='&Izgara';
  TeeMsg_ActionLegendHint       :='Açýklayýcýlarý Göster / Sakla';
  TeeMsg_ActionLegend           :='&Açýklayýcýlar';
  TeeMsg_ActionSeriesEditHint   :='Serileri Düzenle';
  TeeMsg_ActionSeriesMarksHint  :='Ýþaretleri Göster / Sakla';
  TeeMsg_ActionSeriesMarks      :='&Ýþaretler';
  TeeMsg_ActionSaveHint         :='Grafiði Kaydet';
  TeeMsg_ActionSave             :='&Kaydet...';

  TeeMsg_CandleBar              :='Çubuk';
  TeeMsg_CandleNoOpen           :='Açlýþý gizle';
  TeeMsg_CandleNoClose          :='Kapanýþý gizle';
  TeeMsg_NoLines                :='Çizgileri gizle';
  TeeMsg_NoHigh                 :='Yükseði gizle';
  TeeMsg_NoLow                  :='Düþüðü gizle';
  TeeMsg_ColorRange             :='Renk Uzanýmý';
  TeeMsg_WireFrame              :='Tel Çerçeve';
  TeeMsg_DotFrame               :='Nokta Çerçeve';
  TeeMsg_Positions              :='Pozisyonlar';
  TeeMsg_NoGrid                 :='Izgarayý gizle';
  TeeMsg_NoPoint                :='Noktalarý gizle';
  TeeMsg_NoLine                 :='Çizgileri gizle';
  TeeMsg_Labels                 :='Etiketler';
  TeeMsg_NoCircle               :='Daireleri gizle';
  TeeMsg_Lines                  :='Çizgiler';
  TeeMsg_Border                 :='Sýnýr';

  TeeMsg_SmithResistance      :='Direnç';
  TeeMsg_SmithReactance       :='Reaktans';

  TeeMsg_Column  :='Sütun';

  TeeMsg_Separator            :='Ayraç';
  TeeMsg_FunnelSegment        :='Kýsým ';
  TeeMsg_FunnelSeries         :='Huni';
  TeeMsg_FunnelPercent        :='0.00 %';
  TeeMsg_FunnelExceed         :='Kota aþýldý';
  TeeMsg_FunnelWithin         :=' kota içinde';
  TeeMsg_FunnelBelow          :=' veya kota altýnda';
  TeeMsg_CalendarSeries       :='Takvim';
  TeeMsg_DeltaPointSeries     :='Delta Nokta';
  TeeMsg_ImagePointSeries     :='Görüntü Nokta';
  TeeMsg_ImageBarSeries       :='Görüntü Çubuk';
  TeeMsg_SeriesTextFieldZero  :='SeriesText: Alan indisi sýfýrdan büyük olmalýdýr.';

  TeeMsg_AsJPEG        :='&JPEG olarak';
  TeeMsg_JPEGFilter    :='JPEG dosyalarý (*.jpg)|*.jpg';
  TeeMsg_AsGIF         :='&GIF olarak';
  TeeMsg_GIFFilter     :='GIF dosyalarý (*.gif)|*.gif';
  TeeMsg_AsPNG         :='&PNG olarak';
  TeeMsg_PNGFilter     :='PNG dosyalarý (*.png)|*.png';
  TeeMsg_AsPCX         :='PC&X olarak';
  TeeMsg_PCXFilter     :='PCX dosyalarý (*.pcx)|*.pcx';
  TeeMsg_AsVML         :='&VML (HTM) olarak';
  TeeMsg_VMLFilter     :='VML dosyalarý (*.htm)|*.htm';

  TeeMsg_Origin               := 'Baþlangýç';
  TeeMsg_Transparency         := 'Saydamlýk';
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
  TeeMsg_PDFFilter        :='PDF dosyalarý (*.pdf)|*.pdf';
  TeeMsg_AsPS             :='PostScript olarak';
  TeeMsg_PSFilter         :='PostScript dosyalarý (*.eps)|*.eps';
  TeeMsg_GalleryHorizArea :='Yatay'#13'Alan';
  TeeMsg_SelfStack        :='Kendi Üzerine Yýðýlmýþ';
  TeeMsg_DarkPen          :='Koyu Kenar';
  TeeMsg_SelectFolder     :='Veritabaný klasörünü seç';
  TeeMsg_BDEAlias         :='&Alias:';   // Turkish translation is not proper
  TeeMsg_ADOConnection    :='&Baðlantý';

  // TeeProCo

  TeeMsg_FunctionSmooth       :='Yumuþatma';
  TeeMsg_FunctionCross        :='Kesiþme Noktalarý';
  TeeMsg_GridTranspose        :='3B Izgara Transpozesi';
  TeeMsg_FunctionCompress     :='Sýkýþtýrma';
  TeeMsg_ExtraLegendTool      :='Extra Açýklayýcý';
  TeeMsg_FunctionCLV          :='Kapanýþ Konum'#13'Deðeri';
  TeeMsg_FunctionOBV          :='On Balance'#13'Volume';
  TeeMsg_FunctionCCI          :='Commodity'#13'Channel Index';
  TeeMsg_FunctionPVO          :='Volume'#13'Oscillator';
  TeeMsg_SeriesAnimTool       :='Seri Animasyonu';
  TeeMsg_GalleryPointFigure   :='Point & Figure';
  TeeMsg_Up                   :='Yukarý';
  TeeMsg_Down                 :='Aþaðý';
  TeeMsg_GanttTool            :='Gantt Sürükle';
  TeeMsg_XMLFile              :='XML dosya';
  TeeMsg_GridBandTool         :='Izgara ve Bant aracý';
  TeeMsg_FunctionPerf         :='Performans';
  TeeMsg_GalleryGauge         :='Gauge';
  TeeMsg_GalleryGauges        :='Gauges';
  TeeMsg_ValuesVectorEndZ     :='Bitiþ';
  TeeMsg_GalleryVector3D      :='Vektör 3B';
  TeeMsg_Gallery3D            :='3B';
  TeeMsg_GalleryTower         :='Kule';
  TeeMsg_SingleColor          :='Tek Renk';
  TeeMsg_Cover                :='Kapla';
  TeeMsg_Cone                 :='Koni';
  TeeMsg_PieTool              :='Elma Dilimleri';

  TeeMsg_View2D               :='2D';
  TeeMsg_Outline              :='Sinir';

  TeeMsg_Stop                 :='Durdur';
  TeeMsg_Execute              :='ÇalIÞtir !';
  TeeMsg_Themes               :='Temalar';
  TeeMsg_LightTool            :='2D IÞIKLANDIRMA';
  TeeMsg_Current              :='ÞÝMDÝKÝ';
  TeeMsg_FunctionCorrelation  :='Korrelasyon';
  TeeMsg_FunctionVariance     :='Varyans';
  TeeMsg_GalleryBubble3D      :='Balon 3D';
  TeeMsg_GalleryHorizHistogram:='Yatay'#13'HÝstogram';
  TeeMsg_FunctionPerimeter    :='Çevre';
  TeeMsg_SurfaceNearestTool   :='YÜzey en Yakin';
  TeeMsg_AxisScrollTool       :='Eksen Kaydirma ÇubuÐu';
  TeeMsg_RectangleTool        :='DÝkdÖrtgen';
  TeeMsg_GalleryPolarBar      :='Kutup ÇÝzgÝsÝ';
  TeeMsg_AsWapBitmap          :='Wap Bitmap';
  TeeMsg_WapBMPFilter         :='Wap Bitmap (*.wbmp)|*.wbmp';
  TeeMsg_ClipSeries           :='SerÝlerÝ Kes';
  TeeMsg_SeriesBandTool       :='SerÝ Bandi';
end;

Procedure TeeCreateTurkish;
begin
  if not Assigned(TeeTurkishLanguage) then
  begin
    TeeTurkishLanguage:=TLanguageStrings.Create;
    TeeTurkishLanguage.Text:=

'LABELS=Etiketler'+NewLine+
'DATASET=Veri Kümesi'+NewLine+
'ALL RIGHTS RESERVED.=Tüm haklarý saklýdýr.'+NewLine+
'APPLY=Uygula'+NewLine+
'CLOSE=Kapat'+NewLine+
'OK=Tamam'+NewLine+
'OPTIONS=Seçimler'+NewLine+
'FORMAT=Biçim'+NewLine+
'TEXT=Metin'+NewLine+
'GRADIENT=Eðim'+NewLine+
'SHADOW=Gölge'+NewLine+
'POSITION=Pozisyon'+NewLine+
'LEFT=Sol'+NewLine+
'TOP=Üst'+NewLine+
'CUSTOM=Kiþisel'+NewLine+
'PEN=Kalem'+NewLine+
'PATTERN=Desen'+NewLine+
'SIZE=Boyut'+NewLine+
'BEVEL=Yükselti'+NewLine+
'INVERTED=Ters'+NewLine+
'INVERTED SCROLL=Ters Kaydýrma'+NewLine+
'BORDER=Sýnýr'+NewLine+
'ORIGIN=Baþlangýç'+NewLine+
'USE ORIGIN=Kullanýlacak Baþlangýç'+NewLine+
'AREA LINES=Alan Çizgileri'+NewLine+
'AREA=Alan'+NewLine+
'COLOR=Renk'+NewLine+
'SERIES=Seriler'+NewLine+
'SUM=Toplam'+NewLine+
'DAY=Gün'+NewLine+
'QUARTER=Çeyrek'+NewLine+
'(MAX)=(maks)'+NewLine+
'(MIN)=(min)'+NewLine+
'VISIBLE=Görünür'+NewLine+
'CURSOR=Ýmleç'+NewLine+
'GLOBAL=Global'+NewLine+
'X=X'+NewLine+
'Y=Y'+NewLine+
'Z=Z'+NewLine+
'3D=3B'+NewLine+
'HORIZ. LINE=Yatay Çizgi'+NewLine+
'LABEL AND PERCENT=Etiket ve Yüzde'+NewLine+
'LABEL AND VALUE=Etiket ve Deðer'+NewLine+
'LABEL AND PERCENT TOTAL=Etiket ve Yüzde Toplam'+NewLine+
'PERCENT TOTAL=Yüzde Toplam'+NewLine+
'MSEC.=msan.'+NewLine+
'SUBTRACT=Çýkart'+NewLine+
'MULTIPLY=Çarp'+NewLine+
'DIVIDE=Böl'+NewLine+
'STAIRS=Basamaklar'+NewLine+
'MOMENTUM=Momentum'+NewLine+
'AVERAGE=Ortalama'+NewLine+
'XML=XML'+NewLine+
'HTML TABLE=HTML Tablosu'+NewLine+
'EXCEL=Excel'+NewLine+
'NONE=Hiçbiri'+NewLine+
'(NONE)=Hiçbiri'+NewLine+
'WIDTH=Geniþlik'+NewLine+
'HEIGHT=Yükseklik'+NewLine+
'COLOR EACH=Herbirini Renklendir'+NewLine+
'STACK=Yýðýn'+NewLine+
'STACKED=Yýðýlmýþ'+NewLine+
'STACKED 100%=%100 yýðýlmýþ'+NewLine+
'AXIS=Eksen'+NewLine+
'LENGTH=Uzunluk'+NewLine+
'CANCEL=Vazgeç'+NewLine+
'SCROLL=Kaydýr'+NewLine+
'INCREMENT=Artýþ'+NewLine+
'VALUE=Deðer'+NewLine+
'STYLE=Stil'+NewLine+
'JOIN=Birleþtir'+NewLine+
'AXIS INCREMENT=Eksen Artýþý'+NewLine+
'AXIS MAXIMUM AND MINIMUM=Eksen Maksimum ve minimumu'+NewLine+
'% BAR WIDTH=% Çubuk Geniþliði %'+NewLine+
'% BAR OFFSET=% Çubuk Ofseti'+NewLine+
'BAR SIDE MARGINS=Çubuk Yan Marjinleri'+NewLine+
'AUTO MARK POSITION=Otomatik Ýþaret Pozisyonlarý.'+NewLine+
'DARK BAR 3D SIDES=Koyu Çubuk 3B Yanlarý'+NewLine+
'MONOCHROME=Tek Renkli'+NewLine+
'COLORS=Renkler'+NewLine+
'DEFAULT=Varsayýlan'+NewLine+
'MEDIAN=Medyan'+NewLine+
'IMAGE=Görüntü'+NewLine+
'DAYS=Günler'+NewLine+
'WEEKDAYS=Ýþ Günleri'+NewLine+
'TODAY=Bugün'+NewLine+
'SUNDAY=Pazar'+NewLine+
'MONTHS=Aylar'+NewLine+
'LINES=Çizgiler'+NewLine+
'UPPERCASE=Büyük Harf'+NewLine+
'STICK=Mum'+NewLine+
'CANDLE WIDTH=Mum Geniþliði'+NewLine+
'BAR=Çubuk'+NewLine+
'OPEN CLOSE=Açýlýþ Kapanýþ'+NewLine+
'DRAW 3D=3B Çiz'+NewLine+
'DARK 3D=Koyu 3B'+NewLine+
'SHOW OPEN=Açýlýþý göster'+NewLine+
'SHOW CLOSE=Kapanýþý Göster'+NewLine+
'UP CLOSE=Yükselen Kapanýþ'+NewLine+
'DOWN CLOSE=Düþen Kapanýþ'+NewLine+
'CIRCLED=Dairesel'+NewLine+
'CIRCLE=Daire'+NewLine+
'3 DIMENSIONS=3 Boyutlu'+NewLine+
'ROTATION=Rotasyon'+NewLine+
'RADIUS=Yarýçap'+NewLine+
'HOURS=Saatler'+NewLine+
'HOUR=Saat'+NewLine+
'MINUTES=Dakikalar'+NewLine+
'SECONDS=Saniyeler'+NewLine+
'FONT=Yazý Tipi'+NewLine+
'INSIDE=Ýç Kýsým'+NewLine+
'ROTATED=Döndürülmüþ'+NewLine+
'ROMAN=Roma'+NewLine+
'TRANSPARENCY=Saydamlýk'+NewLine+
'DRAW BEHIND=Arkaya Çiz'+NewLine+
'RANGE=Uzaným'+NewLine+
'PALETTE=Palet'+NewLine+
'STEPS=Adýmlar'+NewLine+
'GRID=Izgara'+NewLine+
'GRID SIZE=Izgara Boyu'+NewLine+
'ALLOW DRAG=Sürüklemeye Ýzin Ver'+NewLine+
'AUTOMATIC=Otomatik'+NewLine+
'LEVEL=Seviye'+NewLine+
'LEVELS POSITION=Seviye Pozisyonu'+NewLine+
'SNAP=Tuttur'+NewLine+
'FOLLOW MOUSE=Fareyi Ýzle'+NewLine+
'TRANSPARENT=Saydam'+NewLine+
'ROUND FRAME=Oval Çerçeve'+NewLine+
'FRAME=Çerçeve'+NewLine+
'START=Baþlangýç'+NewLine+
'END=Bitiþ'+NewLine+
'MIDDLE=Orta'+NewLine+
'NO MIDDLE=Orta Yok'+NewLine+
'DIRECTION=Yön'+NewLine+
'DATASOURCE=Veri Kaynaðý'+NewLine+
'AVAILABLE=Mevcut'+NewLine+
'SELECTED=Seçilen'+NewLine+
'CALC=Hesapla'+NewLine+
'GROUP BY=Grupla'+NewLine+
'OF=/'+NewLine+
'HOLE %=Delik %'+NewLine+
'RESET POSITIONS=Pozisyonlarý Sýfýrla'+NewLine+
'MOUSE BUTTON=Fare Butonu'+NewLine+
'ENABLE DRAWING=Çizime Ýzin Ver'+NewLine+
'ENABLE SELECT=Seçime Ýzin Ver'+NewLine+
'ORTHOGONAL=Ortagonal'+NewLine+
'ANGLE=Açý'+NewLine+
'ZOOM TEXT=Metni Büyüt'+NewLine+
'PERSPECTIVE=Perspektif'+NewLine+
'ZOOM=Büyüt'+NewLine+
'ELEVATION=Yükseklik'+NewLine+
'BEHIND=Arkada'+NewLine+
'AXES=Eksenler'+NewLine+
'SCALES=Ölçekler'+NewLine+
'TITLE=Baþlýk'+NewLine+
'TICKS=Tikler'+NewLine+
'MINOR=Minör'+NewLine+
'CENTERED=Ortalý'+NewLine+
'CENTER=Orta'+NewLine+
'PATTERN COLOR EDITOR=Desen Renk Düzenleyici'+NewLine+
'START VALUE=Baþlangýç Deðeri'+NewLine+
'END VALUE=Bitiþ Deðeri'+NewLine+
'COLOR MODE=Renk Modu'+NewLine+
'LINE MODE=Öizgi Modu'+NewLine+
'HEIGHT 3D=3B Yükseklik'+NewLine+
'OUTLINE=Sýnýr'+NewLine+
'PRINT PREVIEW=Baský Önizleme'+NewLine+
'ANIMATED=Hareketli'+NewLine+
'ALLOW=Ýzin Ver'+NewLine+
'DASH=Kýsa Çizgi'+NewLine+
'DOT=Nokta'+NewLine+
'DASH DOT DOT=Çizgi Nokta Nokta'+NewLine+
'PALE=Soluk'+NewLine+
'STRONG=Parlak'+NewLine+
'WIDTH UNITS=Birim'+NewLine+
'FOOT=Altlýk'+NewLine+
'SUBFOOT=Ýkincil Altlýk'+NewLine+
'SUBTITLE=Alt Baþlýk'+NewLine+
'LEGEND=Açýklayýcý'+NewLine+
'COLON=Kolon'+NewLine+
'AXIS ORIGIN=Eksen Baþlangýcý'+NewLine+
'UNITS=Birim'+NewLine+
'PYRAMID=Piramit'+NewLine+
'DIAMOND=Karo'+NewLine+
'CUBE=Küp'+NewLine+
'TRIANGLE=Üçgen'+NewLine+
'STAR=Yýldýz'+NewLine+
'SQUARE=Kare'+NewLine+
'DOWN TRIANGLE=Aþaðý Üçgen'+NewLine+
'SMALL DOT=Noktacýk'+NewLine+
'LOAD=Yükle'+NewLine+
'FILE=Dosya'+NewLine+
'RECTANGLE=Dikdörtgen'+NewLine+
'HEADER=Baþlýk'+NewLine+
'CLEAR=Temizle'+NewLine+
'ONE HOUR=Bir Saat'+NewLine+
'ONE YEAR=Bir Yýl'+NewLine+
'ELLIPSE=Elips'+NewLine+
'CONE=Koni'+NewLine+
'ARROW=Ok'+NewLine+
'CYLLINDER=Silindir'+NewLine+
'TIME=Zaman'+NewLine+
'BRUSH=Fýrça'+NewLine+
'LINE=Çizgi'+NewLine+
'VERTICAL LINE=Dikey Çizgi'+NewLine+
'AXIS ARROWS=Eksen Oklarý'+NewLine+
'MARK TIPS=Ýþaret Tavsiyeleri'+NewLine+
'DASH DOT=Çizgi Nokta'+NewLine+
'COLOR BAND=Renk Bandý'+NewLine+
'COLOR LINE=Renk Çizgisi'+NewLine+
'INVERT. TRIANGLE=Ters Üçgen'+NewLine+
'INVERT. PYRAMID=Ters Piramit'+NewLine+
'INVERTED PYRAMID=Ters Piramit'+NewLine+
'SERIES DATASOURCE TEXT EDITOR=Seri veri kaynaðý düzenleyicisi'+NewLine+
'SOLID=Yekpare'+NewLine+
'WIREFRAME=Tel Çerçeve'+NewLine+
'DOTFRAME=Noktalar'+NewLine+
'SIDE BRUSH=Yanal Fýrça'+NewLine+
'SIDE=Yan'+NewLine+
'SIDE ALL=Tüm Yanlar'+NewLine+
'ANNOTATION=Not'+NewLine+
'ROTATE=Döndür'+NewLine+
'SMOOTH PALETTE=Yumuþak Palet'+NewLine+
'CHART TOOLS GALLERY=Grafik Araç Galerisi'+NewLine+
'ADD=Ekle'+NewLine+
'BORDER EDITOR=Sýnýr Düzenleyici'+NewLine+
'DRAWING MODE=Çizim Modu'+NewLine+
'CLOSE CIRCLE=Kapalý Daire'+NewLine+
'PICTURE=Resim'+NewLine+
'NATIVE=Yerel'+NewLine+
'DATA=Veri'+NewLine+
'KEEP ASPECT RATIO=Kenar Uzunluk Oranlarýný Koru'+NewLine+
'COPY=Kopyala'+NewLine+
'SAVE=Kaydet'+NewLine+
'SEND=Gönder'+NewLine+
'INCLUDE SERIES DATA=Seri Verisini Dahil Et'+NewLine+
'FILE SIZE=Dosya Boyutu'+NewLine+
'INCLUDE=Dahil Et'+NewLine+
'POINT INDEX=Nokta Ýndisi'+NewLine+
'POINT LABELS=Nokta Etiketleri'+NewLine+
'DELIMITER=Ayraç'+NewLine+
'DEPTH=Derinlik'+NewLine+
'COMPRESSION LEVEL=Sýkýþtýrma Seviyesi'+NewLine+
'COMPRESSION=Sýkýþtýrma'+NewLine+
'PATTERNS=Desenler'+NewLine+
'LABEL=Etiket'+NewLine+
'GROUP SLICES=Grup Bölümleri'+NewLine+
'EXPLODE BIGGEST=En Büyüðü Patlat'+NewLine+
'TOTAL ANGLE=Toplam Açý'+NewLine+
'HORIZ. SIZE=Yatay Boyut'+NewLine+
'VERT. SIZE=Dikey Boyut'+NewLine+
'SHAPES=Þekiller'+NewLine+
'INFLATE MARGINS=Marjinleri Geniþlet'+NewLine+
'QUALITY=Kalite'+NewLine+
'SPEED=Hýz'+NewLine+
'% QUALITY=Kalite Yüzdesi'+NewLine+
'GRAY SCALE=Gri Ölçek'+NewLine+
'PERFORMANCE=Performans'+NewLine+
'BROWSE=Gözat'+NewLine+
'TILED=Mozayik'+NewLine+
'HIGH=Yüksek'+NewLine+
'LOW=Düþük'+NewLine+
'DATABASE CHART=Veritabaný Grafiði'+NewLine+
'NON DATABASE CHART=Veritabaný Olmayan Grafik'+NewLine+
'HELP=Yardým'+NewLine+
'NEXT >=Ýleri >'+NewLine+
'< BACK=< Geri'+NewLine+
'TEECHART WIZARD=TeeChart Sihirbazý'+NewLine+
'PERCENT=Yüzde'+NewLine+
'PIXELS=Piksel'+NewLine+
'ERROR WIDTH=Hata Geniþliði'+NewLine+
'ENHANCED=Geliþmiþ'+NewLine+
'VISIBLE WALLS=Görünür Duvarlar'+NewLine+
'ACTIVE=Aktif'+NewLine+
'DELETE=Sil'+NewLine+
'ALIGNMENT=Hiza'+NewLine+
'ADJUST FRAME=Çerçeveyi Ayarla'+NewLine+
'HORIZONTAL=Yatay'+NewLine+
'VERTICAL=Dikey'+NewLine+
'VERTICAL POSITION=Dikey Pozisyon'+NewLine+
'NUMBER=Sayý'+NewLine+
'LEVELS=Seviyeler'+NewLine+
'OVERLAP=Üstüste Bindir'+NewLine+
'STACK 100%=%100 Yýðýnla'+NewLine+
'MOVE=Taþý'+NewLine+
'CLICK=Týkla'+NewLine+
'DELAY=Gecikme'+NewLine+
'DRAW LINE=Çizgi Çiz'+NewLine+
'FUNCTIONS=Fonksyiyonlar'+NewLine+
'SOURCE SERIES=Kaynak Seriler'+NewLine+
'ABOVE=Üst'+NewLine+
'BELOW=Alt'+NewLine+
'Dif. Limit=Fark Limiti'+NewLine+
'WITHIN=Ýçinde'+NewLine+
'EXTENDED=Uzatýlmýþ'+NewLine+
'STANDARD=Standart'+NewLine+
'STATS=Ýstistik'+NewLine+
'FINANCIAL=FÝnsnsal'+NewLine+
'OTHER=Diðer'+NewLine+
'TEECHART GALLERY=TeeChart Galerisi'+NewLine+
'CONNECTING LINES=Noktalarý Birleþtir'+NewLine+
'REDUCTION=Azaltma'+NewLine+
'LIGHT=Iþýk'+NewLine+
'INTENSITY=Yoðunluk'+NewLine+
'FONT OUTLINES=Yazý Sýnýrlarý'+NewLine+
'SMOOTH SHADING=Yumuþak Gölgeleme'+NewLine+
'AMBIENT LIGHT=Çevre Iþýðý'+NewLine+
'MOUSE ACTION=Fare Hareketi'+NewLine+
'CLOCKWISE=Saat Yönü'+NewLine+
'ANGLE INCREMENT=Açý Artýþý'+NewLine+
'RADIUS INCREMENT=Yarýçap Artýþý'+NewLine+
'PRINTER=Yazýcý'+NewLine+
'SETUP=Ayarlar'+NewLine+
'ORIENTATION=Oryantasyon'+NewLine+
'PORTRAIT=Dikey'+NewLine+
'LANDSCAPE=Yatay'+NewLine+
'MARGINS (%)=Marjinler (%)'+NewLine+
'MARGINS=Marjinler'+NewLine+
'DETAIL=Detay'+NewLine+
'MORE=Daha'+NewLine+
'PROPORTIONAL=Orantýlý'+NewLine+
'VIEW MARGINS=Marjinleri Göster'+NewLine+
'RESET MARGINS=Marjinleri Sýfýrla'+NewLine+
'PRINT=Yazdýr'+NewLine+
'TEEPREVIEW EDITOR=Baský Önizleme Düzenleyicisi'+NewLine+
'ALLOW MOVE=Taþýmaya Ýzin ver'+NewLine+
'ALLOW RESIZE=Boyut Deðiþtirmeye Ýzin Ver'+NewLine+
'SHOW IMAGE=Görüntüyü Göster'+NewLine+
'DRAG IMAGE=Görüntüyü Çiz'+NewLine+
'AS BITMAP=Bitmap olarak'+NewLine+
'SIZE %=Boyut %'+NewLine+
'FIELDS=Alanlar'+NewLine+
'SOURCE=Kaynak'+NewLine+
'SEPARATOR=Ayraç'+NewLine+
'NUMBER OF HEADER LINES=Baþlýk satýr sayýsý'+NewLine+
'COMMA=Virgül'+NewLine+
'EDITING=Düzenliyor'+NewLine+
'TAB=Çizelgeleme'+NewLine+
'SPACE=Boþluk'+NewLine+
'ROUND RECTANGLE=Oval Dikdörtgen'+NewLine+
'BOTTOM=Alt'+NewLine+
'RIGHT=Sað'+NewLine+
'C PEN=C Kalem'+NewLine+
'R PEN=R Kalem'+NewLine+
'C LABELS=C Etiketler'+NewLine+
'R LABELS=R Etiketler'+NewLine+
'MULTIPLE BAR=Birden Çok Çubuk'+NewLine+
'MULTIPLE AREAS=Birden Çok Alan'+NewLine+
'STACK GROUP=Yýðýn Grubu'+NewLine+
'BOTH=Ýkisi de'+NewLine+
'BACK DIAGONAL=Ters Diyagonal'+NewLine+
'B.DIAGONAL=Ters Diyagonal'+NewLine+
'DIAG.CROSS=Diyagonal Haç'+NewLine+
'WHISKER=Kedi Býyýðý'+NewLine+
'CROSS=Haç'+NewLine+
'DIAGONAL CROSS=Diyagonal Haç'+NewLine+
'LEFT RIGHT=Sol Sað'+NewLine+
'RIGHT LEFT=Sað Sol'+NewLine+
'FROM CENTER=Merkezden'+NewLine+
'FROM TOP LEFT=Sol Üstten'+NewLine+
'FROM BOTTOM LEFT=Sað Alttan'+NewLine+
'SHOW WEEKDAYS=Ýþgünlerini Göster'+NewLine+
'SHOW MONTHS=Aylarý Göster'+NewLine+
'SHOW PREVIOUS BUTTON=Önceki Butonunu Göster'+NewLine+
'SHOW NEXT BUTTON=Ver Sonraki Butonunu Göster'+NewLine+
'TRAILING DAYS=Ýzleyen Günler'+NewLine+
'SHOW TODAY=Bugünü Göster'+NewLine+
'TRAILING=Ýzleyen'+NewLine+
'LOWERED=Alçaltýlmýþ'+NewLine+
'RAISED=Yükseltilmiþ'+NewLine+
'HORIZ. OFFSET=Yatay Ofset'+NewLine+
'VERT. OFFSET=Dikey Ofset'+NewLine+
'INNER=Dahili'+NewLine+
'LEN=Uzunluk'+NewLine+
'AT LABELS ONLY=Sadece etiketlerde'+NewLine+
'MAXIMUM=Maksimum'+NewLine+
'MINIMUM=Minimum'+NewLine+
'CHANGE=Deðiþtir'+NewLine+
'LOGARITHMIC=Logaritmik'+NewLine+
'LOG BASE=Log. Tabaný'+NewLine+
'DESIRED INCREMENT=Ýstenen Artýþ'+NewLine+
'(INCREMENT)=(Artýþ)'+NewLine+
'MULTI-LINE=Çoklu-Çizgi'+NewLine+
'MULTI LINE=Çoklu Çizgi'+NewLine+
'RESIZE CHART=Grafiði Yeniden Boyutlandýr'+NewLine+
'X AND PERCENT=X ve Yüzde'+NewLine+
'X AND VALUE=X ve Deðer'+NewLine+
'RIGHT PERCENT=Dað Yüzde'+NewLine+
'LEFT PERCENT=Sol Yüzde'+NewLine+
'LEFT VALUE=Sol Deðer'+NewLine+
'RIGHT VALUE=Sað Deðer'+NewLine+
'PLAIN=Sade'+NewLine+
'LAST VALUES=Son Deðerler'+NewLine+
'SERIES VALUES=Seri Deðerleri'+NewLine+
'SERIES NAMES=Seri Adlarý'+NewLine+
'NEW=Yeni'+NewLine+
'EDIT=Düzenle'+NewLine+
'PANEL COLOR=Panel Rengi'+NewLine+
'TOP BOTTOM=Üst Alt'+NewLine+
'BOTTOM TOP=Alt Üst'+NewLine+
'DEFAULT ALIGNMENT=Varsayýlan Hizalama'+NewLine+
'EXPONENTIAL=Üssel'+NewLine+
'LABELS FORMAT=Etiket Biçimi'+NewLine+
'MIN. SEPARATION %=Min. Ayrýklýk %'+NewLine+
'YEAR=Yýl'+NewLine+
'MONTH=Ay'+NewLine+
'WEEK=Hafta'+NewLine+
'WEEKDAY=Ýþ Günü'+NewLine+
'MARK=Ýþaret'+NewLine+
'ROUND FIRST=Ýlkini Yuvarla'+NewLine+
'LABEL ON AXIS=Eksen Üzerinde Etiket'+#13

{$IFDEF LCL}
;  TeeTurkishLanguage.Text:=TeeTurkishLanguage.Text
{$ENDIF}

+
'COUNT=Sayý'+NewLine+
'POSITION %=Pozisyon %'+NewLine+
'START %=Baþlangýç %'+NewLine+
'END %=Bitiþ %'+NewLine+
'OTHER SIDE=Diðer Taraf'+NewLine+
'INTER-CHAR SPACING=Harfler arasý boþluk'+NewLine+
'VERT. SPACING=Dikey Boþluk'+NewLine+
'POSITION OFFSET %=Pozisyon Ofseti %'+NewLine+
'GENERAL=Genel'+NewLine+
'MANUAL=Manuel'+NewLine+
'PERSISTENT=Kalýcý'+NewLine+
'PANEL=Panel'+NewLine+
'ALIAS=Lakab'+NewLine+
'2D=2B'+NewLine+
'ADX=ADX'+NewLine+
'BOLLINGER=Bollinger'+NewLine+
'TEEOPENGL EDITOR=OpenGL Düzenleyici'+NewLine+
'FONT 3D DEPTH=Yazýtip 3B Derinliði'+NewLine+
'NORMAL=Normal'+NewLine+
'TEEFONT EDITOR=Yazý Tipi Düzenleyici'+NewLine+
'CLIP POINTS=Noktalarý Kes'+NewLine+
'CLIPPED=Kesilmiþ'+NewLine+
'3D %=3B %'+NewLine+
'QUANTIZE=Nicelendir'+NewLine+
'QUANTIZE 256=Nicelendir 256'+NewLine+
'DITHER=Dither'+NewLine+
'VERTICAL SMALL=Küçük Dikey'+NewLine+
'HORIZ. SMALL=Küçük Yatay'+NewLine+
'DIAG. SMALL=Küçük Diyagonal'+NewLine+
'BACK DIAG. SMALL=Ters Küçük Diyagonal'+NewLine+
'DIAG. CROSS SMALL=Diyagonal Küçük Haç'+NewLine+
'MINIMUM PIXELS=Minimum Pixel Sayýsý'+NewLine+
'ALLOW SCROLL=Kaydýrmaya Ýzin Ver'+NewLine+
'SWAP=Deðiþtir'+NewLine+
'GRADIENT EDITOR=Eðimli Renk Düzenleyici'+NewLine+
'TEXT STYLE=Metin Stili'+NewLine+
'DIVIDING LINES=Bölüm Çizgileri'+NewLine+
'SYMBOLS=Semboller'+NewLine+
'CHECK BOXES=Onaylama Kutucuðu'+NewLine+
'FONT SERIES COLOR=Seri Rengi'+NewLine+
'LEGEND STYLE=Açýklayýcý Stili'+NewLine+
'POINTS PER PAGE=Sayfa Baþýna Nokta'+NewLine+
'SCALE LAST PAGE=Son Sayfayý Ölçeklendir'+NewLine+
'CURRENT PAGE LEGEND=Þuanki Sayfa Açýklayýcýlarý'+NewLine+
'BACKGROUND=Arka Plan'+NewLine+
'BACK IMAGE=Arka Plan Resmi'+NewLine+
'STRETCH=Ger'+NewLine+
'TILE=Mozayik'+NewLine+
'BORDERS=Sýnýrlar'+NewLine+
'CALCULATE EVERY=Hesaplama Peryodu'+NewLine+
'NUMBER OF POINTS=Nokta Sayýsý'+NewLine+
'RANGE OF VALUES=Deðer Uzanýmlarý'+NewLine+
'FIRST=Ýlk'+NewLine+
'LAST=Son'+NewLine+
'ALL POINTS=Tüm Noktalar'+NewLine+
'DATA SOURCE=Veri Kaynaðý'+NewLine+
'WALLS=Duvarlar'+NewLine+
'PAGING=Sayfalama'+NewLine+
'CLONE=Klonla'+NewLine+
'TITLES=Baþlýklar'+NewLine+
'TOOLS=Araçlar'+NewLine+
'EXPORT=Ýhraç Et'+NewLine+
'CHART=Grafik'+NewLine+
'BACK=Arka'+NewLine+
'LEFT AND RIGHT=Sol ve Sað'+NewLine+
'SELECT A CHART STYLE=Bir grafik stili seçiniz'+NewLine+
'SELECT A DATABASE TABLE=Bir veritabaný tablosu seçiniz'+NewLine+
'TABLE=Tablo'+NewLine+
'SELECT THE DESIRED FIELDS TO CHART=Grafikten istenen alaný seçiniz'+NewLine+
'SELECT A TEXT LABELS FIELD=Etiket alaný seçiniz'+NewLine+
'CHOOSE THE DESIRED CHART TYPE=Ýstenen grafik tipini seçiniz'+NewLine+
'CHART PREVIEW=Grafik Öngörünüm'+NewLine+
'SHOW LEGEND=Açýklayýcýlarý Göster'+NewLine+
'SHOW MARKS=Ýþaretleri Göster'+NewLine+
'FINISH=Bitir'+NewLine+
'RANDOM=Rasgele'+NewLine+
'DRAW EVERY=Çizim Peryodu'+NewLine+
'ARROWS=Oklar'+NewLine+
'ASCENDING=Artan'+NewLine+
'DESCENDING=Azalan'+NewLine+
'VERTICAL AXIS=Dikey Eksen'+NewLine+
'DATETIME=Tarih/Saat'+NewLine+
'TOP AND BOTTOM=Üst ve Alt'+NewLine+
'HORIZONTAL AXIS=Yatay Eksen'+NewLine+
'PERCENTS=Yüzdeler'+NewLine+
'VALUES=Deðerler'+NewLine+
'FORMATS=Biçimler'+NewLine+
'SHOW IN LEGEND=Açýklayýcýda Göster'+NewLine+
'SORT=Sýrala'+NewLine+
'MARKS=Ýþaretler'+NewLine+
'BEVEL INNER=Ýç Seviyelendirici'+NewLine+
'BEVEL OUTER=Dýþ Seviyelndirici'+NewLine+
'PANEL EDITOR=Panel Düzenleyici'+NewLine+
'CONTINUOUS=Devamlý'+NewLine+
'HORIZ. ALIGNMENT=Yatay Hiza'+NewLine+
'EXPORT CHART=Grafiði Ýhraç Et'+NewLine+
'BELOW %=% Altta'+NewLine+
'BELOW VALUE=Deðerin Altýnda'+NewLine+
'NEAREST POINT=En Yakýn Nokta'+NewLine+
'DRAG MARKS=Ýþaret Taþýyýcý'+NewLine+
'TEECHART PRINT PREVIEW=Baský Önizleme'+NewLine+
'X VALUE=X Deðeri'+NewLine+
'X AND Y VALUES=X ve Y Deðeri'+NewLine+
'SHININESS=Parlaklýk'+NewLine+
'ALL SERIES VISIBLE=Bütün Seriler Görünür'+NewLine+
'MARGIN=Marjin'+NewLine+
'DIAGONAL=Diyagonal'+NewLine+
'LEFT TOP=Sol Üst'+NewLine+
'LEFT BOTTOM=Sol Alt'+NewLine+
'RIGHT TOP=Sað Üst'+NewLine+
'RIGHT BOTTOM=Sað Alt'+NewLine+
'EXACT DATE TIME=Tam Tarih/Saat'+NewLine+
'RECT. GRADIENT=Eðimli'+NewLine+
'CROSS SMALL=Küçük Haç'+NewLine+
'AVG=Ortalama'+NewLine+
'FUNCTION=Fonksiyon'+NewLine+
'AUTO=Otomatik'+NewLine+
'ONE MILLISECOND=Bir milisaniye'+NewLine+
'ONE SECOND=Bir saniye'+NewLine+
'FIVE SECONDS=Beþ saniye'+NewLine+
'TEN SECONDS=On saniye'+NewLine+
'FIFTEEN SECONDS=Onbeþ saniye'+NewLine+
'THIRTY SECONDS=Otuz saniye'+NewLine+
'ONE MINUTE=Bir dakika'+NewLine+
'FIVE MINUTES=Beþ Dakika'+NewLine+
'TEN MINUTES=On Dakika'+NewLine+
'FIFTEEN MINUTES=Onbeþ Dakika'+NewLine+
'THIRTY MINUTES=Otuz Dakika'+NewLine+
'TWO HOURS=Ýki Saat'+NewLine+
'SIX HOURS=Altý Saat'+NewLine+
'TWELVE HOURS=Oniki Saat'+NewLine+
'ONE DAY=Bir gün'+NewLine+
'TWO DAYS=Ýki gün'+NewLine+
'THREE DAYS=Üç gün'+NewLine+
'ONE WEEK=Bir hafta'+NewLine+
'HALF MONTH=Yarým ay'+NewLine+
'ONE MONTH=Bir ay'+NewLine+
'TWO MONTHS=Ýki ay'+NewLine+
'THREE MONTHS=Üç ay'+NewLine+
'FOUR MONTHS=Dört ay'+NewLine+
'SIX MONTHS=Altý ay'+NewLine+
'IRREGULAR=Düzensiz'+NewLine+
'CLICKABLE=Týklanabilir'+NewLine+
'ROUND=Oval'+NewLine+
'FLAT=Yassý'+NewLine+
'PIE=Pasta'+NewLine+
'HORIZ. BAR=Yatay Çubuk'+NewLine+
'BUBBLE=Kabarcýk'+NewLine+
'SHAPE=Þekil'+NewLine+
'POINT=Nokta'+NewLine+
'FAST LINE=Hýzlý Çizgi'+NewLine+
'CANDLE=Mum'+NewLine+
'VOLUME=Hacim'+NewLine+
'HORIZ LINE=Yatay Çizgi'+NewLine+
'SURFACE=Yüzey'+NewLine+
'LEFT AXIS=Sol Eksen'+NewLine+
'RIGHT AXIS=Sað Eksen'+NewLine+
'TOP AXIS=Üst Eksen'+NewLine+
'BOTTOM AXIS=Alt Eksen'+NewLine+
'CHANGE SERIES TITLE=Seri Baþlýðýný Deðiþtir'+NewLine+
'DELETE %S ?=%s silinsin mi ?'+NewLine+
'DESIRED %S INCREMENT=Ýstenen %s artýþý'+NewLine+
'INCORRECT VALUE. REASON: %S=Geçersiz Deðer. Neden: %s'+NewLine+
'FILLSAMPLEVALUES NUMVALUES MUST BE > 0=FillSampleValues. Deðer sayýsý > 0 olmalý.'+NewLine+
'VISIT OUR WEB SITE !=Web sitemizi ziyaret edin !'+NewLine+
'SHOW PAGE NUMBER=Sayfa Numarasýný Göster'+NewLine+
'PAGE NUMBER=Sayfa No'+NewLine+
'PAGE %D OF %D=Sayfa %d / %d'+NewLine+
'TEECHART LANGUAGES=TeeChart Dilleri'+NewLine+
'CHOOSE A LANGUAGE=Bir dil seçiniz'+NewLine+
'SELECT ALL=Tümünü Seç'+NewLine+
'MOVE UP=Yukarý Taþý'+NewLine+
'MOVE DOWN=Aþaðý Taþý'+NewLine+
'DRAW ALL=Tümünü Çiz'+NewLine+
'TEXT FILE=Metin Dosya'+NewLine+
'IMAG. SYMBOL=Görüntü Sembolü'+NewLine+
'DRAG REPAINT=Sürükle yeniden boya'+NewLine+
'NO LIMIT DRAG=Sürüklemeyi sýnýrlama'+NewLine+

'BEVEL SIZE=Çerçeve genýþlýðý'+NewLine+
'DELETE ROW=Satir sýl'+NewLine+
'VOLUME SERIES=Ýþ.hacmý serýsý'+NewLine+
'SINGLE=Tek'+NewLine+
'REMOVE CUSTOM COLORS=Kýþýsel Renklerý kaldir'+NewLine+
'USE PALETTE MINIMUM=Palet mýnýmumunu kullan'+NewLine+
'AXIS MAXIMUM=Eksen mýnýnmumu'+NewLine+
'AXIS CENTER=Eksen merkezý'+NewLine+
'AXIS MINIMUM=Eksen mýnýmumu'+NewLine+
'DAILY (NONE)=Günlük (yok)'+NewLine+
'WEEKLY=Haftalik'+NewLine+
'MONTHLY=Aylik'+NewLine+
'BI-MONTHLY=2 Aylik'+NewLine+
'QUARTERLY=3 Aylik'+NewLine+
'YEARLY=Yillik'+NewLine+
'DATETIME PERIOD=Tarýh peryodu'+NewLine+
'CASE SENSITIVE=Büyük/küçük harf duyarli'+NewLine+
'DRAG STYLE=Sürükleme stýlý'+NewLine+
'SQUARED=Kare'+NewLine+
'GRID 3D SERIES=Izgara 3d serýsý'+NewLine+
'DARK BORDER=Koyu kenar'+NewLine+
'PIE SERIES=Elma serýsý'+NewLine+
'FOCUS=Odaklan'+NewLine+
'EXPLODE=Ayrik'+NewLine+
'FACTOR=Faktör'+NewLine+
'CHART FROM TEMPLATE (*.TEE FILE)=þablondan grafýk (*.tee dosyasi)'+NewLine+
'OPEN TEECHART TEMPLATE FILE FROM=Teechart þablonunu dosyadan aç'+NewLine+
'BINARY=ýkýlý'+NewLine+
'VOLUME OSCILLATOR=Volume Oscillator'+NewLine+
'PIE SLICES=Elma dýlýmlerý'+NewLine+
'ARROW WIDTH=Ok genýþlýðý'+NewLine+
'ARROW HEIGHT=Ok yükseklýðý'+NewLine+
'DEFAULT COLOR=Varsayilan Renk'+NewLine+
'PERIOD=PERÝYOT'+NewLine+
'UP=YUKARI'+NewLine+
'DOWN=AÞAÐI'+NewLine+
'SHADOW EDITOR=GÖLGE EDÝTÖRÜ'+NewLine+
'CALLOUT='+NewLine+
'TEXT ALIGNMENT=METÝN HÝZALAMA'+NewLine+
'DISTANCE=UZAKLIK'+NewLine+
'ARROW HEAD=OK BAÞLIÐI'+NewLine+
'POINTER=ÝÞARETÇÝ'+NewLine+
'AVAILABLE LANGUAGES=MEVCUT DÝLLER'+NewLine+
'CALCULATE USING=HESAPLAMAK ÝÇÝN KULLAN'+NewLine+
'EVERY NUMBER OF POINTS=HER NOKTA'+NewLine+
'EVERY RANGE=HER ARALIK'+NewLine+
'INCLUDE NULL VALUES=BOÞ DEÐERLER DAHÝL'+NewLine+
'DATE=TARÝH'+NewLine+
'ENTER DATE=TARÝH GÝRÝNÝZ'+NewLine+
'ENTER TIME=SAAT GÝRÝNÝZ'+NewLine+
'CYLINDER=SÝLÝNDÝR'+NewLine+
'SLANT CUBE=EÐÝK SÝLÝNDÝR'+NewLine+
'TICK LINES=TÝK ÇÝZGÝLERÝ'+NewLine+
'% BAR DEPTH=% ÇUBUK DERÝNLÝÐÝ'+NewLine+
'DEVIATION=SAPMA'+NewLine+
'UPPER=ÜST'+NewLine+
'LOWER=AÞAÐI'+NewLine+
'FILL 80%=DOLU 80%'+NewLine+
'FILL 60%=DOLU 60%'+NewLine+
'FILL 40%=DOLU 40%'+NewLine+
'FILL 20%=DOLU 20%'+NewLine+
'FILL 10%=DOLU 10%'+NewLine+
'ZIG ZAG=ZÝG ZAG'+NewLine+
'METAL=METAL'+NewLine+
'WOOD=TAHTA'+NewLine+
'STONE=TAÞ'+NewLine+
'CLOUDS=BULUT'+NewLine+
'GRASS=ÇÝM'+NewLine+
'FIRE=ATEÞ'+NewLine+
'SNOW=KAR'+NewLine+
'NOTHING=HÝÇ BÝRÞEY'+NewLine+
'LEFT TRIANGLE=SOL ÜÇGEN'+NewLine+
'RIGHT TRIANGLE=SAÐ ÜÇGEN'+NewLine+
'HIGH-LOW=DÜÞÜK-YÜKSEK'+NewLine+
'CONSTANT=SABÝT'+NewLine+
'VIEW SERIES NAMES=SERÝ ADLARI'+NewLine+
'SHOW LABELS=ETÝKETLERÝ GÖSTER'+NewLine+
'SHOW COLORS=RENKLERÝ GÖSTER'+NewLine+
'XYZ SERIES=XYZ SERÝLERÝ'+NewLine+
'SHOW X VALUES=X DEÐERLERÝNÝ GÖSTER'+NewLine+
'EDIT COLOR=RENK DÜZENLE'+NewLine+
'MAKE NULL POINT=BOÞ NOKTA YAP'+NewLine+
'APPEND ROW=OK EKLE'+NewLine+
'TEXT FONT=METÝN YAZI TÝPÝ'+NewLine+
'SMOOTH=DÜZGÜN'+NewLine+
'CHART THEME SELECTOR=GRAFÝK TEMA SEÇÝCÝSÝ'+NewLine+
'PREVIEW=ÖNÝZLEME'+NewLine+
'THEMES=TEMELAR'+NewLine+
'COLOR PALETTE=RENK PALETÝ'+NewLine+
'VIEW 3D=3D GÖRÜNÜM'+NewLine+
'SCALE=ÖLÇEK'+NewLine+
'MARGIN %=SINIR'+NewLine+
'ACCUMULATE=YIÐMAK'+NewLine+
'DRAW BEHIND AXES=EKSENLERÝN ARKASINDA ÇÝZ '+NewLine+
'X GRID EVERY=HER IZGARADA X'+NewLine+
'Z GRID EVERY=HER IZGARADA Z'+NewLine+
'DATE PERIOD=TARÝH PERÝYODU'+NewLine+
'TIME PERIOD=SAAT PERÝYODU'+NewLine+
'INTERPOLATE=ENTERPOLASYON'+NewLine+
'USE SERIES Z=Z SERÝSÝ KULLAN'+NewLine+
'START X=BAÞLANGIÇ X'+NewLine+
'STEP=ADIM'+NewLine+
'NUM. POINTS=NOKTA SAYISI'+NewLine+
'COLOR EACH LINE=HER ÇÝZGÝ RENKLÝ'+NewLine+
'SORT BY=SIRALI'+NewLine+
'CALCULATION=HESAPLAMA'+NewLine+
'GROUP=GRUP'+NewLine+
'WEIGHT=AÐIRLIK'+NewLine+
'EDIT LEGEND=AÇIKAYICIYI DÜZENLE'+NewLine+
'IGNORE NULLS=BOÞLARI ÝHMAL ET'+NewLine+
'NUMERIC FORMAT=SAYI FORMATI'+NewLine+
'DATE TIME=TARÝH SAAT'+NewLine+
'GEOGRAPHIC=ÇOÐRAFÝ'+NewLine+
'DECIMALS=ONDALIK'+NewLine+
'FIXED=SABÝT'+NewLine+
'THOUSANDS=BÝNLERCE'+NewLine+
'CURRENCY=PARA BÝRÝMÝ'+NewLine+
'VIEWS=GÖRÜNÜMLER'+NewLine+
'OFFSET=OFSET'+NewLine+
'ALTERNATE=DEÐÝÞKEN'+NewLine+
'ZOOM ON UP LEFT DRAG=YUKARI VE SOLA SÜRÜKLERKEN ZUMLA'+NewLine+
'LIGHT 0=IÞIK 0'+NewLine+
'LIGHT 1=IÞIK 1'+NewLine+
'LIGHT 2=IÞIK 2'+NewLine+
'FIXED POSITION=SABÝT POZÝSYON'+NewLine+
'DRAW STYLE=ÇÝZÝM STÝLÝ'+NewLine+
'POINTS=NOKTALAR'+NewLine+
'NO CHECK BOXES=ÝÞARET KUTULARI YOK'+NewLine+
'RADIO BUTTONS=SEÇENEK DÜÐMELERÝ'+NewLine+
'DEFAULT BORDER=VARSAYILAN SINIR'+NewLine+
'SEPARATION=AYRIM'+NewLine+
'ROUND BORDER=SINIRI YUVARLA'+NewLine+
'Z DATETIME=Z TARÝH/SAAT'+NewLine+
'SYMBOL=SEMBOL'+NewLine+
'NUMBER OF SAMPLE VALUES=ÖRNEK DEÐER SAYISI'+NewLine+
'AUTO HIDE=OTOMATÝK SAKLA'+NewLine+
'DIF. LIMIT=FARK SINIRI'+NewLine+
'RESIZE PIXELS TOLERANCE=PÝKSEL TOLARANSINI AYARLA'+NewLine+
'FULL REPAINT=TAMAMEN BOYA'+NewLine+
'END POINT=BÝTÝÞ NOKTASI'+NewLine+
'GALLERY=GALERÝ'+NewLine+
'INVERTED GRAY='+NewLine+
'RAINBOW=GÖKKUÞAÐI'+NewLine+
'BAND 1=ÞERÝT 1'+NewLine+
'BAND 2=ÞERÝT 2'+NewLine+
'TRANSPOSE NOW=ÞÝMDÝ TERS ÇEVÝR'+NewLine+
'TEECHART LIGHTING=GRAFÝK IÞIKLANDIRMASI'+NewLine+
'LINEAR=DOÐRUSAL'+NewLine+
'SPOTLIGHT=SPOTLÝGHT'+NewLine+
'PERIOD 1=PERÝYOT 1'+NewLine+
'PERIOD 2=PERÝYOT 2'+NewLine+
'PERIOD 3=PERÝYOT 3'+NewLine+
'HISTOGRAM=HÝSTOGRAM'+NewLine+
'EXP. LINE=ÜSSEL DOÐRU'+NewLine+
'MACD=MACD'+NewLine+
'SHAPE INDEX=ÞEKÝL ÝNDEKSÝ'+NewLine+
'CLOSED=KAPALI'+NewLine+
'WEIGHTED=AÐIRLIKLI'+NewLine+
'WEIGHTED BY INDEX=ÝNDEKS AÐIRLIKLI'+NewLine+
'DESIGN TIME OPTIONS=TASARIM SEÇENEKLERÝ'+NewLine+
'LANGUAGE=DÝL'+NewLine+
'CHART GALLERY=GRAFÝK GALERÝSÝ'+NewLine+
'MODE=MOD'+NewLine+
'CHART EDITOR=GRAFÝK EDÝTÖRÜ'+NewLine+
'REMEMBER SIZE=BÜYÜKLÜÐÜ ANIMSA'+NewLine+
'REMEMBER POSITION=YERÝ ANIMSA'+NewLine+
'TREE MODE=HÝYERARÞÝK MOD'+NewLine+
'RESET=RESET'+NewLine+
'NEW CHART=YENÝ GRAFÝK'+NewLine+
'DEFAULT THEME=VARSAYILAN TEMA'+NewLine+
'TEECHART DEFAULT=GRAFÝK VARSAYILANI'+NewLine+
'CLASSIC=KLASÝK'+NewLine+
'WINDOWS XP=WINDOWS XP'+NewLine+
'BLUES=MAVÝLER'+NewLine+
'MULTIPLE PIES=ÇOKLU DÝLÝMLER'+NewLine+
'3D GRADIENT=3D EÐÝM'+NewLine+
'DISABLE=PASÝFLEÞTÝR'+NewLine+
'COLOR EACH SLICE=HER DÝLÝM RENKLÝ'+NewLine+
'BASE LINE=TABAN'+NewLine+
'BOX SIZE=KUTU BÜYÜKLÜÐÜ'+NewLine+
'REVERSAL AMOUNT=TERS DÖNME DEÐERÝ'+NewLine+
'PERCENTAGE=YÜZDE'+NewLine+
'COMPLETE R.M.S.=TAMAMLANMIÞ R.M.S.'+NewLine+
'BUTTON=DÜÐME'+NewLine+
'ALL=HEPSÝ'+NewLine+
'INITIAL DELAY=BAÞLANGIÇ GECÝKMESÝ'+NewLine+
'THUMB=Thumb'+NewLine+
'AUTO-REPEAT=OTO-TEKRAR'+NewLine+
'BACK COLOR=ARKA RENK'+NewLine+
'HANDLES=Handles'+NewLine+
'ALLOW RESIZE CHART=GRAFÝK BOYUTLARINI DEÐÝÞTÝRMEYE ÝZÝN VER'+NewLine+
'LOOP=DÖNGÜ'+NewLine+
'START AT MIN. VALUE=MÝNÝMUM DEÐERDEN BAÞLA'+NewLine+
'EXECUTE !=ÇALIÞTIR !'+NewLine+
'ONE WAY=Tek yol'+NewLine+
'CIRCULAR=DAÝRESEL'+NewLine+
'DRAW BEHIND SERIES= SERÝLERÝN ARKASINDA ÇÝZ'+NewLine+
'WEB URL=Web Url'+NewLine+
'SELF STACK=ÖZ YIÐIN'+NewLine+
'CELL=HÜCRE'+NewLine+
'ROW=Satir'+NewLine+
'COLUMN=SÜTUN'+NewLine+
'SIDE LINES=YAN HATLAR'+NewLine+
'FAST BRUSH=HIZLI FIRÇALAMA'+NewLine+
'SVG OPTIONS=SVG SEÇENEKLERÝ'+NewLine+
'TEXT ANTI-ALIAS=METÝN ANTÝ-ALÝAS'+NewLine+
'THEME=Tema'+NewLine+
'EXPORT DIALOG=ÝHRAÇ ET DÝYALOG'+NewLine+
'TEXT QUOTES=METÝN AYRAÇLARI'+NewLine+
'POINT COLORS=NOKTA RENKLERÝ'+NewLine+
'OUTLINE GRADIENT=Sinir EÐÝMLERÝ'+NewLine+
'PERIMETER=Çevre'+NewLine+
'ROOT MEAN SQUARE=Root Mean Sq.'+NewLine+
'STD. SAPMA='+NewLine+
'TREND=Trend'+NewLine+
'ACE=Yildiz'+NewLine+
'BUSINESS=ÝÞ'+NewLine+
'CARIBE SUN=CARÝBE GÜNEÞÝ'+NewLine+
'CLEAR DAY=AÇIK HAVA'+NewLine+
'DESERT=ÇÖL'+NewLine+
'FARM=ÇÝFTLÝK'+NewLine+
'FUNKY=FunkÝ'+NewLine+
'GOLF=Golf'+NewLine+
'HOT=SIÇAK'+NewLine+
'NIGHT=GECE'+NewLine+
'PASTEL=Pastel'+NewLine+
'SEA=DENÝZ'+NewLine+
'SEA 2=DENÝZ 2'+NewLine+
'SUNSET=GÜn Batimi'+NewLine+
'TROPICAL=TropÝk'+NewLine+
'BALANCE=Denge'+NewLine+
'RADIAL OFFSET=Radyal Ofset'+NewLine+
'HORIZ=Yatay'+NewLine+
'VERT=DÝkey'+NewLine+
'RADIAL=Radyal'+NewLine+
'DIAGONAL UP=Çapraz YUKARI'+NewLine+
'DIAGONAL DOWN=Çapraz AÞAÐI'+NewLine+
'COVER=Kapak'+NewLine+
'HIDE TRIANGLES=ÜÇGENLERÝ GÝZLE'+NewLine+
'MIRRORED=YANSIMALI'+NewLine+
'VALUE SOURCE=DEÐER KAYNAÐI';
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


