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
  TeeMsg_Copyright          :='דוד ברנדה 1995-2021 ©';
  TeeMsg_LegendFirstValue   :='ראשון ערך של מקרא חייב ליהות > 0';
  TeeMsg_LegendColorWidth   :='רוחב צבע של מקרא חייב ליהות > 0%';
  TeeMsg_SeriesSetDataSource:='אין תרשים-אבא לבדוק מקור נתונים';
  TeeMsg_SeriesInvDataSource:='אין מקור נתונים נכון: %s';
  TeeMsg_AxisLogDateTime    :='ציר של תאריך/זמן לא יכול ליהות לוגריטמי';
  TeeMsg_AxisLogNotPositive :='ציר לוגריטמי של ערכיםןמיו ומקס חייב ליהות >= 0';
  TeeMsg_AxisLabelSep       :='הפרדה של תוויות % חייב ליהות גדול מ-0';
  TeeMsg_AxisIncrementNeg   :='הגדלת ציר חייבת ליהות >= 0';
  TeeMsg_AxisMinMax         :='ערך מינמלי של ציר חייבת ליהות <= מקסימום';
  TeeMsg_AxisMaxMin         :='ערך מקסימלי של ציר חייבת ליהות >= מינימום';
  TeeMsg_AxisLogBase        :='בסיס לוגריטמי של ציר חייב ליהות >= 2';
  TeeMsg_MaxPointsPerPage   :='חייב ליהות >= 0 MaxPointsPerPage';
  TeeMsg_CircularSeries     :='תלויות חוזרות של סידרות אסורות';

  TeeMsg_DefaultPercentOf   :='%s of %s';
  TeeMsg_DefaultPercentOf2  :='%s'+NewLine+'of %s';
  TeeMsg_DefPercentFormat   :='##0.## %';
  TeeMsg_DefValueFormat     :='#,##0.###';
  TeeMsg_DefLogValueFormat  :='#.0 "x10" E+0';
  TeeMsg_AxisTitle          :='כותרת של צור';
  TeeMsg_AxisLabels         :='תוויות של ציר';
  TeeMsg_RefreshInterval    :='מרווח של רענון חייב ליהות בין 0 ל 60';
  TeeMsg_SeriesParentNoSelf :=' לא שייך Series.ParentChart';
  TeeMsg_GalleryLine        :='קו';
  TeeMsg_GalleryPoint       :='נקודה';
  TeeMsg_GalleryArea        :='שטח';
  TeeMsg_GalleryBar         :='עמודות';
  TeeMsg_GalleryHorizBar    :='עמודות אופקיות';
  TeeMsg_Stack              :='ערימה';
  TeeMsg_GalleryPie         :='עוגה';
  TeeMsg_GalleryCircled     :='מעגל';
  TeeMsg_GalleryFastLine    :='קו מהיר';
  TeeMsg_GalleryHorizLine   :='קו אופקי';

  TeeMsg_PieSample1         :='מכוניות';
  TeeMsg_PieSample2         :='טלפונים';
  TeeMsg_PieSample3         :='שולחנות';
  TeeMsg_PieSample4         :='מסכים';
  TeeMsg_PieSample5         :='מנורות';
  TeeMsg_PieSample6         :='מיקלדות';
  TeeMsg_PieSample7         :='אופניים';
  TeeMsg_PieSample8         :='כיסאות';

  TeeMsg_GalleryLogoFont    :='Courier New';
  TeeMsg_Editing            :='%s עריכה';

  TeeMsg_GalleryStandard    :='סטנדרד';
  TeeMsg_GalleryExtended    :='מורחב';
  TeeMsg_GalleryFunctions   :='פונקציות';

  TeeMsg_EditChart          :='ל&ערוך תרשים';
  TeeMsg_PrintPreview       :='הצג לפנ&י הדפסה...';
  TeeMsg_ExportChart        :='...יצ&וא תרשים';
  TeeMsg_CustomAxes         :='...צירים אישיים';

  TeeMsg_InvalidEditorClass :='%s: Invalid Editor Class: %s';
  TeeMsg_MissingEditorClass :='%s: ללא עורך דו-שיח';

  TeeMsg_GalleryArrow       :='חץ';

  TeeMsg_ExpFinish          :='סיום&';
  TeeMsg_ExpNext            :='הבא&>';

  TeeMsg_GalleryGantt       :='גנט';

  TeeMsg_GanttSample1       :='תוכנית';
  TeeMsg_GanttSample2       :='אב-טיפוס';
  TeeMsg_GanttSample3       :='פיטוח';
  TeeMsg_GanttSample4       :='מחירות';
  TeeMsg_GanttSample5       :='שיווק';
  TeeMsg_GanttSample6       :='בדיקה';
  TeeMsg_GanttSample7       :='ייצור';
  TeeMsg_GanttSample8       :='ניפוי';
  TeeMsg_GanttSample9       :='גירסה חדשה';
  TeeMsg_GanttSample10      :='בנקאות';

  TeeMsg_ChangeSeriesTitle  :='תשנה כותרת של סידרה';
  TeeMsg_NewSeriesTitle     :='כתרת של סידרה חדשה';
  TeeMsg_DateTime           :='תאריך זמן';
  TeeMsg_TopAxis            :='ציר עליון';
  TeeMsg_BottomAxis         :='ציר תחתון';
  TeeMsg_LeftAxis           :='ציר שמאל';
  TeeMsg_RightAxis          :='ציר ימין';

  TeeMsg_SureToDelete       :=' ? %s למחוק';
  TeeMsg_DateTimeFormat     :='ע&צוב תאריך וזמן:';
  TeeMsg_Default            :='ברירת מחדל';
  TeeMsg_ValuesFormat       :='ע&צוב ערכים';
  TeeMsg_Maximum            :='מקסימום';
  TeeMsg_Minimum            :='מינימום';
  TeeMsg_DesiredIncrement   :='רצויה %s הגדלה';

  TeeMsg_IncorrectMaxMinValue:=' %sערך לא נכון. סיבה ';
  TeeMsg_EnterDateTime      :='Enter [Number of Days] '+TeeMsg_HHNNSS;

  TeeMsg_SureToApply        :='?ליישם שינויים';
  TeeMsg_SelectedSeries     :='(סידרות נבחרות)';
  TeeMsg_RefreshData        :='ר&ענון נתונים';

  TeeMsg_DefaultFontSize    :={$IFDEF LINUX}'10'{$ELSE}'8'{$ENDIF};
  TeeMsg_DefaultEditorSize  :='416';
  TeeMsg_FunctionAdd        :='להוסיף';
  TeeMsg_FunctionSubtract   :='להחסיר';
  TeeMsg_FunctionMultiply   :='להכפיל';
  TeeMsg_FunctionDivide     :='לחלק';
  TeeMsg_FunctionHigh       :='גבוה';
  TeeMsg_FunctionLow        :='נמוך';
  TeeMsg_FunctionAverage    :='ממוצע';

  TeeMsg_GalleryShape       :='צורה';
  TeeMsg_GalleryBubble      :='בועה';
  TeeMsg_FunctionNone       :='עוטק';

  TeeMsg_None               :='(כלום)';

  TeeMsg_PrivateDeclarations:='{ Private declarations }';
  TeeMsg_PublicDeclarations :='{ Public declarations }';
  TeeMsg_DefaultFontName    :=TeeMsg_DefaultEngFontName;

  TeeMsg_CheckPointerSize   :='גודל של פוינטר חייב ליהות > 0';
  TeeMsg_About              :='...TeeChart אוד&ות';

  tcAdditional              :='נוסף';
  tcDControls               :='Data Controls';
  tcQReport                 :='QReport';

  TeeMsg_DataSet            :='Dataset';
  TeeMsg_AskDataSet         :='&Dataset:';

  TeeMsg_SingleRecord       :='רשומה בודדה';
  TeeMsg_AskDataSource      :=':מקור נ&תונים';

  TeeMsg_Summary            :='סיכום';

  TeeMsg_FunctionPeriod     :='משך פונקציה חייב ליהות >= 0';

  TeeMsg_WizardTab          :='עסקים';
  TeeMsg_TeeChartWizard     :='TeeChartאשף';

  TeeMsg_ClearImage         :='לנ&קות';
  TeeMsg_BrowseImage        :='...ע&יון';

  TeeMsg_WizardSureToClose  :='?TeeChart Wizard-בטוח שרוצה לסגור את ה';
  TeeMsg_FieldNotFound      :='לא קיים %s שדה';

  TeeMsg_DepthAxis          :='ציר עומק';
  TeeMsg_PieOther           :='אחר';
  TeeMsg_ShapeGallery1      :='abc';
  TeeMsg_ShapeGallery2      :='123';
  TeeMsg_ValuesX            :='X';
  TeeMsg_ValuesY            :='Y';
  TeeMsg_ValuesPie          :='עוגה';
  TeeMsg_ValuesBar          :='עמודות';
  TeeMsg_ValuesAngle        :='זווית';
  TeeMsg_ValuesGanttStart   :='התחלה';
  TeeMsg_ValuesGanttEnd     :='סוף';
  TeeMsg_ValuesGanttNextTask:='משימה הבא';
  TeeMsg_ValuesBubbleRadius :='רדיוס';
  TeeMsg_ValuesArrowEndX    :='EndX';
  TeeMsg_ValuesArrowEndY    :='EndY';
  TeeMsg_Legend             :='מקרא';
  TeeMsg_Title              :='כותרת';
  TeeMsg_Foot               :='כותרת תחתונה';
  TeeMsg_Period             :='משך';
  TeeMsg_PeriodRange        :='טווח המשך';
  TeeMsg_CalcPeriod         :=' %sלחשב כל ';
  TeeMsg_SmallDotsPen       :='נקודות קטנות';

  TeeMsg_InvalidTeeFile     :='*.'+TeeMsg_TeeExtension+' תרשים לא נכון בקובץ';
  TeeMsg_WrongTeeFileFormat :=' *.'+TeeMsg_TeeExtension+' מבנה לא נכון של קובץ';
  TeeMsg_EmptyTeeFile       :='ריק *.'+TeeMsg_TeeExtension+' קובץ';

  TeeMsg_ChartAxesCategoryName   := 'צירים של תרשים';
  TeeMsg_ChartAxesCategoryDesc   := 'תכונות ואירוים צירים של תרשים';
  TeeMsg_ChartWallsCategoryName  := 'דפנות של תרשים';
  TeeMsg_ChartWallsCategoryDesc  := 'תכונות ואירויים של דפנות תרשים';
  TeeMsg_ChartTitlesCategoryName := 'כותרות תרשים';
  TeeMsg_ChartTitlesCategoryDesc := 'תכונות ואירויים של כותרות תרשים';
  TeeMsg_Chart3DCategoryName     := 'תרשים תלת-מימדי';
  TeeMsg_Chart3DCategoryDesc     := 'תכונות ואירויים של תרשים תלת-מימדי';

  TeeMsg_CustomAxesEditor       :='אישי ';
  TeeMsg_Series                 :='סידרות';
  TeeMsg_SeriesList             :='סידרות...';

  TeeMsg_PageOfPages            :=' %d of %d דף';
  TeeMsg_FileSize               :='%d bytes';

  TeeMsg_First  :='ראשון';
  TeeMsg_Prior  :='קודם';
  TeeMsg_Next   :='הבא';
  TeeMsg_Last   :='אחרון';
  TeeMsg_Insert :='הוספה';
  TeeMsg_Delete :='למחוק';
  TeeMsg_Edit   :='עריכה';
  TeeMsg_Post   :='לשלוח';
  TeeMsg_Cancel :='לבטל';

  TeeMsg_All    :='(הכול)';
  TeeMsg_Index  :='אינדקס';
  TeeMsg_Text   :='טקסט';

  TeeMsg_AsBMP        :='as &Bitmap';
  TeeMsg_BMPFilter    :='Bitmaps (*.bmp)|*.bmp';
  TeeMsg_AsEMF        :='as &Metafile';
  TeeMsg_EMFFilter    :='Enhanced Metafiles (*.emf)|*.emf|Metafiles (*.wmf)|*.wmf';
  TeeMsg_ExportPanelNotSet := 'Panel property is not set in Export format';

  TeeMsg_Normal    :='נורמלי';
  TeeMsg_NoBorder  :='אין גבולות';
  TeeMsg_Dotted    :='מקובקב';
  TeeMsg_Colors    :='צבעים';
  TeeMsg_Filled    :='ממולא';
  TeeMsg_Marks     :='סימנים';
  TeeMsg_Stairs    :='מדרגות';
  TeeMsg_Points    :='נקודות';
  TeeMsg_Height    :='גובה';
  TeeMsg_Hollow    :='חלל';
  TeeMsg_Point2D   :='Point 2D';
  TeeMsg_Triangle  :='משולש';
  TeeMsg_Star      :='כוכב';
  TeeMsg_Circle    :='עגול';
  TeeMsg_DownTri   :='Down Tri.';
  TeeMsg_Cross     :='צלב';
  TeeMsg_Diamond   :='יהלום';
  TeeMsg_NoLines   :='אין קווים';
  TeeMsg_Stack100  :='ערימה 100%';
  TeeMsg_Pyramid   :='פירמידה';
  TeeMsg_Ellipse   :='אליפסה';
  TeeMsg_InvPyramid:='פירמידה לא נכונה';
  TeeMsg_Sides     :='צדדים';
  TeeMsg_SideAll   :='כל הצדדים';
  TeeMsg_Patterns  :='תבניות';
  TeeMsg_Exploded  :='מפוצצת';
  TeeMsg_Shadow    :='צל';
  TeeMsg_SemiPie   :='חצי-עוגה';
  TeeMsg_Rectangle :='מלבן';
  TeeMsg_VertLine  :='קו אנכי';
  TeeMsg_HorizLine :='קו אופקי';
  TeeMsg_Line      :='קו';
  TeeMsg_Cube      :='קובייה';
  TeeMsg_DiagCross :='צלב אלכסוני';

  TeeMsg_CanNotFindTempPath    :='Temp לא נימצא סיפרייה ';
  TeeMsg_CanNotCreateTempChart :='Temp לא יכול ליצור קובץ ';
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

  TeeMsg_AskLanguage  :='...ש&פה';

  { TeeProCo }
  TeeMsg_GalleryPolar       :='פולאר';
  TeeMsg_GalleryCandle      :='נר';
  TeeMsg_GalleryVolume      :='נפח';
  TeeMsg_GallerySurface     :='משטח';
  TeeMsg_GalleryContour     :='מתאר';
  TeeMsg_GalleryBezier      :='Bezier';
  TeeMsg_GalleryPoint3D     :='נקודה 3די';
  TeeMsg_GalleryRadar       :='ראדר';
  TeeMsg_GalleryDonut       :='טבעת';
  TeeMsg_GalleryCursor      :='Cursor';
  TeeMsg_GalleryBar3D       :='עמודות 3די';
  TeeMsg_GalleryBigCandle   :='נר גדול';
  TeeMsg_GalleryLinePoint   :='Line Point';
  TeeMsg_GalleryHistogram   :='היסטוגרמה';
  TeeMsg_GalleryWaterFall   :='מפל מים';
  TeeMsg_GalleryWindRose    :='Wind Rose';
  TeeMsg_GalleryClock       :='שעון';
  TeeMsg_GalleryColorGrid   :='צבע של קוי רשת';
  TeeMsg_GalleryBoxPlot     :='BoxPlot';
  TeeMsg_GalleryHorizBoxPlot:='Horiz.BoxPlot';
  TeeMsg_GalleryBarJoin     :='עמודות חיבור';
  TeeMsg_GallerySmith       :='Smith';
  TeeMsg_GalleryPyramid     :='פירמידה';
  TeeMsg_GalleryMap         :='מפה';

  TeeMsg_PolyDegreeRange    :='Polynomial degree must be between 1 and 20';
  TeeMsg_AnswerVectorIndex   :='Answer Vector index must be between 1 and %d';
  TeeMsg_FittingError        :='Cannot process fitting';
  TeeMsg_PeriodRange         :='משך זמן חייב ליהות > 0';
  TeeMsg_ExpAverageWeight    :='ExpAverage Weight must be between 0 and 1';
  TeeMsg_GalleryErrorBar     :='עמודה טעויות';
  TeeMsg_GalleryError        :='טעות';
  TeeMsg_GalleryHighLow      :='גבוה-נמוך';
  TeeMsg_FunctionMomentum    :='מומנטום';
  TeeMsg_FunctionMomentumDiv :='מומנטום דיו';
  TeeMsg_FunctionExpAverage  :='ממוצע אקספ';
  TeeMsg_FunctionMovingAverage:='ממוצע נע';
  TeeMsg_FunctionExpMovAve   :='ממוצע נע אקספ';
  TeeMsg_FunctionRSI         :='R.S.I.';
  TeeMsg_FunctionCurveFitting:='Curve Fitting';
  TeeMsg_FunctionTrend       :='מגמה';
  TeeMsg_FunctionExpTrend    :='מגמה אקספ';
  TeeMsg_FunctionLogTrend    :='מגמה לוגריטמי';
  TeeMsg_FunctionCumulative  :='Cumulative';
  TeeMsg_FunctionStdDeviation:='Std.Deviation';
  TeeMsg_FunctionBollinger   :='Bollinger';
  TeeMsg_FunctionRMS         :='Root Mean Sq.';
  TeeMsg_FunctionMACD        :='MACD';
  TeeMsg_FunctionStochastic  :='סטוקסטיק';
  TeeMsg_FunctionADX         :='ADX';

  TeeMsg_FunctionCount       :='ספירה';
  TeeMsg_LoadChart           :='...TeeChart פתח ';
  TeeMsg_SaveChart           :='...TeeChart שמור';
  TeeMsg_TeeFiles            :='TeeChart Pro קבצים';

  TeeMsg_GallerySamples      :='אחרים';
  TeeMsg_GalleryStats        :='Stats';

  TeeMsg_CannotFindEditor    :=' %s לא נימצא טופס של עורך סידרות';


  TeeMsg_CannotLoadChartFromURL:='Error code: %d downloading Chart from URL: %s';
  TeeMsg_CannotLoadSeriesDataFromURL:='Error code: %d downloading Series data from URL: %s';

  TeeMsg_Test                :='...בדיקה';

  TeeMsg_ValuesDate          :='תאריך';
  TeeMsg_ValuesOpen          :='פתיחה';
  TeeMsg_ValuesHigh          :='גבוה';
  TeeMsg_ValuesLow           :='נמוך';
  TeeMsg_ValuesClose         :='סגור';
  TeeMsg_ValuesOffset        :='אופסט';
  TeeMsg_ValuesStdError      :='StdError';

  TeeMsg_Grid3D              :='3D קוי רשת';

  TeeMsg_LowBezierPoints     :='חייב ליהות > 1 Bezier מספר של נקודות';

  { TeeCommander component... }

  TeeCommanMsg_Normal   :='נורמלי';
  TeeCommanMsg_Edit     :='עריכה';
  TeeCommanMsg_Print    :='הדפסה';
  TeeCommanMsg_Copy     :='עותק';
  TeeCommanMsg_Save     :='שמור';
  TeeCommanMsg_3D       :='3D';

  TeeCommanMsg_Rotating :=' %d°: הסתובבות %d°: העלאה';
  TeeCommanMsg_Rotate   :='לסבב';

  TeeCommanMsg_Moving   :=' %d :קיזוז אופקי  %d:קיזוז אנכי';
  TeeCommanMsg_Move     :='לנוע';

  TeeCommanMsg_Zooming  :='%d %%: הגדלה/הקטנה';
  TeeCommanMsg_Zoom     :='הגדלה/הקטנה';

  TeeCommanMsg_Depthing :='3D: %d %%';
  TeeCommanMsg_Depth    :='עומק';

  TeeCommanMsg_Chart    :='תרשים';
  TeeCommanMsg_Panel    :='לוח';

  TeeCommanMsg_RotateLabel:='כדי לסובב %s גרר';
  TeeCommanMsg_MoveLabel  :='כדי לנוע %s גרר';
  TeeCommanMsg_ZoomLabel  :='להגדלה/הקטנה %s גרר';
  TeeCommanMsg_DepthLabel :='3D  כדי לשנות גודל %s גרר';

  TeeCommanMsg_NormalLabel:='גרר כפתור שמאל כדי  להגדיל וכפתור ימין כדי לגלגל';
  TeeCommanMsg_NormalPieLabel:='גרר פלח של עוגה כדי לפתוח';

  TeeCommanMsg_PieExploding :='נפתח: %d פלח: %d %%';

  TeeMsg_TriSurfaceLess        :='מספר נקודות חייב ליהות >= 4';
  TeeMsg_TriSurfaceAllColinear :='כל הנקודות קולינאריות';
  TeeMsg_TriSurfaceSimilar     :='נקודות דומות - לא יכול לבצע';
  TeeMsg_GalleryTriSurface     :='שטח משולש';

  TeeMsg_AllSeries :='כל הסידרות';
  TeeMsg_Edit      :='עריכה';

  TeeMsg_GalleryFinancial    :='פיננסי';

  TeeMsg_CursorTool    :='סמן';
  TeeMsg_DragMarksTool :='Drag Marks';
  TeeMsg_AxisArrowTool :='Axis Arrows';
  TeeMsg_DrawLineTool  :='Draw Line';
  TeeMsg_NearestTool   :='Nearest Point';
  TeeMsg_ColorBandTool :='Color Band';
  TeeMsg_ColorLineTool :='Color Line';
  TeeMsg_RotateTool    :='Rotate';
  TeeMsg_ImageTool     :='Image';
  TeeMsg_MarksTipTool  :='Mark Tips';

  TeeMsg_CantDeleteAncestor  :='לא יכול למחוק את האב';

  TeeMsg_Load             :='...טעינה';
  TeeMsg_NoSeriesSelected :='לא נבחר סידרה';

  { TeeChart Actions }
  TeeMsg_CategoryChartActions  :='תרשים';
  TeeMsg_CategorySeriesActions :='סידרות של תרשים';

  TeeMsg_Action3D               := '&3D';
  TeeMsg_Action3DHint           := 'Switch 2D / 3D';
  TeeMsg_ActionSeriesActive     := 'פעי&ל';
  TeeMsg_ActionSeriesActiveHint := 'הצג/הסתר סידרות';
  TeeMsg_ActionEditHint         := 'עריכת תרשים';
  TeeMsg_ActionEdit             := '...ער&יכה';
  TeeMsg_ActionCopyHint         := 'העתק ללוח';
  TeeMsg_ActionCopy             := 'ע&ותק';
  TeeMsg_ActionPrintHint        := 'הצג תרשים לפני הדפסה';
  TeeMsg_ActionPrint            := '...הד&פסה';
  TeeMsg_ActionAxesHint         := 'הצג/הסתר צירים';
  TeeMsg_ActionAxes             := 'צ&ירים';
  TeeMsg_ActionGridsHint        := 'הצג/הסתר קוי רשת';
  TeeMsg_ActionGrids            := 'ק&וי רשת';
  TeeMsg_ActionLegendHint       := 'הצג/הסתר מקרא';
  TeeMsg_ActionLegend           := 'מ&קרא';
  TeeMsg_ActionSeriesEditHint   := 'עריכה סידרות';
  TeeMsg_ActionSeriesMarksHint  := 'הצג/הסתר סמנים סידרות';
  TeeMsg_ActionSeriesMarks      := 'סימ&נים';
  TeeMsg_ActionSaveHint         := 'שמור תרשים';
  TeeMsg_ActionSave             := '...ש&מור';

  TeeMsg_CandleBar              := 'עמודות';
  TeeMsg_CandleNoOpen           := 'אין מחיר פתיחה';
  TeeMsg_CandleNoClose          := 'אין מחיר סגרה';
  TeeMsg_NoLines                := 'ללא קוים';
  TeeMsg_NoHigh                 := 'אין מחיר גבוה';
  TeeMsg_NoLow                  := 'אין מחיר נמוך';
  TeeMsg_ColorRange             := 'תחום צבעים';
  TeeMsg_WireFrame              := 'מסגרת חוט';
  TeeMsg_DotFrame               := 'מסגרת נקודות';
  TeeMsg_Positions              := 'פוזיציות';
  TeeMsg_NoGrid                 := 'ללא קוי רשת';
  TeeMsg_NoPoint                := 'ללא נקודה';
  TeeMsg_NoLine                 := 'ללא קו';
  TeeMsg_Labels                 := 'תוויות';
  TeeMsg_NoCircle               := 'ללא עגול';
  TeeMsg_Lines                  := 'קווים';
  TeeMsg_Border                 := 'גבול';

  TeeMsg_SmithResistance      := 'התנגדות';
  TeeMsg_SmithReactance       := 'התנגדות ראקטיבי';

  TeeMsg_Column               := 'טור';

  TeeMsg_Separator            := 'מפריד';
  TeeMsg_FunnelSegment        := 'Segment ';
  TeeMsg_FunnelSeries         := 'Funnel';
  TeeMsg_FunnelPercent        := '0.00 %';
  TeeMsg_FunnelExceed         := 'Exceeds quota';
  TeeMsg_FunnelWithin         := ' within quota';
  TeeMsg_FunnelBelow          := ' or more below quota';
  TeeMsg_CalendarSeries       := 'לוח שנה';
  TeeMsg_DeltaPointSeries     := 'DeltaPoint';
  TeeMsg_ImagePointSeries     := 'ImagePoint';
  TeeMsg_ImageBarSeries       := 'עמודת דמות';
  TeeMsg_SeriesTextFieldZero  := 'SeriesText: Field index should be greater than zero.';

  TeeMsg_Origin               := 'מקור';
  TeeMsg_Transparency         := 'שקיפות';
  TeeMsg_Box                  := 'תיבה';
  TeeMsg_ExtrOut              := 'ExtrOut';
  TeeMsg_MildOut              := 'MildOut';
  TeeMsg_PageNumber           := 'מיספר דף';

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

'LABELS=תוויות'+NewLine+
'DATASET=טבלא'+NewLine+
'ALL RIGHTS RESERVED.=כל הזכויות שמורות.'+NewLine+
'APPLY=ליישם'+NewLine+
'CLOSE=סגור'+NewLine+
'OK=אישור'+NewLine+
'OPTIONS=אפשרויות'+NewLine+
'FORMAT=עיצוב'+NewLine+
'TEXT=טקסט'+NewLine+
'GRADIENT=שיפוע'+NewLine+
'SHADOW=צל'+NewLine+
'POSITION=מיקום'+NewLine+
'LEFT=שמאל'+NewLine+
'TOP=עליון'+NewLine+
'CUSTOM=אישית'+NewLine+
'PEN=עט'+NewLine+
'PATTERN=תוונית'+NewLine+
'SIZE=גודל'+NewLine+
'BEVEL=שיפוע'+NewLine+
'INVERTED=הפוך'+NewLine+
'BORDER=גבול'+NewLine+
'ORIGIN=מוצא'+NewLine+
'USE ORIGIN=מוצא שימוש'+NewLine+
'AREA LINES=קווים שטח'+NewLine+
'AREA=שטח'+NewLine+
'COLOR=צבע'+NewLine+
'SERIES=סידרה'+NewLine+
'SUM=סכום'+NewLine+
'DAY=יום'+NewLine+
'QUARTER=ריבעון'+NewLine+
'(MAX)=(max)'+NewLine+
'(MIN)=(min)'+NewLine+
'VISIBLE=גלוי'+NewLine+
'CURSOR=קורסור'+NewLine+
'GLOBAL=גלבלי'+NewLine+
'X=X'+NewLine+
'Y=Y'+NewLine+
'Z=Z'+NewLine+
'3D=3D'+NewLine+
'HORIZ. LINE=קו אופקי'+NewLine+
'LABEL AND PERCENT=תווית ואחוז'+NewLine+
'LABEL AND VALUE=תווית וערך'+NewLine+
'LABEL AND PERCENT TOTAL=תווית ואחוז כולל'+NewLine+
'PERCENT TOTAL=אחוז כולל'+NewLine+
'MSEC.=משניה'+NewLine+
'SUBTRACT=להחסיר'+NewLine+
'MULTIPLY=להכפיל'+NewLine+
'DIVIDE=לחלק'+NewLine+
'STAIRS=מדרגות'+NewLine+
'MOMENTUM=מומנטום'+NewLine+
'AVERAGE=ממוצע'+NewLine+
'XML=XML'+NewLine+
'HTML TABLE=HTML טבלה '+NewLine+
'EXCEL=Excel'+NewLine+
'NONE=כלום'+NewLine+
'(NONE)=כלום'+NewLine+
'WIDTH=רוחב'+NewLine+
'HEIGHT=גובה'+NewLine+
'COLOR EACH=כל צבע'+NewLine+
'STACK=ערימה'+NewLine+
'STACKED=מערם'+NewLine+
'STACKED 100%=100% מערם'+NewLine+
'AXIS=ציר'+NewLine+
'LENGTH=אורך'+NewLine+
'CANCEL=לבטל'+NewLine+
'SCROLL=פס גלילה'+NewLine+
'INCREMENT=הגדלה'+NewLine+
'VALUE=ערך'+NewLine+
'STYLE=סגנון'+NewLine+
'JOIN=חיבור'+NewLine+
'AXIS INCREMENT=הגדלת ציר'+NewLine+
'AXIS MAXIMUM AND MINIMUM=מקסימום ומינימום של ציר'+NewLine+
'% BAR WIDTH=רוחב של עמודה %'+NewLine+
'% BAR OFFSET=העברהשל עמודה %'+NewLine+
'BAR SIDE MARGINS=שוליים של עמודה'+NewLine+
'AUTO MARK POSITION=אוטו סימן מיקום'+NewLine+
'DARK BAR 3D SIDES=צד כהה של עמדות 3די'+NewLine+
'MONOCHROME=מונוכרום'+NewLine+
'COLORS=צבעים'+NewLine+
'DEFAULT=ברירת מחדל'+NewLine+
'MEDIAN=חציון'+NewLine+
'IMAGE=דמות'+NewLine+
'DAYS=ימים'+NewLine+
'WEEKDAYS=יום חול'+NewLine+
'TODAY=היום'+NewLine+
'SUNDAY=יום ראשון'+NewLine+
'MONTHS=חדשים'+NewLine+
'LINES=קווים'+NewLine+
'UPPERCASE=עילי'+NewLine+
'STICK=נר'+NewLine+
'CANDLE WIDTH=רוחב של נר'+NewLine+
'BAR=עמודים'+NewLine+
'OPEN CLOSE=לפתוח לסגור'+NewLine+
'DRAW 3D=3D לצייר'+NewLine+
'DARK 3D=3D כהה'+NewLine+
'SHOW OPEN=להציג פתוח'+NewLine+
'SHOW CLOSE=להציג סגור'+NewLine+
'UP CLOSE=סגור למעלה'+NewLine+
'DOWN CLOSE=סגור למטה'+NewLine+
'CIRCLED=עגול'+NewLine+
'CIRCLE=עיגול'+NewLine+
'3 DIMENSIONS=תלת-מימדי'+NewLine+
'ROTATION=רוטציה'+NewLine+
'RADIUS=רדיוס'+NewLine+
'HOURS=שעות'+NewLine+
'HOUR=שעה'+NewLine+
'MINUTES=דקות'+NewLine+
'SECONDS=שניות'+NewLine+
'FONT=פונט'+NewLine+
'INSIDE=בפנים'+NewLine+
'ROTATED=מסובב'+NewLine+
'ROMAN=רומי'+NewLine+
'TRANSPARENCY=שקיפות'+NewLine+
'DRAW BEHIND=לצייר מאחרי'+NewLine+
'RANGE=טווח'+NewLine+
'PALETTE=פלטת צבעים'+NewLine+
'STEPS=צעדים'+NewLine+
'GRID=קוי רשת'+NewLine+
'GRID SIZE=גודל קוי רשת'+NewLine+
'ALLOW DRAG=להרשות גרירה'+NewLine+
'AUTOMATIC=אוטומטי'+NewLine+
'LEVEL=רמה'+NewLine+
'LEVELS POSITION=מיקום ברמה'+NewLine+
'SNAP=לתפוס'+NewLine+
'FOLLOW MOUSE=עקב עכבר'+NewLine+
'TRANSPARENT=שקוף'+NewLine+
'ROUND FRAME=מסגרת עגולה'+NewLine+
'FRAME=מסגרת'+NewLine+
'START=התחלה'+NewLine+
'END=סוף'+NewLine+
'MIDDLE=אמצע'+NewLine+
'NO MIDDLE=לא אמצע'+NewLine+
'DIRECTION=כיוון'+NewLine+
'DATASOURCE=מקור נתונים'+NewLine+
'AVAILABLE=זמין'+NewLine+
'SELECTED=נבחר'+NewLine+
'CALC=לחשב'+NewLine+
'GROUP BY=לסווג לפי'+NewLine+
'OF=של'+NewLine+
'HOLE %=חור %'+NewLine+
'RESET POSITIONS=פוזיציות מאפסות'+NewLine+
'MOUSE BUTTON=כפתור עכבר'+NewLine+
'ENABLE DRAWING=להרשות ציור'+NewLine+
'ENABLE SELECT=להרשות בחירה'+NewLine+
'ORTHOGONAL=ישר-זווית'+NewLine+
'ANGLE=זווית'+NewLine+
'ZOOM TEXT=הגדלה/הקטנה טקסט'+NewLine+
'PERSPECTIVE=פרספקטיבה'+NewLine+
'ZOOM=הגדלה/הקטנה'+NewLine+
'ELEVATION=הרמה'+NewLine+
'BEHIND=מאחור'+NewLine+
'AXES=צירים'+NewLine+
'SCALES=סקלאות'+NewLine+
'TITLE=כותרת'+NewLine+
'TICKS=סימנים'+NewLine+
'MINOR=משני'+NewLine+
'CENTERED=ממורכז'+NewLine+
'CENTER=מרכז'+NewLine+
'PATTERN COLOR EDITOR=עורך תבנית צבע'+NewLine+
'START VALUE=ערך התחלתי'+NewLine+
'END VALUE=ערך סופי'+NewLine+
'COLOR MODE=מצב צבע'+NewLine+
'LINE MODE=מצב קו'+NewLine+
'HEIGHT 3D=3D גובה'+NewLine+
'OUTLINE=מיתאר'+NewLine+
'PRINT PREVIEW=הצג לפני הדפסה'+NewLine+
'ANIMATED=אנימציה'+NewLine+
'ALLOW=להרשות'+NewLine+
'DASH=קו דק'+NewLine+
'DOT=נקודה'+NewLine+
'DASH DOT DOT=קו מקווקו'+NewLine+
'PALE=חיוור'+NewLine+
'STRONG=חזק'+NewLine+
'WIDTH UNITS=יחידות רוחב'+NewLine+
'FOOT=רגל'+NewLine+
'SUBFOOT=תת-רגל'+NewLine+
'SUBTITLE=כותרת משני'+NewLine+
'LEGEND=מקרא'+NewLine+
'COLON=נקודותיים'+NewLine+
'AXIS ORIGIN=ציר מוצא'+NewLine+
'UNITS=יחידות'+NewLine+
'PYRAMID=פירמידה'+NewLine+
'DIAMOND=יהלום'+NewLine+
'CUBE=קובייה'+NewLine+
'TRIANGLE=משולש'+NewLine+
'STAR=כוכב'+NewLine+
'SQUARE=ריבוע'+NewLine+
'DOWN TRIANGLE=משולש הפוך'+NewLine+
'SMALL DOT=נקודה קטנה'+NewLine+
'LOAD=טעינה'+NewLine+
'FILE=קובץ'+NewLine+
'RECTANGLE=מלבן'+NewLine+
'HEADER=כותרת עליונה'+NewLine+
'CLEAR=לנקות'+NewLine+
'ONE HOUR=שעה אחת'+NewLine+
'ONE YEAR=שנה אחת'+NewLine+
'ELLIPSE=אליפסה'+NewLine+
'CONE=חרוט'+NewLine+
'ARROW=חץ'+NewLine+
'CYLLINDER=גליל'+NewLine+
'TIME=זמן'+NewLine+
'BRUSH=מברשת'+NewLine+
'LINE=קו'+NewLine+
'VERTICAL LINE=קו אנכי'+NewLine+
'AXIS ARROWS=ציר חצים'+NewLine+
'MARK TIPS=סימנים מכונים'+NewLine+
'DASH DOT=קו מקווקו'+NewLine+
'COLOR BAND=פס צבע'+NewLine+
'COLOR LINE=קו צבע'+NewLine+
'INVERT. TRIANGLE=משולש הפוך'+NewLine+
'INVERT. PYRAMID=פירמידה הפוכה'+NewLine+
'INVERTED PYRAMID=פירמידה הפוכה'+NewLine+
'SERIES DATASOURCE TEXT EDITOR=עורך טקסט שלמקור נתונים סידרות'+NewLine+
'SOLID=מוצק'+NewLine+
'WIREFRAME=מסגרת חוט'+NewLine+
'DOTFRAME=מסגרת נקודות'+NewLine+
'SIDE BRUSH=מברשת צדדית'+NewLine+
'SIDE=צד'+NewLine+
'SIDE ALL=כל הצדדים'+NewLine+
'ANNOTATION=פירוש'+NewLine+
'ROTATE=לסובב'+NewLine+
'SMOOTH PALETTE=לוח צבעים חלק'+NewLine+
'CHART TOOLS GALLERY=גלריה של כלים'+NewLine+
'ADD=להסיף'+NewLine+
'BORDER EDITOR=עורך גבול'+NewLine+
'DRAWING MODE=מצב ציור'+NewLine+
'CLOSE CIRCLE=עיגול סגירה'+NewLine+
'PICTURE=תמונה'+NewLine+
'NATIVE=מקומי'+NewLine+
'DATA=נתונים'+NewLine+
'KEEP ASPECT RATIO=שמור פרופורציה'+NewLine+
'COPY=העתק'+NewLine+
'SAVE=שמור'+NewLine+
'SEND=שלח'+NewLine+
'INCLUDE SERIES DATA=לכלול נתונים סידרות'+NewLine+
'FILE SIZE=גודל של קובץ'+NewLine+
'INCLUDE=לכלול'+NewLine+
'POINT INDEX=מדד נקודות'+NewLine+
'POINT LABELS=תוויות נקודות'+NewLine+
'DELIMITER=תוחם'+NewLine+
'DEPTH=עומק'+NewLine+
'COMPRESSION LEVEL=רמה של דחיסה'+NewLine+
'COMPRESSION=דחיסה'+NewLine+
'PATTERNS=תבניות'+NewLine+
'LABEL=תווית'+NewLine+
'GROUP SLICES=לקבץ מנות'+NewLine+
'EXPLODE BIGGEST=לנפץ המנה הגדולה'+NewLine+
'TOTAL ANGLE=זווית כולל'+NewLine+
'HORIZ. SIZE=גודל אופקי'+NewLine+
'VERT. SIZE=גודל אנכי'+NewLine+
'SHAPES=צורות'+NewLine+
'INFLATE MARGINS=שוליים מנופחים'+NewLine+
'QUALITY=איכות'+NewLine+
'SPEED=מהירות'+NewLine+
'% QUALITY=איכות%'+NewLine+
'GRAY SCALE=סולם שחור-לבן'+NewLine+
'PERFORMANCE=ביצוע'+NewLine+
'BROWSE=עיון'+NewLine+
'TILED=פרוש'+NewLine+
'HIGH=גבוה'+NewLine+
'LOW=נמוך'+NewLine+
'DATABASE CHART=תרשים בסיס נתונים'+NewLine+
'NON DATABASE CHART=תרשים לא בסיס נתונים'+NewLine+
'HELP=עזרה'+NewLine+
'NEXT >=הבא >'+NewLine+
'< BACK=< בחזרה'+NewLine+
'TEECHART WIZARD=TeeChart אשף'+NewLine+
'PERCENT=אחוז'+NewLine+
'PIXELS=פיקסלים'+NewLine+
'ERROR WIDTH=טעות רוחב'+NewLine+
'ENHANCED=משופר'+NewLine+
'VISIBLE WALLS=מחיצות גלויות'+NewLine+
'ACTIVE=פעיל'+NewLine+
'DELETE=למחוק'+NewLine+
'ALIGNMENT=יישור'+NewLine+
'ADJUST FRAME=להתאים מסגרת'+NewLine+
'HORIZONTAL=אופקי'+NewLine+
'VERTICAL=אנכי'+NewLine+
'VERTICAL POSITION=מיקום אנכי'+NewLine+
'NUMBER=מספר'+NewLine+
'LEVELS=רמות'+NewLine+
'OVERLAP=חפיפה'+NewLine+
'STACK 100%=ערימה 100%'+NewLine+
'MOVE=לנוע'+NewLine+
'CLICK=קליק'+NewLine+
'DELAY=דחייה'+NewLine+
'DRAW LINE=לצייר קו'+NewLine+
'FUNCTIONS=פונקציות'+NewLine+
'SOURCE SERIES=סידרות מקור'+NewLine+
'ABOVE=למעלה'+NewLine+
'BELOW=מתחת ל'+NewLine+
'Dif. Limit=הגבלה משתנה'+NewLine+
'WITHIN=בפנים'+NewLine+
'EXTENDED=מורחב'+NewLine+
'STANDARD=תקני'+NewLine+
'STATS=סטטיסטיקה'+NewLine+
'FINANCIAL=פיננסי'+NewLine+
'OTHER=אחרים'+NewLine+
'TEECHART GALLERY=TeeChart גלריה של תרשימים '+NewLine+
'CONNECTING LINES=קווים מחוברים'+NewLine+
'REDUCTION=צמצום'+NewLine+
'LIGHT=אור'+NewLine+
'INTENSITY=עוצמה'+NewLine+
'FONT OUTLINES=פונט מיתאר'+NewLine+
'SMOOTH SHADING=הצללה חלקה'+NewLine+
'AMBIENT LIGHT=אור מסביב'+NewLine+
'MOUSE ACTION=פועלת עכבר'+NewLine+
'CLOCKWISE=בכיוון השעון'+NewLine+
'ANGLE INCREMENT=הגדלת זווית'+NewLine+
'RADIUS INCREMENT=הגדלת רדיוס'+NewLine+
'PRINTER=מדפסת'+NewLine+
'SETUP=הגדרות'+NewLine+
'ORIENTATION=אוריאנטציה'+NewLine+
'PORTRAIT=לאורך'+NewLine+
'LANDSCAPE=לרוחב'+NewLine+
'MARGINS (%)= (%) שוליים'+NewLine+
'MARGINS=שוליים'+NewLine+
'DETAIL=פרט'+NewLine+
'MORE=יותר'+NewLine+
'PROPORTIONAL=פרופורציונלי'+NewLine+
'VIEW MARGINS=מראה שוליים'+NewLine+
'RESET MARGINS=לאפס שוליים'+NewLine+
'PRINT=הדפסה'+NewLine+
'TEEPREVIEW EDITOR=עורך הצגה מוקדמת'+NewLine+
'ALLOW MOVE=להרשות לנוע'+NewLine+
'ALLOW RESIZE=להרשות שינוי גודל'+NewLine+
'SHOW IMAGE=הצג דמות'+NewLine+
'DRAG IMAGE=משך דמות'+NewLine+
'AS BITMAP=כמו ביטמאפ'+NewLine+
'SIZE %= % גודל'+NewLine+
'FIELDS=שדות'+NewLine+
'SOURCE=מקור'+NewLine+
'SEPARATOR=מפריד'+NewLine+
'NUMBER OF HEADER LINES=קווים כותרת'+NewLine+
'COMMA=פסיק'+NewLine+
'EDITING=עריכה'+NewLine+
'TAB=טבולציה'+NewLine+
'SPACE=רווח'+NewLine+
'ROUND RECTANGLE=ריבוע מעגל'+NewLine+
'BOTTOM=תחתית'+NewLine+
'RIGHT=ימין'+NewLine+
'C PEN= C עט'+NewLine+
'R PEN=R עט'+NewLine+
'C LABELS=C תווית'+NewLine+
'R LABELS=R תווית'+NewLine+
'MULTIPLE BAR=עמודות רבות'+NewLine+
'MULTIPLE AREAS=שטחים רבים'+NewLine+
'STACK GROUP=קבוצה ערימןת'+NewLine+
'BOTH=שניהם'+NewLine+
'BACK DIAGONAL=אלכסון אחרי'+NewLine+
'B.DIAGONAL=אלכסון אחורי'+NewLine+
'DIAG.CROSS=צלב אלכסוני'+NewLine+
'WHISKER=שפם'+NewLine+
'CROSS=צלב'+NewLine+
'DIAGONAL CROSS=צלב אלכסוני'+NewLine+
'LEFT RIGHT=משמאל לימין'+NewLine+
'RIGHT LEFT=מימין לשמאל'+NewLine+
'FROM CENTER=ממרכז'+NewLine+
'FROM TOP LEFT=מלמעלה שמאלה'+NewLine+
'FROM BOTTOM LEFT=מלמטה שמאלה'+NewLine+
'SHOW WEEKDAYS=הצג ימי חול'+NewLine+
'SHOW MONTHS=הצג חדשים'+NewLine+
'TRAILING DAYS=הצג שערית ימים'+NewLine+
'SHOW TODAY=הצג היום'+NewLine+
'TRAILING=שערית'+NewLine+
'LOWERED=מופחת'+NewLine+
'RAISED=בולט'+NewLine+
'HORIZ. OFFSET=קיזוז אופקי'+NewLine+
'VERT. OFFSET=קיזוז אנכי'+NewLine+
'INNER=פנימי'+NewLine+
'LEN=אורך'+NewLine+
'AT LABELS ONLY=רק בתוויות'+NewLine+
'MAXIMUM=מקסימום'+NewLine+
'MINIMUM=מינימום'+NewLine+
'CHANGE=שינוי'+NewLine+
'LOGARITHMIC=לוגריטמי'+NewLine+
'LOG BASE=בסיס לוגריטמי'+NewLine+
'DESIRED INCREMENT=הגדלה רצויה'+NewLine+
'(INCREMENT)=(הגדלה)'+NewLine+
'MULTI-LINE=מולטי-קו'+NewLine+
'MULTI LINE=מולטי-קו'+NewLine+
'RESIZE CHART=לשנות גודל תרשים'+NewLine+
'X AND PERCENT=ואחוז X'+NewLine+
'X AND VALUE=וערך X'+NewLine+
'RIGHT PERCENT=אחוז ימין'+NewLine+
'LEFT PERCENT=אחוז שמאל'+NewLine+
'LEFT VALUE=ערך שמאל'+NewLine+
'RIGHT VALUE=ערך שמאל'+NewLine+
'PLAIN=טקסט'+NewLine+
'LAST VALUES=ערכים אחרונים'+NewLine+
'SERIES VALUES=ערכים סידרה'+NewLine+
'SERIES NAMES=שמות סידרה'+NewLine+
'NEW=חדש'+NewLine+
'EDIT=עריכה'+NewLine+
'PANEL COLOR=צבע לוח'+NewLine+
'TOP BOTTOM=מלמעלה למטה'+NewLine+
'BOTTOM TOP=מלמטה למעלה'+NewLine+
'DEFAULT ALIGNMENT=ברירת מחדל של יישור'+NewLine+
'EXPONENTIAL=מעריכי'+NewLine+
'LABELS FORMAT=עיצוב תוויות'+NewLine+
'MIN. SEPARATION %=% הפרדה מינימלית'+NewLine+
'YEAR=שנה'+NewLine+
'MONTH=חודש'+NewLine+
'WEEK=שבוע'+NewLine+
'WEEKDAY=יום חול'+NewLine+
'MARK=סימן'+NewLine+
'ROUND FIRST=עיגול ראשון'+NewLine+
'LABEL ON AXIS=תווית על הציר'+NewLine+
'COUNT=ספירה'+NewLine+
'POSITION %=% מיקום'+NewLine+
'START %=% התחלה'+NewLine+
'END %=% סוף'+NewLine+
'OTHER SIDE=צד שני'+NewLine+
'INTER-CHAR SPACING=ריווח בין תוים'+NewLine+
'VERT. SPACING=ריווח אנכי'+NewLine+
'POSITION OFFSET %=% מיקום הקיזוז'+NewLine+
'GENERAL=כללי'+NewLine+
'MANUAL=ידני'+NewLine+
'PERSISTENT=מתמיד'+NewLine+
'PANEL=לוח'+NewLine+
'ALIAS=כינוי'+NewLine+
'2D=2D'+NewLine+
'ADX=ADX'+NewLine+
'BOLLINGER=Bollinger'+NewLine+
'TEEOPENGL EDITOR= OpenGL עורך'+NewLine+
'FONT 3D DEPTH=&3D עומק של פונט'+NewLine+
'NORMAL=נורמלי'+NewLine+
'TEEFONT EDITOR=עורך פונטים'+NewLine+
'CLIP POINTS=נקודות הדק'+NewLine+
'CLIPPED=הודק'+NewLine+
'3D %=3D %'+NewLine+
'QUANTIZE=לחלק'+NewLine+
'QUANTIZE 256=256 לחלק'+NewLine+
'DITHER=רטט'+NewLine+
'VERTICAL SMALL=אנכי קטן'+NewLine+
'HORIZ. SMALL=אופקי קטן'+NewLine+
'DIAG. SMALL=אלכסוני קטן'+NewLine+
'BACK DIAG. SMALL=אלכסוני קטן הפוך'+NewLine+
'DIAG. CROSS SMALL=צלב קטן אלכסוני'+NewLine+
'MINIMUM PIXELS=מינימום פיקסלים'+NewLine+
'ALLOW SCROLL=להרשות פס גלילה'+NewLine+
'SWAP=החלפה'+NewLine+
'GRADIENT EDITOR=עורך הדרגה'+NewLine+
'TEXT STYLE=סיגנון של טקסט'+NewLine+
'DIVIDING LINES=קוי הפרדה'+NewLine+
'SYMBOLS=סמלים'+NewLine+
'CHECK BOXES=תיבות סימון'+NewLine+
'FONT SERIES COLOR=צבע סידרה'+NewLine+
'LEGEND STYLE=סיגנון של מקרא'+NewLine+
'POINTS PER PAGE=נקודות בדף'+NewLine+
'SCALE LAST PAGE=להעפיל דף אחרון'+NewLine+
'CURRENT PAGE LEGEND=מקרא של הדף הנוכחי'+NewLine+
'BACKGROUND=רקע'+NewLine+
'BACK IMAGE=תמונת רקע'+NewLine+
'STRETCH=מתח'+NewLine+
'TILE=פרוש'+NewLine+
'BORDERS=גבולות'+NewLine+
'CALCULATE EVERY=לחשב הכל'+NewLine+
'NUMBER OF POINTS=מספר נקודות'+NewLine+
'RANGE OF VALUES=תחום ערכים'+NewLine+
'FIRST=ראשון'+NewLine+
'LAST=אחרון'+NewLine+
'ALL POINTS=כל הנקודות'+NewLine+
'DATA SOURCE=מקור נתונים'+NewLine+
'WALLS=דפנות'+NewLine+
'PAGING=דיפדוף'+NewLine+
'CLONE=עותק'+NewLine+
'TITLES=כותרות'+NewLine+
'TOOLS=כלים'+NewLine+
'EXPORT=יצוא'+NewLine+
'CHART=תרשים'+NewLine+
'BACK=רקע'+NewLine+
'LEFT AND RIGHT=שמאל וימין'+NewLine+
'SELECT A CHART STYLE=בחר סיגנון של תרשים'+NewLine+
'SELECT A DATABASE TABLE=בחר טבלה בבסיס נתונים'+NewLine+
'TABLE=טבלה'+NewLine+
'SELECT THE DESIRED FIELDS TO CHART=בחר שדות לתרשים'+#13

{$IFDEF LCL}
;  TeeHebrewLanguage.Text:=TeeHebrewLanguage.Text
{$ENDIF}

+
'SELECT A TEXT LABELS FIELD=בחר שדה לתווית'+NewLine+
'CHOOSE THE DESIRED CHART TYPE=בחר סוג של תרשים'+NewLine+
'CHART PREVIEW=הצג תרשים לפני הדפסה'+NewLine+
'SHOW LEGEND=הצג מקרא'+NewLine+
'SHOW MARKS=הצג סימנים'+NewLine+
'FINISH=לסיים'+NewLine+
'RANDOM=אקראי'+NewLine+
'DRAW EVERY=צייר הכל'+NewLine+
'ARROWS=חצים'+NewLine+
'ASCENDING=סדר עולנ'+NewLine+
'DESCENDING=סדר יורד'+NewLine+
'VERTICAL AXIS=ציר אנכי'+NewLine+
'DATETIME=תאריך/זמן'+NewLine+
'TOP AND BOTTOM=עליון ותחתון'+NewLine+
'HORIZONTAL AXIS=ציר אופקי'+NewLine+
'PERCENTS=אחוזים'+NewLine+
'VALUES=ערכים'+NewLine+
'FORMATS=פורמטים'+NewLine+
'SHOW IN LEGEND=הצג במקרא'+NewLine+
'SORT=מיון'+NewLine+
'MARKS=סימנים'+NewLine+
'BEVEL INNER=שיפוע פנימי'+NewLine+
'BEVEL OUTER=שיפוע חיצוני'+NewLine+
'PANEL EDITOR=עורך פנלים'+NewLine+
'CONTINUOUS=רצוף'+NewLine+
'HORIZ. ALIGNMENT=יישור אופקי'+NewLine+
'EXPORT CHART=יצוא תרשים'+NewLine+
'BELOW %= %מתחת ל-'+NewLine+
'BELOW VALUE=מתחת לערך'+NewLine+
'NEAREST POINT=הנקודה הקרובה'+NewLine+
'DRAG MARKS=גרר סימנים'+NewLine+
'TEECHART PRINT PREVIEW=הצג לפני הדפסה'+NewLine+
'X VALUE=ערך X'+NewLine+
'X AND Y VALUES=ערכים X וY'+NewLine+
'SHININESS=ברק'+NewLine+
'ALL SERIES VISIBLE=כל הסידרות גלויות'+NewLine+
'MARGIN=שוליים'+NewLine+
'DIAGONAL=אלכסון'+NewLine+
'LEFT TOP=עליון שמאלי'+NewLine+
'LEFT BOTTOM=תחתון שמאלי'+NewLine+
'RIGHT TOP=עליון ימין'+NewLine+
'RIGHT BOTTOM=תחתון ימין'+NewLine+
'EXACT DATE TIME=תאריך/זמן מדוייק'+NewLine+
'RECT. GRADIENT=הדרגה'+NewLine+
'CROSS SMALL=צלב קטן'+NewLine+
'AVG=ממוצע'+NewLine+
'FUNCTION=פונקציה'+NewLine+
'AUTO=אוטו'+NewLine+
'ONE MILLISECOND=מילישנייה אחת'+NewLine+
'ONE SECOND=שניה אחת'+NewLine+
'FIVE SECONDS=חמש שניות'+NewLine+
'TEN SECONDS=עשר שניות'+NewLine+
'FIFTEEN SECONDS=חמש-עשרה שניות'+NewLine+
'THIRTY SECONDS=שלושים שניות'+NewLine+
'ONE MINUTE=דקה אחת'+NewLine+
'FIVE MINUTES=חמש דקות'+NewLine+
'TEN MINUTES=עשר דקות'+NewLine+
'FIFTEEN MINUTES=חמש-עשרה דקות'+NewLine+
'THIRTY MINUTES=שלושים דקות'+NewLine+
'TWO HOURS=שתיים שעות'+NewLine+
'TWO HOURS=שתיים שעות'+NewLine+      
'SIX HOURS=שש שעות'+NewLine+
'TWELVE HOURS=שתיים-עשר שעות'+NewLine+
'ONE DAY=יום אחד'+NewLine+
'TWO DAYS=שני ימים'+NewLine+
'THREE DAYS=שלושה ימים'+NewLine+
'ONE WEEK=שבוע אחד'+NewLine+
'HALF MONTH=חצי-חודש'+NewLine+
'ONE MONTH=חודש אחד'+NewLine+
'TWO MONTHS=שני חדשים'+NewLine+
'THREE MONTHS=שלושה חדשים'+NewLine+
'FOUR MONTHS=ארבעה חודשים'+NewLine+
'SIX MONTHS=ששה חדשים'+NewLine+
'IRREGULAR=חריג'+NewLine+
'CLICKABLE=קליק אפשרי'+NewLine+
'ROUND=עגול'+NewLine+
'FLAT=שתוח'+NewLine+
'PIE=עוגה'+NewLine+
'HORIZ. BAR=עמודה אופקית'+NewLine+
'BUBBLE=בועה'+NewLine+
'SHAPE=צורה'+NewLine+
'POINT=נקודה'+NewLine+
'FAST LINE=קו מהיר'+NewLine+
'CANDLE=נר'+NewLine+
'VOLUME=נפח'+NewLine+
'HORIZ LINE=קו אופקי'+NewLine+
'SURFACE=משטח'+NewLine+
'LEFT AXIS=ציר שמאלי'+NewLine+
'RIGHT AXIS=ציר ימין'+NewLine+
'TOP AXIS=ציר עליון'+NewLine+
'BOTTOM AXIS=ציר תחתון'+NewLine+
'CHANGE SERIES TITLE=תשנה את הכותרת של סידרה'+NewLine+
'NEW SERIES TITLE:=כותרת סידרה חדשה'+NewLine+
'DELETE %S ?=לימחוק %s ?'+NewLine+
'DESIRED %S INCREMENT= %s הגדלה רצוייה'+NewLine+
'INCORRECT VALUE. REASON: %S= %s: ערך לא נכון - סיבה'+NewLine+
'FillSampleValues NumValues must be > 0=הייבים ליהות > 0 FillSample ערכים'+NewLine+
'VISIT OUR WEB SITE != !שלנו Web נא לבקר את האתר'+NewLine+
'SHOW PAGE NUMBER=הצג מספר דף'+NewLine+
'PAGE NUMBER=מספר דף'+NewLine+
'PAGE %D OF %D= %d מ %d דף'+NewLine+
'TEECHART LANGUAGE SELECTOR=TeeChart שפות של'+NewLine+
'CHOOSE A LANGUAGE=בחר שפה'+NewLine+
'SELECT ALL=בחר הכל'+NewLine+
'MOVE UP=נע למעלה'+NewLine+
'MOVE DOWN=נע למטה'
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
