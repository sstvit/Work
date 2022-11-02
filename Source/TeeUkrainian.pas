unit TeeUkrainian;
{$I TeeDefs.inc}

//Codepage=1251#

interface

uses
  Classes,
  {$IFDEF FMX}
  FMXTee.ProConstants
  {$ELSE}
  TeeProCo
  {$ENDIF};

Var TeeUkrainianLanguage:TLanguageStrings=nil;

Procedure TeeSetUkrainian;
Procedure TeeCreateUkrainian;
Procedure TeeCreateUkrainian2;

implementation

uses
  SysUtils,
  {$IFDEF FMX}
  FMXTee.Constants, FMXTee.Languages.Translate
  {$ELSE}
  TeeConst, TeeTranslate
  {$ENDIF};

Procedure TeeUkrainianConstants;
begin
  { TeeConst }
  TeeMsg_Copyright          :='© 1995-2021 Давід Бернеда';
  TeeMsg_LegendFirstValue   :='Перше значення легенди повинно бути > 0';
  TeeMsg_LegendColorWidth   :='Товщина кольору легенди повинна бути > 0%';
  TeeMsg_SeriesSetDataSource:='Немає батьківського графіка, щоб перевірити джерело даних';
  TeeMsg_SeriesInvDataSource:='Неправильне джерело даних: %s';
  TeeMsg_AxisLogDateTime    :='Тимчасова вісь не може бути логарифмічною';
  TeeMsg_AxisLogNotPositive :='Мін. і Макс. значення логарифмічної осі повинні бути >= 0';
  TeeMsg_AxisLabelSep       :='Роздільники підписів % повинні бути більше 0';
  TeeMsg_AxisIncrementNeg   :='Крок осі повинний бути >= 0';
  TeeMsg_AxisMinMax         :='Мінімальне значення осі повинно бути <= Максимального';
  TeeMsg_AxisMaxMin         :='Максимальне значення осі повинно бути >= Мінімального';
  TeeMsg_AxisLogBase        :='Корінь логарифмічної осі повинний бути >= 2';
  TeeMsg_MaxPointsPerPage   :='MaxPointsPerPage повинно бути >= 0';
  TeeMsg_CircularSeries     :='Залежності від кругових серій неприпустимі';

  TeeMsg_DefaultPercentOf   :='%s з %s';
  TeeMsg_DefaultPercentOf2  :='%s'+NewLine+'з %s';
  TeeMsg_DefPercentFormat   :='##0.## %';
  TeeMsg_DefValueFormat     :='#,##0.###';
  TeeMsg_DefLogValueFormat  :='#.0 "x10" E+0';
  TeeMsg_AxisTitle          :='Заголовки осей';
  TeeMsg_AxisLabels         :='Підписи осей';
  TeeMsg_RefreshInterval    :='Інтервал відновлення повинний бути між 0 и 60';
  TeeMsg_SeriesParentNoSelf :='Series.ParentChart не може бути самим собою!';
  TeeMsg_GalleryLine        :='Лінія';
  TeeMsg_GalleryPoint       :='Точка';
  TeeMsg_GalleryArea        :='Площа';
  TeeMsg_GalleryBar         :='Брусок';
  TeeMsg_GalleryHorizBar    :='Гориз. брусок';
  TeeMsg_Stack              :='Стек';
  TeeMsg_GalleryPie         :='Пиріг';
  TeeMsg_GalleryCircled     :='Кругова';
  TeeMsg_GalleryFastLine    :='Проста лінія';
  TeeMsg_GalleryHorizLine   :='Гориз. лінія';

  TeeMsg_PieSample1         :='Машини';
  TeeMsg_PieSample2         :='Телефони';
  TeeMsg_PieSample3         :='Таблиці';
  TeeMsg_PieSample4         :='Монітори';
  TeeMsg_PieSample5         :='Лампи';
  TeeMsg_PieSample6         :='Клавіатури';
  TeeMsg_PieSample7         :='Велосіпеди';
  TeeMsg_PieSample8         :='Стільці';

  TeeMsg_GalleryLogoFont    :='Courier New';
  TeeMsg_Editing            :='Редагування %s';

  TeeMsg_GalleryStandard    :='Стандартні';
  TeeMsg_GalleryExtended    :='Розширені';
  TeeMsg_GalleryFunctions   :='Функції';

  TeeMsg_EditChart          :='Р&едакт. графік...';
  TeeMsg_PrintPreview       :='&Попередній перегляд...';
  TeeMsg_ExportChart        :='Е&кспортувати графік...';
  TeeMsg_CustomAxes         :='Настр. осі...';

  TeeMsg_InvalidEditorClass :='%s: Неправильний редактор класу: %s';
  TeeMsg_MissingEditorClass :='%s: немає діалогу Редактора';

  TeeMsg_GalleryArrow       :='Стріла';

  TeeMsg_ExpFinish          :='&Фініш';
  TeeMsg_ExpNext            :='&Наступний >';

  TeeMsg_GalleryGantt       :='Gantt';

  TeeMsg_GanttSample1       :='Дизайн';
  TeeMsg_GanttSample2       :='Створення прототипу';
  TeeMsg_GanttSample3       :='Розробка';
  TeeMsg_GanttSample4       :='Продаж';
  TeeMsg_GanttSample5       :='Маркетинг';
  TeeMsg_GanttSample6       :='Тестування';
  TeeMsg_GanttSample7       :='Виробництво';
  TeeMsg_GanttSample8       :='Налагодження';
  TeeMsg_GanttSample9       :='Нова Версія';
  TeeMsg_GanttSample10      :='Фінанси';

  TeeMsg_ChangeSeriesTitle  :='Змініть назву серії';
  TeeMsg_NewSeriesTitle     :='Нова назва серії:';
  TeeMsg_DateTime           :='ДатаЧас';
  TeeMsg_TopAxis            :='Верхня вісь';
  TeeMsg_BottomAxis         :='Нижня вісь';
  TeeMsg_LeftAxis           :='Ліва вісь';
  TeeMsg_RightAxis          :='Права вісь';

  TeeMsg_SureToDelete       :='Видалити %s ?';
  TeeMsg_DateTimeFormat     :='Фор&мат ДатыЧасу:';
  TeeMsg_Default            :='За замовчуванням';
  TeeMsg_ValuesFormat       :='Ф&ормат значень:';
  TeeMsg_Maximum            :='Максимум';
  TeeMsg_Minimum            :='Мінімум';
  TeeMsg_DesiredIncrement   :='Бажане %s прирощення';

  TeeMsg_IncorrectMaxMinValue:='Неправильне значення. Через: %s';
  TeeMsg_EnterDateTime      :='Введіть [Число днів] [гг:мм:сс]';

  TeeMsg_SureToApply        :='Застосувати зміни ?';
  TeeMsg_SelectedSeries     :='(Обрані серії)';
  TeeMsg_RefreshData        :='&Оновити дані';

  TeeMsg_DefaultFontSize    :={$IFDEF LINUX}'10'{$ELSE}'8'{$ENDIF};
  TeeMsg_DefaultEditorSize  :='484';
  TeeMsg_FunctionAdd        :='Скласти';
  TeeMsg_FunctionSubtract   :='Відняти';
  TeeMsg_FunctionMultiply   :='Помножити';
  TeeMsg_FunctionDivide     :='Розділити';
  TeeMsg_FunctionHigh       :='Високий';
  TeeMsg_FunctionLow        :='Низький';
  TeeMsg_FunctionAverage    :='Середній';

  TeeMsg_GalleryShape       :='Фігура';
  TeeMsg_GalleryBubble      :='Bubble';
  TeeMsg_FunctionNone       :='Копіювати';

  TeeMsg_None               :='(нічого)';

  TeeMsg_PrivateDeclarations:='{ Private declarations }';
  TeeMsg_PublicDeclarations :='{ Public declarations }';
  TeeMsg_DefaultFontName    :=TeeMsg_DefaultEngFontName;

  TeeMsg_CheckPointerSize   :='Розмір точки повинний бути більше нуля';
  TeeMsg_About              :='&Про TeeChart...';

  tcAdditional              :='Додатково';
  tcDControls               :='Керування даними';
  tcQReport                 :='QReport';

  TeeMsg_DataSet            :='Набір даних';
  TeeMsg_AskDataSet         :='&Набір даних:';

  TeeMsg_SingleRecord       :='Єдиний запис';
  TeeMsg_AskDataSource      :='&Джерело Даних:';

  TeeMsg_Summary            :='Разом';

  TeeMsg_FunctionPeriod     :='Період функції повинний бути >= 0';

  TeeMsg_WizardTab          :='Бізнес';
  TeeMsg_TeeChartWizard     :='TeeChart Майстер';

  TeeMsg_ClearImage         :='Очис&тити';
  TeeMsg_BrowseImage        :='О&гляд...';

  TeeMsg_WizardSureToClose  :='Ви упевнені, що хочете закрит Майстера TeeChart ?';
  TeeMsg_FieldNotFound      :='Поле %s не існує';

  TeeMsg_DepthAxis          :='Вісь глубини';
  TeeMsg_PieOther           :='Інші';
  TeeMsg_ShapeGallery1      :='abc';
  TeeMsg_ShapeGallery2      :='123';
  TeeMsg_ValuesX            :='X';
  TeeMsg_ValuesY            :='Y';
  TeeMsg_ValuesPie          :='Пиріг';
  TeeMsg_ValuesBar          :='Брусок';
  TeeMsg_ValuesAngle        :='Кут';
  TeeMsg_ValuesGanttStart   :='Пуск';
  TeeMsg_ValuesGanttEnd     :='Фініш';
  TeeMsg_ValuesGanttNextTask:='Наступна задача';
  TeeMsg_ValuesBubbleRadius :='Радіус';
  TeeMsg_ValuesArrowEndX    :='ОстаннійX';
  TeeMsg_ValuesArrowEndY    :='ОстаннійY';
  TeeMsg_Legend             :='Легенда';
  TeeMsg_Title              :='Назва';
  TeeMsg_Foot               :='Нижній подпис';
  TeeMsg_Period             :='Період';
  TeeMsg_PeriodRange        :='Діапазон періоду';
  TeeMsg_CalcPeriod         :='Обчислювати %s кожні:';
  TeeMsg_SmallDotsPen       :='Маленькі точки';

  TeeMsg_InvalidTeeFile     :='Неправильний графік у *.'+TeeMsg_TeeExtension+' файлі';
  TeeMsg_WrongTeeFileFormat :='Неправильний формат *.'+TeeMsg_TeeExtension+' файлу';
  TeeMsg_EmptyTeeFile       :='Порожній *.'+TeeMsg_TeeExtension+' файл';

  TeeMsg_ChartAxesCategoryName   := 'Осі графіка';
  TeeMsg_ChartAxesCategoryDesc   := 'Властивості і події графіка';
  TeeMsg_ChartWallsCategoryName  := 'Стіни графіка';
  TeeMsg_ChartWallsCategoryDesc  := 'Властивості і події стін графіка';
  TeeMsg_ChartTitlesCategoryName := 'Підписи графіка';
  TeeMsg_ChartTitlesCategoryDesc := 'Властивості і події підписів графіка';
  TeeMsg_Chart3DCategoryName     := '3D Графік';
  TeeMsg_Chart3DCategoryDesc     := 'Властивості і події 3D графіка';

  TeeMsg_CustomAxesEditor       :='Свій ';
  TeeMsg_Series                 :='Серії';
  TeeMsg_SeriesList             :='Серії...';

  TeeMsg_PageOfPages            :='Сторінка %d з %d';
  TeeMsg_FileSize               :='%d байт';

  TeeMsg_First  :='Перший';
  TeeMsg_Prior  :='Попередній';
  TeeMsg_Next   :='Наступний';
  TeeMsg_Last   :='Останній';
  TeeMsg_Insert :='Вставити';
  TeeMsg_Delete :='Видалити';
  TeeMsg_Edit   :='Редагувати';
  TeeMsg_Post   :='Відправити';
  TeeMsg_Cancel :='Відмінити';

  TeeMsg_All    :='(усі)';
  TeeMsg_Index  :='Індекс';
  TeeMsg_Text   :='Текст';

  TeeMsg_AsBMP        :='як &Bitmap';
  TeeMsg_BMPFilter    :='Bitmaps (*.bmp)|*.bmp';
  TeeMsg_AsEMF        :='як &Metafile';
  TeeMsg_EMFFilter    :='Enhanced Metafiles (*.emf)|*.emf|Metafiles (*.wmf)|*.wmf';
  TeeMsg_ExportPanelNotSet := 'Властивості панелі не встановлені у формат експорту';

  TeeMsg_Normal    :='Номарльно';
  TeeMsg_NoBorder  :='Без границі';
  TeeMsg_Dotted    :='Точками';
  TeeMsg_Colors    :='Кольори';
  TeeMsg_Filled    :='Заповнений';
  TeeMsg_Marks     :='Позначки';
  TeeMsg_Stairs    :='Сходи';
  TeeMsg_Points    :='Точок';
  TeeMsg_Height    :='Висота';
  TeeMsg_Hollow    :='Hollow';
  TeeMsg_Point2D   :='Точка 2D';
  TeeMsg_Triangle  :='Трикутник';
  TeeMsg_Star      :='Зірка';
  TeeMsg_Circle    :='Коло';
  TeeMsg_DownTri   :='Вниз Три.';
  TeeMsg_Cross     :='Хрест';
  TeeMsg_Diamond   :='Алмаз';
  TeeMsg_NoLines   :='Без ліній';
  TeeMsg_Stack100  :='Стек 100%';
  TeeMsg_Pyramid   :='Піраміда';
  TeeMsg_Ellipse   :='Еліпс';
  TeeMsg_InvPyramid:='Непр. піраміда';
  TeeMsg_Sides     :='Сторони';
  TeeMsg_SideAll   :='Усі сторони';
  TeeMsg_Patterns  :='Шаблони';
  TeeMsg_Exploded  :='Exploded';
  TeeMsg_Shadow    :='Тінь';
  TeeMsg_SemiPie   :='Напів-труба';
  TeeMsg_Rectangle :='Трикутник';
  TeeMsg_VertLine  :='Верт. лінія';
  TeeMsg_HorizLine :='Гориз. лінія';
  TeeMsg_Line      :='Лінія';
  TeeMsg_Cube      :='Куб';
  TeeMsg_DiagCross :='Диаг. хрест';

  TeeMsg_CanNotFindTempPath    :='Не можу знайти тимчасову папку';
  TeeMsg_CanNotCreateTempChart :='Не можу створити тимчасовий файл';
  TeeMsg_CanNotEmailChart      :='Не можу відправити TeeChart. Помилка Mapi : %d';

  TeeMsg_SeriesDelete :='Видалення серій: ValueIndex %d за границями (0 до %d).';

  TeeMsg_AsJPEG        :='як &JPEG';
  TeeMsg_JPEGFilter    :='JPEG файли (*.jpg)|*.jpg';
  TeeMsg_AsGIF         :='як &GIF';
  TeeMsg_GIFFilter     :='GIF файли (*.gif)|*.gif';
  TeeMsg_AsPNG         :='як &PNG';
  TeeMsg_PNGFilter     :='PNG файли (*.png)|*.png';
  TeeMsg_AsPCX         :='як PC&X';
  TeeMsg_PCXFilter     :='PCX файли (*.pcx)|*.pcx';

  TeeMsg_AskLanguage  :='&Мова...';

  { TeeProCo }
  TeeMsg_GalleryPolar       :='Поляр';
  TeeMsg_GalleryCandle      :='Свіча';
  TeeMsg_GalleryVolume      :='Обєм';
  TeeMsg_GallerySurface     :='Покриття';
  TeeMsg_GalleryContour     :='Контур';
  TeeMsg_GalleryBezier      :='Безье';
  TeeMsg_GalleryPoint3D     :='3D точка';
  TeeMsg_GalleryRadar       :='Радар';
  TeeMsg_GalleryDonut       :='Горіх';
  TeeMsg_GalleryCursor      :='Курсор';
  TeeMsg_GalleryBar3D       :='3D Брусок';
  TeeMsg_GalleryBigCandle   :='Велика свіча';
  TeeMsg_GalleryLinePoint   :='Точка лінія';
  TeeMsg_GalleryHistogram   :='Гістограма';
  TeeMsg_GalleryWaterFall   :='Водоспад';
  TeeMsg_GalleryWindRose    :='Роза вітрів';
  TeeMsg_GalleryClock       :='Годинник';
  TeeMsg_GalleryColorGrid   :='Кольорова Сітка';
  TeeMsg_GalleryBoxPlot     :='Коробка';
  TeeMsg_GalleryHorizBoxPlot:='Гориз. коробка';
  TeeMsg_GalleryBarJoin     :='Присоєд. брусок';
  TeeMsg_GallerySmith       :='Сміт';
  TeeMsg_GalleryPyramid     :='Піраміда';
  TeeMsg_GalleryMap         :='Карта';

  TeeMsg_PolyDegreeRange    :='Polynomial degree повинний бути між 1 и 20';
  TeeMsg_AnswerVectorIndex   :='Answer Vector index повинний бути між 1 и %d';
  TeeMsg_FittingError        :='Не можу підібрати криву';
  TeeMsg_PeriodRange         :='Період повинний бути >= 0';
  TeeMsg_ExpAverageWeight    :='ExpAverage вага повинна бути між 0 and 1';
  TeeMsg_GalleryErrorBar     :='Помилковий брусок';
  TeeMsg_GalleryError        :='Помилка';
  TeeMsg_GalleryHighLow      :='High-Low';
  TeeMsg_FunctionMomentum    :='Momentum';
  TeeMsg_FunctionMomentumDiv :='Momentum Div';
  TeeMsg_FunctionExpAverage  :='Exp. Average';
  TeeMsg_FunctionMovingAverage:='Moving Avrg.';
  TeeMsg_FunctionExpMovAve   :='Exp.Mov.Avrg.';
  TeeMsg_FunctionRSI         :='R.S.I.';
  TeeMsg_FunctionCurveFitting:='Curve Fitting';
  TeeMsg_FunctionTrend       :='Trend';
  TeeMsg_FunctionExpTrend    :='Exp.Trend';
  TeeMsg_FunctionLogTrend    :='Log.Trend';
  TeeMsg_FunctionCumulative  :='Cumulative';
  TeeMsg_FunctionStdDeviation:='Std.Deviation';
  TeeMsg_FunctionBollinger   :='Bollinger';
  TeeMsg_FunctionRMS         :='Root Mean Sq.';
  TeeMsg_FunctionMACD        :='MACD';
  TeeMsg_FunctionStochastic  :='Stochastic';
  TeeMsg_FunctionADX         :='ADX';

  TeeMsg_FunctionCount       :='Рахувати';
  TeeMsg_LoadChart           :='Відкрити TeeChart...';
  TeeMsg_SaveChart           :='Зберегти TeeChart...';
  TeeMsg_TeeFiles            :='TeeChart Pro файли';

  TeeMsg_GallerySamples      :='Інші';
  TeeMsg_GalleryStats        :='Статистика';

  TeeMsg_CannotFindEditor    :='Не можу знайти редактор форми : %s';


  TeeMsg_CannotLoadChartFromURL:='Код помилки: %d загрузка графіка з URL: %s';
  TeeMsg_CannotLoadSeriesDataFromURL:='Код помилки: %d загрузка даних серій з URL: %s';

  TeeMsg_Test                :='Тест...';

  TeeMsg_ValuesDate          :='Дата';
  TeeMsg_ValuesOpen          :='Відкриття';
  TeeMsg_ValuesHigh          :='Вища';
  TeeMsg_ValuesLow           :='Нижча';
  TeeMsg_ValuesClose         :='Закриття';
  TeeMsg_ValuesOffset        :='Зміщення';
  TeeMsg_ValuesStdError      :='StdError';

  TeeMsg_Grid3D              :='3D сітка';

  TeeMsg_LowBezierPoints     :='Кількість точек безье повинна бути > 1';

  { TeeCommander component... }

  TeeCommanMsg_Normal   :='Нормально';
  TeeCommanMsg_Edit     :='Редагування';
  TeeCommanMsg_Print    :='Друк';
  TeeCommanMsg_Copy     :='Копіювати';
  TeeCommanMsg_Save     :='Зберегти';
  TeeCommanMsg_3D       :='3D';

  TeeCommanMsg_Rotating :='Обертання: %d° Нахил: %d°';
  TeeCommanMsg_Rotate   :='Обертання';

  TeeCommanMsg_Moving   :='Гориз.зсув: %d Верт. зсув: %d';
  TeeCommanMsg_Move     :='Рухати';

  TeeCommanMsg_Zooming  :='Наближ: %d %%';
  TeeCommanMsg_Zoom     :='Наближення';

  TeeCommanMsg_Depthing :='3D: %d %%';
  TeeCommanMsg_Depth    :='Глибина';

  TeeCommanMsg_Chart    :='Графік';
  TeeCommanMsg_Panel    :='Панель';

  TeeCommanMsg_RotateLabel:='Натисни %s для обертання';
  TeeCommanMsg_MoveLabel  :='Натисни %s для руху';
  TeeCommanMsg_ZoomLabel  :='Натисни %s для наближення';
  TeeCommanMsg_DepthLabel :='Натисни %s для зміни розміру 3D';

  TeeCommanMsg_NormalLabel:='Натисніть Ліву кнопку для наближення, Праву кнопку для скролла';
  TeeCommanMsg_NormalPieLabel:='Drag a Pie Slice to Explode it';

  TeeCommanMsg_PieExploding :='Slice: %d Exploded: %d %%';

  TeeMsg_TriSurfaceLess        :='Кількість точек повинна бути >= 4';
  TeeMsg_TriSurfaceAllColinear :='Усі колінеарні точки даних';
  TeeMsg_TriSurfaceSimilar     :='Схожі точки - не можу запустити';
  TeeMsg_GalleryTriSurface     :='Трикутникова поверхн.';

  TeeMsg_AllSeries :='Усі серії';
  TeeMsg_Edit      :='Редагувати';

  TeeMsg_GalleryFinancial    :='Фінанси';

  TeeMsg_CursorTool    :='Курсор';
  TeeMsg_DragMarksTool :='Drag позначки';
  TeeMsg_AxisArrowTool :='Стрілки осей';
  TeeMsg_DrawLineTool  :='Намалювати лінію';
  TeeMsg_NearestTool   :='Найближча точка';
  TeeMsg_ColorBandTool :='Color Band';
  TeeMsg_ColorLineTool :='Кольорова лінія';
  TeeMsg_RotateTool    :='Обертання';
  TeeMsg_ImageTool     :='Зображення';
  TeeMsg_MarksTipTool  :='Підказки позначок';

  TeeMsg_CantDeleteAncestor  :='Не можу видалити ancestor';

  TeeMsg_Load             :='Загузка...';
  TeeMsg_NoSeriesSelected :='Серії не обрані';

  { TeeChart Actions }
  TeeMsg_CategoryChartActions  :='Графік';
  TeeMsg_CategorySeriesActions :='Серії графіка';

  TeeMsg_Action3D               := '&3D';
  TeeMsg_Action3DHint           := 'Переключення 2D / 3D';
  TeeMsg_ActionSeriesActive     := '&Активний';
  TeeMsg_ActionSeriesActiveHint := 'Показати / Сховати серії';
  TeeMsg_ActionEditHint         := 'Редагувати графік';
  TeeMsg_ActionEdit             := '&Редагувати...';
  TeeMsg_ActionCopyHint         := 'Копіювати в буфер';
  TeeMsg_ActionCopy             := '&Копіювати';
  TeeMsg_ActionPrintHint        := 'Попередній перегляд графіка';
  TeeMsg_ActionPrint            := '&Друк...';
  TeeMsg_ActionAxesHint         := 'Показати / Сховати осі';
  TeeMsg_ActionAxes             := '&Осі';
  TeeMsg_ActionGridsHint        := 'Показати / Сховати сітку';
  TeeMsg_ActionGrids            := '&Сітка';
  TeeMsg_ActionLegendHint       := 'Показати / Сховати легенду';
  TeeMsg_ActionLegend           := '&Легенда';
  TeeMsg_ActionSeriesEditHint   := 'Редагувати серії';
  TeeMsg_ActionSeriesMarksHint  := 'Показати / Сховати позначки серій';
  TeeMsg_ActionSeriesMarks      := '&Позначки';
  TeeMsg_ActionSaveHint         := 'Зберегти графік';
  TeeMsg_ActionSave             := '&Зберегти...';

  TeeMsg_CandleBar              := 'Брусок';
  TeeMsg_CandleNoOpen           := 'Немає відкриття';
  TeeMsg_CandleNoClose          := 'Немає закриття';
  TeeMsg_NoLines                := 'Немає ліній';
  TeeMsg_NoHigh                 := 'Немає вищої';
  TeeMsg_NoLow                  := 'Немає нижчої';
  TeeMsg_ColorRange             := 'Вибір кольору';
  TeeMsg_WireFrame              := 'Wireframe';
  TeeMsg_DotFrame               := 'Dot Frame';
  TeeMsg_Positions              := 'Позиції';
  TeeMsg_NoGrid                 := 'Немає сітки';
  TeeMsg_NoPoint                := 'Немає точек';
  TeeMsg_NoLine                 := 'Немає лінії';
  TeeMsg_Labels                 := 'Підписи';
  TeeMsg_NoCircle               := 'Немає кіл';
  TeeMsg_Lines                  := 'Лінії';
  TeeMsg_Border                 := 'Обрамлення';

  TeeMsg_SmithResistance      := 'Resistance';
  TeeMsg_SmithReactance       := 'Reactance';

  TeeMsg_Column               := 'Стовпець';

  TeeMsg_Separator            := 'Роздільник';
  TeeMsg_FunnelSegment        := 'Сегмент ';
  TeeMsg_FunnelSeries         := 'Туннель';
  TeeMsg_FunnelPercent        := '0.00 %';
  TeeMsg_FunnelExceed         := 'Перевищує межі';
  TeeMsg_FunnelWithin         := ' у межах';
  TeeMsg_FunnelBelow          := ' чи нижче меж';
  TeeMsg_CalendarSeries       := 'Календар';
  TeeMsg_DeltaPointSeries     := 'Точка Дельти';
  TeeMsg_ImagePointSeries     := 'Точка зображення';
  TeeMsg_ImageBarSeries       := 'Зображення бруска';
  TeeMsg_SeriesTextFieldZero  := 'Текст серій: кілкість серій повинна бути більше нуля.';

  TeeMsg_Origin               := 'Origin';
  TeeMsg_Transparency         := 'Прозорість';
  TeeMsg_Box                  := 'Ящик';
  TeeMsg_ExtrOut              := 'ExtrOut';
  TeeMsg_MildOut              := 'MildOut';
  TeeMsg_PageNumber           := 'Номер сторінки';

  TeeMsg_DragPoint            := 'Drag Point';
  TeeMsg_OpportunityValues    := 'OpportunityValues';
  TeeMsg_QuoteValues          := 'QuoteValues';

  {$IFDEF TEEOCX}
  TeeMsg_ActiveXVersion      := 'ActiveX реліз' + AXVer;
  TeeMsg_ActiveXCannotImport := 'Неможна імпортувати TeeChart з %s';
  TeeMsg_ActiveXVerbPrint    := '&Попередній перегляд...';
  TeeMsg_ActiveXVerbExport   := 'Е&кспорт...';
  TeeMsg_ActiveXVerbImport   := '&Імпорт...';
  TeeMsg_ActiveXVerbHelp     := '&Допомога...';
  TeeMsg_ActiveXVerbAbout    := '&Про TeeChart...';
  TeeMsg_ActiveXError        := 'TeeChart: Error code: %d загрузка: %s';
  TeeMsg_DatasourceError     := 'TeeChart DataSource - не Серія або не RecordSet';
  TeeMsg_SeriesTextSrcError  := 'Неправильний тип Серії';
  TeeMsg_AxisTextSrcError    := 'Неправильний тип осі';
  TeeMsg_DelSeriesDatasource := 'Ви впевнені, що хочете видалити %s ?';
  TeeMsg_OCXNoPrinter        := 'Не встановлено принтер за замовченням';
  TeeMsg_ActiveXPictureNotValid:='Не вірний малюнок';
  {$ENDIF}
  
  TeeMsg_FunctionCustom   :='y = f(x)';
  TeeMsg_AsPDF            :='як &PDF';
  TeeMsg_PDFFilter        :='PDF файли (*.pdf)|*.pdf';
  TeeMsg_AsPS             :='як PostScript';
  TeeMsg_PSFilter         :='PostScript файли (*.eps)|*.eps';
  TeeMsg_GalleryHorizArea :='Горизонтальна'#13'поверхність';
  TeeMsg_SelfStack        :='Само скомпонований';
  TeeMsg_DarkPen          :='Темна границя';
  TeeMsg_SelectFolder     :='Оберіть папку з базою даних';
  TeeMsg_BDEAlias         :='&Псевдонім:';
  TeeMsg_ADOConnection    :='&Зв''язок:';

  // TeeProCo

  TeeMsg_FunctionSmooth       :='Згладжування';
  TeeMsg_FunctionCross        :='Точки схрещення';
  TeeMsg_GridTranspose        :='Переміщення 3D сітки';
  TeeMsg_FunctionCompress     :='Компресія';
  TeeMsg_ExtraLegendTool      :='Додадкова Легенда';
  TeeMsg_FunctionCLV          :='Закрити значення'#13'положення';
  TeeMsg_FunctionOBV          :='Вкл. баланс'#13'звуку';
  TeeMsg_FunctionCCI          :='Індекс'#13'каналу продукта';
  TeeMsg_FunctionPVO          :='Генератор'#13'звуку';
  TeeMsg_SeriesAnimTool       :='Анімація серії';
  TeeMsg_GalleryPointFigure   :='Точка & Фігура';
  TeeMsg_Up                   :='Вгору';
  TeeMsg_Down                 :='Вниз';
  TeeMsg_GanttTool            :='Графік Грантта';
  TeeMsg_XMLFile              :='XML файл';
  TeeMsg_GridBandTool         :='Інструмент ширини сітки';
  TeeMsg_FunctionPerf         :='Продуктивність';
  TeeMsg_GalleryGauge         :='Масштаб';
  TeeMsg_GalleryGauges        :='Масштаби';
  TeeMsg_ValuesVectorEndZ     :='EndZ';
  TeeMsg_GalleryVector3D      :='3D вектор';
  TeeMsg_Gallery3D            :='3D';
  TeeMsg_GalleryTower         :='Вежа';
  TeeMsg_SingleColor          :='Один колір';
  TeeMsg_Cover                :='Покриття';
  TeeMsg_Cone                 :='Конус';
  TeeMsg_PieTool              :='Частини пирога';

  TeeMsg_View2D               :='2D';
  TeeMsg_Outline              :='Абріс';

  TeeMsg_Stop                 :='Стоп';
  TeeMsg_Execute              :='Виконати !';
  TeeMsg_Themes               :='Теми';
  TeeMsg_LightTool            :='2D Підсвітка';
  TeeMsg_Current              :='Поточний';
  TeeMsg_FunctionCorrelation  :='Кореляція';
  TeeMsg_FunctionVariance     :='Дисперсія';
  TeeMsg_GalleryBubble3D      :='Пузир 3D';
  TeeMsg_GalleryHorizHistogram:='Горізонтальна'#13'Гістограма';
  TeeMsg_FunctionPerimeter    :='Периметр';
  TeeMsg_SurfaceNearestTool   :='Найближча поверхня';
  TeeMsg_AxisScrollTool       :='Прокручування Осей';
  TeeMsg_RectangleTool        :='Прямокутник';
  TeeMsg_GalleryPolarBar      :='Полярний брусок';
  TeeMsg_AsWapBitmap          :='Wap Bitmap';
  TeeMsg_WapBMPFilter         :='Wap Bitmaps (*.wbmp)|*.wbmp';
  TeeMsg_ClipSeries           :='Усічена Серія';
  TeeMsg_SeriesBandTool       :='Бенд Серії';
end;

Procedure TeeCreateUkrainian;
begin
  if not Assigned(TeeUkrainianLanguage) then
  begin
    TeeUkrainianLanguage:=TLanguageStrings.Create;
    TeeUkrainianLanguage.Text:=
'GRADIENT EDITOR=Редактор градієнта'+NewLine+
'GRADIENT=Градієнт'+NewLine+
'DIRECTION=Напрямок'+NewLine+
'TOP BOTTOM=Зверху вниз'+NewLine+
'BOTTOM TOP=Знизу вверх'+NewLine+
'LEFT RIGHT=Зліва направо'+NewLine+
'RIGHT LEFT=Справа наліво'+NewLine+
'FROM CENTER=З центру'+NewLine+
'FROM TOP LEFT=З Верхнього лівого кута'+NewLine+
'FROM BOTTOM LEFT=З Нижнього лівого кута '+NewLine+
'OK=Ok'+NewLine+
'CANCEL=Відмінити'+NewLine+
'COLORS=Кольори'+NewLine+
'START=Початок'+NewLine+
'END=Кінець'+NewLine+
'SWAP=Обміняти'+NewLine+
'NO MIDDLE=Без середини'+NewLine+
'TEEFONT EDITOR=Редактор шрифтів'+NewLine+
'INTER-CHAR SPACING=Межсимвольна відстань'+NewLine+
'FONT=Шрифт'+NewLine+
'SHADOW=Тінь'+NewLine+
'HORIZ. SIZE=Гориз. розмір'+NewLine+
'VERT. SIZE=Верт. розмір'+NewLine+
'COLOR=Колір'+NewLine+
'OUTLINE=Контур'+NewLine+
'OPTIONS=Опції'+NewLine+
'FORMAT=Формат'+NewLine+
'TEXT=Текст'+NewLine+
'POSITION=Позиція'+NewLine+
'LEFT=Зліва'+NewLine+
'TOP=Зверху'+NewLine+
'AUTO=Авто'+NewLine+
'CUSTOM=Індивідуально'+NewLine+
'LEFT TOP=З лівого верхнього кута'+NewLine+
'LEFT BOTTOM=З лівого нижнього кута'+NewLine+
'RIGHT TOP=З правого верхнього кута'+NewLine+
'RIGHT BOTTOM=З правого нижнього кута'+NewLine+
'MULTIPLE AREAS=Декілька областей'+NewLine+
'NONE=Нічого'+NewLine+
'STACKED=Стопкою'+NewLine+
'STACKED 100%=Стопкою 100%'+NewLine+
'AREA=Область'+NewLine+
'PATTERN=Шаблон'+NewLine+
'STAIRS=Сходи'+NewLine+
'SOLID=Безперервний'+NewLine+
'CLEAR=Очистити'+NewLine+
'HORIZONTAL=Горизонтально'+NewLine+
'VERTICAL=Вертикально'+NewLine+
'DIAGONAL=Діагонально'+NewLine+
'B.DIAGONAL=Б.Діагонально'+NewLine+
'CROSS=Хрест'+NewLine+
'DIAG.CROSS=Діаг. хрест'+NewLine+
'AREA LINES=Лінії області'+NewLine+
'BORDER=Границя'+NewLine+
'INVERTED=Інвертований'+NewLine+
'INVERTED SCROLL=Інвертований скролл'+NewLine+
'COLOR EACH=Колір кожного'+NewLine+
'ORIGIN=Зміщення'+NewLine+
'USE ORIGIN=Використовувати зміщення'+NewLine+
'WIDTH=Ширина'+NewLine+
'HEIGHT=Висота'+NewLine+
'AXIS=Вісь'+NewLine+
'LENGTH=Довжина'+NewLine+
'SCROLL=Прокручування'+NewLine+
'BOTH=Оба'+NewLine+
'AXIS INCREMENT=Крок осі'+NewLine+
'INCREMENT=Крок'+NewLine+
'STANDARD=Стандартно'+NewLine+
'ONE MILLISECOND=Одна мілісекунда'+NewLine+
'ONE SECOND=Одна секунда'+NewLine+
'FIVE SECONDS=Пять секунд'+NewLine+
'TEN SECONDS=Десять секунд'+NewLine+
'FIFTEEN SECONDS=Пятнадцять секунд'+NewLine+
'THIRTY SECONDS=Тридцять секунд'+NewLine+
'ONE MINUTE=Одна хвилина'+NewLine+
'FIVE MINUTES=Пять хвилин'+NewLine+
'TEN MINUTES=Десять хвилин'+NewLine+
'FIFTEEN MINUTES=Пятнадцять хвилин'+NewLine+
'THIRTY MINUTES=Тридцять хвилин'+NewLine+
'ONE HOUR=Одна година'+NewLine+
'TWO HOURS=Дві години'+NewLine+
'SIX HOURS=Шість годин'+NewLine+
'TWELVE HOURS=Дванадцять годин'+NewLine+
'ONE DAY=Один день'+NewLine+
'TWO DAYS=Два дні'+NewLine+
'THREE DAYS=Три дні'+NewLine+
'ONE WEEK=Одна неділя'+NewLine+
'HALF MONTH=Півмісяця'+NewLine+
'ONE MONTH=Один місяць'+NewLine+
'TWO MONTHS=Два місяця'+NewLine+
'THREE MONTHS=Три месяца'+NewLine+
'FOUR MONTHS=Чотири місяця'+NewLine+
'SIX MONTHS=Шість місяців'+NewLine+
'ONE YEAR=Один рік'+NewLine+
'EXACT DATE TIME=Точна дата і час'+NewLine+
'AXIS MAXIMUM AND MINIMUM=Мінімальне і максимальне значення осі'+NewLine+
'VALUE=Значення'+NewLine+
'TIME=Час'+NewLine+
'LEFT AXIS=Ліва вісь'+NewLine+
'RIGHT AXIS=Права вісь'+NewLine+
'TOP AXIS=Верхня вісь'+NewLine+
'BOTTOM AXIS=Нижня вісь'+NewLine+
'% BAR WIDTH=% Ширина стовпця'+NewLine+
'STYLE=Стиль'+NewLine+
'% BAR OFFSET=% Відступ стовпца'+NewLine+
'RECTANGLE=Прямокутник'+NewLine+
'PYRAMID=Піраміда'+NewLine+
'INVERT. PYRAMID=Інверт. піраміда'+NewLine+
'CYLINDER=Циліндр'+NewLine+
'ELLIPSE=Еліпс'+NewLine+
'ARROW=Стріла'+NewLine+
'RECT. GRADIENT=Прямокут. градієнт'+NewLine+
'CONE=Kegel'+NewLine+
'DARK BAR 3D SIDES= Тривимірні стовпці'+NewLine+
'BAR SIDE MARGINS=Границі стовпця '+NewLine+
'AUTO MARK POSITION=Автоматично відмічати позицію'+NewLine+
'JOIN=Обєднати'+NewLine+
'DATASET=Набір даних'+NewLine+
'APPLY=Застосувати'+NewLine+
'SOURCE=Джерело'+NewLine+
'MONOCHROME=Монохромний'+NewLine+
'DEFAULT=За замовчуванням'+NewLine+
'2 (1 BIT)=2 (1 біт)'+NewLine+
'16 (4 BIT)=16 (4 біт)'+NewLine+
'256 (8 BIT)=256 (8 біт)'+NewLine+
'32768 (15 BIT)=32768 (15 біт)'+NewLine+
'65536 (16 BIT)=65536 (16 біт)'+NewLine+
'16M (24 BIT)=16M (24 біт)'+NewLine+
'16M (32 BIT)=16M (32 біт)'+NewLine+
'MEDIAN=Медіана'+NewLine+
'WHISKER=Частка'+NewLine+
'PATTERN COLOR EDITOR=Редактор кольорів шаблону'+NewLine+
'IMAGE=Зображення'+NewLine+
'BACK DIAGONAL=Задня діагональ'+NewLine+
'DIAGONAL CROSS=Діагональний хрест'+NewLine+
'FILL 80%=80% Заповнення'+NewLine+
'FILL 60%=60% Заповнення'+NewLine+
'FILL 40%=40% Заповнення'+NewLine+
'FILL 20%=20% Заповнення'+NewLine+
'FILL 10%=10% Заповнення'+NewLine+
'ZIG ZAG=Зигзаг'+NewLine+
'VERTICAL SMALL=Вертикальні маленькі'+NewLine+
'HORIZ. SMALL=Горизонт. маленькі'+NewLine+
'DIAG. SMALL=Діагон. маленькі'+NewLine+
'BACK DIAG. SMALL=Задні діагон. маленькі'+NewLine+
'CROSS SMALL=Маленькій хрест'+NewLine+
'DIAG. CROSS SMALL=Діагон. маленький хрест'+NewLine+
'DAYS=Дні'+NewLine+
'WEEKDAYS=Дні неділі'+NewLine+
'TODAY=Сьогодня'+NewLine+
'SUNDAY=Неділя'+NewLine+
'TRAILING=Замикаючий'+NewLine+
'MONTHS=Місяці'+NewLine+
'LINES=Лінії'+NewLine+
'SHOW WEEKDAYS=Показати дні неділі'+NewLine+
'UPPERCASE=Верхній регістр'+NewLine+
'TRAILING DAYS=Замикаючі дні'+NewLine+
'SHOW TODAY=Показати сьогодні'+NewLine+
'SHOW MONTHS=Показати місяці'+NewLine+
'CANDLE WIDTH=Ширина свічі'+NewLine+
'STICK=Палица'+NewLine+
'BAR=Стовпец'+NewLine+
'OPEN CLOSE=Відкрити закрити'+NewLine+
'UP CLOSE=Вгору закрити'+NewLine+
'DOWN CLOSE=Вниз закрити'+NewLine+
'SHOW OPEN=Показати відкрити'+NewLine+
'SHOW CLOSE=Показать закрити'+NewLine+
'DRAW 3D=Тривимірні'+NewLine+
'DARK 3D=Темні тривимірні'+NewLine+
'EDITING=Редагувати'+NewLine+
'CHART=Діаграма'+NewLine+
'SERIES=Серії'+NewLine+
'DATA=Дані'+NewLine+
'TOOLS=Інструменти'+NewLine+
'EXPORT=Експорт'+NewLine+
'PRINT=Друкувати'+NewLine+
'GENERAL=Загальні'+NewLine+
'TITLES=Заголовки'+NewLine+
'LEGEND=Легенда'+NewLine+
'PANEL=Панель'+NewLine+
'PAGING=По сторінкам'+NewLine+
'WALLS=Стіни'+NewLine+
'3D=Тривимірний'+NewLine+
'ADD=Додати'+NewLine+
'DELETE=Видалити'+NewLine+
'TITLE=Назва'+NewLine+
'CLONE=Скопіювати'+NewLine+
'CHANGE=Змінити'+NewLine+
'HELP=Допомога'+NewLine+
'CLOSE=Закрити'+NewLine+
'TEECHART PRINT PREVIEW=Перегляд друку TeeChart'+NewLine+
'PRINTER=Принтер'+NewLine+
'SETUP=Установка'+NewLine+
'ORIENTATION=Орієнтація'+NewLine+
'PORTRAIT=Портретна'+NewLine+
'LANDSCAPE=Ландшафтна'+NewLine+
'MARGINS (%)=Границі (%)'+NewLine+
'DETAIL=Деталі'+NewLine+
'MORE=Більше'+NewLine+
'NORMAL=Нормально'+NewLine+
'RESET MARGINS=Скинути границі'+NewLine+
'VIEW MARGINS=Перегляд границ'+NewLine+
'PROPORTIONAL=Пропорційний'+NewLine+
'CIRCLE=Коло'+NewLine+
'VERTICAL LINE=Верт. лінія'+NewLine+
'HORIZ. LINE=Гориз. лінія'+NewLine+
'TRIANGLE=Трикутник'+NewLine+
'INVERT. TRIANGLE=Інверт. трикутник'+NewLine+
'LINE=Лінія'+NewLine+
'DIAMOND=Діамант'+NewLine+
'CUBE=Куб'+NewLine+
'STAR=Зірка'+NewLine+
'TRANSPARENT=Прозорість'+NewLine+
'HORIZ. ALIGNMENT=Гориз. вирівнювання'+NewLine+
'CENTER=По центру'+NewLine+
'RIGHT=Справа'+NewLine+
'ROUND RECTANGLE=Округлений прямокутник'+NewLine+
'ALIGNMENT=Вирівнювання'+NewLine+
'BOTTOM=Низ'+NewLine+
'UNITS=Одиниці'+NewLine+
'PIXELS=Пікселі'+NewLine+
'AXIS ORIGIN=Зміщення осі'+NewLine+
'ROTATION=Обертання'+NewLine+
'CIRCLED=Круговий'+NewLine+
'3 DIMENSIONS=Тривимірний'+NewLine+
'RADIUS=Радіус'+NewLine+
'ANGLE INCREMENT=Углове прирощування'+NewLine+
'RADIUS INCREMENT=Прирощування радіуса'+NewLine+
'CLOSE CIRCLE=Закрите коло'+NewLine+
'PEN=Перо'+NewLine+
'LABELS=Мітка'+NewLine+
'VISIBLE=Видимий'+NewLine+
'ROTATED=Повернений'+NewLine+
'CLOCKWISE=За годинниковою стрілкою'+NewLine+
'INSIDE=Усередину'+NewLine+
'ROMAN=Римскій'+NewLine+
'HOURS=Години'+NewLine+
'MINUTES=Хвилини'+NewLine+
'SECONDS=Секунди'+NewLine+
'START VALUE=Початкове значення'+NewLine+
'END VALUE=Кінцеве значення'+NewLine+
'TRANSPARENCY=Прозорість'+NewLine+
'DRAW BEHIND=Малювати позаду'+NewLine+
'COLOR MODE=Колірний режим'+NewLine+
'STEPS=Крок'+NewLine+
'RANGE=Діапазон'+NewLine+
'PALETTE=Палітра'+NewLine+
'PALE=Рамка'+NewLine+
'STRONG=Жирний'+NewLine+
'GRID SIZE=Крок сітки'+NewLine+
'X=X'+NewLine+
'Z=Z'+NewLine+
'DEPTH=Глибина'+NewLine+
'IRREGULAR=Нерегулярний'+NewLine+
'GRID=Сітка'+NewLine+
'ALLOW DRAG=Дозвилити перетаскування'+NewLine+
'VERTICAL POSITION=Вертикальна позиція'+NewLine+
'LEVELS POSITION=Позиції рівнів'+NewLine+
'LEVELS=Рівні'+NewLine+
'NUMBER=Номер'+NewLine+
'LEVEL=Рівень'+NewLine+
'AUTOMATIC=Автоматично'+NewLine+
'SNAP=Привязка'+NewLine+
'FOLLOW MOUSE=Іти за мышею'+NewLine+
'STACK=Стопка'+NewLine+
'HEIGHT 3D=Тривимірна висота'+NewLine+
'LINE MODE=Режим лінії'+NewLine+
'OVERLAP=Перекриття'+NewLine+
'STACK 100%=Стопка 100%'+NewLine+
'CLICKABLE=Для клацання'+NewLine+
'AVAILABLE=Доступно'+NewLine+
'SELECTED=Виділиний'+NewLine+
'DATASOURCE=Джерело даних'+NewLine+
'GROUP BY=Групувати по'+NewLine+
'CALC=Калькулятор'+NewLine+
'OF=of'+NewLine+
'SUM=Sum'+NewLine+
'COUNT=Кількість'+NewLine+
'HIGH=Високий'+NewLine+
'LOW=Низький'+NewLine+
'AVG=Avg'+NewLine+
'HOUR=Hour'+NewLine+
'DAY=Day'+NewLine+
'WEEK=Week'+NewLine+
'WEEKDAY=WeekDay'+NewLine+
'MONTH=Month'+NewLine+
'QUARTER=Quarter'+NewLine+
'YEAR=Year'+NewLine+
'HOLE %=Діра %'+NewLine+
'RESET POSITIONS=Скидання позиції'+NewLine+
'MOUSE BUTTON=Кнопка мишки'+NewLine+
'ENABLE DRAWING=Включити малювання'+NewLine+
'ENABLE SELECT=Включити вибір'+NewLine+
'ENHANCED=Удосконалений'+NewLine+
'ERROR WIDTH=Ширина помилки'+NewLine+
'WIDTH UNITS=Одиниці ширини'+NewLine+
'PERCENT=Відсоток'+NewLine+
'LEFT AND RIGHT=Ліворуч і праворуч'+NewLine+
'TOP AND BOTTOM=Зверху і знизу'+NewLine+
'BORDER EDITOR=Редактор границі'+NewLine+
'DASH=Штрихова'+NewLine+
'DOT=Пунктирна'+NewLine+
'DASH DOT=Штрих пунктирна'+NewLine+
'DASH DOT DOT=Штрих-дот пунктирна'+NewLine+
'CALCULATE EVERY=Обчислити кожний'+NewLine+
'ALL POINTS=Усі точки'+NewLine+
'NUMBER OF POINTS=Кількість точек'+NewLine+
'RANGE OF VALUES=Діапазон значень'+NewLine+
'FIRST=Перший'+NewLine+
'LAST=Останній'+NewLine+
'TEEPREVIEW EDITOR=TeePreview редактор'+NewLine+
'ALLOW MOVE=Дозволити переміщення'+NewLine+
'ALLOW RESIZE=Дозволити зміну розміру'+NewLine+
'DRAG IMAGE=Перетягнути зображення'+NewLine+
'AS BITMAP=Як бітовий образ'+NewLine+
'SHOW IMAGE=Показати зображення'+NewLine+
'MARGINS=Границі'+NewLine+
'SIZE=Розмір'+NewLine+
'3D %=Тривимірний %'+NewLine+
'ZOOM=Збільшення'+NewLine+
'ELEVATION=Підйом'+NewLine+
'100%=100%'+NewLine+
'HORIZ. OFFSET=Гориз. зміщення'+NewLine+
'VERT. OFFSET=Верт. зміщення'+NewLine+
'PERSPECTIVE=Перспектива'+NewLine+
'ANGLE=Кут'+NewLine+
'ORTHOGONAL=Ортогональна'+NewLine+
'ZOOM TEXT=Збільшити текст'+NewLine+
'SCALES=Луска'+NewLine+
'TICKS=Позиції'+NewLine+
'MINOR=Другорядний'+NewLine+
'MAXIMUM=Максимум'+NewLine+
'MINIMUM=Мінімум'+NewLine+
'(MAX)=(max)'+NewLine+
'(MIN)=(min)'+NewLine+
'DESIRED INCREMENT=Бажане прирощення'+NewLine+
'(INCREMENT)=(прирощення)'+NewLine+
'LOG BASE=Основа логарифма'+NewLine+
'LOGARITHMIC=Логарифмічний'+NewLine+
'MIN. SEPARATION %=Мін. поділ %'+NewLine+
'MULTI-LINE=Множина ліній'+NewLine+
'LABEL ON AXIS=Мітка на осі'+NewLine+
'ROUND FIRST=Округлити перше'+NewLine+
'MARK=Потмітка'+NewLine+
'LABELS FORMAT=Формат міток'+NewLine+
'EXPONENTIAL=Експонентний'+NewLine+
'DEFAULT ALIGNMENT=Вирівнювання за замовчуванням'+NewLine+
'LEN=Длина'+NewLine+
'INNER=Внутрішній'+NewLine+
'AT LABELS ONLY=Тільки на мітках'+NewLine+
'CENTERED=Центрований'+NewLine+
'POSITION %=Позиція %'+NewLine+
'START %=Початок %'+NewLine+
'END %=Кінець %'+NewLine+
'OTHER SIDE=Другий бік'+NewLine+
'AXES=Осі'+NewLine+
'BEHIND=Позаду'+NewLine+
'CLIP POINTS=Точки вирізу'+NewLine+
'PRINT PREVIEW=Перегляд друку'+NewLine+
'MINIMUM PIXELS=Мінімально пікселей'+NewLine+
'ALLOW=Дозволити'+NewLine+
'ANIMATED=Анимованнй'+NewLine+
'MIDDLE=Посредині'+NewLine+
'ALLOW SCROLL=Дозволити скролінг'+NewLine+
'TEEOPENGL EDITOR=Редактор TeeOpenGL'+NewLine+
'AMBIENT LIGHT=Навколишне світло'+NewLine+
'SHININESS=Сяво'+NewLine+
'FONT 3D DEPTH=Тривимірна глубина шрифту'+NewLine+
'ACTIVE=Активний'+NewLine+
'FONT OUTLINES=Арбис шрифту'+NewLine+
'SMOOTH SHADING=Плавне затінення'+NewLine+
'LIGHT=Світло'+NewLine+
'Y=Y'+NewLine+
'INTENSITY=Інтенсивність'+NewLine+
'BEVEL=Фаска'+NewLine+
'FRAME=Рамка'+NewLine+
'ROUND FRAME=Округлена рамка'+NewLine+
'LOWERED=Понижений'+NewLine+
'RAISED=Піднятий'+NewLine+
'SYMBOLS=Символи'+NewLine+
'TEXT STYLE=Стиль тексту'+NewLine+
'LEGEND STYLE=Легенда стилей'+NewLine+
'VERT. SPACING=Вертикальний відступ'+NewLine+
'SERIES NAMES=Назви серій'+NewLine+
'SERIES VALUES=Значення серії'+NewLine+
'LAST VALUES=Останне значення'+NewLine+
'PLAIN=Плоский'+NewLine+
'LEFT VALUE=Ліве значення'+NewLine+
'RIGHT VALUE=Праве значеня'+NewLine+
'LEFT PERCENT=Відсотків зліва'+NewLine+
'RIGHT PERCENT=Відсотків праворуч'+NewLine+
'X VALUE=Значення по X'+NewLine+
'X AND VALUE=X та Значення'+NewLine+
'X AND PERCENT=X та Відсоток'+NewLine+
'CHECK BOXES=Кнопки вибору'+NewLine+
'DIVIDING LINES=Розділювальні лінії'+NewLine+
'FONT SERIES COLOR=Колір сімейства шрифтів'+NewLine+
'POSITION OFFSET %=Відступ позиції %'+NewLine+
'MARGIN=Границя'+NewLine+
'RESIZE CHART=Зміниті розмір діаграми'+NewLine+
'CONTINUOUS=Безперервний'+NewLine+
'POINTS PER PAGE=Точек на сторінку'+NewLine+
'SCALE LAST PAGE=Масштабувати останню сторінику'+NewLine+
'CURRENT PAGE LEGEND=Легенда поточної сторінки'+NewLine+
'PANEL EDITOR=Редактор панелей'+NewLine+
'BACKGROUND=Фон'+NewLine+
'BORDERS=Границі'+NewLine+
'BACK IMAGE=Фонове зображення'+NewLine+
'STRETCH=Подовжити'+NewLine+
'TILE=Заголовок'+NewLine+
'BEVEL INNER=Внутрішній скіс'+NewLine+
'BEVEL OUTER=Зовнішній скіс'+NewLine+
'MARKS=Потмітки'+NewLine+
'DATA SOURCE=Джерело даних'+NewLine+
'SORT=Сортирувати'+NewLine+
'CURSOR=Курсор'+NewLine+
'SHOW IN LEGEND=Показати в легенді'+NewLine+
'FORMATS=Формати'+NewLine+
'VALUES=Значення'+NewLine+
'PERCENTS=Відсотки'+NewLine+
'HORIZONTAL AXIS=Горизонтальна вісь'+NewLine+
'DATETIME=Дата и час'+NewLine+
'VERTICAL AXIS=Вертикальна вісь'+NewLine+
'ASCENDING=Наростаючий'+NewLine+
'DESCENDING=Убутний'+NewLine+
'DRAW EVERY=Креслити кожний'+NewLine+
'CLIPPED=Урізаний'+NewLine+
'ARROWS=Стрілки'+NewLine+
'MULTI LINE=Множина ліній'+NewLine+
'ALL SERIES VISIBLE=Усі серії видимі'+NewLine+
'LABEL=Мітка'+NewLine+
'LABEL AND PERCENT=Мітка та відсоток'+NewLine+
'LABEL AND VALUE=Мітка та значення'+NewLine+
'PERCENT TOTAL=Усього відсотків'+NewLine+
'LABEL AND PERCENT TOTAL=Мітка та усього відсотків'+NewLine+
'X AND Y VALUES=Значення по X та Y'+NewLine+
'MANUAL=Вручню'+NewLine+
'RANDOM=Випадково'+NewLine+
'FUNCTION=Функція'+NewLine+
'NEW=Новий'+NewLine+
'EDIT=Редагувати'+NewLine+
'PERSISTENT=Постійний'+NewLine+
'ADJUST FRAME=Настроїти рамку'+NewLine+
'SUBTITLE=Підзаголовок'+NewLine+
'SUBFOOT=Підпідсумок'+NewLine+
'FOOT= Підсумок'+NewLine+
'VISIBLE WALLS=Видимі стіни'+NewLine+
'BACK=Задній фон'+NewLine+
'DIF. LIMIT=Різниця ліміту'+NewLine+
'ABOVE=Вище'+NewLine+
'WITHIN=Усередені'+NewLine+
'BELOW=Нижче'+NewLine+
'CONNECTING LINES=Сполучні лінії'+NewLine+
'BROWSE=Перегляд'+NewLine+
'TILED=Замощений'+NewLine+
'INFLATE MARGINS=Роздути границі'+NewLine+
'SQUARE=Квадрат'+NewLine+
'DOWN TRIANGLE=Нижній трикутник'+NewLine+
'SMALL DOT=Маленька точка'+NewLine+
'GLOBAL=Глобальний'+NewLine+
'SHAPES=Форми'+NewLine+
'BRUSH=Кисть'+NewLine+
'DELAY=Затримка'+NewLine+
'MSEC.=мілісек.'+NewLine+
'MOUSE ACTION=Дія мишки'+NewLine+
'MOVE=Рух'+NewLine+
'CLICK=Клацнути'+NewLine+
'DRAW LINE=Малювати лінію'+NewLine+
'EXPLODE BIGGEST=Переглянути найбільше'+NewLine+
'TOTAL ANGLE=Повний кут'+NewLine+
'GROUP SLICES=Зрізи груп'+NewLine+
'BELOW %=Меньш %'+NewLine+
'BELOW VALUE=Значення нижче'+NewLine+
'OTHER=Друге'+NewLine+
'PATTERNS=Шаблони'+NewLine+
'SIZE %=Розмір %'+NewLine+
'SERIES DATASOURCE TEXT EDITOR=Редактор наборів даних для серій'+NewLine+
'FIELDS=Поля'+NewLine+
'NUMBER OF HEADER LINES=Кількість рядків заголовка'+NewLine+
'SEPARATOR=Роздільник'+NewLine+
'COMMA=Кома'+NewLine+
'SPACE=Пробіл'+NewLine+
'TAB=Табуляція'+NewLine+
'FILE=Файл'+NewLine+
'WEB URL=Адрес сторінки в Інтернет'+NewLine+
'LOAD=Загрузити'+NewLine+
'C LABELS=C Мітки'+NewLine+
'R LABELS=R Мітки'+NewLine+
'C PEN=C Перо'+NewLine+
'R PEN=R Перо'+NewLine+
'STACK GROUP=Група стопки'+NewLine+
'MULTIPLE BAR=Декілька стовпців'+NewLine+
'SIDE=Сторона'+NewLine+
'SIDE ALL=Уся сторона'+NewLine+
'DRAWING MODE=Режим малювання'+NewLine+
'WIREFRAME=Дротова'+NewLine+
'DOTFRAME=Точечна'+NewLine+
'SMOOTH PALETTE=Плавна палітра'+NewLine+
'SIDE BRUSH=Бокова кисть'+NewLine+
'ALL RIGHTS RESERVED.=Усі права захищені.'+NewLine+
'VISIT OUR WEB SITE !=Відвідайте нашу сторінку в інтернет !'+NewLine+
'TEECHART WIZARD=Майстер TeeChart'+NewLine+
'SELECT A CHART STYLE=Оберіть вид діаграми'+NewLine+
'DATABASE CHART=Діаграма, звязана з даними'+NewLine+
'NON DATABASE CHART= Діаграмма, не звязана з даними '+NewLine+
'SELECT A DATABASE TABLE=Оберіть таблицю базы данных'+NewLine+
'ALIAS=Псевдонім'+NewLine+
'TABLE=Таблиця'+NewLine+
'BORLAND DATABASE ENGINE=Borland Database Engine'+NewLine+
'MICROSOFT ADO=Microsoft ADO'+NewLine+
'SELECT THE DESIRED FIELDS TO CHART=Оберіть необхідні поля'+NewLine+
'SELECT A TEXT LABELS FIELD=Оберіть мітки для полей даних'+NewLine+
'CHOOSE THE DESIRED CHART TYPE=Оберіть бажаний тип діаграми'+NewLine+
'2D=Двомірний'+NewLine+
'CHART PREVIEW=Перегляд діаграми'+NewLine+
'SHOW LEGEND=Показати легенду'+NewLine+
'SHOW MARKS=Показати помітки'+NewLine+
'< BACK=< Назад'+NewLine+
'EXPORT CHART=Експортувати діаграму'+NewLine+
'PICTURE=Зображення'+NewLine+
'NATIVE=TeeFile'+NewLine+
'KEEP ASPECT RATIO=Зберігати коефіцієнт стиску'+NewLine+
'INCLUDE SERIES DATA=Включити дані серій'+NewLine+
'FILE SIZE=Розмір файлу'+NewLine+
'DELIMITER=Роздільник'+NewLine+
'XML=XML'+NewLine+
'HTML TABLE=HTML Таблиця'+NewLine+
'EXCEL=Excel'+NewLine+
'COLON=Двокрапка'+NewLine+
'INCLUDE=Включити'+NewLine+
'POINT LABELS=Мітка точки'+NewLine+
'POINT INDEX=Індекс точки'+NewLine+
'HEADER=Заголовок'+NewLine+
'COPY=Копіювати'+NewLine+
'SAVE=Зберегти'+NewLine+
'SEND=Відправити'+NewLine+
'FUNCTIONS=Функції'+NewLine+
'ADX=ADX'+NewLine+
'AVERAGE=Середній'+NewLine+
'BOLLINGER=Dividieren'+NewLine+
'DIVIDE=Розділити'+NewLine+
'EXP. AVERAGE=Мат. очикування'+NewLine+
'EXP.MOV.AVRG.=Gleit.Durchschn.'+NewLine+
'MACD=MACD'+NewLine+
'MOMENTUM=Momentum'+NewLine+
'MOMENTUM DIV=Momentum Div'+NewLine+
'MOVING AVRG.=Multiplizieren'+NewLine+
'MULTIPLY=Перемножити'+NewLine+
'R.S.I.=R.S.I.'+NewLine+
'ROOT MEAN SQ.=Квадратний корінь'+NewLine+
'STD.DEVIATION=Subtrahieren'+NewLine+
'STOCHASTIC=Стохастичний'+NewLine+
'SUBTRACT=Вирахування'+NewLine+
'SOURCE SERIES=Серії джерел'+NewLine+
'TEECHART GALLERY=Галерея TeeChart'+NewLine+
'DITHER=Розмивати'+NewLine+
'REDUCTION=Зменьшення'+NewLine+
'COMPRESSION=Компресія'+NewLine+
'LZW=LZW'+NewLine+
'RLE=RLE'+NewLine+
'NEAREST=Найближчий'+NewLine+
'FLOYD STEINBERG=Флойд Стейнберг'+NewLine+
'STUCKI=Stucki'+NewLine+
'SIERRA=Sierra'+NewLine+
'JAJUNI=JaJuNI'+NewLine+
'STEVE ARCHE=Стів Арч'+NewLine+
'BURKES=Burkes'+NewLine+
'WINDOWS 20=Windows 20'+NewLine+
'WINDOWS 256=Windows 256'+NewLine+
'WINDOWS GRAY=Windows сірий'+NewLine+
'GRAY SCALE=Відтінки сірого'+NewLine+
'NETSCAPE=Netscape'+NewLine+
'QUANTIZE=Квантовати'+NewLine+
'QUANTIZE 256=Квантовати 256'+NewLine+
'% QUALITY=% Якість'+NewLine+
'PERFORMANCE=Продуктивність'+NewLine+
'QUALITY=Якість'+NewLine+
'SPEED=Швидкість'+NewLine+
'COMPRESSION LEVEL=Ступінь стиску'+NewLine+
'CHART TOOLS GALLERY=Галерея Chart Tools'+NewLine+
'ANNOTATION=Аннотація'+NewLine+
'AXIS ARROWS=Стрілки осей'+NewLine+
'COLOR BAND=Кольоровий край'+NewLine+
'COLOR LINE=Кольорова лінія'+NewLine+
'DRAG MARKS=Перемістити позначки'+NewLine+
'MARK TIPS=Відзначити підказки'+NewLine+
'NEAREST POINT=Найближча точка'+NewLine+
'ROTATE=Обертати'+NewLine+
'YES=Да'+NewLine+

{$IFDEF TEEOCX}
'TEECHART PRO -- SELECT ADO DATASOURCE=TeeChart Pro -- Виберіть ADO DataSource'+NewLine+
'CONNECTION=Зєднання'+NewLine+
'DATASET=Dataset'+NewLine+
'TABLE=Таблиця'+NewLine+
'SQL=SQL'+NewLine+
'SYSTEM TABLES=Системні таблиці'+NewLine+
'LOGIN PROMPT=Запрошення для вводу реєстраційного імені'+NewLine+
'SELECT=Вибір'+NewLine+
'TEECHART IMPORT=TeeChart Iмпорт'+NewLine+
'IMPORT CHART FROM=Імпортувати Chart з'+NewLine+
'IMPORT NOW=Імпортувати зараз'+NewLine+
'EDIT CHART=Редагувати Chart'+NewLine+
{$ENDIF}

'BEVEL SIZE=Розмір фаски'+NewLine+
'DELETE ROW=Видалити ряд'+NewLine+
'VOLUME SERIES=Серія звуку'+NewLine+
'SINGLE=Один'
;
  end;
end;

Procedure TeeCreateUkrainian2;
begin
  if Assigned(TeeUkrainianLanguage) then
  begin
    TeeUkrainianLanguage.Text:=TeeUkrainianLanguage.Text+
'REMOVE CUSTOM COLORS=Видалити додаткові кольори'+NewLine+
'USE PALETTE MINIMUM=Використовувати мінімальну палітру'+NewLine+
'AXIS MAXIMUM=Максимум вісі'+NewLine+
'AXIS CENTER=Центр вісі'+NewLine+
'AXIS MINIMUM=Мінімум вісі'+NewLine+
'DAILY (NONE)=Щодня (Нічого)'+NewLine+
'WEEKLY=Щотижня'+NewLine+
'MONTHLY=Щомісяця'+NewLine+
'BI-MONTHLY=Раз на два місяця'+NewLine+
'QUARTERLY=Чвертю'+NewLine+
'YEARLY=Щорічно'+NewLine+
'DATETIME PERIOD=Денний період'+NewLine+
'CASE SENSITIVE= Чутливий до регістру'+NewLine+
'DRAG STYLE=Перетягнути стиль'+NewLine+
'SQUARED=Квадратний'+NewLine+
'GRID 3D SERIES=Сітка 3D серії'+NewLine+
'DARK BORDER=Темна границя'+NewLine+
'PIE SERIES=Серія пирога'+NewLine+
'FOCUS=Фокус'+NewLine+
'EXPLODE=Вибух'+NewLine+
'FACTOR=Фактор'+NewLine+
'CHART FROM TEMPLATE (*.TEE FILE)=Діаграма з шаблону (*.tee файл)'+NewLine+
'OPEN TEECHART TEMPLATE FILE FROM=Відкрийте файл шаблону TeeChart з'+NewLine+
'BINARY=Бінарний'+NewLine+
'VOLUME OSCILLATOR=Генератор звуку'+NewLine+
'PIE SLICES=Частини пирога'+NewLine+
'ARROW WIDTH=Ширина стрілки'+NewLine+
'ARROW HEIGHT=Висота стрілки'+NewLine+
'DEFAULT COLOR=Колір за замовченням'+NewLine+
'PERIOD=Період'+NewLine+
'UP=Вгору'+NewLine+
'DOWN=Вниз'+NewLine+
'SHADOW EDITOR=Редактор тіні'+NewLine+
'CALLOUT=Виноска'+NewLine+
'TEXT ALIGNMENT=Розташування тексту'+NewLine+
'DISTANCE=Відстань'+NewLine+
'ARROW HEAD=Вістря стрілки'+NewLine+
'POINTER=Покажчик'+NewLine+
'AVAILABLE LANGUAGES=Доступні мови'+NewLine+
'CHOOSE A LANGUAGE=Виберіть мову'+NewLine+
'CALCULATE USING=Разрахуйте використання'+NewLine+
'EVERY NUMBER OF POINTS=Кожний номер точок'+NewLine+
'EVERY RANGE=Кожний інтевал'+NewLine+
'INCLUDE NULL VALUES=Включати значення Null'+NewLine+
'DATE=Дата'+NewLine+
'ENTER DATE=Введіть дату'+NewLine+
'ENTER TIME= Введіть час'+NewLine+
'DEVIATION=Девіація'+NewLine+
'UPPER=Верхній'+NewLine+
'LOWER=Нижній'+NewLine+
'NOTHING=Нічого'+NewLine+
'LEFT TRIANGLE=Лівий трикутник'+NewLine+
'RIGHT TRIANGLE=Правий трикутник'+NewLine+
'SHOW PREVIOUS BUTTON=Показати попередню кнопку'+NewLine+
'SHOW NEXT BUTTON=Показати наступну кнопку'+NewLine+
'CONSTANT=Константа'+NewLine+
'SHOW LABELS=Показати ярлики'+NewLine+
'SHOW COLORS=Показати кольори'+NewLine+
'XYZ SERIES=XYZ серії'+NewLine+
'SHOW X VALUES=Показати значення Х'+NewLine+
'ACCUMULATE=Накопичувати'+NewLine+
'STEP=Крок'+NewLine+
'DRAG REPAINT=Потягніть для перемальовання'+NewLine+
'NO LIMIT DRAG=Без меж'+NewLine+
'SMOOTH=Згладжування'+NewLine+
'INTERPOLATE=Інтерполювати'+NewLine+
'START X=Старт Х'+NewLine+
'NUM. POINTS=Кількість точок'+NewLine+
'COLOR EACH LINE=Розфарбувати кожну лінію'+NewLine+
'SORT BY=Сортирувати по'+NewLine+
'(NONE)=(Нічого)'+NewLine+
'CALCULATION=Розрахунок'+NewLine+
'GROUP=Група'+NewLine+
'WEIGHT=Вага'+NewLine+
'EDIT LEGEND=Редагувати легенду'+NewLine+
'ROUND=Круглий'+NewLine+
'FLAT=Плоский'+NewLine+
'DRAW ALL=Креслити все'+NewLine+
'IGNORE NULLS=Ігнорувати Null'+NewLine+
'OFFSET=Зміщення'+NewLine+
'Z %= Z %'+NewLine+
'LIGHT 0=Світло 0'+NewLine+
'LIGHT 1= Світло 1'+NewLine+
'LIGHT 2= Світло 2'+NewLine+
'DRAW STYLE=Креслити стиль'+NewLine+
'POINTS=Точки'+NewLine+
'DEFAULT BORDER=Границя за замовченням'+NewLine+
'SHOW PAGE NUMBER=Показати номер сторінки'+NewLine+
'SEPARATION=Розподіл'+NewLine+
'ROUND BORDER=Кругла границя'+NewLine+
'NUMBER OF SAMPLE VALUES=Кількість еталонних значень'+NewLine+
'RESIZE PIXELS TOLERANCE=Змінити розмір'+NewLine+
'FULL REPAINT=Повне перемальовання'+NewLine+
'END POINT=Кінцева точка'+NewLine+
'BAND 1=Полоса 1'+NewLine+
'BAND 2=Полоса 2'+NewLine+
'TRANSPOSE NOW=Перемістити зараз'+NewLine+
'PERIOD 1=Період 1'+NewLine+
'PERIOD 2=Період 2'+NewLine+
'PERIOD 3=Період 3'+NewLine+
'HISTOGRAM=Гістограма'+NewLine+
'EXP. LINE=Розширена лінія'+NewLine+
'WEIGHTED=Зважений'+NewLine+
'WEIGHTED BY INDEX=Зважений по індексу'+NewLine+
'BOX SIZE=Розмір коробки'+NewLine+
'REVERSAL AMOUNT=Реверсивне значення'+NewLine+
'PERCENTAGE=Процент'+NewLine+
'COMPLETE R.M.S.=Закінчений R.M.S.'+NewLine+
'BUTTON=Кнопка'+NewLine+
'ALL=Все'+NewLine+
'START AT MIN. VALUE=Почати з мін. значення'+NewLine+
'EXECUTE !=Виконати !'+NewLine+
'IMAG. SYMBOL=Символ малюнка'+NewLine+
'SELF STACK=Самонакопичування'+NewLine+
'SIDE LINES=Бокові лінії'+NewLine+
'EXPORT DIALOG=Діалог експорту'+NewLine+
'POINT COLORS=Кольорові точки'+NewLine+
'OUTLINE GRADIENT=Градієнт арбіса'+NewLine+
'CUMULATIVE=Накопчувальний'+NewLine+
'CURVE FITTING=Підгін кривих'+NewLine+
'EXP.TREND=Розширений тренд'+NewLine+
'TREND=Тренд'+NewLine+
'Y = F(X)=Y = F(X)'+NewLine+
'RADIAL=Радіальний'+NewLine+
'BALANCE=Баланс'+NewLine+
'RADIAL OFFSET=Радіальне зміщення'+NewLine+
'HORIZ=Гориз'+NewLine+
'VERT=Верт'+NewLine+
'DRAG POINT=Потягніть точку'+NewLine+
'COVER=Покриття'+NewLine+
'VALUE SOURCE=Значення джерела'+NewLine+
'SLANT CUBE=Нахилений куб'+NewLine+
'TICK LINES=Tick лінії'+NewLine+
'% BAR DEPTH=% Глибини бруска'+NewLine+
'METAL=Метал'+NewLine+
'WOOD=Дерево'+NewLine+
'STONE=Камінь'+NewLine+
'CLOUDS=Хмари'+NewLine+
'GRASS=Трава'+NewLine+
'FIRE=Вогонь'+NewLine+
'SNOW=Сніг'+NewLine+
'HIGH-LOW=HIGH-LOW'+NewLine+
'VIEW SERIES NAMES=Дивитись імена серій'+NewLine+
'EDIT COLOR=Редагувати колір'+NewLine+
'MAKE NULL POINT=Зробити нульову точку'+NewLine+
'APPEND ROW=Додати ряд'+NewLine+
'TEXT FONT=Шрифт тексту'+NewLine+
'CHART THEME SELECTOR=Селектор теми графіку'+NewLine+
'PREVIEW=Попередній перегляд'+NewLine+
'THEMES=Теми'+NewLine+
'COLOR PALETTE=Палітра кольорів'+NewLine+
'VIEW 3D=Перегляд 3D'+NewLine+
'SCALE=Масштаб'+NewLine+
'MARGIN %=Поле %'+NewLine+
'DRAW BEHIND AXES=Малювати позаду осей'+NewLine+
'X GRID EVERY=X Сітка кожна'+NewLine+
'Z GRID EVERY=Z Сітка кожна'+NewLine+
'DATE PERIOD=Період дати'+NewLine+
'TIME PERIOD=Період часу'+NewLine+
'USE SERIES Z=Використовуйте серії Z'+NewLine+
'NUMERIC FORMAT=Числовий формат'+NewLine+
'DATE TIME=Формат дати і часу'+NewLine+
'GEOGRAPHIC=Географічний'+NewLine+
'DECIMALS=Десятковий'+NewLine+
'FIXED=Зафіксований'+NewLine+
'THOUSANDS=Тисячі'+NewLine+
'CURRENCY=Валюта'+NewLine+
'VIEWS=Види'+NewLine+
'ALTERNATE=Перемінний'+NewLine+
'ZOOM ON UP LEFT DRAG=Масштаб вкл уверх наліво тягнути'+NewLine+
'FIXED POSITION=Зафіксована позиція'+NewLine+
'NO CHECK BOXES=Без віконцев мітки'+NewLine+
'RADIO BUTTONS=Селективні кнопки'+NewLine+
'Z DATETIME=Z дата'+NewLine+
'SYMBOL=Символ'+NewLine+
'AUTO HIDE=Ховати автоматично'+NewLine+
'GALLERY=Галерея'+NewLine+
'INVERTED GRAY=Інвертований сірий'+NewLine+
'RAINBOW=Райдуга'+NewLine+
'TEECHART LIGHTING=TEECHART підсвітка'+NewLine+
'LINEAR=Лінійний'+NewLine+
'SPOTLIGHT=Прожектор'+NewLine+
'SHAPE INDEX=Індекс форми'+NewLine+
'CLOSED=Закритий'+NewLine+
'DESIGN TIME OPTIONS=Опціі при проектуванні'+NewLine+
'LANGUAGE=Мова'+NewLine+
'CHART GALLERY=Галерея графіків'+NewLine+
'MODE=Режим'+NewLine+
'CHART EDITOR=Редактор графіка'+NewLine+
'REMEMBER SIZE=Запам`ятати розмір'+NewLine+
'REMEMBER POSITION=Запам`ятати позицію'+NewLine+
'TREE MODE=Режим дерево'+NewLine+
'RESET=Скиданя'+NewLine+
'NEW CHART=Новий графік'+NewLine+
'DEFAULT THEME=Тема за замовчуванням'+NewLine+
'TEECHART DEFAULT=Teechart за замовчуванням'+NewLine+
'CLASSIC=Класичний'+NewLine+
'WEB=Web'+NewLine+
'WINDOWS XP=Windows XP'+NewLine+
'BLUES=Блюз'+NewLine+
'MULTIPLE PIES=Складений пиріг'+NewLine+
'3D GRADIENT=3D градієнт'+NewLine+
'DISABLE=Блокувати'+NewLine+
'COLOR EACH SLICE=Розфарбувати кожну частку'+NewLine+
'BASE LINE=Базова лінія'+NewLine+
'INITIAL DELAY=Начальна пауза'+NewLine+
'THUMB=Перст'+NewLine+
'AUTO-REPEAT=Автоповтор'+NewLine+
'BACK COLOR=Чорний колір'+NewLine+
'HANDLES=Ручки'+NewLine+
'ALLOW RESIZE CHART=Дозволити зміну розміру графіка'+NewLine+
'LOOP=Цикл'+NewLine+
'NO=Ні'+NewLine+
'ONE WAY=В одну сторону'+NewLine+
'CIRCULAR=Круглий'+NewLine+
'SERIES 2=Серія 2'+NewLine+
'DRAW BEHIND SERIES=Малювати позаду серій'+NewLine+
'SURFACE=Поверхня'+NewLine+
'CELL=Клітка'+NewLine+
'ROW=Ряд'+NewLine+
'COLUMN=Колонка'+NewLine+
'FAST BRUSH=Швидка кисть'+NewLine+
'SVG OPTIONS=SVG опціі'+NewLine+
'TEXT ANTI-ALIAS=ANTI-ALIAS текст'+NewLine+
'THEME=Тема'+NewLine+
'TEXT QUOTES=Лапки текста'+NewLine+
'PERIMETER=Периметр'+NewLine+
'ACE=Частка'+NewLine+
'BUSINESS=Бізнес'+NewLine+
'CARIBE SUN=Карибське сонце'+NewLine+
'CLEAR DAY=Ясний день'+NewLine+
'DESERT=Пустеля'+NewLine+
'FARM=Ферма'+NewLine+
'FUNKY=Круто'+NewLine+
'GOLF=Гольф'+NewLine+
'HOT=Гарячий'+NewLine+
'NIGHT=Ніч'+NewLine+
'PASTEL=Пастель'+NewLine+
'SEA=Море'+NewLine+
'SEA 2=Море 2'+NewLine+
'SUNSET=Захід сонця'+NewLine+
'TROPICAL=Тропічний'+NewLine+
'DIAGONAL UP=Діагональ вгору'+NewLine+
'DIAGONAL DOWN=Діагональ вниз'+NewLine+
'HIDE TRIANGLES=Сховати трикутники'+NewLine+
'MIRRORED=Дзеркально'
;
  end;
end;

Procedure TeeSetUkrainian;
begin
  TeeCreateUkrainian;
  TeeCreateUkrainian2;
  TeeLanguage:=TeeUkrainianLanguage;
  TeeUkrainianConstants;
  TeeLanguageHotKeyAtEnd:=False;
  TeeLanguageCanUpper:=True;
end;

initialization
finalization
  FreeAndNil(TeeUkrainianLanguage);
end.
