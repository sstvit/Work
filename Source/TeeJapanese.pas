unit TeeJapanese;
{$I TeeDefs.inc}

//Codepage=932#

interface

uses
  Classes,
  {$IFDEF FMX}
  FMXTee.ProConstants
  {$ELSE}
  TeeProCo
  {$ENDIF};

Var TeeJapaneseLanguage:TLanguageStrings=nil;

Procedure TeeSetJapanese;
Procedure TeeCreateJapanese;
Procedure TeeCreateJapanese2;

implementation

uses
  SysUtils,
  {$IFDEF FMX}
  FMXTee.Constants, FMXTee.Languages.Translate
  {$ELSE}
  TeeConst, TeeTranslate
  {$ENDIF};

Procedure TeeJapaneseConstants;
begin
  { TeeConst }
  TeeMsg_Copyright          :='(C) 1995-2021 by Steema Software';
  TeeMsg_LegendFirstValue   :='ЌЕЏ‰‚М–}—б‚М’l‚Н0‚ж‚и‘е‚«‚­‚И‚Ї‚к‚О‚И‚и‚Ь‚№‚сЃB';
  TeeMsg_LegendColorWidth   :='–}—б‚МђF‚М•ќ‚Н0%‚ж‚и‘е‚«‚­‚И‚Ї‚к‚О‚И‚и‚Ь‚№‚сЃB';
  TeeMsg_SeriesSetDataSource:='—LЊш‚ИѓfЃ[ѓ^ѓ\Ѓ[ѓX‚МParentChart‚Є‚ ‚и‚Ь‚№‚сЃB';
  TeeMsg_SeriesInvDataSource:='–іЊш‚ИѓfЃ[ѓ^ѓ\Ѓ[ѓX: %s';
  TeeMsg_AxisLogDateTime    :='“ъ•tЋћЉФЋІ‚р‘Ођ”ЋІ‚Й‚·‚й‚±‚Ж‚Н‚Е‚«‚Ь‚№‚сЃB';
  TeeMsg_AxisLogNotPositive :='‘Ођ”ЋІ‚МЌЕЏ¬’l‚ЖЌЕ‘е’l‚Н0€ИЏг‚Е‚И‚Ї‚к‚О‚И‚и‚Ь‚№‚сЃB';
  TeeMsg_AxisLabelSep       :='ЋІѓ‰ѓxѓ‹ЉФ‚М‹——Ј‚МЉ„Ќ‡(%)‚Н0‚ж‚и‘е‚«‚­‚И‚Ї‚к‚О‚И‚и‚Ь‚№‚сЃB';
  TeeMsg_AxisIncrementNeg   :='ЋІ‚М‘ќ‰Б—К‚Н0€ИЏг‚Е‚И‚Ї‚к‚О‚И‚и‚Ь‚№‚сЃB';
  TeeMsg_AxisMinMax         :='ЋІ‚МЌЕЏ¬’l‚НЌЕ‘е’l€И‰є‚Е‚И‚Ї‚к‚О‚И‚и‚Ь‚№‚сЃB';
  TeeMsg_AxisMaxMin         :='ЋІ‚МЌЕ‘е’l‚НЌЕЏ¬’l€ИЏг‚Е‚И‚Ї‚к‚О‚И‚и‚Ь‚№‚сЃB';
  TeeMsg_AxisLogBase        :='‘Ођ”ЋІ‚МЉођ”‚Н2€ИЏг‚Й‚µ‚Д‚­‚ѕ‚і‚ўЃB';
  TeeMsg_MaxPointsPerPage   :='1ѓyЃ[ѓW‚ ‚Ѕ‚и‚МЌЕ‘еѓ|ѓCѓ“ѓgђ”‚Н0‚ж‚и‘е‚«‚­‚µ‚Д‚­‚ѕ‚і‚ўЃB';
  TeeMsg_CircularSeries     :='‰~Њn—с‚М€Л‘¶‚Н‹–‚і‚к‚Ь‚№‚сЃB';

  TeeMsg_DefaultPercentOf   :='%s of %s';
  TeeMsg_DefaultPercentOf2  :='%s'+NewLine+'of %s';
  TeeMsg_DefPercentFormat   :='##0.## %';
  TeeMsg_DefValueFormat     :='#,##0.###';
  TeeMsg_DefLogValueFormat  :='#.0 "x10" E+0';

  TeeMsg_AxisTitle          :='ЋІ‚Мѓ^ѓCѓgѓ‹';
  TeeMsg_AxisLabels         :='ЋІ‚Мѓ‰ѓxѓ‹';
  TeeMsg_RefreshInterval    :='ЌXђVЉФЉu‚Н0‚©‚з60‚МЉФ‚Е‚И‚Ї‚к‚О‚И‚и‚Ь‚№‚сЃB';
  TeeMsg_SeriesParentNoSelf :='Њn—с‚МParentChart‚НЃuSelfЃv‚Е‚Н‚ ‚и‚Ь‚№‚сЃI';
  TeeMsg_GalleryLine        :='ѓЉѓ{ѓ“';
  TeeMsg_GalleryPoint       :='ЋU•zђ}';
  TeeMsg_GalleryArea        :='–К';
  TeeMsg_GalleryBar         :='Џc–_';
  TeeMsg_GalleryHorizBar    :='‰Ў–_';
  TeeMsg_GalleryPie         :='‰~';
  TeeMsg_GalleryCircled     :='‰~';
  TeeMsg_GalleryFastLine    :='ђЬ‚кђь';
  TeeMsg_GalleryHorizLine   :='‰ЎѓЉѓ{ѓ“';

  TeeMsg_PieSample1         :='Cars';
  TeeMsg_PieSample2         :='Phones';
  TeeMsg_PieSample3         :='Tables';
  TeeMsg_PieSample4         :='Monitors';
  TeeMsg_PieSample5         :='Lamps';
  TeeMsg_PieSample6         :='Keyboards';
  TeeMsg_PieSample7         :='Bikes';
  TeeMsg_PieSample8         :='Chairs';

  TeeMsg_GalleryLogoFont    :='‚l‚r ‚oѓSѓVѓbѓN';
  TeeMsg_Editing            :='%s ‚М•ТЏW';

  TeeMsg_GalleryStandard    :='•WЏЂ';
  TeeMsg_GalleryExtended    :='Љg’Ј';
  TeeMsg_GalleryFunctions   :='ЉЦђ”';

  TeeMsg_EditChart          :='ѓ`ѓѓЃ[ѓg‚М•ТЏW(&D)...';
  TeeMsg_PrintPreview       :='€уЌьѓvѓЊѓrѓ…Ѓ[(&P)...';
  TeeMsg_ExportChart        :='ѓ`ѓѓЃ[ѓg‚МѓGѓNѓXѓ|Ѓ[ѓg(&X)...';
  TeeMsg_CustomAxes         :='ѓJѓXѓ^ѓЂЋІ...';

  TeeMsg_InvalidEditorClass :='%s: –іЊш‚ИѓGѓfѓBѓ^ѓNѓ‰ѓX: %s';
  TeeMsg_MissingEditorClass :='%s: ѓGѓfѓBѓ^ѓ_ѓCѓAѓЌѓO‚Є‚ ‚и‚Ь‚№‚сЃB';

  TeeMsg_GalleryArrow       :='–о€у';

  TeeMsg_ExpFinish          :='Љ®—№(&F)';
  TeeMsg_ExpNext            :='Ћџ‚Ц(&N) >';

  TeeMsg_GalleryGantt       :='ѓKѓ“ѓg';

  TeeMsg_GanttSample1       :='Design';
  TeeMsg_GanttSample2       :='Prototyping';
  TeeMsg_GanttSample3       :='Development';
  TeeMsg_GanttSample4       :='Sales';
  TeeMsg_GanttSample5       :='Marketing';
  TeeMsg_GanttSample6       :='Testing';
  TeeMsg_GanttSample7       :='Manufac.';
  TeeMsg_GanttSample8       :='Debugging';
  TeeMsg_GanttSample9       :='New Version';
  TeeMsg_GanttSample10      :='Banking';

  TeeMsg_ChangeSeriesTitle  :='Њn—с‚Мѓ^ѓCѓgѓ‹‚р•ПЌX‚·‚й';
  TeeMsg_NewSeriesTitle     :='Њn—с‚МђV‚µ‚ўѓ^ѓCѓgѓ‹:';
  TeeMsg_DateTime           :='“ъ•t‚ЖЋћЉФ';
  TeeMsg_TopAxis            :='ЏгЋІ';
  TeeMsg_BottomAxis         :='‰єЋІ';
  TeeMsg_LeftAxis           :='Ќ¶ЋІ';
  TeeMsg_RightAxis          :='‰EЋІ';

  TeeMsg_SureToDelete       :='%s ‚рЌнЏњ‚µ‚Ь‚·‚©ЃH';
  TeeMsg_DateTimeFormat     :='“ъ•tЋћЉФЏ‘Ћ®(&M):';
  TeeMsg_Default            :='ѓfѓtѓHѓ‹ѓg';
  TeeMsg_ValuesFormat       :='’l‚МЏ‘Ћ®(&M):';
  TeeMsg_Maximum            :='ЌЕ‘е';
  TeeMsg_Minimum            :='ЌЕЏ¬';
  TeeMsg_DesiredIncrement   :='—v–]‘ќ‰Б—К %s';

  TeeMsg_IncorrectMaxMinValue:='ђі‚µ‚­‚И‚ў’l‚М—ќ—R: %s';
  TeeMsg_EnterDateTime      :='“ь—Н [“ъђ”] '+TeeMsg_HHNNSS;

  TeeMsg_SureToApply        :='•ПЌX‚р“K—p‚µ‚Ь‚·‚©ЃH';
  TeeMsg_SelectedSeries     :='(‘I‘р‚і‚к‚ЅЊn—с)';
  TeeMsg_RefreshData        :='ѓfЃ[ѓ^‚МЌXђV(&R)';

  TeeMsg_DefaultFontSize    :='9';
  TeeMsg_DefaultEditorSize  :='439';
  TeeMsg_DefaultEditorHeight:='439';

  TeeMsg_FunctionAdd        :='a';
  TeeMsg_FunctionSubtract   :='Ќ·•Є';
  TeeMsg_FunctionMultiply   :='ђП';
  TeeMsg_FunctionDivide     :='Џ¤';
  TeeMsg_FunctionHigh       :='ЌЕ‘е';
  TeeMsg_FunctionLow        :='ЌЕЏ¬';
  TeeMsg_FunctionAverage    :='•Ѕ‹П’l';

  TeeMsg_GalleryShape       :='ѓVѓFЃ[ѓv';
  TeeMsg_GalleryBubble      :='–A';
  TeeMsg_FunctionNone       :='ѓRѓsЃ[';

  TeeMsg_None               :='(‚И‚µ)';

  TeeMsg_PrivateDeclarations:='{ Private declarations }';
  TeeMsg_PublicDeclarations :='{ Public declarations }';

  TeeMsg_DefaultFontName    :='‚l‚r ‚oѓSѓVѓbѓN';

  TeeMsg_CheckPointerSize   :='ѓ|ѓCѓ“ѓ^‚МѓTѓCѓY‚Н0‚ж‚и‘е‚«‚­‚µ‚Д‚­‚ѕ‚і‚ўЃB';
  TeeMsg_About              :='ѓoЃ[ѓWѓ‡ѓ“Џо•с(&A)...';

  tcAdditional              :='Additional';
  tcDControls               :='Data Controls';
  tcQReport                 :='QReport';

  TeeMsg_DataSet            :='ѓfЃ[ѓ^ѓZѓbѓg';
  TeeMsg_AskDataSet         :='ГЮ°АѕЇД(&D):';

  TeeMsg_SingleRecord       :='’P€кѓЊѓRЃ[ѓh';
  TeeMsg_AskDataSource      :='ГЮ°Аї°Ѕ(&D):';

  TeeMsg_Summary            :='ѓTѓ}ѓЉЃ[';

  TeeMsg_FunctionPeriod     :='ЉЦђ”‚МѓsѓЉѓIѓh‚Н0€ИЏг‚Й‚µ‚Д‚­‚ѕ‚і‚ўЃB';

  TeeMsg_TeeChartWizard     :='TeeChart ѓEѓBѓUЃ[ѓh';
  TeeMsg_WizardTab          :='‹Ж–±';

  TeeMsg_ClearImage         :='ѓNѓЉѓA(&R)';
  TeeMsg_BrowseImage        :='ЋQЏЖ(&R)...';

  TeeMsg_WizardSureToClose  :='TeeChart ѓEѓBѓUЃ[ѓh‚рЏI—№‚µ‚Д‚а‚ж‚л‚µ‚ў‚Е‚·‚©ЃH';
  TeeMsg_FieldNotFound      :='ѓtѓBЃ[ѓ‹ѓh %s ‚Є‘¶ЌЭ‚µ‚Ь‚№‚сЃB';

  TeeMsg_DepthAxis          :='‰њЋІ(‰E)';
  TeeMsg_PieOther           :='‚»‚М‘ј';
  TeeMsg_ShapeGallery1      :='abc';
  TeeMsg_ShapeGallery2      :='123';
  TeeMsg_ValuesX            :='X';
  TeeMsg_ValuesY            :='Y';
  TeeMsg_ValuesPie          :='‰~';
  TeeMsg_ValuesBar          :='–_';
  TeeMsg_ValuesAngle        :='Љp“x';
  TeeMsg_ValuesGanttStart   :='ЉJЋn';
  TeeMsg_ValuesGanttEnd     :='ЌЕЊг';
  TeeMsg_ValuesGanttNextTask:='Ћџ‚МАЅё';
  TeeMsg_ValuesBubbleRadius :='”јЊa';
  TeeMsg_ValuesArrowEndX    :='EndX';
  TeeMsg_ValuesArrowEndY    :='EndY';
  TeeMsg_Legend             :='–}—б';
  TeeMsg_Title              :='ѓ^ѓCѓgѓ‹';
  TeeMsg_Foot               :='ѓtѓbѓ^Ѓ[';
  TeeMsg_Period             :='ѓsѓЉѓIѓh‚М”Н€Н';
  TeeMsg_PeriodRange        :='ѓsѓЉѓIѓh‚М”Н€Н';
  TeeMsg_CalcPeriod         :='‘S‚Д‚М %s ‚рЊvЋZ:';
  TeeMsg_SmallDotsPen       :='Џ¬‚і‚И“_';

  TeeMsg_InvalidTeeFile     :='*.'+TeeMsg_TeeExtension+' ѓtѓ@ѓCѓ‹‚Мѓ`ѓѓЃ[ѓg‚Н–іЊш‚Е‚·ЃB';
  TeeMsg_WrongTeeFileFormat :='*.'+TeeMsg_TeeExtension+' ѓtѓ@ѓCѓ‹‚МЊ`Ћ®‚ЄЉФ€б‚Б‚Д‚ў‚Ь‚·ЃB';
  TeeMsg_EmptyTeeFile       :='*.'+TeeMsg_TeeExtension+' ѓtѓ@ѓCѓ‹‚Є‹у‚Е‚·ЃB';

  TeeMsg_ChartAxesCategoryName   := 'ѓ`ѓѓЃ[ѓg‚МЋІ';
  TeeMsg_ChartAxesCategoryDesc   := 'ѓ`ѓѓЃ[ѓg‚МЋІ‚МѓvѓЌѓpѓeѓB‚ЖѓCѓxѓ“ѓg';
  TeeMsg_ChartWallsCategoryName  := 'ѓ`ѓѓЃ[ѓg‚М•З';
  TeeMsg_ChartWallsCategoryDesc  := 'ѓ`ѓѓЃ[ѓg‚М•З‚МѓvѓЌѓpѓeѓB‚ЖѓCѓxѓ“ѓg';
  TeeMsg_ChartTitlesCategoryName := 'ѓ`ѓѓЃ[ѓg‚Мѓ^ѓCѓgѓ‹';
  TeeMsg_ChartTitlesCategoryDesc := 'ѓ`ѓѓЃ[ѓg‚Мѓ^ѓCѓgѓ‹‚МѓvѓЌѓpѓeѓB‚ЖѓCѓxѓ“ѓg';
  TeeMsg_Chart3DCategoryName     := 'ѓ`ѓѓЃ[ѓg‚М3D';
  TeeMsg_Chart3DCategoryDesc     := 'ѓ`ѓѓЃ[ѓg‚М3D‚МѓvѓЌѓpѓeѓB‚ЖѓCѓxѓ“ѓg';

  TeeMsg_CustomAxesEditor       := 'ѓJѓXѓ^ѓЂ';
  TeeMsg_Series                 := 'Њn—с';
  TeeMsg_SeriesList             := 'Њn—с...';

  TeeMsg_PageOfPages            := 'ѓyЃ[ѓW %d / %d';
  TeeMsg_FileSize               := '%d ѓoѓCѓg';

  TeeMsg_First  := 'ђж“Є';
  TeeMsg_Prior  := '‘O‚Ц';
  TeeMsg_Next   := 'Ћџ‚Ц';
  TeeMsg_Last   := '––”ц';
  TeeMsg_Insert := '‘}“ь';
  TeeMsg_Delete := 'ЌнЏњ';
  TeeMsg_Edit   := '•ТЏW';
  TeeMsg_Post   := '“o^';
  TeeMsg_Cancel := 'ѓLѓѓѓ“ѓZѓ‹';

  TeeMsg_All    := '(‘S‚Д)';
  TeeMsg_Index  := 'ѓCѓ“ѓfѓbѓNѓX';
  TeeMsg_Text   := 'ѓeѓLѓXѓg';

  TeeMsg_AsBMP        :='ѓrѓbѓgѓ}ѓbѓv(&B)';
  TeeMsg_BMPFilter    :='ѓrѓbѓgѓ}ѓbѓv (*.bmp)|*.bmp';
  TeeMsg_AsEMF        :='ѓЃѓ^ѓtѓ@ѓCѓ‹(&M)';
  TeeMsg_EMFFilter    :='Љg’ЈѓЃѓ^ѓtѓ@ѓCѓ‹ (*.emf)|*.emf|ѓЃѓ^ѓtѓ@ѓCѓ‹ (*.wmf)|*.wmf';
  TeeMsg_ExportPanelNotSet := 'ѓpѓlѓ‹‚МѓvѓЌѓpѓeѓB‚ЄѓGѓNѓXѓ|Ѓ[ѓgЊ`Ћ®‚ЙђЭ’и‚і‚к‚Д‚ў‚Ь‚№‚сЃB';

  TeeMsg_Normal    := '•WЏЂ';
  TeeMsg_NoBorder  := 'g‚И‚µ';
  TeeMsg_Dotted    := '“_ђь';
  TeeMsg_Colors    := 'ђF•Є‚Ї';
  TeeMsg_Filled    := '“h‚и‚В‚Ф‚µ';
  TeeMsg_Marks     := 'ѓ}Ѓ[ѓJ•t';
  TeeMsg_Stairs    := 'ЉK’i';
  TeeMsg_Points    := 'ѓ|ѓCѓ“ѓg';
  TeeMsg_Height    := '3DЌ‚‚і';
  TeeMsg_Hollow    := '’†”І‚«';
  TeeMsg_Point2D   := '2Dѓ|ѓCѓ“ѓg';
  TeeMsg_Triangle  := 'ЋOЉpЊ`';
  TeeMsg_Star      := 'ђЇ';
  TeeMsg_Circle    := '‰~';
  TeeMsg_DownTri   := '“|—§ЋOЉpЊ`';
  TeeMsg_Cross     := 'ЊрЌ·ђь';
  TeeMsg_Diamond   := '•HЊ`';
  TeeMsg_NoLines   := 'ђь‚И‚µ';
  TeeMsg_Stack     := 'ђП‚ЭЏd‚Л';
  TeeMsg_Stack100  := '•S•Є—¦';
  TeeMsg_Pyramid   := 'ЋlЉpђЌ';
  TeeMsg_Ellipse   := '‘И‰~';
  TeeMsg_InvPyramid:= '“|—§ЋlЉpђЌ';
  TeeMsg_Sides     := '•№’u';
  TeeMsg_SideAll   := '•А—с(Њn—с–€)';
  TeeMsg_Patterns  := 'ѓpѓ^Ѓ[ѓ“';
  TeeMsg_Exploded  := 'ЌЕ‘е•ЄЉ„';
  TeeMsg_Shadow    := '‰e';
  TeeMsg_SemiPie   := '”ј‰~';
  TeeMsg_Rectangle := '‹йЊ`';
  TeeMsg_VertLine  := 'ђ‚’јђь';
  TeeMsg_HorizLine := 'ђ…•Ѕђь';
  TeeMsg_Line      := '’јђь';
  TeeMsg_Cube      := '—§•ы‘М';
  TeeMsg_DiagCross := 'ЋО‚ЯЊрЌ·ђь';

  TeeMsg_CanNotFindTempPath    := 'ѓeѓ“ѓ|ѓ‰ѓЉѓtѓHѓ‹ѓ_‚ЄЊ©‚В‚©‚и‚Ь‚№‚с';
  TeeMsg_CanNotCreateTempChart := 'ѓeѓ“ѓ|ѓ‰ѓЉѓtѓ@ѓCѓ‹‚ЄЌмђ¬‚Е‚«‚Ь‚№‚с';
  TeeMsg_CanNotEmailChart      := 'ѓ`ѓѓЃ[ѓg‚рѓЃЃ[ѓ‹‚Е‘—ђM‚Е‚«‚Ь‚№‚сЃB Mapi ѓGѓ‰Ѓ[: %d';

  TeeMsg_SeriesDelete := 'Њn—с‚МЌнЏњ: ValueIndex %d ‚Є”Н€НЉO (0 Ѓ` %d).';

  TeeMsg_AskLanguage  :='ЊѕЊк(&L)...';
  TeeMsg_TextFile     := 'Textѓtѓ@ѓCѓ‹';

  TeeMsg_Gradient := 'ёЮЧГЮ°ј®Э';
  TeeMsg_WantToSave   :='%s ‚р•Ы‘¶‚µ‚Ь‚·‚©ЃH';
  TeeMsg_NativeFilter :='TeeChartѓtѓ@ѓCѓ‹';

  TeeMsg_Property     :='ѓvѓЌѓpѓeѓB';
  TeeMsg_Value        :='’l';
  TeeMsg_Yes          :='‚Н‚ў';
  TeeMsg_No           :='‚ў‚ў‚¦';
  TeeMsg_Image        :='(ІТ°јЮ)';

  { TeeProCo }
  TeeMsg_GalleryPolar       :='‹Й';
  TeeMsg_GalleryCandle      :='ѓLѓѓѓ“ѓhѓ‹';
  TeeMsg_GalleryVolume      :='ѓ{ѓЉѓ…Ѓ[ѓЂ';
  TeeMsg_GallerySurface     :='ѓTЃ[ѓtѓFѓX';
  TeeMsg_GalleryContour     :='“™Ќ‚ђь';
  TeeMsg_GalleryBezier      :='ѓxѓWѓF';
  TeeMsg_GalleryPoint3D     :='3D ЋU•z';
  TeeMsg_GalleryRadar       :='ѓЊЃ[ѓ_Ѓ[';
  TeeMsg_GalleryDonut       :='ѓhЃ[ѓiѓc';
  TeeMsg_GalleryCursor      :='ѓJЃ[ѓ\ѓ‹';
  TeeMsg_GalleryBar3D       :='3D ѓoЃ[';
  TeeMsg_GalleryBigCandle   :='ЛЮЇёЮ·¬ЭДЮЩ';
  TeeMsg_GalleryLinePoint   :='ЧІЭОЯІЭД';
  TeeMsg_GalleryHistogram   :='ѓqѓXѓgѓOѓ‰ѓЂ';
  TeeMsg_GalleryViolin      :='ѓoѓCѓIѓЉѓ“';
  TeeMsg_GalleryHorizViolin :='‰ЎѓoѓCѓIѓЉѓ“';
  TeeMsg_GalleryBeeswarm    :='ѓrЃ[ѓXѓEѓHЃ[ѓЂ';
  TeeMsg_GalleryHorizBeeswarm :='‰ЎЛЮ°Ѕі«°С';
  TeeMsg_GalleryWaterFall   :='і«°А°М«°Щ';
  TeeMsg_GalleryWindRose    :='•—Њьђ}';
  TeeMsg_GalleryClock       :='ЋћЊv';
  TeeMsg_GalleryColorGrid   :='¶Ч°ёЮШЇДЮ';
  TeeMsg_GalleryBoxPlot     :='ЏcОЮЇёЅМЯЫЇД';
  TeeMsg_GalleryHorizBoxPlot:='‰ЎОЮЇёЅМЯЫЇД';
  TeeMsg_GalleryBarJoin     :='ѓoЃ[ ѓWѓ‡ѓCѓ“';
  TeeMsg_GallerySmith       :='ѓXѓ~ѓX';
  TeeMsg_GalleryPyramid     :='ѓsѓ‰ѓ~ѓbѓh';
  TeeMsg_GalleryMap         :='ѓ}ѓbѓv';

  TeeMsg_GalleryVolumePipe  :='ОЮШ­°СКЯІМЯ';

  TeeMsg_PolyDegreeRange     :='‘ЅЌЂЋ®‚МЋџђ”‚Н 1 ‚©‚з 20 ‚МЉФ‚Й‚µ‚Д‚­‚ѕ‚і‚ўЃB';
  TeeMsg_AnswerVectorIndex   :='AnswerVectorѓvѓЌѓpѓeѓB‚МѓCѓ“ѓfѓbѓNѓX’l‚Н 1 ‚©‚з %d ‚МЉФ‚Й‚µ‚Д‚­‚ѕ‚і‚ўЃB';
  TeeMsg_FittingError        :='•вЉФ‚рЏ€—ќ‚Е‚«‚Ь‚№‚сЃB';
  TeeMsg_PeriodRange         :='ѓsѓЉѓIѓh‚Н0€ИЏг‚ЙђЭ’и‚µ‚Д‚­‚ѕ‚і‚ўЃB';
  TeeMsg_ExpAverageWeight    :='Ћwђ”•Ѕ‹П‚МЏd‚Э‚Н0‚©1‚ЙђЭ’и‚µ‚Д‚­‚ѕ‚і‚ўЃB';
  TeeMsg_GalleryErrorBar     :='ѓGѓ‰Ѓ[ѓoЃ[';
  TeeMsg_GalleryError        :='ѓGѓ‰Ѓ[';
  TeeMsg_GalleryHighLow      :='High-Low';
  TeeMsg_FunctionMomentum    :='ѓ‚ѓЃѓ“ѓ^ѓЂ';
  TeeMsg_FunctionMomentumDiv :='•П‰»—¦';
  TeeMsg_FunctionExpAverage  :='Ћwђ”•Ѕ‹П';
  TeeMsg_FunctionMovingAverage:='€Ъ“®•Ѕ‹П';
  TeeMsg_FunctionExpMovAve   :='Ћwђ”€Ъ“®•Ѕ‹П';
  TeeMsg_FunctionRSI         :='R.S.I.';
  TeeMsg_FunctionCurveFitting:='ѓJЃ[ѓuѓtѓBѓbѓeѓBѓ“ѓO';
  TeeMsg_FunctionLagrange    :='ѓ‰ѓOѓ‰ѓ“ѓWѓ…';
  TeeMsg_FunctionTrend       :='ѓgѓЊѓ“ѓh';
  TeeMsg_FunctionExpTrend    :='Ћwђ”ѓgѓЊѓ“ѓh';
  TeeMsg_FunctionLogTrend    :='‘Ођ”ѓgѓЊѓ“ѓh';
  TeeMsg_FunctionCumulative  :='—ЭђП';
  TeeMsg_FunctionStdDeviation:='•WЏЂ•ОЌ·';
  TeeMsg_FunctionBollinger   :='ѓ{ѓЉѓ“ѓWѓѓЃ[';
  TeeMsg_FunctionRMS         :='“сЏж•Ѕ‹П•Ѕ•ыЌЄ';
  TeeMsg_FunctionMACD        :='MACD';
  TeeMsg_FunctionStochastic  :='ѓXѓgѓLѓѓѓXѓeѓBѓNѓX';
  TeeMsg_FunctionADX         :='ADX';

  TeeMsg_FunctionCount       :='COUNT';
  TeeMsg_LoadChart           :='TeeChart‚рЉJ‚­...';
  TeeMsg_SaveChart           :='TeeChart‚р•Ы‘¶...';
  TeeMsg_TeeFiles            :='TeeChart Pro ѓtѓ@ѓCѓ‹';

  TeeMsg_GallerySamples      :='‚»‚М‘ј';
  TeeMsg_GalleryStats        :='“ќЊv';
  TeeMsg_GalleryMath         :='ђ”Љw';

  TeeMsg_CannotFindEditor    :='Њn—с‚р•ТЏW‚·‚йѓtѓHЃ[ѓЂ %s ‚ЄЊ©‚В‚©‚и‚Ь‚№‚сЃB';

  TeeMsg_CannotLoadChartFromURL:='ѓGѓ‰Ѓ[ѓRЃ[ѓh: %d URL: %s ‚©‚зѓ`ѓѓЃ[ѓg‚рѓ_ѓEѓ“ѓЌЃ[ѓh‚µ‚Д‚ў‚Ь‚·ЃB';
  TeeMsg_CannotLoadSeriesDataFromURL:='ѓGѓ‰Ѓ[ѓRЃ[ѓh: %d URL: %s ‚©‚зЊn—с‚МѓfЃ[ѓ^‚рѓ_ѓEѓ“ѓЌЃ[ѓh‚µ‚Д‚ў‚Ь‚·ЃB';

  TeeMsg_Test                :='ѓeѓXѓg...';

  TeeMsg_ValuesDate          :='“ъ•t';
  TeeMsg_ValuesOpen          :='Ћn’l';
  TeeMsg_ValuesHigh          :='Ќ‚’l';
  TeeMsg_ValuesLow           :='€А’l';
  TeeMsg_ValuesClose         :='ЏI’l';
  TeeMsg_ValuesOffset        :='µМѕЇД';
  TeeMsg_ValuesStdError      :='•WЏЂґЧ°';

  TeeMsg_Grid3D              :='3DѓOѓЉѓbѓh';

  TeeMsg_LowBezierPoints     :='ѓxѓWѓF‚Мѓ|ѓCѓ“ѓgђ”‚Н1‚ж‚и‘е‚«‚И’l‚рђЭ’и‚µ‚Д‚­‚ѕ‚і‚ўЃB';

  { TeeCommander component... }

  TeeCommanMsg_Normal   := '•WЏЂ';
  TeeCommanMsg_Edit     := '•ТЏW';
  TeeCommanMsg_Print    := '€уЌь';
  TeeCommanMsg_Copy     := 'ѓRѓsЃ[';
  TeeCommanMsg_Save     := '•Ы‘¶';
  TeeCommanMsg_3D       := '3D';

  TeeCommanMsg_Rotating := '‰с“]: %dЃ‹ ‹ВЉp: %dЃ‹';
  TeeCommanMsg_Rotate   := '‰с“]';

  TeeCommanMsg_Moving   := 'ђ…•ЅѓIѓtѓZѓbѓg: %d ђ‚’јѓIѓtѓZѓbѓg: %d';
  TeeCommanMsg_Move     := '€Ъ“®';

  TeeCommanMsg_Zooming  := 'ѓYЃ[ѓЂ: %d %%';
  TeeCommanMsg_Zoom     := 'ѓYЃ[ѓЂ';

  TeeCommanMsg_Depthing := '3D: %d %%';
  TeeCommanMsg_Depth    := 'ђ[‚і';

  TeeCommanMsg_Chart    :='ѓ`ѓѓЃ[ѓg';
  TeeCommanMsg_Panel    :='ѓpѓlѓ‹';

  TeeCommanMsg_RotateLabel:='%s ‚рѓhѓ‰ѓbѓO‚·‚й‚Ж‰с“]';
  TeeCommanMsg_MoveLabel  :='%s ‚рѓhѓ‰ѓbѓO‚·‚й‚Ж€Ъ“®';
  TeeCommanMsg_ZoomLabel  :='%s ‚рѓhѓ‰ѓbѓO‚·‚й‚ЖѓYЃ[ѓЂ';
  TeeCommanMsg_DepthLabel :='%s ‚рѓhѓ‰ѓbѓO‚·‚й‚Ж3D‚рѓЉѓTѓCѓY';

  TeeCommanMsg_NormalLabel:='ЅЮ°С(ПіЅЌ¶ОЮАЭДЮЧЇёЮ) ЅёЫ°Щ(ПіЅ‰EОЮАЭДЮЧЇёЮ)';
  TeeCommanMsg_NormalPieLabel:='‰~‚М€к‚В‚М‹ж•Є‚рѓhѓ‰ѓbѓO‚·‚й‚Ж•ЄЉ„';

  TeeCommanMsg_PieExploding := '‹ж•Є: %d •ЄЉ„: %d %%';

  TeeMsg_TriSurfaceLess:='ѓ|ѓCѓ“ѓg‚Мђ”‚Н4€ИЏг‚Й‚µ‚Д‚­‚ѕ‚і‚ўЃB';
  TeeMsg_TriSurfaceAllColinear:='“Ї€к’јђьЏг‚Й‚ ‚йѓfЃ[ѓ^ѓ|ѓCѓ“ѓg‚М‘S‚Д';
  TeeMsg_TriSurfaceSimilar:='—ЮЋ—‚µ‚Ѕѓ|ѓCѓ“ѓg‚НЋАЌs‚Е‚«‚Ь‚№‚сЃB';
  TeeMsg_GalleryTriSurface:='»°МЄЅ(ЋOЉp)';

  TeeMsg_AllSeries := '‘S‚Д‚МЊn—с';
  TeeMsg_Edit      := '•ТЏW';

  TeeMsg_GalleryFinancial    :='‹а—Z';

  TeeMsg_CursorTool    := 'ѓJЃ[ѓ\ѓ‹';
  TeeMsg_DragMarksTool := 'ѓhѓ‰ѓbѓOѓ}Ѓ[ѓJ';
  TeeMsg_AxisArrowTool := 'ЋІ–о€у';
  TeeMsg_DrawLineTool  := 'ѓhѓЌЃ[ѓ‰ѓCѓ“';
  TeeMsg_NearestTool   := '‹Я–T“_';
  TeeMsg_ColorBandTool := 'ѓJѓ‰Ѓ[ѓoѓ“ѓh';
  TeeMsg_ColorLineTool := 'ѓJѓ‰Ѓ[ѓ‰ѓCѓ“';
  TeeMsg_RotateTool    := '‰с“]';
  TeeMsg_ImageTool     := 'ѓCѓЃЃ[ѓW';
  TeeMsg_MarksTipTool  := 'ѓ}Ѓ[ѓJѓ`ѓbѓv';
  Teemsg_AnnotationTool:= 'ѓAѓmѓeЃ[ѓVѓ‡ѓ“';

  TeeMsg_CantDeleteAncestor  := 'ђeѓNѓ‰ѓX‚НЌнЏњ‚Е‚«‚Ь‚№‚сЃB';

  TeeMsg_Load            := '“ЗЌћ...';
  TeeMsg_NoSeriesSelected:= 'Њn—с‚Є‘I‘р‚і‚к‚Д‚ў‚Ь‚№‚сЃB';

  { TeeChart Actions }
  TeeMsg_CategoryChartActions  := 'Chart';
  TeeMsg_CategorySeriesActions := 'Chart Series';

  TeeMsg_Action3D               := '3D(&3)';
  TeeMsg_Action3DHint           := 'ђШ‚и‘Ц‚¦ 2D / 3D';
  TeeMsg_ActionSeriesActive     := '—LЊш(&A)';
  TeeMsg_ActionSeriesActiveHint := '•\Ћ¦ / ”с•\Ћ¦ Њn—с';
  TeeMsg_ActionEditHint         := 'ѓ`ѓѓЃ[ѓg‚М•ТЏW';
  TeeMsg_ActionEdit             := '•ТЏW(&E)...';
  TeeMsg_ActionCopyHint         := 'ѓNѓЉѓbѓvѓ{Ѓ[ѓh‚ЦѓRѓsЃ[';
  TeeMsg_ActionCopy             := 'ѓRѓsЃ[(&C)';
  TeeMsg_ActionPrintHint        := 'ѓ`ѓѓЃ[ѓg‚М€уЌьѓvѓЊѓrѓ…Ѓ[';
  TeeMsg_ActionPrint            := '€уЌь(&P)...';
  TeeMsg_ActionAxesHint         := '•\Ћ¦ / ”с•\Ћ¦ ЋІ';
  TeeMsg_ActionAxes             := 'ЋІ(&A)';
  TeeMsg_ActionGridsHint        := '•\Ћ¦ / ”с•\Ћ¦ ѓOѓЉѓbѓh';
  TeeMsg_ActionGrids            := 'ѓOѓЉѓbѓh(&G)';
  TeeMsg_ActionLegendHint       := '•\Ћ¦ / ”с•\Ћ¦ –}—б';
  TeeMsg_ActionLegend           := '–}—б(&L)';
  TeeMsg_ActionSeriesEditHint   := 'Њn—с‚М•ТЏW';
  TeeMsg_ActionSeriesMarksHint  := '•\Ћ¦ / ”с•\Ћ¦ Њn—с‚Мѓ}Ѓ[ѓJ';
  TeeMsg_ActionSeriesMarks      := 'ѓ}Ѓ[ѓJ(&M)';
  TeeMsg_ActionSaveHint         := 'ѓ`ѓѓЃ[ѓg‚М•Ы‘¶';
  TeeMsg_ActionSave             := '•Ы‘¶(&S)...';

  TeeMsg_CandleBar              := 'ђьЏу';
  TeeMsg_CandleNoOpen           := 'Ћn’l‚И‚µ';
  TeeMsg_CandleNoClose          := 'ЏI’l‚И‚µ';
  TeeMsg_NoLines                := 'ђь‚И‚µ';
  TeeMsg_NoHigh                 := 'Ќ‚’l‚И‚µ';
  TeeMsg_NoLow                  := '€А’l‚И‚µ';
  TeeMsg_ColorRange             := 'ђF”Н€Н';
  TeeMsg_WireFrame              := 'ѓЏѓCѓ„Ѓ[';
  TeeMsg_DotFrame               := '“_';
  TeeMsg_Positions              := 'ѓЊѓxѓ‹€К’u';
  TeeMsg_NoGrid                 := 'ёЮШЇДЮ‚И‚µ';
  TeeMsg_NoPoint                := 'ОЯІЭД‚И‚µ';
  TeeMsg_NoLine                 := 'ђь‚И‚µ';
  TeeMsg_Labels                 := 'ѓ‰ѓxѓ‹•t';
  TeeMsg_NoCircle               := 'ЉO‰~‚И‚µ';
  TeeMsg_Lines                  := '’†ђь•t';
  TeeMsg_Border                 := 'g•t';

  TeeMsg_SmithResistance      := '’пЌR';
  TeeMsg_SmithReactance       := 'Ш±ёАЭЅ';

  TeeMsg_Column  := '—с';

  TeeMsg_Separator            :='ѕКЯЪ°А';
  TeeMsg_FunnelSegment        :='ѕёЮТЭД ';
  TeeMsg_FunnelSeries         :='ѓtѓ@ѓlѓ‹';
  TeeMsg_FunnelPercent        :='0.00 %';
  TeeMsg_FunnelExceed         :='ё«°А€ИЏг';
  TeeMsg_FunnelWithin         :=' ё«°А€И“а';
  TeeMsg_FunnelBelow          :=' ё«°А€И‰є';
  TeeMsg_CalendarSeries       :='ѓJѓЊѓ“ѓ_Ѓ[';
  TeeMsg_DeltaPointSeries     :='ГЮЩАОЯІЭД';
  TeeMsg_ImagePointSeries     :='ІТ°јЮОЯІЭД';
  TeeMsg_ImageBarSeries       :='ѓCѓЃЃ[ѓWѓoЃ[';
  TeeMsg_SeriesTextFieldZero  :='SeriesText: Field ‚Мђ”‚Н0‚ж‚и‘е‚«‚И’l‚рђЭ’и‚µ‚Д‚­‚ѕ‚і‚ўЃB';

  TeeMsg_AsJPEG        :='JPEG(&J)';
  TeeMsg_JPEGFilter    :='JPEGѓtѓ@ѓCѓ‹ (*.jpg)|*.jpg';
  TeeMsg_AsGIF         :='GIF(&G)';
  TeeMsg_GIFFilter     :='GIFѓtѓ@ѓCѓ‹ (*.gif)|*.gif';
  TeeMsg_AsPNG         :='PNG(&P)';
  TeeMsg_PNGFilter     :='PNGѓtѓ@ѓCѓ‹ (*.png)|*.png';
  TeeMsg_AsPCX         :='PCX(&X)';
  TeeMsg_PCXFilter     :='PCXѓtѓ@ѓCѓ‹ (*.pcx)|*.pcx';
  TeeMsg_AsVML         :='VML(HTM)(&V)';
  TeeMsg_VMLFilter     :='VMLѓtѓ@ѓCѓ‹ (*.htm)|*.htm';

  TeeMsg_Origin               := 'Њґ“_';
  TeeMsg_Transparency         := '“§–ѕ';
  TeeMsg_Box                  := '” ';
  TeeMsg_ExtrOut              := '‹Й’l';
  TeeMsg_MildOut              := 'ЉO‚к’l';
  TeeMsg_PageNumber           := 'ѓyЃ[ѓWђ”';

  TeeMsg_DragPoint            := 'ѓhѓ‰ѓbѓOѓ|ѓCѓ“ѓg';
  TeeMsg_OpportunityValues    := 'µМЯБ­ЖГЁ’l';
  TeeMsg_QuoteValues          := 'ё«°Д’l';

  {$IFDEF TEEOCX}
  TeeMsg_ActiveXVersion      := 'ActiveX ѓЉѓЉЃ[ѓX ' + AXVer;
  TeeMsg_ActiveXCannotImport := '%s‚©‚зTeeChart‚рѓCѓ“ѓ|Ѓ[ѓg‚Е‚«‚Ь‚№‚сЃB';
  TeeMsg_ActiveXVerbPrint    := 'ѓvѓЊѓrѓ…Ѓ[';
  TeeMsg_ActiveXVerbExport   := 'ѓGѓNѓXѓ|Ѓ[ѓg';
  TeeMsg_ActiveXVerbImport   := 'ѓCѓ“ѓ|Ѓ[ѓg';
  TeeMsg_ActiveXVerbHelp     := 'ѓwѓ‹ѓv';
  TeeMsg_ActiveXVerbAbout    := 'ѓoЃ[ѓWѓ‡ѓ“Џо•с';
  TeeMsg_ActiveXError        := 'TeeChart: ѓGѓ‰Ѓ[ѓRЃ[ѓh: %d ѓ_ѓEѓ“ѓЌЃ[ѓh: %s';
  TeeMsg_DatasourceError     := 'TeeChart‚МѓfЃ[ѓ^ѓ\Ѓ[ѓX‚НЊn—с‚Ь‚Ѕ‚НѓЊѓRЃ[ѓhѓZѓbѓg‚Е‚Н‚ ‚и‚Ь‚№‚сЃB';
  TeeMsg_SeriesTextSrcError  := '–іЊш‚ИЊn—сЊ^';
  TeeMsg_AxisTextSrcError    := '–іЊш‚ИЋІЊ^';
  TeeMsg_DelSeriesDatasource := '%s‚рЌнЏњ‚µ‚Д‚ж‚л‚µ‚ў‚Е‚·‚©ЃH';
  TeeMsg_OCXNoPrinter        := 'ѓvѓЉѓ“ѓ^‚ЄѓCѓ“ѓXѓgЃ[ѓ‹‚і‚к‚Д‚ў‚Ь‚№‚сЃB';
  TeeMsg_ActiveXPictureNotValid:='ѓsѓNѓ`ѓѓ‚Є–іЊш‚Е‚·ЃB';
  {$ENDIF}

  TeeMsg_FunctionCustom   :='y = f(x)';
  TeeMsg_AsPDF            :='PDF(&P)';
  TeeMsg_PDFFilter        :='PDFѓtѓ@ѓCѓ‹ (*.pdf)|*.pdf';
  TeeMsg_AsPS             :='PostScript';
  TeeMsg_PSFilter         :='PostScriptѓtѓ@ѓCѓ‹ (*.eps)|*.eps';
  TeeMsg_GalleryHorizArea :='‰Ў–К';
  TeeMsg_SelfStack        :='’P“ЖђП‚ЭЏd‚Л';
  TeeMsg_DarkPen          :='g‚р€Г‚­';
  TeeMsg_SelectFolder     :='ѓtѓHѓ‹ѓ_‚р‘I‘р‚µ‚Д‚­‚ѕ‚і‚ў';
  TeeMsg_BDEAlias         :='ѓGѓЉѓAѓX(&A):';
  TeeMsg_ADOConnection    :='ђЪ‘±(&C):';

  { TeeProCo }
  TeeMsg_FunctionSmooth       :='•ЅЉЉ‰»';
  TeeMsg_FunctionCross        :='ѓNѓЌѓXѓ|ѓCѓ“ѓg';
  TeeMsg_GridTranspose        :='3DѓOѓЉѓbѓh’uЉ·';
  TeeMsg_FunctionCompress     :='єЭМЯЪЇј®Э';
  TeeMsg_ExtraLegendTool      :='Љg’Ј–}—б';
  TeeMsg_FunctionCLV          :='CLV';
  TeeMsg_FunctionOBV          :='OBV';
  TeeMsg_FunctionCCI          :='CCI';
  TeeMsg_FunctionPVO          :='PVO';
  TeeMsg_SeriesAnimTool       :='Њn—сѓAѓjѓЃЃ[ѓVѓ‡ѓ“';
  TeeMsg_GalleryPointFigure   :='ОЯІЭД&МЁ·Ю­±';
  TeeMsg_Up                   :='±ЇМЯ';
  TeeMsg_Down                 :='АЮіЭ';
  TeeMsg_GanttTool            :='ѓKѓ“ѓgѓhѓ‰ѓbѓO';
  TeeMsg_XMLFile              :='XMLѓtѓ@ѓCѓ‹';
  TeeMsg_GridBandTool         :='ѓOѓЉѓbѓhѓoѓ“ѓh';
  TeeMsg_FunctionPerf         :='ѓpѓtѓHЃ[ѓ}ѓ“ѓX';
  TeeMsg_GalleryGauge         :='ѓQЃ[ѓW';
  TeeMsg_GalleryGauges        :='ѓQЃ[ѓW';
  TeeMsg_ValuesVectorEndZ     :='EndZ';
  TeeMsg_GalleryVector3D      :='3D ѓxѓNѓ^';
  TeeMsg_Gallery3D            :='3D';
  TeeMsg_GalleryTower         :='ѓ^ѓЏЃ[';
  TeeMsg_SingleColor          :='’P€кђF';
  TeeMsg_Cover                :='ѓJѓoЃ[';
  TeeMsg_Cone                 :='‰~ђЌ';
  TeeMsg_PieTool              :='‰~ѓXѓ‰ѓCѓX';

  TeeMsg_TextFilter1  :='ЅНЯ°Ѕ‚рГЮШРА‚Ж‚µ‚ЅГ·ЅДМ§ІЩ (*.txt)|*.txt';
  TeeMsg_TextFilter2  :='АМЮ‚рГЮШРА‚Ж‚µ‚ЅГ·ЅДМ§ІЩ (*.txt)|*.txt';
  TeeMsg_TextFilter3  :='¶ЭП‚рГЮШРА‚Ж‚µ‚ЅГ·ЅДМ§ІЩ (*.csv)|*.csv';
  TeeMsg_TextFilter4  :='єЫЭ‚рГЮШРА‚Ж‚µ‚ЅГ·ЅДМ§ІЩ (*.txt)|*.txt';
  TeeMsg_TextFilter5  :='¶ЅАС‚рГЮШРА‚Ж‚µ‚ЅГ·ЅДМ§ІЩ (*.txt)|*.txt';
  TeeMsg_XMLFilter    :='XMLѓtѓ@ѓCѓ‹ (*.xml)|*.xml';
  TeeMsg_HTMLFilter   :='HTMLѓtѓ@ѓCѓ‹ (*.htm)|*.htm';
  TeeMsg_ExcelFilter  :='Microsoft Excelѓtѓ@ѓCѓ‹ (*.xls)|*.xls';

  TeeMsg_Apply            :='“K—p(&A)';
  TeeMsg_AddNewGroup      :='ђV‚µ‚ўёЮЩ°МЯ‚М’З‰Б';
  TeeMsg_ChangeGroupName  :='ѓOѓ‹Ѓ[ѓv–ј‚М•ПЌX';
  TeeMsg_GroupName        :='ѓOѓ‹Ѓ[ѓv–ј:';
  TeeMsg_FunctionMedian   :='ѓЃѓfѓBѓAѓ“';
  TeeMsg_FunctionMode     :='ѓ‚Ѓ[ѓh';
  TeeMsg_Options          :='ѓIѓvѓVѓ‡ѓ“(&O)...';
  TeeMsg_DepthTopAxis     :='‰њЋІ(Џг)';

  TeeMsg_View2D           :='2D';
  TeeMsg_Outline          :='±іДЧІЭ';

  TeeMsg_ViewOrthoRight   :='’јЊр ‰E';
  TeeMsg_ViewOrthoLeft    :='’јЊр Ќ¶';
  TeeMsg_View3DFront      :='3D ‘O';
  TeeMsg_View3DRight      :='3D ‰E';
  TeeMsg_View3DLeft       :='3D Ќ¶';
  TeeMsg_AsSVG            :='SVG(&S)';
  TeeMsg_SVGFilter        :='SVGѓtѓ@ѓCѓ‹ (*.svg)|*.svg';

  TeeMsg_SubTitle := 'ѓTѓuѓ^ѓCѓgѓ‹';
  TeeMsg_SubFoot  := 'ѓTѓuѓtѓbѓ^Ѓ[';

  TeeMsg_FunctionSubset   :='•”•ЄЏWЌ‡';
  TeeMsg_Hexagon          :='ZЉpЊ`';

  TeeMsg_AntiAlias        :='ѓAѓ“ѓ`ѓGѓCѓЉѓAѓX';
  TeeMsg_Percent          :='•S•Є—¦';
  TeeMsg_Smooth           :='ЉЉ‚з‚©';
  TeeMsg_Blur             :='‚Ъ‚©‚µ';
  TeeMsg_Width            :='•ќ';
  TeeMsg_Resize           :='ѓЉѓTѓCѓY';
  TeeMsg_Left             :='Ќ¶';
  TeeMsg_Top              :='Џг';
  TeeMsg_Crop             :='ђШ‚иЋж‚и';
  TeeMsg_Invert           :='ђF‚М”Ѕ“]';
  TeeMsg_GrayScale        :='ѓOѓЊЃ[ѓXѓPЃ[ѓ‹';
  TeeMsg_Mosaic           :='ѓ‚ѓUѓCѓN';
  TeeMsg_Flip             :='Џг‰є”Ѕ“]';
  TeeMsg_Reverse          :='Ќ¶‰E”Ѕ“]';
  TeeMsg_Brightness       :='‹P“x';
  TeeMsg_Color            :='ђF';
  TeeMsg_HueLumSat        :='ђF‘Љ,‹P“x,ЌК“x';
  TeeMsg_Sharpen          :='‹­’І';
  TeeMsg_GammaCorrection  :='ѓKѓ“ѓ} ѓRѓЊѓNѓVѓ‡ѓ“';
  TeeMsg_Emboss           :='ѓGѓ“ѓ{ѓX';
  TeeMsg_Contrast         :='ѓRѓ“ѓgѓ‰ѓXѓg';
  TeeMsg_Rotate           :='‰с“]';
  TeeMsg_Back             :='”wЊiђF';
  TeeMsg_Autosize         :='Ћ©“®ѓTѓCѓY';
  TeeMsg_Mirror           :='‹ѕ';
  TeeMsg_Columns          :='—с';
  TeeMsg_Rows             :='Ќs';
  TeeMsg_Tile             :='ѓ^ѓCѓ‹';
  TeeMsg_Bevel            :='ѓxѓxѓ‹';
  TeeMsg_Zoom             :='ѓYЃ[ѓЂ';
  TeeMsg_ThemeDefault     :='ѓfѓtѓHѓ‹ѓg';
  TeeMsg_ThemeTeeChart    :='TeeChart';
  TeeMsg_ThemeExcel       :='Excel';
  TeeMsg_ThemeVictorian   :='ѓrѓNѓgѓЉѓA';
  TeeMsg_ThemePastels     :='ѓpѓXѓeѓ‹';
  TeeMsg_ThemeSolid       :='ѓ\ѓЉѓbѓh';
  TeeMsg_ThemeClassic     :='ѓNѓ‰ѓVѓbѓN';
  TeeMsg_ThemeWeb         :='Web';
  TeeMsg_ThemeModern      :='ѓ‚ѓ_ѓ“';
  TeeMsg_ThemeRainbow     :='“ш';
  TeeMsg_ThemeWinXP       :='Win. XP';
  TeeMsg_ThemeMacOS       :='Mac OS';
  TeeMsg_ThemeWinVista    :='Win. Vista';
  TeeMsg_ThemeGrayScale   :='ѓOѓЊЃ[ѓXѓPЃ[ѓ‹';
  TeeMsg_ThemeOpera       :='ѓIѓyѓ‰';
  TeeMsg_ThemeWarm        :='ѓEѓHЃ[ѓЂ';
  TeeMsg_ThemeCool        :='ѓNЃ[ѓ‹';

  TeeMsg_MenuFilters      :='ѓtѓBѓ‹ѓ^(&F)...';
  TeeMsg_CrossTab         :='ѓNѓЌѓXѓ^ѓu';
  TeeMsg_DBSumEditCaption :='ѓTѓ}ѓЉЃ[‚МѓvѓЌѓpѓeѓB';

  TeeMsg_AsFlex               :='Flex (Flash)';
  TeeMsg_FlexFilter           :='Flex Flash ѓtѓ@ѓCѓ‹ (*.mxml)|*.mxml';
  TeeMsg_AsXAML               :='XAML (WPF)';
  TeeMsg_XAMLFilter           :='XAMLѓtѓ@ѓCѓ‹ (*.xaml)|*.xaml';
  TeeMsg_SelectTmpFolder      :='ѓeѓ“ѓ|ѓ‰ѓЉѓtѓHѓ‹ѓ_‚р‘I‘р‚µ‚Д‚­‚ѕ‚і‚ў';
  TeeMsg_PathAdobeFlexCompiler:='Adobe Flex mxmlc.exe ѓRѓ“ѓpѓCѓ‰‚МѓtѓHѓ‹ѓ_‚р‘I‘р‚µ‚Д‚­‚ѕ‚і‚ў';
  TeePolarDegreeSymbol        :='Ѓ‹';
  TeeMsg_NewChart             :='ђV‚µ‚ўѓ`ѓѓЃ[ѓg';
  TeeMsg_RenameChart          :='ѓ`ѓѓЃ[ѓg–ј‚М•ПЌX';
  TeeMsg_ChartName            :='ѓ`ѓѓЃ[ѓg‚М–јЏМ:';
  TeeMsg_SelectTextFile       :='ѓeѓLѓXѓgѓtѓ@ѓCѓ‹‚р‘I‘р‚µ‚Д‚­‚ѕ‚і‚ў';
  TeeMsg_SaveTextFile         :='ѓeѓLѓXѓgѓtѓ@ѓCѓ‹‚М•Ы‘¶';
  TeeMsg_RecordVideo          :='ѓrѓfѓI^‰ж !(&R)';

  TeeMsg_EquiVolumeVolValues  :='ОЮШ­°С';
  TeeMsg_JScriptNonSupportMsg :='‘I‘р‚і‚к‚Д‚ў‚йЊn—с‚НЃAJavascript‚Й'+NewLine+'‚Ь‚ѕЋА‘•‚і‚к‚Д‚ў‚Ь‚№‚сЃB';
  TeeMsg_AsJScript            :='HTML5 JScript(&J)';
  TeeMsg_JScriptFilter        :='HTML5 ѓtѓ@ѓCѓ‹ (*.html)|*.html|JavaScript ѓtѓ@ѓCѓ‹ (*.js)|*.js';
  TeeMsg_Metro                :='ТДЫ';
  TeeMsg_HTML5Canvas          :='HTML5 Canvas(&5)';
  TeeMsg_HTML5CanvasFilter    :='HTML5 ѓtѓ@ѓCѓ‹ (*.htm)|*.htm';
  TeeMsg_iOSPalette           :='iOS';

  { TeeProCo }
  TeeMsg_Stop                 :='’вЋ~';
  TeeMsg_Execute              :='ЋАЌs!';
  TeeMsg_Themes               :='ѓeЃ[ѓ}';
  TeeMsg_LightTool            :='2D ЏЖ–ѕ';
  TeeMsg_Current              :='ѓJѓЊѓ“ѓg';
  TeeMsg_FunctionCorrelation  :='‘ЉЉЦ';
  TeeMsg_FunctionVariance     :='•ЄЋU';
  TeeMsg_GalleryBubble3D      :='3D –A';
  TeeMsg_GalleryHorizHistogram:='‰ЎѓqѓXѓgѓOѓ‰ѓЂ';
  TeeMsg_FunctionPerimeter    :='‹«ЉE';
  TeeMsg_SurfaceNearestTool   :='ѓTЃ[ѓtѓFѓX‹Я–T';
  TeeMsg_AxisScrollTool       :='ЋІѓXѓNѓЌЃ[ѓ‹';
  TeeMsg_RectangleTool        :='‹йЊ`';
  TeeMsg_GalleryPolarBar      :='‹Й–_';
  TeeMsg_AsWapBitmap          :='ЬІФЪЅ ЛЮЇДПЇМЯ';
  TeeMsg_WapBMPFilter         :='ЬІФЪЅ ЛЮЇДПЇМЯ (*.wbmp)|*.wbmp';
  TeeMsg_ClipSeries           :='ѓNѓЉѓbѓvЊn—с';
  TeeMsg_SeriesBandTool       :='Њn—сѓoѓ“ѓh';

  TeeMsg_ThemeFacts           :='ѓtѓ@ѓNѓg';
  TeeMsg_FunctionDownSampling :='АЮіЭ»ЭМЯШЭёЮ';

  TeeMsg_SelectorTool         :='ѓZѓЊѓNѓ^';
  TeeMsg_LegendScrollBar      :='–}—бѓXѓNѓЌЃ[ѓ‹ѓoЃ[';

  TeeMsg_DataTableTool        :='ѓfЃ[ѓ^ѓeЃ[ѓuѓ‹';

  TeeMsg_IsoSurfaceSeries     :='Iso ѓTЃ[ѓtѓFѓX';
  TeeMsg_UpToValue            :='‚±‚М’l‚Ь‚Е';	//'Up to Value'
  TeeMsg_NoCompression        :='”с€іЏk'; // TeeVideo tool

  TeeMsg_GalleryDarvas        :='ѓ_Ѓ[ѓoѓX';
  TeeMsg_VideoTool            :='ѓrѓfѓIѓNѓЉѓGѓCѓ^Ѓ[';
  TeeMsg_VideoToolDesc        :='ѓ`ѓѓЃ[ѓgѓCѓЃЃ[ѓW‚рAVIѓrѓfѓI‚Ж‚µ‚ДЌмђ¬‚µ‚Ь‚·';
  TeeMsg_VideoPlayerTool      :='ѓrѓfѓIѓvѓЊѓCѓ„Ѓ[';
  TeeMsg_VideoPlayerToolDesc  :='ѓ`ѓѓЃ[ѓg—М€ж‚М“а‘¤‚ЙѓrѓfѓI‚рЌДђ¶‚µ‚Ь‚·';

  TeeMsg_CursorToolDesc       :='Њn—сЏг‚Йѓhѓ‰ѓbѓO‰В”\‚ИѓJЃ[ѓ\ѓ‹ђь‚р•`‰ж‚µ‚Ь‚·ЃB';
  TeeMsg_DragMarksDesc        :='ѓ}ѓEѓX‚рѓhѓ‰ѓbѓO‚·‚й‚±‚Ж‚Й‚ж‚иЊn—сѓ}Ѓ[ѓJ‚р€Ъ“®‚Е‚«‚Ь‚·ЃB';
  TeeMsg_DragPointDesc        :='ѓ}ѓEѓX‚рѓhѓ‰ѓbѓO‚·‚й‚±‚Ж‚Й‚ж‚иЊn—сѓ|ѓCѓ“ѓg‚р€Ъ“®‚Е‚«‚Ь‚·ЃB';
  TeeMsg_DrawLineDesc         :='ѓ}ѓEѓX‚Мѓhѓ‰ѓbѓO‚Й‚ж‚иѓJѓXѓ^ѓЂ‚Иђь‚М•`‰ж‚Є—LЊш‚Й‚И‚и‚Ь‚·ЃB';
  TeeMsg_ExtraLegendDesc      :='ѓ`ѓѓЃ[ѓg“а‚М”C€У‚М€К’u‚ЙѓJѓXѓ^ѓЂ‚И–}—б‚р•`‰ж‚µ‚Ь‚·ЃB';
  TeeMsg_GanttToolDesc        :='ѓKѓ“ѓgѓoЃ[‚Мѓhѓ‰ѓbѓO‚вѓЉѓTѓCѓY‚Є—LЊш‚Й‚И‚и‚Ь‚·ЃB';
  TeeMsg_MarksTipDesc         :='Њn—сѓ|ѓCѓ“ѓgЏг‚Йѓ}ѓEѓXѓJЃ[ѓ\ѓ‹‚р€Ъ“®‚ ‚й‚ў‚НѓNѓЉѓbѓN‚·‚й‚ЖЃuѓ`ѓbѓvЃv‚ ‚й‚ў‚НЃuѓqѓ“ѓgЃv‚р•\Ћ¦‚µ‚Ь‚·ЃB';
  TeeMsg_NearestToolDesc      :='ѓ}ѓEѓXѓJЃ[ѓ\ѓ‹‚ЙЌЕ‚а‹Я‚ўЊn—сѓ|ѓCѓ“ѓg‚Йѓ}Ѓ[ѓJ‚р•`‰ж‚µ‚Ь‚·ЃB';
  TeeMsg_PieToolDesc          :='ѓ}ѓEѓX‚р€Ъ“®‚ ‚й‚ў‚НѓNѓЉѓbѓN‚·‚й‚Ж‰~ѓXѓ‰ѓCѓX‚рѓtѓHЃ[ѓJѓX‚ ‚й‚ў‚Н•Є—Ј‚µ‚Ь‚·ЃB';
  TeeMsg_SeriesAnimationDesc  :='Њn—сѓ|ѓCѓ“ѓg‚ЄЊґ“_‚©‚з’l‚Ь‚ЕђL‚С‚ДЌs‚­“®‰ж‚рЋАЌs‚µ‚Ь‚·ЃB';
  TeeMsg_AxisArrowDesc        :='ЋІ‚рѓXѓNѓЌЃ[ѓ‹‚·‚й‚Ѕ‚Я‚ЙЋІ‚МЌЕЏ‰‚ЖЌЕЊг‚М€К’u‚ЙѓNѓЉѓbѓN‰В”\‚И–о€у‚р•\Ћ¦‚µ‚Ь‚·ЃB';
  TeeMsg_ColorBandDesc        :='Ћw’и‚µ‚ЅЋІ‚в€К’u‚ЙђF•t‚«‹йЊ`Ѓiѓoѓ“ѓhЃj‚р•`‰ж‚µ‚Ь‚·ЃB';
  TeeMsg_ColorLineDesc        :='Ћw’и‚µ‚ЅЋІ‚М€К’u‚Йѓhѓ‰ѓbѓO‰В”\‚Иђь‚р•`‰ж‚µ‚Ь‚·ЃB';
  TeeMsg_GridBandDesc         :='Ћw’и‚µ‚ЅЋІ‚Й2–{‚МЊрЊЭ‚МђF•t‚«‹йЊ`Ѓiѓoѓ“ѓhЃj‚р•`‰ж‚µ‚Ь‚·ЃB';
  TeeMsg_GridTransposeDesc    :='Њn—с‚р90“x‰с“]‚і‚№‚й‚Ѕ‚Я‚ЙX‚ЖZ‚МЌА•W‚рЊрЉ·‚µ‚Ь‚·ЃB';
  TeeMsg_AnnotationDesc       :='ѓ`ѓѓЃ[ѓg“а‚М”C€У‚М€К’u‚ЙѓJѓXѓ^ѓЂ‚ИѓeѓLѓXѓg‚р•`‰ж‚µ‚Ь‚·ЃB';
  TeeMsg_RectangleToolDesc    :='ѓЉѓTѓCѓY‰В”\‚И‹йЊ`“а‚М”C€У‚М€К’u‚ЙѓJѓXѓ^ѓЂ‚ИѓeѓLѓXѓg‚р•`‰ж‚µ‚Ь‚·ЃB';
  TeeMsg_RotateDesc           :='ѓ}ѓEѓXѓhѓ‰ѓbѓO‚Й‚ж‚иѓ`ѓѓЃ[ѓg‚М‰с“]‚р—LЊш‚Й‚µ‚Ь‚·ЃB';

//  TeeMsg_SeriesHotspotDesc    :='Displays "tips" or "hints" or provides drilldown capacity when the end-user moves or clicks the mouse over a series point.';
//  TeeMsg_ZoomToolDesc         :='Provides clientside Chart zoom functionality for WebCharts on a WebForm';

  TeeMsg_ImageToolDesc        :='Ћw’и‚µ‚ЅЊn—сЋІ‚М”Н€Н‚ЙѓCѓЃЃ[ѓW‚р•`‰ж‚µ‚Ь‚·ЃBЋІ‚ЄѓYЃ[ѓЂ‚ ‚й‚ў‚НѓXѓNѓЌЃ[ѓ‹‚і‚к‚ЅЏкЌ‡ЃAѓCѓЃЃ[ѓW‚ађV‚µ‚ў”Н€Н‚ЙЏ]‚Б‚Д•`‰ж‚і‚к‚Ь‚·ЃB';
  TeeMsg_LightToolDesc        :='ѓ`ѓѓЃ[ѓgѓLѓѓѓ“ѓoѓXЏг‚Й2D‚МЃuЏЖ–ѕЃvЊш‰К‚р•`‰ж‚µ‚Ь‚·ЃB';
  TeeMsg_SurfaceNearestDesc   :='ѓTЃ[ѓtѓFѓXЊn—сЏг‚Еѓ}ѓEѓX‚р€Ъ“®‚µ‚ЅЏкЌ‡ЃAѓ}ѓEѓXѓJЃ[ѓ\ѓ‹‚ЙЌЕ‚а‹Я‚ўѓTЃ[ѓtѓFѓXѓZѓ‹‚Йѓ}Ѓ[ѓJ‚р•\Ћ¦‚µ‚Ь‚·ЃB';
  TeeMsg_AxisScrollDesc       :='ѓ}ѓEѓX‚Мѓhѓ‰ѓbѓO‚Й‚ж‚иЋІ‚МѓXѓNѓЌЃ[ѓ‹‚Є—LЊш‚Й‚И‚и‚Ь‚·ЃB';
  TeeMsg_LegendScrollBarDesc  :='–}—б‚МѓXѓNѓЌЃ[ѓ‹‚Є—LЊш‚Й‚И‚и‚Ь‚·ЃB';
  TeeMsg_ClipSeriesDesc       :='Њn—с‚рЉЦA•t‚Ї‚Д‚ў‚йЋІ‚М”Н€Н“а‚Й•`‰ж‚µ‚Ь‚·ЃB';
  TeeMsg_SelectorDesc         :='ѓ`ѓѓЃ[ѓgѓAѓCѓeѓЂ‚вѓAѓmѓeЃ[ѓVѓ‡ѓ“‚М‘I‘р‚вѓhѓ‰ѓbѓO‚р—LЊш‚Й‚µ‚Ь‚·ЃB';
  TeeMsg_StatsToolDesc        :='Њn—сѓfЃ[ѓ^‚ЙЉЦ‚·‚й“ќЊvЏо•с‚р•\Ћ¦‚µ‚Ь‚·ЃB';
  TeeMsg_PageNumberDesc       :='ѓ`ѓѓЃ[ѓg‚ЙЊ»ЌЭ‚Мѓ`ѓѓЃ[ѓgѓyЃ[ѓW”ФЌ†‚вЌ‡ЊvѓyЃ[ѓWђ”‚р•\Ћ¦‚µ‚Ь‚·ЃB';

  TeeMsg_TransposeSeries      :='Њn—с’uЉ·';
  TeeMsg_TransposeSeriesDesc  :='Њn—с‚МЌs‚Ж—с‚р“ь‚к‘Ц‚¦‚Ь‚·ЃB';
  TeeMsg_GridTranspDesc       :='3DѓOѓЉѓbѓhЊn—с‚Й‚Ё‚ў‚ДЃAZ’l‚рX’l‚Й’uЉ·‚µ‚Ь‚·ЃB';
  TeeMsg_LegendScrollDesc     :='–}—б‚ЙѓXѓNѓЌЃ[ѓ‹ѓoЃ[‚р•`‰ж‚µ‚Ь‚·ЃB';
  TeeMsg_DataTableDesc        :='Њn—с‚МѓfЃ[ѓ^’l‚ЕѓOѓЉѓbѓh‚р•`‰ж‚µ‚Ь‚·ЃB';
  TeeMsg_SeriesBandDesc       :='2‚В‚МЊn—сЉФ‚М—М€ж‚р“h‚и‚В‚Ф‚µ‚Ь‚·ЃB';

  TeeMsg_ThemeRandom          :='ѓ‰ѓ“ѓ_ѓЂ';
  TeeMsg_Play                 :='ЌДђ¶(&P)';
  TeeMsg_GalleryHighLowLine   :='HighLow ѓ‰ѓCѓ“';
  TeeMsg_Mirrored             :='‹ѕ';
  TeeMsg_PolarGridSeries      :='‹ЙѓOѓЉѓbѓh';

  TeeMsg_FullScreen           :='‘S‰ж–К';
  TeeMsg_FullScreenDesc       :='ѓ`ѓѓЃ[ѓg‚рЌЕ‘е‰»‚µ‚Д‘S‰ж–К‚Й•\Ћ¦‚µ‚Ь‚·';

  TeeMsg_MagnifyTool          :='’ЋЉб‹ѕ';
  TeeMsg_MagnifyToolDesc      :='ѓ`ѓѓЃ[ѓg‚М€к•”‚рЉg‘е‚µ‚Ь‚·';

  TeeMsg_Fader                :='ѓtѓFЃ[ѓ_';
  TeeMsg_FaderDesc            :='ѓ`ѓѓЃ[ѓg‚МѓAѓjѓЃЃ[ѓVѓ‡ѓ“‚рЋџ‘ж‚Й‚Н‚Б‚«‚и‚і‚№‚Ь‚·ЃB';

  TeeMsg_SubChartTool         :='ѓTѓuѓ`ѓѓЃ[ѓg';
  TeeMsg_SubChartDesc         :='ѓ`ѓѓЃ[ѓg“а‚Й•Ўђ”‚Мѓ`ѓѓЃ[ѓg‚р•`‰ж‚µ‚Ь‚·ЃB';

  //Џг‚ЕђЭ’и‚і‚к‚Д‚ў‚й‚Ѕ‚Я
  //TeeMsg_AntiAlias            :='Anti-Alias';
  TeeMsg_AntiAliasDesc        :='ѓWѓOѓUѓO‚рЏњ‹Ћ‚µ‚Д‘ОЉpђь‚в‹Иђь‚М•\Ћ¦‚рЉЉ‚з‚©‚Й‚µ‚Ь‚·ЃB';

  TeeMsg_SeriesRegion         :='Њn—с—М€ж';
  TeeMsg_SeriesRegionDesc     :='ЊЕ’и‚µ‚Ѕ’l‚ЖЊn—сѓ|ѓCѓ“ѓgЉФ‚М—М€ж‚р“h‚и‚В‚Ф‚µ‚Ь‚·ЃB';

  TeeMsg_Text3D               :='ѓeѓLѓXѓg 3D';
  TeeMsg_Text3DDesc           :='3DѓtѓHѓ“ѓg‚Ж3D‰с“]‚ЕѓeѓLѓXѓg‚р•`‰ж‚µ‚Ь‚·ЃB';

  TeeMsg_BannerTool           :='ѓoѓiЃ[';
  TeeMsg_BannerToolDesc       :='ѓeѓLѓXѓg‚МѓXѓNѓЌЃ[ѓ‹‚Ж“_–Е';

  TeeMsg_MenuNew              :='ђV‹K(&N)';
  TeeMsg_MenuDelete           :='ЌнЏњ(&D)';
  TeeMsg_MenuRename           :='ѓЉѓlЃ[ѓЂ(&R)...';
  TeeMsg_MenuEdit             :='•ТЏW(&E)...';
  TeeMsg_MenuViewToolbar      :='ѓcЃ[ѓ‹ѓoЃ[‚М•\Ћ¦(&V)';
  TeeMsg_RenamePage           :='ѓ`ѓѓЃ[ѓgѓyЃ[ѓW‚МѓЉѓlЃ[ѓЂ';
  TeeMsg_NewName              :='ђV‚µ‚ў–јЏМ:';

  TeeMsg_FrameTool            :='ѓtѓЊЃ[ѓЂ';
  TeeMsg_FrameToolDesc        :='ѓ`ѓѓЃ[ѓgѓpѓlѓ‹‚МЋь‚и‚Й‘•Џь“I‚Иg‚р•`‰ж‚µ‚Ь‚·ЃB';

  TeeMsg_HistogramFunction    :='ѓqѓXѓgѓOѓ‰ѓЂ';

  TeeMsg_ExcelEmptyFile       :='Excel ѓtѓ@ѓCѓ‹‚Є‹у‚Е‚·';
  TeeMsg_ExcelFile            :='Excel';
  TeeMsg_ExcelSheetEmpty      :='Excel ‚МѓЏЃ[ѓNѓVЃ[ѓg‚рЋw’и‚µ‚И‚Ї‚к‚О‚И‚и‚Ь‚№‚сЃB';
  TeeMsg_ExcelRangeMissing    :='”Н€Н‚рЋw’и‚µ‚Д‚И‚Ї‚к‚О‚И‚и‚Ь‚№‚сЃi—бЃFA1‚©‚зA10ЃjЃB';
  //Џг‚ЕђЭ’и‚і‚к‚Д‚ў‚й‚Ѕ‚Я
  //TeeMsg_DBSumEditCaption     :='Summary properties';
  TeeMsg_LegendPalette        :='–}—бѓpѓЊѓbѓg';
  TeeMsg_LegendPaletteDesc    :='3DЊn—с‚МѓpѓЊѓbѓgђF‚ЕЌмђ¬‚µ‚Ѕ–}—б‚р•\Ћ¦‚µ‚Ь‚·ЃB';
  TeeMsg_Statistics           :='Њn—с“ќЊv';
  TeeMsg_TeeScrollBar         :='ѓXѓNѓЌЃ[ѓ‹ѓoЃ[';

  TeeMsg_GalleryOrgSeries     :='‘gђDђ}';

  TeeMsg_GalleryWorld         :='ђўЉE';
  TeeMsg_GalleryAfrica        :='ѓAѓtѓЉѓJ';
  TeeMsg_GalleryAsia          :='ѓAѓWѓA';
  TeeMsg_GalleryAustralia     :='ѓIЃ[ѓXѓgѓ‰ѓЉѓA';
  TeeMsg_GalleryCentralAmerica:='’†‰›ѓAѓЃѓЉѓJ';
  TeeMsg_GalleryEurope        :='ѓ€Ѓ[ѓЌѓbѓp';
  TeeMsg_GalleryEurope15      :='ѓ€Ѓ[ѓЌѓbѓp 15';
  TeeMsg_GalleryEurope28      :='ѓ€Ѓ[ѓЌѓbѓp 28';
  TeeMsg_GallerySpain         :='ѓXѓyѓCѓ“';
  TeeMsg_GalleryMiddleEast    :='’†“Њ';
  TeeMsg_GalleryNorthAmerica  :='–kѓAѓЃѓЉѓJ';
  TeeMsg_GallerySouthAmerica  :='“мѓAѓЃѓЉѓJ';
  TeeMsg_GalleryUSA           :='ѓAѓЃѓЉѓJ';
  TeeMsg_GalleryUSAHawaiiAlaska:='±ТШ¶ КЬІ ±ЧЅ¶';
  TeeMsg_GalleryMaps          :='ѓ}ѓbѓv';
  TeeMsg_GalleryTagCloud      :='ѓ^ѓOѓNѓ‰ѓEѓh';
  TeeMsg_GalleryRenko         :='—ыЌs‘«';
  TeeMsg_GalleryKagi          :='‚©‚¬‘«';

  TeeMsg_NumericGauge         :='ђ”’lѓQЃ[ѓW';
  TeeMsg_CircularGauge        :='‰~Њ`ѓQЃ[ѓW';
  TeeMsg_LEDGauge             :='LED';
  TeeMsg_LinearGauge          :='‰ЎђьЊ`ѓQЃ[ѓW';

  TeeMsg_LinkTool             :='ѓЉѓ“ѓN';
  TeeMsg_LinkToolDesc         :='URLѓAѓhѓЊѓX‚ЦѓiѓrѓQЃ[ѓg‚·‚й‚Ѕ‚Я‚ЙѓNѓЉѓbѓN‰В”\‚ИѓeѓLѓXѓg‚р•\Ћ¦‚µ‚Ь‚·ЃB';

  TeeMsg_Fibonacci            :='ѓtѓBѓ{ѓiѓbѓ`';
  TeeMsg_FibonacciDesc        :='‹а—ZѓfЃ[ѓ^Џг‚ЙѓtѓBѓ{ѓiѓbѓ`‚МЊК‚вђо‚р•`‰ж‚µ‚Ь‚·ЃB';

  TeeMsg_LinearGaugeVertical  :='ЏcђьЊ`ѓQЃ[ѓW';
  TeeMsg_AVIFile              :='AVI ѓtѓ@ѓCѓ‹';
  TeeMsg_SelectAVIFile        :='ѓrѓfѓI‚р•Ы‘¶‚·‚йAVIѓtѓ@ѓCѓ‹‘I‘р‚µ‚Д‚­‚ѕ‚і‚ў';
  TeeMsg_MPEGFile             :='MPEG ѓrѓfѓIѓtѓ@ѓCѓ‹';

  TeeMsg_ToolArrow            :='–о€у';
  TeeMsg_ToolArrowDesc        :='Ћw’и‚µ‚ЅЉp“xЃAѓTѓCѓYЃA€К’u‚Й–о€у‚р•`‰ж‚µ‚Ь‚·ЃB';
  TeeMsg_FunctionPercentage   :='‘ќЊё—¦';
  TeeMsg_FunctionSlope        :='ѓXѓЌЃ[ѓv';
  TeeMsg_GalleryRose          :='ѓЌЃ[ѓY';
  TeeMsg_KnobGauge            :='ѓmѓuѓQЃ[ѓW';
  TeeMsg_FunctionMoneyFlow    :='ѓ}ѓlЃ[ѓtѓЌЃ[';
  TeeMsg_FunctionSkewness     :='c“x';
  TeeMsg_FunctionKurtosis     :='ђл“x';
  TeeMsg_FunctionATR          :='ATR';
  TeeMsg_FunctionRVI          :='RVI';
  TeeMsg_FunctionAO           :='ѓIЃ[ѓTѓЂЃEѓIѓVѓЊЃ[ѓ^';
  TeeMsg_FunctionAC           :='AC';
  TeeMsg_FunctionSMMA         :='•ЅЉЉ€Ъ“®•Ѕ‹П';
  TeeMsg_FunctionAlligator    :='ѓAѓЉѓQЃ[ѓ^Ѓ[';
  TeeMsg_FunctionGator        :='ѓQЃ[ѓ^Ѓ[ЃEѓIѓVѓЊЃ[ѓ^';
  TeeMsg_CustomLegendTool     :='ѓJѓXѓ^ѓЂ–}—б';
  TeeMsg_CustomLegendToolDesc :='ѓJѓXѓ^ѓЂ–}—б—p‚ЙѓOѓЉѓbѓh‚рѓJѓXѓ^ѓ}ѓCѓY‚Е‚«‚Ь‚·ЃB';
  TeeMsg_GalleryTreeMapSeries :='ѓcѓЉЃ[ѓ}ѓbѓv';
  TeeMsg_ChangeToolName       :='ѓcЃ[ѓ‹–ј‚М•ПЌX';
  TeeMsg_NewToolName          :='ђV‚µ‚ўѓcЃ[ѓ‹–ј‚НЃH';
  TeeMsg_Change               :='•ПЌX(&C)...';
  TeeMsg_GalleryTernary       :='ЋOЉp';
  TeeMsg_ValuesWeighting      :='Џd‚Э•t‚Ї';
  TeeMsg_DPI                  :='DPI';
  TeeMsg_DPIIdentifier        :='‰ж‘њ‚МDPI‚МђЭ’и‚ЙЋё”s‚µ‚Ь‚µ‚Ѕ: –іЊш‚ИЋЇ•КЋq';
  TeeMsg_ThemeBlack           :='BlackIsBack';
  TeeMsg_ThemeSpeed           :='Speed';
  TeeMsg_TernaryMarkRadius    :='”јЊa';
  TeeMsg_TernaryMarkWeight    :='Џd‚Э';
  TeeMsg_ChangeAnimationName  :='ѓAѓjѓЃЃ[ѓVѓ‡ѓ“–ј‚М•ПЌX';
  TeeMsg_NewAnimationName     :='ђV‚µ‚ўѓAѓjѓЃЃ[ѓVѓ‡ѓ“–ј‚НЃH';
  TeeMsg_StraightAll          :='‘S‚Д'; //a seques
  TeeMsg_ExpandAnimation      :='Љg‘е';
  TeeMsg_ExpandAnimationDesc  :='Ћw’и‚µ‚ЅѓTѓCѓY‚Й‚ж‚иѓ`ѓѓЃ[ѓgѓIѓuѓWѓFѓNѓg‚рЉg‘е‚µ‚Ь‚·ЃB';
  TeeMsg_RGB                  :='RGB: %s, %s, %s';
  TeeMsg_HLS                  :='HLS: %s, %s, %s';
  TeeMsg_Search               :='ЊџЌх';

  //v2011.04
  TeeMsg_LegendTitle          :='–}—бѓ^ѓCѓgѓ‹';
  TeeMsg_GalleryPointError    :='ѓGѓ‰Ѓ[ѓ|ѓCѓ“ѓg';
  TeeMsg_GalleryPoint3DError  :='3D ѓGѓ‰Ѓ[ѓ|ѓCѓ“ѓg';
  TeeMsg_AxisBreaksTool       :='ЋІЌЧ•Є';
  TeeMsg_AxisBreaksToolDesc   :='ЋІ‚рђШ‚и•Є‚Ї‚Ь‚·ЃB';

  TeeMsg_Horizontal           :='ђ…•Ѕ';
  TeeMsg_Vertical             :='ђ‚’ј';

  // v2012
  TeeMsg_ScrollPagerTool     :='ѓXѓNѓЌЃ[ѓ‹ѓyЃ[ѓWѓѓ';
  TeeMsg_ScrollPagerDesc    :='ѓXѓNѓЌЃ[ѓ‹‰В”\‚И‘е‚«‚ИѓfЃ[ѓ^ѓZѓbѓg‚МЉTЉП‚рЋ¦‚·ѓTѓuѓ`ѓѓЃ[ѓg‚рЌмђ¬‚µ‚Ь‚·ЃB';

  TeeMsg_EquiVolumeSeries     :='ѓGѓNѓCѓ{ѓЉѓ…Ѓ[ѓЂ';
  TeeMsg_EquiVolPoint         :='ѓ{ѓЉѓ…Ѓ[ѓЂ';


  TeeMsg_ClusteringTool :='ѓNѓ‰ѓXѓ^ѓЉѓ“ѓO';
  TeeMsg_ClusteringDesc :='ѓfЃ[ѓ^‚ЙѓNѓ‰ѓXѓ^ѓЉѓ“ѓO‚рЌs‚ў‚Ь‚·ЃB';
  TeeMsg_ServerError    :='ѓTЃ[ѓoЃ[ ѓGѓ‰Ѓ[';
  TeeMsg_ServerCaption  :='‚ ‚и‚Є‚Ж‚¤‚І‚ґ‚ў‚Ь‚µ‚ЅЃB';
  TeeMsg_ExceptionSend  :='‘—‚й(&S)';

  TeeMsg_ChartImageDesc :='ЋІ‚вѓCѓЃЃ[ѓW‚рѓXѓNѓЌЃ[ѓ‹‚·‚й‚Ѕ‚Я‚Йѓ`ѓѓЃ[ѓg‚рѓhѓ‰ѓbѓO‚µ‚Д‚­‚ѕ‚і‚ўЃB';

  TeeMsg_RepaintMonitor       :='ЌД•`‰жѓ‚ѓjѓ^';
  TeeMsg_RepaintMonitorDesc   :='‚P•b“–‚Ѕ‚и‚МѓtѓЊЃ[ѓЂ“а‚МЊ»ЌЭ‚МЌД•`‰ж‘¬“x‚Ж•`‰ж‚і‚к‚ЅѓtѓЊЃ[ѓЂ‘Ќђ”‚р•\Ћ¦‚µ‚Ь‚·ЃB';

  // v2014
  TeeMsg_GalleryEurAsia       :='ѓ†Ѓ[ѓ‰ѓVѓA';
  TeeMsg_Flat                 :='ѓtѓ‰ѓbѓg';
  TeeMsg_GalleryPolarContour  :='‹ЙЃi“™Ќ‚ђьЃj';

  TeeMsg_GalleryUK            :='ѓCѓMѓЉѓX';
  TeeMsg_GalleryGermany       :='ѓhѓCѓc';

  TeeMsg_JSONFilter    :='JSON ѓtѓ@ѓCѓ‹ (*.json)|*.json';
  TeeMsg_ODSFilter     :='OpenDocument Spreadsheet ѓtѓ@ѓCѓ‹ (*.ods)|*.ods';
  TeeMsg_Item          :='±ІГС';
  TeeMsg_AndroidPalette:='ѓAѓ“ѓhѓЌѓCѓh';
  TeeMsg_Concentric    :='“ЇђS';
  TeeMsg_Animate       :='&±ЖТ°ј®Э !';
  TeeMsg_Animation     :='ѓAѓjѓЃЃ[ѓVѓ‡ѓ“';
  TeeMsg_RandomPoints  :='ЧЭАЮСОЯІЭД';
  TeeMsg_FunctionPareto:='ѓpѓЊЃ[ѓg';
  TeeMsg_FunctionCentroid:='ЏdђS';
  TeeMsg_Data          :='ѓfЃ[ѓ^';

  TeeMsg_LineAnimation :='ѓvѓЌѓOѓЊѓbѓVѓuѓ‰ѓCѓ“';

  TeeMsg_GalleryUSACounties:='ѓAѓЃѓЉѓJЌ‡ЏOЌ‘‚МЊQ';
  TeeMsg_GalleryUSAAlaskaCounties:='ѓAѓ‰ѓXѓJЏB‚МЊQ';
  TeeMsg_GalleryJapan:='“ъ–{';
  TeeMsg_GalleryChina:='’†Ќ‘';
  TeeMsg_GalleryChinaProvinces:='’†Ќ‘‚МЏB';
  TeeMsg_GalleryFrance:='ѓtѓ‰ѓ“ѓX';
  TeeMsg_Light:='ѓ‰ѓCѓg';
  TeeMsg_GalleryBubbleCloud:='–AѓNѓ‰ѓEѓh';
  TeeMsg_SeriesTransition :='Њn—сѓgѓ‰ѓ“ѓWѓVѓ‡ѓ“';
  TeeMsg_GalleryDoubleBar:='2‚В‚М‰Ў–_';

  TeeMsg_ColorReplacer := 'ђF’uЉ·';
  TeeMsg_Equalize := 'ѓCѓRѓ‰ѓCѓY';
  TeeMsg_Sobel := 'ѓ\Ѓ[ѓxѓ‹';
  TeeMsg_Sepia := 'ѓZѓsѓA';
  TeeMsg_AxisScrollBarTool    :='ЋІѓXѓNѓЌЃ[ѓ‹ѓoЃ[';
  TeeMsg_AxisScrollBarDesc    :='ЋІ‚рѓXѓNѓЌЃ[ѓ‹‚µ‚Ь‚·ЃB';

  TeeMsg_LookoutPalette:='Lookout';
  TeeMsg_SeawashPalette :='Seawash';
  TeeMsg_Lookout:='Lookout';
  TeeMsg_Andros:='Andros';
  TeeMsg_Import:='ѓCѓ“ѓ|Ѓ[ѓg';

  TeeMsg_TemplateStackedBars := 'ђП‚ЭЏd‚Л‚ЅЏc–_';
  TeeMsg_TemplateLineandPoint := 'ѓЉѓ{ѓ“‚ЖЋU•zђ}';
  TeeMsg_TemplateConcentricDonuts := '“ЇђS‚МѓhЃ[ѓiѓc';
  TeeMsg_TemplateFinancialStocks := '‹а—ZЉ”';
  TeeMsg_TemplateXYZData := 'XYZ ѓfЃ[ѓ^';

  TeeMsg_GalleryBoolean       :='Boolean';
  TeeMsg_GalleryBinary        :='Binary'; 
  TeeMsg_GalleryDigital       :='Digital';

  TeeMsg_GalleryAustraliaStates :='ѓIЃ[ѓXѓgѓ‰ѓЉѓA‚МЏB';
  TeeMsg_GalleryAustraliaCounties :='ѓIЃ[ѓXѓgѓ‰ѓЉѓA‚МЊS';

  TeeMsg_ActivityPalette      :='ѓAѓNѓeѓBѓrѓeѓB';
  TeeMsg_GalleryActivityGauge  :='ѓAѓNѓeѓBѓrѓeѓB ѓQЃ[ѓW';
  TeeMsg_GalleryEqualizerSeries :='ѓCѓRѓ‰ѓCѓUЊn—с';

  TeeMsg_ActivityGauge    :='ѓAѓNѓeѓBѓrѓeѓB'+NewLine+'ѓQЃ[ѓW';
  TeeMsg_EqualizerSeries  :='ѓCѓRѓ‰ѓCѓUЊn—с';
end;

Procedure TeeCreateJapanese;
begin
  if not Assigned(TeeJapaneseLanguage) then
  begin
    TeeJapaneseLanguage:=TLanguageStrings.Create;
    TeeJapaneseLanguage.Text:=
'GRADIENT EDITOR=ёЮЧГЮ°ј®Э ґГЮЁА'+NewLine+
'GRADIENT=ёЮЧГЮ°ј®Э'+NewLine+
'DIRECTION=•ыЊь'+NewLine+
'VISIBLE=•\Ћ¦'+NewLine+
'TOP BOTTOM=‰є‚©‚зЏг‚Ц'+NewLine+
'BOTTOM TOP=Џг‚©‚з‰є‚Ц'+NewLine+
'LEFT RIGHT=‰E‚©‚зЌ¶‚Ц'+NewLine+
'RIGHT LEFT=Ќ¶‚©‚з‰E‚Ц'+NewLine+
'FROM CENTER=’†‰›‚©‚з'+NewLine+
'FROM TOP LEFT=Ќ¶Џг‹ч‚©‚з'+NewLine+
'FROM BOTTOM LEFT=Ќ¶‰є‹ч‚©‚з'+NewLine+
'OK=OK'+NewLine+
'CANCEL=ѓLѓѓѓ“ѓZѓ‹'+NewLine+
'COLORS=ђF'+NewLine+
'START=ЉJЋn'+NewLine+
'MIDDLE=’†‰›'+NewLine+
'END=ЏI—№'+NewLine+
'SWAP=“ь‘Ц'+NewLine+
'NO MIDDLE=’†‰›•s‰В'+NewLine+
'TEEFONT EDITOR=TeeFont ґГЮЁА'+NewLine+
'INTER-CHAR SPACING=•¶Ћљ‚МЉФЉu'+NewLine+
'FONT=ѓtѓHѓ“ѓg'+NewLine+
'SHADOW=‰e'+NewLine+
'HORIZ. SIZE=ђ…•Ѕ»ІЅЮ'+NewLine+
'VERT. SIZE=ђ‚’ј»ІЅЮ'+NewLine+
'COLOR=ђF'+NewLine+
'OUTLINE=±іДЧІЭ'+NewLine+
'FORMAT=Њ`Ћ®'+NewLine+
'BEVEL=НЮНЮЩ'+NewLine+
'SIZE=»ІЅЮ'+NewLine+
//'FRAME=g'+NewLine+
'FRAME=МЪ°С'+NewLine+
'PATTERN=КЯА°Э'+NewLine+
'ROUND FRAME=g‚МЉp‚рЉЫ‚­‚·‚й'+NewLine+
'TRANSPARENT=“§–ѕ'+NewLine+
'NONE=‚И‚µ'+NewLine+
'LOWERED=‰љ'+NewLine+
'RAISED=“К'+NewLine+
'COLOR=ђF'+NewLine+
'LEFT TOP=Ќ¶Џг'+NewLine+
'LEFT BOTTOM=Ќ¶‰є'+NewLine+
'RIGHT TOP=‰EЏг'+NewLine+
'RIGHT BOTTOM=‰E‰є'+NewLine+
'MULTIPLE AREAS=•ЎЌ‡'+NewLine+
'STACKED=ђП‚ЭЏd‚Л'+NewLine+
'STACKED 100%=•S•Є—¦'+NewLine+
'AREA=–К'+NewLine+
'STAIRS=ЉK’i'+NewLine+
'SOLID=“h‚и‚В‚Ф‚µ'+NewLine+
'CLEAR=‚И‚µ'+NewLine+
'HORIZONTAL=ђ…•Ѕ'+NewLine+
'VERTICAL=ђ‚’ј'+NewLine+
'DIAGONAL=‰E‰є‚Є‚иЋОђь'+NewLine+
'B.DIAGONAL=‰EЏг‚Є‚иЋОђь'+NewLine+
'CROSS=ЊрЌ·ђь'+NewLine+
'DIAG.CROSS=ЋО‚ЯЊрЌ·ђь'+NewLine+
'AREA LINES=‰ЏЋж‚и'+NewLine+
'BORDER=g'+NewLine+
'INVERTED=”Ѕ“]'+NewLine+
'COLOR=ђF'+NewLine+
'COLOR EACH=ђF‚р•Є‚Ї‚й'+NewLine+
'ORIGIN=Њґ“_'+NewLine+
'USE ORIGIN=Њґ“_‚рЋg—p'+NewLine+
'WIDTH=•ќ'+NewLine+
'HEIGHT=Ќ‚‚і'+NewLine+
'TEECHART LANGUAGES=TeeChart ЊѕЊк'+NewLine+
'CHOOSE A LANGUAGE=ЊѕЊк‚М‘I‘р'+NewLine+
'SELECT ALL=‘S‚Д‘I‘р'+NewLine+
'MOVE UP=Џг‚Ц€Ъ“®'+NewLine+
'MOVE DOWN=‰є‚Ц€Ъ“®'+NewLine+
'CANCEL=ѓLѓѓѓ“ѓZѓ‹'+NewLine+
'AXIS=ЋІ'+NewLine+
'LENGTH=’·‚і'+NewLine+
'POSITION=€К’u'+NewLine+
'SCROLL=ѓXѓNѓЌЃ[ѓ‹'+NewLine+
'START=ЉJЋn'+NewLine+
'END=ЏI—№'+NewLine+
'BOTH=—ј•ы'+NewLine+
'INVERTED SCROLL=‹tѓXѓNѓЌЃ[ѓ‹'+NewLine+
'AXIS INCREMENT=ЋІ‚М‘ќ‰Б—К'+NewLine+
'INCREMENT=‘ќ‰Б—К'+NewLine+
'STANDARD=•WЏЂ'+NewLine+
'CUSTOM=¶ЅАС'+NewLine+
'ONE MILLISECOND=1ѓ~ѓЉ•b'+NewLine+
'ONE SECOND=1•b'+NewLine+
'FIVE SECONDS=5•b'+NewLine+
'TEN SECONDS=10•b'+NewLine+
'FIFTEEN SECONDS=15•b'+NewLine+
'THIRTY SECONDS=30•b'+NewLine+
'ONE MINUTE=1•Є'+NewLine+
'FIVE MINUTES=5•Є'+NewLine+
'TEN MINUTES=10•Є'+NewLine+
'FIFTEEN MINUTES=15•Є'+NewLine+
'THIRTY MINUTES=30•Є'+NewLine+
'ONE HOUR=1ЋћЉФ'+NewLine+
'TWO HOURS=2ЋћЉФ'+NewLine+
'SIX HOURS=6ЋћЉФ'+NewLine+
'TWELVE HOURS=12ЋћЉФ'+NewLine+
'ONE DAY=1“ъ'+NewLine+
'TWO DAYS=2“ъ'+NewLine+
'THREE DAYS=3“ъ'+NewLine+
'ONE WEEK=1ЏTЉФ'+NewLine+
'HALF MONTH=”јЊЋ'+NewLine+
'ONE MONTH=1ѓ–ЊЋ'+NewLine+
'TWO MONTHS=2ѓ–ЊЋ'+NewLine+
'THREE MONTHS=3ѓ–ЊЋ'+NewLine+
'FOUR MONTHS=4ѓ–ЊЋ'+NewLine+
'SIX MONTHS=6ѓ–ЊЋ'+NewLine+
'ONE YEAR=1”N'+NewLine+
'EXACT DATE TIME=ђіЉm‚И“ъ•t'+NewLine+
'AXIS MAXIMUM AND MINIMUM=ЋІ‚МЌЕ‘е’l‚ЖЌЕЏ¬’l'+NewLine+
'VALUE=’l'+NewLine+
'DATE=“ъ•t'+NewLine+
'TIME=ЋћЉФ'+NewLine+
'LEFT AXIS=Ќ¶ЋІ'+NewLine+
'RIGHT AXIS=‰EЋІ'+NewLine+
'TOP AXIS=ЏгЋІ'+NewLine+
'BOTTOM AXIS=‰єЋІ'+NewLine+
'% BAR WIDTH=–_‚М•ќ'+NewLine+
'STYLE=ЅАІЩ'+NewLine+
'% BAR OFFSET=–_‚М€К’u'+NewLine+
'RECTANGLE=‹йЊ`'+NewLine+
'PYRAMID=ЋlЉpђЌ'+NewLine+
'INVERT. PYRAMID=“|—§ЋlЉpђЌ'+NewLine+
'CYLINDER=‰~“›'+NewLine+
'ELLIPSE=‘И‰~'+NewLine+
'ARROW=–о€у'+NewLine+
'RECT. GRADIENT=ёЮЧГЮ°ј®Э‹йЊ`'+NewLine+
'CONE=‰~ђЌ'+NewLine+
'DARK BAR 3D SIDES=3D•”‚р€Г‚­‚·‚й'+NewLine+
'BAR SIDE MARGINS=–_‚Мe‚Й—]”’‚рЋж‚й'+NewLine+
'AUTO MARK POSITION=П°¶€К’u‚МЋ©“®’Іђ®'+NewLine+
'GRADIENT=ёЮЧГЮ°ј®Э'+NewLine+
'JOIN=Њ‹Ќ‡'+NewLine+
'AUTO MARK POSITION=П°¶€К’u‚МЋ©“®’Іђ®'+NewLine+
'DATASET=ГЮ°АѕЇД'+NewLine+
'APPLY=“K—p'+NewLine+
'SOURCE=ѓ\Ѓ[ѓX'+NewLine+
'COLORS=ђF'+NewLine+
'MONOCHROME=ѓ‚ѓmѓNѓЌ'+NewLine+
'DEFAULT=ГЮМ«ЩД'+NewLine+
'2 (1 BIT)=2 (1 bit)'+NewLine+
'16 (4 BIT)=16 (4 bit)'+NewLine+
'256 (8 BIT)=256 (8 bit)'+NewLine+
'32768 (15 BIT)=32768 (15 bit)'+NewLine+
'65536 (16 BIT)=65536 (16 bit)'+NewLine+
'16M (24 BIT)=16M (24 bit)'+NewLine+
'16M (32 BIT)=16M (32 bit)'+NewLine+
'MEDIAN=’†‰›’l'+NewLine+
'WHISKER=‚Р‚°'+NewLine+
'PATTERN COLOR EDITOR=ѓpѓ^Ѓ[ѓ“‚ЖђF‚МђЭ’и'+NewLine+
'IMAGE=ѓCѓЃЃ[ѓW'+NewLine+
'BACK DIAGONAL=‰EЏг‚Є‚иЋОђь'+NewLine+
'DIAGONAL CROSS=ЋО‚ЯЊрЌ·ђь'+NewLine+
'FILL 80%=“h‚и‚В‚Ф‚µ 80%'+NewLine+
'FILL 60%=“h‚и‚В‚Ф‚µ 60%'+NewLine+
'FILL 40%=“h‚и‚В‚Ф‚µ 40%'+NewLine+
'FILL 20%=“h‚и‚В‚Ф‚µ 20%'+NewLine+
'FILL 10%=“h‚и‚В‚Ф‚µ 10%'+NewLine+
'ZIG ZAG=ѓWѓOѓUѓO'+NewLine+
'VERTICAL SMALL=ђ‚’јђь (–§)'+NewLine+
'HORIZ. SMALL=ђ…•Ѕђь (–§)'+NewLine+
'DIAG. SMALL=‰E‰є‚Є‚иЋОђь (–§)'+NewLine+
'BACK DIAG. SMALL=‰EЏг‚Є‚иЋОђь (–§)'+NewLine+
'CROSS SMALL=ЊрЌ·ђь (–§)'+NewLine+
'DIAG. CROSS SMALL=ЋО‚ЯЊрЌ·ђь (–§)'+NewLine+
'PATTERN COLOR EDITOR=ѓpѓ^Ѓ[ѓ“‚ЖђF‚МђЭ’и'+NewLine+
'OPTIONS=ѓIѓvѓVѓ‡ѓ“'+NewLine+
'DAYS=“ъ'+NewLine+
'WEEKDAYS=—j“ъ'+NewLine+
'TODAY=ЌЎ“ъ'+NewLine+
'SUNDAY=“ъ—j“ъ'+NewLine+
'TRAILING=‘OЊгЊЋ'+NewLine+
'MONTHS=”NЊЋ'+NewLine+
'LINES=ђь'+NewLine+
'SHOW WEEKDAYS=—j“ъ‚М•\Ћ¦'+NewLine+
'UPPERCASE=‘е•¶Ћљ'+NewLine+
'TRAILING DAYS=‘OЊгЊЋ‚М•\Ћ¦'+NewLine+
'SHOW TODAY=ЌЎ“ъ‚М•\Ћ¦'+NewLine+
'SHOW MONTHS=”NЊЋ‚М•\Ћ¦'+NewLine+
'UPPERCASE=‘е•¶Ћљ'+NewLine+
{'UPPERCASE=NOTVisible'+NewLine+}
'SHOW PREVIOUS BUTTON=‘OЊЋѓ{ѓ^ѓ“‚М•\Ћ¦'+NewLine+
'SHOW NEXT BUTTON=ЋџЊЋѓ{ѓ^ѓ“‚М•\Ћ¦'+NewLine+
'CANDLE WIDTH=·¬ЭДЮЩ‚М•ќ'+NewLine+
'STYLE=ЅАІЩ'+NewLine+
'STICK=–_Џу'+NewLine+
'BAR=ђьЏу'+NewLine+
'OPEN CLOSE=Ћn’lЃEЏI’l'+NewLine+
'UP CLOSE=Ќ‚’l‚МђF'+NewLine+
'DOWN CLOSE=€А’l‚МђF'+NewLine+
'SHOW OPEN=Ћn’l‚р•\Ћ¦'+NewLine+
'SHOW CLOSE=ЏI’l‚р•\Ћ¦'+NewLine+
'BORDER=g'+NewLine+
'DRAW 3D=3D'+NewLine+
'DARK 3D=3D•”‚р€Г‚­‚·‚й'+NewLine+
'EDITING=•ТЏW’†'+NewLine+
'CHART=ѓ`ѓѓЃ[ѓg'+NewLine+
'SERIES=Њn—с'+NewLine+
'DATA=ѓfЃ[ѓ^'+NewLine+
'TOOLS=ѓcЃ[ѓ‹'+NewLine+
'EXPORT=ѓGѓNѓXѓ|Ѓ[ѓg'+NewLine+
'PRINT=€уЌь'+NewLine+
'GENERAL=€к”К'+NewLine+
'AXIS=ЋІ'+NewLine+
'TITLES=ѓ^ѓCѓgѓ‹'+NewLine+
'LEGEND=–}—б'+NewLine+
'PANEL=ѓpѓlѓ‹'+NewLine+
'PAGING=ѓyЃ[ѓW'+NewLine+
'WALLS=•З'+NewLine+
'3D=3D'+NewLine+
'ADD=’З‰Б'+NewLine+
'DELETE=ЌнЏњ'+NewLine+
'TITLE=АІДЩ'+NewLine+
'CLONE=•Ўђ»'+NewLine+
'CHANGE=•ПЌX'+NewLine+
'WWW.STEEMA.COM=www.newtone.co.jp'+NewLine+
'HELP=ѓwѓ‹ѓv'+NewLine+
'CLOSE=•В‚¶‚й'+NewLine+
'SERIES=Њn—с'+NewLine+
'IMAGE=ѓCѓЃЃ[ѓW'+NewLine+
'TEECHART PRINT PREVIEW=TeeChart €уЌьѓvѓЊѓrѓ…Ѓ['+NewLine+
'PRINTER=МЯШЭА'+NewLine+
'SETUP=ђЭ’и'+NewLine+
'PRINT=€уЌь'+NewLine+
'ORIENTATION=€уЌь‚МЊь‚«'+NewLine+
'PORTRAIT=Џc'+NewLine+
'LANDSCAPE=‰Ў'+NewLine+
'MARGINS (%)=—]”’ (%)'+NewLine+
'DETAIL=ЏЪЌЧ'+NewLine+
'MORE=‚ж‚иЏЪ‚µ‚­'+NewLine+
'NORMAL=•WЏЂ'+NewLine+
'RESET MARGINS=—]”’‚МШѕЇД'+NewLine+
'VIEW MARGINS=—]”’‚М•\Ћ¦'+NewLine+
'PROPORTIONAL=Џ‰Љъ’l‚Й'+NewLine+
'TEECHART PRINT PREVIEW=TeeChart €уЌьѓvѓЊѓrѓ…Ѓ['+NewLine+
'STYLE=ЅАІЩ'+NewLine+
'CIRCLE=‰~'+NewLine+
'VERTICAL LINE=ђ‚’јђь'+NewLine+
'HORIZ. LINE=ђ…•Ѕђь'+NewLine+
'TRIANGLE=ЋOЉpЊ`'+NewLine+
'INVERT. TRIANGLE=“|—§ЋOЉpЊ`'+NewLine+
'LINE=’јђь'+NewLine+
'DIAMOND=•HЊ`'+NewLine+
'CUBE=—§•ы‘М'+NewLine+
'STAR=ђЇЊ`'+NewLine+
'BORDER=g'+NewLine+
'HORIZ. ALIGNMENT=ђ…•Ѕ•ыЊь‚М”z’u'+NewLine+
'LEFT=Ќ¶'+NewLine+
'CENTER=’†‰›'+NewLine+
'RIGHT=‰E'+NewLine+
'ROUND RECTANGLE=Љp‚рЉЫ‚­‚·‚й'+NewLine+
'ALIGNMENT=”z’u'+NewLine+
'TOP=Џг'+NewLine+
'BOTTOM=‰є'+NewLine+
'GRADIENT=ёЮЧГЮ°ј®Э'+NewLine+
'LEFT=Ќ¶'+NewLine+
'RIGHT=:‰E'+NewLine+
'TOP=Џг'+NewLine+
'BOTTOM=‰є'+NewLine+
'UNITS=’P€К'+NewLine+
'PIXELS=ѓsѓNѓZѓ‹'+NewLine+
'AXIS ORIGIN=ЋІ‚МЊґ“_'+NewLine+
'ROTATION=‰с“]'+NewLine+
'CIRCLED=ђі‰~'+NewLine+
'3 DIMENSIONS=3D'+NewLine+
'RADIUS=”јЊa'+NewLine+
'HORIZONTAL=ђ…•Ѕ'+NewLine+
'VERTICAL=ђ‚’ј'+NewLine+
'AUTO=Ћ©“®'+NewLine+
'ANGLE INCREMENT=Љp“x‚М‘ќ‰Б—К'+NewLine+
'RADIUS INCREMENT=”јЊa‚М‘ќ‰Б—К'+NewLine+
'CLOSE CIRCLE=Ћn“_‚ЖЏI“_‚МђЪ‘±'+NewLine+
'PEN=ѓyѓ“'+NewLine+
'CIRCLE=‰~'+NewLine+
'PATTERN=КЯА°Э'+NewLine+
'LABELS=ѓ‰ѓxѓ‹'+NewLine+
'ROTATED=90“x‰с“]'+NewLine+
'CLOCKWISE=ЋћЊv‰с‚и'+NewLine+
'INSIDE=“а‘¤'+NewLine+
'ROMAN=Ы°Пђ”Ћљ'+NewLine+
'HOURS=ЋћЉФ'+NewLine+
'MINUTES=•Є'+NewLine+
'SECONDS=•b'+NewLine+
//'RADIUS=”јЊa'+NewLine+
'START VALUE=ЉJЋn’l'+NewLine+
'END VALUE=ЏI—№’l'+NewLine+
'TRANSPARENCY=“§–ѕ“x'+NewLine+
'DRAW BEHIND=”w–К‚Й•`‰ж'+NewLine+
'COLOR MODE=ђF‚МЋн—Ю'+NewLine+
'STEPS=ЅГЇМЯ'+NewLine+
'RANGE=”Н€Н'+NewLine+
'PALETTE=ѓpѓЊѓbѓg'+NewLine+
'PALE=’W‚ў'+NewLine+
'STRONG=”Z‚ў'+NewLine+
'GRID SIZE=ёЮШЇДЮ»ІЅЮ'+NewLine+
'X=X'+NewLine+
'Z=Z'+NewLine+
'DEPTH=ђ[‚і'+NewLine+
'IRREGULAR=•s‹K‘Ґ'+NewLine+
'GRID=ѓOѓЉѓbѓh'+NewLine+
//'VALUE=’l'+NewLine+
'ALLOW DRAG=ѓhѓ‰ѓbѓO‰В'+NewLine+
'DRAG REPAINT=ѓhѓ‰ѓbѓO‚М•`‰ж'+NewLine+
'NO LIMIT DRAG=–іђ§ЊАѓhѓ‰ѓbѓO'+NewLine+
'VERTICAL POSITION=ђ‚’ј€К’u'+NewLine+
'LEVELS POSITION=ѓЊѓxѓ‹€К’u'+NewLine+
'LEVELS=ѓЊѓxѓ‹'+NewLine+
'NUMBER=ђ”'+NewLine+ {'NUMBER=ЊВђ”'+NewLine+}
'LEVEL=ѓЊѓxѓ‹'+NewLine+
'AUTOMATIC=Ћ©“®'+NewLine+
'COLOR EACH=ђF‚р•Є‚Ї‚й'+NewLine+
'STYLE=ЅАІЩ'+NewLine+
'SNAP=€Ъ“®ђ§ЊА'+NewLine+
'FOLLOW MOUSE=ѓ}ѓEѓX‚ЙA“®'+NewLine+
'STACK=ђП‚ЭЏd‚Л'+NewLine+
'HEIGHT 3D=3D‚МЌ‚‚і'+NewLine+
'LINE MODE=ђь‚МЋн—Ю'+NewLine+
'INVERTED=”Ѕ“]'+NewLine+
'DARK 3D=3D•”‚р€Г‚­‚·‚й'+NewLine+
'OVERLAP=µ°КЮ°ЧЇМЯ'+NewLine+
'STACK=ђП‚ЭЏd‚Л'+NewLine+
'STACK 100%=•S•Є—¦'+NewLine+
'CLICKABLE=ѓNѓЉѓbѓN‰В'+NewLine+
'OUTLINE=±іДЧІЭ'+NewLine+
'LABELS=ѓ‰ѓxѓ‹'+NewLine+
'AVAILABLE=‘I‘р‰В”\‚ИЌЂ–Ъ'+NewLine+
'SELECTED=‘I‘р‚і‚к‚ЅЌЂ–Ъ'+NewLine+
'DATASOURCE=ГЮ°Аї°Ѕ'+NewLine+
'GROUP BY=ёЮЩ°МЯ'+NewLine+
'CALC=ЊvЋZ'+NewLine+
'OF=of'+NewLine+
'SUM=a'+NewLine+
'COUNT=COUNT'+NewLine+
'HIGH=ЌЕ‘е'+NewLine+
'LOW=ЌЕЏ¬'+NewLine+
'AVG=•Ѕ‹П’l'+NewLine+
'HOUR=ЋћЉФ'+NewLine+
'DAY=“ъ'+NewLine+
'WEEK=ЏT'+NewLine+
'WEEKDAY=—j“ъ'+NewLine+
'MONTH=ЊЋ'+NewLine+
'QUARTER=Ћl”јЉъ'+NewLine+
'YEAR=”N'+NewLine+
'HOLE %=ЊЉ %'+NewLine+
'RESET POSITIONS=€К’u‚МѓЉѓZѓbѓg'+NewLine+
'MOUSE BUTTON=ПіЅОЮАЭ'+NewLine+
'MIDDLE=’†‰›'+NewLine+
'ENABLE DRAWING=•`‰ж‰В'+NewLine+
'ENABLE SELECT=‘I‘р‰В'+NewLine+
'ENHANCED=Љg’Ј'+NewLine+
'ERROR WIDTH=ґЧ°‚М•ќ'+NewLine+
'WIDTH UNITS=•ќ‚М’P€К'+NewLine+
'PERCENT=•S•Є—¦'+NewLine+
'PIXELS=ѓsѓNѓZѓ‹'+NewLine+
'RIGHT=‰E'+NewLine+
'LEFT AND RIGHT=Ќ¶‚Ж‰E'+NewLine+
'TOP AND BOTTOM=Џг‚Ж‰є'+NewLine+
'BORDER=ѓyѓ“'+NewLine+
'BORDER EDITOR=НЯЭ ґГЮЁА'+NewLine+
'SOLID=ЋАђь'+NewLine+
'DASH=”jђь'+NewLine+
'DOT=“_ђь'+NewLine+
'DASH DOT=€к“_ЌЅђь'+NewLine+
'DASH DOT DOT=“с“_ЌЅђь'+NewLine+
'DRAW ALL=‘S‚Д•`‰ж'+NewLine+
'CALCULATE EVERY=ЊvЋZ'+NewLine+
'ALL POINTS=‘S•”‚М“_'+NewLine+
'NUMBER OF POINTS=ѓ|ѓCѓ“ѓg‚Мђ”'+NewLine+
'RANGE OF VALUES=’l‚М”Н€Н'+NewLine+
'ALIGNMENT=”z’u'+NewLine+
'FIRST=ЌЕЏ‰'+NewLine+
'CENTER=’†‰›'+NewLine+
'LAST=ЌЕЊг'+NewLine+
'TEEPREVIEW EDITOR=TeePreview ґГЮЁА'+NewLine+
'ALLOW MOVE=€Ъ“®‰В'+NewLine+
'ALLOW RESIZE=ѓЉѓTѓCѓY‰В'+NewLine+
'DRAG IMAGE=ІТ°јЮ‚МДЮЧЇёЮ'+NewLine+
'AS BITMAP=ЛЮЇДПЇМЯ'+NewLine+
'SHOW IMAGE=ѓCѓЃЃ[ѓW‚М•\Ћ¦'+NewLine+
'PORTRAIT=Џc'+NewLine+
'LANDSCAPE=‰Ў'+NewLine+
'MARGINS=—]”’'+NewLine+
'SIZE=»ІЅЮ'+NewLine+
'3D %=3D %'+NewLine+
'ZOOM=ѓYЃ[ѓЂ'+NewLine+
'ELEVATION=‹ВЉp'+NewLine+
'100%=100%'+NewLine+
'HORIZ. OFFSET=ђ…•ЅµМѕЇД'+NewLine+
'VERT. OFFSET=ђ‚’јµМѕЇД'+NewLine+
'PERSPECTIVE=‰“‹ЯЊш‰К'+NewLine+
'ANGLE=Љp“x'+NewLine+
'ORTHOGONAL=’јЊр'+NewLine+
'ZOOM TEXT=Г·ЅД‚рЅЮ°С'+NewLine+
'SCALES=ѓXѓPЃ[ѓ‹'+NewLine+
'TITLE=АІДЩ'+NewLine+
'TICKS=–Ъђ·'+NewLine+
'MINOR=•›–Ъђ·'+NewLine+
'MAXIMUM=ЌЕ‘е’l'+NewLine+
'MINIMUM=ЌЕЏ¬’l'+NewLine+
'(MAX)=(max)'+NewLine+
'(MIN)=(min)'+NewLine+
'DESIRED INCREMENT=Љъ‘Т‚·‚й‘ќ‰Б—К'+NewLine+
'(INCREMENT)=(increment)'+NewLine+
'LOG BASE=‘Ођ”‚МЉођ”'+NewLine+
'LOGARITHMIC=‘Ођ”ЋІ'+NewLine+
'AUTO=Ћ©“®'+NewLine+
'CHANGE=•ПЌX'+NewLine+
'TITLE=АІДЩ'+NewLine+
'ANGLE=Љp“x'+NewLine+
'MIN. SEPARATION %=ЌЕЏ¬ЉФЉu %'+NewLine+
'VISIBLE=•\Ћ¦'+NewLine+
'MULTI-LINE=•Ўђ”Ќs'+NewLine+
'LABEL ON AXIS=ЋІѓ‰ѓxѓ‹'+NewLine+
'ROUND FIRST=Ћn“_‚Е‘µ‚¦‚й'+NewLine+
'VALUE=’l'+NewLine+
'MARK=ѓ}Ѓ[ѓJ'+NewLine+
'LABELS FORMAT=’l‚МЏ‘Ћ®'+NewLine+
'EXPONENTIAL=Ћwђ”'+NewLine+
'DEFAULT ALIGNMENT=ѓfѓtѓHѓ‹ѓg‚М”z’u'+NewLine+
'LEN=’·‚і'+NewLine+
'TICKS=–Ъђ·'+NewLine+
'INNER=“а‘¤'+NewLine+
'AT LABELS ONLY=ѓ‰ѓxѓ‹‚М‚Э'+NewLine+
'CENTERED=’†‰›‚Й”z’u'+NewLine+
'LENGTH=’·‚і'+NewLine+
'COUNT=ЊВђ”'+NewLine+
'TICKS=–Ъђ·'+NewLine+
'GRID=ѓOѓЉѓbѓh'+NewLine+
'POSITION %=€К’u %'+NewLine+
'START %=ЉJЋn %'+NewLine+
'END %=ЏI—№ %'+NewLine+
'OTHER SIDE=”Ѕ‘О‘¤'+NewLine+
'AXES=ЋІ'+NewLine+
'VISIBLE=•\Ћ¦'+NewLine+
'BEHIND=”w–К'+NewLine+
'CLIP POINTS=ёШЇЛЯЭёЮ'+NewLine+
'PRINT PREVIEW=€уЌьМЯЪЛЮ­°'+NewLine+
'ZOOM=ѓYЃ[ѓЂ'+NewLine+
'SCROLL=ѓXѓNѓЌЃ[ѓ‹'+NewLine+
'STEPS=ЅГЇМЯ'+NewLine+
'MINIMUM PIXELS=ЌЕЏ¬ѓsѓNѓZѓ‹'+NewLine+
'ALLOW=‰В'+NewLine+
'ANIMATED=±ЖТ°ј®Э'+NewLine+
'PEN=ѓyѓ“'+NewLine+
'HORIZONTAL=ђ…•Ѕ'+NewLine+
'VERTICAL=ђ‚’ј'+NewLine+
'ALLOW SCROLL=•ы–@'+NewLine+
'NONE=‚И‚µ'+NewLine+
'BOTH=—ј•ы'+NewLine+
'TEEOPENGL EDITOR=TeeOpenGL ґГЮЁА'+NewLine+
'AMBIENT LIGHT=±ЭЛЮґЭДЊх'+NewLine+
'SHININESS=–ѕ‚й‚і'+NewLine+
'FONT 3D DEPTH=3DМ«ЭД‚Мђ[‚і'+NewLine+
'ACTIVE=—LЊш'+NewLine+
'FONT OUTLINES=М«ЭД‚М±іДЧІЭ'+NewLine+
'SMOOTH SHADING=ЉЉ‚з‚©‚И‰e'+NewLine+
'LIGHT=Њх'+NewLine+
'Y=Y'+NewLine+
'INTENSITY=‹­‚і'+NewLine+
'SYMBOLS=ѓVѓ“ѓ{ѓ‹'+NewLine+
'TEXT STYLE=Г·ЅДЅАІЩ'+NewLine+
'LEGEND STYLE=–}—бЅАІЩ'+NewLine+
'VERT. SPACING=Џc•ыЊь‚МЉФЉu'+NewLine+
'SERIES NAMES=Њn—с‚М–јЏМ'+NewLine+
'SERIES VALUES=Њn—с‚М’l'+NewLine+
'LAST VALUES=ЌЕЊг‚М’l'+NewLine+
'PLAIN=•¶Ћљ—с‚М‚Э'+NewLine+
'LEFT VALUE=’l‚р‰EЉс‚№'+NewLine+
'RIGHT VALUE=’l‚рЌ¶Љс‚№'+NewLine+
'LEFT PERCENT=•S•Є—¦‚р‰EЉс‚№'+NewLine+
'RIGHT PERCENT=•S•Є—¦‚рЌ¶Љс‚№'+NewLine+
'X VALUE=X’l'+NewLine+
'PERCENT=•S•Є—¦'+NewLine+
'X AND VALUE=X’l‚Ж’l'+NewLine+
'X AND PERCENT=X’l‚Ж•S•Є—¦'+NewLine+
'CHECK BOXES=БЄЇёОЮЇёЅ'+NewLine+
'DIVIDING LINES=•ЄЉ„ђь'+NewLine+
'FONT SERIES COLOR=М«ЭД‚рЊn—сђF‚Й'+NewLine+
'POSITION OFFSET %=€К’uµМѕЇД %'+NewLine+
'MARGIN=—]”’'+NewLine+
'RESIZE CHART=€К’uЌ‡‚н‚№'+NewLine+
'LEFT=Ќ¶'+NewLine+
'TOP=Џг'+NewLine+
'WIDTH UNITS=•ќ‚М’P€К'+NewLine+
'CONTINUOUS=A‘±'+NewLine+
'POINTS PER PAGE=1НЯ°јЮ‚МОЯІЭДђ”'+NewLine+
'SCALE LAST PAGE=ЌЕЏIНЯ°јЮ‚рМЩ‚Й•\Ћ¦'+NewLine+
'CURRENT PAGE LEGEND=Њ»ЌЭ‚МНЯ°јЮ‚М–}—б'+NewLine+
'SHOW PAGE NUMBER=НЯ°јЮђ”‚М•\Ћ¦'+NewLine+
'PANEL EDITOR=КЯИЩ ґГЮЁА'+NewLine+
'BACKGROUND=”wЊi'+NewLine+
'BORDERS=g'+NewLine+
'COLOR=ђF'+NewLine+
'BACK IMAGE=”wЊiѓCѓЃЃ[ѓW'+NewLine+
'STRETCH=ѓXѓgѓЊѓbѓ`'+NewLine+
'TILE=ѓ^ѓCѓ‹'+NewLine+
'CENTER=’†‰›'+NewLine+
'BROWSE=ЋQЏЖ'+NewLine+
'INSIDE=ёЮЧМ‚М“а‘¤'+NewLine+
'WIDTH=•ќ'+NewLine+
'BEVEL INNER=“а‘¤НЮНЮЩ'+NewLine+
'BEVEL OUTER=ЉO‘¤НЮНЮЩ'+NewLine+
'LOWERED=‰љ'+NewLine+
'RAISED=“К'+NewLine+
'MARKS=ѓ}Ѓ[ѓJ'+NewLine+
'DATA SOURCE=ГЮ°Аї°Ѕ'+NewLine+
'SORT=ї°Д'+NewLine+
'CURSOR=¶°їЩ'+NewLine+
'SHOW IN LEGEND=–}—б‚р•\Ћ¦‚·‚й'+NewLine+
'FORMATS=Џ‘Ћ®'+NewLine+
'VALUES=’l'+NewLine+
'PERCENTS=•S•Є—¦'+NewLine+
'HORIZONTAL AXIS=ђ…•ЅЋІ'+NewLine+
'TOP AND BOTTOM=Џг‚Ж‰є'+NewLine+
'DATETIME=“ъ•tЏ‘Ћ®'+NewLine+
'VERTICAL AXIS=ђ‚’јЋІ'+NewLine+
'LEFT AND RIGHT=Ќ¶‚Ж‰E'+NewLine+
'DATETIME=“ъ•tЏ‘Ћ®'+NewLine+
'ASCENDING=ЏёЏ‡'+NewLine+
'DESCENDING=Ќ~Џ‡'+NewLine+
'DRAW EVERY=•\Ћ¦ЉФЉu'+NewLine+
'STYLE=ЅАІЩ'+NewLine+
'CLIPPED=ёШЇЛЯЭёЮ'+NewLine+
'ARROWS=€шЏoђь'+NewLine+
'MULTI LINE=•Ўђ”Ќs'+NewLine+
'ALL SERIES VISIBLE=‘SЊn—с‚М•\Ћ¦'+NewLine+
'VALUE=’l'+NewLine+
'PERCENT=•S•Є—¦'+NewLine+
'LABEL=ЧНЮЩ'+NewLine+
'LABEL AND PERCENT=ЧНЮЩ‚Ж•S•Є—¦'+NewLine+
'LABEL AND VALUE=ЧНЮЩ‚Ж’l'+NewLine+
'LEGEND=–}—б'+NewLine+
'PERCENT TOTAL=‘S‘М‚Й‘О‚·‚йЉ„Ќ‡'+NewLine+
'LABEL AND PERCENT TOTAL=ЧНЮЩ‚ЖЉ„Ќ‡'+NewLine+
'X VALUE=X’l'+NewLine+
'X AND Y VALUES=X’l‚ЖY’l'+NewLine+
'MANUAL=Ћи“®'+NewLine+
'RANDOM=—ђђ”'+NewLine+
'FUNCTION=ЉЦђ”'+NewLine+
'NEW=ђV‹K'+NewLine+
'EDIT=•ТЏW'+NewLine+
'DELETE=ЌнЏњ'+NewLine+
'PERSISTENT=Ћќ‘±‚·‚й'+NewLine+
'TEXT=Г·ЅД'+NewLine+
'ADJUST FRAME=МЪ°С‚ЙЌ‡‚н‚№‚й'+NewLine+
'CENTER=’†‰›'+NewLine+
'SUBTITLE=»МЮАІДЩ'+NewLine+
'SUBFOOT=»МЮМЇА-'+NewLine+
'FOOT=МЇА-'+NewLine+
'ACTIVE=—LЊш'+NewLine+
'VISIBLE WALLS=•З‚М•\Ћ¦'+NewLine+
'LEFT=Ќ¶–К'+NewLine+
'RIGHT=‰E–К'+NewLine+
'BOTTOM=‰є–К'+NewLine+
'BACK=”w–К'+NewLine+
'BORDER=g'+NewLine+
'DARK 3D=3D•”‚р€Г‚­‚·‚й'+NewLine+
'DIF. LIMIT=ѓЉѓ~ѓbѓg'+NewLine+
'LINES=ђь'+NewLine+
'ABOVE=€ИЏг'+NewLine+
'WITHIN=€И“а'+NewLine+
'BELOW=€И‰є'+NewLine+
'CONNECTING LINES=ђЪ‘±ђь'+NewLine+
'HIGH=Ќ‚‚ў'+NewLine+
'LOW=’б‚ў'+NewLine+
'PATTERN=КЯА°Э'+NewLine+
'BROWSE=ЋQЏЖ'+NewLine+
'TILED=ѓ^ѓCѓ‹'+NewLine+
'3D=3D'+NewLine+
'INFLATE MARGINS=ОЯІЭД‚МЉ®‘S•\Ћ¦'+NewLine+
'SQUARE=ђі•ыЊ`'+NewLine+
'FLAT=•Ѕ‚з'+NewLine+
'ROUND=ЉЫ'+NewLine+
'DOWN TRIANGLE=“|—§ЋOЉpЊ`'+NewLine+
'STAR=ђЇ'+NewLine+
'SMALL DOT=“_'+NewLine+
'DARK 3D=3D•”‚р€Г‚­‚·‚й'+NewLine+
'DEFAULT=ГЮМ«ЩД'+NewLine+
'GLOBAL=ёЮЫ°КЮЩ'+NewLine+
'SHAPES=Њ`Џу'+NewLine+
'BRUSH=ѓuѓ‰ѓV'+NewLine+
'GLOBAL=ёЮЫ°КЮЩ'+NewLine+
'BRUSH=ѓuѓ‰ѓV'+NewLine+
'GLOBAL=ёЮЫ°КЮЩ'+NewLine+
'DELAY=’x‰„ЋћЉФ'+NewLine+
'MSEC.=ѓ~ѓЉ•b'+NewLine+
'PERCENT=•S•Є—¦'+NewLine+
'LABEL=ЧНЮЩ'+NewLine+
'LABEL AND PERCENT=ЧНЮЩ‚Ж•S•Є—¦'+NewLine+
'LABEL AND VALUE=ЧНЮЩ‚Ж’l'+NewLine+
'LEGEND=–}—б'+NewLine+
'PERCENT TOTAL=‘S‘М‚Й‘О‚·‚йЉ„Ќ‡'+NewLine+
'X VALUE=X’l'+NewLine+
'X AND Y VALUES=X’l‚ЖY’l'+NewLine+
'MOUSE ACTION=ѓ}ѓEѓX‚М“®Ќм'+NewLine+
'MOVE=€Ъ“®'+NewLine+
'CLICK=ѓNѓЉѓbѓN'+NewLine+
'SIZE=»ІЅЮ'+NewLine+
'BRUSH=ѓuѓ‰ѓV'+NewLine+
'DRAW LINE=ђь‚М•`‰ж'+NewLine+
'EXPLODE BIGGEST=ЌЕ‘е‹ж•Є‚М•ЄЉ„'+NewLine+
'TOTAL ANGLE=‘S‘М‚МЉp“x'+NewLine+
'GROUP SLICES=ѓOѓ‹Ѓ[ѓv'+NewLine+
'VALUE=’l'+NewLine+
'LABEL=ЧНЮЩ'+NewLine+
'BELOW %=Ћw’и%–ў–ћ'+NewLine+
'BELOW VALUE=Ћw’и’l–ў–ћ'+NewLine+
'OTHER=‚»‚М‘ј'+NewLine+
'PATTERNS=КЯА°Э'+NewLine+
'DEPTH=ђ[‚і'+NewLine+
'LINE=ђь'+NewLine+
'SIZE %=»ІЅЮ'+NewLine+
'SERIES DATASOURCE TEXT EDITOR=Series DataSource Text ґГЮЁА'+NewLine+
'FIELDS=ѓtѓBЃ[ѓ‹ѓh'+NewLine+
'SOURCE=ѓ\Ѓ[ѓX'+NewLine+
'NUMBER OF HEADER LINES=ѓwѓbѓ_Ѓ[‚МЌsђ”'+NewLine+
'SEPARATOR=ѕКЯЪ°А'+NewLine+
'SERIES=Њn—с'+NewLine+
'COMMA=¶ЭП'+NewLine+
'SPACE=ЅНЯ°Ѕ'+NewLine+
'TAB=АМЮ'+NewLine+
'FILE=М§ІЩ'+NewLine+
'WEB URL=URL'+NewLine+
'LOAD=“ЗЌћ'+NewLine+
'IMAG. SYMBOL=‹•ђ”јЭОЮЩ'+NewLine+
'C LABELS=C ѓ‰ѓxѓ‹'+NewLine+
'R LABELS=R ѓ‰ѓxѓ‹'+NewLine+
'C PEN=C ѓyѓ“'+NewLine+
'R PEN=R ѓyѓ“'+NewLine+
'CIRCLE=ЉO‰~'+NewLine+
'COLOR EACH=ђF‚р•Є‚Ї‚й'+NewLine+
'FONT=ѓtѓHѓ“ѓg'+NewLine+
'STACK GROUP=ђП‚ЭЏd‚Л‚МёЮЩ°МЯ'+NewLine+
'USE ORIGIN=Њґ“_‚рЋg—p'+NewLine+
'MULTIPLE BAR=•ЎЌ‡'+NewLine+
'SIDE=•№’u'+NewLine+
'SIDE ALL=•А—сЃiЊn—с–€Ѓj'+NewLine+
'DRAWING MODE=•`‰жѓ‚Ѓ[ѓh'+NewLine+
'WIREFRAME=ѓЏѓCѓ„Ѓ['+NewLine+
'DOTFRAME=“_'+NewLine+
'SMOOTH PALETTE=КЯЪЇД‚рЉЉ‚з‚©‚Й'+NewLine+
'SIDE BRUSH=‘¤–Кѓuѓ‰ѓV'+NewLine+
'ALL RIGHTS RESERVED.=All Rights Reserved.'+NewLine+
'STEEMA SOFTWARE=NEWTONE Corp.'+NewLine+
//'WWW.STEEMA.COM=http://www.newtone.co.jp/'+NewLine+
//'VISIT OUR WEB SITE !=Visit our Web site !'+NewLine+
'VISIT OUR WEB SITE !=WebѓTѓCѓg‚Н‚±‚ї‚з!'+NewLine+
'TEECHART WIZARD=TeeChart ѓEѓBѓUЃ[ѓh'+NewLine+
'WWW.STEEMA.COM=www.newtone.co.jp'+NewLine+
'SELECT A CHART STYLE=ѓ`ѓѓЃ[ѓg‚МѓXѓ^ѓCѓ‹‚М‘I‘р'+NewLine+
'DATABASE CHART=ѓfЃ[ѓ^ѓxЃ[ѓXѓ`ѓѓЃ[ѓg'+NewLine+
'NON DATABASE CHART=”сѓfЃ[ѓ^ѓxЃ[ѓXѓ`ѓѓЃ[ѓg'+NewLine+
'SELECT A DATABASE TABLE=ѓfЃ[ѓ^ѓxЃ[ѓXѓeЃ[ѓuѓ‹‚М‘I‘р'+NewLine+
'ALIAS=ѓGѓЉѓAѓX'+NewLine+
'TABLE=ѓeЃ[ѓuѓ‹–ј'+NewLine+
'SOURCE=ѓ\Ѓ[ѓX'+NewLine+
'BORLAND DATABASE ENGINE=Borland Database Engine'+NewLine+
'MICROSOFT ADO=Microsoft ADO'+NewLine+
'SELECT THE DESIRED FIELDS TO CHART=ѓ`ѓѓЃ[ѓg‚ЙђЭ’и‚·‚йЌЂ–Ъ‚М‘I‘р'+NewLine+
'SELECT A TEXT LABELS FIELD=ѓ‰ѓxѓ‹‚Й‚µ‚Ѕ‚ўЌЂ–Ъ'+NewLine+
'CHOOSE THE DESIRED CHART TYPE=ѓ`ѓѓЃ[ѓg‚М‘I‘р'+NewLine+
'2D=2D'+NewLine+
'CHART PREVIEW=ѓ`ѓѓЃ[ѓgѓvѓЊѓrѓ…Ѓ['+NewLine+
'3D=3D'+NewLine+
'SHOW LEGEND=–}—б‚р•\Ћ¦'+NewLine+
'SHOW MARKS=П°¶‚р•\Ћ¦'+NewLine+
'COLOR EACH=ђF‚р•Є‚Ї‚й'+NewLine+
'< BACK=< –Я‚й'+NewLine+
'NEXT >=Ћџ‚Ц >'+NewLine+
'EXPORT CHART=ѓ`ѓѓЃ[ѓg‚МѓGѓNѓXѓ|Ѓ[ѓg'+NewLine+
'PICTURE=ѓsѓNѓ`ѓѓ'+NewLine+
'NATIVE=ѓlѓCѓeѓBѓu'+NewLine+
'FORMAT=Њ`Ћ®'+NewLine+
'SIZE=»ІЅЮ'+NewLine+
'KEEP ASPECT RATIO=Џc‰Ў”д‚р•Ы‚В'+NewLine+
'INCLUDE SERIES DATA=Њn—сѓfЃ[ѓ^‚рЉЬ‚Ю'+NewLine+
'FILE SIZE=ѓtѓ@ѓCѓ‹ѓTѓCѓY'+NewLine+
'SERIES=Њn—с'+NewLine+
'DELIMITER=ѓfѓЉѓ~ѓ^'+NewLine+
'XML=XML'+NewLine+
'HTML TABLE=HTML ѓeЃ[ѓuѓ‹'+NewLine+
'EXCEL=Excel'+NewLine+
'COLON=єЫЭ'+NewLine+
'CUSTOM=¶ЅАС'+NewLine+
'INCLUDE=ЉЬ‚Я‚йЌЂ–Ъ'+NewLine+
'POINT LABELS=ОЯІЭДЧНЮЩ'+NewLine+
'POINT INDEX=ОЯІЭДІЭГЮЇёЅ'+NewLine+
'HEADER=НЇАЮ°'+NewLine+
'COPY=ѓRѓsЃ['+NewLine+
'SAVE=•Ы‘¶'+NewLine+
'SEND=‘—‚й'+NewLine+
'FUNCTIONS=ЉЦђ”'+NewLine+
'ADD=Add'+NewLine+
'ADX=ADX'+NewLine+
'AVERAGE=•Ѕ‹П’l'+NewLine+
'BOLLINGER=ѓ{ѓЉѓ“ѓWѓѓЃ['+NewLine+
'COPY=ѓRѓsЃ['+NewLine+
'COUNT=COUNT'+NewLine+
'CUMULATIVE=—ЭђП'+NewLine+
'CURVE FITTING=ѓJЃ[ѓuѓtѓBѓbѓeѓBѓ“ѓO'+NewLine+
'DIVIDE=Џ¤'+NewLine+
'EXP. AVERAGE=Ћwђ”•Ѕ‹П'+NewLine+
'EXP.MOV.AVRG.=Ћwђ”€Ъ“®•Ѕ‹П'+NewLine+
'EXP.TREND=Ћwђ”ѓgѓЊѓ“ѓh'+NewLine+
'HIGH=High'+NewLine+
'LOW=Low'+NewLine+
'MACD=MACD'+NewLine+
'MOMENTUM=ѓ‚ѓЃѓ“ѓ^ѓЂ'+NewLine+
'MOMENTUM DIV=•П‰»—¦'+NewLine+
'MOVING AVRG.=€Ъ“®•Ѕ‹П'+NewLine+
'MULTIPLY=ђП'+NewLine+
'R.S.I.=R.S.I.'+NewLine+
'ROOT MEAN SQ.=“сЏж•Ѕ‹П•Ѕ•ыЌЄ'+NewLine+
'STD.DEVIATION=•WЏЂ•ОЌ·'+NewLine+
'STOCHASTIC=ѓXѓgѓLѓѓѓXѓeѓBѓNѓX'+NewLine+
'SUBTRACT=Ќ·•Є'+NewLine+
'TREND=ѓgѓЊѓ“ѓh'+NewLine+
'SOURCE SERIES=Њn—с'+NewLine+
'TEECHART GALLERY=TeeChart ѓMѓѓѓ‰ѓЉ'+NewLine+
'FUNCTIONS=ЉЦђ”'+NewLine+
'STANDARD=•WЏЂ'+NewLine+
'FINANCIAL=‹а—Z'+NewLine+
'STATS=“ќЊv'+NewLine+
'EXTENDED=Љg’Ј'+NewLine+
'OTHER=‚»‚М‘ј'+NewLine+
'DITHER=ѓfѓBѓU'+NewLine+
'REDUCTION=ЊёђF'+NewLine+
'COMPRESSION=€іЏk'+NewLine+
'LZW=LZW'+NewLine+
'RLE=RLE'+NewLine+
'NEAREST=Nearest'+NewLine+
'FLOYD STEINBERG=Floyd Steinberg'+NewLine+
'STUCKI=Stucki'+NewLine+
'SIERRA=Sierra'+NewLine+
'JAJUNI=JaJuNI'+NewLine+
'STEVE ARCHE=Steve Arche'+NewLine+
'BURKES=Burkes'+NewLine+
'NONE=‚И‚µ'+NewLine+
'WINDOWS 20=Windows 20'+NewLine+
'WINDOWS 256=Windows 256'+NewLine+
'WINDOWS GRAY=Windows Gray'+NewLine+
'MONOCHROME=ѓ‚ѓmѓNѓЌ'+NewLine+
'GRAY SCALE=ёЮЪ°Ѕ№°Щ'+NewLine+
'NETSCAPE=Netscape'+NewLine+
'QUANTIZE=Quantize'+NewLine+
'QUANTIZE 256=Quantize 256'+NewLine+
'% QUALITY=% •iЋї'+NewLine+
'GRAY SCALE=ёЮЪ°Ѕ№°Щ'+NewLine+
'PERFORMANCE=КЯМ«°ПЭЅ'+NewLine+
'QUALITY=•iЋї'+NewLine+
'SPEED=‘¬“x'+NewLine+
'COMPRESSION LEVEL=€іЏkѓЊѓxѓ‹'+NewLine+
'CHART TOOLS GALLERY=Chart Tools ѓMѓѓѓ‰ѓЉ'+NewLine+
'ANNOTATION=ѓAѓmѓeЃ[ѓVѓ‡ѓ“'+NewLine+
'AXIS ARROWS=ЋІ–о€у'+NewLine+
'COLOR BAND=ѓJѓ‰Ѓ[ѓoѓ“ѓh'+NewLine+
'COLOR LINE=ѓJѓ‰Ѓ[ѓ‰ѓCѓ“'+NewLine+
//'CURSOR=¶°їЩ'+NewLine+
'DRAG MARKS=ѓhѓ‰ѓbѓOѓ}Ѓ[ѓJ'+NewLine+
'DRAW LINE=ѓhѓЌЃ[ѓ‰ѓCѓ“'+NewLine+
'DRAGPOINT=ѓhѓ‰ѓbѓOѓ|ѓCѓ“ѓg'+NewLine+
'DRAG STYLE=ДЮЧЇёЮЅАІЩ'+NewLine+
'IMAGE=ѓCѓЃЃ[ѓW'+NewLine+
'MARK TIPS=ѓ}Ѓ[ѓJѓ`ѓbѓv'+NewLine+
'NEAREST POINT=‹Я–T“_'+NewLine+
'PAGE NUMBER=ѓyЃ[ѓWђ”'+NewLine+
'ROTATE=‰с“]'+NewLine+
'CHART TOOLS GALLERY=Chart Tools ѓMѓѓѓ‰ѓЉ'+NewLine+
'OUTLINE=g'+NewLine+
'USE Y ORIGIN=YЊґ“_‚рЋg—p'+NewLine+

'AVAILABLE LANGUAGES=——p‰В”\‚ИЊѕЊк'+NewLine+
'EXPORT DIALOG=ґёЅОЯ°Д АЮІ±ЫёЮ'+NewLine+
'SHADOW EDITOR=ј¬ДЮі ґГЮЁА'+NewLine+

'BEVEL SIZE=НЮНЮЩ»ІЅЮ'+NewLine+
'DELETE ROW=Ќs‚МЌнЏњ'+NewLine+
'VOLUME SERIES=ОЮШ­°СЊn—с'+NewLine+
'SINGLE=ѓVѓ“ѓOѓ‹'+NewLine+
'REMOVE CUSTOM COLORS=¶ЅАСђF‚МЌнЏњ'+NewLine+
'USE PALETTE MINIMUM=ЌЕЏ¬’l‚рЋg—p'+NewLine+
'STEP=ЅГЇМЯ'+NewLine+
'AXIS MAXIMUM=ЋІ‚МЌЕ‘е’l'+NewLine+
'AXIS CENTER=ЋІ‚М’†‰›'+NewLine+
'AXIS MINIMUM=ЋІ‚МЌЕЏ¬’l'+NewLine+
'DAILY (NONE)=“ъЉФ'+NewLine+
'WEEKLY=ЏTЉФ'+NewLine+
'MONTHLY=ЊЋЉФ'+NewLine+
'BI-MONTHLY=2ѓ–ЊЋ‚Й1“x'+NewLine+
'QUARTERLY=Ћl”јЉъ'+NewLine+
'YEARLY=”NЉФ'+NewLine+
//'DATETIME PERIOD=“ъЋћЛЯШµДЮ'+NewLine+
'CASE SENSITIVE=‘еЏ¬•¶Ћљ‚М‹ж•К'+NewLine+
'SQUARED=ђі•ыЊ`'+NewLine+
'GRID 3D SERIES=3DѓOѓЉѓbѓhЊn—с'+NewLine+
'DARK BORDER=g‚р€Г‚­‚·‚й'+NewLine+
'PIE SERIES=‰~Њn—с'+NewLine+
'FOCUS=М«°¶Ѕ'+NewLine+
'EXPLODE=•Є—Ј'+NewLine+
'FACTOR=—v‘f'+NewLine+
'CHART FROM TEMPLATE (*.TEE FILE)=ГЭМЯЪ°Д‚©‚зБ¬°Д‚рЌмђ¬'+NewLine+
'OPEN TEECHART TEMPLATE FILE FROM=TeeChartГЭМЯЪ°ДМ§ІЩ‚рЋџ‚©‚з‘I‘р‚µ‚Д‚­‚ѕ‚і‚ў'+NewLine+
'BINARY=КЮІЕШ'+NewLine+
'VOLUME OSCILLATOR=ОЮШ­°СђU“®'+NewLine+
'PIE SLICES=‰~ѓXѓ‰ѓCѓX'+NewLine+
'ARROW WIDTH=–о€у‚М•ќ'+NewLine+
'ARROW HEIGHT=–о€у‚МЌ‚‚і'+NewLine+
'DEFAULT COLOR=ѓfѓtѓHѓ‹ѓgђF'+NewLine+
'BALANCE=КЮЧЭЅ'+NewLine+
'OFFSET=µМѕЇД'+NewLine+
'DEFAULT BORDER=ѓfѓtѓHѓ‹ѓgg'+NewLine+
'SEPARATION=•Є—Ј'+NewLine+
'ROUND BORDER=g‚рЉЫ‚­‚·‚й'+NewLine+
'NOTHING=‚И‚µ'+NewLine+
'LEFT TRIANGLE=Ќ¶Њь‚«ЋOЉpЊ`'+NewLine+
'RIGHT TRIANGLE=‰EЊь‚«ЋOЉpЊ`'+NewLine+
'SELF STACK=’P“ЖђП‚ЭЏd‚Л'+NewLine+
'POINTER=ѓ|ѓCѓ“ѓ^'+NewLine+
'ARROW HEAD=–о€у‚Мђж’['+NewLine+
'DISTANCE=ЉФЉu'+NewLine+
'OUTLINE GRADIENT=±іДЧІЭ‚МёЮЧГЮ°ј®Э'+NewLine+
'RADIAL OFFSET=•ъЋЛ•”‚МµМѕЇД'+NewLine+
'HORIZ=ђ…•Ѕ'+NewLine+
'VERT=ђ‚’ј'+NewLine+
'NUMBER OF SAMPLE VALUES=ѓTѓ“ѓvѓ‹’l‚Мђ”'+NewLine+
'POINT COLORS=ОЯІЭД‚МђF'+NewLine+
'IGNORE NULLS=ЗЩ‚р–іЋ‹'+NewLine+
//'END POINT=ЏI“_'+NewLine+
'END POINT=ОЯІЭА'+NewLine+
'FULL REPAINT=‘S‘М‚МЌД•`‰ж'+NewLine+
'SHOW LABELS=ЧНЮЩ‚М•\Ћ¦'+NewLine+
'SIDE LINES=‘¤–К‚Мђь'+NewLine+
'SMOOTH=ЉЉ‚з‚©‚Й'+NewLine+
'COVER=ѓJѓoЃ['+NewLine+
'INTERPOLATE=•вЉФ'+NewLine+
'BOX SIZE=ОЮЇёЅ»ІЅЮ'+NewLine+
'REVERSAL AMOUNT=‹t—К'+NewLine+
'VALUE SOURCE=КЮШ­°ї°Ѕ'+NewLine+
'PERIOD=ЛЯШµДЮ'+NewLine+
'UP=±ЇМЯ'+NewLine+
'DOWN=АЮіЭ'+NewLine+
'CONSTANT=єЭЅАЭД'+NewLine+
'ACCUMULATE=—ЭђП'+NewLine+
'PERIOD 1=ЛЯШµДЮ1'+NewLine+
'PERIOD 2=ЛЯШµДЮ2'+NewLine+
'PERIOD 3=ЛЯШµДЮ3'+NewLine+
'HISTOGRAM=ЛЅДёЮЧС'+NewLine+
'EXP. LINE=Ћwђ”ЧІЭ'+NewLine+
'PERCENTAGE=•S•Є—¦'+NewLine+
'CALCULATE USING=ЊvЋZ•ы–@'+NewLine+
'EVERY NUMBER OF POINTS=ОЯІЭД–€'+NewLine+
'EVERY RANGE=”Н€Н–€'+NewLine+
'START X=ЉJЋn X'+NewLine+
'NUM. POINTS=ОЯІЭД‚Мђ”'+NewLine+
'UPPER=ЏгЊА'+NewLine+
'LOWER=‰єЊА'+NewLine+
'DEVIATION=•ОЌ·'+NewLine+
'WEIGHTED=‰БЏd'+NewLine+
'WEIGHTED BY INDEX=ІЭГЮЇёЅ‚Й‚ж‚й‰БЏd'+NewLine+
'COMPLETE R.M.S.=Љ®‘S‚И“сЏж•Ѕ‹П•Ѕ•ыЌЄ'+NewLine+
'INCLUDE NULL VALUES=ЗЩ’l‚рЉЬ‚Я‚й'+NewLine+
'WEIGHT=Џd‚Э'+NewLine+
'RESIZE PIXELS TOLERANCE=¶ЮЭДКЮ°‚М’[‚©‚з‚М‹——Ј'+NewLine+
'EDIT LEGEND=–}—б‚М•ТЏW'+NewLine+
'START AT MIN. VALUE=ЌЕЏ¬’l‚ЕЉJЋn'+NewLine+
'EXECUTE !=ЋАЌs'+NewLine+
'BAND 1=КЮЭДЮ1'+NewLine+
'BAND 2=КЮЭДЮ2'+NewLine+
'TRANSPOSE NOW=’uЉ·'+NewLine+
'TEXT ALIGNMENT=Г·ЅД‚М”z’u'+NewLine+
'CALLOUT=€шЏoђь'+NewLine+	//є°Щ±іД
'SORT BY=ї°Д'+NewLine+
'DRAW STYLE=•`‰жЅАІЩ'+NewLine+
'POINTS=ѓ|ѓCѓ“ѓg'+NewLine+
'LIGHT 0=ЧІД0'+NewLine+
'LIGHT 1=ЧІД1'+NewLine+
'LIGHT 2=ЧІД2'+NewLine+

'VIEW SERIES NAMES=Њn—с–ј‚М•\Ћ¦'+NewLine+
'NAME=–јЏМ'+NewLine+
'ZOOM ON UP LEFT DRAG=ѓAѓ“ѓYЃ[ѓЂ‚И‚µ'+NewLine+
'NO CHECK BOXES=БЄЇёОЮЇёЅ‚И‚µ'+NewLine+
'RADIO BUTTONS=ЧјЮµОЮАЭ'+NewLine+
'ONE MICROSECOND=1ѓ}ѓCѓNѓЌ•b'+NewLine+
'DIAGONAL UP=Ќ¶‰є‚©‚з‘ОЉp‚Й'+NewLine+
'DIAGONAL DOWN=Ќ¶Џг‚©‚з‘ОЉp‚Й'+NewLine+
'AUTO HIDE=Ћ©“®‚Е‰B‚·'+NewLine+
'VIEWS=ѓrѓ…Ѓ['+NewLine+
'METAL=ѓЃѓ^ѓ‹'+NewLine+
'WOOD=–Ш'+NewLine+
'STONE=ђО'+NewLine+
'CLOUDS=‰_'+NewLine+
'GRASS=‘ђ'+NewLine+
'FIRE=‰О'+NewLine+
'SNOW=ђб'+NewLine+
'SYMBOL=јЭОЮЩ'+NewLine+
'TICK LINES=–Ъђ·ђь'+NewLine+
'SLANT CUBE=ЊXЋО—§•ы‘М'+NewLine+
'INVERT. ARROW=‰єЊь‚«–о€у'+NewLine+
'INVERT. CONE=“|—§‰~ђЌ'+NewLine+
'% BAR DEPTH=–_‚М‰њЌs %'+NewLine+
'MULTIPLE PIES=•Ўђ”‚М‰~'+NewLine+
'DISABLE=–іЊш'+NewLine+
'3D GRADIENT=3DёЮЧГЮ°ј®Э'+NewLine+
'COLOR EACH SLICE=ЅЧІЅ‚МђF‚р•Є‚Ї‚й'+NewLine+
'Z DATETIME=Z “ъ•tЏ‘Ћ®'+NewLine+
'MARGIN %=—]”’ %'+NewLine+
'SHAPE INDEX=јЄ°МЯ ІЭГЮЇёЅ'+NewLine+
'CLOSED=•В‚¶‚й'+NewLine+
'FAST BRUSH=Ќ‚‘¬МЮЧј'+NewLine+
'GALLERY=·Ю¬ЧШ'+NewLine+
'INVERTED GRAY=ёЮЪ°Ѕ№°Щ”Ѕ“]'+NewLine+
'RAINBOW=“ш'+NewLine+
'GRID EVERY=ёЮШЇДЮ‚МЉФЉu'+NewLine+
'BASE LINE=ЉоЏЂђь'+NewLine+
'HIDE TRIANGLES=ЋOЉpЊ`‚р‰B‚·'+NewLine+
'HIGH-LOW=Ќ‚’l-€А’l'+NewLine+
'COLOR STYLE=ђF‚МЅАІЩ'+NewLine+
'RELATIVE TO OPEN=‘O“ъЏI’l‚Ж“–“ъЋn’l‚М”дЉr'+NewLine+
'RELATIVE TO PREVIOUS CLOSE=‘O“ъЏI’l‚Ж“–“ъЏI’l‚М”дЉr'+NewLine+
'MIRRORED=Ќ¶‰E“ь‘Ц'+NewLine+
'TEXT ANTI-ALIAS=Г·ЅД ±ЭБґІШ±Ѕ'+NewLine+
'TEXT QUOTES=Г·ЅД€ш—p•„'+NewLine+
'THEMES=ѓeЃ[ѓ}'+NewLine+
'PREVIEW=ѓvѓЊѓrѓ…Ѓ['+NewLine+
'MICROSOFT® EXCEL=Microsoft Excel'+NewLine+
'TEECHART DEFAULT=TeeChart ГЮМ«ЩД'+NewLine+
'BLUES=ђВ'+NewLine+
'COLOR PALETTE=¶Ч°КЯЪЇД'+NewLine+
'VICTORIAN=ѓrѓNѓgѓЉѓA'+NewLine+
'PASTELS=ѓpѓXѓeѓ‹'+NewLine+
'CLASSIC=ѓNѓ‰ѓVѓbѓN'+NewLine+
'MODERN=ѓ‚ѓ_ѓ“'+NewLine+
'VIEW 3D=3D•\Ћ¦'+NewLine+
'SCALE=Ѕ№°Щ'+NewLine+
'FIXED POSITION=€К’u‚рЊЕ’и'+NewLine+
'SPOT=ЅОЯЇД'+NewLine+
'SET DIRECTION=•ыЊь‚рђЭ’и'+NewLine+
'DIRECTIONS=•ыЊь'+NewLine+
//Function
'DATE PERIOD=“ъ•tЛЯШµДЮ'+NewLine+
'TIME PERIOD=ЋћЉФЛЯШµДЮ'+NewLine+
'SECOND=•b'+NewLine+
'TENSECOND=10•b'+NewLine+
'MINUTE=•Є'+NewLine+
'TWOMINUTES=2•Є'+NewLine+
'FIVEMINUTES=5•Є'+NewLine+
'TENMINUTES=10•Є'+NewLine+
'FIFTEENMINUTES=15•Є'+NewLine+
'TWENTYMINUTES=20•Є'+NewLine+
'HALFHOUR=30•Є'+NewLine+
'TWOHOURS=2ЋћЉФ'+NewLine+
'THREEHOUR=3ЋћЉФ'+NewLine+
'SIXHOUR=6ЋћЉФ'+NewLine+
'TWELVEHOUR=12ЋћЉФ'+NewLine+
'(NONE)=(‚И‚µ)'+NewLine+
//Tool
'USE SERIES Z=Њn—с‚МZЋІ‚рЋg—p'+NewLine+
'CLICK TOLERANCE=ёШЇёЊлЌ·'+NewLine+
'SELECT NEW LINES=ђV‚µ‚ўђь‚М‘I‘р'+NewLine+
'CELL=ѓZѓ‹'+NewLine+
'ROW=Ќs'+NewLine+
'COLUMN=—с'+NewLine+
'LOOP=Щ°МЯ'+NewLine+
'NO=‚И‚µ'+NewLine+
'ONE WAY=€к•ыЊь'+NewLine+
'CIRCULAR=ЏzЉВ'+NewLine+
'SERIES 2=Њn—с2'+NewLine+
'DRAW BEHIND SERIES=Њn—с‚М”w–К‚Й•`‰ж'+NewLine+
'DRAW BEHIND AXES=ЋІ‚М”w–К‚Й•`‰ж'+NewLine+
'LINEAR=ђьЊ`'+NewLine+
'SPOTLIGHT=ЅОЯЇДЧІД'+NewLine+
'THUMB=ѓTѓЂ'+NewLine+
'BACK COLOR=”wЊiђF'+NewLine+
'INITIAL DELAY=’x‰„ЋћЉФ'+NewLine+
'AUTO-REPEAT=µ°ДШЛЯ°Д'+NewLine+
'HANDLES=Љp‚М‹йЊ`'+NewLine+
'ALLOW RESIZE CHART=Б¬°Д‚МШ»ІЅЮ‰В'+NewLine+
//Dialog
'THEME=ѓeЃ[ѓ}'+NewLine+
'CHART THEME SELECTOR=Chart‚МѓeЃ[ѓ}‚М‘I‘р'+NewLine+
'DESIGN TIME OPTIONS=ђЭЊvЋћ‚МѓIѓvѓVѓ‡ѓ“'+NewLine+
'LANGUAGE=ЊѕЊк'+NewLine+
'CHART GALLERY=ѓ`ѓѓЃ[ѓgѓMѓѓѓ‰ѓЉ'+NewLine+
'ALTERNATE=Љg’Ј'+NewLine+
'MODE=У°ДЮ'+NewLine+
'CHART EDITOR=ѓ`ѓѓЃ[ѓgѓGѓfѓBѓ^'+NewLine+
'TREE MODE=ВШ°У°ДЮ'+NewLine+
'REMEMBER POSITION=€К’u‚М•Ы‘¶'+NewLine+
'REMEMBER SIZE=ѓTѓCѓY‚М•Ы‘¶'+NewLine+
'RESET=ШѕЇД'+NewLine+
'NEW CHART=ђV‚µ‚ўѓ`ѓѓЃ[ѓg'+NewLine+
'DEFAULT THEME=ГЮМ«ЩД‚МГ°П'+NewLine+
'TEECHART PRO GALLERY=TeeChart Pro ѓMѓѓѓ‰ѓЉ'+NewLine+
'NUMERIC FORMAT=ђ”’l‚МЊ`Ћ®'+NewLine+
//'NUMBER=ђ”'+NewLine+
'DECIMALS=10ђi'+NewLine+
'FIXED=ЊЕ’и'+NewLine+
'THOUSANDS=ђз'+NewLine+
//'PERCENT=•S•Є—¦'+NewLine+
'CURRENCY=’К‰Э'+NewLine+
'DATE TIME=“ъ•t'+NewLine+
'GEOGRAPHIC=’n€ж'+NewLine+
//'CUSTOM=¶ЅАС'+NewLine+

'ENTER DATE=“ъ•t“ь—Н'+NewLine+
'ENTER TIME=ЋћЉФ“ь—Н'+NewLine+
'SHOW COLORS=ђF‚М•\Ћ¦'+NewLine+
'XYZ SERIES=XYZЊn—с'+NewLine+
'SHOW X VALUES=X’l‚М•\Ћ¦'+NewLine+
'EDIT COLOR=ђF‚М•ТЏW'+NewLine+
'MAKE NULL POINT=ЗЩОЯІЭД‚МЌмђ¬'+NewLine+
'APPEND ROW=Ќs‚М’З‰Б'+NewLine+
'TEXT FONT=Г·ЅД М«ЭД'+NewLine+
'HIDE SERIES AT EDITOR=Њn—с‚М”с•\Ћ¦'+NewLine+
'CALCULATION=ЊvЋZ'+NewLine+
'GROUP=ёЮЩ°МЯ'+NewLine+
'SHOW IN THIS EDITOR=‚±‚МѓGѓfѓBѓ^‚Е•\Ћ¦'+NewLine+
'TEECHART LIGHTING=TEECHARTЏЖ–ѕ'+NewLine+
'SURFACE=»°МЄЅ'+NewLine+
'SVG OPTIONS=SVGµМЯј®Э'+NewLine+
//'BUSINESS='+NewLine+
//'CARIBE SUN='+NewLine+
//'CLEAR DAY='+NewLine+
//'DESERT='+NewLine+
//'FARM='+NewLine+
//'FUNKY='+NewLine+
//'GOLF='+NewLine+
//'HOT='+NewLine+
//'NIGHT='+NewLine+
//'PASTEL='+NewLine+
//'SEA='+NewLine+
//'SEA 2='+NewLine+
//'SUNSET=»ЭѕЇД'+NewLine+
//'TROPICAL=ДЫЛЯ¶Щ'+NewLine+
'LOAD MODE=“ЗЌћ•ы–@'+NewLine+
'APPEND=’З‰Б'+NewLine+

'CONE PERCENT=‰~ђЌ‚М•S•Є—¦'+NewLine+
'GRADIENT DIRECTION=ёЮЧГЮ°ј®Э‚М•ыЊь'+NewLine+
'BRUSH BACK CLEAR=МЮЧј‚М”wЊi‚рёШ±'+NewLine+
'ROWS=Ќs'+NewLine+
'COLUMNS=—с'+NewLine+

'DATATABLE EDITOR=ГЮ°АГ°МЮЩ ґГЮЁА'+NewLine+
'FILTERS=МЁЩА'+NewLine+
'SCALED=Ѕ№°Щ'+NewLine+
'ANTI-ALIAS LINES=±ЭБґІШ±Ѕ ЧІЭ'+NewLine+
'LEGEND SYMBOL EDITOR=–}—бјЭОЮЩ ґГЮЁА'+NewLine+

'PERIOD RANGE=ѓsѓЉѓIѓh‚М”Н€Н'+NewLine+

'SAMPLES=ѓTѓ“ѓvѓ‹'+NewLine+
'CLIP TEXT=ёШЇЛЯЭёЮ'+NewLine+
'ANTI-ALIAS=±ЭБґІШ±Ѕ'+NewLine+
'TREAT NULLS=ЗЩ‚МЋж€µ'+NewLine+
'DONT PAINT=•`‰ж‚µ‚И‚ў'+NewLine+
'SKIP=ѓXѓLѓbѓv'+NewLine+
'IGNORE=–іЋ‹'+NewLine+

'SCROLL INVERTED=‹tѓXѓNѓЌЃ[ѓ‹'+NewLine+

'BANNER=ѓoѓiЃ['+NewLine+
'SCROLL DELAY=ЅёЫ°Щ’x‰„'+NewLine+
'BLINK DELAY ON=“_–Е’x‰„ѓIѓ“'+NewLine+
'BLINK DELAY OFF=“_–Е’x‰„ѓIѓt'+NewLine+
'SCROLL DIRECTION=ЅёЫ°Щ‚М•ыЊь'+NewLine+
'BLINK=“_–Е'+NewLine+
'RIGHT TO LEFT=‰E‚©‚зЌ¶‚Ц'+NewLine+
'LEFT TO RIGHT=Ќ¶‚©‚з‰E‚Ц'+NewLine+
'HEXAGON=ZЉpЊ`'+NewLine+
'VIEW=•\Ћ¦'+NewLine+
'VIEW SERIES GROUPS=Њn—сѓOѓ‹Ѓ[ѓv‚М•\Ћ¦'+NewLine+
'PLANE=•Ѕ–К'+NewLine+
'FILLED=“h‚и‚В‚Ф‚µ'+NewLine+
'INDEX=ІЭГЮЇёЅ'+NewLine+
'UP TO VALUE=‚±‚М’l‚Ь‚Е'+NewLine+
'EMPTY=‚И‚µ'+NewLine+
'DENSITY=–§“x'+NewLine+
'AT SEGMENTS=ѓZѓOѓЃѓ“ѓg'+NewLine+
'FONT COLOR LEVEL=М«ЭД‚МђFЪНЮЩ'+NewLine+
'ANTI OVERLAP=Џd‚Л‚И‚ў'+NewLine+
'AT BOTTOM=‰є‚Й'+NewLine+
'MOUSE=ѓ}ѓEѓX'+NewLine+
'SCOPE SIZE=Ѕє°МЯ»ІЅЮ'+NewLine+
'SCOPE STYLE=Ѕє°МЯЅАІЩ'+NewLine+
'SCOPE=ѓXѓRЃ[ѓv'+NewLine+
'SCOPE ONLY=ѓXѓRЃ[ѓv‚М‚Э'+NewLine+
'CAMERA=ѓJѓЃѓ‰'+NewLine+
'SNAP STYLE=ЅЕЇМЯЅАІЩ'+NewLine+
'CALCULATE=ЊvЋZ'+NewLine+
'DISPLAY=•\Ћ¦'+NewLine+
'POLYNOMY=‘ЅЌЂЋ®'+NewLine+
'DEGREE=Ћџђ”'+NewLine+
'HORIZ. PARALLEL=ђ…•Ѕ•А—с'+NewLine+
'VERT. PARALLEL=ђ‚’ј•А—с'+NewLine+
'EXCEL FILE=ExcelМ§ІЩ'+NewLine+
'WORKSHEET=Ь°ёј°Д'+NewLine+
'VALUES RANGE=’l‚М”Н€Н'+NewLine+
'FROM=‚©‚з'+NewLine+
'TO=‚Ь‚Е'+NewLine+
'LABELS RANGE=ЧНЮЩ‚М”Н€Н'+NewLine+
'FADE=МЄ°ДЮ'+NewLine+
'FADE IN=МЄ°ДЮІЭ'+NewLine+
'FADE OUT=МЄ°ДЮ±іД'+NewLine+
'SHOW ALL LABELS=‘S‚Д‚Мѓ‰ѓxѓ‹‚М•\Ћ¦'+NewLine+

'SERIES GROUPS=Њn—сѓOѓ‹Ѓ[ѓv'+NewLine+
'AUTO SCALE AXIS=ЋІ‚МЋ©“®Ѕ№°Щ'+NewLine+
'NO PAGES=НЯ°јЮ‚И‚µ'+NewLine+
'BACK IMAGE INSIDE=”wЊiІТ°јЮ‚рёЮЧМ‚М“а‘¤‚Ц'+NewLine+
'TEXT ALIGN=”z’u'+NewLine+
'SERIES TITLE=Њn—с‚МАІДЩ'+NewLine+
'PERCENT RELATIVE=‘Љ‘О•S•Є—¦'+NewLine+
'VERT. MARGIN=ђ‚’ј‚М—]”’'+NewLine+
'POINT SIZE=ОЯІЭД»ІЅЮ'+NewLine+

'PASPARTOU=—]”’'+NewLine+
'GOLD=‹а'+NewLine+
'SILVER=‹в'+NewLine+
'CHERRY=ѓ`ѓFѓЉЃ['+NewLine+
'PINE=ѓpѓCѓ“'+NewLine+
'CHANGE COLOR=ђF‚М•ПЌX'+NewLine+
'LEGEND EVERY=–}—б–€'+NewLine+
'CUSTOM PALETTES=¶ЅАСКЯЪЇД'+NewLine+
//'WIN. XP='+NewLine+
//'MAC OS='+NewLine+
//'WIN. VISTA='+NewLine+
'OPERA=ѓIѓyѓ‰'+NewLine+
'WARM=ѓEѓHЃ[ѓЂ'+NewLine+
'COOL=ѓNЃ[ѓ‹'+NewLine+
'INVERT=”Ѕ“]'+NewLine+
'HIDE CELLS=ѕЩ‚р”с•\Ћ¦'+NewLine+
'BANDS PEN=‘Сѓyѓ“'+NewLine+
'MOUSE WHEEL ZOOM=ПіЅОІ°Щ‚МЅЮ°С'+NewLine+
'ZOOM %=ѓYЃ[ѓЂ %'+NewLine+
//'HIDE DELAY=’x‰„ЋћЉФ‚М”с•\Ћ¦'+NewLine+
'HIDE DELAY=•\Ћ¦‰рЏњЋћЉФ'+NewLine+

'RESET POSITION=€К’u‚МѓЉѓZѓbѓg'+NewLine+

'CALLOUT LEG SIZE=€шЏoђь‚М’·‚і'+NewLine+
'VERTICAL CENTER CALLOUT=€шЏoђь‚рђ‚’ј’†‰›‚Й'+NewLine+
'INERTIA=Љµђ«'+NewLine+
'ACCELERATION=‰Б‘¬“x'+NewLine+
'MAX. STEP=ЌЕ‘еЅГЇМЯ'+NewLine+
'THUMB 1=ѓTѓЂ 1'+NewLine+
'THUMB 2=ѓTѓЂ 2'+NewLine+
'THUMB 3=ѓTѓЂ 3'+NewLine+
'THUMB 4=ѓTѓЂ 4'+NewLine+
'BOUNDS=‹«ЉE'+NewLine+
'INFO=Џо•с'+NewLine+
'TEXT EDITOR=Г·ЅД ґГЮЁА'+NewLine+
'LOAD..=“ЗЌћ..'+NewLine+

'ITALIC=ЋО‘М'+NewLine+
'BOLD=‘ѕЋљ'+NewLine+
'STRIKEOUT=Ћж‚иЏБ‚µђь'+NewLine+
'UNDERLINE=‰єђь'+NewLine+

'SUBGRADIENT=»МЮёЮЧГЮ°ј®Э'+NewLine+

'TILT=ЊXЋО'+NewLine+
'FILE NAME=ѓtѓ@ѓCѓ‹–ј'+NewLine+

'PLAY=ЌДђ¶'+NewLine+
'IMAGE TOOL=ІТ°јЮВ°Щ'+NewLine+
'WALL=•З'+NewLine+
'MSEC PER FRAME=ѓ~ѓЉ•b/ѓtѓЊЃ[ѓЂ'+NewLine+

//'HIGHEST=ЌЕ‚аЌ‚‚ў'+NewLine+
//'VERY HIGH=‚ж‚иЌ‚‚ў'+NewLine+
//'MEDIUM=’†ЉФ'+NewLine+
'RECORD=^‰ж'+NewLine+

'STOP=’вЋ~'+NewLine+
'MIRROR ANGLES=‹ѕ'+NewLine+
'XML DATA=XMLѓfЃ[ѓ^'+NewLine+

'BLUR=‚Ъ‚©‚µ'+NewLine+
'CLIP=ёШЇЛЯЭёЮ'+NewLine+
'SPACING=ЉФЉu'+NewLine+
'LINE STYLE=ђь‚МЅАІЩ'+NewLine+
'NODES=ѓmЃ[ѓh'+NewLine+
'BUY=”ѓ‚ў'+NewLine+
'SELL=”„‚и'+NewLine+
'FILTER=МЁЩА'+NewLine+
'SEPARATION %=ЉФЉu %'+NewLine+
'DIGITAL FONT=ГЮјЮАЩМ«ЭД'+NewLine+
'MARKERS=ѓ}Ѓ[ѓJ'+NewLine+
'OUTER=ЉO‘¤'+NewLine+
'VALUE AREA=’l‚М”Н€Н'+NewLine+
'MAX. INDICATOR=ЌЕ‘еІЭјЮ№°А'+NewLine+
'HAND=ђj'+NewLine+
'MINOR TICKS=•›–Ъђ·'+NewLine+
'GREEN LINE=—Ођь'+NewLine+
'RED LINE=ђФђь'+NewLine+
'LABELS INSIDE=ЧНЮЩ‚р“а‘¤‚Й'+NewLine+
'ROTATE LABELS=ЧНЮЩ‚М‰с“]'+NewLine+
'HAND DISTANCE=ђj‚МЉФЉu'+NewLine+
'HAND OFFSET=ђj‚МµМѕЇД'+NewLine+
'MAP=ѓ}ѓbѓv'+NewLine+
'WORLD=ђўЉE'+NewLine+
'AFRICA=ѓAѓtѓЉѓJ'+NewLine+
'ASIA=ѓAѓWѓA'+NewLine+
'AUSTRALIA=ѓIЃ[ѓXѓgѓ‰ѓЉѓA'+NewLine+
'CENTRAL AMERICA=’†‰›ѓAѓЃѓЉѓJ'+NewLine+
'EUROPE=ѓ€Ѓ[ѓЌѓbѓp'+NewLine+
'EUROPE 15=ѓ€Ѓ[ѓЌѓbѓp 15'+NewLine+
'EUROPE 27=ѓ€Ѓ[ѓЌѓbѓp 27'+NewLine+
'SPAIN=ѓXѓyѓCѓ“'+NewLine+
'MIDDLE EAST=’†“Њ'+NewLine+
'NORTH AMERICA=–kѓAѓЃѓЉѓJ'+NewLine+
'SOUTH AMERICA=“мѓAѓЃѓЉѓJ'+NewLine+
'USA=ѓAѓЃѓЉѓJ'+NewLine+
'USA HAWAII ALASKA=±ТШ¶ КЬІ ±ЧЅ¶'+NewLine+
'SECTORS=ѓZѓNѓ^'+NewLine+
'TRACKS=ѓgѓ‰ѓbѓN'+NewLine+

//Tool
'FIBONACCI STYLE=МЁОЮЕЇБ ЅАІЩ'+NewLine+
'ARCS=ЊК'+NewLine+
'FANS=ђо'+NewLine+
'TRENDLINE=ѓgѓЊѓ“ѓhѓ‰ѓCѓ“'+NewLine+
'REMOVE=ЌнЏњ'+NewLine+
'DRAW LABELS=ѓ‰ѓxѓ‹‚М•`‰ж'+NewLine+
'ANIMATE !=±ЖТ°ј®Э !'+NewLine+
'TRANSPOSE !=’uЉ· !'+NewLine+
'LINK=ѓЉѓ“ѓN'+NewLine+
'HINT=ѓqѓ“ѓg'+NewLine+
//Editor
'PAGENUMTOOLEDIT=НЯ°јЮђ” В°ЩґГЮЁА'+NewLine+
'SHOW BUTTONS=ѓ{ѓ^ѓ“‚М•\Ћ¦'+NewLine+
'BUTTON WIDTH=ѓ{ѓ^ѓ“‚М•ќ'+NewLine+
'ENABLED BUTTON=—LЊш‚Иѓ{ѓ^ѓ“'+NewLine+
'DISABLED BUTTON=–іЊш‚Иѓ{ѓ^ѓ“'+NewLine+
//Export
'COMPILE=ѓRѓ“ѓpѓCѓ‹'+NewLine+
'PREVIEW AFTER COMPILE=ѓRѓ“ѓpѓCѓ‹Њг‚МѓvѓЊѓrѓ…Ѓ['+NewLine+
'TEMPORARY FOLDER=ѓeѓ“ѓ|ѓ‰ѓЉѓtѓHѓ‹ѓ_'+NewLine+
'DISABLED BUTTON=–іЊш‚Иѓ{ѓ^ѓ“'+NewLine+
'PATH TO ADOBE FLEX COMPILER=Adobe Flex ѓRѓ“ѓpѓCѓ‰‚МѓpѓX'+NewLine+
'DELETE TEMPORARY FILES AFTER COMPILATION=ѓRѓ“ѓpѓCѓ‹Њг‚Йѓeѓ“ѓ|ѓ‰ѓЉѓtѓ@ѓCѓ‹‚рЌнЏњ'+NewLine+
'EMBEDDED IMAGES=ѓCѓЃЃ[ѓW‚М–„‚ЯЌћ‚Э'+NewLine+

'GRADIENT BRIGHT=ёЮЧГЮ°ј®Э‚М‹P“x'+NewLine+

'REGION=—М€ж'+NewLine+
'PERCENT FONT=ѓtѓHѓ“ѓg‚М•S•Є—¦'+NewLine+
'PERCENT SIZE=ѓTѓCѓY‚М•S•Є—¦'+NewLine+
'RENAME=ШИ°С'+NewLine+
'ANTIALIAS=ѓAѓ“ѓ`ѓGѓCѓЉѓAѓX'+NewLine+
'CURRENT=ѓJѓЊѓ“ѓg'+NewLine+
'FADE !=МЄ°ДЮ !'+NewLine+
'FULL SCREEN !=‘S‰ж–К !'+NewLine+

'USE SERIES FORMAT=Њn—с‚МЊ`Ћ®‚рЋg—p'+NewLine+
'VALUE FORMAT=’l‚МЊ`Ћ®'+NewLine+
'SPOT LIGHT=ЅОЯЇДЧІД'+NewLine+
'FONTS=ѓtѓHѓ“ѓg'+NewLine+
//TeeEdiGene.pas - TFormTeeGeneral.FillFonts
'DEPTH AXIS=‰њЋІ'+NewLine+
'DEPTH TOP AXIS=‰њЋІ(Џг)'+NewLine+
'FOOTER=МЇА-'+NewLine+
'LEGEND TITLE=–}—бѓ^ѓCѓgѓ‹'+NewLine+
'SUBFOOTER=»МЮМЇА-'+NewLine+
'CUSTOM AXIS=ѓJѓXѓ^ѓЂЋІ'+NewLine+

{AX 5.0.4}
'COLOR EACH LINE=ђь‚МђF‚р•Є‚Ї‚й'+NewLine+
'SUBFOOT=ѓTѓuѓtѓbѓ^Ѓ['+NewLine+
'FOOT=ѓtѓbѓ^Ѓ['+NewLine+
'RADIAL=•ъЋЛЏу‚Й'+NewLine+
'BUTTON=ѓ{ѓ^ѓ“'+NewLine+
'ALL=‘S‚Д'#13

{$IFDEF TEEOCX}
+
{ADO Editor}
'TEECHART PRO -- SELECT ADO DATASOURCE=TeeChart Pro -- ADOѓfЃ[ѓ^ѓ\Ѓ[ѓX‚М‘I‘р'+NewLine+
'CONNECTION=ђЪ‘±'+NewLine+
'DATASET=ѓfЃ[ѓ^ѓZѓbѓg'+NewLine+
'TABLE=ѓeЃ[ѓuѓ‹'+NewLine+
'SQL=SQL'+NewLine+
'SYSTEM TABLES=ѓVѓXѓeѓЂѓeЃ[ѓuѓ‹'+NewLine+
'LOGIN PROMPT=ЫёЮІЭ МЯЫЭМЯД'+NewLine+
'SELECT=‘I‘р'+NewLine+
{Import dialogue}
'TEECHART IMPORT=TeeChart ѓCѓ“ѓ|Ѓ[ѓg'+NewLine+
'IMPORT CHART FROM=ѓCѓ“ѓ|Ѓ[ѓgѓ`ѓѓЃ[ѓgЏкЏЉ'+NewLine+
'IMPORT NOW=ѓCѓ“ѓ|Ѓ[ѓg'+NewLine+
{Property page}
'EDIT CHART=ѓ`ѓѓЃ[ѓg‚М•ТЏW'#13
{$ENDIF}
;
  end;
end;

Procedure TeeCreateJapanese2;
begin
  if Assigned(TeeJapaneseLanguage) then
  begin
    TeeJapaneseLanguage.Text:=TeeJapaneseLanguage.Text+
// v9
'TEETH=Ћ•'+NewLine+
'JAW=Љ{'+NewLine+
'LIPS=ђO'+NewLine+
'EMBOSS=ѓGѓ“ѓ{ѓX'+NewLine+
'MARGINSEDITOR=—]”’ѓGѓfѓBѓ^'+NewLine+
'SMOOTHED=ЉЉ‚з‚©‚Й'+NewLine+
'50%=50%'+NewLine+
'FROM X=X‚©‚з'+NewLine+
'FROM Y=Y‚©‚з'+NewLine+
'TO X=X‚Ь‚Е'+NewLine+
'TO Y=Y‚Ь‚Е'+NewLine+
'DRAW 2D=2D•`‰ж'+NewLine+
'PERCENT BODY=•S•Є—¦ѓ{ѓfѓB'+NewLine+
'CROATIAN,36=Croatian,36'+NewLine+
'MALAYSIAN,35=Malaysian,35'+NewLine+
'CROATIAN=Croatian'+NewLine+
'MALAYSIAN=Malaysian'+NewLine+
'AXISBREAKSEDITOR=ЋІЌЧ•ЄѓGѓfѓBѓ^'+NewLine+
'BREAKS=ЌЧ•Є'+NewLine+
'GAP=·Ю¬ЇМЯ'+NewLine+
'0X0=0X0'+NewLine+
'RELATIVE GRADIENT=‘Љ‘ОёЮЧГЮ°ј®Э'+NewLine+
'LOCATION=€К’u'+NewLine+
'MARKS ON BAR=КЮ°Џг‚ЙП°¶‚р•\Ћ¦'+NewLine+
'DPI=DPI'+NewLine+
'PATTERN EDITOR=ѓpѓ^Ѓ[ѓ“ ѓGѓfѓBѓ^'+NewLine+
'CANDLE DEPTH=·¬ЭДЮЩ‚Мђ[‚і'+NewLine+
'ANIMATIONS=ѓAѓjѓЃЃ[ѓVѓ‡ѓ“'+NewLine+
'V=V'+NewLine+
'LCD=LCD'+NewLine+
'LED=LED'+NewLine+
'FACEBRUSH=–Кѓuѓ‰ѓV'+NewLine+
'DISPLAY ROTATION ANGLE=•\Ћ¦‚·‚й‰с“]Љp“x'+NewLine+
'DISPLAY TOTAL ANGLE=•\Ћ¦‚·‚й‘S‘М‚МЉp“x'+NewLine+
'COMMON PROPERTIES=‹¤’К‚М“Бђ«'+NewLine+
'TARGET=А°№ЮЇД'+NewLine+
'TRIGGER=”­ђ¶'+NewLine+
'CUSTOMLEGENDTOOLEDITOR=ѓJѓXѓ^ѓЂ–}—бѓcЃ[ѓ‹ ѓGѓfѓBѓ^'+NewLine+
'COL COUNT=—сђ”'+NewLine+
'ROW COUNT=Ќsђ”'+NewLine+
'FIXED COLS=ЊЕ’и—с'+NewLine+
'FIXED ROWS=ЊЕ’иЌs'+NewLine+
'SIZEBY=ѓTѓCѓY'+NewLine+
'RETRACEMENT=ѓЉѓgѓЊЃ[ѓXѓЃѓ“ѓg'+NewLine+
'C:\TMP\=C:\Tmp\'+NewLine+
'E:\PROGRAM FILES\FLEX_SDK_3\BIN=C:\Program Files\Flex_SDK_3\Bin'+NewLine+
'RENDER=•`‰ж'+NewLine+
'BEHIND GRID=ѓOѓЉѓbѓh‚М”w–К'+NewLine+
'HISTORICAL UNZOOM=—љ—р±ЭЅЮ°С'+NewLine+
'ALL FONTS=‘SМ«ЭД'+NewLine+
'AMOUNT=—К'+NewLine+
'DIFFUSE=•ъЋU'+NewLine+
'SPECULAR=”ЅЋЛ'+NewLine+
'CUT OFF=ЋХЊх'+NewLine+
'EXPONENT=ЋХЊхЋwђ”'+NewLine+
'RENDERER=•`‰ж'+NewLine+
'X(X)=X(X)'+NewLine+
'Y(Y)=Y(Y)'+NewLine+
'Z(Z)=Z(Z)'+NewLine+
'SORT 2=SORT 2'+NewLine+
'GDI+ EDITOR=GDI+ ѓGѓfѓBѓ^'+NewLine+
'WIN. XP=Win. XP'+NewLine+
'MAC OS=MacOS'+NewLine+
'WIN. VISTA=Win. Vista'+NewLine+
'BLACKISBACK=BlackIsBack'+NewLine+
'AXIS INSIDE=ЋІ‚р“а‘¤‚Й•\Ћ¦'+NewLine+
'ACTIVE CENTER=’†‰›‘ЂЌм‚р—LЊш'+NewLine+
'HIGHLIGHT=КІЧІД'+NewLine+
'HTTP://WWW.STEEMA.COM=http://www.newtone.co.jp/'+NewLine+
'FUNCTION STYLE=ЉЦђ”ЅАІЩ'+NewLine+
'VOLUME=ОЮШ­°С'+NewLine+
'MOUSE CURSOR EDITOR=ѓ}ѓEѓXѓJЃ[ѓ\ѓ‹ ѓGѓfѓBѓ^'+NewLine+
'EDITOR FONT=ѓGѓfѓBѓ^‚МѓtѓHѓ“ѓg'+NewLine+
'BEVEL PERCENTAGE=НЮНЮЩ‚М•S•Є—¦'+NewLine+
'EDGE STYLE=ґЇјЮЅАІЩ'+NewLine+
'CURVED=‹Иђь'+NewLine+
'STACKING=ђП‚ЭЏd‚Л'+NewLine+
'SIGNAL=јёЮЕЩ'+NewLine+
'ANIMATION EDITOR=ѓAѓjѓЃЃ[ѓVѓ‡ѓ“ ѓGѓfѓBѓ^'+NewLine+
'ADD ANIMATION GROUP=ADD ANIMATION GROUP'+NewLine+
'PAUSE=€кЋћ’вЋ~'+NewLine+
'NEXT FRAME=Ћџ‚МѓtѓЊЃ[ѓЂ'+NewLine+
'ADD ANIMATION=ѓAѓjѓЃЃ[ѓVѓ‡ѓ“‚М’З‰Б'+NewLine+
'INSERT=‘}“ь'+NewLine+
'DUPLICATE=•Ўђ»'+NewLine+
'CHART ANIMATIONS GALLERY=ѓ`ѓѓЃ[ѓg ѓAѓjѓЃЃ[ѓVѓ‡ѓ“ ѓMѓѓѓ‰ѓЉ'+NewLine+
'2D(2)=2D(2)'+NewLine+
'3D(3)=3D(3)'+NewLine+
'3D(D)=3D(D)'+NewLine+
'URL(W)=URL(W)'+NewLine+
'EMBOSS EDITOR=ѓGѓ“ѓ{ѓX ѓGѓfѓBѓ^'+NewLine+
'ENCODING=ѓGѓ“ѓRЃ[ѓfѓBѓ“ѓO'+NewLine+
'XML ENCODING=XML ѓGѓ“ѓRЃ[ѓfѓBѓ“ѓO'+NewLine+
'ASCII=ASCII'+NewLine+
'BIG ENDIAN UNICODE=Unicode Big Endian'+NewLine+
'UNICODE=Unicode'+NewLine+
'UTF-7=UTF-7'+NewLine+
'UTF-8=UTF-8'+NewLine+
'WINDOWS-1252=WINDOWS-1252'+NewLine+
'ISO-8859-1=ISO-8859-1'+NewLine+
'UTF-16=UTF-16'+NewLine+
'BEST=ЌЕЌ‚'+NewLine+
'ACCELERATOR DECELERATOR=AC'+NewLine+
'ALLIGATOR=ѓAѓЉѓQЃ[ѓ^Ѓ['+NewLine+
'ATR=ATR'+NewLine+
'AWESOME OSCILLATOR=ѓIЃ[ѓTѓЂЃEѓIѓVѓЊЃ[ѓ^'+NewLine+
'CCI=CCI'+NewLine+
'CLV=CLV'+NewLine+
'GATOR OSCILLATOR=ѓQЃ[ѓ^Ѓ[ЃEѓIѓVѓЊЃ[ѓ^'+NewLine+
'KURTOSIS=ђл“x'+NewLine+
'MONEY FLOW=ѓ}ѓlЃ[ѓtѓЌЃ['+NewLine+
'OBV=OBV'+NewLine+
'PERCENTAGE CHANGE=‘ќЊё—¦'+NewLine+
'PVO=PVO'+NewLine+
'RVI=RVI'+NewLine+
'SAR=SAR'+NewLine+
'SKEWNESS=c“x'+NewLine+
'SLOPE=ѓXѓЌЃ[ѓv'+NewLine+
'SMOOTHED MOVING AVERAGE=•ЅЉЉ€Ъ“®•Ѕ‹П'+NewLine+
'ACE=ѓGЃ[ѓX'+NewLine+
'BUSINESS=ѓrѓWѓlѓX'+NewLine+
'CARIBE SUN=ѓJѓЉѓu‚М‘ѕ—z'+NewLine+
'CLEAR DAY=ѓNѓЉѓAѓfѓC'+NewLine+
'DESERT=Ќ»”™'+NewLine+
'FARM=”_Џк'+NewLine+
'FUNKY=ѓtѓ@ѓ“ѓLЃ['+NewLine+
'GOLF=ѓSѓ‹ѓt'+NewLine+
'HOT=ѓzѓbѓg'+NewLine+
'NIGHT=–й'+NewLine+
'PASTEL=ѓpѓXѓeѓ‹'+NewLine+
'SEA=ЉC'+NewLine+
'SEA 2=ЉC 2'+NewLine+
'SUNSET=ѓTѓ“ѓZѓbѓg'+NewLine+
'TROPICAL=ѓgѓЌѓsѓJѓ‹'+NewLine+
'TERNARY STYLE=ЋOЉpЅАІЩ'+NewLine+
'VERTEX TITLE A=’ё“_АІДЩ A'+NewLine+
'VERTEX TITLE B=’ё“_АІДЩ B'+NewLine+
'VERTEX TITLE C=’ё“_АІДЩ C'+NewLine+
'POINT=ѓ|ѓCѓ“ѓg'+NewLine+
'BUBBLE=–A'+NewLine+
'VALUES BUBBLE=’lҐ–A'+NewLine+
'VALUES BUBBLE WEIGHT=’lҐ–AҐЏd‚Э'+NewLine+
'BUBBLE WEIGHT=–AҐЏd‚Э'+NewLine+
'COLOR EACH POINT=ђF‚р•Є‚Ї‚й'+NewLine+
'TILING STYLE=АІЩ ЅАІЩ'+NewLine+
'PALETTE STEPS=ѓpѓЊѓbѓg‚МѓXѓeѓbѓv'+NewLine+
'SLICE  DICE=ЅЧІЅ&АЮІЅ'+NewLine+
'STRIP=ЅДШЇМЯ'+NewLine+
'HIGHEST=ЌЕЌ‚•iЋї'+NewLine+
'VERY HIGH=Ќ‚•iЋї'+NewLine+
'MEDIUM=’†'+NewLine+
'WWW.WEB3D.ORG=www.web3d.org'+NewLine+
'RUN VIEWER=ЛЮ­°±°‚МЋАЌs'+NewLine+
'TREEMAP=ѓcѓЉЃ[ѓ}ѓbѓv'+NewLine+
'ERROR POINT=ѓGѓ‰Ѓ[ѓ|ѓCѓ“ѓg'+NewLine+
'ERROR POINT3D=3D ѓGѓ‰Ѓ[ѓ|ѓCѓ“ѓg'+NewLine+
'TERNARY=ЋOЉp'+NewLine+
'KNOBGAUGE=ѓmѓuѓQЃ[ѓW'+NewLine+
'COMPILE WITH DEBUG=ѓfѓoѓbѓO•t‚«‚ЕѓRѓ“ѓpѓCѓ‹'+NewLine+
'STATIC RUNTIME LIBRARIES=ђГ“Iѓ‰ѓ“ѓ^ѓCѓЂѓ‰ѓCѓuѓ‰ѓЉ'+NewLine+
'CREATE TREE OF FLASH OBJECTS=FlashѓIѓuѓWѓFѓNѓg‚МѓcѓЉЃ[‚рЌмђ¬'+NewLine+
'ANTI-ALIASED FONTS=ѓAѓ“ѓ`ѓGѓCѓЉѓAѓX ѓtѓHѓ“ѓg'+NewLine+
'ADVANCED=Ќ‚“x'+NewLine+
'X AND TEXT=X’l‚ЖГ·ЅД'+NewLine+
'SIZE BY=»ІЅЮ'+NewLine+
'CHART RECT=Б¬°Д‹йЊ`'+NewLine+
'SERIES MARKS=Њn—сП°¶'+NewLine+
'SERIES POINTER=Њn—сОЯІЭД'+NewLine+
'SUB TITLE=»МЮНЇАЮ°'+NewLine+
'SUB FOOT=»МЮМЇА°'+NewLine+
'AXIS TITLE=ЋІАІДЩ'+NewLine+
'MOUSE OVER=ПіЅµ°КЮ°'+NewLine+
'MOUSE CLICK=ПіЅёШЇё'+NewLine+
'LEFT ERROR=Ќ¶ґЧ°'+NewLine+
'RIGHT ERROR=‰EґЧ°'+NewLine+
'TOP ERROR=ЏгґЧ°'+NewLine+
'BOTTOM ERROR=‰єґЧ°'+NewLine+
'INSIDE BOUNDS=Б¬°Д‹йЊ`“а'+NewLine+
'KNOB OPTIONS=ѓIѓvѓVѓ‡ѓ“'+NewLine+
'POINT VALUE=ѓ|ѓCѓ“ѓg’l'+NewLine+
'USE DEFAULT FORMAT=ГЮМ«ЩДЊ`Ћ®‚рЋg—p'+NewLine+
'BY LEVEL=ЪНЮЩ–€'+NewLine+
'BY VALUE=’l–€'+NewLine+
'ITEMS=ЌЂ–Ъ'+NewLine+
'HUE=ђF‘Љ'+NewLine+
'LUMINANCE=‹P“x'+NewLine+
'SATURATION=ЌК“x'+NewLine+
'RED=ђФ'+NewLine+
'GREEN=—О'+NewLine+
'BLUE=ђВ'+NewLine+
'BRIGHT=‹P“x'+NewLine+
'PARENT COLOR=ђeђF'+NewLine+
'SIMPLE=ѓVѓ“ѓvѓ‹'+NewLine+
'FAST PEN=Ќ‚‘¬ѓyѓ“'+NewLine+
'MIN AND MAX=ЌЕЏ¬’l‚ЖЌЕ‘е’l'+NewLine+
'BY TEXT=Г·ЅД–€'+NewLine+
'CIRCULAR FRAME=‰~Њ`МЪ°С'+NewLine+
'AT VALUE=’l'+NewLine+
'BOTH ENDS=—ј’['+NewLine+
'AS HTML V5 CANVAS=HTML5'+NewLine+
'AS VRML 3D=VRML'+NewLine+
'COMPONENT=єЭОЯ°ИЭД'+NewLine+

'AFTER CHART=ѓ`ѓѓЃ[ѓg‚МЊг‚л'+NewLine+
'BEFORE CHART=ѓ`ѓѓЃ[ѓg‚М‘O'+NewLine+
'AFTER SERIES=Њn—с‚МЊг‚л'+NewLine+
'BEFORE SERIES=Њn—с‚М‘O'+NewLine+
'BEFORE AXES=ЋІ‚М‘O'+NewLine+
'DRAW=•`‰ж'+NewLine+



'TEXTURE QUALITY=ЏгЋї‚МѓeѓNѓXѓ`ѓѓ'+NewLine+
'FILLED FONTS=“h‚и‚В‚Ф‚µМ«ЭД'+NewLine+
'BITMAP 2D FONTS=ЛЮЇДПЇМЯ 2DМ«ЭД'+NewLine+
'LIGHTS=ѓ‰ѓCѓg'+NewLine+

'BUTTONS=ѓ{ѓ^ѓ“'+NewLine+
'SCROLL AXES=ЋІ‚МЅёЫ°Щ'+NewLine+
'WHEEL=ѓzѓCЃ[ѓ‹'+NewLine+

'ANTI ALIAS=±ЭБґІШ±Ѕ'+NewLine+
'TEXT QUALITY=Г·ЅД‚М•iЋї'+NewLine+
'DOTS PER INCH=‰р‘њ“x(DPI)'+NewLine+
'BUFFERED DISPLAY=КЮЇМ§•\Ћ¦'+NewLine+

'CUSTOM POSITION=¶ЅАС€К’u'+NewLine+
'TEXT 2=Г·ЅД2'+NewLine+
'ALIGN=”z’u'+NewLine+

'MITER=ѓ}ѓCѓ^'+NewLine+
//'VISUAL=Ћ‹Љo“I'+NewLine+
'SIDES=‘¤–К'+NewLine+
'DARK=€Г‚­‚·‚й'+NewLine+
'ERROR BORDERS=ѓGѓ‰Ѓ[‚Мg'+NewLine+
'FRONT=‘O'+NewLine+
'CELL PEN=ѕЩ НЯЭ'+NewLine+
'SEGMENTS=ѓZѓOѓЃѓ“ѓg'+NewLine+
'USE Y=Y‚рЋg—p'+NewLine+
'COLOR REPLACER=ђF’uЉ·'+NewLine+
'LUM=‹P“x'+NewLine+
'SAT=ЌК“x'+NewLine+
'FROMVALUE=Ѓ`‚©‚з‚МђF'+NewLine+
'TOVALUE=Ѓ`‚Ь‚Е‚МђF'+NewLine+


'CLUSTERING=ѓNѓ‰ѓXѓ^ѓЉѓ“ѓO'+NewLine+
'RECALCULATE=ЌДЊvЋZ'+NewLine+
'CENTROIDS=ЏdђS'+NewLine+
'CENTERS=’†ђS'+NewLine+
'METHOD=•ыЋ®'+NewLine+
'K-MEANS=K•Ѕ‹П–@'+NewLine+
'HIERARCHICAL=ЉK‘wЊ^'+NewLine+
'QUALITY THRESHOLD (QT)=•iЋї‚µ‚«‚ў’l (QT)'+NewLine+
'EUCLIDEAN=ѓ†Ѓ[ѓNѓЉѓbѓh'+NewLine+
'SQUARED EUCLIDEAN=ѓ†Ѓ[ѓNѓЉѓbѓh‚М“сЏж'+NewLine+
'MANHATTAN=ѓ}ѓ“ѓnѓbѓ^ѓ“'+NewLine+
'MINKOWSKI=ѓ~ѓ“ѓRѓtѓXѓLЃ['+NewLine+
'SORENSEN=ѓ\ѓЊѓ“ѓZѓ“'+NewLine+
'CHEBYSHEV=ѓ`ѓFѓrѓVѓFѓt'+NewLine+
'QT MIN=QTЌЕЏ¬'+NewLine+
'QT MAX D=QTЌЕ‘е’јЊa'+NewLine+
'LAMBDA=ѓ‰ѓЂѓ_'+NewLine+
'LINKAGE=AЊ‹'+NewLine+
'SINGLE (MIN)=’P€к(ЌЕЏ¬)'+NewLine+
'COMPLETE (MAX)=Љ®‘S(ЌЕ‘е)'+NewLine+
'WARD=ѓEѓHЃ[ѓh'+NewLine+
'CLUSTERS=ѓNѓ‰ѓXѓ^'+NewLine+
'MATH=ђ”Љw'+NewLine+
'RESET BRUSHES=МЮЧј‚МШѕЇД'+NewLine+
'SCROLLPAGER=ѓXѓNѓЌЃ[ѓ‹ѓyЃ[ѓWѓѓ'+NewLine+
'DESCRIPTION=ђа–ѕ'+NewLine+
'GROUP ELEMENTS=—v‘f‚рѓOѓ‹Ѓ[ѓv‰»'+NewLine+


'BOX FILL STYLE=ОЮЇёЅЅАІЩ'+NewLine+
'FILLTOCLOSE=“h‚и‚В‚Ф‚µ'+NewLine+
'POINTGAP=·Ю¬ЇМЯ'+NewLine+

'LOAD PALETTE=КЯЪЇД‚рЫ°ДЮ'+NewLine+
'SAVE PALETTE=КЯЪЇД‚М•Ы‘¶'+NewLine+
'NEW PALETTE=ђV‚µ‚ўКЯЪЇД'+NewLine+
'USE BORDER=g‚рЋg—p'+NewLine+
'INSIDE SLICE=ЅЧІЅ‚М“а‘¤‚Й•\Ћ¦'+NewLine+
'CLEAR TYPE=ѓNѓЉѓAѓ^ѓCѓv'+NewLine+
'LABEL, PERCENT AND VALUE=ЧНЮЩ‚ЖЉ„Ќ‡‚Ж’l'+NewLine+
'SAVE AS=•Ы‘¶'+NewLine+



'WPF 3D=WPF 3D'+NewLine+
'AS HTML5 CANVAS=HTML5 ѓLѓѓѓ“ѓoѓX'+NewLine+
'AS HTML5 JSCRIPT=HTML5 JavaScript'+NewLine+

'BUILD FULL PAGE=‘SѓyЃ[ѓW‚рЌ\’z'+NewLine+
'CANVAS ID=ѓLѓѓѓ“ѓoѓXID'+NewLine+
'SOURCE SCRIPT PATH=ѓ\Ѓ[ѓXѓXѓNѓЉѓvѓg‚МѓpѓX'+NewLine+
'MINIFY JAVASCRIPT=JavaScript‚рЏkЏ¬‚·‚й'+NewLine+

'STEEMA EXCEPTION=Steema —бЉO'+NewLine+
'SERVER ERROR=ѓTЃ[ѓoЃ[ ѓGѓ‰Ѓ['+NewLine+
'THANKS FOR YOUR HELP=‚ ‚и‚Є‚Ж‚¤‚І‚ґ‚ў‚Ь‚µ‚ЅЃB'+NewLine+
'SEND=‘—‚й(&S)'+NewLine+
'PLEASE CLICK THE SUBMIT BUTTON TO ADD THIS INCIDENT TO OUR ONLINE DATABASE.=Ѓu’сЏoЃvѓ{ѓ^ѓ“‚р‘I‘р‚µ‚Д–{ЊЏ‚р•ѕЋРѓIѓ“ѓ‰ѓCѓ“ѓfЃ[ѓ^ѓxЃ[ѓX‚Й’З‰Б‚µ‚Д‚­‚ѕ‚і‚ўЃB'+NewLine+
'SUBMIT=’сЏo'+NewLine+
'CLOSE=•В‚¶‚й'+NewLine+
'OUR SINCERE APOLOGIES, AN EXCEPTION HAS HAPPENED IN OUR SOFTWARE.=ђ\‚µ–у‚І‚ґ‚ў‚Ь‚№‚с‚ЄЃA•ѕЋРѓ\ѓtѓgѓEѓFѓA‚Е—бЉO‚Є”­ђ¶‚µ‚Ь‚µ‚ЅЃB'+NewLine+
'ERROR=ѓGѓ‰Ѓ['+NewLine+
'COMMENTS=ѓRѓЃѓ“ѓg'+NewLine+
'EMAIL=email'+NewLine+
'OPTIONAL INFORMATION=ѓIѓvѓVѓ‡ѓ“Џо•с'+NewLine+


'TEMPLATES=ѓeѓ“ѓvѓЊЃ[ѓg'+NewLine+
//'STACKED BARS=ђП‚ЭЏd‚Л‚ЅЏc–_'+NewLine+
//'LINE AND POINT=ѓЉѓ{ѓ“‚ЖЋU•zђ}'+NewLine+
//'CONCENTRIC DONUTS=“ЇђS‚МѓhЃ[ѓiѓc'+NewLine+
//'FINANCIAL STOCKS=‹а—ZЉ”'+NewLine+
//'XYZ DATA=XYZ ѓfЃ[ѓ^'+NewLine+
'HORIZ. AXIS=ђ…•ЅЋІ'+NewLine+
'SPLIT=•ЄЉ„'+NewLine+
'LEFT CHART=Ќ¶ѓ`ѓѓЃ[ѓg'+NewLine+
'DRAW QUALITY=•`‰ж•iЋї'+NewLine+

'AUTO POSITION=€К’u‚МЋ©“®’Іђ®'+NewLine+
'USE SERIES TRANSPARENCY=Њn—с‚М“§–ѕ“x‚рЋg—p'+NewLine+

'TRANSP=“§–ѕ“x'+NewLine+
'SAME AS END=ЏI—№‚Ж“Ї‚¶'+NewLine+
'HATCH=ѓnѓbѓ`'+NewLine+
'TEXTURE=ѓeѓNѓXѓ`ѓѓ'+NewLine+
'FACE=–К'+NewLine+
'CONNECTIONS=ђЪ‘±'+NewLine+
'END STYLE=ЏI—№ѓXѓ^ѓCѓ‹'+NewLine+
'JOIN STYLE=Њ‹Ќ‡ѓXѓ^ѓCѓ‹'+NewLine+
'DONUT=ѓhЃ[ѓiѓc'+NewLine+
'POINTER BEHIND=ОЯІЭА‚р”w–К‚Й•`‰ж'+NewLine+
'CURVE=‹Иђь'+NewLine+
'ZOOM DATA=ГЮ°А‚МЅЮ°С'+NewLine+
'ZOOM CHART=Б¬°Д‚МЅЮ°С'+NewLine+
'CORNERS=Љp'+NewLine+
'SOFT CLIP=їМДёШЇЛЯЭёЮ'+NewLine+
'ON TOP=‘O–К•\Ћ¦'+NewLine+
'CLEARTYPE=ѓNѓЉѓAѓ^ѓCѓv'+NewLine+
'AT TICK=–Ъђ·‚М€К’u'+NewLine+
'BEFORE TICK=–Ъђ·‚МЏг'+NewLine+
'AFTER TICK=–Ъђ·‚М‰є'+NewLine+


'DATE TIME FORMAT=“ъ•tЋћЌЏ‚МЏ‘Ћ®'+NewLine+
'ANIMATION=ѓAѓjѓЃЃ[ѓVѓ‡ѓ“'+NewLine+
'OPTIMIZE COLORS=ђF‚МЌЕ“K‰»'+NewLine+
'CHILDREN=ѓ`ѓ‹ѓhѓЊѓ“'+NewLine+
'SAME FOR ALL SERIES=‘SЊn—с‚Є“Ї‚¶'+NewLine+
'AREA TOP=–К‚МЏг•”'+NewLine+
'CARBON=ѓJЃ[ѓ{ѓ“'+NewLine+
'CARBON 2=ѓJЃ[ѓ{ѓ“ 2'+NewLine+
'PAPER=Ћ†'+NewLine+
'DURATION=ЉъЉФ'+NewLine+
'START TIME=ЉJЋnЋћЌЏ'+NewLine+
'ANTI-OVERLAP=Џd‚Л‚И‚ў'+NewLine+
'CONCENTRIC=“ЇђS'+NewLine+
'SMITH=ѓXѓ~ѓX'+NewLine+
'FILL IN 2D=2D‚М“h‚и‚В‚Ф‚µ'+NewLine+
'REMOVE GAPS=ѓMѓѓѓbѓv‚рЌнЏњ'+NewLine+
'GRADIENTS=ёЮЧГЮ°ј®Э'+NewLine+

'USE COLOR=ђF‚рЋg—p'+NewLine+
'SAME AS CANDLE=·¬ЭДЮЩ‚Ж“ЇђF'+NewLine+
'AUTOMATIC WIDTH=Ћ©“®•ќ'+NewLine+
'BANDS=ѓoѓ“ѓh'+NewLine+
'HANDS=ђj'+NewLine+
'EUROPE 28=ѓ€Ѓ[ѓЌѓbѓp 28'+NewLine+
'EURASIA=ѓ†Ѓ[ѓ‰ѓVѓA'+NewLine+
'GERMANY=ѓhѓCѓc'+NewLine+
'DIVISION RATIO=•ЄЉ„”д'+NewLine+
'SUB CHART=ѓTѓuѓ`ѓѓЃ[ѓg'+NewLine+
'POINTERS=ѓ|ѓCѓ“ѓ^'+NewLine+
'AFTER=Њг‚л'+NewLine+
'BEFORE=‘O'+NewLine+
'SHOW HINT=ѓqѓ“ѓg‚р•\Ћ¦'+NewLine+
'CONDITION=ЏрЊЏ'+NewLine+
'BOUND VALUE=‹«ЉE’l'+NewLine+
'SHOW VALUE ANNOTATION=’lѓAѓmѓeЃ[ѓVѓ‡ѓ“‚р•\Ћ¦'+NewLine+
'RANGES=”Н€Н'+NewLine+


'USA COUNTIES=ѓAѓЃѓЉѓJЌ‡ЏOЌ‘‚МЊQ'+NewLine+
'USA HAWAII ALASKA COUNTIES=ѓAѓ‰ѓXѓJЏB‚МЊQ'+NewLine+
'JAPAN=“ъ–{'+NewLine+
'CHINA=’†Ќ‘'+NewLine+
'FRANCE=ѓtѓ‰ѓ“ѓX'+NewLine+

'AUTOSIZE=Ћ©“®»ІЅЮ'+NewLine+
'CODES=ѓRЃ[ѓh'+NewLine+


'ANGLEVALUES=Љp“x’l'+NewLine+
//'DOUBLE HORIZ. BAR=2‚В‚М‰Ў–_'+NewLine+

'LABEL ONLY=ЧНЮЩ‚М‚Э'+NewLine+
'LABEL OR VALUE=ЧНЮЩ‚Ь‚Ѕ‚Н’l'+NewLine+
'SCREEN SYNC=‰ж–К‚М“ЇЉъ'+NewLine+
'PAPER COLOR=—pЋ†‚МђF'+NewLine+
'BEVELS=НЮНЮЩ'+NewLine+


'FILTER GALLERY=ѓtѓBѓ‹ѓ^ ѓMѓѓѓ‰ѓЉ'+NewLine+
'KEEP AT FINISH=ЏI—№Ћћ‚р€ЫЋќ'+NewLine+
'TOGGLE=ѓgѓOѓ‹'+NewLine+
'USE=Ћg—p'+NewLine+
'INSTANCE=ѓCѓ“ѓXѓ^ѓ“ѓX'+NewLine+
'PROPERTY=МЯЫКЯГЁ'+NewLine+
'FROM LEFT=Ќ¶‚©‚з'+NewLine+
'FROM RIGHT=‰E‚©‚з'+NewLine+
'FROM TOP=Џг‚©‚з'+NewLine+
'FROM BOTTOM=‰є‚©‚з'+NewLine+
'FROM TOP RIGHT=‰EЏг‹ч‚©‚з'+NewLine+
'FROM BOTTOM RIGHT=‰E‰є‹ч‚©‚з'+NewLine+
'TRANSLATE=€Ъ“®'+NewLine+
'TRANSFORM=ѓgѓ‰ѓ“ѓXѓtѓHЃ[ѓЂ'+NewLine+
'TIMING=АІРЭёЮ'+NewLine+
'EASING=І°јЮЭёЮ'+NewLine+
'IN=ІЭ'+NewLine+
'OUT=±іД'+NewLine+
'IN OUT=ІЭҐ±іД'+NewLine+
'TWO WAY=“с•ыЊь'+NewLine+
'FONT NAME=ѓtѓHѓ“ѓg–ј'+NewLine+
'SCHEMES=”zђF'+NewLine+
'HOVER=ѓzѓoЃ['+NewLine+
'TEXT SPACING=ѓeѓLѓXѓg‚МЉФЉu'+NewLine+
'SIZE RATIO=ѓTѓCѓY”д'+NewLine+
'REMOVE ALL=‘S‚ДЌнЏњ'+NewLine+
'SERIES TRANSITION=Њn—сѓgѓ‰ѓ“ѓWѓVѓ‡ѓ“'+NewLine+
'ROTATE CHART=ѓ`ѓѓЃ[ѓg‚М‰с“]'+NewLine+
'EXPAND=Љg‘е'+NewLine+
'USE FULL GRADIENT=‘S‘М‚МѓOѓ‰ѓfЃ[ѓVѓ‡ѓ“‚рЋg—p'+NewLine+
'MAP MARKS=ѓ}ѓbѓv‚Мѓ}Ѓ[ѓJ'+NewLine+
'CODE=є°ДЮ'+NewLine+
'GLOBAL BORDER=ёЮЫ°КЮЩ‚Мg'+NewLine+
'GLOBAL PATTERN=ёЮЫ°КЮЩ‚МКЯА°Э'+NewLine+
'POLYGON=ѓ|ѓЉѓSѓ“'+NewLine+
'VERTEX=’ё“_'+NewLine+
'TITLE A=АІДЩ A'+NewLine+
'TITLE B=АІДЩ B'+NewLine+
'TITLE C=АІДЩ C'+NewLine+
'HIGHER=ЏгЊА'+NewLine+
'EMPTY SLICES=‹у‚МЅЧІЅ'+NewLine+
'SPIRALLED=ЅКЯІЧЩ'+NewLine+
'USE COLOR PALETTE=¶Ч°КЯЪЇД‚рЋg—p'+NewLine+
'DRAW ALWAYS=Џн‚Й•\Ћ¦'+NewLine+
'ENABLED=—LЊш'+NewLine+
'PAGE SIZE=ѓyЃ[ѓW‚МѓTѓCѓY'+NewLine+
'WHERE IS THE DATA?=ѓfЃ[ѓ^‚Н‚З‚±‚ЦЃH'+NewLine+
'CLIPBOARD=ѓNѓЉѓbѓvѓ{Ѓ[ѓh'+NewLine+
'IMPORT=ѓCѓ“ѓ|Ѓ[ѓg'+NewLine+
'ANALYZE=•ЄђН'+NewLine+
'CELLS BORDER=ѓZѓ‹‚Мg'+NewLine+ //Contour
'CUSTOM TIME=ѓJѓXѓ^ѓЂЋћЌЏ'+NewLine+ //Clock
'SYSTEM HINTS=ѓVѓXѓeѓЂѓqѓ“ѓg'+NewLine+ //MarkerTip
'LIMIT SCROLL=ѓXѓNѓЌЃ[ѓ‹‚Мђ§ЊА'+NewLine+ //AxisScroll
'SCROLL STEP=ЅёЫ°ЩЅГЇМЯ'+NewLine+ //Banner
'ROUND SIZE=ЉЫ‚ў»ІЅЮ'+NewLine+ //LegendScrollBar
'DISABLED=–іЊш'+NewLine+
'DARK PEN=АЮ°ёНЯЭ'+NewLine+
'AUTOPLAY=Ћ©“®ЌДђ¶'+NewLine+
'MONITOR=ѓ‚ѓjѓ^'+NewLine+
'INTERVAL=ЉФЉu'+NewLine+
'FRAMES PER SECOND=ѓtѓЊЃ[ѓЂѓЊЃ[ѓg'+NewLine+
'USED MEMORY=Ћg—pѓЃѓ‚ѓЉ'+NewLine+
'TOTAL MEMORY=‘ЌѓЃѓ‚ѓЉ'+NewLine+
'SHOW CHART=ѓ`ѓѓЃ[ѓg‚М•\Ћ¦'+NewLine+
'X AND VALUE AND TEXT=X’l‚Ж’l‚ЖГ·ЅД'+NewLine+
'HORIZ. JUSTIFY=ђ…•Ѕ‘µ‚¦'+NewLine+
'YES=‚ ‚и'+NewLine+
'ROTATE GRADIENT=ёЮЧГЮ°ј®Э‚М‰с“]'+NewLine+
'USE BOUNDS=g‚рЋg—p'+NewLine+
'LIGHT HELPERS=•вЏ•Њх'+NewLine+
'KEEP DATA ON CLOSE=ёЫ°ЅЮЋћ‚ЙГЮ°А‚р•ЫЋќ'+NewLine+
'ACTION=“®Ќм'+NewLine+
'BLOCK=ѓuѓЌѓbѓN'+NewLine+
'BLOCKS=ѓuѓЌѓbѓN'+NewLine+
'BLOCKS PROPERTY=Blocks ѓvѓЌѓpѓeѓB'+NewLine+
'KEEP AT END=ЏI—№‚р•ЫЋќ'+NewLine+
'CLEAR LINK=ШЭёЏБ‹Ћ'+NewLine+
'SHOW=•\Ћ¦'+NewLine+
'ANGLES=Љp“x'+NewLine+
'INDEXES=ІЭГЮЇёЅ'+NewLine+
'BROWSE URL=ѓuѓ‰ѓEѓU‚МURL'+NewLine+
'DRAG=ѓhѓ‰ѓbѓO'+NewLine+
'OTHER ACTION=‚»‚М‘ј‚М“®Ќм'+NewLine+
'PLAY ANIMATION=ѓAѓjѓЃЃ[ѓVѓ‡ѓ“‚рЌДђ¶'+NewLine+
'PLAY SOUND=ѓTѓEѓ“ѓh‚рЌДђ¶'+NewLine+
'REPAINT=ЌД•`‰ж'+NewLine+
'SET PROPERTY=ѓvѓЌѓpѓeѓB‚МђЭ’и'+NewLine+
'NOT=”Ы’и'+NewLine+
'TIMER=ѓ^ѓCѓ}Ѓ['+NewLine+
'TRIGGER EVENT=ѓCѓxѓ“ѓg‚р”­ђ¶'+NewLine+
'CHECK MIN AND MAX=ЌЕЏ¬’l‚ЖЌЕ‘е’l‚МЉm”F'+NewLine+
'OBJECT=ѓIѓuѓWѓFѓNѓg'+NewLine+
'TEST=ѓeѓXѓg'+NewLine+
'CALL OBJECT EVENT=µМЮјЮЄёД‚МІНЮЭД‚МЊДЏo'+NewLine+
'CALL DELPHI ONEVENT=Delphi‚МOnEvent‚МЊДЏo'+NewLine+
'SOUND FILE=ѓTѓEѓ“ѓhѓtѓ@ѓCѓ‹'+NewLine+
'MILLISECONDS=ѓ~ѓЉ•b'+NewLine+
'REPEAT=ѓЉѓsЃ[ѓg'+NewLine+
'SELECT=‘I‘р'+NewLine+
'ENABLE=—LЊш'+NewLine+
'FROM FILE=ѓtѓ@ѓCѓ‹‚©‚з'+NewLine+
'FROM URL=URL‚©‚з'+NewLine+
'EVENT=ѓCѓxѓ“ѓg'+NewLine+

'DEFAULT FONT=ГЮМ«ЩД‚ММ«ЭД'+NewLine+
'USE IMAGES=ІТ°јЮ‚рЋg—p'+NewLine+
'TAIL=Г°Щ'+NewLine+
'EDGE=ґЇјЮ'+NewLine+
'ALIGN:=”z’u'+NewLine+
'USE POSITION=€К’u‚рЋg—p'+NewLine+
'HIDE OTHER=‘ј‚р”с•\Ћ¦'+NewLine+
'SHOW ALL=‘S‚Д•\Ћ¦'+NewLine+
'HIDE ALL=‘S‚Д”с•\Ћ¦'+NewLine+
'SELECT NONE=‘I‘р‚И‚µ'+NewLine+
'GRID STYLE=ёЮШЇДЮ ЅАІЩ'+NewLine+
'MARGIN TO AXIS %=ЋІ‚Й‘О‚·‚й—]”’%'+NewLine+

'DECIMAL=10ђiђ”'+NewLine+//ClockЊn—с
'SNAP TO SECONDS=ѓXѓeѓbѓv‰^ђj'+NewLine+//ClockЊn—с
'COLUMN WIDTHS=—с‚М•ќ'+NewLine+//–}—б-->€К’u
'ITEM 0=ЌЂ–Ъ0'+NewLine+
'ITEM 1=ЌЂ–Ъ1'+NewLine+
'ITEM 2=ЌЂ–Ъ2'+NewLine+
'SHAPE STYLE=ѓVѓFЃ[ѓv ѓXѓ^ѓCѓ‹'+NewLine+
'SLICE=ѓXѓ‰ѓCѓX'+NewLine+
'AUTO TEXT COLOR=Ћ©“®ѓeѓLѓXѓgђF'+NewLine+
'TEXTS=ѓeѓLѓXѓg'+NewLine+
'GROUPS=ѓOѓ‹Ѓ[ѓv'+NewLine+
'INCLUDE ZERO=0‚рЉЬ‚Ю'+NewLine+
'INCLUDE UNNAMED=ЉЬ‚Ь‚к‚Д‚ў‚И‚ў'+NewLine+
'BY=КЮІ'+NewLine+
'LAYERS=ѓЊѓCѓ„Ѓ['+NewLine+
'FLAGS=Љш'+NewLine+
'STATES=ЏB'+NewLine+
'CITIES=“sЋs'+NewLine+
'POPULATION=ђlЊы'+NewLine+
'PARENT SHAPE=ђeѓVѓFЃ[ѓv'+NewLine+
'CUSTOM COLORS=ѓJѓXѓ^ѓЂђF'+NewLine+
'INTERVALS=ЉФЉu'+NewLine+
'SINE=ђіЊ·'+NewLine+
'CUBIC=—§•ы‘М'+NewLine+
'FIT=ѓtѓBѓbѓg'+NewLine+

'NEEDLE=ЌЧђj'+NewLine+
'EMBEDDED EDITOR=–„‚ЯЌћ‚ЭѓGѓfѓBѓ^'+NewLine+
'ROTATE STYLE=‰с“]ЅАІЩ'+NewLine+
'TANGENCIAL=ЉO‰~‚Й‰€‚¤‚ж‚¤‚Й'+NewLine+
'DEGRADEINTERVAL=‰є‚°‚йЉФЉu'+NewLine+
'DOWNSTEP=‰є‚°‚й’l'+NewLine+
'DEGRADEHIGH=АІП°‚р—LЊш'+NewLine+

'WIDTHS=•ќ'+NewLine+

//v2020.28
'VIOLIN=ѓoѓCѓIѓЉѓ“'+NewLine+
'SHOWVIOLIN=ѓoѓCѓIѓЉѓ“•\Ћ¦'+NewLine+
'RESOLUTION=‰р‘њ“x'+NewLine+
'BANDWIDTH=ѓoѓ“ѓh•ќ'+NewLine+
'CLAMP=ѓNѓ‰ѓ“ѓv'+NewLine+
'CLAMPMIN=ёЧЭМЯЌЕЏ¬'+NewLine+
'CLAMPMAX=ёЧЭМЯЌЕ‘е'+NewLine+
'MINMAX=ЌЕЏ¬’lЌЕ‘е’l';
 end;
end;

Procedure TeeSetJapanese;
begin
  TeeCreateJapanese;
  TeeCreateJapanese2;
  TeeLanguage:=TeeJapaneseLanguage;
  TeeJapaneseConstants;
  TeeLanguageHotKeyAtEnd:=True;
  TeeLanguageCanUpper:=False;
end;

initialization
finalization
  FreeAndNil(TeeJapaneseLanguage);
end.
