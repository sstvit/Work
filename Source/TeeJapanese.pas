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
  TeeMsg_LegendFirstValue   :='最初の凡例の値は0より大きくなければなりません。';
  TeeMsg_LegendColorWidth   :='凡例の色の幅は0%より大きくなければなりません。';
  TeeMsg_SeriesSetDataSource:='有効なデータソースのParentChartがありません。';
  TeeMsg_SeriesInvDataSource:='無効なデータソース: %s';
  TeeMsg_AxisLogDateTime    :='日付時間軸を対数軸にすることはできません。';
  TeeMsg_AxisLogNotPositive :='対数軸の最小値と最大値は0以上でなければなりません。';
  TeeMsg_AxisLabelSep       :='軸ラベル間の距離の割合(%)は0より大きくなければなりません。';
  TeeMsg_AxisIncrementNeg   :='軸の増加量は0以上でなければなりません。';
  TeeMsg_AxisMinMax         :='軸の最小値は最大値以下でなければなりません。';
  TeeMsg_AxisMaxMin         :='軸の最大値は最小値以上でなければなりません。';
  TeeMsg_AxisLogBase        :='対数軸の基数は2以上にしてください。';
  TeeMsg_MaxPointsPerPage   :='1ページあたりの最大ポイント数は0より大きくしてください。';
  TeeMsg_CircularSeries     :='円系列の依存は許されません。';

  TeeMsg_DefaultPercentOf   :='%s of %s';
  TeeMsg_DefaultPercentOf2  :='%s'+NewLine+'of %s';
  TeeMsg_DefPercentFormat   :='##0.## %';
  TeeMsg_DefValueFormat     :='#,##0.###';
  TeeMsg_DefLogValueFormat  :='#.0 "x10" E+0';

  TeeMsg_AxisTitle          :='軸のタイトル';
  TeeMsg_AxisLabels         :='軸のラベル';
  TeeMsg_RefreshInterval    :='更新間隔は0から60の間でなければなりません。';
  TeeMsg_SeriesParentNoSelf :='系列のParentChartは「Self」ではありません！';
  TeeMsg_GalleryLine        :='リボン';
  TeeMsg_GalleryPoint       :='散布図';
  TeeMsg_GalleryArea        :='面';
  TeeMsg_GalleryBar         :='縦棒';
  TeeMsg_GalleryHorizBar    :='横棒';
  TeeMsg_GalleryPie         :='円';
  TeeMsg_GalleryCircled     :='円';
  TeeMsg_GalleryFastLine    :='折れ線';
  TeeMsg_GalleryHorizLine   :='横リボン';

  TeeMsg_PieSample1         :='Cars';
  TeeMsg_PieSample2         :='Phones';
  TeeMsg_PieSample3         :='Tables';
  TeeMsg_PieSample4         :='Monitors';
  TeeMsg_PieSample5         :='Lamps';
  TeeMsg_PieSample6         :='Keyboards';
  TeeMsg_PieSample7         :='Bikes';
  TeeMsg_PieSample8         :='Chairs';

  TeeMsg_GalleryLogoFont    :='ＭＳ Ｐゴシック';
  TeeMsg_Editing            :='%s の編集';

  TeeMsg_GalleryStandard    :='標準';
  TeeMsg_GalleryExtended    :='拡張';
  TeeMsg_GalleryFunctions   :='関数';

  TeeMsg_EditChart          :='チャートの編集(&D)...';
  TeeMsg_PrintPreview       :='印刷プレビュー(&P)...';
  TeeMsg_ExportChart        :='チャートのエクスポート(&X)...';
  TeeMsg_CustomAxes         :='カスタム軸...';

  TeeMsg_InvalidEditorClass :='%s: 無効なエディタクラス: %s';
  TeeMsg_MissingEditorClass :='%s: エディタダイアログがありません。';

  TeeMsg_GalleryArrow       :='矢印';

  TeeMsg_ExpFinish          :='完了(&F)';
  TeeMsg_ExpNext            :='次へ(&N) >';

  TeeMsg_GalleryGantt       :='ガント';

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

  TeeMsg_ChangeSeriesTitle  :='系列のタイトルを変更する';
  TeeMsg_NewSeriesTitle     :='系列の新しいタイトル:';
  TeeMsg_DateTime           :='日付と時間';
  TeeMsg_TopAxis            :='上軸';
  TeeMsg_BottomAxis         :='下軸';
  TeeMsg_LeftAxis           :='左軸';
  TeeMsg_RightAxis          :='右軸';

  TeeMsg_SureToDelete       :='%s を削除しますか？';
  TeeMsg_DateTimeFormat     :='日付時間書式(&M):';
  TeeMsg_Default            :='デフォルト';
  TeeMsg_ValuesFormat       :='値の書式(&M):';
  TeeMsg_Maximum            :='最大';
  TeeMsg_Minimum            :='最小';
  TeeMsg_DesiredIncrement   :='要望増加量 %s';

  TeeMsg_IncorrectMaxMinValue:='正しくない値の理由: %s';
  TeeMsg_EnterDateTime      :='入力 [日数] '+TeeMsg_HHNNSS;

  TeeMsg_SureToApply        :='変更を適用しますか？';
  TeeMsg_SelectedSeries     :='(選択された系列)';
  TeeMsg_RefreshData        :='データの更新(&R)';

  TeeMsg_DefaultFontSize    :='9';
  TeeMsg_DefaultEditorSize  :='439';
  TeeMsg_DefaultEditorHeight:='439';

  TeeMsg_FunctionAdd        :='和';
  TeeMsg_FunctionSubtract   :='差分';
  TeeMsg_FunctionMultiply   :='積';
  TeeMsg_FunctionDivide     :='商';
  TeeMsg_FunctionHigh       :='最大';
  TeeMsg_FunctionLow        :='最小';
  TeeMsg_FunctionAverage    :='平均値';

  TeeMsg_GalleryShape       :='シェープ';
  TeeMsg_GalleryBubble      :='泡';
  TeeMsg_FunctionNone       :='コピー';

  TeeMsg_None               :='(なし)';

  TeeMsg_PrivateDeclarations:='{ Private declarations }';
  TeeMsg_PublicDeclarations :='{ Public declarations }';

  TeeMsg_DefaultFontName    :='ＭＳ Ｐゴシック';

  TeeMsg_CheckPointerSize   :='ポインタのサイズは0より大きくしてください。';
  TeeMsg_About              :='バージョン情報(&A)...';

  tcAdditional              :='Additional';
  tcDControls               :='Data Controls';
  tcQReport                 :='QReport';

  TeeMsg_DataSet            :='データセット';
  TeeMsg_AskDataSet         :='ﾃﾞｰﾀｾｯﾄ(&D):';

  TeeMsg_SingleRecord       :='単一レコード';
  TeeMsg_AskDataSource      :='ﾃﾞｰﾀｿｰｽ(&D):';

  TeeMsg_Summary            :='サマリー';

  TeeMsg_FunctionPeriod     :='関数のピリオドは0以上にしてください。';

  TeeMsg_TeeChartWizard     :='TeeChart ウィザード';
  TeeMsg_WizardTab          :='業務';

  TeeMsg_ClearImage         :='クリア(&R)';
  TeeMsg_BrowseImage        :='参照(&R)...';

  TeeMsg_WizardSureToClose  :='TeeChart ウィザードを終了してもよろしいですか？';
  TeeMsg_FieldNotFound      :='フィールド %s が存在しません。';

  TeeMsg_DepthAxis          :='奥軸(右)';
  TeeMsg_PieOther           :='その他';
  TeeMsg_ShapeGallery1      :='abc';
  TeeMsg_ShapeGallery2      :='123';
  TeeMsg_ValuesX            :='X';
  TeeMsg_ValuesY            :='Y';
  TeeMsg_ValuesPie          :='円';
  TeeMsg_ValuesBar          :='棒';
  TeeMsg_ValuesAngle        :='角度';
  TeeMsg_ValuesGanttStart   :='開始';
  TeeMsg_ValuesGanttEnd     :='最後';
  TeeMsg_ValuesGanttNextTask:='次のﾀｽｸ';
  TeeMsg_ValuesBubbleRadius :='半径';
  TeeMsg_ValuesArrowEndX    :='EndX';
  TeeMsg_ValuesArrowEndY    :='EndY';
  TeeMsg_Legend             :='凡例';
  TeeMsg_Title              :='タイトル';
  TeeMsg_Foot               :='フッター';
  TeeMsg_Period             :='ピリオドの範囲';
  TeeMsg_PeriodRange        :='ピリオドの範囲';
  TeeMsg_CalcPeriod         :='全ての %s を計算:';
  TeeMsg_SmallDotsPen       :='小さな点';

  TeeMsg_InvalidTeeFile     :='*.'+TeeMsg_TeeExtension+' ファイルのチャートは無効です。';
  TeeMsg_WrongTeeFileFormat :='*.'+TeeMsg_TeeExtension+' ファイルの形式が間違っています。';
  TeeMsg_EmptyTeeFile       :='*.'+TeeMsg_TeeExtension+' ファイルが空です。';

  TeeMsg_ChartAxesCategoryName   := 'チャートの軸';
  TeeMsg_ChartAxesCategoryDesc   := 'チャートの軸のプロパティとイベント';
  TeeMsg_ChartWallsCategoryName  := 'チャートの壁';
  TeeMsg_ChartWallsCategoryDesc  := 'チャートの壁のプロパティとイベント';
  TeeMsg_ChartTitlesCategoryName := 'チャートのタイトル';
  TeeMsg_ChartTitlesCategoryDesc := 'チャートのタイトルのプロパティとイベント';
  TeeMsg_Chart3DCategoryName     := 'チャートの3D';
  TeeMsg_Chart3DCategoryDesc     := 'チャートの3Dのプロパティとイベント';

  TeeMsg_CustomAxesEditor       := 'カスタム';
  TeeMsg_Series                 := '系列';
  TeeMsg_SeriesList             := '系列...';

  TeeMsg_PageOfPages            := 'ページ %d / %d';
  TeeMsg_FileSize               := '%d バイト';

  TeeMsg_First  := '先頭';
  TeeMsg_Prior  := '前へ';
  TeeMsg_Next   := '次へ';
  TeeMsg_Last   := '末尾';
  TeeMsg_Insert := '挿入';
  TeeMsg_Delete := '削除';
  TeeMsg_Edit   := '編集';
  TeeMsg_Post   := '登録';
  TeeMsg_Cancel := 'キャンセル';

  TeeMsg_All    := '(全て)';
  TeeMsg_Index  := 'インデックス';
  TeeMsg_Text   := 'テキスト';

  TeeMsg_AsBMP        :='ビットマップ(&B)';
  TeeMsg_BMPFilter    :='ビットマップ (*.bmp)|*.bmp';
  TeeMsg_AsEMF        :='メタファイル(&M)';
  TeeMsg_EMFFilter    :='拡張メタファイル (*.emf)|*.emf|メタファイル (*.wmf)|*.wmf';
  TeeMsg_ExportPanelNotSet := 'パネルのプロパティがエクスポート形式に設定されていません。';

  TeeMsg_Normal    := '標準';
  TeeMsg_NoBorder  := '枠なし';
  TeeMsg_Dotted    := '点線';
  TeeMsg_Colors    := '色分け';
  TeeMsg_Filled    := '塗りつぶし';
  TeeMsg_Marks     := 'マーカ付';
  TeeMsg_Stairs    := '階段';
  TeeMsg_Points    := 'ポイント';
  TeeMsg_Height    := '3D高さ';
  TeeMsg_Hollow    := '中抜き';
  TeeMsg_Point2D   := '2Dポイント';
  TeeMsg_Triangle  := '三角形';
  TeeMsg_Star      := '星';
  TeeMsg_Circle    := '円';
  TeeMsg_DownTri   := '倒立三角形';
  TeeMsg_Cross     := '交差線';
  TeeMsg_Diamond   := '菱形';
  TeeMsg_NoLines   := '線なし';
  TeeMsg_Stack     := '積み重ね';
  TeeMsg_Stack100  := '百分率';
  TeeMsg_Pyramid   := '四角錐';
  TeeMsg_Ellipse   := '楕円';
  TeeMsg_InvPyramid:= '倒立四角錐';
  TeeMsg_Sides     := '併置';
  TeeMsg_SideAll   := '並列(系列毎)';
  TeeMsg_Patterns  := 'パターン';
  TeeMsg_Exploded  := '最大分割';
  TeeMsg_Shadow    := '影';
  TeeMsg_SemiPie   := '半円';
  TeeMsg_Rectangle := '矩形';
  TeeMsg_VertLine  := '垂直線';
  TeeMsg_HorizLine := '水平線';
  TeeMsg_Line      := '直線';
  TeeMsg_Cube      := '立方体';
  TeeMsg_DiagCross := '斜め交差線';

  TeeMsg_CanNotFindTempPath    := 'テンポラリフォルダが見つかりません';
  TeeMsg_CanNotCreateTempChart := 'テンポラリファイルが作成できません';
  TeeMsg_CanNotEmailChart      := 'チャートをメールで送信できません。 Mapi エラー: %d';

  TeeMsg_SeriesDelete := '系列の削除: ValueIndex %d が範囲外 (0 ～ %d).';

  TeeMsg_AskLanguage  :='言語(&L)...';
  TeeMsg_TextFile     := 'Textファイル';

  TeeMsg_Gradient := 'ｸﾞﾗﾃﾞｰｼｮﾝ';
  TeeMsg_WantToSave   :='%s を保存しますか？';
  TeeMsg_NativeFilter :='TeeChartファイル';

  TeeMsg_Property     :='プロパティ';
  TeeMsg_Value        :='値';
  TeeMsg_Yes          :='はい';
  TeeMsg_No           :='いいえ';
  TeeMsg_Image        :='(ｲﾒｰｼﾞ)';

  { TeeProCo }
  TeeMsg_GalleryPolar       :='極';
  TeeMsg_GalleryCandle      :='キャンドル';
  TeeMsg_GalleryVolume      :='ボリューム';
  TeeMsg_GallerySurface     :='サーフェス';
  TeeMsg_GalleryContour     :='等高線';
  TeeMsg_GalleryBezier      :='ベジェ';
  TeeMsg_GalleryPoint3D     :='3D 散布';
  TeeMsg_GalleryRadar       :='レーダー';
  TeeMsg_GalleryDonut       :='ドーナツ';
  TeeMsg_GalleryCursor      :='カーソル';
  TeeMsg_GalleryBar3D       :='3D バー';
  TeeMsg_GalleryBigCandle   :='ﾋﾞｯｸﾞｷｬﾝﾄﾞﾙ';
  TeeMsg_GalleryLinePoint   :='ﾗｲﾝﾎﾟｲﾝﾄ';
  TeeMsg_GalleryHistogram   :='ヒストグラム';
  TeeMsg_GalleryViolin      :='バイオリン';
  TeeMsg_GalleryHorizViolin :='横バイオリン';
  TeeMsg_GalleryBeeswarm    :='ビースウォーム';
  TeeMsg_GalleryHorizBeeswarm :='横ﾋﾞｰｽｳｫｰﾑ';
  TeeMsg_GalleryWaterFall   :='ｳｫｰﾀｰﾌｫｰﾙ';
  TeeMsg_GalleryWindRose    :='風向図';
  TeeMsg_GalleryClock       :='時計';
  TeeMsg_GalleryColorGrid   :='ｶﾗｰｸﾞﾘｯﾄﾞ';
  TeeMsg_GalleryBoxPlot     :='縦ﾎﾞｯｸｽﾌﾟﾛｯﾄ';
  TeeMsg_GalleryHorizBoxPlot:='横ﾎﾞｯｸｽﾌﾟﾛｯﾄ';
  TeeMsg_GalleryBarJoin     :='バー ジョイン';
  TeeMsg_GallerySmith       :='スミス';
  TeeMsg_GalleryPyramid     :='ピラミッド';
  TeeMsg_GalleryMap         :='マップ';

  TeeMsg_GalleryVolumePipe  :='ﾎﾞﾘｭｰﾑﾊﾟｲﾌﾟ';

  TeeMsg_PolyDegreeRange     :='多項式の次数は 1 から 20 の間にしてください。';
  TeeMsg_AnswerVectorIndex   :='AnswerVectorプロパティのインデックス値は 1 から %d の間にしてください。';
  TeeMsg_FittingError        :='補間を処理できません。';
  TeeMsg_PeriodRange         :='ピリオドは0以上に設定してください。';
  TeeMsg_ExpAverageWeight    :='指数平均の重みは0か1に設定してください。';
  TeeMsg_GalleryErrorBar     :='エラーバー';
  TeeMsg_GalleryError        :='エラー';
  TeeMsg_GalleryHighLow      :='High-Low';
  TeeMsg_FunctionMomentum    :='モメンタム';
  TeeMsg_FunctionMomentumDiv :='変化率';
  TeeMsg_FunctionExpAverage  :='指数平均';
  TeeMsg_FunctionMovingAverage:='移動平均';
  TeeMsg_FunctionExpMovAve   :='指数移動平均';
  TeeMsg_FunctionRSI         :='R.S.I.';
  TeeMsg_FunctionCurveFitting:='カーブフィッティング';
  TeeMsg_FunctionLagrange    :='ラグランジュ';
  TeeMsg_FunctionTrend       :='トレンド';
  TeeMsg_FunctionExpTrend    :='指数トレンド';
  TeeMsg_FunctionLogTrend    :='対数トレンド';
  TeeMsg_FunctionCumulative  :='累積';
  TeeMsg_FunctionStdDeviation:='標準偏差';
  TeeMsg_FunctionBollinger   :='ボリンジャー';
  TeeMsg_FunctionRMS         :='二乗平均平方根';
  TeeMsg_FunctionMACD        :='MACD';
  TeeMsg_FunctionStochastic  :='ストキャスティクス';
  TeeMsg_FunctionADX         :='ADX';

  TeeMsg_FunctionCount       :='COUNT';
  TeeMsg_LoadChart           :='TeeChartを開く...';
  TeeMsg_SaveChart           :='TeeChartを保存...';
  TeeMsg_TeeFiles            :='TeeChart Pro ファイル';

  TeeMsg_GallerySamples      :='その他';
  TeeMsg_GalleryStats        :='統計';
  TeeMsg_GalleryMath         :='数学';

  TeeMsg_CannotFindEditor    :='系列を編集するフォーム %s が見つかりません。';

  TeeMsg_CannotLoadChartFromURL:='エラーコード: %d URL: %s からチャートをダウンロードしています。';
  TeeMsg_CannotLoadSeriesDataFromURL:='エラーコード: %d URL: %s から系列のデータをダウンロードしています。';

  TeeMsg_Test                :='テスト...';

  TeeMsg_ValuesDate          :='日付';
  TeeMsg_ValuesOpen          :='始値';
  TeeMsg_ValuesHigh          :='高値';
  TeeMsg_ValuesLow           :='安値';
  TeeMsg_ValuesClose         :='終値';
  TeeMsg_ValuesOffset        :='ｵﾌｾｯﾄ';
  TeeMsg_ValuesStdError      :='標準ｴﾗｰ';

  TeeMsg_Grid3D              :='3Dグリッド';

  TeeMsg_LowBezierPoints     :='ベジェのポイント数は1より大きな値を設定してください。';

  { TeeCommander component... }

  TeeCommanMsg_Normal   := '標準';
  TeeCommanMsg_Edit     := '編集';
  TeeCommanMsg_Print    := '印刷';
  TeeCommanMsg_Copy     := 'コピー';
  TeeCommanMsg_Save     := '保存';
  TeeCommanMsg_3D       := '3D';

  TeeCommanMsg_Rotating := '回転: %d° 仰角: %d°';
  TeeCommanMsg_Rotate   := '回転';

  TeeCommanMsg_Moving   := '水平オフセット: %d 垂直オフセット: %d';
  TeeCommanMsg_Move     := '移動';

  TeeCommanMsg_Zooming  := 'ズーム: %d %%';
  TeeCommanMsg_Zoom     := 'ズーム';

  TeeCommanMsg_Depthing := '3D: %d %%';
  TeeCommanMsg_Depth    := '深さ';

  TeeCommanMsg_Chart    :='チャート';
  TeeCommanMsg_Panel    :='パネル';

  TeeCommanMsg_RotateLabel:='%s をドラッグすると回転';
  TeeCommanMsg_MoveLabel  :='%s をドラッグすると移動';
  TeeCommanMsg_ZoomLabel  :='%s をドラッグするとズーム';
  TeeCommanMsg_DepthLabel :='%s をドラッグすると3Dをリサイズ';

  TeeCommanMsg_NormalLabel:='ｽﾞｰﾑ(ﾏｳｽ左ﾎﾞﾀﾝﾄﾞﾗｯｸﾞ) ｽｸﾛｰﾙ(ﾏｳｽ右ﾎﾞﾀﾝﾄﾞﾗｯｸﾞ)';
  TeeCommanMsg_NormalPieLabel:='円の一つの区分をドラッグすると分割';

  TeeCommanMsg_PieExploding := '区分: %d 分割: %d %%';

  TeeMsg_TriSurfaceLess:='ポイントの数は4以上にしてください。';
  TeeMsg_TriSurfaceAllColinear:='同一直線上にあるデータポイントの全て';
  TeeMsg_TriSurfaceSimilar:='類似したポイントは実行できません。';
  TeeMsg_GalleryTriSurface:='ｻｰﾌｪｽ(三角)';

  TeeMsg_AllSeries := '全ての系列';
  TeeMsg_Edit      := '編集';

  TeeMsg_GalleryFinancial    :='金融';

  TeeMsg_CursorTool    := 'カーソル';
  TeeMsg_DragMarksTool := 'ドラッグマーカ';
  TeeMsg_AxisArrowTool := '軸矢印';
  TeeMsg_DrawLineTool  := 'ドローライン';
  TeeMsg_NearestTool   := '近傍点';
  TeeMsg_ColorBandTool := 'カラーバンド';
  TeeMsg_ColorLineTool := 'カラーライン';
  TeeMsg_RotateTool    := '回転';
  TeeMsg_ImageTool     := 'イメージ';
  TeeMsg_MarksTipTool  := 'マーカチップ';
  Teemsg_AnnotationTool:= 'アノテーション';

  TeeMsg_CantDeleteAncestor  := '親クラスは削除できません。';

  TeeMsg_Load            := '読込...';
  TeeMsg_NoSeriesSelected:= '系列が選択されていません。';

  { TeeChart Actions }
  TeeMsg_CategoryChartActions  := 'Chart';
  TeeMsg_CategorySeriesActions := 'Chart Series';

  TeeMsg_Action3D               := '3D(&3)';
  TeeMsg_Action3DHint           := '切り替え 2D / 3D';
  TeeMsg_ActionSeriesActive     := '有効(&A)';
  TeeMsg_ActionSeriesActiveHint := '表示 / 非表示 系列';
  TeeMsg_ActionEditHint         := 'チャートの編集';
  TeeMsg_ActionEdit             := '編集(&E)...';
  TeeMsg_ActionCopyHint         := 'クリップボードへコピー';
  TeeMsg_ActionCopy             := 'コピー(&C)';
  TeeMsg_ActionPrintHint        := 'チャートの印刷プレビュー';
  TeeMsg_ActionPrint            := '印刷(&P)...';
  TeeMsg_ActionAxesHint         := '表示 / 非表示 軸';
  TeeMsg_ActionAxes             := '軸(&A)';
  TeeMsg_ActionGridsHint        := '表示 / 非表示 グリッド';
  TeeMsg_ActionGrids            := 'グリッド(&G)';
  TeeMsg_ActionLegendHint       := '表示 / 非表示 凡例';
  TeeMsg_ActionLegend           := '凡例(&L)';
  TeeMsg_ActionSeriesEditHint   := '系列の編集';
  TeeMsg_ActionSeriesMarksHint  := '表示 / 非表示 系列のマーカ';
  TeeMsg_ActionSeriesMarks      := 'マーカ(&M)';
  TeeMsg_ActionSaveHint         := 'チャートの保存';
  TeeMsg_ActionSave             := '保存(&S)...';

  TeeMsg_CandleBar              := '線状';
  TeeMsg_CandleNoOpen           := '始値なし';
  TeeMsg_CandleNoClose          := '終値なし';
  TeeMsg_NoLines                := '線なし';
  TeeMsg_NoHigh                 := '高値なし';
  TeeMsg_NoLow                  := '安値なし';
  TeeMsg_ColorRange             := '色範囲';
  TeeMsg_WireFrame              := 'ワイヤー';
  TeeMsg_DotFrame               := '点';
  TeeMsg_Positions              := 'レベル位置';
  TeeMsg_NoGrid                 := 'ｸﾞﾘｯﾄﾞなし';
  TeeMsg_NoPoint                := 'ﾎﾟｲﾝﾄなし';
  TeeMsg_NoLine                 := '線なし';
  TeeMsg_Labels                 := 'ラベル付';
  TeeMsg_NoCircle               := '外円なし';
  TeeMsg_Lines                  := '中線付';
  TeeMsg_Border                 := '枠付';

  TeeMsg_SmithResistance      := '抵抗';
  TeeMsg_SmithReactance       := 'ﾘｱｸﾀﾝｽ';

  TeeMsg_Column  := '列';

  TeeMsg_Separator            :='ｾﾊﾟﾚｰﾀ';
  TeeMsg_FunnelSegment        :='ｾｸﾞﾒﾝﾄ ';
  TeeMsg_FunnelSeries         :='ファネル';
  TeeMsg_FunnelPercent        :='0.00 %';
  TeeMsg_FunnelExceed         :='ｸｫｰﾀ以上';
  TeeMsg_FunnelWithin         :=' ｸｫｰﾀ以内';
  TeeMsg_FunnelBelow          :=' ｸｫｰﾀ以下';
  TeeMsg_CalendarSeries       :='カレンダー';
  TeeMsg_DeltaPointSeries     :='ﾃﾞﾙﾀﾎﾟｲﾝﾄ';
  TeeMsg_ImagePointSeries     :='ｲﾒｰｼﾞﾎﾟｲﾝﾄ';
  TeeMsg_ImageBarSeries       :='イメージバー';
  TeeMsg_SeriesTextFieldZero  :='SeriesText: Field の数は0より大きな値を設定してください。';

  TeeMsg_AsJPEG        :='JPEG(&J)';
  TeeMsg_JPEGFilter    :='JPEGファイル (*.jpg)|*.jpg';
  TeeMsg_AsGIF         :='GIF(&G)';
  TeeMsg_GIFFilter     :='GIFファイル (*.gif)|*.gif';
  TeeMsg_AsPNG         :='PNG(&P)';
  TeeMsg_PNGFilter     :='PNGファイル (*.png)|*.png';
  TeeMsg_AsPCX         :='PCX(&X)';
  TeeMsg_PCXFilter     :='PCXファイル (*.pcx)|*.pcx';
  TeeMsg_AsVML         :='VML(HTM)(&V)';
  TeeMsg_VMLFilter     :='VMLファイル (*.htm)|*.htm';

  TeeMsg_Origin               := '原点';
  TeeMsg_Transparency         := '透明';
  TeeMsg_Box                  := '箱';
  TeeMsg_ExtrOut              := '極値';
  TeeMsg_MildOut              := '外れ値';
  TeeMsg_PageNumber           := 'ページ数';

  TeeMsg_DragPoint            := 'ドラッグポイント';
  TeeMsg_OpportunityValues    := 'ｵﾌﾟﾁｭﾆﾃｨ値';
  TeeMsg_QuoteValues          := 'ｸｫｰﾄ値';

  {$IFDEF TEEOCX}
  TeeMsg_ActiveXVersion      := 'ActiveX リリース ' + AXVer;
  TeeMsg_ActiveXCannotImport := '%sからTeeChartをインポートできません。';
  TeeMsg_ActiveXVerbPrint    := 'プレビュー';
  TeeMsg_ActiveXVerbExport   := 'エクスポート';
  TeeMsg_ActiveXVerbImport   := 'インポート';
  TeeMsg_ActiveXVerbHelp     := 'ヘルプ';
  TeeMsg_ActiveXVerbAbout    := 'バージョン情報';
  TeeMsg_ActiveXError        := 'TeeChart: エラーコード: %d ダウンロード: %s';
  TeeMsg_DatasourceError     := 'TeeChartのデータソースは系列またはレコードセットではありません。';
  TeeMsg_SeriesTextSrcError  := '無効な系列型';
  TeeMsg_AxisTextSrcError    := '無効な軸型';
  TeeMsg_DelSeriesDatasource := '%sを削除してよろしいですか？';
  TeeMsg_OCXNoPrinter        := 'プリンタがインストールされていません。';
  TeeMsg_ActiveXPictureNotValid:='ピクチャが無効です。';
  {$ENDIF}

  TeeMsg_FunctionCustom   :='y = f(x)';
  TeeMsg_AsPDF            :='PDF(&P)';
  TeeMsg_PDFFilter        :='PDFファイル (*.pdf)|*.pdf';
  TeeMsg_AsPS             :='PostScript';
  TeeMsg_PSFilter         :='PostScriptファイル (*.eps)|*.eps';
  TeeMsg_GalleryHorizArea :='横面';
  TeeMsg_SelfStack        :='単独積み重ね';
  TeeMsg_DarkPen          :='枠を暗く';
  TeeMsg_SelectFolder     :='フォルダを選択してください';
  TeeMsg_BDEAlias         :='エリアス(&A):';
  TeeMsg_ADOConnection    :='接続(&C):';

  { TeeProCo }
  TeeMsg_FunctionSmooth       :='平滑化';
  TeeMsg_FunctionCross        :='クロスポイント';
  TeeMsg_GridTranspose        :='3Dグリッド置換';
  TeeMsg_FunctionCompress     :='ｺﾝﾌﾟﾚｯｼｮﾝ';
  TeeMsg_ExtraLegendTool      :='拡張凡例';
  TeeMsg_FunctionCLV          :='CLV';
  TeeMsg_FunctionOBV          :='OBV';
  TeeMsg_FunctionCCI          :='CCI';
  TeeMsg_FunctionPVO          :='PVO';
  TeeMsg_SeriesAnimTool       :='系列アニメーション';
  TeeMsg_GalleryPointFigure   :='ﾎﾟｲﾝﾄ&ﾌｨｷﾞｭｱ';
  TeeMsg_Up                   :='ｱｯﾌﾟ';
  TeeMsg_Down                 :='ﾀﾞｳﾝ';
  TeeMsg_GanttTool            :='ガントドラッグ';
  TeeMsg_XMLFile              :='XMLファイル';
  TeeMsg_GridBandTool         :='グリッドバンド';
  TeeMsg_FunctionPerf         :='パフォーマンス';
  TeeMsg_GalleryGauge         :='ゲージ';
  TeeMsg_GalleryGauges        :='ゲージ';
  TeeMsg_ValuesVectorEndZ     :='EndZ';
  TeeMsg_GalleryVector3D      :='3D ベクタ';
  TeeMsg_Gallery3D            :='3D';
  TeeMsg_GalleryTower         :='タワー';
  TeeMsg_SingleColor          :='単一色';
  TeeMsg_Cover                :='カバー';
  TeeMsg_Cone                 :='円錐';
  TeeMsg_PieTool              :='円スライス';

  TeeMsg_TextFilter1  :='ｽﾍﾟｰｽをﾃﾞﾘﾐﾀとしたﾃｷｽﾄﾌｧｲﾙ (*.txt)|*.txt';
  TeeMsg_TextFilter2  :='ﾀﾌﾞをﾃﾞﾘﾐﾀとしたﾃｷｽﾄﾌｧｲﾙ (*.txt)|*.txt';
  TeeMsg_TextFilter3  :='ｶﾝﾏをﾃﾞﾘﾐﾀとしたﾃｷｽﾄﾌｧｲﾙ (*.csv)|*.csv';
  TeeMsg_TextFilter4  :='ｺﾛﾝをﾃﾞﾘﾐﾀとしたﾃｷｽﾄﾌｧｲﾙ (*.txt)|*.txt';
  TeeMsg_TextFilter5  :='ｶｽﾀﾑをﾃﾞﾘﾐﾀとしたﾃｷｽﾄﾌｧｲﾙ (*.txt)|*.txt';
  TeeMsg_XMLFilter    :='XMLファイル (*.xml)|*.xml';
  TeeMsg_HTMLFilter   :='HTMLファイル (*.htm)|*.htm';
  TeeMsg_ExcelFilter  :='Microsoft Excelファイル (*.xls)|*.xls';

  TeeMsg_Apply            :='適用(&A)';
  TeeMsg_AddNewGroup      :='新しいｸﾞﾙｰﾌﾟの追加';
  TeeMsg_ChangeGroupName  :='グループ名の変更';
  TeeMsg_GroupName        :='グループ名:';
  TeeMsg_FunctionMedian   :='メディアン';
  TeeMsg_FunctionMode     :='モード';
  TeeMsg_Options          :='オプション(&O)...';
  TeeMsg_DepthTopAxis     :='奥軸(上)';

  TeeMsg_View2D           :='2D';
  TeeMsg_Outline          :='ｱｳﾄﾗｲﾝ';

  TeeMsg_ViewOrthoRight   :='直交 右';
  TeeMsg_ViewOrthoLeft    :='直交 左';
  TeeMsg_View3DFront      :='3D 前';
  TeeMsg_View3DRight      :='3D 右';
  TeeMsg_View3DLeft       :='3D 左';
  TeeMsg_AsSVG            :='SVG(&S)';
  TeeMsg_SVGFilter        :='SVGファイル (*.svg)|*.svg';

  TeeMsg_SubTitle := 'サブタイトル';
  TeeMsg_SubFoot  := 'サブフッター';

  TeeMsg_FunctionSubset   :='部分集合';
  TeeMsg_Hexagon          :='六角形';

  TeeMsg_AntiAlias        :='アンチエイリアス';
  TeeMsg_Percent          :='百分率';
  TeeMsg_Smooth           :='滑らか';
  TeeMsg_Blur             :='ぼかし';
  TeeMsg_Width            :='幅';
  TeeMsg_Resize           :='リサイズ';
  TeeMsg_Left             :='左';
  TeeMsg_Top              :='上';
  TeeMsg_Crop             :='切り取り';
  TeeMsg_Invert           :='色の反転';
  TeeMsg_GrayScale        :='グレースケール';
  TeeMsg_Mosaic           :='モザイク';
  TeeMsg_Flip             :='上下反転';
  TeeMsg_Reverse          :='左右反転';
  TeeMsg_Brightness       :='輝度';
  TeeMsg_Color            :='色';
  TeeMsg_HueLumSat        :='色相,輝度,彩度';
  TeeMsg_Sharpen          :='強調';
  TeeMsg_GammaCorrection  :='ガンマ コレクション';
  TeeMsg_Emboss           :='エンボス';
  TeeMsg_Contrast         :='コントラスト';
  TeeMsg_Rotate           :='回転';
  TeeMsg_Back             :='背景色';
  TeeMsg_Autosize         :='自動サイズ';
  TeeMsg_Mirror           :='鏡';
  TeeMsg_Columns          :='列';
  TeeMsg_Rows             :='行';
  TeeMsg_Tile             :='タイル';
  TeeMsg_Bevel            :='ベベル';
  TeeMsg_Zoom             :='ズーム';
  TeeMsg_ThemeDefault     :='デフォルト';
  TeeMsg_ThemeTeeChart    :='TeeChart';
  TeeMsg_ThemeExcel       :='Excel';
  TeeMsg_ThemeVictorian   :='ビクトリア';
  TeeMsg_ThemePastels     :='パステル';
  TeeMsg_ThemeSolid       :='ソリッド';
  TeeMsg_ThemeClassic     :='クラシック';
  TeeMsg_ThemeWeb         :='Web';
  TeeMsg_ThemeModern      :='モダン';
  TeeMsg_ThemeRainbow     :='虹';
  TeeMsg_ThemeWinXP       :='Win. XP';
  TeeMsg_ThemeMacOS       :='Mac OS';
  TeeMsg_ThemeWinVista    :='Win. Vista';
  TeeMsg_ThemeGrayScale   :='グレースケール';
  TeeMsg_ThemeOpera       :='オペラ';
  TeeMsg_ThemeWarm        :='ウォーム';
  TeeMsg_ThemeCool        :='クール';

  TeeMsg_MenuFilters      :='フィルタ(&F)...';
  TeeMsg_CrossTab         :='クロスタブ';
  TeeMsg_DBSumEditCaption :='サマリーのプロパティ';

  TeeMsg_AsFlex               :='Flex (Flash)';
  TeeMsg_FlexFilter           :='Flex Flash ファイル (*.mxml)|*.mxml';
  TeeMsg_AsXAML               :='XAML (WPF)';
  TeeMsg_XAMLFilter           :='XAMLファイル (*.xaml)|*.xaml';
  TeeMsg_SelectTmpFolder      :='テンポラリフォルダを選択してください';
  TeeMsg_PathAdobeFlexCompiler:='Adobe Flex mxmlc.exe コンパイラのフォルダを選択してください';
  TeePolarDegreeSymbol        :='°';
  TeeMsg_NewChart             :='新しいチャート';
  TeeMsg_RenameChart          :='チャート名の変更';
  TeeMsg_ChartName            :='チャートの名称:';
  TeeMsg_SelectTextFile       :='テキストファイルを選択してください';
  TeeMsg_SaveTextFile         :='テキストファイルの保存';
  TeeMsg_RecordVideo          :='ビデオ録画 !(&R)';

  TeeMsg_EquiVolumeVolValues  :='ﾎﾞﾘｭｰﾑ';
  TeeMsg_JScriptNonSupportMsg :='選択されている系列は、Javascriptに'+NewLine+'まだ実装されていません。';
  TeeMsg_AsJScript            :='HTML5 JScript(&J)';
  TeeMsg_JScriptFilter        :='HTML5 ファイル (*.html)|*.html|JavaScript ファイル (*.js)|*.js';
  TeeMsg_Metro                :='ﾒﾄﾛ';
  TeeMsg_HTML5Canvas          :='HTML5 Canvas(&5)';
  TeeMsg_HTML5CanvasFilter    :='HTML5 ファイル (*.htm)|*.htm';
  TeeMsg_iOSPalette           :='iOS';

  { TeeProCo }
  TeeMsg_Stop                 :='停止';
  TeeMsg_Execute              :='実行!';
  TeeMsg_Themes               :='テーマ';
  TeeMsg_LightTool            :='2D 照明';
  TeeMsg_Current              :='カレント';
  TeeMsg_FunctionCorrelation  :='相関';
  TeeMsg_FunctionVariance     :='分散';
  TeeMsg_GalleryBubble3D      :='3D 泡';
  TeeMsg_GalleryHorizHistogram:='横ヒストグラム';
  TeeMsg_FunctionPerimeter    :='境界';
  TeeMsg_SurfaceNearestTool   :='サーフェス近傍';
  TeeMsg_AxisScrollTool       :='軸スクロール';
  TeeMsg_RectangleTool        :='矩形';
  TeeMsg_GalleryPolarBar      :='極棒';
  TeeMsg_AsWapBitmap          :='ﾜｲﾔﾚｽ ﾋﾞｯﾄﾏｯﾌﾟ';
  TeeMsg_WapBMPFilter         :='ﾜｲﾔﾚｽ ﾋﾞｯﾄﾏｯﾌﾟ (*.wbmp)|*.wbmp';
  TeeMsg_ClipSeries           :='クリップ系列';
  TeeMsg_SeriesBandTool       :='系列バンド';

  TeeMsg_ThemeFacts           :='ファクト';
  TeeMsg_FunctionDownSampling :='ﾀﾞｳﾝｻﾝﾌﾟﾘﾝｸﾞ';

  TeeMsg_SelectorTool         :='セレクタ';
  TeeMsg_LegendScrollBar      :='凡例スクロールバー';

  TeeMsg_DataTableTool        :='データテーブル';

  TeeMsg_IsoSurfaceSeries     :='Iso サーフェス';
  TeeMsg_UpToValue            :='この値まで';	//'Up to Value'
  TeeMsg_NoCompression        :='非圧縮'; // TeeVideo tool

  TeeMsg_GalleryDarvas        :='ダーバス';
  TeeMsg_VideoTool            :='ビデオクリエイター';
  TeeMsg_VideoToolDesc        :='チャートイメージをAVIビデオとして作成します';
  TeeMsg_VideoPlayerTool      :='ビデオプレイヤー';
  TeeMsg_VideoPlayerToolDesc  :='チャート領域の内側にビデオを再生します';

  TeeMsg_CursorToolDesc       :='系列上にドラッグ可能なカーソル線を描画します。';
  TeeMsg_DragMarksDesc        :='マウスをドラッグすることにより系列マーカを移動できます。';
  TeeMsg_DragPointDesc        :='マウスをドラッグすることにより系列ポイントを移動できます。';
  TeeMsg_DrawLineDesc         :='マウスのドラッグによりカスタムな線の描画が有効になります。';
  TeeMsg_ExtraLegendDesc      :='チャート内の任意の位置にカスタムな凡例を描画します。';
  TeeMsg_GanttToolDesc        :='ガントバーのドラッグやリサイズが有効になります。';
  TeeMsg_MarksTipDesc         :='系列ポイント上にマウスカーソルを移動あるいはクリックすると「チップ」あるいは「ヒント」を表示します。';
  TeeMsg_NearestToolDesc      :='マウスカーソルに最も近い系列ポイントにマーカを描画します。';
  TeeMsg_PieToolDesc          :='マウスを移動あるいはクリックすると円スライスをフォーカスあるいは分離します。';
  TeeMsg_SeriesAnimationDesc  :='系列ポイントが原点から値まで伸びて行く動画を実行します。';
  TeeMsg_AxisArrowDesc        :='軸をスクロールするために軸の最初と最後の位置にクリック可能な矢印を表示します。';
  TeeMsg_ColorBandDesc        :='指定した軸や位置に色付き矩形（バンド）を描画します。';
  TeeMsg_ColorLineDesc        :='指定した軸の位置にドラッグ可能な線を描画します。';
  TeeMsg_GridBandDesc         :='指定した軸に2本の交互の色付き矩形（バンド）を描画します。';
  TeeMsg_GridTransposeDesc    :='系列を90度回転させるためにXとZの座標を交換します。';
  TeeMsg_AnnotationDesc       :='チャート内の任意の位置にカスタムなテキストを描画します。';
  TeeMsg_RectangleToolDesc    :='リサイズ可能な矩形内の任意の位置にカスタムなテキストを描画します。';
  TeeMsg_RotateDesc           :='マウスドラッグによりチャートの回転を有効にします。';

//  TeeMsg_SeriesHotspotDesc    :='Displays "tips" or "hints" or provides drilldown capacity when the end-user moves or clicks the mouse over a series point.';
//  TeeMsg_ZoomToolDesc         :='Provides clientside Chart zoom functionality for WebCharts on a WebForm';

  TeeMsg_ImageToolDesc        :='指定した系列軸の範囲にイメージを描画します。軸がズームあるいはスクロールされた場合、イメージも新しい範囲に従って描画されます。';
  TeeMsg_LightToolDesc        :='チャートキャンバス上に2Dの「照明」効果を描画します。';
  TeeMsg_SurfaceNearestDesc   :='サーフェス系列上でマウスを移動した場合、マウスカーソルに最も近いサーフェスセルにマーカを表示します。';
  TeeMsg_AxisScrollDesc       :='マウスのドラッグにより軸のスクロールが有効になります。';
  TeeMsg_LegendScrollBarDesc  :='凡例のスクロールが有効になります。';
  TeeMsg_ClipSeriesDesc       :='系列を関連付けている軸の範囲内に描画します。';
  TeeMsg_SelectorDesc         :='チャートアイテムやアノテーションの選択やドラッグを有効にします。';
  TeeMsg_StatsToolDesc        :='系列データに関する統計情報を表示します。';
  TeeMsg_PageNumberDesc       :='チャートに現在のチャートページ番号や合計ページ数を表示します。';

  TeeMsg_TransposeSeries      :='系列置換';
  TeeMsg_TransposeSeriesDesc  :='系列の行と列を入れ替えます。';
  TeeMsg_GridTranspDesc       :='3Dグリッド系列において、Z値をX値に置換します。';
  TeeMsg_LegendScrollDesc     :='凡例にスクロールバーを描画します。';
  TeeMsg_DataTableDesc        :='系列のデータ値でグリッドを描画します。';
  TeeMsg_SeriesBandDesc       :='2つの系列間の領域を塗りつぶします。';

  TeeMsg_ThemeRandom          :='ランダム';
  TeeMsg_Play                 :='再生(&P)';
  TeeMsg_GalleryHighLowLine   :='HighLow ライン';
  TeeMsg_Mirrored             :='鏡';
  TeeMsg_PolarGridSeries      :='極グリッド';

  TeeMsg_FullScreen           :='全画面';
  TeeMsg_FullScreenDesc       :='チャートを最大化して全画面に表示します';

  TeeMsg_MagnifyTool          :='虫眼鏡';
  TeeMsg_MagnifyToolDesc      :='チャートの一部を拡大します';

  TeeMsg_Fader                :='フェーダ';
  TeeMsg_FaderDesc            :='チャートのアニメーションを次第にはっきりさせます。';

  TeeMsg_SubChartTool         :='サブチャート';
  TeeMsg_SubChartDesc         :='チャート内に複数のチャートを描画します。';

  //上で設定されているため
  //TeeMsg_AntiAlias            :='Anti-Alias';
  TeeMsg_AntiAliasDesc        :='ジグザグを除去して対角線や曲線の表示を滑らかにします。';

  TeeMsg_SeriesRegion         :='系列領域';
  TeeMsg_SeriesRegionDesc     :='固定した値と系列ポイント間の領域を塗りつぶします。';

  TeeMsg_Text3D               :='テキスト 3D';
  TeeMsg_Text3DDesc           :='3Dフォントと3D回転でテキストを描画します。';

  TeeMsg_BannerTool           :='バナー';
  TeeMsg_BannerToolDesc       :='テキストのスクロールと点滅';

  TeeMsg_MenuNew              :='新規(&N)';
  TeeMsg_MenuDelete           :='削除(&D)';
  TeeMsg_MenuRename           :='リネーム(&R)...';
  TeeMsg_MenuEdit             :='編集(&E)...';
  TeeMsg_MenuViewToolbar      :='ツールバーの表示(&V)';
  TeeMsg_RenamePage           :='チャートページのリネーム';
  TeeMsg_NewName              :='新しい名称:';

  TeeMsg_FrameTool            :='フレーム';
  TeeMsg_FrameToolDesc        :='チャートパネルの周りに装飾的な枠を描画します。';

  TeeMsg_HistogramFunction    :='ヒストグラム';

  TeeMsg_ExcelEmptyFile       :='Excel ファイルが空です';
  TeeMsg_ExcelFile            :='Excel';
  TeeMsg_ExcelSheetEmpty      :='Excel のワークシートを指定しなければなりません。';
  TeeMsg_ExcelRangeMissing    :='範囲を指定してなければなりません（例：A1からA10）。';
  //上で設定されているため
  //TeeMsg_DBSumEditCaption     :='Summary properties';
  TeeMsg_LegendPalette        :='凡例パレット';
  TeeMsg_LegendPaletteDesc    :='3D系列のパレット色で作成した凡例を表示します。';
  TeeMsg_Statistics           :='系列統計';
  TeeMsg_TeeScrollBar         :='スクロールバー';

  TeeMsg_GalleryOrgSeries     :='組織図';

  TeeMsg_GalleryWorld         :='世界';
  TeeMsg_GalleryAfrica        :='アフリカ';
  TeeMsg_GalleryAsia          :='アジア';
  TeeMsg_GalleryAustralia     :='オーストラリア';
  TeeMsg_GalleryCentralAmerica:='中央アメリカ';
  TeeMsg_GalleryEurope        :='ヨーロッパ';
  TeeMsg_GalleryEurope15      :='ヨーロッパ 15';
  TeeMsg_GalleryEurope28      :='ヨーロッパ 28';
  TeeMsg_GallerySpain         :='スペイン';
  TeeMsg_GalleryMiddleEast    :='中東';
  TeeMsg_GalleryNorthAmerica  :='北アメリカ';
  TeeMsg_GallerySouthAmerica  :='南アメリカ';
  TeeMsg_GalleryUSA           :='アメリカ';
  TeeMsg_GalleryUSAHawaiiAlaska:='ｱﾒﾘｶ ﾊﾜｲ ｱﾗｽｶ';
  TeeMsg_GalleryMaps          :='マップ';
  TeeMsg_GalleryTagCloud      :='タグクラウド';
  TeeMsg_GalleryRenko         :='練行足';
  TeeMsg_GalleryKagi          :='かぎ足';

  TeeMsg_NumericGauge         :='数値ゲージ';
  TeeMsg_CircularGauge        :='円形ゲージ';
  TeeMsg_LEDGauge             :='LED';
  TeeMsg_LinearGauge          :='横線形ゲージ';

  TeeMsg_LinkTool             :='リンク';
  TeeMsg_LinkToolDesc         :='URLアドレスへナビゲートするためにクリック可能なテキストを表示します。';

  TeeMsg_Fibonacci            :='フィボナッチ';
  TeeMsg_FibonacciDesc        :='金融データ上にフィボナッチの弧や扇を描画します。';

  TeeMsg_LinearGaugeVertical  :='縦線形ゲージ';
  TeeMsg_AVIFile              :='AVI ファイル';
  TeeMsg_SelectAVIFile        :='ビデオを保存するAVIファイル選択してください';
  TeeMsg_MPEGFile             :='MPEG ビデオファイル';

  TeeMsg_ToolArrow            :='矢印';
  TeeMsg_ToolArrowDesc        :='指定した角度、サイズ、位置に矢印を描画します。';
  TeeMsg_FunctionPercentage   :='増減率';
  TeeMsg_FunctionSlope        :='スロープ';
  TeeMsg_GalleryRose          :='ローズ';
  TeeMsg_KnobGauge            :='ノブゲージ';
  TeeMsg_FunctionMoneyFlow    :='マネーフロー';
  TeeMsg_FunctionSkewness     :='歪度';
  TeeMsg_FunctionKurtosis     :='尖度';
  TeeMsg_FunctionATR          :='ATR';
  TeeMsg_FunctionRVI          :='RVI';
  TeeMsg_FunctionAO           :='オーサム・オシレータ';
  TeeMsg_FunctionAC           :='AC';
  TeeMsg_FunctionSMMA         :='平滑移動平均';
  TeeMsg_FunctionAlligator    :='アリゲーター';
  TeeMsg_FunctionGator        :='ゲーター・オシレータ';
  TeeMsg_CustomLegendTool     :='カスタム凡例';
  TeeMsg_CustomLegendToolDesc :='カスタム凡例用にグリッドをカスタマイズできます。';
  TeeMsg_GalleryTreeMapSeries :='ツリーマップ';
  TeeMsg_ChangeToolName       :='ツール名の変更';
  TeeMsg_NewToolName          :='新しいツール名は？';
  TeeMsg_Change               :='変更(&C)...';
  TeeMsg_GalleryTernary       :='三角';
  TeeMsg_ValuesWeighting      :='重み付け';
  TeeMsg_DPI                  :='DPI';
  TeeMsg_DPIIdentifier        :='画像のDPIの設定に失敗しました: 無効な識別子';
  TeeMsg_ThemeBlack           :='BlackIsBack';
  TeeMsg_ThemeSpeed           :='Speed';
  TeeMsg_TernaryMarkRadius    :='半径';
  TeeMsg_TernaryMarkWeight    :='重み';
  TeeMsg_ChangeAnimationName  :='アニメーション名の変更';
  TeeMsg_NewAnimationName     :='新しいアニメーション名は？';
  TeeMsg_StraightAll          :='全て'; //a seques
  TeeMsg_ExpandAnimation      :='拡大';
  TeeMsg_ExpandAnimationDesc  :='指定したサイズによりチャートオブジェクトを拡大します。';
  TeeMsg_RGB                  :='RGB: %s, %s, %s';
  TeeMsg_HLS                  :='HLS: %s, %s, %s';
  TeeMsg_Search               :='検索';

  //v2011.04
  TeeMsg_LegendTitle          :='凡例タイトル';
  TeeMsg_GalleryPointError    :='エラーポイント';
  TeeMsg_GalleryPoint3DError  :='3D エラーポイント';
  TeeMsg_AxisBreaksTool       :='軸細分';
  TeeMsg_AxisBreaksToolDesc   :='軸を切り分けます。';

  TeeMsg_Horizontal           :='水平';
  TeeMsg_Vertical             :='垂直';

  // v2012
  TeeMsg_ScrollPagerTool     :='スクロールページャ';
  TeeMsg_ScrollPagerDesc    :='スクロール可能な大きなデータセットの概観を示すサブチャートを作成します。';

  TeeMsg_EquiVolumeSeries     :='エクイボリューム';
  TeeMsg_EquiVolPoint         :='ボリューム';


  TeeMsg_ClusteringTool :='クラスタリング';
  TeeMsg_ClusteringDesc :='データにクラスタリングを行います。';
  TeeMsg_ServerError    :='サーバー エラー';
  TeeMsg_ServerCaption  :='ありがとうございました。';
  TeeMsg_ExceptionSend  :='送る(&S)';

  TeeMsg_ChartImageDesc :='軸やイメージをスクロールするためにチャートをドラッグしてください。';

  TeeMsg_RepaintMonitor       :='再描画モニタ';
  TeeMsg_RepaintMonitorDesc   :='１秒当たりのフレーム内の現在の再描画速度と描画されたフレーム総数を表示します。';

  // v2014
  TeeMsg_GalleryEurAsia       :='ユーラシア';
  TeeMsg_Flat                 :='フラット';
  TeeMsg_GalleryPolarContour  :='極（等高線）';

  TeeMsg_GalleryUK            :='イギリス';
  TeeMsg_GalleryGermany       :='ドイツ';

  TeeMsg_JSONFilter    :='JSON ファイル (*.json)|*.json';
  TeeMsg_ODSFilter     :='OpenDocument Spreadsheet ファイル (*.ods)|*.ods';
  TeeMsg_Item          :='ｱｲﾃﾑ';
  TeeMsg_AndroidPalette:='アンドロイド';
  TeeMsg_Concentric    :='同心';
  TeeMsg_Animate       :='&ｱﾆﾒｰｼｮﾝ !';
  TeeMsg_Animation     :='アニメーション';
  TeeMsg_RandomPoints  :='ﾗﾝﾀﾞﾑﾎﾟｲﾝﾄ';
  TeeMsg_FunctionPareto:='パレート';
  TeeMsg_FunctionCentroid:='重心';
  TeeMsg_Data          :='データ';

  TeeMsg_LineAnimation :='プログレッシブライン';

  TeeMsg_GalleryUSACounties:='アメリカ合衆国の群';
  TeeMsg_GalleryUSAAlaskaCounties:='アラスカ州の群';
  TeeMsg_GalleryJapan:='日本';
  TeeMsg_GalleryChina:='中国';
  TeeMsg_GalleryChinaProvinces:='中国の州';
  TeeMsg_GalleryFrance:='フランス';
  TeeMsg_Light:='ライト';
  TeeMsg_GalleryBubbleCloud:='泡クラウド';
  TeeMsg_SeriesTransition :='系列トランジション';
  TeeMsg_GalleryDoubleBar:='2つの横棒';

  TeeMsg_ColorReplacer := '色置換';
  TeeMsg_Equalize := 'イコライズ';
  TeeMsg_Sobel := 'ソーベル';
  TeeMsg_Sepia := 'セピア';
  TeeMsg_AxisScrollBarTool    :='軸スクロールバー';
  TeeMsg_AxisScrollBarDesc    :='軸をスクロールします。';

  TeeMsg_LookoutPalette:='Lookout';
  TeeMsg_SeawashPalette :='Seawash';
  TeeMsg_Lookout:='Lookout';
  TeeMsg_Andros:='Andros';
  TeeMsg_Import:='インポート';

  TeeMsg_TemplateStackedBars := '積み重ねた縦棒';
  TeeMsg_TemplateLineandPoint := 'リボンと散布図';
  TeeMsg_TemplateConcentricDonuts := '同心のドーナツ';
  TeeMsg_TemplateFinancialStocks := '金融株';
  TeeMsg_TemplateXYZData := 'XYZ データ';

  TeeMsg_GalleryBoolean       :='Boolean';
  TeeMsg_GalleryBinary        :='Binary'; 
  TeeMsg_GalleryDigital       :='Digital';

  TeeMsg_GalleryAustraliaStates :='オーストラリアの州';
  TeeMsg_GalleryAustraliaCounties :='オーストラリアの郡';

  TeeMsg_ActivityPalette      :='アクティビティ';
  TeeMsg_GalleryActivityGauge  :='アクティビティ ゲージ';
  TeeMsg_GalleryEqualizerSeries :='イコライザ系列';

  TeeMsg_ActivityGauge    :='アクティビティ'+NewLine+'ゲージ';
  TeeMsg_EqualizerSeries  :='イコライザ系列';
end;

Procedure TeeCreateJapanese;
begin
  if not Assigned(TeeJapaneseLanguage) then
  begin
    TeeJapaneseLanguage:=TLanguageStrings.Create;
    TeeJapaneseLanguage.Text:=
'GRADIENT EDITOR=ｸﾞﾗﾃﾞｰｼｮﾝ ｴﾃﾞｨﾀ'+NewLine+
'GRADIENT=ｸﾞﾗﾃﾞｰｼｮﾝ'+NewLine+
'DIRECTION=方向'+NewLine+
'VISIBLE=表示'+NewLine+
'TOP BOTTOM=下から上へ'+NewLine+
'BOTTOM TOP=上から下へ'+NewLine+
'LEFT RIGHT=右から左へ'+NewLine+
'RIGHT LEFT=左から右へ'+NewLine+
'FROM CENTER=中央から'+NewLine+
'FROM TOP LEFT=左上隅から'+NewLine+
'FROM BOTTOM LEFT=左下隅から'+NewLine+
'OK=OK'+NewLine+
'CANCEL=キャンセル'+NewLine+
'COLORS=色'+NewLine+
'START=開始'+NewLine+
'MIDDLE=中央'+NewLine+
'END=終了'+NewLine+
'SWAP=入替'+NewLine+
'NO MIDDLE=中央不可'+NewLine+
'TEEFONT EDITOR=TeeFont ｴﾃﾞｨﾀ'+NewLine+
'INTER-CHAR SPACING=文字の間隔'+NewLine+
'FONT=フォント'+NewLine+
'SHADOW=影'+NewLine+
'HORIZ. SIZE=水平ｻｲｽﾞ'+NewLine+
'VERT. SIZE=垂直ｻｲｽﾞ'+NewLine+
'COLOR=色'+NewLine+
'OUTLINE=ｱｳﾄﾗｲﾝ'+NewLine+
'FORMAT=形式'+NewLine+
'BEVEL=ﾍﾞﾍﾞﾙ'+NewLine+
'SIZE=ｻｲｽﾞ'+NewLine+
//'FRAME=枠'+NewLine+
'FRAME=ﾌﾚｰﾑ'+NewLine+
'PATTERN=ﾊﾟﾀｰﾝ'+NewLine+
'ROUND FRAME=枠の角を丸くする'+NewLine+
'TRANSPARENT=透明'+NewLine+
'NONE=なし'+NewLine+
'LOWERED=凹'+NewLine+
'RAISED=凸'+NewLine+
'COLOR=色'+NewLine+
'LEFT TOP=左上'+NewLine+
'LEFT BOTTOM=左下'+NewLine+
'RIGHT TOP=右上'+NewLine+
'RIGHT BOTTOM=右下'+NewLine+
'MULTIPLE AREAS=複合'+NewLine+
'STACKED=積み重ね'+NewLine+
'STACKED 100%=百分率'+NewLine+
'AREA=面'+NewLine+
'STAIRS=階段'+NewLine+
'SOLID=塗りつぶし'+NewLine+
'CLEAR=なし'+NewLine+
'HORIZONTAL=水平'+NewLine+
'VERTICAL=垂直'+NewLine+
'DIAGONAL=右下がり斜線'+NewLine+
'B.DIAGONAL=右上がり斜線'+NewLine+
'CROSS=交差線'+NewLine+
'DIAG.CROSS=斜め交差線'+NewLine+
'AREA LINES=縁取り'+NewLine+
'BORDER=枠'+NewLine+
'INVERTED=反転'+NewLine+
'COLOR=色'+NewLine+
'COLOR EACH=色を分ける'+NewLine+
'ORIGIN=原点'+NewLine+
'USE ORIGIN=原点を使用'+NewLine+
'WIDTH=幅'+NewLine+
'HEIGHT=高さ'+NewLine+
'TEECHART LANGUAGES=TeeChart 言語'+NewLine+
'CHOOSE A LANGUAGE=言語の選択'+NewLine+
'SELECT ALL=全て選択'+NewLine+
'MOVE UP=上へ移動'+NewLine+
'MOVE DOWN=下へ移動'+NewLine+
'CANCEL=キャンセル'+NewLine+
'AXIS=軸'+NewLine+
'LENGTH=長さ'+NewLine+
'POSITION=位置'+NewLine+
'SCROLL=スクロール'+NewLine+
'START=開始'+NewLine+
'END=終了'+NewLine+
'BOTH=両方'+NewLine+
'INVERTED SCROLL=逆スクロール'+NewLine+
'AXIS INCREMENT=軸の増加量'+NewLine+
'INCREMENT=増加量'+NewLine+
'STANDARD=標準'+NewLine+
'CUSTOM=ｶｽﾀﾑ'+NewLine+
'ONE MILLISECOND=1ミリ秒'+NewLine+
'ONE SECOND=1秒'+NewLine+
'FIVE SECONDS=5秒'+NewLine+
'TEN SECONDS=10秒'+NewLine+
'FIFTEEN SECONDS=15秒'+NewLine+
'THIRTY SECONDS=30秒'+NewLine+
'ONE MINUTE=1分'+NewLine+
'FIVE MINUTES=5分'+NewLine+
'TEN MINUTES=10分'+NewLine+
'FIFTEEN MINUTES=15分'+NewLine+
'THIRTY MINUTES=30分'+NewLine+
'ONE HOUR=1時間'+NewLine+
'TWO HOURS=2時間'+NewLine+
'SIX HOURS=6時間'+NewLine+
'TWELVE HOURS=12時間'+NewLine+
'ONE DAY=1日'+NewLine+
'TWO DAYS=2日'+NewLine+
'THREE DAYS=3日'+NewLine+
'ONE WEEK=1週間'+NewLine+
'HALF MONTH=半月'+NewLine+
'ONE MONTH=1ヶ月'+NewLine+
'TWO MONTHS=2ヶ月'+NewLine+
'THREE MONTHS=3ヶ月'+NewLine+
'FOUR MONTHS=4ヶ月'+NewLine+
'SIX MONTHS=6ヶ月'+NewLine+
'ONE YEAR=1年'+NewLine+
'EXACT DATE TIME=正確な日付'+NewLine+
'AXIS MAXIMUM AND MINIMUM=軸の最大値と最小値'+NewLine+
'VALUE=値'+NewLine+
'DATE=日付'+NewLine+
'TIME=時間'+NewLine+
'LEFT AXIS=左軸'+NewLine+
'RIGHT AXIS=右軸'+NewLine+
'TOP AXIS=上軸'+NewLine+
'BOTTOM AXIS=下軸'+NewLine+
'% BAR WIDTH=棒の幅'+NewLine+
'STYLE=ｽﾀｲﾙ'+NewLine+
'% BAR OFFSET=棒の位置'+NewLine+
'RECTANGLE=矩形'+NewLine+
'PYRAMID=四角錐'+NewLine+
'INVERT. PYRAMID=倒立四角錐'+NewLine+
'CYLINDER=円筒'+NewLine+
'ELLIPSE=楕円'+NewLine+
'ARROW=矢印'+NewLine+
'RECT. GRADIENT=ｸﾞﾗﾃﾞｰｼｮﾝ矩形'+NewLine+
'CONE=円錐'+NewLine+
'DARK BAR 3D SIDES=3D部を暗くする'+NewLine+
'BAR SIDE MARGINS=棒の脇に余白を取る'+NewLine+
'AUTO MARK POSITION=ﾏｰｶ位置の自動調整'+NewLine+
'GRADIENT=ｸﾞﾗﾃﾞｰｼｮﾝ'+NewLine+
'JOIN=結合'+NewLine+
'AUTO MARK POSITION=ﾏｰｶ位置の自動調整'+NewLine+
'DATASET=ﾃﾞｰﾀｾｯﾄ'+NewLine+
'APPLY=適用'+NewLine+
'SOURCE=ソース'+NewLine+
'COLORS=色'+NewLine+
'MONOCHROME=モノクロ'+NewLine+
'DEFAULT=ﾃﾞﾌｫﾙﾄ'+NewLine+
'2 (1 BIT)=2 (1 bit)'+NewLine+
'16 (4 BIT)=16 (4 bit)'+NewLine+
'256 (8 BIT)=256 (8 bit)'+NewLine+
'32768 (15 BIT)=32768 (15 bit)'+NewLine+
'65536 (16 BIT)=65536 (16 bit)'+NewLine+
'16M (24 BIT)=16M (24 bit)'+NewLine+
'16M (32 BIT)=16M (32 bit)'+NewLine+
'MEDIAN=中央値'+NewLine+
'WHISKER=ひげ'+NewLine+
'PATTERN COLOR EDITOR=パターンと色の設定'+NewLine+
'IMAGE=イメージ'+NewLine+
'BACK DIAGONAL=右上がり斜線'+NewLine+
'DIAGONAL CROSS=斜め交差線'+NewLine+
'FILL 80%=塗りつぶし 80%'+NewLine+
'FILL 60%=塗りつぶし 60%'+NewLine+
'FILL 40%=塗りつぶし 40%'+NewLine+
'FILL 20%=塗りつぶし 20%'+NewLine+
'FILL 10%=塗りつぶし 10%'+NewLine+
'ZIG ZAG=ジグザグ'+NewLine+
'VERTICAL SMALL=垂直線 (密)'+NewLine+
'HORIZ. SMALL=水平線 (密)'+NewLine+
'DIAG. SMALL=右下がり斜線 (密)'+NewLine+
'BACK DIAG. SMALL=右上がり斜線 (密)'+NewLine+
'CROSS SMALL=交差線 (密)'+NewLine+
'DIAG. CROSS SMALL=斜め交差線 (密)'+NewLine+
'PATTERN COLOR EDITOR=パターンと色の設定'+NewLine+
'OPTIONS=オプション'+NewLine+
'DAYS=日'+NewLine+
'WEEKDAYS=曜日'+NewLine+
'TODAY=今日'+NewLine+
'SUNDAY=日曜日'+NewLine+
'TRAILING=前後月'+NewLine+
'MONTHS=年月'+NewLine+
'LINES=線'+NewLine+
'SHOW WEEKDAYS=曜日の表示'+NewLine+
'UPPERCASE=大文字'+NewLine+
'TRAILING DAYS=前後月の表示'+NewLine+
'SHOW TODAY=今日の表示'+NewLine+
'SHOW MONTHS=年月の表示'+NewLine+
'UPPERCASE=大文字'+NewLine+
{'UPPERCASE=NOTVisible'+NewLine+}
'SHOW PREVIOUS BUTTON=前月ボタンの表示'+NewLine+
'SHOW NEXT BUTTON=次月ボタンの表示'+NewLine+
'CANDLE WIDTH=ｷｬﾝﾄﾞﾙの幅'+NewLine+
'STYLE=ｽﾀｲﾙ'+NewLine+
'STICK=棒状'+NewLine+
'BAR=線状'+NewLine+
'OPEN CLOSE=始値・終値'+NewLine+
'UP CLOSE=高値の色'+NewLine+
'DOWN CLOSE=安値の色'+NewLine+
'SHOW OPEN=始値を表示'+NewLine+
'SHOW CLOSE=終値を表示'+NewLine+
'BORDER=枠'+NewLine+
'DRAW 3D=3D'+NewLine+
'DARK 3D=3D部を暗くする'+NewLine+
'EDITING=編集中'+NewLine+
'CHART=チャート'+NewLine+
'SERIES=系列'+NewLine+
'DATA=データ'+NewLine+
'TOOLS=ツール'+NewLine+
'EXPORT=エクスポート'+NewLine+
'PRINT=印刷'+NewLine+
'GENERAL=一般'+NewLine+
'AXIS=軸'+NewLine+
'TITLES=タイトル'+NewLine+
'LEGEND=凡例'+NewLine+
'PANEL=パネル'+NewLine+
'PAGING=ページ'+NewLine+
'WALLS=壁'+NewLine+
'3D=3D'+NewLine+
'ADD=追加'+NewLine+
'DELETE=削除'+NewLine+
'TITLE=ﾀｲﾄﾙ'+NewLine+
'CLONE=複製'+NewLine+
'CHANGE=変更'+NewLine+
'WWW.STEEMA.COM=www.newtone.co.jp'+NewLine+
'HELP=ヘルプ'+NewLine+
'CLOSE=閉じる'+NewLine+
'SERIES=系列'+NewLine+
'IMAGE=イメージ'+NewLine+
'TEECHART PRINT PREVIEW=TeeChart 印刷プレビュー'+NewLine+
'PRINTER=ﾌﾟﾘﾝﾀ'+NewLine+
'SETUP=設定'+NewLine+
'PRINT=印刷'+NewLine+
'ORIENTATION=印刷の向き'+NewLine+
'PORTRAIT=縦'+NewLine+
'LANDSCAPE=横'+NewLine+
'MARGINS (%)=余白 (%)'+NewLine+
'DETAIL=詳細'+NewLine+
'MORE=より詳しく'+NewLine+
'NORMAL=標準'+NewLine+
'RESET MARGINS=余白のﾘｾｯﾄ'+NewLine+
'VIEW MARGINS=余白の表示'+NewLine+
'PROPORTIONAL=初期値に'+NewLine+
'TEECHART PRINT PREVIEW=TeeChart 印刷プレビュー'+NewLine+
'STYLE=ｽﾀｲﾙ'+NewLine+
'CIRCLE=円'+NewLine+
'VERTICAL LINE=垂直線'+NewLine+
'HORIZ. LINE=水平線'+NewLine+
'TRIANGLE=三角形'+NewLine+
'INVERT. TRIANGLE=倒立三角形'+NewLine+
'LINE=直線'+NewLine+
'DIAMOND=菱形'+NewLine+
'CUBE=立方体'+NewLine+
'STAR=星形'+NewLine+
'BORDER=枠'+NewLine+
'HORIZ. ALIGNMENT=水平方向の配置'+NewLine+
'LEFT=左'+NewLine+
'CENTER=中央'+NewLine+
'RIGHT=右'+NewLine+
'ROUND RECTANGLE=角を丸くする'+NewLine+
'ALIGNMENT=配置'+NewLine+
'TOP=上'+NewLine+
'BOTTOM=下'+NewLine+
'GRADIENT=ｸﾞﾗﾃﾞｰｼｮﾝ'+NewLine+
'LEFT=左'+NewLine+
'RIGHT=:右'+NewLine+
'TOP=上'+NewLine+
'BOTTOM=下'+NewLine+
'UNITS=単位'+NewLine+
'PIXELS=ピクセル'+NewLine+
'AXIS ORIGIN=軸の原点'+NewLine+
'ROTATION=回転'+NewLine+
'CIRCLED=正円'+NewLine+
'3 DIMENSIONS=3D'+NewLine+
'RADIUS=半径'+NewLine+
'HORIZONTAL=水平'+NewLine+
'VERTICAL=垂直'+NewLine+
'AUTO=自動'+NewLine+
'ANGLE INCREMENT=角度の増加量'+NewLine+
'RADIUS INCREMENT=半径の増加量'+NewLine+
'CLOSE CIRCLE=始点と終点の接続'+NewLine+
'PEN=ペン'+NewLine+
'CIRCLE=円'+NewLine+
'PATTERN=ﾊﾟﾀｰﾝ'+NewLine+
'LABELS=ラベル'+NewLine+
'ROTATED=90度回転'+NewLine+
'CLOCKWISE=時計回り'+NewLine+
'INSIDE=内側'+NewLine+
'ROMAN=ﾛｰﾏ数字'+NewLine+
'HOURS=時間'+NewLine+
'MINUTES=分'+NewLine+
'SECONDS=秒'+NewLine+
//'RADIUS=半径'+NewLine+
'START VALUE=開始値'+NewLine+
'END VALUE=終了値'+NewLine+
'TRANSPARENCY=透明度'+NewLine+
'DRAW BEHIND=背面に描画'+NewLine+
'COLOR MODE=色の種類'+NewLine+
'STEPS=ｽﾃｯﾌﾟ'+NewLine+
'RANGE=範囲'+NewLine+
'PALETTE=パレット'+NewLine+
'PALE=淡い'+NewLine+
'STRONG=濃い'+NewLine+
'GRID SIZE=ｸﾞﾘｯﾄﾞｻｲｽﾞ'+NewLine+
'X=X'+NewLine+
'Z=Z'+NewLine+
'DEPTH=深さ'+NewLine+
'IRREGULAR=不規則'+NewLine+
'GRID=グリッド'+NewLine+
//'VALUE=値'+NewLine+
'ALLOW DRAG=ドラッグ可'+NewLine+
'DRAG REPAINT=ドラッグの描画'+NewLine+
'NO LIMIT DRAG=無制限ドラッグ'+NewLine+
'VERTICAL POSITION=垂直位置'+NewLine+
'LEVELS POSITION=レベル位置'+NewLine+
'LEVELS=レベル'+NewLine+
'NUMBER=数'+NewLine+ {'NUMBER=個数'+NewLine+}
'LEVEL=レベル'+NewLine+
'AUTOMATIC=自動'+NewLine+
'COLOR EACH=色を分ける'+NewLine+
'STYLE=ｽﾀｲﾙ'+NewLine+
'SNAP=移動制限'+NewLine+
'FOLLOW MOUSE=マウスに連動'+NewLine+
'STACK=積み重ね'+NewLine+
'HEIGHT 3D=3Dの高さ'+NewLine+
'LINE MODE=線の種類'+NewLine+
'INVERTED=反転'+NewLine+
'DARK 3D=3D部を暗くする'+NewLine+
'OVERLAP=ｵｰﾊﾞｰﾗｯﾌﾟ'+NewLine+
'STACK=積み重ね'+NewLine+
'STACK 100%=百分率'+NewLine+
'CLICKABLE=クリック可'+NewLine+
'OUTLINE=ｱｳﾄﾗｲﾝ'+NewLine+
'LABELS=ラベル'+NewLine+
'AVAILABLE=選択可能な項目'+NewLine+
'SELECTED=選択された項目'+NewLine+
'DATASOURCE=ﾃﾞｰﾀｿｰｽ'+NewLine+
'GROUP BY=ｸﾞﾙｰﾌﾟ'+NewLine+
'CALC=計算'+NewLine+
'OF=of'+NewLine+
'SUM=和'+NewLine+
'COUNT=COUNT'+NewLine+
'HIGH=最大'+NewLine+
'LOW=最小'+NewLine+
'AVG=平均値'+NewLine+
'HOUR=時間'+NewLine+
'DAY=日'+NewLine+
'WEEK=週'+NewLine+
'WEEKDAY=曜日'+NewLine+
'MONTH=月'+NewLine+
'QUARTER=四半期'+NewLine+
'YEAR=年'+NewLine+
'HOLE %=穴 %'+NewLine+
'RESET POSITIONS=位置のリセット'+NewLine+
'MOUSE BUTTON=ﾏｳｽﾎﾞﾀﾝ'+NewLine+
'MIDDLE=中央'+NewLine+
'ENABLE DRAWING=描画可'+NewLine+
'ENABLE SELECT=選択可'+NewLine+
'ENHANCED=拡張'+NewLine+
'ERROR WIDTH=ｴﾗｰの幅'+NewLine+
'WIDTH UNITS=幅の単位'+NewLine+
'PERCENT=百分率'+NewLine+
'PIXELS=ピクセル'+NewLine+
'RIGHT=右'+NewLine+
'LEFT AND RIGHT=左と右'+NewLine+
'TOP AND BOTTOM=上と下'+NewLine+
'BORDER=ペン'+NewLine+
'BORDER EDITOR=ﾍﾟﾝ ｴﾃﾞｨﾀ'+NewLine+
'SOLID=実線'+NewLine+
'DASH=破線'+NewLine+
'DOT=点線'+NewLine+
'DASH DOT=一点鎖線'+NewLine+
'DASH DOT DOT=二点鎖線'+NewLine+
'DRAW ALL=全て描画'+NewLine+
'CALCULATE EVERY=計算'+NewLine+
'ALL POINTS=全部の点'+NewLine+
'NUMBER OF POINTS=ポイントの数'+NewLine+
'RANGE OF VALUES=値の範囲'+NewLine+
'ALIGNMENT=配置'+NewLine+
'FIRST=最初'+NewLine+
'CENTER=中央'+NewLine+
'LAST=最後'+NewLine+
'TEEPREVIEW EDITOR=TeePreview ｴﾃﾞｨﾀ'+NewLine+
'ALLOW MOVE=移動可'+NewLine+
'ALLOW RESIZE=リサイズ可'+NewLine+
'DRAG IMAGE=ｲﾒｰｼﾞのﾄﾞﾗｯｸﾞ'+NewLine+
'AS BITMAP=ﾋﾞｯﾄﾏｯﾌﾟ'+NewLine+
'SHOW IMAGE=イメージの表示'+NewLine+
'PORTRAIT=縦'+NewLine+
'LANDSCAPE=横'+NewLine+
'MARGINS=余白'+NewLine+
'SIZE=ｻｲｽﾞ'+NewLine+
'3D %=3D %'+NewLine+
'ZOOM=ズーム'+NewLine+
'ELEVATION=仰角'+NewLine+
'100%=100%'+NewLine+
'HORIZ. OFFSET=水平ｵﾌｾｯﾄ'+NewLine+
'VERT. OFFSET=垂直ｵﾌｾｯﾄ'+NewLine+
'PERSPECTIVE=遠近効果'+NewLine+
'ANGLE=角度'+NewLine+
'ORTHOGONAL=直交'+NewLine+
'ZOOM TEXT=ﾃｷｽﾄをｽﾞｰﾑ'+NewLine+
'SCALES=スケール'+NewLine+
'TITLE=ﾀｲﾄﾙ'+NewLine+
'TICKS=目盛'+NewLine+
'MINOR=副目盛'+NewLine+
'MAXIMUM=最大値'+NewLine+
'MINIMUM=最小値'+NewLine+
'(MAX)=(max)'+NewLine+
'(MIN)=(min)'+NewLine+
'DESIRED INCREMENT=期待する増加量'+NewLine+
'(INCREMENT)=(increment)'+NewLine+
'LOG BASE=対数の基数'+NewLine+
'LOGARITHMIC=対数軸'+NewLine+
'AUTO=自動'+NewLine+
'CHANGE=変更'+NewLine+
'TITLE=ﾀｲﾄﾙ'+NewLine+
'ANGLE=角度'+NewLine+
'MIN. SEPARATION %=最小間隔 %'+NewLine+
'VISIBLE=表示'+NewLine+
'MULTI-LINE=複数行'+NewLine+
'LABEL ON AXIS=軸ラベル'+NewLine+
'ROUND FIRST=始点で揃える'+NewLine+
'VALUE=値'+NewLine+
'MARK=マーカ'+NewLine+
'LABELS FORMAT=値の書式'+NewLine+
'EXPONENTIAL=指数'+NewLine+
'DEFAULT ALIGNMENT=デフォルトの配置'+NewLine+
'LEN=長さ'+NewLine+
'TICKS=目盛'+NewLine+
'INNER=内側'+NewLine+
'AT LABELS ONLY=ラベルのみ'+NewLine+
'CENTERED=中央に配置'+NewLine+
'LENGTH=長さ'+NewLine+
'COUNT=個数'+NewLine+
'TICKS=目盛'+NewLine+
'GRID=グリッド'+NewLine+
'POSITION %=位置 %'+NewLine+
'START %=開始 %'+NewLine+
'END %=終了 %'+NewLine+
'OTHER SIDE=反対側'+NewLine+
'AXES=軸'+NewLine+
'VISIBLE=表示'+NewLine+
'BEHIND=背面'+NewLine+
'CLIP POINTS=ｸﾘｯﾋﾟﾝｸﾞ'+NewLine+
'PRINT PREVIEW=印刷ﾌﾟﾚﾋﾞｭｰ'+NewLine+
'ZOOM=ズーム'+NewLine+
'SCROLL=スクロール'+NewLine+
'STEPS=ｽﾃｯﾌﾟ'+NewLine+
'MINIMUM PIXELS=最小ピクセル'+NewLine+
'ALLOW=可'+NewLine+
'ANIMATED=ｱﾆﾒｰｼｮﾝ'+NewLine+
'PEN=ペン'+NewLine+
'HORIZONTAL=水平'+NewLine+
'VERTICAL=垂直'+NewLine+
'ALLOW SCROLL=方法'+NewLine+
'NONE=なし'+NewLine+
'BOTH=両方'+NewLine+
'TEEOPENGL EDITOR=TeeOpenGL ｴﾃﾞｨﾀ'+NewLine+
'AMBIENT LIGHT=ｱﾝﾋﾞｴﾝﾄ光'+NewLine+
'SHININESS=明るさ'+NewLine+
'FONT 3D DEPTH=3Dﾌｫﾝﾄの深さ'+NewLine+
'ACTIVE=有効'+NewLine+
'FONT OUTLINES=ﾌｫﾝﾄのｱｳﾄﾗｲﾝ'+NewLine+
'SMOOTH SHADING=滑らかな影'+NewLine+
'LIGHT=光'+NewLine+
'Y=Y'+NewLine+
'INTENSITY=強さ'+NewLine+
'SYMBOLS=シンボル'+NewLine+
'TEXT STYLE=ﾃｷｽﾄｽﾀｲﾙ'+NewLine+
'LEGEND STYLE=凡例ｽﾀｲﾙ'+NewLine+
'VERT. SPACING=縦方向の間隔'+NewLine+
'SERIES NAMES=系列の名称'+NewLine+
'SERIES VALUES=系列の値'+NewLine+
'LAST VALUES=最後の値'+NewLine+
'PLAIN=文字列のみ'+NewLine+
'LEFT VALUE=値を右寄せ'+NewLine+
'RIGHT VALUE=値を左寄せ'+NewLine+
'LEFT PERCENT=百分率を右寄せ'+NewLine+
'RIGHT PERCENT=百分率を左寄せ'+NewLine+
'X VALUE=X値'+NewLine+
'PERCENT=百分率'+NewLine+
'X AND VALUE=X値と値'+NewLine+
'X AND PERCENT=X値と百分率'+NewLine+
'CHECK BOXES=ﾁｪｯｸﾎﾞｯｸｽ'+NewLine+
'DIVIDING LINES=分割線'+NewLine+
'FONT SERIES COLOR=ﾌｫﾝﾄを系列色に'+NewLine+
'POSITION OFFSET %=位置ｵﾌｾｯﾄ %'+NewLine+
'MARGIN=余白'+NewLine+
'RESIZE CHART=位置合わせ'+NewLine+
'LEFT=左'+NewLine+
'TOP=上'+NewLine+
'WIDTH UNITS=幅の単位'+NewLine+
'CONTINUOUS=連続'+NewLine+
'POINTS PER PAGE=1ﾍﾟｰｼﾞのﾎﾟｲﾝﾄ数'+NewLine+
'SCALE LAST PAGE=最終ﾍﾟｰｼﾞをﾌﾙに表示'+NewLine+
'CURRENT PAGE LEGEND=現在のﾍﾟｰｼﾞの凡例'+NewLine+
'SHOW PAGE NUMBER=ﾍﾟｰｼﾞ数の表示'+NewLine+
'PANEL EDITOR=ﾊﾟﾈﾙ ｴﾃﾞｨﾀ'+NewLine+
'BACKGROUND=背景'+NewLine+
'BORDERS=枠'+NewLine+
'COLOR=色'+NewLine+
'BACK IMAGE=背景イメージ'+NewLine+
'STRETCH=ストレッチ'+NewLine+
'TILE=タイル'+NewLine+
'CENTER=中央'+NewLine+
'BROWSE=参照'+NewLine+
'INSIDE=ｸﾞﾗﾌの内側'+NewLine+
'WIDTH=幅'+NewLine+
'BEVEL INNER=内側ﾍﾞﾍﾞﾙ'+NewLine+
'BEVEL OUTER=外側ﾍﾞﾍﾞﾙ'+NewLine+
'LOWERED=凹'+NewLine+
'RAISED=凸'+NewLine+
'MARKS=マーカ'+NewLine+
'DATA SOURCE=ﾃﾞｰﾀｿｰｽ'+NewLine+
'SORT=ｿｰﾄ'+NewLine+
'CURSOR=ｶｰｿﾙ'+NewLine+
'SHOW IN LEGEND=凡例を表示する'+NewLine+
'FORMATS=書式'+NewLine+
'VALUES=値'+NewLine+
'PERCENTS=百分率'+NewLine+
'HORIZONTAL AXIS=水平軸'+NewLine+
'TOP AND BOTTOM=上と下'+NewLine+
'DATETIME=日付書式'+NewLine+
'VERTICAL AXIS=垂直軸'+NewLine+
'LEFT AND RIGHT=左と右'+NewLine+
'DATETIME=日付書式'+NewLine+
'ASCENDING=昇順'+NewLine+
'DESCENDING=降順'+NewLine+
'DRAW EVERY=表示間隔'+NewLine+
'STYLE=ｽﾀｲﾙ'+NewLine+
'CLIPPED=ｸﾘｯﾋﾟﾝｸﾞ'+NewLine+
'ARROWS=引出線'+NewLine+
'MULTI LINE=複数行'+NewLine+
'ALL SERIES VISIBLE=全系列の表示'+NewLine+
'VALUE=値'+NewLine+
'PERCENT=百分率'+NewLine+
'LABEL=ﾗﾍﾞﾙ'+NewLine+
'LABEL AND PERCENT=ﾗﾍﾞﾙと百分率'+NewLine+
'LABEL AND VALUE=ﾗﾍﾞﾙと値'+NewLine+
'LEGEND=凡例'+NewLine+
'PERCENT TOTAL=全体に対する割合'+NewLine+
'LABEL AND PERCENT TOTAL=ﾗﾍﾞﾙと割合'+NewLine+
'X VALUE=X値'+NewLine+
'X AND Y VALUES=X値とY値'+NewLine+
'MANUAL=手動'+NewLine+
'RANDOM=乱数'+NewLine+
'FUNCTION=関数'+NewLine+
'NEW=新規'+NewLine+
'EDIT=編集'+NewLine+
'DELETE=削除'+NewLine+
'PERSISTENT=持続する'+NewLine+
'TEXT=ﾃｷｽﾄ'+NewLine+
'ADJUST FRAME=ﾌﾚｰﾑに合わせる'+NewLine+
'CENTER=中央'+NewLine+
'SUBTITLE=ｻﾌﾞﾀｲﾄﾙ'+NewLine+
'SUBFOOT=ｻﾌﾞﾌｯﾀ-'+NewLine+
'FOOT=ﾌｯﾀ-'+NewLine+
'ACTIVE=有効'+NewLine+
'VISIBLE WALLS=壁の表示'+NewLine+
'LEFT=左面'+NewLine+
'RIGHT=右面'+NewLine+
'BOTTOM=下面'+NewLine+
'BACK=背面'+NewLine+
'BORDER=枠'+NewLine+
'DARK 3D=3D部を暗くする'+NewLine+
'DIF. LIMIT=リミット'+NewLine+
'LINES=線'+NewLine+
'ABOVE=以上'+NewLine+
'WITHIN=以内'+NewLine+
'BELOW=以下'+NewLine+
'CONNECTING LINES=接続線'+NewLine+
'HIGH=高い'+NewLine+
'LOW=低い'+NewLine+
'PATTERN=ﾊﾟﾀｰﾝ'+NewLine+
'BROWSE=参照'+NewLine+
'TILED=タイル'+NewLine+
'3D=3D'+NewLine+
'INFLATE MARGINS=ﾎﾟｲﾝﾄの完全表示'+NewLine+
'SQUARE=正方形'+NewLine+
'FLAT=平ら'+NewLine+
'ROUND=丸'+NewLine+
'DOWN TRIANGLE=倒立三角形'+NewLine+
'STAR=星'+NewLine+
'SMALL DOT=点'+NewLine+
'DARK 3D=3D部を暗くする'+NewLine+
'DEFAULT=ﾃﾞﾌｫﾙﾄ'+NewLine+
'GLOBAL=ｸﾞﾛｰﾊﾞﾙ'+NewLine+
'SHAPES=形状'+NewLine+
'BRUSH=ブラシ'+NewLine+
'GLOBAL=ｸﾞﾛｰﾊﾞﾙ'+NewLine+
'BRUSH=ブラシ'+NewLine+
'GLOBAL=ｸﾞﾛｰﾊﾞﾙ'+NewLine+
'DELAY=遅延時間'+NewLine+
'MSEC.=ミリ秒'+NewLine+
'PERCENT=百分率'+NewLine+
'LABEL=ﾗﾍﾞﾙ'+NewLine+
'LABEL AND PERCENT=ﾗﾍﾞﾙと百分率'+NewLine+
'LABEL AND VALUE=ﾗﾍﾞﾙと値'+NewLine+
'LEGEND=凡例'+NewLine+
'PERCENT TOTAL=全体に対する割合'+NewLine+
'X VALUE=X値'+NewLine+
'X AND Y VALUES=X値とY値'+NewLine+
'MOUSE ACTION=マウスの動作'+NewLine+
'MOVE=移動'+NewLine+
'CLICK=クリック'+NewLine+
'SIZE=ｻｲｽﾞ'+NewLine+
'BRUSH=ブラシ'+NewLine+
'DRAW LINE=線の描画'+NewLine+
'EXPLODE BIGGEST=最大区分の分割'+NewLine+
'TOTAL ANGLE=全体の角度'+NewLine+
'GROUP SLICES=グループ'+NewLine+
'VALUE=値'+NewLine+
'LABEL=ﾗﾍﾞﾙ'+NewLine+
'BELOW %=指定%未満'+NewLine+
'BELOW VALUE=指定値未満'+NewLine+
'OTHER=その他'+NewLine+
'PATTERNS=ﾊﾟﾀｰﾝ'+NewLine+
'DEPTH=深さ'+NewLine+
'LINE=線'+NewLine+
'SIZE %=ｻｲｽﾞ'+NewLine+
'SERIES DATASOURCE TEXT EDITOR=Series DataSource Text ｴﾃﾞｨﾀ'+NewLine+
'FIELDS=フィールド'+NewLine+
'SOURCE=ソース'+NewLine+
'NUMBER OF HEADER LINES=ヘッダーの行数'+NewLine+
'SEPARATOR=ｾﾊﾟﾚｰﾀ'+NewLine+
'SERIES=系列'+NewLine+
'COMMA=ｶﾝﾏ'+NewLine+
'SPACE=ｽﾍﾟｰｽ'+NewLine+
'TAB=ﾀﾌﾞ'+NewLine+
'FILE=ﾌｧｲﾙ'+NewLine+
'WEB URL=URL'+NewLine+
'LOAD=読込'+NewLine+
'IMAG. SYMBOL=虚数ｼﾝﾎﾞﾙ'+NewLine+
'C LABELS=C ラベル'+NewLine+
'R LABELS=R ラベル'+NewLine+
'C PEN=C ペン'+NewLine+
'R PEN=R ペン'+NewLine+
'CIRCLE=外円'+NewLine+
'COLOR EACH=色を分ける'+NewLine+
'FONT=フォント'+NewLine+
'STACK GROUP=積み重ねのｸﾞﾙｰﾌﾟ'+NewLine+
'USE ORIGIN=原点を使用'+NewLine+
'MULTIPLE BAR=複合'+NewLine+
'SIDE=併置'+NewLine+
'SIDE ALL=並列（系列毎）'+NewLine+
'DRAWING MODE=描画モード'+NewLine+
'WIREFRAME=ワイヤー'+NewLine+
'DOTFRAME=点'+NewLine+
'SMOOTH PALETTE=ﾊﾟﾚｯﾄを滑らかに'+NewLine+
'SIDE BRUSH=側面ブラシ'+NewLine+
'ALL RIGHTS RESERVED.=All Rights Reserved.'+NewLine+
'STEEMA SOFTWARE=NEWTONE Corp.'+NewLine+
//'WWW.STEEMA.COM=http://www.newtone.co.jp/'+NewLine+
//'VISIT OUR WEB SITE !=Visit our Web site !'+NewLine+
'VISIT OUR WEB SITE !=Webサイトはこちら!'+NewLine+
'TEECHART WIZARD=TeeChart ウィザード'+NewLine+
'WWW.STEEMA.COM=www.newtone.co.jp'+NewLine+
'SELECT A CHART STYLE=チャートのスタイルの選択'+NewLine+
'DATABASE CHART=データベースチャート'+NewLine+
'NON DATABASE CHART=非データベースチャート'+NewLine+
'SELECT A DATABASE TABLE=データベーステーブルの選択'+NewLine+
'ALIAS=エリアス'+NewLine+
'TABLE=テーブル名'+NewLine+
'SOURCE=ソース'+NewLine+
'BORLAND DATABASE ENGINE=Borland Database Engine'+NewLine+
'MICROSOFT ADO=Microsoft ADO'+NewLine+
'SELECT THE DESIRED FIELDS TO CHART=チャートに設定する項目の選択'+NewLine+
'SELECT A TEXT LABELS FIELD=ラベルにしたい項目'+NewLine+
'CHOOSE THE DESIRED CHART TYPE=チャートの選択'+NewLine+
'2D=2D'+NewLine+
'CHART PREVIEW=チャートプレビュー'+NewLine+
'3D=3D'+NewLine+
'SHOW LEGEND=凡例を表示'+NewLine+
'SHOW MARKS=ﾏｰｶを表示'+NewLine+
'COLOR EACH=色を分ける'+NewLine+
'< BACK=< 戻る'+NewLine+
'NEXT >=次へ >'+NewLine+
'EXPORT CHART=チャートのエクスポート'+NewLine+
'PICTURE=ピクチャ'+NewLine+
'NATIVE=ネイティブ'+NewLine+
'FORMAT=形式'+NewLine+
'SIZE=ｻｲｽﾞ'+NewLine+
'KEEP ASPECT RATIO=縦横比を保つ'+NewLine+
'INCLUDE SERIES DATA=系列データを含む'+NewLine+
'FILE SIZE=ファイルサイズ'+NewLine+
'SERIES=系列'+NewLine+
'DELIMITER=デリミタ'+NewLine+
'XML=XML'+NewLine+
'HTML TABLE=HTML テーブル'+NewLine+
'EXCEL=Excel'+NewLine+
'COLON=ｺﾛﾝ'+NewLine+
'CUSTOM=ｶｽﾀﾑ'+NewLine+
'INCLUDE=含める項目'+NewLine+
'POINT LABELS=ﾎﾟｲﾝﾄﾗﾍﾞﾙ'+NewLine+
'POINT INDEX=ﾎﾟｲﾝﾄｲﾝﾃﾞｯｸｽ'+NewLine+
'HEADER=ﾍｯﾀﾞｰ'+NewLine+
'COPY=コピー'+NewLine+
'SAVE=保存'+NewLine+
'SEND=送る'+NewLine+
'FUNCTIONS=関数'+NewLine+
'ADD=Add'+NewLine+
'ADX=ADX'+NewLine+
'AVERAGE=平均値'+NewLine+
'BOLLINGER=ボリンジャー'+NewLine+
'COPY=コピー'+NewLine+
'COUNT=COUNT'+NewLine+
'CUMULATIVE=累積'+NewLine+
'CURVE FITTING=カーブフィッティング'+NewLine+
'DIVIDE=商'+NewLine+
'EXP. AVERAGE=指数平均'+NewLine+
'EXP.MOV.AVRG.=指数移動平均'+NewLine+
'EXP.TREND=指数トレンド'+NewLine+
'HIGH=High'+NewLine+
'LOW=Low'+NewLine+
'MACD=MACD'+NewLine+
'MOMENTUM=モメンタム'+NewLine+
'MOMENTUM DIV=変化率'+NewLine+
'MOVING AVRG.=移動平均'+NewLine+
'MULTIPLY=積'+NewLine+
'R.S.I.=R.S.I.'+NewLine+
'ROOT MEAN SQ.=二乗平均平方根'+NewLine+
'STD.DEVIATION=標準偏差'+NewLine+
'STOCHASTIC=ストキャスティクス'+NewLine+
'SUBTRACT=差分'+NewLine+
'TREND=トレンド'+NewLine+
'SOURCE SERIES=系列'+NewLine+
'TEECHART GALLERY=TeeChart ギャラリ'+NewLine+
'FUNCTIONS=関数'+NewLine+
'STANDARD=標準'+NewLine+
'FINANCIAL=金融'+NewLine+
'STATS=統計'+NewLine+
'EXTENDED=拡張'+NewLine+
'OTHER=その他'+NewLine+
'DITHER=ディザ'+NewLine+
'REDUCTION=減色'+NewLine+
'COMPRESSION=圧縮'+NewLine+
'LZW=LZW'+NewLine+
'RLE=RLE'+NewLine+
'NEAREST=Nearest'+NewLine+
'FLOYD STEINBERG=Floyd Steinberg'+NewLine+
'STUCKI=Stucki'+NewLine+
'SIERRA=Sierra'+NewLine+
'JAJUNI=JaJuNI'+NewLine+
'STEVE ARCHE=Steve Arche'+NewLine+
'BURKES=Burkes'+NewLine+
'NONE=なし'+NewLine+
'WINDOWS 20=Windows 20'+NewLine+
'WINDOWS 256=Windows 256'+NewLine+
'WINDOWS GRAY=Windows Gray'+NewLine+
'MONOCHROME=モノクロ'+NewLine+
'GRAY SCALE=ｸﾞﾚｰｽｹｰﾙ'+NewLine+
'NETSCAPE=Netscape'+NewLine+
'QUANTIZE=Quantize'+NewLine+
'QUANTIZE 256=Quantize 256'+NewLine+
'% QUALITY=% 品質'+NewLine+
'GRAY SCALE=ｸﾞﾚｰｽｹｰﾙ'+NewLine+
'PERFORMANCE=ﾊﾟﾌｫｰﾏﾝｽ'+NewLine+
'QUALITY=品質'+NewLine+
'SPEED=速度'+NewLine+
'COMPRESSION LEVEL=圧縮レベル'+NewLine+
'CHART TOOLS GALLERY=Chart Tools ギャラリ'+NewLine+
'ANNOTATION=アノテーション'+NewLine+
'AXIS ARROWS=軸矢印'+NewLine+
'COLOR BAND=カラーバンド'+NewLine+
'COLOR LINE=カラーライン'+NewLine+
//'CURSOR=ｶｰｿﾙ'+NewLine+
'DRAG MARKS=ドラッグマーカ'+NewLine+
'DRAW LINE=ドローライン'+NewLine+
'DRAGPOINT=ドラッグポイント'+NewLine+
'DRAG STYLE=ﾄﾞﾗｯｸﾞｽﾀｲﾙ'+NewLine+
'IMAGE=イメージ'+NewLine+
'MARK TIPS=マーカチップ'+NewLine+
'NEAREST POINT=近傍点'+NewLine+
'PAGE NUMBER=ページ数'+NewLine+
'ROTATE=回転'+NewLine+
'CHART TOOLS GALLERY=Chart Tools ギャラリ'+NewLine+
'OUTLINE=枠'+NewLine+
'USE Y ORIGIN=Y原点を使用'+NewLine+

'AVAILABLE LANGUAGES=利用可能な言語'+NewLine+
'EXPORT DIALOG=ｴｸｽﾎﾟｰﾄ ﾀﾞｲｱﾛｸﾞ'+NewLine+
'SHADOW EDITOR=ｼｬﾄﾞｳ ｴﾃﾞｨﾀ'+NewLine+

'BEVEL SIZE=ﾍﾞﾍﾞﾙｻｲｽﾞ'+NewLine+
'DELETE ROW=行の削除'+NewLine+
'VOLUME SERIES=ﾎﾞﾘｭｰﾑ系列'+NewLine+
'SINGLE=シングル'+NewLine+
'REMOVE CUSTOM COLORS=ｶｽﾀﾑ色の削除'+NewLine+
'USE PALETTE MINIMUM=最小値を使用'+NewLine+
'STEP=ｽﾃｯﾌﾟ'+NewLine+
'AXIS MAXIMUM=軸の最大値'+NewLine+
'AXIS CENTER=軸の中央'+NewLine+
'AXIS MINIMUM=軸の最小値'+NewLine+
'DAILY (NONE)=日間'+NewLine+
'WEEKLY=週間'+NewLine+
'MONTHLY=月間'+NewLine+
'BI-MONTHLY=2ヶ月に1度'+NewLine+
'QUARTERLY=四半期'+NewLine+
'YEARLY=年間'+NewLine+
//'DATETIME PERIOD=日時ﾋﾟﾘｵﾄﾞ'+NewLine+
'CASE SENSITIVE=大小文字の区別'+NewLine+
'SQUARED=正方形'+NewLine+
'GRID 3D SERIES=3Dグリッド系列'+NewLine+
'DARK BORDER=枠を暗くする'+NewLine+
'PIE SERIES=円系列'+NewLine+
'FOCUS=ﾌｫｰｶｽ'+NewLine+
'EXPLODE=分離'+NewLine+
'FACTOR=要素'+NewLine+
'CHART FROM TEMPLATE (*.TEE FILE)=ﾃﾝﾌﾟﾚｰﾄからﾁｬｰﾄを作成'+NewLine+
'OPEN TEECHART TEMPLATE FILE FROM=TeeChartﾃﾝﾌﾟﾚｰﾄﾌｧｲﾙを次から選択してください'+NewLine+
'BINARY=ﾊﾞｲﾅﾘ'+NewLine+
'VOLUME OSCILLATOR=ﾎﾞﾘｭｰﾑ振動'+NewLine+
'PIE SLICES=円スライス'+NewLine+
'ARROW WIDTH=矢印の幅'+NewLine+
'ARROW HEIGHT=矢印の高さ'+NewLine+
'DEFAULT COLOR=デフォルト色'+NewLine+
'BALANCE=ﾊﾞﾗﾝｽ'+NewLine+
'OFFSET=ｵﾌｾｯﾄ'+NewLine+
'DEFAULT BORDER=デフォルト枠'+NewLine+
'SEPARATION=分離'+NewLine+
'ROUND BORDER=枠を丸くする'+NewLine+
'NOTHING=なし'+NewLine+
'LEFT TRIANGLE=左向き三角形'+NewLine+
'RIGHT TRIANGLE=右向き三角形'+NewLine+
'SELF STACK=単独積み重ね'+NewLine+
'POINTER=ポインタ'+NewLine+
'ARROW HEAD=矢印の先端'+NewLine+
'DISTANCE=間隔'+NewLine+
'OUTLINE GRADIENT=ｱｳﾄﾗｲﾝのｸﾞﾗﾃﾞｰｼｮﾝ'+NewLine+
'RADIAL OFFSET=放射部のｵﾌｾｯﾄ'+NewLine+
'HORIZ=水平'+NewLine+
'VERT=垂直'+NewLine+
'NUMBER OF SAMPLE VALUES=サンプル値の数'+NewLine+
'POINT COLORS=ﾎﾟｲﾝﾄの色'+NewLine+
'IGNORE NULLS=ﾇﾙを無視'+NewLine+
//'END POINT=終点'+NewLine+
'END POINT=ﾎﾟｲﾝﾀ'+NewLine+
'FULL REPAINT=全体の再描画'+NewLine+
'SHOW LABELS=ﾗﾍﾞﾙの表示'+NewLine+
'SIDE LINES=側面の線'+NewLine+
'SMOOTH=滑らかに'+NewLine+
'COVER=カバー'+NewLine+
'INTERPOLATE=補間'+NewLine+
'BOX SIZE=ﾎﾞｯｸｽｻｲｽﾞ'+NewLine+
'REVERSAL AMOUNT=逆量'+NewLine+
'VALUE SOURCE=ﾊﾞﾘｭｰｿｰｽ'+NewLine+
'PERIOD=ﾋﾟﾘｵﾄﾞ'+NewLine+
'UP=ｱｯﾌﾟ'+NewLine+
'DOWN=ﾀﾞｳﾝ'+NewLine+
'CONSTANT=ｺﾝｽﾀﾝﾄ'+NewLine+
'ACCUMULATE=累積'+NewLine+
'PERIOD 1=ﾋﾟﾘｵﾄﾞ1'+NewLine+
'PERIOD 2=ﾋﾟﾘｵﾄﾞ2'+NewLine+
'PERIOD 3=ﾋﾟﾘｵﾄﾞ3'+NewLine+
'HISTOGRAM=ﾋｽﾄｸﾞﾗﾑ'+NewLine+
'EXP. LINE=指数ﾗｲﾝ'+NewLine+
'PERCENTAGE=百分率'+NewLine+
'CALCULATE USING=計算方法'+NewLine+
'EVERY NUMBER OF POINTS=ﾎﾟｲﾝﾄ毎'+NewLine+
'EVERY RANGE=範囲毎'+NewLine+
'START X=開始 X'+NewLine+
'NUM. POINTS=ﾎﾟｲﾝﾄの数'+NewLine+
'UPPER=上限'+NewLine+
'LOWER=下限'+NewLine+
'DEVIATION=偏差'+NewLine+
'WEIGHTED=加重'+NewLine+
'WEIGHTED BY INDEX=ｲﾝﾃﾞｯｸｽによる加重'+NewLine+
'COMPLETE R.M.S.=完全な二乗平均平方根'+NewLine+
'INCLUDE NULL VALUES=ﾇﾙ値を含める'+NewLine+
'WEIGHT=重み'+NewLine+
'RESIZE PIXELS TOLERANCE=ｶﾞﾝﾄﾊﾞｰの端からの距離'+NewLine+
'EDIT LEGEND=凡例の編集'+NewLine+
'START AT MIN. VALUE=最小値で開始'+NewLine+
'EXECUTE !=実行'+NewLine+
'BAND 1=ﾊﾞﾝﾄﾞ1'+NewLine+
'BAND 2=ﾊﾞﾝﾄﾞ2'+NewLine+
'TRANSPOSE NOW=置換'+NewLine+
'TEXT ALIGNMENT=ﾃｷｽﾄの配置'+NewLine+
'CALLOUT=引出線'+NewLine+	//ｺｰﾙｱｳﾄ
'SORT BY=ｿｰﾄ'+NewLine+
'DRAW STYLE=描画ｽﾀｲﾙ'+NewLine+
'POINTS=ポイント'+NewLine+
'LIGHT 0=ﾗｲﾄ0'+NewLine+
'LIGHT 1=ﾗｲﾄ1'+NewLine+
'LIGHT 2=ﾗｲﾄ2'+NewLine+

'VIEW SERIES NAMES=系列名の表示'+NewLine+
'NAME=名称'+NewLine+
'ZOOM ON UP LEFT DRAG=アンズームなし'+NewLine+
'NO CHECK BOXES=ﾁｪｯｸﾎﾞｯｸｽなし'+NewLine+
'RADIO BUTTONS=ﾗｼﾞｵﾎﾞﾀﾝ'+NewLine+
'ONE MICROSECOND=1マイクロ秒'+NewLine+
'DIAGONAL UP=左下から対角に'+NewLine+
'DIAGONAL DOWN=左上から対角に'+NewLine+
'AUTO HIDE=自動で隠す'+NewLine+
'VIEWS=ビュー'+NewLine+
'METAL=メタル'+NewLine+
'WOOD=木'+NewLine+
'STONE=石'+NewLine+
'CLOUDS=雲'+NewLine+
'GRASS=草'+NewLine+
'FIRE=火'+NewLine+
'SNOW=雪'+NewLine+
'SYMBOL=ｼﾝﾎﾞﾙ'+NewLine+
'TICK LINES=目盛線'+NewLine+
'SLANT CUBE=傾斜立方体'+NewLine+
'INVERT. ARROW=下向き矢印'+NewLine+
'INVERT. CONE=倒立円錐'+NewLine+
'% BAR DEPTH=棒の奥行 %'+NewLine+
'MULTIPLE PIES=複数の円'+NewLine+
'DISABLE=無効'+NewLine+
'3D GRADIENT=3Dｸﾞﾗﾃﾞｰｼｮﾝ'+NewLine+
'COLOR EACH SLICE=ｽﾗｲｽの色を分ける'+NewLine+
'Z DATETIME=Z 日付書式'+NewLine+
'MARGIN %=余白 %'+NewLine+
'SHAPE INDEX=ｼｪｰﾌﾟ ｲﾝﾃﾞｯｸｽ'+NewLine+
'CLOSED=閉じる'+NewLine+
'FAST BRUSH=高速ﾌﾞﾗｼ'+NewLine+
'GALLERY=ｷﾞｬﾗﾘ'+NewLine+
'INVERTED GRAY=ｸﾞﾚｰｽｹｰﾙ反転'+NewLine+
'RAINBOW=虹'+NewLine+
'GRID EVERY=ｸﾞﾘｯﾄﾞの間隔'+NewLine+
'BASE LINE=基準線'+NewLine+
'HIDE TRIANGLES=三角形を隠す'+NewLine+
'HIGH-LOW=高値-安値'+NewLine+
'COLOR STYLE=色のｽﾀｲﾙ'+NewLine+
'RELATIVE TO OPEN=前日終値と当日始値の比較'+NewLine+
'RELATIVE TO PREVIOUS CLOSE=前日終値と当日終値の比較'+NewLine+
'MIRRORED=左右入替'+NewLine+
'TEXT ANTI-ALIAS=ﾃｷｽﾄ ｱﾝﾁｴｲﾘｱｽ'+NewLine+
'TEXT QUOTES=ﾃｷｽﾄ引用符'+NewLine+
'THEMES=テーマ'+NewLine+
'PREVIEW=プレビュー'+NewLine+
'MICROSOFTｮ EXCEL=Microsoft Excel'+NewLine+
'TEECHART DEFAULT=TeeChart ﾃﾞﾌｫﾙﾄ'+NewLine+
'BLUES=青'+NewLine+
'COLOR PALETTE=ｶﾗｰﾊﾟﾚｯﾄ'+NewLine+
'VICTORIAN=ビクトリア'+NewLine+
'PASTELS=パステル'+NewLine+
'CLASSIC=クラシック'+NewLine+
'MODERN=モダン'+NewLine+
'VIEW 3D=3D表示'+NewLine+
'SCALE=ｽｹｰﾙ'+NewLine+
'FIXED POSITION=位置を固定'+NewLine+
'SPOT=ｽﾎﾟｯﾄ'+NewLine+
'SET DIRECTION=方向を設定'+NewLine+
'DIRECTIONS=方向'+NewLine+
//Function
'DATE PERIOD=日付ﾋﾟﾘｵﾄﾞ'+NewLine+
'TIME PERIOD=時間ﾋﾟﾘｵﾄﾞ'+NewLine+
'SECOND=秒'+NewLine+
'TENSECOND=10秒'+NewLine+
'MINUTE=分'+NewLine+
'TWOMINUTES=2分'+NewLine+
'FIVEMINUTES=5分'+NewLine+
'TENMINUTES=10分'+NewLine+
'FIFTEENMINUTES=15分'+NewLine+
'TWENTYMINUTES=20分'+NewLine+
'HALFHOUR=30分'+NewLine+
'TWOHOURS=2時間'+NewLine+
'THREEHOUR=3時間'+NewLine+
'SIXHOUR=6時間'+NewLine+
'TWELVEHOUR=12時間'+NewLine+
'(NONE)=(なし)'+NewLine+
//Tool
'USE SERIES Z=系列のZ軸を使用'+NewLine+
'CLICK TOLERANCE=ｸﾘｯｸ誤差'+NewLine+
'SELECT NEW LINES=新しい線の選択'+NewLine+
'CELL=セル'+NewLine+
'ROW=行'+NewLine+
'COLUMN=列'+NewLine+
'LOOP=ﾙｰﾌﾟ'+NewLine+
'NO=なし'+NewLine+
'ONE WAY=一方向'+NewLine+
'CIRCULAR=循環'+NewLine+
'SERIES 2=系列2'+NewLine+
'DRAW BEHIND SERIES=系列の背面に描画'+NewLine+
'DRAW BEHIND AXES=軸の背面に描画'+NewLine+
'LINEAR=線形'+NewLine+
'SPOTLIGHT=ｽﾎﾟｯﾄﾗｲﾄ'+NewLine+
'THUMB=サム'+NewLine+
'BACK COLOR=背景色'+NewLine+
'INITIAL DELAY=遅延時間'+NewLine+
'AUTO-REPEAT=ｵｰﾄﾘﾋﾟｰﾄ'+NewLine+
'HANDLES=角の矩形'+NewLine+
'ALLOW RESIZE CHART=ﾁｬｰﾄのﾘｻｲｽﾞ可'+NewLine+
//Dialog
'THEME=テーマ'+NewLine+
'CHART THEME SELECTOR=Chartのテーマの選択'+NewLine+
'DESIGN TIME OPTIONS=設計時のオプション'+NewLine+
'LANGUAGE=言語'+NewLine+
'CHART GALLERY=チャートギャラリ'+NewLine+
'ALTERNATE=拡張'+NewLine+
'MODE=ﾓｰﾄﾞ'+NewLine+
'CHART EDITOR=チャートエディタ'+NewLine+
'TREE MODE=ﾂﾘｰﾓｰﾄﾞ'+NewLine+
'REMEMBER POSITION=位置の保存'+NewLine+
'REMEMBER SIZE=サイズの保存'+NewLine+
'RESET=ﾘｾｯﾄ'+NewLine+
'NEW CHART=新しいチャート'+NewLine+
'DEFAULT THEME=ﾃﾞﾌｫﾙﾄのﾃｰﾏ'+NewLine+
'TEECHART PRO GALLERY=TeeChart Pro ギャラリ'+NewLine+
'NUMERIC FORMAT=数値の形式'+NewLine+
//'NUMBER=数'+NewLine+
'DECIMALS=10進'+NewLine+
'FIXED=固定'+NewLine+
'THOUSANDS=千'+NewLine+
//'PERCENT=百分率'+NewLine+
'CURRENCY=通貨'+NewLine+
'DATE TIME=日付'+NewLine+
'GEOGRAPHIC=地域'+NewLine+
//'CUSTOM=ｶｽﾀﾑ'+NewLine+

'ENTER DATE=日付入力'+NewLine+
'ENTER TIME=時間入力'+NewLine+
'SHOW COLORS=色の表示'+NewLine+
'XYZ SERIES=XYZ系列'+NewLine+
'SHOW X VALUES=X値の表示'+NewLine+
'EDIT COLOR=色の編集'+NewLine+
'MAKE NULL POINT=ﾇﾙﾎﾟｲﾝﾄの作成'+NewLine+
'APPEND ROW=行の追加'+NewLine+
'TEXT FONT=ﾃｷｽﾄ ﾌｫﾝﾄ'+NewLine+
'HIDE SERIES AT EDITOR=系列の非表示'+NewLine+
'CALCULATION=計算'+NewLine+
'GROUP=ｸﾞﾙｰﾌﾟ'+NewLine+
'SHOW IN THIS EDITOR=このエディタで表示'+NewLine+
'TEECHART LIGHTING=TEECHART照明'+NewLine+
'SURFACE=ｻｰﾌｪｽ'+NewLine+
'SVG OPTIONS=SVGｵﾌﾟｼｮﾝ'+NewLine+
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
//'SUNSET=ｻﾝｾｯﾄ'+NewLine+
//'TROPICAL=ﾄﾛﾋﾟｶﾙ'+NewLine+
'LOAD MODE=読込方法'+NewLine+
'APPEND=追加'+NewLine+

'CONE PERCENT=円錐の百分率'+NewLine+
'GRADIENT DIRECTION=ｸﾞﾗﾃﾞｰｼｮﾝの方向'+NewLine+
'BRUSH BACK CLEAR=ﾌﾞﾗｼの背景をｸﾘｱ'+NewLine+
'ROWS=行'+NewLine+
'COLUMNS=列'+NewLine+

'DATATABLE EDITOR=ﾃﾞｰﾀﾃｰﾌﾞﾙ ｴﾃﾞｨﾀ'+NewLine+
'FILTERS=ﾌｨﾙﾀ'+NewLine+
'SCALED=ｽｹｰﾙ'+NewLine+
'ANTI-ALIAS LINES=ｱﾝﾁｴｲﾘｱｽ ﾗｲﾝ'+NewLine+
'LEGEND SYMBOL EDITOR=凡例ｼﾝﾎﾞﾙ ｴﾃﾞｨﾀ'+NewLine+

'PERIOD RANGE=ピリオドの範囲'+NewLine+

'SAMPLES=サンプル'+NewLine+
'CLIP TEXT=ｸﾘｯﾋﾟﾝｸﾞ'+NewLine+
'ANTI-ALIAS=ｱﾝﾁｴｲﾘｱｽ'+NewLine+
'TREAT NULLS=ﾇﾙの取扱'+NewLine+
'DONT PAINT=描画しない'+NewLine+
'SKIP=スキップ'+NewLine+
'IGNORE=無視'+NewLine+

'SCROLL INVERTED=逆スクロール'+NewLine+

'BANNER=バナー'+NewLine+
'SCROLL DELAY=ｽｸﾛｰﾙ遅延'+NewLine+
'BLINK DELAY ON=点滅遅延オン'+NewLine+
'BLINK DELAY OFF=点滅遅延オフ'+NewLine+
'SCROLL DIRECTION=ｽｸﾛｰﾙの方向'+NewLine+
'BLINK=点滅'+NewLine+
'RIGHT TO LEFT=右から左へ'+NewLine+
'LEFT TO RIGHT=左から右へ'+NewLine+
'HEXAGON=六角形'+NewLine+
'VIEW=表示'+NewLine+
'VIEW SERIES GROUPS=系列グループの表示'+NewLine+
'PLANE=平面'+NewLine+
'FILLED=塗りつぶし'+NewLine+
'INDEX=ｲﾝﾃﾞｯｸｽ'+NewLine+
'UP TO VALUE=この値まで'+NewLine+
'EMPTY=なし'+NewLine+
'DENSITY=密度'+NewLine+
'AT SEGMENTS=セグメント'+NewLine+
'FONT COLOR LEVEL=ﾌｫﾝﾄの色ﾚﾍﾞﾙ'+NewLine+
'ANTI OVERLAP=重ねない'+NewLine+
'AT BOTTOM=下に'+NewLine+
'MOUSE=マウス'+NewLine+
'SCOPE SIZE=ｽｺｰﾌﾟｻｲｽﾞ'+NewLine+
'SCOPE STYLE=ｽｺｰﾌﾟｽﾀｲﾙ'+NewLine+
'SCOPE=スコープ'+NewLine+
'SCOPE ONLY=スコープのみ'+NewLine+
'CAMERA=カメラ'+NewLine+
'SNAP STYLE=ｽﾅｯﾌﾟｽﾀｲﾙ'+NewLine+
'CALCULATE=計算'+NewLine+
'DISPLAY=表示'+NewLine+
'POLYNOMY=多項式'+NewLine+
'DEGREE=次数'+NewLine+
'HORIZ. PARALLEL=水平並列'+NewLine+
'VERT. PARALLEL=垂直並列'+NewLine+
'EXCEL FILE=Excelﾌｧｲﾙ'+NewLine+
'WORKSHEET=ﾜｰｸｼｰﾄ'+NewLine+
'VALUES RANGE=値の範囲'+NewLine+
'FROM=から'+NewLine+
'TO=まで'+NewLine+
'LABELS RANGE=ﾗﾍﾞﾙの範囲'+NewLine+
'FADE=ﾌｪｰﾄﾞ'+NewLine+
'FADE IN=ﾌｪｰﾄﾞｲﾝ'+NewLine+
'FADE OUT=ﾌｪｰﾄﾞｱｳﾄ'+NewLine+
'SHOW ALL LABELS=全てのラベルの表示'+NewLine+

'SERIES GROUPS=系列グループ'+NewLine+
'AUTO SCALE AXIS=軸の自動ｽｹｰﾙ'+NewLine+
'NO PAGES=ﾍﾟｰｼﾞなし'+NewLine+
'BACK IMAGE INSIDE=背景ｲﾒｰｼﾞをｸﾞﾗﾌの内側へ'+NewLine+
'TEXT ALIGN=配置'+NewLine+
'SERIES TITLE=系列のﾀｲﾄﾙ'+NewLine+
'PERCENT RELATIVE=相対百分率'+NewLine+
'VERT. MARGIN=垂直の余白'+NewLine+
'POINT SIZE=ﾎﾟｲﾝﾄｻｲｽﾞ'+NewLine+

'PASPARTOU=余白'+NewLine+
'GOLD=金'+NewLine+
'SILVER=銀'+NewLine+
'CHERRY=チェリー'+NewLine+
'PINE=パイン'+NewLine+
'CHANGE COLOR=色の変更'+NewLine+
'LEGEND EVERY=凡例毎'+NewLine+
'CUSTOM PALETTES=ｶｽﾀﾑﾊﾟﾚｯﾄ'+NewLine+
//'WIN. XP='+NewLine+
//'MAC OS='+NewLine+
//'WIN. VISTA='+NewLine+
'OPERA=オペラ'+NewLine+
'WARM=ウォーム'+NewLine+
'COOL=クール'+NewLine+
'INVERT=反転'+NewLine+
'HIDE CELLS=ｾﾙを非表示'+NewLine+
'BANDS PEN=帯ペン'+NewLine+
'MOUSE WHEEL ZOOM=ﾏｳｽﾎｲｰﾙのｽﾞｰﾑ'+NewLine+
'ZOOM %=ズーム %'+NewLine+
//'HIDE DELAY=遅延時間の非表示'+NewLine+
'HIDE DELAY=表示解除時間'+NewLine+

'RESET POSITION=位置のリセット'+NewLine+

'CALLOUT LEG SIZE=引出線の長さ'+NewLine+
'VERTICAL CENTER CALLOUT=引出線を垂直中央に'+NewLine+
'INERTIA=慣性'+NewLine+
'ACCELERATION=加速度'+NewLine+
'MAX. STEP=最大ｽﾃｯﾌﾟ'+NewLine+
'THUMB 1=サム 1'+NewLine+
'THUMB 2=サム 2'+NewLine+
'THUMB 3=サム 3'+NewLine+
'THUMB 4=サム 4'+NewLine+
'BOUNDS=境界'+NewLine+
'INFO=情報'+NewLine+
'TEXT EDITOR=ﾃｷｽﾄ ｴﾃﾞｨﾀ'+NewLine+
'LOAD..=読込..'+NewLine+

'ITALIC=斜体'+NewLine+
'BOLD=太字'+NewLine+
'STRIKEOUT=取り消し線'+NewLine+
'UNDERLINE=下線'+NewLine+

'SUBGRADIENT=ｻﾌﾞｸﾞﾗﾃﾞｰｼｮﾝ'+NewLine+

'TILT=傾斜'+NewLine+
'FILE NAME=ファイル名'+NewLine+

'PLAY=再生'+NewLine+
'IMAGE TOOL=ｲﾒｰｼﾞﾂｰﾙ'+NewLine+
'WALL=壁'+NewLine+
'MSEC PER FRAME=ミリ秒/フレーム'+NewLine+

//'HIGHEST=最も高い'+NewLine+
//'VERY HIGH=より高い'+NewLine+
//'MEDIUM=中間'+NewLine+
'RECORD=録画'+NewLine+

'STOP=停止'+NewLine+
'MIRROR ANGLES=鏡'+NewLine+
'XML DATA=XMLデータ'+NewLine+

'BLUR=ぼかし'+NewLine+
'CLIP=ｸﾘｯﾋﾟﾝｸﾞ'+NewLine+
'SPACING=間隔'+NewLine+
'LINE STYLE=線のｽﾀｲﾙ'+NewLine+
'NODES=ノード'+NewLine+
'BUY=買い'+NewLine+
'SELL=売り'+NewLine+
'FILTER=ﾌｨﾙﾀ'+NewLine+
'SEPARATION %=間隔 %'+NewLine+
'DIGITAL FONT=ﾃﾞｼﾞﾀﾙﾌｫﾝﾄ'+NewLine+
'MARKERS=マーカ'+NewLine+
'OUTER=外側'+NewLine+
'VALUE AREA=値の範囲'+NewLine+
'MAX. INDICATOR=最大ｲﾝｼﾞｹｰﾀ'+NewLine+
'HAND=針'+NewLine+
'MINOR TICKS=副目盛'+NewLine+
'GREEN LINE=緑線'+NewLine+
'RED LINE=赤線'+NewLine+
'LABELS INSIDE=ﾗﾍﾞﾙを内側に'+NewLine+
'ROTATE LABELS=ﾗﾍﾞﾙの回転'+NewLine+
'HAND DISTANCE=針の間隔'+NewLine+
'HAND OFFSET=針のｵﾌｾｯﾄ'+NewLine+
'MAP=マップ'+NewLine+
'WORLD=世界'+NewLine+
'AFRICA=アフリカ'+NewLine+
'ASIA=アジア'+NewLine+
'AUSTRALIA=オーストラリア'+NewLine+
'CENTRAL AMERICA=中央アメリカ'+NewLine+
'EUROPE=ヨーロッパ'+NewLine+
'EUROPE 15=ヨーロッパ 15'+NewLine+
'EUROPE 27=ヨーロッパ 27'+NewLine+
'SPAIN=スペイン'+NewLine+
'MIDDLE EAST=中東'+NewLine+
'NORTH AMERICA=北アメリカ'+NewLine+
'SOUTH AMERICA=南アメリカ'+NewLine+
'USA=アメリカ'+NewLine+
'USA HAWAII ALASKA=ｱﾒﾘｶ ﾊﾜｲ ｱﾗｽｶ'+NewLine+
'SECTORS=セクタ'+NewLine+
'TRACKS=トラック'+NewLine+

//Tool
'FIBONACCI STYLE=ﾌｨﾎﾞﾅｯﾁ ｽﾀｲﾙ'+NewLine+
'ARCS=弧'+NewLine+
'FANS=扇'+NewLine+
'TRENDLINE=トレンドライン'+NewLine+
'REMOVE=削除'+NewLine+
'DRAW LABELS=ラベルの描画'+NewLine+
'ANIMATE !=ｱﾆﾒｰｼｮﾝ !'+NewLine+
'TRANSPOSE !=置換 !'+NewLine+
'LINK=リンク'+NewLine+
'HINT=ヒント'+NewLine+
//Editor
'PAGENUMTOOLEDIT=ﾍﾟｰｼﾞ数 ﾂｰﾙｴﾃﾞｨﾀ'+NewLine+
'SHOW BUTTONS=ボタンの表示'+NewLine+
'BUTTON WIDTH=ボタンの幅'+NewLine+
'ENABLED BUTTON=有効なボタン'+NewLine+
'DISABLED BUTTON=無効なボタン'+NewLine+
//Export
'COMPILE=コンパイル'+NewLine+
'PREVIEW AFTER COMPILE=コンパイル後のプレビュー'+NewLine+
'TEMPORARY FOLDER=テンポラリフォルダ'+NewLine+
'DISABLED BUTTON=無効なボタン'+NewLine+
'PATH TO ADOBE FLEX COMPILER=Adobe Flex コンパイラのパス'+NewLine+
'DELETE TEMPORARY FILES AFTER COMPILATION=コンパイル後にテンポラリファイルを削除'+NewLine+
'EMBEDDED IMAGES=イメージの埋め込み'+NewLine+

'GRADIENT BRIGHT=ｸﾞﾗﾃﾞｰｼｮﾝの輝度'+NewLine+

'REGION=領域'+NewLine+
'PERCENT FONT=フォントの百分率'+NewLine+
'PERCENT SIZE=サイズの百分率'+NewLine+
'RENAME=ﾘﾈｰﾑ'+NewLine+
'ANTIALIAS=アンチエイリアス'+NewLine+
'CURRENT=カレント'+NewLine+
'FADE !=ﾌｪｰﾄﾞ !'+NewLine+
'FULL SCREEN !=全画面 !'+NewLine+

'USE SERIES FORMAT=系列の形式を使用'+NewLine+
'VALUE FORMAT=値の形式'+NewLine+
'SPOT LIGHT=ｽﾎﾟｯﾄﾗｲﾄ'+NewLine+
'FONTS=フォント'+NewLine+
//TeeEdiGene.pas - TFormTeeGeneral.FillFonts
'DEPTH AXIS=奥軸'+NewLine+
'DEPTH TOP AXIS=奥軸(上)'+NewLine+
'FOOTER=ﾌｯﾀ-'+NewLine+
'LEGEND TITLE=凡例タイトル'+NewLine+
'SUBFOOTER=ｻﾌﾞﾌｯﾀ-'+NewLine+
'CUSTOM AXIS=カスタム軸'+NewLine+

{AX 5.0.4}
'COLOR EACH LINE=線の色を分ける'+NewLine+
'SUBFOOT=サブフッター'+NewLine+
'FOOT=フッター'+NewLine+
'RADIAL=放射状に'+NewLine+
'BUTTON=ボタン'+NewLine+
'ALL=全て'#13

{$IFDEF TEEOCX}
+
{ADO Editor}
'TEECHART PRO -- SELECT ADO DATASOURCE=TeeChart Pro -- ADOデータソースの選択'+NewLine+
'CONNECTION=接続'+NewLine+
'DATASET=データセット'+NewLine+
'TABLE=テーブル'+NewLine+
'SQL=SQL'+NewLine+
'SYSTEM TABLES=システムテーブル'+NewLine+
'LOGIN PROMPT=ﾛｸﾞｲﾝ ﾌﾟﾛﾝﾌﾟﾄ'+NewLine+
'SELECT=選択'+NewLine+
{Import dialogue}
'TEECHART IMPORT=TeeChart インポート'+NewLine+
'IMPORT CHART FROM=インポートチャート場所'+NewLine+
'IMPORT NOW=インポート'+NewLine+
{Property page}
'EDIT CHART=チャートの編集'#13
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
'TEETH=歯'+NewLine+
'JAW=顎'+NewLine+
'LIPS=唇'+NewLine+
'EMBOSS=エンボス'+NewLine+
'MARGINSEDITOR=余白エディタ'+NewLine+
'SMOOTHED=滑らかに'+NewLine+
'50%=50%'+NewLine+
'FROM X=Xから'+NewLine+
'FROM Y=Yから'+NewLine+
'TO X=Xまで'+NewLine+
'TO Y=Yまで'+NewLine+
'DRAW 2D=2D描画'+NewLine+
'PERCENT BODY=百分率ボディ'+NewLine+
'CROATIAN,36=Croatian,36'+NewLine+
'MALAYSIAN,35=Malaysian,35'+NewLine+
'CROATIAN=Croatian'+NewLine+
'MALAYSIAN=Malaysian'+NewLine+
'AXISBREAKSEDITOR=軸細分エディタ'+NewLine+
'BREAKS=細分'+NewLine+
'GAP=ｷﾞｬｯﾌﾟ'+NewLine+
'0X0=0X0'+NewLine+
'RELATIVE GRADIENT=相対ｸﾞﾗﾃﾞｰｼｮﾝ'+NewLine+
'LOCATION=位置'+NewLine+
'MARKS ON BAR=ﾊﾞｰ上にﾏｰｶを表示'+NewLine+
'DPI=DPI'+NewLine+
'PATTERN EDITOR=パターン エディタ'+NewLine+
'CANDLE DEPTH=ｷｬﾝﾄﾞﾙの深さ'+NewLine+
'ANIMATIONS=アニメーション'+NewLine+
'V=V'+NewLine+
'LCD=LCD'+NewLine+
'LED=LED'+NewLine+
'FACEBRUSH=面ブラシ'+NewLine+
'DISPLAY ROTATION ANGLE=表示する回転角度'+NewLine+
'DISPLAY TOTAL ANGLE=表示する全体の角度'+NewLine+
'COMMON PROPERTIES=共通の特性'+NewLine+
'TARGET=ﾀｰｹﾞｯﾄ'+NewLine+
'TRIGGER=発生'+NewLine+
'CUSTOMLEGENDTOOLEDITOR=カスタム凡例ツール エディタ'+NewLine+
'COL COUNT=列数'+NewLine+
'ROW COUNT=行数'+NewLine+
'FIXED COLS=固定列'+NewLine+
'FIXED ROWS=固定行'+NewLine+
'SIZEBY=サイズ'+NewLine+
'RETRACEMENT=リトレースメント'+NewLine+
'C:\TMP\=C:\Tmp\'+NewLine+
'E:\PROGRAM FILES\FLEX_SDK_3\BIN=C:\Program Files\Flex_SDK_3\Bin'+NewLine+
'RENDER=描画'+NewLine+
'BEHIND GRID=グリッドの背面'+NewLine+
'HISTORICAL UNZOOM=履歴ｱﾝｽﾞｰﾑ'+NewLine+
'ALL FONTS=全ﾌｫﾝﾄ'+NewLine+
'AMOUNT=量'+NewLine+
'DIFFUSE=放散'+NewLine+
'SPECULAR=反射'+NewLine+
'CUT OFF=遮光'+NewLine+
'EXPONENT=遮光指数'+NewLine+
'RENDERER=描画'+NewLine+
'X(X)=X(X)'+NewLine+
'Y(Y)=Y(Y)'+NewLine+
'Z(Z)=Z(Z)'+NewLine+
'SORT 2=SORT 2'+NewLine+
'GDI+ EDITOR=GDI+ エディタ'+NewLine+
'WIN. XP=Win. XP'+NewLine+
'MAC OS=MacOS'+NewLine+
'WIN. VISTA=Win. Vista'+NewLine+
'BLACKISBACK=BlackIsBack'+NewLine+
'AXIS INSIDE=軸を内側に表示'+NewLine+
'ACTIVE CENTER=中央操作を有効'+NewLine+
'HIGHLIGHT=ﾊｲﾗｲﾄ'+NewLine+
'HTTP://WWW.STEEMA.COM=http://www.newtone.co.jp/'+NewLine+
'FUNCTION STYLE=関数ｽﾀｲﾙ'+NewLine+
'VOLUME=ﾎﾞﾘｭｰﾑ'+NewLine+
'MOUSE CURSOR EDITOR=マウスカーソル エディタ'+NewLine+
'EDITOR FONT=エディタのフォント'+NewLine+
'BEVEL PERCENTAGE=ﾍﾞﾍﾞﾙの百分率'+NewLine+
'EDGE STYLE=ｴｯｼﾞｽﾀｲﾙ'+NewLine+
'CURVED=曲線'+NewLine+
'STACKING=積み重ね'+NewLine+
'SIGNAL=ｼｸﾞﾅﾙ'+NewLine+
'ANIMATION EDITOR=アニメーション エディタ'+NewLine+
'ADD ANIMATION GROUP=ADD ANIMATION GROUP'+NewLine+
'PAUSE=一時停止'+NewLine+
'NEXT FRAME=次のフレーム'+NewLine+
'ADD ANIMATION=アニメーションの追加'+NewLine+
'INSERT=挿入'+NewLine+
'DUPLICATE=複製'+NewLine+
'CHART ANIMATIONS GALLERY=チャート アニメーション ギャラリ'+NewLine+
'2D(2)=2D(2)'+NewLine+
'3D(3)=3D(3)'+NewLine+
'3D(D)=3D(D)'+NewLine+
'URL(W)=URL(W)'+NewLine+
'EMBOSS EDITOR=エンボス エディタ'+NewLine+
'ENCODING=エンコーディング'+NewLine+
'XML ENCODING=XML エンコーディング'+NewLine+
'ASCII=ASCII'+NewLine+
'BIG ENDIAN UNICODE=Unicode Big Endian'+NewLine+
'UNICODE=Unicode'+NewLine+
'UTF-7=UTF-7'+NewLine+
'UTF-8=UTF-8'+NewLine+
'WINDOWS-1252=WINDOWS-1252'+NewLine+
'ISO-8859-1=ISO-8859-1'+NewLine+
'UTF-16=UTF-16'+NewLine+
'BEST=最高'+NewLine+
'ACCELERATOR DECELERATOR=AC'+NewLine+
'ALLIGATOR=アリゲーター'+NewLine+
'ATR=ATR'+NewLine+
'AWESOME OSCILLATOR=オーサム・オシレータ'+NewLine+
'CCI=CCI'+NewLine+
'CLV=CLV'+NewLine+
'GATOR OSCILLATOR=ゲーター・オシレータ'+NewLine+
'KURTOSIS=尖度'+NewLine+
'MONEY FLOW=マネーフロー'+NewLine+
'OBV=OBV'+NewLine+
'PERCENTAGE CHANGE=増減率'+NewLine+
'PVO=PVO'+NewLine+
'RVI=RVI'+NewLine+
'SAR=SAR'+NewLine+
'SKEWNESS=歪度'+NewLine+
'SLOPE=スロープ'+NewLine+
'SMOOTHED MOVING AVERAGE=平滑移動平均'+NewLine+
'ACE=エース'+NewLine+
'BUSINESS=ビジネス'+NewLine+
'CARIBE SUN=カリブの太陽'+NewLine+
'CLEAR DAY=クリアデイ'+NewLine+
'DESERT=砂漠'+NewLine+
'FARM=農場'+NewLine+
'FUNKY=ファンキー'+NewLine+
'GOLF=ゴルフ'+NewLine+
'HOT=ホット'+NewLine+
'NIGHT=夜'+NewLine+
'PASTEL=パステル'+NewLine+
'SEA=海'+NewLine+
'SEA 2=海 2'+NewLine+
'SUNSET=サンセット'+NewLine+
'TROPICAL=トロピカル'+NewLine+
'TERNARY STYLE=三角ｽﾀｲﾙ'+NewLine+
'VERTEX TITLE A=頂点ﾀｲﾄﾙ A'+NewLine+
'VERTEX TITLE B=頂点ﾀｲﾄﾙ B'+NewLine+
'VERTEX TITLE C=頂点ﾀｲﾄﾙ C'+NewLine+
'POINT=ポイント'+NewLine+
'BUBBLE=泡'+NewLine+
'VALUES BUBBLE=値･泡'+NewLine+
'VALUES BUBBLE WEIGHT=値･泡･重み'+NewLine+
'BUBBLE WEIGHT=泡･重み'+NewLine+
'COLOR EACH POINT=色を分ける'+NewLine+
'TILING STYLE=ﾀｲﾙ ｽﾀｲﾙ'+NewLine+
'PALETTE STEPS=パレットのステップ'+NewLine+
'SLICE  DICE=ｽﾗｲｽ&ﾀﾞｲｽ'+NewLine+
'STRIP=ｽﾄﾘｯﾌﾟ'+NewLine+
'HIGHEST=最高品質'+NewLine+
'VERY HIGH=高品質'+NewLine+
'MEDIUM=中'+NewLine+
'WWW.WEB3D.ORG=www.web3d.org'+NewLine+
'RUN VIEWER=ﾋﾞｭｰｱｰの実行'+NewLine+
'TREEMAP=ツリーマップ'+NewLine+
'ERROR POINT=エラーポイント'+NewLine+
'ERROR POINT3D=3D エラーポイント'+NewLine+
'TERNARY=三角'+NewLine+
'KNOBGAUGE=ノブゲージ'+NewLine+
'COMPILE WITH DEBUG=デバッグ付きでコンパイル'+NewLine+
'STATIC RUNTIME LIBRARIES=静的ランタイムライブラリ'+NewLine+
'CREATE TREE OF FLASH OBJECTS=Flashオブジェクトのツリーを作成'+NewLine+
'ANTI-ALIASED FONTS=アンチエイリアス フォント'+NewLine+
'ADVANCED=高度'+NewLine+
'X AND TEXT=X値とﾃｷｽﾄ'+NewLine+
'SIZE BY=ｻｲｽﾞ'+NewLine+
'CHART RECT=ﾁｬｰﾄ矩形'+NewLine+
'SERIES MARKS=系列ﾏｰｶ'+NewLine+
'SERIES POINTER=系列ﾎﾟｲﾝﾄ'+NewLine+
'SUB TITLE=ｻﾌﾞﾍｯﾀﾞｰ'+NewLine+
'SUB FOOT=ｻﾌﾞﾌｯﾀｰ'+NewLine+
'AXIS TITLE=軸ﾀｲﾄﾙ'+NewLine+
'MOUSE OVER=ﾏｳｽｵｰﾊﾞｰ'+NewLine+
'MOUSE CLICK=ﾏｳｽｸﾘｯｸ'+NewLine+
'LEFT ERROR=左ｴﾗｰ'+NewLine+
'RIGHT ERROR=右ｴﾗｰ'+NewLine+
'TOP ERROR=上ｴﾗｰ'+NewLine+
'BOTTOM ERROR=下ｴﾗｰ'+NewLine+
'INSIDE BOUNDS=ﾁｬｰﾄ矩形内'+NewLine+
'KNOB OPTIONS=オプション'+NewLine+
'POINT VALUE=ポイント値'+NewLine+
'USE DEFAULT FORMAT=ﾃﾞﾌｫﾙﾄ形式を使用'+NewLine+
'BY LEVEL=ﾚﾍﾞﾙ毎'+NewLine+
'BY VALUE=値毎'+NewLine+
'ITEMS=項目'+NewLine+
'HUE=色相'+NewLine+
'LUMINANCE=輝度'+NewLine+
'SATURATION=彩度'+NewLine+
'RED=赤'+NewLine+
'GREEN=緑'+NewLine+
'BLUE=青'+NewLine+
'BRIGHT=輝度'+NewLine+
'PARENT COLOR=親色'+NewLine+
'SIMPLE=シンプル'+NewLine+
'FAST PEN=高速ペン'+NewLine+
'MIN AND MAX=最小値と最大値'+NewLine+
'BY TEXT=ﾃｷｽﾄ毎'+NewLine+
'CIRCULAR FRAME=円形ﾌﾚｰﾑ'+NewLine+
'AT VALUE=値'+NewLine+
'BOTH ENDS=両端'+NewLine+
'AS HTML V5 CANVAS=HTML5'+NewLine+
'AS VRML 3D=VRML'+NewLine+
'COMPONENT=ｺﾝﾎﾟｰﾈﾝﾄ'+NewLine+

'AFTER CHART=チャートの後ろ'+NewLine+
'BEFORE CHART=チャートの前'+NewLine+
'AFTER SERIES=系列の後ろ'+NewLine+
'BEFORE SERIES=系列の前'+NewLine+
'BEFORE AXES=軸の前'+NewLine+
'DRAW=描画'+NewLine+



'TEXTURE QUALITY=上質のテクスチャ'+NewLine+
'FILLED FONTS=塗りつぶしﾌｫﾝﾄ'+NewLine+
'BITMAP 2D FONTS=ﾋﾞｯﾄﾏｯﾌﾟ 2Dﾌｫﾝﾄ'+NewLine+
'LIGHTS=ライト'+NewLine+

'BUTTONS=ボタン'+NewLine+
'SCROLL AXES=軸のｽｸﾛｰﾙ'+NewLine+
'WHEEL=ホイール'+NewLine+

'ANTI ALIAS=ｱﾝﾁｴｲﾘｱｽ'+NewLine+
'TEXT QUALITY=ﾃｷｽﾄの品質'+NewLine+
'DOTS PER INCH=解像度(DPI)'+NewLine+
'BUFFERED DISPLAY=ﾊﾞｯﾌｧ表示'+NewLine+

'CUSTOM POSITION=ｶｽﾀﾑ位置'+NewLine+
'TEXT 2=ﾃｷｽﾄ2'+NewLine+
'ALIGN=配置'+NewLine+

'MITER=マイタ'+NewLine+
//'VISUAL=視覚的'+NewLine+
'SIDES=側面'+NewLine+
'DARK=暗くする'+NewLine+
'ERROR BORDERS=エラーの枠'+NewLine+
'FRONT=前'+NewLine+
'CELL PEN=ｾﾙ ﾍﾟﾝ'+NewLine+
'SEGMENTS=セグメント'+NewLine+
'USE Y=Yを使用'+NewLine+
'COLOR REPLACER=色置換'+NewLine+
'LUM=輝度'+NewLine+
'SAT=彩度'+NewLine+
'FROMVALUE=～からの色'+NewLine+
'TOVALUE=～までの色'+NewLine+


'CLUSTERING=クラスタリング'+NewLine+
'RECALCULATE=再計算'+NewLine+
'CENTROIDS=重心'+NewLine+
'CENTERS=中心'+NewLine+
'METHOD=方式'+NewLine+
'K-MEANS=K平均法'+NewLine+
'HIERARCHICAL=階層型'+NewLine+
'QUALITY THRESHOLD (QT)=品質しきい値 (QT)'+NewLine+
'EUCLIDEAN=ユークリッド'+NewLine+
'SQUARED EUCLIDEAN=ユークリッドの二乗'+NewLine+
'MANHATTAN=マンハッタン'+NewLine+
'MINKOWSKI=ミンコフスキー'+NewLine+
'SORENSEN=ソレンセン'+NewLine+
'CHEBYSHEV=チェビシェフ'+NewLine+
'QT MIN=QT最小'+NewLine+
'QT MAX D=QT最大直径'+NewLine+
'LAMBDA=ラムダ'+NewLine+
'LINKAGE=連結'+NewLine+
'SINGLE (MIN)=単一(最小)'+NewLine+
'COMPLETE (MAX)=完全(最大)'+NewLine+
'WARD=ウォード'+NewLine+
'CLUSTERS=クラスタ'+NewLine+
'MATH=数学'+NewLine+
'RESET BRUSHES=ﾌﾞﾗｼのﾘｾｯﾄ'+NewLine+
'SCROLLPAGER=スクロールページャ'+NewLine+
'DESCRIPTION=説明'+NewLine+
'GROUP ELEMENTS=要素をグループ化'+NewLine+


'BOX FILL STYLE=ﾎﾞｯｸｽｽﾀｲﾙ'+NewLine+
'FILLTOCLOSE=塗りつぶし'+NewLine+
'POINTGAP=ｷﾞｬｯﾌﾟ'+NewLine+

'LOAD PALETTE=ﾊﾟﾚｯﾄをﾛｰﾄﾞ'+NewLine+
'SAVE PALETTE=ﾊﾟﾚｯﾄの保存'+NewLine+
'NEW PALETTE=新しいﾊﾟﾚｯﾄ'+NewLine+
'USE BORDER=枠を使用'+NewLine+
'INSIDE SLICE=ｽﾗｲｽの内側に表示'+NewLine+
'CLEAR TYPE=クリアタイプ'+NewLine+
'LABEL, PERCENT AND VALUE=ﾗﾍﾞﾙと割合と値'+NewLine+
'SAVE AS=保存'+NewLine+



'WPF 3D=WPF 3D'+NewLine+
'AS HTML5 CANVAS=HTML5 キャンバス'+NewLine+
'AS HTML5 JSCRIPT=HTML5 JavaScript'+NewLine+

'BUILD FULL PAGE=全ページを構築'+NewLine+
'CANVAS ID=キャンバスID'+NewLine+
'SOURCE SCRIPT PATH=ソーススクリプトのパス'+NewLine+
'MINIFY JAVASCRIPT=JavaScriptを縮小する'+NewLine+

'STEEMA EXCEPTION=Steema 例外'+NewLine+
'SERVER ERROR=サーバー エラー'+NewLine+
'THANKS FOR YOUR HELP=ありがとうございました。'+NewLine+
'SEND=送る(&S)'+NewLine+
'PLEASE CLICK THE SUBMIT BUTTON TO ADD THIS INCIDENT TO OUR ONLINE DATABASE.=「提出」ボタンを選択して本件を弊社オンラインデータベースに追加してください。'+NewLine+
'SUBMIT=提出'+NewLine+
'CLOSE=閉じる'+NewLine+
'OUR SINCERE APOLOGIES, AN EXCEPTION HAS HAPPENED IN OUR SOFTWARE.=申し訳ございませんが、弊社ソフトウェアで例外が発生しました。'+NewLine+
'ERROR=エラー'+NewLine+
'COMMENTS=コメント'+NewLine+
'EMAIL=email'+NewLine+
'OPTIONAL INFORMATION=オプション情報'+NewLine+


'TEMPLATES=テンプレート'+NewLine+
//'STACKED BARS=積み重ねた縦棒'+NewLine+
//'LINE AND POINT=リボンと散布図'+NewLine+
//'CONCENTRIC DONUTS=同心のドーナツ'+NewLine+
//'FINANCIAL STOCKS=金融株'+NewLine+
//'XYZ DATA=XYZ データ'+NewLine+
'HORIZ. AXIS=水平軸'+NewLine+
'SPLIT=分割'+NewLine+
'LEFT CHART=左チャート'+NewLine+
'DRAW QUALITY=描画品質'+NewLine+

'AUTO POSITION=位置の自動調整'+NewLine+
'USE SERIES TRANSPARENCY=系列の透明度を使用'+NewLine+

'TRANSP=透明度'+NewLine+
'SAME AS END=終了と同じ'+NewLine+
'HATCH=ハッチ'+NewLine+
'TEXTURE=テクスチャ'+NewLine+
'FACE=面'+NewLine+
'CONNECTIONS=接続'+NewLine+
'END STYLE=終了スタイル'+NewLine+
'JOIN STYLE=結合スタイル'+NewLine+
'DONUT=ドーナツ'+NewLine+
'POINTER BEHIND=ﾎﾟｲﾝﾀを背面に描画'+NewLine+
'CURVE=曲線'+NewLine+
'ZOOM DATA=ﾃﾞｰﾀのｽﾞｰﾑ'+NewLine+
'ZOOM CHART=ﾁｬｰﾄのｽﾞｰﾑ'+NewLine+
'CORNERS=角'+NewLine+
'SOFT CLIP=ｿﾌﾄｸﾘｯﾋﾟﾝｸﾞ'+NewLine+
'ON TOP=前面表示'+NewLine+
'CLEARTYPE=クリアタイプ'+NewLine+
'AT TICK=目盛の位置'+NewLine+
'BEFORE TICK=目盛の上'+NewLine+
'AFTER TICK=目盛の下'+NewLine+


'DATE TIME FORMAT=日付時刻の書式'+NewLine+
'ANIMATION=アニメーション'+NewLine+
'OPTIMIZE COLORS=色の最適化'+NewLine+
'CHILDREN=チルドレン'+NewLine+
'SAME FOR ALL SERIES=全系列が同じ'+NewLine+
'AREA TOP=面の上部'+NewLine+
'CARBON=カーボン'+NewLine+
'CARBON 2=カーボン 2'+NewLine+
'PAPER=紙'+NewLine+
'DURATION=期間'+NewLine+
'START TIME=開始時刻'+NewLine+
'ANTI-OVERLAP=重ねない'+NewLine+
'CONCENTRIC=同心'+NewLine+
'SMITH=スミス'+NewLine+
'FILL IN 2D=2Dの塗りつぶし'+NewLine+
'REMOVE GAPS=ギャップを削除'+NewLine+
'GRADIENTS=ｸﾞﾗﾃﾞｰｼｮﾝ'+NewLine+

'USE COLOR=色を使用'+NewLine+
'SAME AS CANDLE=ｷｬﾝﾄﾞﾙと同色'+NewLine+
'AUTOMATIC WIDTH=自動幅'+NewLine+
'BANDS=バンド'+NewLine+
'HANDS=針'+NewLine+
'EUROPE 28=ヨーロッパ 28'+NewLine+
'EURASIA=ユーラシア'+NewLine+
'GERMANY=ドイツ'+NewLine+
'DIVISION RATIO=分割比'+NewLine+
'SUB CHART=サブチャート'+NewLine+
'POINTERS=ポインタ'+NewLine+
'AFTER=後ろ'+NewLine+
'BEFORE=前'+NewLine+
'SHOW HINT=ヒントを表示'+NewLine+
'CONDITION=条件'+NewLine+
'BOUND VALUE=境界値'+NewLine+
'SHOW VALUE ANNOTATION=値アノテーションを表示'+NewLine+
'RANGES=範囲'+NewLine+


'USA COUNTIES=アメリカ合衆国の群'+NewLine+
'USA HAWAII ALASKA COUNTIES=アラスカ州の群'+NewLine+
'JAPAN=日本'+NewLine+
'CHINA=中国'+NewLine+
'FRANCE=フランス'+NewLine+

'AUTOSIZE=自動ｻｲｽﾞ'+NewLine+
'CODES=コード'+NewLine+


'ANGLEVALUES=角度値'+NewLine+
//'DOUBLE HORIZ. BAR=2つの横棒'+NewLine+

'LABEL ONLY=ﾗﾍﾞﾙのみ'+NewLine+
'LABEL OR VALUE=ﾗﾍﾞﾙまたは値'+NewLine+
'SCREEN SYNC=画面の同期'+NewLine+
'PAPER COLOR=用紙の色'+NewLine+
'BEVELS=ﾍﾞﾍﾞﾙ'+NewLine+


'FILTER GALLERY=フィルタ ギャラリ'+NewLine+
'KEEP AT FINISH=終了時を維持'+NewLine+
'TOGGLE=トグル'+NewLine+
'USE=使用'+NewLine+
'INSTANCE=インスタンス'+NewLine+
'PROPERTY=ﾌﾟﾛﾊﾟﾃｨ'+NewLine+
'FROM LEFT=左から'+NewLine+
'FROM RIGHT=右から'+NewLine+
'FROM TOP=上から'+NewLine+
'FROM BOTTOM=下から'+NewLine+
'FROM TOP RIGHT=右上隅から'+NewLine+
'FROM BOTTOM RIGHT=右下隅から'+NewLine+
'TRANSLATE=移動'+NewLine+
'TRANSFORM=トランスフォーム'+NewLine+
'TIMING=ﾀｲﾐﾝｸﾞ'+NewLine+
'EASING=ｲｰｼﾞﾝｸﾞ'+NewLine+
'IN=ｲﾝ'+NewLine+
'OUT=ｱｳﾄ'+NewLine+
'IN OUT=ｲﾝ･ｱｳﾄ'+NewLine+
'TWO WAY=二方向'+NewLine+
'FONT NAME=フォント名'+NewLine+
'SCHEMES=配色'+NewLine+
'HOVER=ホバー'+NewLine+
'TEXT SPACING=テキストの間隔'+NewLine+
'SIZE RATIO=サイズ比'+NewLine+
'REMOVE ALL=全て削除'+NewLine+
'SERIES TRANSITION=系列トランジション'+NewLine+
'ROTATE CHART=チャートの回転'+NewLine+
'EXPAND=拡大'+NewLine+
'USE FULL GRADIENT=全体のグラデーションを使用'+NewLine+
'MAP MARKS=マップのマーカ'+NewLine+
'CODE=ｺｰﾄﾞ'+NewLine+
'GLOBAL BORDER=ｸﾞﾛｰﾊﾞﾙの枠'+NewLine+
'GLOBAL PATTERN=ｸﾞﾛｰﾊﾞﾙのﾊﾟﾀｰﾝ'+NewLine+
'POLYGON=ポリゴン'+NewLine+
'VERTEX=頂点'+NewLine+
'TITLE A=ﾀｲﾄﾙ A'+NewLine+
'TITLE B=ﾀｲﾄﾙ B'+NewLine+
'TITLE C=ﾀｲﾄﾙ C'+NewLine+
'HIGHER=上限'+NewLine+
'EMPTY SLICES=空のｽﾗｲｽ'+NewLine+
'SPIRALLED=ｽﾊﾟｲﾗﾙ'+NewLine+
'USE COLOR PALETTE=ｶﾗｰﾊﾟﾚｯﾄを使用'+NewLine+
'DRAW ALWAYS=常に表示'+NewLine+
'ENABLED=有効'+NewLine+
'PAGE SIZE=ページのサイズ'+NewLine+
'WHERE IS THE DATA?=データはどこへ？'+NewLine+
'CLIPBOARD=クリップボード'+NewLine+
'IMPORT=インポート'+NewLine+
'ANALYZE=分析'+NewLine+
'CELLS BORDER=セルの枠'+NewLine+ //Contour
'CUSTOM TIME=カスタム時刻'+NewLine+ //Clock
'SYSTEM HINTS=システムヒント'+NewLine+ //MarkerTip
'LIMIT SCROLL=スクロールの制限'+NewLine+ //AxisScroll
'SCROLL STEP=ｽｸﾛｰﾙｽﾃｯﾌﾟ'+NewLine+ //Banner
'ROUND SIZE=丸いｻｲｽﾞ'+NewLine+ //LegendScrollBar
'DISABLED=無効'+NewLine+
'DARK PEN=ﾀﾞｰｸﾍﾟﾝ'+NewLine+
'AUTOPLAY=自動再生'+NewLine+
'MONITOR=モニタ'+NewLine+
'INTERVAL=間隔'+NewLine+
'FRAMES PER SECOND=フレームレート'+NewLine+
'USED MEMORY=使用メモリ'+NewLine+
'TOTAL MEMORY=総メモリ'+NewLine+
'SHOW CHART=チャートの表示'+NewLine+
'X AND VALUE AND TEXT=X値と値とﾃｷｽﾄ'+NewLine+
'HORIZ. JUSTIFY=水平揃え'+NewLine+
'YES=あり'+NewLine+
'ROTATE GRADIENT=ｸﾞﾗﾃﾞｰｼｮﾝの回転'+NewLine+
'USE BOUNDS=枠を使用'+NewLine+
'LIGHT HELPERS=補助光'+NewLine+
'KEEP DATA ON CLOSE=ｸﾛｰｽﾞ時にﾃﾞｰﾀを保持'+NewLine+
'ACTION=動作'+NewLine+
'BLOCK=ブロック'+NewLine+
'BLOCKS=ブロック'+NewLine+
'BLOCKS PROPERTY=Blocks プロパティ'+NewLine+
'KEEP AT END=終了を保持'+NewLine+
'CLEAR LINK=ﾘﾝｸ消去'+NewLine+
'SHOW=表示'+NewLine+
'ANGLES=角度'+NewLine+
'INDEXES=ｲﾝﾃﾞｯｸｽ'+NewLine+
'BROWSE URL=ブラウザのURL'+NewLine+
'DRAG=ドラッグ'+NewLine+
'OTHER ACTION=その他の動作'+NewLine+
'PLAY ANIMATION=アニメーションを再生'+NewLine+
'PLAY SOUND=サウンドを再生'+NewLine+
'REPAINT=再描画'+NewLine+
'SET PROPERTY=プロパティの設定'+NewLine+
'NOT=否定'+NewLine+
'TIMER=タイマー'+NewLine+
'TRIGGER EVENT=イベントを発生'+NewLine+
'CHECK MIN AND MAX=最小値と最大値の確認'+NewLine+
'OBJECT=オブジェクト'+NewLine+
'TEST=テスト'+NewLine+
'CALL OBJECT EVENT=ｵﾌﾞｼﾞｪｸﾄのｲﾍﾞﾝﾄの呼出'+NewLine+
'CALL DELPHI ONEVENT=DelphiのOnEventの呼出'+NewLine+
'SOUND FILE=サウンドファイル'+NewLine+
'MILLISECONDS=ミリ秒'+NewLine+
'REPEAT=リピート'+NewLine+
'SELECT=選択'+NewLine+
'ENABLE=有効'+NewLine+
'FROM FILE=ファイルから'+NewLine+
'FROM URL=URLから'+NewLine+
'EVENT=イベント'+NewLine+

'DEFAULT FONT=ﾃﾞﾌｫﾙﾄのﾌｫﾝﾄ'+NewLine+
'USE IMAGES=ｲﾒｰｼﾞを使用'+NewLine+
'TAIL=ﾃｰﾙ'+NewLine+
'EDGE=ｴｯｼﾞ'+NewLine+
'ALIGN:=配置'+NewLine+
'USE POSITION=位置を使用'+NewLine+
'HIDE OTHER=他を非表示'+NewLine+
'SHOW ALL=全て表示'+NewLine+
'HIDE ALL=全て非表示'+NewLine+
'SELECT NONE=選択なし'+NewLine+
'GRID STYLE=ｸﾞﾘｯﾄﾞ ｽﾀｲﾙ'+NewLine+
'MARGIN TO AXIS %=軸に対する余白%'+NewLine+

'DECIMAL=10進数'+NewLine+//Clock系列
'SNAP TO SECONDS=ステップ運針'+NewLine+//Clock系列
'COLUMN WIDTHS=列の幅'+NewLine+//凡例-->位置
'ITEM 0=項目0'+NewLine+
'ITEM 1=項目1'+NewLine+
'ITEM 2=項目2'+NewLine+
'SHAPE STYLE=シェープ スタイル'+NewLine+
'SLICE=スライス'+NewLine+
'AUTO TEXT COLOR=自動テキスト色'+NewLine+
'TEXTS=テキスト'+NewLine+
'GROUPS=グループ'+NewLine+
'INCLUDE ZERO=0を含む'+NewLine+
'INCLUDE UNNAMED=含まれていない'+NewLine+
'BY=ﾊﾞｲ'+NewLine+
'LAYERS=レイヤー'+NewLine+
'FLAGS=旗'+NewLine+
'STATES=州'+NewLine+
'CITIES=都市'+NewLine+
'POPULATION=人口'+NewLine+
'PARENT SHAPE=親シェープ'+NewLine+
'CUSTOM COLORS=カスタム色'+NewLine+
'INTERVALS=間隔'+NewLine+
'SINE=正弦'+NewLine+
'CUBIC=立方体'+NewLine+
'FIT=フィット'+NewLine+

'NEEDLE=細針'+NewLine+
'EMBEDDED EDITOR=埋め込みエディタ'+NewLine+
'ROTATE STYLE=回転ｽﾀｲﾙ'+NewLine+
'TANGENCIAL=外円に沿うように'+NewLine+
'DEGRADEINTERVAL=下げる間隔'+NewLine+
'DOWNSTEP=下げる値'+NewLine+
'DEGRADEHIGH=ﾀｲﾏｰを有効'+NewLine+

'WIDTHS=幅'+NewLine+

//v2020.28
'VIOLIN=バイオリン'+NewLine+
'SHOWVIOLIN=バイオリン表示'+NewLine+
'RESOLUTION=解像度'+NewLine+
'BANDWIDTH=バンド幅'+NewLine+
'CLAMP=クランプ'+NewLine+
'CLAMPMIN=ｸﾗﾝﾌﾟ最小'+NewLine+
'CLAMPMAX=ｸﾗﾝﾌﾟ最大'+NewLine+
'MINMAX=最小値最大値';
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
