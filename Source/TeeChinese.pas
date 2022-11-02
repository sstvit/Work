unit TeeChinese;
{$I TeeDefs.inc}

//Codepage=950#

interface

uses
  Classes,
  {$IFDEF FMX}
  FMXTee.ProConstants
  {$ELSE}
  TeeProCo
  {$ENDIF};

Var TeeChineseLanguage:TLanguageStrings=nil;

Procedure TeeSetChinese;
Procedure TeeCreateChinese;

implementation

uses
  SysUtils,
  {$IFDEF FMX}
  FMXTee.Constants, FMXTee.Languages.Translate
  {$ELSE}
  TeeConst, TeeTranslate
  {$ENDIF};

Procedure TeeChineseConstants;
begin
  { TeeConst }
  TeeMsg_Copyright          :='(C) 1995-2021 by Steema Software';
  TeeMsg_LegendFirstValue   :='第一個圖例值必須大於 0';
  TeeMsg_LegendColorWidth   :='圖例的顏色寬度必須大於 0%';
  TeeMsg_SeriesSetDataSource:='沒有主圖表來確認資料來源';
  TeeMsg_SeriesInvDataSource:='不正確的資料來源: %s';
  TeeMsg_AxisLogDateTime    :='日期時間的軸不能是對數';
  TeeMsg_AxisLogNotPositive :='對數軸的最大最小值必須大於或等於 0';
  TeeMsg_AxisLabelSep       :='標籤的間隔百分比必須大於 0';
  TeeMsg_AxisIncrementNeg   :='軸的遞增值必須大於或等於 0';
  TeeMsg_AxisMinMax         :='軸的最小值必須小於或等於最大值';
  TeeMsg_AxisMaxMin         :='軸的最大值必須大於或等於最小值';
  TeeMsg_AxisLogBase        :='軸的對數基數必須大於或等於 2';
  TeeMsg_MaxPointsPerPage   :='每頁的總標點數必須大於或等於 0';
  TeeMsg_CircularSeries     :='圈形的序列不可有循環相關性';

  TeeMsg_DefaultPercentOf   :='%s 之 %s';
  TeeMsg_DefaultPercentOf2  :='%s'+NewLine+'之 %s';
  TeeMsg_DefPercentFormat   :='##0.## %';
  TeeMsg_DefValueFormat     :='#,##0.###';
  TeeMsg_DefLogValueFormat  :='#.0 "x10" E+0';
  TeeMsg_AxisTitle          :='軸的標題';
  TeeMsg_AxisLabels         :='軸的標籤';
  TeeMsg_RefreshInterval    :='更新時間必須位於 0 到 60 之間';
  TeeMsg_SeriesParentNoSelf :='Series.ParentChart 不是自己!';
  TeeMsg_GalleryLine        :='線條圖';
  TeeMsg_GalleryPoint       :='標點';
  TeeMsg_GalleryArea        :='面積圖';
  TeeMsg_GalleryBar         :='棒形圖';
  TeeMsg_GalleryHorizBar    :='橫向棒形圖';
  TeeMsg_Stack              :='堆�篧�';
  TeeMsg_GalleryPie         :='圖形圖';
  TeeMsg_GalleryCircled     :='圓圈';
  TeeMsg_GalleryFastLine    :='快速線條圖';
  TeeMsg_GalleryHorizLine   :='平行線條圖';

  TeeMsg_PieSample1         :='汽車';
  TeeMsg_PieSample2         :='電話';
  TeeMsg_PieSample3         :='桌子';
  TeeMsg_PieSample4         :='顯示器';
  TeeMsg_PieSample5         :='檯燈';
  TeeMsg_PieSample6         :='鍵盤';
  TeeMsg_PieSample7         :='腳踏車';
  TeeMsg_PieSample8         :='椅子';

  TeeMsg_GalleryLogoFont    :='新細明體';
  TeeMsg_Editing            :='編輯 %s';

  TeeMsg_GalleryStandard    :='標準';
  TeeMsg_GalleryExtended    :='延伸';
  TeeMsg_GalleryFunctions   :='函數';

  TeeMsg_EditChart          :='編輯圖表(&D)...';
  TeeMsg_PrintPreview       :='預覽列印(&P)...';
  TeeMsg_ExportChart        :='匯出圖表(&X)...';
  TeeMsg_CustomAxes         :='自定軸...';

  TeeMsg_InvalidEditorClass :='%s: 不正確的編輯器物件: %s';
  TeeMsg_MissingEditorClass :='%s: 沒有編輯對話視窗';

  TeeMsg_GalleryArrow       :='箭頭';

  TeeMsg_ExpFinish          :='完成(&F)';
  TeeMsg_ExpNext            :='下一步(&N) >';

  TeeMsg_GalleryGantt       :='進度圖(甘特)';

  TeeMsg_GanttSample1       :='設計';
  TeeMsg_GanttSample2       :='製作樣品';
  TeeMsg_GanttSample3       :='開發';
  TeeMsg_GanttSample4       :='銷售';
  TeeMsg_GanttSample5       :='開發巿場';
  TeeMsg_GanttSample6       :='測試';
  TeeMsg_GanttSample7       :='生產';
  TeeMsg_GanttSample8       :='除錯';
  TeeMsg_GanttSample9       :='新版本';
  TeeMsg_GanttSample10      :='銀行服務';

  TeeMsg_ChangeSeriesTitle  :='變更序列的標題';
  TeeMsg_NewSeriesTitle     :='新的序列標題:';
  TeeMsg_DateTime           :='日期時間';
  TeeMsg_TopAxis            :='上軸';
  TeeMsg_BottomAxis         :='下軸';
  TeeMsg_LeftAxis           :='左軸';
  TeeMsg_RightAxis          :='右軸';

  TeeMsg_SureToDelete       :='移除 %s ?';
  TeeMsg_DateTimeFormat     :='日期時間格式(&M):';
  TeeMsg_Default            :='預設';
  TeeMsg_ValuesFormat       :='數值格式(&M):';
  TeeMsg_Maximum            :='最大';
  TeeMsg_Minimum            :='最小';
  TeeMsg_DesiredIncrement   :='需求的 %s 遞增';

  TeeMsg_IncorrectMaxMinValue:='錯誤數值。原因：%s';
  TeeMsg_EnterDateTime      :='輸入 [總天數] '+TeeMsg_HHNNSS;

  TeeMsg_SureToApply        :='套用變更?';
  TeeMsg_SelectedSeries     :='(已選的序列)';
  TeeMsg_RefreshData        :='更新資料(&R)';

  TeeMsg_DefaultFontSize    :={$IFDEF LINUX}'10'{$ELSE}'8'{$ENDIF};
  TeeMsg_FunctionAdd        :='加';
  TeeMsg_FunctionSubtract   :='減';
  TeeMsg_FunctionMultiply   :='乘';
  TeeMsg_FunctionDivide     :='除';
  TeeMsg_FunctionHigh       :='最高值';
  TeeMsg_FunctionLow        :='最低值';
  TeeMsg_FunctionAverage    :='平均';

  TeeMsg_GalleryShape       :='形狀圖';
  TeeMsg_GalleryBubble      :='泡泡圖';
  TeeMsg_FunctionNone       :='複製';

  TeeMsg_None               :='(無)';

  TeeMsg_PrivateDeclarations:='{ Private 宣告 }';
  TeeMsg_PublicDeclarations :='{ Public 宣告 }';

  TeeMsg_DefaultFontName    :=TeeMsg_DefaultEngFontName;

  TeeMsg_CheckPointerSize   :='指標大小必須大於零';
  TeeMsg_About              :='有關 TeeChart(&U)...';

  TeeMsg_DataSet            :='資料組';
  TeeMsg_AskDataSet         :='資料組(&D):';

  TeeMsg_SingleRecord       :='單筆資料';
  TeeMsg_AskDataSource      :='資料來源(&D):';

  TeeMsg_Summary            :='摘要';

  TeeMsg_FunctionPeriod     :='函數的周期值必須大於或等於零';

  TeeMsg_ClearImage         :='清除(&r)';
  TeeMsg_BrowseImage        :='瀏覽(&R)...';

  TeeMsg_WizardSureToClose  :='確定要關閉 TeeChart 精靈？';
  TeeMsg_FieldNotFound      :='欄位 %s 不存在';

  TeeMsg_DepthAxis          :='深度軸';
  TeeMsg_PieOther           :='其他';
  TeeMsg_ShapeGallery1      :='abc';
  TeeMsg_ShapeGallery2      :='123';
  TeeMsg_ValuesX            :='X';
  TeeMsg_ValuesY            :='Y';
  TeeMsg_ValuesPie          :='餅狀';
  TeeMsg_ValuesBar          :='長條';
  TeeMsg_ValuesAngle        :='角度';
  TeeMsg_ValuesGanttStart   :='開始';
  TeeMsg_ValuesGanttEnd     :='結束';
  TeeMsg_ValuesGanttNextTask:='下個工作';
  TeeMsg_ValuesBubbleRadius :='半徑';
  TeeMsg_ValuesArrowEndX    :='結束X';
  TeeMsg_ValuesArrowEndY    :='結束Y';
  TeeMsg_Legend             :='圖例';
  TeeMsg_Title              :='標題';
  TeeMsg_Foot               :='標尾';
  TeeMsg_Period             :='周期';
  TeeMsg_PeriodRange        :='周期的範圍';
  TeeMsg_CalcPeriod         :='計算 %s 於每個:';
  TeeMsg_SmallDotsPen       :='小點';

  TeeMsg_InvalidTeeFile     :='*.'+TeeMsg_TeeExtension+' 檔案的圖表不正確';
  TeeMsg_WrongTeeFileFormat :='*.'+TeeMsg_TeeExtension+' 檔案格式錯誤';
  TeeMsg_EmptyTeeFile       :='空白的 *.'+TeeMsg_TeeExtension+' 檔案';

  TeeMsg_ChartAxesCategoryName   :='圖表軸';
  TeeMsg_ChartAxesCategoryDesc   :='圖表軸的屬性與事件';
  TeeMsg_ChartWallsCategoryName  :='圖表壁板';
  TeeMsg_ChartWallsCategoryDesc  :='圖表壁板的屬性與事件';
  TeeMsg_ChartTitlesCategoryName :='圖表標題';
  TeeMsg_ChartTitlesCategoryDesc :='圖表標題的屬性與事件';
  TeeMsg_Chart3DCategoryName     :='3D 圖表';
  TeeMsg_Chart3DCategoryDesc     :='3D 圖表的屬性與事件';

  TeeMsg_CustomAxesEditor       :='自定 ';
  TeeMsg_Series                 :='序列';
  TeeMsg_SeriesList             :='序列...';

  TeeMsg_PageOfPages            :='第 %d頁,共 %d頁';
  TeeMsg_FileSize               :='%d 個位元組';

  TeeMsg_First  :='最初';
  TeeMsg_Prior  :='之前';
  TeeMsg_Next   :='之後';
  TeeMsg_Last   :='最後';
  TeeMsg_Insert :='插入';
  TeeMsg_Delete :='移除';
  TeeMsg_Edit   :='編輯';
  TeeMsg_Post   :='傳寄';
  TeeMsg_Cancel :='取消';

  TeeMsg_All    :='(全部)';
  TeeMsg_Index  :='索引';
  TeeMsg_Text   :='文字';

  TeeMsg_AsBMP        :='點陣圖(&B)';
  TeeMsg_BMPFilter    :='點陣圖檔 (*.bmp)|*.bmp';
  TeeMsg_AsEMF        :='&Metafile';
  TeeMsg_EMFFilter    :='Enhanced Metafiles (*.emf)|*.emf|Metafiles (*.wmf)|*.wmf';
  TeeMsg_ExportPanelNotSet :='匯出格式中未有設定面板屬性';

  TeeMsg_Normal    :='正常';
  TeeMsg_NoBorder  :='無邊緣';
  TeeMsg_Dotted    :='點線';
  TeeMsg_Colors    :='顏色';
  TeeMsg_Filled    :='填滿';
  TeeMsg_Marks     :='標誌';
  TeeMsg_Stairs    :='階梯';
  TeeMsg_Points    :='標點';
  TeeMsg_Height    :='高度';
  TeeMsg_Hollow    :='空心';
  TeeMsg_Point2D   :='2D 標點';
  TeeMsg_Triangle  :='三角形';
  TeeMsg_Star      :='星形';
  TeeMsg_Circle    :='圓形';
  TeeMsg_DownTri   :='反三角形';
  TeeMsg_Cross     :='十字形';
  TeeMsg_Diamond   :='菱形';
  TeeMsg_NoLines   :='無線條';
  TeeMsg_Stack100  :='堆積 100%';
  TeeMsg_Pyramid   :='角錐形';
  TeeMsg_Ellipse   :='橢圓形';
  TeeMsg_InvPyramid:='反角錐形';
  TeeMsg_Sides     :='側邊';
  TeeMsg_SideAll   :='全部側邊';
  TeeMsg_Patterns  :='樣式';
  TeeMsg_Exploded  :='爆出';
  TeeMsg_Shadow    :='陰影';
  TeeMsg_SemiPie   :='半餅狀';
  TeeMsg_Rectangle :='矩形';
  TeeMsg_VertLine  :='直線';
  TeeMsg_HorizLine :='橫線';
  TeeMsg_Line      :='線條';
  TeeMsg_Cube      :='立方體';
  TeeMsg_DiagCross :='叉形';

  TeeMsg_CanNotFindTempPath    :='無法找到 Temp 資料夾';
  TeeMsg_CanNotCreateTempChart :='無法開新暫存檔案';
  TeeMsg_CanNotEmailChart      :='無法以電子郵件傳送 TeeChart。Mapi 錯誤：%d';

  TeeMsg_SeriesDelete :='移除序列：ValueIndex %d 超出範圍 (0 到 %d).';

  { TeeProCo }
  TeeMsg_GalleryPolar       :='極線圖';
  TeeMsg_GalleryCandle      :='燭光圖';
  TeeMsg_GalleryVolume      :='容量圖';
  TeeMsg_GallerySurface     :='表面圖';
  TeeMsg_GalleryContour     :='輪廓圖';
  TeeMsg_GalleryBezier      :='Bezier圖';
  TeeMsg_GalleryPoint3D     :='3D標點圖';
  TeeMsg_GalleryRadar       :='雷達圖';
  TeeMsg_GalleryDonut       :='環狀圖';
  TeeMsg_GalleryCursor      :='游標圖';
  TeeMsg_GalleryBar3D       :='3D長條圖';
  TeeMsg_GalleryBigCandle   :='大燭光圖';
  TeeMsg_GalleryLinePoint   :='標點線圖';
  TeeMsg_GalleryHistogram   :='直方圖';
  TeeMsg_GalleryWaterFall   :='瀑布圖';
  TeeMsg_GalleryWindRose    :='風向圖';
  TeeMsg_GalleryClock       :='失量圓圖';
  TeeMsg_GalleryColorGrid   :='彩色格圖';
  TeeMsg_GalleryBoxPlot     :='標盒圖';
  TeeMsg_GalleryHorizBoxPlot:='橫標盒圖';
  TeeMsg_GalleryBarJoin     :='長條連接圖';
  TeeMsg_GallerySmith       :='史密斯圖';
  TeeMsg_GalleryPyramid     :='角錐圖';
  TeeMsg_GalleryMap         :='地圖';

  TeeMsg_PolyDegreeRange    :='Polynomial degree 必須位於 1 到 20 之間';
  TeeMsg_AnswerVectorIndex   :='Answer Vector 索引值必須位於 1 到 %d 之間';
  TeeMsg_FittingError        :='無法對位';
  TeeMsg_PeriodRange         :='周期必須大於或等於零';
  TeeMsg_ExpAverageWeight    :='ExpAverage Weight 必須位於 0 到 1 之間';
  TeeMsg_GalleryErrorBar     :='誤差條圖';
  TeeMsg_GalleryError        :='誤差圖';
  TeeMsg_GalleryHighLow      :='高低圖';
  TeeMsg_FunctionMomentum    :='Momentum';
  TeeMsg_FunctionMomentumDiv :='Momentum?Div.';
  TeeMsg_FunctionExpAverage  :='Exp. Avg.';
  TeeMsg_FunctionMovingAverage:='Moving Avg.';
  TeeMsg_FunctionExpMovAve   :='Exp. Mov. Avg.';
  TeeMsg_FunctionRSI         :='R.S.I.';
  TeeMsg_FunctionCurveFitting:='Curve Fitting';
  TeeMsg_FunctionTrend       :='Trend';
  TeeMsg_FunctionExpTrend    :='Exp. Trend';
  TeeMsg_FunctionLogTrend    :='Log. Trend';
  TeeMsg_FunctionCumulative  :='Cumulative';
  TeeMsg_FunctionStdDeviation:='StdDeviation';
  TeeMsg_FunctionBollinger   :='Bollinger';
  TeeMsg_FunctionRMS         :='Root Mean Sq.';
  TeeMsg_FunctionMACD        :='MACD';
  TeeMsg_FunctionStochastic  :='Stochastic';
  TeeMsg_FunctionADX         :='ADX';

  TeeMsg_FunctionCount       :='數量';
  TeeMsg_LoadChart           :='開啟 TeeChart...';
  TeeMsg_SaveChart           :='儲存 TeeChart...';
  TeeMsg_TeeFiles            :='TeeChart Pro 檔案';

  TeeMsg_GallerySamples      :='其它';
  TeeMsg_GalleryStats        :='統計';

  TeeMsg_CannotFindEditor    :='無法找到序列的編輯視窗: %s';


  TeeMsg_CannotLoadChartFromURL:='錯誤碼: %d 從以下網址下載圖表: %s';
  TeeMsg_CannotLoadSeriesDataFromURL:='錯誤碼: %d 從以下網址下載序列資料: %s';

  TeeMsg_Test                :='測試...';

  TeeMsg_ValuesDate          :='日期';
  TeeMsg_ValuesOpen          :='開啟';
  TeeMsg_ValuesHigh          :='高';
  TeeMsg_ValuesLow           :='低';
  TeeMsg_ValuesClose         :='關閉';
  TeeMsg_ValuesOffset        :='偏移';
  TeeMsg_ValuesStdError      :='標準誤差';

  TeeMsg_Grid3D              :='3D表格';

  TeeMsg_LowBezierPoints     :='Bezier的點數必須大於 1';

  { TeeCommander component... }

  TeeCommanMsg_Normal   :='正常';
  TeeCommanMsg_Edit     :='編輯';
  TeeCommanMsg_Print    :='列印';
  TeeCommanMsg_Copy     :='複製';
  TeeCommanMsg_Save     :='儲存';
  TeeCommanMsg_3D       :='3D';

  TeeCommanMsg_Rotating :='旋轉: %d?上升幅度: %d';
  TeeCommanMsg_Rotate   :='旋轉';

  TeeCommanMsg_Moving   :='水平偏移: %d 垂直偏移: %d';
  TeeCommanMsg_Move     :='移動';

  TeeCommanMsg_Zooming  :='縮放: %d %%';
  TeeCommanMsg_Zoom     :='縮放';

  TeeCommanMsg_Depthing :='3D: %d %%';
  TeeCommanMsg_Depth    :='深度';

  TeeCommanMsg_Chart    :='圖表';
  TeeCommanMsg_Panel    :='面板';

  TeeCommanMsg_RotateLabel:='拖曳 %s 來旋轉';
  TeeCommanMsg_MoveLabel  :='拖曳 %s 來移動';
  TeeCommanMsg_ZoomLabel  :='拖曳 %s 來縮放';
  TeeCommanMsg_DepthLabel :='拖曳 %s 來變更 3D 大小';

  TeeCommanMsg_NormalLabel:='拖曳左鍵來縮放, 右鍵來轉動';
  TeeCommanMsg_NormalPieLabel:='拖曳餅狀內的片塊來將它分解';

  TeeCommanMsg_PieExploding :='片塊: %d 分解: %d %%';

  TeeMsg_TriSurfaceLess:='標點數量必須大於或等於 4';
  TeeMsg_TriSurfaceAllColinear:='全部共同性資料的標點';
  TeeMsg_TriSurfaceSimilar:='相近點 - 無法執行';
  TeeMsg_GalleryTriSurface:='三角面';

  TeeMsg_AllSeries :='全部序列';
  TeeMsg_Edit      :='編輯';

  TeeMsg_GalleryFinancial    :='財經';

  TeeMsg_CursorTool    :='指標';
  TeeMsg_DragMarksTool :='拖曳標誌';
  TeeMsg_AxisArrowTool :='軸箭頭';
  TeeMsg_DrawLineTool  :='畫線';
  TeeMsg_NearestTool   :='最近點';
  TeeMsg_ColorBandTool :='顏色帶';
  TeeMsg_ColorLineTool :='顏色線';
  TeeMsg_RotateTool    :='旋轉';
  TeeMsg_ImageTool     :='圖案';
  TeeMsg_MarksTipTool  :='標誌說明';

  TeeMsg_CantDeleteAncestor  :='無法移除原始物件';

  TeeMsg_Load            :='讀取...';
  TeeMsg_NoSeriesSelected:='並未選取任何序列';

  { TeeChart Actions }
  TeeMsg_CategoryChartActions  :='圖表';
  TeeMsg_CategorySeriesActions :='圖表的序列';

  TeeMsg_Action3D               :='&3D';
  TeeMsg_Action3DHint           :='切換 2D / 3D';
  TeeMsg_ActionSeriesActive     :='起動(&A)';
  TeeMsg_ActionSeriesActiveHint :='顯示 / 隱藏 序列';
  TeeMsg_ActionEditHint         :='編輯圖表';
  TeeMsg_ActionEdit             :='編輯(&E)...';
  TeeMsg_ActionCopyHint         :='複製到剪貼簿';
  TeeMsg_ActionCopy             :='複製(&C)';
  TeeMsg_ActionPrintHint        :='預覽列印圖表';
  TeeMsg_ActionPrint            :='列印(&P)...';
  TeeMsg_ActionAxesHint         :='顯示 / 隱藏 軸';
  TeeMsg_ActionAxes             :='軸(&A)';
  TeeMsg_ActionGridsHint        :='顯示 / 隱藏 表格';
  TeeMsg_ActionGrids            :='表格(&G)';
  TeeMsg_ActionLegendHint       :='顯示 / 隱藏 圖例';
  TeeMsg_ActionLegend           :='圖例(&L)';
  TeeMsg_ActionSeriesEditHint   :='編輯圖例';
  TeeMsg_ActionSeriesMarksHint  :='顯示 / 隱藏 序列標誌';
  TeeMsg_ActionSeriesMarks      :='標誌(&M)';
  TeeMsg_ActionSaveHint         :='儲存圖表';
  TeeMsg_ActionSave             :='儲存(&S)...';

  TeeMsg_CandleBar              :='長條';
  TeeMsg_CandleNoOpen           :='無開啟';
  TeeMsg_CandleNoClose          :='無關閉';
  TeeMsg_NoLines                :='無線條';
  TeeMsg_NoHigh                 :='無高';
  TeeMsg_NoLow                  :='無低';
  TeeMsg_ColorRange             :='顏色範圍';
  TeeMsg_WireFrame              :='框架線';
  TeeMsg_DotFrame               :='框架點';
  TeeMsg_Positions              :='位置';
  TeeMsg_NoGrid                 :='無表格';
  TeeMsg_NoPoint                :='無標點';
  TeeMsg_NoLine                 :='無線條';
  TeeMsg_Labels                 :='標籤';
  TeeMsg_NoCircle               :='無圓圈';
  TeeMsg_Lines                  :='線條';
  TeeMsg_Border                 :='邊緣';

  TeeMsg_SmithResistance      :='阻力';
  TeeMsg_SmithReactance       :='力抗';
  
  TeeMsg_Column               :='欄位';

  TeeMsg_Separator            :='分隔符號';
  TeeMsg_FunnelSegment        :='片段 ';
  TeeMsg_FunnelSeries         :='漏斗圖';
  TeeMsg_FunnelPercent        :='0.00 %';
  TeeMsg_FunnelExceed         :='超出限額';
  TeeMsg_FunnelWithin         :=' 在限額之內';
  TeeMsg_FunnelBelow          :=' 或更低於限額';
  TeeMsg_CalendarSeries       :='月曆';
  TeeMsg_DeltaPointSeries     :='三腳標點(Delta)';
  TeeMsg_ImagePointSeries     :='圖案標點';
  TeeMsg_ImageBarSeries       :='圖案長條';
  TeeMsg_SeriesTextFieldZero  :='SeriesText: Field index 必須大須 0';

  {$IFDEF TEEOCX}
  TeeMsg_ActiveXVersion      := 'ActiveX 版本 ' + AXVer;
  TeeMsg_ActiveXCannotImport := '無法從 %s 載入TeeChart ';
  TeeMsg_ActiveXVerbPrint    := '預覽列印(&P)...';
  TeeMsg_ActiveXVerbExport   := '匯出(&x)...';
  TeeMsg_ActiveXVerbImport   := '匯入(&I)...';
  TeeMsg_ActiveXVerbHelp     := '說明(&H)...';
  TeeMsg_ActiveXVerbAbout    := '關於 TeeChart(&A) ...';
  TeeMsg_ActiveXError        := 'TeeChart: 錯誤代碼: %d 下載: %s';

  // Pending:
  TeeMsg_DatasourceError     := 'TeeChart DataSource is not a Series or RecordSet';
  TeeMsg_SeriesTextSrcError  := 'Invalid Series type';
  TeeMsg_AxisTextSrcError    := 'Invalid Axis type';
  TeeMsg_DelSeriesDatasource := 'Are you sure you want to delete %s ?';
  TeeMsg_OCXNoPrinter        := 'No default printer installed.';
  TeeMsg_ActiveXPictureNotValid:='Picture not valid';
  {$ENDIF}
end;

Procedure TeeCreateChinese;
begin
  if not Assigned(TeeChineseLanguage) then
  begin
    TeeChineseLanguage:=TLanguageStrings.Create;
    TeeChineseLanguage.Text:=

'GRADIENT EDITOR=漸彩編輯器'+NewLine+
'GRADIENT=漸彩'+NewLine+
'DIRECTION=方向'+NewLine+
'VISIBLE=顯示'+NewLine+
'TOP BOTTOM=上至下'+NewLine+
'BOTTOM TOP=下至上'+NewLine+
'LEFT RIGHT=左至右'+NewLine+
'RIGHT LEFT=右至左'+NewLine+
'FROM CENTER=從中央'+NewLine+
'FROM TOP LEFT=從左上'+NewLine+
'FROM BOTTOM LEFT=從左下'+NewLine+
'OK=確定'+NewLine+
'CANCEL=取消'+NewLine+
'COLORS=顏色'+NewLine+
'START=開始'+NewLine+
'MIDDLE=中間'+NewLine+
'END=結束'+NewLine+
'SWAP=替換'+NewLine+
'NO MIDDLE=無中間'+NewLine+
'TEEFONT EDITOR=TeeFont 編輯'+NewLine+
'INTER-CHAR SPACING=字母間隔'+NewLine+
'FONT=字型'+NewLine+
'SHADOW=陰影'+NewLine+
'HORIZ. SIZE=水平大小'+NewLine+
'VERT. SIZE=垂直大小'+NewLine+
'COLOR=顏色'+NewLine+
'OUTLINE=輪廓'+NewLine+
'OPTIONS=選項'+NewLine+
'FORMAT=格式'+NewLine+
'TEXT=文字'+NewLine+
'POSITION=位置'+NewLine+
'LEFT=左'+NewLine+
'TOP=上'+NewLine+
'AUTO=自動'+NewLine+
'CUSTOM=自定'+NewLine+
'LEFT TOP=左上'+NewLine+
'LEFT BOTTOM=左下'+NewLine+
'RIGHT TOP=右上'+NewLine+
'RIGHT BOTTOM=右下'+NewLine+
'MULTIPLE AREAS=多面積'+NewLine+
'NONE=無'+NewLine+
'STACKED=堆積'+NewLine+
'STACKED 100%=堆積 100%'+NewLine+
'AREA=面積'+NewLine+
'PATTERN=花紋'+NewLine+
'STAIRS=階梯'+NewLine+
'SOLID=實線'+NewLine+
'CLEAR=透明'+NewLine+
'HORIZONTAL=橫線'+NewLine+
'VERTICAL=直線'+NewLine+
'DIAGONAL=斜線'+NewLine+
'B.DIAGONAL=反斜線'+NewLine+
'CROSS=十字'+NewLine+
'DIAG.CROSS=叉線'+NewLine+
'AREA LINES=面積線條'+NewLine+
'BORDER=邊緣'+NewLine+
'INVERTED=顛倒'+NewLine+
'COLOR=顏色'+NewLine+
'COLOR EACH=各別色'+NewLine+
'ORIGIN=中心點'+NewLine+
'USE ORIGIN=使用中心點'+NewLine+
'WIDTH=寬度'+NewLine+
'HEIGHT=高度'+NewLine+
'AXIS=軸'+NewLine+
'LENGTH=長度'+NewLine+
'POSITION=位置'+NewLine+
'SCROLL=捲動'+NewLine+
'START=開始'+NewLine+
'END=結束'+NewLine+
'BOTH=兩者'+NewLine+
'AXIS INCREMENT=軸的遞增值'+NewLine+
'INCREMENT=Increment'+NewLine+
'INCREMENT=遞增'+NewLine+
'STANDARD=標準'+NewLine+
'ONE MILLISECOND=一毫秒'+NewLine+
'ONE SECOND=一秒'+NewLine+
'FIVE SECONDS=五秒'+NewLine+
'TEN SECONDS=十秒'+NewLine+
'FIFTEEN SECONDS=十五秒'+NewLine+
'THIRTY SECONDS=三十秒'+NewLine+
'ONE MINUTE=一分鐘'+NewLine+
'FIVE MINUTES=五分鐘'+NewLine+
'TEN MINUTES=十分鐘'+NewLine+
'FIFTEEN MINUTES=十五分鐘'+NewLine+
'THIRTY MINUTES=三十分鐘'+NewLine+
'ONE HOUR=一小時'+NewLine+
'TWO HOURS=兩小時'+NewLine+
'SIX HOURS=六小時'+NewLine+
'TWELVE HOURS=十二小時'+NewLine+
'ONE DAY=一天'+NewLine+
'TWO DAYS=兩天'+NewLine+
'THREE DAYS=三天'+NewLine+
'ONE WEEK=一禮拜'+NewLine+
'HALF MONTH=半個月'+NewLine+
'ONE MONTH=一個月'+NewLine+
'TWO MONTHS=兩個月'+NewLine+
'THREE MONTHS=三個月'+NewLine+
'FOUR MONTHS=四個月'+NewLine+
'SIX MONTHS=六個月'+NewLine+
'ONE YEAR=一年'+NewLine+
'EXACT DATE TIME=精確日期時間'+NewLine+
'AXIS MAXIMUM AND MINIMUM=軸的最大最小值'+NewLine+
'VALUE=數值'+NewLine+
'TIME=時間'+NewLine+
'LEFT AXIS=左軸'+NewLine+
'RIGHT AXIS=右軸'+NewLine+
'TOP AXIS=上軸'+NewLine+
'BOTTOM AXIS=下軸'+NewLine+
'% BAR WIDTH=% 長條寬度'+NewLine+
'STYLE=樣式'+NewLine+
'% BAR OFFSET=% 長條偏移'+NewLine+
'RECTANGLE=矩形'+NewLine+
'PYRAMID=角錐形'+NewLine+
'INVERT. PYRAMID=反角錐形'+NewLine+
'CYLINDER=圓柱形'+NewLine+
'ELLIPSE=橢圓形'+NewLine+
'ARROW=箭頭'+NewLine+
'RECT. GRADIENT=漸彩矩形'+NewLine+
'CONE=圓錐形'+NewLine+
'DARK BAR 3D SIDES=3D 明暗長條'+NewLine+
'BAR SIDE MARGINS=長條面的邊界'+NewLine+
'AUTO MARK POSITION=自動標誌位置'+NewLine+
'GRADIENT=漸彩'+NewLine+
'JOIN=連接'+NewLine+
'DATASET=資料組'+NewLine+
'APPLY=套用'+NewLine+
'SOURCE=來源'+NewLine+
'COLORS=顏色'+NewLine+
'MONOCHROME=單色'+NewLine+
'DEFAULT=預設'+NewLine+
'2 (1 BIT)=雙色 (1位元)'+NewLine+
'16 (4 BIT)=16色 (4位元)'+NewLine+
'256 (8 BIT)=256色 (8位元)'+NewLine+
'32768 (15 BIT)=32768色 (15位元)'+NewLine+
'65536 (16 BIT)=65536色 (16位元)'+NewLine+
'16M (24 BIT)=16M色 (24位元)'+NewLine+
'16M (32 BIT)=16M色 (32位元)'+NewLine+
'MEDIAN=中央線'+NewLine+
'WHISKER=觸鬚線'+NewLine+
'PATTERN COLOR EDITOR=花紋顏色編輯'+NewLine+
'IMAGE=圖案'+NewLine+
'SOLID=實色'+NewLine+
'NONE=透明'+NewLine+
'BACK DIAGONAL=反斜線'+NewLine+
'DIAGONAL CROSS=叉線'+NewLine+
'FILL 80%=填滿 80%'+NewLine+
'FILL 60%=填滿 60%'+NewLine+
'FILL 40%=填滿 40%'+NewLine+
'FILL 20%=填滿 20%'+NewLine+
'FILL 10%=填滿 10%'+NewLine+
'ZIG ZAG=鋸齒狀'+NewLine+
'VERTICAL SMALL=小直線'+NewLine+
'HORIZ. SMALL=小橫線'+NewLine+
'DIAG. SMALL=小斜線'+NewLine+
'BACK DIAG. SMALL=小反斜線'+NewLine+
'CROSS SMALL=小十字'+NewLine+
'DIAG. CROSS SMALL=小叉線'+NewLine+
'DAYS=天數'+NewLine+
'WEEKDAYS=工作日'+NewLine+
'TODAY=今天'+NewLine+
'SUNDAY=星期日'+NewLine+
'TRAILING=之後'+NewLine+
'MONTHS=月份'+NewLine+
'LINES=線條'+NewLine+
'SHOW WEEKDAYS=顯示工作日'+NewLine+
'UPPERCASE=大寫'+NewLine+
'TRAILING DAYS=之後天數'+NewLine+
'SHOW TODAY=顯示今天'+NewLine+
'SHOW MONTHS=顯示月份'+NewLine+
'UPPERCASE=大寫'+NewLine+
'CANDLE WIDTH=燭光寬度'+NewLine+
'STYLE=樣式'+NewLine+
'STICK=棒狀'+NewLine+
'BAR=條狀'+NewLine+
'OPEN CLOSE=開啟關閉'+NewLine+
'UP CLOSE=關閉上方'+NewLine+
'DOWN CLOSE=關閉下方'+NewLine+
'SHOW OPEN=顯示開口'+NewLine+
'SHOW CLOSE=顯示關口'+NewLine+
'BORDER=邊緣'+NewLine+
'DRAW 3D=3D 繪畫'+NewLine+
'DARK 3D=3D 明暗'+NewLine+
'EDITING=編輯'+NewLine+
'CHART=圖表'+NewLine+
'SERIES=序列'+NewLine+
'DATA=資料'+NewLine+
'TOOLS=工具'+NewLine+
'EXPORT=匯出'+NewLine+
'PRINT=列印'+NewLine+
'GENERAL=一般'+NewLine+
'AXIS=軸'+NewLine+
'TITLES=標題'+NewLine+
'LEGEND=圖例'+NewLine+
'PANEL=面板'+NewLine+
'PAGING=分頁'+NewLine+
'WALLS=壁板'+NewLine+
'3D=3D'+NewLine+
'ADD=新增'+NewLine+
'DELETE=移除'+NewLine+
'TITLE=標題'+NewLine+
'CLONE=複製'+NewLine+
'CHANGE=變更'+NewLine+
'HELP=說明'+NewLine+
'CLOSE=關閉'+NewLine+
'SERIES=序列'+NewLine+
'TEECHART PRINT PREVIEW=TeeChart 預覽列印'+NewLine+
'PRINTER=印表機'+NewLine+
'SETUP=設定'+NewLine+
'PRINT=列印'+NewLine+
'ORIENTATION=方向'+NewLine+
'PORTRAIT=縱向'+NewLine+
'LANDSCAPE=橫向'+NewLine+
'MARGINS (%)=邊界 (%)'+NewLine+
'DETAIL=細節'+NewLine+
'MORE=多'+NewLine+
'NORMAL=正常'+NewLine+
'RESET MARGINS=重設邊界'+NewLine+
'VIEW MARGINS=顯示邊界'+NewLine+
'PROPORTIONAL=成正比'+NewLine+
'TEECHART PRINT PREVIEW=TeeChart 預覽列印'+NewLine+
'STYLE=樣式'+NewLine+
'TEXT=文字'+NewLine+
'CIRCLE=圓形'+NewLine+
'VERTICAL LINE=直線'+NewLine+
'HORIZ. LINE=橫線'+NewLine+
'TRIANGLE=三角形'+NewLine+
'INVERT. TRIANGLE=反三角形'+NewLine+
'LINE=線條'+NewLine+
'DIAMOND=菱形'+NewLine+
'CUBE=立方體'+NewLine+
'DIAGONAL CROSS=交叉'+NewLine+
'STAR=星形'+NewLine+
'BORDER=邊緣'+NewLine+
'TRANSPARENT=透明'+NewLine+
'HORIZ. ALIGNMENT=水平對齊'+NewLine+
'LEFT=向左'+NewLine+
'CENTER=置中'+NewLine+
'RIGHT=向右'+NewLine+
'ROUND RECTANGLE=圓角矩形'+NewLine+
'ALIGNMENT=對齊'+NewLine+
'TOP=向上'+NewLine+
'BOTTOM=向下'+NewLine+
'LEFT=左'+NewLine+
'RIGHT=:右'+NewLine+
'TOP=上'+NewLine+
'BOTTOM=下'+NewLine+
'UNITS=單位'+NewLine+
'PIXELS=像素'+NewLine+
'AXIS ORIGIN=軸中心點'+NewLine+
'ROTATION=旋轉'+NewLine+
'CIRCLED=正圓形'+NewLine+
'3 DIMENSIONS=3D 效果'+NewLine+
'RADIUS=半徑'+NewLine+
'HORIZONTAL=水平'+NewLine+
'VERTICAL=垂直'+NewLine+
'COLOR=顏色'+NewLine+
'ANGLE INCREMENT=角度遞增'+NewLine+
'RADIUS INCREMENT=半徑遞增'+NewLine+
'CLOSE CIRCLE=關閉圓形'+NewLine+
'PEN=繪筆'+NewLine+
'CIRCLE=圓形'+NewLine+
'PATTERN=花紋'+NewLine+
'LABELS=標籤'+NewLine+
'ROTATED=旋轉'+NewLine+
'CLOCKWISE=順時鐘'+NewLine+
'INSIDE=內部'+NewLine+
'ROMAN=羅馬'+NewLine+
'HOURS=小時'+NewLine+
'MINUTES=分鐘'+NewLine+
'SECONDS=秒數'+NewLine+
'RADIUS=半徑'+NewLine+
'START VALUE=開始值'+NewLine+
'END VALUE=結束值'+NewLine+
'TRANSPARENCY=透明'+NewLine+
'DRAW BEHIND=畫在下層'+NewLine+
'COLOR MODE=顏色模式'+NewLine+
'STEPS=區段'+NewLine+
'STYLE=種類'+NewLine+
'RANGE=範圍'+NewLine+
'PALETTE=調色盤'+NewLine+
'PALE=淺淡'+NewLine+
'STRONG=強烈'+NewLine+
'GRID SIZE=格子大小'+NewLine+
'X=X'+NewLine+
'Z=Z'+NewLine+
'DEPTH=深度'+NewLine+
'IRREGULAR=不規則的'+NewLine+
'GRID=表格'+NewLine+
'VALUE=數值'+NewLine+
'ALLOW DRAG=可拖曳'+NewLine+
'VERTICAL POSITION=垂直位置'+NewLine+
'LEVELS POSITION=層次位置'+NewLine+
'LEVELS=層次'+NewLine+
'NUMBER=數字'+NewLine+
'LEVEL=層次'+NewLine+
'AUTOMATIC=自動'+NewLine+
'COLOR EACH=各別色'+NewLine+
'STYLE=樣式'+NewLine+
'HORIZONTAL=水平'+NewLine+
'VERTICAL=垂直'+NewLine+
'SNAP=間隔移動'+NewLine+
'FOLLOW MOUSE=跟隨滑鼠'+NewLine+
'STACK=堆積'+NewLine+
'HEIGHT 3D=3D 高度'+NewLine+
'LINE MODE=線條模式'+NewLine+
'INVERTED=顛倒'+NewLine+
'DARK 3D=3D 明暗'+NewLine+
'OVERLAP=重疊'+NewLine+
'STACK=堆積'+NewLine+
'STACK 100%=堆積 100%'+NewLine+
'CLICKABLE=可點選'+NewLine+
'LABELS=標籤'+NewLine+
'AVAILABLE=有關項目'+NewLine+
'SELECTED=已選項目'+NewLine+
'DATASOURCE=資料來源'+NewLine+
'GROUP BY=分類'+NewLine+
'CALC=計算'+NewLine+
'OF=之'+NewLine+
'SUM=總計'+NewLine+
'COUNT=數量'+NewLine+
'HIGH=最高'+NewLine+
'LOW=最低'+NewLine+
'AVG=平均'+NewLine+
'HOUR=小時'+NewLine+
'DAY=天'+NewLine+
'WEEK=禮拜'+NewLine+
'WEEKDAY=工作日'+NewLine+
'MONTH=月'+NewLine+
'QUARTER=季'+NewLine+
'YEAR=年'+NewLine+
'HOLE %=洞 %'+NewLine+
'RESET POSITIONS=重設位置'+NewLine+
'MOUSE BUTTON=滑鼠按鍵'+NewLine+
'LEFT=左鍵'+NewLine+
'RIGHT=右鍵'+NewLine+
'MIDDLE=中鍵'+NewLine+
'ENABLE DRAWING=啟用繪畫'+NewLine+
'ENABLE SELECT=啟用選擇'+NewLine+
'ENHANCED=增強格式'+NewLine+
'ERROR WIDTH=誤差寬度'+NewLine+
'WIDTH UNITS=寬度單位'+NewLine+
'PERCENT=百分比'+NewLine+
'PIXELS=像素'+NewLine+
'RIGHT=右'+NewLine+
'LEFT AND RIGHT=左與右'+NewLine+
'TOP AND BOTTOM=上與下'+NewLine+
'BORDER EDITOR=繪筆編輯'+NewLine+
'DASH=實線'+NewLine+
'DOT=虛線'+NewLine+
'DASH DOT=點線'+NewLine+
'DASH DOT DOT=虛點線'+NewLine+
'DASH=虛線'+NewLine+
'DOT=點線'+NewLine+
'DASH DOT=虛點線'+NewLine+
'DASH DOT DOT=虛點點線'+NewLine+
'CALCULATE EVERY=計算每個'+NewLine+
'ALL POINTS=所有標點'+NewLine+
'NUMBER OF POINTS=標點數量'+NewLine+
'RANGE OF VALUES=數值範圍'+NewLine+
'ALIGNMENT=對齊'+NewLine+
'FIRST=最初'+NewLine+
'CENTER=中間'+NewLine+
'LAST=最後'+NewLine+
'TEEPREVIEW EDITOR=預覽編輯'+NewLine+
'ALLOW MOVE=可移動'+NewLine+
'ALLOW RESIZE=可縮放'+NewLine+
'DRAG IMAGE=拖曳圖案'+NewLine+
'AS BITMAP=為點陣圖'+NewLine+
'SHOW IMAGE=顯示圖案'+NewLine+
'PORTRAIT=縱向'+NewLine+
'LANDSCAPE=橫向'+NewLine+
'MARGINS=邊界'+NewLine+
'SIZE=大小'+NewLine+
'3D %=3D %'+NewLine+
'ZOOM=縮放'+NewLine+
'ELEVATION=升度'+NewLine+
'100%=100%'+NewLine+
'HORIZ. OFFSET=水平偏移'+NewLine+
'VERT. OFFSET=垂直偏移'+NewLine+
'PERSPECTIVE=透視深度'+NewLine+
'ANGLE=角度'+NewLine+
'ORTHOGONAL=直角圖'+NewLine+
'ZOOM TEXT=縮放文字'+NewLine+
'SCALES=刻度'+NewLine+
'TITLE=標題'+NewLine+
'TICKS=記號'+NewLine+
'MINOR=次要'+NewLine+
'MAXIMUM=最大值'+NewLine+
'MINIMUM=最小值'+NewLine+
'(MAX)=(max)'+NewLine+
'(MIN)=(min)'+NewLine+
'DESIRED INCREMENT=需求的遞增值'+NewLine+
'(INCREMENT)=(increment)'+NewLine+
'LOG BASE=對數底'+NewLine+
'LOGARITHMIC=啟用對數(Log)'+NewLine+
'AUTO=自動'+NewLine+
'CHANGE=變更'+NewLine+
'TITLE=標題'+NewLine+
'ANGLE=角度'+NewLine+
'MIN. SEPARATION %=最小分離 %'+NewLine+
'VISIBLE=顯示'+NewLine+
'MULTI-LINE=多行'+NewLine+
'LABEL ON AXIS=在軸上'+NewLine+
'ROUND FIRST=先捨入值'+NewLine+
'AUTO=自動'+NewLine+
'MARK=記號'+NewLine+
'LABELS FORMAT=標籤格式'+NewLine+
'EXPONENTIAL=指數(Exponential)'+NewLine+
'DEFAULT ALIGNMENT=預設對齊'+NewLine+
'LEN=長度'+NewLine+
'TICKS=記號'+NewLine+
'INNER=內部'+NewLine+
'AT LABELS ONLY=只在標籤'+NewLine+
'CENTERED=置中'+NewLine+
'COUNT=數量'+NewLine+
'TICKS=記號'+NewLine+
'POSITION %=位置 %'+NewLine+
'START %=開始 %'+NewLine+
'END %=結束 %'+NewLine+
'OTHER SIDE=另一面'+NewLine+
'AXES=軸'+NewLine+
'VISIBLE=顯示'+NewLine+
'BEHIND=下層'+NewLine+
'CLIP POINTS=顯示範圍內'+NewLine+
'PRINT PREVIEW=預覽列印'+NewLine+
'ZOOM=縮放'+NewLine+
'SCROLL=捲動'+NewLine+
'STEPS=區段'+NewLine+
'MINIMUM PIXELS=最少點數'+NewLine+
'DIRECTION=方位'+NewLine+
'MOUSE BUTTON=滑鼠鍵'+NewLine+
'ALLOW=允許'+NewLine+
'ANIMATED=動畫'+NewLine+
'PEN=繪筆'+NewLine+
'PATTERN=花紋'+NewLine+
'ALLOW SCROLL=允許捲動'+NewLine+
'NONE=無'+NewLine+
'BOTH=兩者'+NewLine+
'TEEOPENGL EDITOR=TeeOpenGL 編輯'+NewLine+
'AMBIENT LIGHT=環境亮度'+NewLine+
'SHININESS=光澤'+NewLine+
'FONT 3D DEPTH=3D 字型深度'+NewLine+
'ACTIVE=有效'+NewLine+
'FONT OUTLINES=字型輪廓'+NewLine+
'SMOOTH SHADING=平滑描繪陰影'+NewLine+
'LIGHT=燈光'+NewLine+
'Y=Y'+NewLine+
'INTENSITY=強烈度'+NewLine+
'BEVEL=斜面'+NewLine+
'SIZE=大小'+NewLine+
'FRAME=框架'+NewLine+
'ROUND FRAME=圓角外框'+NewLine+
'TRANSPARENT=透明'+NewLine+
'LOWERED=陷入'+NewLine+
'RAISED=浮起'+NewLine+
'SYMBOLS=符號'+NewLine+
'TEXT STYLE=文字樣式'+NewLine+
'LEGEND STYLE=圖例樣式'+NewLine+
'VERT. SPACING=垂直空間'+NewLine+
'AUTOMATIC=自動'+NewLine+
'SERIES NAMES=序列名稱'+NewLine+
'SERIES VALUES=序列數值'+NewLine+
'LAST VALUES=最後數值'+NewLine+
'PLAIN=普通'+NewLine+
'LEFT VALUE=左數值'+NewLine+
'RIGHT VALUE=右數值'+NewLine+
'LEFT PERCENT=左百分比'+NewLine+
'RIGHT PERCENT=右百分比'+NewLine+
'X VALUE=X 數值'+NewLine+
'VALUE=數植'+NewLine+
'PERCENT=百分比'+NewLine+
'X AND VALUE=X 與 數值'+NewLine+
'X AND PERCENT=X 與 百分比'+NewLine+
'CHECK BOXES=勾選項目'+NewLine+
'DIVIDING LINES=分隔線'+NewLine+
'FONT SERIES COLOR=序列字型顏色'+NewLine+
'POSITION OFFSET %=位置偏移 %'+NewLine+
'MARGIN=邊界'+NewLine+
'RESIZE CHART=變更圖表大小'+NewLine+
'WIDTH UNITS=寬度單位'+NewLine+
'LEFT=左'+NewLine+
'RIGHT=右'+NewLine+
'CONTINUOUS=連續的'+NewLine+
'POINTS PER PAGE=每頁的標點數'+NewLine+
'SCALE LAST PAGE=縮放最後一頁'+NewLine+
'CURRENT PAGE LEGEND=本頁顯示圖例'+NewLine+
'PANEL EDITOR=面板編輯'+NewLine+
'BACKGROUND=背景'+NewLine+
'BORDERS=邊緣'+NewLine+
'COLOR=面板顏色'+NewLine+
'BACK IMAGE=背景圖案'+NewLine+
'STRETCH=展開'+NewLine+
'TILE=併列'+NewLine+
'INSIDE=範圍之內'+NewLine+
'WIDTH=寬'+NewLine+
'WIDTH=寬'+NewLine+
'BEVEL INNER=內斜面'+NewLine+
'BEVEL OUTER=外斜面'#13

{$IFDEF LCL}
;  TeeChineseLanguage.Text:=TeeChineseLanguage.Text
{$ENDIF}

+
'MARKS=標誌'+NewLine+
'DATA SOURCE=資料來源'+NewLine+
'SORT=排序'+NewLine+
'CURSOR=指標'+NewLine+
'SHOW IN LEGEND=顯示在圖標'+NewLine+
'FORMATS=格式'+NewLine+
'VALUES=數值'+NewLine+
'PERCENTS=百分比'+NewLine+
'HORIZONTAL AXIS=橫軸'+NewLine+
'TOP=上'+NewLine+
'BOTTOM=下'+NewLine+
'TOP AND BOTTOM=上與下'+NewLine+
'DATETIME=日期時間'+NewLine+
'VERTICAL AXIS=直軸'+NewLine+
'LEFT AND RIGHT=左與右'+NewLine+
'DATETIME=日期時間'+NewLine+
'ASCENDING=遞增'+NewLine+
'DESCENDING=遞減'+NewLine+
'DRAW EVERY=畫每個'+NewLine+
'CLIPPED=修剪'+NewLine+
'ARROWS=箭頭'+NewLine+
'MULTI LINE=多行'+NewLine+
'ALL SERIES VISIBLE=顯示所有序列'+NewLine+
'LABEL=標籤'+NewLine+
'LABEL AND PERCENT=標籤與百分比'+NewLine+
'LABEL AND VALUE=標籤與數值'+NewLine+
'LEGEND=圖標'+NewLine+
'PERCENT TOTAL=總百分比'+NewLine+
'X AND Y VALUES=X 和 Y 數值'+NewLine+
'MANUAL=手動'+NewLine+
'RANDOM=亂數'+NewLine+
'FUNCTION=函數'+NewLine+
'NEW=新增'+NewLine+
'EDIT=修改'+NewLine+
'PERSISTENT=保留'+NewLine+
'ADJUST FRAME=調整框架'+NewLine+
'LEFT=向左'+NewLine+
'CENTER=置中'+NewLine+
'RIGHT=向右'+NewLine+
'TOP=上'+NewLine+
'SUBTITLE=子標題'+NewLine+
'SUBFOOT=子標尾'+NewLine+
'FOOT=標尾'+NewLine+
'ACTIVE=有效'+NewLine+
'VISIBLE WALLS=顯示壁板'+NewLine+
'LEFT=左面'+NewLine+
'RIGHT=右面'+NewLine+
'BOTTOM=下面'+NewLine+
'BACK=後方'+NewLine+
'BORDER=邊緣'+NewLine+
'DIF. LIMIT=相差限'+NewLine+
'LINES=線條.'+NewLine+
'ABOVE=高於'+NewLine+
'WITHIN=之內'+NewLine+
'BELOW=低於'+NewLine+
'CONNECTING LINES=連接線條'+NewLine+
'HIGH=高'+NewLine+
'LOW=低'+NewLine+
'BROWSE=瀏覽'+NewLine+
'TILED=併列顯示'+NewLine+
'INFLATE MARGINS=漲大邊界 '+NewLine+
'SQUARE=正方形'+NewLine+
'DOWN TRIANGLE=反三角形'+NewLine+
'SMALL DOT=小點'+NewLine+
'DEFAULT=預設'+NewLine+
'GLOBAL=整體'+NewLine+
'SHAPES=形狀'+NewLine+
'BRUSH=筆刷'+NewLine+
'GLOBAL=整體'+NewLine+
'BRUSH=筆刷'+NewLine+
'GLOBAL=整體'+NewLine+
'BORDER=邊緣'+NewLine+
'DELAY=延遲'+NewLine+
'MSEC.=微秒'+NewLine+
'LABEL AND PERCENT TOTAL=標籤與總百分比'+NewLine+
'MOUSE ACTION=滑鼠動作'+NewLine+
'MOVE=移動'+NewLine+
'CLICK=點選'+NewLine+
'SIZE=大小'+NewLine+
'BRUSH=筆刷'+NewLine+
'DRAW LINE=畫線'+NewLine+
'EXPLODE BIGGEST=分解最大'+NewLine+
'TOTAL ANGLE=總角度'+NewLine+
'GROUP SLICES=分類'+NewLine+
'VALUE=數值'+NewLine+
'LABEL=標籤'+NewLine+
'BELOW %=百分比之下'+NewLine+
'BELOW VALUE=數值之下'+NewLine+
'OTHER=Other'+NewLine+
'PATTERNS=花紋'+NewLine+
'DEPTH=深度'+NewLine+
'LINE=線條'+NewLine+
'SIZE %=大小 %'+NewLine+
'SERIES DATASOURCE TEXT EDITOR=圖表資料來緣文字編輯'+NewLine+
'FIELDS=Fields'+NewLine+
'SOURCE=來源'+NewLine+
'NUMBER OF HEADER LINES=標頭總行數'+NewLine+
'SEPARATOR=分隔符號'+NewLine+
'SERIES=序列'+NewLine+
'COMMA=逗點'+NewLine+
'SPACE=空白'+NewLine+
'TAB=Tab'+NewLine+
'FILE=檔案'+NewLine+
'C:\TEST.TXT=c:\test.txt'+NewLine+
'WEB URL=網址'+NewLine+
'LOAD=讀取'+NewLine+
'C LABELS=C 標籤'+NewLine+
'R LABELS=R 標籤'+NewLine+
'C PEN=C 繪筆'+NewLine+
'R PEN=R 繪筆'+NewLine+
'CIRCLE=圓圈'+NewLine+
'COLOR EACH=各別色'+NewLine+
'FONT=字型'+NewLine+
'STACK GROUP=堆放組數'+NewLine+
'USE ORIGIN=使用中心點'+NewLine+
'MULTIPLE BAR=多長條圖'+NewLine+
'SIDE=側放'+NewLine+
'SIDE ALL=全側放'+NewLine+
'DRAWING MODE=繪圖模式'+NewLine+
'SOLID=實體'+NewLine+
'WIREFRAME=外框線'+NewLine+
'DOTFRAME=外框點'+NewLine+
'SMOOTH PALETTE=平滑色澤'+NewLine+
'SIDE BRUSH=側面筆刷'+NewLine+
'ALL RIGHTS RESERVED.=All Rights Reserved.'+NewLine+
'VISIT OUR WEB SITE !=Visit our Web site !'+NewLine+
'TEECHART WIZARD=TeeChart 精靈'+NewLine+
'SELECT A CHART STYLE=Select a Chart style'+NewLine+
'DATABASE CHART=Database Chart'+NewLine+
'NON DATABASE CHART=Non Database Chart'+NewLine+
'SELECT A DATABASE TABLE=Select a Database Table'+NewLine+
'ALIAS=Alias'+NewLine+
'TABLE=Table'+NewLine+
'SOURCE=Source'+NewLine+
'BORLAND DATABASE ENGINE=Borland Database Engine'+NewLine+
'MICROSOFT ADO=Microsoft ADO'+NewLine+
'SELECT THE DESIRED FIELDS TO CHART=Select the desired Fields to Chart'+NewLine+
'SELECT A TEXT LABELS FIELD=Select a text labels Field'+NewLine+
'CHOOSE THE DESIRED CHART TYPE=Choose the desired Chart type'+NewLine+
'2D=2D'+NewLine+
'CHART PREVIEW=圖表預覽'+NewLine+
'SHOW LEGEND=顯示圖例'+NewLine+
'SHOW MARKS=顯示標誌'+NewLine+
'COLOR EACH=個別色'+NewLine+
'< BACK=< 上一步'+NewLine+
'SELECT A CHART STYLE=Select a Chart style'+NewLine+
'NON DATABASE CHART=Non Database Chart'+NewLine+
'SELECT A DATABASE TABLE=Select a Database Table'+NewLine+
'BORLAND DATABASE ENGINE=Borland Database Engine'+NewLine+
'SELECT THE DESIRED FIELDS TO CHART=Select the desired Fields to Chart'+NewLine+
'SELECT A TEXT LABELS FIELD=Select a text labels Field'+NewLine+
'CHOOSE THE DESIRED CHART TYPE=Choose the desired Chart type'+NewLine+
'EXPORT CHART=匯出圖表'+NewLine+
'PICTURE=圖片'+NewLine+
'NATIVE=原始'+NewLine+
'FORMAT=格式'+NewLine+
'SIZE=大小'+NewLine+
'HEIGHT=高'+NewLine+
'KEEP ASPECT RATIO=保留大小比例'+NewLine+
'INCLUDE SERIES DATA=加入序列資料'+NewLine+
'FILE SIZE=檔案大小'+NewLine+
'SERIES=序列'+NewLine+
'DELIMITER=分隔碼'+NewLine+
'XML=XML'+NewLine+
'HTML TABLE=HTML 表格'+NewLine+
'EXCEL=Excel'+NewLine+
'COMMA=逗號'+NewLine+
'COLON=冒號'+NewLine+
'CUSTOM=自定'+NewLine+
'INCLUDE=加入'+NewLine+
'POINT LABELS=標點標籤'+NewLine+
'POINT INDEX=標點索引'+NewLine+
'HEADER=表頭'+NewLine+
'COPY=複製'+NewLine+
'SAVE=儲存'+NewLine+
'SEND=傳送'+NewLine+
'FUNCTIONS=函數'+NewLine+
'ADD=減'+NewLine+
'ADX=加'+NewLine+
'AVERAGE=平均'+NewLine+
'BOLLINGER=低'+NewLine+
'COPY=除'+NewLine+
'DIVIDE=高'+NewLine+
'EXP. AVERAGE=乘'+NewLine+
'EXP.MOV.AVRG.=複製'+NewLine+
'HIGH=ADX'+NewLine+
'LOW=Bollinger'+NewLine+
'MACD=Exp. Avg.'+NewLine+
'MOMENTUM=Exp. Mov. Avg.'+NewLine+
'MOMENTUM DIV=MACD'+NewLine+
'MOVING AVRG.=Momentum'+NewLine+
'MULTIPLY=Momentum Div.'+NewLine+
'R.S.I.=Moving Avg.'+NewLine+
'ROOT MEAN SQ.=R.S.I.'+NewLine+
'STD.DEVIATION=Root Mean Sq.'+NewLine+
'STOCHASTIC=StdDeviation'+NewLine+
'SUBTRACT=Stochastic'+NewLine+
'SOURCE SERIES=來源序列'+NewLine+
'TEECHART GALLERY=TeeChart 陳列室'+NewLine+
'FUNCTIONS=函數'+NewLine+
'DITHER=色調'+NewLine+
'REDUCTION=轉換'+NewLine+
'COMPRESSION=壓縮格式'+NewLine+
'LZW=LZW'+NewLine+
'RLE=RLE'+NewLine+
'NEAREST=Nearest'+NewLine+
'FLOYD STEINBERG=Floyd Steinberg'+NewLine+
'STUCKI=Stucki'+NewLine+
'SIERRA=Sierra'+NewLine+
'JAJUNI=JaJuNI'+NewLine+
'STEVE ARCHE=Steve Arche'+NewLine+
'BURKES=Burkes'+NewLine+
'WINDOWS 20=Windows 20'+NewLine+
'WINDOWS 256=Windows 256'+NewLine+
'WINDOWS GRAY=Windows Gray'+NewLine+
'MONOCHROME=單色'+NewLine+
'GRAY SCALE=漸灰度'+NewLine+
'NETSCAPE=Netscape'+NewLine+
'QUANTIZE=Quantize'+NewLine+
'QUANTIZE 256=Quantize 256'+NewLine+
'% QUALITY=% 品質'+NewLine+
'GRAY SCALE=灰階'+NewLine+
'PERFORMANCE=效能'+NewLine+
'QUALITY=品質'+NewLine+
'SPEED=速度'+NewLine+
'COMPRESSION LEVEL=壓縮程度'+NewLine+
'CHART TOOLS GALLERY=圖表工具陳列室'+NewLine+
'ANNOTATION=旋轉'+NewLine+
'AXIS ARROWS=指標'+NewLine+
'COLOR BAND=拖曳標誌'+NewLine+
'COLOR LINE=畫線'+NewLine+
'CURSOR=軸箭頭'+NewLine+
'DRAG MARKS=標誌說明'+NewLine+
'DRAW LINE=圖案'+NewLine+
'IMAGE=最近點'+NewLine+
'MARK TIPS=顏色帶'+NewLine+
'NEAREST POINT=顏色線'+NewLine+
'ROTATE=旋轉'#13
;
  end;
end;

Procedure TeeSetChinese;
begin
  TeeCreateChinese;
  TeeLanguage:=TeeChineseLanguage;
  TeeChineseConstants;
  TeeLanguageHotKeyAtEnd:=True;
  TeeLanguageCanUpper:=False;
end;

initialization
finalization
  FreeAndNil(TeeChineseLanguage);
end.
